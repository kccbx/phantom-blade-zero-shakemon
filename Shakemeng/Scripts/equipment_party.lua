local I18n=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[/\\])")).."i18n.lua")
local T=I18n.text
local Roster, Store, catalogue, helpers, readSteamConfirm = ...
local Equipment = {}
local state
local chineseFontPath="/Game/PBZContent/UI/Fonts/ZH_ZiKuTangKuangShanKaiShuJF_Font.ZH_ZiKuTangKuangShanKaiShuJF_Font"
local function valid(o) return o and o:IsValid() end
local function make(s, kind)
    return StaticConstructObject(StaticFindObject("/Script/UMG."..kind), s.page.WidgetTree)
end
local function text(s, label, size)
    local t = make(s, "TextBlock")
    local font = t.Font
    s.textFonts[#s.textFonts+1]={widget=t,original=font.FontObject}
    font.Size = size
    if s.font then font.FontObject = s.font end
    t:SetFont(font)
    t:SetText(FText(T(label)))
    if label~="" then s.staticLabels[t]=label end
    t:SetVisibility(4)
    return t
end

local function displayName(s, id)
    return T(Roster.displayName(id,s.save.monsters[id],Roster.definition(s.save,id,catalogue)))
end

function Equipment.icon(entry, def)
    local icons = def.codexIcons or {}
    local class = Roster.codexClass(def,entry.class,entry.name)
    if class and icons[class] then return icons[class] end
    local preferred
    for _, class in ipairs(def.actors or {}) do
        if icons[class] then
            preferred = preferred or icons[class]
            for path, name in pairs(def.remnantClasses or {}) do
                if name == entry.name and path:match("([^.]+)$") == class then return icons[class] end
            end
        end
    end
    if preferred then return preferred end
    local first
    for class in pairs(icons) do if not first or class < first then first = class end end
    return first and icons[first]
end

local function makeTile(s, parent, row, column, withName, action)
    local stack = make(s, "VerticalBox")
    local tileBox=make(s,"SizeBox")
    tileBox:SetWidthOverride(withName and 185 or 95)
    tileBox:AddChild(stack)
    local cell = parent:AddChildToUniformGrid(tileBox, row, column)
    cell:SetHorizontalAlignment(1)
    local box = make(s, "SizeBox")
    box:SetWidthOverride(95)
    box:SetHeightOverride(95)
    stack:AddChildToVerticalBox(box):SetHorizontalAlignment(2)
    local overlay = make(s, "Overlay")
    box:AddChild(overlay)
    local button = s.library:Create(s.page:GetWorld(), s.buttonClass, helpers.GetPlayerController())
    local face = overlay:AddChildToOverlay(button)
    button:SetIsFocusable(true)
    button:SetIsInteractableWhenSelected(true)
    face:SetHorizontalAlignment(0); face:SetVerticalAlignment(0)
    button:SetIsEnabled(true)
    button.LockImage:SetVisibility(1)
    button.EquipImage:SetVisibility(1)
    button.IconImage:SetVisibility(1)
    button.Image_23:SetVisibility(1)
    button.ShadowImage:SetVisibility(1)
    local picture = make(s,"Image")
    local imageSlot = overlay:AddChildToOverlay(picture)
    imageSlot:SetHorizontalAlignment(0); imageSlot:SetVerticalAlignment(0)
    picture:SetVisibility(1)
    local label = text(s, "", 19)
    label:SetJustification(1)
    label:SetAutoWrapText(true)
    stack:AddChildToVerticalBox(label)
    s.actions[button:GetAddress()] = action
    table.insert(s.buttons,button)
    return {stack=tileBox, button=button, picture=picture, label=label}
end

local function showTile(s, tile, id, title)
    local path = id and Equipment.icon(s.save.monsters[id],Roster.definition(s.save,id,catalogue))
    if path then
        -- Off-page textures can be collected once their image brushes change.
        -- Resolve by path when drawing a page so it receives a live resource.
        local texture = LoadAsset(path)
        if valid(texture) then tile.picture:SetBrushFromTexture(texture,false) else path=nil end
    end
    if not id then tile.picture:SetBrush(tile.button.NullImage.Brush) end
    tile.picture:SetVisibility((path or not id) and 4 or 1)
    tile.button.NullImage:SetVisibility(1)
    tile.label:SetText(FText(title or (id and not path and displayName(s,id)) or ""))
    tile.label:SetVisibility((title or (id and not path)) and 4 or 1)
end

local function actionButton(s, row, label, fn)
    local box = make(s,"SizeBox")
    box:SetWidthOverride(108)
    box:SetHeightOverride(53)
    row:AddChildToHorizontalBox(box):SetPadding({Left=3,Right=3})
    local overlay = make(s,"Overlay")
    box:AddChild(overlay)
    local b = s.library:Create(s.page:GetWorld(),s.buttonClass,helpers.GetPlayerController())
    local face = overlay:AddChildToOverlay(b)
    b:SetIsFocusable(true)
    b:SetIsInteractableWhenSelected(true)
    face:SetHorizontalAlignment(0); face:SetVerticalAlignment(0)
    for _, field in ipairs({"IconImage","EquipImage","NullImage","LockImage","Image_23","ShadowImage"}) do b[field]:SetVisibility(1) end
    local t=text(s,label,21)
    local slot=overlay:AddChildToOverlay(t)
    slot:SetHorizontalAlignment(2); slot:SetVerticalAlignment(2)
    s.actions[b:GetAddress()]=fn
    table.insert(s.buttons,b)
    return box,b
end

local function focused(s,button)
    return s.ui:WidgetIsInFocusPath(button) or button:HasAnyUserFocus() or button:HasFocusedDescendants()
end

local function focusButton(button)
    local controller=helpers.GetPlayerController()
    if valid(controller) then
        button:SetIsFocusable(true)
        button:SetUserFocus(controller)
        button:PBZSetSelected(true)
    end
end

local function preview(s,id,emptyLabel)
    if s.previewId==id and s.emptyLabel==emptyLabel then return end
    s.previewId,s.emptyLabel=id,emptyLabel
    local path=id and Equipment.icon(s.save.monsters[id],Roster.definition(s.save,id,catalogue))
    local texture=path and LoadAsset(path)
    s.portrait:SetVisibility(valid(texture) and 4 or 1)
    if valid(texture) then s.portrait:SetBrushFromTexture(texture,false) end
    s.partnerName:SetText(FText(id and displayName(s,id) or emptyLabel or ""))
end

local function showDetail(s,visible)
    if s.partnerDetail==visible then return end
    if visible then
        for _,field in ipairs({"RenderIcon","W_UnifiedTextDescription","W_UnifiedTextDescription_Weapon"}) do
            local w=s.page[field]
            if valid(w) then
                s.originalDetail[#s.originalDetail+1]={widget=w,opacity=w:GetRenderOpacity()}
                w:SetRenderOpacity(0)
            end
        end
    else
        for _,entry in ipairs(s.originalDetail) do
            if valid(entry.widget) then entry.widget:SetRenderOpacity(entry.opacity) end
        end
        s.originalDetail={}
    end
    s.detail:SetVisibility(visible and 4 or 1)
    s.partnerDetail=visible
end

local function hideDetail(s)
    showDetail(s,false)
    s.slotFocus,s.slotHover,s.displaySlot=nil,nil,nil
end

local function previewSlot(s,target)
    local focus=target and s.slotByAddress[target:GetAddress()]
    local hover
    for i,tile in ipairs(s.slots) do
        if tile.button:IsHovered() then hover=i end
    end
    if focus and focus~=s.slotFocus then
        print(("[Shakemeng] Equipment party highlighted slot=%d"):format(focus))
    end
    if focus~=s.slotFocus then s.displaySlot=focus
    elseif hover~=s.slotHover then s.displaySlot=hover or focus end
    s.slotFocus,s.slotHover=focus,hover
    showDetail(s,s.displaySlot~=nil)
    if s.displaySlot then
        local id=s.slots[s.displaySlot].id
        preview(s,id,not id and T("出战格 %d　空位",s.displaySlot) or nil)
    end
end

local function draw(s, previewId)
    -- Reused buttons can name a different partner after a redraw.
    s.drawRevision=(s.drawRevision or 0)+1
    s.padTarget=nil
    if not s.save or s.revision ~= Store.revision then
        local save,reason=Store.load()
        s.save,s.revision=save,Store.revision
        if not save then
            if s.readError~=reason then print("[Shakemeng] Equipment roster read: "..tostring(reason)) end
            s.readError=reason
            s.readFailures=(s.readFailures or 0)+1
            s.retryAt=os.clock()+math.min(4,0.5*s.readFailures)
        else
            print(("[Shakemeng] Equipment roster ready after %d retries"):format(s.readFailures or 0))
            s.readError,s.readFailures,s.retryAt=nil,nil,nil
        end
    end
    if not s.save then s.heading:SetText(FText(T(s.readFailures<3 and "杀可梦　正在读取" or "杀可梦　暂未读到队伍，正在重试"))); return end
    local slots = Roster.equipmentSlots(s.save,catalogue)
    if not s.position then
        s.heading:SetText(FText(T("杀可梦")))
        for i,tile in ipairs(s.slots) do
            tile.id=slots[i]
            showTile(s,tile,tile.id)
        end
        return
    end
    local ids = Roster.available(s.save,catalogue)
    local pages = math.max(1,math.ceil(#ids/9))
    s.number=math.max(1,math.min(s.number,pages))
    s.title:SetText(FText(T("出战格 %d　选择杀可梦",s.position)))
    s.feedback:SetText(FText(T(s.message or (#ids==0 and "尚未收服杀可梦" or ""))))
    for i,tile in ipairs(s.choices) do
        local id=ids[(s.number-1)*9+i]
        tile.id=id
        tile.stack:SetVisibility(id and 0 or 1)
        if id then showTile(s,tile,id,displayName(s,id)) end
    end
    s.remove:SetVisibility(slots[s.position] and #Roster.party(s.save,catalogue)>1 and 0 or 1)
    s.previous:SetVisibility(s.number>1 and 0 or 1)
    s.next:SetVisibility(s.number<pages and 0 or 1)
    preview(s,previewId or ids[(s.number-1)*9+1])
end

local function closePicker(s, restoreFocus)
    if not s.position then return end
    local slot=s.slots[s.position]
    s.position, s.message, s.nativeBack,s.pickerFocus=nil,nil,nil,nil
    s.picker:SetVisibility(1)
    hideDetail(s)
    if s.page.WidgetSwitcher_53:GetActiveWidgetIndex()==1 then s.page.WidgetSwitcher_53:SetActiveWidgetIndex(0) end
    for _,entry in ipairs(s.hidden) do
        if valid(entry.widget) then entry.widget:SetVisibility(entry.visibility) end
    end
    s.hidden={}
    draw(s)
    if restoreFocus~=false then focusButton(slot.button) end
    s.lastHover,s.lastFocus=nil,nil
end

local function activePage(w)
    if not valid(w) then return false end
    local parent=w:GetParent()
    if not valid(parent) then return false end
    if not parent:IsA(StaticFindObject("/Script/UMG.WidgetSwitcher")) then return true end
    local active=parent:GetActiveWidget()
    return valid(active) and active:GetAddress()==w:GetAddress()
end

local function activeEquipment(page)
    if not valid(page) or not valid(page:GetWorld()) then return false,false end
    local paused=StaticFindObject("/Script/Engine.Default__GameplayStatics"):IsGamePaused(page:GetWorld())
    if not paused or not activePage(page) then return false,paused end
    local tab=page:GetOuter():GetOuter()
    return not valid(tab) or activePage(tab),paused
end

local function openPicker(s, position)
    if s.position or not s.save then return end
    s.position, s.number, s.message=position,1,nil
    local equipped=Roster.equipmentSlots(s.save,catalogue)[position]
    local initial=1
    for index,id in ipairs(Roster.available(s.save,catalogue)) do
        if id==equipped then
            s.number=(index-1)//9+1
            initial=(index-1)%9+1
            break
        end
    end
    -- Both the native Back action and its keyboard/gamepad bindings already
    -- pop from switcher index 1 to 0. Show our picker on that actual page.
    for i=0,s.second:GetChildrenCount()-1 do
        local child=s.second:GetChildAt(i)
        if child:GetAddress()~=s.picker:GetAddress() then
            s.hidden[#s.hidden+1]={widget=child,visibility=child:GetVisibility()}
            child:SetVisibility(1)
        end
    end
    -- Native confirm also consults the last visited equipment list at this depth.
    local inventory=s.page.W_SystemPanel_V1
    if valid(inventory) and valid(inventory.ButtonGroup) and valid(inventory.ButtonGroup:GetSelectedButtonBase()) then
        inventory.ButtonGroup:DeselectAll()
    end
    s.page.WidgetSwitcher_53:SetActiveWidgetIndex(1)
    s.picker:SetVisibility(0)
    showDetail(s,true)
    draw(s)
    local tile=s.choices[initial]
    preview(s,tile.id)
    focusButton(tile.id and tile.button or s.backButton)
    print(("[Shakemeng] Equipment party picker opened slot=%d page=%d"):format(position,s.number))
end

local function changePage(s,delta)
    s.number=s.number+delta
    draw(s)
    s.lastHover,s.lastFocus=nil,nil
    focusButton(s.choices[1].button)
end

local function choose(s,id)
    if not s.position then return end
    local ok,reason=Store.update(Roster.assignSlot,s.position,id,catalogue)
    if ok or reason=="unchanged" then
        if ok then print("[Shakemeng] Equipment slot "..s.position.." = "..tostring(id)) end
        closePicker(s)
    else
        if reason~="last_member" then print("[Shakemeng] Equipment slot save failed: "..tostring(reason)) end
        s.message=reason=="last_member" and "至少保留一只出战伙伴" or "保存失败，请重试"
        draw(s)
    end
end

-- Only the visible, focused partner button owns the original equipment action.
local function bindConfirm(s,button)
    local address=button and button:GetAddress()
    if s.boundAddress==address then return end
    if valid(s.boundButton) then s.boundButton:SetTriggeringInputAction({RowName=FName("None")}) end
    s.boundButton,s.boundAddress=nil,nil
    if button then
        button.InputPriority=1
        button:SetTriggeringInputAction({DataTable=s.actionTable,RowName=FName("WeaponConfirm")})
        s.boundButton,s.boundAddress=button,address
        print("[Shakemeng] Equipment WeaponConfirm bound to "..(s.position and "picker" or "slot").." "..address)
    end
end

local function leaveGroup(s)
    bindConfirm(s,nil)
    if valid(s.group) then
        for _,button in ipairs(s.buttons) do
            if valid(button) then s.group:RemoveWidget(button) end
        end
    end
    s.group=nil
end

local function joinGroup(s)
    local group=s.page.ButtonGroup
    if not valid(group) then return end
    if valid(s.group) and s.group:GetAddress()~=group:GetAddress() then leaveGroup(s) end
    s.group=group
    -- Native navigation clears focus from first-page buttons outside its group.
    for _,button in ipairs(s.buttons) do
        if group:FindButtonIndex(button)<0 then
            group:AddWidget(button)
            button:SetIsFocusable(true)
        end
    end
end

function Equipment.clear()
    local s=state
    state=nil
    if not s or s.suspended then return end
    leaveGroup(s)
    if not valid(s.root) then return end
    if s.position then closePicker(s,false) end
    for _,entry in ipairs(s.originalDetail) do if valid(entry.widget) then entry.widget:SetRenderOpacity(entry.opacity) end end
    if valid(s.detail) then s.detail:RemoveFromParent() end
    if valid(s.panel) then s.panel:RemoveFromParent() end
    if valid(s.picker) then s.picker:RemoveFromParent() end
    s.root:SetRenderScale(s.originalScale)
    s.root:SetRenderTransformPivot(s.originalPivot)
    for _,box in ipairs(s.resized) do box.widget:SetHeightOverride(box.height) end
end

local function attach(page)
    local root=page.Accessory0:GetParent():GetParent():GetParent():GetParent()
    local s={page=page,root=root,language=I18n.language(),staticLabels={},textFonts={},hidden={},actions={},buttons={},slotByAddress={},slots={},choices={},originalDetail={},resized={},
        ui=StaticFindObject("/Script/ProjectPBZ.Default__PBZBlueprintFunctionLibrary"),
        actionTable=LoadAsset("/Game/PBZContent/DataTable/UI/DT_PBZUniversalActions.DT_PBZUniversalActions"),
        font=I18n.language()=="zh" and LoadAsset(chineseFontPath),
        library=StaticFindObject("/Script/UMG.Default__WidgetBlueprintLibrary"),buttonClass=page.Accessory0:GetClass()}
    local scale,pivot=root.RenderTransform.Scale,root.RenderTransformPivot
    s.originalScale={X=scale.X,Y=scale.Y}; s.originalPivot={X=pivot.X,Y=pivot.Y}
    state=s
    s.panel=make(s,"VerticalBox")
    root:AddChildToVerticalBox(s.panel)
    s.heading=StaticConstructObject(StaticFindObject("/Script/CommonUI.CommonTextBlock"),page.WidgetTree)
    s.heading:SetStyle(page.Category_Accessory_First.Style)
    s.heading:SetText(FText(T("杀可梦")))
    s.panel:AddChildToVerticalBox(s.heading):SetPadding({Left=16,Top=4,Bottom=6})
    local grid=make(s,"UniformGridPanel")
    grid:SetSlotPadding({Bottom=8})
    s.panel:AddChildToVerticalBox(grid)
    for i=1,6 do
        s.slots[i]=makeTile(s,grid,(i-1)//3,(i-1)%3,nil,function() openPicker(s,i) end)
        s.slotByAddress[s.slots[i].button:GetAddress()]=i
    end
    s.picker=make(s,"VerticalBox")
    s.second=page.WidgetSwitcher_53:GetChildAt(1)
    local pickerSlot=s.second:AddChildToOverlay(s.picker)
    pickerSlot:SetHorizontalAlignment(1); pickerSlot:SetVerticalAlignment(1)
    pickerSlot:SetPadding(root.Slot.Padding)
    s.picker:SetRenderTransformPivot({X=0,Y=0})
    s.picker:SetRenderScale({X=.90,Y=.90})
    s.title=text(s,"选择杀可梦",30)
    s.picker:AddChildToVerticalBox(s.title):SetPadding({Bottom=14})
    local choices=make(s,"UniformGridPanel")
    choices:SetSlotPadding({Left=3,Right=3,Bottom=10})
    s.picker:AddChildToVerticalBox(choices)
    for i=1,9 do
        s.choices[i]=makeTile(s,choices,(i-1)//3,(i-1)%3,true,function()
            local id=s.choices[i].id
            if id then choose(s,id) end
        end)
    end
    s.feedback=text(s,"",22)
    s.picker:AddChildToVerticalBox(s.feedback)
    local actions=make(s,"HorizontalBox")
    s.picker:AddChildToVerticalBox(actions)
    local _,backButton=actionButton(s,actions,"返回",function() closePicker(s) end)
    s.backButton=backButton
    s.remove=actionButton(s,actions,"卸下",function() choose(s,nil) end)
    s.previous=actionButton(s,actions,"上一页",function() changePage(s,-1) end)
    s.next=actionButton(s,actions,"下一页",function() changePage(s,1) end)
    joinGroup(s)
    s.picker:SetVisibility(1)
    s.detail=make(s,"VerticalBox")
    local detailSlot=root:GetParent():GetParent():GetParent():AddChildToOverlay(s.detail)
    detailSlot:SetHorizontalAlignment(2); detailSlot:SetVerticalAlignment(2)
    detailSlot:SetPadding({Left=275,Top=65})
    local portraitBox=make(s,"SizeBox")
    portraitBox:SetWidthOverride(425); portraitBox:SetHeightOverride(425)
    s.detail:AddChildToVerticalBox(portraitBox)
    s.portrait=make(s,"Image"); portraitBox:AddChild(s.portrait)
    s.partnerName=text(s,"",35); s.partnerName:SetJustification(1)
    s.detail:AddChildToVerticalBox(s.partnerName)
    s.detail:SetVisibility(1)
    for _,index in ipairs({2,6}) do
        local box=root:GetChildAt(index)
        s.resized[#s.resized+1]={widget=box,height=box.HeightOverride}
        box:SetHeightOverride(208)
    end
    root:SetRenderTransformPivot({X=0,Y=0})
    root:SetRenderScale({X=.90,Y=.90})
    draw(s)
end

local function refresh(groups)
    local player=helpers.GetPlayer()
    if not valid(player) then return end
    local world=player:GetWorld()
    if not valid(world) or not StaticFindObject("/Script/Engine.Default__GameplayStatics"):IsGamePaused(world) then return end
    -- A closed page can remain parented until garbage collection. Only its
    -- replacement's native button group receives the new selection event.
    local function matches(page)
        if not valid(page) then return false end
        local group=page.ButtonGroup
        return valid(group) and groups[group:GetAddress()] and activePage(page)
            and valid(page:GetWorld()) and page:GetWorld():GetAddress()==world:GetAddress()
    end
    if state and matches(state.page) then
        if state.suspended then
            state.suspended=false
            closePicker(state,false)
        end
        joinGroup(state)
        if state.revision~=Store.revision then draw(state) end
        return
    end
    for _,page in ipairs(FindAllOf("WB_Character_V4_C") or {}) do
        if matches(page) and valid(page.Accessory0) and valid(page.Accessory0:GetParent()) then
            -- Native deactivation owns the old group's and panel's lifetime.
            state=nil
            attach(page)
            return
        end
    end
end

local function partyAction(s,button)
    if not valid(button) then return end
    local id=button:GetAddress()
    if (s.slotByAddress[id]~=nil) ~= (s.position==nil) then return end
    local action=s.actions[id]
    if not action then return end
    local parent=button
    local host=s.position and s.picker or s.root
    while valid(parent) and parent:GetAddress()~=host:GetAddress() do
        local visibility=parent:GetVisibility()
        if visibility==1 or visibility==2 then return end
        parent=parent:GetParent()
    end
    if valid(parent) then return action end
end

local function confirmTarget(s)
    for _,button in ipairs(s.buttons) do
        if focused(s,button) and partyAction(s,button) then return button end
    end
    -- The native group can retain the previous partner after focus moves
    -- onto a weapon. Its selection is only authoritative without native focus.
    for i=0,s.group:GetButtonCount()-1 do
        local button=s.group:GetButtonBaseAtIndex(i)
        if valid(button) and not s.actions[button:GetAddress()] and focused(s,button) then return end
    end
    local selected=s.group:GetSelectedButtonBase()
    if partyAction(s,selected) then return selected end
end

-- Consume one complete press on one visible control. Native clicks, overlays,
-- controller reconnects and a focus change cancel the pending release.
local function sampleConfirm(s, target)
    if not readSteamConfirm then return end
    local down=readSteamConfirm(false,true)
    local previous=s.padDown
    s.padDown=down
    if down==nil or not target then
        s.padTarget=nil
        if not down then s.padBlocked=nil end
        return
    end
    local address=target:GetAddress()
    if down then
        if previous==false and not s.padBlocked then s.padTarget=address
        elseif s.padTarget~=address then s.padTarget=nil end
        return
    end
    local pressed=s.padTarget
    s.padTarget,s.padBlocked=nil,nil
    if previous and pressed==address then
        local action=partyAction(s,target)
        if action then
            print("[Shakemeng] Equipment Steam Input confirm "..(s.position and "picker" or "slot"))
            action()
        end
    end
end

function Equipment.start()
    local selected={}
    RegisterHook("/Script/CommonUI.CommonButtonBase:HandleButtonClicked",function(ctx)
        local s=state
        if not s or s.suspended then return end
        local b=ctx:get()
        local fn=partyAction(s,b)
        if fn then
            local position,revision=s.position,s.drawRevision
            s.padTarget,s.padBlocked=nil,true
            bindConfirm(s,nil)
            ExecuteInGameThread(function()
                if state==s and not s.suspended and valid(s.page) then
                    local ok,err=pcall(function()
                        if not activeEquipment(s.page) or s.drawRevision~=revision
                            or s.page.WidgetSwitcher_53:GetActiveWidgetIndex()~=(position and 1 or 0) then return end
                        local layout=s.ui:GetUILayOut(s.page)
                        if valid(layout) and layout:HasModal() then return end
                        if partyAction(s,b)~=fn then return end
                        if valid(b) then b:SetIsSelected(false,false) end
                        fn()
                    end)
                    if not ok then print("[Shakemeng] Equipment click: "..tostring(err)) end
                end
            end,EGameThreadMethod.EngineTick)
        end
    end)
    local function tick()
        local s=state
        if not s or s.suspended then return end
        if not valid(s.page) or not valid(s.root) or not valid(s.page:GetWorld()) then state=nil; return end
        local active,paused=activeEquipment(s.page)
        if not active then
            -- The native menu may reuse this grid without redrawing on return.
            s.drawRevision=s.drawRevision+1
            bindConfirm(s,nil)
            if paused then closePicker(s,false) end
            hideDetail(s)
            print("[Shakemeng] Equipment page suspended")
            s.padDown,s.padTarget,s.padBlocked=nil,nil,nil
            s.suspended,s.nativeBack=true,nil
            return
        end
        local language=I18n.language()
        if s.language~=language then
            local previewId=s.previewId
            local button=s.position and valid(s.group) and (confirmTarget(s) or s.pickerFocus)
            s.language,s.previewId,s.emptyLabel=language,nil,nil
            s.font=language=="zh" and LoadAsset(chineseFontPath)
            for _,entry in ipairs(s.textFonts) do
                local font=entry.widget.Font
                font.FontObject=s.font or entry.original
                entry.widget:SetFont(font)
            end
            for widget,label in pairs(s.staticLabels) do widget:SetText(FText(T(label))) end
            draw(s,previewId)
            -- A culture reload can clear Slate focus while this picker stays open.
            if button and s.page.WidgetSwitcher_53:GetActiveWidgetIndex()==1 and partyAction(s,button) then
                local layout=s.ui:GetUILayOut(s.page)
                if not (valid(layout) and layout:HasModal()) then focusButton(button) end
            end
        elseif not s.save and os.clock()>=(s.retryAt or 0) then
            draw(s)
        end
        local layout=s.ui:GetUILayOut(s.page)
        local pageIndex=s.page.WidgetSwitcher_53:GetActiveWidgetIndex()
        if s.position and pageIndex==0 then
            -- Native Back reselects a button 20 ms later. Restore our slot after it.
            sampleConfirm(s,nil)
            bindConfirm(s,nil)
            if not s.nativeBack and not (valid(layout) and layout:HasModal()) then
                local pending={}
                s.nativeBack=pending
                ExecuteInGameThreadWithDelay(55,function()
                    if state~=s or s.nativeBack~=pending then return end
                    s.nativeBack=nil
                    if s.suspended or not activeEquipment(s.page)
                        or s.page.WidgetSwitcher_53:GetActiveWidgetIndex()~=0 then return end
                    local currentLayout=s.ui:GetUILayOut(s.page)
                    if not (valid(currentLayout) and currentLayout:HasModal()) then closePicker(s,true) end
                end)
            end
            return
        end
        if not valid(s.group) or not s.save or pageIndex~=(s.position and 1 or 0)
            or (valid(layout) and layout:HasModal()) then
            sampleConfirm(s,nil)
            bindConfirm(s,nil)
            hideDetail(s)
            return
        end
        local target=confirmTarget(s)
        if s.position and target then s.pickerFocus=target end
        bindConfirm(s,target)
        local position=s.position
        sampleConfirm(s,target)
        if position~=s.position then return end
        if not s.position then
            previewSlot(s,target)
            return
        end
        local hoverId,focusId
        for _,tile in ipairs(s.choices) do
            if tile.id then
                if tile.button:IsHovered() then hoverId=tile.id end
                if target and target:GetAddress()==tile.button:GetAddress() then focusId=tile.id end
            end
        end
        if focusId and focusId~=s.lastFocus then preview(s,focusId)
        elseif hoverId and hoverId~=s.lastHover then preview(s,hoverId) end
        s.lastHover,s.lastFocus=hoverId,focusId
    end
    local function update()
        if next(selected) then
            local groups=selected
            selected={}
            refresh(groups)
        end
        tick()
    end
    local timer,lastError
    local function poll()
        local ok,err=pcall(update)
        if not ok and lastError~=err then
            lastError=err
            print("[Shakemeng] Equipment update: "..tostring(err))
        end
        if timer and CancelDelayedAction and not next(selected) and (not state or state.suspended) then
            CancelDelayedAction(timer)
            timer=nil
        end
    end
    RegisterHook("/Script/CommonUI.CommonButtonGroupBase:OnSelectionStateChangedBase",function(ctx)
        local group=ctx:get()
        if not valid(group) then return end
        selected[group:GetAddress()]=true
        if not timer and CancelDelayedAction then timer=LoopInGameThreadWithDelay(16,poll) end
    end)
    if not CancelDelayedAction then LoopInGameThreadWithDelay(16,poll) end
end
return Equipment
