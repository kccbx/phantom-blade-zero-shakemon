-- The native loading sequence can finish streaming while its camera is still
-- fading in. Pausing at that point also pauses the sequence that clears it.
local Fade = {}
local cameraEnds = {}
local function gameTime(camera)
    return StaticFindObject("/Script/Engine.Default__GameplayStatics"):GetTimeSeconds(camera)
end

function Fade.clear()
    cameraEnds = {}
end

function Fade.isCovering(controller)
    if not next(cameraEnds) or not controller or not controller:IsValid() then return false end
    local camera = controller.PlayerCameraManager
    if not camera or not camera:IsValid() then return false end
    local id = camera:GetAddress()
    local ends = cameraEnds[id]
    if not ends then return false end
    if ends == math.huge or gameTime(camera) < ends then return true end
    cameraEnds[id] = nil
    return false
end

function Fade.start()
    local prefix = "/Script/Engine.PlayerCameraManager:"
    RegisterHook(prefix .. "SetManualCameraFade", function(context, intensity)
        local id, amount = context:get():GetAddress(), intensity:get()
        if amount <= 0.001 then
            cameraEnds[id] = nil
        elseif amount >= 0.999 or cameraEnds[id] then
            cameraEnds[id] = math.huge
        end
    end)
    RegisterHook(prefix .. "StopCameraFade", function(context)
        cameraEnds[context:get():GetAddress()] = nil
    end)
    RegisterHook(prefix .. "StartCameraFade", function(context, from, target, duration, _color, _audio, hold)
        local camera = context:get()
        local id, finish = camera:GetAddress(), target:get()
        if hold:get() and finish >= 0.999 then
            cameraEnds[id] = math.huge
        elseif cameraEnds[id] or from:get() >= 0.999 or finish >= 0.999 then
            cameraEnds[id] = gameTime(camera) + math.max(0, duration:get())
        end
    end)
end

return Fade
