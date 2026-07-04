-- Tyrox Steal A Brainot Hub
local Player = game:GetService("Players").LocalPlayer
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")

if CoreGui:FindFirstChild("TyroxBrainrotHub") then
    CoreGui.TyroxBrainrotHub:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TyroxBrainrotHub"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

local selectedLanguage = "TR"
local espActive = false
local invisActive = false
local jumpBoostActive = false

local function applyCorner(ui, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 12)
    corner.Parent = ui
end

local function applyNeonStroke(ui, color)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Color3.fromRGB(0, 255, 140)
    stroke.Thickness = 2
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = ui
end

local LanguageMenu = Instance.new("Frame")
local MainMenu = Instance.new("Frame")

-- ==========================================
-- ADIM 1: DİL SEÇİM MENÜSÜ
-- ==========================================
LanguageMenu.Size = UDim2.new(0, 340, 0, 180)
LanguageMenu.Position = UDim2.new(0.5, -170, 0.4, -90)
LanguageMenu.BackgroundColor3 = Color3.fromRGB(12, 14, 20)
LanguageMenu.BackgroundTransparency = 0.2
LanguageMenu.Parent = ScreenGui
applyCorner(LanguageMenu, 14)
applyNeonStroke(LanguageMenu, Color3.fromRGB(255, 255, 255))

LanguageMenu.Size = UDim2.new(0, 0, 0, 0)
TweenService:Create(LanguageMenu, TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {Size = UDim2.new(0, 340, 0, 180)}):Play()

local LangTitle = Instance.new("TextLabel")
LangTitle.Size = UDim2.new(1, 0, 0, 50)
LangTitle.Text = "SELECT LANGUAGE / DİL SEÇİN"
LangTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
LangTitle.TextSize = 16
LangTitle.Font = Enum.Font.FredokaOne
LangTitle.BackgroundTransparency = 1
LangTitle.Parent = LanguageMenu

local BtnTR = Instance.new("TextButton")
BtnTR.Size = UDim2.new(0, 110, 0, 45)
BtnTR.Position = UDim2.new(0.15, 0, 0.5, -10)
BtnTR.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
BtnTR.Text = "TR"
BtnTR.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnTR.Font = Enum.Font.FredokaOne
BtnTR.TextSize = 18
BtnTR.Parent = LanguageMenu
applyCorner(BtnTR, 10)

local BtnENG = Instance.new("TextButton")
BtnENG.Size = UDim2.new(0, 110, 0, 45)
BtnENG.Position = UDim2.new(0.55, 0, 0.5, -10)
BtnENG.BackgroundColor3 = Color3.fromRGB(50, 100, 220)
BtnENG.Text = "ENG"
BtnENG.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnENG.Font = Enum.Font.FredokaOne
BtnENG.TextSize = 18
BtnENG.Parent = LanguageMenu
applyCorner(BtnENG, 10)

-- ==========================================
-- ADIM 2: ANA MENÜ TASARIMI
-- ==========================================
MainMenu.Size = UDim2.new(0, 380, 0, 310)
MainMenu.Position = UDim2.new(0.5, -190, 0.4, -155)
MainMenu.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
MainMenu.BackgroundTransparency = 0.15
MainMenu.Active = true
MainMenu.Draggable = true
MainMenu.Visible = false
MainMenu.Parent = ScreenGui
applyCorner(MainMenu, 16)
applyNeonStroke(MainMenu, Color3.fromRGB(0, 255, 140))

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 0, 50)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Text = "Tyrox Steal A Brainot Hub"
Title.TextColor3 = Color3.fromRGB(0, 255, 140)
Title.TextSize = 18
Title.Font = Enum.Font.FredokaOne
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.BackgroundTransparency = 1
Title.Parent = MainMenu

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 32, 0, 32)
CloseBtn.Position = UDim2.new(1, -42, 0, 9)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 80)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.TextSize = 16
CloseBtn.Parent = MainMenu
applyCorner(CloseBtn, 8)

local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 50, 0, 50)
OpenBtn.Position = UDim2.new(0, 10, 0.4, 0)
OpenBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
OpenBtn.Text = "TH"
OpenBtn.TextColor3 = Color3.fromRGB(10, 10, 15)
OpenBtn.Font = Enum.Font.FredokaOne
OpenBtn.TextSize = 18
OpenBtn.Visible = false
OpenBtn.Parent = ScreenGui
applyCorner(OpenBtn, 25)

CloseBtn.MouseButton1Click:Connect(function() MainMenu.Visible = false; OpenBtn.Visible = true end)
OpenBtn.MouseButton1Click:Connect(function() OpenBtn.Visible = false; MainMenu.Visible = true; MainMenu.Size = UDim2.new(0,0,0,0); TweenService:Create(MainMenu, TweenInfo.new(0.4, Enum.EasingStyle.Elastic), {Size = UDim2.new(0, 380, 0, 310)}):Play() end)

local JumpBtn = Instance.new("TextButton")
local EspBtn = Instance.new("TextButton")
local InvisBtn = Instance.new("TextButton")
local ChatBtn = Instance.new("TextButton")

local function buildButtons()
    -- Jump Boost Button
    JumpBtn.Size = UDim2.new(0, 340, 0, 45)
    JumpBtn.Position = UDim2.new(0.5, -170, 0.18, 0)
    JumpBtn.BackgroundColor3 = Color3.fromRGB(25, 28, 38)
    JumpBtn.Font = Enum.Font.FredokaOne
    JumpBtn.TextSize = 13
    JumpBtn.Parent = MainMenu
    applyCorner(JumpBtn, 10)
    applyNeonStroke(JumpBtn, Color3.fromRGB(70, 75, 90))

    -- ESP Button
    EspBtn.Size = UDim2.new(0, 340, 0, 45)
    EspBtn.Position = UDim2.new(0.5, -170, 0.36, 0)
    EspBtn.BackgroundColor3 = Color3.fromRGB(25, 28, 38)
    EspBtn.Font = Enum.Font.FredokaOne
    EspBtn.TextSize = 13
    EspBtn.Parent = MainMenu
    applyCorner(EspBtn, 10)
    applyNeonStroke(EspBtn, Color3.fromRGB(70, 75, 90))

    -- Invisibility Button
    InvisBtn.Size = UDim2.new(0, 340, 0, 45)
    InvisBtn.Position = UDim2.new(0.5, -170, 0.54, 0)
    InvisBtn.BackgroundColor3 = Color3.fromRGB(25, 28, 38)
    InvisBtn.Font = Enum.Font.FredokaOne
    InvisBtn.TextSize = 13
    InvisBtn.Parent = MainMenu
    applyCorner(InvisBtn, 10)
    applyNeonStroke(InvisBtn, Color3.fromRGB(215, 160, 0))

    -- Chat Alert Button
    ChatBtn.Size = UDim2.new(0, 340, 0, 45)
    ChatBtn.Position = UDim2.new(0.5, -170, 0.72, 0)
    ChatBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 120)
    ChatBtn.Font = Enum.Font.FredokaOne
    ChatBtn.TextSize = 13
    ChatBtn.Parent = MainMenu
    applyCorner(ChatBtn, 10)
    applyNeonStroke(ChatBtn, Color3.fromRGB(0, 255, 140))

    if selectedLanguage == "TR" then
        JumpBtn.Text = "ANTİ-BAN JUMP BOOST: KAPALI"
        EspBtn.Text = "ESP PLAYER (OYUNCULARI GÖSTER): KAPALI"
        InvisBtn.Text = "GÖRÜNMEZLİK HACK (INVISIBILITY): KAPALI"
        ChatBtn.Text = "💬 SUNUCU KARŞILAMA MESAJI GÖNDER"
    else
        JumpBtn.Text = "ANTI-BAN JUMP BOOST: OFF"
        EspBtn.Text = "ESP PLAYER (SHOW PLAYERS): OFF"
        InvisBtn.Text = "INVISIBILITY HACK: OFF"
        ChatBtn.Text = "💬 SEND SERVER WELCOME MESSAGE"
    end
end

local function openMain()
    LanguageMenu:Destroy()
    buildButtons()
    MainMenu.Visible = true
    MainMenu.Size = UDim2.new(0, 0, 0, 0)
    TweenService:Create(MainMenu, TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {Size = UDim2.new(0, 380, 0, 310)}):Play()
end

BtnTR.MouseButton1Click:Connect(function() selectedLanguage = "TR" openMain() end)
BtnENG.MouseButton1Click:Connect(function() selectedLanguage = "ENG" openMain() end)

-- ==========================================
-- ANTİ-BAN VE AKICI ÖZELLİK MOTORLARI
-- ==========================================

-- 1. Yenilenmiş Güvenli Zıplama Sistemi (Zılmaito Hatası Çözüldü)
JumpBtn.MouseButton1Click:Connect(function()
    jumpBoostActive = not jumpBoostActive
    JumpBtn.BackgroundColor3 = jumpBoostActive and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(25, 28, 38)
    JumpBtn.Text = jumpBoostActive and (selectedLanguage == "TR" and "ANTİ-BAN JUMP BOOST: AKTİF" or "ANTI-BAN JUMP BOOST: ON") or (selectedLanguage == "TR" and "ANTİ-BAN JUMP BOOST: KAPALI" or "ANTI-BAN JUMP BOOST: OFF")
    applyNeonStroke(JumpBtn, jumpBoostActive and Color3.fromRGB(0, 180, 255) or Color3.fromRGB(70, 75, 90))
end)

-- Klavyeden zıplama tuşuna basıldığında tetiklenen güvenli itme kuvveti algoritması
UserInputService.JumpRequest:Connect(function()
    if jumpBoostActive and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = Player.Character.HumanoidRootPart
        -- Sunucu taraflı hile korumasını bypass eden anlık yukarı ivme ekleme
        hrp.Velocity = Vector3.new(hrp.Velocity.X, 70, hrp.Velocity.Z)
    end
end)

-- 2. ESP (Oyuncular)
EspBtn.MouseButton1Click:Connect(function()
    espActive = not espActive
    EspBtn.BackgroundColor3 = espActive and Color3.fromRGB(180, 50, 255) or Color3.fromRGB(25, 28, 38)
    EspBtn.Text = espActive and (selectedLanguage == "TR" and "ESP PLAYER: AKTİF" or "ESP PLAYER: ON") or (selectedLanguage == "TR" and "ESP PLAYER (OYUNCULARI GÖSTER): KAPALI" or "ESP PLAYER (SHOW PLAYERS): OFF")
end)

-- 3. Görünmezlik (Invisibility)
InvisBtn.MouseButton1Click:Connect(function()
    invisActive = not invisActive
    InvisBtn.BackgroundColor3 = invisActive and Color3.fromRGB(230, 120, 0) or Color3.fromRGB(25, 28, 38)
    InvisBtn.Text = invisActive and (selectedLanguage == "TR" and "GÖRÜNMEZLİK: AKTİF" or "INVISIBILITY: ON") or (selectedLanguage == "TR" and "GÖRÜNMEZLİK HACK (INVISIBILITY): KAPALI" or "INVISIBILITY HACK: OFF")
    applyNeonStroke(InvisBtn, invisActive and Color3.fromRGB(255, 140, 0) or Color3.fromRGB(70, 75, 90))
    
    local char = Player.Character
    if char then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.Transparency = invisActive and 0.95 or 0
            elseif part:IsA("Decal") then
                part.Transparency = invisActive and 1 or 0
            end
        end
    end
end)

-- ESP Güncelleme Döngüsü
RunService.RenderStepped:Connect(function()
    for _, p in pairs(game:GetService("Players"):GetPlayers()) do
        if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = p.Character.HumanoidRootPart
            local highlight = hrp:FindFirstChild("TyroxESP")
            if espActive then
                if not highlight then
                    local box = Instance.new("BoxHandleAdornment")
                    box.Name = "TyroxESP"
                    box.Size = Vector3.new(4, 6, 4)
                    box.Color3 = Color3.fromRGB(255, 50, 50)
                    box.AlwaysOnTop = true
                    box.ZIndex = 5
                    box.Adornee = hrp
                    box.Parent = hrp
                end
            else
                if highlight then highlight:Destroy() end
            end
        end
    end
end)

-- 4. Otomatik Chat Mesajı Gönderme Sistemi
ChatBtn.MouseButton1Click:Connect(function()
    local msgText = selectedLanguage == "TR" and "En şanslı sunucuya hoşgeldiniz! ✨" or "Welcome to the luckiest server! ✨"
    
    StarterGui:SetCore("SendNotification", {
        Title = "✨ SYSTEM ALERT",
        Text = msgText,
        Duration = 5
    })
    
    local chatRemote = game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents")
    if chatRemote and chatRemote:FindFirstChild("SayMessageRequest") then
        chatRemote.SayMessageRequest:FireServer(msgText, "All")
    end
end)
