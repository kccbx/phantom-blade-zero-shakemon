local dir=assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])"))
local timelines=dofile(dir.."generated_grab_audio.lua")
local Audio={}
Audio.__index=Audio

function Audio.new(world,key)
    return setmetatable({world=world,tracks=assert(timelines[key]),nextCue={},playing={},assets={}},Audio)
end

local function valid(object) return object and object:IsValid() end

local function origin(display,driver,cue)
    if cue.socket then
        local socket=FName(cue.socket)
        if driver:DoesSocketExist(socket) then return driver:GetSocketLocation(socket) end
    end
    if cue.weapon then
        for _,part in ipairs(display.outfit or {}) do
            local socket=part.definition.socket
            if socket and socket:lower():find("weapon",1,true) and valid(part.mesh) and not part.mesh.bHiddenInGame then
                return part.mesh:K2_GetComponentLocation()
            end
        end
    end
    return driver:K2_GetComponentLocation()
end

function Audio:post(display,driver,cue)
    local event=self.assets[cue.asset]
    if event==false then return end
    if not valid(event) then
        event=LoadAsset(cue.asset)
        self.assets[cue.asset]=valid(event) and event or false
        assert(valid(event),"Missing grab sound "..cue.asset)
    end
    if not self.ak then self.ak=StaticFindObject("/Script/AkAudio.Default__AkGameplayStatics") end
    assert(valid(self.ak),"AkGameplayStatics unavailable")
    -- PBZ's GAAction_ReboundProjectile calls this four-argument overload.
    return self.ak:PostEventAtLocation(event,origin(display,driver,cue),driver:K2_GetComponentRotation(),self.world)
end

function Audio:stop(id,fade)
    if not self.fx then
        local lib=StaticFindObject("/Script/Engine.Default__SubsystemBlueprintLibrary")
        local class=StaticFindObject("/Script/ProjectPBZ.PBZSoundFXSubsystem")
        self.fx=lib:GetWorldSubsystem(self.world,class)
    end
    assert(valid(self.fx),"PBZSoundFXSubsystem unavailable")
    self.fx:PBZStopPlayingID(id,fade)
end

function Audio:advance(clock,position,display,driver)
    local track=self.tracks[clock]
    local index=self.nextCue[clock] or 1
    while track[index] and track[index].at<=position do
        local cue=track[index]
        index=index+1
        self.nextCue[clock]=index
        if not cue.untilTime or position<cue.untilTime then
            local ok,id=pcall(self.post,self,display,driver,cue)
            if ok and type(id)=="number" and id~=0 then
                self.playing[id]={clock=clock,cue=cue}
            elseif not ok and not self.postError then
                print("[Shakemeng] Grab sound unavailable: "..tostring(id))
                self.postError=true
            end
        end
    end
    for id,entry in pairs(self.playing) do
        if entry.clock==clock and entry.cue.untilTime and position>=entry.cue.untilTime then
            local ok=pcall(self.stop,self,id,entry.cue.fade)
            if ok then self.playing[id]=nil end
        end
    end
end

function Audio:finish(interrupted)
    for id,entry in pairs(self.playing) do
        if interrupted or entry.cue.fade then pcall(self.stop,self,id,entry.cue.fade or 0) end
    end
    self.playing={}
end

return Audio
