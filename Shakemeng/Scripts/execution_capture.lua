local Roster,Store,catalogue,variantFor,helpers,healthOf,busy,presentation,usesCarriageCombat = ...
local Execution = {}
local active,observed,observedHandle,component,componentOwner,lastError
local interruptedByLoad
local completed={}
local function valid(o) return o and o:IsValid() end
local function now(world)
    return StaticFindObject("/Script/Engine.Default__GameplayStatics"):GetTimeSeconds(world)
end
local function livingPlayer(s)
    local player=helpers.GetPlayer()
    if not valid(player) or player:GetAddress()~=s.player or busy() then return end
    local world=player:GetWorld()
    if not valid(world) or world:GetAddress()~=s.world then return end
    local hp=healthOf(player:GetPropertyValue("AttributeSetBase"),"Health")
    if hp and hp>0 then return player,world end
end
local function weak(ref)
    if not ref then return end
    local ok,obj=pcall(function() return ref:Get() end)
    if ok then return obj end
    return ref
end
-- Both sides of a native execution can emit blood. Its action owns the
-- matching ability even when the emitter is attached to a separate weapon.
local function nativeBlood(action,s,library)
    local ability=action:GetAbility()
    if not valid(ability) then return end
    local info=ability:GetPropertyValue("Execution Info")
    if not s.handle or not info or not info.ExecutionHandle or info.ExecutionHandle.Handle~=s.handle then return end
    local player,target=weak(info.Executor),weak(info.Target)
    if not valid(player) or player:GetAddress()~=s.player or not valid(target) or target:GetAddress()~=s.target then return end
    local ref=action:GetPropertyValue("NiagaraEffect")
    if not ref then return end
    local path=library:Conv_SoftObjectReferenceToString(ref)
    if type(path)~="string" then path=path:ToString() end
    return path:match("/(NS_Blood[%w_]*)%.%1$")~=nil
end
local function pair(player)
    local address=player:GetAddress()
    if componentOwner~=address or not valid(component) then
        component=player:GetComponentByClass(StaticFindObject("/Script/SGameExecution.ExecutionComponent"))
        componentOwner=address
    end
    if not valid(component) then return end
    local info=component.CurrentExecutionInfo
    if not info or info.IsTarget then return end
    local executor,target=weak(info.Executor),weak(info.Target)
    if valid(executor) and executor:GetAddress()==address and valid(target) then return target,info.ExecutionHandle.Handle end
end
local function close()
    local session=active
    active=nil
    if session and session.clip then session.clip:close() end
end
function Execution.clear()
    completed={}
    if active then
        interruptedByLoad={world=active.world,player=active.player,target=active.target,handle=active.handle}
    end
    observed,observedHandle,component,componentOwner=nil,nil,nil,nil
    close()
end
local function cancelled(ability)
    local info=ability:GetPropertyValue("Execution Info")
    if not info or info.IsTarget then return end
    local player,target=weak(info.Executor),weak(info.Target)
    local localPlayer=helpers.GetPlayer()
    if not valid(player) or not valid(target) or not valid(localPlayer)
        or localPlayer:GetAddress()~=player:GetAddress() then return end
    local address=target:GetAddress()
    local s=active
    if s and s.player==player:GetAddress() and s.target==address and s.handle==info.ExecutionHandle.Handle then
        close()
    end
    -- The component can keep both weak pointers after the ability has ended.
    -- Suppress only this execution so a new attempt on the same enemy can start.
    local current,handle=pair(player)
    if valid(current) and current:GetAddress()==address and handle==info.ExecutionHandle.Handle then
        observed,observedHandle=address,handle
    end
end
local function saveCompleted()
    local s=completed[1]
    if not s then return end
    local player=helpers.GetPlayer()
    if not valid(player) then return end
    local world=player:GetWorld()
    if not valid(world) then return end
    if player:GetAddress()~=s.player or world:GetAddress()~=s.world then completed={};return end
    local time=now(world)
    if s.retryAt and time<s.retryAt then return end
    s.retryAt=time+1
    local saved,reason=Store.update(Roster.captureExecution,s.entry,catalogue)
    if completed[1]~=s then return end
    if saved or reason=="already_captured" or reason=="seal_required" or reason=="not_capturable" then
        table.remove(completed,1)
    end
    if saved or reason~=s.lastFailure then
        print("[Shakemeng] Seal execution "..s.entry.name.." "..(saved and "captured" or tostring(reason)))
    end
    s.lastFailure=reason
end
local function settle(s)
    if active~=s or not s.entry.defeated or not s.entry.completed then return end
    completed[#completed+1]=s
    close()
    saveCompleted()
end
function Execution.observe()
    saveCompleted()
    if active then return end
    local player=helpers.GetPlayer()
    if not valid(player) or busy() then observed=nil; return end
    local target,handle=pair(player)
    if not valid(target) then observed=nil; return end
    local address=target:GetAddress()
    local world=player:GetWorld()
    if not valid(world) or not valid(target:GetWorld()) or world:GetAddress()~=target:GetWorld():GetAddress() then return end
    -- LoadGame can run before the old pawn releases CurrentExecutionInfo.
    if interruptedByLoad then
        if interruptedByLoad.world==world:GetAddress() and interruptedByLoad.player==player:GetAddress()
            and interruptedByLoad.target==address and interruptedByLoad.handle==handle then return end
        interruptedByLoad=nil
    end
    if observed==address and observedHandle==handle then return end
    observed,observedHandle=address,handle
    local path=target:GetClass():GetFullName():match("^%S+ (.+)$")
    local variant=variantFor(path)
    if not variant or usesCarriageCombat(world:GetFullName(),variant.class) then return end
    for _,s in ipairs(completed) do
        if s.entry.path==variant.path then return end
    end
    local hp=healthOf(target:GetPropertyValue("AttributeSetBase"),"Health")
    if not hp or hp<=0 then return end
    local save=Store.load()
    if not save then
        -- First-load initialization can finish while this native pair is still
        -- active. Recheck its handle, life and ownership on the next observation.
        observed,observedHandle=nil,nil
        return
    end
    if not save.hasSeal or Roster.ownsExecutionVariant(save,variant.id,variant.path,catalogue) then return end
    local clip=presentation.start(player,target)
    if not clip then return end
    active={world=world:GetAddress(),player=player:GetAddress(),target=address,handle=handle,clip=clip,started=now(world),
        entry={speciesId=variant.id,name=variant.name,class=variant.class,path=variant.path,
            assetPath=catalogue[variant.id].displayAsset or ""}}
    print("[Shakemeng] Paired seal execution started "..variant.name)
end
function Execution.onDeath(target)
    local s=active
    if not s or not valid(target) or target:GetAddress()~=s.target or not valid(target:GetWorld())
        or target:GetWorld():GetAddress()~=s.world then return end
    local player=livingPlayer(s)
    if not player then close(); return end
    -- An unrelated death after an interrupted execution cannot finish it.
    local current,handle=pair(player)
    if not valid(current) or current:GetAddress()~=s.target or handle~=s.handle then return end
    local hp=healthOf(target:GetPropertyValue("AttributeSetBase"),"Health")
    if hp and hp<=0 then s.entry.defeated=true; settle(s) end
end
function Execution.tick()
    local s=active
    if not s then return end
    local player,world=livingPlayer(s)
    if not player then close(); return end
    local elapsed=now(world)-s.started
    if elapsed<0 or elapsed>8 then close(); return end
    local target,handle=pair(player)
    if valid(target) then
        if target:GetAddress()~=s.target or handle~=s.handle then close(); return end
    elseif not s.entry.defeated then
        close(); return
    end
    if not s.entry.defeated then
        local hp=healthOf(target:GetPropertyValue("AttributeSetBase"),"Health")
        if hp and hp<=0 then s.entry.defeated=true end
    end
    if s.clip and s.clip:sample(elapsed) and active==s then
        s.entry.completed=true
        local clip=s.clip
        s.clip=nil
        clip:close()
    end
    settle(s)
end
local function guarded(fn,...)
    local ok,err=pcall(fn,...)
    if not ok then
        pcall(close)
        if tostring(err)~=lastError then lastError=tostring(err); print("[Shakemeng] Seal execution: "..lastError) end
    end
end
function Execution.start(suppressGround)
    for _,path in ipairs({
        "/Script/ProjectPBZ.PBZCodexSubsystem:OnCodexTrackedEnemyDied",
        "/Script/ProjectPBZ.PBZMonsterPartySpawner:HandleOnMonsterDied",
        "/Script/ProjectPBZ.ProjectPBZCharacter:HandleOnMonsterDied",
    }) do
        pcall(RegisterHook,path,function(_,target)
            if active then guarded(Execution.onDeath,target:get()) end
        end)
    end
    local pending={"GA_ExecutionAbilityBase","GA_ExecutionAbilityBase_Grab"}
    local needBloodHook=true
    local nextBind=0
    local function detect()
        if #pending>0 or needBloodHook then
            local player=helpers.GetPlayer()
            if valid(player) and os.time()>=nextBind then
                nextBind=os.time()+5
                if needBloodHook then
                    local ok=pcall(function()
                        local path="/SGameCombatSystem/Weapon/Action/GAAction_WeaponParticle.GAAction_WeaponParticle_C"
                        LoadAsset(path)
                        local library=StaticFindObject("/Script/Engine.Default__KismetSystemLibrary")
                        RegisterHook(path..":CanSpawn",function(context)
                            if suppressGround and suppressGround(context,library) then return false end
                            local s=active
                            if not s or not s.clip then return end
                            local read,suppress=pcall(nativeBlood,context:get(),s,library)
                            if read and suppress then return false end
                        end)
                    end)
                    needBloodHook=not ok
                end
                for i=#pending,1,-1 do
                    local name=pending[i]
                    local path="/SGameExecution/GA/"..name.."."..name.."_C"
                    local ok=pcall(function()
                        LoadAsset(path)
                        RegisterHook(path..":K2_OnEndAbility",function(ctx,flag)
                            if flag:get() then guarded(cancelled,ctx:get()) end
                        end)
                    end)
                    if ok then table.remove(pending,i) end
                end
            end
        end
        guarded(Execution.observe)
    end
    if LoopInGameThreadWithDelay then
        LoopInGameThreadWithDelay(120,detect)
        LoopInGameThreadWithDelay(30,function() if active then guarded(Execution.tick) end end)
    else
        local queued, ticks=false,0
        LoopAsync(30,function()
            ticks=ticks+1
            if not queued and (active or ticks>=4) then
                ticks,queued=0,true
                ExecuteInGameThread(function()
                    queued=false
                    if active then guarded(Execution.tick) else detect() end
                end,EGameThreadMethod.EngineTick)
            end
            return false
        end)
    end
end
return Execution
