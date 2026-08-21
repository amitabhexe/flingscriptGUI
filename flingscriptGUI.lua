--// Amitabh Dalal - Troller //--
-- Stable Fling / Chat-Spam utility GUI.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local localPlayer = Players.LocalPlayer
local GUI_ID = "AmitabhDalalTroller"
local GUI_TITLE = "Amitabh Dalal - Troller"
local ENV_KEY = "AmitabhDalalTrollerUnload"
local env = (getgenv and getgenv()) or _G

-- Full duplicate prevention: unload the previous copy, not just its GUI.
pcall(function()
    local previousUnload = env[ENV_KEY]
    if type(previousUnload) == "function" then
        previousUnload()
    end
end)

pcall(function()
    local coreGui = game:GetService("CoreGui")
    local existing = coreGui:FindFirstChild(GUI_ID)
    if existing then
        existing:Destroy()
    end
end)

local scriptAlive = true
local flingActive = false
local flingLoopRunning = false
local hiddenfling = false
local AntiFlingEnabled = false -- requested OFF by default
local AntiKillPartsEnabled = false
local processedPlayers = {}
local currentInput = "all"
local SteppedConnection = nil
local isNoclipEnabled = false
local flingMode = 1
local antiKillLoopRunning = false
local antiKillModifiedParts = {}
local antiFlingPlayerConnections = {}
local antiFlingModifiedParts = {}
local antiAFKEnabled = true
local antiAFKConnection = nil
local chatSpamActive = false
local chatSpamLoopRunning = false
local chatSpamGeneration = 0
local ignoreFriendsEnabled = false

local selectedTargets = {}
local selectedIgnored = {}
local persistentTargets = {}

-- Performance caches (non-UI). These are invalidated only when target state
-- or the server population changes instead of being rebuilt every fling tick.
local targetCache = {}
local targetCacheDirty = true
local cachedTargetInput = ""
local cachedIgnoreText = ""
local cachedIgnoreExact = {}
local cachedIgnorePartial = {}
local friendCache = {}
local friendCacheTime = {}

local uiConnections = {}
local messageEditorConnections = {}
local playerRowConnections = {}

local function bind(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(uiConnections, connection)
    return connection
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = GUI_ID
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
screenGui.DisplayOrder = 1000
screenGui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(360, 640)
frame.Position = UDim2.new(0.5, -180, 0.5, -320)
frame.BackgroundColor3 = Color3.fromRGB(29, 29, 29)
frame.BackgroundTransparency = 0.03
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 11)

local stroke = Instance.new("UIStroke")
stroke.Thickness = 1.5
stroke.Transparency = 0.25
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -72, 0, 28)
title.Position = UDim2.fromOffset(36, 6)
title.BackgroundTransparency = 1
title.Text = GUI_TITLE
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextTruncate = Enum.TextTruncate.AtEnd
title.Parent = frame

local sectionLabel = Instance.new("TextLabel")
sectionLabel.Size = UDim2.new(1, -20, 0, 16)
sectionLabel.Position = UDim2.fromOffset(10, 89)
sectionLabel.BackgroundTransparency = 1
sectionLabel.Text = "FLING"
sectionLabel.TextColor3 = Color3.fromRGB(155, 155, 155)
sectionLabel.Font = Enum.Font.GothamSemibold
sectionLabel.TextSize = 10
sectionLabel.TextXAlignment = Enum.TextXAlignment.Left
sectionLabel.Parent = frame

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.fromOffset(24, 24)
minimizeBtn.Position = UDim2.fromOffset(6, 6)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
minimizeBtn.Text = "−"
minimizeBtn.TextColor3 = Color3.new(1, 1, 1)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 17
minimizeBtn.Parent = frame
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 5)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(24, 24)
closeBtn.Position = UDim2.new(1, -30, 0, 6)
closeBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.Parent = frame
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)

local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, -20, 0, 34)
tabBar.Position = UDim2.fromOffset(10, 47)
tabBar.BackgroundTransparency = 1
tabBar.Parent = frame

local flingTab = Instance.new("TextButton")
flingTab.Size = UDim2.new(0.5, -4, 1, 0)
flingTab.BackgroundColor3 = Color3.fromRGB(80, 20, 20)
flingTab.Text = "FLING"
flingTab.TextColor3 = Color3.new(1, 1, 1)
flingTab.Font = Enum.Font.GothamBold
flingTab.TextSize = 13
flingTab.Parent = tabBar
Instance.new("UICorner", flingTab).CornerRadius = UDim.new(0, 6)

local spamTab = Instance.new("TextButton")
spamTab.Size = UDim2.new(0.5, -4, 1, 0)
spamTab.Position = UDim2.new(0.5, 4, 0, 0)
spamTab.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
spamTab.Text = "CHAT-SPAM"
spamTab.TextColor3 = Color3.new(1, 1, 1)
spamTab.Font = Enum.Font.GothamBold
spamTab.TextSize = 13
spamTab.Parent = tabBar
Instance.new("UICorner", spamTab).CornerRadius = UDim.new(0, 6)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -20, 1, -112)
content.Position = UDim2.fromOffset(10, 94)
content.BackgroundTransparency = 1
content.Parent = frame

local flingPage = Instance.new("Frame")
flingPage.Size = UDim2.fromScale(1, 1)
flingPage.BackgroundTransparency = 1
flingPage.Parent = content

local spamPage = Instance.new("Frame")
spamPage.Size = UDim2.fromScale(1, 1)
spamPage.BackgroundTransparency = 1
spamPage.Visible = false
spamPage.Parent = content

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -20, 0, 17)
statusLabel.Position = UDim2.fromOffset(10, 615)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Status: Ready"
statusLabel.TextColor3 = Color3.fromRGB(175, 175, 175)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 10
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
statusLabel.Parent = frame

local function makeBox(parent, y, placeholder, text)
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, 0, 0, 32)
    box.Position = UDim2.fromOffset(0, y)
    box.BackgroundColor3 = Color3.fromRGB(23, 23, 23)
    box.TextColor3 = Color3.new(1, 1, 1)
    box.PlaceholderColor3 = Color3.fromRGB(125, 125, 125)
    box.PlaceholderText = placeholder
    box.ClearTextOnFocus = false
    box.Text = text or ""
    box.TextSize = 13
    box.Font = Enum.Font.Code
    box.Parent = parent
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
    return box
end

local function makeButton(parent, y, text)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.Position = UDim2.fromOffset(0, y)
    btn.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    btn.Text = text
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.AutoButtonColor = true
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    return btn
end

-- Fling page
local inputBox = makeBox(flingPage, 0, "Target: all / nonfriends / username", "all")
inputBox.TextSize = 12

local ignoreBox = makeBox(flingPage, 38, "Ignore names, commas; use = for exact", "")
ignoreBox.TextSize = 11

local targetStatusCard = Instance.new("TextLabel")
targetStatusCard.Size = UDim2.new(1, 0, 0, 56)
targetStatusCard.Position = UDim2.fromOffset(0, 76)
targetStatusCard.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
targetStatusCard.TextColor3 = Color3.fromRGB(205, 205, 205)
targetStatusCard.Font = Enum.Font.Gotham
targetStatusCard.TextSize = 10
targetStatusCard.TextWrapped = true
targetStatusCard.TextXAlignment = Enum.TextXAlignment.Left
targetStatusCard.TextYAlignment = Enum.TextYAlignment.Center
targetStatusCard.Parent = flingPage
Instance.new("UICorner", targetStatusCard).CornerRadius = UDim.new(0, 7)

local selectorBar = Instance.new("Frame")
selectorBar.Size = UDim2.new(1, 0, 0, 34)
selectorBar.Position = UDim2.fromOffset(0, 141)
selectorBar.BackgroundTransparency = 1
selectorBar.Parent = flingPage

local targetSelectorTab = makeButton(selectorBar, 0, "TARGETS  ▼")
targetSelectorTab.Size = UDim2.new(0.34, -4, 1, 0)
targetSelectorTab.BackgroundColor3 = Color3.fromRGB(80, 20, 20)

local ignoreSelectorTab = makeButton(selectorBar, 0, "IGNORE  ▼")
ignoreSelectorTab.Size = UDim2.new(0.34, -4, 1, 0)
ignoreSelectorTab.Position = UDim2.new(0.34, 2, 0, 0)

local selectorClearBtn = makeButton(selectorBar, 0, "CLEAR")
selectorClearBtn.Size = UDim2.new(0.32, -4, 1, 0)
selectorClearBtn.Position = UDim2.new(0.68, 2, 0, 0)

local selectorDrop = Instance.new("Frame")
selectorDrop.Size = UDim2.new(1, 0, 0, 214)
selectorDrop.Position = UDim2.fromOffset(0, 180)
selectorDrop.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
selectorDrop.BorderSizePixel = 0
selectorDrop.Visible = false
selectorDrop.Active = false
selectorDrop.ZIndex = 100
selectorDrop.Parent = flingPage
Instance.new("UICorner", selectorDrop).CornerRadius = UDim.new(0, 8)

local selectorDropStroke = Instance.new("UIStroke")
selectorDropStroke.Thickness = 1
selectorDropStroke.Transparency = 0.35
selectorDropStroke.ZIndex = 101
selectorDropStroke.Parent = selectorDrop

local selectorHeader = Instance.new("TextLabel")
selectorHeader.Size = UDim2.new(1, -12, 0, 18)
selectorHeader.Position = UDim2.fromOffset(6, 5)
selectorHeader.BackgroundTransparency = 1
selectorHeader.Text = "TARGET PLAYERS"
selectorHeader.TextColor3 = Color3.fromRGB(220, 220, 220)
selectorHeader.Font = Enum.Font.GothamSemibold
selectorHeader.TextSize = 9
selectorHeader.TextXAlignment = Enum.TextXAlignment.Left
selectorHeader.ZIndex = 102
selectorHeader.Parent = selectorDrop

local selectorSearch = makeBox(selectorDrop, 0, "Search active players...", "")
selectorSearch.Size = UDim2.new(1, -12, 0, 28)
selectorSearch.Position = UDim2.fromOffset(6, 27)
selectorSearch.TextSize = 11
selectorSearch.ZIndex = 102

local playerScroll = Instance.new("ScrollingFrame")
playerScroll.Size = UDim2.new(1, -12, 0, 150)
playerScroll.Position = UDim2.fromOffset(6, 60)
playerScroll.BackgroundColor3 = Color3.fromRGB(27, 27, 27)
playerScroll.BorderSizePixel = 0
playerScroll.ScrollBarThickness = 4
playerScroll.CanvasSize = UDim2.fromOffset(0, 0)
playerScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
playerScroll.Active = true
playerScroll.ZIndex = 102
playerScroll.Parent = selectorDrop
Instance.new("UICorner", playerScroll).CornerRadius = UDim.new(0, 6)

local playerLayout = Instance.new("UIListLayout")
playerLayout.Padding = UDim.new(0, 3)
playerLayout.SortOrder = Enum.SortOrder.LayoutOrder
playerLayout.Parent = playerScroll

local ignoreFriendsBtn = makeButton(flingPage, 176, "Ignore Friends: OFF")

local selectedInfoLabel = Instance.new("TextLabel")
selectedInfoLabel.Size = UDim2.new(1, 0, 0, 18)
selectedInfoLabel.Position = UDim2.fromOffset(0, 212)
selectedInfoLabel.BackgroundTransparency = 1
selectedInfoLabel.Text = "Selected targets: 0  •  Selected ignores: 0"
selectedInfoLabel.TextColor3 = Color3.fromRGB(145, 145, 145)
selectedInfoLabel.Font = Enum.Font.Gotham
selectedInfoLabel.TextSize = 9
selectedInfoLabel.TextXAlignment = Enum.TextXAlignment.Left
selectedInfoLabel.Parent = flingPage

local actionsLabel = Instance.new("TextLabel")
actionsLabel.Size = UDim2.new(1, 0, 0, 14)
actionsLabel.Position = UDim2.fromOffset(0, 236)
actionsLabel.BackgroundTransparency = 1
actionsLabel.Text = "ACTIONS"
actionsLabel.TextColor3 = Color3.fromRGB(155, 155, 155)
actionsLabel.Font = Enum.Font.GothamSemibold
actionsLabel.TextSize = 9
actionsLabel.TextXAlignment = Enum.TextXAlignment.Left
actionsLabel.Parent = flingPage

local modeContainer = Instance.new("Frame")
modeContainer.Size = UDim2.new(1, 0, 0, 34)
modeContainer.Position = UDim2.fromOffset(0, 252)
modeContainer.BackgroundTransparency = 1
modeContainer.Parent = flingPage

local toggleBtnMode = makeButton(modeContainer, 0, "MODE 1")
toggleBtnMode.Size = UDim2.new(0.27, -4, 1, 0)

local toggleBtnMain = makeButton(modeContainer, 0, "FLING  •  OFF")
toggleBtnMain.Size = UDim2.new(0.73, -4, 1, 0)
toggleBtnMain.Position = UDim2.new(0.27, 2, 0, 0)

local toolsLabel = Instance.new("TextLabel")
toolsLabel.Size = UDim2.new(1, 0, 0, 14)
toolsLabel.Position = UDim2.fromOffset(0, 298)
toolsLabel.BackgroundTransparency = 1
toolsLabel.Text = "TOOLS / PROTECTION"
toolsLabel.TextColor3 = Color3.fromRGB(155, 155, 155)
toolsLabel.Font = Enum.Font.GothamSemibold
toolsLabel.TextSize = 9
toolsLabel.TextXAlignment = Enum.TextXAlignment.Left
toolsLabel.Parent = flingPage

local touchFlingBtn = makeButton(flingPage, 317, "Touch Fling: OFF")
local antiFlingBtn = makeButton(flingPage, 353, "Anti Fling: OFF")
local antiKillBtn = makeButton(flingPage, 389, "Anti Kill Parts: ON")
local loadBtn = makeButton(flingPage, 425, "Noclip: OFF")
local antiAFKBtn = makeButton(flingPage, 461, "Anti-AFK: ON")

-- Chat-spam page
local spamTargetBox = makeBox(spamPage, 0, "Target name...", "")
local spamIntervalBox = makeBox(spamPage, 40, "Delay (seconds)", "3.5")
local spamToggleBtn = makeButton(spamPage, 80, "START SPAM")

local fixedSpamMessage = "SCRIPT BY AMITABH DALAL=====================================================DALAL ON TOP"

local fixedMessageTitle = Instance.new("TextLabel")
fixedMessageTitle.Size = UDim2.new(1, 0, 0, 18)
fixedMessageTitle.Position = UDim2.fromOffset(0, 122)
fixedMessageTitle.BackgroundTransparency = 1
fixedMessageTitle.Text = "FIXED MESSAGE  •  LOCKED"
fixedMessageTitle.TextColor3 = Color3.fromRGB(170, 170, 170)
fixedMessageTitle.Font = Enum.Font.GothamSemibold
fixedMessageTitle.TextSize = 10
fixedMessageTitle.TextXAlignment = Enum.TextXAlignment.Left
fixedMessageTitle.Parent = spamPage

local fixedMessageBox = Instance.new("TextLabel")
fixedMessageBox.Size = UDim2.new(1, 0, 0, 54)
fixedMessageBox.Position = UDim2.fromOffset(0, 142)
fixedMessageBox.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
fixedMessageBox.TextColor3 = Color3.fromRGB(200, 200, 200)
fixedMessageBox.Text = fixedSpamMessage
fixedMessageBox.TextSize = 10
fixedMessageBox.Font = Enum.Font.Code
fixedMessageBox.TextWrapped = true
fixedMessageBox.TextXAlignment = Enum.TextXAlignment.Left
fixedMessageBox.TextYAlignment = Enum.TextYAlignment.Center
fixedMessageBox.Parent = spamPage
Instance.new("UICorner", fixedMessageBox).CornerRadius = UDim.new(0, 6)

local editorTitle = Instance.new("TextLabel")
editorTitle.Size = UDim2.new(1, -74, 0, 18)
editorTitle.Position = UDim2.fromOffset(0, 206)
editorTitle.BackgroundTransparency = 1
editorTitle.Text = "MESSAGE EDITOR"
editorTitle.TextColor3 = Color3.fromRGB(170, 170, 170)
editorTitle.Font = Enum.Font.GothamSemibold
editorTitle.TextSize = 10
editorTitle.TextXAlignment = Enum.TextXAlignment.Left
editorTitle.Parent = spamPage

local addMessageBtn = makeButton(spamPage, 0, "+ ADD")
addMessageBtn.Size = UDim2.fromOffset(68, 24)
addMessageBtn.Position = UDim2.new(1, -68, 0, 202)
addMessageBtn.TextSize = 10

local messageScroll = Instance.new("ScrollingFrame")
messageScroll.Size = UDim2.new(1, 0, 0, 220)
messageScroll.Position = UDim2.fromOffset(0, 230)
messageScroll.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
messageScroll.BorderSizePixel = 0
messageScroll.ScrollBarThickness = 5
messageScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
messageScroll.CanvasSize = UDim2.fromOffset(0, 0)
messageScroll.Parent = spamPage
Instance.new("UICorner", messageScroll).CornerRadius = UDim.new(0, 6)

local messageLayout = Instance.new("UIListLayout")
messageLayout.Padding = UDim.new(0, 4)
messageLayout.SortOrder = Enum.SortOrder.LayoutOrder
messageLayout.Parent = messageScroll

local spamStatus = Instance.new("TextLabel")
spamStatus.Size = UDim2.new(1, 0, 0, 34)
spamStatus.Position = UDim2.fromOffset(0, 458)
spamStatus.BackgroundTransparency = 1
spamStatus.Text = "Enter a target and press START SPAM."
spamStatus.TextColor3 = Color3.fromRGB(185, 185, 185)
spamStatus.Font = Enum.Font.Gotham
spamStatus.TextSize = 10
spamStatus.TextWrapped = true
spamStatus.TextYAlignment = Enum.TextYAlignment.Top
spamStatus.Parent = spamPage

local minimized = false
local normalSize = frame.Size
local currentSelectorMode = "targets"
local selectorOpen = false

local function setTab(isSpam)
    spamPage.Visible = isSpam
    flingPage.Visible = not isSpam
    flingTab.BackgroundColor3 = isSpam and Color3.fromRGB(55,55,55) or Color3.fromRGB(80,20,20)
    spamTab.BackgroundColor3 = isSpam and Color3.fromRGB(80,20,20) or Color3.fromRGB(55,55,55)
    sectionLabel.Text = isSpam and "CHAT-SPAM" or "FLING"
    title.Text = GUI_TITLE
end

bind(flingTab.MouseButton1Click, function() setTab(false) end)
bind(spamTab.MouseButton1Click, function()
    setTab(true)
    selectorOpen = false
    selectorDrop.Visible = false
    targetSelectorTab.Text = "TARGETS ▼"
    ignoreSelectorTab.Text = "IGNORE ▼"
end)

local function disconnectList(list)
    for _, connection in ipairs(list) do
        pcall(function() connection:Disconnect() end)
    end
    table.clear(list)
end

bind(minimizeBtn.MouseButton1Click, function()
    minimized = not minimized
    if minimized then
        normalSize = frame.Size
        frame.Size = UDim2.fromOffset(82, 34)
        tabBar.Visible = false
        content.Visible = false
        sectionLabel.Visible = false
        statusLabel.Visible = false
        title.Text = "ADT"
        minimizeBtn.Text = "+"
    else
        frame.Size = normalSize
        tabBar.Visible = true
        content.Visible = true
        sectionLabel.Visible = true
        statusLabel.Visible = true
        minimizeBtn.Text = "−"
        title.Text = GUI_TITLE
    end
end)

local function enableNoclip()
    if SteppedConnection then return end
    SteppedConnection = RunService.Stepped:Connect(function()
        local character = localPlayer.Character
        if character then
            for _, v in pairs(character:GetChildren()) do
                if v:IsA("BasePart") then
                    v.CanCollide = false
                end
            end
        end
    end)
end

local function disableNoclip()
    if SteppedConnection then
        SteppedConnection:Disconnect()
        SteppedConnection = nil
        local character = localPlayer.Character
        if character then
            for _, v in pairs(character:GetChildren()) do
                if v:IsA("BasePart") then
                    v.CanCollide = true
                end
            end
        end
    end
end

local function toggleNoclip()
    isNoclipEnabled = not isNoclipEnabled

    if isNoclipEnabled then
        loadBtn.Text = "Noclip: ON"
        loadBtn.BackgroundColor3 = Color3.fromRGB(80, 20, 20)
        enableNoclip()
    else
        loadBtn.Text = "Noclip: OFF"
        loadBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        disableNoclip()
    end
end

bind(loadBtn.MouseButton1Click, toggleNoclip)

-- Character lifecycle is tracked by the centralized bind() handler near cleanup.

local function setAntiAFK(enabled)
    antiAFKEnabled = enabled

    if antiAFKConnection then
        antiAFKConnection:Disconnect()
        antiAFKConnection = nil
    end

    if antiAFKEnabled then
        antiAFKConnection = localPlayer.Idled:Connect(function()
            if not antiAFKEnabled then
                return
            end

            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                task.wait(0.1)
                VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            end)
        end)

        antiAFKBtn.Text = "Anti-AFK: ON"
        antiAFKBtn.BackgroundColor3 = Color3.fromRGB(80, 20, 20)
    else
        antiAFKBtn.Text = "Anti-AFK: OFF"
        antiAFKBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    end
end

bind(antiAFKBtn.MouseButton1Click, function()
    setAntiAFK(not antiAFKEnabled)
    statusLabel.Text = antiAFKEnabled and "Status: Anti-AFK enabled" or "Status: Anti-AFK disabled"
end)


local function setCanCollideOfModelDescendants(model, bval)
    if not model then return end
    for _, v in ipairs(model:GetDescendants()) do
        if v:IsA("BasePart") then
            v.CanCollide = bval
        end
    end
end

local function toggleAntiKillParts()
    AntiKillPartsEnabled = not AntiKillPartsEnabled
    antiKillBtn.Text = AntiKillPartsEnabled and "Anti Kill Parts: ON" or "Anti Kill Parts: OFF"
    antiKillBtn.BackgroundColor3 = AntiKillPartsEnabled and Color3.fromRGB(80,20,20) or Color3.fromRGB(55,55,55)

    if not AntiKillPartsEnabled then
        for part, originalCanTouch in pairs(antiKillModifiedParts) do
            if part and part.Parent then
                part.CanTouch = originalCanTouch
            end
            antiKillModifiedParts[part] = nil
        end
    end
end

local function applyAntiKillParts()
    if antiKillLoopRunning then return end
    antiKillLoopRunning = true
    task.spawn(function()
        while AntiKillPartsEnabled do
            local character = localPlayer.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if root then
                for _, part in ipairs(workspace:GetPartBoundsInRadius(root.Position, 10)) do
                    if part:IsA("BasePart") and not part:IsDescendantOf(character) and part.CanTouch then
                        antiKillModifiedParts[part] = true
                        part.CanTouch = false
                    end
                end
            end
            task.wait(0.20)
        end
        antiKillLoopRunning = false
    end)
end

bind(antiKillBtn.MouseButton1Click, function()
    toggleAntiKillParts()
    if AntiKillPartsEnabled then applyAntiKillParts() end
end)

local function setPlayerCollision(player, enabled)
    if player ~= localPlayer and player.Character then
        for _, part in ipairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                if enabled then
                    if antiFlingModifiedParts[part] then
                        part.CanCollide = antiFlingModifiedParts[part]
                        antiFlingModifiedParts[part] = nil
                    end
                elseif part.CanCollide then
                    antiFlingModifiedParts[part] = true
                    part.CanCollide = false
                end
            end
        end
    end
end

local function disconnectAntiFlingTracking()
    for player, connection in pairs(antiFlingPlayerConnections) do
        pcall(function() connection:Disconnect() end)
        antiFlingPlayerConnections[player] = nil
    end
end

local function clearAntiFlingChanges()
    for part, originalCanCollide in pairs(antiFlingModifiedParts) do
        if part and part.Parent then
            part.CanCollide = originalCanCollide
        end
        antiFlingModifiedParts[part] = nil
    end
end

local function trackAntiFlingPlayer(player)
    if player == localPlayer or not AntiFlingEnabled then return end

    if antiFlingPlayerConnections[player] then
        pcall(function() antiFlingPlayerConnections[player]:Disconnect() end)
        antiFlingPlayerConnections[player] = nil
    end

    if player.Character then
        setPlayerCollision(player, false)
    end

    antiFlingPlayerConnections[player] = player.CharacterAdded:Connect(function(character)
        if not scriptAlive or not AntiFlingEnabled then return end
        task.defer(function()
            if AntiFlingEnabled and character.Parent then
                setPlayerCollision(player, false)
            end
        end)
    end)
end

local function toggleAntiFling()
    AntiFlingEnabled = not AntiFlingEnabled
    antiFlingBtn.Text = AntiFlingEnabled and "Anti Fling: ON" or "Anti Fling: OFF"
    antiFlingBtn.BackgroundColor3 = AntiFlingEnabled and Color3.fromRGB(80,20,20) or Color3.fromRGB(55,55,55)

    disconnectAntiFlingTracking()

    if AntiFlingEnabled then
        clearAntiFlingChanges()
        for _, player in ipairs(Players:GetPlayers()) do
            trackAntiFlingPlayer(player)
        end
    else
        clearAntiFlingChanges()
    end
end

bind(antiFlingBtn.MouseButton1Click, toggleAntiFling)

local function fling()
    local lp = Players.LocalPlayer
    local c, hrp, vel, movel = nil, nil, nil, 0.1

    while hiddenfling do
        RunService.Heartbeat:Wait()
        c = lp.Character
        hrp = c and c:FindFirstChild("HumanoidRootPart")

        if hrp then
            vel = hrp.Velocity
            hrp.Velocity = vel * 1e35 + Vector3.new(0, 1e35, 0)
            RunService.RenderStepped:Wait()
            hrp.Velocity = vel
            RunService.Stepped:Wait()
            hrp.Velocity = vel + Vector3.new(0, movel, 0)
            movel = -movel
        end
    end
end

local function toggleTouchFling()
    hiddenfling = not hiddenfling

    if hiddenfling then
        touchFlingBtn.Text = "Touch Fling: ON"
        touchFlingBtn.BackgroundColor3 = Color3.fromRGB(80, 20, 20)
        coroutine.wrap(fling)()
    else
        touchFlingBtn.Text = "Touch Fling: OFF"
        touchFlingBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    end
end

bind(touchFlingBtn.MouseButton1Click, toggleTouchFling)

local function sortPlayersAlphabetically(players)
    table.sort(players, function(a, b)
        return string.lower(a.Name) < string.lower(b.Name)
    end)
    return players
end

local function SkidFling(TargetPlayer, duration)
    local startTime = tick()
    local Character = localPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local RootPart = Humanoid and Humanoid.RootPart

    local TCharacter = TargetPlayer.Character
    local THumanoid
    local TRootPart
    local THead
    local Accessory
    local Handle

    if TCharacter:FindFirstChildOfClass("Humanoid") then
        THumanoid = TCharacter:FindFirstChildOfClass("Humanoid")
    end
    if THumanoid and THumanoid.RootPart then
        TRootPart = THumanoid.RootPart
    end
    if TCharacter:FindFirstChild("Head") then
        THead = TCharacter.Head
    end
    if TCharacter:FindFirstChildOfClass("Accessory") then
        Accessory = TCharacter:FindFirstChildOfClass("Accessory")
    end
    if Accessory and Accessory:FindFirstChild("Handle") then
        Handle = Accessory.Handle
    end

    if Character and Humanoid and RootPart then
        if RootPart.Velocity.Magnitude < 50 then
            getgenv().OldPos = RootPart.CFrame
        end
        if THead then
            workspace.CurrentCamera.CameraSubject = THead
        elseif not THead and Handle then
            workspace.CurrentCamera.CameraSubject = Handle
        elseif THumanoid and TRootPart then
            workspace.CurrentCamera.CameraSubject = THumanoid
        end
        if not TCharacter:FindFirstChildWhichIsA("BasePart") then
            return
        end

        local FPos = function(BasePart, Pos, Ang)
            RootPart.CFrame = CFrame.new(BasePart.Position) * Pos * Ang
            Character:SetPrimaryPartCFrame(CFrame.new(BasePart.Position) * Pos * Ang)
            RootPart.Velocity = Vector3.new(9e7, 9e7 * 10, 9e7)
            RootPart.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
        end

        local SFBasePart = function(BasePart)
            local TimeToWait = duration or 2
            local Time = tick()
            local Angle = 0

            repeat
                if RootPart and THumanoid then
                    if BasePart.Velocity.Magnitude < 50 then
                        Angle = Angle + 100

                        FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle),0 ,0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(2.25, 1.5, -2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(-2.25, -1.5, 2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection,CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection,CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                    else
                        FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, -1.5, -THumanoid.WalkSpeed), CFrame.Angles(0, 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, -1.5, -TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, -1.5 ,0), CFrame.Angles(math.rad(-90), 0, 0))
                        task.wait()

                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                        task.wait()
                    end
                else
                    break
                end
            until not flingActive or BasePart.Velocity.Magnitude > 500 or BasePart.Parent ~= TargetPlayer.Character or TargetPlayer.Parent ~= Players or TargetPlayer.Character ~= TCharacter or THumanoid.Sit or tick() > Time + TimeToWait
        end

        local previousDestroyHeight = workspace.FallenPartsDestroyHeight
        workspace.FallenPartsDestroyHeight = 0/0

        local BV = Instance.new("BodyVelocity")
        BV.Name = "EpixVel"
        BV.Parent = RootPart
        BV.Velocity = Vector3.new(9e8, 9e8, 9e8)
        BV.MaxForce = Vector3.new(1/0, 1/0, 1/0)

        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

        if TRootPart and THead then
            if (TRootPart.CFrame.p - THead.CFrame.p).Magnitude > 5 then
                SFBasePart(THead)
            else
                SFBasePart(TRootPart)
            end
        elseif TRootPart and not THead then
            SFBasePart(TRootPart)
        elseif not TRootPart and THead then
            SFBasePart(THead)
        elseif not TRootPart and not THead and Accessory and Handle then
            SFBasePart(Handle)
        end

        BV:Destroy()
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        workspace.CurrentCamera.CameraSubject = Humanoid

        repeat
            if Character and Humanoid and RootPart and getgenv().OldPos then
                RootPart.CFrame = getgenv().OldPos * CFrame.new(0, .5, 0)
                Character:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, .5, 0))
                Humanoid:ChangeState("GettingUp")
                table.foreach(Character:GetChildren(), function(_, x)
                    if x:IsA("BasePart") then
                        x.Velocity, x.RotVelocity = Vector3.new(), Vector3.new()
                    end
                end)
            end
            task.wait()
        until not flingActive or (RootPart and getgenv().OldPos and (RootPart.Position - getgenv().OldPos.p).Magnitude < 25)
        workspace.FallenPartsDestroyHeight = previousDestroyHeight
    end
end
local function shhhlol(TargetPlayer)
    local Character = localPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local RootPart = Humanoid and Humanoid.RootPart

    local TCharacter = TargetPlayer.Character
    local THumanoid = TCharacter and TCharacter:FindFirstChildOfClass("Humanoid")
    local TRootPart = THumanoid and THumanoid.RootPart
    local THead = TCharacter and TCharacter:FindFirstChild("Head")

    if Character and Humanoid and RootPart then
        if RootPart.Velocity.Magnitude < 50 then
            getgenv().OldPos = RootPart.CFrame
        end

        if not TCharacter:FindFirstChildWhichIsA("BasePart") then return end

        local function mmmm(comkid, Pos, Ang)
            RootPart.CFrame = CFrame.new(comkid.Position) * Pos * Ang
            RootPart.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
        end

        local function wtf(comkid)
            local TimeToWait = 0.134
            local Time = tick()

            local Att1 = Instance.new("Attachment", RootPart)
            local Att2 = Instance.new("Attachment", comkid)

            repeat
                if RootPart and THumanoid then
                    if comkid.Velocity.Magnitude < 30 then
                        mmmm(
                            comkid,
                            CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection * comkid.Velocity.Magnitude / 5,
                            CFrame.Angles(
                                math.random(1, 2) == 1 and math.rad(0) or math.rad(180),
                                math.random(1, 2) == 1 and math.rad(0) or math.rad(180),
                                math.random(1, 2) == 1 and math.rad(0) or math.rad(180)
                            )
                        )
                        task.wait()

                        mmmm(
                            comkid,
                            CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection * comkid.Velocity.Magnitude / 1.25,
                            CFrame.Angles(
                                math.random(1, 2) == 1 and math.rad(0) or math.rad(180),
                                math.random(1, 2) == 1 and math.rad(0) or math.rad(180),
                                math.random(1, 2) == 1 and math.rad(0) or math.rad(180)
                            )
                        )
                        task.wait()

                        mmmm(
                            comkid,
                            CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection * comkid.Velocity.Magnitude / 1.25,
                            CFrame.Angles(
                                math.random(1, 2) == 1 and math.rad(0) or math.rad(180),
                                math.random(1, 2) == 1 and math.rad(0) or math.rad(180),
                                math.random(1, 2) == 1 and math.rad(0) or math.rad(180)
                            )
                        )
                        task.wait()
                    else
                        mmmm(comkid, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(0), 0, 0))
                        task.wait()
                    end
                else
                    break
                end
            until comkid.Velocity.Magnitude > 1000 or 
                  comkid.Parent ~= TargetPlayer.Character or
                  TargetPlayer.Parent ~= Players or
                  TargetPlayer.Character ~= TCharacter or
                  Humanoid.Health <= 0 or
                  tick() > Time + TimeToWait or
                  not flingActive

            Att1:Destroy()
            Att2:Destroy()
        end

        local previousDestroyHeight = workspace.FallenPartsDestroyHeight
        workspace.FallenPartsDestroyHeight = 0/0

        local BV = Instance.new("BodyVelocity")
        BV.Parent = RootPart
        BV.Velocity = Vector3.new(-9e99, 9e99, -9e99)
        BV.MaxForce = Vector3.new(-9e9, 9e9, -9e9)

        local BodyGyro = Instance.new("BodyGyro")
        BodyGyro.CFrame = CFrame.new(RootPart.Position)
        BodyGyro.D = 9e8
        BodyGyro.MaxTorque = Vector3.new(-9e9, 9e9, -9e9)
        BodyGyro.P = -9e9

        local BodyPosition = Instance.new("BodyPosition")
        BodyPosition.Position = RootPart.Position
        BodyPosition.D = 9e8
        BodyPosition.MaxForce = Vector3.new(-9e9, 9e9, -9e9)
        BodyPosition.P = -9e9

        if TRootPart and THead then
            if (TRootPart.CFrame.p - THead.CFrame.p).Magnitude > 5 then
                wtf(THead)
            else
                wtf(TRootPart)
            end
        elseif TRootPart and not THead then
            wtf(TRootPart)
        elseif not TRootPart and THead then
            wtf(THead)
        end

        BV:Destroy()
        BodyGyro:Destroy()
        BodyPosition:Destroy()

        repeat
            if Character and Humanoid and RootPart and getgenv().OldPos then
                RootPart.CFrame = getgenv().OldPos * CFrame.new(0, .5, 0)
                Character:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, .5, 0))
                Humanoid:ChangeState("GettingUp")
                for _, x in pairs(Character:GetDescendants()) do
                    if x:IsA("BasePart") then
                        x.Velocity, x.RotVelocity = Vector3.new(), Vector3.new()
                    end
                end
            end
            task.wait()
        until not flingActive or (RootPart and getgenv().OldPos and (RootPart.Position - getgenv().OldPos.p).Magnitude < 25)

        workspace.FallenPartsDestroyHeight = previousDestroyHeight
    end
end
local function yeet(targetPlayer)
    local lp = game:GetService("Players").LocalPlayer
    local character = lp.Character
    local targetCharacter = targetPlayer.Character

    if not character or not targetCharacter or not targetCharacter:FindFirstChild("HumanoidRootPart") then
        return false
    end

    if character.HumanoidRootPart.Velocity.Magnitude < 50 then
        getgenv().OldPos = character.HumanoidRootPart.CFrame
    end

    local existingForce = character.HumanoidRootPart:FindFirstChild("YeetForce")
    if existingForce then
        existingForce:Destroy()
    end

    local Thrust = Instance.new('BodyThrust', character.HumanoidRootPart)
    Thrust.Force = Vector3.new(9999, 9999, 9999)
    Thrust.Name = "YeetForce"

    local previousDestroyHeight = workspace.FallenPartsDestroyHeight
    workspace.FallenPartsDestroyHeight = 0/0

    local startTime = tick()
    local duration = (currentInput == "all" or currentInput == "nonfriends") and 5 or math.huge

    local yeetConnection
    yeetConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not targetCharacter or not targetCharacter:FindFirstChild("HumanoidRootPart") or not flingActive or tick() > startTime + duration then
            yeetConnection:Disconnect()
            Thrust:Destroy()
            workspace.FallenPartsDestroyHeight = previousDestroyHeight

            if character and character.HumanoidRootPart and getgenv().OldPos then
                character.HumanoidRootPart.CFrame = getgenv().OldPos * CFrame.new(0, .5, 0)
                character.Humanoid:ChangeState("GettingUp")
                for _, x in pairs(character:GetDescendants()) do
                    if x:IsA("BasePart") then
                        x.Velocity, x.RotVelocity = Vector3.new(), Vector3.new()
                    end
                end
            end
            return
        end

        local targetHRP = targetCharacter.HumanoidRootPart
        local targetVelocity = targetHRP.Velocity
        local speed = targetVelocity.Magnitude
        local direction = targetVelocity.Unit

        local offsetPosition
        if speed > 0.1 then
            offsetPosition = targetHRP.Position + (direction * speed)
        else
            offsetPosition = targetHRP.Position + Vector3.new(0, 0, 0)
        end

        character.HumanoidRootPart.CFrame = CFrame.new(offsetPosition)

        Thrust.Location = targetHRP.Position
    end)

    return true
end

local function sortPlayersAlphabetically(players)
    table.sort(players, function(a, b)
        return string.lower(a.Name) < string.lower(b.Name)
    end)
    return players
end

local function getFriendStatus(player)
    if not player or player == localPlayer then
        return false
    end

    local userId = player.UserId
    local now = os.clock()
    if friendCache[userId] ~= nil and friendCacheTime[userId] and (now - friendCacheTime[userId] < 30) then
        return friendCache[userId]
    end

    local success, isFriend = pcall(function()
        return player:IsFriendsWith(localPlayer.UserId)
    end)

    local result = success and isFriend or false
    friendCache[userId] = result
    friendCacheTime[userId] = now
    return result
end

local function refreshIgnoreCache()
    local rawText = ignoreBox.Text or ""
    if rawText == cachedIgnoreText then
        return
    end

    local exact = {}
    local partial = {}

    for term in string.gmatch(rawText, "([^,]+)") do
        term = string.lower(string.match(term, "^%s*(.-)%s*$") or "")
        term = string.gsub(term, "^@", "")
        if term ~= "" then
            if string.sub(term, 1, 1) == "=" then
                term = string.match(term, "^=%s*(.-)%s*$") or ""
                if term ~= "" then exact[term] = true end
            else
                partial[term] = true
            end
        end
    end

    cachedIgnoreText = rawText
    cachedIgnoreExact = exact
    cachedIgnorePartial = partial
    targetCacheDirty = true
end

local function isIgnoredPlayer(player)
    if not player or player == localPlayer then
        return false
    end

    if selectedIgnored[player.UserId] then
        return true
    end

    if ignoreFriendsEnabled and getFriendStatus(player) then
        return true
    end

    refreshIgnoreCache()
    local exact, partial = cachedIgnoreExact, cachedIgnorePartial
    local username = string.lower(player.Name or "")
    local displayName = string.lower(player.DisplayName or "")

    if exact[username] or exact[displayName] then
        return true
    end

    for term in pairs(partial) do
        if string.find(username, term, 1, true) or string.find(displayName, term, 1, true) then
            return true
        end
    end

    return false
end

local function getEffectiveIgnoredCount()
    local count = 0
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= localPlayer and isIgnoredPlayer(player) then
            count += 1
        end
    end
    return count
end

local function getAllActivePlayers()
    local players = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= localPlayer then
            table.insert(players, player)
        end
    end
    return sortPlayersAlphabetically(players)
end

local function getPlayers(input)
    local players = {}
    input = string.lower(input or "")

    if next(selectedTargets) ~= nil or next(persistentTargets) ~= nil then
        local seen = {}

        for _, player in pairs(selectedTargets) do
            if player and player.Parent == Players and not isIgnoredPlayer(player) then
                table.insert(players, player)
                seen[player.UserId] = true
            end
        end

        for userId, _ in pairs(persistentTargets) do
            for _, player in ipairs(Players:GetPlayers()) do
                if player.UserId == userId and player ~= localPlayer
                    and not seen[player.UserId] and not isIgnoredPlayer(player) then
                    table.insert(players, player)
                    seen[player.UserId] = true
                    break
                end
            end
        end

        return sortPlayersAlphabetically(players)
    end

    if input == "all" then
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= localPlayer and not isIgnoredPlayer(player) then
                table.insert(players, player)
            end
        end
        return sortPlayersAlphabetically(players)
    end

    if input == "nonfriends" then
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= localPlayer and not isIgnoredPlayer(player) and not getFriendStatus(player) then
                table.insert(players, player)
            end
        end
        return sortPlayersAlphabetically(players)
    end

    for term in string.gmatch(input, "([^,]+)") do
        term = string.lower(string.match(term, "^%s*(.-)%s*$") or "")
        if term ~= "" then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= localPlayer and not isIgnoredPlayer(player) then
                    local username = string.lower(player.Name)
                    local displayName = string.lower(player.DisplayName or "")
                    local exact = string.sub(term, 1, 1) == "="
                    local query = exact and string.sub(term, 2) or term

                    local matched
                    if exact then
                        matched = username == query or displayName == query
                    else
                        matched = string.find(username, query, 1, true) or string.find(displayName, query, 1, true)
                    end

                    if matched then
                        players[#players + 1] = player
                    end
                end
            end
        end
    end

    local unique = {}
    local deduped = {}
    for _, player in ipairs(players) do
        if not unique[player.UserId] then
            unique[player.UserId] = true
            deduped[#deduped + 1] = player
        end
    end
    return sortPlayersAlphabetically(deduped)
end

local rebuildPlayerSelector

local function invalidateTargetCache()
    targetCacheDirty = true
end

local function getCachedTargets()
    local input = string.lower(inputBox.Text or "all")
    refreshIgnoreCache()

    if targetCacheDirty or cachedTargetInput ~= input then
        targetCache = getPlayers(input)
        cachedTargetInput = input
        targetCacheDirty = false
    end

    return targetCache
end

local function updateTargetStatus()
    local targetPlayers = getCachedTargets()
    local ignoredCount = getEffectiveIgnoredCount()
    local targetCount = #targetPlayers

    local foundText
    local ignoredMatch = "NO"
    if next(selectedTargets) ~= nil then
        foundText = targetCount > 0 and "YES (selected)" or "NO"
    else
        local raw = string.lower(string.match(inputBox.Text or "", "^%s*(.-)%s*$") or "")
        if raw == "all" or raw == "nonfriends" then
            foundText = "YES"
        else
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= localPlayer then
                    local username = string.lower(player.Name or "")
                    local displayName = string.lower(player.DisplayName or "")
                    local exact = string.sub(raw, 1, 1) == "="
                    local query = exact and string.sub(raw, 2) or raw
                    local match = exact and (username == query or displayName == query)
                        or (query ~= "" and (string.find(username, query, 1, true) or string.find(displayName, query, 1, true)))
                    if match then
                        foundText = "YES"
                        if isIgnoredPlayer(player) then
                            ignoredMatch = "YES"
                        end
                        break
                    end
                end
            end
            if not foundText then foundText = "NO" end
        end
    end

    targetStatusCard.Text = string.format(
        "Targets: %d  •  Ignored: %d\nTarget source: %s  •  Found: %s  •  Ignored: %s\nIgnore Friends: %s",
        targetCount,
        ignoredCount,
        next(selectedTargets) ~= nil and "Selected" or (inputBox.Text ~= "" and inputBox.Text or "all"),
        foundText,
        ignoredMatch,
        ignoreFriendsEnabled and "ON" or "OFF"
    )

    selectedInfoLabel.Text = string.format(
        "Selected targets: %d  •  Selected ignores: %d",
        (function() local n=0 for _ in pairs(selectedTargets) do n+=1 end return n end)(),
        (function() local n=0 for _ in pairs(selectedIgnored) do n+=1 end return n end)()
    )
end

local function makePlayerRow(player, mode)
    local selected = (mode == "targets" and selectedTargets[player.UserId] ~= nil) or (mode == "ignore" and selectedIgnored[player.UserId] ~= nil)
    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1, -8, 0, 30)
    row.BackgroundColor3 = selected and Color3.fromRGB(90, 28, 28) or Color3.fromRGB(40, 40, 40)
    row.TextColor3 = Color3.new(1, 1, 1)
    row.Font = Enum.Font.Gotham
    row.TextSize = 11
    row.AutoButtonColor = false
    row.Active = true
    row.Selectable = true
    row.ZIndex = 103
    row.TextXAlignment = Enum.TextXAlignment.Left
    row.Text = string.format("  %s  @%s", player.DisplayName or player.Name, player.Name)
    row.Parent = playerScroll
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

    local friendTag = getFriendStatus(player) and "  [FRIEND]" or ""
    if mode == "ignore" and isIgnoredPlayer(player) then
        row.Text = row.Text .. "  [IGNORED]"
    elseif mode == "targets" and selectedTargets[player.UserId] then
        row.Text = row.Text .. "  [TARGET]"
    elseif friendTag ~= "" then
        row.Text = row.Text .. friendTag
    end

    table.insert(playerRowConnections, row.MouseButton1Click:Connect(function()
        if mode == "targets" then
            if selectedTargets[player.UserId] then
                selectedTargets[player.UserId] = nil
                persistentTargets[player.UserId] = nil
            else
                selectedTargets[player.UserId] = player
                persistentTargets[player.UserId] = true
            end
            invalidateTargetCache()
        else
            if selectedIgnored[player.UserId] then
                selectedIgnored[player.UserId] = nil
            else
                selectedIgnored[player.UserId] = player
            end
            invalidateTargetCache()
        end
        rebuildPlayerSelector()
    end))
    return row
end

rebuildPlayerSelector = function()
    if not scriptAlive then return end

    -- Always rebuild from the current Players list; the dropdown is a view,
    -- not a cached target list.
    disconnectList(playerRowConnections)
    for _, child in ipairs(playerScroll:GetChildren()) do
        if child ~= playerLayout then
            child:Destroy()
        end
    end

    local query = string.lower(selectorSearch.Text or "")
    for _, player in ipairs(getAllActivePlayers()) do
        local username = string.lower(player.Name)
        local displayName = string.lower(player.DisplayName or "")
        local excludedByOtherList = false
        if currentSelectorMode == "targets" then
            excludedByOtherList = selectedIgnored[player.UserId] ~= nil
        else
            excludedByOtherList = selectedTargets[player.UserId] ~= nil
        end
        if not excludedByOtherList and (query == "" or string.find(username, query, 1, true) or string.find(displayName, query, 1, true)) then
            makePlayerRow(player, currentSelectorMode)
        end
    end

    updateTargetStatus()
end

local function clearCurrentSelection()
    if currentSelectorMode == "targets" then
        table.clear(selectedTargets)
        table.clear(persistentTargets)
        invalidateTargetCache()
    else
        table.clear(selectedIgnored)
    end
    rebuildPlayerSelector()
end

bind(targetSelectorTab.MouseButton1Click, function()
    if selectorOpen and currentSelectorMode == "targets" then
        selectorOpen = false
        selectorDrop.Visible = false
        targetSelectorTab.Text = "TARGETS ▼"
        return
    end
    currentSelectorMode = "targets"
    selectorOpen = true
    selectorHeader.Text = "TARGET PLAYERS"
    targetSelectorTab.Text = "TARGETS ▲"
    ignoreSelectorTab.Text = "IGNORE ▼"
    targetSelectorTab.BackgroundColor3 = Color3.fromRGB(80,20,20)
    ignoreSelectorTab.BackgroundColor3 = Color3.fromRGB(55,55,55)
    selectorSearch.PlaceholderText = "Search targets..."
    selectorSearch.Text = ""
    rebuildPlayerSelector()
    selectorDrop.Visible = true
end)

bind(ignoreSelectorTab.MouseButton1Click, function()
    if selectorOpen and currentSelectorMode == "ignore" then
        selectorOpen = false
        selectorDrop.Visible = false
        ignoreSelectorTab.Text = "IGNORE ▼"
        return
    end
    currentSelectorMode = "ignore"
    selectorOpen = true
    selectorHeader.Text = "IGNORE PLAYERS"
    targetSelectorTab.Text = "TARGETS ▼"
    ignoreSelectorTab.Text = "IGNORE ▲"
    targetSelectorTab.BackgroundColor3 = Color3.fromRGB(55,55,55)
    ignoreSelectorTab.BackgroundColor3 = Color3.fromRGB(80,20,20)
    selectorSearch.PlaceholderText = "Search players to ignore..."
    selectorSearch.Text = ""
    rebuildPlayerSelector()
    selectorDrop.Visible = true
end)

bind(selectorClearBtn.MouseButton1Click, function()
    clearCurrentSelection()
    selectorOpen = false
    selectorDrop.Visible = false
    targetSelectorTab.Text = "TARGETS ▼"
    ignoreSelectorTab.Text = "IGNORE ▼"
end)
bind(selectorSearch:GetPropertyChangedSignal("Text"), function()
    if selectorOpen then
        rebuildPlayerSelector()
    end
end)
bind(inputBox:GetPropertyChangedSignal("Text"), function()
    invalidateTargetCache()
    if scriptAlive then updateTargetStatus() end
end)

bind(ignoreFriendsBtn.MouseButton1Click, function()
    ignoreFriendsEnabled = not ignoreFriendsEnabled
    invalidateTargetCache()
    ignoreFriendsBtn.Text = ignoreFriendsEnabled and "Ignore Friends: ON" or "Ignore Friends: OFF"
    ignoreFriendsBtn.BackgroundColor3 = ignoreFriendsEnabled and Color3.fromRGB(80,20,20) or Color3.fromRGB(55,55,55)
    if ignoreFriendsEnabled then
        task.spawn(function()
            for _, player in ipairs(Players:GetPlayers()) do
                if not scriptAlive then break end
                if player ~= localPlayer then
                    getFriendStatus(player)
                end
                task.wait()
            end
        end)
    end
    rebuildPlayerSelector()
end)

local function refreshFlingTargets()
    processedPlayers = {}
    invalidateTargetCache()
    for _, player in ipairs(getCachedTargets()) do
        processedPlayers[player] = true
    end
    updateTargetStatus()
end

local function updateStatusText(text)
    if statusLabel and statusLabel.Parent then
        statusLabel.Text = text
    end
end

local function flingPlayers()
    while scriptAlive and flingActive do
        currentInput = string.lower(inputBox.Text or "all")
        local players = getCachedTargets()
        processedPlayers = {}
        for _, player in ipairs(players) do
            processedPlayers[player] = true
        end

        if #players == 0 then
            updateStatusText("Status: Waiting for targets...")
            task.wait(0.20)
        else
            for _, player in ipairs(players) do
            if not scriptAlive or not flingActive then break end
            if player.Parent == Players and player.Character and not isIgnoredPlayer(player) then
                updateStatusText("Status: Flinging " .. player.Name)
                local duration = (currentInput == "all" or currentInput == "nonfriends" or next(selectedTargets) ~= nil) and 1.5 or nil
                local ok, err
                if flingMode == 1 then
                    ok, err = pcall(SkidFling, player, duration)
                elseif flingMode == 2 then
                    ok, err = pcall(shhhlol, player)
                else
                    ok, err = pcall(yeet, player)
                    if currentInput == "all" or currentInput == "nonfriends" or next(selectedTargets) ~= nil then
                        task.wait(1.5)
                    end
                end
                if not ok then
                    updateStatusText("Status: Fling error on " .. player.Name)
                    warn("Fling error:", err)
                    task.wait(0.05)
                end
            end
            end
        end

        task.wait()
    end
    flingLoopRunning = false
end

local function startFlingLoop()
    if flingLoopRunning or not flingActive then return end
    flingLoopRunning = true
    task.spawn(function()
        local ok, err = pcall(flingPlayers)
        flingLoopRunning = false
        if not ok and scriptAlive then
            updateStatusText("Status: Fling loop stopped safely")
            warn("Fling loop error:", err)
        end
    end)
end

local function toggleFlingMode()
    flingMode = flingMode == 1 and 2 or flingMode == 2 and 3 or 1
    toggleBtnMode.Text = "Mode " .. tostring(flingMode)
end

local function toggleFling()
    if flingActive then
        flingActive = false
        processedPlayers = {}
        toggleBtnMain.Text = "Fling Players: OFF"
        toggleBtnMain.BackgroundColor3 = Color3.fromRGB(55,55,55)
        updateStatusText("Status: Stopped")
        return
    end

    if AntiFlingEnabled then
        updateStatusText("Status: Disable Anti Fling before using Fling")
        return
    end

    currentInput = string.lower(inputBox.Text or "all")
    refreshFlingTargets()
    if next(processedPlayers) == nil then
        updateStatusText("Status: No valid targets found")
        return
    end

    flingActive = true
    toggleBtnMain.Text = "Fling Players: ON"
    toggleBtnMain.BackgroundColor3 = Color3.fromRGB(80,20,20)
    startFlingLoop()
end

bind(toggleBtnMode.MouseButton1Click, toggleFlingMode)
bind(toggleBtnMain.MouseButton1Click, toggleFling)
bind(ignoreBox.FocusLost, function()
    refreshIgnoreCache()
    invalidateTargetCache()
    updateTargetStatus()
    rebuildPlayerSelector()
end)


-- Chat-Spam engine
local chatBlocks = {
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN DINO 🦖",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN FIRE 🔥",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN VOID 🌌",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN FAN 🌬️",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN SALT 🧂",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN GOD ⚡",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN ZERO 0️⃣",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN NONE 🚫",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN KILL 🔪",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN WILL ⚡",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN WIND 🌬️",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN MACE 🔨",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN PANI 💧",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN ROBUX 💵",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN PAIN 🩸",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN LOCK 🔒",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN SUAR 🐷",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN BIKE 🏍️",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN CYCLE 🚲",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN CAR 🏎️",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN WORLD 🌎",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN MONEY 💰",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN BALL ⚽",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN CHAPAL 🩴",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN INSANE 🌀",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN DEEP 🌊",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN DOOM 🔥",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN RAAT 🌙",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN CHAI ☕",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN GHOST 👻",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN SYMBOL 🔱",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN HERO 🦸",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN ZOO 🦁",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN SNOW ❄️",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN FEAR 😨",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN ZORO ⚔️",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN WHITE ⚪",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] KYA HUA LADLE BAN GYA FYTER?😁",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN GU 💩",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN ANOTHER 🔄",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] TMKX MAIN WHEN ❓",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n[TARGET] BOL DÈMØNKIÑG BAPU 💀"
}

local function disconnectMessageEditor()
    disconnectList(messageEditorConnections)
end

local function rebuildMessageEditor()
    disconnectMessageEditor()
    for _, child in ipairs(messageScroll:GetChildren()) do
        if child ~= messageLayout then
            child:Destroy()
        end
    end

    for index, message in ipairs(chatBlocks) do
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, -8, 0, 48)
        row.BackgroundTransparency = 1
        row.Parent = messageScroll

        local box = Instance.new("TextBox")
        box.Size = UDim2.new(1, -42, 1, 0)
        box.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        box.TextColor3 = Color3.new(1,1,1)
        box.PlaceholderText = "Message " .. tostring(index)
        box.Text = message
        box.TextSize = 10
        box.Font = Enum.Font.Code
        box.TextWrapped = true
        box.ClearTextOnFocus = false
        box.Parent = row
        Instance.new("UICorner", box).CornerRadius = UDim.new(0, 5)

        local remove = Instance.new("TextButton")
        remove.Size = UDim2.fromOffset(36, 48)
        remove.Position = UDim2.new(1, -36, 0, 0)
        remove.BackgroundColor3 = Color3.fromRGB(65, 40, 40)
        remove.Text = "×"
        remove.TextColor3 = Color3.new(1,1,1)
        remove.Font = Enum.Font.GothamBold
        remove.TextSize = 16
        remove.Parent = row
        Instance.new("UICorner", remove).CornerRadius = UDim.new(0, 5)

        table.insert(messageEditorConnections, box.FocusLost:Connect(function()
            chatBlocks[index] = box.Text
        end))
        table.insert(messageEditorConnections, remove.MouseButton1Click:Connect(function()
            table.remove(chatBlocks, index)
            if #chatBlocks == 0 then
                table.insert(chatBlocks, "[TARGET] message")
            end
            rebuildMessageEditor()
        end))
    end
end

bind(addMessageBtn.MouseButton1Click, function()
    table.insert(chatBlocks, "[TARGET] new message")
    rebuildMessageEditor()
end)

local function sendChatMessage(message)
    local sent = false
    local lastError = "No supported chat channel found"

    local chatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
    local sayMessageRequest = chatEvents and chatEvents:FindFirstChild("SayMessageRequest")
    if sayMessageRequest and sayMessageRequest:IsA("RemoteEvent") then
        local ok, err = pcall(function()
            sayMessageRequest:FireServer(message, "All")
        end)
        if ok then sent = true else lastError = tostring(err) end
    end

    if not sent then
        local channels = TextChatService:FindFirstChild("TextChannels")
        if channels then
            local channel = channels:FindFirstChild("RBXGeneral")
            if not channel then
                for _, child in ipairs(channels:GetChildren()) do
                    if child:IsA("TextChannel") then
                        channel = child
                        break
                    end
                end
            end
            if channel and channel:IsA("TextChannel") then
                local ok, err = pcall(function()
                    channel:SendAsync(message)
                end)
                if ok then sent = true else lastError = tostring(err) end
            end
        end
    end

    return sent, lastError
end

local function stopChatSpam(reason)
    chatSpamActive = false
    chatSpamGeneration += 1
    spamToggleBtn.Text = "START SPAM"
    spamToggleBtn.BackgroundColor3 = Color3.fromRGB(55,55,55)
    if reason then spamStatus.Text = reason end
end

local function startChatSpam()
    if chatSpamLoopRunning then return end
    local targetName = spamTargetBox.Text or ""
    if targetName == "" then
        spamStatus.Text = "Enter a target name before starting."
        return
    end

    local waitTime = tonumber(spamIntervalBox.Text) or 3.5
    waitTime = math.max(1, math.min(waitTime, 60))
    spamIntervalBox.Text = tostring(waitTime)

    local activeBlocks = table.clone(chatBlocks)
    if #activeBlocks == 0 then
        spamStatus.Text = "Add at least one message."
        return
    end

    chatSpamActive = true
    chatSpamGeneration += 1
    local generation = chatSpamGeneration
    chatSpamLoopRunning = true
    spamToggleBtn.Text = "STOP SPAM"
    spamToggleBtn.BackgroundColor3 = Color3.fromRGB(110,20,20)

    task.spawn(function()
        while scriptAlive and chatSpamActive and generation == chatSpamGeneration do
            for index, block in ipairs(activeBlocks) do
                if not scriptAlive or not chatSpamActive or generation ~= chatSpamGeneration then break end

                local message = block:gsub("%[TARGET%]", targetName)
                local ok, err = sendChatMessage(message)
                if not ok then
                    stopChatSpam("Chat error: " .. tostring(err))
                    break
                end

                spamStatus.Text = string.format("Message %d/%d • fixed message next • %.1fs delay", index, #activeBlocks, waitTime)
                task.wait(waitTime)

                if not scriptAlive or not chatSpamActive or generation ~= chatSpamGeneration then break end

                local footerOk, footerErr = sendChatMessage(fixedSpamMessage)
                if not footerOk then
                    stopChatSpam("Fixed message error: " .. tostring(footerErr))
                    break
                end

                spamStatus.Text = string.format("Fixed message sent • next message in %.1fs", waitTime)
                task.wait(waitTime)
            end
        end
        chatSpamLoopRunning = false
        if not chatSpamActive then
            spamToggleBtn.Text = "START SPAM"
            spamToggleBtn.BackgroundColor3 = Color3.fromRGB(55,55,55)
        end
    end)
end

bind(spamToggleBtn.MouseButton1Click, function()
    if chatSpamActive then stopChatSpam("Chat spam stopped.") else startChatSpam() end
end)

bind(spamIntervalBox.FocusLost, function()
    local value = tonumber(spamIntervalBox.Text)
    spamIntervalBox.Text = tostring(math.max(1, math.min(value or 3.5, 60)))
end)


-- Performance pass: cached target resolution, event-driven Anti-Fling, tracked Anti-Kill changes,
-- reduced hot-loop/status work, and conservative fast-target prediction.
-- Final event wiring / lifecycle
local function cleanup()
    if not scriptAlive then return end
    scriptAlive = false
    flingActive = false
    hiddenfling = false
    chatSpamActive = false
    chatSpamGeneration += 1

    -- Restore game state before dropping the feature flags.
    pcall(disconnectAntiFlingTracking)
    pcall(clearAntiFlingChanges)

    if AntiKillPartsEnabled then
        pcall(function()
            for part, originalCanTouch in pairs(antiKillModifiedParts) do
                if part and part.Parent then
                    part.CanTouch = originalCanTouch
                end
                antiKillModifiedParts[part] = nil
            end
        end)
    end

    if isNoclipEnabled then
        pcall(disableNoclip)
    end

    AntiFlingEnabled = false
    AntiKillPartsEnabled = false
    isNoclipEnabled = false

    if SteppedConnection then pcall(function() SteppedConnection:Disconnect() end) SteppedConnection = nil end
    if antiAFKConnection then pcall(function() antiAFKConnection:Disconnect() end) antiAFKConnection = nil end

    disconnectList(messageEditorConnections)
    disconnectList(playerRowConnections)
    disconnectList(uiConnections)

    if screenGui and screenGui.Parent then
        screenGui:Destroy()
    end

    if env[ENV_KEY] == cleanup then
        env[ENV_KEY] = nil
    end
end

env[ENV_KEY] = cleanup
bind(closeBtn.MouseButton1Click, cleanup)

bind(localPlayer.CharacterAdded, function()
    if not scriptAlive then return end
    if isNoclipEnabled then
        task.defer(enableNoclip)
    end
    if AntiKillPartsEnabled then
        task.defer(applyAntiKillParts)
    end
end)

bind(Players.PlayerAdded, function(player)
    if not scriptAlive then return end
    friendCache[player.UserId] = nil
    friendCacheTime[player.UserId] = nil
    invalidateTargetCache()

    if persistentTargets[player.UserId] then
        selectedTargets[player.UserId] = player
        invalidateTargetCache()
    end

    if AntiFlingEnabled then
        trackAntiFlingPlayer(player)
    end

    task.defer(function()
        rebuildPlayerSelector()
        if flingActive then
            processedPlayers = {}
            for _, target in ipairs(getPlayers(inputBox.Text)) do
                processedPlayers[target] = true
            end
            updateTargetStatus()
        end
    end)
end)

bind(Players.PlayerRemoving, function(player)
    invalidateTargetCache()
    if antiFlingPlayerConnections[player] then
        pcall(function() antiFlingPlayerConnections[player]:Disconnect() end)
        antiFlingPlayerConnections[player] = nil
    end
    selectedTargets[player.UserId] = nil
    selectedIgnored[player.UserId] = nil
    friendCache[player.UserId] = nil
    friendCacheTime[player.UserId] = nil
    task.defer(rebuildPlayerSelector)
end)

-- Startup states: Anti Kill ON, Anti Fling OFF, Anti-AFK OFF, Noclip OFF.
if not AntiKillPartsEnabled then
    AntiKillPartsEnabled = true
    antiKillBtn.Text = "Anti Kill Parts: ON"
    antiKillBtn.BackgroundColor3 = Color3.fromRGB(80,20,20)
    applyAntiKillParts()
end

AntiFlingEnabled = false
antiFlingBtn.Text = "Anti Fling: OFF"
antiFlingBtn.BackgroundColor3 = Color3.fromRGB(55,55,55)

setAntiAFK(true)
antiAFKBtn.Text = "Anti-AFK: ON"
antiAFKBtn.BackgroundColor3 = Color3.fromRGB(80,20,20)

-- Periodic status refresh: low-frequency, no frame loop.
task.spawn(function()
    while scriptAlive do
        updateTargetStatus()
        if currentSelectorMode == "targets" or currentSelectorMode == "ignore" then
            -- Only refresh the player selector when the server population changes
            -- or the user searches; avoid rebuilding it on every tick.
        end
        task.wait(0.75)
    end
end)

rebuildPlayerSelector()
selectorDrop.Visible = false
rebuildMessageEditor()
setTab(false)
updateTargetStatus()
updateStatusText("Status: Ready")

