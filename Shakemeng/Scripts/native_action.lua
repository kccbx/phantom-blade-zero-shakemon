local I18n=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[/\\])")).."i18n.lua")
local T=I18n.text
local Grab=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[/\\])")).."grab_pose.lua")
local Encounter,Battle,attacks=...
local NativeAction={}

-- Only an accepted party command advances the original world. Original
-- behavior trees, dialogue gates, summons and faction relations run together.
local pending
local visualSession
local visualHooks={}
local groundEffects={
    NS_Scavenger_BladeWater_Ground_101=true,NS_Scavenger_Spear_Water_101=true,
    NS_Scavenger_SpearOutbreak_101=true,NS_Scavenger_WaterOutbreak_103=true,
    NS_Scavenger_WaterOutbreak_106=true,NS_Scavenger_Water_101=true,
    NS_Scavenger_Water_103=true,NS_Scavenger_Water_104=true,NS_Scavenger_Water_105=true,
}
local ordinaryMoves={SpecialAttack=true,Skill=true,HeavyAttack=true,CA=true}
local function visualNote(session,key,message)
    session.visualNotes=session.visualNotes or {}
    if session.visualNotes[key] then return end
    session.visualNotes[key]=true
    print("[Shakemeng] Native visual "..message)
end

-- CanSpawn is shared with the execution blood filter. Reject just this native
-- visual before Niagara borrows a component. Nothing can freeze on the next
-- command page or remain hidden when the pool reuses it for another actor.
local function ordinaryBossAction(session,effect)
    local action=session.nativeAction
    local scene=session.scene
    if not action or not scene or scene.grab or scene.commandGrabView or action.pc.bCinematicMode==true
        or not scene.camera:IsValid() or action.pc:GetViewTarget():GetAddress()~=scene.camera:GetAddress() then return end
    local caster=effect:GetAvatarActor()
    if not caster:IsValid() or not session.boss:IsValid() or caster:GetAddress()~=session.boss:GetAddress() then return end
    local ability=effect:GetAbility()
    if not ability:IsValid() then return end
    local move=ability:GetClass():GetFName():ToString()
    local family=move:match("^GA_Scavenger_(.+)_C$")
    if family and ordinaryMoves[family:gsub("^P2_",""):match("^([%a]+)_%d")] then return move end
end

function NativeAction.suppressGround(context,library)
    local session=visualSession
    if not session then return end
    local ok,block=pcall(function()
        local effect=context:get()
        local move=ordinaryBossAction(session,effect)
        if not move then return end
        local ref=effect:GetPropertyValue("NiagaraEffect")
        if not ref then return end
        local path=library:Conv_SoftObjectReferenceToString(ref)
        if type(path)~="string" then path=path:ToString() end
        local name=path:match("^/PBZVFXPack/VFX/BattleFX/Scavenger/(NS_[%w_]+)%.%1$")
        if groundEffects[name] then
            visualNote(session,name,"blocked "..name.." for "..move)
            return true
        end
        visualNote(session,"other","kept other emitter "..path.." for "..move)
    end)
    if ok then return block end
    visualNote(session,"ground-error","ground unavailable: "..tostring(block))
end

local function installShakeHook(session)
    if visualHooks.shake then return end
    local path="/MagCombatAbilities/Actions/GAA_CameraShake.GAA_CameraShake_C:Shake"
    local ok,why=pcall(RegisterHook,path,function(context)
        local current=visualSession
        if not current then return end
        local done,reason=pcall(function()
            local effect=context:get()
            local move=ordinaryBossAction(current,effect)
            if not move then return end
            local handle,source=effect.ShakeHandle,effect.SpawnedSourceActor
            if handle and handle:IsValid() or source and source:IsValid() then
                effect:StopShake()
                visualNote(current,"shake","stopped own shake for "..move)
            end
        end)
        if not done then visualNote(current,"shake-error","shake unavailable: "..tostring(reason)) end
    end)
    if ok then visualHooks.shake=true
    else visualNote(session,"shake-hook","shake hook unavailable: "..tostring(why)) end
end

local function restore(action)
    if action.poseTick~=nil then
        local ok=pcall(function()
            if action.poseMesh:IsValid() then action.poseMesh.VisibilityBasedAnimTickOption=action.poseTick end
        end)
        if ok then action.poseTick=nil end
    end
    if action.input then
        local ok=pcall(function()
            if action.player:IsValid() and action.pc:IsValid() then action.player:EnableInput(action.pc) end
        end)
        if ok then action.input=nil end
    end
    if action.handle then
        local ok=pcall(function()
            if action.ability:IsValid() then action.ability:RemoveActiveGameplayEffect(action.handle,-1) end
        end)
        if ok then action.handle=nil end
    end
    return not (action.input or action.handle or action.poseTick~=nil)
end

function NativeAction.retry()
    if pending and restore(pending) then pending=nil end
end

function NativeAction.stop(session,continueRound)
    local action=session.nativeAction
    if not action then return end
    if visualSession==session then visualSession=nil end
    if action.sweepTimer then CancelDelayedAction(action.sweepTimer) end
    session.assistPlaybacks=continueRound and action.playbacks or nil
    session.assistHold=continueRound and action.hold or nil
    session.nativeAction=nil
    if not restore(action) then
        pending=action
        print("[Shakemeng] Retrying original combat input or protection cleanup")
    end
end

-- One turn-system strike at the native attack's contact frame. Rewinding a
-- montage counts as a new play; resampling or opening the next menu cannot hit twice.
function NativeAction.crossed(previous,montage,position,contact,baseline)
    local fresh=not previous or previous.montage~=montage or position+.001<previous.position
    local consumed=not fresh and previous.consumed
    local crossed=not consumed and position>=contact
    return {montage=montage,position=position,consumed=consumed or crossed},crossed and not baseline
end

-- Sweep a socket sphere relative to Soul's moving capsule. Clip the movement
-- between samples to the authored part of the montage that can cause damage.
local function touchesCapsule(a,b,first,last,extent,radius)
    local dx,dy,dz=b.X-a.X,b.Y-a.Y,b.Z-a.Z
    local planar=dx*dx+dy*dy
    local function near(dot,speed)
        local t=first
        if speed>0 then t=math.max(first,math.min(last,-dot/speed)) end
        local x,y=a.X+dx*t,a.Y+dy*t
        local z=math.max(0,math.abs(a.Z+dz*t)-extent)
        return x*x+y*y+z*z<=radius*radius
    end
    local dot=a.X*dx+a.Y*dy
    return near(dot,planar) or near(dot+(a.Z-extent)*dz,planar+dz*dz)
        or near(dot+(a.Z+extent)*dz,planar+dz*dz)
end

local function sphereContact(action,mesh,previous,position,move,baseline,eligible)
    local start=move.impactSeconds
    local finish=start+move.sphere.duration
    local fresh=not previous or position+.001<previous.position
    local state=fresh and {position=position} or previous
    local prior=state.position
    state.position=position
    if state.consumed or baseline and fresh and position>=start or prior>finish then
        state.consumed=true
        return state,false
    end
    if not eligible then state.point=nil;return state,false end
    local socket=FName(move.sphere.socket)
    if not mesh:DoesSocketExist(socket) then state.point=nil;return state,false end
    local capsule=action.player.CapsuleComponent
    if not capsule or not capsule:IsValid() then state.point=nil;return state,false end
    local lib=action.mathLib or StaticFindObject("/Script/Engine.Default__KismetMathLibrary")
    action.mathLib=lib
    local offset=move.sphere.offset
    local center=offset and lib:TransformLocation(mesh:GetSocketTransform(socket,0),offset) or mesh:GetSocketLocation(socket)
    local transform=capsule:K2_GetComponentToWorld()
    local relative=lib:InverseTransformLocation(transform,center)
    local scale=transform.Scale3D
    local point={X=relative.X*scale.X,Y=relative.Y*scale.Y,Z=relative.Z*scale.Z}
    local last=state.point
    state.point=point
    -- A command or switch can reposition the scene while the montage is paused.
    -- Start the next sweep at the current socket, without charging a paused hit.
    if baseline then return state,false end
    if position<start then return state,false end
    local lo,hi=0,1
    if last and position>prior then
        lo=math.max(0,(start-prior)/(position-prior))
        hi=math.min(1,(finish-prior)/(position-prior))
    elseif position>finish then
        state.consumed=true
        return state,false
    end
    local radius=capsule:GetScaledCapsuleRadius()
    local extent=math.max(0,capsule:GetScaledCapsuleHalfHeight()-radius)
    local hit=touchesCapsule(last or point,point,lo,hi,extent,radius+move.sphere.radius)
    state.consumed=hit or position>=finish
    return state,hit
end

local function targetsSoul(pawn,session,action)
    local controller=pawn:GetController()
    local target=Encounter.targetActor(controller)
    return target~=nil and target:GetAddress()==session.playerAddress and controller:BlueprintGetTeamAttitudeTowards(action.player)==2
end

-- Each blade sweep keeps actors it has already touched so the same blade
-- cannot damage them twice. Soul remains in this list under the native guard.
local function weaponContacts(action,pawn,playerAddress)
    if not action.bulletSystem then
        local library=StaticFindObject("/Script/Engine.Default__SubsystemBlueprintLibrary")
        action.bulletSystem=library:GetWorldSubsystem(action.player,StaticFindObject("/Script/SGameCombatSystem.BulletSubsystem"))
    end
    if not action.sweepClass then action.sweepClass=StaticFindObject("/Script/PBZCombatAsset.PBZ_SweepTraceBullet") end
    local found={}
    local bullets=action.bulletSystem.Bullets
    for i=1,#bullets do
        local bullet=bullets[i]
        if bullet:IsValid() and bullet:IsA(action.sweepClass) then
            local owner=bullet.BulletOwnerAvatar
            local trace=bullet.SweepTraceModule
            if owner:IsValid() and owner:GetAddress()==pawn:GetAddress() and trace:IsValid() then
                local ignored=trace.IgnoredActors
                for j=1,#ignored do
                    local actor=ignored[j]
                    if actor:IsValid() and actor:GetAddress()==playerAddress then
                        local path=bullet.BulletData:GetFullName():match("^%S+ (.+)$")
                        if path then found[path:lower()]=true end
                        break
                    end
                end
            end
        end
    end
    return found
end

local function applySupportContact(session,action,member,pawn,attrs,package,move)
    local behind=false
    if session.battle.player.guard and move.shieldImpact then
        local origin=action.player:K2_GetActorLocation()
        local front=session.boss:K2_GetActorLocation()
        local incoming=pawn:K2_GetActorLocation()
        local x,y=front.X-origin.X,front.Y-origin.Y
        local u,v=incoming.X-origin.X,incoming.Y-origin.Y
        local length=math.sqrt((x*x+y*y)*(u*u+v*v))
        behind=length>0 and (x*u+y*v)/length < -.173648
    end
    local event=session.battle:receiveSupportAttack(move,attrs.Attack.CurrentValue,attrs.ShachiAttack.CurrentValue,
        behind,function(amount) return session.hitSupport(pawn,amount) end,pawn)
    if event then
        local name=member.name or "敌方助战"
        local message=event.evaded and T("%s的攻击被避开了。",name) or
            T("%s出手，%s受到 %d 点伤害。",name,session.battle.player.monster.name,event.damage)
        if event.blocked then message=T("%s的攻击击中盾牌，造成 %d 点伤害。",name,event.damage) end
        if event.shieldBroke then message=message..T(" 盾牌破碎了。") end
        if event.brokenShieldAsset then session.scene:breakShield(session.scene.team[session.scene.slot],event.brokenShieldAsset) end
        if (event.counterDamage or 0)>0 then
            local shown=math.max(1,math.floor(event.counterDamage+.5))
            message=message..T(" 尖刺使%s损失 %d 点生命。",name,shown)
        end
        if event.refilledMedicine then message=message.." "..T("%s因击败对手恢复了 1 次本局用量。",event.refilledMedicine) end
        session.hud:render(session.battle,message,"",event.snapshot)
        print(("[Shakemeng] Original assist attack source=%s montage=%s slot=%d damage=%d"):format(
            member.instance,package,session.battle.player.position,event.damage))
    end
end

local function advanceExecution(session,action,member,tracks,grip,hits,cursor,caught)
    local nextHit=hits[grip.nextHit]
    while nextHit and cursor>=nextHit.impactSeconds do
        grip.nextHit=grip.nextHit+1
        if caught and session.battle.player.hp>0 then
            local pawn=member.pawn
            applySupportContact(session,action,member,pawn,pawn.AttributeSetBase,tracks.package,nextHit)
        end
        nextHit=hits[grip.nextHit]
    end
end

local function sampleExecution(session,action,id,member,tracks,baseline)
    local victim,time=Grab.montage(action.player,true)
    local hits=tracks.executions[victim]
    local grip=tracks.grip
    if not hits then
        tracks.lastUnpaired=tracks.position
        if grip then grip.lost=true end
        return
    end
    local held=action.hold
    if not grip and held and held.id==id and held.tracks.instance==member.instance and held.grip.victim==victim
        and time+.001>=held.grip.time and held.tracks.package==tracks.package then
        grip=held.grip
        tracks.grip,tracks.captive=grip,held.tracks.captive
        held.tracks=tracks
    end
    if not grip or grip.victim~=victim or time+.001<grip.time then
        -- Soul can change from the struggle montage to its lethal branch
        -- during one hold. That branch still belongs to the original slot.
        tracks.captive=tracks.captive or session.battle.player
        grip={victim=victim,nextHit=1}
        tracks.grip=grip
    end
    baseline=baseline or grip.lost
    grip.lost=nil
    grip.time=time
    local cursor=tracks.attackerClock and tracks.position or time
    local nextHit=hits[grip.nextHit]
    if tracks.attackerClock and tracks.lastUnpaired then
        while nextHit and nextHit.impactSeconds<=tracks.lastUnpaired do
            grip.nextHit=grip.nextHit+1
            nextHit=hits[grip.nextHit]
        end
    end
    tracks.lastUnpaired=nil
    if action.hold and action.hold.grip==grip then action.hold.observed=true end
    if not nextHit then return end
    if grip.confirmed and cursor<nextHit.impactSeconds then return end
    local source=Grab.attacker(victim,session.boss,session.participants,Grab.montage)
    grip.confirmed=source and source:GetAddress()==member.pawn:GetAddress()
    if grip.confirmed and not tracks.attackerClock then
        if not action.hold or action.hold.grip~=grip then
            action.hold={id=id,source=source,tracks=tracks,grip=grip,hits=hits,observed=true}
        end
    elseif action.hold and action.hold.grip==grip then
        action.hold=nil
    end
    advanceExecution(session,action,member,tracks,grip,hits,cursor,
        not baseline and grip.confirmed and tracks.captive==session.battle.player)
end

-- The doctor can leave the successful grab montage before Soul's authored
-- execution hits. Continue only the already identified victim animation.
local function sampleHeldVictim(session,action,baseline)
    local hold=action.hold
    if not hold or hold.observed then return end
    local member=session.participants and session.participants[hold.id]
    local victim,time=Grab.montage(action.player,true)
    if not member or member.side~="boss" or member.instance~=hold.tracks.instance or not member.pawn:IsValid()
        or not hold.source:IsValid() or hold.source:GetAddress()~=member.pawn:GetAddress()
        or victim~=hold.grip.victim or time+.001<hold.grip.time then action.hold=nil;return end
    local other,_,ambiguous=Grab.attacker(victim,session.boss,session.participants,Grab.montage)
    local attrs=member.pawn.AttributeSetBase
    if other or ambiguous or not attrs or not attrs:IsValid() or attrs.Health.CurrentValue<=0 then action.hold=nil;return end
    hold.grip.time=time
    advanceExecution(session,action,member,hold.tracks,hold.grip,hold.hits,time,
        not baseline and hold.tracks.captive==session.battle.player)
end

local function sampleEnemy(session,action,id,member,baseline)
    local pawn=member.pawn
    if not pawn:IsValid() then action.playbacks[id]=nil;return end
    local attrs=pawn.AttributeSetBase
    if not attrs or not attrs:IsValid() or attrs.Health.CurrentValue<=0 then action.playbacks[id]=nil;return end
    local mesh=pawn.Mesh
    local anim=mesh and mesh:IsValid() and mesh:GetAnimInstance()
    local montage=anim and anim:IsValid() and anim:GetCurrentActiveMontage()
    if not montage or not montage:IsValid() then action.playbacks[id]=nil;return end
    local address=montage:GetAddress()
    local tracks=action.playbacks[id]
    if not tracks or tracks.montage~=address or tracks.instance~=member.instance then
        local package=montage:GetFullName():match("^%S+ (.+)%.[^./]+$")
        tracks={montage=address,instance=member.instance,package=package,move=attacks[package]}
        if package then tracks.executions,tracks.attackerClock=Grab.assistTracks(package:match("([^/]+)$")) end
        action.playbacks[id]=tracks
    end
    local move=tracks.move
    if not move and not tracks.executions then return end
    local position=anim:Montage_GetPosition(montage)
    if tracks.knockout and position+.001>=tracks.position then
        tracks.position=position
        return
    end
    if tracks.position and (position+.001<tracks.position or baseline and math.abs(position-tracks.position)>.001) then
        -- Rebase contacts after a pause. A forward-moving grab still owns its
        -- original victim, including when Soul changes to its lethal branch.
        local captive=position>tracks.position and tracks.captive or nil
        tracks={montage=address,instance=member.instance,package=tracks.package,move=move,
            executions=tracks.executions,attackerClock=tracks.attackerClock,captive=captive}
        action.playbacks[id]=tracks
    end
    tracks.position=position
    if tracks.executions and (session.allowNativeGrabs or action.startedPaired) then sampleExecution(session,action,id,member,tracks,baseline) end
    if not move or tracks.attackerClock or tracks.finished or session.battle.player.hp<=0 then return end
    local eligible,sweeps
    local count=move.followups and 1+#move.followups or 1
    local remaining=false
    for index=1,count do
        local hit=index==1 and move or move.followups[index-1]
        local playback,crossed
        if hit.nativeSweep then
            playback=tracks[index] or {}
            if not playback.consumed then
                sweeps=sweeps or weaponContacts(action,pawn,session.playerAddress)
                playback.consumed=sweeps[hit.nativeSweep:lower()]
                crossed=playback.consumed and not baseline
            end
        elseif hit.sphere then
            if eligible==nil and not (tracks[index] and tracks[index].consumed) then eligible=targetsSoul(pawn,session,action) end
            playback,crossed=sphereContact(action,mesh,tracks[index],position,hit,baseline,eligible)
        else
            playback,crossed=NativeAction.crossed(tracks[index],address,position,hit.impactSeconds,baseline)
        end
        tracks[index]=playback
        if not playback.consumed then remaining=true end
        if crossed then
            if not pawn:IsValid() or attrs.Health.CurrentValue<=0 or session.battle.player.hp<=0 then return end
            local canHit
            if hit.nativeSweep then
                -- The blade already touched Soul, even if its owner aimed at an ally.
                local controller=pawn:GetController()
                canHit=controller and controller:IsValid() and controller:BlueprintGetTeamAttitudeTowards(action.player)==2
            else
                if eligible==nil then eligible=targetsSoul(pawn,session,action) end
                canHit=eligible
            end
            if canHit then
                applySupportContact(session,action,member,pawn,attrs,tracks.package,hit)
                if session.battle.player.hp<=0 then tracks.knockout=true;return end
            end
        end
    end
    tracks.finished=not remaining
end

function NativeAction.sample(session,baseline)
    local action=session.nativeAction
    if action.hold then action.hold.observed=false end
    if baseline then
        for id in pairs(action.playbacks) do
            local member=session.participants and session.participants[id]
            if not member or member.side~="boss" then action.playbacks[id]=nil end
        end
    end
    for id,member in pairs(session.participants or {}) do
        if member.side=="boss" and session.battle.player.hp>0 then
            local ok,why=pcall(sampleEnemy,session,action,id,member,baseline)
            if not ok and not action.errors[id] then
                print("[Shakemeng] Original assist attack unavailable: "..tostring(why))
                action.errors[id]=true
            end
        end
    end
    if action.hold and not action.hold.observed then
        local ok,why=pcall(sampleHeldVictim,session,action,baseline)
        if not ok then
            action.hold=nil
            print("[Shakemeng] Original victim montage unavailable: "..tostring(why))
        end
    end
end

-- The HUD samples at 33 ms. A contacting weapon sweep can disappear between
-- those samples. While its montage is active, read its hit list each game tick.
local function startSweepSampling(session,action)
    if not LoopInGameThreadWithDelay or not CancelDelayedAction or not session.nativeActors then return end
    action.sweepTimer=LoopInGameThreadWithDelay(1,function()
        if session.nativeAction~=action then return true end
        if session.battle.winner or session.battle.phaseEnded or session.battle.player.hp<=0 then return end
        for id,track in pairs(action.playbacks) do
            local member=session.participants[id]
            if track.move and track.move.nativeSweep and not track.finished and not track.knockout
                and member and member.side=="boss" and not action.errors[id]
                and not session.gameplay:IsGamePaused(session.world) then
                local ok,why=pcall(sampleEnemy,session,action,id,member,false)
                if not ok then
                    action.errors[id]=true
                    print("[Shakemeng] Original weapon sweep unavailable: "..tostring(why))
                end
            end
        end
    end)
end

function NativeAction.start(session,player,pc,completed)
    if pending or session.nativeAction or session.trainer or not session.boss:IsValid() then return false end
    if session.battle.player.hp<=0 then return false end
    if not player or not player:IsValid() or player:GetAddress()~=session.playerAddress or not pc or not pc:IsValid() then return false end
    local label=session.nativeActors and "同场角色行动中。" or session.statusActionLabel and session.statusActionLabel()
    local sampled,attacker=pcall(function()
        return Grab.attacker(Grab.montage(player),session.boss,session.nativeActors and session.participants,Grab.montage)
    end)
    local paired=sampled and attacker~=nil
    if not label and not paired then return false end
    local allowGrabs=paired or session.allowNativeGrabs
    local action={player=player,pc=pc,ability=player.AbilitySystemComponent,completed=completed,startedPaired=paired,
        playbacks=session.assistPlaybacks or {},hold=session.assistHold,errors={}}
    session.assistPlaybacks=nil
    session.assistHold=nil
    session.nativeAction=action
    local ok,why=pcall(function()
        -- These grab dialogues require a real hit on Soul. The native damage
        -- filter preserves his HP without turning a successful grab into a dodge.
        local effect=allowGrabs and "GE_IgnoreAllDamage" or "GE_DodgeInvulnerable"
        local guard=LoadAsset("/PBZCombatAsset/Prototypes/GameplayEffects/"..effect.."."..effect.."_C")
        assert(guard and guard:IsValid() and action.ability:IsValid(),"trainer guard unavailable")
        if action.ability:GetGameplayEffectCount(guard,nil,false)==0 then
            action.handle=action.ability:BP_ApplyGameplayEffectToTarget(guard,action.ability,1,{})
            assert(action.ability:GetGameplayEffectCount(guard,nil,false)>0,"trainer guard inactive")
        end
        if allowGrabs and player.Mesh and player.Mesh:IsValid() then
            action.poseMesh=player.Mesh
            action.poseTick=action.poseMesh.VisibilityBasedAnimTickOption
            action.poseMesh.VisibilityBasedAnimTickOption=0
        end
        player:DisableInput(pc)
        action.input=true
        action.otherBars=Encounter.remainingBars(session.bossAddress,session.worldId,session.registered)
        NativeAction.sample(session,true)
        local now=session.gameplay:GetTimeSeconds(session.world)
        -- A paired grab keeps the clock running through its victim's landing.
        -- Only active support or a native status has a five-second turn of its own.
        action.finishAt=now+(label and Battle.roundSeconds or 0)
        action.nextMemberCheck=now+1
        if session.bossSpeciesId=="043_Scavenger" and session.scene then
            installShakeHook(session)
            visualSession=session
        end
        session.gameplay:SetGamePaused(session.world,false)
        assert(not session.gameplay:IsGamePaused(session.world),"world did not resume")
        startSweepSampling(session,action)
    end)
    if not ok then
        NativeAction.stop(session)
        print("[Shakemeng] Native action unavailable: "..tostring(why))
        return false
    end
    if label then session.hud:render(session.battle,label,"") end
    return true
end

return NativeAction
