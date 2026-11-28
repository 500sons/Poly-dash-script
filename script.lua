-- == SmileMan v4.0 | Premium Edition ==
-- UI + Градиенты + Анимации + 15+ функций

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local SoundService = game:GetService("SoundService")
local player = Players.LocalPlayer

print("[SmileMan] Инициализация Premium Edition...")

-- == КОНФИГ ==
local Config = {
    Noclip = false, GodMode = false, InfiniteJump = false, AntiFling = false,
    SpeedHack = false, SpeedValue = 16, Fly = false, FlySpeed = 50,
    AutoClicker = false, ClickDelay = 0.1, Fullbright = false, FOV = 70,
    Music = false, AutoPractice = false, ESP = false, Hitbox = false,
    AutoSkip = false, Freeze = false, AntiLag = false, JumpPower = 50
}

-- == ОСНОВНОЙ GUI ==
local gui = Instance.new("ScreenGui")
gui.Name = "SmileMan_Premium"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player:WaitForChild("PlayerGui")

-- == ПЛАВАЮЩАЯ КНОПКА ==
local floatBtn = Instance.new("ImageButton")
floatBtn.Size = UDim2.new(0, 60, 0, 60)
floatBtn.Position = UDim2.new(0, 100, 0, 100)
floatBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
floatBtn.Image = "rbxassetid://7733968061"
floatBtn.Parent = gui
Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(1, 0)

local btnStroke = Instance.new("UIStroke", floatBtn)
btnStroke.Color = Color3.fromRGB(0, 170, 255)
btnStroke.Thickness = 3

-- Анимация кнопки при наведении
floatBtn.MouseEnter:Connect(function()
    TweenService:Create(btnStroke, TweenInfo.new(0.2), {Thickness = 5}):Play()
end)
floatBtn.MouseLeave:Connect(function()
    TweenService:Create(btnStroke, TweenInfo.new(0.2), {Thickness = 3}):Play()
end)

-- Перетаскивание
local dragging, dragInput, dragStart, startPos
floatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = floatBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
floatBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        floatBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- == МЕНЮ ==
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 380, 0, 480)
mainFrame.Position = UDim2.new(0.5, -190, 0.5, -240)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
mainFrame.Visible = false
mainFrame.Parent = gui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 15)

local frameStroke = Instance.new("UIStroke", mainFrame)
frameStroke.Color = Color3.fromRGB(0, 150, 255)
frameStroke.Thickness = 2

-- Градиент заголовка
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
header.Parent = mainFrame
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 15)

local headerGradient = Instance.new("UIGradient")
headerGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 170, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 0, 255))
})
headerGradient.Parent = header

local burgerBtn = Instance.new("TextButton")
burgerBtn.Size = UDim2.new(0, 50, 0, 50)
burgerBtn.Text = "☰"
burgerBtn.Font = Enum.Font.GothamBold
burgerBtn.TextSize = 24
burgerBtn.BackgroundTransparency = 1
burgerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
burgerBtn.Parent = header

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -110, 1, 0)
titleLabel.Position = UDim2.new(0, 55, 0, 0)
titleLabel.Text = "SmileMan | Premium"
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 16
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.BackgroundTransparency = 1
titleLabel.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 50, 0, 50)
closeBtn.Position = UDim2.new(1, -50, 0, 0)
closeBtn.Text = "✕"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 20
closeBtn.BackgroundTransparency = 1
closeBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
closeBtn.Parent = header

-- Контейнер вкладок
local tabContainer = Instance.new("Frame")
tabContainer.Size = UDim2.new(1, -20, 1, -65)
tabContainer.Position = UDim2.new(0, 10, 0, 60)
tabContainer.BackgroundTransparency = 1
tabContainer.Parent = mainFrame

-- == ВКЛАДКИ ==
local tabs = {}
local activeTab = nil
local tabButtons = {}

local function createTab(name, icon)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(1, 0, 0, 38)
    tabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    tabBtn.Text = "  " .. icon .. "  " .. name
    tabBtn.Font = Enum.Font.Gotham
    tabBtn.TextSize = 14
    tabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    tabBtn.TextXAlignment = Enum.TextXAlignment.Left
    tabBtn.Parent = tabContainer
    Instance.new("UICorner", tabBtn).CornerRadius = UDim.new(0, 8)

    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, -10, 1, -48)
    content.Position = UDim2.new(0, 5, 0, 42)
    content.BackgroundTransparency = 1
    content.ScrollBarThickness = 5
    content.Visible = false
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.AutomaticCanvasSize = Enum.AutomaticSize.Y
    content.Parent = tabContainer

    tabBtn.MouseButton1Click:Connect(function()
        for _, btn in pairs(tabButtons) do
            TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(30, 30, 40)}):Play()
        end
        TweenService:Create(tabBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 120, 255)}):Play()
        
        if activeTab then activeTab.Visible = false end
        content.Visible = true
        activeTab = content
    end)
    table.insert(tabButtons, tabBtn)
    return content
end

local mainTab = createTab("Main", "🏠")
local moveTab = createTab("Movement", "🏃")
local visualTab = createTab("Visuals", "👁")
local combatTab = createTab("Combat", "⚔")
local macroTab = createTab("Macros", "🎥")
local miscTab = createTab("Misc", "⚙")

mainTab.Visible = true
activeTab = mainTab

-- == UI ФУНКЦИИ ==
local function makeToggle(parent, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    btn.Text = "  " .. text .. "  [ OFF ]"
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Font = Enum.Font.Gotham
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(btn, TweenInfo.new(0.2), {
            BackgroundColor3 = state and Color3.fromRGB(0, 150, 80) or Color3.fromRGB(30, 30, 40)
        }):Play()
        btn.Text = "  " .. text .. (state and "  [ ON ]" or "  [ OFF ]")
        if callback then callback(state) end
    end)
    return btn
end

local function makeSlider(parent, text, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 55)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 0, 25)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.Text = text .. ": " .. tostring(default)
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextColor3 = Color3.fromRGB(200, 200, 200)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.Parent = frame

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -20, 0, 10)
    bar.Position = UDim2.new(0, 10, 0, 35)
    bar.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    bar.Parent = frame
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local drag = false
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then drag = true end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then drag = false end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if drag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local relX = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
            local val = min + (max - min) * relX
            fill.Size = UDim2.new(relX, 0, 1, 0)
            label.Text = text .. ": " .. string.format("%.1f", val)
            if callback then callback(val) end
        end
    end)
    return frame
end

-- == ВКЛАДКА MAIN ==
makeToggle(mainTab, "Noclip (No Die)", function(s) Config.Noclip = s; print("[SmileMan] Noclip: "..tostring(s)) end)
makeToggle(mainTab, "God Mode", function(s) Config.GodMode = s; print("[SmileMan] God: "..tostring(s)) end)
makeToggle(mainTab, "Infinite Jump", function(s) Config.InfiniteJump = s; print("[SmileMan] InfJump: "..tostring(s)) end)
makeToggle(mainTab, "Anti-Fling", function(s) Config.AntiFling = s; print("[SmileMan] AntiFling: "..tostring(s)) end)
makeToggle(mainTab, "Freeze Player", function(s) Config.Freeze = s; print("[SmileMan] Freeze: "..tostring(s)) end)

-- == ВКЛАДКА MOVEMENT ==
makeToggle(moveTab, "Speed Hack", function(s) Config.SpeedHack = s; print("[SmileMan] Speed: "..tostring(s)) end)
makeSlider(moveTab, "Speed Value", 16, 200, 16, function(v) Config.SpeedValue = v end)
makeToggle(moveTab, "Fly", function(s) Config.Fly = s; print("[SmileMan] Fly: "..tostring(s)) end)
makeSlider(moveTab, "Fly Speed", 10, 200, 50, function(v) Config.FlySpeed = v end)
makeSlider(moveTab, "Jump Power", 50, 500, 50, function(v) Config.JumpPower = v end)

-- == ВКЛАДКА VISUALS ==
makeToggle(visualTab, "Fullbright", function(s) Config.Fullbright = s; print("[SmileMan] Fullbright: "..tostring(s)) end)
makeToggle(visualTab, "ESP (Highlight)", function(s) Config.ESP = s; print("[SmileMan] ESP: "..tostring(s)) end)
makeSlider(visualTab, "FOV", 50, 120, 70, function(v) Config.FOV = v end)
makeToggle(visualTab, "Custom Music", function(s)
    Config.Music = s
    local sound = SoundService:FindFirstChild("SmileManMusic")
    if s then
        if not sound then
            sound = Instance.new("Sound")
            sound.Name = "SmileManMusic"
            sound.SoundId = "rbxassetid://9040954908"
            sound.Looped = true
            sound.Parent = SoundService
        end
        sound:Play()
    else if sound then sound:Stop() end end
end)

-- == ВКЛАДКА COMBAT ==
makeToggle(combatTab, "Hitbox Expander", function(s) Config.Hitbox = s; print("[SmileMan] Hitbox: "..tostring(s)) end)
makeToggle(combatTab, "Auto Skip", function(s) Config.AutoSkip = s; print("[SmileMan] AutoSkip: "..tostring(s)) end)
makeToggle(combatTab, "Auto Clicker", function(s) Config.AutoClicker = s; print("[SmileMan] AutoClick: "..tostring(s)) end)
makeSlider(combatTab, "Click Delay", 0.01, 1.0, 0.1, function(v) Config.ClickDelay = v end)

-- == ВКЛАДКА MACROS ==
makeToggle(macroTab, "Record Macro", function(s) print("[SmileMan] Record: "..tostring(s)) end)

local newMacroBtn = Instance.new("TextButton")
newMacroBtn.Size = UDim2.new(1, 0, 0, 35)
newMacroBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
newMacroBtn.Text = "  ➕ New Macro"
newMacroBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
newMacroBtn.TextXAlignment = Enum.TextXAlignment.Left
newMacroBtn.Font = Enum.Font.Gotham
newMacroBtn.Parent = macroTab
Instance.new("UICorner", newMacroBtn).CornerRadius = UDim.new(0, 8)
newMacroBtn.MouseButton1Click:Connect(function() print("[SmileMan] Новый макрос создан.") end)

local loadMacroBtn = Instance.new("TextButton")
loadMacroBtn.Size = UDim2.new(1, 0, 0, 35)
loadMacroBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
loadMacroBtn.Text = "  📂 Load Macro"
loadMacroBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
loadMacroBtn.TextXAlignment = Enum.TextXAlignment.Left
loadMacroBtn.Font = Enum.Font.Gotham
loadMacroBtn.Parent = macroTab
Instance.new("UICorner", loadMacroBtn).CornerRadius = UDim.new(0, 8)
loadMacroBtn.MouseButton1Click:Connect(function() print("[SmileMan] Загрузка макроса...") end)

local searchMacroBtn = Instance.new("TextButton")
searchMacroBtn.Size = UDim2.new(1, 0, 0, 35)
searchMacroBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
searchMacroBtn.Text = "  🔍 Search Macro"
searchMacroBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
searchMacroBtn.TextXAlignment = Enum.TextXAlignment.Left
searchMacroBtn.Font = Enum.Font.Gotham
searchMacroBtn.Parent = macroTab
Instance.new("UICorner", searchMacroBtn).CornerRadius = UDim.new(0, 8)
searchMacroBtn.MouseButton1Click:Connect(function()
    local sf = Instance.new("Frame")
    sf.Size = UDim2.new(0, 260, 0, 110)
    sf.Position = UDim2.new(0.5, -130, 0.5, -55)
    sf.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    sf.Parent = gui
    Instance.new("UICorner", sf).CornerRadius = UDim.new(0, 10)
    local input = Instance.new("TextBox")
    input.Size = UDim2.new(1, -20, 0, 35)
    input.Position = UDim2.new(0, 10, 0, 10)
    input.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    input.TextColor3 = Color3.fromRGB(255, 255, 255)
    input.PlaceholderText = "Название..."
    input.Parent = sf
    Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)
    local go = Instance.new("TextButton")
    go.Size = UDim2.new(0, 100, 0, 30)
    go.Position = UDim2.new(0.5, -50, 0, 60)
    go.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    go.Text = "Найти"
    go.TextColor3 = Color3.fromRGB(255, 255, 255)
    go.Parent = sf
    Instance.new("UICorner", go).CornerRadius = UDim.new(0, 8)
    go.MouseButton1Click:Connect(function()
        print("[SmileMan] Поиск: " .. input.Text)
        sf:Destroy()
    end)
end)

local uploadMacroBtn = Instance.new("TextButton")
uploadMacroBtn.Size = UDim2.new(1, 0, 0, 35)
uploadMacroBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 90)
uploadMacroBtn.Text = "  ☁ Upload Macro"
uploadMacroBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
uploadMacroBtn.TextXAlignment = Enum.TextXAlignment.Left
uploadMacroBtn.Font = Enum.Font.Gotham
uploadMacroBtn.Parent = macroTab
Instance.new("UICorner", uploadMacroBtn).CornerRadius = UDim.new(0, 8)
uploadMacroBtn.MouseButton1Click:Connect(function() print("[SmileMan] Отправка...") end)

makeToggle(macroTab, "Auto-Practice", function(s)
    Config.AutoPractice = s
    print("[SmileMan] AutoPractice: "..tostring(s))
    if s then
        task.spawn(function()
            while Config.AutoPractice do
                pcall(function() VirtualInputManager:SendKeyEvent(true, "Z", false, game) end)
                task.wait(3)
            end
        end)
    end
end)

-- == ВКЛАДКА MISC ==
makeToggle(miscTab, "Anti AFK", function(s) print("[SmileMan] AntiAFK: "..tostring(s)) end)
makeToggle(miscTab, "Anti Lag", function(s) Config.AntiLag = s; print("[SmileMan] AntiLag: "..tostring(s)) end)
makeToggle(miscTab, "FPS Unlocker", function(s) print("[SmileMan] FPS: "..tostring(s)) end)

local panicBtn = Instance.new("TextButton")
panicBtn.Size = UDim2.new(1, 0, 0, 40)
panicBtn.BackgroundColor3 = Color3.fromRGB(160, 20, 20)
panicBtn.Text = "  ⚠ PANIC (Reset All)"
panicBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
panicBtn.TextXAlignment = Enum.TextXAlignment.Left
panicBtn.Font = Enum.Font.GothamBold
panicBtn.Parent = miscTab
Instance.new("UICorner", panicBtn).CornerRadius = UDim.new(0, 8)
panicBtn.MouseButton1Click:Connect(function()
    for k, v in pairs(Config) do
        if type(v) == "boolean" then Config[k] = false end
    end
    mainFrame.Visible = false
    print("[SmileMan] PANIC! Всё сброшено.")
end)

-- == ОТКРЫТИЕ/ЗАКРЫТИЕ С АНИМАЦИЕЙ ==
floatBtn.MouseButton1Click:Connect(function()
    if not mainFrame.Visible then
        mainFrame.Visible = true
        mainFrame.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Size = UDim2.new(0, 380, 0, 480)}):Play()
    else
        local tween = TweenService:Create(mainFrame, TweenInfo.new(0.2), {Size = UDim2.new(0, 0, 0, 0)})
        tween:Play()
        tween.Completed:Connect(function() mainFrame.Visible = false end)
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    local tween = TweenService:Create(mainFrame, TweenInfo.new(0.2), {Size = UDim2.new(0, 0, 0, 0)})
    tween:Play()
    tween.Completed:Connect(function() mainFrame.Visible = false end)
end)

burgerBtn.MouseButton1Click:Connect(function()
    tabContainer.Visible = not tabContainer.Visible
end)

-- == ФОНОВАЯ ЛОГИКА ==
RunService.Heartbeat:Connect(function()
    if Config.AntiFling and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = player.Character.HumanoidRootPart
        if hrp.Velocity.Magnitude > 200 then
            hrp.Velocity = Vector3.new(0, 0, 0)
        end
    end
end)

print("[SmileMan] Premium Edition загружен!")
