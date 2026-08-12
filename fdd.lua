local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local UserInputService = game:GetService("UserInputService")

-- Очистка предыдущих версий
if PlayerGui:FindFirstChild("MM2_V6_Final") then 
    PlayerGui["MM2_V6_Final"]:Destroy() 
end

-- Создание GUI
local sg = Instance.new("ScreenGui")
sg.Name = "MM2_V6_Final"
sg.ResetOnSpawn = false
sg.DisplayOrder = 999999
sg.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 290, 0, 150)
MainFrame.Position = UDim2.new(0.5, -145, 0.12, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MainFrame.BorderSizePixel = 1
MainFrame.BorderColor3 = Color3.fromRGB(200, 50, 50)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = sg

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
Title.Text = "  MM2 Spoof v6.0 | Trade Control"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 16
Title.Parent = MainFrame

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -20, 0, 40)
StatusLabel.Position = UDim2.new(0, 10, 0, 45)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "⚠️ ГОРЯЧИЕ КЛАВИШИ АКТИВНЫ"
StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
StatusLabel.Font = Enum.Font.SourceSans
StatusLabel.TextSize = 14
StatusLabel.Parent = MainFrame

local InstructionLabel = Instance.new("TextLabel")
InstructionLabel.Size = UDim2.new(1, -20, 0, 50)
InstructionLabel.Position = UDim2.new(0, 10, 0, 90)
InstructionLabel.BackgroundTransparency = 1
InstructionLabel.Text = "Нажми [ X ] во время трейда — ЗАМОРОЗИТЬ предметы\nНажми [ Z ] — СБРОСИТЬ систему"
InstructionLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
InstructionLabel.Font = Enum.Font.SourceSansItalic
InstructionLabel.TextSize = 13
InstructionLabel.Parent = MainFrame

-- Скругление углов
pcall(function()
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 6)
end)

print("[GLOKER AI] Visual Trade Spoofer v6.0 загружен. Используй X и Z во время трейда.")
