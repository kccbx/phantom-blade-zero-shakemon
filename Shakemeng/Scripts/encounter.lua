local Battle = ...
if type(Battle) ~= "table" then Battle = require("battle") end
local Encounter = {}
Encounter.__index = Encounter

function Encounter.new()
    return setmetatable({}, Encounter)
end

function Encounter.frostStatus(pawn,attribute,resistance)
    if not pawn or not pawn:IsValid() then return end
    local asc=pawn.AbilitySystemComponent
    if not asc or not asc:IsValid() then return end
    if asc:HasMatchingGameplayTag({TagName=FName("CharacterState.StatusInfliction.Frost.Effect")}) then return "冰冻中" end
    local resistant=resistance and resistance:IsValid() and asc:GetGameplayEffectCount(resistance,nil,true)>0
    local attr=pawn.AttributeSetBase
    local meter=attribute(attr,"Frost_Accumulation") or 0
    if meter<=0 then return resistant and "冰冻抗性" or nil end
    local limit=attribute(attr,"Infliction_Max") or 0
    return resistant and "冰冻抗性 · 冰冻积累" or "冰冻积累",limit>0 and math.min(100,math.floor(100*meter/limit)) or nil
end

function Encounter.canResumeSameActor(carry,currentFloor,leader)
    if carry.awaitingReplacement then return false end
    -- Some guards regain health after a confirmed lethal hit. Their original
    -- encounter must still own the visible health bar before they can return.
    if carry.defeatedMember and Encounter.matchesRemaining(carry.remainingBars,leader) then return true end
    return carry.sameAfterCinematic==true or (carry.floor~=nil and currentFloor<carry.floor)
end

-- Some encounters register a character, then bind the visible bar to its shared
-- pool. The native member list also contains summons and can change on respawn.
function Encounter.poolAnchor(pool,world)
    if not pool:IsValid() or pool:GetWorld():GetAddress()~=world:GetAddress()
        or not pool:IsPoolInitialized() or pool:IsShuttingDown() then return end
    local class=pool.AnchorClass
    if not class or not class:IsValid() then return end
    local anchor
    for _,entry in ipairs(pool:GetLiveMembers()) do
        local member=entry:get()
        if member and member:IsValid() and member:GetWorld():GetAddress()==world:GetAddress()
            and member:GetClass():GetAddress()==class:GetAddress() then
            if anchor then return end
            anchor=member
        end
    end
    return anchor
end

function Encounter.hitPool(pool,boss,world,damage,affectAnchor)
    if not boss or not boss:IsValid() then return nil,"original shared pool changed" end
    local anchor=Encounter.poolAnchor(pool,world)
    if not anchor or anchor:GetAddress()~=boss:GetAddress() then return nil,"original shared pool changed" end
    local before=pool:GetPoolHealth()
    if before<=0 then return nil,"shared pool depleted" end
    local due=math.min(damage or before,before)
    if affectAnchor and due<before then
        local address=anchor:GetAddress()
        local omitted=affectAnchor(anchor) or 0
        if not pool:IsValid() then return nil,"original shared pool removed" end
        local current=pool:GetPoolHealth()
        if current<=0 then return true,current end
        local live=Encounter.poolAnchor(pool,world)
        if not live or live:GetAddress()~=address then return nil,"original shared pool changed" end
        -- A member's native hit reaction can forward damage to its pool.
        -- Only settle the part of this strike that is still outstanding.
        due=math.max(0,due-omitted-math.max(0,before-current))
        due=math.min(due,current)
    end
    if due>0 then pool:ApplyPoolDamage(due) end
    local after=pool:IsValid() and pool:GetPoolHealth() or 0
    return after<=0,after
end

local supportNames={
    BP_Monster_XianZhe_C="弦者",
    BP_Monster_GoldMaskMan_C="金面人",
    BP_Monster_IronMaskMan_C="铁面人",
    BP_Monster_HuaShan_RedTroop_Soldier_C="剑阵随从",
}

function Encounter.displayName(class,species)
    local codexName=species and species.codexNames and species.codexNames[class]
    return codexName or supportNames[class] or (species and species.name)
end

function Encounter.targetActor(controller)
    if not controller or not controller:IsValid() then return end
    local board=controller.Blackboard
    if not board or not board:IsValid() then return end
    local target=board:GetValueAsObject(FName("TargetActor"))
    if target and target:IsValid() then return target end
end

-- Read the living actors attached to the actual encounter. Summons can have
-- their faction overridden by the spawning ability (including the serpent's archer).
function Encounter.participants(player,boss,registered,pool,summoner,previous)
    local world=player:GetWorld():GetAddress()
    local playerId,bossId=player:GetAddress(),boss:GetAddress()
    local members={}
    local function here(pawn)
        if not pawn or not pawn:IsValid() then return false end
        local w=pawn:GetWorld()
        return w and w:IsValid() and w:GetAddress()==world
    end
    local function add(pawn,source)
        if not here(pawn) then return end
        local id=pawn:GetAddress()
        if id==playerId or id==bossId or members[id] or pawn.bHidden then return end
        local controller=pawn:GetController()
        local attr=pawn:GetPropertyValue("AttributeSetBase")
        if not attr or not attr.Health or attr.Health.CurrentValue<=0 or not controller or not controller:IsValid() then return end
        local ok,attitude=pcall(function() return controller:BlueprintGetTeamAttitudeTowards(player) end)
        if not ok or (attitude~=0 and attitude~=2) then return end
        members[id]={pawn=pawn,side=attitude==0 and "player" or "boss",source=source,
            instance=pawn:GetFName():ToString(),class=pawn:GetClass():GetFName():ToString()}
    end
    local resolver=StaticFindObject("/Script/SGameAI.Default__MobGroup")
    local group=resolver and resolver:IsValid() and resolver:ResolveMobGroupForActor(boss)
    if group and group:IsValid() then
        for _,entry in ipairs(group:GetAliveMemberPawns()) do
            local pawn=entry:get()
            add(pawn,"group")
        end
    end
    for _,pawn in pairs(registered or {}) do add(pawn,"bar") end
    if here(pool) and pool:IsPoolInitialized() and not pool:IsShuttingDown() then
        for _,entry in ipairs(pool:GetLiveMembers()) do add(entry:get(),"pool") end
    end
    local owners={[playerId]=true,[bossId]=true}
    if here(summoner) then
        owners[summoner:GetAddress()]=true
        add(summoner,"summoner")
    end
    for id in pairs(members) do owners[id]=true end
    for _,ability in ipairs(FindAllOf("GA_SummonPassive_MonsterBase_C") or {}) do
        local outer=ability:IsValid() and ability:GetOuter()
        for _=1,3 do
            if not outer or not outer:IsValid() then break end
            if owners[outer:GetAddress()] then
                ability.SpawnedSummonInstances:ForEach(function(_,entry) add(entry:get().Pawn,"summon") end)
                break
            end
            outer=outer:GetOuter()
        end
    end
    for _,row in pairs(members) do
        row.hasBossBar=registered~=nil and registered[row.pawn:GetAddress()]~=nil
    end
    -- A quest ally can belong to a different group. Only include a character
    -- actively fighting an encounter member, as witnessed by its controller.
    local known={boss}
    for _,member in pairs(members) do known[#known+1]=member.pawn end
    local character=StaticFindObject("/Script/Engine.Character")
    if character and character:IsValid() then
        for _,source in ipairs(known) do
            local target=Encounter.targetActor(source:GetController())
            if target and target:IsA(character) then add(target,"target") end
        end
    end
    -- A quest ally can keep attacking after the boss turns back toward Soul.
    for id,member in pairs(previous or {}) do
        local pawn=member.pawn
        if member.side=="player" and not members[id]
            and here(pawn) and pawn:GetAddress()==id and pawn:GetFName():ToString()==member.instance then
            local target=Encounter.targetActor(pawn:GetController())
            if target then
                local targetId=target:GetAddress()
                local opponent=members[targetId]
                if targetId==bossId or (opponent and opponent.side=="boss") then add(pawn,"target") end
            end
        end
    end
    return members
end

-- Instanced abilities are outered to their owning character or its ASC.
-- Reading a class default's ActorInfo can dereference a missing native owner.
function Encounter.hasNativeAbility(actor,className)
    local id=actor:GetAddress()
    for _,ability in ipairs(FindAllOf(className) or {}) do
        local outer=ability:IsValid() and ability:GetOuter()
        for _=1,3 do
            if not outer or not outer:IsValid() then break end
            if outer:GetAddress()==id then return true end
            outer=outer:GetOuter()
        end
    end
    return false
end

function Encounter.multiTarget(candidates,preferred,groupOf)
    local shared,first
    for id,target in pairs(candidates) do
        local group=groupOf(target.boss)
        if not group or not group:IsValid() then return end
        local address=group:GetAddress()
        if shared and shared~=address then return end
        shared=address
        if not first or id<first then first=id end
    end
    local target=candidates[preferred] or candidates[first]
    if target then
        target.registered={}
        for id,entry in pairs(candidates) do target.registered[id]=entry.boss end
    end
    return target
end

-- A native action can defeat more than one boss before the menu returns.
-- Compare survivors with the identities recorded before the world was resumed.
function Encounter.remainingBars(currentAddress,worldId,registered,originals)
    local others={}
    for address,pawn in pairs(registered or {}) do
        if address~=currentAddress and pawn:IsValid() and (not originals or originals[address]) then
            local world=pawn:GetWorld()
            local name=pawn:GetFullName()
            if world and world:IsValid() and world:GetAddress()==worldId and (not originals or originals[address]==name) then
                local attributes=pawn:GetPropertyValue("AttributeSetBase")
                if attributes and attributes.Health and attributes.Health.CurrentValue>0 then others[address]=name end
            end
        end
    end
    return next(others) and others or nil
end

function Encounter.matchesRemaining(others,actor)
    return others and actor and actor:IsValid() and others[actor:GetAddress()]==actor:GetFullName()
end

function Encounter.settlementTarget(candidate,address,instance,poolAddress)
    if not candidate or (candidate.pool and candidate.pool:GetAddress())~=poolAddress then return end
    for _,pawn in ipairs({candidate.boss,candidate.groupLeader}) do
        if pawn:IsValid() and pawn:GetAddress()==address and pawn:GetFullName()==instance then return pawn end
    end
end

function Encounter.recordGroupDeath(group,pawn)
    if not group or not group.actors or not pawn or not pawn:IsValid() then return end
    for _,actor in ipairs(group.actors) do
        if actor.address==pawn:GetAddress() and actor.instance==pawn:GetFullName() then
            local attrs=pawn:GetPropertyValue("AttributeSetBase")
            if attrs and attrs.Health and attrs.Health.CurrentValue<=0 then actor.dead=true end
            return
        end
    end
end

function Encounter.hasLaterOpponent(group)
    if not group.actors then return true end
    for i=group.index+1,#group.actors do
        if not group.actors[i].dead then return true end
    end
    return false
end

-- A multi-boss bar is ambiguous until every living actor can be traced to
-- one of the encounter's own spawners. Remember each instance across turns.
function Encounter.groupTarget(group, candidates, spawned)
    local count=0
    for _ in pairs(candidates) do count=count+1 end
    if not group.actors then
        if count~=#group.members then return end
        local originals=spawned(group.members)
        local actors={}
        for i,member in ipairs(group.members) do
            local address=originals[member.spawner]
            local target=candidates[address]
            if not target or target.class~=member.class then return end
            actors[i]={address=address,instance=target.instance}
        end
        group.actors=actors
    end
    local first
    local expected=0
    for i=group.index,#group.members do
        local actor=group.actors[i]
        if not actor.dead then
            local target=candidates[actor.address]
            if not target or target.instance~=actor.instance or target.class~=group.members[i].class then return end
            first=first or i
            expected=expected+1
        end
    end
    if first and expected==count then
        group.index=first
        return candidates[group.actors[first].address]
    end
end

-- Several bars can belong to one summoner. Use an original summon before
-- the caster, and leave mixed or unconfirmed encounters to the game.
function Encounter.summonTarget(candidates,ownerOf)
    local owner, choice, priority
    for address,target in pairs(candidates) do
        local source=ownerOf(target.boss)
        if not source or owner and source:GetAddress()~=owner:GetAddress() then return end
        owner=source
        local rank=address==source:GetAddress() and 2 or 1
        if not choice or rank<priority or rank==priority and address<choice.boss:GetAddress() then
            choice,priority=target,rank
        end
    end
    if choice then choice.summoner=owner end
    return choice
end

function Encounter:start(context)
    if self.active then
        return nil, "already_active"
    end
    local npc = context and context.mode == "npc"
    if npc and (not context.trainerId or not context.worldId or not context.bossMonster) then
        return nil, "trainer_required"
    end
    if not npc and (not context or not context.bossId or not context.inBossBattle or context.bossMaxHp <= 0) then
        return nil, "boss_battle_required"
    end
    if not context.playerMonster and not (context.playerTeam and context.playerTeam[1]) then
        return nil, "monster_required"
    end
    self.active = {
        trainerId = context.trainerId,
        bossId = context.bossId,
        worldId = context.worldId,
        battle = context.previousBattle or Battle.new(context.playerMonster, context.bossMonster, context.equippedItems, context.playerTeam),
    }
    if context.previousBattle then context.previousBattle:nextBoss(context.bossMonster) end
    self.active.battle.companionDamageScale = context.companionDamageScale
    if context.bossHealth then self.active.battle:bindBossHealth(context.bossHealth) end
    return self.active.battle
end

function Encounter:finish(reason, currentContext)
    local active = self.active
    if not active then
        return nil, "no_active_duel"
    end
    if reason == "completed" and not active.battle.winner then
        return nil, "duel_in_progress"
    end
    active.battle:releaseBossHealth()
    self.active = nil
    local sameFight = not active.trainerId and currentContext and currentContext.inBossBattle
        and currentContext.bossId == active.bossId and currentContext.worldId == active.worldId
    local won = reason == "completed" and active.battle.winner == "player"
    return {
        bossId = active.bossId,
        defeatBoss = sameFight == true and won,
        npcWon = won and active.trainerId ~= nil and currentContext ~= nil
            and currentContext.trainerId == active.trainerId and currentContext.worldId == active.worldId,
    }
end

return Encounter
