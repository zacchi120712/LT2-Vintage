-- payload.lua
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- fecha UI antiga se existir
local old = player:FindFirstChild("PlayerGui") and player.PlayerGui:FindFirstChild("WastyUI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "WastyUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 260, 0, 340)
main.Position = UDim2.new(0.5, -130, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
main.BorderSizePixel = 0
main.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
title.BorderSizePixel = 0
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Text = "Wasty Scripts"
title.Font = Enum.Font.GothamBold
title.Parent = main

local function makeBtn(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -20, 0, 32)
    b.Position = UDim2.new(0, 10, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(55, 55, 70)
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Text = text
    b.Font = Enum.Font.Gotham
    b.Parent = main
    b.MouseButton1Click:Connect(callback)
    return b
end

local function getChar()
    local c = player.Character
    if not c then return nil end
    return c, c:FindFirstChild("HumanoidRootPart"), c:FindFirstChild("Humanoid")
end

-- estado
local speedOn, jumpOn, flyOn = false, false, false
local flyBV, flyBG, flyConn

makeBtn("Speed x2 (toggle)", 40, function()
    speedOn = not speedOn
    local _, _, hum = getChar()
    if hum then hum.WalkSpeed = speedOn and 32 or 16 end
end)

makeBtn("Super Jump (toggle)", 78, function()
    jumpOn = not jumpOn
    local _, _, hum = getChar()
    if hum then hum.JumpPower = jumpOn and 100 or 50 end
end)

makeBtn("Fly (toggle)", 116, function()
    flyOn = not flyOn
    local char, hrp, hum = getChar()
    if not char or not hrp then return end
    if flyOn then
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        flyBV.Velocity = Vector3.zero
        flyBV.Parent = hrp
        flyBG = Instance.new("BodyGyro")
        flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        flyBG.P = 10000
        flyBG.Parent = hrp
        if hum then hum.PlatformStand = true end
        flyConn = RunService.RenderStepped:Connect(function()
            local cam = workspace.CurrentCamera
            local dir = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0, 1, 0) end
            flyBV.Velocity = dir.Magnitude > 0 and dir.Unit * 50 or Vector3.zero
        end)
    else
        if flyConn then flyConn:Disconnect(); flyConn = nil end
        if flyBV then flyBV:Destroy(); flyBV = nil end
        if flyBG then flyBG:Destroy(); flyBG = nil end
        if hum then hum.PlatformStand = false end
    end
end)

-- coleta partes soltas por perto (client-side)
makeBtn("Coletar tudo perto", 154, function()
    local char, hrp = getChar()
    if not hrp then return end
    local count = 0
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and v ~= hrp then
            local dist = (v.Position - hrp.Position).Magnitude
            if dist <= 50 then
                pcall(function()
                    v.CFrame = hrp.CFrame * CFrame.new(0, -2, 0)
                end)
                count += 1
            end
        end
    end
    print("[wasty] teleportados:", count)
end)

-- limpa chão (coleta madeira/itens que são BasePart com nome de log)
makeBtn("Limpar chao", 192, function()
    local char, hrp = getChar()
    if not hrp then return end
    local count = 0
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and v.Name:lower():find("log") then
            pcall(function()
                v.CFrame = hrp.CFrame * CFrame.new(math.random(-5, 5), 2, math.random(-5, 5))
            end)
            count += 1
        end
    end
    print("[wasty] logs movidos:", count)
end)

makeBtn("Resetar Personagem", 230, function()
    local _, _, hum = getChar()
    if hum then hum.Health = 0 end
end)

makeBtn("Fechar UI", 268, function()
    gui:Destroy()
end)

-- drag
local dragging, dragStart, startPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

print("[wasty] payload v3 carregado pra", player.Name)

