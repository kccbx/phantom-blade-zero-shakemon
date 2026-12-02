local Rewards = {}

-- Ordinary villagers can share a blueprint. Only named story characters
-- known to return as the same person share a reward.
local characters = {
    bp_npc_xukong_c = "character:XuKong",
    bp_npc_motian_old_c = "character:MoTian",
    bp_npc_motian_old_mask_c = "character:MoTian",
    bp_npc_xianzhe_c = "character:XianZhe",
    bp_npc_ending_xianzhe_c = "character:XianZhe",
}

-- v0.127 recorded these characters by placement. Keep the first placement
-- as the canonical receipt and amount seed, and honour receipts from any
-- later appearance, even when a returning player meets an earlier one first.
local placementOwners = {}
local function returningCharacter(classes, placements)
    local key = "npc:" .. placements[1]
    for _, class in ipairs(classes) do characters["bp_npc_" .. class:lower() .. "_c"] = key end
    for _,id in ipairs(placements) do placementOwners["npc:"..id:lower()] = key:lower() end
end

returningCharacter({"LaoGenTou", "Ending_LaoGenTou"}, {
    "60CF84DCBBBEC5AE02_1706231588", "DC567BDB4E5E8F0803_1871096624",
    "BCFCE7B969EF8BCB02_1682443520", "BCFCE7B969EFA6E802_2069234737",
    "BCFCE707898395B702_1868414176",
})
returningCharacter({"XiaoZhang", "XiaoZhang_WithAbacus", "XiaoZhang_WithAbacus_HouJie", "XiaoZhang_WithBook_MeiGuHu"}, {
    "BCFCE706288DC5AE02_1080493778", "BCFCE706288DC5AE02_1082517790",
    "60CF84DCBBBEC5AE02_1703979574", "60CF84DCBBBEECB502_1979388186",
    "E89C25A750C789FE02_1218942879", "74563C6BC2BDB7CF02_1941198934",
})

returningCharacter({"YuEr", "Ending_YuEr"}, {
    "60CF84DCBD18CAC802_1736386995", "BCFCE707895EC6AE02_1304682023",
    "BCFCE707895EC6AE02_1304196018", "BCFCE706288DC5AE02_1084126799",
    "BCFCE7B969EF3ACB02_2070895329", "BCFCE70789838AB802_1720271155",
    "BCFCE707895E8AEA02_1582153921",
})
returningCharacter({"MuXiaoKui", "MuXiaoKui_P2"}, {
    "60CF848217CAF8CB02_1699719539", "BCFCE706287566FD02_1580228825",
    "BCFCE7B89673D4CF02_1971479597", "BCFCE7078983ECB502_1557367376",
})
returningCharacter({"LiuYi_YiZhan", "LiuYi"}, {
    "BCFCE707895EC6AE02_1304102017", "60CF84DCBD1804B602_1446894413",
    "60CF84DCBD1804B602_1451480416",
})
returningCharacter({"LanShaoDi", "Ending_LanShaoDi"}, {
    "60CF84DCBBBEC5AE02_1705000580", "DC567B52853CECB502_1869291358",
    "DC567B52853CECB502_1876754363", "BCFCE707898353DD02_1522105531",
})
returningCharacter({"LuSanqian"}, {
    "60CF84DCBD1804B602_1428588401", "60CF84DCBD1804B602_1434361405",
    "60CF84DCBD1804B602_1448409414", "60CF84DCBD1804B602_1453048417",
    "DC567BDB4E5ECBF302_2042844952",
})
returningCharacter({"LuJieYuan"}, {
    "74563C6BC2BD49D102_1703731277", "74563C6BC2BD7AD802_1837068087",
    "74563C6BC2BD7BD802_1818502265",
})
returningCharacter({"ZhouPingzi"}, {
    "60CF84DCBD1804B602_1431583403", "60CF84DCBD1804B602_1432973404",
})
returningCharacter({"GuWanYue"}, {
    "DC567B52853C8CDF02_1332482659", "EC9161CFCCC209CC02_1127259535",
})
returningCharacter({"LeiDang"}, {
    "DC567B52853CECB502_1885701369", "BCFCE707895E8AEA02_1580419920",
})
returningCharacter({"GuiFengKe"}, {
    "BCFCE707895EC6AE02_1305387032", "60CF848217CAF9CB02_2077911861",
    "DC567B52853CECB502_1910992385", "BCFCE7078983ECB502_1578128382",
})
returningCharacter({"LaoQiGai", "LaoQiGai_NoBowl", "LaoQiGai_PangZhen"}, {
    "BCFCE707895EC6AE02_1305544034", "BCFCE706288DC5AE02_1083279794",
    "60CF84DCBBBEC5AE02_1704236575", "DC567B52853C27D602_1230689536",
    "BCFCE7058A98BFF502_1801294917",
})
returningCharacter({"LengTu"}, {
    "BCFCE7078983EBD802_1532692988", "BCFCE7078983EBD802_1534299989",
})

-- Runtime pawns and controllers get new object names on each load. World
-- Partition preserves the authored instance identifier on the NPC spawner.
function Rewards.identity(actor)
    local character = characters[actor:GetClass():GetFName():ToString():lower()]
    if character then return character end
    local function placed(object)
        if not object or not object:IsValid() then return end
        local id = object:GetFName():ToString():match("_[Uu][Aa][Ii][Dd]_(%x[%x_]*_%d+)$")
        if id then return "npc:" .. id end
    end
    local spawner = actor.NPCSpawner
    local id = placed(spawner) or placed(actor)
    if id then return id end
    if spawner and spawner:IsValid() then
        local position = spawner:K2_GetActorLocation()
        return ("spawn:%s:%s:%.0f:%.0f:%.0f"):format(spawner:GetWorld():GetFullName(),
            actor:GetClass():GetFName():ToString(), position.X, position.Y, position.Z)
    end
    -- Hand-named level actors keep their object path. Transient pawn names
    -- end in a generated number and must not be used to remember a victory.
    if not actor:GetFName():ToString():match("_%d+$") then
        return "placed:" .. actor:GetFullName()
    end
    local name = actor.NPCName
    if name then
        local id = type(name) == "string" and name or name:ToString()
        if id ~= "" and id:lower() ~= "none" then
            return "story:" .. actor:GetClass():GetFName():ToString() .. ":" .. id
        end
    end
end

-- DT_MapData.OwnChapterID joined to DT_ChapterData.ChapterOrder. The map ID
-- distinguishes regions that share the same persistent Unreal world.
local mapChapters={
    xigu=1, fujizhilin=2, lujiacun=3, pangzhen=4, houjie=4, zhengdaodaying=5,
    dengdingshandao=6, meiguhu=7, meigu_yiji=7, xuesesenlin=8, ximeng=10, duanhunshan=11, duanhunya=12,
}

local singleRegionWorlds={
    pbz_xigu_wp="xigu", pbz_fujizhilin_wp="fujizhilin", pbz_houjie_wp="houjie",
    pbz_dengdingshandao_wp="dengdingshandao", pbz_huanshuyiji2_wp="meigu_yiji", pbz_ximeng_wp="ximeng",
}

-- BPF_HouShou_CantLeave sets the chapter-nine entry tag in PBZ_Pangzhen_WP.
-- This world contains two regions. Ask the native map service which owns
-- that trigger before raising a trainer's reward there.
local snakeHouseEntry = {X=-184551.02, Y=222454.36, Z=-2355}

function Rewards.chapter(mapId, hasTag, worldName, map)
    local area=mapId and mapId:lower()
    local world=worldName and worldName:lower():match("([%w_]+)$")
    if not mapChapters[area] then area=singleRegionWorlds[world] end
    if hasTag and (area=="xuesesenlin" or (mapChapters[area] and world=="pbz_pangzhen_wp" and map))
        and (hasTag("xssl.蛇屋.不可离开") or hasTag("xssl.蛇屋.可以离开")) then
        if area=="xuesesenlin" then return 9 end
        local ok, entryRegion=pcall(function()
            local id=map:GetMapIDByLocation(snakeHouseEntry)
            return (type(id)=="string" and id or id:ToString()):lower()
        end)
        if ok and entryRegion==area then return 9 end
    end
    if area=="fujizhilin" and hasTag and hasTag("fjzl.风雪数据层.激活") then
        return 8
    end
    return mapChapters[area] or 1
end

function Rewards.amount(key, chapter)
    local hash = 0
    for i = 1, #key do hash = (hash * 31 + key:byte(i)) % 65521 end
    local previous=(chapter or 1)-1
    return 50 + 10 * (hash % 41) + 500*previous + 50*previous*previous
end

function Rewards.receipt(save, key)
    local wins = save.trainerDustWins
    if not wins or not key then return end
    if wins[key] then return wins[key] end
    -- Native FNames and hexadecimal placement IDs can change display case.
    -- Old saves can also name a returning NPC by a different placement.
    local folded=key:lower()
    local identity=placementOwners[folded] or folded
    for recorded,amount in pairs(wins) do
        local other=recorded:lower()
        if (placementOwners[other] or other)==identity then return amount end
    end
end

local function reserve(save, key, amount)
    if Rewards.receipt(save, key) then return false, "already_paid" end
    local wins = save.trainerDustWins or {}
    wins[key] = amount
    save.trainerDustWins = wins
    return true
end

local function undo(save, key, amount)
    if not save.trainerDustWins or save.trainerDustWins[key] ~= amount then return false end
    save.trainerDustWins[key] = nil
    return true
end

-- Both calls run on the game thread. Reserve first so even a reentrant victory
-- callback cannot pay twice. A native callback may throw after moving the money.
function Rewards.pay(store, player, key, chapter, dustBonus)
    if not key then return false, "unknown_npc" end
    local before = player:GetCurrentDust()
    -- Native ChangeDustNum credits exactly the requested integer. NPC first
    -- wins use the equipped drop bonus once, before reserving their receipt.
    local amount = math.floor(Rewards.amount(key, chapter)*(1+(dustBonus or 0))+.5)
    local reserved, why = store.update(reserve, key, amount)
    if not reserved then return false, why end
    local ok, err = pcall(function() player:ChangeDustNum(true, amount) end)
    local added = player:GetCurrentDust() - before
    if added > 0 then return true, added end
    local undone, failure = store.update(undo, key, amount)
    if not undone then return false, failure end
    return false, ok and "wallet_unchanged" or tostring(err)
end

return Rewards
