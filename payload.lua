-- payload.lua
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "UniversalUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 120)
frame.Position = UDim2.new(0.5, -110, 0.5, -60)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BorderSizePixel = 0
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 28)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
title.BorderSizePixel = 0
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Text = "Universal Script"
title.Parent = frame

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -10, 0, 40)
info.Position = UDim2.new(0, 5, 0, 32)
info.BackgroundTransparency = 1
info.TextColor3 = Color3.fromRGB(200, 200, 200)
info.Text = "rodando pra: " .. player.Name
info.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -10, 0, 32)
btn.Position = UDim2.new(0, 5, 0, 78)
btn.BackgroundColor3 = Color3.fromRGB(70, 130, 200)
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Text = "Fechar"
btn.Parent = frame

btn.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("[universal] payload carregado pra", player.Name)
