local directory=assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])"))
local tracks=dofile(directory.."generated_grab_staging.lua")
local Command={}

local function animation(folder,name)
    return "/HuaShira/Characters/EliteMonster/"..folder.."/Anim/"..name.."."..name:match("([^/]+)$")
end

local moves={
    -- The toast's final hit carries PhysicalDamage and AngerDamage. The
    -- bride's victim-side execution bullet only carries PhysicalDamage.
    BP_Monster_HuaQianXIao_C={name="敬酒罚酒",sound="toast",track=tracks.toast,mult=1.5,pressure=1.5,
        prop={asset="/HuaShira/Animation/Hero/Hun/SH_Sources/ChiZheCanJian/Hun_JiuTan_002.Hun_JiuTan_002",
            socket="Weapon_L",release=5.301927},
        voice={at=.614077,priority=0,speaker="Character_FJZL_26",folder="FJZL",
            keys={"Dlg_FJZL_JianChi2_Battle_1","Dlg_FJZL_JianChi2_Battle_2"}},
        attacker=animation("HuaQianXiao","HuaQianXiao_GEx_01"),victim=animation("HuaQianXiao","HuaQianXiao_GEd_01_NoHit"),
        miss=animation("HuaQianXiao","HuaQianXiao_GEx_01_Miss"),hitClock="attack",impact=6.952,missContact=2.727},
    BP_Monster_AHua_GuiTouDao_C={name="鬼头刀投技",sound="bride",track=tracks.bride,mult=1.5,
        voice={at=.083847,priority=1,speaker="Character_XG_33",folder="XG",
            keys={"Dlg_XG_Xinniang_Battle_1","Dlg_XG_Xinniang_Battle_3","Dlg_XG_Xinniang_Battle_2"}},
        attacker=animation("AHua","K/AHua_GEx_01_New"),victim=animation("AHua","K/AHua_GEd_01_New"),
        miss=animation("AHua","K/AHua_SpecialAttack_03_BanBen2"),hitClock="victim",impact=2.997,missContact=2.057},
    BP_Monster_PengMeng_Axe_C={name="彭猛斧投",sound="axe",track=tracks.axe,checkArena=true,mult=.65,pressure=.65,
        attacker="/HuaShira/Characters/Boss/PengMeng/Anim/PengMeng_CriticalArt_02.PengMeng_CriticalArt_02",
        victim="/HuaShira/Characters/Boss/PengMeng/Anim/Hun_PengMeng_CriticalArt_02.Hun_PengMeng_CriticalArt_02",
        miss="/HuaShira/Characters/Boss/PengMeng/Anim/PengMeng_CriticalArt_02_Fail.PengMeng_CriticalArt_02_Fail",
        hitClock="victim",impact=.055385,missContact=.693092,
        contacts={{impactSeconds=1.821039,mult=1,pressure=1},{impactSeconds=3.225221,mult=1,pressure=1}}},
}

function Command.forClass(class)
    return moves[class]
end

-- Advance battle snapshots on the victim or attacker's original clock. Side
-- effects between two strikes keep their order, even if a frame skips a hit.
function Command.contacts(events,first,last,onEvent)
    local head=events[first]
    local nextEvent=first
    local handoff=false
    return function(position)
        while nextEvent<=last do
            local current=events[nextEvent]
            local at=current==head and head.grab.impact or current.chain==head.chain and current.chainPoseTime
            if at and position<at then break end
            nextEvent=nextEvent+1
            onEvent(current)
            if current.phaseEnded then handoff=true end
        end
        return handoff
    end
end

-- A delayed render frame must not sample a later pose or sound after the
-- hit that hands the boss back to its native phase transition.
function Command.phaseTime(events,first,last)
    local move=events[first].grab
    for i=first,last do
        if events[i].phaseEnded then
            local impact=events[i].chainPoseTime or move.impact
            local track,clock=move.track,move.hitClock
            if impact<=track[1][clock] then return track[1].t end
            for j=2,#track do
                local a,b=track[j-1],track[j]
                if b[clock]>=impact then
                    return a.t+(b.t-a.t)*(impact-a[clock])/(b[clock]-a[clock])
                end
            end
            return track[#track].t
        end
    end
end

local function mix(a,b,alpha) return a+(b-a)*alpha end
local function pose(a,b,alpha)
    local sign=a[4]*b[4]+a[5]*b[5]+a[6]*b[6]+a[7]*b[7]<0 and -1 or 1
    local x,y,z,w=mix(a[4],b[4]*sign,alpha),mix(a[5],b[5]*sign,alpha),
        mix(a[6],b[6]*sign,alpha),mix(a[7],b[7]*sign,alpha)
    local length=math.sqrt(x*x+y*y+z*z+w*w)
    local scale=mix(a[8],b[8],alpha)
    return {Translation={X=mix(a[1],b[1],alpha),Y=mix(a[2],b[2],alpha),Z=mix(a[3],b[3],alpha)},
        Rotation={X=x/length,Y=y/length,Z=z/length,W=w/length},Scale3D={X=scale,Y=scale,Z=scale}}
end

function Command.sample(track,time,segment)
    segment=segment or 1
    while segment<#track-1 and time>=track[segment+1].t do segment=segment+1 end
    local a,b=track[segment],track[segment+1]
    local alpha=math.max(0,math.min(1,(time-a.t)/(b.t-a.t)))
    return {attack=mix(a.attack,b.attack,alpha),victim=mix(a.victim,b.victim,alpha),fov=mix(a.fov,b.fov,alpha),
        attackerMesh=pose(a.a,b.a,alpha),victimMesh=pose(a.v,b.v,alpha),camera=pose(a.c,b.c,alpha)},segment
end

return Command
