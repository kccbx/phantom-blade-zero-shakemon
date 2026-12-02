-- Elemental results of the original RandomDrink lottery, on the duel clock.
-- Effects live on their bearer or victim and are never attached to Soul.
local Drink={}

local function active(b)
    return not b.winner and not b.phaseEnded and b.boss.hp>0
end

local function inRange(b)
    return b.drinkTargetInRange and b.drinkTargetInRange(800)
end

local function toxinFactor(monster,field)
    return math.max(0,1-((monster.poisonResistances or {})[field] or 0))
end

function Drink.toxinDamageFactor(resistance,additive)
    -- The phase effect adds to native toxin vulnerability. Resistance uses
    -- a separate multiplier, so an immune target stays immune in every phase.
    return math.max(0,1-math.max(0,resistance))*math.max(0,1+math.max(0,-resistance)+additive)
end

function Drink.monsterPoisonTick(monster,phase)
    local fraction=({.0005,.001,.0003})[phase]
    local constant=({2,10,15})[phase]
    local resistance=(monster.poisonResistances or {}).damage or 0
    return (monster.maxHp*fraction+constant)*Drink.toxinDamageFactor(resistance,(phase-1)*.2)
        *(1-((monster.gear or {}).poisonResist or 0))
end

local function poisonBearer(fighter,amount,round)
    if (fighter.armorHealth or 0)>0 then return end
    local m=fighter.monster
    local limit=m.inflictionMax or 0
    if amount<=0 or limit<=0 then return end
    local start=(round-1)*5+.5
    local previous=fighter.drinkPoison
    if previous and previous.expires<=start then previous=nil end
    local meter=(previous and previous.meter or 0)+amount
    -- Original friendly fog gives the bearer phase two regardless of the enemy's status.
    local rate=m.maxHp*.018*1.2*(1-((m.gear or {}).poisonResist or 0))
    fighter.drinkPoison={source=fighter,meter=meter,phase=2,
        since=previous and previous.phase==2 and previous.since or start,rate=rate,carry=previous and previous.carry or 0,
        period=1,expires=start+15,nextTick=previous and previous.period==1 and previous.nextTick or start}
end

function Drink.apply(b,actor,target,rank,outcome,hit,ignite)
    local power=actor.monster.nativeAttack or 0
    if outcome=="FireBreathe" then
        -- The bearer is the source of both hits, including a lethal self-hit.
        if power>0 then ignite(power*(5/6)*(rank==3 and 1.71 or 1.425)) end
        if not active(b) or actor.hp<=0 or not inRange(b) then return end
        local loss=hit({name="吐火",fire=({2,3,3.6})[rank],impactSeconds=.5})
        if loss>0 and active(b) then
            target.drinkBurn={source=actor,perTick=loss*.1,left=25,carry=0,round=b.round,nextTick=(b.round-1)*5+.7}
        end
    elseif outcome=="PoisonFog" then
        poisonBearer(actor,1.5*power,b.round)
        if not inRange(b) then return end
        local buildup=rank==1 and 2 or 2.5
        for pulse=1,3 do
            if not active(b) then break end
            hit({name="毒雾",toxin=rank==1 and .1 or .15,
                poison=buildup,impactSeconds=.5+(pulse-1)*.2})
        end
    elseif outcome=="GhostFire" then
        actor.drinkOrbit={rank=rank,spawned=0,waiting=0,ticks=0,round=b.round}
    end
end

function Drink.advanceOrbit(b,actor,hit,untilSeconds)
    local orbit=actor.drinkOrbit
    if not orbit then return end
    if actor.hp<=0 then actor.drinkOrbit=nil;return end
    local limit=orbit.rank==1 and 4 or 8
    local lifetime=orbit.rank==1 and 50 or 100
    local origin=orbit.round==b.round and .5 or 0
    local steps=math.floor(((untilSeconds or 5)-origin)/.2+1e-7)
    local previous=orbit.stepRound==b.round and orbit.step or 0
    for step=previous+1,steps do
        orbit.stepRound,orbit.step=b.round,step
        orbit.ticks=orbit.ticks+1
        if orbit.spawned<limit and orbit.waiting<4 then
            orbit.waiting=orbit.waiting+1
            orbit.spawned=orbit.spawned+1
        end
        if orbit.ticks%5==0 and orbit.waiting>0 and inRange(b) and b.drinkCanLock and b.drinkCanLock() then
            local at=origin+step*.2
            for _=1,orbit.waiting do
                hit(actor,{name="混沌火球",chaos=orbit.rank==3 and 1.2 or 1,shieldImpact="projectile",impactSeconds=at})
                if not active(b) then actor.drinkOrbit=nil;return end
            end
            orbit.waiting=0
        end
        if orbit.ticks>=lifetime or orbit.spawned==limit and orbit.waiting==0 then
            actor.drinkOrbit=nil
            return
        end
    end
end

local widths={[0]=.01,.5,2,.5}
local entry={.2,.7,.5}

local function float32(value)
    return (string.unpack("f",string.pack("f",value)))
end

-- Turn actions resolve before their animations play. Use a common 60 Hz clock
-- for both sides so pausing the menu or changing render FPS cannot alter a result.
local poisonHz=60
local function frameAt(at)
    return math.floor(at*poisonHz+1e-9)
end

local function frameLoss(cap,phase)
    local rate=float32(phase==0 and 1 or .066667)
    return float32(float32(float32(1/poisonHz)*rate)*cap)
end

local function framesUntilEmpty(gauge,loss)
    local frames=0
    while gauge>0 do
        local nextGauge=float32(gauge-loss)
        if nextGauge>=gauge then return math.huge end
        frames=frames+1
        if nextGauge<=0 then break end
        -- Inside one binary exponent, float spacing is constant. Take the
        -- first rounded step normally (it can resolve a ties-to-even case),
        -- then skip equal steps strictly above the next spacing boundary.
        local boundary=2^math.floor(math.log(nextGauge,2))
        local step=nextGauge-float32(nextGauge-loss)
        if step==0 then return math.huge end
        local skip=math.max(0,math.ceil((nextGauge-boundary)/step)-1)
        -- A step that crossed into this exponent need not have resolved a tie here.
        if gauge>=2*boundary then skip=0 end
        gauge=nextGauge-skip*step
        frames=frames+skip
    end
    return math.max(1,frames)
end

local function addDose(monster,old,dose)
    local at=dose.at
    if old and at>=old.expires then old=nil end
    local phase=old and old.phase or 0
    local decay=phase==0 and 1 or .066667
    local progress=0
    if old and not old.decayFrame then
        progress=math.max(0,math.min(old.progress or math.huge,(old.expires-at)*decay))
    end
    local cap=monster.inflictionMax
    local gauge=float32(progress*cap)
    if old and old.decayFrame then
        gauge=old.meter
        local loss=frameLoss(cap,phase)
        for frame=old.decayFrame,frameAt(at) do
            gauge=math.max(0,float32(gauge-loss))
            if gauge==0 then phase=0;old=nil;break end
        end
    end
    local remaining=float32(dose.value*cap)
    repeat
        local limit=float32(float32(widths[phase])*cap)
        local filled=math.min(float32(gauge+remaining),limit)
        -- The native passive tests the single-precision remainder in raw gauge units.
        remaining=float32(float32(remaining-filled)+gauge)
        gauge=filled
        if phase==3 or remaining<=1e-8 then break end
        phase=phase+1
        gauge=float32(float32(entry[phase])*cap)
    until false
    progress=gauge/cap
    local decayFrame=math.ceil((at+1.1)*poisonHz-1e-9)
    local loss=frameLoss(cap,phase)
    local decayFrames=framesUntilEmpty(gauge,loss)
    local same=old and old.phase==phase
    return {phase=phase,progress=progress,source=dose.source,since=same and old.since or at,
        meter=gauge,decayFrame=decayFrame,expires=(decayFrame+decayFrames-1)/poisonHz,
        period=phase==3 and .5 or 1,nextTick=same and old.nextTick or at,carry=old and old.carry or 0,
        rate=phase>0 and Drink.monsterPoisonTick(monster,phase) or 0}
end

function Drink.queuePoison(target,source,amount,at,attack)
    local m=target.monster
    if (m.inflictionMax or 0)<=0 then return end
    if attack then amount=float32(amount)*attack end
    local value=float32(float32(amount)*float32(toxinFactor(m,"buildup")))/m.inflictionMax
    if value<=0 then return end
    local doses=target.poisonDoses or {}
    local i=#doses+1
    while i>1 and doses[i-1].at>at do i=i-1 end
    table.insert(doses,i,{at=at,value=value,source=source})
    target.poisonDoses=doses
end

function Drink.poisonPhase(target,at)
    local state=target.drinkPoison
    for _,dose in ipairs(target.poisonDoses or {}) do
        if dose.at>at then break end
        state=addDose(target.monster,state,dose)
    end
    return state and at>=state.since and at<state.expires and state.phase or 0
end

local function poisonPulses(state,tick,carry,hp,finish,beforeDose,hits,start,firstHitOnly)
    local available=math.max(0,hp-1)
    local damage=0
    while tick<state.expires and tick<=finish and not (beforeDose and tick>=finish) do
        local raw=carry+state.rate
        local whole=math.floor(raw+1e-7)
        carry=math.max(0,raw-whole)
        if whole>0 and damage<available then
            damage=math.min(available,damage+whole)
            if hits and tick>=start then hits[#hits+1]=tick end
        end
        tick=tick+state.period
        if firstHitOnly and damage>0 then break end
    end
    return tick,carry,damage
end

-- A multi-hit attack resolves before end-of-round poison damage is posted.
-- Preview the same pulse clock without advancing the live status or its queue.
function Drink.pendingPoisonHits(target,source,start,finish,hits)
    local state=target.drinkPoison
    local tick=state and state.nextTick
    local carry=state and state.carry or 0
    local hp=target.hp
    local function collect(untilTime,beforeDose)
        if not state then return end
        local damage
        tick,carry,damage=poisonPulses(state,tick,carry,hp,untilTime,beforeDose,state.source==source and hits,start)
        hp=hp-damage
    end
    for _,dose in ipairs(target.poisonDoses or {}) do
        if dose.at>finish then break end
        collect(dose.at,true)
        local updated=addDose(target.monster,state,dose)
        if not state or dose.at>=state.expires then carry=0 end
        if not state or state.phase~=updated.phase or dose.at>=state.expires then tick=updated.nextTick end
        state=updated
    end
    collect(finish,false)
end

function Drink.resumePoison(fighter,start)
    local poison=fighter.drinkPoison
    -- An original assist can apply a dose before the player chooses to switch.
    -- Resolve those contacts at their timestamps before expiring the bench state.
    local doses=fighter.poisonDoses
    if doses and doses[1].at<start then
        local upcoming={}
        for _,dose in ipairs(doses) do
            if dose.at<start then poison=addDose(fighter.monster,poison,dose)
            else upcoming[#upcoming+1]=dose end
        end
        fighter.poisonDoses=#upcoming>0 and upcoming or nil
        fighter.drinkPoison=poison
    end
    if not poison then return end
    -- Bench time counts toward expiry. Missed pulses do not catch up on switch-in.
    if start>=poison.expires then
        fighter.drinkPoison=nil
    elseif poison.nextTick<start then
        poison.nextTick=poison.nextTick+math.ceil((start-poison.nextTick)/poison.period)*poison.period
    end
end

local function advancePoison(b,fighter,hit,selfLoss,finish,beforeContact)
    local start=(b.round-1)*5
    Drink.resumePoison(fighter,start)
    local poison=fighter.drinkPoison
    if not poison then return end
    -- Interrupt a channel on the first damaging pulse. Healing earned before
    -- that contact changes how much HP subsequent nonlethal pulses can take.
    if fighter==b.player then
        for _,effect in ipairs(fighter.medicineEffects or {}) do
            if effect.definition.sustain.interruptPeriod then
                local first={}
                local loss
                poison.nextTick,poison.carry,loss=poisonPulses(poison,poison.nextTick,poison.carry,
                    fighter.hp,finish,beforeContact,first,start,true)
                if loss>0 then selfLoss(loss,"中毒",first[1]-start) end
                break
            end
        end
    end
    local times={}
    local amount
    poison.nextTick,poison.carry,amount=poisonPulses(poison,poison.nextTick,poison.carry,fighter.hp,finish,beforeContact,times,start)
    if finish>=poison.expires then fighter.drinkPoison=nil end
    if amount<=0 then return end
    if fighter==b.player then selfLoss(amount,"中毒",times[#times]-start)
    else hit(poison.source,{name="中毒",statusLoss=amount,nonlethal=true,impactSeconds=finish-start,hitTimes=times}) end
end

function Drink.advance(b,hit,selfLoss)
    Drink.advanceOrbit(b,b.player,hit)
    if not active(b) then return end
    local burn=b.boss.drinkBurn
    if burn then
        local ticks=math.min(burn.left,burn.round==b.round and 22 or 25)
        local raw=burn.perTick*ticks+burn.carry
        local amount=math.floor(raw+1e-7)
        local times={}
        for i=1,ticks do times[i]=burn.nextTick+(i-1)*.2 end
        burn.nextTick=burn.nextTick+ticks*.2
        burn.left,burn.carry=burn.left-ticks,math.max(0,raw-amount)
        if burn.left==0 then b.boss.drinkBurn=nil end
        if amount>0 then hit(burn.source,{name="灼烧",statusLoss=amount,impactSeconds=5,hitTimes=times}) end
    end
    for _,fighter in ipairs({b.boss,b.player}) do
        if active(b) then
            local doses=fighter.poisonDoses
            fighter.poisonDoses=nil
            for _,dose in ipairs(doses or {}) do
                advancePoison(b,fighter,hit,selfLoss,dose.at,true)
                fighter.drinkPoison=addDose(fighter.monster,fighter.drinkPoison,dose)
            end
            advancePoison(b,fighter,hit,selfLoss,b.round*5)
        end
    end
end

return Drink
