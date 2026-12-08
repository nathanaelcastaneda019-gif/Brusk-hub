-- سڕینەوەی GUIی کۆن ئەگەر هەبێت
local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("BruskAllInOneHub") then
    CoreGui.BruskAllInOneHub:Destroy()
end

-- خزمەتگوزارییەکان
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- رێکخستنەکان (Settings)
local Config = {
    -- Code Sniper
    SniperActive = true,
    Format = "UPPER", -- "Normal", "UPPER", "lower"
    AutoWrite = true,
    AutoSubmit = true,
    SubmitAfter = 1,

    -- Combat & PvP
    AutoBat = false,
    AimTarget = true,
    AntiKnockback = true,
    AnchorLock = false
}

local CapturedParts = {}
local LastSentCode = ""
local SavedCFrame = nil
local LastSwing = 0

-- دروستکردنی ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BruskAllInOneHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- ==================== چوارچێوەی سەرەکی ====================
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 305, 0, 345)
Main.Position = UDim2.new(0.32, 0, 0.20, 0)
Main.BackgroundColor3 = Color3.fromRGB(15, 17, 22)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Thickness = 2
MainStroke.Color = Color3.fromRGB(0, 170, 255)

-- سەردێڕ
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 36)
Title.Position = UDim2.new(0, 12, 0, 2)
Title.BackgroundTransparency = 1
Title.Text = "⚡ Brusk Hub | Sniper & PvP ⚡"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = Main

-- دوگمەی داخستن (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -30, 0, 7)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 45, 55)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.Parent = Main
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

-- دوگمەی B بۆ کردنەوە
local MenuToggle = Instance.new("TextButton")
MenuToggle.Size = UDim2.new(0, 45, 0, 45)
MenuToggle.Position = UDim2.new(0.03, 0, 0.25, 0)
MenuToggle.BackgroundColor3 = Color3.fromRGB(15, 17, 22)
MenuToggle.Text = "B"
MenuToggle.TextColor3 = Color3.fromRGB(0, 170, 255)
MenuToggle.Font = Enum.Font.GothamBold
MenuToggle.TextSize = 20
MenuToggle.Active = true
MenuToggle.Draggable = true
MenuToggle.Parent = ScreenGui
Instance.new("UICorner", MenuToggle).CornerRadius = UDim.new(1, 0)
local MTS = Instance.new("UIStroke", MenuToggle)
MTS.Thickness = 2
MTS.Color = Color3.fromRGB(0, 170, 255)

CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

MenuToggle.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- ==================== تابەکان (Tabs) ====================
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(0.92, 0, 0, 28)
TabBar.Position = UDim2.new(0.04, 0, 0, 40)
TabBar.BackgroundColor3 = Color3.fromRGB(24, 27, 36)
TabBar.Parent = Main
Instance.new("UICorner", TabBar).CornerRadius = UDim.new(0, 7)

local TabSniperBtn = Instance.new("TextButton")
TabSniperBtn.Size = UDim2.new(0.5, -2, 1, -4)
TabSniperBtn.Position = UDim2.new(0, 2, 0, 2)
TabSniperBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 230)
TabSniperBtn.Text = "🎯 Code Sniper"
TabSniperBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TabSniperBtn.Font = Enum.Font.GothamBold
TabSniperBtn.TextSize = 12
TabSniperBtn.Parent = TabBar
Instance.new("UICorner", TabSniperBtn).CornerRadius = UDim.new(0, 6)

local TabPvPBtn = Instance.new("TextButton")
TabPvPBtn.Size = UDim2.new(0.5, -2, 1, -4)
TabPvPBtn.Position = UDim2.new(0.5, 0, 0, 2)
TabPvPBtn.BackgroundColor3 = Color3.fromRGB(24, 27, 36)
TabPvPBtn.Text = "🏏 Auto Bat & PvP"
TabPvPBtn.TextColor3 = Color3.fromRGB(180, 185, 200)
TabPvPBtn.Font = Enum.Font.GothamBold
TabPvPBtn.TextSize = 12
TabPvPBtn.Parent = TabBar
Instance.new("UICorner", TabPvPBtn).CornerRadius = UDim.new(0, 6)

local SniperPage = Instance.new("Frame")
SniperPage.Size = UDim2.new(1, 0, 1, -74)
SniperPage.Position = UDim2.new(0, 0, 0, 74)
SniperPage.BackgroundTransparency = 1
SniperPage.Visible = true
SniperPage.Parent = Main

local PvPPage = Instance.new("Frame")
PvPPage.Size = UDim2.new(1, 0, 1, -74)
PvPPage.Position = UDim2.new(0, 0, 0, 74)
PvPPage.BackgroundTransparency = 1
PvPPage.Visible = false
PvPPage.Parent = Main

TabSniperBtn.MouseButton1Click:Connect(function()
    SniperPage.Visible = true
    PvPPage.Visible = false
    TabSniperBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 230)
    TabSniperBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TabPvPBtn.BackgroundColor3 = Color3.fromRGB(24, 27, 36)
    TabPvPBtn.TextColor3 = Color3.fromRGB(180, 185, 200)
end)

TabPvPBtn.MouseButton1Click:Connect(function()
    SniperPage.Visible = false
    PvPPage.Visible = true
    TabPvPBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 230)
    TabPvPBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TabSniperBtn.BackgroundColor3 = Color3.fromRGB(24, 27, 36)
    TabSniperBtn.TextColor3 = Color3.fromRGB(180, 185, 200)
end)

-- ==================== بەشی ١: پەڕەی CODE SNIPER ====================
local MonLbl = Instance.new("TextLabel")
MonLbl.Size = UDim2.new(0.5, 0, 0, 24)
MonLbl.Position = UDim2.new(0.05, 0, 0, 4)
MonLbl.BackgroundTransparency = 1
MonLbl.Text = "Monitoring Active:"
MonLbl.TextColor3 = Color3.fromRGB(215, 215, 225)
MonLbl.TextXAlignment = Enum.TextXAlignment.Left
MonLbl.Font = Enum.Font.GothamSemibold
MonLbl.TextSize = 12
MonLbl.Parent = SniperPage

local StartBtn = Instance.new("TextButton")
StartBtn.Size = UDim2.new(0, 50, 0, 22)
StartBtn.Position = UDim2.new(0.95, -106, 0, 5)
StartBtn.BackgroundColor3 = Color3.fromRGB(25, 190, 95)
StartBtn.Text = "Start"
StartBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
StartBtn.Font = Enum.Font.GothamBold
StartBtn.TextSize = 11
StartBtn.Parent = SniperPage
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 5)

local StopBtn = Instance.new("TextButton")
StopBtn.Size = UDim2.new(0, 50, 0, 22)
StopBtn.Position = UDim2.new(0.95, -52, 0, 5)
StopBtn.BackgroundColor3 = Color3.fromRGB(60, 40, 45)
StopBtn.Text = "Stop"
StopBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
StopBtn.Font = Enum.Font.GothamBold
StopBtn.TextSize = 11
StopBtn.Parent = SniperPage
Instance.new("UICorner", StopBtn).CornerRadius = UDim.new(0, 5)

StartBtn.MouseButton1Click:Connect(function()
    Config.SniperActive = true
    CapturedParts = {}
    StartBtn.BackgroundColor3 = Color3.fromRGB(25, 190, 95)
    StopBtn.BackgroundColor3 = Color3.fromRGB(60, 40, 45)
end)

StopBtn.MouseButton1Click:Connect(function()
    Config.SniperActive = false
    StartBtn.BackgroundColor3 = Color3.fromRGB(40, 60, 45)
    StopBtn.BackgroundColor3 = Color3.fromRGB(210, 45, 55)
end)

local FmtLbl = Instance.new("TextLabel")
FmtLbl.Size = UDim2.new(0.9, 0, 0, 18)
FmtLbl.Position = UDim2.new(0.05, 0, 0, 34)
FmtLbl.BackgroundTransparency = 1
FmtLbl.Text = "Text Formatting:"
FmtLbl.TextColor3 = Color3.fromRGB(180, 185, 195)
FmtLbl.TextXAlignment = Enum.TextXAlignment.Left
FmtLbl.Font = Enum.Font.GothamSemibold
FmtLbl.TextSize = 11
FmtLbl.Parent = SniperPage

local FmtBtns = {}
for i, id in ipairs({"Normal", "UPPER", "lower"}) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.28, 0, 0, 24)
    b.Position = UDim2.new(0.05 + (i - 1) * 0.31, 0, 0, 54)
    b.BackgroundColor3 = (Config.Format == id) and Color3.fromRGB(0, 150, 230) or Color3.fromRGB(35, 38, 48)
    b.Text = id
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.Parent = SniperPage
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    FmtBtns[id] = b

    b.MouseButton1Click:Connect(function()
        Config.Format = id
        for k, btn in pairs(FmtBtns) do
            btn.BackgroundColor3 = (k == id) and Color3.fromRGB(0, 150, 230) or Color3.fromRGB(35, 38, 48)
        end
    end)
end

local function MakeSniperToggle(yPos, text, key)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.65, 0, 0, 24)
    lbl.Position = UDim2.new(0.05, 0, 0, yPos)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 230)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 12
    lbl.Parent = SniperPage

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 54, 0, 22)
    btn.Position = UDim2.new(0.95, -54, 0, yPos + 1)
    btn.BackgroundColor3 = Config[key] and Color3.fromRGB(25, 190, 95) or Color3.fromRGB(200, 45, 55)
    btn.Text = Config[key] and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.Parent = SniperPage
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    btn.MouseButton1Click:Connect(function()
        Config[key] = not Config[key]
        btn.Text = Config[key] and "ON" or "OFF"
        btn.BackgroundColor3 = Config[key] and Color3.fromRGB(25, 190, 95) or Color3.fromRGB(200, 45, 55)
    end)
end

MakeSniperToggle(88, "Auto Write:", "AutoWrite")
MakeSniperToggle(118, "Auto Submit:", "AutoSubmit")

local SubLbl = Instance.new("TextLabel")
SubLbl.Size = UDim2.new(0.65, 0, 0, 24)
SubLbl.Position = UDim2.new(0.05, 0, 0, 148)
SubLbl.BackgroundTransparency = 1
SubLbl.Text = "Submit after # (وشە):"
SubLbl.TextColor3 = Color3.fromRGB(220, 220, 230)
SubLbl.TextXAlignment = Enum.TextXAlignment.Left
SubLbl.Font = Enum.Font.GothamSemibold
SubLbl.TextSize = 12
SubLbl.Parent = SniperPage

local NumBox = Instance.new("TextBox")
NumBox.Size = UDim2.new(0, 54, 0, 22)
NumBox.Position = UDim2.new(0.95, -54, 0, 149)
NumBox.BackgroundColor3 = Color3.fromRGB(32, 35, 45)
NumBox.Text = tostring(Config.SubmitAfter)
NumBox.TextColor3 = Color3.fromRGB(255, 255, 255)
NumBox.Font = Enum.Font.GothamBold
NumBox.TextSize = 12
NumBox.Parent = SniperPage
Instance.new("UICorner", NumBox).CornerRadius = UDim.new(0, 5)

NumBox.FocusLost:Connect(function()
    local n = tonumber(NumBox.Text)
    if n and n >= 1 then
        Config.SubmitAfter = math.floor(n)
        CapturedParts = {}
    else
        NumBox.Text = tostring(Config.SubmitAfter)
    end
end)

local ClearBtn = Instance.new("TextButton")
ClearBtn.Size = UDim2.new(0.9, 0, 0, 25)
ClearBtn.Position = UDim2.new(0.05, 0, 0, 180)
ClearBtn.BackgroundColor3 = Color3.fromRGB(35, 38, 48)
ClearBtn.Text = "🔄 Reset / پاککردنەوەی کۆدی پێشوو"
ClearBtn.TextColor3 = Color3.fromRGB(230, 230, 240)
ClearBtn.Font = Enum.Font.GothamSemibold
ClearBtn.TextSize = 11
ClearBtn.Parent = SniperPage
Instance.new("UICorner", ClearBtn).CornerRadius = UDim.new(0, 5)

local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(0.9, 0, 0, 26)
StatusLbl.Position = UDim2.new(0.05, 0, 0, 212)
StatusLbl.BackgroundColor3 = Color3.fromRGB(24, 26, 35)
StatusLbl.Text = "Status: چاوەڕێی JumpScare..."
StatusLbl.TextColor3 = Color3.fromRGB(130, 210, 255)
StatusLbl.Font = Enum.Font.Gotham
StatusLbl.TextSize = 11
StatusLbl.Parent = SniperPage
Instance.new("UICorner", StatusLbl).CornerRadius = UDim.new(0, 5)

ClearBtn.MouseButton1Click:Connect(function()
    CapturedParts = {}
    LastSentCode = ""
    StatusLbl.Text = "Status: پاککرایەوە، ئامادەیە!"
end)

-- ==================== بەشی ٢: پەڕەی AUTO BAT & PVP ====================
local TargetLbl = Instance.new("TextLabel")
TargetLbl.Size = UDim2.new(0.9, 0, 0, 22)
TargetLbl.Position = UDim2.new(0.05, 0, 0, 2)
TargetLbl.BackgroundColor3 = Color3.fromRGB(22, 25, 34)
TargetLbl.Text = "🎯 نزیکترین ئامانج: گەڕان..."
TargetLbl.TextColor3 = Color3.fromRGB(100, 210, 255)
TargetLbl.Font = Enum.Font.GothamSemibold
TargetLbl.TextSize = 11
TargetLbl.Parent = PvPPage
Instance.new("UICorner", TargetLbl).CornerRadius = UDim.new(0, 6)

local ToggleVisuals = {}

local function AddPvPToggle(yPos, name, desc, stateKey, onChange)
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(0.9, 0, 0, 50)
    Card.Position = UDim2.new(0.05, 0, 0, yPos)
    Card.BackgroundColor3 = Color3.fromRGB(24, 27, 36)
    Card.Parent = PvPPage
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(0.72, 0, 0, 20)
    Lbl.Position = UDim2.new(0, 10, 0, 4)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = name
    Lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Font = Enum.Font.GothamBold
    Lbl.TextSize = 12
    Lbl.Parent = Card

    local Sub = Instance.new("TextLabel")
    Sub.Size = UDim2.new(0.72, 0, 0, 18)
    Sub.Position = UDim2.new(0, 10, 0, 25)
    Sub.BackgroundTransparency = 1
    Sub.Text = desc
    Sub.TextColor3 = Color3.fromRGB(160, 165, 180)
    Sub.TextXAlignment = Enum.TextXAlignment.Left
    Sub.Font = Enum.Font.Gotham
    Sub.TextSize = 10
    Sub.Parent = Card

    local SwitchBg = Instance.new("TextButton")
    SwitchBg.Size = UDim2.new(0, 44, 0, 22)
    SwitchBg.Position = UDim2.new(1, -54, 0.5, -11)
    SwitchBg.BackgroundColor3 = Config[stateKey] and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(50, 55, 70)
    SwitchBg.Text = ""
    SwitchBg.Parent = Card
    Instance.new("UICorner", SwitchBg).CornerRadius = UDim.new(1, 0)

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 16, 0, 16)
    Knob.Position = Config[stateKey] and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.Parent = SwitchBg
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

    local function Update()
        if Config[stateKey] then
            SwitchBg.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
            Knob.Position = UDim2.new(1, -19, 0.5, -8)
        else
            SwitchBg.BackgroundColor3 = Color3.fromRGB(50, 55, 70)
            Knob.Position = UDim2.new(0, 3, 0.5, -8)
        end
        if onChange then onChange(Config[stateKey]) end
    end

    ToggleVisuals[stateKey] = Update

    SwitchBg.MouseButton1Click:Connect(function()
        Config[stateKey] = not Config[stateKey]
        Update()
    end)
end

-- دوگمە خێراکانی سەر شاشە (Floating Buttons)
local function MakeFloatBtn(pos, labelText)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 130, 0, 38)
    Btn.Position = pos
    Btn.BackgroundColor3 = Color3.fromRGB(20, 45, 110)
    Btn.Text = labelText
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 12
    Btn.Active = true
    Btn.Draggable = true
    Btn.Parent = ScreenGui
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)
    local S = Instance.new("UIStroke", Btn)
    S.Color = Color3.fromRGB(0, 170, 255)
    S.Thickness = 2
    return Btn
end

local FloatBatBtn = MakeFloatBtn(UDim2.new(0.80, 0, 0.14, 0), "🏏 AUTO BAT: OFF")
local FloatLockBtn = MakeFloatBtn(UDim2.new(0.80, 0, 0.23, 0), "⚓ LOCK: OFF")

local function SetAutoBat(val)
    FloatBatBtn.Text = "🏏 AUTO BAT: " .. (val and "ON" or "OFF")
    FloatBatBtn.BackgroundColor3 = val and Color3.fromRGB(0, 160, 110) or Color3.fromRGB(20, 45, 110)
end

local function SetAnchor(val)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.Anchored = val
        if val then SavedCFrame = hrp.CFrame end
    end
    FloatLockBtn.Text = "⚓ LOCK: " .. (val and "ON" or "OFF")
    FloatLockBtn.BackgroundColor3 = val and Color3.fromRGB(0, 150, 220) or Color3.fromRGB(20, 45, 110)
end

FloatBatBtn.MouseButton1Click:Connect(function()
    Config.AutoBat = not Config.AutoBat
    SetAutoBat(Config.AutoBat)
    if ToggleVisuals["AutoBat"] then ToggleVisuals["AutoBat"]() end
end)

FloatLockBtn.MouseButton1Click:Connect(function()
    Config.AnchorLock = not Config.AnchorLock
    SetAnchor(Config.AnchorLock)
    if ToggleVisuals["AnchorLock"] then ToggleVisuals["AnchorLock"]() end
end)

AddPvPToggle(30, "🏏 Auto Bat Fast", "دارەکە دەگرێت و بە خێرایی لێدەدات", "AutoBat", SetAutoBat)
AddPvPToggle(86, "🎯 Auto Face Target", "خۆکارانە ڕووت دەکاتە نزیکترین یاریزان", "AimTarget")
AddPvPToggle(142, "🛡️ Anti-Ragdoll & Knockback", "ڕێگری لە کەوتن و فڕین لە کاتی لێدان", "AntiKnockback")
AddPvPToggle(198, "⚓ Anchor Lock (قوفڵی زەوی)", "١٠٠٪ لە زەوی قوفڵت دەکات", "AnchorLock", SetAnchor)

-- ==================== کاریگەری RGB ====================
task.spawn(function()
    local hue = 0
    while task.wait(0.03) do
        hue = (hue + 0.01) % 1
        local rgb = Color3.fromHSV(hue, 0.85, 1)
        Title.TextColor3 = rgb
        MainStroke.Color = rgb
        MenuToggle.TextColor3 = rgb
        MTS.Color = rgb
    end
end)

-- ==================== لۆژیکی CODE SNIPER ====================
local IgnoreList = {
    "codes", "submit", "code here...", "redeem codes from", "jumpscare",
    "admin abuse", "rolling...", "auto", "shop", "rebirth", "duel",
    "index", "inventory", "dice", "trade", "event", "luck shop",
    "live pulls", "taco merchant", "color dice machine", "friend boost"
}

local function IsIgnored(txt)
    local low = txt:lower()
    for _, word in ipairs(IgnoreList) do
        if low:find(word, 1, true) then return true end
    end
    if txt:find("%$") or txt:find("/s") or txt:find(":") then return true end
    return false
end

local function ApplyFormat(str)
    str = str:gsub("%s+", "")
    if Config.Format == "UPPER" then return string.upper(str) end
    if Config.Format == "lower" then return string.lower(str) end
    return str
end

local function FindGameCodeBox()
    local foundBox, foundSubmit = nil, nil
    for _, obj in pairs(PlayerGui:GetDescendants()) do
        if obj:IsA("TextBox") and not obj:IsDescendantOf(ScreenGui) then
            local ph = obj.PlaceholderText:lower()
            if ph:find("code here") or ph:find("code") then
                foundBox = obj
                if obj.Parent then
                    for _, b in pairs(obj.Parent:GetDescendants()) do
                        if b:IsA("TextButton") and b.Text:lower():find("submit") then
                            foundSubmit = b
                            break
                        end
                    end
                end
                break
            end
        end
    end
    return foundBox, foundSubmit
end

local function FireSubmit(btn, finalCode)
    if btn then
        pcall(function()
            if getconnections then
                for _, c in pairs(getconnections(btn.MouseButton1Click)) do c:Fire() end
                for _, c in pairs(getconnections(btn.Activated)) do c:Fire() end
            end
        end)
        pcall(function()
            local pos = btn.AbsolutePosition + (btn.AbsoluteSize / 2)
            VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y + 36, 0, true, game, 1)
            task.wait(0.02)
            VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y + 36, 0, false, game, 1)
        end)
    end
    for _, rem in pairs(ReplicatedStorage:GetDescendants()) do
        if rem.Name:lower():find("code") or rem.Name:lower():find("redeem") then
            if rem:IsA("RemoteEvent") then
                pcall(function() rem:FireServer(finalCode) end)
            elseif rem:IsA("RemoteFunction") then
                pcall(function() rem:InvokeServer(finalCode) end)
            end
        end
    end
end

local function HandleDetectedText(rawText)
    if not Config.SniperActive or not rawText then return end
    local clean = rawText:gsub("<[^>]+>", ""):gsub("^%s*(.-)%s*$", "%1")
    if clean == "" or #clean < 2 or #clean > 30 or IsIgnored(clean) then return end

    if CapturedParts[#CapturedParts] ~= clean then
        table.insert(CapturedParts, clean)
    end

    local combined = ApplyFormat(table.concat(CapturedParts, ""))
    if combined == LastSentCode then return end

    StatusLbl.Text = "دۆزرایەوە: " .. combined
    local box, subBtn = FindGameCodeBox()

    if box and Config.AutoWrite then
        box.Text = combined
    end

    if #CapturedParts >= Config.SubmitAfter then
        LastSentCode = combined
        if Config.AutoSubmit then
            task.wait(0.04)
            FireSubmit(subBtn, combined)
            StatusLbl.Text = "✅ نێردرا: " .. combined
        end
        CapturedParts = {}
    end
end

local function WatchTextLabel(lbl)
    if lbl:IsA("TextLabel") and not lbl:IsDescendantOf(ScreenGui) then
        if lbl.Visible and lbl.Text ~= "" and lbl.TextSize >= 24 then
            HandleDetectedText(lbl.Text)
        end
        lbl:GetPropertyChangedSignal("Text"):Connect(function()
            if lbl.Visible and lbl.TextSize >= 20 then
                HandleDetectedText(lbl.Text)
            end
        end)
    end
end

for _, obj in pairs(PlayerGui:GetDescendants()) do WatchTextLabel(obj) end
PlayerGui.DescendantAdded:Connect(function(obj) task.wait() WatchTextLabel(obj) end)

-- ==================== لۆژیکی AUTO BAT & PVP ====================
local function GetNearestPlayer()
    local nearest, shortest = nil, math.huge
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil, 0 end

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local d = (hrp.Position - p.Character.HumanoidRootPart.Position).Magnitude
                if d < shortest then
                    shortest = d
                    nearest = p
                end
            end
        end
    end
    return nearest, math.floor(shortest)
end

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end

    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    local target, dist = GetNearestPlayer()

    if target then
        TargetLbl.Text = "🎯 نزیکترین ئامانج: " .. target.Name .. " (" .. dist .. "m)"
    else
        TargetLbl.Text = "🎯 نزیکترین ئامانج: هیچ کەس نییە"
    end

    if Config.AnchorLock and hrp then
        hrp.Anchored = true
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if SavedCFrame then hrp.CFrame = SavedCFrame end
    end

    if Config.AntiKnockback and hum and hrp then
        hum.PlatformStand = false
        hum.Sit = false
        local st = hum:GetState()
        if st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Physics then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        for _, obj in pairs(char:GetDescendants()) do
            if obj:IsA("BallSocketConstraint") or obj:IsA("NoCollisionConstraint") or obj:IsA("BodyVelocity") or obj:IsA("LinearVelocity") or obj:IsA("VectorForce") or obj:IsA("BodyForce") then
                obj:Destroy()
            elseif obj:IsA("Motor6D") and not obj.Enabled then
                obj.Enabled = true
            end
        end
        if hrp.AssemblyLinearVelocity.Magnitude > 30 then
            hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y < 0 and hrp.AssemblyLinearVelocity.Y or 0, 0)
        end
    end

    if Config.AutoBat and hum and hrp then
        local tool = char:FindFirstChildOfClass("Tool")
        if not tool then
            for _, item in pairs(LocalPlayer.Backpack:GetChildren()) do
                if item:IsA("Tool") and (item.Name:lower():find("bat") or item.Name:lower():find("slap") or item.Name:lower():find("stick") or item.Name:lower():find("sword")) then
                    hum:EquipTool(item)
                    tool = item
                    break
                end
            end
            if not tool then
                local firstTool = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
                if firstTool then
                    hum:EquipTool(firstTool)
                    tool = firstTool
                end
            end
        end

        if Config.AimTarget and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") and dist <= 22 then
            local tPos = target.Character.HumanoidRootPart.Position
            hrp.CFrame = CFrame.new(hrp.Position, Vector3.new(tPos.X, hrp.Position.Y, tPos.Z))
        end

        if tool and (tick() - LastSwing >= 0.08) then
            LastSwing = tick()
            tool:Activate()
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:Button1Down(Vector2.new(500, 500), workspace.CurrentCamera.CFrame)
                VirtualUser:Button1Up(Vector2.new(500, 500), workspace.CurrentCamera.CFrame)
            end)
            for _, v in pairs(tool:GetDescendants()) do
                if v:IsA("RemoteEvent") then
                    pcall(function() v:FireServer() end)
                end
            end
        end
    end
end)