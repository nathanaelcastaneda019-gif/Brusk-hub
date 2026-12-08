-- سڕینەوەی GUIی کۆن ئەگەر هەبێت
local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("BruskCodeSniper") then
    CoreGui.BruskCodeSniper:Destroy()
end

-- خزمەتگوزارییەکان
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local VirtualInputManager = game:GetService("VirtualInputManager")

-- رێکخستنەکان (Settings)
local Config = {
    Active = true,
    Format = "UPPER", -- "Normal", "UPPER", "lower"
    AutoWrite = true,
    AutoSubmit = true,
    SubmitAfter = 2   -- چەند وشە/بەش بنووسرێت ئینجا Submit بکات
}

local WordHistory = {}
local LastFullText = ""

-- دروستکردنی ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BruskCodeSniper"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- ==================== چوارچێوەی سەرەکی (هاوشێوەی ڤیدیۆکە) ====================
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 270, 0, 265)
Main.Position = UDim2.new(0.68, 0, 0.35, 0)
Main.BackgroundColor3 = Color3.fromRGB(16, 17, 22)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Thickness = 2
MainStroke.Color = Color3.fromRGB(220, 40, 60)
MainStroke.Parent = Main

-- سەردێڕ
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 34)
Title.Position = UDim2.new(0, 12, 0, 2)
Title.BackgroundTransparency = 1
Title.Text = "⚡ Brusk Hub | Code Sniper"
Title.TextColor3 = Color3.fromRGB(240, 240, 245)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.Parent = Main

-- دوگمەی داخستن/بچووککردنەوە (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 22, 0, 22)
CloseBtn.Position = UDim2.new(1, -28, 0, 8)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 45, 55)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.Parent = Main

local CloseC = Instance.new("UICorner")
CloseC.CornerRadius = UDim.new(0, 5)
CloseC.Parent = CloseBtn

-- دوگمەی B بۆ کردنەوە کاتێک دادەخرێت
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 42, 0, 42)
OpenBtn.Position = UDim2.new(0.03, 0, 0.3, 0)
OpenBtn.BackgroundColor3 = Color3.fromRGB(16, 17, 22)
OpenBtn.Text = "B"
OpenBtn.TextColor3 = Color3.fromRGB(220, 40, 60)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 18
OpenBtn.Visible = false
OpenBtn.Active = true
OpenBtn.Draggable = true
OpenBtn.Parent = ScreenGui

local OBC = Instance.new("UICorner")
OBC.CornerRadius = UDim.new(1, 0)
OBC.Parent = OpenBtn

local OBS = Instance.new("UIStroke")
OBS.Thickness = 2
OBS.Color = Color3.fromRGB(220, 40, 60)
OBS.Parent = OpenBtn

CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    OpenBtn.Visible = true
end)

OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = true
    OpenBtn.Visible = false
end)

-- ==================== بەشی Monitoring Active (Start / Stop) ====================
local MonLbl = Instance.new("TextLabel")
MonLbl.Size = UDim2.new(0.5, 0, 0, 24)
MonLbl.Position = UDim2.new(0, 12, 0, 42)
MonLbl.BackgroundTransparency = 1
MonLbl.Text = "Monitoring Active:"
MonLbl.TextColor3 = Color3.fromRGB(210, 210, 220)
MonLbl.TextXAlignment = Enum.TextXAlignment.Left
MonLbl.Font = Enum.Font.GothamSemibold
MonLbl.TextSize = 12
MonLbl.Parent = Main

local StartBtn = Instance.new("TextButton")
StartBtn.Size = UDim2.new(0, 46, 0, 22)
StartBtn.Position = UDim2.new(1, -104, 0, 43)
StartBtn.BackgroundColor3 = Color3.fromRGB(25, 190, 95)
StartBtn.Text = "Start"
StartBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
StartBtn.Font = Enum.Font.GothamBold
StartBtn.TextSize = 11
StartBtn.Parent = Main
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 5)

local StopBtn = Instance.new("TextButton")
StopBtn.Size = UDim2.new(0, 46, 0, 22)
StopBtn.Position = UDim2.new(1, -54, 0, 43)
StopBtn.BackgroundColor3 = Color3.fromRGB(60, 40, 45)
StopBtn.Text = "Stop"
StopBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
StopBtn.Font = Enum.Font.GothamBold
StopBtn.TextSize = 11
StopBtn.Parent = Main
Instance.new("UICorner", StopBtn).CornerRadius = UDim.new(0, 5)

StartBtn.MouseButton1Click:Connect(function()
    Config.Active = true
    StartBtn.BackgroundColor3 = Color3.fromRGB(25, 190, 95)
    StopBtn.BackgroundColor3 = Color3.fromRGB(60, 40, 45)
end)

StopBtn.MouseButton1Click:Connect(function()
    Config.Active = false
    StartBtn.BackgroundColor3 = Color3.fromRGB(40, 60, 45)
    StopBtn.BackgroundColor3 = Color3.fromRGB(210, 45, 55)
end)

-- ==================== بەشی Text Formatting ====================
local FmtLbl = Instance.new("TextLabel")
FmtLbl.Size = UDim2.new(0.9, 0, 0, 20)
FmtLbl.Position = UDim2.new(0, 12, 0, 74)
FmtLbl.BackgroundTransparency = 1
FmtLbl.Text = "Text Formatting:"
FmtLbl.TextColor3 = Color3.fromRGB(180, 185, 195)
FmtLbl.TextXAlignment = Enum.TextXAlignment.Left
FmtLbl.Font = Enum.Font.GothamSemibold
FmtLbl.TextSize = 11
FmtLbl.Parent = Main

local FmtBtns = {}
local formats = {
    {id = "Normal", x = 12},
    {id = "UPPER",  x = 96},
    {id = "lower",  x = 180}
}

for _, f in ipairs(formats) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 78, 0, 24)
    b.Position = UDim2.new(0, f.x, 0, 96)
    b.BackgroundColor3 = (Config.Format == f.id) and Color3.fromRGB(220, 40, 60) or Color3.fromRGB(35, 38, 48)
    b.Text = f.id
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.Parent = Main
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    FmtBtns[f.id] = b

    b.MouseButton1Click:Connect(function()
        Config.Format = f.id
        for k, btn in pairs(FmtBtns) do
            btn.BackgroundColor3 = (k == f.id) and Color3.fromRGB(220, 40, 60) or Color3.fromRGB(35, 38, 48)
        end
    end)
end

-- ==================== دوگمەکانی Auto Write و Auto Submit ====================
local function MakeOnOffRow(yPos, labelText, configKey)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.65, 0, 0, 24)
    lbl.Position = UDim2.new(0, 12, 0, yPos)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = Color3.fromRGB(220, 220, 230)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 12
    lbl.Parent = Main

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 52, 0, 22)
    btn.Position = UDim2.new(1, -64, 0, yPos + 1)
    btn.BackgroundColor3 = Config[configKey] and Color3.fromRGB(25, 190, 95) or Color3.fromRGB(200, 45, 55)
    btn.Text = Config[configKey] and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.Parent = Main
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    btn.MouseButton1Click:Connect(function()
        Config[configKey] = not Config[configKey]
        btn.Text = Config[configKey] and "ON" or "OFF"
        btn.BackgroundColor3 = Config[configKey] and Color3.fromRGB(25, 190, 95) or Color3.fromRGB(200, 45, 55)
    end)
end

MakeOnOffRow(132, "Auto Write:", "AutoWrite")
MakeOnOffRow(164, "Auto Submit (Enter):", "AutoSubmit")

-- ==================== Submit after # ====================
local SubAfterLbl = Instance.new("TextLabel")
SubAfterLbl.Size = UDim2.new(0.65, 0, 0, 24)
SubAfterLbl.Position = UDim2.new(0, 12, 0, 196)
SubAfterLbl.BackgroundTransparency = 1
SubAfterLbl.Text = "Submit after #:"
SubAfterLbl.TextColor3 = Color3.fromRGB(220, 220, 230)
SubAfterLbl.TextXAlignment = Enum.TextXAlignment.Left
SubAfterLbl.Font = Enum.Font.GothamSemibold
SubAfterLbl.TextSize = 12
SubAfterLbl.Parent = Main

local NumBox = Instance.new("TextBox")
NumBox.Size = UDim2.new(0, 52, 0, 22)
NumBox.Position = UDim2.new(1, -64, 0, 197)
NumBox.BackgroundColor3 = Color3.fromRGB(32, 35, 45)
NumBox.Text = tostring(Config.SubmitAfter)
NumBox.TextColor3 = Color3.fromRGB(255, 255, 255)
NumBox.Font = Enum.Font.GothamBold
NumBox.TextSize = 12
NumBox.Parent = Main
Instance.new("UICorner", NumBox).CornerRadius = UDim.new(0, 5)

NumBox.FocusLost:Connect(function()
    local n = tonumber(NumBox.Text)
    if n and n >= 1 then
        Config.SubmitAfter = math.floor(n)
    else
        NumBox.Text = tostring(Config.SubmitAfter)
    end
end)

-- ستاتوس لە خوارەوە
local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(0.9, 0, 0, 22)
StatusLbl.Position = UDim2.new(0.05, 0, 0, 232)
StatusLbl.BackgroundColor3 = Color3.fromRGB(24, 26, 35)
StatusLbl.Text = "Status: چاوەڕێی کۆدی نوێ..."
StatusLbl.TextColor3 = Color3.fromRGB(130, 210, 255)
StatusLbl.Font = Enum.Font.Gotham
StatusLbl.TextSize = 11
StatusLbl.Parent = Main
Instance.new("UICorner", StatusLbl).CornerRadius = UDim.new(0, 5)

-- ==================== لۆژیکی دۆزینەوەی خانەی Code و Submit ====================
local function FormatCode(str)
    str = str:gsub("%s+", "") -- لابردنی بۆشایی نێوان وشەکان وەکو FREE MEOWL -> FREEMEOWL
    if Config.Format == "UPPER" then
        return string.upper(str)
    elseif Config.Format == "lower" then
        return string.lower(str)
    end
    return str
end

local function FindCodeUI()
    local targetBox = nil
    local submitBtn = nil

    for _, gui in pairs(PlayerGui:GetDescendants()) do
        if gui:IsA("TextBox") and gui.Visible then
            local ph = gui.PlaceholderText:lower()
            if ph:find("code") or gui.Name:lower():find("code") then
                targetBox = gui
                -- گەڕان بەدوای دوگمەی Submit لە هەمان پەنجەرەدا
                local parentFrame = gui.Parent
                if parentFrame then
                    for _, child in pairs(parentFrame:GetDescendants()) do
                        if child:IsA("TextButton") and (child.Text:lower():find("submit") or child.Text:lower():find("redeem")) then
                            submitBtn = child
                            break
                        end
                    end
                end
                break
            end
        end
    end
    return targetBox, submitBtn
end

local function ClickButton(btn)
    if not btn then return end
    pcall(function()
        if getconnections then
            for _, conn in pairs(getconnections(btn.MouseButton1Click)) do
                conn:Fire()
            end
            for _, conn in pairs(getconnections(btn.Activated)) do
                conn:Fire()
            end
        end
    end)
    -- کلیککردنی ڕاستەقینە بە VirtualInputManager وەک پاڵپشتی
    pcall(function()
        local pos = btn.AbsolutePosition + (btn.AbsoluteSize / 2)
        VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y + 36, 0, true, game, 1)
        task.wait(0.02)
        VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y + 36, 0, false, game, 1)
    end)
end

-- ==================== چاودێریکردنی نووسینەکانی سەر شاشە ====================
local function ProcessDetectedText(rawText)
    if not Config.Active or not rawText or rawText == "" then return end
    -- پاککردنەوەی تاگەکانی ڕەنگ (RichText)
    local clean = rawText:gsub("<[^>]+>", ""):gsub("^%s*(.-)%s*$", "%1")
    if clean == "" or #clean > 35 or clean == LastFullText then return end
    if clean:lower():find("code here") or clean:lower():find("redeem any") or clean:lower():find("spawned") then return end

    LastFullText = clean
    local formatted = FormatCode(clean)
    StatusLbl.Text = "دۆزرایەوە: " .. formatted

    -- کۆکردنەوەی بەشەکان ئەگەر کۆدەکە بە دوو قۆناغ هات (وەکو FREE پاشان MEOWL)
    local words = {}
    for w in clean:gmatch("%S+") do
        table.insert(words, w)
    end

    local codeBox, submitBtn = FindCodeUI()
    if codeBox and Config.AutoWrite then
        codeBox.Text = formatted
    end

    -- ئەگەر ژمارەی وشەکان گەیشتە ئەو ژمارەیەی لە Submit after # دانراوە
    if #words >= Config.SubmitAfter then
        if codeBox and Config.AutoWrite then
            codeBox.Text = formatted
        end
        if Config.AutoSubmit then
            task.wait(0.05)
            if submitBtn then
                ClickButton(submitBtn)
            end
            pcall(function()
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                task.wait(0.02)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
            end)
            StatusLbl.Text = "✅ نێردرا: " .. formatted
        end
    end
end

-- بەستنەوەی چاودێر بە هەموو TextLabelـەکانی سەر شاشەی یارییەکە
local function HookLabel(obj)
    if obj:IsA("TextLabel") and not obj:IsDescendantOf(ScreenGui) then
        obj:GetPropertyChangedSignal("Text"):Connect(function()
            if obj.Visible and obj.AbsolutePosition.Y < 260 then
                ProcessDetectedText(obj.Text)
            end
        end)
    end
end

for _, obj in pairs(PlayerGui:GetDescendants()) do
    HookLabel(obj)
end

PlayerGui.DescendantAdded:Connect(function(obj)
    task.wait()
    HookLabel(obj)
end)