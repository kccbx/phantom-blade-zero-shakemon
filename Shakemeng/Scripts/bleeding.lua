local Bleeding={}
local epsilon=1e-7

function Bleeding.active(target,now)
    for _,stack in ipairs(target.bleeds or {}) do
        if now>=stack.start-epsilon and now<=stack.start+3+epsilon then return true end
    end
    return false
end

function Bleeding.contact(source,target,strength,now,roll)
    local raw=strength*(source.monster.nativeAttack or 0)
    if raw<=0 then return end
    local resist=target.monster.bloodResistances or {}
    local gear=target.monster.gear or {}
    local received=1-(gear.bleedResist or 0)
    local wood=resist.nonMeat and (source.monster.gear or {}).nonMeatBleed or 0
    local smallFactor=math.max(0,1-(resist.small or 0))
    local dose=raw*.01
    if wood>0 and smallFactor==0 then
        smallFactor=wood
        dose=dose*wood
    end
    local chance=.15*received*smallFactor
    local small=chance>0 and roll()<chance
    if small then
        target.bleeds=target.bleeds or {}
        table.insert(target.bleeds,{source=source,start=now,nextAt=now,left=11,damage=dose})
    end
    local limit=target.monster.inflictionMax or 0
    local burstFactor=math.max(0,1-(resist.burst or 0))
    if burstFactor==0 then burstFactor=wood end
    local gain=raw*received*burstFactor
    if limit<=0 or gain<=0 then return small end
    local state=target.bloodBurst or {meter=0,last=now}
    local decay=20*math.max(0,now-state.last-5)
    if state.resistUntil and now<state.resistUntil-epsilon then gain=gain*.3 end
    state.meter=math.max(0,state.meter-decay)+gain
    state.last=now
    target.bloodBurst=state
    if state.meter+epsilon>=limit then
        state.meter,state.resistUntil=0,now+5
        return small,0,target.monster.maxHp*.01+150*(target.monster.healthLevelScale or 1)
    end
    return small,state.meter
end

-- Both partners are monsters, including the one sent out by Soul. Keep the
-- fractional damage until a full HP can be applied to the duel's HP authority.
function Bleeding.loss(source,target,amount,vulnerable)
    local gear=source.monster.gear or {}
    local amp=vulnerable and gear.nearbyBleed
    local extra=amp and (amp>=.2 and .3 or .2) or 0
    local resist=target.monster.bloodResistances or {}
    local applied=amount*(1+extra)*math.max(0,1-(resist.damage or 0))
    local raw=applied+(target.bloodFraction or 0)
    local whole=math.floor(raw+epsilon)
    target.bloodFraction=math.max(0,raw-whole)
    return whole,applied
end

-- Peek at each side before taking the earliest tick. Each tick can finish
-- the fight or enter a native phase transition on the shared HP bar.
function Bleeding.nextTick(target,untilTime)
    local stacks=target.bleeds
    if not stacks then return end
    local first
    for i,stack in ipairs(stacks) do
        if stack.nextAt<=untilTime+epsilon and (not first or stack.nextAt<stacks[first].nextAt) then first=i end
    end
    return first and stacks[first],first
end

function Bleeding.consume(target,stack,index)
    local at=stack.nextAt
    stack.left=stack.left-1
    if stack.left==0 then
        table.remove(target.bleeds,index)
        if #target.bleeds==0 then target.bleeds=nil end
    else
        stack.nextAt=stack.start+(11-stack.left)*.3
    end
    return stack.source,stack.damage,at
end

return Bleeding
