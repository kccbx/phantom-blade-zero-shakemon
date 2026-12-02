-- Save only our section. The game owns when the current snapshot reaches disk.
local json = ...
local sectionName = "ShakemengRoster"
local pending, hookInstalled

local function text(value)
    return type(value) == "string" and value or value:ToString()
end

local function currentSave(manager)
    local root = json.decode(text(manager:SaveJsonObjectToString()))
    if type(root) ~= "table" or type(root.Player) ~= "table" then
        error("player save is not loaded")
    end
    return root
end

local function snapshot(manager)
    return currentSave(manager)[sectionName]
end

local function unpackRoster(section)
    if section == nil then return { monsters = {} } end
    assert(type(section) == "table" and section.version == 1 and type(section.payload) == "string",
        "unknown native roster format")
    local save = json.decode(section.payload)
    assert(type(save) == "table" and type(save.monsters) == "table", "invalid native roster")
    assert(save.hasSeal == nil or type(save.hasSeal) == "boolean", "invalid seal flag")
    if save.trainerDustWins ~= nil then
        assert(type(save.trainerDustWins) == "table", "invalid NPC reward history")
        for key, amount in pairs(save.trainerDustWins) do
            assert(type(key) == "string" and type(amount) == "number" and amount > 0 and amount % 1 == 0,
                "invalid NPC dust receipt")
        end
    end
    for id, monster in pairs(save.monsters) do
        assert(type(id) == "string" and #id > 0 and type(monster) == "table"
            and type(monster.name) == "string" and type(monster.assetPath) == "string", "invalid species")
        assert(monster.familyId==nil or type(monster.familyId)=="string" and monster.familyId~="",
            "invalid variant family")
    end
    assert(not save.activeSpeciesId or save.monsters[save.activeSpeciesId], "unknown active species")
    if save.party ~= nil then
        assert(type(save.party) == "table" and #save.party >= 1 and #save.party <= 6, "invalid party size")
        local seen = {}
        for slot, id in pairs(save.party) do
            assert(type(slot) == "number" and slot % 1 == 0 and slot >= 1 and slot <= #save.party
                and save.monsters[id] and not seen[id], "invalid party member")
            seen[id] = true
        end
        for slot = 1, #save.party do assert(save.party[slot], "empty party slot") end
    end
    if save.partyPositions ~= nil then
        local positions = save.partyPositions
        assert(type(positions) == "table" and save.party and #positions == #save.party, "invalid equipment slots")
        local previous = 0
        for i = 1, #save.party do
            local n = positions[i]
            assert(type(n) == "number" and n % 1 == 0 and n > previous and n <= 6, "invalid equipment slot")
            previous = n
        end
    end
    if save.autoFillParty ~= nil then
        assert(save.autoFillParty == true and save.party and #save.party < 6 and not save.partyPositions,
            "invalid automatic party")
    end
    return save
end

local function manager()
    local sys = FindFirstOf("PBZSaveLoadSubsystem")
    assert(sys and sys:IsValid(), "save manager unavailable")
    return sys
end

local function installHook()
    if hookInstalled then return end
    RegisterHook("/Script/HTTPJsonUtility.JSONUtility:ParseStringToJson", function() end,
        function(_, input, success, output)
            local request = pending
            if not request or not success:get() or text(input:get()) ~= request.json then return end
            request.manager:SaveObjectData(FName(sectionName), output:get())
        end)
    hookInstalled = true
end

local function readCurrent()
    return unpackRoster(snapshot(manager()))
end

local function apply(change, ...)
    assert(not pending, "roster update already active")
    local sys = manager()
    local save = unpackRoster(snapshot(sys))
    local changed, reason = change(save, ...)
    if not changed then return false, reason end
    local section = { version = 1, payload = json.encode(save) }
    unpackRoster(section)
    installHook()
    local util = StaticFindObject("/Script/HTTPJsonUtility.Default__JSONUtility")
    assert(util and util:IsValid(), "native JSON utility unavailable")
    local request = { manager = sys, json = json.encode(section) }
    pending = request
    local ok, err = pcall(function() util:ParseStringToJson(request.json, {}, {}) end)
    pending = nil
    local stored = snapshot(sys)
    -- A native callback may report an error after SaveObjectData has committed.
    if not stored or stored.version ~= section.version or stored.payload ~= section.payload then
        error(ok and "native roster verification failed" or tostring(err))
    end
    return true, "saved"
end

local Native = { revision = 0 }
local function hasInventoryItem(root, id, combinedId)
    local inventory = root.Inventory
    assert(inventory and type(inventory.InventoryInfos) == "table", "native inventory unavailable")
    local item = inventory.InventoryInfos[id]
    if item and (item.CurrentAmount or 0) > 0 then return true end
    local combined = combinedId and inventory.InventoryInfos[combinedId]
    return combined ~= nil and (combined.CurrentAmount or 0) > 0
end
function Native.hasInventoryItem(id, combinedId)
    return hasInventoryItem(currentSave(manager()), id, combinedId)
end

local function hasAccessory(root, id)
    local accessories = root.Inventory and root.Inventory.AccessoryInfos
    return type(accessories) == "table" and type(accessories[id]) == "table"
end
function Native.hasAccessory(id)
    return hasAccessory(currentSave(manager()), id)
end

function Native.accessoryLevels()
    local owned=currentSave(manager()).Inventory.AccessoryInfos or {}
    local levels={}
    for id,info in pairs(owned) do levels[id]=info.CurrentLevel or 0 end
    return levels
end

local function hasGroupReward(root, def)
    local spawners = root.AISystem and root.AISystem.SpawnerSaveData
    local entry = spawners and spawners[def.defeatedSpawner]
    local inventory = root.Inventory or {}
    -- PBZ omits false values when saving a defeated spawner. A missing
    -- spawner or a living one is distinct from the saved empty object.
    if type(entry)~="table" or entry.IsAlive then return false end
    local medicines=inventory.MedicineInfos
    if def.medicine and (type(medicines)~="table" or type(medicines[def.medicine])~="table") then return false end
    local weapons=inventory[def.normalWeapon and "MainWeaponInfos" or "ShaChiWeaponInfo"]
    return not def.weapon or type(weapons)=="table" and type(weapons[def.weapon])=="table"
end
function Native.hasGroupReward(def)
    return hasGroupReward(currentSave(manager()), def)
end

local function hasGlobalTag(root, requiredTag)
    for _, tag in ipairs(root.EventPipeline and root.EventPipeline.GlobalTags or {}) do
        if tag == requiredTag then return true end
    end
    return false
end
function Native.hasGlobalTag(tag)
    return hasGlobalTag(currentSave(manager()), tag)
end

local function bossKills(root, key, classPath, requiredTag)
    if requiredTag and not hasGlobalTag(root, requiredTag) then return nil end
    local records = root.BossRecord
    -- A new bamboo prologue save has a player and level before its first journal row exists.
    if records == nil and root.PBZGameSystem and root.PBZGameSystem.CurrentLevelName == "PBZ_WP_ZhuLinGuWu" then return 0 end
    if type(records) ~= "table" then return nil, "boss records unavailable" end
    local entry = records[key]
    if entry == nil then return 0 end
    if type(entry) ~= "table" or entry.ClassPath ~= classPath or type(entry.Records) ~= "table" then
        return nil, "unexpected boss record"
    end
    local total = 0
    for _, row in pairs(entry.Records) do
        if type(row) ~= "table" then return nil, "invalid kill record" end
        local kills = row.KillCount
        if kills == nil then kills = 0 end
        if type(kills) ~= "number" or kills < 0 or kills % 1 ~= 0 then return nil, "invalid kill count" end
        total = total + kills
    end
    return total
end

-- The kill and starting count belong to this save. A quest can give its items
-- and finish in the current world before the next bell updates the saved copy.
local function storyRewardReady(root, def, previous, liveReward)
    local kills = bossKills(root, def.key, def.final)
    if not kills or kills <= previous then return false end
    if def.defeatedSpawner then
        if hasGroupReward(root, def) then return true end
        return def.liveWeaponGroup ~= nil and liveReward ~= nil and liveReward(def) == true
    end
    if hasGlobalTag(root, def.clearedTag) then
        if def.itemlessEndingTag and hasGlobalTag(root, def.itemlessEndingTag) then return true end
        local inventory = root.Inventory or {}
        local weapons = inventory[def.normalWeapon and "MainWeaponInfos" or "ShaChiWeaponInfo"]
        local hasWeapon = not def.weapon or (type(weapons) == "table" and type(weapons[def.weapon]) == "table")
        if hasWeapon and (not def.item or hasInventoryItem(root, def.item, def.combinedItem))
            and (not def.accessory or hasAccessory(root, def.accessory)) then
            return true
        end
    end
    return liveReward ~= nil and liveReward(def) == true
end

function Native.storyRewardStatus(pendingStoryFight, liveReward)
    local root = currentSave(manager())
    local save = unpackRoster(root[sectionName])
    local first, index
    repeat
        local def, previous, nextIndex = pendingStoryFight(save, index)
        if not def then break end
        if storyRewardReady(root, def, previous, liveReward) then
            return def, true, first ~= nil or nextIndex ~= nil
        end
        first = first or def
        index = nextIndex
    until not index
    return first, false
end

function Native.bossKills(key, classPath, requiredTag)
    local ok, count, reason = pcall(function()
        return bossKills(currentSave(manager()), key, classPath, requiredTag)
    end)
    if ok then return count, reason end
    return nil, tostring(count)
end
function Native.load()
    local ok, save = pcall(readCurrent)
    if ok then return save end
    return nil, tostring(save)
end

function Native.update(change, ...)
    local ok, changed, reason = pcall(apply, change, ...)
    if not ok or changed then Native.revision = Native.revision + 1 end
    if not ok then return false, tostring(changed) end
    return changed, reason
end

return Native
