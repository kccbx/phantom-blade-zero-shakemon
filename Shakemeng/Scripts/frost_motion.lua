local Motion={}

-- Native CV_FrostNormalSlow and CV_FrostAttackSlow. Each key is
-- {normalized accumulation, actor time dilation, tangent}.
local normal={{0,1,0},{.052449375,.8,0},{.8,.6,-.3539612},{.9,.5,0}}
local contact={{0,1,0},{.04000672,.8,-.38632318},{.8,.69094145,-.23256001},{.9,.6,0}}

function Motion.rate(ratio,inContact)
    if ratio<=0 then return 1 end
    local keys=inContact and contact or normal
    for i=2,#keys do
        local a,b=keys[i-1],keys[i]
        if ratio<b[1] then
            local width=b[1]-a[1]
            local t=(ratio-a[1])/width
            local u=1-t
            return u*u*((1+2*t)*a[2]+t*width*a[3])+t*t*((3-2*t)*b[2]-u*width*b[3])
        end
    end
    return keys[#keys][2]
end

-- One clock per affected move. The slow starts at the meter *after* the hit
-- and decays by half a full gauge per second, separately from frost damage.
-- Original contact windows use animation time. Integrate only the short
-- affected interval, then resume the normal clock with its accumulated delay.
function Motion.clock(state,roundStart,windows)
    if not state or not state.slowPeak then return end
    local offset=state.lastHit-roundStart
    local start=math.max(0,offset)
    local duration=offset+2*state.slowPeak-start
    if duration<=0 then return end
    local count=math.ceil(duration*120)
    local step=duration/count
    local points={[0]=start}
    local index=1
    for i=1,count do
        local position=points[i-1]
        while windows and windows[index] and position>=windows[index+1] do index=index+2 end
        local active=windows and windows[index] and position>=windows[index]
        local t=start+(i-.5)*step
        points[i]=position+step*Motion.rate(state.slowPeak-(t-offset)*.5,active)
    end
    return {points=points,start=start,step=step,finish=start+duration}
end

function Motion.position(clock,elapsed)
    if not clock or elapsed<=clock.start then return elapsed end
    local p=clock.points
    if elapsed>=clock.finish then return p[#p]+elapsed-clock.finish end
    local sample=(elapsed-clock.start)/clock.step
    local i=math.min(#p-1,math.floor(sample))
    return p[i]+(sample-i)*(p[i+1]-p[i])
end

function Motion.elapsed(clock,position)
    if not clock or position<=clock.start then return position end
    local p=clock.points
    if position>=p[#p] then return clock.finish+position-p[#p] end
    local lo,hi=0,#p
    while hi-lo>1 do
        local mid=math.floor((lo+hi)/2)
        if p[mid]<=position then lo=mid else hi=mid end
    end
    return clock.start+clock.step*(lo+(position-p[lo])/(p[hi]-p[lo]))
end

return Motion
