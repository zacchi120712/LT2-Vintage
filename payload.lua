-- payload.lua — Wasty/Kron (adaptado pro Velocity)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local ViewportSize = workspace.CurrentCamera.ViewportSize
local TweenInfo_ = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local flags = {flags = {}}
local mouse = LocalPlayer:GetMouse()

local inGroup = false
pcall(function() inGroup = LocalPlayer:IsInGroup(14163561) end)

for _, container in ipairs({game:GetService("CoreGui"), LocalPlayer:WaitForChild("PlayerGui")}) do
    local old = container:FindFirstChild("KronHub")
    if old then old:Destroy() end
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

local function CreateUI(iconId)
    local state = {CurrentTab = nil}
    local guiParent = getGuiParent()

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "KronHub"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = guiParent

    local Main = Instance.new("Frame")
    Main.Name = "Main"
    Main.AnchorPoint = Vector2.new(0.5, 0.5)
    Main.BackgroundColor3 = Color3.fromRGB(39, 39, 47)
    Main.BorderSizePixel = 0
    Main.Size = UDim2.new(0, 554, 0, 339)
    Main.Position = UDim2.fromOffset((ViewportSize.X - 554) / 2, (ViewportSize.Y - 339) / 2 - 50)
    local mainCorner = Instance.new("UICorner"); mainCorner.CornerRadius = UDim.new(0, 5); mainCorner.Parent = Main
    Main.Parent = ScreenGui

    local Bar = Instance.new("Frame")
    Bar.Name = "Bar"
    Bar.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
    Bar.BorderSizePixel = 0
    Bar.Size = UDim2.new(0, 130, 1, 0)
    local barCorner = Instance.new("UICorner"); barCorner.CornerRadius = UDim.new(0, 5); barCorner.Parent = Bar
    Bar.Parent = Main

    local buttonsHolder = Instance.new("ScrollingFrame")
    buttonsHolder.Name = "ButtonsHolder"
    buttonsHolder.BackgroundTransparency = 1
    buttonsHolder.Position = UDim2.new(0, 8, 0, 70)
    buttonsHolder.Size = UDim2.new(0, 114, 1, -78)
    buttonsHolder.CanvasSize = UDim2.new(0, 0, 0, 0)
    buttonsHolder.ScrollBarThickness = 0
    buttonsHolder.Parent = Bar
    local listLayout = Instance.new("UIListLayout")
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 8)
    listLayout.Parent = buttonsHolder
    listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        buttonsHolder.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 8)
    end)

    local Icon = Instance.new("ImageLabel")
    Icon.Name = "Icon"
    Icon.BackgroundTransparency = 1
    Icon.Size = UDim2.new(0, 110, 0, 60)
    Icon.Position = UDim2.new(0, 10, 0, 5)
    Icon.Image = "rbxassetid://" .. tostring(iconId)
    Icon.Parent = Bar

    local TabsFrame = Instance.new("Frame")
    TabsFrame.Name = "Tabs"
    TabsFrame.BackgroundTransparency = 1
    TabsFrame.Position = UDim2.new(0, 130, 0, 0)
    TabsFrame.Size = UDim2.new(1, -130, 1, 0)
    TabsFrame.Parent = Main

    local TabName = Instance.new("Frame")
    TabName.Name = "TabName"
    TabName.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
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
            box.BackgroundColor3 = Color3.fromRGB(39, 39, 47)
            box.BorderSizePixel = 0
            box.BackgroundTransparency = 1
            box.Size = UDim2.new(0, 218, 0, 42)
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 5); c.Parent = box
            box.Parent = NotifyHolder

            local t1 = Instance.new("TextLabel")
            t1.BackgroundTransparency = 1
            t1.Size = UDim2.new(1, -20, 0, 20)
            t1.Position = UDim2.new(0, 10, 0, 2)
            t1.Font = Enum.Font.SourceSansBold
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

    function state.NewTab(_, name, icon)
        local tab = {Hover = false, Active = false}

        local btn = Instance.new("TextButton")
        btn.BackgroundTransparency = 1
        btn.Size = UDim2.new(1, 0, 0, 28)
        btn.Text = ""
        btn.TextTransparency = 1
        btn.AutoButtonColor = false
        btn.Parent = buttonsHolder

        local lbl = Instance.new("TextLabel")
        lbl.BackgroundTransparency = 1
        lbl.Size = UDim2.new(1, -30, 1, 0)
        lbl.Position = UDim2.new(0, 30, 0, 0)
        lbl.Font = Enum.Font.SourceSansBold
        lbl.Text = name
        lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
        lbl.TextSize = 14
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = btn

        local icn = Instance.new("ImageLabel")
        icn.BackgroundTransparency = 1
        icn.Size = UDim2.new(0, 20, 0, 20)
        icn.Position = UDim2.new(0, 2, 0, 4)
        icn.Image = "rbxassetid://" .. tostring(icon or "")
        icn.ImageColor3 = Color3.fromRGB(200, 200, 200)
        icn.Parent = btn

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
                lbl.TextColor3 = Color3.fromRGB(0, 106, 255)
                icn.ImageColor3 = Color3.fromRGB(0, 106, 255)
                scroller.Visible = true
                state.CurrentTab = tab
            end
        end
        function tab.Deactivate(_)
            if tab.Active then
                tab.Active = false
                lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
                icn.ImageColor3 = Color3.fromRGB(200, 200, 200)
                scroller.Visible = false
            end
        end

        btn.MouseEnter:Connect(function()
            tab.Hover = true
            if not tab.Active then
                lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
                icn.ImageColor3 = Color3.fromRGB(255, 255, 255)
            end
        end)
        btn.MouseLeave:Connect(function()
            tab.Hover = false
            if not tab.Active then
                lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
                icn.ImageColor3 = Color3.fromRGB(200, 200, 200)
            end
        end)

        btn.MouseButton1Click:Connect(function() tab:Activate() end)
        if state.CurrentTab == nil then tab:Activate() end

        function tab.Section(_, title)
            local s = Instance.new("TextLabel")
            s.BackgroundTransparency = 1
            s.Size = UDim2.new(1, -16, 0, 20)
            s.Font = Enum.Font.SourceSansBold
            s.Text = title
            s.TextColor3 = Color3.fromRGB(255, 255, 255)
            s.TextSize = 14
            s.TextXAlignment = Enum.TextXAlignment.Left
            s.Parent = scroller
        end

        function tab.Button(_, text, callback)
            local b = Instance.new("TextButton")
            b.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
            b.BorderSizePixel = 0
            b.Size = UDim2.new(1, -16, 0, 33)
            b.Font = Enum.Font.SourceSansBold
            b.Text = text
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.TextSize = 14
            b.AutoButtonColor = false
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 3); c.Parent = b
            b.Parent = scroller
            b.MouseButton1Click:Connect(function()
                tween(b, {BackgroundColor3 = Color3.fromRGB(0, 106, 255)})
                task.wait(0.1)
                tween(b, {BackgroundColor3 = Color3.fromRGB(22, 22, 27)})
                if callback then callback() end
            end)
        end

        function tab.Toggle(_, name, default, callback)
            local on = default or false
            flags.flags[name] = on
            local b = Instance.new("TextButton")
            b.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
            b.BorderSizePixel = 0
            b.Size = UDim2.new(1, -16, 0, 33)
            b.Text = ""
            b.AutoButtonColor = false
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 3); c.Parent = b
            b.Parent = scroller

            local lbl = Instance.new("TextLabel")
            lbl.BackgroundTransparency = 1
            lbl.Size = UDim2.new(1, -70, 1, 0)
            lbl.Position = UDim2.new(0, 8, 0, 0)
            lbl.Font = Enum.Font.SourceSansBold
            lbl.Text = name
            lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            lbl.TextSize = 14
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = b

            local track = Instance.new("Frame")
            track.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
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
            b.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
            b.BorderSizePixel = 0
            b.Size = UDim2.new(1, -16, 0, 47)
            b.Text = ""
            b.AutoButtonColor = false
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 3); c.Parent = b
            b.Parent = scroller

            local lbl = Instance.new("TextLabel")
            lbl.BackgroundTransparency = 1
            lbl.Size = UDim2.new(1, -60, 0, 18)
            lbl.Position = UDim2.new(0, 8, 0, 4)
            lbl.Font = Enum.Font.SourceSansBold
            lbl.Text = name
            lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            lbl.TextSize = 14
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = b

            local back = Instance.new("Frame")
            back.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
            back.BorderSizePixel = 0
            back.Size = UDim2.new(1, -16, 0, 6)
            back.Position = UDim2.new(0, 8, 1, -14)
            local c1 = Instance.new("UICorner"); c1.CornerRadius = UDim.new(1, 3); c1.Parent = back
            back.Parent = b

            local fill = Instance.new("Frame")
            fill.BackgroundColor3 = Color3.fromRGB(0, 106, 255)
            fill.BorderSizePixel = 0
            fill.Size = UDim2.new(0, 0, 1, 0)
            local c2 = Instance.new("UICorner"); c2.CornerRadius = UDim.new(1, 3); c2.Parent = fill
            fill.Parent = back

            local box = Instance.new("TextBox")
            box.BackgroundTransparency = 1
            box.Size = UDim2.new(0, 44, 0, 18)
            box.Position = UDim2.new(1, -50, 0, 4)
            box.Font = Enum.Font.SourceSansBold
            box.Text = tostring(val)
            box.TextColor3 = Color3.fromRGB(255, 255, 255)
            box.TextSize = 14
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

        function tab.KeyBind(_, name, key, callback)
            if typeof(key) == "string" then key = Enum.KeyCode[key] or key end
            local f = Instance.new("Frame")
            f.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
            f.BorderSizePixel = 0
            f.Size = UDim2.new(1, -16, 0, 38)
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 3); c.Parent = f
            f.Parent = scroller

            local lbl = Instance.new("TextLabel")
            lbl.BackgroundTransparency = 1
            lbl.Size = UDim2.new(1, -80, 1, 0)
            lbl.Position = UDim2.new(0, 8, 0, 0)
            lbl.Font = Enum.Font.SourceSansBold
            lbl.Text = name
            lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            lbl.TextSize = 14
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = f

            local kb = Instance.new("TextButton")
            kb.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
            kb.BorderSizePixel = 0
            kb.Size = UDim2.new(0, 59, 0, 20)
            kb.Position = UDim2.new(1, -67, 0.5, -10)
            kb.Font = Enum.Font.SourceSansBold
            kb.Text = key and key.Name or "None"
            kb.TextColor3 = Color3.fromRGB(255, 255, 255)
            kb.TextSize = 12
            kb.AutoButtonColor = false
            local c2 = Instance.new("UICorner"); c2.CornerRadius = UDim.new(0, 3); c2.Parent = kb
            kb.Parent = f

            UserInputService.InputBegan:Connect(function(input, gp)
                if gp then return end
                if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == key then
                    if callback then callback(key.Name) end
                end
            end)
        end

        function tab.TextBox(_, text)
            local l = Instance.new("TextLabel")
            l.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
            l.BorderSizePixel = 0
            l.Size = UDim2.new(1, -16, 0, 24)
            l.Font = Enum.Font.SourceSansBold
            l.Text = text
            l.TextColor3 = Color3.fromRGB(255, 255, 255)
            l.TextSize = 14
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 3); c.Parent = l
            l.Parent = scroller
        end

        return tab
    end

    return state, ScreenGui, Notify
end

local UI, KronGui, Notify = CreateUI(inGroup and "91615486582153" or "99550526377485")

-- Movimento
local flyEnabled = true
local flySpeed = 65
local infJump = false

local function hookSpeed()
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    hum.WalkSpeed = flags.flags.WalkSpeed or 16
    hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
        hum.WalkSpeed = flags.flags.WalkSpeed or 16
    end)
end
LocalPlayer.CharacterAdded:Connect(function() task.wait(0.5); hookSpeed() end)
if LocalPlayer.Character then hookSpeed() end

local flyState = {f = 0, b = 0, l = 0, r = 0}
local flyVel = 0
local flyConn = nil

local function startFly()
    local char = LocalPlayer.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end

    local bg = Instance.new("BodyGyro", head)
    bg.P = 90000
    bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
    bg.CFrame = head.CFrame

    local bv = Instance.new("BodyVelocity", head)
    bv.velocity = Vector3.new(0, 0.1, 0)
    bv.maxForce = Vector3.new(9e9, 9e9, 9e9)

    flyConn = RunService.Heartbeat:Connect(function()
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = true end

        if flyState.l + flyState.r ~= 0 or flyState.f + flyState.b ~= 0 then
            flyVel = flySpeed
        elseif flyVel ~= 0 then
            flyVel = 0
        end

        local cam = workspace.CurrentCamera
        if flyVel > 0 then
            bv.velocity = (cam.CFrame.LookVector * (flyState.f + flyState.b)
                + (cam.CFrame * CFrame.new(flyState.l + flyState.r, (flyState.f + flyState.b) * 0.2, 0).p - cam.CFrame.p)) * flyVel
        else
            bv.velocity = Vector3.new(0, 0, 0)
        end
        bg.CFrame = cam.CFrame * CFrame.Angles(-math.rad((flyState.f + flyState.b) * flyVel / flySpeed), 0, 0)
    end)

    return function()
        if flyConn then flyConn:Disconnect(); flyConn = nil end
        bg:Destroy()
        bv:Destroy()
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
        flyVel = 0
    end
end

local stopFly = nil
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Q then
        if stopFly then
            stopFly(); stopFly = nil
        else
            stopFly = startFly()
        end
    end
    if flyEnabled then
        if input.KeyCode == Enum.KeyCode.W then flyState.f = 1 end
        if input.KeyCode == Enum.KeyCode.S then flyState.b = -1 end
        if input.KeyCode == Enum.KeyCode.A then flyState.l = -1 end
        if input.KeyCode == Enum.KeyCode.D then flyState.r = 1 end
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.W then flyState.f = 0 end
    if input.KeyCode == Enum.KeyCode.S then flyState.b = 0 end
    if input.KeyCode == Enum.KeyCode.A then flyState.l = 0 end
    if input.KeyCode == Enum.KeyCode.D then flyState.r = 0 end
end)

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

-- Tabs
local HomeTab = UI:NewTab("Home", "6035145364")
HomeTab:Section("Credits")
HomeTab:TextBox("Owner - .Kron")
HomeTab:TextBox("Version - 1.0")
HomeTab:Section("Settings")
HomeTab:Button("Rejoin Server", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
end)
HomeTab:Section("Discord")
HomeTab:Button("Copy Discord Server", function()
    setclipboard("https://discord.gg/QKFNzKyHbw")
    Notify("KronHub", "Discord Server Copied", 3)
end)

local PlayerTab = UI:NewTab("Player", "6022668898")
PlayerTab:Section("Movement")
PlayerTab:Slider("Walkspeed", 16, 16, 100, false, function(v)
    flags.flags.WalkSpeed = v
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
PlayerTab:Toggle("Fly", true, function(v)
    flyEnabled = v
end)
PlayerTab:Section("Character")
PlayerTab:Toggle("Noclip", false, function(v)
    setNoclip(v)
end)
PlayerTab:Toggle("Inf Jump", false, function(v)
    infJump = v
end)

local WorldTab = UI:NewTab("World", "6034287522")
WorldTab:Section("Lighting")
WorldTab:Toggle("Always Day", false, function(v)
    if v then game.Lighting.ClockTime = 14 end
end)
WorldTab:Toggle("Always Night", false, function(v)
    if v then game.Lighting.ClockTime = 0 end
end)
WorldTab:Toggle("Shadows", true, function(v)
    game.Lighting.GlobalShadows = v
end)

local TeleportTab = UI:NewTab("Teleport", "6031154875")
TeleportTab:Section("Locations")
TeleportTab:Button("Spawn", function()
    LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-256.41, 194.39, 308.79)
end)
TeleportTab:Button("Island", function()
    LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-114.17, 47.79, 2.45)
end)

local ItemTab = UI:NewTab("Item", "6034941708")
ItemTab:Section("Items")
ItemTab:Button("Copy Compass", function()
    for _, p in ipairs(Players:GetPlayers()) do
        local bp = p:FindFirstChild("Backpack")
        if bp and bp:FindFirstChild("Compass") then
            bp.Compass:Clone().Parent = LocalPlayer.Backpack
            return
        end
    end
    Notify("KronHub", "No Ingame Compass", 4)
end)
ItemTab:Button("Copy Green Balloon", function()
    for _, p in ipairs(Players:GetPlayers()) do
        local bp = p:FindFirstChild("Backpack")
        if bp and bp:FindFirstChild("GreenBalloon") then
            bp.GreenBalloon:Clone().Parent = LocalPlayer.Backpack
            return
        end
    end
    Notify("KronHub", "
