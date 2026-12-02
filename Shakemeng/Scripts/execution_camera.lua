-- Frame the paired display actors. Native execution cameras follow the
-- original montage, whose impact and fall can be in different places.
local Shot={}
local fov=52
local tanH=math.tan(math.rad(fov/2))
local function valid(object) return object and object:IsValid() end
local function dot(p,x,y,z) return p.X*x+p.Y*y+p.Z*z end
local usualViews={{-64,20},{64,20},{-98,17},{98,17},{-35,32},{35,32},{155,27},{-155,27}}
local overheadViews={{48,44},{15,34},table.unpack(usualViews)}
local headgearViews={{-20,60},{160,60},{-20,40},{115,60},table.unpack(overheadViews)}
local shadowViews={{105,45},{105,32},table.unpack(headgearViews)}
-- Extents of the paired step, strike and fall, with room for the gear
-- around the joints. Keep the native facing when that whole side is clear.
local footprint={{205,-60},{184,145},{92,173},{10,120},{-67,35},{-67,-148},{-15,-200},{195,-154}}
function Shot.stageHeading(origin,heading,trace)
    local best,bestScore=heading,-1
    for _,turn in ipairs({0,45,-45,90,-90,135,-135,180}) do
        local angle=math.rad(heading+turn)
        local c,s=math.cos(angle),math.sin(angle)
        local score=0
        for _,offset in ipairs(footprint) do
            local x=origin.X+offset[1]*c-offset[2]*s
            local y=origin.Y+offset[1]*s+offset[2]*c
            local floor=trace({X=x,Y=y,Z=origin.Z+110},{X=x,Y=y,Z=origin.Z-125})
            if floor and floor.ImpactNormal.Z>.55 then
                local free=1
                for _,height in ipairs({40,125}) do
                    local hit=trace({X=origin.X,Y=origin.Y,Z=origin.Z+height},{X=x,Y=y,Z=floor.ImpactPoint.Z+height})
                    if hit and hit.ImpactNormal.Z<.55 then free=math.min(free,hit.Time or 0) end
                end
                score=score+free
            end
        end
        if score==#footprint then return heading+turn end
        if score>bestScore then best,bestScore=heading+turn,score end
    end
    return best
end
function Shot.frame(points,heading,aspect,visible,style)
    if #points==0 or aspect<=0 then return end
    local low={X=math.huge,Y=math.huge,Z=math.huge}
    local high={X=-math.huge,Y=-math.huge,Z=-math.huge}
    for _,p in ipairs(points) do
        for _,axis in ipairs({"X","Y","Z"}) do
            low[axis]=math.min(low[axis],p[axis])
            high[axis]=math.max(high[axis],p[axis])
        end
    end
    local center={X=(low.X+high.X)/2,Y=(low.Y+high.Y)/2,Z=(low.Z+high.Z)/2}
    local tanV=tanH/aspect
    local views=style=="shadow" and shadowViews or style=="headgear" and headgearViews or style and overheadViews or usualViews
    for _,view in ipairs(views) do
        local yaw,pitch=math.rad(heading+view[1]),math.rad(view[2])
        local c,s,up,flat=math.cos(yaw),math.sin(yaw),math.sin(pitch),math.cos(pitch)
        local x,y=c*flat,s*flat
        local distance=180
        for _,p in ipairs(points) do
            local v={X=p.X-center.X,Y=p.Y-center.Y,Z=p.Z-center.Z}
            local horizontal=math.abs(dot(v,-s,c,0))/tanH
            local vertical=math.abs(dot(v,-c*up,-s*up,flat))/tanV
            distance=math.max(distance,dot(v,x,y,up)+1.13*math.max(horizontal,vertical))
        end
        local position={X=center.X+x*distance,Y=center.Y+y*distance,Z=center.Z+up*distance}
        if visible(center,position) then
            return position,{Pitch=-view[2],Yaw=heading+view[1]+180,Roll=0}
        end
    end
end

function Shot.open(scene,player,target,points,impact,heads,style)
    local pc=player.Controller
    if not valid(pc) then return end
    local previous=pc:GetViewTarget()
    if not valid(previous) then return end
    local viewport=StaticFindObject("/Script/UMG.Default__WidgetLayoutLibrary"):GetViewportSize(scene.world)
    local aspect=viewport and viewport.X>0 and viewport.Y>0 and viewport.X/viewport.Y or 16/9
    local lib=StaticFindObject("/Script/Engine.Default__KismetSystemLibrary")
    local transparent={R=0,G=0,B=0,A=0}
    local ignore={player,target}
    local function blocked(a,b)
        return lib:LineTraceSingle(player,a,b,0,true,ignore,0,{},true,transparent,transparent,0)
    end
    local function visible(center,position)
        return not blocked(center,position) and not blocked(impact,position)
            and not blocked(heads[1],position) and not blocked(heads[2],position)
    end
    local pos,rot=Shot.frame(points,scene.yaw,aspect,visible,style)
    if not pos then return end
    local camera=scene:spawn("/Script/Engine.CameraActor",pos,rot.Yaw)
    camera:K2_SetActorRotation(rot,false)
    camera.CameraComponent.bConstrainAspectRatio=false
    camera.CameraComponent:SetFieldOfView(fov)
    scene.pc,scene.camera,scene.previousTarget=pc,camera,previous
    pc:SetViewTargetWithBlend(camera,0,0,0,false)
end
return Shot
