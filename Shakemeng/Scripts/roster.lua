local Roster = {}

function Roster.codexClass(def, class, name)
    if class then
        if type(class)~="string" or not def or (def.codexNames and def.codexNames[class]) then return class end
        local folded=class:lower()
        for actor in pairs(def.codexNames or {}) do
            if actor:lower()==folded then return actor end
        end
        for _,actor in ipairs(def.actors or {}) do
            if actor:lower()==folded then return actor end
        end
        return class
    end
    if not name or not def or not def.codexNames then return end
    local found
    for key,label in pairs(def.codexNames) do
        if label==name then
            if found then return nil end
            found=key
        end
    end
    return found
end

function Roster.variant(def, class, name)
    return def and def.variants and def.variants[Roster.codexClass(def,class,name)]
end

function Roster.displayName(id, entry, def)
    if entry.name and entry.name~="" and entry.name~=id and entry.name~=def.name then return entry.name end
    return (def.codexNames and def.codexNames[Roster.codexClass(def,entry.class,entry.name)]) or def.name
end

-- 老存档只保留图鉴名称。当多个同名蓝图生命不一致时，使用物种代表值。
function Roster.statBase(def, class, name, baseField, variantField)
    if not def then return nil end
    local base, variants = def[baseField], def[variantField]
    if not variants then return base end
    class = Roster.codexClass(def,class,name)
    if class then return variants[class] or base end
    local found, matched
    for path, label in pairs(def.remnantClasses or {}) do
        if label == name then
            local value = variants[path:match("([^.]+)$")] or base
            if matched and found ~= value then return base end
            found, matched = value, true
        end
    end
    return found or base
end

function Roster.displayParts(def, class, name)
    local variant = Roster.variant(def,class,name)
    local outfit = variant and variant.displayParts or def and def.displayParts
    if not def or not def.weaponSets then return outfit end
    local set = Roster.statBase(def,class,name,"weaponSet","variantWeaponSet") or 1
    local parts = {table.unpack(outfit or {})}
    for _,weapon in ipairs(def.weaponSets[set]) do parts[#parts+1] = weapon end
    return #parts > 0 and parts or nil
end

function Roster.shield(def,class,parts,nativeOpponent)
    if not def or not class then return end
    if def.shields and def.shields[class] then return def.shields[class] end
    local alternate=def.drawnShields and def.drawnShields[class]
    if not alternate or nativeOpponent then return alternate end
    for _,part in ipairs(parts or {}) do
        if alternate.heldAsset and part.asset==alternate.heldAsset then return alternate end
    end
end

function Roster.healthBase(def, class, name)
    return Roster.statBase(def,class,name,"hpBase","variantHp")
end

-- Convert the attacker's catalogue Attack into duel units before move multipliers.
function Roster.attackPower(variantAttack, speciesAttack)
    -- The catalogue uses zero for variants without a known Attack value.
    local attack = variantAttack
    if not attack or attack <= 0 then attack = speciesAttack end
    if not attack or attack <= 0 then attack = 100 end
    return attack * 2.5
end

-- Each encounter has a separate codex entry. Keep the shared ability archive
-- available to saves that already equipped a member under the old family ID.
function Roster.registerBossForms(catalogue, familyId, selected)
    local family = assert(catalogue[familyId])
    local assigned = {}
    for _, class in ipairs(selected or family.actors) do
        local id = assert(class:match("^BP_Monster_(.+)_C$"))
        local name = family.codexNames and assert(family.codexNames[class]) or assert(family.name)
        local partner = {}
        for key,value in pairs(family) do partner[key] = value end
        for key,value in pairs(family.variants and family.variants[class] or {}) do partner[key] = value end
        partner.name, partner.actors, partner.variants = name, {class}, nil
        partner.nativeFamily = familyId
        partner.remnantClasses = nil
        partner.codexNames = {[class]=name}
        partner.codexIcons = {[class]=assert(family.codexIcons[class])}
        for base,variants in pairs({hpBase="variantHp", qiBase="variantQi", pressureBase="variantPressure",
            attackBase="variantAttack", inflictionBase="variantInfliction", weaponSet="variantWeaponSet"}) do
            partner[base] = Roster.statBase(family,class,name,base,variants)
            partner[variants] = nil
        end
        catalogue[id] = partner
        assigned[class] = true
    end
    local remaining = {}
    for _, class in ipairs(family.actors) do
        if not assigned[class] then remaining[#remaining+1] = class end
    end
    family.actors = remaining
end

function Roster.grantSeal(save)
    if save.hasSeal then return false, "already_owned" end
    save.hasSeal = true
    return true
end

-- Keep the catalogue spelling for codex and asset lookups. Unreal FName
-- comparisons ignore case even when their displayed spelling changes.
function Roster.actorLookup(catalogue)
    local actors = {}
    for id, entry in pairs(catalogue) do
        for _, class in ipairs(entry.actors or {}) do
            local key = class:lower()
            if not actors[key] then actors[key] = {id, entry, class} end
        end
    end
    return function(class)
        local match = actors[class:lower()]
        if match then return match[1], match[2], match[3] end
        return nil, nil, class
    end
end

-- A full blueprint path distinguishes regional variants with identical display names.
function Roster.executionVariants(catalogue)
    local byClass = {}
    for id, species in pairs(catalogue) do
        for path, name in pairs(species.remnantClasses or {}) do
            local key = path:lower()
            assert(not byClass[key], "Duplicate execution target "..path)
            byClass[key] = {id=id, name=name, class=path:match("([^.]+)$"), path=path}
        end
    end
    return function(path) return path and byClass[path:lower()] end
end

-- New captures use the complete codex blueprint path. Existing family-keyed
-- entries stay in their original slots, including saves with no blueprint.
function Roster.ownsExecutionVariant(save,family,path,catalogue)
    if save.monsters[path] then return true end
    local old=save.monsters[family]
    if not old then return false end
    if old.class then return type(old.class)=="string" and old.class:lower()==path:lower():match("([^.]+)$") end
    local names=catalogue[family].remnantClasses
    if names[path]~=old.name then return false end
    for other,label in pairs(names) do
        if other~=path and label==old.name then return false end
    end
    return true
end

function Roster.definition(save,id,catalogue)
    local member=save.monsters[id]
    local family=member and member.familyId or id
    return catalogue[family] or catalogue[id],family
end

local function prepareDefaultParty(save, catalogue)
    if not save.party then
        save.party = Roster.party(save, catalogue or save.monsters)
        save.autoFillParty = #save.party < 6 or nil
    end
end

local function fillDefaultParty(save, id)
    if not save.autoFillParty then return end
    for _, member in ipairs(save.party) do if member == id then return end end
    if #save.party < 6 then save.party[#save.party+1] = id end
    if #save.party == 6 then save.autoFillParty = nil end
end

local function addDefeatedMonster(save, monster, catalogue, variantPath)
    if not monster.speciesId or not monster.defeated then
        return false, "not_capturable"
    end
    local id=variantPath or monster.speciesId
    if save.monsters[id] then
        return false, "already_captured"
    end
    if not catalogue or catalogue[monster.speciesId] then
        prepareDefaultParty(save, catalogue)
        fillDefaultParty(save, id)
    end
    if next(save.monsters)==nil then save.firstCaptureNoticePending=true end
    save.monsters[id] = { name=monster.name, assetPath=monster.assetPath, class=monster.class,
        familyId=variantPath and monster.speciesId or nil }
    save.activeSpeciesId = save.activeSpeciesId or id
    return true
end

function Roster.acknowledgeFirstCapture(save)
    if not save.firstCaptureNoticePending then return false end
    save.firstCaptureNoticePending=nil
    return true
end

function Roster.captureExecution(save, execution, catalogue)
    if not save.hasSeal then return false, "seal_required" end
    local def = execution and catalogue[execution.speciesId]
    if not def or not execution.completed or not def.remnantClasses
        or def.remnantClasses[execution.path] ~= execution.name or not execution.name
        or execution.path:match("([^.]+)$") ~= execution.class then
        return false, "not_capturable"
    end
    if Roster.ownsExecutionVariant(save,execution.speciesId,execution.path,catalogue) then
        return false,"already_captured"
    end
    return addDefeatedMonster(save, execution, catalogue, execution.path)
end

function Roster.captureBoss(save, boss, catalogue)
    if not boss or not boss.isBoss or not boss.finalPhase then
        return false, "not_capturable"
    end
    local prior = boss.priorForm
    if prior and prior ~= boss.speciesId and save.monsters[prior] and boss.defeated then
        prepareDefaultParty(save, catalogue)
        save.monsters[prior] = nil
        if save.activeSpeciesId == prior then save.activeSpeciesId = boss.speciesId end
        local party, seen, positions = {}, {}, {}
        for i, member in ipairs(save.party) do
            local id = member == prior and boss.speciesId or member
            if not seen[id] then
                party[#party+1] = id
                if save.partyPositions then positions[#party] = save.partyPositions[i] end
                seen[id] = true
            end
        end
        save.party = party
        if save.partyPositions then save.partyPositions = positions end
        save.monsters[boss.speciesId] = {name=boss.name, assetPath=boss.assetPath, class=boss.class}
        fillDefaultParty(save, boss.speciesId)
        return true
    end
    return addDefeatedMonster(save, boss, catalogue)
end

function Roster.equip(save, speciesId)
    if not save.monsters[speciesId] then
        return false, "not_captured"
    end
    save.activeSpeciesId = speciesId
    return true
end

function Roster.importLegacy(save, legacy)
    if next(save.monsters) then return false, "current_roster_not_empty" end
    if not legacy or not next(legacy.monsters) then return false, "legacy_roster_empty" end
    save.monsters = legacy.monsters
    save.activeSpeciesId = legacy.activeSpeciesId
    return true
end

function Roster.available(save, catalogue)
    local ids = {}
    for id in pairs(save.monsters) do
        if Roster.definition(save,id,catalogue) then ids[#ids + 1] = id end
    end
    table.sort(ids)
    return ids
end

function Roster.party(save, catalogue)
    local result = {}
    for _, id in ipairs(save.party or Roster.available(save, catalogue)) do
        if save.monsters[id] and Roster.definition(save,id,catalogue) then result[#result + 1] = id end
        if #result == 6 then break end
    end
    return result
end

function Roster.setParty(save, ids, catalogue)
    if #ids == 0 or #ids > 6 then return false, "party_size" end
    local seen, party = {}, {}
    for i, id in ipairs(ids) do
        if seen[id] or not save.monsters[id] or not Roster.definition(save,id,catalogue) then return false, "invalid_member" end
        seen[id], party[i] = true, id
    end
    save.party, save.activeSpeciesId, save.partyPositions, save.autoFillParty = party, party[1], nil, nil
    return true
end

function Roster.equipmentSlots(save, catalogue)
    local slots = {}
    for index, id in ipairs(save.party or Roster.party(save, catalogue)) do
        local position = save.partyPositions and save.partyPositions[index] or index
        if save.monsters[id] and Roster.definition(save,id,catalogue) then slots[position] = id end
    end
    return slots
end

function Roster.assignSlot(save, position, id, catalogue)
    if type(position) ~= "number" or position % 1 ~= 0 or position < 1 or position > 6 then return false, "slot" end
    if id and (not save.monsters[id] or not Roster.definition(save,id,catalogue)) then return false, "unowned" end
    local slots = Roster.equipmentSlots(save, catalogue)
    if slots[position] == id then return false, "unchanged" end
    if id then
        for i = 1, 6 do
            if slots[i] == id then slots[i] = slots[position]; break end
        end
    end
    slots[position] = id
    local party, positions = {}, {}
    for i = 1, 6 do
        if slots[i] then party[#party+1] = slots[i]; positions[#party] = i end
    end
    if #party == 0 then return false, "last_member" end
    local ok, reason = Roster.setParty(save, party, catalogue)
    if ok then save.partyPositions = positions end
    return ok, reason
end

function Roster.togglePartyMember(save, id, catalogue)
    if not save.monsters[id] or not Roster.definition(save,id,catalogue) then return false, "unowned" end
    local party = Roster.party(save, catalogue)
    for slot, member in ipairs(party) do
        if member == id then
            if #party == 1 then return false, "last_member" end
            table.remove(party, slot)
            return Roster.setParty(save, party, catalogue)
        end
    end
    if #party >= 6 then return false, "full" end
    party[#party+1] = id
    return Roster.setParty(save, party, catalogue)
end

return Roster
