
--[[
    LEGENDS BATTLEFIELDS: ARTS OF VERMILLION
    Universal Hile Menyu (Invisible + Aimbot + Dash + Aim Joystick)
    Key: zeropixelkraz699
    GitHub Raw: https://raw.githubusercontent.com/terane19eliyeva62-lgtm/Drakus.lua/refs/heads/main/Vermillion.lua
--]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local KEY = "zeropixelkraz699"

-- Köhnə GUI sil
pcall(function()
    local old = CoreGui:FindFirstChild("VermillionHileGui")
    if old then old:Destroy() end
end)

-- ============ KEY SİSTEMİ ============
local function createKeyGui()
    local gui = Instance.new("ScreenGui")
    gui.Name = "VermillionHileGui"
    gui.ResetOnSpawn = false
    gui.Parent = CoreGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 300, 0, 150)
    frame.Position = UDim2.new(0.5, -150, 0.5, -75)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    frame.BorderSizePixel = 0
    frame.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 40)
    title.BackgroundTransparency = 1
    title.Text = "KEY GİRİN"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 20
    title.Font = Enum.Font.GothamBold
    title.Parent = frame

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -40, 0, 35)
    box.Position = UDim2.new(0, 20, 0, 50)
    box.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.PlaceholderText = "Key..."
    box.Text = ""
    box.TextSize = 16
    box.Font = Enum.Font.Gotham
    box.Parent = frame

    local corner2 = Instance.new("UICorner")
    corner2.CornerRadius = UDim.new(0, 6)
    corner2.Parent = box

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -40, 0, 35)
    btn.Position = UDim2.new(0, 20, 0, 95)
    btn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    btn.Text = "GİRİŞ"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 16
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame

    local corner3 = Instance.new("UICorner")
    corner3.CornerRadius = UDim.new(0, 6)
    corner3.Parent = btn

    btn.MouseButton1Click:Connect(function()
        if box.Text == KEY then
            gui:Destroy()
            loadMainMenu()
        else
            title.Text = "YANLIŞ KEY!"
            title.TextColor3 = Color3.fromRGB(255, 80, 80)
        end
    end)
end

-- ============ HİLE DƏYİŞƏNLƏRİ ============
local Cheats = {
    Invisible = false,
    InvisibleAlpha = 0,
    Aimbot = false,
    AimbotKey = Enum.KeyCode.E,
    AimbotRange = 500,
    AimbotSmoothness = 0.25,
    AimbotPart = "Head",
    AimJoyActive = false,
    DashEnabled = true,
    DashDistance = 25,
    DashCooldown = 1.5,
    SpeedEnabled = false,
    SpeedValue = 50,
    JumpEnabled = false,
    JumpValue = 120,
}

local AimJoystick = {Active = false, X = 0, Y = 0}
local lastDash = 0

-- ============ INVISIBLE ============
local function applyInvisible()
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            if Cheats.Invisible then
                part.LocalTransparencyModifier = Cheats.InvisibleAlpha
                part.Transparency = Cheats.InvisibleAlpha
            else
                part.LocalTransparencyModifier = 0
                part.Transparency = 0
            end
        elseif part:IsA("Decal") then
            part.Transparency = Cheats.Invisible and 1 or 0
        end
    end
end

-- ============ AİMBOT ============
local function getClosestTarget()
    local closest, dist = nil, Cheats.AimbotRange
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Team ~= LocalPlayer.Team then
            local char = plr.Character
            if char and char:FindFirstChild(Cheats.AimbotPart) then
                local part = char[Cheats.AimbotPart]
                local camera = workspace.CurrentCamera
                local screenPos, onScreen = camera:WorldToScreenPoint(part.Position)
                if onScreen then
                    local d = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
                    if d < 200 and d < dist then
                        closest, dist = part, d
                    end
                end
            end
        end
    end
    return closest
end

-- ============ DASH ============
local function doDash()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    if tick() - lastDash < Cheats.DashCooldown then return end
    lastDash = tick()
    local dir = hrp.CFrame.LookVector
    if LocalPlayer:GetAttribute("MoveDir") then end
    hrp.CFrame = hrp.CFrame + dir * Cheats.DashDistance
end

-- ============ AİM JOYSTİK ============
local function createAimJoystick(gui)
    local js = Instance.new("Frame")
    js.Name = "AimJoystick"
    js.Size = UDim2.new(0, 120, 0, 120)
    js.Position = UDim2.new(1, -150, 1, -150)
    js.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    js.BackgroundTransparency = 0.3
    js.Parent = gui
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(1, 0)
    c.Parent = js

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 50, 0, 50)
    knob.Position = UDim2.new(0.5, -25, 0.5, -25)
    knob.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    knob.Parent = js
    local c2 = Instance.new("UICorner")
    c2.CornerRadius = UDim.new(1, 0)
    c2.Parent = knob

    local active = false
    js.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
            active = true
        end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if active and (inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1) then
            active = false
            AimJoystick.Active = false
            knob.Position = UDim2.new(0.5, -25, 0.5, -25)
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if active and (inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseMovement) then
            local pos = inp.Position
            local center = js.AbsolutePosition + js.AbsoluteSize / 2
            local off = Vector2.new(pos.X, pos.Y) - center
            local mag = math.min(off.Magnitude, 50)
            local norm = off.Unit * mag
            knob.Position = UDim2.new(0.5, -25 + norm.X, 0.5, -25 + norm.Y)
            AimJoystick.Active = true
            AimJoystick.X = norm.X / 50
            AimJoystick.Y = norm.Y / 50
        end
    end)
end

-- ============ DASH DÜYMƏSİ ============
local function createDashButton(gui)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 100, 0, 100)
    btn.Position = UDim2.new(1, -270, 1, -150)
    btn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    btn.Text = "DASH"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 18
    btn.Font = Enum.Font.GothamBold
    btn.Parent = gui
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(1, 0)
    c.Parent = btn
    btn.MouseButton1Click:Connect(function()
        if Cheats.DashEnabled then doDash() end
    end)
end

-- ============ ANA MENYU ============
function loadMainMenu()
    local gui = Instance.new("ScreenGui")
    gui.Name = "VermillionMenuGui"
    gui.ResetOnSpawn = false
    gui.Parent = CoreGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 320, 0, 460)
    frame.Position = UDim2.new(0, 20, 0, 60)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    frame.BorderSizePixel = 0
    frame.Parent = gui
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 12)
    c.Parent = frame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 45)
    title.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    title.Text = "⚔️ VERMILLION HİLE ⚔️"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 18
    title.Font = Enum.Font.GothamBold
    title.Parent = frame
    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(0, 12)
    tc.Parent = title

    local list = Instance.new("ScrollingFrame")
    list.Size = UDim2.new(1, -20, 1, -70)
    list.Position = UDim2.new(0, 10, 0, 55)
    list.BackgroundTransparency = 1
    list.ScrollBarThickness = 5
    list.CanvasSize = UDim2.new(0, 0, 0, 600)
    list.Parent = frame

    local ly = Instance.new("UIListLayout")
    ly.Padding = UDim.new(0, 8)
    ly.Parent = list

    local function addToggle(text, value, callback)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -10, 0, 40)
        btn.BackgroundColor3 = value and Color3.fromRGB(0, 170, 120) or Color3.fromRGB(40, 40, 55)
        btn.Text = text .. ": " .. (value and "ON" or "OFF")
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.TextSize = 15
        btn.Font = Enum.Font.Gotham
        btn.Parent = list
        local bc = Instance.new("UICorner")
        bc.CornerRadius = UDim.new(0, 8)
        bc.Parent = btn
        local state = value
        btn.MouseButton1Click:Connect(function()
            state = not state
            btn.BackgroundColor3 = state and Color3.fromRGB(0, 170, 120) or Color3.fromRGB(40, 40, 55)
            btn.Text = text .. ": " .. (state and "ON" or "OFF")
            callback(state)
        end)
        return btn
    end

    addToggle("👻 Görünməzlik", Cheats.Invisible, function(v)
        Cheats.Invisible = v
        applyInvisible()
    end)
    addToggle("🎯 Aimbot (E)", Cheats.Aimbot, function(v) Cheats.Aimbot = v end)
    addToggle("🎮 Aim Joystick", Cheats.AimJoyActive, function(v) Cheats.AimJoyActive = v end)
    addToggle("💨 Dash Aktif", Cheats.DashEnabled, function(v) Cheats.DashEnabled = v end)
    addToggle("⚡ Speed", Cheats.SpeedEnabled, function(v)
        Cheats.SpeedEnabled = v
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = v and Cheats.SpeedValue or 16 end
    end)
    addToggle("🦘 Jump Power", Cheats.JumpEnabled, function(v)
        Cheats.JumpEnabled = v
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = v and Cheats.JumpValue or 50 end
    end)

    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 30, 0, 30)
    close.Position = UDim2.new(1, -35, 0, 5)
    close.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
    close.Text = "X"
    close.TextColor3 = Color3.fromRGB(255, 255, 255)
    close.Font = Enum.Font.GothamBold
    close.Parent = frame
    local cc = Instance.new("UICorner")
    cc.CornerRadius = UDim.new(1, 0)
    cc.Parent = close
    close.MouseButton1Click:Connect(function()
        frame.Visible = false
    end)

    createAimJoystick(gui)
    createDashButton(gui)

    -- Character yeniləndikdə invisible tətbiq et
    LocalPlayer.CharacterAdded:Connect(function(char)
        char:WaitForChild("Humanoid")
        task.wait(0.2)
        applyInvisible()
    end)

    -- Loop
    RunService.RenderStepped:Connect(function()
        safe(function()
            if Cheats.Invisible then applyInvisible() end

            if Cheats.Aimbot and UserInputService:IsKeyDown(Cheats.AimbotKey) then
                local target = getClosestTarget()
                if target then
                    local cam = workspace.CurrentCamera
                    local newCF = CFrame.new(cam.CFrame.Position, target.Position)
                    cam.CFrame = cam.CFrame:Lerp(newCF, Cheats.AimbotSmoothness)
                end
            end

            if Cheats.AimJoyActive and AimJoystick.Active then
                local cam = workspace.CurrentCamera
                local yaw = -AimJoystick.X * 0.02
                local pitch = -AimJoystick.Y * 0.02
                cam.CFrame = cam.CFrame * CFrame.Angles(pitch, yaw, 0)
            end
        end)
    end)
end

-- ============ BAŞLAT ============
createKeyGui()
print("[Vermillion] Key GUI açıldı. Key: " .. KEY)
