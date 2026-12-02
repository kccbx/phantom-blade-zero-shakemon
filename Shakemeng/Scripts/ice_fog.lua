local Fog={}

function Fog.command(name)
    return {id="ice_fog",name=name,cost=0,mult=0,weight=100,fog=true,
        stanceLock={.13,1.06},impactSeconds=.4,pose={
            asset="/HuaShira/Characters/EliteMonster/RenTuZi/Anim/RenTuZi_Hit_Light.RenTuZi_Hit_Light",
            start=0,impact=.499,finish=3.267}}
end

function Fog.cooldown(fighter,round,seconds)
    return math.max(0,math.ceil(((fighter.fogReady or 0)-(round-1)*seconds)/seconds))
end

function Fog.cast(fighter,at,roundStart)
    fighter.fogReady=roundStart+20
    fighter.iceFog={start=at,finish=at+15,nextTick=at,carry=0}
end

function Fog.protects(fighter,at)
    local fog=fighter.iceFog
    return fog and at>=fog.start and at<fog.finish
end

function Fog.breakStance(fighter,at)
    if fighter.iceFog then fighter.iceFog.finish=math.min(fighter.iceFog.finish,at) end
end

function Fog.advance(source,target,start,finish,inRange,tickDamage)
    local fog=source.iceFog
    if not fog then return end
    if source.hp<=0 or fog.finish<=start then source.iceFog=nil;return end
    -- The aura polls combat targets once per second, including during a grab.
    if fog.nextTick<start then
        fog.nextTick=fog.nextTick+math.ceil(start-fog.nextTick)
        fog.target,fog.carry=nil,0
    end
    local times={}
    local whole=0
    while fog.nextTick<=finish and fog.nextTick<fog.finish do
        local at=fog.nextTick
        fog.nextTick=at+1
        local armored=(target.armorHealth or 0)>0 or target.armorBrokenAt and at<target.armorBrokenAt
        local dose=target.drinkPoison
        local covered=dose and dose.phase==1 and at>=dose.since and at<dose.expires
        if target.hp>0 and not armored and not covered and inRange and inRange(250,at-start) then
            if fog.target~=target then fog.target,fog.carry=target,0 end
            local damage=fog.carry+tickDamage(target.monster,1)
            local points=math.floor(damage+1e-7)
            fog.carry=math.max(0,damage-points)
            whole=whole+points
            times[#times+1]=at
        else
            fog.target,fog.carry=nil,0
        end
    end
    if finish>=fog.finish then source.iceFog=nil end
    if whole>0 then return whole,times end
end

return Fog
