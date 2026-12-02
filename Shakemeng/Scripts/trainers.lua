local helpers, Menu, catalogue, variantForClass, readSteamChallenge, worldSubsystem, trainerIdentity = ...
local Trainers = {}
local talk, hud, pendingLine
local mountainWorld, mountainRematchPlayer
local npcBase = "/Game/PBZContent/Blueprint/Character/NPC/BP_NPC_Base.BP_NPC_Base_C"
local hook = npcBase..":OnInteractEvent"
local lineHook = "/Game/PBZContent/Blueprint/FlowGraph/UI/WBP_FlowDialog.WBP_FlowDialog_C:PlayOneDialogue"

local function valid(object) return object and object:IsValid() end

function Trainers.clear()
    talk = nil
    pendingLine = nil
    if hud then hud:destroy(); hud = nil end
end

local function mapName(id)
    local name = id and (type(id) == "string" and id or id:ToString())
    if name and name ~= "" and name:lower() ~= "none" then return name end
end

local function mapAt(map, actor)
    local ok, name = pcall(function()
        return mapName(map:GetMapIDByLocation(actor:K2_GetActorLocation()))
    end)
    if ok then return name end
end

local function sameMap(a, b)
    return a and b and a:lower() == b:lower()
end

function Trainers.currentMap(actor)
    local map = worldSubsystem(actor, "/Script/ProjectPBZ.MapSubsystem")
    if not valid(map) then return end
    local name = mapAt(map, actor)
    if not name then
        local ok, current = pcall(function() return mapName(map:GetCurrentMapID()) end)
        if ok then name = current end
    end
    return name, map
end

-- DT_MapData assigns two playable MapIDs to each of these persistent worlds.
local sharedWorlds = {pbz_zhengdaodaying_wp=true, pbz_pangzhen_wp=true, pbz_duanhun_wp=true}

-- The cliff has no OwnMapID entries in the enemy codex. Its original map
-- places one eligible Cyan Yingmei at this position, outside some camp cells.
local cliffPosition = {X=-205072.11, Y=-83781.836, Z=36732.496}
local cliffPartner = "/PBZCombatAsset/ActorData/Mobs/YingMei/BP_Monster_YingMei_Cyan.BP_Monster_YingMei_Cyan_C"
local mountainSwordswoman = "npc:BCFCE7078983ECB502_1593121396"
local mountainClass = "BP_NPC_EMei_Sword_Ice_C"
local mountainPosition = {X=-201836.03, Y=24005.295, Z=12869.621}

function Trainers.isMountainSwordswoman(actor)
    if actor:GetClass():GetFName():ToString():lower()~=mountainClass:lower() then return false end
    local id=trainerIdentity(actor)
    return id~=nil and id:lower()==mountainSwordswoman:lower()
end

-- These two cliff placements share a position and a paired story animation.
local cliffCouple = {
    bp_npc_lujieyuan_c = {site="bp_npcspawner_c_uaid_74563c6bc2bd49d102_1703731277",name="陆解元"},
    bp_npc_lujieyuan_wife_c = {site="bp_npcspawner_c_uaid_bcfce706288dd5df02_2139961497",name="小翠"},
}
local function cliffPartnerName(actor)
    local partner = cliffCouple[actor:GetClass():GetFName():ToString():lower()]
    if partner and valid(actor.NPCSpawner) and actor.NPCSpawner:GetFName():ToString():lower() == partner.site then return partner.name end
end

function Trainers.keepsNativePose(actor)
    return cliffPartnerName(actor) ~= nil or Trainers.isMountainSwordswoman(actor)
end

function Trainers.setWorld(world)
    local nextWorld = valid(world) and world:GetFullName():lower():match("pbz_duanhun_wp$") and world:GetAddress() or nil
    if mountainWorld ~= nextWorld then mountainRematchPlayer = nil end
    mountainWorld = nextWorld
end

local function within(a, b, distance)
    return (a.X-b.X)^2 + (a.Y-b.Y)^2 + (a.Z-b.Z)^2 <= distance^2
end

-- This seated NPC can remain after her story dialogue has ended.
local function findMountainTrainer()
    if not mountainWorld or talk then return end
    local player = helpers.GetPlayer()
    if not valid(player) or not valid(player:GetWorld()) or player:GetWorld():GetAddress() ~= mountainWorld then return end
    local position = player:K2_GetActorLocation()
    if not within(position, mountainPosition, 280) then mountainRematchPlayer = nil end
    if not within(position, mountainPosition, 550) then return end
    for _, actor in ipairs(FindAllOf(mountainClass) or {}) do
        if valid(actor) and valid(actor:GetWorld()) and actor:GetWorld():GetAddress() == mountainWorld
            and not actor.bHidden and actor.BIsMonster == false and within(position, actor:K2_GetActorLocation(), 280)
            and Trainers.isMountainSwordswoman(actor) and sameMap(Trainers.currentMap(actor), "DuanHunShan") then
            local playerId = player:GetAddress()
            talk = {actor=actor, worldId=mountainWorld, playerId=playerId, nearby=true,
                nearbyReady=mountainRematchPlayer == playerId, speakerName="冰剑峨眉"}
            return
        end
    end
    mountainRematchPlayer = nil
end

-- The spawner class is a soft reference. Reading its path does not load or spawn enemies.
function Trainers.regionalPool(world, trainer)
    local pool, seen = {}, {}
    local area, map
    local level=trainer and world:GetFullName():lower():match("([%w_]+)$")
    if sharedWorlds[level] then
        area, map = Trainers.currentMap(trainer)
        if not area then return pool, false end
    end
    local library = StaticFindObject("/Script/Engine.Default__KismetSystemLibrary")
    for _, spawner in ipairs(FindAllOf("BP_AISpawner_C") or {}) do
        if valid(spawner) and valid(spawner:GetWorld()) and spawner:GetWorld():GetAddress() == world:GetAddress() then
            local raw = library:Conv_SoftClassReferenceToString(spawner:GetPropertyValue("Class"))
            local path = raw and (type(raw) == "string" and raw or raw:ToString())
            local variant = variantForClass(path)
            local definition = variant and catalogue[variant.id]
            if definition and definition.displayAsset and (definition.hpBase or 0) > 0 and not seen[path:lower()]
                and (not area or sameMap(mapAt(map, spawner), area)) then
                seen[path:lower()] = true
                pool[#pool+1] = variant
            end
        end
    end
    -- Villages can stream out every nearby enemy while their trainers remain.
    -- Use the original codex's OwnMapID when no eligible placement is loaded.
    if #pool == 0 and trainer then
        area = area or Trainers.currentMap(trainer)
        if area then
            for _, definition in pairs(catalogue) do
                if definition.remnantClasses and definition.trainerRegions and definition.displayAsset and (definition.hpBase or 0) > 0 then
                    for path in pairs(definition.remnantClasses) do
                        local variant = variantForClass(path)
                        if variant and sameMap(definition.trainerRegions[variant.class], area) then
                            pool[#pool+1] = variant
                        end
                    end
                end
            end
        end
    end
    if #pool==0 and level=="pbz_duanhun_wp" and area then
        local ok, region=pcall(function() return mapName(map:GetMapIDByLocation(cliffPosition)) end)
        local visitingPartner = sameMap(area,"DuanHunShan") and Trainers.isMountainSwordswoman(trainer)
        if ok and sameMap(region,"DuanHunYa") and (sameMap(region,area) or visitingPartner) then
            local partner=variantForClass(cliffPartner)
            local definition=partner and catalogue[partner.id]
            if definition and definition.displayAsset and (definition.hpBase or 0)>0 then pool[1]=partner end
        end
    end
    return pool, #pool > 0 or area ~= nil or trainer == nil
end

local function dialogueMatches(widget, actor)
    local owner = widget:GetPropertyValue("NPCActor")
    -- Shop dialogue can omit its owner. If the game does supply an owner,
    -- a neighbouring conversation can only belong to this NPC as a participant.
    if not valid(owner) or owner:GetAddress() == actor:GetAddress() then return true end
    local participants = widget:GetPropertyValue("AllNPCActors")
    for i = 1, #participants do
        local participant = participants[i]
        if valid(participant) and participant:GetAddress() == actor:GetAddress() then return true end
    end
    return false
end

local function dialogueName(widget, actor)
    local speaker = widget:GetPropertyValue("NPCActor")
    if not valid(speaker) or speaker:GetAddress() ~= actor:GetAddress()
        or #widget:GetPropertyValue("AllNPCActors") > 1 then return end
    local line = widget:GetPropertyValue("CurrentDialogueLocData")
    if line.IsPlayerDialogue ~= false then return end
    -- The native dialogue table also identifies Soul by speaker ID, including
    -- while disguised. Those lines can leave IsPlayerDialogue false.
    local speakerId = line.Speaker
    if speakerId and type(speakerId) ~= "string" then speakerId = speakerId:ToString() end
    if speakerId == "Character_Main_1" or speakerId == "Character_Main_1_1" then return end
    local text = widget:GetPropertyValue("SpeakerText"):GetText()
    local name = type(text) == "string" and text or text:ToString()
    if name:find("%S") and not name:find("[<>%c]") then return name end
end

local function resolveParty(actor, player)
    if not talk.pool then
        local clock = StaticFindObject("/Script/Engine.Default__GameplayStatics")
        local now = clock:GetRealTimeSeconds(player:GetWorld())
        if talk.retryAt and now < talk.retryAt then return end
        local pool, resolved = Trainers.regionalPool(actor:GetWorld(), actor)
        if not resolved then talk.retryAt = now + 1; return end
        talk.pool = pool
        if #pool == 0 then Trainers.clear(); return end
    end
    return talk
end

local function scriptOwner(widget)
    local owner = widget:GetPropertyValue("NPCActor")
    if not valid(owner) or not owner:IsA(StaticFindObject(npcBase)) then return end
    local actors = widget:GetPropertyValue("AllNPCActors")
    if #actors > 1 or (#actors == 1 and (not valid(actors[1]) or actors[1]:GetAddress() ~= owner:GetAddress())) then return end
    return owner
end

local function currentDialogue(freeToChallenge, sequencePlaying)
    if not talk then return end
    local player, actor = helpers.GetPlayer(), talk.actor
    if not valid(player) or not valid(actor) or not valid(actor:GetWorld()) or not valid(player:GetWorld())
        or player:GetWorld():GetAddress() ~= talk.worldId or actor:GetWorld():GetAddress() ~= talk.worldId
        or player:GetAddress() ~= talk.playerId or actor.bHidden or actor.BIsMonster then
        Trainers.clear()
        return
    end
    local p, q = player:K2_GetActorLocation(), actor:K2_GetActorLocation()
    if not within(p, q, talk.nearby and 280 or 450) then Trainers.clear(); return end
    if talk.nearby then
        -- In the field, the game's L3 crouches Soul before a hold can finish.
        -- Preserve a previously offered challenge through that stance change.
        if not freeToChallenge(player) then Trainers.clear(); return end
        if actor:IsValidInteract(player) then
            talk.nearbyReady = true
            talk.invalidSince = nil
        elseif talk.nearbyReady and player.bIsCrouched then
            talk.invalidSince = nil
        elseif talk.nearbyReady then
            -- Standing and crouching update the capsule and interaction on
            -- different frames. Suspend input until both agree again.
            local game = StaticFindObject("/Script/Engine.Default__GameplayStatics")
            local now = game:GetRealTimeSeconds(player:GetWorld())
            talk.invalidSince = talk.invalidSince or now
            talk.holdStart = nil
            if now - talk.invalidSince >= .5 then Trainers.clear() end
            return
        else
            Trainers.clear()
            return
        end
    end
    for _, widget in ipairs(FindAllOf("WBP_FlowDialog_C") or {}) do
        if valid(widget) and valid(widget:GetWorld()) and widget:GetWorld():GetAddress() == talk.worldId
            and widget:IsVisible() and (not talk.widgetId or widget:GetAddress() == talk.widgetId) then
            if talk.nearby then Trainers.clear(); return end
            if talk.widgetId then
                local owner = scriptOwner(widget)
                if not valid(owner) or owner:GetAddress() ~= actor:GetAddress() then Trainers.clear(); return end
                local sequence = widget:GetPropertyValue("LevelSequecnerPlayer")
                if (valid(sequence) and sequence:IsPlaying()) or sequencePlaying(player:GetWorld())
                    or not (widget:GetPropertyValue("CanSkip") or widget:GetPropertyValue("HasCloseChoice")) then
                    if hud then hud:destroy(); hud=nil end
                    talk.stickReleased, talk.holdStart, talk.requested = false, nil, nil
                    return
                end
            end
            if dialogueMatches(widget, actor) then
                talk.visible = true
                if not talk.speakerName then
                    local ok, name = pcall(dialogueName, widget, actor)
                    if ok then talk.speakerName = name end
                end
                if talk.widgetId and not talk.speakerName then return end
                return resolveParty(actor, player)
            end
        end
    end
    if talk.nearby then
        local current = resolveParty(actor, player)
        if current then mountainRematchPlayer = nil end
        return current
    end
    local game = StaticFindObject("/Script/Engine.Default__GameplayStatics")
    -- A merchant can finish an animation and move the camera for several
    -- seconds before the native conversation widget becomes visible.
    if talk.visible or game:GetTimeSeconds(player:GetWorld()) - talk.started > 8 then Trainers.clear() end
end

local function rememberTalk(actor, widgetId)
    local player = helpers.GetPlayer()
    if not valid(actor) or actor.BIsMonster ~= false or not valid(player) or actor.bHidden then return end
    local world = player:GetWorld()
    if not valid(world) or not valid(actor:GetWorld()) or actor:GetWorld():GetAddress() ~= world:GetAddress() then return end
    local game = StaticFindObject("/Script/Engine.Default__GameplayStatics")
    talk = {actor=actor, worldId=world:GetAddress(), playerId=player:GetAddress(), started=game:GetTimeSeconds(world),
        widgetId=widgetId}
end

function Trainers.start(busy, challenge, viewCovered, freeToChallenge, sequencePlaying, nativeMenuOpen)
    local keyboardAvailable=not IsKeyBindRegistered(Key.H)
    if not keyboardAvailable then print("[Shakemeng] NPC challenge key H already bound") end
    local registered, lineRegistered, queued, lastError = false, false, false, nil
    local function guarded(fn)
        local ok, err = pcall(fn)
        if not ok and tostring(err) ~= lastError then
            lastError = tostring(err)
            print("[Shakemeng] NPC challenge error: "..lastError)
        end
    end
    local function observeLine(widget)
        if talk or busy() or not valid(widget) then return end
        -- The Blueprint can notify us before it populates NPCActor or displays
        -- the line. Keep only this widget and let the UI finish its update.
        pendingLine = {widget=widget, ticks=8}
    end
    local function resolveLine()
        if not pendingLine then return end
        local widget = pendingLine.widget
        pendingLine.ticks = pendingLine.ticks - 1
        if not valid(widget) or talk then pendingLine = nil; return end
        if widget:IsVisible() then
            local actor = scriptOwner(widget)
            if actor then rememberTalk(actor, widget:GetAddress()) end
        end
        if talk or pendingLine.ticks == 0 then pendingLine = nil end
    end
    local function requestChallenge(current)
        if nativeMenuOpen and nativeMenuOpen(current.actor:GetWorld()) then
            current.requested=nil
            return
        end
        if viewCovered and viewCovered(helpers.GetPlayerController()) then
            if not current.widgetId then current.requested = true end
            return
        end
        current.requested = nil
        local world = current.actor:GetWorld()
        local pool = current.pool
        local partner = pool[math.random(#pool)]
        local actor = current.actor
        local className = actor:GetClass():GetFName():ToString()
        local name = current.speakerName or cliffPartnerName(actor)
        if not name and className:lower() == "bp_npc_lianxie_c" then name = "炼邪" end
        if current.nearby then mountainRematchPlayer = current.playerId end
        print(("[Shakemeng] NPC draw world=%s class=%s pool=%d species=%s"):format(
            world:GetFullName(), className, #pool, partner.id))
        Trainers.clear()
        challenge(actor, partner, name)
    end
    local stickKey
    local function heldChallenge(current,controller)
        local down
        if readSteamChallenge then down=readSteamChallenge(false,true) end
        local source=down~=nil and "steam" or nil
        if down==nil and valid(controller) then
            stickKey=stickKey or {KeyName=FName("Gamepad_LeftThumbstick")}
            down=controller:IsInputKeyDown(stickKey)
            source="native"
        end
        if current.stickSource~=source then
            current.stickSource=source
            current.stickReleased,current.holdStart=false,nil
        end
        if viewCovered and viewCovered(controller) or nativeMenuOpen and nativeMenuOpen(current.actor:GetWorld()) then
            current.stickReleased,current.holdStart=false,nil
        elseif not down then
            current.stickReleased,current.holdStart=down==false,nil
        elseif current.stickReleased then
            local game=StaticFindObject("/Script/Engine.Default__GameplayStatics")
            local now=game:GetRealTimeSeconds(current.actor:GetWorld())
            current.holdStart=current.holdStart or now
            if now-current.holdStart>=.6 then
                current.stickReleased,current.holdStart=false,nil
                return true
            end
        end
        return false
    end
    local mountainTick = 0
    LoopAsync(240,function()
        mountainTick = (mountainTick + 1) % 5
        if not queued and (not registered or talk or pendingLine or ((mountainWorld or not lineRegistered) and mountainTick == 0)) then
            queued = true
            ExecuteInGameThread(function()
                queued = false
                guarded(function()
                    if not registered then
                        if not valid(StaticFindObject(hook)) then return end
                        registered = pcall(RegisterHook,hook,function(ctx)
                            if not busy() then guarded(function()
                                Trainers.clear()
                                rememberTalk(ctx:get())
                            end) end
                        end)
                        if registered then print("[Shakemeng] NPC dialogue hook ready") end
                    end
                    if not lineRegistered and valid(StaticFindObject(lineHook)) then
                        lineRegistered = pcall(RegisterHook,lineHook,function(ctx)
                            guarded(function() observeLine(ctx:get()) end)
                        end)
                        if lineRegistered then
                            for _, widget in ipairs(FindAllOf("WBP_FlowDialog_C") or {}) do
                                if valid(widget) and widget:IsVisible() then observeLine(widget) end
                            end
                        end
                    end
                    if busy() then Trainers.clear(); return end
                    resolveLine()
                    findMountainTrainer()
                    local current = currentDialogue(freeToChallenge, sequencePlaying)
                    if current and (current.requested or heldChallenge(current,helpers.GetPlayerController())) then
                        requestChallenge(current)
                    elseif current then
                        if not hud then hud=Menu.new(current.actor:GetWorld(),helpers.GetPlayerController(),"notice") end
                        hud:trainerNotice(keyboardAvailable)
                    end
                end)
            end,EGameThreadMethod.EngineTick)
        end
        return false
    end)
    if not keyboardAvailable then return end
    RegisterKeyBind(Key.H,function()
        ExecuteInGameThread(function()
            guarded(function()
                if busy() then return end
                findMountainTrainer()
                local current = currentDialogue(freeToChallenge, sequencePlaying)
                if current then requestChallenge(current) end
            end)
        end,EGameThreadMethod.EngineTick)
    end)
end

return Trainers
