-- Drive the visible partner from Soul's live victim pose. Socket rotations
-- are converted through each skeleton's reference axes, in hierarchy order.
local Grab={}

local moves=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])")).."generated_grabs.lua")
local victims={}
for _,paired in pairs(moves.pairs) do
    for victim in pairs(paired) do victims[victim]=true end
end
function Grab.matches(attacker,victim)
    local row=moves.pairs[attacker]
    return row~=nil and row[victim]==true
end

local assistTracks={}
for attacker,paired in pairs(moves.pairs) do
    for victim in pairs(paired) do
        if moves.victimHits[victim] then
            assistTracks[attacker]=assistTracks[attacker] or {}
            assistTracks[attacker][victim]=moves.victimHits[victim]
        end
    end
end
-- The toast's damaging bullet is on the attacker's timeline. The victim
-- montage has a separate, zero-damage execution event.
local toast="HuaQianXiao_GEx_01_Montage"
assistTracks[toast]={HuaQianXiao_GEd_01_NoHit_Montage={{impactSeconds=6.952,mult=1.5,pressure=1.5}}}
function Grab.assistTracks(attacker)
    return assistTracks[attacker],attacker==toast
end

function Grab.montage(pawn,withPosition)
    if not pawn or not pawn:IsValid() or not pawn.Mesh or not pawn.Mesh:IsValid() then return end
    local anim=pawn.Mesh:GetAnimInstance()
    if not anim or not anim:IsValid() then return end
    local montage=anim:GetCurrentActiveMontage()
    if montage and montage:IsValid() then
        return montage:GetFName():ToString(),withPosition and anim:Montage_GetPosition(montage) or nil
    end
end

function Grab.attacker(victim,boss,members,montage)
    if not victims[victim] then return end
    local source,move
    local primary=montage(boss)
    if Grab.matches(primary,victim) then source,move=boss,primary end
    for _,member in pairs(members or {}) do
        if member.side=="boss" then
            local other=montage(member.pawn)
            if Grab.matches(other,victim) then
                if source then return nil,nil,true end
                source,move=member.pawn,other
            end
        end
    end
    return source,move
end

function Grab.available(actor,species,hasAbility)
    for _,class in ipairs(moves.abilities[species] or {}) do
        if hasAbility(actor,class) then return true end
    end
    return false
end

local names={"pelvis","spine_01","spine_02","spine_03","spine_04","spine_05","neck_01","neck_02","head"}
local canine={pelvis="Bip01_Pelvis",spine_01="Bip01_Spine",spine_02="Bip01_Spine1",neck_01="Bip01_Neck",head="Bip01_Head"}
for _,side in ipairs({"l","r"}) do
    local prefix="Bip01_"..side:upper().."_"
    for _,pair in ipairs({{"clavicle","Clavicle"},{"upperarm","UpperArm"},{"lowerarm","Forearm"},{"hand","Hand"},
        {"thigh","Thigh"},{"calf","Calf"},{"foot","Foot"},{"ball","Toe0"}}) do
        local name=pair[1].."_"..side
        names[#names+1]=name
        canine[name]=prefix..pair[2]
    end
end

local function inverse(q) return {X=-q.X,Y=-q.Y,Z=-q.Z,W=q.W} end
local function mul(a,b)
    return {X=a.W*b.X+a.X*b.W+a.Y*b.Z-a.Z*b.Y,Y=a.W*b.Y-a.X*b.Z+a.Y*b.W+a.Z*b.X,
        Z=a.W*b.Z+a.X*b.Y-a.Y*b.X+a.Z*b.W,W=a.W*b.W-a.X*b.X-a.Y*b.Y-a.Z*b.Z}
end
local function span(a,b)
    return math.sqrt((a.X-b.X)^2+(a.Y-b.Y)^2+(a.Z-b.Z)^2)
end

function Grab.bind(mesh,reference)
    local dog=mesh:GetBoneIndex(FName("Bip01_Pelvis"))>=0
    local floating=mesh:GetBoneIndex(FName("FemaleDoll_Normal_Head_Root"))>=0
    local rig={mesh=mesh,bones={},scale=1}
    local srcRig=reference:GetSkeletalMesh_DEPRECATED():GetPropertyValue("Skeleton")
    local dstRig=mesh:GetSkeletalMesh_DEPRECATED():GetPropertyValue("Skeleton")
    rig.sameSkeleton=srcRig:GetAddress()==dstRig:GetAddress()
    local points={}
    for _,name in ipairs(names) do
        local native
        if floating then native=name=="head" and "FemaleDoll_Normal_Head_Root"
        elseif dog then native=canine[name]
        else native=name end
        local src=FName(name)
        if native and mesh:GetBoneIndex(FName(native))>=0 and reference:GetBoneIndex(src)>=0 then
            local dst=FName(native)
            local a,b=reference:GetBoneTransformByName(src,1),mesh:GetBoneTransformByName(dst,1)
            rig.bones[#rig.bones+1]={src=src,dst=dst,offset=mul(inverse(a.Rotation),b.Rotation)}
            points[name]={a=a.Translation,b=b.Translation}
        end
    end
    assert(floating and #rig.bones==1 or points.pelvis and points.head and #rig.bones>=10,"no compatible victim joints")
    if floating then
        -- This standalone head uses a uniform 2x scale on its native actor.
        -- Its bind skeleton has no neck or pelvis for a height comparison.
        rig.scale=mesh:K2_GetComponentToWorld().Scale3D.Z
        assert(rig.scale>0,"invalid victim scale")
    elseif points.pelvis and points.head then
        local a,b=points.head,points.pelvis
        local size=span(a.b,b.b)
        if size>1 then rig.scale=span(a.a,b.a)/size end
    end
    if not dog and not floating and not rig.sameSkeleton then
        local fingers={}
        for _,finger in ipairs({"thumb","index","middle","ring","pinky"}) do
            for _,side in ipairs({"l","r"}) do
                for n=1,3 do fingers[string.format("%s_%02d_%s",finger,n,side)]=true end
            end
        end
        for i=0,mesh:GetNumBones()-1 do
            local bone=mesh:GetBoneName(i)
            if fingers[bone:ToString():lower()] and reference:GetBoneIndex(bone)>=0 then
                local a,b=reference:GetBoneTransformByName(bone,1),mesh:GetBoneTransformByName(bone,1)
                rig.bones[#rig.bones+1]={src=bone,dst=bone,offset=mul(inverse(a.Rotation),b.Rotation)}
            end
        end
    end
    return rig
end

function Grab.sample(rig,source)
    local mesh=rig.mesh
    if rig.sameSkeleton then
        mesh:K2_SetWorldTransform(source:K2_GetComponentToWorld(),false,{},true)
        mesh:CopyPoseFromSkeletalComponent(source)
        return
    end
    -- Attach to Soul's moving pelvis (or head) so whole-body motion follows the
    -- native animation even between Lua ticks. Pose the rest in that joint's axes.
    local anchor=rig.bones[1]
    local id=source:GetAddress()
    if rig.parent~=id then
        assert(mesh:K2_AttachToComponent(source,anchor.src,2,2,2,false),"could not attach victim mesh")
        local zero={X=0,Y=0,Z=0}
        local base=mesh:GetBoneTransformByName(anchor.dst,1)
        mesh:SetBoneTransformByName(anchor.dst,{Translation=zero,Rotation={X=0,Y=0,Z=0,W=1},Scale3D=base.Scale3D},1)
        mesh:K2_SetRelativeTransform({Translation=zero,Rotation=anchor.offset,
            Scale3D={X=rig.scale,Y=rig.scale,Z=rig.scale}},false,{},true)
        rig.parent=id
    end
    if #rig.bones==1 then return end
    -- Socket transforms take ERelativeTransformSpace (Component = 2), while
    -- PoseableMesh bone transforms take EBoneSpaces (ComponentSpace = 1).
    local inverseAnchor=inverse(mul(source:GetSocketTransform(anchor.src,2).Rotation,anchor.offset))
    for i=2,#rig.bones do
        local bone=rig.bones[i]
        local rotation=source:GetSocketTransform(bone.src,2).Rotation
        local dst=mesh:GetBoneTransformByName(bone.dst,1)
        mesh:SetBoneTransformByName(bone.dst,{Translation=dst.Translation,
            Rotation=mul(mul(inverseAnchor,rotation),bone.offset),Scale3D=dst.Scale3D},1)
    end
end

return Grab
