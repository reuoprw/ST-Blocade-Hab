local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VIM = game:GetService("VirtualInputManager")
local VU = game:GetService("VirtualUser")
local RS = game:GetService("ReplicatedStorage")
local CoolPlr = game.Players.LocalPlayer

local Turn, AttackTurn, EspTurn, AfkTurn, AutoReadyTurn, AutoAstro, AutoVoteTurn = false, false, false, false, false, false, false
local OpenKey = Enum.KeyCode.LeftAlt
local ChangingKey = false
local CurrentLang = "Русский"
local SelectedVoteMode = 0

local AstroItems = {
    "Трупер Бластер", "Трупер Спиннер", "Специалист Бластер", "Специалист Спиннер", 
    "Специалистская мечевая рука", "Страйдер-нога", "Перехватное крыло", "Перехватные очки", 
    "Перехватчик-спиннер", "Ударная пушка", "Лазерный ударник", "Высокоударная пушка", 
    "Лазер с высоким ударом", "Лазер деструктора", "Разрушительный бластер", "Ядро разрушителя", 
    "Бластер-облитератор", "Вращатель-облитератор", "Специализированная пушка"
}

local SelectedKeys = {
 X = false, T = false, F = false, H = false, Y = false, 
 G = false, v = false, B = false, Z = false, R = false, 
 E = false, Q = false
}

local FarmDelay = 5 
local EnemyDetectedTime = 0
local WaitingForFarm = false

local Langs = {
    ["Русский"] = { Title = "BLOCKADE HUB", FarmT = " ⚔️ Фарм", VisT = " 👁️ Визуалы", SettT = " ⚙️ Настройки", VoteT = " 🗳️ Голосование", AFarm = "АВТО ФАРМ", AAtk = "АВТО АТАКА", ESP = "ВКЛЮЧИТЬ ESP", Bind = "КЛАВИША", Lang = "ЯЗЫК", AFK = "АНТИ-АФК", AReady = "АВТО ГОТОВНОСТЬ", AVote = "АВТО ГОЛОСОВАНИЕ", AAstro = "ТП К ПРЕДМЕТАМ", ABtn = "АВТО КНОПКА ▼" },
    ["English"] = { Title = "BLOCKADE HUB", FarmT = "⚔️ Farm", VisT = "👁️ Visuals", SettT = "⚙️ Settings", VoteT = "🗳️ Voting", AFarm = "AUTO FARM", AAtk = "AUTO ATTACK", ESP = "ENABLE ESP", Bind = "KEYBIND", Lang = "LANGUAGE", AFK = "ANTI-AFK", AReady = "AUTO READY", AVote = "AUTO VOTE", AAstro = "TP TO ITEMS", ABtn = "AUTO BUTTON ▼" },
    ["Українська"] = { Title = "BLOCKADE HUB", FarmT = "⚔️ Фарм", VisT = "👁️ Візуали", SettT = "⚙️ Налаштування", VoteT = "🗳️ Голосування", AFarm = "АВТО ФАРМ", AAtk = "АВТО АТАКА", ESP = "УВІМКНУТИ ESP", Bind = "КЛАВІША", Lang = "МОВА", AFK = "АНТИ-AFK", AReady = "АВТО ГОТОВНІСТЬ", AVote = "АВТО ГОЛОСУВАННЯ", AAstro = "ТП ДО ПРЕДМЕТІВ", ABtn = "АВТО КНОПКА ▼" },
    ["Español"] = { Title = "BLOCKADE HUB", FarmT = "⚔️ Farm", VisT = "👁️ Visuales", SettT = "⚙️ Ajustes", VoteT = "🗳️ Votación", AFarm = "AUTO FARM", AAtk = "AUTO ATAQUE", ESP = "ACTIVAR ESP", Bind = "TECLA", Lang = "IDIOMA", AFK = "ANTI-AFK", AReady = "AUTO LISTO", AVote = "AUTO VOTACIÓN", AAstro = "TP A OBJETOS", ABtn = "AUTO BOTÓN ▼" },
    ["Deutsch"] = { Title = "BLOCKADE HUB", FarmT = "⚔️ Farmen", VisT = "👁️ Visuelle", SettT = "⚙️ Einstellungen", VoteT = "🗳️ Abstimmung", AFarm = "AUTO FARM", AAtk = "AUTO ANGRIFF", ESP = "ESP AKTIVIEREN", Bind = "TASTE", Lang = "SPRACHE", AFK = "ANTI-AFK", AReady = "AUTO BEREIT", AVote = "AUTO ABSTIMMUNG", AAstro = "TP ZU ITEMS", ABtn = "AUTO TASTE ▼" },
    ["Français"] = { Title = "BLOCKADE HUB", FarmT = "⚔️ Ferme", VisT = "👁️ Visuels", SettT = "⚙️ Réglages", VoteT = "🗳️ Vote", AFarm = "AUTO FARM", AAtk = "AUTO ATTAQUE", ESP = "ACTIVER ESP", Bind = "TOUCHE", Lang = "LANGUE", AFK = "ANTI-AFK", AReady = "AUTO PRÊT", AVote = "AUTO VOTE", AAstro = "TP AUX OBJETS", ABtn = "AUTO BOUTON ▼" },
    ["Türkçe"] = { Title = "BLOCKADE HUB", FarmT = "⚔️ Farm", VisT = "👁️ Görseller", SettT = "⚙️ Ayarlar", VoteT = "🗳️ Oylama", AFarm = "OTO FARM", AAtk = "OTO SALDIRI", ESP = "ESP AÇ", Bind = "TUŞ ATAMASI", Lang = "DİL", AFK = "ANTI-AFK", AReady = "OTO HAZIR", AVote = "OTO OYLAMA", AAstro = "EŞYALARA TP", ABtn = "OTO BUTON ▼" }
}

local function makeDraggable(frame, parentFrame)
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = parentFrame.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            parentFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

for _, v in pairs(getconnections(CoolPlr.Idled)) do v:Disable() end
task.spawn(function()
    while task.wait(25) do
        if AfkTurn then
            pcall(function()
                local hrp = CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart")
                local cam = workspace.CurrentCamera
                VU:CaptureController()
                VU:MouseMoveEvent(Vector2.new(200, 200), cam.CFrame)
                if hrp then
                    local oldCF = hrp.CFrame
                    hrp.CFrame = oldCF * CFrame.new(0.1, 0, 0.1)
                    task.wait(0.1)
                    hrp.CFrame = oldCF
                end
                VU:Button1Down(Vector2.new(0,0), cam.CFrame); task.wait(0.1); VU:Button1Up(Vector2.new(0,0), cam.CFrame)
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(1) do
        if AutoAstro then
            pcall(function()
                local hrp = CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("BasePart") or v:IsA("Model") then
                        local found = false
                        for _, name in pairs(AstroItems) do
                            if v.Name:lower():find(name:lower()) then
                                found = true; break
                            end
                        end
                        if found then
                            local targetPos = v:IsA("Model") and v:GetPivot() or v.CFrame
                            hrp.CFrame = targetPos
                            task.wait(0.5)
                            break 
                        end
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.01)
        if AutoVoteTurn and SelectedVoteMode then
            pcall(function()
                local play = CoolPlr.PlayerGui:FindFirstChild("Play")
                if play and play.Main.Visible then
                    local event = RS:FindFirstChild("Vote")
                    if event then event:FireServer(SelectedVoteMode) end
                end
            end)
        end
    end
end)

local cachedZone = nil
task.spawn(function()
    while true do
        task.wait(2)
        if AutoReadyTurn and (not cachedZone or not cachedZone:IsDescendantOf(workspace)) then
            cachedZone = nil
            local maps = workspace:FindFirstChild("Maps") or workspace:FindFirstChild("Map")
            local targetFolder = maps or workspace
            for _, v in pairs(targetFolder:GetChildren()) do
                if v:IsA("BasePart") and (v.Name:lower():find("ready") or v.Name:lower():find("zone")) then
                    cachedZone = v; break
                end
            end
            if not cachedZone then
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("BasePart") and (v.Name:lower():find("ready") or v.Name:lower():find("zone")) then
                        cachedZone = v; break
                    end
                end
            end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.3)
        if AutoReadyTurn and cachedZone and cachedZone:IsDescendantOf(workspace) then
            local hrp = CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                if (cachedZone.Position - hrp.Position).Magnitude <= 150 then
                    task.wait(5)
                    if AutoReadyTurn and cachedZone and cachedZone:IsDescendantOf(workspace) and CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart") then
                        local currentHrp = CoolPlr.Character.HumanoidRootPart
                        local angle = math.random() * math.pi * 2
                        local offset = math.random() * 3
                        currentHrp.CFrame = CFrame.new(cachedZone.Position + Vector3.new(math.cos(angle)*offset, 3, math.sin(angle)*offset))
                        task.wait(4)
                    end
                end
            end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        for keyName, isEnabled in pairs(SelectedKeys) do
            if isEnabled then
                pcall(function()
                    local keyCode = Enum.KeyCode[keyName:upper()]
                    VIM:SendKeyEvent(true, keyCode, false, game)
                    task.wait(0.02)
                    VIM:SendKeyEvent(false, keyCode, false, game)
                end)
            end
        end
    end
end)

local function applyESP(model)
    if not model:FindFirstChild("EspHighlight") then
        local hl = Instance.new("Highlight")
        hl.Name = "EspHighlight"; hl.Parent = model
        hl.FillColor = Color3.fromRGB(255, 0, 0); hl.OutlineColor = Color3.new(1, 1, 1)
        hl.FillTransparency = 0.5; hl.OutlineTransparency = 0; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    end
end

task.spawn(function()
    while task.wait(1) do
        if EspTurn then
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("Model") and obj.Name:lower():find("skibidi") then
                    applyESP(obj)
                end
            end
        else
            for _, obj in pairs(workspace:GetDescendants()) do
                local hl = obj:FindFirstChild("EspHighlight")
                if hl then hl:Destroy() end
            end
        end
    end
end)

local Gui = Instance.new("ScreenGui", CoolPlr.PlayerGui); Gui.Name = "BlockadeHub_Final"; Gui.ResetOnSpawn = false
local OpenBtn = Instance.new("TextButton", Gui)
OpenBtn.Size = UDim2.new(0, 50, 0, 50); OpenBtn.Position = UDim2.new(0.5, -25, 0.5, -25)
OpenBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30); OpenBtn.Text = "BH"; OpenBtn.TextColor3 = Color3.new(1, 1, 1); OpenBtn.Font = "GothamBold"; OpenBtn.TextSize = 18
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(0, 25); Instance.new("UIStroke", OpenBtn).Thickness = 2
makeDraggable(OpenBtn, OpenBtn)

local Main = Instance.new("CanvasGroup", Gui); Main.Size = UDim2.new(0, 500, 0, 420); Main.Position = UDim2.new(0.5, -250, 0.5, -175); Main.BackgroundColor3 = Color3.fromRGB(20, 20, 20); Main.Visible = false
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 15)
makeDraggable(Main, Main)

local VersionLab = Instance.new("TextLabel", Main); VersionLab.Size = UDim2.new(0, 100, 0, 30); VersionLab.Position = UDim2.new(0, 10, 1, -35); VersionLab.BackgroundTransparency = 1; VersionLab.TextColor3 = Color3.fromRGB(100,100,100); VersionLab.Text = "0.17V BETA"; VersionLab.Font = "Gotham"; VersionLab.TextSize = 12; VersionLab.TextXAlignment = "Left"

local Side = Instance.new("Frame", Main); Side.Size = UDim2.new(0, 150, 1, 0); Side.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
local SideList = Instance.new("UIListLayout", Side); SideList.Padding = UDim.new(0, 8); SideList.HorizontalAlignment = "Center"
local HubTitle = Instance.new("TextLabel", Side); HubTitle.Size = UDim2.new(1, 0, 0, 50); HubTitle.BackgroundTransparency = 1; HubTitle.TextColor3 = Color3.new(1, 1, 1); HubTitle.Font = "GothamBold"; HubTitle.TextSize = 16

local SideBtnFarm = Instance.new("TextButton", Side); local SideBtnVis = Instance.new("TextButton", Side); local SideBtnSett = Instance.new("TextButton", Side); local SideBtnVote = Instance.new("TextButton", Side)
local function styleSide(btn) btn.Size = UDim2.new(0.9, 0, 0, 38); btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25); btn.TextColor3 = Color3.fromRGB(200, 200, 200); btn.Font = "GothamSemibold"; Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12) end
styleSide(SideBtnFarm); styleSide(SideBtnVis); styleSide(SideBtnSett); styleSide(SideBtnVote)

local Pages = Instance.new("Frame", Main); Pages.Position = UDim2.new(0, 160, 0, 15); Pages.Size = UDim2.new(1, -175, 1, -30); Pages.BackgroundTransparency = 1
local FarmP = Instance.new("Frame", Pages); local VisP = Instance.new("Frame", Pages); local SettP = Instance.new("Frame", Pages); local VoteP = Instance.new("Frame", Pages)
for _, p in pairs({FarmP, VisP, SettP, VoteP}) do p.Size = UDim2.new(1,0,1,0); p.BackgroundTransparency = 1; p.Visible = false; Instance.new("UIListLayout", p).Padding = UDim.new(0,10) end
FarmP.Visible = true

local function createBtn(p)
    local b = Instance.new("TextButton", p); b.Size = UDim2.new(1, 0, 0, 45); b.BackgroundColor3 = Color3.fromRGB(30, 30, 30); b.TextColor3 = Color3.new(1, 1, 1); b.Font = "GothamSemibold"; b.TextXAlignment = "Left"
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 12); Instance.new("UIPadding", b).PaddingLeft = UDim.new(0, 15)
    return b
end

local TpB = createBtn(FarmP); local AtkB = createBtn(FarmP); 

local AutoButtonContainer = Instance.new("Frame", FarmP)
AutoButtonContainer.Size = UDim2.new(1, 0, 0, 45); AutoButtonContainer.BackgroundTransparency = 1
local AutoBtnMain = Instance.new("TextButton", AutoButtonContainer)
AutoBtnMain.Size = UDim2.new(1, 0, 1, 0); AutoBtnMain.BackgroundColor3 = Color3.fromRGB(30, 30, 30); AutoBtnMain.TextColor3 = Color3.new(1, 1, 1); AutoBtnMain.Font = "GothamSemibold"; AutoBtnMain.TextSize = 14; AutoBtnMain.TextXAlignment = "Left"; Instance.new("UICorner", AutoBtnMain).CornerRadius = UDim.new(0, 12); Instance.new("UIPadding", AutoBtnMain).PaddingLeft = UDim.new(0, 15)

local AutoBtnScroll = Instance.new("ScrollingFrame", AutoBtnMain)
AutoBtnScroll.Size = UDim2.new(1, 0, 0, 0); AutoBtnScroll.Position = UDim2.new(0, -15, 1, 5); AutoBtnScroll.BackgroundColor3 = Color3.fromRGB(25, 25, 25); AutoBtnScroll.Visible = false; AutoBtnScroll.ZIndex = 25; AutoBtnScroll.ScrollBarThickness = 4; AutoBtnScroll.CanvasSize = UDim2.new(0, 0, 0, 425); Instance.new("UICorner", AutoBtnScroll).CornerRadius = UDim.new(0, 10)
Instance.new("UIListLayout", AutoBtnScroll)

local function createKeyToggle(keyName)
    local btn = Instance.new("TextButton", AutoBtnScroll); btn.Size = UDim2.new(1, -4, 0, 35); btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35); btn.TextColor3 = Color3.new(1, 1, 1); btn.Text = "Клавиша: [" .. keyName:upper() .. "]"; btn.Font = "GothamSemibold"; btn.TextSize = 13; btn.ZIndex = 26; Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local function applyVisual() btn.BackgroundColor3 = SelectedKeys[keyName] and Color3.fromRGB(0, 180, 50) or Color3.fromRGB(35, 35, 35) end
    btn.MouseButton1Click:Connect(function() SelectedKeys[keyName] = not SelectedKeys[keyName]; applyVisual() end)
end
for _, k in ipairs({"X", "T", "F", "H", "Y", "G", "v", "B", "Z", "R", "E", "Q"}) do createKeyToggle(k) end

local autoBtnOpen = false
AutoBtnMain.MouseButton1Click:Connect(function()
    autoBtnOpen = not autoBtnOpen
    if autoBtnOpen then AutoBtnScroll.Visible = true; TS:Create(AutoBtnScroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 15, 0, 140)}):Play()
    else TS:Create(AutoBtnScroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 15, 0, 0)}):Play(); task.wait(0.2); if not autoBtnOpen then AutoBtnScroll.Visible = false end end
end)

local ReadyB = createBtn(FarmP); local AstroB = createBtn(FarmP)
local EspB = createBtn(VisP); local BinB = createBtn(SettP); local AfkBBtn = createBtn(SettP)

local VoteBtn = createBtn(VoteP); VoteBtn.Text = "АВТО ГОЛОСОВАНИЕ: OFF"
local VoteModeContainer = Instance.new("ScrollingFrame", VoteP); VoteModeContainer.Size = UDim2.new(1, 0, 0, 200); VoteModeContainer.BackgroundTransparency = 1; VoteModeContainer.ScrollBarThickness = 4
Instance.new("UIListLayout", VoteModeContainer).Padding = UDim.new(0, 5)

for _, mode in pairs({"Normal", "Hard", "VeryHard", "Insane", "Nightmare", "BossRush", "ThunderStorm", "Zombie", "Christmas", "Hell", "DarkDimension", "Astro", "AstroV2"}) do
    local b = createBtn(VoteModeContainer); b.Text = mode; b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    b.MouseButton1Click:Connect(function()
        SelectedVoteMode = mode
        for _, obj in pairs(VoteModeContainer:GetChildren()) do if obj:IsA("TextButton") then obj.BackgroundColor3 = Color3.fromRGB(40, 40, 40) end end
        b.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    end)
end

local LangCont = Instance.new("Frame", SettP); LangCont.Size = UDim2.new(1, 0, 0, 50); LangCont.BackgroundTransparency = 1
local LangLab = Instance.new("TextLabel", LangCont); LangLab.Size = UDim2.new(0.5, 0, 1, 0); LangLab.Position = UDim2.new(0, 10, 0, 0); LangLab.BackgroundTransparency = 1; LangLab.TextColor3 = Color3.new(1, 1, 1); LangLab.Font = "GothamSemibold"
local DropBtn = Instance.new("TextButton", LangCont); DropBtn.Size = UDim2.new(0.45, 0, 0, 32); DropBtn.Position = UDim2.new(0.55, -5, 0, 9); DropBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35); DropBtn.TextColor3 = Color3.new(1, 1, 1); DropBtn.ZIndex = 5; Instance.new("UICorner", DropBtn).CornerRadius = UDim.new(0, 8)
local DropScroll = Instance.new("ScrollingFrame", DropBtn); DropScroll.Size = UDim2.new(1, 0, 0, 0); DropScroll.Position = UDim2.new(0, 0, 1, 5); DropScroll.BackgroundColor3 = Color3.fromRGB(30, 30, 30); DropScroll.Visible = false; DropScroll.ZIndex = 10; DropScroll.ScrollBarThickness = 4; DropScroll.CanvasSize = UDim2.new(0, 0, 0, 245); Instance.new("UICorner", DropScroll).CornerRadius = UDim.new(0, 8); Instance.new("UIListLayout", DropScroll)

local function createOpt(txt, lang)
    local o = Instance.new("TextButton", DropScroll); o.Size = UDim2.new(1, -4, 0, 35); o.BackgroundColor3 = Color3.fromRGB(30, 30, 30); o.TextColor3 = Color3.new(1, 1, 1); o.Text = txt; o.Font = "GothamSemibold"; o.TextSize = 13; o.ZIndex = 11; Instance.new("UICorner", o).CornerRadius = UDim.new(0, 6)
    o.MouseButton1Click:Connect(function() CurrentLang = lang; TS:Create(DropScroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 0)}):Play(); task.wait(0.2); DropScroll.Visible = false; updateUI() end)
end
for _, l in ipairs({{"Русский", "Русский"}, {"English", "English"}, {"Українська", "Українська"}, {"Español", "Español"}, {"Deutsch", "Deutsch"}, {"Français", "Français"}, {"Türkçe", "Türkçe"}}) do createOpt(l[1], l[2]) end

DropBtn.MouseButton1Click:Connect(function()
    local targetOpen = not DropScroll.Visible
    if targetOpen then DropScroll.Visible = true; TS:Create(DropScroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 140)}):Play()
    else TS:Create(DropScroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 0)}):Play(); task.wait(0.2); if not targetOpen then DropScroll.Visible = false end end
end)

function updateUI()
    local L = Langs[CurrentLang] or Langs["English"]
    HubTitle.Text = L.Title; SideBtnFarm.Text = L.FarmT; SideBtnVis.Text = L.VisT; SideBtnSett.Text = L.SettT; SideBtnVote.Text = L.VoteT
    TpB.Text = L.AFarm .. ": " .. (Turn and "ON" or "OFF"); AtkB.Text = L.AAtk .. ": " .. (AttackTurn and "ON" or "OFF")
    AutoBtnMain.Text = L.ABtn
    ReadyB.Text = L.AReady .. ": " .. (AutoReadyTurn and "ON" or "OFF"); EspB.Text = L.ESP .. ": " .. (EspTurn and "ON" or "OFF")
    BinB.Text = L.Bind .. ": [" .. OpenKey.Name .. "]"; AfkBBtn.Text = L.AFK .. ": " .. (AfkTurn and "ON" or "OFF")
    AstroB.Text = L.AAstro .. ": " .. (AutoAstro and "ON" or "OFF"); VoteBtn.Text = L.AVote .. ": " .. (AutoVoteTurn and "ON" or "OFF")
    LangLab.Text = L.Lang; DropBtn.Text = CurrentLang .. " ▼"
    local function color(t) return t and Color3.fromRGB(0, 200, 80) or Color3.fromRGB(30, 30, 30) end
    TpB.BackgroundColor3 = color(Turn); AtkB.BackgroundColor3 = color(AttackTurn); ReadyB.BackgroundColor3 = color(AutoReadyTurn); EspB.BackgroundColor3 = color(EspTurn); AfkBBtn.BackgroundColor3 = color(AfkTurn); AstroB.BackgroundColor3 = color(AutoAstro); VoteBtn.BackgroundColor3 = color(AutoVoteTurn)
end

SideBtnFarm.MouseButton1Click:Connect(function() FarmP.Visible = true; VisP.Visible = false; SettP.Visible = false; VoteP.Visible = false end)
SideBtnVis.MouseButton1Click:Connect(function() FarmP.Visible = false; VisP.Visible = true; SettP.Visible = false; VoteP.Visible = false end)
SideBtnSett.MouseButton1Click:Connect(function() FarmP.Visible = false; VisP.Visible = false; SettP.Visible = true; VoteP.Visible = false end)
SideBtnVote.MouseButton1Click:Connect(function() FarmP.Visible = false; VisP.Visible = false; SettP.Visible = false; VoteP.Visible = true end)
TpB.MouseButton1Click:Connect(function() Turn = not Turn; updateUI() end); AtkB.MouseButton1Click:Connect(function() AttackTurn = not AttackTurn; updateUI() end); ReadyB.MouseButton1Click:Connect(function() AutoReadyTurn = not AutoReadyTurn; updateUI() end); AfkBBtn.MouseButton1Click:Connect(function() AfkTurn = not AfkTurn; updateUI() end); AstroB.MouseButton1Click:Connect(function() AutoAstro = not AutoAstro; updateUI() end); EspB.MouseButton1Click:Connect(function() EspTurn = not EspTurn; updateUI() end); BinB.MouseButton1Click:Connect(function() ChangingKey = true; BinB.Text = "..." end); VoteBtn.MouseButton1Click:Connect(function() AutoVoteTurn = not AutoVoteTurn; updateUI() end)
local function toggleMain()
    if not Main.Visible then Main.Visible = true; TS:Create(Main, TweenInfo.new(0.5, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, -250, 0.5, -175)}):Play()
    else TS:Create(Main, TweenInfo.new(0.3), {Position = UDim2.new(0.5, -250, 1.2, 0)}):Play(); task.wait(0.3); Main.Visible = false end
end
OpenBtn.MouseButton1Click:Connect(toggleMain)
UIS.InputBegan:Connect(function(i, p) if ChangingKey and i.UserInputType == Enum.UserInputType.Keyboard then OpenKey = i.KeyCode; ChangingKey = false; updateUI() elseif not p and i.KeyCode == OpenKey then toggleMain() end end)
RunService.Heartbeat:Connect(function()
    if Turn and CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart") and CoolPlr.Character.Humanoid.Health > 0 then
        local t = nil; local liv = workspace:FindFirstChild("Living")
        if liv then for _, m in pairs(liv:GetChildren()) do if m:FindFirstChild("Humanoid") and m.Humanoid.Health > 0 and m:FindFirstChild("AI") then t = m break end end end
        if t then if not WaitingForFarm then WaitingForFarm = true; EnemyDetectedTime = tick() end if tick() - EnemyDetectedTime >= FarmDelay then CoolPlr.Character.HumanoidRootPart.CFrame = t.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4) end else WaitingForFarm = false end
    else WaitingForFarm = false end
    if AttackTurn and not AttackDebounce then AttackDebounce = true; VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0); task.wait(0.05); VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0); task.delay(0.5, function() AttackDebounce = false end) end
end)
updateUI()
