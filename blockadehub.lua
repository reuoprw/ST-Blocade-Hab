--[[ 
    Metaforce Update Notice (Centered Card + 2 Min Timer)
]]

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local guiName = "MetaforceUpdateNoticeGui"
local durationSeconds = 120 -- 2 минуты

for _, oldGui in ipairs(CoreGui:GetChildren()) do
    if oldGui.Name == guiName then
        oldGui:Destroy()
    end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = guiName
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 10000

local Card = Instance.new("Frame")
Card.Name = "UpdateCard"
Card.Size = UDim2.new(0, 380, 0, 152)
Card.Position = UDim2.new(0.5, 0, 0.5, 0)
Card.AnchorPoint = Vector2.new(0.5, 0.5)
Card.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Card.BackgroundTransparency = 1
Card.BorderSizePixel = 0
Card.ClipsDescendants = true
Card.Parent = ScreenGui

local cardCorner = Instance.new("UICorner")
cardCorner.CornerRadius = UDim.new(0, 12)
cardCorner.Parent = Card

local cardStroke = Instance.new("UIStroke")
cardStroke.Color = Color3.fromRGB(155, 70, 245)
cardStroke.Thickness = 1.4
cardStroke.Transparency = 1
cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
cardStroke.Parent = Card

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 36)
topBar.BackgroundTransparency = 1
topBar.Parent = Card

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 140, 1, 0)
titleLabel.Position = UDim2.new(0, 16, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Metaforce"
titleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
titleLabel.TextTransparency = 1
titleLabel.TextSize = 15
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local versionLabel = Instance.new("TextLabel")
versionLabel.Size = UDim2.new(0, 50, 1, 0)
versionLabel.Position = UDim2.new(0, 96, 0, 1)
versionLabel.BackgroundTransparency = 1
versionLabel.Text = "1.3"
versionLabel.TextColor3 = Color3.fromRGB(175, 110, 255)
versionLabel.TextTransparency = 1
versionLabel.TextSize = 12
versionLabel.Font = Enum.Font.GothamBold
versionLabel.TextXAlignment = Enum.TextXAlignment.Left
versionLabel.Parent = topBar

local timerLabel = Instance.new("TextLabel")
timerLabel.Size = UDim2.new(0, 80, 1, 0)
timerLabel.Position = UDim2.new(1, -96, 0, 0)
timerLabel.BackgroundTransparency = 1
timerLabel.Text = "02:00"
timerLabel.TextColor3 = Color3.fromRGB(195, 130, 255)
timerLabel.TextTransparency = 1
timerLabel.TextSize = 13
timerLabel.Font = Enum.Font.GothamBold
timerLabel.TextXAlignment = Enum.TextXAlignment.Right
timerLabel.Parent = topBar

local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -24, 0, 2)
divider.Position = UDim2.new(0, 12, 0, 36)
divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
divider.BackgroundTransparency = 1
divider.BorderSizePixel = 0
divider.Parent = Card

local dividerGrad = Instance.new("UIGradient")
dividerGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(165, 65, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(115, 35, 215)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 65, 255))
})
dividerGrad.Parent = divider

local msgLabel = Instance.new("TextLabel")
msgLabel.Size = UDim2.new(1, -32, 0, 54)
msgLabel.Position = UDim2.new(0, 16, 0, 46)
msgLabel.BackgroundTransparency = 1
msgLabel.Text = "ждите идет обновление:)"
msgLabel.TextColor3 = Color3.fromRGB(235, 235, 235)
msgLabel.TextTransparency = 1
msgLabel.TextSize = 15
msgLabel.Font = Enum.Font.GothamBold
msgLabel.TextWrapped = true
msgLabel.TextXAlignment = Enum.TextXAlignment.Center
msgLabel.TextYAlignment = Enum.TextYAlignment.Center
msgLabel.Parent = Card

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(1, -32, 0, 6)
barBg.Position = UDim2.new(0, 16, 1, -20)
barBg.BackgroundColor3 = Color3.fromRGB(28, 18, 42)
barBg.BackgroundTransparency = 1
barBg.BorderSizePixel = 0
barBg.Parent = Card

local barBgCorner = Instance.new("UICorner")
barBgCorner.CornerRadius = UDim.new(1, 0)
barBgCorner.Parent = barBg

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(1, 0, 1, 0)
barFill.Position = UDim2.new(0, 0, 0, 0)
barFill.BackgroundColor3 = Color3.fromRGB(160, 65, 255)
barFill.BackgroundTransparency = 1
barFill.BorderSizePixel = 0
barFill.Parent = barBg

local barFillCorner = Instance.new("UICorner")
barFillCorner.CornerRadius = UDim.new(1, 0)
barFillCorner.Parent = barFill

local showTweenInfo = TweenInfo.new(0.35, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
TweenService:Create(Card, showTweenInfo, {BackgroundTransparency = 0.08}):Play()
TweenService:Create(cardStroke, showTweenInfo, {Transparency = 0}):Play()
TweenService:Create(titleLabel, showTweenInfo, {TextTransparency = 0}):Play()
TweenService:Create(versionLabel, showTweenInfo, {TextTransparency = 0}):Play()
TweenService:Create(timerLabel, showTweenInfo, {TextTransparency = 0}):Play()
TweenService:Create(divider, showTweenInfo, {BackgroundTransparency = 0}):Play()
TweenService:Create(msgLabel, showTweenInfo, {TextTransparency = 0}):Play()
TweenService:Create(barBg, showTweenInfo, {BackgroundTransparency = 0}):Play()
TweenService:Create(barFill, showTweenInfo, {BackgroundTransparency = 0}):Play()

task.spawn(function()
    local startTime = os.clock()
    local endTime = startTime + durationSeconds

    while ScreenGui.Parent do
        local now = os.clock()
        local remaining = math.max(0, math.ceil(endTime - now))
        local ratio = math.clamp((endTime - now) / durationSeconds, 0, 1)

        local mins = math.floor(remaining / 60)
        local secs = remaining % 60
        timerLabel.Text = string.format("%02d:%02d", mins, secs)
        barFill.Size = UDim2.new(ratio, 0, 1, 0)

        if remaining <= 0 then
            break
        end
        task.wait(0.1)
    end

    if not ScreenGui.Parent then return end

    local hideTweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(Card, hideTweenInfo, {BackgroundTransparency = 1}):Play()
    TweenService:Create(cardStroke, hideTweenInfo, {Transparency = 1}):Play()
    TweenService:Create(titleLabel, hideTweenInfo, {TextTransparency = 1}):Play()
    TweenService:Create(versionLabel, hideTweenInfo, {TextTransparency = 1}):Play()
    TweenService:Create(timerLabel, hideTweenInfo, {TextTransparency = 1}):Play()
    TweenService:Create(divider, hideTweenInfo, {BackgroundTransparency = 1}):Play()
    TweenService:Create(msgLabel, hideTweenInfo, {TextTransparency = 1}):Play()
    TweenService:Create(barBg, hideTweenInfo, {BackgroundTransparency = 1}):Play()
    TweenService:Create(barFill, hideTweenInfo, {BackgroundTransparency = 1}):Play()
    task.wait(0.45)

    if ScreenGui.Parent then
        ScreenGui:Destroy()
    end
end)
