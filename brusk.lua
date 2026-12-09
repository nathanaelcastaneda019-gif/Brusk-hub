-- سڕینەوەی کۆن ئەگەر هەبێت
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = workspace.CurrentCamera

if PlayerGui:FindFirstChild("BruskProHub") then
    PlayerGui.BruskProHub:Destroy()
end

-- ڕێکخستنەکان و دۆخی تایبەتمەندییەکان
local State = {
    NormalSpeedEnabled = false,
    NormalSpeed = 60,
    CarrySpeedEnabled = false,
    CarrySpeed = 30,

    FlingTouch = false,
    TPDown = false,
    AutoBat = false,
    TPSpam = false,
    BatAimbot = false,
    SpinFast = false,

    Aimbot = false,
    AntiFling = true,
    ESP = false,
    ESPLine = false,
    ShowFloatHUD = true
}

-- فەنکشنی جووڵاندنی پەنجەرە بۆ مۆبایل (Delta Friendly Drag)
local function MakeDraggable(frame)
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- دروستکردنی ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BruskProHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999999
ScreenGui.Parent = PlayerGui

-- ==================== چوارچێوەی سەرەکی ====================
local Main = Instance.new("Frame")
Main.Name = "MainFrame"
Main.Size = UDim2.new(0, 320, 0, 315)
Main.Position = UDim2.new(0.12, 0, 0.16, 0)
Main.BackgroundColor3 = Color3.fromRGB(14, 15, 19)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui
MakeDraggable(Main)

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)
local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Thickness = 1.5
MainStroke.Color = Color3.fromRGB(45, 50, 65)

-- سەردێڕ
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.6, 0, 0, 36)
Title.Position = UDim2.new(0, 14, 0, 4)
Title.BackgroundTransparency = 1
Title.Text = "BRUSK HUB"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 15
Title.Parent = Main

-- دوگمەی بچووککردنەوە (-) و داخستن (X)
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 26, 0, 24)
MinBtn.Position = UDim2.new(1, -64, 0, 8)
MinBtn.BackgroundColor3 = Color3.fromRGB(28, 30, 38)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 14
MinBtn.Parent = Main
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 26, 0, 24)
CloseBtn.Position = UDim2.new(1, -34, 0, 8)
CloseBtn.BackgroundColor3 = Color3.fromRGB(28, 30, 38)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.Parent = Main
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

-- دوگمەی بازنەیی (B) بۆ کردنەوە
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 44, 0, 44)
OpenBtn.Position = UDim2.new(0.02, 0, 0.25, 0)
OpenBtn.BackgroundColor3 = Color3.fromRGB(14, 15, 19)
OpenBtn.Text = "B"
OpenBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenBtn.Font = Enum.Font.GothamBlack
OpenBtn.TextSize = 18
OpenBtn.Visible = false
OpenBtn.Parent = ScreenGui
MakeDraggable(OpenBtn)
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)
local OBS = Instance.new("UIStroke", OpenBtn)
OBS.Thickness = 2
OBS.Color = Color3.fromRGB(255, 255, 255)

local function ToggleMenu(show)
    Main.Visible = show
    OpenBtn.Visible = not show
end

MinBtn.MouseButton1Click:Connect(function() ToggleMenu(false) end)
CloseBtn.MouseButton1Click:Connect(function() ToggleMenu(false) end)
OpenBtn.MouseButton1Click:Connect(function() ToggleMenu(true) end)

-- ==================== تابەکان (MAIN, PVP, HUD) ====================
local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, -28, 0, 30)
TabContainer.Position = UDim2.new(0, 14, 0, 42)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = Main

local TabList = Instance.new("UIListLayout")
TabList.FillDirection = Enum.FillDirection.Horizontal
TabList.Padding = UDim.new(0, 8)
TabList.Parent = TabContainer

local Tabs = {}
local Pages = {}

local function CreateTab(name, isDefault)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 72, 1, 0)
    Btn.BackgroundColor3 = isDefault and Color3.fromRGB(245, 245, 245) or Color3.fromRGB(24, 26, 33)
    Btn.Text = name
    Btn.TextColor3 = isDefault and Color3.fromRGB(15, 15, 20) or Color3.fromRGB(170, 175, 190)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 11
    Btn.Parent = TabContainer
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.new(1, -28, 1, -108)
    Page.Position = UDim2.new(0, 14, 0, 100)
    Page.BackgroundTransparency = 1
    Page.ScrollBarThickness = 2
    Page.CanvasSize = UDim2.new(0, 0, 0, 360)
    Page.Visible = isDefault
    Page.Parent = Main

    local List = Instance.new("UIListLayout")
    List.Padding = UDim.new(0, 6)
    List.SortOrder = Enum.SortOrder.LayoutOrder
    List.Parent = Page

    Tabs[name] = Btn
    Pages[name] = Page

    Btn.MouseButton1Click:Connect(function()
        for k, tBtn in pairs(Tabs) do
            local active = (k == name)
            tBtn.BackgroundColor3 = active and Color3.fromRGB(245, 245, 245) or Color3.fromRGB(24, 26, 33)
            tBtn.TextColor3 = active and Color3.fromRGB(15, 15, 20) or Color3.fromRGB(170, 175, 190)
            Pages[k].Visible = active
        end
    end)

    return Page
end

local MainPage = CreateTab("MAIN", true)
local PvPPage = CreateTab("PVP", false)
local HudPage = CreateTab("HUD", false)

-- نیشاندەری ئامانج
local TargetLabel = Instance.new("TextLabel")
TargetLabel.Size = UDim2.new(1, -28, 0, 20)
TargetLabel.Position = UDim2.new(0, 14, 0, 76)
TargetLabel.BackgroundTransparency = 1
TargetLabel.Text = "Target: چاوەڕێی ئامانج..."
TargetLabel.TextColor3 = Color3.fromRGB(145, 150, 165)
TargetLabel.TextXAlignment = Enum.TextXAlignment.Left
TargetLabel.Font = Enum.Font.GothamSemibold
TargetLabel.TextSize = 11
TargetLabel.Parent = Main

-- ==================== ٦ دوگمە چوارگۆشەییەکەی لای دەستی ڕاست ====================
local RightHUD = Instance.new("Frame")
RightHUD.Name = "RightActionButtons"
RightHUD.Size = UDim2.new(0, 166, 0, 180)
RightHUD.Position = UDim2.new(1, -180, 0.14, 0)
RightHUD.BackgroundTransparency = 1
RightHUD.Parent = ScreenGui
MakeDraggable(RightHUD)

local ToggleUpdaters = {}
local RightBtnUpdaters = {}

local function CreateRightSquareBtn(col, row, labelText, stateKey, onInstantClick)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 78, 0, 52)
    Btn.Position = UDim2.new(0, col * 86, 0, row * 58)
    Btn.BackgroundColor3 = Color3.fromRGB(242, 243, 247)
    Btn.Text = labelText
    Btn.TextColor3 = Color3.fromRGB(16, 18, 22)
    Btn.Font = Enum.Font.GothamBlack
    Btn.TextSize = 11
    Btn.TextWrapped = true
    Btn.Parent = RightHUD
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)

    local Stroke = Instance.new("UIStroke", Btn)
    Stroke.Thickness = 1.5
    Stroke.Color = Color3.fromRGB(35, 38, 48)

    local function UpdateVisual()
        if State[stateKey] then
            Btn.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
            Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            Stroke.Color = Color3.fromRGB(255, 255, 255)
        else
            Btn.BackgroundColor3 = Color3.fromRGB(242, 243, 247)
            Btn.TextColor3 = Color3.fromRGB(16, 18, 22)
            Stroke.Color = Color3.fromRGB(35, 38, 48)
        end
    end

    RightBtnUpdaters[stateKey] = UpdateVisual

    Btn.MouseButton1Click:Connect(function()
        if onInstantClick then
            Btn.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
            Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            onInstantClick()
            task.delay(0.25, function()
                Btn.BackgroundColor3 = Color3.fromRGB(242, 243, 247)
                Btn.TextColor3 = Color3.fromRGB(16, 18, 22)
            end)
        else
            State[stateKey] = not State[stateKey]
            UpdateVisual()
            if ToggleUpdaters[stateKey] then
                ToggleUpdaters[stateKey]()
            end
        end
    end)

    return Btn
end

local function DoTPDown()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.CFrame = hrp.CFrame * CFrame.new(0, -18, 0)
        hrp.AssemblyLinearVelocity = Vector3.zero
    end
end

-- ڕیزی ١: FLING TOUCH | TP DOWN
CreateRightSquareBtn(0, 0, "FLING\nTOUCH", "FlingTouch")
CreateRightSquareBtn(1, 0, "TP\nDOWN", "TPDown", DoTPDown)

-- ڕیزی ٢: AUTO BAT | TP SPAM
CreateRightSquareBtn(0, 1, "AUTO\nBAT", "AutoBat")
CreateRightSquareBtn(1, 1, "TP\nSPAM", "TPSpam")

-- ڕیزی ٣: BAT AIMBOT | AUTO SPIN
CreateRightSquareBtn(0, 2, "BAT\nAIMBOT", "BatAimbot")
CreateRightSquareBtn(1, 2, "AUTO\nSPIN", "SpinFast")

-- ==================== دروستکەری ڕیزەکانی ناو مینۆ ====================
local function AddModernToggle(parentPage, titleText, stateKey, callback)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -4, 0, 40)
    Row.BackgroundColor3 = Color3.fromRGB(22, 24, 31)
    Row.Parent = parentPage
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 7)

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(0.7, 0, 1, 0)
    Lbl.Position = UDim2.new(0, 12, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = titleText
    Lbl.TextColor3 = Color3.fromRGB(235, 235, 240)
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Font = Enum.Font.GothamBold
    Lbl.TextSize = 11
    Lbl.Parent = Row

    local Pill = Instance.new("TextButton")
    Pill.Size = UDim2.new(0, 44, 0, 22)
    Pill.Position = UDim2.new(1, -56, 0.5, -11)
    Pill.BackgroundColor3 = State[stateKey] and Color3.fromRGB(245, 245, 245) or Color3.fromRGB(45, 48, 60)
    Pill.Text = ""
    Pill.Parent = Row
    Instance.new("UICorner", Pill).CornerRadius = UDim.new(1, 0)

    local Circle = Instance.new("Frame")
    Circle.Size = UDim2.new(0, 16, 0, 16)
    Circle.Position = State[stateKey] and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    Circle.BackgroundColor3 = State[stateKey] and Color3.fromRGB(15, 16, 20) or Color3.fromRGB(200, 205, 215)
    Circle.Parent = Pill
    Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)

    local function Refresh()
        if State[stateKey] then
            Pill.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
            Circle.Position = UDim2.new(1, -19, 0.5, -8)
            Circle.BackgroundColor3 = Color3.fromRGB(15, 16, 20)
        else
            Pill.BackgroundColor3 = Color3.fromRGB(45, 48, 60)
            Circle.Position = UDim2.new(0, 3, 0.5, -8)
            Circle.BackgroundColor3 = Color3.fromRGB(200, 205, 215)
        end
        if RightBtnUpdaters[stateKey] then
            RightBtnUpdaters[stateKey]()
        end
        if callback then callback(State[stateKey]) end
    end

    ToggleUpdaters[stateKey] = Refresh

    Pill.MouseButton1Click:Connect(function()
        State[stateKey] = not State[stateKey]
        Refresh()
    end)
end

local function AddNumberStepper(parentPage, titleText, valueKey, enableKey, stepAmount, minVal, maxVal)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -4, 0, 40)
    Row.BackgroundColor3 = Color3.fromRGB(22, 24, 31)
    Row.Parent = parentPage
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 7)

    local NameBtn = Instance.new("TextButton")
    NameBtn.Size = UDim2.new(0.55, 0, 1, 0)
    NameBtn.Position = UDim2.new(0, 12, 0, 0)
    NameBtn.BackgroundTransparency = 1
    NameBtn.Text = titleText .. " [OFF]"
    NameBtn.TextColor3 = Color3.fromRGB(180, 185, 200)
    NameBtn.TextXAlignment = Enum.TextXAlignment.Left
    NameBtn.Font = Enum.Font.GothamBold
    NameBtn.TextSize = 11
    NameBtn.Parent = Row

    local MinusBtn = Instance.new("TextButton")
    MinusBtn.Size = UDim2.new(0, 24, 0, 24)
    MinusBtn.Position = UDim2.new(1, -92, 0.5, -12)
    MinusBtn.BackgroundColor3 = Color3.fromRGB(32, 35, 45)
    MinusBtn.Text = "-"
    MinusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    MinusBtn.Font = Enum.Font.GothamBold
    MinusBtn.TextSize = 14
    MinusBtn.Parent = Row
    Instance.new("UICorner", MinusBtn).CornerRadius = UDim.new(0, 5)

    local ValLbl = Instance.new("TextLabel")
    ValLbl.Size = UDim2.new(0, 32, 0, 24)
    ValLbl.Position = UDim2.new(1, -66, 0.5, -12)
    ValLbl.BackgroundTransparency = 1
    ValLbl.Text = tostring(State[valueKey])
    ValLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    ValLbl.Font = Enum.Font.GothamBold
    ValLbl.TextSize = 12
    ValLbl.Parent = Row

    local PlusBtn = Instance.new("TextButton")
    PlusBtn.Size = UDim2.new(0, 24, 0, 24)
    PlusBtn.Position = UDim2.new(1, -32, 0.5, -12)
    PlusBtn.BackgroundColor3 = Color3.fromRGB(32, 35, 45)
    PlusBtn.Text = "+"
    PlusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    PlusBtn.Font = Enum.Font.GothamBold
    PlusBtn.TextSize = 14
    PlusBtn.Parent = Row
    Instance.new("UICorner", PlusBtn).CornerRadius = UDim.new(0, 5)

    local function UpdateTitle()
        if State[enableKey] then
            NameBtn.Text = titleText .. " [ON]"
            NameBtn.TextColor3 = Color3.fromRGB(0, 210, 140)
        else
            NameBtn.Text = titleText .. " [OFF]"
            NameBtn.TextColor3 = Color3.fromRGB(180, 185, 200)
        end
    end

    NameBtn.MouseButton1Click:Connect(function()
        State[enableKey] = not State[enableKey]
        UpdateTitle()
    end)

    MinusBtn.MouseButton1Click:Connect(function()
        State[valueKey] = math.max(minVal, State[valueKey] - stepAmount)
        ValLbl.Text = tostring(State[valueKey])
        State[enableKey] = true
        UpdateTitle()
    end)

    PlusBtn.MouseButton1Click:Connect(function()
        State[valueKey] = math.min(maxVal, State[valueKey] + stepAmount)
        ValLbl.Text = tostring(State[valueKey])
        State[enableKey] = true
        UpdateTitle()
    end)
end

-- ==================== پڕکردنەوەی تابەکان ====================
AddNumberStepper(MainPage, "NORMAL SPEED", "NormalSpeed", "NormalSpeedEnabled", 5, 16, 200)
AddNumberStepper(MainPage, "CARRY SPEED", "CarrySpeed", "CarrySpeedEnabled", 5, 16, 150)
AddModernToggle(MainPage, "AUTO BAT FAST", "AutoBat")
AddModernToggle(MainPage, "AUTO SPIN FAST", "SpinFast")
AddModernToggle(MainPage, "AIMBOT", "Aimbot")
AddModernToggle(MainPage, "ESP PLAYER", "ESP")
AddModernToggle(MainPage, "ESP LINE", "ESPLine")

AddModernToggle(PvPPage, "AUTO BAT FAST", "AutoBat")
AddModernToggle(PvPPage, "AUTO SPIN FAST", "SpinFast")
AddModernToggle(PvPPage, "BAT AIMBOT (ئاراستەی دار)", "BatAimbot")
AddModernToggle(PvPPage, "FLING TOUCH", "FlingTouch")
AddModernToggle(PvPPage, "AUTO TP SPAM", "TPSpam")
AddModernToggle(PvPPage, "ANTI FLING & RAGDOLL", "AntiFling")

AddModernToggle(HudPage, "SHOW RIGHT BUTTONS", "ShowFloatHUD", function(v)
    RightHUD.Visible = v
end)

-- ==================== لۆژیکی کارکردنی هەموو بەشەکان ====================
local function GetNearestPlayer()
    local nearest, shortestDist = nil, math.huge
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

-- هێڵی ESP
local BeamFolder = workspace:FindFirstChild("BruskESPBeams") or Instance.new("Folder", workspace)
BeamFolder.Name = "BruskESPBeams"
BeamFolder:ClearAllChildren()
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

local angle = 0
local lastSwing = 0

RunService.Heartbeat:Connect(function(dt)
    local target, dist = GetNearestPlayer()
    if target then
        TargetLabel.Text = "Target: " .. target.Name .. " (" .. dist .. " studs)"
    else
        TargetLabel.Text = "Target: چاوەڕێی ئامانج..."
    end

    local myChar = LocalPlayer.Character
    if not myChar then return end
    local myHRP = myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar:FindFirstChildOfClass("Humanoid")

    -- ١. کۆنترۆڵی خێرایی
    if myHum then
        local isCarrying = myChar:FindFirstChildOfClass("Tool") ~= nil or myHum.PlatformStand
        if State.CarrySpeedEnabled and isCarrying then
            myHum.WalkSpeed = State.CarrySpeed
        elseif State.NormalSpeedEnabled then
            myHum.WalkSpeed = State.NormalSpeed
        end
    end

    -- ٢. FLING TOUCH (بەبێ هەڵەی Wait لەناو Heartbeat)
    if State.FlingTouch and myHRP then
        for _, part in pairs(myChar:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
        myHRP.AssemblyAngularVelocity = Vector3.new(0, 99999, 0)
    end

    -- ٣. Auto TP Spam Player
    if State.TPSpam and myHRP and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        local tHRP = target.Character.HumanoidRootPart
        angle = angle + (dt * 28)
        local offset = Vector3.new(math.cos(angle) * 4.2, 1.2, math.sin(angle) * 4.2)
        myHRP.CFrame = CFrame.new(tHRP.Position + offset, tHRP.Position)
        myHRP.AssemblyLinearVelocity = Vector3.zero
    end

    -- ٤. BAT AIMBOT
    if State.BatAimbot and myHRP and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") and dist <= 25 then
        local tPos = target.Character.HumanoidRootPart.Position
        myHRP.CFrame = CFrame.new(myHRP.Position, Vector3.new(tPos.X, myHRP.Position.Y, tPos.Z))
    end

    -- ٥. AUTO SPIN FAST
    if State.SpinFast and myHRP and not State.TPSpam and not State.BatAimbot then
        myHRP.CFrame = myHRP.CFrame * CFrame.Angles(0, math.rad(65), 0)
    end

    -- ٦. AUTO BAT FAST
    if State.AutoBat and myHum then
        local tool = myChar:FindFirstChildOfClass("Tool")
        if not tool then
            for _, item in pairs(LocalPlayer.Backpack:GetChildren()) do
                if item:IsA("Tool") and (item.Name:lower():find("bat") or item.Name:lower():find("slap") or item.Name:lower():find("stick") or item.Name:lower():find("sword")) then
                    myHum:EquipTool(item)
                    tool = item
                    break
                end
            end
            if not tool then
                local first = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
                if first then
                    myHum:EquipTool(first)
                    tool = first
                end
            end
        end
        if tool and (tick() - lastSwing >= 0.06) then
            lastSwing = tick()
            tool:Activate()
            for _, rem in pairs(tool:GetDescendants()) do
                if rem:IsA("RemoteEvent") then
                    pcall(function() rem:FireServer() end)
                end
            end
        end
    end

    -- ٧. Anti Fling & Anti Ragdoll
    if State.AntiFling and myHum and myHRP and not State.FlingTouch then
        myHum.PlatformStand = false
        local st = myHum:GetState()
        if st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Physics then
            myHum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        for _, obj in pairs(myChar:GetDescendants()) do
            if obj:IsA("BasePart") then
                obj.CanCollide = false
            elseif obj:IsA("BallSocketConstraint") or obj:IsA("BodyVelocity") or obj:IsA("LinearVelocity") or obj:IsA("VectorForce") then
                obj:Destroy()
            end
        end
    end

    -- ٨. Aimbot (Camera Lock)
    if State.Aimbot and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.HumanoidRootPart.Position)
    end

    -- ٩. ESP Player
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

    -- ١٠. ESP Line
    if State.ESPLine and myHRP and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        Att0.Parent = myHRP
        Att1.Parent = target.Character.HumanoidRootPart
        LineBeam.Enabled = true
    else
        LineBeam.Enabled = false
    end
end)