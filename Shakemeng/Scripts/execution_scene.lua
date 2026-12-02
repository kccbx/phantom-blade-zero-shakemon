-- Retarget in character space. The source and native bind poses use different
-- local axes, so a source bone's absolute rotation cannot be copied directly.
local Scene, Model, json, assets, Roster, catalogue, variantFor, Reach, Shot = ...
local Clip = {}
local track
-- Unscaled height from the head joint to the contact surface at impact.
-- A detached head, a mask and a bent giant have different crown heights.
local crownHeight={HaHaHa=44,WaWaWa=44,WuWuWu=46,HouHouHou=40,
    FemaleDoll_Normal_Head=5,VesselGiant_Body=8,
    ArrowMan_CrossBow=22.6,ArrowMan_Fire=28.8,ArrowMan_Hunter=28.4,FeiZei_Normal_Body=14.3,MadDoctors=21.9,
    MaleDoll_Metal=8.5}
-- The crown moves horizontally as the head tips. Store the measured contact
-- on the head joint in its own space, including for scaled native actors.
local headPoint={
    FishMan_XueYin={X=-13.243,Y=-48.665,Z=-2.909},
    BaiHe_FishNet={X=11.581,Y=-35.359,Z=-3.829},
    BaiHe_Student_Body={X=11.317,Y=-34.294,Z=-3.914},
    BaiHe_FishRod={X=10.500,Y=-31.004,Z=-4.177},
    YingMei_Chi_Body={X=22.161,Y=-10.603,Z=3.910},
    YingMei_Qing_Body={X=17.475,Y=-10.329,Z=-2.875},
    RenTuZi={X=11.824,Y=-11.119,Z=-10.874},
    IllnessCrow={X=19.548,Y=-0.887,Z=2.822},
}
-- Keep the back-mounted chest, cloak or sword out of the striking hand's path.
local bowRelief={MadDoctors=32,YingMei_Chi_Body=12,YingMei_Qing_Body=12}
local function valid(obj) return obj and obj:IsValid() end
local function vector(v) return {X=v[1],Y=v[2],Z=v[3]} end
local function quat(q) return {X=q[1],Y=q[2],Z=q[3],W=q[4]} end
local function inverse(q) return {X=-q.X,Y=-q.Y,Z=-q.Z,W=q.W} end
local function mul(a,b)
    return {X=a.W*b.X+a.X*b.W+a.Y*b.Z-a.Z*b.Y, Y=a.W*b.Y-a.X*b.Z+a.Y*b.W+a.Z*b.X,
        Z=a.W*b.Z+a.X*b.Y-a.Y*b.X+a.Z*b.W, W=a.W*b.W-a.X*b.X-a.Y*b.Y-a.Z*b.Z}
end
local function rotate(q,v)
    return mul(mul(q,{X=v.X,Y=v.Y,Z=v.Z,W=0}),inverse(q))
end
local function offset(p,d)
    return {X=p.X+d.X,Y=p.Y+d.Y,Z=p.Z+d.Z}
end
local function yaw(degrees)
    local h=math.rad(degrees)/2
    return {X=0,Y=0,Z=math.sin(h),W=math.cos(h)}
end
-- Quadruped forelegs and hind legs retain their own joint lengths and bind pose.
local dogBones={root="Root",pelvis="Bip01_Pelvis",spine_01="Bip01_Spine",spine_02="Bip01_Spine1",
    neck_01="Bip01_Neck",head="Bip01_Head"}
for suffix,side in pairs({l="L",r="R"}) do
    for source,joint in pairs({clavicle="Clavicle",upperarm="UpperArm",lowerarm="Forearm",hand="Hand",
        thigh="Thigh",calf="Calf",foot="Foot",ball="Toe0"}) do
        dogBones[source.."_"..suffix]="Bip01_"..side.."_"..joint
    end
end
local function loadTrack()
    if track then return track end
    local file=assert(io.open(assets.."execution_pose.json","rb"))
    local data=file:read("*a")
    file:close()
    track=json.decode(data)
    return track
end

local function bind(scene,actor,role,heading)
    local x,y=role.translation[1],role.translation[2]
    local facing=math.deg(2*math.atan(role.rotation[3],role.rotation[4]))
    local display=scene:cloneActor(actor,x,y,facing,1,true,true,role==track.roles.soul)
    local cloned=display.body~=nil
    if not display.body and role==track.roles.target then
        display.owner:SetActorHiddenInGame(true)
        local path=actor:GetClass():GetFullName():match("^%S+ (.+)$")
        local variant=assert(variantFor(path),"Unknown execution appearance")
        local def=catalogue[variant.id]
        local form=Roster.variant(def,variant.class,variant.name) or def
        display=scene:assetMonster({name=variant.name,displayAsset=form.displayAsset or def.displayAsset,
            appearance=form.appearance,displayParts=Roster.displayParts(def,variant.class,variant.name),
            displayScale=1},true,scene:point(x,y,0))
        display.body=display.parts[1]
    elseif display.body then
        scene:copyBodyCloth(actor,display)
    end
    assert(display.body,"Missing execution display body")
    local mesh=display.body.mesh
    local dog=mesh:GetBoneIndex(FName("Bip01_Pelvis"))>=0
    local floating=mesh:GetBoneIndex(FName("FemaleDoll_Normal_Head_Root"))>=0
    local rig={mesh=mesh,heading=mul(heading,quat(role.rotation)),bones={},joints={},role=role,
        floor=scene.origin.Z,floating=floating,
        movement=floating and role.headOffsets or role.pelvisOffsets}
    for i,name in ipairs(role.names) do
        local nativeName=name
        if floating then nativeName=name=="head" and "FemaleDoll_Normal_Head_Root" or nil
        elseif dog then nativeName=dogBones[name] end
        local bone=nativeName and FName(nativeName)
        if bone and mesh:GetBoneIndex(bone)>=0 then
            local t=mesh:GetBoneTransformByName(bone,0)
            local base={X=t.Rotation.X,Y=t.Rotation.Y,Z=t.Rotation.Z,W=t.Rotation.W}
            rig.bones[#rig.bones+1]={index=i,name=bone,joint=name,base=mul(inverse(rig.heading),base)}
            rig.joints[name]=bone
            if name=="pelvis" or floating then
                rig.hips=bone
                rig.hipOrigin={X=t.Translation.X,Y=t.Translation.Y,Z=t.Translation.Z}
                if floating and cloned then
                    local capsule=actor.CapsuleComponent
                    rig.hipOrigin.Z=rig.hipOrigin.Z+actor.Mesh:K2_GetComponentLocation().Z
                        -actor:K2_GetActorLocation().Z+capsule:GetScaledCapsuleHalfHeight()
                end
            end
            if name=="hand_r" then rig.hand=bone
            elseif name=="head" then rig.head=bone end
        end
    end
    assert(rig.hips and rig.head and (floating or #rig.bones>=12),"Unsupported target skeleton")
    local bodyName=mesh:GetSkeletalMesh_DEPRECATED():GetFName():ToString()
    if crownHeight[bodyName] then
        rig.contactHeight=crownHeight[bodyName]*mesh:GetBoneTransformByName(rig.head,0).Scale3D.Z+6
        if floating or crownHeight[bodyName]>=40 then rig.cameraStyle="crown" end
    end
    rig.headPoint=headPoint[bodyName]
    rig.redMantle=bodyName=="YingMei_Chi_Body"
    rig.bowRelief=bowRelief[bodyName] or 0
    rig.backBox=bodyName=="MadDoctors"
    rig.lowerHalf=bodyName=="MaleDoll_Half_Down"
    rig.upperHalf=bodyName=="MaleDoll_Half_Up"
    if rig.lowerHalf then
        -- The lower-body doll still contains the whole invisible skeleton.
        -- The posed waist at impact is lower than its reference bounds.
        local base=mesh:K2_GetComponentToWorld()
        rig.waistHeight=127.35*base.Scale3D.Z-(rig.hipOrigin.Z-base.Translation.Z)
        rig.head=rig.hips
    end
    local crow=bodyName=="IllnessCrow"
    local headgear=rig.headPoint and not crow and bodyName~="RenTuZi"
    if rig.lowerHalf or rig.backBox or bodyName=="ArrowMan_CrossBow" or headgear then
        rig.cameraStyle="headgear"
    end
    if bodyName=="YingMei_Chi_Body" or bodyName=="YingMei_Qing_Body" then rig.cameraStyle="shadow" end
    if dog or crow then
        rig.flankFall=true
        rig.canine=dog
        for _,b in ipairs(rig.bones) do
            local base=b.base
            if crow then base=mul(quat(role.rotations[1][b.index]),base) end
            b.stance=mul(rig.heading,base)
        end
        local h=mesh:GetBoneTransformByName(rig.head,0).Translation
        local dx,dy=h.X-rig.hipOrigin.X,h.Y-rig.hipOrigin.Y
        local span=math.max(.001,math.sqrt(dx*dx+dy*dy))
        rig.forward={X=dx/span,Y=dy/span}
    end
    -- The supplied target's bind-pose pelvis is 95.41 cm above the floor.
    -- Scale its step and descent with native leg length.
    rig.stride=role==track.roles.target and not floating and math.max(.35,math.min(2.5,(rig.hipOrigin.Z-rig.floor)/95.41)) or 1
    for _,part in ipairs(display.parts) do
        if part~=display.body and not part.socket then
            part.mesh:SetLeaderPoseComponent(mesh,true,false)
        end
    end
    return rig
end

local function reachHeight(rig,start,middle,tip,delta,pole,bend,sourceAngle,weight)
    if (math.abs(delta)<0.001 and not bend) or not start or not middle or not tip then return end
    local mesh=rig.mesh
    local function read(bone) return mesh:GetBoneTransformByName(bone,0) end
    local upper,lower,hand=read(start),read(middle),read(tip)
    local a,b=Reach.height(upper.Translation,lower.Translation,hand.Translation,delta,pole,bend,sourceAngle,weight)
    if not a then return end
    local function orient(bone,q)
        local current=read(bone)
        mesh:SetBoneTransformByName(bone,{Translation=current.Translation,Rotation=q,Scale3D=current.Scale3D},0)
    end
    local upperRotation,lowerRotation=mul(a,upper.Rotation),mul(b,lower.Rotation)
    local wrist={X=hand.Rotation.X,Y=hand.Rotation.Y,Z=hand.Rotation.Z,W=hand.Rotation.W}
    orient(start,upperRotation)
    orient(middle,lowerRotation)
    orient(tip,wrist)
end

local function lean(rig,direction,angle)
    local spine=rig.joints.spine_01
    if not spine or math.abs(angle)<0.001 then return end
    local t=rig.mesh:GetBoneTransformByName(spine,0)
    local h=math.rad(angle)*0.5
    local q={X=-direction.Y*math.sin(h),Y=direction.X*math.sin(h),Z=0,W=math.cos(h)}
    rig.mesh:SetBoneTransformByName(spine,{Translation=t.Translation,Rotation=mul(q,t.Rotation),Scale3D=t.Scale3D},0)
end

local function followElbow(mesh,upper,lower,wristBone,angles,frame,weight)
    if weight<=0 or not angles or not upper or not lower or not wristBone then return end
    local shoulder=mesh:GetBoneTransformByName(upper,0).Translation
    local elbow=mesh:GetBoneTransformByName(lower,0)
    local hand=mesh:GetBoneTransformByName(wristBone,0)
    local q=Reach.flex(shoulder,elbow.Translation,hand.Translation,angles[frame],weight)
    if not q then return end
    local wrist={X=hand.Rotation.X,Y=hand.Rotation.Y,Z=hand.Rotation.Z,W=hand.Rotation.W}
    mesh:SetBoneTransformByName(lower,{Translation=elbow.Translation,Rotation=mul(q,elbow.Rotation),Scale3D=elbow.Scale3D},0)
    hand=mesh:GetBoneTransformByName(wristBone,0)
    mesh:SetBoneTransformByName(wristBone,{Translation=hand.Translation,Rotation=wrist,Scale3D=hand.Scale3D},0)
end

-- Frame, shoulder yaw and elevation. The red mantle rises across the
-- original windup. Go around its outer shoulder, then land on the head wrap.
local mantleSwing={{32,0,0},{36,24,6},{38,36,12},{40,30,18},{42,30,24},
    {46,18,12},{48,12,12},{50,8,16},{51,4,12},{52,0,0}}
local function clearMantle(rig,frame)
    if frame<=mantleSwing[1][1] or frame>=mantleSwing[#mantleSwing][1] then return end
    local side,rise
    for i=2,#mantleSwing do
        local a,b=mantleSwing[i-1],mantleSwing[i]
        if frame<=b[1] then
            local w=(frame-a[1])/(b[1]-a[1])
            side=a[2]+(b[2]-a[2])*w
            rise=a[3]+(b[3]-a[3])*w
            break
        end
    end
    local mesh,j=rig.mesh,rig.joints
    local arm=mesh:GetBoneTransformByName(j.upperarm_r,0)
    local wrist=mesh:GetBoneTransformByName(j.hand_r,0)
    local q=Reach.swing(arm.Translation,wrist.Translation,side,rise)
    if not q then return end
    local grip={X=wrist.Rotation.X,Y=wrist.Rotation.Y,Z=wrist.Rotation.Z,W=wrist.Rotation.W}
    mesh:SetBoneTransformByName(j.upperarm_r,{Translation=arm.Translation,Rotation=mul(q,arm.Rotation),Scale3D=arm.Scale3D},0)
    wrist=mesh:GetBoneTransformByName(j.hand_r,0)
    mesh:SetBoneTransformByName(j.hand_r,{Translation=wrist.Translation,Rotation=grip,Scale3D=wrist.Scale3D},0)
end

local function lowerBody(rig,amount)
    if amount<0.001 then return 0 end
    local joints,mesh=rig.joints,rig.mesh
    -- Keep the feet where the supplied step animation placed them. Stop
    -- before a deep crouch folds a thigh below the planted ankle.
    for _,side in ipairs({"l","r"}) do
        local thigh,calf,foot=joints["thigh_"..side],joints["calf_"..side],joints["foot_"..side]
        if not thigh or not calf or not foot then return 0 end
        local hip=mesh:GetBoneTransformByName(thigh,0).Translation
        local knee=mesh:GetBoneTransformByName(calf,0).Translation
        local ankle=mesh:GetBoneTransformByName(foot,0).Translation
        local length=math.sqrt((hip.X-knee.X)^2+(hip.Y-knee.Y)^2+(hip.Z-knee.Z)^2)
        local shin=math.sqrt((ankle.X-knee.X)^2+(ankle.Y-knee.Y)^2+(ankle.Z-knee.Z)^2)
        local xy=(hip.X-ankle.X)^2+(hip.Y-ankle.Y)^2
        local rise=math.sqrt(math.max(0,length^2+shin^2-2*length*shin*math.cos(math.rad(58))-xy))
        amount=math.min(amount,math.max(0,hip.Z-ankle.Z-math.max(0.2*length,rise)))
    end
    if amount<0.001 then return 0 end
    local hips=mesh:GetBoneTransformByName(rig.hips,0)
    local p=hips.Translation
    mesh:SetBoneTransformByName(rig.hips,{Translation={X=p.X,Y=p.Y,Z=p.Z-amount},
        Rotation=hips.Rotation,Scale3D=hips.Scale3D},0)
    local pole=rotate(rig.heading,{X=1,Y=0,Z=0})
    for _,side in ipairs({"l","r"}) do
        reachHeight(rig,joints["thigh_"..side],joints["calf_"..side],joints["foot_"..side],amount,pole)
    end
    return amount
end

local bodySupports={"head","pelvis","spine_02","lowerarm_l","lowerarm_r","hand_l","hand_r","calf_l","calf_r","foot_l","foot_r"}
local upperSupports={"head","pelvis","spine_02","lowerarm_l","lowerarm_r","hand_l","hand_r"}
local lowerSupports={"pelvis","calf_l","calf_r","foot_l","foot_r"}
local function groundSampler(scene,player,target)
    local lib=StaticFindObject("/Script/Engine.Default__KismetSystemLibrary")
    local ignore={player,target,table.unpack(scene.actors)}
    local colour={R=0,G=0,B=0,A=0}
    local cache={}
    return function(p)
        -- Replayed contact and camera poses often query the same joint.
        local key=("%.1f,%.1f"):format(p.X-scene.origin.X,p.Y-scene.origin.Y)
        if cache[key] then return cache[key] end
        local dx,dy=p.X-scene.origin.X,p.Y-scene.origin.Y
        local rise=math.min(180,32+math.sqrt(dx*dx+dy*dy)*.85)
        local hit={}
        if target and not valid(target) then table.remove(ignore,2);target=nil end
        local ok=lib:LineTraceSingle(player,{X=p.X,Y=p.Y,Z=scene.origin.Z+rise},
            {X=p.X,Y=p.Y,Z=scene.origin.Z-240},0,true,ignore,0,hit,true,colour,colour,0)
        local height=ok and hit.ImpactPoint.Z or scene.origin.Z
        cache[key]=height
        return height
    end
end

local function shiftHips(rig,dz)
    if math.abs(dz)<.001 then return end
    local mesh=rig.mesh
    local t=mesh:GetBoneTransformByName(rig.hips,0)
    local p=t.Translation
    mesh:SetBoneTransformByName(rig.hips,{Translation={X=p.X,Y=p.Y,Z=p.Z+dz},Rotation=t.Rotation,Scale3D=t.Scale3D},0)
end

local function standOnTerrain(rig)
    local j=rig.joints
    if not j.foot_l or not j.foot_r then return end
    local l=rig.mesh:GetBoneTransformByName(j.foot_l,0).Translation
    local r=rig.mesh:GetBoneTransformByName(j.foot_r,0).Translation
    local left,right=rig.groundAt(l)-rig.floor,rig.groundAt(r)-rig.floor
    local shift=math.min(left,right)
    shiftHips(rig,shift)
    local pole=rotate(rig.heading,{X=1,Y=0,Z=0})
    reachHeight(rig,j.thigh_l,j.calf_l,j.foot_l,left-shift,pole)
    reachHeight(rig,j.thigh_r,j.calf_r,j.foot_r,right-shift,pole)
end

-- A dog's forepaws can be more than a metre ahead of its hind paws. Keep
-- the spine along the slope before supporting its weight on uneven rocks.
local function inclineDog(rig)
    local j=rig.joints
    if not j.foot_l or not j.foot_r or not j.hand_l or not j.hand_r then return end
    local function paw(name)
        local p=rig.mesh:GetBoneTransformByName(j[name],0).Translation
        return {X=p.X,Y=p.Y,Z=rig.groundAt(p)}
    end
    local fl,fr,hl,hr=paw("hand_l"),paw("hand_r"),paw("foot_l"),paw("foot_r")
    rig.pawClearance={}
    local lowest=math.huge
    for _,name in ipairs({"hand_l","hand_r","foot_l","foot_r"}) do
        local height=rig.mesh:GetBoneTransformByName(j[name],0).Translation.Z
        rig.pawClearance[name]=height
        lowest=math.min(lowest,height)
    end
    -- Paw and wrist joints have different offsets from the pads.
    for name,h in pairs(rig.pawClearance) do rig.pawClearance[name]=h-lowest+3*rig.stride end
    local function spans(key)
        return (fl[key]+fr[key]-hl[key]-hr[key])*.5,(fl[key]+hl[key]-fr[key]-hr[key])*.5
    end
    local fx,sx=spans("X")
    local fy,sy=spans("Y")
    local fz,sz=spans("Z")
    local det=fx*sy-fy*sx
    if math.abs(det)<1 then return end
    local gx,gy=(fz*sy-sz*fy)/det,(fx*sz-sx*fz)/det
    local grade=math.sqrt(gx*gx+gy*gy)
    if grade<.001 then return end
    local half=math.min(math.atan(grade),math.rad(30))*.5
    local w=math.sin(half)/grade
    local tilt={X=gy*w,Y=-gx*w,Z=0,W=math.cos(half)}
    for _,b in ipairs(rig.bones) do b.stance=mul(tilt,b.stance) end
end

local function plantPaws(rig,weight)
    if not rig.pawClearance or weight<=0 then return end
    local j=rig.joints
    local offsets={}
    local lowest=math.huge
    for name,pad in pairs(rig.pawClearance) do
        local p=rig.mesh:GetBoneTransformByName(j[name],0).Translation
        local offset=(rig.groundAt(p)+pad-p.Z)*weight
        offsets[name]=offset
        lowest=math.min(lowest,offset)
    end
    shiftHips(rig,lowest)
    for _,side in ipairs({"l","r"}) do
        local paw,wrist="foot_"..side,"hand_"..side
        reachHeight(rig,j["thigh_"..side],j["calf_"..side],j[paw],offsets[paw]-lowest,nil,8)
        reachHeight(rig,j["upperarm_"..side],j["lowerarm_"..side],j[wrist],offsets[wrist]-lowest,nil,8)
    end
end

local function support(rig,settle)
    local mesh=rig.mesh
    local lift=-math.huge
    local contacts=rig.lowerHalf and lowerSupports or rig.upperHalf and upperSupports or bodySupports
    for _,j in ipairs(contacts) do
        local bone=rig.joints[j]
        if bone then
            local thickness=j=="head" and 9 or ((j=="pelvis" or j=="spine_02") and 10 or 3)
            local clearance=rig.floating and 13 or thickness*rig.stride
            local p=mesh:GetBoneTransformByName(bone,0).Translation
            lift=math.max(lift,rig.groundAt(p)+clearance-p.Z)
        end
    end
    if lift<0 then lift=lift*(settle or 0) end
    if math.abs(lift)<.001 then return 0 end
    shiftHips(rig,lift)
    return lift
end

local function flankPose(rig,frame)
    local f=frame-1
    local fall=math.min(1,math.max(0,(f-track.contactFrame)/30))
    fall=fall*fall*(3-2*fall)
    local brace=math.sin(math.pi*math.min(1,f/track.contactFrame))
    local forward=rig.forward
    local side={X=-forward.Y,Y=forward.X}
    local function axis(q,degrees)
        local half=math.rad(degrees)*.5
        return {X=q.X*math.sin(half),Y=q.Y*math.sin(half),Z=0,W=math.cos(half)}
    end
    -- The dog braces on its paws and the crow in its crouched stance. Keep
    -- those native joint axes as the performer rolls onto its flank.
    local roll=axis(forward,80*fall)
    for _,b in ipairs(rig.bones) do
        local t=rig.mesh:GetBoneTransformByName(b.name,0)
        local position=t.Translation
        if b.name==rig.hips then
            position={X=rig.hipOrigin.X-side.X*32*fall,Y=rig.hipOrigin.Y-side.Y*32*fall,Z=rig.hipOrigin.Z}
        end
        local j=b.joint
        local pitch=0
        if j=="head" or j=="neck_01" then pitch=8*brace-12*fall
        elseif j:match("^upperarm") or j:match("^thigh") then pitch=18*fall
        elseif j:match("^lowerarm") or j:match("^calf") then pitch=-22*fall end
        local rotation=mul(roll,mul(axis(side,pitch),b.stance))
        rig.mesh:SetBoneTransformByName(b.name,{Translation=position,Rotation=rotation,Scale3D=t.Scale3D},0)
    end
    plantPaws(rig,1-fall)
    support(rig,1)
end

local function pose(rig,frame)
    if rig.flankFall then flankPose(rig,frame);return end
    local rotations=rig.role.rotations[frame]
    for _,b in ipairs(rig.bones) do
        -- Parent first. The engine carries the native limb lengths and any
        -- intervening twist bones forward into each child's transform.
        local t=rig.mesh:GetBoneTransformByName(b.name,0)
        local pos=t.Translation
        if b.name==rig.hips then
            local step=vector(rig.movement[frame])
            pos=offset(rig.hipOrigin,rotate(rig.heading,{X=step.X*rig.stride,Y=step.Y*rig.stride,Z=step.Z*rig.stride}))
        end
        rig.mesh:SetBoneTransformByName(b.name,{Translation={X=pos.X,Y=pos.Y,Z=pos.Z},
            Rotation=mul(mul(rig.heading,quat(rotations[b.index])),b.base),
            Scale3D={X=t.Scale3D.X,Y=t.Scale3D.Y,Z=t.Scale3D.Z}},0)
    end
end

function Clip.start(player,target,previewOrigin)
    local data=loadTrack()
    local world=player:GetWorld()
    local p=previewOrigin or player.Mesh:K2_GetComponentLocation()
    local lib=StaticFindObject("/Script/Engine.Default__KismetSystemLibrary")
    local colour={R=0,G=0,B=0,A=0}
    local ignore={player,target}
    local function trace(a,b)
        local hit={}
        if lib:LineTraceSingle(player,a,b,0,true,ignore,0,hit,true,colour,colour,0) then return hit end
    end
    local degrees=player:K2_GetActorRotation().Yaw
    if Shot then degrees=Shot.stageHeading(p,degrees,trace) end
    local heading=yaw(degrees)
    local scene=setmetatable({world=world,origin={X=p.X,Y=p.Y,Z=p.Z},yaw=degrees,
        actors={},hidden={},widgets={},alive=true},Scene)
    local clip={tickModes={}}
    function clip:close()
        scene:destroy()
        for _,entry in ipairs(self.tickModes) do
            if valid(entry.body) then entry.body.VisibilityBasedAnimTickOption=entry.mode end
        end
        self.tickModes={}
    end
    local ok,err=xpcall(function()
        local soul=bind(scene,player,data.roles.soul,heading)
        local monster=bind(scene,target,data.roles.target,heading)
        soul.groundAt=groundSampler(scene,player,target)
        monster.groundAt=soul.groundAt
        assert(soul.hand,"Cannot attach seal to right hand")
        local mesh=Model.attach(scene.actors[1])
        local prop=data.seal
        local function sealTransform(frame)
            local socket=data.roles.soul.handSocket[frame]
            local hand=soul.mesh:GetBoneTransformByName(soul.hand,0).Translation
            local q=mul(soul.heading,quat(socket[2]))
            local point=offset(offset(hand,rotate(soul.heading,vector(socket[1]))),rotate(q,vector(prop.translation)))
            return {Translation=point,Rotation=mul(q,quat(prop.rotation)),Scale3D=vector(prop.scale)}
        end
        -- Establish spacing once. This preserves footwork throughout the clip
        -- and avoids a sideways slide or a last-frame snap at impact.
        local contact=data.contactFrame+1
        pose(soul,contact)
        standOnTerrain(soul)
        pose(monster,contact)
        if not monster.flankFall then support(monster) end
        local function headPosition() return monster.mesh:GetBoneTransformByName(monster.head,0).Translation end
        local impact=sealTransform(contact).Translation
        local head=headPosition()
        -- Earlier asset exports omitted the supplied paired clip's contact vector.
        local wanted=rotate(heading,vector(data.sealFromHead or {-7.18027,0.76371,24.00973}))
        if monster.backBox then
            wanted=offset(wanted,rotate(heading,{X=-6,Y=-12,Z=0}))
        end
        if monster.lowerHalf then wanted={X=0,Y=0,Z=monster.waistHeight+5} end
        local initialHeight=head.Z+wanted.Z-impact.Z
        local dx,dy=head.X-soul.hipOrigin.X,head.Y-soul.hipOrigin.Y
        local distance=math.max(0.001,math.sqrt(dx*dx+dy*dy))
        local forward={X=dx/distance,Y=dy/distance}
        local hx,hy=head.X-monster.hipOrigin.X,head.Y-monster.hipOrigin.Y
        local hxy=math.sqrt(hx*hx+hy*hy)
        local back=hxy>3 and {X=hx/hxy,Y=hy/hxy} or {X=-forward.X,Y=-forward.Y}
        -- A large target bows towards the seal. For a low target the player
        -- leans from the waist, keeping some flex in the striking elbow.
        local soulLean=math.max(0,math.min(34,(-initialHeight-14)*0.65))
        local targetLean=math.max(0,math.min(58,(initialHeight-20)*0.85))
        targetLean=targetLean-monster.bowRelief
        lean(soul,forward,soulLean)
        lean(monster,back,targetLean)
        impact=sealTransform(contact).Translation
        head=headPosition()
        if monster.headPoint then
            local t=monster.mesh:GetBoneTransformByName(monster.head,0)
            local p,k=monster.headPoint,t.Scale3D
            wanted=rotate(t.Rotation,{X=p.X*k.X,Y=p.Y*k.Y,Z=p.Z*k.Z})
            -- Allow for the distance from the seal centre to its striking face.
            wanted.Z=wanted.Z+7.5
        end
        monster.hipOrigin.X=monster.hipOrigin.X+impact.X-head.X-wanted.X
        monster.hipOrigin.Y=monster.hipOrigin.Y+impact.Y-head.Y-wanted.Y
        if monster.canine then
            pose(monster,1)
            inclineDog(monster)
            pose(monster,contact)
            head=headPosition()
            monster.hipOrigin.X=monster.hipOrigin.X+impact.X-head.X-wanted.X
            monster.hipOrigin.Y=monster.hipOrigin.Y+impact.Y-head.Y-wanted.Y
        end
        monster.hipOrigin.Z=monster.hipOrigin.Z+monster.groundAt(monster.hipOrigin)-monster.floor
        pose(monster,contact)
        if not monster.flankFall then support(monster) end
        lean(monster,back,targetLean)
        head=headPosition()
        -- Fit the hand after the bow so the intended posture is preserved.
        if monster.contactHeight then wanted.Z=monster.contactHeight end
        local height=head.Z+wanted.Z-impact.Z
        local arm=soul.joints
        local armShare=math.max(-26,math.min(38,height*.7))
        reachHeight(soul,arm.upperarm_r,arm.lowerarm_r,arm.hand_r,armShare,nil,20)
        local remainder=head.Z+wanted.Z-sealTransform(contact).Translation.Z
        local previous
        function clip:sample(seconds)
            assert(valid(soul.mesh) and valid(monster.mesh) and valid(mesh),"Execution scene has ended")
            local frame=math.max(0,math.min(data.lastFrame,math.floor(seconds*data.fps+1e-5)))+1
            if frame~=previous then
                pose(soul,frame)
                standOnTerrain(soul)
                pose(monster,frame)
                if not monster.flankFall then support(monster) end
                local weight=frame<=contact and (frame-1)/(contact-1) or (data.lastFrame+1-frame)/(data.lastFrame+1-contact)
                weight=weight*weight*(3-2*weight)
                lean(soul,forward,soulLean*weight)
                lean(monster,back,targetLean*weight)
                local soulDrop=lowerBody(soul,math.max(0,-remainder)*weight)
                local targetDrop=lowerBody(monster,math.max(0,remainder)*weight)
                local groundShift=0
                if not monster.flankFall then
                    local settle=math.max(0,math.min(1,(frame-contact-8)/29))
                    groundShift=support(monster,settle*settle*(3-2*settle))
                end
                -- During the windup the wrist can move along its aiming line.
                -- Settle into the fitted grip two frames before the strike.
                local windup=math.max(0,math.min(1,(frame-1)/4,(contact-2-frame)/14))
                local angles=soul.role.rightElbowAngles
                reachHeight(soul,arm.upperarm_r,arm.lowerarm_r,arm.hand_r,height*weight+soulDrop-targetDrop
                    +math.max(0,groundShift)*weight,nil,20,angles and angles[frame],windup*windup*(3-2*windup))
                -- After impact the hand can follow the authored recoil instead
                -- of continuing to reach for a target that is falling away.
                local recovery=math.max(0,math.min(1,(frame-contact)/8,(data.lastFrame+1-frame)/12))
                followElbow(soul.mesh,arm.upperarm_r,arm.lowerarm_r,arm.hand_r,soul.role.rightElbowAngles,frame,
                    recovery*recovery*(3-2*recovery))
                if monster.redMantle then clearMantle(soul,frame-1) end
                -- The free hand follows the supplied motion through the strike.
                local free=math.min(1,(frame-1)/4,(data.lastFrame+1-frame)/12)
                followElbow(soul.mesh,arm.upperarm_l,arm.lowerarm_l,arm.hand_l,soul.role.leftElbowAngles,frame,
                    free*free*(3-2*free))
                mesh:K2_SetWorldTransform(sealTransform(frame),false,{},true)
                previous=frame
            end
            return frame==data.lastFrame+1
        end
        if Shot then
            local points,heads={},{}
            local function point(p) return {X=p.X,Y=p.Y,Z=p.Z} end
            local function subjects(atContact)
                for i,rig in ipairs({soul,monster}) do
                    for _,name in ipairs({"head","pelvis","foot_l","foot_r","hand_l","hand_r","calf_l","calf_r"}) do
                        local bone=name=="head" and rig.head or rig.joints[name]
                        if bone then
                            local p=point(rig.mesh:GetBoneTransformByName(bone,0).Translation)
                            if name=="head" then
                                if atContact then heads[i]=p end
                                points[#points+1]={X=p.X,Y=p.Y,Z=p.Z+22*rig.stride}
                                points[#points+1]={X=p.X,Y=p.Y,Z=p.Z-16*rig.stride}
                            end
                            points[#points+1]=p
                        end
                    end
                end
            end
            clip:sample(0)
            subjects(false)
            clip:sample(data.contactFrame/data.fps)
            subjects(true)
            local contactPoint=point(mesh:K2_GetComponentLocation())
            points[#points+1]=contactPoint
            clip:sample(data.lastFrame/data.fps)
            subjects(false)
            local framed,why=pcall(Shot.open,scene,player,target,points,contactPoint,heads,monster.cameraStyle)
            if not framed then print("[Shakemeng] Seal camera: "..tostring(why)) end
        end
        clip:sample(0)
        for _,actor in ipairs({player,target}) do
            -- Native execution damage and ending notifies must still tick
            -- while its body is hidden behind the retargeted display.
            local body=actor.Mesh
            if valid(body) then
                clip.tickModes[#clip.tickModes+1]={body=body,mode=body.VisibilityBasedAnimTickOption}
                body.VisibilityBasedAnimTickOption=0
            end
        end
        scene:muteActor(player)
        scene:muteActor(target)
        mesh:SetHiddenInGame(false,false)
    end,debug.traceback)
    if not ok then clip:close(); error(err) end
    return clip
end
return Clip
