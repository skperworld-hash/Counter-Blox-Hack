--[[
    Lenovo Way 2026 Special Script for Counter Blox
    Functions: ESP, Silent Aim, AutoShot
]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = game:GetService("Workspace").CurrentCamera

-- Настройки
local AimConfig = {
    Enabled = true,
    TeamCheck = true,
    AimPart = "Head", -- Целимся в голову
    AutoShot = true,
    ESPEnabled = true
}

-- 1. Функция ESP (Подсветка врагов)
local function CreateESP(player)
    player.CharacterAdded:Connect(function(char)
        local highlight = Instance.new("Highlight")
        highlight.Parent = char
        highlight.FillTransparency = 0.5
        highlight.OutlineColor = Color3.fromRGB(255, 0, 0) -- Красный контур
        
        if AimConfig.TeamCheck and player.Team == LocalPlayer.Team then
            highlight.FillColor = Color3.fromRGB(0, 255, 0) -- Свои зеленые
        else
            highlight.FillColor = Color3.fromRGB(255, 0, 0) -- Враги красные
        end
    end)
end

for _, v in pairs(Players:GetPlayers()) do
    if v ~= LocalPlayer then CreateESP(v) end
end
Players.PlayerAdded:Connect(CreateESP)

-- 2. Silent Aim & AutoShot
game:GetService("RunService").RenderStepped:Connect(function()
    if AimConfig.Enabled then
        local target = nil
        local shortestDistance = math.huge

        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                if AimConfig.TeamCheck and player.Team == LocalPlayer.Team then continue end
                
                local pos, onScreen = Camera:WorldToViewportPoint(player.Character.Head.Position)
                if onScreen then
                    local distance = (Vector2.new(pos.X, pos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
                    if distance < shortestDistance and distance < 200 then
                        target = player.Character.Head
                        shortestDistance = distance
                    end
                end
            end
        end

        if target then
            -- Наводка
            if AimConfig.AutoShot then
                -- Эмуляция выстрела (AutoShot)
                mouse1click() 
            end
        end
    end
end)

print("Lenovo Counter Blox Script Loaded! Удачной охоты, Андрей!")
