-- Legends Battlefields: Arts of Vermillion - Zeropixelkraz699 Edition
-- Invisible + Menu + Dash + Aimbot + Joystick + Hızlı Fırlanma
-- Kopyala, executor'a yapıştır, çalıştır

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")

-- ========== GUI ==========
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Zeropixelkraz699"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LP:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 220, 0, 42)
Main.Position = UDim2.new(0, 20, 0.5, -21)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
local UC = Instance.new("UICorner")
UC.CornerRadius = UDim.new(0, 10)
UC.Parent = Main
local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(255, 180, 80)
Stroke.Thickness = 1.5
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -45, 0, 42)
Title.BackgroundTransparency = 1
Title.Text = "⚔ Zeropixelkraz699 ⚔"
Title.TextColor3 = Color3.fromRGB(255, 200, 100)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.Parent = Main

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 42, 0, 42)
ToggleBtn.Position = UDim2.new(1, -42, 0, 0)
ToggleBtn.BackgroundTransparency = 1
ToggleBtn.Text = "▼"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 18
ToggleBtn.Parent = Main

local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, 0, 0, 300)
Content.Position = UDim2.new(0, 0, 0, 42)
Content.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.Visible = false
Content.Parent = Main
local CC = Instance.new("UICorner")
CC.CornerRadius = UDim.new(0, 10)
CC.Parent = Content

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 6)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Content

local Pad = Instance.new("UIPadding")
Pad.PaddingTop = UDim.new(0, 6)
Pad.PaddingLeft = UDim.new(0, 6)
Pad.PaddingRight = UDim.new(0, 6)
Pad.PaddingBottom = UDim.new(0, 6)
Pad.Parent = Content

ToggleBtn.MouseButton1Click:Connect(function()
    Content.Visible = not Content.Visible
    Main.Size = Content.Visible and UDim2.new(0, 220, 0, 342) or UDim2.new(0, 220, 0, 42)
    ToggleBtn.Text = Content.Visible and "▲" or "▼"
end)

local function makeToggle(name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(38, 38, 48)
    btn.BorderSizePixel = 0
    btn.Text = name .. " : OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.AutoButtonColor = false
    btn.Parent = Content
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = btn

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = name .. " : " .. (state and "ON" or "OFF")
        btn.BackgroundColor3 = state and Color3.fromRGB(60, 140, 70) or Color3.fromRGB(38, 38, 48)
        callback(state)
    end)
    return btn
end

-- ========== INVISIBLE ==========
local invisibleOn = false
local invisConn = nil
local function applyInvis(char)
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then part.Transparency = 1 end
        if part:IsA("Decal") then part.Transparency = 1 end
    end
end
local function setInvisible(state)
    invisibleOn = state
    local char = LP.Character
    if state then
        if char then applyInvis(char) end
        if invisConn then invisConn:Disconnect() end
        invisConn = LP.CharacterAdded:Connect(function(c)
            task.wait(0.3)
            if invisibleOn then applyInvis(c) end
        end)
    else
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.Transparency = 0 end
                if part:IsA("Decal") then part.Transparency = 0 end
            end
        end
        if invisConn then invisConn:Disconnect() invisConn = nil end
    end
end
makeToggle("👻 Invisible", setInvisible)

-- ========== AIMBOT ==========
local aimbotOn = false
local fov = 150
local aimConn = nil
local function setAimbot(state)
    aimbotOn = state
    if state then
        aimConn = RunService.RenderStepped:Connect(function()
            if not aimbotOn then return end
            local char = LP.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local cam = workspace.CurrentCamera
            if not root or not cam then return end
            local mouse = UIS:GetMouseLocation()
            local closest, dist = nil, fov
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LP and plr.Character then
                    local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                    local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                    if hrp and hum and hum.Health > 0 then
                        local sp, onScreen = cam:WorldToViewportPoint(hrp.Position)
                        if onScreen then
                            local d = (Vector2.new(sp.X, sp.Y) - mouse).Magnitude
                            if d < dist then dist = d closest = hrp end
                        end
                    end
                end
            end
            if closest then
                cam.CFrame = CFrame.new(cam.CFrame.Position, closest.Position)
            end
        end)
    else
        if aimConn then aimConn:Disconnect() aimConn = nil end
    end
end
makeToggle("🎯 Aimbot", setAimbot)

-- ========== DASH ==========
local DashBtn = Instance.new("TextButton")
DashBtn.Size = UDim2.new(0, 74, 0, 74)
DashBtn.Position = UDim2.new(1, -94, 1, -114)
DashBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
DashBtn.Text = "DASH"
DashBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DashBtn.Font = Enum.Font.GothamBold
DashBtn.TextSize = 15
DashBtn.AutoButtonColor = false
DashBtn.Parent = ScreenGui
local DC = Instance.new("UICorner")
DC.CornerRadius = UDim.new(1, 0)
DC.Parent = DashBtn
local DStroke = Instance.new("UIStroke")
DStroke.Color = Color3.fromRGB(255, 255, 255)
DStroke.Thickness = 1.5
DStroke.Parent = DashBtn

local dashCD = false
DashBtn.MouseButton1Click:Connect(function()
    if dashCD then return end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    dashCD = true
    local dir = root.CFrame.LookVector
    local startPos = root.Position
    local endPos = startPos + dir * 40
    local tween = TS:Create(root, TweenInfo.new(0.15, Enum.EasingStyle.Linear), {CFrame = CFrame.new(endPos)})
    tween:Play()
    DashBtn.BackgroundColor3 = Color3.fromRGB(120, 40, 40)
    task.wait(0.5)
    DashBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    dashCD = false
end)

-- ========== JOYSTICK (TEZ FIRLANMA) ==========
local JoyFrame = Instance.new("Frame")
JoyFrame.Size = UDim2.new(0, 120, 0, 120)
JoyFrame.Position = UDim2.new(1, -160, 1, -270)
JoyFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
JoyFrame.BackgroundTransparency = 0.4
JoyFrame.Parent = ScreenGui
local JFC = Instance.new("UICorner")
JFC.CornerRadius = UDim.new(1, 0)
JFC.Parent = JoyFrame
local JFStroke = Instance.new("UIStroke")
JFStroke.Color = Color3.fromRGB(255, 180, 80)
JFStroke.Thickness = 1.5
JFStroke.Parent = JoyFrame

local JoyKnob = Instance.new("Frame")
JoyKnob.Size = UDim2.new(0, 50, 0, 50)
JoyKnob.Position = UDim2.new(0.5, -25, 0.5, -25)
JoyKnob.BackgroundColor3 = Color3.fromRGB(255, 200, 100)
JoyKnob.Parent = JoyFrame
local JKC = Instance.new("UICorner")
JKC.CornerRadius = UDim.new(1, 0)
JKC.Parent = JoyKnob

local joyActive = false
local function updateJoy(pos)
    local fp = JoyFrame.AbsolutePosition
    local fs = JoyFrame.AbsoluteSize
    local center = Vector2.new(fp.X + fs.X/2, fp.Y + fs.Y/2)
    local delta = Vector2.new(pos.X, pos.Y) - center
    local maxDist = fs.X / 2
    if delta.Magnitude > maxDist then delta = delta.Unit * maxDist end
    JoyKnob.Position = UDim2.new(0.5, delta.X - 25, 0.5, delta.Y - 25)

    local power = delta.Magnitude / maxDist
    if power > 0.08 then
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            local angle = math.atan2(delta.X, -delta.Y)
            local spin = CFrame.Angles(0, angle * power * 0.5, 0)
            root.CFrame = root.CFrame * spin
        end
    end
end

JoyFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        joyActive = true
        updateJoy(input.Position)
    end
end)

UIS.InputChanged:Connect(function(input)
    if joyActive and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        updateJoy(input.Position)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if joyActive then
            joyActive = false
            JoyKnob.Position = UDim2.new(0.5, -25, 0.5, -25)
        end
    end
end)

-- ========== HIZLI FIRLANMA (Q/E) ==========
local spinSpeed = 3
local function spinKeyPress(input)
    if input.KeyCode == Enum.KeyCode.Q then
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            local t = 0
            local conn
            conn = RunService.RenderStepped:Connect(function(dt)
                t = t + dt
                if t > 0.25 then conn:Disconnect() return end
                root.CFrame = root.CFrame * CFrame.Angles(0, spinSpeed * dt * 20, 0)
            end)
        end
    elseif input.KeyCode == Enum.KeyCode.E then
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            local t = 0
            local conn
            conn = RunService.RenderStepped:Connect(function(dt)
                t = t + dt
                if t > 0.25 then conn:Disconnect() return end
                root.CFrame = root.CFrame * CFrame.Angles(0, -spinSpeed * dt * 20, 0)
            end)
        end
    end
end
UIS.InputBegan:Connect(function(input, gp)
    if not gp and input.UserInputType == Enum.UserInputType.Keyboard then
        spinKeyPress(input)
    end
end)

-- ========== TELEPORT PAD ==========
local tpQueue = {}
local function tpPlayer(plr)
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root and plr and plr.Character then
        local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            root.CFrame = hrp.CFrame * CFrame.new(0, 0, 2)
        end
    end
end

-- ========== HIZ (SPEED) ==========
local speedOn = false
local speedVal = 50
local speedConn = nil
local function setSpeed(state)
    speedOn = state
    if state then
        speedConn = RunService.Heartbeat:Connect(function()
            local char = LP.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = speedVal end
        end)
    else
        if speedConn then speedConn:Disconnect() speedConn = nil end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end
end
makeToggle("⚡ Speed (50)", setSpeed)

-- ========== JUMPPOWER ==========
local jumpOn = false
local jumpVal = 150
local jumpConn = nil
local function setJump(state)
    jumpOn = state
    if state then
        jumpConn = RunService.Heartbeat:Connect(function()
            local char = LP.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.JumpPower = jumpVal end
        end)
    else
        if jumpConn then jumpConn:Disconnect() jumpConn = nil end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = 50 end
    end
end
makeToggle("🦘 JumpPower", setJump)

-- ========== FLY ==========
local flyOn = false
local flyConn = nil
local flyBV = nil
local function setFly(state)
    flyOn = state
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if state then
        if root then
            flyBV = Instance.new("BodyVelocity")
            flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
            flyBV.Velocity = Vector3.zero
            flyBV.Parent = root
        end
        flyConn = RunService.RenderStepped:Connect(function()
            if not flyBV then return end
            local cam = workspace.CurrentCamera
            local move = Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then move = move + cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then move = move - cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then move = move - cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then move = move + cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
            flyBV.Velocity = move * 60
        end)
    else
        if flyBV then flyBV:Destroy() flyBV = nil end
        if flyConn then flyConn:Disconnect() flyConn = nil end
    end
end
makeToggle("🕊 Fly (WASD+Space)", setFly)

-- ========== NOCLIP ==========
local noclipOn = false
local noclipConn = nil
local function setNoclip(state)
    noclipOn = state
    if state then
        noclipConn = RunService.Stepped:Connect(function()
            local char = LP.Character
            if not char then return end
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect() noclipConn = nil end
        local char = LP.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true end
            end
        end
    end
end
makeToggle("🚪 Noclip", setNoclip)

-- ========== INFINITE JUMP ==========
local infJumpOn = false
local infJumpConn = nil
local function setInfJump(state)
    infJumpOn = state
    if state then
        infJumpConn = UIS.JumpRequest:Connect(function()
            if infJumpOn then
                local char = LP.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
        end)
    else
        if infJumpConn then infJumpConn:Disconnect() infJumpConn = nil end
    end
end
makeToggle("♾ Infinite Jump", setInfJump)

-- ========== ANTI AFK ==========
local antiAfkOn = false
local antiAfkConn = nil
local function setAntiAfk(state)
    antiAfkOn = state
    if state then
        antiAfkConn = LP.Idled:Connect(function()
            if antiAfkOn then
                local vim = game:GetService("VirtualUser")
                vim:CaptureController()
                vim:ClickButton2(Vector2.new())
            end
        end)
    else
        if antiAfkConn then antiAfkConn:Disconnect() antiAfkConn = nil end
    end
end
makeToggle("💤 Anti-AFK", setAntiAfk)

-- ========== FULLBRIGHT ==========
local fbOn = false
local fbConn = nil
local function setFullbright(state)
    fbOn = state
    local lighting = game:GetService("Lighting")
    if state then
        fbConn = RunService.Heartbeat:Connect(function()
            if fbOn then
                lighting.Ambient = Color3.fromRGB(200, 200, 200)
                lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
                lighting.Brightness = 3
                lighting.FogEnd = 100000
            end
        end)
    else
        if fbConn then fbConn:Disconnect() fbConn = nil end
    end
end
makeToggle("💡 Fullbright", setFullbright)

-- ========== ESP (BOX) ==========
local espOn = false
local espConns = {}
local function createESP(plr)
    local box = Drawing.new("Square")
    box.Thickness = 2
    box.Color = Color3.fromRGB(255, 100, 100)
    box.Filled = false
    box.Visible = false
    local name = Drawing.new("Text")
    name.Size = 14
    name.Color = Color3.fromRGB(255, 255, 255)
    name.Center = true
    name.Outline = true
    name.Visible = false
    return {box = box, name = name, plr = plr}
end
local espData = {}

local function updateESP()
    local cam = workspace.CurrentCamera
    for plr, data in pairs(espData) do
        if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = plr.Character.HumanoidRootPart
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local pos, onScreen = cam:WorldToViewportPoint(hrp.Position)
                if onScreen then
                    local dist = (cam.CFrame.Position - hrp.Position).Magnitude
                    local height = (cam:WorldToViewportPoint(hrp.Position + Vector3.new(0, 3, 0)).Y - cam:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0)).Y)
                    local width = height / 2
                    data.box.Size = Vector2.new(width, math.abs(height))
                    data.box.Position = Vector2.new(pos.X - width/2, pos.Y - math.abs(height)/2)
                    data.box.Visible = true
                    data.name.Text = plr.Name .. " [" .. math.floor(dist) .. "m]"
                    data.name.Position = Vector2.new(pos.X, pos.Y - math.abs(height)/2 - 18)
                    data.name.Visible = true
                else
                    data.box.Visible = false
                    data.name.Visible = false
                end
            else
                data.box.Visible = false
                data.name.Visible = false
            end
        else
            data.box.Visible = false
            data.name.Visible = false
        end
    end
end

local function setESP(state)
    espOn = state
    if state then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and not espData[plr] then
                espData[plr] = createESP(plr)
            end
        end
        local c1 = Players.PlayerAdded:Connect(function(plr)
            if plr ~= LP and espOn and not espData[plr] then
                espData[plr] = createESP(plr)
            end
        end)
        local c2 = Players.PlayerRemoving:Connect(function(plr)
            if espData[plr] then
                espData[plr].box:Remove()
                espData[plr].name:Remove()
                espData[plr] = nil
            end
        end)
        local c3 = RunService.RenderStepped:Connect(function()
            if espOn then updateESP() else
                for _, d in pairs(espData) do
                    d.box.Visible = false
                    d.name.Visible = false
                end
            end
        end)
        table.insert(espConns, c1)
        table.insert(espConns, c2)
        table.insert(espConns, c3)
    else
        for _, c in ipairs(espConns) do c:Disconnect() end
        espConns = {}
        for plr, d in pairs(espData) do
            d.box:Remove()
            d.name:Remove()
            espData[plr] = nil
        end
    end
end
m
