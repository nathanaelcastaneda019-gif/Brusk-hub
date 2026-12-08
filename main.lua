-- سڕینەوەی GUIی کۆن ئەگەر هەبێت
local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("BruskDuelHub") then
    CoreGui.BruskDuelHub:Destroy()
end

-- خزمەتگوزارییەکان
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- دۆخی تایبەتمەندییەکان (Toggles)
local State = {
    TPSpam = false,
    SpinFast = false,
    AutoBat = false,
    AntiFling = false,
    Aimbot = false,
    ESP = false,
    ESPLine = false
}

-- دروستکردنی ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BruskDuelHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- ==================== چوارچێوەی سەرەکی ====================
local Main = Instance.new("Frame")
Main.Name = "MainFrame"
Main.Size = UDim2.new(0, 310, 0, 390)
Main.Position = UDim2.new(0.28, 0, 0.15, 0)
Main.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Thickness = 2
MainStroke.Color = Color3.fromRGB(0, 170, 255)
MainStroke.Parent = Main

-- سەردێڕ
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 42)
Header.BackgroundColor3 = Color3.fromRGB(22, 25, 34)
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "⚡ Brusk Hub | Duel & PvP"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.Parent = Header

-- نیشاندەری ئامانجی نزیک (Target & Studs)
local TargetBox = Instance.new("Frame")
TargetBox.Size = UDim2.new(0.92, 0, 0, 32)
TargetBox.Position = UDim2.new(0.04, 0, 0.13, 0)
TargetBox.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
TargetBox.Parent = Main

local TargetCorner = Instance.new("UICorner")
TargetCorner.CornerRadius = UDim.new(0, 8)
TargetCorner.Parent = TargetBox

local TargetStroke = Instance.new("UIStroke")
TargetStroke.Color = Color3.fromRGB(45, 55, 75)
TargetStroke.Thickness = 1
TargetStroke.Parent = TargetBox

local TargetLabel = Instance.new("TextLabel")
TargetLabel.Size = UDim2.new(1, -16, 1, 0)
TargetLabel.Position = UDim2.new(0, 10, 0, 0)
TargetLabel.BackgroundTransparency = 1
TargetLabel.Text = "🎯 ئامانج: گەڕان..."
TargetLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
TargetLabel.TextXAlignment = Enum.TextXAlignment.Left
TargetLabel.Font = Enum.Font.GothamSemibold
TargetLabel.TextSize = 13
TargetLabel.Parent = TargetBox

-- لیستی دوگمەکان (ScrollingFrame)
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(0.92, 0, 0.74, 0)
Scroll.Position = UDim2.new(0.04, 0, 0.23, 0)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 3
Scroll.CanvasSize = UDim2.new(0, 0, 0, 440)
Scroll.Parent = Main

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 7)
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Parent = Scroll

-- فەنکشنی دروستکردنی Toggle Switch هاوشێوەی ڤیدیۆکە
local ToggleVisuals = {}

local function AddToggle(name, desc, stateKey, onChange)
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(1, -4, 0, 50)
    Card.BackgroundColor3 = Color3.fromRGB(23, 26, 35)
    Card.Parent = Scroll

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Card

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(0.7, 0, 0, 22)
    Lbl.Position = UDim2.new(0, 10, 0, 5)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = name
    Lbl.TextColor3 = Color3.fromRGB(240, 240, 240)
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Font = Enum.Font.GothamBold
    Lbl.TextSize = 13
    Lbl.Parent = Card

    local Sub = Instance.new("TextLabel")
    Sub.Size = UDim2.new(0.72, 0, 0, 18)
    Sub.Position = UDim2.new(0, 10, 0, 26)
    Sub.BackgroundTransparency = 1
    Sub.Text = desc
    Sub.TextColor3 = Color3.fromRGB(150, 155, 170)
    Sub.TextXAlignment = Enum.TextXAlignment.Left
    Sub.Font = Enum.Font.Gotham
    Sub.TextSize = 11
    Sub.Parent = Card

    local SwitchBg = Instance.new("TextButton")
    SwitchBg.Size = UDim2.new(0, 44, 0, 22)
    SwitchBg.Position = UDim2.new(1, -54, 0.5, -11)
    SwitchBg.BackgroundColor3 = Color3.fromRGB(50, 55, 70)
    SwitchBg.Text = ""
    SwitchBg.Parent = Card

    local SwCorner = Instance.new("UICorner")
    SwCorner.CornerRadius = UDim.new(1, 0)
    SwCorner.Parent = SwitchBg

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 16, 0, 16)
    Knob.Position = UDim2.new(0, 3, 0.5, -8)
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.Parent = SwitchBg

    local KnobCorner = Instance.new("UICorner")
    KnobCorner.CornerRadius = UDim.new(1, 0)
    KnobCorner.Parent = Knob

    local function UpdateVisual()
        if State[stateKey] then
            SwitchBg.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
            Knob.Position = UDim2.new(1, -19, 0.5, -8)
        else
            SwitchBg.BackgroundColor3 = Color3.fromRGB(50, 55, 70)
            Knob.Position = UDim2.new(0, 3, 0.5, -8)
        end
        if onChange then onChange(State[stateKey]) end
    end

    ToggleVisuals[stateKey] = UpdateVisual

    SwitchBg.MouseButton1Click:Connect(function()
        State[stateKey] = not State[stateKey]
        UpdateVisual()
    end)
end

-- ==================== دوگمە خێراکانی سەر شاشە (Floating Buttons) ====================
local function CreateFloatingBtn(text, pos, stateKey)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 125, 0, 38)
    Btn.Position = pos
    Btn.BackgroundColor3 = Color3.fromRGB(20, 45, 110)
    Btn.Text = text .. ": OFF"
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 13
    Btn.Active = true
    Btn.Draggable = true
    Btn.Parent = ScreenGui

    local C = Instance.new("UICorner")
    C.CornerRadius = UDim.new(0, 8)
    C.Parent = Btn

    local S = Instance.new("UIStroke")
    S.Color = Color3.fromRGB(0, 170, 255)
    S.Thickness = 2
    S.Parent = Btn

    Btn.MouseButton1Click:Connect(function()
        State[stateKey] = not State[stateKey]
        Btn.Text = text .. (State[stateKey] and ": ON" or ": OFF")
        Btn.BackgroundColor3 = State[stateKey] and Color3.fromRGB(0, 140, 220) or Color3.fromRGB(20, 45, 110)
        if ToggleVisuals[stateKey] then
            ToggleVisuals[stateKey]()
        end
    end)
    return Btn
end

local FloatBatBtn = CreateFloatingBtn("AUTO BAT", UDim2.new(0.82, 0, 0.12, 0), "AutoBat")
local FloatTPBtn = CreateFloatingBtn("TP SPAM", UDim2.new(0.82, 0, 0.21, 0), "TPSpam")

-- دوگمەی بچووکی کردنەوە و داخستنی مینۆ (B)
local MenuToggle = Instance.new("TextButton")
MenuToggle.Size = UDim2.new(0, 45, 0, 45)
MenuToggle.Position = UDim2.new(0.02, 0, 0.25, 0)
MenuToggle.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
MenuToggle.Text = "B"
MenuToggle.TextColor3 = Color3.fromRGB(0, 170, 255)
MenuToggle.Font = Enum.Font.GothamBold
MenuToggle.TextSize = 20
MenuToggle.Active = true
MenuToggle.Draggable = true
MenuToggle.Parent = ScreenGui

local MTC = Instance.new("UICorner")
MTC.CornerRadius = UDim.new(1, 0)
MTC.Parent = MenuToggle

local MTS = Instance.new("UIStroke")
MTS.Thickness = 2
MTS.Color = Color3.fromRGB(0, 170, 255)
MTS.Parent = MenuToggle

MenuToggle.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- ==================== زیادکردنی هەموو تایبەتمەندییەکان ====================
AddToggle("Auto TP Spam Player", "گواستنەوەی خێرا بە دەوری یاریزانەکە", "TPSpam", function(v)
    FloatTPBtn.Text = "TP SPAM" .. (v and ": ON" or ": OFF")
    FloatTPBtn.BackgroundColor3 = v and Color3.fromRGB(0, 140, 220) or Color3.fromRGB(20, 45, 110)
end)

AddToggle("Auto Spin Player Fast", "خولانەوەی زۆر خێرا بە دەوری خۆتدا", "SpinFast")

AddToggle("Auto Bat Fast", "لێدانی بەردەوام و خێرا بە دارەکە (Bat)", "AutoBat", function(v)
    FloatBatBtn.Text = "AUTO BAT" .. (v and ": ON" or ": OFF")
    FloatBatBtn.BackgroundColor3 = v and Color3.fromRGB(0, 140, 220) or Color3.fromRGB(20, 45, 110)
end)

AddToggle("Anti Fling", "ڕێگریکردن لە فڕێدانت بۆ دەرەوە", "AntiFling")
AddToggle("Aimbot (Camera Lock)", "قوفڵکردنی کامێرا لەسەر نزیکترین یاریزان", "Aimbot")
AddToggle("ESP Player", "دیاریکردنی یاریزانەکان بە ڕەنگی نیۆن", "ESP")
AddToggle("ESP Line (هێڵ)", "کێشانی هێڵ بۆ سەر ئامانجە نزیکەکە", "ESPLine")

-- ==================== لۆژیکی کارکردنی هەموو بەشەکان ====================
local function GetNearestPlayer()
    local nearest = nil
    local shortestDist = math.huge
    local myChar = LocalPlayer.Character
    local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then return nil, 0 end

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local dist = (myHRP.Position - p.Character.HumanoidRootPart.Position).Magnitude
                if dist < shortestDist then
                    shortestDist = dist
                    nearest = p
                end
            end
        end
    end
    return nearest, math.floor(shortestDist)
end

-- دروستکردنی هێڵی ESP (Beam)
local BeamFolder = Instance.new("Folder", workspace)
BeamFolder.Name = "BruskESPBeams"
local Att0 = Instance.new("Attachment")
local Att1 = Instance.new("Attachment")
local LineBeam = Instance.new("Beam")
LineBeam.Attachment0 = Att0
LineBeam.Attachment1 = Att1
LineBeam.Width0 = 0.15
LineBeam.Width1 = 0.15
LineBeam.Color = ColorSequence.new(Color3.fromRGB(0, 200, 255))
LineBeam.FaceCamera = true
LineBeam.Enabled = false
LineBeam.Parent = BeamFolder

-- Loopی سەرەکی
local angle = 0
RunService.Heartbeat:Connect(function(dt)
    local target, dist = GetNearestPlayer()
    if target then
        TargetLabel.Text = "🎯 ئامانج: " .. target.Name .. " (" .. dist .. " studs)"
    else
        TargetLabel.Text = "🎯 ئامانج: هیچ یاریزانێک نییە"
    end

    local myChar = LocalPlayer.Character
    local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")

    -- ١. Auto TP Spam Player (خولانەوە و تەلەپۆرت بە دەوری ئامانج)
    if State.TPSpam and myHRP and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        local tHRP = target.Character.HumanoidRootPart
        angle = angle + (dt * 25)
        local offset = Vector3.new(math.cos(angle) * 4.5, 1.5, math.sin(angle) * 4.5)
        myHRP.CFrame = CFrame.new(tHRP.Position + offset, tHRP.Position)
        myHRP.Velocity = Vector3.new(0, 0, 0)
    end

    -- ٢. Auto Spin Fast
    if State.SpinFast and myHRP and not State.TPSpam then
        myHRP.CFrame = myHRP.CFrame * CFrame.Angles(0, math.rad(55), 0)
    end

    -- ٣. Auto Bat Fast (بەکارهێنان و لێدانی خێرا)
    if State.AutoBat and myChar then
        local tool = myChar:FindFirstChildOfClass("Tool")
        if not tool then
            local bpTool = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
            if bpTool then
                myChar:FindFirstChildOfClass("Humanoid"):EquipTool(bpTool)
                tool = bpTool
            end
        end
        if tool then
            tool:Activate()
        end
    end

    -- ٤. Anti Fling
    if State.AntiFling and myChar then
        for _, part in pairs(myChar:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end

    -- ٥. Aimbot
    if State.Aimbot and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.HumanoidRootPart.Position)
    end

    -- ٦. ESP Player
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local hl = p.Character:FindFirstChild("BruskHighlight")
            if State.ESP then
                if not hl then
                    hl = Instance.new("Highlight")
                    hl.Name = "BruskHighlight"
                    hl.FillColor = Color3.fromRGB(0, 170, 255)
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.FillTransparency = 0.5
                    hl.Parent = p.Character
                end
            elseif hl then
                hl:Destroy()
            end
        end
    end

    -- ٧. ESP Line
    if State.ESPLine and myHRP and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        Att0.Parent = myHRP
        Att1.Parent = target.Character.HumanoidRootPart
        LineBeam.Enabled = true
    else
        LineBeam.Enabled = false
    end
end)