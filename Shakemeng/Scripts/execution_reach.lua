-- Fit a two-joint chain to the terrain or to an execution. Units are centimetres.
local Reach={}
local function minus(a,b) return {X=a.X-b.X,Y=a.Y-b.Y,Z=a.Z-b.Z} end
local function dot(a,b) return a.X*b.X+a.Y*b.Y+a.Z*b.Z end
local function scale(a,k) return {X=a.X*k,Y=a.Y*k,Z=a.Z*k} end
local function unit(a)
    local size=math.sqrt(dot(a,a))
    if size>1e-8 then return scale(a,1/size),size end
end
local function cross(a,b)
    return {X=a.Y*b.Z-a.Z*b.Y,Y=a.Z*b.X-a.X*b.Z,Z=a.X*b.Y-a.Y*b.X}
end
local function perpendicular(axis)
    return unit(cross(axis,math.abs(axis.Z)<0.9 and {X=0,Y=0,Z=1} or {X=1,Y=0,Z=0}))
end
local function turn(from,to)
    local a,b=unit(from),unit(to)
    local w=1+math.max(-1,math.min(1,dot(a,b)))
    if w<1e-9 then
        local axis=perpendicular(a)
        return {X=axis.X,Y=axis.Y,Z=axis.Z,W=0}
    end
    local v=cross(a,b)
    local s=1/math.sqrt(w*w+dot(v,v))
    return {X=v.X*s,Y=v.Y*s,Z=v.Z*s,W=w*s}
end
function Reach.height(shoulder,elbow,hand,delta,pole,bend,sourceAngle,weight)
    local upper,lower,span=minus(elbow,shoulder),minus(hand,elbow),minus(hand,shoulder)
    local _,a=unit(upper)
    local _,b=unit(lower)
    if not a or not b then return end
    local xy=span.X*span.X+span.Y*span.Y
    local maxSpanSquared=a*a+b*b+2*a*b*math.cos(math.rad(bend or 0))
    local high=math.sqrt(math.max(0,maxSpanSquared-xy))
    local minSpanSquared=a*a+b*b-2*a*b*math.cos(math.rad(bend or 0))
    local low=math.sqrt(math.max(0,minSpanSquared-xy))
    local z=math.max(-high,math.min(high,span.Z+delta))
    if math.abs(z)<low then z=span.Z<0 and -low or low end
    local follow=sourceAngle and weight and weight>0
    if math.abs(z-span.Z)<0.001 and not follow then return end
    local target={X=span.X,Y=span.Y,Z=z}
    local axis,d=unit(target)
    if not axis then return end
    if follow then
        -- Keep aiming in the fitted wrist direction. Changing only the
        -- forearm can swing the seal back through the player's chest.
        local cosine=math.max(-1,math.min(1,(a*a+b*b-d*d)/(2*a*b)))
        local angle=math.acos(cosine)
        angle=angle+(math.rad(sourceAngle)-angle)*weight
        d=math.sqrt(math.max(0,a*a+b*b-2*a*b*math.cos(angle)))
        if d<1e-8 then return end
        target=scale(axis,d)
    end
    local along=(a*a-b*b+d*d)/(2*d)
    local side=unit(minus(upper,scale(axis,dot(upper,axis))))
    if not side and pole then side=unit(minus(pole,scale(axis,dot(pole,axis)))) end
    side=side or perpendicular(axis)
    local bend=math.sqrt(math.max(0,a*a-along*along))
    local nextUpper={X=axis.X*along+side.X*bend,Y=axis.Y*along+side.Y*bend,Z=axis.Z*along+side.Z*bend}
    local nextLower=minus(target,nextUpper)
    return turn(upper,nextUpper),turn(lower,nextLower)
end

-- Rotate the forearm in its current bend plane. This preserves arm lengths
-- while allowing the wrist to leave its impact position during recovery.
function Reach.flex(shoulder,elbow,hand,degrees,weight)
    local upper,forearm=minus(shoulder,elbow),minus(hand,elbow)
    local axis,size=unit(cross(upper,forearm))
    if not axis then return end
    local angle=math.atan(size,dot(upper,forearm))
    local half=(math.rad(degrees)-angle)*weight*0.5
    local sine=math.sin(half)
    return {X=axis.X*sine,Y=axis.Y*sine,Z=axis.Z*sine,W=math.cos(half)}
end

-- Swing the complete arm about its shoulder, retaining the elbow bend.
function Reach.swing(shoulder,hand,side,rise)
    local span=minus(hand,shoulder)
    local horizontal=math.sqrt(span.X*span.X+span.Y*span.Y)
    if horizontal<.001 then return end
    local yaw=math.atan(span.Y,span.X)+math.rad(side)
    local pitch=math.atan(span.Z,horizontal)+math.rad(rise)
    local flat=math.cos(pitch)
    return turn(span,{X=math.cos(yaw)*flat,Y=math.sin(yaw)*flat,Z=math.sin(pitch)})
end
return Reach
