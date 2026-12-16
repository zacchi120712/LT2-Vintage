-- payload.lua — Vintage Hub LT2 Completo
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local ViewportSize = workspace.CurrentCamera.ViewportSize
local TweenInfo_ = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local flags = {flags = {}}
local mouse = LocalPlayer:GetMouse()

for _, container in ipairs({game:GetService("CoreGui"), LocalPlayer:WaitForChild("PlayerGui")}) do
    for _, name in ipairs({"Vintage", "LT2DuperFull"}) do
        local old = container:FindFirstChild(name)
        if old then old:Destroy() end
    end
end

local function getGuiParent()
    local ok, pg = pcall(function() return LocalPlayer:WaitForChild("PlayerGui", 3) end)
    if ok and pg then return pg end
    return game:GetService("CoreGui")
end

local function DraggingEnabled(p9, p10)
    local target = p10 or p9
    local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
    p9.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true; dragStart = input.Position; startPos = target.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    p9.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local function tween(inst, props, done)
    local t = TweenService:Create(inst, TweenInfo_, props)
    t.Completed:Connect(done or function() end)
    t:Play()
end

local function CreateUI()
    local state = {CurrentTab = nil}
    local guiParent = getGuiParent()

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "Vintage"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = guiParent

    local Main = Instance.new("Frame")
    Main.Name = "Main"
    Main.AnchorPoint = Vector2.new(0.5, 0.5)
    Main.BackgroundColor3 = Color3.fromRGB(12, 14, 28)
    Main.BorderSizePixel = 0
    Main.Size = UDim2.new(0, 520, 0, 340)
    Main.Position = UDim2.fromOffset((ViewportSize.X - 520) / 2, (ViewportSize.Y - 340) / 2 - 50)
    local mainCorner = Instance.new("UICorner"); mainCorner.CornerRadius = UDim.new(0, 6); mainCorner.Parent = Main
    Main.Parent = ScreenGui

    local Bar = Instance.new("Frame")
    Bar.Name = "Bar"
    Bar.BackgroundColor3 = Color3.fromRGB(16, 18, 36)
    Bar.BorderSizePixel = 0
    Bar.Size = UDim2.new(0, 120, 1, 0)
    local barCorner = Instance.new("UICorner"); barCorner.CornerRadius = UDim.new(0, 6); barCorner.Parent = Bar
    Bar.Parent = Main

    local brand = Instance.new("TextLabel")
    brand.Name = "Brand"
    brand.BackgroundTransparency = 1
    brand.Size = UDim2.new(1, 0, 0, 42)
    brand.Font = Enum.Font.GothamBlack
    brand.Text = "VINTAGE"
    brand.TextColor3 = Color3.fromRGB(235, 235, 255)
    brand.TextSize = 20
    brand.Parent = Bar
    local ugBrand = Instance.new("UIGradient")
    ugBrand.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 220, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 60, 255)),
    })
    ugBrand.Parent = brand

    local line = Instance.new("Frame")
    line.Size = UDim2.new(0, 80, 0, 2)
    line.Position = UDim2.new(0.5, -40, 0, 44)
    line.BorderSizePixel = 0
    line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    line.Parent = Bar
    local ugLine = Instance.new("UIGradient")
    ugLine.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 220, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 60, 255)),
    })
    ugLine.Parent = line

    local buttonsHolder = Instance.new("ScrollingFrame")
    buttonsHolder.Name = "ButtonsHolder"
    buttonsHolder.BackgroundTransparency = 1
    buttonsHolder.Position = UDim2.new(0, 6, 0, 56)
    buttonsHolder.Size = UDim2.new(0, 108, 1, -62)
    buttonsHolder.CanvasSize = UDim2.new(0, 0, 0, 0)
    buttonsHolder.ScrollBarThickness = 0
    buttonsHolder.Parent = Bar
    local listLayout = Instance.new("UIListLayout")
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 6)
    listLayout.Parent = buttonsHolder
    listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        buttonsHolder.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 8)
    end)

    local TabsFrame = Instance.new("Frame")
    TabsFrame.Name = "Tabs"
    TabsFrame.BackgroundTransparency = 1
    TabsFrame.Position = UDim2.new(0, 120, 0, 0)
    TabsFrame.Size = UDim2.new(1, -120, 1, 0)
    TabsFrame.Parent = Main

    local TabName = Instance.new("Frame")
    TabName.Name = "TabName"
    TabName.BackgroundColor3 = Color3.fromRGB(16, 18, 36)
    TabName.BorderSizePixel = 0
    TabName.Position = UDim2.new(0, 8, 0, 8)
    TabName.Size = UDim2.new(1, -16, 1, -16)
    local tabCorner = Instance.new("UICorner"); tabCorner.CornerRadius = UDim.new(0, 5); tabCorner.Parent = TabName
    TabName.Parent = TabsFrame

    DraggingEnabled(Bar, Main)

    local NotifyHolder = Instance.new("Frame")
    NotifyHolder.Name = "NotifyHolder"
    NotifyHolder.BackgroundTransparency = 1
    NotifyHolder.AnchorPoint = Vector2.new(0.5, 0.5)
    NotifyHolder.Position = UDim2.new(0.9, 0, 0.88, 0)
    NotifyHolder.Size = UDim2.new(0, 220, 0, 240)
    NotifyHolder.Parent = guiParent
    local notifyLayout = Instance.new("UIListLayout")
    notifyLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    notifyLayout.SortOrder = Enum.SortOrder.LayoutOrder
    notifyLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    notifyLayout.Padding = UDim.new(0, 5)
    notifyLayout.Parent = NotifyHolder

    local function Notify(title, text, duration)
        task.spawn(function()
            local box = Instance.new("Frame")
            box.BackgroundColor3 = Color3.fromRGB(16, 18, 36)
            box.BorderSizePixel = 0
            box.BackgroundTransparency = 1
            box.Size = UDim2.new(0, 218, 0, 42)
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 5); c.Parent = box
            box.Parent = NotifyHolder

            local t1 = Instance.new("TextLabel")
            t1.BackgroundTransparency = 1
            t1.Size = UDim2.new(1, -20, 0, 20)
            t1.Position = UDim2.new(0, 10, 0, 2)
            t1.Font = Enum.Font.GothamBold
            t1.Text = title
            t1.TextColor3 = Color3.fromRGB(255, 255, 255)
            t1.TextSize = 14
            t1.TextTransparency = 1
            t1.TextXAlignment = Enum.TextXAlignment.Left
            t1.Parent = box

            local t2 = Instance.new("TextLabel")
            t2.BackgroundTransparency = 1
            t2.Size = UDim2.new(1, -20, 0, 18)
            t2.Position = UDim2.new(0, 10, 0, 22)
            t2.Font = Enum.Font.SourceSans
            t2.Text = text
            t2.TextColor3 = Color3.fromRGB(255, 255, 255)
            t2.TextSize = 13
            t2.TextTransparency = 1
            t2.TextXAlignment = Enum.TextXAlignment.Left
            t2.Parent = box

            TweenService:Create(t1, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
            TweenService:Create(t2, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
            TweenService:Create(box, TweenInfo.new(0.3), {BackgroundTransparency = 0}):Play()
            task.wait(duration or 3)
            TweenService:Create(t1, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
            TweenService:Create(t2, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
            TweenService:Create(box, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
            task.wait(0.35)
            box:Destroy()
        end)
    end

    function state.NewTab(_, name)
        local tab = {Hover = false, Active = false}

        local btn = Instance.new("TextButton")
        btn.BackgroundTransparency = 1
        btn.Size = UDim2.new(1, 0, 0, 26)
        btn.Text = ""
        btn.TextTransparency = 1
        btn.AutoButtonColor = false
        btn.Parent = buttonsHolder

        local lbl = Instance.new("TextLabel")
        lbl.BackgroundTransparency = 1
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.Position = UDim2.new(0, 8, 0, 0)
        lbl.Font = Enum.Font.GothamBold
        lbl.Text = name
        lbl.TextColor3 = Color3.fromRGB(200, 200, 220)
        lbl.TextSize = 13
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = btn

        local scroller = Instance.new("ScrollingFrame")
        scroller.Name = name
        scroller.BackgroundTransparency = 1
        scroller.Size = UDim2.new(1, -16, 1, -16)
        scroller.Position = UDim2.new(0, 8, 0, 8)
        scroller.CanvasSize = UDim2.new(0, 0, 0, 0)
        scroller.ScrollBarThickness = 2
        scroller.Visible = false
        scroller.Parent = TabName
        local l = Instance.new("UIListLayout")
        l.HorizontalAlignment = Enum.HorizontalAlignment.Center
        l.SortOrder = Enum.SortOrder.LayoutOrder
        l.Padding = UDim.new(0, 6)
        l.Parent = scroller
        l:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            scroller.CanvasSize = UDim2.new(0, 0, 0, l.AbsoluteContentSize.Y + 8)
        end)

        function tab.Activate(_)
            if not tab.Active then
                if state.CurrentTab ~= nil then state.CurrentTab:Deactivate() end
                tab.Active = true
                lbl.TextColor3 = Color3.fromRGB(120, 160, 255)
                scroller.Visible = true
                state.CurrentTab = tab
            end
        end
        function tab.Deactivate(_)
            if tab.Active then
                tab.Active = false
                lbl.TextColor3 = Color3.fromRGB(200, 200, 220)
                scroller.Visible = false
            end
        end

        btn.MouseEnter:Connect(function()
            tab.Hover = true
            if not tab.Active then lbl.TextColor3 = Color3.fromRGB(255, 255, 255) end
        end)
        btn.MouseLeave:Connect(function()
            tab.Hover = false
            if not tab.Active then lbl.TextColor3 = Color3.fromRGB(200, 200, 220) end
        end)

        btn.MouseButton1Click:Connect(function() tab:Activate() end)
        if state.CurrentTab == nil then tab:Activate() end

        function tab.Section(_, title)
            local s = Instance.new("TextLabel")
            s.BackgroundTransparency = 1
            s.Size = UDim2.new(1, -16, 0, 20)
            s.Font = Enum.Font.GothamBold
            s.Text = title
            s.TextColor3 = Color3.fromRGB(255, 255, 255)
            s.TextSize = 13
            s.TextXAlignment = Enum.TextXAlignment.Left
            s.Parent = scroller
        end

        function tab.Button(_, text, callback)
            local b = Instance.new("TextButton")
            b.BackgroundColor3 = Color3.fromRGB(22, 24, 46)
            b.BorderSizePixel = 0
            b.Size = UDim2.new(1, -16, 0, 32)
            b.Font = Enum.Font.GothamBold
            b.Text = text
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.TextSize = 13
            b.AutoButtonColor = false
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 3); c.Parent = b
            b.Parent = scroller
            b.MouseButton1Click:Connect(function()
                tween(b, {BackgroundColor3 = Color3.fromRGB(120, 90, 255)})
                task.wait(0.1)
                tween(b, {BackgroundColor3 = Color3.fromRGB(22, 24, 46)})
                if callback then callback() end
            end)
        end

        function tab.Toggle(_, name, default, callback)
            local on = default or false
            flags.flags[name] = on
            local b = Instance.new("TextButton")
            b.BackgroundColor3 = Color3.fromRGB(22, 24, 46)
            b.BorderSizePixel = 0
            b.Size = UDim2.new(1, -16, 0, 32)
            b.Text = ""
            b.AutoButtonColor = false
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 3); c.Parent = b
            b.Parent = scroller

            local lbl = Instance.new("TextLabel")
            lbl.BackgroundTransparency = 1
            lbl.Size = UDim2.new(1, -70, 1, 0)
            lbl.Position = UDim2.new(0, 8, 0, 0)
            lbl.Font = Enum.Font.GothamBold
            lbl.Text = name
            lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            lbl.TextSize = 13
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = b

            local track = Instance.new("Frame")
            track.BackgroundColor3 = Color3.fromRGB(34, 38, 68)
            track.BorderSizePixel = 0
            track.Size = UDim2.new(0, 40, 0, 18)
            track.Position = UDim2.new(1, -48, 0.5, -9)
            local c1 = Instance.new("UICorner"); c1.CornerRadius = UDim.new(1, 3); c1.Parent = track
            track.Parent = b

            local dot = Instance.new("Frame")
            dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            dot.BorderSizePixel = 0
            dot.Size = UDim2.new(0, 19, 0, 18)
            local c2 = Instance.new("UICorner"); c2.CornerRadius = UDim.new(1, 3); c2.Parent = dot
            dot.Parent = track

            local api = {}
            function api.Set(_, v)
                if v == nil then v = not flags.flags[name] end
                dot:TweenPosition(v and UDim2.new(0.525, 0, 0, 0) or UDim2.new(0, 0, 0, 0), "Out", "Sine", 0.1, false)
                flags.flags[name] = v
                if callback then callback(v) end
            end
            if on then api:Set(true) end
            b.MouseButton1Click:Connect(function() api:Set() end)
            return api
        end

        function tab.Slider(_, name, default, min, max, decimal, callback)
            local val = default or min
            flags.flags[name] = val
            local b = Instance.new("TextButton")
            b.BackgroundColor3 = Color3.fromRGB(22, 24, 46)
            b.BorderSizePixel = 0
            b.Size = UDim2.new(1, -16, 0, 46)
            b.Text = ""
            b.AutoButtonColor = false
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 3); c.Parent = b
            b.Parent = scroller

            local lbl = Instance.new("TextLabel")
            lbl.BackgroundTransparency = 1
            lbl.Size = UDim2.new(1, -60, 0, 18)
            lbl.Position = UDim2.new(0, 8, 0, 4)
            lbl.Font = Enum.Font.GothamBold
            lbl.Text = name
            lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            lbl.TextSize = 13
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = b

            local back = Instance.new("Frame")
            back.BackgroundColor3 = Color3.fromRGB(34, 38, 68)
            back.BorderSizePixel = 0
            back.Size = UDim2.new(1, -16, 0, 6)
            back.Position = UDim2.new(0, 8, 1, -14)
            local c1 = Instance.new("UICorner"); c1.CornerRadius = UDim.new(1, 3); c1.Parent = back
            back.Parent = b

            local fill = Instance.new("Frame")
            fill.BackgroundColor3 = Color3.fromRGB(120, 90, 255)
            fill.BorderSizePixel = 0
            fill.Size = UDim2.new(0, 0, 1, 0)
            local c2 = Instance.new("UICorner"); c2.CornerRadius = UDim.new(1, 3); c2.Parent = fill
            fill.Parent = back

            local box = Instance.new("TextBox")
            box.BackgroundTransparency = 1
            box.Size = UDim2.new(0, 44, 0, 18)
            box.Position = UDim2.new(1, -50, 0, 4)
            box.Font = Enum.Font.GothamBold
            box.Text = tostring(val)
            box.TextColor3 = Color3.fromRGB(255, 255, 255)
            box.TextSize = 13
            box.TextXAlignment = Enum.TextXAlignment.Right
            box.Parent = b

            local function apply(newVal)
                newVal = math.clamp(newVal, min, max)
                if not decimal then newVal = math.floor(newVal) end
                val = newVal
                flags.flags[name] = newVal
                box.Text = tostring(newVal)
                fill.Size = UDim2.new((newVal - min) / (max - min), 0, 1, 0)
                if callback then callback(newVal) end
            end

            apply(val)
            box.FocusLost:Connect(function()
                local n = tonumber(box.Text)
                if n then apply(n) else box.Text = tostring(val) end
            end)
            b.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    local function move()
                        local x = (mouse.X - back.AbsolutePosition.X) / back.AbsoluteSize.X
                        apply(min + (max - min) * math.clamp(x, 0, 1))
                    end
                    move()
                    local conn
                    conn = UserInputService.InputChanged:Connect(function(i)
                        if i.UserInputType == Enum.UserInputType.MouseMovement then move() end
                    end)
                    UserInputService.InputEnded:Connect(function(i)
                        if i.UserInputType == Enum.UserInputType.MouseButton1 then
                            if conn then conn:Disconnect() end
                        end
                    end)
                end
            end)
        end

        function tab.Input(_, placeholder, callback)
            local b = Instance.new("TextBox")
            b.BackgroundColor3 = Color3.fromRGB(22, 24, 46)
            b.BorderSizePixel = 0
            b.Size = UDim2.new(1, -16, 0, 32)
            b.Font = Enum.Font.GothamBold
            b.PlaceholderText = placeholder
            b.Text = ""
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.TextSize = 13
            b.ClearTextOnFocus = false
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 3); c.Parent = b
            b.Parent = scroller
            b.FocusLost:Connect(function()
                if callback then callback(b.Text) end
            end)
            return b
        end

        return tab
    end

    return state, ScreenGui, Notify
end

local UI, VintageGui, Notify = CreateUI()

-- ============================================================
-- MOVIMENTO BASE
-- ============================================================
local flySpeed = 65
local infJump = false

local function hookSpeed()
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    hum.WalkSpeed = flags.flags.Walkspeed or 16
    hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
        hum.WalkSpeed = flags.flags.Walkspeed or 16
    end)
end
LocalPlayer.CharacterAdded:Connect(function() task.wait(0.5); hookSpeed() end)
if LocalPlayer.Character then hookSpeed() end

-- ============================================================
-- FLY (Q toggle, Space sobe, Ctrl desce)
-- ============================================================
local flyActive = false
local flyState = {f = 0, b = 0, l = 0, r = 0, up = 0, down = 0}
local flyConn = nil
local flyBG, flyBV = nil, nil

local function stopFly()
    if not flyActive then return end
    flyActive = false
    if flyConn then flyConn:Disconnect(); flyConn = nil end
    if flyBG then flyBG:Destroy(); flyBG = nil end
    if flyBV then flyBV:Destroy(); flyBV = nil end
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
    end
    flyState = {f = 0, b = 0, l = 0, r = 0, up = 0, down = 0}
    Notify("Vintage", "Fly OFF", 1)
end

local function startFly()
    if flyActive then return end
    local char = LocalPlayer.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then
        Notify("Vintage", "Sem Head", 2)
        return
    end
    flyActive = true

    flyBG = Instance.new("BodyGyro")
    flyBG.P = 90000
    flyBG.maxTorque = Vector3.new(9e9, 9e9, 9e9)
    flyBG.CFrame = head.CFrame
    flyBG.Parent = head

    flyBV = Instance.new("BodyVelocity")
    flyBV.velocity = Vector3.new(0, 0, 0)
    flyBV.maxForce = Vector3.new(9e9, 9e9, 9e9)
    flyBV.Parent = head

    flyConn = RunService.Heartbeat:Connect(function()
        local c = LocalPlayer.Character
        if not c or not c:FindFirstChild("Head") then stopFly(); return end
        local hum = c:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = true end

        local cam = workspace.CurrentCamera
        local dir = Vector3.zero

        if flyState.f == 1 then dir += cam.CFrame.LookVector end
        if flyState.b == 1 then dir -= cam.CFrame.LookVector end
        if flyState.l == 1 then dir -= cam.CFrame.RightVector end
        if flyState.r == 1 then dir += cam.CFrame.RightVector end
        if flyState.up == 1 then dir += Vector3.new(0, 1, 0) end
        if flyState.down == 1 then dir -= Vector3.new(0, 1, 0) end

        if dir.Magnitude > 0 then
            flyBV.velocity = dir.Unit * flySpeed
        else
            flyBV.velocity = Vector3.new(0, 0, 0)
        end

        flyBG.CFrame = cam.CFrame
    end)

    Notify("Vintage", "Fly ON (Q pra parar)", 1)
end

local function toggleFly()
    if flyActive then stopFly() else startFly() end
end

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Q then
        toggleFly()
    elseif flyActive then
        if input.KeyCode == Enum.KeyCode.W then flyState.f = 1 end
        if input.KeyCode == Enum.KeyCode.S then flyState.b = 1 end
        if input.KeyCode == Enum.KeyCode.A then flyState.l = 1 end
        if input.KeyCode == Enum.KeyCode.D then flyState.r = 1 end
        if input.KeyCode == Enum.KeyCode.Space then flyState.up = 1 end
        if input.KeyCode == Enum.KeyCode.LeftControl then flyState.down = 1 end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.W then flyState.f = 0 end
    if input.KeyCode == Enum.KeyCode.S then flyState.b = 0 end
    if input.KeyCode == Enum.KeyCode.A then flyState.l = 0 end
    if input.KeyCode == Enum.KeyCode.D then flyState.r = 0 end
    if input.KeyCode == Enum.KeyCode.Space then flyState.up = 0 end
    if input.KeyCode == Enum.KeyCode.LeftControl then flyState.down = 0 end
end)

-- ============================================================
-- NOCLIP / INF JUMP
-- ============================================================
local noclipConn = nil
local function setNoclip(on)
    if on then
        if noclipConn then return end
        noclipConn = RunService.Stepped:Connect(function()
            local char = LocalPlayer.Character
            if not char then return end
            for _, v in ipairs(char:GetChildren()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
        local char = LocalPlayer.Character
        if char then
            for _, v in ipairs(char:GetChildren()) do
                if v:IsA("BasePart") then v.CanCollide = true end
            end
        end
    end
end

UserInputService.JumpRequest:Connect(function()
    if infJump then
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
        end
    end
end)

-- ============================================================
-- AUTOFARM
-- ============================================================
local afRunning = false
local afThread = nil

local function getRoot()
    local c = LocalPlayer.Character
    if not c then return nil end
    return c:FindFirstChild("HumanoidRootPart")
end

local function firePrompt(prompt)
    if not prompt then return false end
    if type(fireproximityprompt) == "function" then
        return (pcall(fireproximityprompt, prompt))
    end
    return (pcall(function() prompt:FireServer() end))
end

local function findChopTargets()
    local targets = {}
    local seen = {}
    for _, desc in ipairs(workspace:GetDescendants()) do
        if desc:IsA("ProximityPrompt") then
            local act = (desc.ActionText or ""):lower()
            local obj = (desc.ObjectText or ""):lower()
            if act:find("chop") or act:find("cortar") or act:find("cut")
               or obj:find("tree") or obj:find("arvore") or obj:find("árvore") then
                local base = desc.Parent
                if base and base:IsA("BasePart") and not seen[base] then
                    seen[base] = true
                    table.insert(targets, {part = base, prompt = desc})
                end
            end
        end
    end
    return targets
end

local function autoFarmLoop()
    while afRunning do
        local hrp = getRoot()
        if hrp then
            local best, bestDist = nil, 250
            for _, t in ipairs(findChopTargets()) do
                if t.part and t.part.Parent then
                    local d = (t.part.Position - hrp.Position).Magnitude
                    if d < bestDist then bestDist = d; best = t end
                end
            end
            if best then
                hrp.CFrame = best.part.CFrame * CFrame.new(0, 0, 4)
                task.wait(0.12)
                firePrompt(best.prompt)
                task.wait(0.55)
            else
                task.wait(0.8)
            end
        else
            task.wait(0.8)
        end
    end
end

local function setAutoFarm(on)
    if on then
        if afRunning then return end
        afRunning = true
        afThread = task.spawn(autoFarmLoop)
        Notify("Vintage", "AutoFarm ON", 2)
    else
        afRunning = false
        if afThread then task.cancel(afThread); afThread = nil end
        Notify("Vintage", "AutoFarm OFF", 2)
    end
end

-- ============================================================
-- DUPER / SAVE-LOAD / TOOLS
-- ============================================================
local savingOrLoading = false
local moneyCooldown = false
local currentSlot = -1
pcall(function()
    currentSlot = LocalPlayer:WaitForChild("CurrentSaveSlot").Value
end)

local function checkSlotNumber(text)
    local num = tonumber(text)
    if num and num >= 1 and num <= 6 then return num end
    return false
end

local function getMeta(slot)
    local ok, data = pcall(function()
        return ReplicatedStorage.LoadSaveRequests.GetMetaData:InvokeServer(LocalPlayer)
    end)
    if not ok or not data then return false end
    for a, b in pairs(data) do
        if a == slot then
            for c, d in pairs(b) do
                if c == "NumSaves" then return d ~= 0 end
            end
        end
    end
    return false
end

local function doSaveSlot(slot)
    if currentSlot == -1 then
        Notify("Duper", "Carrega um slot primeiro", 2)
        return
    end
    savingOrLoading = true
    local ok, res = pcall(function()
        return ReplicatedStorage.LoadSaveRequests.RequestSave:InvokeServer(slot)
    end)
    savingOrLoading = false
    if ok and res == true then
        Notify("Duper", "Slot " .. slot .. " salvo", 2)
    else
        Notify("Duper", "Save falhou", 2)
    end
end

local function doLoadSlot(slot)
    if not getMeta(slot) then
        Notify("Duper", "Slot " .. slot .. " vazio", 2)
        return
    end
    savingOrLoading = true
    local ok, res = pcall(function()
        return ReplicatedStorage.LoadSaveRequests.RequestLoad:InvokeServer(slot)
    end)
    savingOrLoading = false
    if ok and res == true then
        currentSlot = slot
        Notify("Duper", "Slot " .. slot .. " carregado", 2)
    else
        Notify("Duper", "Load falhou/cooldown", 2)
    end
end

local function storeTools()
    local count = 0
    for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
        if tool:IsA("Tool") and tool.Name ~= "BlueprintTool" then
            tool.Parent = LocalPlayer.Character or LocalPlayer
            count += 1
        end
    end
    Notify("Duper", "Guardou " .. count .. " machados", 2)
end

local function restoreTools()
    local count = 0
    local char = LocalPlayer.Character
    if char then
        for _, tool in ipairs(char:GetChildren()) do
            if tool:IsA("Tool") and tool.Name ~= "BlueprintTool" then
                tool.Parent = LocalPlayer.Backpack
                count += 1
            end
        end
    end
    Notify("Duper", "Restaurou " .. count .. " machados", 2)
end

local function countTools()
    local n = 0
    for _, t in ipairs(LocalPlayer.Backpack:GetChildren()) do
        if t:IsA("Tool") and t.Name ~= "BlueprintTool" then n += 1 end
    end
    Notify("Duper", "Machados no backpack: " .. n, 2)
    return n
end

local function dropTools()
    local n = 0
    local char = LocalPlayer.Character
    local head = char and char:FindFirstChild("Head")
    if not head then return end
    for _, t in ipairs(LocalPlayer.Backpack:GetChildren()) do
        if t:IsA("Tool") and t.Name ~= "BlueprintTool" then
            pcall(function()
                ReplicatedStorage.Interaction.ClientInteracted:FireServer(t, "Drop tool", head.CFrame)
            end)
            n += 1
        end
    end
    Notify("Duper", "Dropou " .. n .. " machados", 2)
end

local function donateMonitor()
    if moneyCooldown then
        Notify("Duper", "Aguarda o cooldown do donate", 2)
        return
    end
    local money = LocalPlayer:FindFirstChild("leaderstats") and LocalPlayer.leaderstats:FindFirstChild("Money")
    if not money then
        Notify("Duper", "leaderstats.Money não encontrado", 2)
        return
    end
    local before = money.Value
    moneyCooldown = true
    Notify("Duper", "Enviando " .. before .. " pro donate...", 3)
    local ok = pcall(function()
        ReplicatedStorage.Transactions.ClientToServer.Donate:InvokeServer(LocalPlayer, before, 1)
    end)
    if not ok then
        Notify("Duper", "Donate falhou", 2)
        moneyCooldown = false
        return
    end
    task.spawn(function()
        local start = tick()
        while tick() - start < 150 do
            task.wait(2)
            if money.Value > before then
                Notify("Duper", "Dinheiro voltou: " .. money.Value, 4)
                break
            end
        end
        moneyCooldown = false
    end)
end

task.spawn(function()
    while task.wait(0.5) do
        local csl = LocalPlayer:FindFirstChild("CurrentlySavingOrLoading")
        if csl and csl.Value == true and not savingOrLoading then
            repeat task.wait(0.5) until not csl or csl.Value == false
            pcall(function()
                currentSlot = LocalPlayer.CurrentSaveSlot.Value
            end)
        end
    end
end)

-- ============================================================
-- AUTO BUY
-- ============================================================
local autoBuyRunning = false
local autoBuyThread = nil
local buyKeyword = "axe"

local function findBuyPrompts()
    local list = {}
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") then
            local act = (d.ActionText or ""):lower()
            local obj = (d.ObjectText or ""):lower()
            if act:find("buy") or act:find("comprar") or act:find("purchase")
               or obj:find(buyKeyword) then
                table.insert(list, d)
            end
        end
    end
    return list
end

local function autoBuyLoop()
    while autoBuyRunning do
        local prompts = findBuyPrompts()
        for _, p in ipairs(prompts) do
            firePrompt(p)
            task.wait(0.3)
        end
        task.wait(1)
    end
end

local function setAutoBuy(on)
    if on then
        if autoBuyRunning then return end
        autoBuyRunning = true
        autoBuyThread = task.spawn(autoBuyLoop)
        Notify("Vintage", "AutoBuy ON", 2)
    else
        autoBuyRunning = false
        if autoBuyThread then task.cancel(autoBuyThread); autoBuyThread = nil end
        Notify("Vintage", "AutoBuy OFF", 2)
    end
end

-- ============================================================
-- PINK WIRES
-- ============================================================
local wireType = "pink"
local function applyWire()
    local ok = pcall(function()
        local purch = ReplicatedStorage:FindFirstChild("Purchasables", true)
        if not purch then return end
        local wire = purch:FindFirstChild("Wire", true)
        if not wire then return end
        local targetName = wireType == "pink" and "NeonWirePinky" or "IcicleWireMagenta"
        local target = purch:FindFirstChild(targetName, true)
        if target then
            target.Name = "Wire"
            wire:Destroy()
        end
    end)
    Notify("Vintage", "Wire set: " .. wireType, 2)
end

-- ============================================================
-- TABS
-- ============================================================
local HomeTab = UI:NewTab("Home")
HomeTab:Section("Info")
HomeTab:Button("Rejoin Server", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
end)

local PlayerTab = UI:NewTab("Player")
PlayerTab:Section("Movement")
PlayerTab:Slider("Walkspeed", 16, 16, 100, false, function(v)
    flags.flags.Walkspeed = v
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = v end
    end
end)
PlayerTab:Slider("Jumppower", 50, 50, 300, false, function(v)
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = v end
    end
end)
PlayerTab:Slider("Gravity", 196, 50, 196, false, function(v)
    workspace.Gravity = v
end)
PlayerTab:Slider("Fly Speed", 65, 65, 250, false, function(v)
    flySpeed = v
end)
PlayerTab:Toggle("Fly (Q)", false, function(v)
    if v and not flyActive then startFly()
    elseif not v and flyActive then stopFly() end
end)
PlayerTab:Section("Character")
PlayerTab:Toggle("Noclip", false, setNoclip)
PlayerTab:Toggle("Inf Jump", false, function(v) infJump = v end)

local FarmTab = UI:NewTab("Farm")
FarmTab:Section("Auto")
FarmTab:Toggle("Auto Farm", false, setAutoFarm)
FarmTab:Toggle("Auto Buy", false, setAutoBuy)

local DuperTab = UI:NewTab("Duper")
DuperTab:Section("Slot")
local slotBox = DuperTab:Input("Slot (1-6)", function(text) end)
slotBox.Text = "1"
DuperTab:Button("Save Slot", function() doSaveSlot(checkSlotNumber(slotBox.Text) or 1) end)
DuperTab:Button("Load Slot", function() doLoadSlot(checkSlotNumber(slotBox.Text) or 1) end)
DuperTab:Section("Tools")
DuperTab:Button("Store Axes", storeTools)
DuperTab:Button("Restore Axes", restoreTools)
DuperTab:Button("Count Axes", countTools)
DuperTab:Button("Drop Axes", dropTools)
DuperTab:Section("Money")
DuperTab:Button("Donate Monitor", donateMonitor)

local WireTab = UI:NewTab("Wires")
WireTab:Section("Wire Type")
WireTab:Button("Pink Wire (Neon)", function() wireType = "pink"; applyWire() end)
WireTab:Button("Icicle Wire (Magenta)", function() wireType = "icicle"; applyWire() end)

local SettingTab = UI:NewTab("Settings")
SettingTab:Section("UI")
SettingTab:Button("Toggle UI (LeftAlt)", function()
    VintageGui.Enabled = not VintageGui.Enabled
end)

Notify("Vintage", "Carregado", 3)

LocalPlayer.Idled:Connect(function()
    pcall(function()
        game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.W, false, game)
        task.wait(0.1)
        game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.W, false, game)
    end)
end)

print("[vintage] Hub completo carregado pra", LocalPlayer.Name)
