local Roster, Store, Menu = ...
local Editor = {}
local current

function Editor.close(acknowledge)
    local s = current
    if not s then return end
    local validWorld=s.world:IsValid()
    if s.paused and validWorld then
        local ok,resumed=pcall(function()
            s.gameplay:SetGamePaused(s.world,false)
            return not s.gameplay:IsGamePaused(s.world)
        end)
        if not ok or not resumed then
            if s.closePending==nil then print("[Shakemeng] Party notice waiting for world resume") end
            -- A map-load cleanup can supersede a pending player confirmation.
            s.closePending=acknowledge==true
            return
        end
    end
    if s.timer then CancelDelayedAction(s.timer); s.timer=nil end
    if s.menuInput and s.controller:IsValid() then
        s.widgets:SetInputMode_GameOnly(s.controller, true)
        s.menuInput = false
    end
    if s.fullTick ~= nil and s.controller:IsValid() then
        s.controller.bShouldPerformFullTickWhenPaused = s.fullTick
    end
    current = nil
    if s.hud then s.hud:destroy() end
    if acknowledge and s.firstCapture and validWorld then
        local saved,reason=Store.update(Roster.acknowledgeFirstCapture)
        if not saved and reason then
            print("[Shakemeng] First capture notice acknowledgement deferred: "..tostring(reason))
        end
    end
end

function Editor.retryClose()
    if current and current.closePending~=nil then Editor.close(current.closePending) end
end

function Editor.open(player, controller, grantSeal)
    if current then return end
    if not player or not player:IsValid() then return end
    local world = player:GetWorld()
    local gameplay = StaticFindObject("/Script/Engine.Default__GameplayStatics")
    if not world:IsValid() or gameplay:IsGamePaused(world) then return end
    local save, reason = Store.load()
    if not save then print("[Shakemeng] Party unavailable: " .. tostring(reason)); return end
    local firstCapture=grantSeal=="capture"
    if firstCapture and not save.firstCaptureNoticePending then return true end
    if grantSeal==true and save.hasSeal then return true end
    current = {world=world, controller=controller, gameplay=gameplay, firstCapture=firstCapture}
    local ok, err = pcall(function()
        gameplay:SetGamePaused(world, true)
        current.paused = gameplay:IsGamePaused(world)
        assert(current.paused, "game did not pause")
        current.hud = Menu.new(world, controller, firstCapture and "capture" or grantSeal and "seal" or "empty")
        current.widgets = StaticFindObject("/Script/UMG.Default__WidgetBlueprintLibrary")
        current.fullTick = controller.bShouldPerformFullTickWhenPaused
        controller.bShouldPerformFullTickWhenPaused = true
        current.widgets:SetInputMode_GameAndUIEx(controller, current.hud.widget, 0, false, true)
        current.menuInput = true
        local opened = current
        if LoopInGameThreadWithDelay and CancelDelayedAction then
            current.timer = LoopInGameThreadWithDelay(33, function()
                if current ~= opened or not controller:IsValid() then return end
                opened.hud:syncLanguage()
                local event = opened.hud:padEvent(controller, false)
                if event == "confirm" or event == "click" then
                    Editor.input(1)
                elseif event == "back" or event == "mouse_back" then
                    Editor.input(0)
                end
            end)
        end
        if grantSeal == true then
            local granted, result = Store.update(Roster.grantSeal)
            assert(granted, result)
            print("[Shakemeng] Seal granted to current save")
        end
    end)
    if not ok then Editor.close(); error(err) end
    return true
end

function Editor.input(number)
    if not current then return false end
    if current.closePending==nil and (number == 1 or number == 0) then
        Editor.close(true)
    end
    return true
end

function Editor.isOpen() return current ~= nil end
return Editor
