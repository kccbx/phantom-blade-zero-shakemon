local Battle = {}
local Bleeding=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])")).."bleeding.lua")
local FrostMotion=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])")).."frost_motion.lua")
local IceFog=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])")).."ice_fog.lua")
local Drink=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])")).."drink_effects.lua")
Battle.__index = Battle
local ROUND_SECONDS = 5
local BASIC_HIT_HEALTH_SCALE = 0.6
Battle.roundSeconds=ROUND_SECONDS

function Battle.moveSet(moves, capacity, displayName, shield, grab, iceFog, paidHitScales)
    moves = moves or {}
    local basic = moves[1] or {name="攻击",mult=1}
    for _,move in ipairs(moves) do
        if move.kind=="normal" then basic=move; break end
    end
    local function command(move,id,cost)
        return {id=id,name=displayName(move.name),cost=cost,mult=move.mult or 1,weight=move.weight,
            directHealthScale=cost==0 and BASIC_HIT_HEALTH_SCALE or (paidHitScales and paidHitScales[move.name]),
            pose=move.pose,impactSeconds=move.impactSeconds,pressure=move.pressure,fire=move.fire,weaponBonus=move.weaponBonus,
            ice=move.ice,frost=move.frost,lightning=move.lightning,toxin=move.toxin,poison=move.poison,chaos=move.chaos,
            electrified=move.electrified,shieldImpact=move.shieldImpact,travelCm=move.travelCm,needsShield=move.needsShield,
            heavyCombo=move.kind=="special" and id~="normal",
            contacts=move.contacts,ground=move.ground,flower=move.flower,hitWindows=move.hitWindows,stanceLock=move.stanceLock,
            bleed=move.bleed,contactRecovery=move.contactRecovery}
    end
    local skills={}
    for _,move in ipairs(moves) do
        if move~=basic then
            local share=move.costShare or (move.kind=="normal" and 0 or .5)
            local cost=share>0 and math.max(1,math.ceil(capacity*share-1e-9)) or 0
            skills[#skills+1]=command(move,"s"..(#skills+1),cost)
        end
    end
    if grab then
        skills[#skills+1]={id="grab",name=grab.name,cost=math.max(1,math.ceil(capacity*.5)),mult=grab.mult,pressure=grab.pressure,
            grab=grab,contacts=grab.contacts,impactSeconds=grab.impact,weight=1}
    end
    if shield then
        skills[#skills+1]={id="shield",name="举盾防御",cost=0,mult=0,priority=1,weight=100,guard=shield}
    end
    if iceFog then skills[#skills+1]=IceFog.command(displayName("毒雾")) end
    return command(basic,"normal",0),skills
end

local function fighter(monster)
    assert(monster.attack and monster.skills, "Monster requires native move definitions")
    assert(monster.maxHp > 0 and monster.maxKillingIntent >= 0, "Invalid monster stats")
    return {
        monster = monster,
        pressureRemainder = 0,
        armorHealth = monster.goldenArmor and monster.maxHp*.3 or nil,
        medicineEffects = {},
        hp = math.max(0, math.min(monster.maxHp, monster.hp or monster.maxHp)),
        killingIntent = math.max(0, math.min(monster.maxKillingIntent, monster.killingIntent)),
    }
end

function Battle.new(playerMonster, bossMonster, equippedItems, playerTeam)
    local items = {}
    for slot,item in pairs(equippedItems) do
        items[slot] = { definition = item, remaining = item.remaining }
    end
    local team, indexByPosition = {}, {}
    for index, monster in ipairs(playerTeam or { playerMonster }) do
        local position = monster.equipmentSlot or index
        assert(position >= 1 and position <= 6 and position % 1 == 0 and not indexByPosition[position], "Invalid party position")
        team[index] = fighter(monster)
        team[index].position = position
        indexByPosition[position] = index
    end
    assert(team[1], "Player team is empty")
    return setmetatable({
        player = team[1],
        playerSlot = 1,
        team = team,
        indexByPosition = indexByPosition,
        boss = fighter(bossMonster),
        items = items,
        round = 1,
    }, Battle)
end

local function enterField(battle,fighter)
    fighter.stanceLockStart,fighter.stanceLockEnd=nil,nil
    Drink.resumePoison(fighter,(battle.round-1)*ROUND_SECONDS)
    if fighter.frost and fighter.frost.nextTick then
        -- The bench has no active target for periodic hits. Decay still uses
        -- the battle clock, so a returning partner keeps only its current meter.
        fighter.frost.nextTick=math.max(fighter.frost.nextTick,(battle.round-1)*ROUND_SECONDS)
    end
end

local function leaveField(fighter)
    fighter.guard,fighter.pendingThunder=nil,nil
    fighter.drinkOrbit,fighter.chaosBurns,fighter.bleeds=nil,nil,nil
end

function Battle:selectPlayer(slot)
    if self.winner or (self.round ~= 1 and self.player.hp > 0) then
        return nil, "cannot_select"
    end
    local fighter = self.team[slot]
    if not fighter or fighter.hp <= 0 then
        return nil, "unavailable_monster"
    end
    if fighter~=self.player then
        leaveField(self.player)
        enterField(self,fighter)
    end
    self.player, self.playerSlot = fighter, slot
    return true
end

function Battle:nextBoss(monster)
    -- Orbiting projectiles belong to the arena that created them.
    leaveField(self.player)
    self.poisonGround=nil
    self.flowers=nil
    self.boss = fighter(monster)
    self.phaseEnded = false
    self.winner = nil
end

-- Every HP read during a native encounter comes from the actor that owns its
-- bar. A removed actor can still be referenced by the last animation frame.
function Battle:bindBossHealth(read)
    local boss=self.boss
    local last=boss.hp
    boss.hp=nil
    setmetatable(boss,{__index=function(_,key)
        if key=="hp" then
            local value=read()
            if value~=nil then last=math.max(0,math.ceil(value)) end
            return last
        end
    end})
    self.nativeHealth=true
end

function Battle:releaseBossHealth()
    if not self.nativeHealth then return end
    local boss=self.boss
    local last=boss.hp
    setmetatable(boss,nil)
    boss.hp=last
    self.nativeHealth=nil
end


local function canPay(actor,move)
    return (move.cost or 0)<=actor.killingIntent+1e-7
end

function Battle:shieldAllows(side,move)
    if move.needsShield==nil and not move.guard then return true end
    local actor=self[side]
    local skills=actor.monster.skills
    local held=skills[#skills] and skills[#skills].guard~=nil and actor.shieldHealth~=0 or false
    if held and side=="boss" and self.bossCanGuard then held=self.bossCanGuard() end
    return held==(move.guard~=nil or move.needsShield==true)
end

function Battle:barrageCooldown(side)
    local remaining=(self[side].barrageReady or 0)-(self.round-1)*ROUND_SECONDS
    return math.max(0,math.ceil(remaining/ROUND_SECONDS))
end

function Battle:basicMove(side)
    local actor=self[side]
    local monster=actor.monster
    if self:shieldAllows(side,monster.attack) and self:barrageCooldown(side)==0 then return monster.attack end
    for slot,move in ipairs(monster.skills) do
        if not move.guard and not move.grab and self:shieldAllows(side,move) then
            return setmetatable({id="normal",cost=0,heavyCombo=false,directHealthScale=BASIC_HIT_HEALTH_SCALE},{__index=move}),slot
        end
    end
end

function Battle:fogCooldown(side)
    return IceFog.cooldown(self[side],self.round,ROUND_SECONDS)
end

function Battle:skillCooldown(side,move)
    if move.fog then return self:fogCooldown(side) end
    if move.flower then
        local remaining=(self[side].flowerReady or 0)-(self.round-1)*ROUND_SECONDS
        return math.max(0,math.ceil(remaining/ROUND_SECONDS))
    end
    return 0
end

local function moveFor(battle, side, command)
    local actor = battle[side]
    local move
    local item
    if command.kind == "attack" then
        move = battle:basicMove(side)
    elseif command.kind == "skill" then
        move = actor.monster.skills[command.slot]
        if move and (actor.monster.attack.needsShield~=nil or actor.monster.attack.ground) then
            local basic,slot=battle:basicMove(side)
            if command.slot==slot then return {side=side,kind="attack",move=basic} end
        end
    elseif command.kind == "item" and side == "player" then
        item = battle.items[command.slot]
        if not item or item.remaining <= 0 then
            return nil, "item_unavailable"
        end
        move = item.definition
    end
    if not move then
        return nil, "invalid_action"
    end
    if not battle:shieldAllows(side,move) then
        if move.guard then return nil,"unavailable_guard" end
        return nil,move.needsShield and "requires_shield" or "requires_broken_shield"
    end
    if battle:skillCooldown(side,move)>0 then return nil,move.fog and "fog_cooldown" or "flower_cooldown" end
    if not canPay(actor,move) then
        return nil, "insufficient_killing_intent"
    end
    -- 固定值与百分比都算「有回复效果」
    local hasHeal = (move.heal or 0) > 0 or (move.healPercent or 0) > 0
    if item and not (move.sustain or move.selfFireShare or actor.monster.gear and (actor.monster.gear.breakDrinkSeconds
        or battle.drinkCharm and actor.monster.gear.drinkCharmRank)
        or hasHeal and actor.hp < actor.monster.maxHp
        or (move.restoreKillingIntent or 0) > 0 and actor.killingIntent < actor.monster.maxKillingIntent) then
        return nil, "no_recovery_needed"
    end
    return { side = side, kind = command.kind, slot = command.slot, move = move, item = item }
end

-- 伤害结算：
--   解包招式带的是倍率（PhysicalDamage），实际伤害 = 倍率 × 出招者攻击力。
--   旧的手写测试招式仍然带 damage 字段，直接取用，保持兼容。
local function resolveDamage(actor, move)
    if move.mult then
        if move.mult == 0 then return 0 end
        local power = actor.monster.attackPower or 10
        return math.max(1, math.floor(move.mult * power))
    end
    return move.damage or 0
end

local function gear(fighter,key)
    return fighter.monster.gear and fighter.monster.gear[key] or 0
end

local function restartNaturalQi(fighter,now)
    if not fighter.monster.naturalQiRate or fighter.breakRecovery then return end
    local delay=fighter.monster.naturalQiDelay*(1-gear(fighter,"qiDelayCut"))
    local previous=fighter.naturalQiRecovery
    fighter.naturalQiRecovery={start=math.max(previous and previous.start or 0,now+delay),credited=0}
end

local function advanceQiRecovery(fighter,now)
    local broken=fighter.breakRecovery
    local state=broken or fighter.naturalQiRecovery
    if not state then return end
    local maximum=fighter.monster.maxKillingIntent
    local elapsed=math.max(0,now-state.start)
    local progress
    if broken then
        progress=elapsed/fighter.monster.breakSeconds
    else
        progress=elapsed*fighter.monster.naturalQiRate*(1+gear(fighter,"qiRecoveryRate"))
    end
    local credit=math.floor(maximum*math.min(1,progress)*100+1e-7)/100
    if credit>state.credited then
        fighter.killingIntent=math.min(maximum,math.floor((fighter.killingIntent+credit-state.credited)*100+.5)/100)
        state.credited=credit
    end
    if progress>=1 or fighter.killingIntent>=maximum then
        if broken then fighter.breakRecovery,fighter.broken=nil,nil end
        fighter.naturalQiRecovery=nil
    end
end

local function ramp(value,low,high)
    return math.max(0,math.min(1,(value-low)/(high-low)))
end

-- The HUD groups damage over time, but the original passive receives each hit.
-- Keep one round of timestamps and replay them in combat-clock order. A later
-- UI event can describe a tick that preceded the current attack.
local function recordCombo(actor,now,times)
    if gear(actor,"comboDamage")==0 then return end
    actor.combo=actor.combo or {hits={},recent={},trigger=-math.huge}
    local hits=actor.combo.hits
    if times then
        for _,t in ipairs(times) do hits[#hits+1]=t end
    else hits[#hits+1]=now end
end

local function comboAt(actor,target,start,now,commit,poisonHits)
    local bonus=gear(actor,"comboDamage")
    if bonus==0 then return 0 end
    local state=actor.combo or {hits={},recent={},trigger=-math.huge}
    local hits={table.unpack(state.hits)}
    -- Include already-due pulses while their damage still awaits a grouped HUD event.
    local function pending(effect,first,step,last)
        if effect.source~=actor then return end
        for i=0,last-1 do
            local t=first+i*step
            if t>now+1e-7 then break end
            if t>=start-1e-7 then hits[#hits+1]=t end
        end
    end
    if target then
        for _,burn in ipairs(target.chaosBurns or {}) do pending(burn,burn.nextAt,.2,burn.left) end
        local burn=target.drinkBurn
        if burn then pending(burn,burn.nextTick,.2,burn.left) end
        if poisonHits then table.move(poisonHits,1,#poisonHits,#hits+1,hits) end
    end
    table.sort(hits)
    local recent={table.unpack(state.recent)}
    local trigger=state.trigger
    local cooldown=bonus==.15 and 5 or 4
    for _,t in ipairs(hits) do
        if t>now+1e-7 then break end
        if t>=trigger+cooldown-1e-7 then
            while recent[1] and recent[1]<t-1-1e-7 do table.remove(recent,1) end
            recent[#recent+1]=t
            if #recent==3 then trigger=t;recent={} end
        end
    end
    if commit and actor.combo then
        while recent[1] and recent[1]<now-1-1e-7 do table.remove(recent,1) end
        state.hits,state.recent,state.trigger={},recent,trigger
    end
    return now<trigger+2-1e-7 and bonus or 0
end

local function fanMultiplier(actor,move)
    return 1+gear(actor,"motionFan")*math.min(1,(move.travelCm or 0)/2000)
end

local function sheathResistance(target,now)
    local window=target.monster.gear and target.monster.gear.weaponSwitchWindow
    return window and now<window.expires and window.bonus or 0
end

local function strikeDamage(actor,target,move,physicalFraction,now,frontGuard,spentCombo)
    local bleed=(actor.nearbyBleed or now and Bleeding.active(target,now)) and gear(actor,"nearbyBleed") or 0
    local at = move.impactSeconds or 0
    local start=now and now-math.min(ROUND_SECONDS,at)
    local charged=gear(actor,"chargedHit")
    local poisonHits
    if now and target.hp>1 and (target.drinkPoison or target.poisonDoses)
        and (charged>0 or gear(actor,"comboDamage")>0) then
        poisonHits={}
        Drink.pendingPoisonHits(target,actor,start,now,poisonHits)
    end
    local combo=now and comboAt(actor,target,start,now,false,poisonHits) or 0
    local fan=fanMultiplier(actor,move)
    local physical = resolveDamage(actor,move)*(1+bleed+combo)*fan
    local reinforced=(target.armorHealth or 0)>0
    local fire=(move.fire or 0)*(1+gear(actor,"fireDamage"))*(1-gear(target,"fireResist"))
    local toxin=(move.toxin or 0)*(1-gear(target,"poisonResist"))
    if toxin>0 then
        local resistance=(target.monster.poisonResistances or {}).damage or 0
        if target.nativeToxinFactor then
            toxin=toxin*target.nativeToxinFactor()
        else
            local phase=now and math.max(1,Drink.poisonPhase(target,now)) or 1
            toxin=toxin*Drink.toxinDamageFactor(resistance,(phase-1)*.2)
        end
    end
    if reinforced then fire,toxin=0,0 end
    local power=actor.monster.attackPower or 10
    local chaos=power*(move.chaos or 0)
    local ice=(move.ice or 0)*(1-gear(target,"iceResist"))
    if target.monster.frostResistances then ice=ice*math.max(0,1-(target.monster.frostResistances.ice or 0)) end
    local lightning=(move.lightning or 0)*(1-gear(target,"thunderResist"))
    if target.monster.lightningResistances then lightning=lightning*math.max(0,1-target.monster.lightningResistances.damage) end
    if reinforced then lightning=lightning*1.5 end
    local elementalBonus=1+gear(actor,"elemental")+bleed+combo
    lightning=power*lightning*elementalBonus*fan
    local elemental=lightning+power*((fire+ice)*elementalBonus+toxin)*fan
        +chaos*(frontGuard and .25 or 1)
    if physical == 0 and elemental == 0 then return 0, false end
    local bonus, multiplier = gear(actor,"damage"), 1
    if move.weaponBonus then bonus=bonus+gear(actor,move.weaponBonus) end
    if spentCombo then bonus=bonus+gear(actor,"spentComboDamage") end
    local execution=actor.monster.gear and actor.monster.gear.executionWindow
    if execution and now<execution.expires then bonus=bonus+execution.bonus end
    local parry=actor.monster.gear and actor.monster.gear.perfectGuardWindow
    if parry and now<parry.expires then bonus=bonus+parry.bonus end
    if target.broken then bonus=bonus+gear(actor,"brokenDamage") end
    if target.mounted then bonus=bonus+gear(actor,"mountedDamage") end
    if target.attacking then bonus=bonus+gear(actor,"attackingBonus") end
    if target.capsuleDistance and target.capsuleDistance>=600 then bonus=bonus+gear(actor,"distanceDamage") end
    if gear(actor,"lowHealthDamage")>0 then
        bonus=bonus+gear(actor,"lowHealthDamage")*(1-ramp(actor.hp/actor.monster.maxHp,.2,.8))
    end
    if gear(actor,"lowQiDamage")>0 and actor.monster.maxKillingIntent>0 then
        bonus=bonus+gear(actor,"lowQiDamage")*(1-ramp(actor.killingIntent/actor.monster.maxKillingIntent,.1,.9))
    end
    if now and charged>0 then
        local latest=math.max(actor.lastHitAt or 0,poisonHits and poisonHits[#poisonHits] or 0)
        bonus=bonus+charged*ramp(now-latest,1,4)
    end
    for _,effect in ipairs(actor.medicineEffects) do
        if at < effect.seconds then
            local p = effect.definition.sustain
            bonus = bonus + (p.damageBonus or 0)
            if p.fullHealthMultiplier and actor.hp == actor.monster.maxHp then
                multiplier = multiplier * p.fullHealthMultiplier
            end
        end
    end
    local taken = (target.broken and 1 or 1-gear(target,"unbrokenResist"))*((target.monster.gear or {}).taken or 1)
    taken=taken*(1-sheathResistance(target,now))
    if gear(target,"healthyResist")>0 then
        taken=taken*(1-gear(target,"healthyResist")*ramp(target.hp/target.monster.maxHp,.1,.9))
    end
    if move.shieldImpact=="projectile" then taken=taken*(1-gear(target,"rangedResist")) end
    for _,effect in ipairs(target.medicineEffects) do
        if at < effect.seconds then
            local p = effect.definition.sustain
            if p.ghost then return 0, true end
            elemental = elemental * (p.elementalTakenMultiplier or 1)
            lightning = lightning * (p.elementalTakenMultiplier or 1)
            chaos = chaos * (p.elementalTakenMultiplier or 1)
            taken = taken * (p.takenDamageMultiplier or 1)
        end
    end
    local endure=gear(target,"endureSeconds")
    if now and endure>0 and now-(target.lastDamageAt or 0)>=endure then return 0,false,true end
    local outgoing = math.floor((physical*(physicalFraction or 1) + elemental) * (1 + bonus) * multiplier + 1e-7)
    local scale=(1+bonus)*multiplier*taken
    local damage=math.max(1,math.floor(outgoing*taken+1e-7))
    local fanFraction
    if fan>1 then
        -- Preserve the original rounding of the unboosted strike. Carry only
        -- the fan's fractional HP, so a sequence of short steps still adds up.
        local untyped=chaos*(frontGuard and .25 or 1)
        local eligible=(physical*(physicalFraction or 1)+elemental-untyped)/fan
        local base=math.floor((eligible+untyped)*(1+bonus)*multiplier+1e-7)
        local extra=eligible*(fan-1)*scale+(target.fanDamageFraction or 0)
        local whole=math.floor(extra+1e-7)
        damage=math.max(1,math.floor(base*taken+1e-7))+whole
        fanFraction=math.max(0,extra-whole)
    end
    if physicalFraction==0 and elemental==0 then damage=0 end
    return damage, false, false, physical*scale, chaos*scale, lightning*scale, fanFraction
end

-- 保留普通攻击的基础概率，其他出招按原版 AI 权重在付得起的招式中抽取。
function Battle:chooseBossAction()
    local available, total = {}, 0
    local _,basicSlot=self:basicMove("boss")
    for slot, skill in ipairs(self.boss.monster.skills) do
        local weight=skill.weight or 1
        if slot~=basicSlot and weight>0 and self:skillCooldown("boss",skill)==0 and canPay(self.boss,skill) and self:shieldAllows("boss",skill) then
            total=total+weight
            available[#available+1]={slot=slot,limit=total}
        end
    end
    if #available == 0 or math.random() < 0.4 then
        return { kind = "attack" }
    end
    local roll=math.random(total)
    for _,candidate in ipairs(available) do
        if roll<=candidate.limit then return {kind="skill",slot=candidate.slot} end
    end
end

local function electrifiedMeterAt(state,limit,now)
    return math.max(0,state.meter-math.max(0,now-state.lastHit-3)*limit/60)
end

local function thunderMeter(target,now)
    local state=target.thunder
    if not state then return 0 end
    local rate=math.max(60,.05*target.monster.inflictionMax)
    return math.max(0,state.meter-rate*math.max(0,now-state.decayAt))
end

function Battle:thunderPercent(target,impact)
    local now=(self.round-1)*ROUND_SECONDS+math.min(ROUND_SECONDS,impact or 0)
    local meter=thunderMeter(target,now)
    if target.hp>0 and meter>0 then return math.ceil(100*meter/target.monster.inflictionMax) end
end

local function chargeThunder(battle,actor,target,side,strength,now,impact)
    local limit=target.monster.inflictionMax or 0
    if limit<=0 then return end
    local state=target.thunder or {meter=0,decayAt=now}
    -- Duel commands can have overlapping animation timestamps.
    now=math.max(now,state.lastAt or now)
    local meter=thunderMeter(target,now)
    local dose=strength*(actor.monster.nativeAttack or 0)*3*(1-gear(target,"thunderResist"))
    for _,effect in ipairs(actor.medicineEffects) do
        if impact<effect.seconds then dose=dose*(effect.definition.sustain.outgoingAccumulationMultiplier or 1) end
    end
    for _,effect in ipairs(target.medicineEffects) do
        if impact<effect.seconds then dose=dose*(effect.definition.sustain.elementalTakenMultiplier or 1) end
    end
    if dose>0 then
        meter=math.min(limit,meter+dose)
        state.decayAt=now+3
    else
        state.decayAt=math.max(state.decayAt,now)
    end
    state.meter,state.lastAt=meter,now
    target.thunder=state
    local chance=-.2+.9*meter/limit
    if chance>0 and not target.pendingThunder and (battle.thunderRoll or math.random)()<chance then
        state.meter=math.max(0,meter-.3*limit)
        target.pendingThunder={at=now+.2,actor=actor,side=side}
    end
end

function Battle:electrifiedStatus(fighter,impact)
    if fighter==self.boss and self.bossElectrifiedStatus then return self.bossElectrifiedStatus() end
    local state=fighter.electrified
    if not state or fighter.hp<=0 then return end
    local now=(self.round-1)*ROUND_SECONDS+math.min(ROUND_SECONDS,impact or 0)
    if now<(state.activeUntil or 0) then return {active=true} end
    local limit=fighter.monster.inflictionMax
    local meter=electrifiedMeterAt(state,limit,now)
    local resistant=now<(state.resistUntil or 0)
    if meter>0 or resistant then
        return {percent=math.min(99,math.ceil(100*meter/limit)),resistant=resistant}
    end
end

local function frostMeter(state,now)
    return math.max(0,state.meter-80*math.max(0,now-state.decayAt))
end

-- The native monster frost-damage curve uses cubic interpolation and
-- unweighted tangents. Constant extrapolation applies outside its three keys.
local function frostDamageFactor(ratio)
    if ratio<=.15 then return 0 end
    if ratio>=.9 then return 1 end
    local left,right,a,b,slopeA,slopeB=.15,.3,0,.05,.9621067,.077390425
    if ratio>.3 then left,right,a,b,slopeA,slopeB=.3,.9,.05,1,.077390425,1.4961283 end
    local width=right-left
    local t=(ratio-left)/width
    local u=1-t
    return u*u*((1+2*t)*a+t*width*slopeA)+t*t*((3-2*t)*b-u*width*slopeB)
end

function Battle:frostStatus(target,impact)
    local state=target.frost
    if not state or target.hp<=0 then return end
    local now=(self.round-1)*ROUND_SECONDS+math.min(ROUND_SECONDS,impact or 0)
    if now<(state.activeUntil or 0) then return {label="冰冻中"} end
    local resistant=now<(state.resistUntil or 0)
    local meter=frostMeter(state,now)
    if meter>0 then
        return {label=resistant and "冰冻抗性 · 冰冻积累" or "冰冻积累",
            percent=math.floor(100*meter/target.monster.inflictionMax)}
    end
    if resistant then return {label="冰冻抗性"} end
end

function Battle:poisonPhase(fighter,impact)
    if fighter.hp<=0 then return 0 end
    return Drink.poisonPhase(fighter,(self.round-1)*ROUND_SECONDS+math.min(impact or 0,ROUND_SECONDS))
end

function Battle:flowerSeconds(side,impact)
    if not self.flowers then return end
    local now=(self.round-1)*ROUND_SECONDS+math.min(impact or 0,ROUND_SECONDS)
    for _,flower in ipairs(self.flowers) do
        if flower.targetSide==side and now>=flower.due-flower.definition.delay and now<flower.due then
            return math.ceil(flower.due-now)
        end
    end
end

local function snapshot(battle,impact)
    return {
        playerHp = battle.player.hp,
        playerQi = battle.player.killingIntent,
        playerFlower = battle:flowerSeconds("player",impact),
        bossFlower = battle:flowerSeconds("boss",impact),
        playerBurnTicks = battle.player.hp > 0 and battle.player.burn and battle.player.burn.remaining or 0,
        bossHp = battle.boss.hp,
        bossQi = battle.boss.killingIntent,
        playerElectrified = battle:electrifiedStatus(battle.player,impact),
        bossElectrified = battle:electrifiedStatus(battle.boss,impact),
        playerPoison = battle:poisonPhase(battle.player,impact),
        bossPoison = battle:poisonPhase(battle.boss,impact),
        playerFrost = battle:frostStatus(battle.player,impact),
        bossFrost = battle:frostStatus(battle.boss,impact),
        playerThunder = battle:thunderPercent(battle.player,impact),
        bossThunder = battle:thunderPercent(battle.boss,impact),
    }
end

function Battle:refillAfterKill(events)
    local refilled
    for _,item in pairs(self.items) do
        if item.definition.refillOnKill and item.remaining==0 and item.definition.remaining>0 then
            item.remaining=1
            refilled=item.definition.name
            if events then
                events[#events+1]={side="player",kind="item_refill",moveName=refilled,remaining=1,snapshot=snapshot(self)}
            end
        end
    end
    return refilled
end

-- Freeze the remaining buff durations before advancing any bottle. Their
-- order in medicineEffects depends on which one the player drank first.
local function recoveryWindows(effects)
    local windows={}
    for _,effect in ipairs(effects) do
        local factor=effect.definition.sustain.qiMultiplier
        if factor and effect.multiplierSeconds>0 then
            windows[#windows+1]={seconds=effect.multiplierSeconds,factor=factor}
        end
    end
    return windows
end

local function weightedSeconds(elapsed,windows)
    local at,total=0,0
    while at<elapsed do
        local boundary,factor=elapsed,1
        for _,w in ipairs(windows) do
            if w.seconds>at then
                boundary=math.min(boundary,w.seconds)
                factor=factor*w.factor
            end
        end
        total=total+(boundary-at)*factor
        at=boundary
    end
    return total
end

local function advanceEffect(battle, effect, seconds, windows, events)
    local actor=battle.player
    local p=effect.definition.sustain
    local elapsed=math.min(seconds,effect.seconds)
    local healing, restoredQi = 0, 0
    if p.healPerSecond and effect.healSeconds > 0 then
        local healingSeconds = math.min(elapsed, effect.healSeconds)
        effect.healSeconds = effect.healSeconds - healingSeconds
        local amount = effect.healFraction + healingSeconds*p.healPerSecond*actor.monster.maxHp*(1+gear(actor,"healing"))
        local whole = math.floor(amount + 0.0000001)
        effect.healFraction = amount - whole
        healing = math.min(whole, actor.monster.maxHp - actor.hp)
        actor.hp = actor.hp + healing
    end
    if p.qiPerSecond then
        local rate=p.qiPerSecond * actor.monster.maxKillingIntent * (1+gear(actor,"qiRecoveryRate"))
        local amount = effect.qiFraction + weightedSeconds(elapsed,windows) * rate
        local whole = math.floor(amount + 0.0000001)
        effect.qiFraction = amount - whole
        restoredQi = math.min(whole, actor.monster.maxKillingIntent - actor.killingIntent)
        actor.killingIntent = actor.killingIntent + restoredQi
        if restoredQi>0 and not actor.breakRecovery then actor.broken=nil end
    end
    effect.seconds = effect.seconds - elapsed
    if effect.multiplierSeconds then effect.multiplierSeconds = math.max(0,effect.multiplierSeconds-elapsed) end
    if healing > 0 or restoredQi > 0 then
        events[#events + 1] = {
            side = "player", kind = "medicine_tick", moveName = effect.definition.name,
            healing = healing, killingIntentChange = restoredQi, snapshot = snapshot(battle),
        }
    end
end

function Battle:hasLivingPartner()
    for _,member in ipairs(self.team) do
        if member.hp>0 then return true end
    end
    return false
end

local function checkPlayerTeam(battle)
    if not battle:hasLivingPartner() then battle.winner="boss" end
end

local function interruptRecovery(battle, seconds, events)
    local effects=battle.player.medicineEffects
    local name
    for index=#effects,1,-1 do
        local effect=effects[index]
        local period=effect.definition.sustain.interruptPeriod
        if period then
            local ticks=math.floor(seconds/period+1e-7)
            local elapsed=math.min(effect.seconds,ticks*period)
            advanceEffect(battle,effect,elapsed,recoveryWindows(effects),events)
            if effect.seconds>0 then name=effect.definition.name end
            table.remove(effects,index)
        end
    end
    return name
end

local function fireTaken(actor, at)
    if (actor.armorHealth or 0)>0 then return 0 end
    local factor=(1-gear(actor,"fireResist"))*((actor.monster.gear or {}).taken or 1)
    for _,effect in ipairs(actor.medicineEffects) do
        if effect.seconds > at then
            local p=effect.definition.sustain
            factor=factor*(p.elementalTakenMultiplier or 1)*(p.takenDamageMultiplier or 1)
        end
    end
    return factor
end

local function burnDamage(battle, raw, events, at, ticks)
    local actor=battle.player
    local burn=actor.burn
    local amount=raw+burn.fraction
    local whole=math.floor(amount+1e-7)
    burn.fraction=math.max(0,amount-whole)
    local interrupted
    if whole>0 then interrupted=interruptRecovery(battle,at,events) end
    burn.remaining=burn.remaining-(ticks or 0)
    if whole==0 then return end
    local loss=math.min(actor.hp,whole)
    actor.hp=actor.hp-loss
    if loss>0 then actor.lastDamageAt=(battle.round-1)*ROUND_SECONDS+at end
    events[#events+1]={kind="burn",side="player",selfDamage=loss,interrupted=interrupted,snapshot=snapshot(battle)}
    checkPlayerTeam(battle)
end

local function tickMedicine(battle, events)
    local actor = battle.player
    if battle.winner or battle.phaseEnded or actor.hp <= 0 then return end
    local effects = actor.medicineEffects
    local seconds = ROUND_SECONDS
    if actor.burn then
        local burn=actor.burn
        -- The drink takes about half a second; 22 of the 25 ticks land before
        -- the next command. Keep the final three on this same companion.
        local ticks=math.min(burn.remaining,22)
        local first=burn.remaining==25 and .7 or .1
        local total=0
        for i=1,ticks do
            total=total+burn.initial*(burn.dotShare or 1)/25*fireTaken(actor,first+(i-1)*.2)
        end
        burnDamage(battle,total,events,first,ticks)
        if burn.remaining==0 or actor.hp==0 then actor.burn=nil end
        if actor.hp==0 then return end
    end
    local windows = recoveryWindows(effects)
    for index = #effects, 1, -1 do
        local effect = effects[index]
        advanceEffect(battle,effect,seconds,windows,events)
        if effect.seconds <= 0 then table.remove(effects, index) end
    end
end

-- Store the meter at the last successful hit. Decay begins after three quiet
-- seconds. Absolute duel time also accounts for turns spent on the bench.
local function accumulateElectrified(actor,target,move,round)
    local base = (move.electrified or 0)*(actor.monster.nativeAttack or 0)*(1-gear(target,"thunderResist"))
    local limit = target.monster.inflictionMax or 0
    if base <= 0 or limit <= 0 then return end
    local impact = math.min(ROUND_SECONDS,move.impactSeconds or 0)
    local now = (round-1)*ROUND_SECONDS + impact
    local state = target.electrified or {meter=0, lastHit=now}
    if now < (state.activeUntil or 0) then return end
    if now < (state.resistUntil or 0) then base=base*.5 end
    for _,effect in ipairs(actor.medicineEffects) do
        if impact < effect.seconds then
            base=base*(effect.definition.sustain.outgoingAccumulationMultiplier or 1)
        end
    end
    for _,effect in ipairs(target.medicineEffects) do
        if impact < effect.seconds then
            base=base*(effect.definition.sustain.elementalTakenMultiplier or 1)
        end
    end
    state.meter = electrifiedMeterAt(state,limit,now)+base
    state.lastHit = now
    target.electrified = state
    if state.meter >= limit then
        state.meter, state.activeUntil, state.resistUntil = 0, now+3, now+60
        return 0,true
    end
    return state.meter,false
end

local function accumulateFrost(actor,target,strength,now,impact)
    local limit=target.monster.inflictionMax or 0
    if limit<=0 or strength<=0 then return end
    local resist=target.monster.frostResistances or {}
    local dose=strength*(1+gear(actor,"frostAmplification"))*math.max(0,1-(resist.buildup or 0))
    for _,effect in ipairs(actor.medicineEffects) do
        if impact<effect.seconds then dose=dose*(effect.definition.sustain.outgoingAccumulationMultiplier or 1) end
    end
    for _,effect in ipairs(target.medicineEffects) do
        if impact<effect.seconds then dose=dose*(effect.definition.sustain.elementalTakenMultiplier or 1) end
    end
    if dose<=0 then return end
    local state=target.frost or {meter=0,lastHit=now,decayAt=now}
    now=math.max(now,state.lastHit,state.processedAt or now)
    if now<(state.activeUntil or 0) then return end
    if now<(state.resistUntil or 0) then dose=dose*.5 end
    state.meter=frostMeter(state,now)+dose
    state.lastHit=now
    state.nextTick=state.nextTick or now
    state.slowPeak=state.meter/limit
    -- Native trials at 2.5%, 5%, 10%, 15% and 20% delayed decay by
    -- 2, 2.5, 3.5, 4.5 and 5.5 seconds respectively.
    state.decayAt=now+1.5+math.min(4,20*dose/limit)
    target.frost=state
    if state.meter>=limit then
        local duration=5*math.max(0,1-(resist.duration or 0))*(1-gear(target,"iceResist"))
        state.meter,state.activeUntil,state.resistUntil=0,now+duration,now+90
        state.nextTick,state.slowPeak=nil,nil
        if duration<=0 then state.activeUntil=nil end
    end
end

local function advanceFrost(battle,now,events)
    if battle.phaseEnded or battle.winner then return end
    for _,side in ipairs({"player","boss"}) do
        local target=battle[side]
        local state=target.frost
        if state and state.nextTick and target.hp>0 and (side=="player" or not (battle.nativeHealth or battle.nativeHit)) then
            local loss=target.frostFraction or 0
            local base=target.monster.maxHp*.001+5*(target.monster.healthLevelScale or 1)
            local firstDamage,lastHit
            while state.nextTick and state.nextTick<=now+1e-7 do
                local at=state.nextTick
                local meter=frostMeter(state,at)
                if meter<=0 then state.nextTick=nil
                else
                    local tick=base*frostDamageFactor(meter/target.monster.inflictionMax)
                    if tick>0 then
                        loss=loss+tick
                        lastHit=at
                        if loss>=1 and not firstDamage then firstDamage=at end
                    end
                    state.nextTick=at+.2
                end
            end
            state.processedAt=math.max(state.processedAt or now,now)
            local whole=math.floor(loss)
            target.frostFraction=loss-whole
            local damage=math.min(whole,math.max(0,target.hp-1))
            if damage>0 then
                local start=(battle.round-1)*ROUND_SECONDS
                local impact=math.max(0,lastHit-start)
                local interrupted=side=="player" and interruptRecovery(battle,math.max(0,firstDamage-start),events)
                target.hp=target.hp-damage
                target.lastDamageAt=lastHit
                events[#events+1]={kind="frost_tick",side=side,damage=damage,interrupted=interrupted,
                    snapshot=snapshot(battle,impact)}
            end
        end
    end
end

local function strikePressure(actor,target,move,now)
    local bonus=gear(actor,"pressure")
    if move.heavyCombo then bonus=bonus+gear(actor,"heavyComboPressure") end
    local nativeLoss = (move.pressure or 0)*(actor.monster.pressure or 0)*(1+bonus)
    if target.attacking then nativeLoss=nativeLoss*(1+gear(actor,"attackingBonus")) end
    if move.shieldImpact=="projectile" then nativeLoss=nativeLoss*(1-gear(target,"rangedResist")) end
    for _,effect in ipairs(actor.medicineEffects) do
        if (move.impactSeconds or 0) < effect.seconds then
            nativeLoss = nativeLoss * (effect.definition.sustain.pressureMultiplier or 1)
        end
    end
    for _,effect in ipairs(target.medicineEffects) do
        if (move.impactSeconds or 0) < effect.seconds then
            nativeLoss = nativeLoss * (effect.definition.sustain.takenPressureMultiplier or 1)
        end
    end
    local resist=(target.monster.impactStanceResist or 0)+(IceFog.protects(target,now) and .2 or 0)
    return nativeLoss*(1-resist)
end

local function medicineLocksQi(fighter,at)
    return fighter.qiLockStart and at>=fighter.qiLockStart and at<fighter.qiLockUntil
end

local execute

local function advanceThunder(battle,untilTime,events)
    while not battle.winner and not battle.phaseEnded and battle.player.hp>0 and battle.boss.hp>0 do
        local target=battle.player
        local nextHit=target.pendingThunder
        local other=battle.boss.pendingThunder
        if other and (not nextHit or other.at<nextHit.at) then target,nextHit=battle.boss,other end
        if not nextHit or nextHit.at>untilTime+1e-7 then return end
        target.pendingThunder=nil
        execute(battle,{side=nextHit.side,actor=nextHit.actor,kind="thunder_hit",move={
            name="落雷",mult=0,lightning=.6,
            impactSeconds=math.max(0,nextHit.at-(battle.round-1)*ROUND_SECONDS)}},events)
    end
end

local function bloodLoss(battle,side,source,target,amount,now,kind,events)
    if (target.armorHealth or 0)>0 then return end
    -- A small bleed is based on its source's attack. The burst already uses
    -- the recipient's own max HP. Convert only the former before accumulation.
    if side=="boss" and kind=="bleed_tick" then amount=amount*(battle.companionDamageScale or 1) end
    if side=="player" and battle.readBossState and gear(source,"nearbyBleed")>0 then
        battle.readBossState(target,source.monster.gear)
    end
    local attacking=target.attacking or target.windup and now>=target.windup and now<=target.recovery
    local vulnerable=target.nativeBloodAmp or attacking and (kind=="bleed_tick" or Bleeding.active(target,now))
    local loss,applied=Bleeding.loss(source,target,amount,vulnerable)
    if loss==0 and kind=="bleed_tick" then
        if applied>0 then recordCombo(source,now) end
        return
    end
    local before=#events
    local e=execute(battle,{side=side,actor=source,kind=kind,move={name=kind=="bleed_tick" and "流血" or "大出血",
        statusLoss=loss,impactSeconds=now-(battle.round-1)*ROUND_SECONDS}},events)
    local previous=events[before]
    if e and previous and kind=="bleed_tick" and previous.kind==kind and previous.side==side and #events==before+1 then
        previous.damage=previous.damage+e.damage
        previous.snapshot=e.snapshot
        previous.interrupted=previous.interrupted or e.interrupted
        events[#events]=nil
    end
end

local function advanceBleeding(battle,now,events)
    while not battle.phaseEnded and not battle.winner and battle.player.hp>0 and battle.boss.hp>0 do
        local bossTick,bossIndex=Bleeding.nextTick(battle.boss,now)
        local playerTick,playerIndex=Bleeding.nextTick(battle.player,now)
        if not bossTick and not playerTick then return end
        local side,target,stack,index="player",battle.boss,bossTick,bossIndex
        if playerTick and (not bossTick or playerTick.nextAt<bossTick.nextAt) then
            side,target,stack,index="boss",battle.player,playerTick,playerIndex
        end
        local source,amount,at=Bleeding.consume(target,stack,index)
        bloodLoss(battle,side,source,target,amount,at,"bleed_tick",events)
    end
end

local function drinkHit(battle,events,source,move)
    if battle.phaseEnded or battle.winner or battle.boss.hp<=0 then return 0 end
    local event=execute(battle,{side="player",kind="drink_hit",actor=source,move=move},events)
    return event and event.damage or 0
end

local function drinkSelfLoss(battle,events,amount,name,at,nonlethal)
    local actor=battle.player
    local loss=math.min(math.max(0,actor.hp-(nonlethal and 1 or 0)),amount)
    if loss<=0 then return end
    local interrupted=interruptRecovery(battle,at,events)
    actor.hp=actor.hp-loss
    actor.lastDamageAt=math.max(actor.lastDamageAt or 0,(battle.round-1)*ROUND_SECONDS+at)
    events[#events+1]={side="player",kind="drink_self",moveName=name,selfDamage=loss,
        interrupted=interrupted,snapshot=snapshot(battle,at)}
    checkPlayerTeam(battle)
end

local function insideGround(point,center,radius)
    return point and center and (point.X-center.X)^2+(point.Y-center.Y)^2<=radius^2
end

-- All six original spheres share a shrinking radius and rotate in world space.
-- Compare just the nearest petal, including the rounded ends of the target capsule.
local function petalContact(flower,age,point,capsule)
    if not point then return false end
    local def,spot=flower.definition,flower.spot
    local r,h=42,96
    if capsule then r,h=capsule.radius,capsule.height end
    local reach=def.petalRadius+r
    local orbit=def.orbitRadius*(1-age/def.delay)
    local x,y=point.X-spot.X,point.Y-spot.Y
    local distance=math.sqrt(x*x+y*y)
    if orbit>distance+reach then
        return false,(orbit-distance-reach)*def.delay/def.orbitRadius
    end
    if distance>orbit+reach then return false,def.delay-age end
    local elevation=(spot.Z or 0)+def.petalHeight-(point.Z or 0)
    local dz=math.max(0,r-elevation,elevation-(2*h-r))
    local sector=2*math.pi/def.petals
    local angle=(math.atan(y,x)-2*math.pi*def.orbitSpeed*age+sector/2)%sector-sector/2
    return distance^2+orbit^2-2*distance*orbit*math.cos(angle)+dz^2<=reach^2
end

local function advanceFlowers(battle,now,events)
    local flowers=battle.flowers
    local start=(battle.round-1)*ROUND_SECONDS
    local moving=false
    for _,event in ipairs(events) do
        if event.grab and event.grab.track and not event.evaded then moving=true;break end
    end
    while #flowers>0 and not battle.winner and not battle.phaseEnded do
        local index,when
        for i,field in ipairs(flowers) do
            local sample=math.min(field.due,field.nextAt)
            if not when or sample<when then index,when=i,sample end
        end
        if when>now then break end
        local field=flowers[index]
        local at=when-start
        local target=battle[field.targetSide]
        local def=field.definition
        local mult,name
        if when==field.due then
            table.remove(flowers,index)
            local point=battle.groundPosition(field.targetSide,at,events)
            if target.hp>0 and insideGround(point,field.spot,def.radius) then
                mult,name=def.mult,field.name
            end
        else
            local wait=(field.ready[target] or 0)-when
            if target.hp>0 and wait<=0 then
                local point=battle.groundPosition(field.targetSide,at,events)
                local hit,clearFor=petalContact(field,when-field.emitted,point,target.monster.capsule)
                wait=not moving and clearFor or 0
                if hit then
                    wait=def.interval
                    field.ready[target]=when+def.interval
                    mult,name=def.petalMult,"聚拢花瓣"
                end
            end
            -- A subsequent command can move or replace the target. Skip only
            -- the known-empty portion of this command on the 60 Hz timeline.
            field.nextAt=when+math.max(1,math.ceil(math.min(wait,now-when)*60))/60
        end
        if mult then
            execute(battle,{side=field.side,actor=field.source,kind="ground_hit",flowerTime=when,move={
                name=name,mult=mult,pressure=0,impactSeconds=at}},events)
        end
    end
    if #flowers==0 then battle.flowers=nil end
end

local function scaledContactDamage(damage,scale)
    if damage<=0 or scale==1 then return damage end
    return math.max(1,math.floor(damage*scale+.5))
end

execute=function(battle, action, events, command)
    local targetSide = action.side == "player" and "boss" or "player"
    local actor = action.actor or battle[action.side]
    local target = battle[targetSide]
    local incomingScale = targetSide=="player" and battle.companionDamageScale or 1
    local move = action.move
    if not action.actor and (action.kind=="skill" or action.kind=="attack") and not battle:shieldAllows(action.side,move) then
        events[#events+1]={side=action.side,kind="shield_interrupted",moveName=move.name,snapshot=snapshot(battle)}
        return
    end
    if action.side=="boss" and not canPay(actor,move) then
        action={side="boss",kind="attack",move=battle:basicMove("boss")}
        if not action.move then return end
        move=action.move
    end
    command=command or action
    local roundStart=(battle.round-1)*ROUND_SECONDS
    local authoredImpact=move.impactSeconds or 0
    local motion=action.motion
    if not motion and not action.actor and (action.kind=="attack" or action.kind=="skill") then
        motion=FrostMotion.clock(actor.frost,roundStart,move.hitWindows)
    end
    if motion then
        move=setmetatable({impactSeconds=FrostMotion.elapsed(motion,authoredImpact)},{__index=move})
    end
    local now=roundStart+math.min(ROUND_SECONDS,move.impactSeconds or 0)
    if battle.flowers and not action.actor then
        advanceFlowers(battle,now,events)
        if battle.phaseEnded or battle.winner or actor.hp<=0 or target.hp<=0 then return end
    end
    if action.kind~="thunder_hit" and (battle.player.pendingThunder or battle.boss.pendingThunder) then
        advanceThunder(battle,now,events)
        if battle.phaseEnded or battle.winner or actor.hp<=0 or target.hp<=0 then return end
    end
    local frozen=actor.frost and now<(actor.frost.activeUntil or 0)
    if battle.player.frost or battle.boss.frost then advanceFrost(battle,now,events) end
    if action.side=="boss" and not battle.nativeHealth and not frozen and move.pose and move.pose.start and move.pose.finish
        and not move.guard and not action.actor then
        local origin=now-(move.impactSeconds or 0)
        actor.windup=origin+FrostMotion.elapsed(motion,authoredImpact+move.pose.start-move.pose.impact)
        actor.recovery=origin+FrostMotion.elapsed(motion,authoredImpact+move.pose.finish-move.pose.impact)
    end
    if not move.statusLoss and (battle.player.bleeds or battle.boss.bleeds) then
        advanceBleeding(battle,now,events)
        if battle.phaseEnded or battle.winner or actor.hp<=0 or target.hp<=0 then return end
    end
    local cannotAct=not action.actor and not move.statusLoss and (action.kind=="skill" or action.kind=="attack")
        and (frozen or (action.side=="boss" and battle.bossFrozen and battle.bossFrozen()))
    if not cannotAct and actor.drinkOrbit and gear(actor,"comboDamage")>0 and battle.drinkEffects and
        (action.kind=="skill" or action.kind=="attack" or action.kind=="item") then
        battle.drinkEffects.advanceOrbit(battle,actor,function(source,hit) return drinkHit(battle,events,source,hit) end,
            math.min(ROUND_SECONDS,move.impactSeconds or 0))
        if battle.winner or battle.phaseEnded or target.hp<=0 then return end
    end
    advanceQiRecovery(actor,now)
    advanceQiRecovery(target,now)
    if cannotAct then
        events[#events+1]={side=action.side,kind="frozen",snapshot=snapshot(battle,move.impactSeconds)}
        return
    end
    if gear(battle.player,"nearbyBleed")>0 and battle.nearbyBleedActive then
        battle.player.nearbyBleed=battle.nearbyBleedActive()
    end
    if targetSide=="boss" and battle.readBossState then battle.readBossState(target,actor.monster.gear or {}) end
    if action.side=="player" and not canPay(actor,move) then
        events[#events+1] = {side="player",kind="skill_interrupted",moveName=move.name,snapshot=snapshot(battle)}
        return
    end
    if move.guard then actor.guard=move.guard end
    if move.ground then actor.barrageReady=roundStart+move.ground.cooldown end
    local bladeMissed,plantedFlower
    if move.flower then actor.flowerReady=roundStart+move.flower.cooldown end
    if move.flower and battle.groundPosition then
        local from=battle.groundPosition(action.side,0,events)
        local to=battle.groundPosition(targetSide,0,events)
        if from and to then
            local reach=move.flower.bladeMissDistance
            bladeMissed=(from.X-to.X)^2+(from.Y-to.Y)^2>=reach^2-1e-5
        end
        local aim=FrostMotion.elapsed(motion,move.flower.aimAt)
        local spot=battle.groundPosition(targetSide,aim,events)
        if spot then
            battle.flowers=battle.flowers or {}
            plantedFlower={side=action.side,targetSide=targetSide,source=actor,name=move.name,
                spot=spot,emitted=roundStart+aim,nextAt=roundStart+aim,ready={},
                due=roundStart+aim+move.flower.delay,definition=move.flower}
            table.insert(battle.flowers,plantedFlower)
            table.sort(battle.flowers,function(a,b) return a.due<b.due end)
        end
    end
    if move.fog then IceFog.cast(actor,now,roundStart) end
    if move.stanceLock and not action.actor and not (action.side=="boss" and battle.nativeHit) then
        actor.stanceLockStart=roundStart+FrostMotion.elapsed(motion,move.stanceLock[1])
        actor.stanceLockEnd=roundStart+FrostMotion.elapsed(motion,move.stanceLock[2])
    end
    if not actor.breakRecovery and (action.kind=="attack" or action.kind=="skill") then actor.broken=nil end
    local frontGuard=target.guard and move.shieldImpact and not action.fromBehind
    local reinforced=(target.armorHealth or 0)>0
    local armorContact=reinforced and move.shieldImpact~=nil
    local shield=frontGuard and resolveDamage(actor,move)>0 and target.guard
    -- The native direct-to-shield path applies a quarter of the physical hit to health.
    local damage,evaded,absorbed,physical,chaos,lightning,fanFraction
    local spentCombo=action.spentCombo or (move.heavyCombo and (move.cost or 0)>0 and not medicineLocksQi(actor,now))
    if bladeMissed then
        damage=0
    elseif move.statusLoss then
        damage=move.statusLoss
    else
        damage,evaded,absorbed,physical,chaos,lightning,fanFraction=strikeDamage(actor,target,move,armorContact and 0 or shield and .25,now,frontGuard,spentCombo)
        -- All contacts use the original command. Shield wear, status buildup and
        -- native support hits retain their own values.
        local hpScale=command.move.directHealthScale
        if hpScale and not command.actor then
            damage=scaledContactDamage(damage,hpScale)
            if lightning then lightning=lightning*hpScale end
        end
    end
    local armorBroken=false
    local armorWear=0
    if armorContact and physical and physical>0 then
        local profile=actor.monster.armorWear
        local rate=profile and (profile[move.shieldImpact] or profile.contact) or 1
        armorWear=math.min(target.armorHealth,physical*.35*rate*(1+gear(actor,"shieldDamage"))*incomingScale)
        target.armorHealth=target.armorHealth-armorWear
        armorBroken=target.armorHealth==0
        if armorBroken then
            target.armorBrokenAt=now
            -- The shattering contact empties stance before the original 3x
            -- physical burst lands. That burst receives the 1.5x broken-state
            -- multiplier and the attacker's equipped break-damage bonus.
            local burst=(actor.monster.nativeAttack or 0)*3*1.5*(1+gear(actor,"brokenDamage"))
            damage=damage+math.floor(burst+1e-7)
        end
    end
    if absorbed then target.lastDamageAt=now end
    -- Status ticks are already computed in the recipient's HP units.
    if not move.statusLoss then damage=scaledContactDamage(damage,incomingScale) end
    local interrupted
    if targetSide=="player" and damage>0 then
        interrupted=interruptRecovery(battle,move.impactSeconds or 0,events)
    end
    local beforeHit=target.hp
    if move.lethal and damage>0 then damage=beforeHit end
    damage = math.min(math.max(0,beforeHit-(move.nonlethal and 1 or 0)),damage)
    local pressure = damage > 0 and strikePressure(actor,target,move,now) or 0
    if shield then pressure=pressure*(1-gear(target,"guardPressureResist")) end
    local rawChaosPressure=(chaos or 0)>0 and (move.chaos or 0)*(actor.monster.nativeAttack or 0)*.5 or 0
    local chaosPressure=move.statusPressure or rawChaosPressure
    if medicineLocksQi(target,now) and not move.statusPressure then chaosPressure=0 end
    pressure=pressure+chaosPressure
    local nativeFinisher,appliedPressure
    local nativeShield=targetSide=="boss" and battle.nativeShield
    local shieldBefore=shield and nativeShield and nativeShield.read()
    local frost=damage>0 and not frontGuard and move.frost and move.frost*(actor.monster.nativeAttack or 0) or 0
    local statusPower=not frontGuard and not evaded and not absorbed and (damage>0 or not reinforced)
        and (actor.monster.nativeAttack or 0) or 0
    local poison=(move.poison or 0)*statusPower
    local paralysis=(move.electrified or 0)*statusPower
    local readParalysis=targetSide=="boss" and paralysis>0 and battle.bossElectrifiedStatus
    local priorParalysis=readParalysis and readParalysis()
    if targetSide=="boss" and battle.nativeHit and (damage>0 or poison>0 or paralysis>0 or move.statusPressure and pressure>0) then
        local thunder=damage>0 and not frontGuard and move.lightning and move.lightning*(actor.monster.nativeAttack or 0)*fanMultiplier(actor,move) or 0
        local elementalHit=math.min(damage,lightning or 0)
        damage, battle.phaseEnded, nativeFinisher,appliedPressure = battle.nativeHit(beforeHit,damage,pressure,chaosPressure,frost,thunder,elementalHit,poison,paralysis)
        if appliedPressure then pressure=math.max(0,pressure-chaosPressure)+math.min(chaosPressure,appliedPressure) end
    end
    local protectedStance=(reinforced or target.monster.shieldedStance and target.shieldHealth~=0) and not move.statusPressure
    if protectedStance then pressure=chaosPressure end
    local shieldBroke=false
    if shield and shield.durability and damage>0 and physical then
        -- The original direct hit uses 35% of physical damage, then routes
        -- 75% of that into durability. The accessory modifies this last value.
        local wear=physical*.35*.75*(1+gear(actor,"shieldDamage"))*incomingScale
        if nativeShield then
            if shieldBefore and shieldBefore>0 and not battle.phaseEnded and not nativeFinisher then
                shieldBroke=nativeShield.wear(shieldBefore,wear,shield.passiveClass)
            end
        elseif targetSide~="boss" or not battle.nativeHealth then
            local previous=target.shieldHealth or target.monster.maxHp*shield.durability
            target.shieldHealth=math.max(0,previous-wear)
            shieldBroke=target.shieldHealth==0
        end
        if shieldBroke then target.guard=nil end
    end
    if damage>0 or armorWear>0 then
        if fanFraction then target.fanDamageFraction=fanFraction end
        -- Grouped status damage is posted after its last actual contact.
        -- Chaos stacks can contribute timestamps in different orders.
        local contact=move.hitTimes and #move.hitTimes>0 and math.max(table.unpack(move.hitTimes)) or now
        actor.lastHitAt=math.max(actor.lastHitAt or 0,contact)
        target.lastDamageAt=math.max(target.lastDamageAt or 0,contact)
        recordCombo(actor,now,move.hitTimes)
    end
    local electrifiedMeter, electrifiedTriggered
    if readParalysis and not battle.phaseEnded and not nativeFinisher then
        local status=readParalysis()
        if status and not (priorParalysis and priorParalysis.active) then
            electrifiedMeter,electrifiedTriggered=status.meter,status.active
        end
    end
    local virtualTarget=targetSide=="player" or not (battle.nativeHit or battle.nativeHealth)
    local damagingHit=damage>0 and damage<beforeHit
    -- Explicit accumulation can land without any health damage.
    if damagingHit or (virtualTarget and beforeHit>0 and damage==0 and not evaded and not absorbed
        and not frontGuard and not reinforced and (move.electrified or move.poison)) then
        if virtualTarget then
            electrifiedMeter,electrifiedTriggered=accumulateElectrified(actor,target,move,battle.round)
        end
        if move.poison and virtualTarget and not frontGuard and not reinforced and battle.drinkEffects then
            Drink.queuePoison(target,actor,move.poison,now,actor.monster.nativeAttack or 0)
        end
    end
    if damagingHit then
        if (lightning or 0)>0 and not frontGuard and virtualTarget then
            local strength=action.kind=="thunder_hit" and 0 or move.lightning*fanMultiplier(actor,move)
            chargeThunder(battle,actor,target,action.side,strength,now,move.impactSeconds or 0)
        end
        if frost>0 and virtualTarget then
            accumulateFrost(actor,target,frost,now,move.impactSeconds or 0)
        end
    end
    local pressureDamage = 0
    local brokeGuard=false
    local spentPressure=0
    if (armorBroken or not protectedStance or pressure>0) and not target.breakRecovery and (damage > 0 or armorBroken or move.statusPressure) and target.killingIntent > 0 and (target.monster.nativeQi or 0) > 0
        and (move.statusPressure or not medicineLocksQi(target,now)) and target.monster.maxKillingIntent>0 then
        local scale=target.monster.maxKillingIntent/target.monster.nativeQi
        local locked=target.stanceLockStart and now>=target.stanceLockStart and now<target.stanceLockEnd
        local floor=locked and target.monster.maxKillingIntent*.01 or 0
        local available=math.max(0,target.killingIntent-floor)
        spentPressure=math.min(pressure,math.max(0,available-target.pressureRemainder)/scale)
        local units = math.min(available,spentPressure*scale + target.pressureRemainder)
        if armorBroken or shieldBroke and not target.monster.shieldedStance then units=target.killingIntent end
        -- With the combo-cost charm the command meter displays hundredths.
        -- Keep sub-display-unit pressure for the next hit in either mode.
        local fractionalLock=target.stanceLockStart and target.killingIntent%1~=0
        local precision=(target.monster.naturalQiRate or gear(target,"comboCostCut")>0 or locked or fractionalLock) and 100 or 1
        pressureDamage=math.min(available,math.floor(units*precision+1e-7)/precision)
        target.killingIntent=math.floor((target.killingIntent-pressureDamage)*precision+.5)/precision
        brokeGuard=pressureDamage>0 and target.killingIntent==0 and not target.monster.noStanceBreak
        if spentPressure>0 and not brokeGuard then restartNaturalQi(target,now) end
        target.pressureRemainder = target.killingIntent > 0 and math.max(0,units-pressureDamage) or 0
    end
    -- 回复支持固定值与百分比：血量动辄数万，固定几点等于没有
    local healAmount = move.heal or 0
    if move.healPercent then
        local fraction = move.healPercent
        if move.lowHpThreshold and actor.hp / actor.monster.maxHp <= move.lowHpThreshold then
            fraction = fraction + move.lowHpBonus
        end
        healAmount = actor.monster.maxHp*fraction
    end
    healAmount=math.floor(healAmount*(action.item and 1+gear(actor,"healing") or 1)+1e-7)
    local healing = math.min(actor.monster.maxHp - actor.hp, healAmount)
    if move.contactRecovery and damage>0 and actor.hp<actor.monster.maxHp and not action.actor then
        if action.side=="boss" and battle.nativeHealth then
            if battle.nativeContactRecovery then healing=battle.nativeContactRecovery(move.contactRecovery.effect) end
        else
            local raw=actor.monster.maxHp*move.contactRecovery.share+(actor.contactHealFraction or 0)
            local whole=math.floor(raw+1e-7)
            healing=math.min(actor.monster.maxHp-actor.hp,whole)
            actor.contactHealFraction=healing<actor.monster.maxHp-actor.hp and math.max(0,raw-whole) or 0
        end
    end
    local killingIntentBefore = actor.killingIntent

    if targetSide~="boss" or not battle.nativeHealth then target.hp=beforeHit-damage end
    if brokeGuard then
        target.naturalQiRecovery=nil
        IceFog.breakStance(target,now)
        target.broken=true
        if target.hp>0 and target.monster.breakSeconds then target.breakRecovery={start=now,credited=0} end
        if target.hp>0 and gear(target,"breakHeal")>0 then
            target.hp=math.min(target.monster.maxHp,target.hp+math.floor(target.monster.maxHp*gear(target,"breakHeal")))
        end
    end
    if healing>0 and (action.side~="boss" or not battle.nativeHealth) then actor.hp=actor.hp+healing end
    if not medicineLocksQi(actor,now) and (move.cost or 0)>0 then
        actor.killingIntent=math.floor((actor.killingIntent-move.cost)*100+.5)/100
        restartNaturalQi(actor,now)
    end
    if actor.killingIntent == 0 then actor.pressureRemainder = 0 end
    if action.kind=="attack" then
        -- All contacts of this command share one award, including when the opening swing misses.
        if not command.basicQiRestored and not command.actor and not actor.breakRecovery
            and (action.side=="player" or not (battle.nativeHealth or battle.nativeHit))
            and (damage>0 or armorWear>0 or absorbed) then
            actor.killingIntent=math.min(actor.monster.maxKillingIntent,actor.killingIntent+2)
            command.basicQiRestored=true
        end
    else
        actor.killingIntent=math.min(actor.monster.maxKillingIntent,actor.killingIntent+(move.restoreKillingIntent or 0))
    end
    if move.statusPressure and actor==battle[action.side] and actor.hp>0 and (actor.monster.nativeQi or 0)>0 then
        -- A native boss can spend its duel commands and its original stance
        -- at different times. The ring follows the actual loss on its pawn.
        local drained=appliedPressure or spentPressure
        local gain=drained*gear(actor,"chaosRegen")*actor.monster.maxKillingIntent/actor.monster.nativeQi
        if gain>0 then
            gain=gain+(actor.chaosRegenFraction or 0)
            local refill=math.min(gain,actor.pressureRemainder)
            actor.pressureRemainder=actor.pressureRemainder-refill
            gain=gain-refill
            local whole=math.floor(gain+1e-7)
            actor.killingIntent=math.min(actor.monster.maxKillingIntent,actor.killingIntent+whole)
            actor.chaosRegenFraction=actor.killingIntent<actor.monster.maxKillingIntent and math.max(0,gain-whole) or 0
        end
    end
    if (chaos or 0)>0 and damage>0 and damage<beforeHit and not battle.phaseEnded and not nativeFinisher then
        target.chaosBurns=target.chaosBurns or {}
        -- GE_Chaos applies immediately and every .2 seconds through 3s.
        -- Its native HP and stance pulses use 1/75 and 1/90 of the respective
        -- unguarded chaos components. Physical damage on a mixed hit is excluded.
        table.insert(target.chaosBurns,{source=actor,health=chaos*incomingScale/75,pressure=rawChaosPressure/90,
            nextAt=now,left=16,fromBehind=action.fromBehind})
    end
    local cleansed,cleansedElectrified,frostCleanseMessage
    if action.item then
        local lockSeconds=gear(actor,"breakDrinkSeconds")
        if lockSeconds>0 then
            if actor.broken then
                actor.broken,actor.breakRecovery=nil,nil
                actor.killingIntent=actor.monster.maxKillingIntent
                actor.pressureRemainder=0
            end
            actor.qiLockStart,actor.qiLockUntil=now,now+lockSeconds
        end
        local free=gear(actor,"freeMedicine")
        if free==0 or math.random()>=free then action.item.remaining=action.item.remaining-1 end
        if move.cleanseBurn and actor.burn then actor.burn=nil; cleansed=true end
        if move.cleanseFrost and actor.frost then
            if now<(actor.frost.activeUntil or 0) then
                frostCleanseMessage=" 已解除冰冻。"
            elseif frostMeter(actor.frost,now)>0 then
                frostCleanseMessage=" 已清除冰冻积累。"
            end
            actor.frost.meter,actor.frost.activeUntil=0,nil
            actor.frost.nextTick,actor.frost.slowPeak=nil,nil
        end
        if move.cleanseElectrified and actor.electrified then
            local now=(battle.round-1)*ROUND_SECONDS
            local state=actor.electrified
            local meter=electrifiedMeterAt(state,actor.monster.inflictionMax or 0,now)
            cleansedElectrified=meter>0 or now<(state.activeUntil or 0)
            state.meter,state.activeUntil=0,nil
        end
        if move.sustain then
            if move.sustain.ghost then actor.chaosBurns,actor.bleeds=nil,nil end
            for index, effect in ipairs(actor.medicineEffects) do
                if effect.definition.id == move.id then
                    table.remove(actor.medicineEffects, index)
                    break
                end
            end
            actor.medicineEffects[#actor.medicineEffects + 1] = {
                definition = move, seconds = move.sustain.seconds,
                multiplierSeconds = move.sustain.qiMultiplierSeconds or move.sustain.seconds,
                healSeconds = move.sustain.healSeconds or 0, healFraction = 0, qiFraction = 0,
            }
        end
    end
    if actor.killingIntent>0 and not actor.breakRecovery then actor.broken=nil end
    if nativeFinisher or target.hp == 0 then
        if action.side == "player" and not battle.phaseEnded then
            battle.winner = "player"
        elseif action.side == "boss" then
            checkPlayerTeam(battle)
        end
    end
    local counterDamage,supportDefeated=0,false
    if shield and not shieldBroke and move.shieldImpact=="contact" and shield.counter>0 and damage>0 and not evaded then
        if action.side=="boss" and battle.readBossState and (not action.actor or action.nativePawn) then
            battle.readBossState(actor,target.monster.gear or {},action.nativePawn)
        end
        local amount,_,ward=strikeDamage(target,actor,{mult=shield.counter,impactSeconds=move.impactSeconds},1-gear(actor,"spikeResist"),now)
        if ward then actor.lastDamageAt=now end
        if amount>0 then
            if action.counterHit then
                counterDamage,supportDefeated=action.counterHit(amount)
                counterDamage=counterDamage or 0
            elseif action.side=="boss" and not action.actor and battle.nativeHit then
                local phase,finished
                counterDamage,phase,finished=battle.nativeHit(actor.hp,math.min(amount,actor.hp),0)
                battle.phaseEnded=battle.phaseEnded or phase
                if finished and not battle.phaseEnded then battle.winner="player" end
                if not battle.nativeHealth then actor.hp=math.max(0,actor.hp-counterDamage) end
            elseif not action.actor then
                if action.side=="player" then amount=scaledContactDamage(amount,battle.companionDamageScale or 1) end
                counterDamage=math.min(actor.hp,amount)
                if counterDamage>0 and action.side=="player" then
                    interrupted=interruptRecovery(battle,move.impactSeconds or 0,events) or interrupted
                end
                actor.hp=actor.hp-counterDamage
            end
            if counterDamage>0 then actor.lastDamageAt=now;recordCombo(target,now) end
            if not action.actor and actor.hp==0 and not battle.phaseEnded and not battle.winner then
                if action.side=="player" then checkPlayerTeam(battle) else battle.winner="player" end
            end
        end
    end
    local event = {
        side = action.side,
        kind = action.kind,
        motion = motion,
        authoredImpact = authoredImpact,
        slot = action.slot,
        moveId = move.id,
        pose = move.pose,
        guard = move.guard,
        fog = move.fog,
        grab = move.grab,
        phaseEnded = battle.phaseEnded,
        blocked = not not shield and not evaded and damage>0,
        bladeMissed = bladeMissed,
        plantedFlower = plantedFlower,
        flowerTime = action.flowerTime,
        endure = sheathResistance(target,now)>0,
        shieldBroke = shieldBroke,
        armorWear = armorWear>0 and armorWear or nil,
        armorBroken = armorBroken,
        brokenShieldAsset = shieldBroke and shield.shieldAsset or nil,
        counterDamage = counterDamage,
        moveName = move.name,
        damage = damage,
        pressureDamage = pressureDamage,
        evaded = evaded,
        absorbed = absorbed,
        interrupted = interrupted,
        healing = healing,
        duelNote = move.duelNote,
        cleansed = cleansed,
        cleansedElectrified = cleansedElectrified,
        frostCleanseMessage = frostCleanseMessage,
        electrifiedMeter = electrifiedMeter,
        electrifiedTriggered = electrifiedTriggered,
        killingIntentChange = actor.killingIntent - killingIntentBefore,
        remaining = action.item and action.item.remaining,
        -- State right after this single action, so the HUD can show the numbers
        -- advancing event by event instead of jumping to the end of the round.
        snapshot = snapshot(battle,move.impactSeconds),
    }
    events[#events+1]=event
    if electrifiedTriggered and target.hp>0 and not battle.phaseEnded and not battle.winner
        and (targetSide=="player" or not (battle.nativeHealth or battle.nativeHit)) then
        execute(battle,{side=action.side,actor=actor,kind="paralysis_hit",move={
            name="麻痹雷击",mult=0,lightning=2,impactSeconds=move.impactSeconds}},events)
    end
    if not reinforced and move.bleed and damage>0 and damage<beforeHit and not battle.phaseEnded and not nativeFinisher then
        local burst
        event.bleedTriggered,event.bloodMeter,burst=Bleeding.contact(actor,target,move.bleed,now,battle.bleedRoll or math.random)
        if burst then bloodLoss(battle,action.side,actor,target,burst,now,"blood_burst",events) end
    end
    if move.contacts and not (move.grab and evaded) then
        -- Only the first swing spends the command cost. Resolve every following
        -- contact against the shield, HP and phase left by the previous swing.
        event.chainPoseTime=move.grab and move.grab.impact or move.pose.impact
        event.chainSeconds=authoredImpact
        event.chain={}
        for index,contact in ipairs(move.contacts) do
            if battle.winner or battle.phaseEnded or actor.hp<=0 or target.hp<=0 then break end
            local ground=move.ground and index==#move.contacts and move.ground
            local reachable=true
            if ground and battle.groundPosition then
                local at=FrostMotion.elapsed(motion,contact.impactSeconds)
                local spot=battle.groundPosition(targetSide,FrostMotion.elapsed(motion,ground.aimAt),events)
                reachable=insideGround(battle.groundPosition(targetSide,at,events),spot,ground.blastRadius)
                if spot then
                    battle.poisonGround=battle.poisonGround or {}
                    local first=roundStart+at+ground.firstDelay
                    table.insert(battle.poisonGround,{side=action.side,source=actor,spot=spot,definition=ground,
                        first=first,nextAt=first,finish=roundStart+at+ground.lastDelay})
                end
            end
            local follow=reachable and execute(battle,{side=action.side,kind=action.kind,slot=action.slot,motion=motion,spentCombo=spentCombo,move={
                id=move.id,name=move.name,impactSeconds=contact.impactSeconds,mult=contact.mult,
                pressure=contact.pressure,bleed=contact.bleed,poison=contact.poison,toxin=contact.toxin,
                heavyCombo=move.heavyCombo,travelCm=contact.travelCm,
                shieldImpact=contact.shieldImpact or move.shieldImpact}},events,command)
            if follow then
                follow.chain,follow.chainPoseTime,follow.chainSeconds=event.chain,contact.poseTime or contact.impactSeconds,contact.impactSeconds
            end
        end
    end
    if action.item and move.selfFireShare then
        local initial=move.selfFireShare*actor.monster.maxHp
        actor.burn={initial=initial,remaining=25,fraction=0}
        burnDamage(battle,initial*fireTaken(actor,.5),events,.5)
    end
    local charmRank=action.item and (actor.monster.gear or {}).drinkCharmRank
    if charmRank and battle.drinkCharm and actor.hp>0 then
        local oldHp,oldQi=actor.hp,actor.killingIntent
        local outcome,hit=battle.drinkCharm(actor,target,charmRank)
        events[#events+1]={kind="drink_charm",side=action.side,moveName="开光玉佩",outcome=outcome,
            healing=math.max(0,actor.hp-oldHp),selfDamage=math.max(0,oldHp-actor.hp),
            killingIntentChange=actor.killingIntent-oldQi,snapshot=snapshot(battle,move.impactSeconds)}
        if hit and (not hit.radius or battle.drinkTargetInRange and battle.drinkTargetInRange(hit.radius)) then
            drinkHit(battle,events,actor,hit)
        end
        if battle.drinkEffects and actor.hp>0 and not battle.winner and not battle.phaseEnded then
            battle.drinkEffects.apply(battle,actor,target,charmRank,outcome,
                function(move) return drinkHit(battle,events,actor,move) end,
                function(amount)
                    actor.burn={initial=amount,dotShare=.4,remaining=25,fraction=0}
                    burnDamage(battle,amount*fireTaken(actor,.5),events,.5)
                end)
        end
        checkPlayerTeam(battle)
    end
    if battle.winner=="player" or supportDefeated then
        event.refilledMedicine=battle:refillAfterKill(events)
    end
    return event
end

local function advancePoisonGround(battle,events)
    local fields=battle.poisonGround
    local start=(battle.round-1)*ROUND_SECONDS
    while true do
        local field
        for _,candidate in ipairs(fields) do
            if candidate.nextAt<=math.min(candidate.finish,start+ROUND_SECONDS)+1e-7
                and (not field or candidate.nextAt<field.nextAt) then field=candidate end
        end
        if not field then break end
        local time=field.nextAt
        field.nextAt=time+field.definition.interval
        local other=field.side=="player" and "boss" or "player"
        if not battle.winner and not battle.phaseEnded and battle[other].hp>0 then
            local at=time-start
            local p=battle.groundPosition(other,at,events)
            -- Overlapping zones keep the older caster's pulse clock until
            -- that zone deactivates or the target leaves its footprint.
            for _,area in ipairs(fields) do
                if area.side==field.side and time>=area.first-1e-7 and time<=area.finish+1e-7
                    and insideGround(p,area.spot,area.definition.radius) then
                    if area==field then
                        execute(battle,{side=field.side,actor=field.source,kind="ground_hit",move={
                            name="毒地",mult=0,toxin=field.definition.toxin,poison=field.definition.poison,impactSeconds=at}},events)
                    end
                    break
                end
            end
        end
    end
    for i=#fields,1,-1 do
        if fields[i].finish<=start+ROUND_SECONDS+1e-7 then table.remove(fields,i) end
    end
    if #fields==0 then battle.poisonGround=nil end
end

local function endRound(battle,events)
    if battle.flowers then advanceFlowers(battle,battle.round*ROUND_SECONDS,events) end
    if battle.poisonGround then advancePoisonGround(battle,events) end
    if battle.player.pendingThunder or battle.boss.pendingThunder then advanceThunder(battle,battle.round*ROUND_SECONDS,events) end
    if battle.player.frost or battle.boss.frost then advanceFrost(battle,battle.round*ROUND_SECONDS,events) end
    if battle.player.bleeds or battle.boss.bleeds then advanceBleeding(battle,battle.round*ROUND_SECONDS,events) end
    if battle.drinkEffects and (battle.player.iceFog or battle.boss.iceFog) then
        for _,side in ipairs({"player","boss"}) do
            if battle.winner or battle.phaseEnded then break end
            local target=side=="player" and battle.boss or battle.player
            local finish=battle.round*ROUND_SECONDS
            local loss,times=IceFog.advance(battle[side],target,finish-ROUND_SECONDS,finish,
                function(radius,at)
                    if battle.fogInRange then return battle.fogInRange(radius,at,events) end
                    return battle.drinkTargetInRange and battle.drinkTargetInRange(radius)
                end,battle.drinkEffects.monsterPoisonTick)
            if loss then
                execute(battle,{side=side,actor=battle[side],kind="fog_hit",move={name="中毒",statusLoss=loss,
                    nonlethal=true,impactSeconds=ROUND_SECONDS,hitTimes=times}},events)
            end
        end
    end
    if battle.drinkEffects and not battle.winner and not battle.phaseEnded then
        battle.drinkEffects.advance(battle,
            function(source,move) return drinkHit(battle,events,source,move) end,
            function(loss,name,at) drinkSelfLoss(battle,events,loss,name,at,true) end)
    end
    for _,side in ipairs({"player","boss"}) do
        local target=side=="player" and battle.boss or battle.player
        if target.chaosBurns and target.hp>0 and not battle.winner and not battle.phaseEnded then
            local finish=battle.round*ROUND_SECONDS
            local pending,groups,bySource={},{},{}
            for _,burn in ipairs(target.chaosBurns) do
                local group=bySource[burn.source]
                if not group then
                    group={source=burn.source,health=0,pressure=0,times={}}
                    bySource[burn.source]=group
                    groups[#groups+1]=group
                end
                while burn.left>0 and burn.nextAt<=finish+1e-7 do
                    group.times[#group.times+1]=burn.nextAt
                    group.health=group.health+burn.health*(target.guard and not burn.fromBehind and .25 or 1)
                    if not medicineLocksQi(target,burn.nextAt) then group.pressure=group.pressure+burn.pressure end
                    burn.left,burn.nextAt=burn.left-1,burn.nextAt+.2
                end
                if burn.left>0 then pending[#pending+1]=burn end
            end
            target.chaosBurns=#pending>0 and pending or nil
            for _,group in ipairs(groups) do
                if battle.winner or battle.phaseEnded or target.hp<=0 then break end
                local health=group.health+(target.chaosHpFraction or 0)
                local whole=math.floor(health+1e-7)
                target.chaosHpFraction=math.max(0,health-whole)
                if whole>0 or group.pressure>0 then
                    execute(battle,{side=side,actor=group.source,kind="chaos_burn",move={name="混沌灼烧",statusLoss=whole,
                        statusPressure=group.pressure,nonlethal=side=="boss",impactSeconds=ROUND_SECONDS,hitTimes=group.times}},events)
                end
            end
        end
    end
    tickMedicine(battle,events)
    local finish=battle.round*ROUND_SECONDS
    for _,member in ipairs(battle.team) do
        if member.hp>0 then advanceQiRecovery(member,finish) end
        if member.combo then comboAt(member,nil,finish-ROUND_SECONDS,finish,true) end
    end
    if battle.boss.hp>0 then advanceQiRecovery(battle.boss,finish) end
    if battle.boss.combo then comboAt(battle.boss,nil,finish-ROUND_SECONDS,finish,true) end
end

-- A supporting enemy uses its actual AI-selected attack. Its own health and
-- resources stay on its native pawn; only the active party member is virtual.
function Battle:receiveSupportAttack(move,attack,pressure,fromBehind,counterHit,nativePawn)
    if self.winner or self.phaseEnded or self.player.hp<=0 or not attack or attack<=0 then return end
    local actor={monster={attackPower=attack,nativeAttack=attack,pressure=pressure or 0,maxHp=1,maxKillingIntent=0},
        hp=1,killingIntent=0,pressureRemainder=0,medicineEffects={}}
    local events={}
    local event=execute(self,{side="boss",actor=actor,kind="attack",move=move,fromBehind=fromBehind,
        counterHit=counterHit,nativePawn=nativePawn},events)
    if event and #events>1 then event.snapshot=snapshot(self,move.impactSeconds) end
    return event
end

function Battle:playRound(playerCommand, bossCommand)
    if self.winner or self.phaseEnded then
        return nil, "battle_finished"
    end
    if self.player.hp <= 0 then
        return nil, "replacement_required"
    end
    if playerCommand.kind == "switch" then
        local slot = playerCommand.slot
        local replacement = self.team[slot]
        if not replacement or replacement.hp <= 0 or slot == self.playerSlot then
            return nil, "unavailable_monster"
        end
        local bossAction, bossError = moveFor(self, "boss", bossCommand)
        if not bossAction then return nil, bossError end
        self.boss.guard,replacement.guard=nil,nil
        leaveField(self.player)
        enterField(self,replacement)
        self.player, self.playerSlot = replacement, slot
        local events = { { side = "player", kind = "switch", slot = slot, snapshot = snapshot(self) } }
        execute(self,bossAction,events)
        endRound(self,events)
        local result = { round = self.round, events = events, winner = self.winner }
        self.round = self.round + 1
        return result
    end

    local playerAction, playerError = moveFor(self, "player", playerCommand)
    if not playerAction then
        return nil, playerError
    end
    local bossAction, bossError = moveFor(self, "boss", bossCommand)
    if not bossAction then
        return nil, bossError
    end
    self.player.guard,self.boss.guard=nil,nil

    local first, second = playerAction, bossAction
    local playerPriority = playerAction.move.priority or 0
    local bossPriority = bossAction.move.priority or 0
    if bossPriority > playerPriority or (bossPriority == playerPriority
        and self.boss.monster.speed > self.player.monster.speed) then
        first, second = second, first
    end

    local events = {}
    execute(self,first,events)
    if not self.winner and not self.phaseEnded and self.player.hp > 0 then
        execute(self,second,events)
    end
    endRound(self,events)
    local result = { round = self.round, events = events, winner = self.winner }
    self.round = self.round + 1
    return result
end

return Battle
