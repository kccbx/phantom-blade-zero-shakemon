-- Visual-only duel actors. Native combatants never move or run AI for presentation.
local Scene = {}
Scene.__index = Scene
local Grab=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])")).."grab_pose.lua")
local GrabCommand=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])")).."grab_command.lua")
local GrabAudio=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])")).."grab_audio.lua")
local FrostMotion=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])")).."frost_motion.lua")
Scene.hasPairedGrab=Grab.available
Scene.commandGrab=GrabCommand.forClass

-- The camera aims at a point this far above the ground (waist height), not at
-- the middle of a monster. Framing maths must use it, otherwise a tall model is
-- fitted to the full frame height and its head still clips off the top.
local AIM_HEIGHT = 105
local function soulSpot(trainerDuel)
    -- Stand behind the partner on the far side of the NPC arena, above the HP panel.
    if trainerDuel then return -210,-280 end
    return -330,90
end

local function valid(o) return o and o:IsValid() end
local function inWorld(object,world)
    local ownerWorld=object:GetWorld()
    return valid(ownerWorld) and ownerWorld:GetAddress()==world:GetAddress()
end
local function safe(fn, default)
    local ok, value = pcall(fn)
    if ok then return value end
    return default
end
local function cls(path)
    local o = StaticFindObject(path)
    assert(valid(o), "Missing scene class " .. path)
    return o
end
local function vec(v) return {X=v.X,Y=v.Y,Z=v.Z} end
local function quat(q) return {X=q.X,Y=q.Y,Z=q.Z,W=q.W} end
local function mul(a,b)
    return {X=a.W*b.X+a.X*b.W+a.Y*b.Z-a.Z*b.Y,
        Y=a.W*b.Y-a.X*b.Z+a.Y*b.W+a.Z*b.X,
        Z=a.W*b.Z+a.X*b.Y-a.Y*b.X+a.Z*b.W,
        W=a.W*b.W-a.X*b.X-a.Y*b.Y-a.Z*b.Z}
end
local function yawq(yaw)
    local h=math.rad(yaw)*.5
    return {X=0,Y=0,Z=math.sin(h),W=math.cos(h)}
end
local function transform(p,q,s)
    return {Translation=p or {X=0,Y=0,Z=0},Rotation=q or yawq(0),Scale3D=s or {X=1,Y=1,Z=1}}
end
local function copy(t) return transform(vec(t.Translation),quat(t.Rotation),vec(t.Scale3D)) end
local function rotate(v,yaw)
    local a=math.rad(yaw)
    return {X=v.X*math.cos(a)-v.Y*math.sin(a),Y=v.X*math.sin(a)+v.Y*math.cos(a),Z=v.Z}
end
local function ownedBy(component,actor)
    local owner=component:GetOwner()
    for _=1,4 do
        if not valid(owner) then return false end
        if owner:GetAddress()==actor:GetAddress() then return true end
        owner=owner:GetOwner()
    end
    return false
end
local function later(delay, fn)
    if ExecuteInGameThreadWithDelay then
        return ExecuteInGameThreadWithDelay(delay,fn)
    end
    ExecuteWithDelay(delay,function()
        ExecuteInGameThread(fn,EGameThreadMethod.EngineTick)
    end)
end

function Scene:spawn(path,p,yaw)
    local actor=self.world:SpawnActor(cls(path),p,{Pitch=0,Yaw=yaw or 0,Roll=0})
    assert(valid(actor),"Cannot spawn duel display actor")
    self.actors[#self.actors+1]=actor
    actor:SetActorEnableCollision(false)
    return actor
end

function Scene:point(x,y,z)
    local d=rotate({X=x,Y=y,Z=z or 0},self.yaw)
    return {X=self.origin.X+d.X,Y=self.origin.Y+d.Y,Z=self.origin.Z+d.Z}
end

-- Rotate the entire line-up together, keeping the player on the left in every view.
-- Score the fighters first, then the trainers and the ground at both feet.
function Scene:chooseFacing(player, opponent, wild, seated)
    local library=cls("/Script/Engine.Default__KismetSystemLibrary")
    local ignore={player,opponent}
    local colour={R=0,G=0,B=0,A=0}
    local function blocked(a,b)
        return library:LineTraceSingle(player,a,b,0,true,ignore,0,{},true,colour,colour,0)
    end
    local original=self.yaw
    local soulX,soulY=soulSpot(not wild)
    local probes={
        {-155,0,80,5},{-155,0,165,5},{175,0,85,5},{175,0,175,5},{175,0,245,3},
        {soulX,soulY,115,1},
    }
    if not wild then probes[#probes+1]={345,-75,115,1} end
    local trainerSlots={{soulX,soulY},{345,-75}}
    local maximum=wild and 28 or 45
    local bestAngle,bestScore,firstScore=0,-1,nil
    local bestOrigin,atNativeSpot=self.origin,false
    local function search(anchor)
        for _,angle in ipairs({0,45,-45,90,-90,135,-135,180}) do
            self.yaw=original+angle
            if anchor then
                local offset=rotate({X=345,Y=-75,Z=0},self.yaw)
                self.origin={X=anchor.X-offset.X,Y=anchor.Y-offset.Y,Z=anchor.Z}
            end
            local camera=self:point(-528,748,396)
            local score=0
            for _,point in ipairs(probes) do
                if not blocked(camera,self:point(point[1],point[2],point[3])) then score=score+point[4] end
            end
            for _,x in ipairs({-155,175}) do
                if blocked(self:point(x,0,70),self:point(x,0,-70)) then score=score+2 end
            end
            if not wild then
                for _,slot in ipairs(trainerSlots) do
                    local x,y=slot[1],slot[2]
                    local feet=self:point(x,y,12)
                    -- A crate can cover the whole lower body while the trainer's
                    -- face is still visible. Each trainer needs floor and clearance.
                    if (anchor and x==345) or (not blocked(self:point(x,y,175),feet) and blocked(feet,self:point(x,y,-65))) then
                        score=score+6
                    end
                    if not blocked(camera,self:point(x,y,32)) then score=score+2 end
                end
            end
            firstScore=firstScore or score
            if score>bestScore or (anchor and not atNativeSpot and score==bestScore) then
                bestAngle,bestScore,bestOrigin,atNativeSpot=angle,score,self.origin,anchor~=nil
            end
            if score==maximum then break end
        end
    end
    if seated and not wild and valid(opponent.Mesh) then
        -- A seated or paired animation needs the original actor and its scenery.
        search(vec(opponent.Mesh:K2_GetComponentLocation()))
    else
        search()
        if not wild and bestScore<maximum and valid(opponent.Mesh) then
            search(vec(opponent.Mesh:K2_GetComponentLocation()))
        end
    end
    self.yaw,self.origin,self.npcAtNativeSpot=original+bestAngle,bestOrigin,atNativeSpot
    print(("[Shakemeng] %s view angle=%d visibility=%d->%d/%d"):format(
        wild and "Wild" or "Trainer",bestAngle,firstScore,bestScore,maximum))
end

function Scene:addMesh(owner,asset,source,world,referencePose)
    local mesh=owner:AddComponentByClass(cls("/Script/Engine.PoseableMeshComponent"),true,transform(),false)
    assert(valid(mesh),"Cannot create duel display mesh")
    mesh:SetHiddenInGame(true,false)
    mesh:SetSkinnedAssetAndUpdate(asset,true)
    mesh:SetCollisionEnabled(0)
    if source then
        if not referencePose then mesh:CopyPoseFromSkeletalComponent(source) end
        for i=0,source:GetNumMaterials()-1 do mesh:SetMaterial(i,source:GetMaterial(i)) end
    end
    mesh:K2_SetWorldTransform(world,false,{},true)
    mesh:SetHiddenInGame(false,false)
    return mesh
end

local function socketOnBody(part,body)
    while valid(part) do
        local parent=part:GetAttachParent()
        if valid(parent) and parent:GetAddress()==body:GetAddress() then
            local socket=part:GetAttachSocketName()
            if socket:ToString()~="None" then return socket end
            return
        end
        part=parent
    end
end

local function attachRestWeapon(part,body)
    if not part.nativeOffset or not body:DoesSocketExist(part.socket) then return end
    if part.mesh:K2_AttachToComponent(body,part.socket,1,1,1,false) then
        part.mesh:K2_SetRelativeTransform(part.nativeOffset,false,{},true)
        part.restAttached=true
        return true
    end
end

local function muteComponent(scene,component)
    if not safe(function() return component:IsVisible() end,false) then return false end
    scene.hidden[#scene.hidden+1]={component=component,visible=true}
    safe(function() component:SetVisibility(false,false) end)
    return true
end

local function occupiedHand(part,body)
    local socket=socketOnBody(part,body)
    local name=socket and socket:ToString():lower()
    return name=="weapon_r" or name=="weapon_r_socket"
end

local function copiesBodyPose(part,body,nested)
    if nested and safe(function()
        local leader=part.LeaderPoseComponent:Get()
        return valid(leader) and leader:GetAddress()==body:GetAddress()
    end,false) then return true end
    local animation=part:GetPropertyValue("AnimClass")
    if not valid(animation) or animation:GetFName():ToString()~="Hun_CopyPose_C" then return false end
    while valid(part) and part:GetAttachSocketName():ToString()=="None" do
        part=part:GetAttachParent()
        if valid(part) and part:GetAddress()==body:GetAddress() then return true end
        if not nested then return false end
    end
    return false
end

local function forgeTools(source)
    if source:GetClass():GetFName():ToString()~="BP_NPC_LianXie_C" then return end
    -- The standing smith leaves these on her anvil, which stays in the workshop.
    local tools={}
    for field,socket in pairs({LianXie_Weapon="center_of_mass",LianXie_LongBlade="interaction"}) do
        local part=source[field]
        if valid(part) and part:GetAttachSocketName():ToString():lower()==socket then
            tools[part:GetAddress()]=true
        end
    end
    return tools
end

function Scene:cloneActor(source,x,y,facing,scale,animate,referencePose,emptyRightHand)
    local display={owner=self:spawn("/Script/Engine.Actor",self:point(x,y,0),0),parts={}}
    local pivot=source.Mesh:K2_GetComponentLocation()
    local delta=self.yaw+facing-source:K2_GetActorRotation().Yaw
    -- Skeletal weapons retain their native socket transform. Body cloth is
    -- attached separately once the display body has been fitted to the camera.
    local body=source.Mesh
    local omit=animate=="trainer" and forgeTools(source)
    local components=FindAllOf("SkeletalMeshComponent") or {}
    if valid(body) then
        -- Some enemies use SkeletalMeshComponentBudgeted for their main mesh.
        local listed=false
        for _,part in ipairs(components) do
            if valid(part) and part:GetAddress()==body:GetAddress() then listed=true; break end
        end
        if not listed then components[#components+1]=body end
    end
    for _,part in ipairs(components) do
        if valid(part) and ownedBy(part,source) and not part.bHiddenInGame
            and not (omit and omit[part:GetAddress()])
            and (animate~="trainer" or part:GetAddress()==body:GetAddress() or (part:IsVisible() and not part:GetOwner().bHidden)) then
            local asset=part:GetSkeletalMesh_DEPRECATED()
            if emptyRightHand and part:GetAddress()~=body:GetAddress() and occupiedHand(part,body) then
                -- Equipped weapons can belong to a separate actor. Hiding the
                -- original character alone leaves that actor visible.
                muteComponent(self,part)
            elseif not referencePose and valid(asset) and part:GetAddress()~=body:GetAddress()
                and safe(function() return copiesBodyPose(part,body,animate=="trainer") end,false) then
                display.poseFollowers=display.poseFollowers or {}
                table.insert(display.poseFollowers,{
                    name=part:GetFName():ToString(),nativeAsset=asset,sourceMaterials=part,parent="body"
                })
            elseif valid(asset) then
                local wt=copy(part:K2_GetComponentToWorld())
                local d=rotate({X=(wt.Translation.X-pivot.X)*scale,
                    Y=(wt.Translation.Y-pivot.Y)*scale,Z=(wt.Translation.Z-pivot.Z)*scale},delta)
                local base=self:point(x,y,0)
                wt.Translation={X=base.X+d.X,Y=base.Y+d.Y,Z=base.Z+d.Z}
                wt.Rotation=mul(yawq(delta),wt.Rotation)
                wt.Scale3D={X=wt.Scale3D.X*scale,Y=wt.Scale3D.Y*scale,Z=wt.Scale3D.Z*scale}
                local copyPart={mesh=self:addMesh(display.owner,asset,part,wt,
                    referencePose and body:GetAddress()==part:GetAddress()),base=wt}
                if animate=="trainer" then copyPart.source=part end
                display.parts[#display.parts+1]=copyPart
                if body:GetAddress()==part:GetAddress() then display.body=copyPart end
                if animate then
                    if display.body==copyPart then
                        display.asset=asset
                    else
                        copyPart.socket=safe(function() return socketOnBody(part,body) end)
                        if copyPart.socket then
                            if safe(function() return asset:GetFName():ToString():lower():find("shield",1,true) end) then
                                copyPart.originalShield=part
                            end
                            copyPart.nativeOffset=safe(function()
                                local socket=body:GetSocketTransform(copyPart.socket,0)
                                return copy(cls("/Script/Engine.Default__KismetMathLibrary"):MakeRelativeTransform(
                                    part:K2_GetComponentToWorld(),socket))
                            end)
                        end
                    end
                end
            end
        end
    end
    if animate then
        display.unavailablePoses={}
        for _,part in ipairs(display.parts) do
            if part~=display.body and not part.socket then
                if animate~="trainer" then display.asset=nil; break end
                -- An independently animated prop has no body socket. Keep its
                -- own native pose; it does not define the trainer's skeleton.
                display.independent=display.independent or {}
                table.insert(display.independent,part)
            end
        end
        if display.body then
            for _,part in ipairs(display.parts) do
                if attachRestWeapon(part,display.body.mesh) then part.base=copy(part.mesh:K2_GetComponentToWorld()) end
            end
        end
    end
    if #display.parts==0 and not referencePose then error("No visible native meshes on " .. source:GetFName():ToString()) end
    return display
end

function Scene:holdsOriginalShield(pawn)
    if not valid(pawn) or not valid(pawn.Mesh) or not self.opponent then return false end
    for _,part in ipairs(self.opponent.parts) do
        local shield=part.originalShield
        local owner=valid(shield) and shield:GetOwner()
        if valid(owner) and not owner.bHidden and not shield.bHiddenInGame then
            local socket=socketOnBody(shield,pawn.Mesh)
            if socket and socket:ToString():lower():find("weapon_l",1,true) then return true end
        end
    end
    return false
end

-- How tall the frame is at a given distance, then scale the mesh to fill that
-- height up to `fraction`. Derived from the horizontal FOV (50 deg) and the 16:9
-- aspect, so it adapts to any body size instead of a hard-coded threshold.
-- Never enlarges: scale is capped at 1.
local function viewportAspect(world)
    local size=safe(function()
        return cls("/Script/UMG.Default__WidgetLayoutLibrary"):GetViewportSize(world)
    end)
    return size and size.X>0 and size.Y>0 and size.X/size.Y or 16/9
end

function Scene:fitScale(asset, worldPos, label, fraction, appearance)
    local bounds = safe(function() return asset:GetBounds() end, nil)
    local extent = bounds and safe(function() return bounds.BoxExtent.Z end, nil) or nil
    local height = extent and extent * 2 or 0
    if height <= 0 then return 1 end
    if appearance and (appearance.offset or appearance.scale) then
        local scale=appearance.scale and appearance.scale.Z or 1
        local rise=appearance.offset and appearance.offset.Z or 0
        height=math.max(height*scale,(bounds.Origin.Z+extent)*scale+rise)
    end
    local cam = safe(function() return self.camera:K2_GetActorLocation() end, nil)
    if not cam then return 1 end
    local dx, dy, dz = worldPos.X - cam.X, worldPos.Y - cam.Y, worldPos.Z - cam.Z
    local dist = math.sqrt(dx * dx + dy * dy + dz * dz)
    if dist < 1 then return 1 end
    local vfov = 2 * math.atan(math.tan(math.rad(25)) / viewportAspect(self.world))
    -- Usable vertical space from the model's feet up to the top edge of the
    -- frame. The bottom edge is below ground, so it never constrains us.
    local halfHeight = dist * math.tan(vfov / 2)
    local available = AIM_HEIGHT + halfHeight
    local s = available * (fraction or 0.95) / height
    if s > 1 then s = 1 end
    print(("[Shakemeng] Fit %s height=%.0f dist=%.0f room=%.0f scale=%.2f"):format(
        tostring(label), height, dist, available, s))
    return s
end

-- Fit the paused pose, including any weapons copied as separate skeletal parts.
-- Each frustum plane limits a uniform scale about the feet at the display point.
function Scene:fitWildBoss(display, anchor)
    local lib=cls("/Script/Engine.Default__KismetSystemLibrary")
    local aspect=viewportAspect(self.world)
    local cam=self.camera:K2_GetActorLocation()
    local forward=self.camera:GetActorForwardVector()
    local right=self.camera:GetActorRightVector()
    local up=self.camera:GetActorUpVector()
    local halfWidth=math.tan(math.rad(self.camera.CameraComponent.FieldOfView)*.5)
    local top=halfWidth/aspect*.68
    local side=halfWidth*.95
    local function dot(x,y,z,axis) return x*axis.X+y*axis.Y+z*axis.Z end
    local ax,ay,az=anchor.X-cam.X,anchor.Y-cam.Y,anchor.Z-cam.Z
    local depth=dot(ax,ay,az,forward)
    local centerX,centerY=dot(ax,ay,az,right),dot(ax,ay,az,up)
    local scale=1
    local function constrain(room,overhang)
        if room>0 and overhang>room then scale=math.min(scale,room/overhang) end
    end
    for _,part in ipairs(display.parts) do
        local origin,extent={},{}
        lib:GetComponentBounds(part.mesh,origin,extent,{})
        if extent.Z and extent.Z>0 then
            for _,sx in ipairs({-1,1}) do
                for _,sy in ipairs({-1,1}) do
                    -- Increasing world Z always brings a point closer to the
                    -- top and side planes of this downward-looking camera.
                    local x=origin.X+sx*extent.X-anchor.X
                    local y=origin.Y+sy*extent.Y-anchor.Y
                    local z=origin.Z+extent.Z-anchor.Z
                    local d=dot(x,y,z,forward)
                    local h=dot(x,y,z,right)
                    constrain(top*depth-centerY,dot(x,y,z,up)-top*d)
                    constrain(side*depth-centerX,h-side*d)
                    constrain(side*depth+centerX,-h-side*d)
                end
            end
        end
    end
    if scale<1 then
        for _,part in ipairs(display.parts) do
            local t=part.base
            for _,axis in ipairs({"X","Y","Z"}) do
                t.Translation[axis]=anchor[axis]+(t.Translation[axis]-anchor[axis])*scale
                t.Scale3D[axis]=t.Scale3D[axis]*scale
            end
            if not part.restAttached then part.mesh:K2_SetWorldTransform(t,false,{},true) end
        end
    end
    print(("[Shakemeng] Wild boss fit parts=%d aspect=%.2f scale=%.3f"):format(#display.parts,aspect,scale))
end

-- These components stay attached during recoil and switch to the animated
-- body during moves. Hair on a weapon follows the weapon's own bones.
local function attachOutfitPart(part,body,overrideSocket)
    local def=part.definition
    local parent=part.parent and part.parent.mesh or body
    local socket=FName(overrideSocket or def.socket or "None")
    if def.socket then assert(parent:DoesSocketExist(socket),"missing socket "..def.socket) end
    assert(part.mesh:K2_AttachToComponent(parent,socket,2,2,2,false),"could not attach")
    if def.socket then
        if def.location then part.mesh:K2_SetRelativeLocation(def.location,false,{},true) end
        part.mesh:K2_SetRelativeRotation(def.rotation or {Pitch=def.pitch or 0,Yaw=0,Roll=0},false,{},true)
        local s=def.scale or 1
        part.mesh:SetRelativeScale3D(def.scale3D or {X=s,Y=s,Z=s})
    else
        local held=part.parent and part.parent.definition.socket
        part.mesh:SetLeaderPoseComponent(held and parent or body,true,false)
    end
end

local function bindOutfit(display,body)
    if display.outfitBody==body then return end
    for _,part in ipairs(display.outfit) do attachOutfitPart(part,body,part.guardSocket) end
    display.outfitBody=body
end

local function applyMaterials(mesh,paths)
    for slot,path in pairs(paths) do
        local material=LoadAsset(path)
        if valid(material) then mesh:SetMaterial(slot,material)
        else print("[Shakemeng] Material unavailable "..path) end
    end
end

local function createOutfitPart(owner,def,parent,body)
    assert(def.parent=="body" or parent,"missing parent "..def.parent)
    local asset=def.nativeAsset or LoadAsset(def.asset)
    assert(valid(asset),"missing asset")
    local kind=def.effect and "/Script/Niagara.NiagaraComponent"
        or def.cloth and "/Script/ChaosClothAssetEngine.ChaosClothComponent" or "/Script/Engine.SkeletalMeshComponent"
    local mesh=owner:AddComponentByClass(cls(kind),true,transform(),false)
    assert(valid(mesh),"missing component")
    mesh:SetHiddenInGame(true,false)
    mesh:SetCollisionEnabled(0)
    mesh:SetGenerateOverlapEvents(false)
    if def.effect then
        mesh:SetAsset(asset,true)
    else
        mesh:SetSkinnedAssetAndUpdate(asset,true)
        if def.cloth and asset:GetFName():ToString()=="CA_Scavenger_Head" then
            -- Its simulated strips stretch outside the frame after a paused turn.
            -- The display copy can use the same cloth mesh skinned to the head.
            mesh:SetEnableSimulation(false)
        end
        if def.materials then applyMaterials(mesh,def.materials) end
        if def.sourceMaterials then
            for slot=0,def.sourceMaterials:GetNumMaterials()-1 do
                mesh:SetMaterial(slot,def.sourceMaterials:GetMaterial(slot))
            end
        end
    end
    local part={mesh=mesh,definition=def,parent=parent}
    attachOutfitPart(part,body)
    if def.effect then mesh:Activate(true) end
    mesh:SetHiddenInGame(false,false)
    return part
end

function Scene:addOutfit(display,definitions,body)
    local byName={}
    display.outfit={}
    for _,def in ipairs(definitions) do
        local ok,part=pcall(createOutfitPart,display.owner,def,byName[def.parent],body)
        if ok then
            display.outfit[#display.outfit+1]=part
            byName[def.name]=part
            if def.effect then
                display.effects=display.effects or {}
                display.effects[#display.effects+1]=part.mesh
            end
        else
            print("[Shakemeng] Outfit unavailable "..def.name..": "..tostring(part))
        end
    end
    display.outfitBody=body
    print("[Shakemeng] Outfit parts="..#display.outfit)
end

function Scene:copyBodyCloth(source, display)
    if not display.body then return end
    local nativeBody = source.Mesh:GetAddress()
    local clothing = display.poseFollowers or {}
    for _, component in ipairs(FindAllOf("ChaosClothComponent") or {}) do
        if valid(component) and ownedBy(component,source) and not component.bHiddenInGame and component:IsVisible() then
            local parent = component:GetAttachParent()
            local asset = component:GetPropertyValue("SkinnedAsset")
            if valid(parent) and parent:GetAddress() == nativeBody and valid(asset) then
                clothing[#clothing+1] = {name=component:GetFName():ToString(),nativeAsset=asset,sourceMaterials=component,parent="body",cloth=true}
            end
        end
    end
    if #clothing > 0 then self:addOutfit(display,clothing,display.body.mesh) end
end

local beginPose
local function prepareIdle(display, idle)
    if not idle then return end
    local details = type(idle) == "table" and idle or {}
    local asset = details.asset or idle
    local ok, sequence = beginPose(display,{asset=asset,start=0,bodyRig=details.bodyRig,sourceRig=details.sourceRig})
    if not ok then return end
    display.idleSequence = sequence
    display.idleAsset = asset
    display.idleLength = sequence:GetPropertyValue("SequenceLength")
    display.idleWindow = details.span and details or nil
    display.idleClock = 0
    display.idleTime = 0
    display.inAction = false
end

local soulIdle="/HuaShira/Characters/NPC/Hun/Hun_Stand_Idle.Hun_Stand_Idle"
local npcIdles={
    BP_NPC_LianXie_C="/HuaShira/Characters/NPC/Total/Anim/Dialogue/lianxie_idle.lianxie_idle",
}

local function idleSequencePath(asset)
    if not valid(asset) then return end
    local name=asset:GetFName():ToString():lower()
    if name:find("to_?idle") or name:find("out_?idle") then return end
    if name:match("idle$") or name:match("idle_loop$") or name:match("idle_%d+$") then
        return asset:GetFullName():match("^AnimSequence (.+)$")
    end
end

-- A native single-node idle or the active idle segment of a montage can be
-- sampled on the display without advancing the source conversation or montage.
local function trainerIdle(source,player)
    if player then return soulIdle end
    local known=npcIdles[source:GetClass():GetFName():ToString()]
    if known then return known end
    return safe(function()
        local mesh=source.Mesh
        local anim=mesh:GetAnimInstance()
        if mesh:GetAnimationMode()==1 then
            local data=mesh.AnimationData
            local current=anim:GetAnimationAsset()
            if data.bSavedLooping and valid(current) and valid(data.AnimToPlay)
                and current:GetAddress()==data.AnimToPlay:GetAddress() then return idleSequencePath(current) end
            return
        end
        local montage=anim:GetCurrentActiveMontage()
        if not valid(montage) then
            -- Read the existing linked instance. Its Idle_Normal may also hold a
            -- scripted pose (e.g. Song Xiaowu before execution), so vet the asset.
            local linked=anim:GetLinkedAnimLayerInstanceByClass(source.LinkAnimBP)
            if valid(linked) then return idleSequencePath(linked.Idle_Normal) end
            return
        end
        local position=anim:Montage_GetPosition(montage)
        local idle
        montage.SlotAnimTracks:ForEach(function(_,track)
            track:get().AnimTrack.AnimSegments:ForEach(function(_,entry)
                local seg=entry:get()
                local duration=(seg.AnimEndTime-seg.AnimStartTime)*seg.LoopingCount/math.abs(seg.AnimPlayRate)
                if position>=seg.StartPos and position<seg.StartPos+duration then
                    idle=idle or idleSequencePath(seg.AnimReference)
                end
            end)
        end)
        return idle
    end)
end

function Scene:stageTrainer(source,x,y,facing,isPlayer,keepPose)
    local nativeSpot=not isPlayer and self.npcAtNativeSpot
    local idle=not keepPose and trainerIdle(source,isPlayer)
    if nativeSpot and not idle then
        return {portrait=source.Mesh}
    end
    if nativeSpot then facing=source:K2_GetActorRotation().Yaw-self.yaw end
    local display=self:cloneActor(source,x,y,facing,nativeSpot and 1 or .85,"trainer")
    self:copyBodyCloth(source,display)
    if display.asset then prepareIdle(display,idle) end
    if not display.idleSequence then
        if nativeSpot then
            display.owner:SetActorHiddenInGame(true)
            return {portrait=source.Mesh}
        end
        display.independent=display.parts
    end
    print("[Shakemeng] Trainer idle "..source:GetFName():ToString().." "..(display.idleAsset or "native graph"))
    display.portrait=display.idleSequence and display.driver or display.body and display.body.mesh
    return display
end

local function advanceIdle(display, elapsed)
    if display and display.independent then
        for _,part in ipairs(display.independent) do
            if valid(part.source) and valid(part.mesh) then part.mesh:CopyPoseFromSkeletalComponent(part.source) end
        end
    end
    if display and display.guardTime and valid(display.driver) then
        if display.guardTime<display.guardHold then
            display.guardTime=math.min(display.guardTime+elapsed,display.guardHold)
            display.driver:SetPosition(display.guardTime,false)
        end
        return
    end
    if display and display.effects and elapsed>0 then
        for _,effect in ipairs(display.effects) do
            if valid(effect) then effect:AdvanceSimulation(1,math.min(elapsed,.1)) end
        end
    end
    if not display or display.inAction or not display.idleLength or display.idleLength <= 0
        or not valid(display.driver) then return end
    local window = display.idleWindow
    if window then
        display.idleClock = (display.idleClock + elapsed) % window.cycle
        display.idleTime = math.min(window.span,display.idleLength) * (1-math.cos(2*math.pi*display.idleClock/window.cycle))/2
    else
        display.idleTime = (display.idleTime + elapsed) % display.idleLength
    end
    display.driver:SetPosition(display.idleTime,false)
end

function Scene:updateIdle(elapsed)
    if not self.alive then return end
    if not self.grab and not self.commandGrabView and not self.handoffCovered then
        advanceIdle(self.trainer,elapsed)
        advanceIdle(self.npcTrainer,elapsed)
    end
    local player=self.team[self.slot]
    if player and not player.withdrawn then advanceIdle(player,elapsed) end
    advanceIdle(self.opponent,elapsed)
    local move=self.handoff
    if not move or self.handoffCovered then return end
    local ok,reason=xpcall(function()
        move.time=math.min(move.time+elapsed,move.duration)
        local t=move.time/move.duration
        local ease=t*t*(3-2*t)
        local presence=move.entering and ease or 1-ease
        self:offset(move.display,move.from*(1-presence),0,.12+.88*presence)
        if t<1 then return end
        self.handoff=nil
        if not move.entering then
            move.display.owner:SetActorHiddenInGame(true)
            move.display.withdrawn=true
        end
        for _,callback in ipairs(move.callbacks) do
            if not self.alive then break end
            callback()
        end
    end,debug.traceback)
    if not ok then self.handoff=nil; move.onError(reason) end
end

function Scene:stopIdleClock()
    if self.idleTimer then
        CancelDelayedAction(self.idleTimer)
        self.idleTimer=nil
    end
end

function Scene:startIdleClock()
    local gameplay = cls("/Script/Engine.Default__GameplayStatics")
    local last = gameplay:GetRealTimeSeconds(self.world)
    local function tick()
        if not self.alive or not valid(self.world) then
            self:stopIdleClock()
            return
        end
        local now=gameplay:GetRealTimeSeconds(self.world)
        if self.onClock then self.onClock(now) end
        if not self.alive then return end
        self:updateIdle(math.max(0,now-last))
        last=now
        if not self.idleTimer then later(33,tick) end
    end
    if LoopInGameThreadWithDelay and CancelDelayedAction then
        self.idleTimer=LoopInGameThreadWithDelay(33,tick)
    else
        later(33,tick)
    end
end

-- The original passive creates MIDs on this pawn's mesh slots. The duel clock
-- is paused, so sample the settled material on either side of the impact.
local function goldenMaterials(scene,display,mesh)
    local time=cls("/Script/Engine.Default__GameplayStatics"):GetTimeSeconds(scene.world)
    for slot=0,mesh:GetNumMaterials()-1 do
        local mid=mesh:CreateDynamicMaterialInstance(slot,nil,FName("None"))
        if valid(mid) then
            mid:SetScalarParameterValue(FName("Debuff_Metalize_TimeSampeIn"),time-2)
            display.goldMaterials[#display.goldMaterials+1]=mid
        end
    end
end

local function removeGold(scene,display)
    if not display or not display.goldMaterials or display.goldBroken then return end
    local time=cls("/Script/Engine.Default__GameplayStatics"):GetTimeSeconds(scene.world)
    for _,mid in ipairs(display.goldMaterials) do
        mid:SetScalarParameterValue(FName("Debuff_Metalize_TimeSampeOut"),time-1)
    end
    display.goldBroken=true
end

function Scene:assetMonster(monster, opponent, placement)
    local position=placement or self:point(opponent and 175 or -155,0,0)
    local display={owner=self:spawn("/Script/Engine.Actor",position,0),parts={}}
    local asset=LoadAsset(assert(monster.displayAsset,"Missing prototype display asset"))
    assert(valid(asset),"Missing native monster mesh")
    display.asset=asset
    display.unavailablePoses={}
    -- Meshes differ in which way they face by default: WuXuan has to be turned a
    -- further 180 degrees, so each species carries its own correction.
    local facing=self.yaw-90+(monster.displayYaw or 0)+(opponent and 180 or 0)
    -- Explicit displayScale still wins for hand-tuned cases; otherwise fit the
    -- mesh to the frame automatically so nothing can overflow the screen.
    local appearance=monster.appearance or {}
    local s = monster.displayScale or self:fitScale(asset,position,monster.name,monster.displayFitFraction,monster.appearance)
    local scale=appearance.scale or {X=1,Y=1,Z=1}
    if appearance.offset then
        local d=rotate(appearance.offset,self.yaw+(opponent and 180 or 0))
        position={X=position.X+d.X*s,Y=position.Y+d.Y*s,Z=position.Z+d.Z*s}
    end
    local mesh=self:addMesh(display.owner,asset,nil,transform(position,yawq(facing),
        {X=scale.X*s,Y=scale.Y*s,Z=scale.Z*s}))
    if appearance.materials then
        applyMaterials(mesh,appearance.materials)
        display.copyMaterials=true
    end
    if monster.goldenArmor then
        display.goldMaterials={}
        goldenMaterials(self,display,mesh)
        display.copyMaterials=true
    end
    -- A simple arm-down pose while per-species native animation mappings are researched.
    for _,bone in ipairs({"upperarm_l","upperarm_r"}) do
        if not placement and mesh:GetBoneIndex(FName(bone))>=0 then
            local r=mesh:GetBoneRotationByName(FName(bone),1)
            mesh:SetBoneRotationByName(FName(bone),{Pitch=r.Pitch,Yaw=r.Yaw,Roll=r.Roll+(bone=="upperarm_l" and -55 or 55)},1)
        end
    end
    display.parts[1]={mesh=mesh,base=copy(mesh:K2_GetComponentToWorld())}
    prepareIdle(display,monster.idlePose)
    -- Equip the body that will actually be on screen. Cloth and socketed
    -- weapons only need to register with one skeleton on entry.
    if monster.displayParts then
        self:addOutfit(display,monster.displayParts,display.idleSequence and display.driver or mesh)
        if display.goldMaterials then
            for _,part in ipairs(display.outfit) do
                if not part.definition.effect then goldenMaterials(self,display,part.mesh) end
            end
        end
    end
    display.owner:SetActorHiddenInGame(not opponent)
    return display
end

-- Hide the original combatant's visuals: the actor itself plus any particle or
-- light component parented to it (boss auras, weapon trails).
function Scene:muteActor(actor,keepActorState)
    if keepActorState then
        for _,kind in ipairs({"SkeletalMeshComponent","StaticMeshComponent","ChaosClothComponent","GroomComponent"}) do
            for _,component in ipairs(FindAllOf(kind) or {}) do
                if valid(component) and ownedBy(component,actor) then muteComponent(self,component) end
            end
        end
    else
        self.hidden[#self.hidden+1]={actor=actor,hidden=actor.bHidden}
        actor:SetActorHiddenInGame(true)
    end
    local muted=0
    for _,kind in ipairs({"ParticleSystemComponent","PointLightComponent","SpotLightComponent","NiagaraComponent"}) do
        for _,comp in ipairs(FindAllOf(kind) or {}) do
            if valid(comp) and ownedBy(comp,actor) and muteComponent(self,comp) then
                muted=muted+1
            end
        end
    end
    print("[Shakemeng] Muted actor effects="..muted)
end

function Scene:endGrab()
    local g=self.grab
    if not g then return end
    self.grab=nil
    if g.camera and valid(self.pc) and valid(self.camera) then
        safe(function()
            self.pc.bAutoManageActiveCameraTarget=false
            self.pc:SetViewTargetWithBlend(self.camera,0,0,0,false)
        end)
    end
    if valid(g.hud) and g.hudVisibility~=nil then safe(function() g.hud:SetVisibility(g.hudVisibility) end) end
    for _,component in ipairs(g.revealed) do
        if valid(component) then safe(function() component:SetVisibility(false,false) end) end
    end
    for _,owner in ipairs(g.hidden) do
        if valid(owner) then safe(function() owner:SetActorHiddenInGame(false) end) end
    end
    for i=#self.actors,g.firstActor,-1 do
        local owner=table.remove(self.actors,i)
        if valid(owner) then safe(function() owner:K2_DestroyActor() end) end
    end
end

local function grabDouble(scene,member,display,position)
    local body=scene:assetMonster({name=member.name,displayAsset=member.displayAsset,
        displayParts=member.displayParts,appearance=member.appearance,displayScale=1,goldenArmor=member.goldenArmor},false,position)
    if display.goldBroken then removeGold(scene,body) end
    scene:breakShield(body,display.brokenShieldAsset)
    return body
end

function Scene:updateGrab(action,boss,hud,members)
    local victim,position=Grab.montage(action.player,true)
    local sourcePawn,attacker,ambiguous=Grab.attacker(victim,boss,members,Grab.montage)
    local previous=self.grab
    -- The attacker's recovery can end while Soul is still playing the paired
    -- landing. Keep that same victim visible until its original montage exits.
    if not sourcePawn and not ambiguous and previous and previous.victim==victim and position>=previous.position
        and valid(previous.source) then
        sourcePawn,attacker=previous.source,previous.attacker
    end
    if not sourcePawn then
        self:endGrab()
        self.failedGrab=nil
        return false
    end
    local sourceId=sourcePawn:GetAddress()
    if self.grab and (self.grab.sourceId~=sourceId or self.grab.victim~=victim) then self:endGrab() end
    if self.failedGrab and self.failedGrab.sourceId==sourceId and self.failedGrab.victim==victim then return false end
    local ok,why=pcall(function()
        if not self.grab then
            local source=action.player.Mesh
            local g={firstActor=#self.actors+1,hidden={},revealed={},hud=hud.widget,attacker=attacker,victim=victim,
                sourceId=sourceId,source=sourcePawn,position=position}
            self.grab=g
            local member=assert(self.members[self.slot])
            local body=grabDouble(self,member,self.team[self.slot],vec(source:K2_GetComponentLocation()))
            local reference=self:addMesh(body.owner,source:GetSkeletalMesh_DEPRECATED(),nil,transform())
            reference:SetHiddenInGame(true,false)
            g.rig=Grab.bind(body.parts[1].mesh,reference)
            Grab.sample(g.rig,source)
            for _,display in pairs({self.trainer,self.opponent,self.team[self.slot],self.npcTrainer}) do
                if valid(display.owner) and not display.owner.bHidden then
                    g.hidden[#g.hidden+1]=display.owner
                    display.owner:SetActorHiddenInGame(true)
                end
            end
            for _,entry in ipairs(self.hidden) do
                local c=entry.component
                if valid(c) and ownedBy(c,sourcePawn) then
                    g.revealed[#g.revealed+1]=c
                    c:SetVisibility(true,false)
                end
            end
            body.owner:SetActorHiddenInGame(false)
            if valid(g.hud) then
                g.hudVisibility=g.hud:GetVisibility()
                g.hud:SetVisibility(1)
            end
            g.camera=true
            self.pc.bAutoManageActiveCameraTarget=self.auto
            if self.pc:GetViewTarget():GetAddress()==self.camera:GetAddress() then
                self.pc:SetViewTargetWithBlend(valid(self.previousTarget) and self.previousTarget or action.player,0,0,0,false)
            end
            print(("[Shakemeng] Paired grab %s / %s partner=%s joints=%d"):format(attacker,victim,member.name,#g.rig.bones))
        else
            self.grab.position=position
            Grab.sample(self.grab.rig,action.player.Mesh)
        end
    end)
    if not ok then
        self.failedGrab={sourceId=sourceId,victim=victim}
        self:endGrab()
        print("[Shakemeng] Paired grab unavailable: "..tostring(why))
    end
    return ok
end

-- Battle auras and skill trails are often standalone actors, so owning-actor
-- checks miss them. Silence every particle within 40m of the camera instead;
-- distant ambience (embers, rain) is left alone.
function Scene:muteNearbyEffects(cameraPos)
    local muted = 0
    for _, kind in ipairs({ "ParticleSystemComponent", "NiagaraComponent" }) do
        for _, comp in ipairs(FindAllOf(kind) or {}) do
            if valid(comp) and inWorld(comp,self.world) then
                local loc = safe(function() return comp:K2_GetComponentLocation() end, nil)
                if loc then
                    local dx, dy, dz = loc.X - cameraPos.X, loc.Y - cameraPos.Y, loc.Z - cameraPos.Z
                    if dx * dx + dy * dy + dz * dz < 4000 * 4000 and muteComponent(self,comp) then
                        muted = muted + 1
                    end
                end
            end
        end
    end
    print("[Shakemeng] Muted nearby effects=" .. muted)
end

function Scene.hideNativeWidget(name, trainer)
    local class=name:match("^(%S+)")
    if class=="WBP_FlowSubTitle_C" or class=="W_SubtitleDisplayHost_C" or class=="WB_Dialogue_C" then
        return trainer==true
    end
    return class=="W_FrontEndHUDLayout_C" or class=="WB_BossHPBar_C"
        or class=="W_TutorialBar_Hint_DoubleMedicine_C" or class=="W_questupdate_C"
        or trainer==true and (class=="WBP_FlowDialog_C" or class=="W_InteractionUI_C")
end

function Scene:commandSubtitleAudio(widget, mayResume, covered)
    if not valid(widget) or not inWorld(widget,self.world) then return end
    local id=widget:GetAddress()
    local voices=self.commandVoices
    local previous=voices and voices[id]
    if covered and not previous then return end
    if not covered and not mayResume then return end
    local paused=widget.PausedSubtitlePlayingIDs
    if not covered and (paused:GetArrayNum()==0 or not mayResume()) then return end
    local held={}
    paused:ForEach(function(_,entry) held[entry:get()]=true end)
    local matches={}
    local retained={}
    widget.PlayingIDToText:ForEach(function(key)
        local playing=key:get()
        if playing==0 then return end
        if previous and previous.ids[playing] then retained[playing]=true end
        if covered then
            if retained[playing] and not held[playing] then matches[playing]=true end
        elseif held[playing] then matches[playing]=true end
    end)
    if covered then
        if next(matches) then widget:OnGamePausedChangedEvent(true) end
        voices[id]=nil
    elseif next(matches) then
        -- This native operation resumes existing Wwise IDs without posting the line again.
        widget:ResumePausedSubtitleAudio()
        if not voices then voices={};self.commandVoices=voices end
        for playing in pairs(retained) do matches[playing]=true end
        voices[id]={widget=widget,ids=matches}
    end
end

local function stringValue(value)
    if type(value)=="string" then return value end
    return value and value:ToString()
end

-- Changing native settings can reset the speaker label to the widget designer's
-- shop title while the original line is still playing. Resolve both fields in
-- the current game language and only repair the label for that exact line.
local function restoreSubtitleSpeaker(widget, line)
    local label=widget.SpeakerText
    if not valid(label) then return end
    local library=StaticFindObject("/Script/ProjectPBZ.Default__PBZBlueprintFunctionLibrary")
    local displayed=stringValue(label:GetText())
    if not displayed or displayed=="" or displayed~=stringValue(library:MakeTextByKey("UI_Shop_09")) then return end
    local loc=widget.CurrentPlayingContentData.LocData_48_069F58C041014F59513025B3FF522B7E
    local key, speaker=stringValue(loc.Key),stringValue(loc.Speaker)
    if not key or key=="" or not speaker or speaker=="" or speaker=="None" then return end
    if key==line or stringValue(library:MakeTextByKey(key))~=line then return end
    local name=library:MakeTextByKey(speaker)
    local localized=stringValue(name)
    if localized and localized~="" and localized~=speaker and localized~=displayed then label:SetText(name) end
end

function Scene:hasOriginalSubtitle(now, mayResume, covered)
    if self.lastSubtitleCheck and now-self.lastSubtitleCheck<.2 and self.subtitleCovered==covered
        and self.subtitleMayResume==(mayResume~=nil) then return self.subtitleShowing end
    self.lastSubtitleCheck=now
    self.subtitleCovered,self.subtitleMayResume=covered,mayResume~=nil
    if covered then
        for id,voice in pairs(self.commandVoices or {}) do
            if valid(voice.widget) then
                safe(function() Scene.commandSubtitleAudio(self,voice.widget,nil,true) end)
            else self.commandVoices[id]=nil end
        end
    end
    local function visible(widget)
        if not valid(widget) or not inWorld(widget,self.world) then return false end
        if mayResume then safe(function() Scene.commandSubtitleAudio(self,widget,mayResume,false) end) end
        local text=widget.ContentRichText
        if not valid(text) then return false end
        local value=text:GetText()
        local line=type(value)=="string" and value or value:ToString()
        if line=="" then return false end
        -- The native subtitle option sets render opacity while the line stays populated.
        -- The root panel and its owning UUserWidget live in separate UMG trees.
        for _,start in ipairs({widget,text}) do
            local node=start
            while valid(node) do
                if not node:IsVisible() or node:GetRenderOpacity()<=0 then return false end
                node=node:GetParent()
            end
        end
        if not covered then safe(function() restoreSubtitleSpeaker(widget,line) end) end
        return true
    end
    -- A boss and an assist can have different subtitle hosts. A visible line
    -- on one host must not prevent another host's existing audio from resuming.
    if not self.subtitleShowing or now>=(self.nextSubtitleSearch or 0) then
        self.subtitleCandidates=FindAllOf("WBP_FlowSubTitle_C") or {}
        self.nextSubtitleSearch=now+1
    end
    local first,others
    for _,widget in ipairs(self.subtitleCandidates) do
        if safe(function() return visible(widget) end,false) then
            if not first then first=widget
            else
                others=others or {}
                others[#others+1]=widget
            end
        end
    end
    self.subtitleWidget,self.otherSubtitles=first,others
    self.subtitleShowing=first~=nil
    return self.subtitleShowing
end

function Scene.new(world,controller,player,boss,team,trainerMonster,wildIdle,wildDisplay,seated)
    local self=setmetatable({world=world,pc=controller,actors={},hidden={},widgets={},team={},alive=true,
        soul=player,nativeOpponent=boss,opponentMember=trainerMonster or wildDisplay},Scene)
    local ok,err=xpcall(function()
        self.previousTarget=controller:GetViewTarget()
        self.auto=controller.bAutoManageActiveCameraTarget
        self.fullTick=controller.bShouldPerformFullTickWhenPaused
        local initialYaw=player:K2_GetActorRotation().Yaw
        self.yaw=initialYaw
        local initialOrigin=vec(player.Mesh:K2_GetComponentLocation())
        self.origin=initialOrigin
        local ready,why=pcall(self.chooseFacing,self,player,boss,not trainerMonster,seated)
        if not ready then
            self.yaw,self.origin=initialYaw,initialOrigin
            print("[Shakemeng] Using original duel camera: "..tostring(why))
        end
        -- Camera first: the party meshes need its position to compute their fit.
        -- Pulled back 10% from v24 (was -480,680,360).
        self.camera=self:spawn("/Script/Engine.CameraActor",self:point(-528,748,396),0)
        local p=self.camera:K2_GetActorLocation()
        local aim=self:point(-10,0,AIM_HEIGHT)
        local dx,dy,dz=aim.X-p.X,aim.Y-p.Y,aim.Z-p.Z
        self.camera:K2_SetActorRotation({Pitch=math.deg(math.atan(dz,math.sqrt(dx*dx+dy*dy))),
            Yaw=math.deg(math.atan(dy,dx)),Roll=0},true)
        self.camera.CameraComponent.bConstrainAspectRatio=false
        self.camera.CameraComponent:SetFieldOfView(50)
        local rotation=self.camera:K2_GetActorRotation()
        self.battleRotation={Pitch=rotation.Pitch,Yaw=rotation.Yaw,Roll=rotation.Roll}
        local soulX,soulY=soulSpot(trainerMonster)
        self.trainer=self:stageTrainer(player,soulX,soulY,0,true)
        if trainerMonster then
            self.npcTrainer=self:stageTrainer(boss,345,-75,180,false,seated)
            self.npcPortraitMesh=self.npcTrainer.portrait
            self.opponent=self:assetMonster(trainerMonster,true)
            local npc=self:point(345,-75,100)
            local nx,ny,nz=npc.X-p.X,npc.Y-p.Y,npc.Z-p.Z
            self.trainerRotation={Pitch=math.deg(math.atan(nz,math.sqrt(nx*nx+ny*ny))),
                Yaw=math.deg(math.atan(ny,nx)),Roll=0}
            self:showTrainer()
        elseif wildDisplay then
            self.opponent=self:assetMonster(wildDisplay,true)
        else
            self.opponent=self:cloneActor(boss,175,0,180,1,true)
            local fitted,why=pcall(self.fitWildBoss,self,self.opponent,self:point(175,0,0))
            if not fitted then print("[Shakemeng] Wild boss framing unavailable: "..tostring(why)) end
            self:copyBodyCloth(boss,self.opponent)
            prepareIdle(self.opponent,wildIdle)
        end
        self.members=team
        self.benchPhase={}
        self:muteActor(player,not trainerMonster)
        if not self.npcAtNativeSpot or (self.npcTrainer and self.npcTrainer.owner) then
            self:muteActor(boss,not trainerMonster)
        end
        self:muteNearbyEffects(p)
        -- IsInViewport is useless here: all 409 widgets report false. Hide by name
        -- instead, and target W_FrontEndHUDLayout_C because that is the root that
        -- owns the boss bar, stamina bar and item wheel.
        local seen = 0
        for _,widget in ipairs(FindAllOf("UserWidget") or {}) do
            if valid(widget) then
                local name = safe(function() return widget:GetFullName() end, "") or ""
                if Scene.hideNativeWidget(name, trainerMonster~=nil) and inWorld(widget,world) then
                    seen = seen + 1
                    local visibility = safe(function() return widget:GetVisibility() end, nil)
                    if visibility ~= nil then
                        self.widgets[#self.widgets+1]={widget=widget,visibility=visibility}
                        safe(function() widget:SetVisibility(1) end)
                    end
                end
            end
        end
        print("[Shakemeng] HUD hidden=" .. seen)
        print("[Shakemeng] Cam stage A")
        controller.bAutoManageActiveCameraTarget=false
        print("[Shakemeng] Cam stage B")
        controller.bShouldPerformFullTickWhenPaused=true
        print("[Shakemeng] Cam stage C")
        -- HUD widgets are hidden by name below; bShowHUD reads back as an object
        -- in this build and had no effect, so it is not touched.
        controller:SetViewTargetWithBlend(self.camera,0,0,0,false)
        print("[Shakemeng] Cam stage D")
        print("[Shakemeng] Scene ready trainerParts="..#self.trainer.parts.." bossParts="..#self.opponent.parts.." party="..#team)
        self:startIdleClock()
    end,debug.traceback)
    if not ok then self:destroy(); error(err) end
    return self
end

function Scene:showTrainer()
    local rotation,fov=self.trainerRotation,30
    local mesh=self.npcPortraitMesh
    if valid(mesh) then
        local head,pelvis=FName("head"),FName("pelvis")
        if mesh:GetBoneIndex(head)>=0 and mesh:GetBoneIndex(pelvis)>=0 then
            local h,p=mesh:GetSocketLocation(head),mesh:GetSocketLocation(pelvis)
            local torso=math.sqrt((h.X-p.X)^2+(h.Y-p.Y)^2+(h.Z-p.Z)^2)
            local camera=self.camera:K2_GetActorLocation()
            local dx,dy,dz=(h.X+p.X)/2-camera.X,(h.Y+p.Y)/2-camera.Y,(h.Z+p.Z)/2-camera.Z
            local horizontal=math.sqrt(dx*dx+dy*dy)
            local distance=math.sqrt(horizontal*horizontal+dz*dz)
            if torso>1 and distance>torso then
                rotation={Pitch=math.deg(math.atan(dz,horizontal)),Yaw=math.deg(math.atan(dy,dx)),Roll=0}
                fov=math.max(12,2*math.deg(math.atan(torso*viewportAspect(self.world),distance-torso)))
            end
        end
    end
    self.camera:K2_SetActorRotation(rotation,true)
    self.camera.CameraComponent:SetFieldOfView(fov)
    self.opponent.owner:SetActorHiddenInGame(true)
    local partner=self.team[self.slot]
    if partner then partner.owner:SetActorHiddenInGame(true) end
end

function Scene:revealTrainerPartner()
    self.opponent.owner:SetActorHiddenInGame(false)
    self:focusPartner(self.opponent)
end

function Scene:showWildOpponent()
    self:focusPartner(self.opponent)
end

function Scene:focusPartner(display,summoner)
    local center,extent={},{}
    local body=display.body or display.parts[1]
    local mesh=body.mesh
    local measured=pcall(function()
        local lib=cls("/Script/Engine.Default__KismetSystemLibrary")
        lib:GetComponentBounds(mesh,center,extent,{})
        if not extent.Z or extent.Z<=0 then return end
        local function include(part)
            if not part.mesh.bHiddenInGame then
                local origin,size={},{}
                lib:GetComponentBounds(part.mesh,origin,size,{})
                if size.X and size.X+size.Y+size.Z>0 then
                    for _,axis in ipairs({"X","Y","Z"}) do
                        local lo=math.min(center[axis]-extent[axis],origin[axis]-size[axis])
                        local hi=math.max(center[axis]+extent[axis],origin[axis]+size[axis])
                        center[axis],extent[axis]=(hi+lo)/2,(hi-lo)/2
                    end
                end
            end
        end
        for _,part in ipairs(display.parts) do
            if part~=body then include(part) end
        end
        for _,part in ipairs(display.outfit or {}) do
            if not part.definition.effect then include(part) end
        end
        if summoner then include(summoner) end
    end)
    if not measured or not extent.Z or extent.Z<=0 then self:showBattleView(); return end
    local camera=self.camera:K2_GetActorLocation()
    local dx,dy,dz=center.X-camera.X,center.Y-camera.Y,center.Z-camera.Z
    local groundDistance=math.sqrt(dx*dx+dy*dy)
    local distance=math.sqrt(groundDistance*groundDistance+dz*dz)
    if groundDistance<.001 then self:showBattleView(); return end
    local fx,fy,fz=dx/distance,dy/distance,dz/distance
    local rx,ry=-dy/groundDistance,dx/groundDistance
    local ux,uy,uz=-fz*ry,fz*rx,groundDistance/distance
    local aspect=viewportAspect(self.world)
    local halfWidth=0
    -- Fit the eight corners to the camera frustum. A long weapon pointing
    -- towards the camera needs less width than one held across the screen.
    for _,x in ipairs({-extent.X,extent.X}) do
        for _,y in ipairs({-extent.Y,extent.Y}) do
            for _,z in ipairs({-extent.Z,extent.Z}) do
                local depth=distance+x*fx+y*fy+z*fz
                if depth<=0 then self:showBattleView(); return end
                halfWidth=math.max(halfWidth,math.abs(x*rx+y*ry)/depth,
                    aspect*math.abs(x*ux+y*uy+z*uz)/depth)
            end
        end
    end
    local fov=2*math.deg(math.atan(halfWidth*1.15))
    self.camera:K2_SetActorRotation({Pitch=math.deg(math.atan(dz,groundDistance)),
        Yaw=math.deg(math.atan(dy,dx)),Roll=0},true)
    self.camera.CameraComponent:SetFieldOfView(math.max(18,fov))
end

function Scene:showBattleView()
    self.camera:K2_SetActorRotation(self.battleRotation,true)
    self.camera.CameraComponent:SetFieldOfView(50)
end

function Scene:opponentInRange(radius)
    local left,right=self.team[self.slot],self.opponent
    local a=left and (left.body or left.parts[1])
    local b=right and (right.body or right.parts[1])
    if not a or not b or not valid(a.mesh) or not valid(b.mesh) then return false end
    local p,q=a.mesh:K2_GetComponentLocation(),b.mesh:K2_GetComponentLocation()
    return (p.X-q.X)^2+(p.Y-q.Y)^2+(p.Z-q.Z)^2<=radius^2
end

function Scene:fogInRange(radius,at,events)
    for _,event in ipairs(events) do
        if event.grab and not event.evaded and (event.damage>0 or event.chain) then
            local track=event.grab.track
            local time=FrostMotion.position(event.motion,at)
            if track and time>=track[1].t and time<=track[#track].t then
                local pose=GrabCommand.sample(track,time)
                local p,q=pose.attackerMesh.Translation,pose.victimMesh.Translation
                return (p.X-q.X)^2+(p.Y-q.Y)^2+(p.Z-q.Z)^2<=radius^2
            end
        end
    end
    return self:opponentInRange(radius)
end

function Scene:grabYaw(event,center)
    if event.stageYaw then return event.stageYaw end
    local left=event.side=="player"
    local source=left and self.members[self.slot] or self.opponentMember
    local yaw=self.yaw-90+(source and source.displayYaw or 0)+(left and 0 or 180)
    event.stageYaw=event.grab.checkArena and self:grabFacing(event.grab.track,center,yaw) or yaw
    return event.stageYaw
end

function Scene:groundPosition(side,at,events)
    for _,event in ipairs(events) do
        local track=event.grab and event.grab.track
        if track and not event.evaded and (event.damage>0 or event.chain) then
            local t=FrostMotion.position(event.motion,at)
            if t>=track[1].t and t<=track[#track].t then
                local pose=GrabCommand.sample(track,t)
                local body=side==event.side and pose.attackerMesh or pose.victimMesh
                local center=self:point(0,0,0)
                local offset=rotate(body.Translation,self:grabYaw(event,center))
                return {X=center.X+offset.X,Y=center.Y+offset.Y,Z=center.Z+offset.Z}
            end
        end
    end
    return self:point(side=="player" and -155 or 175,0,0)
end

function Scene:resumeParty(battle)
    self.brokenShields,self.brokenGold={},{}
    for slot,member in ipairs(battle.team) do
        if member.shieldHealth==0 then
            for _,move in ipairs(member.monster.skills) do
                if move.guard then self.brokenShields[slot]=move.guard.shieldAsset;break end
            end
        end
        self.brokenGold[slot]=member.armorHealth==0
    end
    if self.slot~=battle.playerSlot then
        if battle.player and battle.player.hp<=0 then return end
        self:select(battle.playerSlot)
    else
        local display=self.team[self.slot]
        self:breakShield(display,self.brokenShields[self.slot])
        if self.brokenGold[self.slot] then removeGold(self,display) end
    end
end

function Scene:select(slot)
    if self.slot==slot then return end
    local member=assert(self.members[slot],"Missing party member")
    local nextDisplay=self:assetMonster(member,false)
    local saved=self.benchPhase[slot]
    if saved and nextDisplay.idleSequence then
        nextDisplay.idleClock,nextDisplay.idleTime=saved.clock,saved.time
        nextDisplay.driver:SetPosition(saved.time,false)
    end
    local previous=self.team[self.slot]
    if previous then
        if previous.idleSequence then
            self.benchPhase[self.slot]={clock=previous.idleClock,time=previous.idleTime}
        end
        previous.owner:SetActorHiddenInGame(true)
        previous.owner:K2_DestroyActor()
        for i,actor in ipairs(self.actors) do
            if actor==previous.owner then table.remove(self.actors,i); break end
        end
        self.team[self.slot]=nil
    end
    self.slot=slot
    self.team[slot]=nextDisplay
    if self.brokenShields then self:breakShield(nextDisplay,self.brokenShields[slot]) end
    if self.brokenGold and self.brokenGold[slot] then removeGold(self,nextDisplay) end
    nextDisplay.owner:SetActorHiddenInGame(false)
    print("[Shakemeng] Scene party display slot="..slot)
end

-- A party display uses its existing fitted mesh and idle, including socketed
-- equipment. Move toward the summoner's side, or vanish in place after a KO.
local function handoff(scene,display,entering,from,done,onError)
    local pending=scene.handoff
    if pending then
        assert(pending.display==display and pending.entering==entering,"Overlapping duel send-outs")
        pending.callbacks[#pending.callbacks+1]=done
        return
    end
    scene.handoff={display=display,entering=entering,from=from,time=0,duration=entering and .46 or .32,
        callbacks={done},onError=onError}
    if entering then
        display.withdrawn=nil
        scene:offset(display,from,0,.12)
        display.owner:SetActorHiddenInGame(false)
    end
end

function Scene:sendTrainerPartner(done,onError)
    if not self.alive then return end
    local ok,reason=xpcall(function()
        self:revealTrainerPartner()
        handoff(self,self.opponent,true,55,done,onError)
    end,debug.traceback)
    if not ok then onError(reason) end
end

local function withdraw(scene,display,done,onError)
    if not scene.alive then return end
    if not display or display.withdrawn then done(); return end
    handoff(scene,display,false,0,done,onError)
end

function Scene:withdrawPlayer(done,onError)
    withdraw(self,self.team[self.slot],done,onError)
end

function Scene:withdrawOpponent(done,onError)
    withdraw(self,self.opponent,done,onError)
end

function Scene:sendPlayer(slot,done,onError,onEntry)
    if not self.alive then return end
    local function enter()
        self:select(slot)
        local display=self.team[slot]
        self:focusPartner(display,self.trainer and self.trainer.portrait and {mesh=self.trainer.portrait})
        handoff(self,display,true,-55,function()
            self:showBattleView()
            done()
        end,onError)
        if onEntry then onEntry() end
    end
    local ok,reason=xpcall(function()
        local previous=self.team[self.slot]
        if previous and not previous.withdrawn and self.slot~=slot then
            handoff(self,previous,false,-55,enter,onError)
        else
            enter()
        end
    end,debug.traceback)
    if not ok then onError(reason) end
end

function Scene:offset(display,x,z,scale)
    local d=rotate({X=x or 0,Y=0,Z=z or 0},self.yaw)
    local pivot=scale and (display.body or display.parts[1]).base.Translation
    for _,part in ipairs(display.parts) do
        local t=copy(part.base)
        if scale then
            for _,axis in ipairs({"X","Y","Z"}) do
                t.Translation[axis]=pivot[axis]+(t.Translation[axis]-pivot[axis])*scale
                t.Scale3D[axis]=t.Scale3D[axis]*scale
            end
        end
        t.Translation.X=t.Translation.X+d.X
        t.Translation.Y=t.Translation.Y+d.Y
        t.Translation.Z=t.Translation.Z+d.Z
        if not part.restAttached and not part.attached then part.mesh:K2_SetWorldTransform(t,false,{},true) end
        if display.idleSequence and part==(display.body or display.parts[1]) then
            display.driver:K2_SetWorldTransform(t,false,{},true)
        end
    end
end

local function endPose(display)
    display.inAction = false
    if display.idleSequence and valid(display.driver) then
        -- The single-node component has held the attack sequence instead of
        -- the idle throughout the action. Resolve the idle again after native GC.
        local sequence=display.idleSequence
        if display.idleAsset then sequence=LoadAsset(display.idleAsset) end
        if valid(sequence) then
            display.idleSequence=sequence
            display.driver:PlayAnimation(sequence,false)
            display.driver:Stop()
            display.driver:SetPosition(display.idleTime or 0,false)
            return
        end
        display.idleSequence,display.idleLength=nil,nil
    end
    if valid(display.driver) then display.driver:SetHiddenInGame(true,false) end
    local body=display.body or display.parts[1]
    for _,part in ipairs(display.parts) do
        if part.attached then
            if not attachRestWeapon(part,body.mesh) then
                part.mesh:K2_DetachFromComponent(1,1,1,false)
                part.mesh:K2_SetWorldTransform(part.base,false,{},true)
            end
            part.attached=nil
        end
    end
    if display.outfit then bindOutfit(display,body.mesh) end
    body.mesh:SetHiddenInGame(false,false)
end

function Scene.matchesSkeleton(body, animation, pose)
    if not valid(body) or not valid(animation) then return false end
    if body:GetAddress()==animation:GetAddress() then return true end
    if type(pose)=="table" and pose.bodyRig and pose.sourceRig
        and body:GetFullName()=="Skeleton "..pose.bodyRig and animation:GetFullName()=="Skeleton "..pose.sourceRig then
        return true
    end
    -- BiHai's original actor uses the NPC skeletal mesh with the combat rig.
    -- Both native rigs have the same 161 bone names, hierarchy and bind pose.
    return body:GetFullName()=="Skeleton /HuaShira/Characters/NPC/ZhangMenCanQu_Fo/ZhangMenCanQu_Fo_Skeleton.ZhangMenCanQu_Fo_Skeleton"
        and animation:GetFullName()=="Skeleton /HuaShira/Characters/EliteMonster/CanQu_BiHai/CanQu_BiHai_Skeleton.CanQu_BiHai_Skeleton"
end

beginPose=function(display,pose)
    if not pose or not display.asset or display.unavailablePoses[pose.asset] then return false end
    local ok,sequenceOrError=pcall(function()
        local sequence=LoadAsset(pose.asset)
        assert(valid(sequence),"sequence unavailable")
        local skeleton=sequence:GetPropertyValue("Skeleton")
        local meshSkeleton=display.asset:GetPropertyValue("Skeleton")
        assert(Scene.matchesSkeleton(meshSkeleton,skeleton,pose),"different skeleton")
        local part=display.body or display.parts[1]
        if not valid(display.driver) then
            local driver=display.owner:AddComponentByClass(cls("/Script/Engine.SkeletalMeshComponent"),true,transform(),false)
            assert(valid(driver),"cannot create animation component")
            display.driver=driver
            driver:SetHiddenInGame(true,false)
            driver:SetCollisionEnabled(0)
            driver:SetGenerateOverlapEvents(false)
            driver:SetSkinnedAssetAndUpdate(display.asset,true)
            if display.body or display.copyMaterials then
                for i=0,part.mesh:GetNumMaterials()-1 do driver:SetMaterial(i,part.mesh:GetMaterial(i)) end
            end
            driver:K2_SetWorldTransform(part.base,false,{},true)
            driver:SetAnimationMode(1,true)
            driver:SetTickableWhenPaused(true)
        end
        display.driver:PlayAnimation(sequence,false)
        display.driver:Stop()
        display.driver:SetPosition(pose.start,false)
        if display.outfit then bindOutfit(display,display.driver) end
        for _,accessory in ipairs(display.parts) do
            if accessory.socket then
                local socket=accessory.socket
                assert(display.driver:DoesSocketExist(socket),"missing attachment socket")
                if not accessory.nativeOffset and not accessory.relative then
                    local mathLib=cls("/Script/Engine.Default__KismetMathLibrary")
                    local bind=part.mesh:GetSocketTransform(socket,0)
                    accessory.relative=copy(mathLib:MakeRelativeTransform(accessory.base,bind))
                end
                assert(accessory.mesh:K2_AttachToComponent(display.driver,socket,1,1,1,false),"could not attach accessory")
                accessory.attached=true
                accessory.restAttached=nil
                accessory.mesh:K2_SetRelativeTransform(accessory.nativeOffset or accessory.relative,false,{},true)
            end
        end
        display.driver:SetHiddenInGame(false,false)
        part.mesh:SetHiddenInGame(true,false)
        display.inAction = true
        return sequence
    end)
    if not ok then
        display.unavailablePoses[pose.asset]=true
        endPose(display)
        print("[Shakemeng] Animation unavailable "..pose.asset..": "..tostring(sequenceOrError))
        return false
    end
    return true,sequenceOrError
end

function Scene:endCommandGrab(completed)
    local g=self.commandGrabView
    if not g then return end
    self.commandGrabView=nil
    if g.audio then g.audio:finish(not completed) end
    if valid(self.camera) then
        safe(function()
            self.camera:K2_SetActorTransform(g.oldCamera,false,{},true)
            self.camera.CameraComponent:SetFieldOfView(g.oldFov)
        end)
    end
    if g.hudVisibility~=nil and valid(self.commandHud) then safe(function() self.commandHud:SetVisibility(g.hudVisibility) end) end
    for _,entry in ipairs(g.captions or {}) do
        if valid(entry.widget) then safe(function() entry.widget:SetVisibility(entry.before) end) end
    end
    for _,owner in ipairs(g.hidden) do
        if valid(owner) then safe(function() owner:SetActorHiddenInGame(false) end) end
    end
    for i=#self.actors,g.firstActor,-1 do
        local owner=table.remove(self.actors,i)
        if valid(owner) then safe(function() owner:K2_DestroyActor() end) end
    end
end

local function playGrabVoice(self,g,cue)
    local widget
    for _,w in ipairs(FindAllOf("WBP_FlowSubTitle_C") or {}) do
        if valid(w) and inWorld(w,self.world) then widget=w;break end
    end
    if not widget then return end
    local key=cue.keys[math.random(#cue.keys)]
    local name="Vo_Plot_"..key:sub(5)
    local audio=LoadAsset("/Game/Wwise/Events/VO/Plot/"..cue.folder.."/"..name.."."..name)
    assert(valid(audio),"subtitle audio unavailable")
    local library=cls("/Script/ProjectPBZ.Default__PBZBlueprintFunctionLibrary")
    local line=library:MakeTextByKey(key)
    local content={
        Content_2_1630DA5F45C1C2D434F08FB20638DFE8=line,
        Audio_7_DCB7F4544030B1F2EB7209BC3EA9BE3F=audio,
        PlayLocation_15_B108A7974FF3C3689C07E99471B3F57A=vec(g.attacker.driver:K2_GetComponentLocation()),
        LocData_48_069F58C041014F59513025B3FF522B7E={Key=key,Speaker=cue.speaker,Audio=name},
        PlayAudio_52_2401EE944E7000B370ACDEBC37A94734=true,
        Speaker_57_AEADCC534B734B0DA1ED46912E844CD0=stringValue(library:MakeTextByKey(cue.speaker)),
        PlayAudioOnActor_70_5C2EBDC34F58C78792FB488F1A368F59=false,
        Priority_68_1699233D4615880C9689019CEA3DA273=cue.priority,
    }
    g.captions={}
    for _,entry in ipairs(self.widgets) do
        if valid(entry.widget) then
            local class=entry.widget:GetClass():GetFName():ToString()
            if class=="WBP_FlowSubTitle_C" or class=="W_SubtitleDisplayHost_C" or class=="WB_Dialogue_C" then
                g.captions[#g.captions+1]={widget=entry.widget,before=entry.widget:GetVisibility()}
                entry.widget:SetVisibility(entry.visibility)
            end
        end
    end
    widget:AddAndPlaySubtitle(content,false,cue.priority)
end

-- The axe throw travels over ten metres in its original arena. Rotate the
-- entire recorded take once so rocks cannot separate the camera and actors.
function Scene:grabFacing(track,center,yaw)
    local library=cls("/Script/Engine.Default__KismetSystemLibrary")
    local ignore={self.soul,self.nativeOpponent}
    local colour={R=0,G=0,B=0,A=0}
    local start={X=center.X,Y=center.Y,Z=center.Z+90}
    local samples,nextSample={},0
    for i,frame in ipairs(track) do
        if frame.t>=nextSample or i==#track then
            samples[#samples+1]=frame
            nextSample=frame.t+.45
        end
    end
    local possible=8*#samples
    local bestAngle,bestScore,initial=0,-1
    for _,angle in ipairs({0,45,-45,90,-90,135,-135,180}) do
        local radians=math.rad(yaw+angle)
        local c,s=math.cos(radians),math.sin(radians)
        local function point(p,z)
            return {X=center.X+c*p[1]-s*p[2],Y=center.Y+s*p[1]+c*p[2],Z=center.Z+p[3]+z}
        end
        local function clear(a,b)
            return not library:LineTraceSingle(self.soul,a,b,0,true,ignore,0,{},true,colour,colour,0)
        end
        local score=0
        for i,frame in ipairs(samples) do
            local camera=point(frame.c,0)
            for _,subject in ipairs({point(frame.a,95),point(frame.v,65)}) do
                if clear(start,subject) then score=score+1 end
                if clear(subject,camera) then score=score+3 end
            end
            -- Equal scores keep the earlier angle. Each remaining sample is worth at most eight.
            if score+8*(#samples-i)<=bestScore then break end
        end
        initial=initial or score
        if score>bestScore then bestScore,bestAngle=score,angle end
        if score==possible then break end
    end
    print(("[Shakemeng] Grab staging turn=%d visibility=%d->%d"):format(bestAngle,initial,bestScore))
    return yaw+bestAngle
end

function Scene:playCommandGrab(event,contacts,step,phaseTime)
    local move=event.grab
    local library=cls("/Script/Engine.Default__KismetMathLibrary")
    local clock=cls("/Script/Engine.Default__GameplayStatics")
    local left=event.side=="player"
    local source=left and self.members[self.slot] or self.opponentMember
    if not source then return false end
    local g={firstActor=#self.actors+1,hidden={},oldCamera=copy(self.camera.CameraComponent:K2_GetComponentToWorld()),
        oldFov=self.camera.CameraComponent.FieldOfView}
    self.commandGrabView=g
    local ok,err=pcall(function()
        local center=self:point(0,0,0)
        g.attacker=grabDouble(self,source,left and self.team[self.slot] or self.opponent,center)
        assert(beginPose(g.attacker,{asset=move.attacker,start=0}),"attacker animation unavailable")
        if move.prop then
            local socket=FName(move.prop.socket)
            assert(g.attacker.driver:DoesSocketExist(socket),"missing grab prop socket")
            local prop=g.attacker.owner:AddComponentByClass(cls("/Script/Engine.StaticMeshComponent"),true,transform(),false)
            local mesh=LoadAsset(move.prop.asset)
            assert(valid(prop) and valid(mesh) and prop:SetStaticMesh(mesh),"cannot display grab prop")
            prop:SetCollisionEnabled(0)
            prop:SetGenerateOverlapEvents(false)
            assert(prop:K2_AttachToComponent(g.attacker.driver,socket,2,2,2,false),"cannot attach grab prop")
            g.prop=prop
        end
        local target
        if left then target=self.opponentMember else target=self.members[self.slot] end
        if target then g.target=grabDouble(self,target,left and self.opponent or self.team[self.slot],center)
        else
            g.target=self:cloneActor(self.nativeOpponent,0,0,180,1,true,true)
            self:breakShield(g.target,self.opponent.brokenShieldAsset)
            self:copyBodyCloth(self.nativeOpponent,g.target)
        end
        local body=g.target.body or g.target.parts[1]
        body.mesh:SetTickableWhenPaused(true)
        body.mesh.VisibilityBasedAnimTickOption=0
        for _,display in ipairs({g.attacker,g.target}) do
            for _,part in ipairs(display.outfit or {}) do part.mesh:SetTickableWhenPaused(true) end
        end
        local soulAsset=self.soul.Mesh:GetSkeletalMesh_DEPRECATED()
        local reference=self:addMesh(g.target.owner,soulAsset,nil,transform())
        reference:SetHiddenInGame(true,false)
        g.rig=Grab.bind(body.mesh,reference)
        g.donor={owner=g.target.owner,parts={{mesh=reference,base=transform()}},asset=soulAsset,unavailablePoses={}}
        assert(beginPose(g.donor,{asset=move.victim,start=0}),"victim animation unavailable")
        g.donor.driver:SetHiddenInGame(true,false)
        for _,driver in ipairs({g.attacker.driver,g.donor.driver}) do
            driver.VisibilityBasedAnimTickOption=0
            driver:GetAnimInstance():SetRootMotionMode(1)
        end
        for _,display in pairs({self.trainer,self.opponent,self.team[self.slot],self.npcTrainer}) do
            if valid(display.owner) and not display.owner.bHidden then
                g.hidden[#g.hidden+1]=display.owner
                display.owner:SetActorHiddenInGame(true)
            end
        end
        if valid(self.commandHud) then
            g.hudVisibility=self.commandHud:GetVisibility()
            self.commandHud:SetVisibility(1)
        end
        g.attacker.owner:SetActorHiddenInGame(false)
        g.target.owner:SetActorHiddenInGame(false)
        local yaw=self:grabYaw(event,center)
        g.origin=transform(center,yawq(yaw))
        g.audio=GrabAudio.new(self.world,move.sound)
        g.started=clock:GetRealTimeSeconds(self.world)
    end)
    if not ok then
        self:endCommandGrab()
        print("[Shakemeng] Command grab unavailable: "..tostring(err))
        return false
    end
    local function advance()
        if not self.alive or self.commandGrabView~=g then return end
        local drawn,finished=pcall(function()
            local elapsed=FrostMotion.position(event.motion,clock:GetRealTimeSeconds(self.world)-g.started)
            if phaseTime then elapsed=math.min(elapsed,phaseTime) end
            local pose
            pose,g.segment=GrabCommand.sample(move.track,elapsed,g.segment)
            for _,pair in ipairs({{g.attacker.driver,pose.attackerMesh,pose.attack},{g.donor.driver,pose.victimMesh,pose.victim}}) do
                pair[1]:K2_SetWorldTransform(library:ComposeTransforms(pair[2],g.origin),false,{},true)
                pair[1]:SetPosition(pair[3],false)
            end
            Grab.sample(g.rig,g.donor.driver)
            g.audio:advance("attack",pose.attack,g.attacker,g.attacker.driver)
            g.audio:advance("victim",pose.victim,g.target,g.donor.driver)
            self.camera:K2_SetActorTransform(library:ComposeTransforms(pose.camera,g.origin),false,{},true)
            self.camera.CameraComponent:SetFieldOfView(pose.fov)
            if g.prop and pose.attack>=move.prop.release then
                g.prop:SetHiddenInGame(true,false)
                g.prop=nil
            end
            if move.voice and not g.voiceSent and pose.attack>=move.voice.at then
                g.voiceSent=true
                local played,why=pcall(playGrabVoice,self,g,move.voice)
                if not played then print("[Shakemeng] Command grab voice unavailable: "..tostring(why)) end
            end
            g.phaseHandoff=contacts(pose[move.hitClock]) or phaseTime and elapsed>=phaseTime
            return g.phaseHandoff or elapsed>=move.track[#move.track].t
        end)
        if not drawn or finished then
            if not drawn then print("[Shakemeng] Command grab playback interrupted: "..tostring(finished)) end
            self:endCommandGrab(drawn and not g.phaseHandoff)
            contacts(math.huge)
            later(100,step)
        else later(24,advance) end
    end
    advance()
    return true
end

function Scene:playMissedGrab(display,event,onEvent,step,onError)
    local ready,sequence=beginPose(display,{asset=event.grab.miss,start=0})
    if not ready then return false end
    local clock=cls("/Script/Engine.Default__GameplayStatics")
    local start=clock:GetRealTimeSeconds(self.world)
    local duration=sequence:GetPropertyValue("SequenceLength")
    local audio=GrabAudio.new(self.world,event.grab.sound)
    self.missAudio=audio
    local announced=false
    local advance
    local function draw()
        if not self.alive then return end
        local t=math.min(duration,FrostMotion.position(event.motion,clock:GetRealTimeSeconds(self.world)-start))
        display.driver:SetPosition(t,false)
        audio:advance("miss",t,display,display.driver)
        if not announced and t>=math.min(event.grab.missContact,duration) then
            announced=true
            onEvent(event)
        end
        if t>=duration then
            audio:finish(false)
            self.missAudio=nil
            endPose(display)
            later(100,step)
        else later(24,advance) end
    end
    advance=function()
        local ok,err=pcall(draw)
        if not ok then onError(err) end
    end
    advance()
    return true
end

function Scene:breakShield(target,asset)
    if not target or not asset then return end
    target.brokenShieldAsset=asset
    for _,part in ipairs(target.parts or {}) do
        if part.originalShield then part.mesh:SetHiddenInGame(true,false) end
    end
    if target==self.team[self.slot] then
        self.brokenShields=self.brokenShields or {}
        self.brokenShields[self.slot]=asset
    end
    for _,part in ipairs(target.outfit or {}) do
        if part.definition.asset==asset then
            part.mesh:SetHiddenInGame(true,false)
        end
    end
end

-- Sample the same native sequence from wind-up through the last resolved hit.
-- Each hit advances the HUD at its own animation position.
function Scene:playChain(display,target,sign,events,first,last,onEvent,done,onError)
    local head=events[first]
    if not beginPose(display,head.pose) then return false end
    local initial=head.chainPoseTime-head.pose.start
    local elapsed,previousTime,previousPose=0,0,head.pose.start
    local origin=head.chainSeconds-initial
    local realTime=FrostMotion.elapsed(head.motion,origin)
    local nextHit=first
    local function advance()
        if not self.alive then return end
        local ok,err=pcall(function()
            while nextHit<=last do
                local hit=events[nextHit]
                if hit.chain==head.chain then
                    local t=initial+hit.chainSeconds-head.chainSeconds
                    if elapsed<t then
                        local fraction=(elapsed-previousTime)/(t-previousTime)
                        display.driver:SetPosition(previousPose+(hit.chainPoseTime-previousPose)*fraction,false)
                        break
                    end
                    display.driver:SetPosition(hit.chainPoseTime,false)
                    self:breakShield(target,hit.brokenShieldAsset)
                    self:offset(target,(hit.damage or 0)>0 and not hit.blocked and not hit.endure and sign*7 or 0,0)
                    previousTime,previousPose=t,hit.chainPoseTime
                end
                onEvent(hit)
                nextHit=nextHit+1
            end
            local after=elapsed-previousTime
            if after>=.10 then self:offset(target,0,0) end
            if nextHit>last then
                local finish=math.min(head.pose.finish,previousPose+.26)
                display.driver:SetPosition(math.min(finish,previousPose+after),false)
                if previousPose+after>=finish then
                    endPose(display)
                    self:offset(target,0,0)
                    later(140,done)
                    return
                end
            end
            realTime=realTime+.035
            elapsed=FrostMotion.position(head.motion,realTime)-origin
            later(35,advance)
        end)
        if not ok then onError(err) end
    end
    advance()
    return true
end

-- Only the decorative child effect is instantiated. The native parent also
-- performs combat sweeps, which would hit the actors hidden behind the duel.
local bloomAsset="/PBZVFXPack/VFX/BattleFX/AHua/NS_AHua_FlowerGathering_002_Flower.NS_AHua_FlowerGathering_002_Flower"

local function positionPetals(view,age,delta)
    local field=view.field
    local def,spot=field.definition,field.spot
    local radius=def.orbitRadius*(1-age/def.delay)
    for i,fx in ipairs(view.parts) do
        local angle=2*math.pi*((i-1)/def.petals+def.orbitSpeed*age)
        fx:K2_SetWorldLocation({X=spot.X+radius*math.cos(angle),Y=spot.Y+radius*math.sin(angle),
            Z=spot.Z+def.petalHeight},false,{},true)
        if delta>0 then
            local steps=math.ceil(delta*30)
            fx:AdvanceSimulation(steps,delta/steps)
        end
    end
    view.time=field.emitted+age
end

function Scene:plantFlower(field)
    local owner
    local ok,err=pcall(function()
        local asset=LoadAsset(bloomAsset)
        assert(valid(asset),"missing bloom effect")
        owner=self:spawn("/Script/Engine.Actor",field.spot,0)
        local view={field=field,owner=owner,parts={}}
        for i=1,field.definition.petals do
            local fx=owner:AddComponentByClass(cls("/Script/Niagara.NiagaraComponent"),true,transform(),false)
            fx:SetCollisionEnabled(0)
            fx:SetGenerateOverlapEvents(false)
            fx:SetAsset(asset,true)
            view.parts[i]=fx
        end
        positionPetals(view,0,0)
        for _,fx in ipairs(view.parts) do fx:Activate(true) end
        self.flowerViews=self.flowerViews or {}
        self.flowerViews[#self.flowerViews+1]=view
    end)
    if not ok then
        if valid(owner) then owner:K2_DestroyActor() end
        print("[Shakemeng] Bloom effect unavailable: "..tostring(err))
    end
end

local function finishFlower(scene,view)
    for _,fx in ipairs(view.parts) do fx:Deactivate();fx:SetVisibility(false,false) end
    local fx=view.parts[1]
    local effect=LoadAsset("/PBZVFXPack/VFX/BattleFX/AHua/NS_AHua_FlowerGathering_003_Explo.NS_AHua_FlowerGathering_003_Explo")
    assert(valid(effect),"missing bloom burst")
    fx:SetAsset(effect,true)
    fx:K2_SetWorldLocation(view.field.spot,false,{},true)
    fx:SetVisibility(true,false)
    fx:Activate(true)
    local frames=0
    local function draw()
        if not scene.alive or not valid(view.owner) then return end
        local ok,err=pcall(function() fx:AdvanceSimulation(1,1/30) end)
        frames=frames+1
        if ok and frames<90 and fx:IsActive() then later(33,draw);return end
        if not ok then print("[Shakemeng] Bloom burst unavailable: "..tostring(err)) end
        view.owner:K2_DestroyActor()
    end
    draw()
end

function Scene:advanceFlowerViews(untilTime,done)
    if not untilTime or not self.flowerViews or #self.flowerViews==0 then done();return end
    local function frame()
        if not self.alive then return end
        local more=false
        local remaining={}
        for i=#self.flowerViews,1,-1 do
            local view=self.flowerViews[i]
            local finish=math.min(untilTime,view.field.due)
            local nextTime=math.min(view.time+.2,finish)
            local ok,err=true,nil
            if nextTime>view.time then
                ok,err=pcall(positionPetals,view,nextTime-view.field.emitted,nextTime-view.time)
            end
            local side=view.field.targetSide
            local seconds=math.ceil(view.field.due-nextTime)
            if seconds>0 and ok then remaining[side]=math.min(remaining[side] or seconds,seconds)
            elseif remaining[side]==nil then remaining[side]=false end
            if not ok or nextTime>=view.field.due then
                if ok then ok,err=pcall(finishFlower,self,view) end
                if not ok then
                    print("[Shakemeng] Bloom effect interrupted: "..tostring(err))
                    if valid(view.owner) then view.owner:K2_DestroyActor() end
                end
                table.remove(self.flowerViews,i)
            elseif nextTime<finish then more=true end
        end
        if self.flowerCountdown then
            for side,seconds in pairs(remaining) do self.flowerCountdown(side,seconds or nil) end
        end
        if more then later(40,frame) else done() end
    end
    frame()
end

function Scene:present(events,notify,onDone,onError,onStart,phaseEnded)
    local reports={}
    local reading,atBoundary=false,false
    local advance
    local function showNextReport()
        if not self.alive or reading or self.commandGrabView then return end
        local report=reports[1]
        if not report then
            if atBoundary then atBoundary=false; advance() end
            return
        end
        -- A chain may add more damage before its last swing. Keep the latest
        -- ordinary result until the action ends or a different result follows.
        if report.group and #reports==1 and not atBoundary then return end
        table.remove(reports,1)
        reading=true
        if report.show then
            local ok,err=pcall(report.show)
            if not ok then onError(err); return end
        end
        later(report.ms,function()
            if not self.alive or phaseEnded then return end
            reading=false
            showNextReport()
        end)
    end
    local function onEvent(event)
        if event.plantedFlower then self:plantFlower(event.plantedFlower) end
        if event.armorBroken then
            if event.side=="player" then
                removeGold(self,self.opponent)
            else
                removeGold(self,self.team[self.slot])
                self.brokenGold=self.brokenGold or {}
                self.brokenGold[self.slot]=true
            end
            if self.commandGrabView then removeGold(self,self.commandGrabView.target) end
        end
        local ms,show,group=notify(event)
        if event.phaseEnded then
            phaseEnded=true
            reports={}
        end
        if phaseEnded then
            if show then show() end
        elseif ms and ms>0 then
            local report={ms=ms,show=show,group=group}
            if group and reports[#reports] and reports[#reports].group==group then
                reports[#reports]=report
            else
                reports[#reports+1]=report
            end
            showNextReport()
        elseif show then
            show()
        end
    end
    for _,display in pairs({self.team[self.slot],self.opponent}) do
        if display.guardTime then
            display.guardTime=nil
            if display.drawnShield then
                display.drawnShield.guardSocket=nil
                attachOutfitPart(display.drawnShield,display.outfitBody)
                display.drawnShield=nil
            end
            endPose(display)
        end
    end
    local index,chainEnd=0,0
    local step
    local function playCurrent()
        if not self.alive then return end
        local ok,err=xpcall(function()
            local event=events[index]
            if not event then
                if self.flowerViews then self:advanceFlowerViews(self.roundFinish,onDone) else onDone() end
                return
            end
            if event.kind=="ground_hit" then
                local total=event.damage
                while events[index+1] and events[index+1].kind=="ground_hit" and events[index+1].side==event.side
                    and events[index+1].moveName==event.moveName do
                    index=index+1
                    event=events[index]
                    total=total+event.damage
                end
                local function impact()
                    onEvent({side=event.side,kind=event.kind,moveName=event.moveName,damage=total,
                        phaseEnded=event.phaseEnded,snapshot=event.snapshot})
                    later(220,step)
                end
                if event.flowerTime then self:advanceFlowerViews(event.flowerTime,impact) else impact() end
                return
            end
            if event.kind=="bleed_tick" then
                local loss={player=0,boss=0}
                local interrupted
                repeat
                    event=events[index]
                    local victim=event.side=="player" and "boss" or "player"
                    loss[victim]=loss[victim]+event.damage
                    interrupted=interrupted or event.interrupted
                    index=index+1
                until not events[index] or events[index].kind~="bleed_tick"
                index=index-1
                onEvent({side=event.side,kind="bleed_tick",damage=loss.player+loss.boss,bloodLoss=loss,
                    interrupted=interrupted,snapshot=event.snapshot})
                later(650,step)
                return
            end
            if event.kind=="switch" then
                self:sendPlayer(event.slot,step,onError,function() onEvent(event) end)
                return
            end
            if event.kind=="fog_hit" or event.kind=="frost_tick" or event.kind=="paralysis_hit" or event.kind=="thunder_hit" then
                onEvent(event)
                later(220,step)
                return
            end
            local display=event.side=="player" and self.team[self.slot] or self.opponent
            local target=event.side=="player" and self.opponent or self.team[self.slot]
            local sign=event.side=="player" and 1 or -1
            local first,last=index,index
            if event.chain then
                for i=index+1,#events do
                    if events[i].chain==event.chain then last=i end
                end
                chainEnd=math.max(chainEnd,last)
            end
            if event.chain and event.pose then
                if self:playChain(display,target,sign,events,first,last,onEvent,function()
                    index=last
                    step()
                end,onError) then return end
            end
            if event.grab then
                if not event.evaded and (event.damage>0 or event.chain) then
                    local contacts=GrabCommand.contacts(events,first,last,onEvent)
                    if self:playCommandGrab(event,contacts,function()
                        index=last
                        step()
                    end,GrabCommand.phaseTime(events,first,last)) then return end
                end
                if event.evaded then
                    if self:playMissedGrab(display,event,onEvent,step,onError) then return end
                else
                    event.pose={asset=event.grab.attacker,start=0,impact=event.grab.impact,finish=event.grab.impact+.3}
                end
            end
            if event.guard then
                local raised,sequence=beginPose(display,event.guard)
                if raised then
                    if event.guard.heldAsset then
                        for _,part in ipairs(display.outfit or {}) do
                            if part.definition.asset==event.guard.heldAsset then
                                attachOutfitPart(part,display.driver,event.guard.heldSocket)
                                part.guardSocket=event.guard.heldSocket
                                display.drawnShield=part
                                break
                            end
                        end
                    end
                    display.guardTime=event.guard.start
                    display.guardHold=math.min(sequence:GetPropertyValue("SequenceLength"),event.guard.start+.4)
                end
                onEvent(event)
                later(420,step)
                return
            end
            if (event.evaded or event.bladeMissed or event.armorWear or (event.damage and event.damage>0)) and beginPose(display,event.pose) then
                local frame=0
                local function frameDelay()
                    if not event.motion then return 55 end
                    local at=event.authoredImpact+(frame-4)*.055
                    return math.floor(1000*(FrostMotion.elapsed(event.motion,at+.055)-FrostMotion.elapsed(event.motion,at))+.5)
                end
                local function advance()
                    if not self.alive then return end
                    local drawn,reason=pcall(function()
                        frame=frame+1
                        if frame==9 then
                            endPose(display)
                            self:offset(target,0,0)
                            later(140,step)
                            return
                        end
                        local pose=event.pose
                        local a,b=pose.start,pose.impact
                        if frame>4 then a,b=pose.impact,pose.finish end
                        display.driver:SetPosition(a+(b-a)*(((frame-1)%4+1)/4),false)
                        if frame==4 then
                            self:breakShield(target,event.brokenShieldAsset)
                            onEvent(event)
                            if (event.damage or 0)>0 and not event.evaded and not event.blocked and not event.endure then self:offset(target,sign*7,0) end
                        end
                        if frame==7 then self:offset(target,0,0) end
                        later(frameDelay(),advance)
                    end)
                    if not drawn then onError(reason) end
                end
                later(frameDelay(),advance)
                return
            end
            self:breakShield(target,event.brokenShieldAsset)
            onEvent(event)
            if event.damage and event.damage>0 then
                self:offset(display,sign*18,event.kind=="skill" and 10 or 0)
                if not event.endure then self:offset(target,sign*7,0) end
            elseif event.kind=="item" then
                self:offset(display,0,8)
            end
            later(220,function()
                if not self.alive then return end
                local restored,failure=pcall(function()
                    self:offset(display,0,0); self:offset(target,0,0)
                end)
                if not restored then onError(failure) end
            end)
            later(650,step)
        end,debug.traceback)
        if not ok then onError(err) end
    end
    local announced={}
    advance=function()
        if not self.alive then return end
        index=index+1
        local event=events[index]
        if not onStart or not event or (event.kind~="attack" and event.kind~="skill")
            or (event.chain and announced[event.chain]) then
            playCurrent()
            return
        end
        -- An unavailable pose can split a single move across several callbacks.
        -- Its chain identity still belongs to the original command.
        if event.chain then announced[event.chain]=true end
        local ok,err=xpcall(function()
            onStart({kind=event.kind,side=event.side,moveName=event.moveName,moveId=event.moveId,slot=event.slot})
            if self.alive then later(450,playCurrent) end
        end,debug.traceback)
        if not ok then onError(err) end
    end
    step=function()
        if not self.alive then return end
        if phaseEnded or index<chainEnd then
            advance()
        else
            atBoundary=true
            showNextReport()
        end
    end
    step()
end

function Scene:destroy()
    if not self.alive then return end
    self.alive=false
    self.handoff=nil
    self:stopIdleClock()
    local errors={}
    local function restore(fn)
        local ok,err=pcall(fn)
        if not ok then errors[#errors+1]=tostring(err) end
    end
    restore(function() self:endCommandGrab() end)
    if self.missAudio then self.missAudio:finish(true);self.missAudio=nil end
    restore(function() self:endGrab() end)
    if valid(self.pc) then
        restore(function()
            if valid(self.camera) and self.pc:GetViewTarget():GetAddress()==self.camera:GetAddress()
                and valid(self.previousTarget) then
                self.pc:SetViewTargetWithBlend(self.previousTarget,0,0,0,false)
            end
            if self.auto~=nil then self.pc.bAutoManageActiveCameraTarget=self.auto end
            if self.fullTick~=nil then self.pc.bShouldPerformFullTickWhenPaused=self.fullTick end
        end)
    end
    for _,entry in ipairs(self.hidden) do
        if entry.component then
            if valid(entry.component) then restore(function() entry.component:SetVisibility(entry.visible,false) end) end
        elseif valid(entry.actor) then
            restore(function() entry.actor:SetActorHiddenInGame(entry.hidden) end)
        end
    end
    for _,entry in ipairs(self.widgets) do
        if valid(entry.widget) then restore(function() entry.widget:SetVisibility(entry.visibility) end) end
    end
    for i=#self.actors,1,-1 do
        local actor=self.actors[i]
        if valid(actor) then restore(function() actor:K2_DestroyActor() end) end
    end
    print("[Shakemeng] Scene cleanup actors="..#self.actors.." errors="..#errors)
    if #errors>0 then print("[Shakemeng] Scene cleanup warnings: "..table.concat(errors," | ")) end
end

return Scene
