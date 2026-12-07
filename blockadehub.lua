--[[ 
    Metaforce (VaisHub Complete) + Holdaut Farm + Auto Ready (Instant Walk) + Auto Farm (Enemies/Toilets) + Auto Attack + Auto Reset (Low HP)
]]

-- [СЕРВИСЫ]
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VIM = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local guiName = "VaisHubComplete"

-- [ОЧИСТКА]
for _, oldGui in ipairs(CoreGui:GetChildren()) do
    if oldGui.Name == guiName or oldGui.Name == "ExactCenteredBar" or oldGui.Name == "CleanMiniBar" or oldGui.Name == "ExactBottomBar" or oldGui.Name == "VaisLoadingScreenTransparent" then
        oldGui:Destroy()
    end
end

-- ==========================================
-- [ЭКРАН ЗАГРУЗКИ]
-- ==========================================
local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Name = "VaisLoadingScreenTransparent"
LoadingGui.Parent = CoreGui
LoadingGui.ResetOnSpawn = false
LoadingGui.IgnoreGuiInset = true
LoadingGui.DisplayOrder = 9999

local LoadBackground = Instance.new("Frame")
LoadBackground.Size = UDim2.new(1, 0, 1, 0)
LoadBackground.BackgroundTransparency = 1
LoadBackground.BorderSizePixel = 0
LoadBackground.Parent = LoadingGui

local LoadCard = Instance.new("Frame")
LoadCard.Size = UDim2.new(0, 360, 0, 130)
LoadCard.AnchorPoint = Vector2.new(0.5, 0.5)
LoadCard.Position = UDim2.new(0.5, 0, 0.5, 0)
LoadCard.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
LoadCard.BackgroundTransparency = 0.15
LoadCard.BorderSizePixel = 0
LoadCard.Parent = LoadBackground

local loadCardCorner = Instance.new("UICorner")
loadCardCorner.CornerRadius = UDim.new(0, 12)
loadCardCorner.Parent = LoadCard

local loadCardStroke = Instance.new("UIStroke")
loadCardStroke.Color = Color3.fromRGB(45, 45, 45)
loadCardStroke.Thickness = 1.2
loadCardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
loadCardStroke.Parent = LoadCard

local LoadTitleLabel = Instance.new("TextLabel")
LoadTitleLabel.Size = UDim2.new(1, -32, 0, 24)
LoadTitleLabel.Position = UDim2.new(0, 16, 0, 16)
LoadTitleLabel.BackgroundTransparency = 1
LoadTitleLabel.Text = "METAFORCE INITIALIZATION"
LoadTitleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
LoadTitleLabel.TextSize = 14
LoadTitleLabel.Font = Enum.Font.GothamBold
LoadTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
LoadTitleLabel.Parent = LoadCard

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -32, 0, 18)
StatusLabel.Position = UDim2.new(0, 16, 0, 42)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Connecting..."
StatusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
StatusLabel.TextSize = 12
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = LoadCard

local BarBg = Instance.new("Frame")
BarBg.Size = UDim2.new(1, -32, 0, 6)
BarBg.Position = UDim2.new(0, 16, 1, -26)
BarBg.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
BarBg.BorderSizePixel = 0
BarBg.Parent = LoadCard

local barBgCorner = Instance.new("UICorner")
barBgCorner.CornerRadius = UDim.new(1, 0)
barBgCorner.Parent = BarBg

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.Position = UDim2.new(0, 0, 0, 0)
BarFill.BackgroundColor3 = Color3.fromRGB(0, 205, 185)
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBg

local barFillCorner = Instance.new("UICorner")
barFillCorner.CornerRadius = UDim.new(1, 0)
barFillCorner.Parent = BarFill

local function setStage(progressVal, statusText)
    StatusLabel.Text = statusText
    TweenService:Create(BarFill, TweenInfo.new(0.35, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
        Size = UDim2.new(progressVal, 0, 1, 0)
    }):Play()
end

setStage(0.15, "Checking game services...")
pcall(function() local _ = Players.LocalPlayer end)
task.wait(0.25)

setStage(0.40, "Waiting for character...")
local char = player.Character or player.CharacterAdded:Wait()
local _ = char:WaitForChild("Humanoid", 5)
task.wait(0.25)

setStage(0.70, "Preloading assets...")
pcall(function()
    local assets = workspace:GetChildren()
    if #assets > 0 then
        ContentProvider:PreloadAsync({assets[1]})
    end
end)
task.wait(0.3)

setStage(0.90, "Initializing Metaforce...")
task.wait(0.3)

setStage(1.00, "Loaded successfully!")
task.wait(0.4)

local fadeInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
TweenService:Create(LoadCard, fadeInfo, {BackgroundTransparency = 1}):Play()
TweenService:Create(loadCardStroke, fadeInfo, {Transparency = 1}):Play()
TweenService:Create(LoadTitleLabel, fadeInfo, {TextTransparency = 1}):Play()
TweenService:Create(StatusLabel, fadeInfo, {TextTransparency = 1}):Play()
TweenService:Create(BarBg, fadeInfo, {BackgroundTransparency = 1}):Play()
TweenService:Create(BarFill, fadeInfo, {BackgroundTransparency = 1}):Play()
task.wait(0.5)
LoadingGui:Destroy()


-- ==========================================
-- [ГЛАВНЫЙ КОНТЕЙНЕР ЧИТА]
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = guiName
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

local flying = false
local flightSpeed = 100
local currentWalkSpeed = 16
local currentJumpPower = 50
local currentFOV = 70
local keys = {W = false, S = false, A = false, D = false, Space = false, LeftControl = false}
local bv, bg

_G.NoClipEnabled = false
_G.FlightEnabled = false

local noclipConnection
local flightStrokeRef, noclipStrokeRef

-- [СОСТОЯНИЯ AUTO RESET ПРИ ОЧЕНЬ МАЛОМ HP]
local autoResetEnabled = true
local lowHpThreshold = 3 -- Срабатывает при очень малом количестве HP (<= 3)
local spawnGraceUntil = 0
local resetDebounce = false
local healthConn = nil

local function armSpawnGrace(duration)
    spawnGraceUntil = os.clock() + (duration or 1.2)
end

local function isLowHealth(hum)
    if not hum or hum.Health <= 0 then return false end
    local effectiveThreshold = lowHpThreshold
    if hum.MaxHealth > 0 then
        -- Поддержка случаев, если MaxHealth нестандартный, но при стандартном 100 это <= 3 HP
        effectiveThreshold = math.max(lowHpThreshold, math.floor(hum.MaxHealth * 0.03))
    end
    return hum.Health <= effectiveThreshold
end

local function triggerCharacterReset(hum)
    if resetDebounce or not hum or hum.Health <= 0 then return end
    resetDebounce = true
    pcall(function()
        hum.Health = 0
    end)
    task.delay(1.5, function()
        resetDebounce = false
    end)
end

local function bindHumanoidHealthWatch(character)
    if healthConn then
        healthConn:Disconnect()
        healthConn = nil
    end
    armSpawnGrace(1.2)

    local hum = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 5)
    if not hum then return end

    healthConn = hum.HealthChanged:Connect(function(_)
        if not autoResetEnabled then return end
        if os.clock() < spawnGraceUntil then return end
        if isLowHealth(hum) then
            triggerCharacterReset(hum)
        end
    end)
end

if player.Character then
    bindHumanoidHealthWatch(player.Character)
end

-- [ПЕРЕМЕННЫЕ ДЛЯ АВТОГОЛОСОВАНИЯ]
local autoVoteTurn = false
local selectedVoteMode = "Normal"
local voteModesList = {
    "Normal", "Hard", "VeryHard", "Insane", "Nightmare", 
    "BossRush", "ThunderStorm", "Zombie", "ZombieV2", "Christmas", 
    "Hell", "DarkDimension", "Astro", "AstroV2", "BattleArmorAct1", 
    "Soundwave", "Halloween"
}

-- Цикл автоголосования
task.spawn(function()
    while true do
        task.wait(0.01)
        if autoVoteTurn and selectedVoteMode ~= "" then
            pcall(function()
                local play = player.PlayerGui:FindFirstChild("Play")
                if play then
                    local voteScreen = play:FindFirstChild("VoteScreen")
                    if voteScreen and voteScreen.Visible then
                        local event = ReplicatedStorage:FindFirstChild("Vote")
                        if event then 
                            event:FireServer(selectedVoteMode) 
                        end
                    end
                end
            end)
        end
    end
end)

-- [ФУНКЦИИ АВТО-ФАРМА, АВТО-АТАКИ И АВТО-ГОТОВНОСТИ]
local autoFarmTurn = false
local autoAttackTurn = false
local autoReadyTurn = false
local cachedReadyZone = nil
local farmDelay = 0.2
local enemyDetectedTime = 0
local waitingForFarm = false
local attackDebounce = false
local readyGoalPos = nil
local lastMoveIssueTime = 0

local function findReadyZone()
    local maps = workspace:FindFirstChild("Maps") or workspace:FindFirstChild("Map")
    local targetFolder = maps or workspace
    for _, v in ipairs(targetFolder:GetChildren()) do
        if v:IsA("BasePart") and (v.Name:lower():find("ready") or v.Name:lower():find("zone")) then
            return v
        end
    end
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and (v.Name:lower():find("ready") or v.Name:lower():find("zone")) then
            return v
        end
    end
    return nil
end

local function pickReadyGoal(zonePart)
    if not zonePart then return nil end
    local angle = math.random() * math.pi * 2
    local offset = math.random() * 2.5
    return zonePart.Position + Vector3.new(math.cos(angle) * offset, 0, math.sin(angle) * offset)
end

local function stepAutoReadyWalk()
    if not autoReadyTurn then
        readyGoalPos = nil
        return
    end
    if not cachedReadyZone or not cachedReadyZone:IsDescendantOf(workspace) then
        cachedReadyZone = findReadyZone()
        readyGoalPos = nil
    end
    if not cachedReadyZone or not cachedReadyZone:IsDescendantOf(workspace) then return end

    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp or hum.Health <= 0 then return end

    local zoneDist = (cachedReadyZone.Position - hrp.Position).Magnitude
    if zoneDist > 250 then return end

    if not readyGoalPos or (readyGoalPos - cachedReadyZone.Position).Magnitude > 12 then
        readyGoalPos = pickReadyGoal(cachedReadyZone)
    end

    if readyGoalPos and (readyGoalPos - hrp.Position).Magnitude > 2.5 then
        local now = os.clock()
        if now - lastMoveIssueTime >= 0.25 then
            lastMoveIssueTime = now
            hum:MoveTo(readyGoalPos)
        end
    end
end

-- Логика Авто-Фарма (из блокады 0.9_2 с задержкой 0.2s и телепортацией) + Авто-Атака + лёгкий Auto Ready
RunService.Heartbeat:Connect(function()
    if autoFarmTurn and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChildOfClass("Humanoid") and player.Character.Humanoid.Health > 0 then
        local t = nil
        local liv = workspace:FindFirstChild("Living")
        if liv then 
            for _, m in pairs(liv:GetChildren()) do 
                if m:FindFirstChild("Humanoid") and m.Humanoid.Health > 0 and m:FindFirstChild("AI") then 
                    t = m 
                    break 
                end 
            end 
        end

        if t and t:FindFirstChild("HumanoidRootPart") then 
            if not waitingForFarm then 
                waitingForFarm = true
                enemyDetectedTime = tick() 
            end 
            if tick() - enemyDetectedTime >= farmDelay then 
                player.Character.HumanoidRootPart.CFrame = t.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4) 
            end 
        else 
            waitingForFarm = false 
        end
    else 
        waitingForFarm = false 
    end

    if autoAttackTurn and not attackDebounce then 
        attackDebounce = true
        pcall(function()
            VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
            task.wait(0.05)
            VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)
        end)
        task.delay(0.5, function() 
            attackDebounce = false 
        end) 
    end

    if autoReadyTurn then
        stepAutoReadyWalk()
    end
end)

-- Фоновое обновление кэша зоны раз в 2 сек (без лагов)
task.spawn(function()
    while true do
        task.wait(2)
        if autoReadyTurn and (not cachedReadyZone or not cachedReadyZone:IsDescendantOf(workspace)) then
            cachedReadyZone = findReadyZone()
        end
    end
end)

-- [ОПТИМИЗИРОВАННЫЙ ESP БЕЗ ЛАГОВ]
local othersEspActive = false
local meEspActive = false
local mobEspActive = false
local otherHighlights = {}
local otherConnections = {}
local mobHighlights = {}
local myHighlight = nil

local function applyHighlight(target, outlineColor, fillColor, fillTransparency)
    if not target or not target.Parent then return nil end
    local existing = target:FindFirstChild("MetaforceCustomHighlight")
    if existing and existing:IsA("Highlight") then
        existing.Adornee = target
        existing.OutlineColor = outlineColor
        existing.FillColor = fillColor or outlineColor
        existing.FillTransparency = fillTransparency or 1
        existing.OutlineTransparency = 0
        existing.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        return existing
    end

    local hl = Instance.new("Highlight")
    hl.Name = "MetaforceCustomHighlight"
    hl.Adornee = target
    hl.OutlineColor = outlineColor
    hl.FillColor = fillColor or outlineColor
    hl.FillTransparency = fillTransparency or 1
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = target
    return hl
end

local function clearMobEsp()
    for model, hl in pairs(mobHighlights) do
        if hl and hl.Parent then
            hl:Destroy()
        elseif model and model.Parent then
            local extra = model:FindFirstChild("MetaforceCustomHighlight")
            if extra then extra:Destroy() end
        end
        mobHighlights[model] = nil
    end
end

local function isMobModel(obj)
    if not obj:IsA("Model") or obj == player.Character or Players:GetPlayerFromCharacter(obj) then
        return false
    end
    local hum = obj:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then
        return false
    end
    if obj:FindFirstChild("AI") then
        return true
    end
    local lowerName = obj.Name:lower()
    return lowerName:find("skibidi") or lowerName:find("mob") or lowerName:find("enemy") or lowerName:find("toilet")
end

local function refreshMobEsp()
    if not mobEspActive then
        clearMobEsp()
        return
    end

    local activeModels = {}
    local living = workspace:FindFirstChild("Living")
    local scanRoots = living and {living} or {workspace}

    for _, root in ipairs(scanRoots) do
        for _, obj in ipairs(root:GetDescendants()) do
            if isMobModel(obj) then
                activeModels[obj] = true
                if not mobHighlights[obj] or not mobHighlights[obj].Parent then
                    mobHighlights[obj] = applyHighlight(obj, Color3.fromRGB(255, 50, 50), Color3.fromRGB(255, 0, 0), 0.7)
                end
            end
        end
    end

    for model, hl in pairs(mobHighlights) do
        if not activeModels[model] or not model.Parent then
            if hl and hl.Parent then hl:Destroy() end
            mobHighlights[model] = nil
        end
    end
end

local function clearOthersEsp()
    for p, conn in pairs(otherConnections) do
        if conn then conn:Disconnect() end
        otherConnections[p] = nil
    end
    for p, h in pairs(otherHighlights) do
        if h and h.Parent then h:Destroy() end
        otherHighlights[p] = nil
    end
end

local function updateOthersEsp()
    clearOthersEsp()
    if not othersEspActive then return end

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            if p.Character then
                otherHighlights[p] = applyHighlight(p.Character, Color3.fromRGB(0, 255, 220))
            end
            otherConnections[p] = p.CharacterAdded:Connect(function(newChar)
                if othersEspActive then
                    task.wait(0.2)
                    if othersEspActive and p.Character == newChar then
                        otherHighlights[p] = applyHighlight(newChar, Color3.fromRGB(0, 255, 220))
                    end
                end
            end)
        end
    end
end

Players.PlayerAdded:Connect(function(p)
    if p ~= player and othersEspActive then
        if otherConnections[p] then otherConnections[p]:Disconnect() end
        otherConnections[p] = p.CharacterAdded:Connect(function(newChar)
            if othersEspActive then
                task.wait(0.2)
                if othersEspActive and p.Character == newChar then
                    otherHighlights[p] = applyHighlight(newChar, Color3.fromRGB(0, 255, 220))
                end
            end
        end)
        if p.Character then
            otherHighlights[p] = applyHighlight(p.Character, Color3.fromRGB(0, 255, 220))
        end
    end
end)

Players.PlayerRemoving:Connect(function(p)
    if otherConnections[p] then
        otherConnections[p]:Disconnect()
        otherConnections[p] = nil
    end
    if otherHighlights[p] then
        if otherHighlights[p].Parent then otherHighlights[p]:Destroy() end
        otherHighlights[p] = nil
    end
end)

local function updateMeEsp(state)
    meEspActive = state
    local char = player.Character
    if meEspActive and char then
        myHighlight = applyHighlight(char, Color3.fromRGB(255, 100, 255))
    else
        if myHighlight and myHighlight.Parent then
            myHighlight:Destroy()
        end
        if char then
            local extra = char:FindFirstChild("MetaforceCustomHighlight")
            if extra then extra:Destroy() end
        end
        myHighlight = nil
    end
end

task.spawn(function()
    while true do
        if mobEspActive then
            refreshMobEsp()
            task.wait(2)
        else
            clearMobEsp()
            task.wait(0.5)
        end
    end
end)

local function updateFlightState(enable, strokeObj, defaultColor)
    flying = enable
    _G.FlightEnabled = enable
    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if enable then
        if strokeObj then
            TweenService:Create(strokeObj, TweenInfo.new(0.2), {Thickness = 2.5, Color = Color3.fromRGB(255, 255, 255)}):Play()
        end
        if hrp and hum then
            hum.PlatformStand = true
            bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bv.Velocity = Vector3.new(0, 0, 0)
            bv.Parent = hrp
            
            bg = Instance.new("BodyGyro")
            bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bg.P = 9000
            bg.Parent = hrp
        end
    else
        if strokeObj then
            TweenService:Create(strokeObj, TweenInfo.new(0.2), {Thickness = 1.1, Color = defaultColor}):Play()
        end
        if hum then hum.PlatformStand = false end
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
    end
end

RunService.RenderStepped:Connect(function()
    if flying and player.Character then
        local char = player.Character
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local cam = workspace.CurrentCamera
        if hrp and cam then
            local moveDir = Vector3.new(0, 0, 0)
            if keys.W then moveDir = moveDir + cam.CFrame.LookVector end
            if keys.S then moveDir = moveDir - cam.CFrame.LookVector end
            if keys.A then moveDir = moveDir - cam.CFrame.RightVector end
            if keys.D then moveDir = moveDir + cam.CFrame.RightVector end
            if keys.Space then moveDir = moveDir + Vector3.new(0, 1, 0) end
            if keys.LeftControl then moveDir = moveDir - Vector3.new(0, 1, 0) end
            
            if moveDir.Magnitude > 0 then
                bv.Velocity = moveDir.Unit * flightSpeed
            else
                bv.Velocity = cam.CFrame.LookVector * (flightSpeed * 0.5) + Vector3.new(0, 0.1, 0)
            end
            bg.CFrame = cam.CFrame
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if not gp then
        if input.KeyCode == Enum.KeyCode.W then keys.W = true end
        if input.KeyCode == Enum.KeyCode.S then keys.S = true end
        if input.KeyCode == Enum.KeyCode.A then keys.A = true end
        if input.KeyCode == Enum.KeyCode.D then keys.D = true end
        if input.KeyCode == Enum.KeyCode.Space then keys.Space = true end
        if input.KeyCode == Enum.KeyCode.LeftControl then keys.LeftControl = true end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.W then keys.W = false end
    if input.KeyCode == Enum.KeyCode.S then keys.S = false end
    if input.KeyCode == Enum.KeyCode.A then keys.A = false end
    if input.KeyCode == Enum.KeyCode.D then keys.D = false end
    if input.KeyCode == Enum.KeyCode.Space then keys.Space = false end
    if input.KeyCode == Enum.KeyCode.LeftControl then keys.LeftControl = false end
end)

Players.LocalPlayer.CharacterAdded:Connect(function(char)
    readyGoalPos = nil
    bindHumanoidHealthWatch(char)

    task.wait(0.6)
    local hum = char:WaitForChild("Humanoid", 5)
    if hum then
        hum.WalkSpeed = currentWalkSpeed
        hum.UseJumpPower = true
        hum.JumpPower = currentJumpPower
    end

    if workspace.CurrentCamera then
        workspace.CurrentCamera.FieldOfView = currentFOV
    end

    if _G.NoClipEnabled then
        if noclipConnection then noclipConnection:Disconnect() end
        noclipConnection = RunService.Stepped:Connect(function()
            local c = player.Character
            if c then
                for _, part in ipairs(c:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    end
    
    if _G.FlightEnabled then
        updateFlightState(true, flightStrokeRef, Color3.fromRGB(0, 170, 255))
    end

    if meEspActive then
        updateMeEsp(true)
    end
end)

RunService.Stepped:Connect(function()
    local char = player.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if currentWalkSpeed > 16 and hum.WalkSpeed < currentWalkSpeed then
                hum.WalkSpeed = currentWalkSpeed
            end

            if autoResetEnabled and os.clock() >= spawnGraceUntil and isLowHealth(hum) then
                triggerCharacterReset(hum)
            end
        end
    end
    if workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView ~= currentFOV then
        workspace.CurrentCamera.FieldOfView = currentFOV
    end
end)

local MainBar = Instance.new("Frame")
MainBar.Name = "MainBar"
MainBar.AnchorPoint = Vector2.new(0.5, 1)
MainBar.Size = UDim2.new(0, 420, 0, 46)
MainBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainBar.BorderSizePixel = 0
MainBar.Active = true
MainBar.Parent = ScreenGui

local isPanelHidden = false

local function updatePanelLayout()
    local cam = workspace.CurrentCamera
    local viewportSize = cam and cam.ViewportSize or Vector2.new(1920, 1080)
    
    if viewportSize.X < 450 then
        MainBar.Size = UDim2.new(0, math.min(viewportSize.X - 20, 420), 0, 46)
    else
        MainBar.Size = UDim2.new(0, 420, 0, 46)
    end

    local visPos = UDim2.new(0.5, 0, 1, -16)
    local hidPos = UDim2.new(0.5, 0, 1, 48)
    
    return visPos, hidPos
end

local visPos, hidPos = updatePanelLayout()
MainBar.Position = visPos

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        visPos, hidPos = updatePanelLayout()
        if not isPanelHidden then
            MainBar.Position = visPos
        else
            MainBar.Position = hidPos
        end
    end)
end

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainBar

local MainBarStroke = Instance.new("UIStroke")
MainBarStroke.Color = Color3.fromRGB(45, 45, 45)
MainBarStroke.Thickness = 1.2
MainBarStroke.Parent = MainBar

local ToggleButton = Instance.new("ImageButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Size = UDim2.new(0, 32, 0, 18)
ToggleButton.Position = UDim2.new(0.5, 0, 0, -14)
ToggleButton.AnchorPoint = Vector2.new(0.5, 1)
ToggleButton.BackgroundTransparency = 1
ToggleButton.Image = "rbxassetid://6034818372"
ToggleButton.ImageColor3 = Color3.fromRGB(220, 220, 220)
ToggleButton.Parent = MainBar

local BindButton = Instance.new("TextButton")
BindButton.Name = "BindButton"
BindButton.Size = UDim2.new(0, 26, 0, 26)
BindButton.Position = UDim2.new(1, -36, 0.5, -13)
BindButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
BindButton.Text = "⌨️"
BindButton.TextSize = 12
BindButton.TextColor3 = Color3.fromRGB(200, 200, 200)
BindButton.Parent = MainBar

local bindCorner = Instance.new("UICorner")
bindCorner.CornerRadius = UDim.new(0, 6)
bindCorner.Parent = BindButton

local bindStroke = Instance.new("UIStroke")
bindStroke.Color = Color3.fromRGB(60, 60, 60)
bindStroke.Thickness = 1.1
bindStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
bindStroke.Parent = BindButton

local customToggleKey = nil
local isWaitingForKey = false

local TimeLabel = Instance.new("TextLabel")
TimeLabel.Size = UDim2.new(0, 80, 1, 0)
TimeLabel.Position = UDim2.new(0, 16, 0, 0)
TimeLabel.BackgroundTransparency = 1
TimeLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
TimeLabel.TextSize = 15
TimeLabel.Font = Enum.Font.GothamBold
TimeLabel.TextXAlignment = Enum.TextXAlignment.Left
TimeLabel.Parent = MainBar

task.spawn(function()
    while ScreenGui.Parent do
        TimeLabel.Text = os.date("%H:%M")
        task.wait(1)
    end
end)

local ButtonsHolder = Instance.new("Frame")
ButtonsHolder.Size = UDim2.new(0, 80, 1, 0)
ButtonsHolder.Position = UDim2.new(0.5, -40, 0, 0)
ButtonsHolder.BackgroundTransparency = 1
ButtonsHolder.Parent = MainBar

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.FillDirection = Enum.FillDirection.Horizontal
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.Parent = ButtonsHolder

local function createButton(iconId, borderColor, gradColor, isThumbnail)
    local btn = Instance.new("ImageButton")
    btn.Size = UDim2.new(0, 34, 0, 34)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.Active = true
    btn.Parent = ButtonsHolder

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn

    local grad = Instance.new("UIGradient")
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
        ColorSequenceKeypoint.new(1, gradColor)
    })
    grad.Rotation = 90
    grad.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Color = borderColor
    stroke.Thickness = 1.2
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    stroke.Parent = btn

    local icon = Instance.new("ImageLabel")
    icon.Size = UDim2.new(0, 22, 0, 22)
    icon.Position = UDim2.new(0.5, -11, 0.5, -11)
    icon.BackgroundTransparency = 1
    icon.Image = iconId
    icon.ImageColor3 = borderColor

    if isThumbnail then
        icon.Size = UDim2.new(0, 26, 0, 26)
        icon.Position = UDim2.new(0.5, -13, 0.5, -13)
        icon.ImageColor3 = Color3.fromRGB(255, 255, 255)
        local iconCorner = Instance.new("UICorner")
        iconCorner.CornerRadius = UDim.new(1, 0)
        iconCorner.Parent = icon
    end
    
    icon.Parent = btn

    return btn, stroke
end

local success, thumbUrl = pcall(function()
    return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
end)
local playerIcon = success and thumbUrl or "rbxassetid://6023426915"

local profileBaseColor = Color3.fromRGB(0, 205, 185)
local folderBaseColor = Color3.fromRGB(225, 125, 35)

local btnProfile, strokeProfile = createButton(playerIcon, profileBaseColor, Color3.fromRGB(0, 65, 60), true)
local btnFolder, strokeFolder = createButton("rbxassetid://6031302932", folderBaseColor, Color3.fromRGB(65, 30, 10), false)

local activeBinds = {}

local function createWideMenu()
    local menu = Instance.new("Frame")
    menu.Name = "WideMenu"
    menu.Size = UDim2.new(0, 420, 0, 0)
    menu.Position = UDim2.new(0.5, 0, 0, -12)
    menu.AnchorPoint = Vector2.new(0.5, 1)
    menu.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    menu.BorderSizePixel = 0
    menu.ClipsDescendants = true
    menu.Visible = false
    menu.Parent = MainBar

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = menu

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(45, 45, 45)
    stroke.Thickness = 1.2
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    stroke.Parent = menu

    local titleHolder = Instance.new("Frame")
    titleHolder.Size = UDim2.new(1, -32, 0, 30)
    titleHolder.Position = UDim2.new(0, 16, 0, 14)
    titleHolder.BackgroundTransparency = 1
    titleHolder.Parent = menu

    local titleIcon = Instance.new("ImageLabel")
    titleIcon.Size = UDim2.new(0, 20, 0, 20)
    titleIcon.Position = UDim2.new(0, 0, 0.5, -10)
    titleIcon.BackgroundTransparency = 1
    titleIcon.Image = playerIcon
    titleIcon.ImageColor3 = Color3.fromRGB(240, 240, 240)
    titleIcon.Parent = titleHolder
    
    local iconCorner = Instance.new("UICorner")
    iconCorner.CornerRadius = UDim.new(1, 0)
    iconCorner.Parent = titleIcon

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -30, 1, 0)
    titleLabel.Position = UDim2.new(0, 30, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = player.DisplayName
    titleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
    titleLabel.TextSize = 16
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = titleHolder

    local leftCol = Instance.new("Frame")
    leftCol.Size = UDim2.new(0, 185, 0, 130)
    leftCol.Position = UDim2.new(0, 16, 0, 52)
    leftCol.BackgroundTransparency = 1
    leftCol.Parent = menu

    local propTitle = Instance.new("TextLabel")
    propTitle.Size = UDim2.new(1, 0, 0, 15)
    propTitle.BackgroundTransparency = 1
    propTitle.Text = "PLAYER PROPERTIES"
    propTitle.TextColor3 = Color3.fromRGB(130, 130, 130)
    propTitle.TextSize = 10
    propTitle.Font = Enum.Font.GothamBold
    propTitle.TextXAlignment = Enum.TextXAlignment.Left
    propTitle.Parent = leftCol

    local propList = Instance.new("UIListLayout")
    propList.FillDirection = Enum.FillDirection.Vertical
    propList.Padding = UDim.new(0, 6)
    propList.Parent = leftCol

    local function createInteractiveSlider(titleFormat, minVal, maxVal, defaultVal, barColor, fillColor, strokeColor, callback)
        local item = Instance.new("Frame")
        item.Size = UDim2.new(1, 0, 0, 24)
        item.BackgroundColor3 = barColor
        item.BorderSizePixel = 0
        item.Parent = leftCol

        local cornerItem = Instance.new("UICorner")
        cornerItem.CornerRadius = UDim.new(0, 6)
        cornerItem.Parent = item

        local itemStroke = Instance.new("UIStroke")
        itemStroke.Color = strokeColor
        itemStroke.Thickness = 1.1
        itemStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        itemStroke.Parent = item

        local fill = Instance.new("Frame")
        local initPercent = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
        fill.Size = UDim2.new(initPercent, 0, 1, 0)
        fill.BackgroundColor3 = fillColor
        fill.BorderSizePixel = 0
        fill.Parent = item

        local cornerFill = Instance.new("UICorner")
        cornerFill.CornerRadius = UDim.new(0, 6)
        cornerFill.Parent = fill

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.Position = UDim2.new(0, 10, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = string.format(titleFormat, defaultVal)
        lbl.TextColor3 = Color3.fromRGB(230, 230, 230)
        lbl.TextSize = 11
        lbl.Font = Enum.Font.GothamMedium
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.ZIndex = 2
        lbl.Parent = item

        local value = defaultVal
        local dragging = false

        local function updateSlider(input)
            local sizeX = item.AbsoluteSize.X
            local posRel = math.clamp((input.Position.X - item.AbsolutePosition.X) / sizeX, 0, 1)
            fill.Size = UDim2.new(posRel, 0, 1, 0)
            value = math.floor(minVal + (maxVal - minVal) * posRel)
            lbl.Text = string.format(titleFormat, value)
            if callback then callback(value) end
        end

        item.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                updateSlider(input)
            end
        end)

        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)

        UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                updateSlider(input)
            end
        end)
    end

    createInteractiveSlider("%d player speed", 16, 200, 16, Color3.fromRGB(25, 60, 35), Color3.fromRGB(40, 120, 60), Color3.fromRGB(45, 105, 60), function(val)
        currentWalkSpeed = val
        if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
            player.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = val
        end
    end)

    createInteractiveSlider("%d jump power", 50, 300, 50, Color3.fromRGB(25, 50, 75), Color3.fromRGB(40, 90, 140), Color3.fromRGB(45, 85, 125), function(val)
        currentJumpPower = val
        if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            hum.UseJumpPower = true
            hum.JumpPower = val
        end
    end)

    createInteractiveSlider("%d flight speed", 1, 200, 100, Color3.fromRGB(70, 30, 30), Color3.fromRGB(140, 50, 50), Color3.fromRGB(115, 50, 50), function(val)
        flightSpeed = val
    end)

    createInteractiveSlider("%d field of view", 70, 120, 70, Color3.fromRGB(65, 60, 25), Color3.fromRGB(130, 120, 40), Color3.fromRGB(105, 95, 40), function(val)
        currentFOV = val
        if workspace.CurrentCamera then
            workspace.CurrentCamera.FieldOfView = val
        end
    end)

    local rightCol = Instance.new("Frame")
    rightCol.Size = UDim2.new(0, 185, 0, 130)
    rightCol.Position = UDim2.new(1, -201, 0, 52)
    rightCol.BackgroundTransparency = 1
    rightCol.Parent = menu

    local actTitle = Instance.new("TextLabel")
    actTitle.Size = UDim2.new(1, 0, 0, 15)
    actTitle.BackgroundTransparency = 1
    actTitle.Text = "PLAYER ACTIONS"
    actTitle.TextColor3 = Color3.fromRGB(130, 130, 130)
    actTitle.TextSize = 10
    actTitle.Font = Enum.Font.GothamBold
    actTitle.TextXAlignment = Enum.TextXAlignment.Left
    actTitle.Parent = rightCol

    local gridHolder = Instance.new("Frame")
    gridHolder.Size = UDim2.new(1, 0, 0, 72)
    gridHolder.Position = UDim2.new(0, 0, 0, 20)
    gridHolder.BackgroundTransparency = 1
    gridHolder.Parent = rightCol

    local gridLayout = Instance.new("UIGridLayout")
    gridLayout.CellSize = UDim2.new(0, 34, 0, 30)
    gridLayout.CellPadding = UDim2.new(0, 6, 0, 6)
    gridLayout.FillDirection = Enum.FillDirection.Vertical
    gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
    gridLayout.Parent = gridHolder

    local orderCounter = 1
    local function getNextOrder()
        local current = orderCounter
        orderCounter = orderCounter + 1
        return current
    end

    local function createActionEmoji(emojiText, strokeColor, iconColor, onClick)
        local btn = Instance.new("ImageButton")
        btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        btn.LayoutOrder = getNextOrder()
        btn.Parent = gridHolder

        local cornerBtn = Instance.new("UICorner")
        cornerBtn.CornerRadius = UDim.new(0, 6)
        cornerBtn.Parent = btn

        local grad = Instance.new("UIGradient")
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20))
        })
        grad.Rotation = 90
        grad.Parent = btn

        local stroke = Instance.new("UIStroke")
        stroke.Color = strokeColor
        stroke.Thickness = 1.1
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        stroke.Parent = btn

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = emojiText
        lbl.TextColor3 = iconColor
        lbl.TextSize = 18
        lbl.Font = Enum.Font.GothamBold
        lbl.Parent = btn

        if onClick then
            btn.MouseButton1Click:Connect(function() onClick(btn, stroke) end)
        end
        return btn, stroke
    end

    local function createActionBindButton(actionId, strokeColor, iconColor, onBindTriggered)
        local btn = Instance.new("ImageButton")
        btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        btn.LayoutOrder = getNextOrder()
        btn.Parent = gridHolder

        local cornerBtn = Instance.new("UICorner")
        cornerBtn.CornerRadius = UDim.new(0, 6)
        cornerBtn.Parent = btn

        local grad = Instance.new("UIGradient")
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20))
        })
        grad.Rotation = 90
        grad.Parent = btn

        local stroke = Instance.new("UIStroke")
        stroke.Color = strokeColor
        stroke.Thickness = 1.1
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        stroke.Parent = btn

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = "⌨️"
        lbl.TextColor3 = iconColor
        lbl.TextSize = 13
        lbl.Font = Enum.Font.GothamBold
        lbl.Parent = btn

        local isWaiting = false
        local currentAssignedKey = nil

        btn.MouseButton1Click:Connect(function()
            isWaiting = true
            lbl.Text = "..."
            stroke.Color = Color3.fromRGB(255, 200, 50)
            
            task.spawn(function()
                local startTime = tick()
                while isWaiting and (tick() - startTime < 5) do
                    task.wait(0.1)
                end
                if isWaiting then
                    isWaiting = false
                    lbl.Text = currentAssignedKey and currentAssignedKey.Name:sub(1, 3) or "⌨️"
                    stroke.Color = strokeColor
                end
            end)
        end)

        UserInputService.InputBegan:Connect(function(input, gp)
            if isWaiting and input.UserInputType == Enum.UserInputType.Keyboard then
                isWaiting = false
                
                if actionId == "flight" and flying then
                    updateFlightState(false, flightStrokeRef, Color3.fromRGB(0, 170, 255))
                end

                for key, callback in pairs(activeBinds) do
                    if callback == onBindTriggered then
                        activeBinds[key] = nil
                    end
                end

                currentAssignedKey = input.KeyCode
                activeBinds[currentAssignedKey] = onBindTriggered

                local shortName = input.KeyCode.Name:sub(1, 3)
                lbl.Text = shortName
                stroke.Color = strokeColor
                return
            end
        end)

        return btn, stroke
    end

    local function createSoonButton(strokeColor)
        local btn = Instance.new("Frame")
        btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        btn.LayoutOrder = getNextOrder()
        btn.Parent = gridHolder

        local cornerBtn = Instance.new("UICorner")
        cornerBtn.CornerRadius = UDim.new(0, 6)
        cornerBtn.Parent = btn

        local grad = Instance.new("UIGradient")
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 30)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
        })
        grad.Rotation = 90
        grad.Parent = btn

        local stroke = Instance.new("UIStroke")
        stroke.Color = strokeColor
        stroke.Thickness = 1.1
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        stroke.Parent = btn

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = "SOON"
        lbl.TextColor3 = Color3.fromRGB(120, 120, 120)
        lbl.TextSize = 9
        lbl.Font = Enum.Font.GothamBold
        lbl.Parent = btn

        return btn, stroke
    end

    local function toggleNoclip(strokeObj)
        _G.NoClipEnabled = not _G.NoClipEnabled
        if _G.NoClipEnabled then
            if strokeObj then
                TweenService:Create(strokeObj, TweenInfo.new(0.2), {Thickness = 2.5, Color = Color3.fromRGB(255, 255, 255)}):Play()
            end
            noclipConnection = RunService.Stepped:Connect(function()
                local char = player.Character
                if char then
                    for _, part in ipairs(char:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end)
        else
            if strokeObj then
                TweenService:Create(strokeObj, TweenInfo.new(0.2), {Thickness = 1.1, Color = Color3.fromRGB(50, 180, 80)}):Play()
            end
            if noclipConnection then
                noclipConnection:Disconnect()
                noclipConnection = nil
            end
            
            local char = player.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        if part.Name == "UpperTorso" or part.Name == "LowerTorso" or part.Name == "Torso" then
                            part.CanCollide = true
                        else
                            part.CanCollide = false
                        end
                    end
                end
            end
        end
    end

    UserInputService.InputBegan:Connect(function(input, gp)
        if not gp and activeBinds[input.KeyCode] then
            activeBinds[input.KeyCode]()
        end
    end)

    flightStrokeRef = select(2, createActionEmoji("✈️", Color3.fromRGB(0, 170, 255), Color3.fromRGB(0, 170, 255), function(_, stroke) 
        updateFlightState(not flying, stroke, Color3.fromRGB(0, 170, 255))
        flightStrokeRef = stroke
    end))
    
    createActionBindButton("flight", Color3.fromRGB(0, 170, 255), Color3.fromRGB(0, 170, 255), function()
        updateFlightState(not flying, flightStrokeRef, Color3.fromRGB(0, 170, 255))
    end)

    noclipStrokeRef = select(2, createActionEmoji("🌀", Color3.fromRGB(50, 180, 80), Color3.fromRGB(50, 180, 80), function(_, stroke)
        toggleNoclip(stroke)
        noclipStrokeRef = stroke
    end))
    
    createActionBindButton("noclip", Color3.fromRGB(50, 180, 80), Color3.fromRGB(50, 180, 80), function()
        toggleNoclip(noclipStrokeRef)
    end)

    createSoonButton(Color3.fromRGB(70, 70, 70))
    createSoonButton(Color3.fromRGB(70, 70, 70))
    createSoonButton(Color3.fromRGB(70, 70, 70))
    createSoonButton(Color3.fromRGB(70, 70, 70))

    local bottomActions = Instance.new("Frame")
    bottomActions.Size = UDim2.new(1, 0, 0, 28)
    bottomActions.Position = UDim2.new(0, 0, 1, -28)
    bottomActions.BackgroundTransparency = 1
    bottomActions.Parent = rightCol

    local function createBottomButton(text, strokeColor, onClick)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0.48, 0, 1, 0)
        btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        btn.Text = text
        btn.TextColor3 = Color3.fromRGB(220, 220, 220)
        btn.TextSize = 11
        btn.Font = Enum.Font.GothamBold
        btn.Parent = bottomActions

        local cornerBtn = Instance.new("UICorner")
        cornerBtn.CornerRadius = UDim.new(0, 6)
        cornerBtn.Parent = btn

        local stroke = Instance.new("UIStroke")
        stroke.Color = strokeColor
        stroke.Thickness = 1.1
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        stroke.Parent = btn

        if text == "REJOIN" then
            btn.Position = UDim2.new(0, 0, 0, 0)
        else
            btn.Position = UDim2.new(0.52, 0, 0, 0)
        end

        btn.MouseButton1Click:Connect(function()
            if onClick then onClick() end
        end)
        return btn
    end

    createBottomButton("REJOIN", Color3.fromRGB(200, 50, 50), function()
        local ts = game:GetService("TeleportService")
        ts:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
    end)

    createBottomButton("SMALLSERVER", Color3.fromRGB(180, 130, 30), function()
        task.spawn(function()
            local success, result = pcall(function()
                local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
                return HttpService:JSONDecode(game:HttpGet(url))
            end)

            if success and result and result.data then
                for _, server in ipairs(result.data) do
                    if server.playing and server.maxPlayers and server.playing < server.maxPlayers and server.id ~= game.JobId then
                        TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, player)
                        break
                    end
                end
            else
                TeleportService:Teleport(game.PlaceId, player)
            end
        end)
    end)

    return menu
end

-- [ЦЕНТРАЛЬНОЕ МОДАЛЬНОЕ ОКНО СО ВКЛАДКАМИ]
local function createCenterModal()
    local isSidebarExpanded = false

    local modal = Instance.new("Frame")
    modal.Name = "CenterModal"
    modal.Size = UDim2.new(0, 0, 0, 0)
    modal.Position = UDim2.new(0.5, 0, 0.5, 0)
    modal.AnchorPoint = Vector2.new(0.5, 0.5)
    modal.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    modal.BorderSizePixel = 0
    modal.ClipsDescendants = true
    modal.Visible = false
    modal.Parent = ScreenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = modal

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(45, 45, 45)
    stroke.Thickness = 1.2
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    stroke.Parent = modal

    local topBar = Instance.new("Frame")
    topBar.Size = UDim2.new(1, 0, 0, 40)
    topBar.BackgroundTransparency = 1
    topBar.Parent = modal

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(0, 200, 1, 0)
    titleLabel.Position = UDim2.new(0, 16, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "Metaforce"
    titleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
    titleLabel.TextSize = 16
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = topBar

    local versionLabel = Instance.new("TextLabel")
    versionLabel.Size = UDim2.new(0, 50, 1, 0)
    versionLabel.Position = UDim2.new(0, 95, 0, 1)
    versionLabel.BackgroundTransparency = 1
    versionLabel.Text = "1.0"
    versionLabel.TextColor3 = Color3.fromRGB(130, 130, 130)
    versionLabel.TextSize = 12
    versionLabel.Font = Enum.Font.GothamMedium
    versionLabel.TextXAlignment = Enum.TextXAlignment.Left
    versionLabel.Parent = topBar

    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(1, -24, 0, 1)
    divider.Position = UDim2.new(0, 12, 0, 40)
    divider.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    divider.BorderSizePixel = 0
    divider.Parent = modal

    local sideMenu = Instance.new("Frame")
    sideMenu.Name = "SideMenu"
    sideMenu.Size = UDim2.new(0, 36, 1, -55)
    sideMenu.Position = UDim2.new(0, 12, 0, 48)
    sideMenu.BackgroundTransparency = 1
    sideMenu.ClipsDescendants = true
    sideMenu.Parent = modal

    local sideLayout = Instance.new("UIListLayout")
    sideLayout.FillDirection = Enum.FillDirection.Vertical
    sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    sideLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    sideLayout.Padding = UDim.new(0, 8)
    sideLayout.Parent = sideMenu

    local contentContainer = Instance.new("Frame")
    contentContainer.Name = "ContentContainer"
    contentContainer.Size = UDim2.new(1, -65, 1, -55)
    contentContainer.Position = UDim2.new(0, 58, 0, 48)
    contentContainer.BackgroundTransparency = 1
    contentContainer.Parent = modal

    local tabs = {}

    local function createTabContent(name)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, 0, 1, 0)
        frame.BackgroundTransparency = 1
        frame.BorderSizePixel = 0
        frame.Visible = false
        frame.Parent = contentContainer
        
        tabs[name] = frame
        return frame
    end

    local tabInfo = createTabContent("Info")
    local infoText = Instance.new("TextLabel")
    infoText.Size = UDim2.new(1, 0, 1, 0)
    infoText.Position = UDim2.new(0, 0, 0, 0)
    infoText.BackgroundTransparency = 1
    infoText.Text = "Welcome to Metaforce!\nA multi-functional script for Roblox.\n\nUpdate coming soon!"
    infoText.TextColor3 = Color3.fromRGB(200, 200, 200)
    infoText.TextSize = 13
    infoText.Font = Enum.Font.GothamMedium
    infoText.TextWrapped = true
    infoText.TextXAlignment = Enum.TextXAlignment.Left
    infoText.TextYAlignment = Enum.TextYAlignment.Top
    infoText.Parent = tabInfo

    local tabFarm = createTabContent("Farm")
    local farmScroll = Instance.new("ScrollingFrame")
    farmScroll.Size = UDim2.new(1, 0, 1, 0)
    farmScroll.BackgroundTransparency = 1
    farmScroll.BorderSizePixel = 0
    farmScroll.ScrollBarThickness = 4
    farmScroll.CanvasSize = UDim2.new(0, 0, 0, 220)
    farmScroll.Parent = tabFarm

    local farmList = Instance.new("UIListLayout")
    farmList.FillDirection = Enum.FillDirection.Vertical
    farmList.Padding = UDim.new(0, 8)
    farmList.Parent = farmScroll
    
    local function createToggle(parent, title, callback, initialState)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 32)
        btn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.Parent = parent

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 6)
        c.Parent = btn

        local s = Instance.new("UIStroke")
        s.Color = Color3.fromRGB(40, 40, 40)
        s.Thickness = 1.1
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = btn

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -12, 1, 0)
        lbl.Position = UDim2.new(0, 12, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = title
        lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
        lbl.TextSize = 12
        lbl.Font = Enum.Font.GothamMedium
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = btn

        local state = initialState == true
        local function applyVisualState(isOn, instant)
            local dur = instant and 0 or 0.2
            if isOn then
                TweenService:Create(btn, TweenInfo.new(dur), {BackgroundColor3 = Color3.fromRGB(0, 120, 215)}):Play()
                TweenService:Create(s, TweenInfo.new(dur), {Thickness = 1.5, Color = Color3.fromRGB(50, 200, 255)}):Play()
                TweenService:Create(lbl, TweenInfo.new(dur), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
            else
                TweenService:Create(btn, TweenInfo.new(dur), {BackgroundColor3 = Color3.fromRGB(22, 22, 22)}):Play()
                TweenService:Create(s, TweenInfo.new(dur), {Thickness = 1.1, Color = Color3.fromRGB(40, 40, 40)}):Play()
                TweenService:Create(lbl, TweenInfo.new(dur), {TextColor3 = Color3.fromRGB(200, 200, 200)}):Play()
            end
        end

        applyVisualState(state, true)

        btn.MouseButton1Click:Connect(function()
            state = not state
            applyVisualState(state, false)
            if callback then callback(state) end
        end)

        return btn, s, lbl
    end

    createToggle(farmScroll, "Auto Farm", function(v)
        autoFarmTurn = v
        if not v then
            waitingForFarm = false
        end
    end)

    createToggle(farmScroll, "Auto Attack", function(v)
        autoAttackTurn = v
    end)

    createToggle(farmScroll, "Auto Holdaut Farm", function(v)
        holdautFarmActive = v
        if not holdautFarmActive and holdautPlat then
            holdautPlat:Destroy()
            holdautPlat = nil
        end
    end)

    createToggle(farmScroll, "Auto Ready", function(v)
        autoReadyTurn = v
        readyGoalPos = nil
        if v then
            cachedReadyZone = findReadyZone()
            stepAutoReadyWalk()
        end
    end)

    local tabVisuals = createTabContent("Visuals")
    local visualsScroll = Instance.new("ScrollingFrame")
    visualsScroll.Size = UDim2.new(1, 0, 1, 0)
    visualsScroll.BackgroundTransparency = 1
    visualsScroll.BorderSizePixel = 0
    visualsScroll.ScrollBarThickness = 4
    visualsScroll.CanvasSize = UDim2.new(0, 0, 0, 120)
    visualsScroll.Parent = tabVisuals

    local visualsList = Instance.new("UIListLayout")
    visualsList.FillDirection = Enum.FillDirection.Vertical
    visualsList.Padding = UDim.new(0, 6)
    visualsList.Parent = visualsScroll
    
    createToggle(visualsScroll, "Player ESP", function(v)
        othersEspActive = v
        updateOthersEsp()
    end)

    createToggle(visualsScroll, "Mob ESP", function(v)
        mobEspActive = v
        refreshMobEsp()
    end)

    createToggle(visualsScroll, "Me ESP", function(v)
        updateMeEsp(v)
    end)

    -- [ВКЛАДКА VOTING]
    local tabVoting = createTabContent("Voting")
    
    local voteToggleBtn, _, voteToggleLbl = createToggle(tabVoting, "AUTO VOTE: OFF", function(v)
        autoVoteTurn = v
        if voteToggleLbl then
            voteToggleLbl.Text = autoVoteTurn and "AUTO VOTE: ON" or "AUTO VOTE: OFF"
        end
    end)
    voteToggleBtn.Size = UDim2.new(1, 0, 0, 32)
    voteToggleBtn.Position = UDim2.new(0, 0, 0, 0)

    local modesScroll = Instance.new("ScrollingFrame")
    modesScroll.Size = UDim2.new(1, 0, 1, -40)
    modesScroll.Position = UDim2.new(0, 0, 0, 40)
    modesScroll.BackgroundTransparency = 1
    modesScroll.BorderSizePixel = 0
    modesScroll.ScrollBarThickness = 4
    modesScroll.CanvasSize = UDim2.new(0, 0, 0, #voteModesList * 36)
    modesScroll.Parent = tabVoting

    local modesListLayout = Instance.new("UIListLayout")
    modesListLayout.FillDirection = Enum.FillDirection.Vertical
    modesListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    modesListLayout.Padding = UDim.new(0, 6)
    modesListLayout.Parent = modesScroll

    local voteButtonsMap = {}

    for i, mode in ipairs(voteModesList) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, 0, 0, 30)
        b.BackgroundColor3 = (selectedVoteMode == mode) and Color3.fromRGB(0, 120, 215) or Color3.fromRGB(22, 22, 22)
        b.Text = "🗳️ " .. mode
        b.TextColor3 = (selectedVoteMode == mode) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
        b.Font = Enum.Font.GothamMedium
        b.TextSize = 12
        b.TextXAlignment = Enum.TextXAlignment.Left
        b.LayoutOrder = i
        b.Parent = modesScroll

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 6)
        c.Parent = b

        local s = Instance.new("UIStroke")
        s.Color = (selectedVoteMode == mode) and Color3.fromRGB(50, 200, 255) or Color3.fromRGB(40, 40, 40)
        s.Thickness = 1.1
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = b

        voteButtonsMap[mode] = {Button = b, Stroke = s}

        b.MouseButton1Click:Connect(function()
            selectedVoteMode = mode
            for mName, data in pairs(voteButtonsMap) do
                local isSel = (mName == selectedVoteMode)
                data.Button.BackgroundColor3 = isSel and Color3.fromRGB(0, 120, 215) or Color3.fromRGB(22, 22, 22)
                data.Button.TextColor3 = isSel and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
                data.Stroke.Color = isSel and Color3.fromRGB(50, 200, 255) or Color3.fromRGB(40, 40, 40)
            end
        end)
    end

    local tabSettings = createTabContent("Settings")
    local settingsScroll = Instance.new("ScrollingFrame")
    settingsScroll.Size = UDim2.new(1, 0, 1, 0)
    settingsScroll.BackgroundTransparency = 1
    settingsScroll.BorderSizePixel = 0
    settingsScroll.ScrollBarThickness = 4
    settingsScroll.CanvasSize = UDim2.new(0, 0, 0, 120)
    settingsScroll.Parent = tabSettings

    local settingsList = Instance.new("UIListLayout")
    settingsList.FillDirection = Enum.FillDirection.Vertical
    settingsList.Padding = UDim.new(0, 6)
    settingsList.Parent = settingsScroll

    createToggle(settingsScroll, "Anti-AFK", function(v)
        if v then
            if getgenv().VaisAntiAfkConnection then
                getgenv().VaisAntiAfkConnection:Disconnect()
            end
            local vu = game:GetService("VirtualUser")
            getgenv().VaisAntiAfkConnection = player.Idled:Connect(function()
                vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                task.wait(1)
                vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            end)
        else
            if getgenv().VaisAntiAfkConnection then
                getgenv().VaisAntiAfkConnection:Disconnect()
                getgenv().VaisAntiAfkConnection = nil
            end
        end
    end)

    createToggle(settingsScroll, "Reset", function(v)
        autoResetEnabled = v
        if v then
            armSpawnGrace(1.2)
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and os.clock() >= spawnGraceUntil and isLowHealth(hum) then
                triggerCharacterReset(hum)
            end
        end
    end, true)

    local allSideButtons = {}

    local function createSideTab(iconSymbol, isHighlighted, targetTabName)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 32, 0, 32)
        btn.BackgroundColor3 = isHighlighted and Color3.fromRGB(0, 162, 232) or Color3.fromRGB(22, 22, 22)
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.ClipsDescendants = true
        btn.Parent = sideMenu

        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 6)
        btnCorner.Parent = btn

        local btnStroke = Instance.new("UIStroke")
        btnStroke.Color = isHighlighted and Color3.fromRGB(50, 200, 255) or Color3.fromRGB(35, 35, 35)
        btnStroke.Thickness = 1.1
        btnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        btnStroke.Parent = btn

        local iconLbl = Instance.new("TextLabel")
        iconLbl.Size = UDim2.new(0, 32, 1, 0)
        iconLbl.Position = UDim2.new(0, 0, 0, 0)
        iconLbl.BackgroundTransparency = 1
        iconLbl.Text = iconSymbol
        iconLbl.TextColor3 = isHighlighted and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(190, 190, 190)
        iconLbl.TextSize = 14
        iconLbl.Font = Enum.Font.GothamBold
        iconLbl.Parent = btn

        local titleLbl = Instance.new("TextLabel")
        titleLbl.Size = UDim2.new(0, 80, 1, 0)
        titleLbl.Position = UDim2.new(0, 34, 0, 0)
        titleLbl.BackgroundTransparency = 1
        titleLbl.Text = targetTabName
        titleLbl.TextColor3 = isHighlighted and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(190, 190, 190)
        titleLbl.TextSize = 12
        titleLbl.Font = Enum.Font.GothamBold
        titleLbl.TextXAlignment = Enum.TextXAlignment.Left
        titleLbl.TextTransparency = 1
        titleLbl.Parent = btn

        table.insert(allSideButtons, {
            Button = btn, 
            Stroke = btnStroke, 
            IconLabel = iconLbl, 
            TitleLabel = titleLbl, 
            TabName = targetTabName
        })

        btn.MouseButton1Click:Connect(function()
            for _, item in ipairs(allSideButtons) do
                item.Button.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
                item.IconLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
                item.TitleLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
                item.Stroke.Color = Color3.fromRGB(35, 35, 35)
            end
            btn.BackgroundColor3 = Color3.fromRGB(0, 162, 232)
            iconLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            btnStroke.Color = Color3.fromRGB(50, 200, 255)

            for name, frame in pairs(tabs) do
                frame.Visible = (name == targetTabName)
            end
        end)

        return btn
    end

    createSideTab("ℹ️", true, "Info")
    createSideTab("⚔️", false, "Farm")
    createSideTab("👁️", false, "Visuals")
    createSideTab("🗳️", false, "Voting")
    createSideTab("⚙️", false, "Settings")

    local expandBtn = Instance.new("TextButton")
    expandBtn.Name = "ExpandButton"
    expandBtn.Size = UDim2.new(0, 32, 0, 32)
    expandBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    expandBtn.Text = "▶"
    expandBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
    expandBtn.TextSize = 12
    expandBtn.Font = Enum.Font.GothamBold
    expandBtn.AutoButtonColor = false
    expandBtn.Parent = sideMenu

    local expandCorner = Instance.new("UICorner")
    expandCorner.CornerRadius = UDim.new(0, 6)
    expandCorner.Parent = expandBtn

    local expandStroke = Instance.new("UIStroke")
    expandStroke.Color = Color3.fromRGB(35, 35, 35)
    expandStroke.Thickness = 1.1
    expandStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    expandStroke.Parent = expandBtn

    expandBtn.MouseButton1Click:Connect(function()
        isSidebarExpanded = not isSidebarExpanded
        local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)

        if isSidebarExpanded then
            expandBtn.Text = "◀"
            TweenService:Create(modal, tweenInfo, {Size = UDim2.new(0, 580, 0, 310)}):Play()
            TweenService:Create(sideMenu, tweenInfo, {Size = UDim2.new(0, 130, 1, -55)}):Play()
            TweenService:Create(contentContainer, tweenInfo, {
                Size = UDim2.new(1, -155, 1, -55),
                Position = UDim2.new(0, 148, 0, 48)
            }):Play()

            for _, item in ipairs(allSideButtons) do
                TweenService:Create(item.Button, tweenInfo, {Size = UDim2.new(1, 0, 0, 32)}):Play()
                TweenService:Create(item.TitleLabel, tweenInfo, {TextTransparency = 0}):Play()
            end
            TweenService:Create(expandBtn, tweenInfo, {Size = UDim2.new(1, 0, 0, 32)}):Play()
        else
            expandBtn.Text = "▶"
            TweenService:Create(modal, tweenInfo, {Size = UDim2.new(0, 480, 0, 310)}):Play()
            TweenService:Create(sideMenu, tweenInfo, {Size = UDim2.new(0, 36, 1, -55)}):Play()
            TweenService:Create(contentContainer, tweenInfo, {
                Size = UDim2.new(1, -65, 1, -55),
                Position = UDim2.new(0, 58, 0, 48)
            }):Play()

            for _, item in ipairs(allSideButtons) do
                TweenService:Create(item.Button, tweenInfo, {Size = UDim2.new(0, 32, 0, 32)}):Play()
                TweenService:Create(item.TitleLabel, tweenInfo, {TextTransparency = 1}):Play()
            end
            TweenService:Create(expandBtn, tweenInfo, {Size = UDim2.new(0, 32, 0, 32)}):Play()
        end
    end)

    tabs["Info"].Visible = true

    local dragging, dragInput, dragStart, startPos

    modal.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = modal.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    modal.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            modal.AnchorPoint = Vector2.new(0.5, 0.5)
            modal.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    return modal
end

local profileMenu = createWideMenu()
local folderModal = createCenterModal()

local wasProfileOpenedBeforeHide = false
local wasFolderOpenedBeforeHide = false

local function openWideMenu(instant)
    wasProfileOpenedBeforeHide = true
    profileMenu.Visible = true
    if instant then
        profileMenu.Size = UDim2.new(0, 420, 0, 200)
        strokeProfile.Thickness = 2.5
        strokeProfile.Color = Color3.fromRGB(255, 255, 255)
    else
        profileMenu.Size = UDim2.new(0, 420, 0, 0)
        TweenService:Create(strokeProfile, TweenInfo.new(0.2), {Thickness = 2.5, Color = Color3.fromRGB(255, 255, 255)}):Play()
        TweenService:Create(profileMenu, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = UDim2.new(0, 420, 0, 200)}):Play()
    end
end

local function closeWideMenu(instant, keepState)
    if not keepState then
        wasProfileOpenedBeforeHide = false
    end
    if instant then
        profileMenu.Size = UDim2.new(0, 420, 0, 0)
        profileMenu.Visible = false
        strokeProfile.Thickness = 1.2
        strokeProfile.Color = profileBaseColor
    else
        TweenService:Create(strokeProfile, TweenInfo.new(0.2), {Thickness = 1.2, Color = profileBaseColor}):Play()
        TweenService:Create(profileMenu, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = UDim2.new(0, 420, 0, 0)}):Play()
        task.wait(0.25)
        profileMenu.Visible = false
    end
end

local function openCenterModal(instant)
    wasFolderOpenedBeforeHide = true
    folderModal.AnchorPoint = Vector2.new(0.5, 0.5)
    folderModal.Position = UDim2.new(0.5, 0, 0.5, 0)
    folderModal.Visible = true
    if instant then
        folderModal.Size = UDim2.new(0, 480, 0, 310)
        strokeFolder.Thickness = 2.5
        strokeFolder.Color = Color3.fromRGB(255, 255, 255)
    else
        folderModal.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(strokeFolder, TweenInfo.new(0.2), {Thickness = 2.5, Color = Color3.fromRGB(255, 255, 255)}):Play()
        TweenService:Create(folderModal, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 480, 0, 310)}):Play()
    end
end

local function closeCenterModal(instant, keepState)
    if not keepState then
        wasFolderOpenedBeforeHide = false
    end
    if instant then
        folderModal.Size = UDim2.new(0, 0, 0, 0)
        folderModal.Visible = false
        strokeFolder.Thickness = 1.2
        strokeFolder.Color = folderBaseColor
    else
        TweenService:Create(strokeFolder, TweenInfo.new(0.2), {Thickness = 1.2, Color = folderBaseColor}):Play()
        TweenService:Create(folderModal, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
        task.wait(0.25)
        folderModal.Visible = false
    end
end

btnProfile.MouseButton1Click:Connect(function()
    if profileMenu.Visible then
        closeWideMenu(false, false)
    else
        openWideMenu(false)
    end
end)

btnFolder.MouseButton1Click:Connect(function()
    if folderModal.Visible then
        closeCenterModal(false, false)
    else
        openCenterModal(false)
    end
end)

local function executeToggleAction()
    isPanelHidden = not isPanelHidden
    visPos, hidPos = updatePanelLayout()
    local targetPos = isPanelHidden and hidPos or visPos
    local targetRotation = isPanelHidden and 180 or 0
    local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
    
    TweenService:Create(MainBar, tweenInfo, {Position = targetPos}):Play()
    TweenService:Create(ToggleButton, tweenInfo, {Rotation = targetRotation}):Play()
    
    if isPanelHidden then
        if profileMenu.Visible then closeWideMenu(true, true) end
        if folderModal.Visible then closeCenterModal(true, true) end
    else
        task.wait(0.05)
        if wasProfileOpenedBeforeHide then openWideMenu(false) end
        if wasFolderOpenedBeforeHide then openCenterModal(false) end
    end
end

ToggleButton.MouseButton1Click:Connect(executeToggleAction)

BindButton.MouseButton1Click:Connect(function()
    isWaitingForKey = true
    BindButton.Text = "..."
    bindStroke.Color = Color3.fromRGB(255, 200, 50)
    
    task.spawn(function()
        local startTime = tick()
        while isWaitingForKey and (tick() - startTime < 5) do
            task.wait(0.1)
        end
        if isWaitingForKey then
            isWaitingForKey = false
            BindButton.Text = customToggleKey and customToggleKey.Name:sub(1, 3) or "⌨️"
            bindStroke.Color = Color3.fromRGB(60, 60, 60)
        end
    end)
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if isWaitingForKey and input.UserInputType == Enum.UserInputType.Keyboard then
        customToggleKey = input.KeyCode
        isWaitingForKey = false
        BindButton.Text = customToggleKey.Name:sub(1, 3)
        bindStroke.Color = Color3.fromRGB(50, 200, 100)
        return
    end
    
    if not gp and customToggleKey and input.KeyCode == customToggleKey then
        executeToggleAction()
    end
end)
