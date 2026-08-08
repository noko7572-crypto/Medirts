-- ================================================
-- RTS SPEED HUB — Ultimate Neon Purple Edition (v1.0)
-- ================================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("RtsSpeedHub") then
    PlayerGui.RtsSpeedHub:Destroy()
end

-- Конфиг скорости юнитов
getgenv().RtsConfig = {
    Enabled = false,
    UnitSpeedMultiplier = 2.0
}

local MainGui = Instance.new("ScreenGui")
MainGui.Name = "RtsSpeedHub"
MainGui.Parent = PlayerGui
MainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
MainGui.ResetOnSpawn = false

local HubFrame = Instance.new("Frame", MainGui)
HubFrame.Name = "HubFrame"
HubFrame.BackgroundColor3 = Color3.fromRGB(12, 8, 20)
HubFrame.BackgroundTransparency = 0.2
HubFrame.Position = UDim2.new(0.5, -200, 0.5, -130)
HubFrame.Size = UDim2.new(0, 400, 0, 240)
HubFrame.ClipsDescendants = true
Instance.new("UICorner", HubFrame).CornerRadius = UDim.new(0, 12)

local HubStroke = Instance.new("UIStroke", HubFrame)
HubStroke.Color = Color3.fromRGB(160, 32, 240)
HubStroke.Thickness = 1.8
HubStroke.Transparency = 0.3

local TopBar = Instance.new("Frame", HubFrame)
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BackgroundTransparency = 1

local TitleLabel = Instance.new("TextLabel", TopBar)
TitleLabel.Text = "RTS SPEED HACK HUB"
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextColor3 = Color3.fromRGB(200, 150, 255)
TitleLabel.TextSize = 13
TitleLabel.Size = UDim2.new(0, 200, 1, 0)
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton", TopBar)
CloseBtn.Text = "×"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextColor3 = Color3.fromRGB(220, 100, 100)
CloseBtn.TextSize = 18
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 3)
CloseBtn.BackgroundTransparency = 1

CloseBtn.MouseButton1Click:Connect(function()
    MainGui:Destroy()
end)

local Container = Instance.new("Frame", HubFrame)
Container.BackgroundTransparency = 1
Container.Position = UDim2.new(0, 15, 0, 45)
Container.Size = UDim2.new(1, -30, 1, -55)

local UIList = Instance.new("UIListLayout", Container)
UIList.Padding = UDim.new(0, 10)

-- Функция создания переключателя
local function CreateSwitch(text, configKey)
    local Card = Instance.new("Frame", Container)
    Card.BackgroundColor3 = Color3.fromRGB(22, 14, 38)
    Card.BackgroundTransparency = 0.4
    Card.Size = UDim2.new(1, 0, 0, 45)
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

    local Label = Instance.new("TextLabel", Card)
    Label.Text = text
    Label.Font = Enum.Font.GothamMedium
    Label.TextColor3 = Color3.fromRGB(210, 190, 240)
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.Position = UDim2.new(0, 12, 0, 0)
    Label.BackgroundTransparency = 1
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.TextSize = 13

    local ToggleBtn = Instance.new("TextButton", Card)
    ToggleBtn.Text = ""
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 25, 65)
    ToggleBtn.Size = UDim2.new(0, 42, 0, 22)
    ToggleBtn.Position = UDim2.new(1, -55, 0.5, -11)
    Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)

    local Indicator = Instance.new("Frame", ToggleBtn)
    Indicator.BackgroundColor3 = Color3.fromRGB(200, 160, 255)
    Indicator.Size = UDim2.new(0, 16, 0, 16)
    Indicator.Position = UDim2.new(0, 3, 0.5, -8)
    Instance.new("UICorner", Indicator).CornerRadius = UDim.new(1, 0)

    ToggleBtn.MouseButton1Click:Connect(function()
        getgenv().RtsConfig[configKey] = not getgenv().RtsConfig[configKey]
        local state = getgenv().RtsConfig[configKey]

        if state then
            TweenService:Create(ToggleBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(138, 43, 226)}):Play()
            TweenService:Create(Indicator, TweenInfo.new(0.3), {Position = UDim2.new(1, -19, 0.5, -8)}):Play()
        else
            TweenService:Create(ToggleBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(40, 25, 65)}):Play()
            TweenService:Create(Indicator, TweenInfo.new(0.3), {Position = UDim2.new(0, 3, 0.5, -8)}):Play()
        end
    end)
end

-- Функция создания слайдера скорости
local function CreateSlider(text, configKey, min, max, step)
    local Card = Instance.new("Frame", Container)
    Card.BackgroundColor3 = Color3.fromRGB(22, 14, 38)
    Card.BackgroundTransparency = 0.4
    Card.Size = UDim2.new(1, 0, 0, 60)
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

    local Label = Instance.new("TextLabel", Card)
    Label.Text = text .. ": " .. getgenv().RtsConfig[configKey] .. "x"
    Label.Font = Enum.Font.GothamMedium
    Label.TextColor3 = Color3.fromRGB(210, 190, 240)
    Label.Size = UDim2.new(1, -30, 0, 25)
    Label.Position = UDim2.new(0, 12, 0, 6)
    Label.BackgroundTransparency = 1
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.TextSize = 13

    local MinusBtn = Instance.new("TextButton", Card)
    MinusBtn.Text = "-"
    MinusBtn.BackgroundColor3 = Color3.fromRGB(50, 30, 80)
    MinusBtn.Size = UDim2.new(0, 40, 0, 24)
    MinusBtn.Position = UDim2.new(1, -95, 0, 32)
    MinusBtn.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", MinusBtn).CornerRadius = UDim.new(0, 6)

    local PlusBtn = Instance.new("TextButton", Card)
    PlusBtn.Text = "+"
    PlusBtn.BackgroundColor3 = Color3.fromRGB(50, 30, 80)
    PlusBtn.Size = UDim2.new(0, 40, 0, 24)
    PlusBtn.Position = UDim2.new(1, -48, 0, 32)
    PlusBtn.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", PlusBtn).CornerRadius = UDim.new(0, 6)

    PlusBtn.MouseButton1Click:Connect(function()
        if getgenv().RtsConfig[configKey] < max then
            getgenv().RtsConfig[configKey] = math.round((getgenv().RtsConfig[configKey] + step) * 10) / 10
            Label.Text = text .. ": " .. getgenv().RtsConfig[configKey] .. "x"
        end
    end)

    MinusBtn.MouseButton1Click:Connect(function()
        if getgenv().RtsConfig[configKey] > min then
            getgenv().RtsConfig[configKey] = math.round((getgenv().RtsConfig[configKey] - step) * 10) / 10
            Label.Text = text .. ": " .. getgenv().RtsConfig[configKey] .. "x"
        end
    end)
end

CreateSwitch("Enable Unit Speed Hack", "Enabled")
CreateSlider("Speed Multiplier", "UnitSpeedMultiplier", 1, 5, 0.5)

-- Главный цикл разгона юнитов (ищет персонажей/мобы на карте)
RunService.RenderStepped:Connect(function()
    if not getgenv().RtsConfig.Enabled then return end
    
    local mult = getgenv().RtsConfig.UnitSpeedMultiplier
    
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChild("Humanoid") then
            local hum = obj.Humanoid
            local hrp = obj:FindFirstChild("HumanoidRootPart")
            
            -- Проверяем, что это не наш игрок (или наоборот разгоняем всё подряд)
            if hrp and hum.WalkSpeed > 0 and hum.WalkSpeed < 100 then
                -- Сохраняем оригинальную скорость, если еще не записана
                if not obj:GetAttribute("OriginalSpeed") then
                    obj:SetAttribute("OriginalSpeed", hum.WalkSpeed)
                end
                
                local baseSpeed = obj:GetAttribute("OriginalSpeed") or 16
                hum.WalkSpeed = baseSpeed * mult
            end
        end
    end
end)
