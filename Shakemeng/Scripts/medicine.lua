local Medicine = {}

local profiles = {
    FeiJiu = {
        effect = "GE_Medicine_Buff_06_C",
        healthRecovery = { {1, .30}, {3, .40}, {6, .50} },
        qiPerSecond = { {0, .15}, {5, .30} },
        qiSeconds = { {1, 15}, {2, 20}, {5, 25} },
    },
    RongQi = {
        effect = "GE_Medicine_Medicine_16_C",
        immediateHealth = { {0, .70}, {2, .80}, {4, .90}, {6, 1.00} },
        qiMultiplier = { {0, 1.50}, {3, 2}, {5, 3} },
        qiSeconds = { {0, 5}, {7, 10} },
    },
}

local function evaluateStep(points, level)
    local result = points[1][2]
    for index = 2, #points do
        if level < points[index][1] then break end
        result = points[index][2]
    end
    return result
end

local function evaluateCurve(curve, level)
    local previous = curve.keys[1]
    if level <= previous[1] then return previous[2] end
    for i = 2, #curve.keys do
        local point = curve.keys[i]
        if level < point[1] then
            if previous[3] == "linear" then
                local fraction = (level - previous[1]) / (point[1] - previous[1])
                return previous[2] + fraction * (point[2] - previous[2])
            end
            return previous[2]
        end
        previous = point
    end
    return previous[2]
end

-- FName comparison ignores case. Its display spelling can differ across sessions.
function Medicine.find(catalogue, id)
    local key = id:lower()
    for _, def in ipairs(catalogue) do
        if def.id:lower() == key then return def end
    end
end

function Medicine.owned(catalogue,originalIds)
    local owned,ids={},{}
    for _,id in ipairs(originalIds) do
        local key=id:lower()
        if key~="" and key~="none" then owned[key]=id end
    end
    for _,def in ipairs(catalogue) do
        local key=def.id:lower()
        if owned[key] then
            ids[#ids+1]=owned[key]
            owned[key]=nil
        end
    end
    local unknown={}
    for _,id in pairs(owned) do unknown[#unknown+1]=id end
    table.sort(unknown)
    for _,id in ipairs(unknown) do ids[#ids+1]=id end
    return ids
end

function Medicine.page(count,requested)
    local size=count<=5 and 5 or 3
    local pages=math.max(1,math.ceil(count/size))
    local page=math.max(1,math.min(requested or 1,pages))
    return (page-1)*size+1,math.min(count,page*size),page,pages
end

function Medicine.initialCommand(items, requested)
    local first,last,page,pages=Medicine.page(#items,requested)
    for slot=first,last do
        if items[slot].remaining>0 and not items[slot].definition.unavailable then
            return slot-first+1
        end
    end
    if page<pages then return 5 end
    if page>1 then return 4 end
    return 0
end

function Medicine.hasProfile(def)
    return def.healing ~= nil or def.protection ~= nil or def.regeneration ~= nil
        or def.offense ~= nil or def.ghost ~= nil or def.fullHealth ~= nil or profiles[def.id] ~= nil
        or def.refillOnKill ~= nil or def.interruptible ~= nil or def.pressure ~= nil or def.shadowWeaponHeal ~= nil
        or def.element ~= nil or def.catalystHeal ~= nil
end

function Medicine.configure(item, level, effectClass, def, trainer)
    if type(level) ~= "number" or level < 1 or level % 1 ~= 0
        or not def or def.id ~= item.id or type(effectClass) ~= "string"
        or effectClass:lower() ~= def.effect:lower() then return false end
    if def.healing then
        item.healPercent = evaluateCurve(def.healing.base, level)
        item.lowHpBonus = evaluateCurve(def.healing.bonus, level)
        item.lowHpThreshold = def.healing.threshold
        item.effectLevel = level
        return true
    end
    if def.protection then
        local p = def.protection
        item.effectLevel = level
        local taken = evaluateCurve(p.taken, level)
        item.sustain = {
            seconds = evaluateCurve(p.duration, level),
            takenDamageMultiplier = taken, takenPressureMultiplier = taken,
            healPerSecond = evaluateCurve(p.healPerTick, level) / p.tickSeconds,
            healSeconds = p.healSeconds,
        }
        return true
    end
    if def.regeneration then
        local p = def.regeneration
        local healSeconds = evaluateCurve(p.healDuration,level)
        local qiSeconds = evaluateCurve(p.qiDuration,level)
        item.sustain = {
            seconds = math.max(healSeconds,qiSeconds),
            healSeconds = healSeconds,
            healPerSecond = evaluateCurve(p.healPerTick,level) / p.tickSeconds,
            qiMultiplier = evaluateCurve(p.qiMultiplier,level),
            qiMultiplierSeconds = qiSeconds,
        }
        item.effectLevel = level
        return true
    end
    if def.ghost then
        item.healPercent = evaluateCurve(def.ghost.heal,level)
        item.sustain = {seconds=evaluateCurve(def.ghost.duration,level), ghost=true}
        item.effectLevel = level
        return true
    end
    if def.shadowWeaponHeal then
        item.healPercent = evaluateCurve(def.shadowWeaponHeal,level)
        item.effectLevel = level
        item.duelNote = "影之武装加成仅适用于魂。"
        item.menuEffect = "回血"
        return true
    end
    if def.catalystHeal then
        if not trainer or not (trainer.attack and trainer.attack>0 and trainer.attack<math.huge
            and trainer.maxHp and trainer.maxHp>0 and trainer.maxHp<math.huge) then return false end
        item.effectLevel = level
        item.healPercent = evaluateCurve(def.catalystHeal, level)
        -- Native trials on the trainer: 110 attack -> 73.3333 HP, 100 -> 66.6667.
        -- Transfer that fraction of the trainer's HP to the active companion.
        item.selfFireShare = trainer.attack * (2/3) / trainer.maxHp
        item.menuEffect = "回血·自燃"
        item.duelNote = "伙伴受到自燃，杀气连招加成仅适用于魂。"
        return true
    end
    if def.element then
        local p = def.element
        item.effectLevel = level
        if p.heal then
            item.healPercent = evaluateCurve(p.heal,level)
            item.sustain = {seconds=evaluateCurve(p.duration,level),
                outgoingAccumulationMultiplier=evaluateCurve(p.multiplier,level)}
            item.menuEffect = "回血·增冰麻积累"
            item.duelNote = "提高招式的冰冻与麻痹积累。"
        else
            item.sustain = {seconds=evaluateCurve(p.duration,level),healSeconds=p.healSeconds,
                healPerSecond=evaluateCurve(p.healPerTick,level) / p.tickSeconds,
                elementalTakenMultiplier=evaluateCurve(p.multiplier,level)}
            item.menuEffect = "回血·抗火冰麻"
            item.cleanseBurn = true
            item.cleanseElectrified = true
            item.cleanseFrost = true
        end
        return true
    end
    if def.pressure then
        local p = def.pressure
        item.effectLevel = level
        item.sustain = {seconds=evaluateCurve(p.duration,level)}
        local multiplier = evaluateCurve(p.multiplier,level)
        if p.heal then
            item.healPercent = evaluateCurve(p.heal,level)
            item.sustain.pressureMultiplier = multiplier
        else
            item.sustain.takenPressureMultiplier = multiplier
            item.sustain.healPerSecond = evaluateCurve(p.healPerTick,level) / p.tickSeconds
            item.sustain.healSeconds = p.healSeconds
        end
        return true
    end
    if def.refillOnKill then
        item.healPercent = evaluateCurve(def.refillOnKill,level)
        item.refillOnKill = true
        item.effectLevel = level
        return true
    end
    if def.interruptible then
        local p=def.interruptible
        item.sustain={seconds=p.seconds,healSeconds=p.seconds,interruptPeriod=p.tickSeconds,
            healPerSecond=evaluateCurve(p.healPerTick,level)/p.tickSeconds,
            qiPerSecond=evaluateCurve(p.qiPerTick,level)/p.tickSeconds}
        item.effectLevel=level
        return true
    end
    if def.fullHealth then
        item.healPercent = def.fullHealth.heal
        local seconds = evaluateCurve(def.fullHealth.duration,level)
        if seconds > 0 then
            item.sustain = {seconds=seconds, fullHealthMultiplier=evaluateCurve(def.fullHealth.multiplier,level)}
        end
        item.effectLevel = level
        return true
    end
    if def.offense then
        local p = def.offense
        item.healPercent = evaluateCurve(p.heal,level)
        item.sustain = {seconds=evaluateCurve(p.duration,level), damageBonus=evaluateCurve(p.bonus,level)}
        item.effectLevel = level
        return true
    end
    local p = profiles[item.id]
    if not p or p.effect:lower() ~= def.effect:lower() then return false end
    item.effectLevel = level
    local sustain = { seconds = evaluateStep(p.qiSeconds, level) }
    if p.immediateHealth then
        item.healPercent = evaluateStep(p.immediateHealth, level)
        -- The original increases natural recovery. In the duel its multiplier
        -- only applies to ongoing medicine recovery, since there is no baseline.
        sustain.qiMultiplier = evaluateStep(p.qiMultiplier, level)
    else
        -- The native parent effect adds max Shachi * (0.3 * curve) every
        -- 0.1 s. Its companion health effect distributes the curve across 5 s.
        sustain.qiPerSecond = evaluateStep(p.qiPerSecond, level)
        sustain.healPerSecond = evaluateStep(p.healthRecovery, level) / 5
        sustain.healSeconds = 5
    end
    item.sustain = sustain
    return true
end

return Medicine
