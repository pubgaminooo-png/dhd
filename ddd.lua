-- I.S.-1 MEGA FINAL (НЕУЯЗВИМОСТЬ + ВИЗУАЛЫ + ВСЁ)
local player = game:GetService("Players").LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")

-- ====== НАСТРОЙКИ ======
local settings = {
    AutoSteal = false,
    WalkSpeed = 25,
    JumpPower = 100,
    Invisible = false,
    GodMode = false,
    AntiFling = false,
    ESP = false,
    Fly = false,
    PlayerESP = false,
    NoClip = false
}

-- ====== GUI МЕНЮ ======
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "IS1Mega"
screenGui.Parent = game:GetService("CoreGui")
screenGui.ResetOnSpawn = false

-- ИКОНКА
local icon = Instance.new("ImageButton")
icon.Size = UDim2.new(0, 60, 0, 60)
icon.Position = UDim2.new(0.85, -30, 0.85, -30)
icon.BackgroundColor3 = Color3.fromRGB(255, 0, 255)
icon.BackgroundTransparency = 0.1
icon.BorderSizePixel = 0
icon.Image = "rbxassetid://4483345998"
icon.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = icon

-- МЕНЮ
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 480)
frame.Position = UDim2.new(0.5, -140, 0.5, -240)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
frame.BackgroundTransparency = 0.1
frame.BorderSizePixel = 0
frame.Visible = false
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(255, 0, 100)
title.Text = "I.S.-1 MEGA"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- ====== КНОПКИ ======
local function createToggle(text, pos, getter, setter)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 30)
    btn.Position = UDim2.new(0.05, 0, pos, 5)
    btn.BackgroundColor3 = getter() and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
    btn.Text = text .. (getter() and " ВКЛ" or " ВЫКЛ")
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.Parent = frame
    btn.MouseButton1Click:Connect(function()
        setter(not getter())
        btn.BackgroundColor3 = getter() and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
        btn.Text = text .. (getter() and " ВКЛ" or " ВЫКЛ")
    end)
    return btn
end

createToggle("Автокража", 0.10, function() return settings.AutoSteal end, function(v) settings.AutoSteal = v end)

-- НЕВИДИМОСТЬ (ПОЛНАЯ)
createToggle("Невидимость", 0.20, function() return settings.Invisible end, function(v)
    settings.Invisible = v
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Transparency = v and 1 or 0
        end
    end
    local brain = char:FindFirstChild("Brain")
    if brain then brain.Transparency = v and 1 or 0 end
    hrp.CanCollide = v and false or true
end)

-- БЕССМЕРТИЕ + НЕУЯЗВИМОСТЬ (FIX)
createToggle("Бессмертие+", 0.30, function() return settings.GodMode end, function(v)
    settings.GodMode = v
    hum.MaxHealth = v and math.huge or 100
    hum.Health = v and math.huge or 100
    if v then
        hum.BreakJointsOnDeath = false
        char:FindFirstChild("Head").CanCollide = false
        hrp.CanCollide = false
    else
        hum.BreakJointsOnDeath = true
        char:FindFirstChild("Head").CanCollide = true
        hrp.CanCollide = true
    end
end)

-- АНТИФЛИНГ (НОВАЯ ВЕРСИЯ)
createToggle("Антифлинг", 0.40, function() return settings.AntiFling end, function(v)
    settings.AntiFling = v
    if v then
        hrp.CanCollide = false
        hrp.Size = Vector3.new(4, 1, 2)
    else
        hrp.CanCollide = true
        hrp.Size = Vector3.new(2, 1, 1)
    end
end)

-- ESP (на мозги)
createToggle("ESP мозги", 0.50, function() return settings.ESP end, function(v)
    settings.ESP = v
    if not v then
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("Highlight") then obj:Destroy() end
        end
    end
end)

-- ESP НА ЛЮДЕЙ (ВИЗУАЛЫ)
createToggle("ESP люди", 0.60, function() return settings.PlayerESP end, function(v)
    settings.PlayerESP = v
    if not v then
        for _, plr in pairs(game:GetService("Players"):GetPlayers()) do
            if plr ~= player and plr.Character then
                for _, obj in pairs(plr.Character:GetDescendants()) do
                    if obj:IsA("Highlight") then obj:Destroy() end
                end
            end
        end
    end
end)

-- ПОЛЁТ
createToggle("Полет", 0.70, function() return settings.Fly end, function(v)
    settings.Fly = v
    if v then
        hum.PlatformStand = true
        hrp.Anchored = true
    else
        hum.PlatformStand = false
        hrp.Anchored = false
    end
end)

-- СВЁРНУТЬ
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0.15, 0, 0, 30)
minimizeBtn.Position = UDim2.new(0.8, 0, 0.90, 5)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
minimizeBtn.Text = "⤵"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextScaled = true
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = frame

minimizeBtn.MouseButton1Click:Connect(function()
    frame.Visible = false
    icon.Visible = true
end)

-- ====== ЛОГИКА ======
icon.Visible = true
frame.Visible = false

icon.MouseButton1Click:Connect(function()
    icon.Visible = false
    frame.Visible = true
end)

-- ====== ЯДРО ======

-- 1. АНТИФЛИНГ (ПОЛНАЯ ЗАЩИТА)
game:GetService("RunService").Heartbeat:Connect(function()
    if settings.AntiFling then
        if hrp.Velocity.Y > 30 or hrp.Velocity.Y < -30 then
            hrp.Velocity = Vector3.new(0, 0, 0)
        end
        if hrp.AssemblyLinearVelocity.Magnitude > 50 then
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end
        hrp.CanCollide = false
        hrp.Size = Vector3.new(4, 1, 2)
    end
end)

-- 2. ESP НА МОЗГИ
game:GetService("RunService").Heartbeat:Connect(function()
    if not settings.ESP then return end
    pcall(function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Tool") and v.Name == "Brain" and not v:FindFirstChild("Highlight") then
                local h = Instance.new("Highlight")
                h.FillColor = Color3.fromRGB(255, 0, 255)
                h.FillTransparency = 0.5
                h.OutlineColor = Color3.fromRGB(255, 255, 255)
                h.Parent = v
            end
        end
    end)
end)

-- 3. ESP НА ЛЮДЕЙ (ВИЗУАЛЫ)
game:GetService("RunService").Heartbeat:Connect(function()
    if not settings.PlayerESP then return end
    pcall(function()
        for _, plr in pairs(game:GetService("Players"):GetPlayers()) do
            if plr ~= player and plr.Character then
                for _, part in pairs(plr.Character:GetDescendants()) do
                    if part:IsA("BasePart") and not part:FindFirstChild("Highlight") then
                        local h = Instance.new("Highlight")
                        h.FillColor = Color3.fromRGB(0, 255, 0)
                        h.FillTransparency = 0.3
                        h.OutlineColor = Color3.fromRGB(255, 0, 0)
                        h.Parent = part
                    end
                end
            end
        end
    end)
end)

-- 4. ПОЛЁТ
local flyVel = 0
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if settings.Fly then
        if input.KeyCode == Enum.KeyCode.Space then
            flyVel = 35
        elseif input.KeyCode == Enum.KeyCode.LeftShift then
            flyVel = -35
        end
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if settings.Fly and (input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.LeftShift) then
        flyVel = 0
    end
end)

game:GetService("RunService").Heartbeat:Connect(function()
    if settings.Fly and flyVel ~= 0 then
        hrp.Velocity = Vector3.new(0, flyVel, 0)
    end
end)

-- 5. АВТОКРАЖА
local cooldown = false
game:GetService("RunService").Heartbeat:Connect(function()
    if not settings.AutoSteal or cooldown then return end
    pcall(function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Tool") and v.Name == "Brain" then
                if (hrp.Position - v.Handle.Position).Magnitude < 6 then
                    cooldown = true
                    local remote = game:GetService("ReplicatedStorage"):FindFirstChild("Events")
                    if remote then
                        local steal = remote:FindFirstChild("Steal")
                        if steal then steal:FireServer(v) end
                    end
                    task.wait(1.5)
                    cooldown = false
                    break
                end
            end
        end
    end)
end)

-- 6. СКОРОСТЬ/ПРЫЖКИ
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Right then
        settings.WalkSpeed = math.min(settings.WalkSpeed + 5, 200)
        hum.WalkSpeed = settings.WalkSpeed
    end
    if input.KeyCode == Enum.KeyCode.Left then
        settings.WalkSpeed = math.max(settings.WalkSpeed - 5, 10)
        hum.WalkSpeed = settings.WalkSpeed
    end
    if input.KeyCode == Enum.KeyCode.Up then
        settings.JumpPower = math.min(settings.JumpPower + 20, 500)
        hum.JumpPower = settings.JumpPower
    end
    if input.KeyCode == Enum.KeyCode.Down then
        settings.JumpPower = math.max(settings.JumpPower - 20, 50)
        hum.JumpPower = settings.JumpPower
    end
end)

print("I.S.-1 MEGA FINAL ЗАГРУЖЕН, СУКА!")
print("ВКЛЮЧИ 'Бессмертие+' и 'Антифлинг' — ТЫ НЕУЯЗВИМ")
print("ВКЛЮЧИ 'ESP люди' — ВИДИТ ВСЕХ")
