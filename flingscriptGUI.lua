local _k9mhbyuq=(216+34)
local function _c7xs265s(s)
local o={}
for i=1,#s do
o[i]=string.char(bit32.bxor(string.byte(s,i),(_k9mhbyuq+((i-1)*7))%256))
end
return table.concat(o)
end
local HttpService  = game:GetService(_c7xs265s("\178\117\124\127\069\120\086\093\091\090\037"))
local TweenService = game:GetService(_c7xs265s("\174\118\109\106\120\078\065\089\068\080\035\034"))
local CoreGui      = game:GetService(_c7xs265s("\185\110\122\106\081\104\077"))
local Players      = game:GetService(_c7xs265s("\170\109\105\118\115\111\087"))
local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    while not Players.LocalPlayer do
        task.wait()
    end
    LocalPlayer = Players.LocalPlayer
end
local username = LocalPlayer.Name
local userId   = LocalPlayer.UserId
local placeId  = game.PlaceId
local jobId    = game.JobId
local gameId   = game.GameId
local HOST_URL    = "https://exec.luaprotect.dev"
local WS_URL      = "wss://exec.luaprotect.dev/ws"
local SCRIPT_ID   = "gibzQOOmkRMj_99U"
local SCRIPT_NAME = "aa"
local IS_TELEPORT_RECONNECT = "0" == _c7xs265s("\203")
local HANDOFF_RUNNER_ID = ""
local HANDOFF_KEY = ""
local HANDOFF_RUN_ID = ""
local HANDOFF_SESSION_ID = ""
local SECRET_KEY  = "fa28aa7d6c7ca028ce7d78fcddfa716750c62cc8943a5531d268bac7d3079ecf"
local RUNNER_ID   = "ad9fd93a9106fda5edbe0f4a6af43cac"
local label = (SCRIPT_NAME ~= _c7xs265s("") and SCRIPT_NAME) or _c7xs265s("\182\116\105\127\100\114\080\078\081\077")
local function getGuiParent()
    local parentGui = CoreGui
    pcall(function()
        if not parentGui or not parentGui.FindFirstChild then parentGui = LocalPlayer:WaitForChild(_c7xs265s("\170\109\105\118\115\111\099\094\091")) end
    end)
    return parentGui
end
local announcementSerial = 0
local function showAdminAnnouncement(title, message, duration, colorHex, prefix, verified)
    duration = tonumber(duration) or 8
    announcementSerial = announcementSerial + 1
    local serial = announcementSerial
    task.spawn(function()
        local parentGui = getGuiParent()
        if not parentGui then return end
        local screenGui = parentGui:FindFirstChild(_c7xs265s("\182\116\105\095\100\114\080\078\081\077\001\041\032\058\041\013\009\020\021\026\232\249\211\238\203"))
        if not screenGui then
            screenGui = Instance.new(_c7xs265s("\169\098\122\106\115\115\099\094\091"))
            screenGui.Name = _c7xs265s("\182\116\105\095\100\114\080\078\081\077\001\041\032\058\041\013\009\020\021\026\232\249\211\238\203")
            screenGui.ResetOnSpawn = false
            screenGui.IgnoreGuiInset = true
            screenGui.Parent = parentGui
        end
        local card = screenGui:FindFirstChild(_c7xs265s("\187\111\102\096\099\115\071\078\095\092\046\051\013\052\046\007"))
        if card then card:Destroy() end
        card = Instance.new(_c7xs265s("\188\115\105\098\115"))
        card.Name = _c7xs265s("\187\111\102\096\099\115\071\078\095\092\046\051\013\052\046\007")
        card.AnchorPoint = Vector2.new(0.5, 0)
        card.Position = UDim2.new(0.5, 0, 0, -100)
        card.Size = UDim2.new(1, 0, 0, 44)
        card.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        card.BackgroundTransparency = 0
        card.BorderSizePixel = 0
        card.Parent = screenGui
        local gradient = Instance.new(_c7xs265s("\175\072\079\125\119\121\077\078\092\077"))
        gradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.25, 0.4),
            NumberSequenceKeypoint.new(0.75, 0.4),
            NumberSequenceKeypoint.new(1, 1)
        })
        gradient.Parent = card
        local contentContainer = Instance.new(_c7xs265s("\188\115\105\098\115"))
        contentContainer.BackgroundTransparency = 1
        contentContainer.Size = UDim2.new(1, 0, 1, 0)
        contentContainer.Parent = card
        local listLayout = Instance.new(_c7xs265s("\175\072\068\102\101\105\104\074\075\086\053\051"))
        listLayout.FillDirection = Enum.FillDirection.Horizontal
        listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        listLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        listLayout.SortOrder = Enum.SortOrder.LayoutOrder
        listLayout.Padding = UDim.new(0, 0)
        listLayout.Parent = contentContainer
        local nameColor = Color3.fromRGB(240, 65, 65)
        if type(colorHex) == _c7xs265s("\137\117\122\102\120\122") and #colorHex >= 6 then
            local cleanHex = colorHex:gsub(_c7xs265s("\217"), _c7xs265s(""))
            local r = tonumber(cleanHex:sub(1, 2), 16)
            local g = tonumber(cleanHex:sub(3, 4), 16)
            local b = tonumber(cleanHex:sub(5, 6), 16)
            if r and g and b then
                nameColor = Color3.fromRGB(r, g, b)
            end
        end
        local nameLabel = Instance.new(_c7xs265s("\174\100\112\123\090\124\070\078\094"))
        nameLabel.Name = _c7xs265s("\180\096\101\106\090\124\070\078\094")
        nameLabel.BackgroundTransparency = 1
        nameLabel.Size = UDim2.new(0, 0, 1, 0)
        nameLabel.AutomaticSize = Enum.AutomaticSize.X
        nameLabel.Font = Enum.Font.RobotoMono
        nameLabel.TextSize = 20
        nameLabel.TextColor3 = nameColor
        nameLabel.TextXAlignment = Enum.TextXAlignment.Left
        nameLabel.TextYAlignment = Enum.TextYAlignment.Center
        nameLabel.Text = tostring(prefix or _c7xs265s("\182\116\105\127\100\114\080\078\081\077"))
        nameLabel.LayoutOrder = 1
        nameLabel.Parent = contentContainer
        local nameStroke = Instance.new(_c7xs265s("\175\072\091\123\100\114\079\078"))
        nameStroke.Color = Color3.fromRGB(0, 0, 0)
        nameStroke.Thickness = 1
        nameStroke.Parent = nameLabel
        if verified then
            local preBadgeSpacer = Instance.new(_c7xs265s("\188\115\105\098\115"))
            preBadgeSpacer.Name = _c7xs265s("\170\115\109\077\119\121\067\078\097\073\033\036\043\039")
            preBadgeSpacer.BackgroundTransparency = 1
            preBadgeSpacer.Size = UDim2.new(0, 5, 1, 0)
            preBadgeSpacer.LayoutOrder = 2
            preBadgeSpacer.Parent = contentContainer
            local badge = Instance.new(_c7xs265s("\179\108\105\104\115\081\069\073\087\085"))
            badge.Name = _c7xs265s("\172\100\122\102\112\116\065\079\112\088\036\032\043")
            badge.BackgroundTransparency = 1
            badge.Size = UDim2.new(0, 20, 0, 20)
            badge.Image = _c7xs265s("\136\099\112\110\101\110\065\095\091\093\122\104\097\100\105\091\095\072\079\072\182\188\172\175")
            badge.LayoutOrder = 3
            badge.Parent = contentContainer
            local badgeSpacer = Instance.new(_c7xs265s("\188\115\105\098\115"))
            badgeSpacer.Name = _c7xs265s("\184\096\108\104\115\078\084\074\081\092\050")
            badgeSpacer.BackgroundTransparency = 1
            badgeSpacer.Size = UDim2.new(0, 5, 1, 0)
            badgeSpacer.LayoutOrder = 4
            badgeSpacer.Parent = contentContainer
        end
        local msgLabel = Instance.new(_c7xs265s("\174\100\112\123\090\124\070\078\094"))
        msgLabel.Name = _c7xs265s("\183\100\123\124\119\122\065\103\083\091\037\043")
        msgLabel.BackgroundTransparency = 1
        msgLabel.Size = UDim2.new(0, 0, 1, 0)
        msgLabel.AutomaticSize = Enum.AutomaticSize.X
        msgLabel.Font = Enum.Font.RobotoMono
        msgLabel.TextSize = 20
        msgLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        msgLabel.TextXAlignment = Enum.TextXAlignment.Left
        msgLabel.TextYAlignment = Enum.TextYAlignment.Center
        msgLabel.Text = _c7xs265s("\192\033") .. tostring(message or _c7xs265s(""))
        msgLabel.LayoutOrder = 5
        msgLabel.Parent = contentContainer
        local msgStroke = Instance.new(_c7xs265s("\175\072\091\123\100\114\079\078"))
        msgStroke.Color = Color3.fromRGB(0, 0, 0)
        msgStroke.Thickness = 1
        msgStroke.Parent = msgLabel
        TweenService:Create(card, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 0, 60)
        }):Play()
        task.delay(duration, function()
            if announcementSerial ~= serial or not card.Parent then return end
            local tween = TweenService:Create(card, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                Position = UDim2.new(0.5, 0, 0, -100)
            })
            tween:Play()
            tween.Completed:Connect(function()
                if announcementSerial == serial and card then card:Destroy() end
            end)
        end)
    end)
end
local CONSOLE_TOAST_LIMIT = 4
local CONSOLE_TOAST_WIDTH = 340
local CONSOLE_TOAST_HEIGHT = 68
local CONSOLE_TOAST_MAX_TEXT = 1000
local consoleToastSerial = 0
local consoleToastEntries = {}
local recentConsoleOutput = {}
local function themeColor(hex, fallback)
    hex = tostring(hex or _c7xs265s("")):gsub(_c7xs265s("\217"), _c7xs265s(""))
    if #hex ~= 6 or not hex:match(_c7xs265s("\164\036\112\036\050")) then return fallback end
    return Color3.fromRGB(tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16))
end
local THEME_BG = themeColor("", Color3.fromRGB(20, 20, 20))
local THEME_TEXT = themeColor("", Color3.fromRGB(255, 255, 255))
local THEME_ACCENT = themeColor("", nil) 
local THEME_MUTED = THEME_TEXT:Lerp(THEME_BG, 0.4)
local fontBold = Enum.Font.RobotoMono
local fontRegular = Enum.Font.RobotoMono
pcall(function()
    if not Enum.Font.RobotoMono then
        fontBold = Enum.Font.Code
        fontRegular = Enum.Font.Code
    end
end)
local function consoleOutputStyle(level)
    if level == _c7xs265s("\159\115\122\096\100") then
        return {
            title = (label ~= _c7xs265s("") and label ~= _c7xs265s("\182\116\105\127\100\114\080\078\081\077") and label) or _c7xs265s("\182\116\105\095\100\114\080\078\081\077\096\002\060\039\051\017"),
            accent = Color3.fromRGB(239, 68, 68),
            icon = _c7xs265s("\136\099\112\110\101\110\065\095\091\093\122\104\097\100\108\084\094\070\075\071\178\190\173\175"),
            duration = 8
        }
    elseif level == _c7xs265s("\141\096\122\097\127\115\067") then
        return {
            title = (label ~= _c7xs265s("") and label ~= _c7xs265s("\182\116\105\127\100\114\080\078\081\077") and label) or _c7xs265s("\173\096\122\097\127\115\067"),
            accent = Color3.fromRGB(245, 158, 11),
            icon = _c7xs265s("\136\099\112\110\101\110\065\095\091\093\122\104\097\100\108\084\090\072\079\074\181\188\160\162"),
            duration = 8
        }
    elseif level == _c7xs265s("\137\116\107\108\115\110\087") then
        return {
            title = (label ~= _c7xs265s("") and label ~= _c7xs265s("\182\116\105\127\100\114\080\078\081\077") and label) or _c7xs265s("\182\116\105\095\100\114\080\078\081\077"),
            accent = Color3.fromRGB(16, 185, 129),
            icon = _c7xs265s("\136\099\112\110\101\110\065\095\091\093\122\104\097\100\108\084\090\072\079\070\182\187\160\175"),
            duration = 6
        }
    end
    return {
        title = (label ~= _c7xs265s("") and label ~= _c7xs265s("\182\116\105\127\100\114\080\078\081\077") and label) or _c7xs265s("\182\116\105\095\100\114\080\078\081\077"),
        accent = THEME_ACCENT or Color3.fromRGB(59, 130, 246),
        icon = _c7xs265s("\136\099\112\110\101\110\065\095\091\093\122\104\097\100\108\084\090\072\079\074\180\180\173\173"),
        duration = 6
    }
end
local function trimConsoleOutput(value)
    local text = tostring(value or _c7xs265s("")):gsub(_c7xs265s("\247"), _c7xs265s("")):gsub(_c7xs265s("\164\036\123\036"), _c7xs265s("")):gsub(_c7xs265s("\223\114\035\043"), _c7xs265s(""))
    if #text > CONSOLE_TOAST_MAX_TEXT then
        text = text:sub(1, CONSOLE_TOAST_MAX_TEXT - 3) .. _c7xs265s("\212\047\038")
    end
    return text
end
local function isConsoleError(value)
    local text = string.lower(tostring(value or _c7xs265s("")))
    local errorMarkers = {
        _c7xs265s("\159\115\122\096\100"), _c7xs265s("\156\096\097\099\115\121"), _c7xs265s("\156\096\097\099\099\111\065"), _c7xs265s("\153\110\125\099\114\061\074\068\070"), _c7xs265s("\153\096\102\097\121\105"), _c7xs265s("\147\111\126\110\122\116\064\011\089\092\057"),
        _c7xs265s("\152\096\102\097\115\121"), _c7xs265s("\136\100\110\122\101\120\064"), _c7xs265s("\136\096\124\106\054\113\077\070\091\077\037\035"), _c7xs265s("\137\116\120\106\100\110\065\079\087\093"),
    }
    for _, marker in ipairs(errorMarkers) do
        if text:find(marker, 1, true) then return true end
    end
    return false
end
local function isConsoleSuccess(value)
    local text = string.lower(tostring(value or _c7xs265s("")))
    local successMarkers = {
        _c7xs265s("\153\110\102\097\115\126\080\078\086"), _c7xs265s("\155\116\124\103\115\115\080\066\081\088\052\034\042"), _c7xs265s("\137\116\107\108\115\110\087"), _c7xs265s("\137\100\107\122\100\120\072\082"), _c7xs265s("\155\116\124\103\121\111\077\081\087\093"), _c7xs265s("\150\110\105\107\115\121")
    }
    for _, marker in ipairs(successMarkers) do
        if text:find(marker, 1, true) then return true end
    end
    return false
end
local function removeConsoleToast(entry, immediate)
    if not entry or entry.removed then return end
    entry.removed = true
    for index, activeEntry in ipairs(consoleToastEntries) do
        if activeEntry == entry then
            table.remove(consoleToastEntries, index)
            break
        end
    end
    if not entry.card or not entry.card.Parent then return end
    if immediate then
        entry.card:Destroy()
        return
    end
    local fadeInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
    pcall(function()
        TweenService:Create(entry.card, fadeInfo, { BackgroundTransparency = 1, Position = UDim2.new(0, 24, 0, 0) }):Play()
        if entry.stroke then TweenService:Create(entry.stroke, fadeInfo, { Transparency = 1 }):Play() end
        if entry.iconFrame then TweenService:Create(entry.iconFrame, fadeInfo, { BackgroundTransparency = 1 }):Play() end
        if entry.iconImg then TweenService:Create(entry.iconImg, fadeInfo, { ImageTransparency = 1 }):Play() end
        TweenService:Create(entry.title, fadeInfo, { TextTransparency = 1 }):Play()
        local messageTween = TweenService:Create(entry.message, fadeInfo, { TextTransparency = 1 })
        messageTween:Play()
        messageTween.Completed:Connect(function()
            if entry.card then entry.card:Destroy() end
        end)
    end)
end
local DISABLE_NOTIFICATIONS = 0 == 1
local function showConsoleNotification(level, message)
    if DISABLE_NOTIFICATIONS then return end
    pcall(function()
        local text = trimConsoleOutput(message)
        if text == _c7xs265s("") then return end
        local now = tick()
        local outputKey = tostring(level) .. _c7xs265s("\192") .. text
        if recentConsoleOutput[outputKey] and now - recentConsoleOutput[outputKey] < 1.5 then return end
        recentConsoleOutput[outputKey] = now
        for key, timestamp in pairs(recentConsoleOutput) do
            if now - timestamp > 8 then recentConsoleOutput[key] = nil end
        end
        local parentGui = getGuiParent()
        if not parentGui then return end
        local screenGui = parentGui:FindFirstChild(_c7xs265s("\182\116\105\095\100\114\080\078\081\077\003\040\032\038\051\015\015\063\023\011\239\235\253\248\195\221\217\216\208\182"))
        if not screenGui then
            screenGui = Instance.new(_c7xs265s("\169\098\122\106\115\115\099\094\091"))
            screenGui.Name = _c7xs265s("\182\116\105\095\100\114\080\078\081\077\003\040\032\038\051\015\015\063\023\011\239\235\253\248\195\221\217\216\208\182")
            screenGui.ResetOnSpawn = false
            screenGui.IgnoreGuiInset = true
            screenGui.DisplayOrder = 25
            screenGui.Parent = parentGui
        end
        local stack = screenGui:FindFirstChild(_c7xs265s("\180\110\124\102\112\116\071\074\070\080\047\041\029\033\061\000\001"))
        if not stack then
            stack = Instance.new(_c7xs265s("\188\115\105\098\115"))
            stack.Name = _c7xs265s("\180\110\124\102\112\116\071\074\070\080\047\041\029\033\061\000\001")
            stack.AnchorPoint = Vector2.new(1, 1)
            stack.Position = UDim2.new(1, -16, 1, -16)
            stack.Size = UDim2.new(0, CONSOLE_TOAST_WIDTH, 0, 0)
            stack.AutomaticSize = Enum.AutomaticSize.Y
            stack.Active = false
            stack.BackgroundTransparency = 1
            stack.BorderSizePixel = 0
            stack.Parent = screenGui
            local sizeConstraint = Instance.new(_c7xs265s("\175\072\091\102\108\120\103\068\092\074\052\053\047\060\050\023"))
            sizeConstraint.MaxSize = Vector2.new(CONSOLE_TOAST_WIDTH, 720)
            sizeConstraint.MinSize = Vector2.new(0, 0)
            sizeConstraint.Parent = stack
            local layout = Instance.new(_c7xs265s("\175\072\068\102\101\105\104\074\075\086\053\051"))
            layout.Name = _c7xs265s("\169\117\105\108\125\081\069\082\093\076\052")
            layout.FillDirection = Enum.FillDirection.Vertical
            layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
            layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
            layout.SortOrder = Enum.SortOrder.LayoutOrder
            layout.Padding = UDim.new(0, 8)
            layout.Parent = stack
        end
        while #consoleToastEntries >= CONSOLE_TOAST_LIMIT do
            removeConsoleToast(consoleToastEntries[1], true)
        end
        local style = consoleOutputStyle(level)
        consoleToastSerial = consoleToastSerial + 1
        local card = Instance.new(_c7xs265s("\188\115\105\098\115"))
        card.Name = _c7xs265s("\185\110\102\124\121\113\065\127\093\088\051\051")
        card.LayoutOrder = consoleToastSerial
        card.Size = UDim2.new(1, 0, 0, 0)
        card.AutomaticSize = Enum.AutomaticSize.Y
        card.BackgroundColor3 = THEME_BG
        card.BackgroundTransparency = 1
        card.BorderSizePixel = 0
        card.ClipsDescendants = true
        card.Parent = stack
        local corner = Instance.new(_c7xs265s("\175\072\075\096\100\115\065\089"))
        corner.CornerRadius = UDim.new(0, 3)
        corner.Parent = card
        local stroke = Instance.new(_c7xs265s("\175\072\091\123\100\114\079\078"))
        stroke.Color = Color3.fromRGB(45, 45, 45)
        stroke.Transparency = 1
        stroke.Thickness = 1
        stroke.Parent = card
        local cardPadding = Instance.new(_c7xs265s("\175\072\088\110\114\121\077\069\085"))
        cardPadding.PaddingTop = UDim.new(0, 12)
        cardPadding.PaddingBottom = UDim.new(0, 12)
        cardPadding.PaddingLeft = UDim.new(0, 14)
        cardPadding.PaddingRight = UDim.new(0, 12)
        cardPadding.Parent = card
        local row = Instance.new(_c7xs265s("\188\115\105\098\115"))
        row.Name = _c7xs265s("\168\110\127")
        row.Size = UDim2.new(1, 0, 0, 0)
        row.AutomaticSize = Enum.AutomaticSize.Y
        row.BackgroundTransparency = 1
        row.BorderSizePixel = 0
        row.Parent = card
        local rowLayout = Instance.new(_c7xs265s("\175\072\068\102\101\105\104\074\075\086\053\051"))
        rowLayout.FillDirection = Enum.FillDirection.Horizontal
        rowLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
        rowLayout.VerticalAlignment = Enum.VerticalAlignment.Top
        rowLayout.SortOrder = Enum.SortOrder.LayoutOrder
        rowLayout.Padding = UDim.new(0, 10)
        rowLayout.Parent = row
        local iconFrame = Instance.new(_c7xs265s("\188\115\105\098\115"))
        iconFrame.Name = _c7xs265s("\179\098\103\097\080\111\069\070\087")
        iconFrame.Size = UDim2.new(0, 24, 0, 24)
        iconFrame.BackgroundColor3 = style.accent
        iconFrame.BackgroundTransparency = 1
        iconFrame.BorderSizePixel = 0
        iconFrame.LayoutOrder = 1
        iconFrame.Parent = row
        local iconCorner = Instance.new(_c7xs265s("\175\072\075\096\100\115\065\089"))
        iconCorner.CornerRadius = UDim.new(0, 3)
        iconCorner.Parent = iconFrame
        local iconImg = Instance.new(_c7xs265s("\179\108\105\104\115\081\069\073\087\085"))
        iconImg.Name = _c7xs265s("\179\098\103\097")
        iconImg.Size = UDim2.new(0, 16, 0, 16)
        iconImg.AnchorPoint = Vector2.new(0.5, 0.5)
        iconImg.Position = UDim2.new(0.5, 0, 0.5, 0)
        iconImg.BackgroundTransparency = 1
        iconImg.BorderSizePixel = 0
        iconImg.Image = style.icon
        iconImg.ImageColor3 = style.accent
        iconImg.ImageTransparency = 1
        iconImg.Parent = iconFrame
        local content = Instance.new(_c7xs265s("\188\115\105\098\115"))
        content.Name = _c7xs265s("\185\110\102\123\115\115\080")
        content.Size = UDim2.new(1, -34, 0, 0)
        content.AutomaticSize = Enum.AutomaticSize.Y
        content.BackgroundTransparency = 1
        content.BorderSizePixel = 0
        content.LayoutOrder = 2
        content.Parent = row
        local contentLayout = Instance.new(_c7xs265s("\175\072\068\102\101\105\104\074\075\086\053\051"))
        contentLayout.FillDirection = Enum.FillDirection.Vertical
        contentLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
        contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
        contentLayout.Padding = UDim.new(0, 2)
        contentLayout.Parent = content
        local titleLabel = Instance.new(_c7xs265s("\174\100\112\123\090\124\070\078\094"))
        titleLabel.Name = _c7xs265s("\174\104\124\099\115")
        titleLabel.Size = UDim2.new(1, 0, 0, 16)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Font = fontBold
        titleLabel.Text = style.title
        titleLabel.TextSize = 13
        titleLabel.TextColor3 = THEME_TEXT
        titleLabel.TextTransparency = 1
        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
        titleLabel.TextYAlignment = Enum.TextYAlignment.Center
        titleLabel.LayoutOrder = 1
        titleLabel.Parent = content
        local messageLabel = Instance.new(_c7xs265s("\174\100\112\123\090\124\070\078\094"))
        messageLabel.Name = _c7xs265s("\183\100\123\124\119\122\065")
        messageLabel.Size = UDim2.new(1, 0, 0, 0)
        messageLabel.AutomaticSize = Enum.AutomaticSize.Y
        messageLabel.BackgroundTransparency = 1
        messageLabel.Font = fontRegular
        messageLabel.Text = text
        messageLabel.TextSize = 12
        messageLabel.TextColor3 = THEME_MUTED
        messageLabel.TextTransparency = 1
        messageLabel.TextWrapped = true
        messageLabel.TextTruncate = Enum.TextTruncate.None
        messageLabel.TextXAlignment = Enum.TextXAlignment.Left
        messageLabel.TextYAlignment = Enum.TextYAlignment.Top
        messageLabel.LayoutOrder = 2
        messageLabel.Parent = content
        local entry = {
            card = card,
            stroke = stroke,
            iconFrame = iconFrame,
            iconImg = iconImg,
            title = titleLabel,
            message = messageLabel,
            removed = false,
        }
        table.insert(consoleToastEntries, entry)
        card.Position = UDim2.new(0, 20, 0, 0)
        local fadeIn = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        TweenService:Create(card, fadeIn, { BackgroundTransparency = 0.05, Position = UDim2.new(0, 0, 0, 0) }):Play()
        TweenService:Create(stroke, fadeIn, { Transparency = 0 }):Play()
        TweenService:Create(iconFrame, fadeIn, { BackgroundTransparency = 0.86 }):Play()
        TweenService:Create(iconImg, fadeIn, { ImageTransparency = 0 }):Play()
        TweenService:Create(titleLabel, fadeIn, { TextTransparency = 0 }):Play()
        TweenService:Create(messageLabel, fadeIn, { TextTransparency = 0 }):Play()
        task.delay(style.duration, function() removeConsoleToast(entry, false) end)
    end)
end
local function runnerWarn(message)
    local text = tostring(message or _c7xs265s(""))
    warn(_c7xs265s("\161") .. label .. _c7xs265s("\167\033") .. text)
    local level = isConsoleError(text) and _c7xs265s("\159\115\122\096\100") or _c7xs265s("\141\096\122\097\127\115\067")
    showConsoleNotification(level, text)
end
local linkPanel = nil
local DISCORD_BLURPLE = THEME_ACCENT or Color3.fromRGB(88, 101, 242)
local function formatLinkCode(code)
    code = tostring(code or _c7xs265s(""))
    if #code == 6 then return code:sub(1, 3) .. _c7xs265s("\218") .. code:sub(4, 6) end
    return code
end
local function hideDiscordLinkPanel(linked)
    local panel = linkPanel
    if not panel then return end
    linkPanel = nil
    panel.closed = true
    pcall(function()
        if linked then
            panel.title.Text = _c7xs265s("\190\104\123\108\121\111\064\011\094\080\046\044\043\049")
            panel.message.Text = _c7xs265s("\169\117\105\125\098\116\074\076\018\077\040\034\110\038\063\017\003\001\012\081\168\163")
            panel.codeLabel.Text = _c7xs265s("\190\110\102\106")
            panel.codeLabel.TextColor3 = Color3.fromRGB(16, 185, 129)
            panel.timer.Text = _c7xs265s("")
            task.wait(1.2)
        end
        local fade = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        TweenService:Create(panel.card, fade, { BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, 16) }):Play()
        for _, obj in ipairs(panel.card:GetDescendants()) do
            if obj:IsA(_c7xs265s("\174\100\112\123\090\124\070\078\094")) or obj:IsA(_c7xs265s("\174\100\112\123\084\104\080\095\093\087")) then
                TweenService:Create(obj, fade, { TextTransparency = 1, BackgroundTransparency = 1 }):Play()
            elseif obj:IsA(_c7xs265s("\179\108\105\104\115\081\069\073\087\085")) then
                TweenService:Create(obj, fade, { ImageTransparency = 1, BackgroundTransparency = 1 }):Play()
            elseif obj:IsA(_c7xs265s("\175\072\091\123\100\114\079\078")) then
                TweenService:Create(obj, fade, { Transparency = 1 }):Play()
            elseif obj:IsA(_c7xs265s("\188\115\105\098\115")) and obj.BackgroundTransparency < 1 then
                TweenService:Create(obj, fade, { BackgroundTransparency = 1 }):Play()
            end
        end
        task.wait(0.3)
        if panel.gui then panel.gui:Destroy() end
    end)
end
local function showDiscordLinkPanel(info, sendEvent)
    local enterMode = info and info.mode == _c7xs265s("\158\104\123\108\121\111\064")
    local function requestNewCode() sendEvent({ event = _c7xs265s("\150\104\102\100\073\126\075\079\087\102\050\034\040\039\057\016\002") }) end
    local code = tostring(info and info.code or _c7xs265s(""))
    local expiresAt = os.clock() + (tonumber(info and info.expiresIn) or 300)
    local servers = {}
    if info and type(info.servers) == _c7xs265s("\142\096\106\099\115") then
        for _, name in ipairs(info.servers) do table.insert(servers, tostring(name)) end
    end
    if #servers == 0 and info and info.server then table.insert(servers, tostring(info.server)) end
    local whereText
    if #servers == 1 then
        whereText = _c7xs265s("\175\114\109\047\057\113\077\069\089\025\055\046\058\061\124\023\002\024\011\095\229\226\240\254\130\192\222\151\202\173\169\243") .. servers[1] .. _c7xs265s("\218\069\097\124\117\114\086\079\018\074\037\053\056\048\046\077")
    elseif #servers > 1 then
        local last = table.remove(servers)
        whereText = _c7xs265s("\175\114\109\047\057\113\077\069\089\025\055\046\058\061\124\023\002\024\011\095\229\226\240\254\130\192\222\151\223\171\181\243\181\135\200\155\158\152\119\110\050\093\073\084\077\090\078\039\106\034\061\045\016\008\006\008\184\169") .. table.concat(servers, _c7xs265s("\214\033")) .. _c7xs265s("\218\110\122\047") .. last .. _c7xs265s("\212")
    else
        whereText = _c7xs265s("\175\114\109\047\057\113\077\069\089\025\055\046\058\061\124\023\002\024\011\095\229\226\240\254\130\192\222\151\202\173\169\243\169\130\154\134\134\137\035\120\050\093\073\084\077\090\078\039\106\034\061\045\016\008\006\085")
    end
    if enterMode then
        whereText = whereText:gsub(_c7xs265s("\164\084\123\106\054\050\072\066\092\082\096\048\039\033\052\067\030\025\017\012\166\238\251\255\199\137\217\217"), _c7xs265s("\168\116\102\047\057\113\077\069\089\025\041\041")):gsub(_c7xs265s("\223\047\044"), _c7xs265s("")) .. _c7xs265s("\214\033\124\103\115\115\004\078\092\077\037\053\110\033\052\006\074\018\023\027\227\173\253\239\130\206\217\193\219\182\236\170\181\148\200\135\147\143\097\037")
    end
    if linkPanel and linkPanel.card and linkPanel.card.Parent then
        if linkPanel.enterMode then
            linkPanel.message.Text = whereText
            return
        end
        linkPanel.code = code
        linkPanel.expiresAt = expiresAt
        linkPanel.refreshing = false
        linkPanel.message.Text = whereText
        linkPanel.codeLabel.Text = formatLinkCode(code)
        return
    end
    pcall(function()
        local parentGui = getGuiParent()
        if not parentGui then return end
        for _, old in ipairs(parentGui:GetChildren()) do
            if old.Name == _c7xs265s("\182\116\105\095\100\114\080\078\081\077\004\046\061\054\051\017\014\061\017\017\237") then old:Destroy() end
        end
        pcall(function()
            local playerGui = LocalPlayer:FindFirstChild(_c7xs265s("\170\109\105\118\115\111\099\094\091"))
            local oldPg = playerGui and playerGui:FindFirstChild(_c7xs265s("\182\116\105\095\100\114\080\078\081\077\004\046\061\054\051\017\014\061\017\017\237"))
            if oldPg then oldPg:Destroy() end
        end)
        local gui = Instance.new(_c7xs265s("\169\098\122\106\115\115\099\094\091"))
        gui.Name = _c7xs265s("\182\116\105\095\100\114\080\078\081\077\004\046\061\054\051\017\014\061\017\017\237")
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = true
        gui.DisplayOrder = 30
        gui.Parent = parentGui
        local backdrop = Instance.new(_c7xs265s("\188\115\105\098\115"))
        backdrop.Name = _c7xs265s("\184\096\107\100\114\111\075\091")
        backdrop.Size = UDim2.new(1, 0, 1, 0)
        backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        backdrop.BackgroundTransparency = 1
        backdrop.BorderSizePixel = 0
        backdrop.Active = true
        backdrop.Parent = gui
        local card = Instance.new(_c7xs265s("\188\115\105\098\115"))
        card.Name = _c7xs265s("\182\104\102\100\085\124\086\079")
        card.AnchorPoint = Vector2.new(0.5, 0.5)
        card.Position = UDim2.new(0.5, 0, 0.5, 16)
        card.Size = UDim2.new(0, 440, 0, 0)
        card.AutomaticSize = Enum.AutomaticSize.Y
        card.BackgroundColor3 = THEME_BG
        card.BackgroundTransparency = 1
        card.BorderSizePixel = 0
        card.Parent = gui
        Instance.new(_c7xs265s("\175\072\075\096\100\115\065\089"), card).CornerRadius = UDim.new(0, 3)
        local cardSize = Instance.new(_c7xs265s("\175\072\091\102\108\120\103\068\092\074\052\053\047\060\050\023"))
        cardSize.MaxSize = Vector2.new(440, 600)
        cardSize.Parent = card
        local stroke = Instance.new(_c7xs265s("\175\072\091\123\100\114\079\078"))
        stroke.Color = Color3.fromRGB(45, 45, 45)
        stroke.Transparency = 1
        stroke.Parent = card
        local pad = Instance.new(_c7xs265s("\175\072\088\110\114\121\077\069\085"))
        pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 22), UDim.new(0, 22)
        pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 22), UDim.new(0, 22)
        pad.Parent = card
        local list = Instance.new(_c7xs265s("\175\072\068\102\101\105\104\074\075\086\053\051"))
        list.FillDirection = Enum.FillDirection.Vertical
        list.SortOrder = Enum.SortOrder.LayoutOrder
        list.Padding = UDim.new(0, 14)
        list.Parent = card
        local header = Instance.new(_c7xs265s("\188\115\105\098\115"))
        header.Size = UDim2.new(1, 0, 0, 36)
        header.BackgroundTransparency = 1
        header.LayoutOrder = 1
        header.Parent = card
        local iconFrame = Instance.new(_c7xs265s("\188\115\105\098\115"))
        iconFrame.Size = UDim2.new(0, 36, 0, 36)
        iconFrame.BackgroundColor3 = DISCORD_BLURPLE
        iconFrame.BackgroundTransparency = 0.86
        iconFrame.BorderSizePixel = 0
        iconFrame.Parent = header
        Instance.new(_c7xs265s("\175\072\075\096\100\115\065\089"), iconFrame).CornerRadius = UDim.new(0, 3)
        local icon = Instance.new(_c7xs265s("\179\108\105\104\115\081\069\073\087\085"))
        icon.Size = UDim2.new(0, 22, 0, 22)
        icon.AnchorPoint = Vector2.new(0.5, 0.5)
        icon.Position = UDim2.new(0.5, 0, 0.5, 0)
        icon.BackgroundTransparency = 1
        icon.Image = _c7xs265s("\136\099\112\110\101\110\065\095\091\093\122\104\097\100\108\084\090\072\079\074\180\180\173\173")
        icon.ImageColor3 = DISCORD_BLURPLE
        icon.Parent = iconFrame
        local title = Instance.new(_c7xs265s("\174\100\112\123\090\124\070\078\094"))
        title.Position = UDim2.new(0, 48, 0, 0)
        title.Size = UDim2.new(1, -48, 1, 0)
        title.BackgroundTransparency = 1
        title.Font = fontBold
        title.TextSize = 20
        title.TextColor3 = THEME_TEXT
        title.TextXAlignment = Enum.TextXAlignment.Left
        title.Text = _c7xs265s("\182\104\102\100\054\100\075\094\064\025\004\046\061\054\051\017\014\081\012\016\166\253\248\250\219")
        title.Parent = header
        local message = Instance.new(_c7xs265s("\174\100\112\123\090\124\070\078\094"))
        message.Size = UDim2.new(1, 0, 0, 0)
        message.AutomaticSize = Enum.AutomaticSize.Y
        message.BackgroundTransparency = 1
        message.Font = fontRegular
        message.TextSize = 15
        message.TextColor3 = THEME_MUTED
        message.TextWrapped = true
        message.TextXAlignment = Enum.TextXAlignment.Left
        message.Text = whereText
        message.LayoutOrder = 2
        message.Parent = card
        local codeBox = Instance.new(_c7xs265s("\188\115\105\098\115"))
        codeBox.Size = UDim2.new(1, 0, 0, 64)
        codeBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        codeBox.BackgroundTransparency = 0.96
        codeBox.BorderSizePixel = 0
        codeBox.LayoutOrder = 3
        codeBox.Parent = card
        Instance.new(_c7xs265s("\175\072\075\096\100\115\065\089"), codeBox).CornerRadius = UDim.new(0, 3)
        local codeLabel = Instance.new(enterMode and _c7xs265s("\174\100\112\123\084\114\092") or _c7xs265s("\174\100\112\123\090\124\070\078\094"))
        if enterMode then
            codeLabel.PlaceholderText = _c7xs265s("\202\049\056\047\038\045\020")
            codeLabel.PlaceholderColor3 = THEME_MUTED
            codeLabel.ClearTextOnFocus = false
        end
        codeLabel.Position = UDim2.new(0, 16, 0, 0)
        codeLabel.Size = UDim2.new(1, -110, 1, 0)
        codeLabel.BackgroundTransparency = 1
        codeLabel.Font = Enum.Font.RobotoMono
        codeLabel.TextSize = 34
        codeLabel.TextColor3 = THEME_TEXT
        codeLabel.TextXAlignment = Enum.TextXAlignment.Left
        codeLabel.Text = enterMode and _c7xs265s("") or formatLinkCode(code)
        codeLabel.Parent = codeBox
        local copyBtn = Instance.new(_c7xs265s("\174\100\112\123\084\104\080\095\093\087"))
        copyBtn.AnchorPoint = Vector2.new(1, 0.5)
        copyBtn.Position = UDim2.new(1, -12, 0.5, 0)
        copyBtn.Size = UDim2.new(0, 80, 0, 38)
        copyBtn.BackgroundColor3 = DISCORD_BLURPLE
        copyBtn.AutoButtonColor = true
        copyBtn.Font = fontBold
        copyBtn.TextSize = 15
        copyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        copyBtn.Text = enterMode and _c7xs265s("\182\104\102\100") or _c7xs265s("\185\110\120\118")
        copyBtn.Parent = codeBox
        Instance.new(_c7xs265s("\175\072\075\096\100\115\065\089"), copyBtn).CornerRadius = UDim.new(0, 3)
        local timer = Instance.new(_c7xs265s("\174\100\112\123\090\124\070\078\094"))
        timer.Size = UDim2.new(1, 0, 0, 18)
        timer.BackgroundTransparency = 1
        timer.Font = fontRegular
        timer.TextSize = 13
        timer.TextColor3 = THEME_MUTED
        timer.TextXAlignment = Enum.TextXAlignment.Left
        timer.Text = _c7xs265s("")
        timer.LayoutOrder = 5
        timer.Parent = card
        local invite = info and info.invite and tostring(info.invite) or nil
        if invite and invite ~= _c7xs265s("") then
            local inviteRow = Instance.new(_c7xs265s("\188\115\105\098\115"))
            inviteRow.Size = UDim2.new(1, 0, 0, 40)
            inviteRow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            inviteRow.BackgroundTransparency = 0.97
            inviteRow.BorderSizePixel = 0
            inviteRow.LayoutOrder = 4
            inviteRow.Parent = card
            Instance.new(_c7xs265s("\175\072\075\096\100\115\065\089"), inviteRow).CornerRadius = UDim.new(0, 3)
            local inviteLabel = Instance.new(_c7xs265s("\174\100\112\123\090\124\070\078\094"))
            inviteLabel.Position = UDim2.new(0, 14, 0, 0)
            inviteLabel.Size = UDim2.new(1, -110, 1, 0)
            inviteLabel.BackgroundTransparency = 1
            inviteLabel.Font = fontRegular
            inviteLabel.TextSize = 14
            inviteLabel.TextColor3 = THEME_MUTED
            inviteLabel.TextXAlignment = Enum.TextXAlignment.Left
            inviteLabel.TextTruncate = Enum.TextTruncate.AtEnd
            inviteLabel.Text = _c7xs265s("\180\110\124\047\127\115\004\095\090\092\096\052\043\039\042\006\024\078\088") .. invite:gsub(_c7xs265s("\164\105\124\123\102\110\027\017\029\022"), _c7xs265s(""))
            inviteLabel.Parent = inviteRow
            local inviteBtn = Instance.new(_c7xs265s("\174\100\112\123\084\104\080\095\093\087"))
            inviteBtn.AnchorPoint = Vector2.new(1, 0.5)
            inviteBtn.Position = UDim2.new(1, -8, 0.5, 0)
            inviteBtn.Size = UDim2.new(0, 84, 0, 28)
            inviteBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            inviteBtn.BackgroundTransparency = 0.9
            inviteBtn.AutoButtonColor = true
            inviteBtn.Font = fontBold
            inviteBtn.TextSize = 13
            inviteBtn.TextColor3 = THEME_TEXT
            inviteBtn.Text = _c7xs265s("\185\110\120\118\054\116\074\093\091\077\037")
            inviteBtn.Parent = inviteRow
            Instance.new(_c7xs265s("\175\072\075\096\100\115\065\089"), inviteBtn).CornerRadius = UDim.new(0, 3)
            inviteBtn.MouseButton1Click:Connect(function()
                local copied = false
                pcall(function()
                    local clip = setclipboard or toclipboard or (syn and syn.write_clipboard)
                    if clip then clip(invite); copied = true end
                end)
                inviteBtn.Text = copied and _c7xs265s("\185\110\120\102\115\121") or _c7xs265s("\181\113\109\097\054\116\080")
                task.delay(1.5, function() if inviteBtn.Parent then inviteBtn.Text = _c7xs265s("\185\110\120\118\054\116\074\093\091\077\037") end end)
            end)
        end
        linkPanel = {
            gui = gui, card = card, title = title, message = message,
            codeLabel = codeLabel, timer = timer, code = code,
            expiresAt = expiresAt, refreshing = false, closed = false,
            enterMode = enterMode, submitBtn = copyBtn,
        }
        local panel = linkPanel
        if enterMode then
            local function submit()
                local entered = tostring(codeLabel.Text or _c7xs265s("")):gsub(_c7xs265s("\223\114\035"), _c7xs265s(""))
                if not entered:match(_c7xs265s("\164\036\108\042\114\056\064\014\086\028\036\098\042\113")) then
                    timer.Text = _c7xs265s("\191\111\124\106\100\061\080\067\087\025\118\106\042\060\059\010\030\081\027\016\226\232\180\253\208\198\221\151\145\169\165\189\177\207")
                    return
                end
                copyBtn.Text = _c7xs265s("\212\047\038")
                timer.Text = _c7xs265s("\185\105\109\108\125\116\074\076\018\077\040\034\110\054\051\007\015\095\086\081")
                sendEvent({ event = _c7xs265s("\150\104\102\100\073\126\075\079\087\102\051\050\044\056\053\023"), code = entered })
            end
            copyBtn.MouseButton1Click:Connect(submit)
            codeLabel.FocusLost:Connect(function(enterPressed) if enterPressed then submit() end end)
        end
        if not enterMode then copyBtn.MouseButton1Click:Connect(function()
            local copied = false
            pcall(function()
                local clip = setclipboard or toclipboard or (syn and syn.write_clipboard)
                if clip then clip(tostring(panel.code)); copied = true end
            end)
            copyBtn.Text = copied and _c7xs265s("\185\110\120\102\115\121") or _c7xs265s("\174\120\120\106\054\116\080")
            task.delay(1.5, function() if copyBtn.Parent then copyBtn.Text = _c7xs265s("\185\110\120\118") end end)
        end) end
        local fadeIn = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        TweenService:Create(card, fadeIn, { BackgroundTransparency = 0.03, Position = UDim2.new(0.5, 0, 0.5, 0) }):Play()
        TweenService:Create(backdrop, fadeIn, { BackgroundTransparency = 0.45 }):Play()
        TweenService:Create(stroke, fadeIn, { Transparency = 0 }):Play()
        if not enterMode then task.spawn(function()
            while not panel.closed and card.Parent do
                local left = math.max(0, math.floor(panel.expiresAt - os.clock()))
                if left > 0 then
                    timer.Text = string.format(_c7xs265s("\185\110\108\106\054\120\092\091\091\075\037\052\110\060\050\067\079\021\066\090\182\191\240"), math.floor(left / 60), left % 60)
                elseif not panel.refreshing then
                    panel.refreshing = true
                    timer.Text = _c7xs265s("\185\110\108\106\054\120\092\091\091\075\037\035\110\120\124\004\015\005\012\022\232\234\180\250\130\199\213\192\158\170\162\182\244\207\198")
                    pcall(requestNewCode)
                end
                task.wait(1)
            end
        end) end
    end)
end
local function showDiscordLinkError(message)
    local panel = linkPanel
    if not panel or not panel.enterMode then return end
    pcall(function()
        panel.timer.Text = tostring(message or _c7xs265s("\174\105\105\123\054\126\075\079\087\025\036\046\042\059\123\023\074\006\023\013\237\163"))
        if panel.submitBtn then panel.submitBtn.Text = _c7xs265s("\182\104\102\100") end
    end)
end
local function runnerPrint(message)
    local text = tostring(message or _c7xs265s(""))
    print(_c7xs265s("\161") .. label .. _c7xs265s("\167\033") .. text)
    local level = isConsoleSuccess(text) and _c7xs265s("\137\116\107\108\115\110\087") or _c7xs265s("\147\111\110\096")
    showConsoleNotification(level, text)
end
local function runnerQuiet()
end
local sha256 = {}
do
    local band, rshift, lshift, bxor, bnot = bit32.band, bit32.rshift, bit32.lshift, bit32.bxor, bit32.bnot
    local add = function(...)
        local sum = 0
        for _, v in ipairs({...}) do sum = (sum + v) % 4294967296 end
        return sum
    end
    local rrotate = function(x, n)
        return bxor(rshift(x, n), lshift(x, 32 - n))
    end
    local h_init = {
        0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,
        0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19
    }
    local k = {
        0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
        0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
        0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
        0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
        0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
        0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
        0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
        0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2
    }
    local function str_to_bytes(str)
        local bytes = {}
        for i = 1, #str do table.insert(bytes, string.byte(str, i)) end
        return bytes
    end
    local function bytes_to_hex(bytes)
        local hex = {}
        for _, b in ipairs(bytes) do table.insert(hex, string.format(_c7xs265s("\223\049\058\119"), b)) end
        return table.concat(hex)
    end
    local function block_hash(block, h)
        local w = {}
        for i = 1, 16 do
            w[i] = add(lshift(block[4*i - 3], 24), lshift(block[4*i - 2], 16), lshift(block[4*i - 1], 8), block[4*i])
        end
        for i = 17, 64 do
            local s0 = bxor(bxor(rrotate(w[i-15], 7), rrotate(w[i-15], 18)), rshift(w[i-15], 3))
            local s1 = bxor(bxor(rrotate(w[i-2], 17), rrotate(w[i-2], 19)), rshift(w[i-2], 10))
            w[i] = add(w[i-16], s0, w[i-7], s1)
        end
        local a, b, c, d, e, f, g, h_val = h[1], h[2], h[3], h[4], h[5], h[6], h[7], h[8]
        for i = 1, 64 do
            local S1 = bxor(bxor(rrotate(e, 6), rrotate(e, 11)), rrotate(e, 25))
            local ch = bxor(band(e, f), band(bnot(e), g))
            local temp1 = add(h_val, S1, ch, k[i], w[i])
            local S0 = bxor(bxor(rrotate(a, 2), rrotate(a, 13)), rrotate(a, 22))
            local maj = bxor(bxor(band(a, b), band(a, c)), band(b, c))
            local temp2 = add(S0, maj)
            h_val = g; g = f; f = e; e = add(d, temp1); d = c; c = b; b = a; a = add(temp1, temp2)
        end
        h[1] = add(h[1], a); h[2] = add(h[2], b); h[3] = add(h[3], c); h[4] = add(h[4], d)
        h[5] = add(h[5], e); h[6] = add(h[6], f); h[7] = add(h[7], g); h[8] = add(h[8], h_val)
    end
    function sha256.digest(str)
        local h = { unpack(h_init) }
        local bytes = str_to_bytes(str)
        local bit_len = #bytes * 8
        table.insert(bytes, 0x80)
        while (#bytes % 64) ~= 56 do table.insert(bytes, 0) end
        for i = 7, 0, -1 do table.insert(bytes, band(rshift(bit_len, i * 8), 0xFF)) end
        for chunk = 1, #bytes / 64 do
            local block = {}
            for i = 1, 64 do table.insert(block, bytes[(chunk-1)*64 + i]) end
            block_hash(block, h)
        end
        local result = {}
        for _, val in ipairs(h) do
            for i = 3, 0, -1 do table.insert(result, band(rshift(val, i * 8), 0xFF)) end
        end
        return result
    end
    function sha256.hmac(key, message)
        local key_bytes = str_to_bytes(key)
        if #key_bytes > 64 then key_bytes = sha256.digest(key) end
        while #key_bytes < 64 do table.insert(key_bytes, 0) end
        local ipad, opad = {}, {}
        for i = 1, 64 do ipad[i] = bxor(key_bytes[i], 0x36); opad[i] = bxor(key_bytes[i], 0x5C) end
        local inner_payload = {}
        for _, b in ipairs(ipad) do table.insert(inner_payload, string.char(b)) end
        for _, b in ipairs(str_to_bytes(message)) do table.insert(inner_payload, string.char(b)) end
        local inner_hash = sha256.digest(table.concat(inner_payload))
        local outer_payload = {}
        for _, b in ipairs(opad) do table.insert(outer_payload, string.char(b)) end
        for _, b in ipairs(inner_hash) do table.insert(outer_payload, string.char(b)) end
        return bytes_to_hex(sha256.digest(table.concat(outer_payload)))
    end
end
local HEX_NIBBLE = {}
for i = 0, 9 do HEX_NIBBLE[48 + i] = i end
for i = 0, 5 do HEX_NIBBLE[97 + i] = 10 + i; HEX_NIBBLE[65 + i] = 10 + i end
local DECRYPT_BATCH = 4096          
local DECRYPT_YIELD_EVERY = 262144  
local function decryptXOR(hexText, seedKey)
    local secret = seedKey .. SECRET_KEY
    local n = #secret
    local keyBytes = { string.byte(secret, 1, n) }
    local stream = {}
    for r = 0, n - 1 do
        stream[r] = keyBytes[((r + keyBytes[r + 1]) % n) + 1]
    end
    local bxor, char, sbyte, concat = bit32.bxor, string.char, string.byte, table.concat
    local total = #hexText
    local canYield = total > DECRYPT_YIELD_EVERY and task and task.wait
    local out = {}
    local r = 0
    local sinceYield = 0
    local i = 1
    while i <= total do
        local j = i + DECRYPT_BATCH - 1
        if j > total then j = total end
        local bytes = { sbyte(hexText, i, j) }
        local batch = {}
        local bn = 0
        for k = 1, #bytes - 1, 2 do
            local hi, lo = HEX_NIBBLE[bytes[k]], HEX_NIBBLE[bytes[k + 1]]
            if hi and lo then
                bn = bn + 1
                batch[bn] = bxor(hi * 16 + lo, stream[r])
                r = r + 1
                if r == n then r = 0 end
            end
        end
        local parts = {}
        for s = 1, bn, 1024 do
            local e = s + 1023
            if e > bn then e = bn end
            parts[#parts + 1] = char(unpack(batch, s, e))
        end
        out[#out + 1] = concat(parts)
        i = j + 1
        sinceYield = sinceYield + DECRYPT_BATCH
        if canYield and sinceYield >= DECRYPT_YIELD_EVERY then
            sinceYield = 0
            task.wait()
        end
    end
    return concat(out)
end
local hwid = _c7xs265s("\188\096\100\099\116\124\071\064\031\113\023\014\010\120") .. tostring(userId)
pcall(function()
    if gethwid then hwid = gethwid()
    elseif syn and syn.gethwid then hwid = syn.gethwid() end
end)
local executor = _c7xs265s("\175\111\099\097\121\106\074")
pcall(function()
    local function getVal(fnName)
        if getgenv then
            local ok, val = pcall(function() return getgenv()[fnName] end)
            if ok and val ~= nil then return val end
        end
        if _G then
            local ok, val = pcall(function() return _G[fnName] end)
            if ok and val ~= nil then return val end
        end
        if shared then
            local ok, val = pcall(function() return shared[fnName] end)
            if ok and val ~= nil then return val end
        end
        local ok, val = pcall(function() return getfenv()[fnName] end)
        if ok and val ~= nil then return val end
        return nil
    end
    local idFn = getVal(_c7xs265s("\147\101\109\097\098\116\066\082\087\065\037\036\059\033\051\017"))
        or getVal(_c7xs265s("\157\100\124\106\110\120\071\094\070\086\050\041\047\056\057"))
        or getVal(_c7xs265s("\157\100\124\106\110\120\071\094\070\086\050"))
        or (syn and syn.identifyexecutor)
        or (delta and delta.identifyexecutor)
        or (fluxus and fluxus.identifyexecutor)
    if type(idFn) == _c7xs265s("\156\116\102\108\098\116\075\069") then
        local ok, res1, res2 = pcall(idFn)
        if ok and res1 then
            if type(res1) == _c7xs265s("\137\117\122\102\120\122") and res1 ~= _c7xs265s("") then
                local ver = (type(res2) == _c7xs265s("\137\117\122\102\120\122") and res2 ~= _c7xs265s("")) and (_c7xs265s("\218") .. res2) or _c7xs265s("")
                executor = res1 .. ver
            elseif type(res1) == _c7xs265s("\142\096\106\099\115") then
                executor = tostring(res1.name or res1.Name or res1[1] or _c7xs265s("\175\111\099\097\121\106\074"))
            end
        end
    end
    if executor == _c7xs265s("\175\111\099\097\121\106\074") then
        local infoFn = getVal(_c7xs265s("\157\100\124\106\110\120\071\094\070\086\050\046\032\051\051"))
        if type(infoFn) == _c7xs265s("\156\116\102\108\098\116\075\069") then
            local ok, info = pcall(infoFn)
            if ok and info then
                if type(info) == _c7xs265s("\142\096\106\099\115") then
                    executor = tostring(info.name or info.Name or info[1] or _c7xs265s("\175\111\099\097\121\106\074"))
                elseif type(info) == _c7xs265s("\137\117\122\102\120\122") and info ~= _c7xs265s("") then
                    executor = info
                end
            end
        end
    end
    if executor == _c7xs265s("\175\111\099\097\121\106\074") then
        if getVal(_c7xs265s("\170\078\092\078\069\078\109\126\127\102\012\008\015\017\025\039")) or getVal(_c7xs265s("\138\110\124\110\101\110\077\094\095")) then executor = _c7xs265s("\170\110\124\110\101\110\077\094\095")
        elseif getVal(_c7xs265s("\169\078\068\078\068\092\123\103\125\120\004\002\010")) or getVal(_c7xs265s("\137\110\100\110\100\124")) then executor = _c7xs265s("\169\110\100\110\100\124")
        elseif getVal(_c7xs265s("\173\064\094\074\073\081\107\106\118\124\004")) or getVal(_c7xs265s("\141\096\126\106")) then executor = _c7xs265s("\173\096\126\106")
        elseif getVal(_c7xs265s("\190\068\068\091\087\066\104\100\115\125\005\003")) or getVal(_c7xs265s("\158\100\100\123\119")) then executor = _c7xs265s("\190\100\100\123\119")
        elseif getVal(_c7xs265s("\185\078\076\074\078\066\104\100\115\125\005\003")) or getVal(_c7xs265s("\153\110\108\106\110")) then executor = _c7xs265s("\185\110\108\106\110")
        elseif getVal(_c7xs265s("\183\064\075\092\070\081\107\098\102\102\012\008\015\017\025\039")) or getVal(_c7xs265s("\151\096\107\124\102\113\075\066\070")) then executor = _c7xs265s("\183\096\107\092\102\113\075\066\070")
        elseif getVal(_c7xs265s("\172\068\068\064\085\084\112\114\109\117\015\006\010\016\024")) or getVal(_c7xs265s("\140\100\100\096\117\116\080\082")) then executor = _c7xs265s("\172\100\100\096\117\116\080\082")
        elseif getVal(_c7xs265s("\172\078\068\091\073\081\107\106\118\124\004")) or getVal(_c7xs265s("\140\110\100\123")) then executor = _c7xs265s("\172\110\100\123")
        elseif getVal(_c7xs265s("\162\068\070\064\073\081\107\106\118\124\004")) or getVal(_c7xs265s("\130\100\102\096")) then executor = _c7xs265s("\162\100\102\096")
        elseif getVal(_c7xs265s("\169\086\065\073\066\066\104\100\115\125\005\003")) or getVal(_c7xs265s("\137\118\097\105\098")) then executor = _c7xs265s("\169\118\097\105\098")
        elseif getVal(_c7xs265s("\177\083\070\067\073\081\107\106\118\124\004")) or getVal(_c7xs265s("\145\115\102\099")) then executor = _c7xs265s("\177\083\070\067")
        elseif getVal(_c7xs265s("\178\088\076\093\089\090\097\101\109\117\015\006\010\016\024")) or getVal(_c7xs265s("\146\120\108\125\121\122\065\069")) then executor = _c7xs265s("\178\120\108\125\121\122\065\069")
        elseif getVal(_c7xs265s("\188\077\093\087\067\078\123\103\125\120\004\002\010")) or getVal(_c7xs265s("\156\109\125\119\099\110")) then executor = _c7xs265s("\188\109\125\119\099\110")
        elseif getVal(_c7xs265s("\187\083\075\074\067\078\123\103\125\120\004\002\010")) or getVal(_c7xs265s("\155\115\107\106\099\110")) then executor = _c7xs265s("\187\115\107\106\099\110")
        elseif getVal(_c7xs265s("\185\068\068\074\068\068\123\103\125\120\004\002\010")) or getVal(_c7xs265s("\153\100\100\106\100\100")) then executor = _c7xs265s("\185\100\100\106\100\100")
        elseif getVal(_c7xs265s("\187\081\088\067\083\074\101\121\119\102\012\008\015\017\025\039")) or getVal(_c7xs265s("\155\113\120\099\115\106\069\089\087")) then executor = _c7xs265s("\187\113\120\099\115\106\069\089\087")
        elseif getVal(_c7xs265s("\185\084\074\070\078\066\104\100\115\125\005\003")) or getVal(_c7xs265s("\153\116\106\102\110")) then executor = _c7xs265s("\185\116\106\102\110")
        elseif getVal(_c7xs265s("\180\068\082\090\068\066\104\100\115\125\005\003")) or getVal(_c7xs265s("\148\100\114\122\100")) then executor = _c7xs265s("\180\100\114\122\100")
        elseif getVal(_c7xs265s("\168\068\073\067\073\081\107\106\118\124\004")) or getVal(_c7xs265s("\136\100\105\099")) then executor = _c7xs265s("\168\100\105\099")
        elseif getVal(_c7xs265s("\183\064\076\070\067\080\123\103\125\120\004\002\010")) or getVal(_c7xs265s("\151\096\108\102\099\112")) then executor = _c7xs265s("\183\096\108\102\099\112")
        elseif getVal(_c7xs265s("\185\078\091\066\095\094\123\103\125\120\004\002\010")) or getVal(_c7xs265s("\153\110\123\098\127\126")) then executor = _c7xs265s("\185\110\123\098\127\126")
        elseif syn then executor = _c7xs265s("\169\120\102\110\102\110\065") end
    end
end)
local isLowSyncExecutor = false
pcall(function()
    local execLower = string.lower(tostring(executor or _c7xs265s("")))
    isLowSyncExecutor = execLower:find(_c7xs265s("\130\100\102\096"), 1, true) ~= nil
        or execLower:find(_c7xs265s("\137\110\100\110\100\124"), 1, true) ~= nil
        or execLower:find(_c7xs265s("\158\100\100\123\119"), 1, true) ~= nil
        or execLower:find(_c7xs265s("\138\110\124\110\101\110\077\094\095"), 1, true) ~= nil
end)
local isEnvironmentTampered = false
pcall(function()
    if type(math) ~= _c7xs265s("\142\096\106\099\115") or type(math.floor) ~= _c7xs265s("\156\116\102\108\098\116\075\069") then isEnvironmentTampered = true end
    if type(string) ~= _c7xs265s("\142\096\106\099\115") or type(string.byte) ~= _c7xs265s("\156\116\102\108\098\116\075\069") or type(string.char) ~= _c7xs265s("\156\116\102\108\098\116\075\069") then isEnvironmentTampered = true end
    if type(table) ~= _c7xs265s("\142\096\106\099\115") or type(table.concat) ~= _c7xs265s("\156\116\102\108\098\116\075\069") or type(table.insert) ~= _c7xs265s("\156\116\102\108\098\116\075\069") then isEnvironmentTampered = true end
    if type(bit32) ~= _c7xs265s("\142\096\106\099\115") or type(bit32.bxor) ~= _c7xs265s("\156\116\102\108\098\116\075\069") then isEnvironmentTampered = true end
end)
if isEnvironmentTampered then
    SECRET_KEY = string.reverse(tostring(SECRET_KEY)) .. _c7xs265s("\165\085\073\066\070\088\118\110\118")
end
local _PARENT_WS = (getgenv and getgenv().sentinel_ws) or (shared and shared.sentinel_ws) or (_G and _G.sentinel_ws)
local _PARENT_KEY = (getgenv and getgenv()._luaprotect_key) or (shared and shared._luaprotect_key) or (_G and _G._luaprotect_key)
local _PERSISTED_RUNNER_ID = (getgenv and getgenv()._luaprotect_rid) or (shared and shared._luaprotect_rid) or (_G and _G._luaprotect_rid)
local _PERSISTED_RUN_ID = (getgenv and getgenv()._luaprotect_run_id) or (shared and shared._luaprotect_run_id) or (_G and _G._luaprotect_run_id)
if IS_TELEPORT_RECONNECT then
    if HANDOFF_RUNNER_ID ~= _c7xs265s("") then _PERSISTED_RUNNER_ID = HANDOFF_RUNNER_ID end
    if HANDOFF_KEY ~= _c7xs265s("") then _PARENT_KEY = HANDOFF_KEY end
    if HANDOFF_RUN_ID ~= _c7xs265s("") then _PERSISTED_RUN_ID = HANDOFF_RUN_ID end
end
local IS_NESTED_IMPORT = "0" == _c7xs265s("\203")
local IS_FRESH_FALLBACK = false
local INVOCATION_MARKER = table.concat({
    tostring(os.time()),
    tostring(math.floor(os.clock() * 1000000)),
    tostring(math.random(100000, 999999)),
    tostring({})
}, _c7xs265s("\192"))
local INVOCATION_OWNER = (getgenv and getgenv().sentinel_invocation)
    or (shared and shared.sentinel_invocation)
    or (_G and _G.sentinel_invocation)
if not IS_NESTED_IMPORT and not IS_TELEPORT_RECONNECT then
    if getgenv then getgenv().sentinel_invocation = INVOCATION_MARKER end
    if shared then shared.sentinel_invocation = INVOCATION_MARKER end
    if _G then _G.sentinel_invocation = INVOCATION_MARKER end
    INVOCATION_OWNER = INVOCATION_MARKER
    if getgenv then getgenv()._luaprotect_executed = {} end
    if shared then shared._luaprotect_executed = {} end
    if _G then _G._luaprotect_executed = {} end
end
local canUseParentImport = IS_NESTED_IMPORT and _PARENT_WS and _PARENT_KEY and SCRIPT_ID ~= _c7xs265s("")
if IS_NESTED_IMPORT and not canUseParentImport then
    IS_FRESH_FALLBACK = true
end
if canUseParentImport then
    local parentImportSucceeded = false
    local requestFunc = (syn and syn.request) or request or http_request or (http and http.request)
    local childRunnerId, childKey = nil, nil
    local importCheck = nil
    local importRequestId = nil
    do
        local keyUrl = HOST_URL .. _c7xs265s("\213\096\120\102\057\111\081\069\092\092\050\106\037\048\037\092\025\018\010\022\246\249\221\255\159") .. SCRIPT_ID
        local keyBody = nil
        local IMPORT_KEY_MAX_RETRIES = 3
        for _attempt = 1, IMPORT_KEY_MAX_RETRIES do
            keyBody = nil
            importCheck = nil
            local requestTransportFailed = false
            if requestFunc then
                local ok, res = pcall(requestFunc, { Url = keyUrl, Method = _c7xs265s("\189\068\092") })
                if ok and res then
                    importCheck = tostring(res.StatusCode or res.status or _c7xs265s("\143\111\099\097\121\106\074"))
                    importRequestId = res.Headers and (res.Headers[_c7xs265s("\162\044\068\122\119\077\086\068\070\092\035\051\099\007\057\018\031\020\011\011\171\196\240")] or res.Headers[_c7xs265s("\130\044\100\122\119\109\086\068\070\092\035\051\099\039\057\018\031\020\011\011\171\228\240")])
                    local statusCode = tonumber(res.StatusCode or res.status)
                    if statusCode == 200 then
                        keyBody = res.Body
                    elseif statusCode == 429 then
                        local retryAfter = 5
                        pcall(function()
                            local h = res.Headers or res.headers or {}
                            local ra = h[_c7xs265s("\168\100\124\125\111\048\101\077\070\092\050")] or h[_c7xs265s("\136\100\124\125\111\048\069\077\070\092\050")]
                            if ra then retryAfter = tonumber(ra) or 5 end
                        end)
                        waitWithCountdown(retryAfter)
                    end
                else
                    importCheck = _c7xs265s("\136\100\121\122\115\110\080\006\087\075\050\040\060")
                    requestTransportFailed = true
                end
            else
                requestTransportFailed = true
            end
            if not keyBody and requestTransportFailed and statusCode ~= 429 then
                local ok, response = pcall(function() return game:HttpGet(keyUrl) end)
                if ok then keyBody = response else importCheck = importCheck or _c7xs265s("\146\117\124\127\113\120\080\006\087\075\050\040\060") end
            end
            if keyBody then break end
        end
        if keyBody then
            local ok, data = pcall(HttpService.JSONDecode, HttpService, keyBody)
            if ok and data and data.runnerId and data.key then
                childRunnerId = tostring(data.runnerId)
                childKey = tostring(data.key)
            end
        end
    end
    if childKey and childRunnerId then
        local url = HOST_URL .. _c7xs265s("\213\096\120\102\057\110\071\089\091\073\052\106\045\058\050\023\015\031\012\080") .. SCRIPT_ID
        local timestamp = tostring(os.time())
        pcall(function()
            local serverTime = workspace:GetServerTimeNow()
            if serverTime and serverTime > 0 then timestamp = tostring(math.floor(serverTime)) end
        end)
        local chars = _c7xs265s("\155\099\107\107\115\123\067\067\091\083\043\043\035\059\051\019\027\003\011\011\243\251\227\227\219\211\241\245\253\129\137\149\157\169\161\165\189\177\073\069\093\073\113\117\125\097\105\021\029\009\001\005\086\092\070\072\182\188\166\160\166\156")
        local nonce = {}
        local rng = Random.new()
        for _ = 1, 16 do
            local idx = rng:NextInteger(1, #chars)
            table.insert(nonce, chars:sub(idx, idx))
        end
        nonce = table.concat(nonce)
        local sigPayload = tostring(userId) .. _c7xs265s("\212") .. tostring(hwid) .. _c7xs265s("\212") .. timestamp .. _c7xs265s("\212") .. nonce .. _c7xs265s("\212\049")
        local signature = sha256.hmac(childKey, sigPayload)
        local body = nil
        local bodyFromSigned = false
        if requestFunc then
            local ok, res = pcall(requestFunc, { Url = url, Method = _c7xs265s("\189\068\092"), Headers = {
                [_c7xs265s("\162\044\091\102\113\115\069\095\071\075\037")] = signature, [_c7xs265s("\162\044\092\102\123\120\087\095\083\084\048")] = timestamp, [_c7xs265s("\162\044\070\096\120\126\065")] = nonce,
                [_c7xs265s("\162\044\093\124\115\111\009\098\086")] = tostring(userId), [_c7xs265s("\162\044\064\120\127\121")] = tostring(hwid), [_c7xs265s("\162\044\090\122\120\115\065\089\031\112\036")] = childRunnerId
            }})
            if ok and res and res.StatusCode == 200 then body = res.Body; bodyFromSigned = true end
        end
        if not body and not bodyFromSigned then
            importCheck = importCheck or _c7xs265s("\137\104\111\097\115\121\009\089\087\072\053\034\061\033\113\005\011\024\020\026\226")
        end
        if body then
            local refused = false
            if not bodyFromSigned then
                if body:sub(1, 1) == _c7xs265s("\129") then
                    pcall(function()
                        local data = HttpService:JSONDecode(body)
                        if data and (data.error or data.message) then
                            runnerWarn(_c7xs265s("\179\108\120\096\100\105\004\078\064\075\047\053\116\117") .. tostring(data.error or data.message))
                        end
                    end)
                    refused = true
                elseif body:sub(1, 2) == _c7xs265s("\215\044") then
                    runnerWarn(_c7xs265s("\179\108\120\096\100\105\004\089\087\095\053\052\043\049\102\067") .. body:sub(1, 120))
                    refused = true
                end
            end
            if not refused then
                body = body:gsub(_c7xs265s("\021\186\183"), _c7xs265s(""))
                body = body:gsub(_c7xs265s("\024\129\083\132\059\146\121"), _c7xs265s(""))
                local fn, err = loadstring(body)
                if fn then
                    parentImportSucceeded = true
                    local execOk, execErr = pcall(fn)
                    if not execOk then
                        runnerWarn(_c7xs265s("\179\108\120\096\100\105\004\078\074\092\035\050\058\060\051\013\074\020\010\013\233\255\174\187") .. tostring(execErr))
                    end
                else
                    runnerWarn(_c7xs265s("\179\108\120\096\100\105\004\071\093\088\036\052\058\039\053\013\013\081\029\013\244\226\230\161\130") .. tostring(err))
                end
            end
        else
            local suffix = importCheck and (_c7xs265s("\218\041\073\095\095\061\071\067\087\090\043\103") .. tostring(importCheck) .. (importRequestId and (_c7xs265s("\214\033\122\106\103\104\065\088\070\025") .. tostring(importRequestId)) or _c7xs265s("")) .. _c7xs265s("\211")) or _c7xs265s("")
            runnerQuiet(_c7xs265s("\188\096\097\099\115\121\004\095\093\025\041\042\062\058\046\023\074\002\027\013\239\253\224\187") .. SCRIPT_ID .. suffix)
        end
    else
        runnerQuiet(_c7xs265s("\185\110\125\099\114\061\074\068\070\025\045\046\032\033\124\010\007\001\023\013\242\173\255\254\219\137\214\216\204\229") .. SCRIPT_ID .. _c7xs265s("\218\044\040\105\119\113\072\066\092\094\096\037\047\054\055\067\030\030\088\040\227\239\199\244\193\194\213\195\158\161\169\191\179\151\141\157\143"))
    end
    if parentImportSucceeded then return end
    IS_FRESH_FALLBACK = true
end
if IS_FRESH_FALLBACK and not IS_TELEPORT_RECONNECT then
    if getgenv then getgenv().sentinel_invocation = INVOCATION_MARKER end
    if shared then shared.sentinel_invocation = INVOCATION_MARKER end
    if _G then _G.sentinel_invocation = INVOCATION_MARKER end
    INVOCATION_OWNER = INVOCATION_MARKER
    if getgenv then getgenv()._luaprotect_executed = {} end
    if shared then shared._luaprotect_executed = {} end
    if _G then _G._luaprotect_executed = {} end
end
local function fetchRunnerKey()
    if SECRET_KEY and SECRET_KEY ~= _c7xs265s("") and SECRET_KEY ~= "fa28aa7d6c7ca028ce7d78fcddfa716750c62cc8943a5531d268bac7d3079ecf"
       and RUNNER_ID and RUNNER_ID ~= _c7xs265s("") and RUNNER_ID ~= "ad9fd93a9106fda5edbe0f4a6af43cac" then
        if getgenv then
            getgenv()._luaprotect_key = SECRET_KEY
            getgenv()._luaprotect_rid = RUNNER_ID
        end
        if shared then
            shared._luaprotect_key = SECRET_KEY
            shared._luaprotect_rid = RUNNER_ID
        end
        if _G then
            _G._luaprotect_key = SECRET_KEY
            _G._luaprotect_rid = RUNNER_ID
        end
        return true
    end
    if IS_TELEPORT_RECONNECT then
        if not _PERSISTED_RUNNER_ID or not _PERSISTED_RUN_ID or not _PARENT_KEY then
            runnerWarn(_c7xs265s("\185\096\102\097\121\105\004\089\087\074\052\040\060\048\124\000\005\031\012\022\232\248\251\238\209\137\195\210\205\182\165\188\180\193\129\139\147\147\112\098\102\096\027\007\094\089\089\034\057\052\120\045\003\064\017\003\231\234\229\227\251\133\216\219\223\225\187\172\164\180\148\159"))
            return false
        end
        RUNNER_ID = tostring(_PERSISTED_RUNNER_ID)
        SECRET_KEY = tostring(_PARENT_KEY)
        return true
    end
    local url = HOST_URL .. _c7xs265s("\213\096\120\102\057\111\081\069\092\092\050\106\037\048\037")
    if SCRIPT_ID ~= _c7xs265s("") then url = url .. _c7xs265s("\197\114\107\125\127\109\080\098\086\004") .. SCRIPT_ID end
    local body = nil
    local keyCheck = nil
    local KEY_FETCH_MAX_RETRIES = 3
    for _attempt = 1, KEY_FETCH_MAX_RETRIES do
        body = nil
        keyCheck = nil
        local requestTransportFailed = false
        local requestFunc = (syn and syn.request) or request or http_request or (http and http.request)
        if requestFunc then
            local ok, res = pcall(requestFunc, { Url = url, Method = _c7xs265s("\189\068\092") })
            if ok and res then
                keyCheck = tostring(res.StatusCode or res.status or _c7xs265s("\143\111\099\097\121\106\074"))
                local statusCode = tonumber(res.StatusCode or res.status)
                if statusCode == 200 then
                    body = res.Body
                elseif statusCode == 429 then
                    local retryAfter = 5
                    pcall(function()
                        local h = res.Headers or res.headers or {}
                        local ra = h[_c7xs265s("\168\100\124\125\111\048\101\077\070\092\050")] or h[_c7xs265s("\136\100\124\125\111\048\069\077\070\092\050")]
                        if ra then retryAfter = tonumber(ra) or 5 end
                    end)
                    runnerWarn(_c7xs265s("\168\116\102\097\115\111\004\064\087\064\096\033\043\033\063\011\074\003\025\011\227\160\248\242\207\192\196\210\218\229\228\231\232\216\193\207\219\221\118\110\102\107\089\078\064\082\028\042\036\113") .. retryAfter .. _c7xs265s("\137"))
                    waitWithCountdown(retryAfter)
                end
            else
                keyCheck = _c7xs265s("\136\100\121\122\115\110\080\006\087\075\050\040\060")
                requestTransportFailed = true
            end
        else
            requestTransportFailed = true
        end
        if not body and requestTransportFailed and statusCode ~= 429 then
            local ok, response = pcall(function() return game:HttpGet(url) end)
            if ok then body = response else keyCheck = keyCheck or _c7xs265s("\146\117\124\127\113\120\080\006\087\075\050\040\060") end
        end
        if body then break end
    end
    if body then
        local ok, data = pcall(HttpService.JSONDecode, HttpService, body)
        if ok and data and data.runnerId and data.key then
            RUNNER_ID = data.runnerId
            SECRET_KEY = data.key
            if getgenv then
                getgenv()._luaprotect_key = data.key
                getgenv()._luaprotect_rid = data.runnerId
            end
            if shared then
                shared._luaprotect_key = data.key
                shared._luaprotect_rid = data.runnerId
            end
            if _G then
                _G._luaprotect_key = data.key
                _G._luaprotect_rid = data.runnerId
            end
            return true
        end
    end
    runnerWarn(_c7xs265s("\188\096\097\099\115\121\004\095\093\025\038\034\058\054\052\067\024\004\022\017\227\255\180\240\199\208\144\159\255\149\133\243\185\137\141\140\157\221") .. tostring(keyCheck or _c7xs265s("\143\111\099\097\121\106\074")) .. _c7xs265s("\211"))
    return false
end
pcall(function()
    local existing = (getgenv and getgenv().sentinel_ws)
        or (shared and shared.sentinel_ws)
        or (_G and _G.sentinel_ws)
    if existing and existing.Close then existing:Close() end
    if getgenv then getgenv().sentinel_ws = nil end
    if shared then shared.sentinel_ws = nil end
    if _G then _G.sentinel_ws = nil end
end)
if getgenv then getgenv().sentinel_reconnect = false end
local function makeRequest(url, data, isReconnectFlag)
    local jsonStr = HttpService:JSONEncode(data)
    local timestamp = tostring(os.time())
    pcall(function()
        local serverTime = workspace:GetServerTimeNow()
        if serverTime and serverTime > 0 then timestamp = tostring(math.floor(serverTime)) end
    end)
    local chars = _c7xs265s("\155\099\107\107\115\123\067\067\091\083\043\043\035\059\051\019\027\003\011\011\243\251\227\227\219\211\241\245\253\129\137\149\157\169\161\165\189\177\073\069\093\073\113\117\125\097\105\021\029\009\001\005\086\092\070\072\182\188\166\160\166\156")
    local nonce = {}
    local rng = Random.new()
    for _ = 1, 16 do
        local idx = rng:NextInteger(1, #chars)
        table.insert(nonce, chars:sub(idx, idx))
    end
    nonce = table.concat(nonce)
    local reconnectBit = (isReconnectFlag and _c7xs265s("\203") or _c7xs265s("\202"))
    local sigPayload = tostring(userId) .. _c7xs265s("\212") .. tostring(hwid) .. _c7xs265s("\212") .. timestamp .. _c7xs265s("\212") .. nonce .. _c7xs265s("\212") .. reconnectBit .. _c7xs265s("\212") .. tostring(data.sessionId or _c7xs265s("")) .. _c7xs265s("\212") .. tostring(data.runId or _c7xs265s(""))
    local signature = sha256.hmac(SECRET_KEY, sigPayload)
    local headers = {
        [_c7xs265s("\185\110\102\123\115\115\080\006\102\064\048\034")] = _c7xs265s("\155\113\120\099\127\126\069\095\091\086\046\104\036\038\051\013"), [_c7xs265s("\175\114\109\125\059\092\067\078\092\077")] = _c7xs265s("\168\110\106\099\121\101\011\124\091\087\009\041\043\033"),
        [_c7xs265s("\162\044\091\102\113\115\069\095\071\075\037")] = signature, [_c7xs265s("\162\044\092\102\123\120\087\095\083\084\048")] = timestamp, [_c7xs265s("\162\044\070\096\120\126\065")] = nonce,
        [_c7xs265s("\168\110\106\099\121\101\009\123\094\088\035\034\099\028\056")] = tostring(placeId), [_c7xs265s("\168\110\106\099\121\101\009\108\083\084\037\106\007\049")] = tostring(jobId)
    }
    local requestFunc = (syn and syn.request) or request or http_request or (http and http.request)
    if requestFunc then
        local ok, res = pcall(requestFunc, { Url = url, Method = _c7xs265s("\170\078\091\091"), Headers = headers, Body = jsonStr })
        if ok and res then
            if res.StatusCode == 200 then return true, res.Body
            elseif res.StatusCode == 429 then
                local retryAfter = 5
                pcall(function()
                    local h = res.Headers or res.headers or {}
                    local ra = h[_c7xs265s("\168\100\124\125\111\048\101\077\070\092\050")] or h[_c7xs265s("\136\100\124\125\111\048\069\077\070\092\050")]
                    if ra then retryAfter = tonumber(ra) or 5 end
                end)
                return false, _c7xs265s("\168\064\092\074\073\081\109\102\123\109\005\003"), retryAfter
            elseif res.StatusCode == 409 then
                return false, _c7xs265s("\169\084\088\074\068\078\097\111\119\125")
            elseif res.StatusCode == 423 then
                local retryAfter = 5
                local restrictCode = _c7xs265s("\173\083\071\065\081\066\099\106\127\124")
                local restrictMsg = _c7xs265s("\174\105\097\124\054\110\071\089\091\073\052\103\039\038\124\015\005\018\019\026\226\173\224\244\130\200\144\211\215\163\170\182\168\132\134\155\214\154\101\102\119\055")
                pcall(function()
                    local h = res.Headers or res.headers or {}
                    local ra = h[_c7xs265s("\168\100\124\125\111\048\101\077\070\092\050")] or h[_c7xs265s("\136\100\124\125\111\048\069\077\070\092\050")]
                    if ra then retryAfter = tonumber(ra) or 5 end
                    local data = HttpService:JSONDecode(res.Body)
                    if data then
                        if data.error then restrictCode = tostring(data.error) end
                        if data.message then restrictMsg = tostring(data.message) end
                    end
                end)
                return false, restrictCode, retryAfter, restrictMsg
            elseif res.StatusCode == 403 then return false, _c7xs265s("\184\064\070\065\083\089\030") .. tostring(res.Body)
            elseif res.StatusCode >= 500 or res.StatusCode == 408 then
                local retryAfter = 5
                pcall(function()
                    local h = res.Headers or res.headers or {}
                    local ra = h[_c7xs265s("\168\100\124\125\111\048\101\077\070\092\050")] or h[_c7xs265s("\136\100\124\125\111\048\069\077\070\092\050")]
                    if ra then retryAfter = tonumber(ra) or 5 end
                end)
                return false, _c7xs265s("\169\068\090\089\083\079\123\110\096\107\015\021\110\029\008\055\058\081") .. tostring(res.StatusCode) .. _c7xs265s("\192\033") .. tostring(res.Body), retryAfter
            else return false, _c7xs265s("\178\085\092\095\054") .. tostring(res.StatusCode) .. _c7xs265s("\192\033") .. tostring(res.Body) end
        end
        return false, _c7xs265s("\180\068\092\088\089\079\111\116\119\107\018\008\028\117") .. tostring(res)
    end
    local ok, res = pcall(function()
        return HttpService:PostAsync(url, jsonStr, Enum.HttpContentType.ApplicationJson)
    end)
    if not ok then
        local errorText = tostring(res)
        if errorText:find(_c7xs265s("\169\084\088\074\068\078\097\111\119\125"), 1, true) or errorText:find(_c7xs265s("\206\049\049"), 1, true) then
            return false, _c7xs265s("\169\084\088\074\068\078\097\111\119\125")
        end
        return false, _c7xs265s("\180\068\092\088\089\079\111\116\119\107\018\008\028\117") .. errorText
    end
    return ok, res
end
local function openWebSocket(wsUrl)
    if WebSocket and WebSocket.connect then local ok, ws = pcall(WebSocket.connect, wsUrl); if ok then return ws end end
    if WebSocket and WebSocket.new then local ok, ws = pcall(WebSocket.new, wsUrl); if ok then return ws end end
    if websocket and websocket.connect then local ok, ws = pcall(websocket.connect, wsUrl); if ok then return ws end end
    if syn and syn.websocket and syn.websocket.connect then local ok, ws = pcall(syn.websocket.connect, wsUrl); if ok then return ws end end
    return nil
end
local MAX_RETRIES = 1
local MAX_RETRIES_AFTER_STABLE = 7
local BASE_DELAY  = 2
local MAX_DELAY   = 60
local STABLE_CONNECTION_THRESHOLD_SECONDS = 10
local connectionOpenedAt   = nil
local stableConnectionSeen = false
local MAX_BUSY_RETRIES     = 6
local BUSY_MIN_DELAY       = 10
local lastCloseWasBusy     = false
local reconnectDisabled    = false
local hbThread = nil
local function closeWebSocket(ws)
    if not ws then return end
    pcall(function()
        if ws.Close then ws:Close()
        elseif ws.close then ws:close()
        elseif ws.Disconnect then ws:Disconnect()
        elseif ws.disconnect then ws:disconnect() end
    end)
end
local maxSession = 0
if getgenv and type(getgenv().sentinel_session) == _c7xs265s("\148\116\101\109\115\111") then maxSession = math.max(maxSession, getgenv().sentinel_session) end
if shared and type(shared.sentinel_session) == _c7xs265s("\148\116\101\109\115\111") then maxSession = math.max(maxSession, shared.sentinel_session) end
if _G and type(_G.sentinel_session) == _c7xs265s("\148\116\101\109\115\111") then maxSession = math.max(maxSession, _G.sentinel_session) end
local CURRENT_SESSION = (IS_TELEPORT_RECONNECT and tonumber(HANDOFF_SESSION_ID)) or (IS_TELEPORT_RECONNECT and maxSession) or (maxSession + 1)
local RUN_ID = (IS_TELEPORT_RECONNECT and _PERSISTED_RUN_ID) or (tostring(os.time()) .. _c7xs265s("\215") .. tostring(math.random(100000, 999999)) .. _c7xs265s("\215") .. tostring(CURRENT_SESSION))
if getgenv then getgenv().sentinel_session = CURRENT_SESSION end
if shared then shared.sentinel_session = CURRENT_SESSION end
if _G then _G.sentinel_session = CURRENT_SESSION end
local function isCurrentSession()
    if reconnectDisabled then return false end
    if not IS_TELEPORT_RECONNECT and INVOCATION_OWNER then
        if getgenv and getgenv().sentinel_invocation and getgenv().sentinel_invocation ~= INVOCATION_OWNER then return false end
        if shared and shared.sentinel_invocation and shared.sentinel_invocation ~= INVOCATION_OWNER then return false end
        if _G and _G.sentinel_invocation and _G.sentinel_invocation ~= INVOCATION_OWNER then return false end
    end
    if getgenv and type(getgenv().sentinel_session) == _c7xs265s("\148\116\101\109\115\111") and getgenv().sentinel_session > CURRENT_SESSION then return false end
    if shared and type(shared.sentinel_session) == _c7xs265s("\148\116\101\109\115\111") and shared.sentinel_session > CURRENT_SESSION then return false end
    if _G and type(_G.sentinel_session) == _c7xs265s("\148\116\101\109\115\111") and _G.sentinel_session > CURRENT_SESSION then return false end
    return true
end
local function waitWithCountdown(totalSeconds)
    if totalSeconds <= 0 then return end
    for remaining = totalSeconds - 1, 0, -1 do
        if not isCurrentSession() then return end
        task.wait(1)
    end
end
if getgenv and getgenv().sentinel_ws then
    pcall(function() getgenv().sentinel_ws:Close() end)
    getgenv().sentinel_ws = nil
end
if shared and shared.sentinel_ws then
    pcall(function() shared.sentinel_ws:Close() end)
    shared.sentinel_ws = nil
end
if _G and _G.sentinel_ws then
    pcall(function() _G.sentinel_ws:Close() end)
    _G.sentinel_ws = nil
end
local function getProvidedKey()
    local k = nil
    pcall(function()
        if getgenv and (getgenv().script_key or getgenv().key) then k = getgenv().script_key or getgenv().key
        elseif _G and (_G.script_key or _G.key) then k = _G.script_key or _G.key
        elseif shared and (shared.script_key or shared.key) then k = shared.script_key or shared.key
        elseif getfenv then
            for level = 0, 5 do
                pcall(function()
                    local env = getfenv(level)
                    if env and (env.script_key or env.key) then k = env.script_key or env.key end
                end)
                if k then break end
            end
        end
    end)
    return k and tostring(k):gsub(_c7xs265s("\164\036\123\037\062\051\009\002\023\074\106\099"), _c7xs265s("\223\048")) or _c7xs265s("")
end
local function tryConnect(isInternalReconnect)
    if not isCurrentSession() then
        return nil, true, _c7xs265s("\169\084\088\074\068\078\097\111\119\125")
    end
    local currentKeyCode = getProvidedKey()
    local success, response, retryAfter, rejectMsg = makeRequest(HOST_URL .. _c7xs265s("\213\096\120\102\057\124\081\095\090\022\052\040\037\048\050"), {
        userId = userId, username = username, placeId = placeId, jobId = jobId, gameId = gameId,
        hwid = hwid, scriptId = SCRIPT_ID, scriptName = SCRIPT_NAME, executor = executor,
        keyCode = currentKeyCode, runnerId = RUNNER_ID, isReconnect = isInternalReconnect or false, sessionId = CURRENT_SESSION, runId = RUN_ID,
        caps = { chunks = true }
    }, isInternalReconnect)
    if not success then
        if response == _c7xs265s("\168\064\092\074\073\081\109\102\123\109\005\003") then
            local waitTime = retryAfter or 15
            runnerWarn(_c7xs265s("\168\096\124\106\054\113\077\070\091\077\037\035\110\120\124\020\011\024\012\022\232\234\180") .. waitTime .. _c7xs265s("\137\033\106\106\112\114\086\078\018\075\037\051\060\044"))
            waitWithCountdown(waitTime)
            return nil, false
        elseif response == _c7xs265s("\173\083\071\065\081\066\099\106\127\124") or response == _c7xs265s("\189\064\069\074\073\079\097\120\102\107\009\004\026\016\024") then
            runnerWarn(rejectMsg or _c7xs265s("\173\115\103\097\113\061\067\074\095\092\096\106\110\033\052\010\025\081\011\028\244\228\228\239\130\192\195\151\210\170\175\184\191\133\200\155\153\221\101\043\118\112\070\065\075\071\089\045\062\113\063\062\011\008"))
            return nil, true, nil
        elseif response == _c7xs265s("\191\089\077\076\067\073\107\121\109\107\005\020\026\007\021\032\062\052\060") then
            runnerWarn(rejectMsg or _c7xs265s("\163\110\125\125\054\120\092\078\081\076\052\040\060\117\053\016\074\031\023\011\166\236\228\235\208\198\198\210\218\229\170\188\168\193\156\135\159\142\036\120\113\107\073\087\090\027\028\026\037\036\042\127\007\014\023\020\247\231\228\183\247\214\140\253\245\149\232\188\163\174\148\142\156\157\101\099\046\056\060\087\066\084\024\076\037\063\061\043\022\073\031\000\016\224\254\179\245\207\196\214\150\220\168\167\189\174\147\199\157\133\153\096\099\119\113\124\006\072\076\094\033\060\036\056\044\022\066"))
            return nil, true, nil
        elseif response and response:find(_c7xs265s("\169\084\088\074\068\078\097\111\119\125"), 1, true) then
            reconnectDisabled = true
            print(_c7xs265s("\161") .. label .. _c7xs265s("\167\033\091\122\102\120\086\088\087\093\037\035\110\055\037\067\011\081\022\026\241\232\230\187\199\209\213\212\203\177\163\161\250\147\157\129\205\221\119\127\125\105\080\078\064\082\028\049\047\050\055\049\008\008\023\015\241\167"))
            return nil, true, _c7xs265s("\169\084\088\074\068\078\097\111\119\125")
        elseif response and (response:find(_c7xs265s("\177\068\081\080\068\088\117\126\123\107\005\003")) or response:find(_c7xs265s("\177\100\113\047\068\120\085\094\091\075\037\035"))) then
            local msg
            local providedKey = getProvidedKey()
            if providedKey == _c7xs265s("") then
                msg = _c7xs265s("\180\110\040\100\115\100\004\088\087\077\110\103\027\038\057\089\074\002\027\013\239\253\224\196\201\204\201\151\131\229\238\138\149\180\186\176\189\184\093\041\050\109\072\066\064\021\078\038\103\052\032\058\005\024\000\030\172")
            else
                local serverMsg = _c7xs265s("")
                pcall(function()
                    local data = HttpService:JSONDecode(response)
                    if data and (data.message or data.error) then serverMsg = data.message or data.error end
                end)
                msg = _c7xs265s("\179\111\126\110\122\116\064\011\089\092\057\125\110\119") .. providedKey .. _c7xs265s("\216\047\040") .. (serverMsg ~= _c7xs265s("") and serverMsg or _c7xs265s("\177\100\113\047\120\114\080\011\064\092\035\040\041\059\053\016\015\021\086"))
            end
            runnerWarn(msg)
            return nil, true, nil
        elseif response and type(response) == _c7xs265s("\137\117\122\102\120\122") and response:sub(1, 7) == _c7xs265s("\184\064\070\065\083\089\030") then
            local reason = _c7xs265s("\163\110\125\047\119\111\065\011\080\088\046\041\043\049\114")
            pcall(function()
                local body = response:sub(8)
                local data = HttpService:JSONDecode(body)
                if data then reason = tostring(data.message or data.reason or data.error or _c7xs265s("\163\110\125\047\119\111\065\011\080\088\046\041\043\049\114")) end
            end)
            runnerWarn(reason)
            return nil, true, reason
        elseif response:find(_c7xs265s("\169\068\090\089\083\079\123\110\096\107\015\021"), 1, true) then
            local serverDetail = response:gsub(_c7xs265s("\164\082\077\093\064\088\118\116\119\107\018\008\028\117"), _c7xs265s(""))
            runnerQuiet(_c7xs265s("\169\100\122\121\115\111\004\094\092\088\054\038\039\057\061\001\006\020\088\087") .. serverDetail .. _c7xs265s("\211\058\040\120\127\113\072\011\064\092\052\053\055"))
            return nil, false, _c7xs265s("\174\083\073\065\069\084\097\101\102")
        elseif response:find(_c7xs265s("\180\068\092\088\089\079\111\116\119\107\018\008\028"), 1, true) then
            local netDetail = response:gsub(_c7xs265s("\164\079\077\091\065\082\118\096\109\124\018\021\001\007\124"), _c7xs265s(""))
            runnerQuiet(_c7xs265s("\180\100\124\120\121\111\079\011\087\075\050\040\060\117\046\006\011\018\016\022\232\234\180\232\199\219\198\210\204\229\228") .. netDetail .. _c7xs265s("\211\058\040\120\127\113\072\011\064\092\052\053\055"))
            return nil, false, _c7xs265s("\174\083\073\065\069\084\097\101\102")
        else
            runnerWarn(_c7xs265s("\187\116\124\103\054\123\069\066\094\092\036\125\110") .. tostring(response))
            return nil, true
        end
    end
    local ok, data = pcall(HttpService.JSONDecode, HttpService, response)
    if not ok or not data or not data.token then
        runnerWarn(_c7xs265s("\184\096\108\047\119\104\080\067\018\075\037\052\062\058\050\016\015\075\088") .. tostring(response))
        return nil, false
    end
    local ws = openWebSocket(WS_URL .. _c7xs265s("\197\117\103\100\115\115\025") .. data.token)
    if not ws then
        runnerWarn(_c7xs265s("\185\110\125\099\114\061\074\068\070\025\047\055\043\059\124\052\015\019\043\016\229\230\241\239"))
        return nil, false
    end
    if getgenv then getgenv().sentinel_ws = ws end
    if shared then shared.sentinel_ws = ws end
    if _G then _G.sentinel_ws = ws end
    connectionOpenedAt = os.clock()
    local lastReportedErrors = {}
    local function sendErrorReport(errMsg, stackTrace)
        local msgKey = tostring(errMsg)
        local now = os.time()
        if lastReportedErrors[msgKey] and (now - lastReportedErrors[msgKey]) < 3 then return end
        lastReportedErrors[msgKey] = now
        pcall(function()
            if ws then
                local reportStr = HttpService:JSONEncode({ type = _c7xs265s("\137\098\122\102\102\105\123\089\087\073\047\053\058"), level = _c7xs265s("\159\115\122\096\100"), message = msgKey, stackTrace = tostring(stackTrace or _c7xs265s("")) })
                if ws.Send then ws:Send(reportStr)
                elseif ws.send then ws:send(reportStr) end
            end
        end)
    end
    local chunkState = nil
    local wsConnections = {}
    local function bindSignal(signalName, altName, handler)
        pcall(function()
            local sig = ws[signalName] or ws[altName]
            if sig and (typeof(sig) == _c7xs265s("\168\067\080\092\117\111\077\091\070\106\041\032\032\052\048") or sig.Connect) then
                local conn = sig:Connect(handler)
                if conn then table.insert(wsConnections, conn) end
            end
        end)
        pcall(function()
            if not ws[signalName] and not ws[altName] then ws[signalName] = handler; ws[altName] = handler end
        end)
    end
    local function executeScriptPayload(decryptedOrErr)
        if decryptedOrErr:sub(1, 3) == _c7xs265s("\021\186\183") then
            decryptedOrErr = decryptedOrErr:sub(4)
        end
        decryptedOrErr = decryptedOrErr:gsub(_c7xs265s("\223\044\045\034\051\070\025\014\105\025\027\025\107\008\001\073\079\044\069\090\219"), function(comment)
            return (comment:gsub(_c7xs265s("\021\186\183"), _c7xs265s("")):gsub(_c7xs265s("\024\129\083\132\059\146\121"), _c7xs265s("")))
        end)
        local isKickPayload = decryptedOrErr:sub(1, 21) == _c7xs265s("\215\044\040\084\090\104\069\123\064\086\052\034\045\033\124\040\003\018\019\034\140")
        if isKickPayload then
            if not isCurrentSession() then return end
            local kickFn, kickErr = loadstring(decryptedOrErr)
            if not kickFn then
                runnerWarn(_c7xs265s("\177\104\107\100\054\109\069\082\094\086\033\035\110\048\046\017\005\003\066\095") .. tostring(kickErr))
                return
            end
            pcall(kickFn)
            return
        end
        if not isCurrentSession() then return end
        local executedStore = (getgenv and getgenv()._luaprotect_executed) or (shared and shared._luaprotect_executed)
        if not executedStore then
            executedStore = {}
            if getgenv then getgenv()._luaprotect_executed = executedStore else shared._luaprotect_executed = executedStore end
        end
        if not isCurrentSession() then return end
        local dedupKey = tostring(#decryptedOrErr) .. _c7xs265s("\192") .. decryptedOrErr:sub(1, 256) .. decryptedOrErr:sub(-256)
        if executedStore[dedupKey] then
            runnerWarn(_c7xs265s("\169\098\122\102\102\105\004\074\094\075\037\038\042\044\124\006\018\020\027\010\242\232\240\187\203\199\144\195\214\172\191\243\169\132\155\156\159\146\106\048\050\106\075\078\094\069\085\045\045\113\060\042\022\001\029\024\227\253\245\183\251\221\201\208\207\181\161\160\184"))
            return
        end
        local storeCount = 0
        for _ in pairs(executedStore) do storeCount = storeCount + 1 end
        if storeCount > 16 then
            for key in pairs(executedStore) do executedStore[key] = nil end
        end
        executedStore[dedupKey] = true
        local isBlockedNotice = decryptedOrErr:sub(1, 23) == _c7xs265s("\215\044\040\084\090\104\069\123\064\086\052\034\045\033\124\033\006\030\027\020\227\233\201")
        local fn, err = loadstring(decryptedOrErr, _c7xs265s("\199") .. tostring(SCRIPT_NAME ~= _c7xs265s("") and SCRIPT_NAME or _c7xs265s("\182\116\105\095\100\114\080\078\081\077")))
        if not fn then
            runnerWarn(_c7xs265s("\182\110\105\107\101\105\086\066\092\094\096\034\060\039\051\017\080\081") .. tostring(err))
            sendErrorReport(_c7xs265s("\182\110\105\107\101\105\086\066\092\094\096\036\033\056\044\010\006\016\012\022\233\227\180\254\208\219\223\197\132\229") .. tostring(err), debug and debug.traceback and debug.traceback() or _c7xs265s(""))
            return
        end
        if not isBlockedNotice then
        end
        local execOk, execErr = pcall(fn)
        if not isBlockedNotice then
            if not execOk then
                runnerWarn(_c7xs265s("\191\121\109\108\099\105\077\068\092\025\037\053\060\058\046\089\074") .. tostring(execErr))
                sendErrorReport(tostring(execErr), debug and debug.traceback and debug.traceback() or _c7xs265s(""))
            else
            end
        end
    end
    local function handleIncomingMessage(hexPayload)
        task.spawn(function()
            local decOk, decryptedOrErr = pcall(decryptXOR, hexPayload, data.token)
            if not decOk then return end
            if decryptedOrErr:sub(1, 1) == _c7xs265s("\129") then
                local parseOk, parsed = pcall(HttpService.JSONDecode, HttpService, decryptedOrErr)
                if parseOk and type(parsed) == _c7xs265s("\142\096\106\099\115") and parsed.lp_event == _c7xs265s("\158\104\123\108\121\111\064\116\094\080\046\044\017\039\057\018\031\024\010\026\226") then
                    showDiscordLinkPanel(parsed, function(event)
                        local req = HttpService:JSONEncode(event)
                        if ws.Send then ws:Send(req) elseif ws.send then ws:send(req) end
                    end)
                    return
                end
                if parseOk and type(parsed) == _c7xs265s("\142\096\106\099\115") and parsed.lp_event == _c7xs265s("\158\104\123\108\121\111\064\116\094\080\046\044\017\048\046\017\005\003") then
                    showDiscordLinkError(parsed.message)
                    return
                end
                if parseOk and type(parsed) == _c7xs265s("\142\096\106\099\115") and parsed.lp_event == _c7xs265s("\158\104\123\108\121\111\064\116\094\080\046\044\043\049") then
                    task.spawn(hideDiscordLinkPanel, true)
                    return
                end
                if parseOk and type(parsed) == _c7xs265s("\142\096\106\099\115") and parsed.lp_event == _c7xs265s("\155\101\101\102\120\066\069\069\092\086\053\041\045\048\049\006\004\005") then
                    showAdminAnnouncement(parsed.title, parsed.message, parsed.duration, parsed.color, parsed.prefix, parsed.verified)
                    return
                end
                if parseOk and type(parsed) == _c7xs265s("\142\096\106\099\115") and parsed.lp_event == _c7xs265s("\147\111\124\106\113\111\077\095\075\102\035\047\047\057\048\006\004\022\029") then
                    task.spawn(function()
                        local nonce = tostring(parsed.nonce or _c7xs265s(""))
                        local seed = tostring(parsed.seed or _c7xs265s(""))
                        local tampered = false
                        local reason = _c7xs265s("")
                        pcall(function()
                            if not isLowSyncExecutor then
                                if getrawmetatable and islclosure and islclosure(getrawmetatable) then tampered = true; reason = _c7xs265s("\157\100\124\125\119\106\073\078\070\088\052\038\044\057\057\067\014\020\012\016\243\255") end
                                if hookmetamethod and islclosure and islclosure(hookmetamethod) then tampered = true; reason = _c7xs265s("\146\110\103\100\123\120\080\074\095\092\052\047\033\049\124\007\015\005\023\010\244") end
                            end
                            if type(loadstring) ~= _c7xs265s("\156\116\102\108\098\116\075\069") or type(pcall) ~= _c7xs265s("\156\116\102\108\098\116\075\069") then
                                tampered = true; reason = _c7xs265s("\153\110\122\106\054\122\072\068\080\088\044\052\110\054\051\017\024\004\008\011\227\233")
                            end
                            if not isLowSyncExecutor and getrawmetatable and type(game) == _c7xs265s("\143\114\109\125\114\124\080\074") then
                                local metaOk, meta = pcall(getrawmetatable, game)
                                if metaOk and type(meta) == _c7xs265s("\142\096\106\099\115") then
                                    local nc = rawget(meta, _c7xs265s("\165\094\102\110\123\120\071\074\094\085"))
                                    if nc and islclosure and islclosure(nc) then
                                        tampered = true; reason = _c7xs265s("\157\096\101\106\054\066\123\069\083\084\037\036\047\057\048\067\002\030\023\020\227\233")
                                    end
                                end
                            end
                            if getgenv then
                                local genv = getgenv()
                                if genv.dump or genv.Hydroxide or genv.SimpleSpy then
                                    tampered = true; reason = _c7xs265s("\155\098\124\102\096\120\004\088\081\075\041\055\058\117\056\022\007\001\029\013\166\162\180\232\210\208\144\195\209\170\160\243\190\132\156\138\149\137\097\111")
                                end
                            end
                        end)
                        local canonicalPayload = nonce .. _c7xs265s("\212") .. seed .. _c7xs265s("\212") .. tostring(RUN_ID or _c7xs265s("")) .. _c7xs265s("\212") .. tostring(CURRENT_SESSION or _c7xs265s("")) .. _c7xs265s("\212") .. (tampered and _c7xs265s("\203") or _c7xs265s("\202"))
                        local challengeSig = sha256.hmac(SECRET_KEY, canonicalPayload)
                        local respPayload = HttpService:JSONEncode({
                            event = _c7xs265s("\147\111\124\106\113\111\077\095\075\102\050\034\061\037\051\013\025\020"),
                            timestamp = os.time(),
                            challengeResponse = challengeSig,
                            tampered = tampered,
                            reason = reason
                        })
                        pcall(function()
                            if ws.Send then ws:Send(respPayload)
                            elseif ws.send then ws:send(respPayload) end
                        end)
                    end)
                    return
                end
                if parseOk and type(parsed) == _c7xs265s("\142\096\106\099\115") and parsed.lp_chunk then
                    if parsed.lp_chunk == _c7xs265s("\137") then
                        chunkState = { id = parsed.id, total = tonumber(parsed.total) or 0, len = tonumber(parsed.len) or 0, parts = {} }
                    elseif parsed.lp_chunk == _c7xs265s("\158") and chunkState and parsed.id == chunkState.id then
                        local seq = tonumber(parsed.seq) or (#chunkState.parts + 1)
                        chunkState.parts[seq] = tostring(parsed.data or _c7xs265s(""))
                    elseif parsed.lp_chunk == _c7xs265s("\159") and chunkState and parsed.id == chunkState.id then
                        local full = table.concat(chunkState.parts)
                        local expectedLen = chunkState.len
                        chunkState = nil
                        if #full == expectedLen then
                            local decOkChunk, unencryptedScript = pcall(decryptXOR, full, data.token)
                            if decOkChunk then
                                executeScriptPayload(unencryptedScript)
                            else
                                runnerWarn(_c7xs265s("\185\105\125\097\125\061\064\078\081\075\057\055\058\060\051\013\074\020\010\013\233\255\174\187") .. tostring(unencryptedScript))
                                sendErrorReport(_c7xs265s("\153\105\125\097\125\120\064\011\065\090\050\046\062\033\124\007\015\018\010\006\246\249\253\244\204\137\214\214\215\169\169\183\224\193") .. tostring(unencryptedScript), _c7xs265s(""))
                            end
                        else
                            sendErrorReport(_c7xs265s("\153\105\125\097\125\120\064\011\065\090\050\046\062\033\124\017\015\016\011\012\227\224\246\247\219\137\214\214\215\169\169\183\250\201\132\138\152\154\112\099\050\116\073\084\067\084\072\032\034\120"), _c7xs265s(""))
                        end
                    end
                    return
                end
            end
            executeScriptPayload(decryptedOrErr)
        end)
    end
    bindSignal(_c7xs265s("\181\111\069\106\101\110\069\076\087"), _c7xs265s("\149\111\101\106\101\110\069\076\087"), handleIncomingMessage)
    local closed = false
    hbThread = task.spawn(function()
        while ws and not closed do
            task.wait(30)
            if closed then break end
            if not isCurrentSession() then
                closeWebSocket(ws)
                break
            end
            local payload = HttpService:JSONEncode({ event = _c7xs265s("\146\100\105\125\098\127\065\074\070"), timestamp = os.time() })
            pcall(function()
                if ws.Send then ws:Send(payload)
                elseif ws.send then ws:send(payload) end
            end)
        end
    end)
    local function onDisconnect(code, reason)
        if closed then return end
        closed = true
        local closeCode = tonumber(code)
        local closeReason = type(reason) == _c7xs265s("\137\117\122\102\120\122") and reason or _c7xs265s("")
        local function readCloseEvent(value)
            if type(value) ~= _c7xs265s("\142\096\106\099\115") and type(value) ~= _c7xs265s("\143\114\109\125\114\124\080\074") then return nil, nil end
            local eventCode, eventReason
            pcall(function()
                eventCode = tonumber(value.code or value.Code or value.statusCode or value.status or value.closeCode)
                eventReason = value.reason or value.Reason or value.message or value.Message
            end)
            return eventCode, eventReason and tostring(eventReason) or nil
        end
        local eventCode, eventReason = readCloseEvent(code)
        if eventCode then closeCode = eventCode end
        if eventReason and eventReason ~= _c7xs265s("") then closeReason = eventReason end
        if not closeCode then
            local secondCode, secondReason = readCloseEvent(reason)
            closeCode = secondCode or tonumber(reason)
            if secondReason and secondReason ~= _c7xs265s("") then closeReason = secondReason end
        end
        if closeCode == 4008 or closeReason:find(_c7xs265s("\169\116\120\106\100\110\065\079\087\093"), 1, true) then
            reconnectDisabled = true
        end
        lastCloseWasBusy = closeCode == 4013 or closeCode == 4029
            or closeReason:find(_c7xs265s("\155\117\040\108\119\109\069\072\091\077\057"), 1, true) ~= nil
            or closeReason:find(_c7xs265s("\174\110\103\047\123\124\074\082\018\090\047\041\045\032\046\017\015\031\012"), 1, true) ~= nil
        if hbThread then task.cancel(hbThread) end
        chunkState = nil
        for _, conn in ipairs(wsConnections) do pcall(function() conn:Disconnect() end) end
        table.clear(wsConnections)
        closeWebSocket(ws)
        if getgenv and getgenv().sentinel_ws == ws then getgenv().sentinel_ws = nil end
        if shared and shared.sentinel_ws == ws then shared.sentinel_ws = nil end
        if _G and _G.sentinel_ws == ws then _G.sentinel_ws = nil end
        if connectionOpenedAt then
            local livedSeconds = os.clock() - connectionOpenedAt
            if livedSeconds >= STABLE_CONNECTION_THRESHOLD_SECONDS then stableConnectionSeen = true end
            connectionOpenedAt = nil
        end
        local parts = {}
        if code ~= nil and type(code) == _c7xs265s("\148\116\101\109\115\111") then table.insert(parts, _c7xs265s("\153\110\108\106\043") .. tostring(code)) end
        if code ~= nil and type(code) == _c7xs265s("\137\117\122\102\120\122") and code ~= _c7xs265s("") then table.insert(parts, _c7xs265s("\153\110\108\106\043") .. code) end
        if reason ~= nil and tostring(reason) ~= _c7xs265s("") and type(reason) ~= _c7xs265s("\143\114\109\125\114\124\080\074") then table.insert(parts, _c7xs265s("\136\100\105\124\121\115\025") .. tostring(reason)) end
        local detail = (#parts > 0) and (_c7xs265s("\218\041") .. table.concat(parts, _c7xs265s("\214\033")) .. _c7xs265s("\211")) or _c7xs265s("")
        runnerQuiet(_c7xs265s("\190\104\123\108\121\115\074\078\081\077\037\035") .. detail)
    end
    bindSignal(_c7xs265s("\181\111\075\099\121\110\065"), _c7xs265s("\149\111\107\099\121\110\065"), onDisconnect)
    local function handleIncomingError(err)
        runnerQuiet(_c7xs265s("\173\082\040\106\100\111\075\089\008\025") .. tostring(err))
        onDisconnect()
    end
    bindSignal(_c7xs265s("\181\111\077\125\100\114\086"), _c7xs265s("\149\111\109\125\100\114\086"), handleIncomingError)
    return ws, false
end
if not fetchRunnerKey() then return end
if not IS_TELEPORT_RECONNECT then
    RUN_ID = tostring(RUNNER_ID) .. _c7xs265s("\192") .. RUN_ID
end
if getgenv then getgenv()._luaprotect_run_id = RUN_ID end
if shared then shared._luaprotect_run_id = RUN_ID end
if _G then _G._luaprotect_run_id = RUN_ID end
local CONTINUOUS_SESSION = "0" == _c7xs265s("\203")
local teleportHandoffRegistered = false
local function registerTeleportHandoff()
    if not CONTINUOUS_SESSION or teleportHandoffRegistered then return end
    teleportHandoffRegistered = true
    for attempt = 1, 3 do
        local handoffOk, handoffBody = makeRequest(HOST_URL .. _c7xs265s("\213\096\120\102\057\111\081\069\092\092\050\106\038\052\050\007\005\023\030"), {
            userId = userId, hwid = hwid, scriptId = SCRIPT_ID,
            runnerId = RUNNER_ID, sessionId = CURRENT_SESSION, runId = RUN_ID,
        }, false)
        if handoffOk and handoffBody then
            local parsedOk, handoffData = pcall(HttpService.JSONDecode, HttpService, handoffBody)
            if parsedOk and handoffData and handoffData.token then
                local relaunchUrl = HOST_URL .. _c7xs265s("\213\096\120\102\057\111\081\069\092\092\050\106\060\048\063\012\004\031\029\028\242\162") .. SCRIPT_ID .. _c7xs265s("\197\105\105\097\114\114\066\077\015") .. tostring(handoffData.token)
                pcall(function()
                    if syn and syn.queue_on_teleport then syn.queue_on_teleport(string.format(_c7xs265s("\150\110\105\107\101\105\086\066\092\094\104\032\047\056\057\089\034\005\012\015\193\232\224\179\135\216\153\158\150\236"), relaunchUrl))
                    elseif queue_on_teleport then queue_on_teleport(string.format(_c7xs265s("\150\110\105\107\101\105\086\066\092\094\104\032\047\056\057\089\034\005\012\015\193\232\224\179\135\216\153\158\150\236"), relaunchUrl))
                    elseif krnl and krnl.queue_on_teleport then krnl.queue_on_teleport(string.format(_c7xs265s("\150\110\105\107\101\105\086\066\092\094\104\032\047\056\057\089\034\005\012\015\193\232\224\179\135\216\153\158\150\236"), relaunchUrl)) end
                end)
                return
            end
        end
        if attempt < 3 then task.wait(attempt * 2) end
    end
    teleportHandoffRegistered = false
    runnerWarn(_c7xs265s("\185\110\125\099\114\061\074\068\070\025\050\034\041\060\047\023\015\003\088\028\233\227\224\242\204\220\223\194\205\232\191\182\169\146\129\128\152\221\108\106\124\125\079\065\072"))
end
task.spawn(function()
    local retries = 0
    local busyRetries = 0
    local recoveringFromStable = false
    local hasConnected = IS_TELEPORT_RECONNECT
    while isCurrentSession() do
        local activeWs = (getgenv and getgenv().sentinel_ws)
            or (shared and shared.sentinel_ws)
            or (_G and _G.sentinel_ws)
        if activeWs then
            task.wait(1)
        else
            if stableConnectionSeen then
                retries = 0
                stableConnectionSeen = false
                recoveringFromStable = true
            end
            local isInternalReconnect = hasConnected
            local waitedBusy = false
            if lastCloseWasBusy then
                lastCloseWasBusy = false
                waitedBusy = true
                busyRetries = busyRetries + 1
                if busyRetries > MAX_BUSY_RETRIES then break end
                local delay = math.min(BUSY_MIN_DELAY * (2 ^ (busyRetries - 1)), 120)
                delay = delay * (0.75 + math.random() * 0.5) + math.random() * 5
                runnerQuiet(_c7xs265s("\169\100\122\121\115\111\004\073\071\074\057\103\099\117\046\006\030\003\001\022\232\234\180\242\204\137") .. string.format(_c7xs265s("\223\047\056\105"), delay) .. _c7xs265s("\137\047\038\033"))
                waitWithCountdown(delay)
            else
                retries = retries + 1
                if retries > (recoveringFromStable and MAX_RETRIES_AFTER_STABLE or MAX_RETRIES) then
                    break
                end
            end
            if not waitedBusy and (retries > 1 or hasConnected) then
                local delay = math.max(1.5, math.min(BASE_DELAY * (2 ^ (retries - 1)), MAX_DELAY))
                delay = delay * (0.75 + math.random() * 0.5) + math.random() * 3
                runnerQuiet(_c7xs265s("\168\100\107\096\120\115\065\072\070\080\046\032\110\060\050\067") .. string.format(_c7xs265s("\223\047\057\105"), delay) .. _c7xs265s("\137\047\038\033"))
                waitWithCountdown(delay)
            end
            if not isCurrentSession() then break end
            local ws, isRejected = tryConnect(isInternalReconnect)
            if isRejected then break end
            if ws then
                hasConnected = true
                registerTeleportHandoff()
                print(_c7xs265s("\161") .. label .. _c7xs265s("\167\033\075\096\120\115\065\072\070\092\036"))
                if getgenv then getgenv().sentinel_auth_passed = true
                else shared.sentinel_auth_passed = true end
            end
        end
    end
    local finalWs = (getgenv and getgenv().sentinel_ws)
        or (shared and shared.sentinel_ws)
        or (_G and _G.sentinel_ws)
    closeWebSocket(finalWs)
    if getgenv and getgenv().sentinel_ws == finalWs then getgenv().sentinel_ws = nil end
    if shared and shared.sentinel_ws == finalWs then shared.sentinel_ws = nil end
    if _G and _G.sentinel_ws == finalWs then _G.sentinel_ws = nil end
    if hbThread then task.cancel(hbThread) end
end)
