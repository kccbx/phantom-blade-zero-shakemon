local I18n=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[/\\])")).."i18n.lua")
local T=I18n.text
local Menu = {}
Menu.__index = Menu
local commandLeft,commandTop,commandWidth,commandHeight,commandStep=-484,-396,446,54,60

-- Lua patterns operate on bytes. Match punctuation as complete UTF-8 strings.
function Menu.moveName(name)
    local original = tostring(name or "?")
    local label = original:gsub("（", "("):gsub("）", ")"):gsub("%b()", ""):gsub("%(.*$", "")
    for _, prefix in ipairs({"特殊攻击", "特殊技", "技能", "攻击", "普攻"}) do
        if label:sub(1, #prefix) == prefix then
            label = label:sub(#prefix + 1)
            break
        end
    end
    local previous
    repeat
        previous = label
        label = label:gsub("^[%s/%-]+", ""):gsub("[%s/%-]+$", ""):gsub("^·", ""):gsub("·$", "")
    until previous == label
    if label:match("^%d+$") then return original,true end
    if label=="" then return original end
    return label
end

-- Keep numbered commands distinguishable in the player's command list.
-- The opponent's internal action number has no corresponding player-facing name.
function Menu.narratedMove(event)
    local name=event.moveName or (event.kind=="skill" and "技能" or "普通攻击")
    if event.side=="boss" then
        local _,numbered=Menu.moveName(name)
        if numbered then return nil end
    end
    return name
end

function Menu.attackCaption(actor,event,target,damage)
    local move=Menu.narratedMove(event)
    if damage and damage>0 then
        if not move then return T("%s发起了攻击，%s损失 %d 点生命。",actor,target,damage) end
        return T("%s使出了%s，%s损失 %d 点生命。",actor,move,target,damage)
    end
    if not move then return T("%s发起了攻击。",actor) end
    return T("%s使出了%s。",actor,move)
end

function Menu.captionReadMs(message)
    local ms=350
    for _,code in utf8.codes(message) do
        local cjk=code>=0x2E80 and code<=0x9FFF or code>=0xF900 and code<=0xFAFF
            or code>=0xFF01 and code<=0xFFEF or code>=0x20000 and code<=0x323AF
        ms=ms+(cjk and 90 or 40)
    end
    return math.min(5500,math.max(1600,ms))
end

local function findClass(name)
    local object = StaticFindObject(name)
    assert(object and object:IsValid(), "Missing UI class " .. name)
    return object
end

local chineseFontPath="/Game/PBZContent/UI/Fonts/ZH_ZiKuTangKuangShanKaiShuJF_Font.ZH_ZiKuTangKuangShanKaiShuJF_Font"

function Menu:syncLanguage()
    if not self.textFonts then return end
    local lang=I18n.language()
    if self.fontLanguage==lang then return end
    self.fontLanguage=lang
    if lang=="zh" and not self.chineseFont then self.chineseFont=LoadAsset(chineseFontPath) end
    local brush=lang=="zh" and self.chineseFont
    if brush and not brush:IsValid() then brush=nil end
    for _,entry in ipairs(self.textFonts) do
        local font=entry.widget.Font
        font.FontObject=brush or entry.original
        font.TypefaceFontName=FName(brush and "Default" or entry.face)
        entry.widget:SetFont(font)
    end
    for widget,source in pairs(self.panelLabels or {}) do
        widget:SetText(FText(T(source)))
    end
end

-- v24 battle UI, laid out like the classic monster-battle screen:
--   top right    enemy plate (name / HP / killing intent)
--   bottom left  party plate (name / HP / qi) + six party dots
--   bottom mid   message strip
--   bottom right command column
-- The 3D scene stays visible; only the original combatants are hidden.
function Menu.new(world, controller, rosterView, stagePanels)
    local self = setmetatable({ bars = {}, slots = {}, dots = {} }, Menu)
    local ok, failure = pcall(function()
        local library = findClass("/Script/UMG.Default__WidgetBlueprintLibrary")
        local host = LoadAsset("/Game/PBZContent/UI/Debug/W_DisplayQuestEntry.W_DisplayQuestEntry_C")
        print("[Shakemeng] HUD before host creation")
        self.widget = library:Create(world, host, controller)
        assert(self.widget and self.widget:IsValid(), "Could not create duel HUD")
        local tree = self.widget.WidgetTree
        local function make(class)
            return StaticConstructObject(findClass("/Script/UMG." .. class), tree)
        end
        local root = make("CanvasPanel")
        print("[Shakemeng] HUD before canvas assignment")
        tree.RootWidget = root
        self.textFonts={}
        self:syncLanguage()

        local function block(r, g, b, a)
            local image = make("Image")
            image:SetColorAndOpacity({ R = r, G = g, B = b, A = a })
            return image
        end

        local panel
        local function place(widget, ax, ay, dx, dy, width, height)
            local slot = root:AddChildToCanvas(widget)
            slot:SetAnchors({ Minimum = { X = ax, Y = ay }, Maximum = { X = ax, Y = ay } })
            slot:SetPosition({ X = dx, Y = dy })
            slot:SetSize({ X = width, Y = height })
            widget:SetVisibility(4)
            if panel then panel[#panel+1]=widget end
            return slot
        end

        local function frame(ax, ay, dx, dy, width, height)
            local background=place(block(0.098, 0.086, 0.071, 0.90), ax, ay, dx, dy, width, height)
            local top=place(block(0.471, 0.388, 0.278, 1.0), ax, ay, dx, dy, width, 2)
            local bottom=place(block(0.471, 0.388, 0.278, 1.0), ax, ay, dx, dy + height - 2, width, 2)
            return {background,top,bottom}
        end

        local function label(size, r, g, b)
            local text = make("TextBlock")
            local font = text.Font
            self.textFonts[#self.textFonts+1]={widget=text,original=font.FontObject,face=font.TypefaceFontName:ToString()}
            font.Size = size
            if self.fontLanguage=="zh" and self.chineseFont and self.chineseFont:IsValid() then
                font.FontObject=self.chineseFont
                font.TypefaceFontName=FName("Default")
            end
            text:SetFont(font)
            text:SetColorAndOpacity({ SpecifiedColor = { R = r or 0.933, G = g or 0.894, B = b or 0.827, A = 1 }, ColorUseRule = 0 })
            text:SetShadowOffset({ X = 2, Y = 2 })
            text:SetShadowColorAndOpacity({ R = 0, G = 0, B = 0, A = 1 })
            return text
        end

        local function placeFitted(text, ax, ay, dx, dy, width, height)
            local fit = make("ScaleBox")
            fit:SetStretch(2) -- ScaleToFit
            fit:SetStretchDirection(1) -- DownOnly
            local child = fit:AddChild(text)
            child:SetHorizontalAlignment(1)
            child:SetVerticalAlignment(2)
            return place(fit, ax, ay, dx, dy, width, height)
        end

        if rosterView == "notice" then
            self.notice = label(24)
            place(self.notice, .5, .75, -320, 0, 640, 50)
            self.notice:SetJustification(1)
            self.widget:SetVisibility(4)
            self.widget:AddToViewport(9900)
            return
        end
        if rosterView then
            self.panelLabels={}
            local function panelLabel(x, y, width, height, size, value)
                local text = label(size)
                placeFitted(text, 0.5, 0.5, x, y, width, height)
                self.panelLabels[text]=value
                text:SetText(FText(T(value)))
                return text
            end
            if rosterView == "capture" then
                frame(.5, .5, -340, -104, 680, 208)
                panelLabel(-300,-74,600,48,30,"杀可梦")
                panelLabel(-300,0,600,62,33,"我收服杀可梦了！")
                self.widget:SetVisibility(4)
                self.widget:AddToViewport(10000)
                return
            end
            if rosterView == "seal" then
                frame(0.5, 0.5, -465, -208, 930, 416)
                place(block(.27,.19,.16,1), .5,.5,-412,-97,176,117)
                place(block(.66,.09,.07,1), .5,.5,-419,-110,176,56)
                place(block(.82,.75,.61,1), .5,.5,-419,-54,176,51)
                place(block(.42,.23,.14,1), .5,.5,-346,-110,27,107)
                panelLabel(-205,-151,630,65,35,"获得杀气印")
                panelLabel(-205,-58,640,55,24,"处决未收服的普通怪或精英，可用杀气印收服。")
                panelLabel(-205,-8,640,55,24,"每个变体单独收服，重复处决使用原版动作。")
                place(block(.34,.14,.10,1),.5,.5,-206,92,538,66)
                panelLabel(-185,104,118,48,22,"1 / A / ×")
                panelLabel(-64,101,382,52,26,"目标：成为杀可梦大师！")
                self.widget:SetVisibility(4)
                self.widget:AddToViewport(10000)
                return
            end
            frame(0.5, 0.5, -400, -125, 800, 250)
            panelLabel(-355,-85,710,60,32,"尚无出战杀可梦")
            panelLabel(-355,-12,710,54,23,"收服伙伴后，在「角色 → 装备 → 杀可梦」选择出战。")
            panelLabel(-355,60,360,48,23,"1 / A / ×　返回")
            self.widget:SetVisibility(4)
            self.widget:AddToViewport(10000)
            return
        end

        -- ---- enemy plate, top right ----
        print("[Shakemeng] HUD before status panels")
        if stagePanels then
            self.stagePanels={enemy={},party={}}
            panel=self.stagePanels.enemy
        end
        frame(1, 0, -456, 34, 420, 152)
        self.opponent = label(26)
        placeFitted(self.opponent, 1, 0, -436, 48, 380, 40)
        self.opponentValues = label(18, 0.816, 0.733, 0.600)
        placeFitted(self.opponentValues, 1, 0, -436, 90, 380, 28)
        place(block(0.180, 0.157, 0.133, 1.0), 1, 0, -436, 124, 380, 12)
        self.bars.bossHp = { width = 380, height = 12 }
        self.bars.bossHp.fill = block(0.780, 0.404, 0.325, 1.0)
        self.bars.bossHp.slot = place(self.bars.bossHp.fill, 1, 0, -436, 124, 380, 12)
        place(block(0.180, 0.157, 0.133, 1.0), 1, 0, -436, 146, 380, 8)
        self.bars.bossQi = { width = 380, height = 8 }
        self.bars.bossQi.fill = block(0.867, 0.702, 0.451, 1.0)
        self.bars.bossQi.slot = place(self.bars.bossQi.fill, 1, 0, -436, 146, 380, 8)
        self.opponentCondition = label(17, 0.950, 0.627, 0.365)
        placeFitted(self.opponentCondition, 1, 0, -436, 156, 380, 28)
        self.enemySupport = label(19)
        placeFitted(self.enemySupport, 1, 0, -436, 188, 380, 30)

        -- ---- party plate, bottom left ----
        panel=self.stagePanels and self.stagePanels.party
        self.playerSupport = label(19)
        placeFitted(self.playerSupport, 0, 1, 64, -332, 440, 30)
        frame(0, 1, 44, -300, 480, 180)
        self.player = label(26)
        placeFitted(self.player, 0, 1, 64, -286, 440, 40)
        self.playerValues = label(18, 0.816, 0.733, 0.600)
        placeFitted(self.playerValues, 0, 1, 64, -244, 440, 28)
        place(block(0.180, 0.157, 0.133, 1.0), 0, 1, 64, -208, 440, 12)
        self.bars.playerHp = { width = 440, height = 12 }
        self.bars.playerHp.fill = block(0.780, 0.404, 0.325, 1.0)
        self.bars.playerHp.slot = place(self.bars.playerHp.fill, 0, 1, 64, -208, 440, 12)
        place(block(0.180, 0.157, 0.133, 1.0), 0, 1, 64, -186, 440, 8)
        self.bars.playerQi = { width = 440, height = 8 }
        self.bars.playerQi.fill = block(0.867, 0.702, 0.451, 1.0)
        self.bars.playerQi.slot = place(self.bars.playerQi.fill, 0, 1, 64, -186, 440, 8)

        -- ---- six party dots, under the party plate ----
        for i = 1, 6 do
            local dot = label(30)
            place(dot, 0, 1, 60 + (i - 1) * 34, -160, 30, 34)
            self.dots[i] = dot
        end
        self.condition = label(20, 0.950, 0.627, 0.365)
        placeFitted(self.condition, 0, 1, 282, -157, 225, 34)

        -- ---- message strip, bottom centre ----
        panel=nil
        self.messageSlots=frame(0.5, 1, -350, -92, 700, 62)
        self.message = label(24)
        self.messageSlots[4]=placeFitted(self.message, 0.5, 1, -330, -82, 660, 44)

        -- ---- command column, bottom right ----
        print("[Shakemeng] HUD before command rows")
        self.commandFrame={}
        panel=self.commandFrame
        frame(1, 1, -496, -404, 470, 372)
        panel=nil -- render() controls each command row and its input binding.
        for i = 1, 6 do
            local box = block(0.145, 0.129, 0.110, 0.85)
            place(box, 1, 1, commandLeft, commandTop + (i - 1) * commandStep, commandWidth, commandHeight)
            local text = label(24)
            placeFitted(text, 1, 1, -464, -386 + (i - 1) * 60, 406, 46)
            self.slots[i] = { box = box, text = text }
        end

        self.widget:SetVisibility(4)
        print("[Shakemeng] HUD before viewport attach")
        self.widget:AddToViewport(10000)
    end)
    if not ok then
        self:destroy()
        error(failure)
    end
    return self
end

function Menu:trainerNotice(keyboardAvailable)
    local label=keyboardAvailable and "H / 长按 L3  挑战这位训练家" or "长按 L3  挑战这位训练家"
    if self.noticeLabel==label and self.fontLanguage==I18n.language() then return end
    Menu.syncLanguage(self)
    self.notice:SetText(FText(T(label)))
    self.noticeLabel=label
end

function Menu:trainerStage(stage)
    local visible={
        enemy=stage=="opponent" or stage=="lead" or stage=="sendOut" or stage=="battle",
        party=stage=="sendOut" or stage=="battle",
    }
    for name,widgets in pairs(self.stagePanels) do
        for _,widget in ipairs(widgets) do widget:SetVisibility(visible[name] and 4 or 1) end
    end
    self.stageBlocksCommands=stage~="lead" and stage~="battle"
    if self.stageBlocksCommands then self:hideCommands() end
end

local function clampRatio(value, max)
    if not max or max <= 0 then return 0 end
    local ratio = value / max
    if ratio ~= ratio then return 0 end
    return math.max(0, math.min(1, ratio))
end

local function setBar(bar, ratio)
    if not bar or not bar.slot then return end
    local width = ratio > 0 and math.max(2, bar.width * ratio) or 0
    pcall(function() bar.slot:SetSize({ X = width, Y = bar.height }) end)
end

local function splitLines(text)
    local lines = {}
    for line in tostring(text or ""):gmatch("[^\n]+") do
        lines[#lines + 1] = line
    end
    return lines
end

local function electricLabel(status)
    if not status then return "" end
    if status.active then return T("麻痹中") end
    local text=T(status.resistant and "麻痹抗性" or "麻痹积累")
    return status.percent>0 and ("%s %d%%"):format(text,status.percent) or text
end

local function showOpponentHealth(self,boss,hp,qi)
    self.lastBossHp,self.shownBossQi=hp,qi
    self.opponentValues:SetText(FText(T("HP %d / %d    杀气 %.12g / %d",
        hp,boss.monster.maxHp,qi,boss.monster.maxKillingIntent)))
    setBar(self.bars.bossHp,clampRatio(hp,boss.monster.maxHp))
end

local function conditionLabel(electric,frost,thunder,poison)
    local condition=electricLabel(electric)
    if thunder then
        local label=T("引雷积累 %d%%",thunder)
        condition=condition=="" and label or condition.." · "..label
    end
    if (poison or 0)>0 then
        local label=T("中毒 %d 阶",poison)
        condition=condition=="" and label or condition.." · "..label
    end
    if not frost then return condition end
    local label=T(frost.label)
    if frost.percent then label=("%s %d%%"):format(label,frost.percent) end
    return condition=="" and label or condition.." · "..label
end

function Menu:showFlowerTime(side,seconds,base)
    self.baseConditions=self.baseConditions or {}
    self.shownConditions=self.shownConditions or {}
    if base~=nil then self.baseConditions[side]=base end
    local status=self.baseConditions[side] or ""
    if seconds then
        local label=T("花阵爆发 · %d 秒",seconds)
        status=status=="" and label or status.." · "..label
    end
    if self.shownConditions[side]~=status then
        local widget=side=="boss" and self.opponentCondition or self.condition
        widget:SetText(FText(status))
        self.shownConditions[side]=status
    end
end

local function showOpponentCondition(self,battle,opposing,frost,thunder,poison,flower)
    if battle.bossFrostStatus then
        local label,percent=battle.bossFrostStatus()
        frost=label and {label=label,percent=percent}
    end
    if battle.bossThunderPercent then thunder=battle.bossThunderPercent() end
    if battle.bossPoisonPhase then poison=battle.bossPoisonPhase() end
    Menu.showFlowerTime(self,"boss",flower,conditionLabel(opposing,frost,thunder,poison))
end

-- The original clock advances between commands. A thaw or a native health
-- tick can occur without an assist hit or any other event that redraws the HUD.
function Menu:syncNativeAction(battle,now)
    if not battle.nativeHealth or now<(self.nextNativeVitals or 0) then return end
    self.nextNativeVitals=now+.2
    local boss=battle.boss
    local hp=boss.hp
    if hp~=self.lastBossHp then showOpponentHealth(self,boss,hp,self.shownBossQi or boss.killingIntent) end
    showOpponentCondition(self,battle,battle:electrifiedStatus(boss),nil,nil,nil,battle:flowerSeconds("boss"))
end

local normalRow = { R=.145, G=.129, B=.110, A=.85 }
local focusedRow = { R=.36, G=.26, B=.16, A=.97 }

local function focusRow(self, row)
    self.focusRow = row
    for i, slot in ipairs(self.slots) do
        local marked = i == row
        if slot.marked ~= marked then
            slot.box:SetColorAndOpacity(marked and focusedRow or normalRow)
            slot.marked = marked
        end
    end
end

-- Keep the last displayed vitals until the first animation event supplies its snapshot.
function Menu:hideCommands()
    if self.commandCount==0 then return end
    for _,widget in ipairs(self.commandFrame) do widget:SetVisibility(1) end
    for _,slot in ipairs(self.slots) do
        slot.command=nil
        slot.box:SetVisibility(1)
        slot.text:SetVisibility(1)
    end
    self.commandPage=nil
    self.commandCount=0
    focusRow(self,nil)
end

local padKeys
local function readPad(controller, previous)
    if not padKeys then
        padKeys = {}
        for i, name in ipairs({"FaceButton_Right", "FaceButton_Bottom", "DPad_Up", "DPad_Down", "LeftY"}) do
            padKeys[i] = {KeyName=FName("Gamepad_" .. name)}
        end
        padKeys[6] = {KeyName=FName("LeftMouseButton")}
        padKeys[7] = {KeyName=FName("RightMouseButton")}
    end
    local mask = 0
    local nativeMask = 0
    local back
    if Menu.steamBack then back = Menu.steamBack(false, true) end
    if back == nil then back = controller:IsInputKeyDown(padKeys[1]) else nativeMask = 1 end
    if back then mask = 1 end
    local confirm
    if Menu.steamConfirm then confirm=Menu.steamConfirm(false,true) end
    if confirm==nil then confirm=controller:IsInputKeyDown(padKeys[2]) else nativeMask = nativeMask | 2 end
    if confirm then mask=mask | 2 end
    for i=3,4 do
        if controller:IsInputKeyDown(padKeys[i]) then mask = mask | (1 << (i-1)) end
    end
    local y = controller:GetInputAnalogKeyState(padKeys[5])
    if y > ((previous & 4 ~= 0) and .32 or .58) then mask = mask | 4 end
    if y < ((previous & 8 ~= 0) and -.32 or -.58) then mask = mask | 8 end
    local mouse
    if Menu.mouseDown then
        mouse=Menu.mouseDown(false,true)
        if mouse~=nil then nativeMask=nativeMask | 16 end
    else mouse=controller:IsInputKeyDown(padKeys[6]) end
    if mouse then mask = mask | 16 end
    local cancel
    if Menu.mouseBack then
        cancel=Menu.mouseBack(false,true)
        if cancel~=nil then nativeMask=nativeMask | 32 end
    else cancel=controller:IsInputKeyDown(padKeys[7]) end
    if cancel then mask = mask | 32 end
    return mask, nativeMask
end

-- Sample while covered or animating too. A button held through either
-- transition must be released before it can act on the next command page.
function Menu:padEvent(controller, blocked, now)
    now = now or os.clock()
    if self.padRetryAt and now < self.padRetryAt then return end
    local previous = self.padMask
    local ok, mask, nativeMask = pcall(readPad, controller, previous or 0)
    if not ok then
        if not self.padRetryAt then
            print("[Shakemeng] Controller input unavailable: " .. tostring(mask))
        end
        self.padRetryAt = now + 1
        self.padMask = nil
        return
    end
    self.padRetryAt = nil
    -- Ignore held buttons when Steam input changes or the window regains focus.
    -- Other buttons, including navigation, retain their own edges.
    local changedSource = nativeMask ~ (self.padNativeMask or nativeMask)
    self.padNativeMask = nativeMask
    self.padMask = mask
    if blocked then
        self.padWasBlocked = true
        return
    end
    if previous == nil or self.padWasBlocked then
        -- The closing frame belongs to the old menu. Keep its mask as the
        -- baseline so a held stick does not block a fresh face-button press.
        self.padWasBlocked = nil
        return
    end
    local pressed = mask & ~previous & ~changedSource
    if pressed & 1 ~= 0 then return "back" end
    if pressed & 32 ~= 0 then return "mouse_back" end
    if pressed & 2 ~= 0 then return "confirm" end
    if pressed & 16 ~= 0 then return "click" end
    if mask & 12 == 12 then return end
    if pressed & 4 ~= 0 then return "up" end
    if pressed & 8 ~= 0 then return "down" end
end

function Menu:padCommand(event)
    if not self.focusRow then return end
    if event == "back" then return 0 end
    if event == "confirm" then return self.slots[self.focusRow].command end
    local step = event == "down" and 1 or -1
    focusRow(self, (self.focusRow-1+step) % self.commandCount + 1)
end

function Menu:mouseCommand(controller,world)
    if (self.commandCount or 0)==0 then return end
    if not controller.bShowMouseCursor then
        controller.bShowMouseCursor=true
        self.mouseController=controller
    end
    self.layoutLibrary=self.layoutLibrary or findClass("/Script/UMG.Default__WidgetLayoutLibrary")
    local layout=self.layoutLibrary
    local pos=layout:GetMousePositionOnViewport(world)
    local size=layout:GetViewportSize(world)
    local scale=layout:GetViewportScale(world)
    if scale<=0 then return end
    local x=pos.X-size.X/scale-commandLeft
    local y=pos.Y-size.Y/scale-commandTop
    local row=math.floor(y/commandStep)+1
    if x>=0 and x<=commandWidth and y>=0 and y%commandStep<=commandHeight and row<=self.commandCount then
        return self.slots[row].command
    end
end

function Menu:releaseMouse()
    if self.mouseController and self.mouseController:IsValid() and not self.settingsOpen then
        self.mouseController.bShowMouseCursor=false
    end
    self.mouseController=nil
end

-- Native captions are top-aligned in a bottom-anchored size box. Its desired
-- height includes the speaker, wrapped lines, and the game's text-size setting.
local function subtitleLift(self, caption)
    local box=caption.ContentOverlay:GetParent()
    while box and box:IsValid() do
        if box:GetClass():GetFName():ToString()=="SizeBox" then
            local height=box:GetDesiredSize().Y
            if height>0 then
                local bottom=self.messagePositions[1].Y+self.messageSlots[1]:GetSize().Y
                return math.max(0,math.ceil(box.Slot.Padding.Bottom+height+bottom+16))
            end
            return
        end
        box=box:GetParent()
    end
end

function Menu:reserveSubtitleSpace(active, caption, now, others)
    if not self.messageSlots then return end
    if self.subtitleSpace==active then
        if not active or not now or now<(self.nextSubtitleLayout or 0) then return end
    end
    if not self.messagePositions then
        self.messagePositions={}
        for index,slot in ipairs(self.messageSlots) do
            local base=slot:GetPosition()
            self.messagePositions[index]={X=base.X,Y=base.Y}
        end
    end
    local lift=0
    if active then
        local ok,measured=pcall(subtitleLift,self,caption)
        lift=ok and measured or 225
        if others then
            for _,widget in ipairs(others) do
                ok,measured=pcall(subtitleLift,self,widget)
                lift=math.max(lift,ok and measured or 225)
            end
        end
    end
    self.subtitleSpace=active
    self.nextSubtitleLayout=(now or 0)+.2
    if lift==(self.subtitleLift or 0) then return end
    self.subtitleLift=lift
    for index,slot in ipairs(self.messageSlots) do
        local position=self.messagePositions[index]
        slot:SetPosition({X=position.X,Y=position.Y-lift})
    end
end

function Menu:announce(message)
    self.message:SetText(FText(T(message)))
end

function Menu:render(battle, message, options, snapshot, page, focusCommand)
    Menu.syncLanguage(self)
    local boss, player = battle.boss, battle.player
    -- During the action animation the live battle is already at end-of-round
    -- values; the event snapshot keeps the readout in step with what is playing.
    local bossHp
    if self.playingRound then
        bossHp = snapshot and snapshot.bossHp or self.lastBossHp
    elseif not battle.nativeHealth and snapshot then
        bossHp = snapshot.bossHp
    end
    bossHp = bossHp or boss.hp
    local bossQi = snapshot and snapshot.bossQi or boss.killingIntent
    local playerHp = snapshot and snapshot.playerHp or player.hp
    local playerQi = snapshot and snapshot.playerQi or player.killingIntent
    self.opponent:SetText(FText(T(boss.monster.name)))
    if self.playerSupport then
        local joined=battle.supportNames
        self.playerSupport:SetText(FText(joined and #joined.player>0 and T("我方助战　")..I18n.list(joined.player,true) or ""))
        self.enemySupport:SetText(FText(joined and #joined.boss>0 and T("敌方同场　")..I18n.list(joined.boss,true) or ""))
    end
    showOpponentHealth(self,boss,bossHp,bossQi)
    self.player:SetText(FText(T(player.monster.name)))
    local burnTicks = snapshot and snapshot.playerBurnTicks or (player.hp > 0 and player.burn and player.burn.remaining) or 0
    local own,opposing,ownFrost,opposingFrost,ownThunder,opposingThunder
    local ownFlower,opposingFlower
    local ownPoison,opposingPoison
    if snapshot then
        ownFlower,opposingFlower=snapshot.playerFlower,snapshot.bossFlower
        ownPoison,opposingPoison=snapshot.playerPoison,snapshot.bossPoison
        own,opposing=snapshot.playerElectrified,snapshot.bossElectrified
        ownFrost,opposingFrost=snapshot.playerFrost,snapshot.bossFrost
        ownThunder,opposingThunder=snapshot.playerThunder,snapshot.bossThunder
    else
        ownFlower,opposingFlower=battle:flowerSeconds("player"),battle:flowerSeconds("boss")
        ownPoison,opposingPoison=battle:poisonPhase(player),battle:poisonPhase(boss)
        own,opposing=battle:electrifiedStatus(player),battle:electrifiedStatus(boss)
        ownFrost,opposingFrost=battle:frostStatus(player),battle:frostStatus(boss)
        ownThunder,opposingThunder=battle:thunderPercent(player),battle:thunderPercent(boss)
    end
    showOpponentCondition(self,battle,opposing,opposingFrost,opposingThunder,opposingPoison,opposingFlower)
    local status=conditionLabel(own,ownFrost,ownThunder,ownPoison)
    if burnTicks>0 then
        status=status~="" and T("自燃×%d　%s",burnTicks,status) or T("自燃 · 剩余 %d 次",burnTicks)
    end
    Menu.showFlowerTime(self,"player",ownFlower,status)
    self.playerValues:SetText(FText(T("HP %d / %d    杀气 %.12g / %d",
        playerHp, player.monster.maxHp, playerQi, player.monster.maxKillingIntent)))
    if message~=nil then Menu.announce(self,message) end
    setBar(self.bars.bossQi, clampRatio(bossQi, boss.monster.maxKillingIntent))
    setBar(self.bars.playerHp, clampRatio(playerHp, player.monster.maxHp))
    setBar(self.bars.playerQi, clampRatio(playerQi, player.monster.maxKillingIntent))

    -- Party dots: bright = on field, dim = alive, grey = down, hollow = empty slot.
    for i = 1, 6 do
        local dot = self.dots[i]
        local index = battle.indexByPosition[i]
        local member = battle.team[index]
        if not member then
            dot:SetText(FText("○"))
            dot:SetColorAndOpacity({ SpecifiedColor = { R = 0.325, G = 0.302, B = 0.278, A = 1 }, ColorUseRule = 0 })
        elseif (index == battle.playerSlot and playerHp or member.hp) <= 0 then
            dot:SetText(FText("✕"))
            dot:SetColorAndOpacity({ SpecifiedColor = { R = 0.420, G = 0.392, B = 0.365, A = 1 }, ColorUseRule = 0 })
        elseif index == battle.playerSlot then
            dot:SetText(FText("●"))
            dot:SetColorAndOpacity({ SpecifiedColor = { R = 0.902, G = 0.353, B = 0.290, A = 1 }, ColorUseRule = 0 })
        else
            dot:SetText(FText("●"))
            dot:SetColorAndOpacity({ SpecifiedColor = { R = 0.545, G = 0.271, B = 0.235, A = 1 }, ColorUseRule = 0 })
        end
    end

    -- Command slots: up to six rows, empty rows collapse.
    local lines = splitLines(T(options))
    if self.stageBlocksCommands or not (lines[1] and lines[1]:match("^%s*%d+")) then
        Menu.hideCommands(self)
        return
    end
    if (self.commandCount or 0)==0 then
        for _,widget in ipairs(self.commandFrame) do widget:SetVisibility(4) end
    end
    self.commandCount = 0
    local restoredRow
    for i = 1, 6 do
        local slot = self.slots[i]
        slot.command = lines[i] and tonumber(lines[i]:match("^%s*(%d+)"))
        if slot.command ~= nil then
            self.commandCount = i
            if slot.command==focusCommand then restoredRow=i end
        end
        if lines[i] then
            slot.box:SetVisibility(4)
            slot.text:SetVisibility(4)
            slot.text:SetText(FText(lines[i]))
        else
            slot.box:SetVisibility(1)
            slot.text:SetVisibility(1)
        end
    end
    local row
    if self.commandCount > 0 then
        row = self.commandPage == page and math.min(self.focusRow or 1, self.commandCount) or 1
    end
    self.commandPage = page
    focusRow(self, restoredRow or row)
end

-- The character, inventory and other pause tabs share W_Systembase. Settings
-- can also open separately. Closing either native screen can resume the world.
function Menu:syncSettings(session, now, force)
    local cursor = session.scene.pc.bShowMouseCursor
    if not force and cursor == self.lastCursor and now < (self.nextSettingsCheck or 0) then
        return self.settingsOpen
    end
    self.lastCursor = cursor
    self.nextSettingsCheck = now + (cursor and .12 or .35)
    if not self.playingRound and session.battle and session.battle.nativeHealth then
        local boss=session.battle.boss
        local hp=boss.hp
        if hp~=self.lastBossHp then showOpponentHealth(self,boss,hp,self.shownBossQi or boss.killingIntent) end
    end
    local function active(widget)
        if not widget or not widget:IsValid() or not widget:IsActivated() or not widget:IsVisible() then return false end
        local world = widget:GetWorld()
        return world and world:IsValid() and world:GetAddress() == session.worldId
    end
    if not active(self.settingsScreen) then
        self.settingsScreen = nil
        for _, class in ipairs({"W_Systembase_C", "W_SettingActivateableWidget_C"}) do
            for _, screen in ipairs(FindAllOf(class) or {}) do
                if active(screen) then self.settingsScreen = screen; break end
            end
            if self.settingsScreen then break end
        end
    end
    local open = self.settingsScreen ~= nil
    if open ~= (self.settingsOpen == true) then
        self.widget:SetVisibility(open and 1 or 4)
        print("[Shakemeng] Native menu "..(open and "covers duel" or "closed; duel controls restored"))
    end
    self.settingsOpen = open
    if not open and not session.gameplay:IsGamePaused(session.world) then
        session.gameplay:SetGamePaused(session.world, true)
    end
    return open
end

function Menu:destroy()
    self:releaseMouse()
    if self.widget and self.widget:IsValid() then self.widget:RemoveFromParent() end
    self.widget = nil
end

return Menu
