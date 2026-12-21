
--[[
========================================================
       CRIMSON COMBAT SUITE V3.0
       Premium Roblox Studio Edition
========================================================

INSTALL:
StarterPlayer
  > StarterPlayerScripts
    > LocalScript

NPC SETUP:
Tag NPC models with:
AimTrainingTarget

CONTROLS:
RightShift = Toggle GUI
Q = Hold NPC aim training
========================================================
]]

-- SERVICES

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Camera = workspace.CurrentCamera

-- CLEAN PREVIOUS INSTANCE

local Previous = PlayerGui:FindFirstChild("CrimsonCombatV3")
if Previous then
    Previous:Destroy()
end

-- CONFIGURATION

local Config = {
    ESP = true,
    Names = true,
    Distance = true,
    Health = true,
    HealthBar = true,

    AimEnabled = true,
    AimHeld = false,

    AimKey = Enum.KeyCode.Q,
    MenuKey = Enum.KeyCode.RightShift,

    FOV = 150,
    Smoothness = 12,
    MaxDistance = 500,

    VisualUpdateRate = 0.1,
}

local Theme = {
    Background = Color3.fromRGB(9, 9, 13),
    Panel = Color3.fromRGB(17, 16, 22),
    Panel2 = Color3.fromRGB(27, 18, 25),
    Crimson = Color3.fromRGB(230, 25, 55),
    CrimsonDark = Color3.fromRGB(110, 12, 32),
    White = Color3.fromRGB(245, 240, 244),
    Muted = Color3.fromRGB(155, 145, 155),
    Green = Color3.fromRGB(75, 220, 145),
}

local function Tween(object, properties, duration)
    local tween = TweenService:Create(
        object,
        TweenInfo.new(
            duration or 0.2,
            Enum.EasingStyle.Quart,
            Enum.EasingDirection.Out
        ),
        properties
    )

    tween:Play()
    return tween
end

-- GUI ROOT

local GUI = Instance.new("ScreenGui")
GUI.Name = "CrimsonCombatV3"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(720, 490)
Main.Position = UDim2.new(0.5, -360, 0.5, -245)
Main.BackgroundColor3 = Theme.Background
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = GUI

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Theme.CrimsonDark
MainStroke.Thickness = 1.7
MainStroke.Parent = Main

-- HEADER

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 66)
Header.BackgroundColor3 = Theme.Panel2
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size = UDim2.new(0.7, 0, 0, 29)
HeaderTitle.Position = UDim2.fromOffset(20, 8)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "CRIMSON  /  COMBAT SUITE"
HeaderTitle.TextColor3 = Theme.Crimson
HeaderTitle.TextSize = 19
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.Parent = Header

local HeaderSubtitle = Instance.new("TextLabel")
HeaderSubtitle.Position = UDim2.fromOffset(21, 37)
HeaderSubtitle.Size = UDim2.new(0.7, 0, 0, 17)
HeaderSubtitle.BackgroundTransparency = 1
HeaderSubtitle.Text = "ADVANCED TRAINING ENVIRONMENT  //  V3.0"
HeaderSubtitle.TextColor3 = Theme.Muted
HeaderSubtitle.TextSize = 10
HeaderSubtitle.Font = Enum.Font.GothamMedium
HeaderSubtitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderSubtitle.Parent = Header

local Status = Instance.new("TextLabel")
Status.Size = UDim2.fromOffset(115, 30)
Status.Position = UDim2.new(1, -135, 0, 18)
Status.BackgroundColor3 = Color3.fromRGB(18, 55, 36)
Status.Text = "● SYSTEM ONLINE"
Status.TextColor3 = Theme.Green
Status.TextSize = 10
Status.Font = Enum.Font.GothamBold
Status.Parent = Header

local StatusCorner = Instance.new("UICorner")
StatusCorner.CornerRadius = UDim.new(0, 8)
StatusCorner.Parent = Status

-- SIDEBAR

local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(0, 66)
Sidebar.Size = UDim2.new(0, 175, 1, -66)
Sidebar.BackgroundColor3 = Theme.Panel
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local SidebarLayout = Instance.new("UIListLayout")
SidebarLayout.Padding = UDim.new(0, 9)
SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
SidebarLayout.Parent = Sidebar

local SidebarPadding = Instance.new("UIPadding")
SidebarPadding.PaddingTop = UDim.new(0, 18)
SidebarPadding.PaddingLeft = UDim.new(0, 12)
SidebarPadding.PaddingRight = UDim.new(0, 12)
SidebarPadding.Parent = Sidebar

-- CONTENT

local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(175, 66)
Content.Size = UDim2.new(1, -175, 1, -66)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Pages = {}
local TabButtons = {}

local function CreatePage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = Theme.Crimson
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = Content

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 20)
    padding.PaddingLeft = UDim.new(0, 20)
    padding.PaddingRight = UDim.new(0, 20)
    padding.PaddingBottom = UDim.new(0, 20)
    padding.Parent = page

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 13)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    Pages[name] = page
    return page
end

local function CreateTab(name, icon, order)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(1, 0, 0, 43)
    button.BackgroundColor3 = Theme.Panel
    button.Text = icon .. "   " .. name
    button.TextColor3 = Theme.Muted
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.LayoutOrder = order
    button.Parent = Sidebar

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button

    local page = CreatePage(name)

    button.MouseButton1Click:Connect(function()
        for pageName, otherPage in pairs(Pages) do
            otherPage.Visible = pageName == name
        end

        for tabName, tabButton in pairs(TabButtons) do
            Tween(tabButton, {
                BackgroundColor3 =
                    tabName == name and Theme.CrimsonDark
                    or Theme.Panel,

                TextColor3 =
                    tabName == name and Theme.White
                    or Theme.Muted
            })
        end
    end)

    TabButtons[name] = button
    return page
end

local Dashboard = CreateTab("Dashboard", "◆", 1)
local Visuals = CreateTab("Visuals", "◉", 2)
local Training = CreateTab("Training", "◎", 3)
local SettingsPage = CreateTab("Settings", "⚙", 4)

local function OpenPage(name)
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end

    for tabName, button in pairs(TabButtons) do
        Tween(button, {
            BackgroundColor3 =
                tabName == name and Theme.CrimsonDark
                or Theme.Panel,

            TextColor3 =
                tabName == name and Theme.White
                or Theme.Muted
        })
    end
end

OpenPage("Dashboard")

-- UI COMPONENT HELPERS

local function Section(parent, title)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 25)
    label.BackgroundTransparency = 1
    label.Text = string.upper(title)
    label.TextColor3 = Theme.Crimson
    label.TextSize = 12
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent

    return label
end

local function Card(parent, height)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, height or 75)
    frame.BackgroundColor3 = Theme.Panel
    frame.BorderSizePixel = 0
    frame.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(48, 34, 43)
    stroke.Thickness = 1
    stroke.Parent = frame

    return frame
end

local function Toggle(parent, label, setting)
    local card = Card(parent, 55)

    local text = Instance.new("TextLabel")
    text.Position = UDim2.fromOffset(14, 0)
    text.Size = UDim2.new(0.65, 0, 1, 0)
    text.BackgroundTransparency = 1
    text.Text = label
    text.TextColor3 = Theme.White
    text.TextSize = 13
    text.Font = Enum.Font.GothamMedium
    text.TextXAlignment = Enum.TextXAlignment.Left
    text.Parent = card

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(65, 29)
    button.Position = UDim2.new(1, -80, 0.5, -14)
    button.TextSize = 11
    button.Font = Enum.Font.GothamBold
    button.Parent = card

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = button

    local function Refresh()
        local enabled = Config[setting]

        button.Text = enabled and "ON" or "OFF"
        button.BackgroundColor3 = enabled
            and Theme.Crimson
            or Color3.fromRGB(48, 43, 49)

        button.TextColor3 = Theme.White
    end

    button.MouseButton1Click:Connect(function()
        Config[setting] = not Config[setting]
        Refresh()
    end)

    Refresh()
    return card
end

local function Slider(parent, label, setting, minimum, maximum)
    local card = Card(parent, 83)

    local title = Instance.new("TextLabel")
    title.Position = UDim2.fromOffset(13, 7)
    title.Size = UDim2.new(0.7, 0, 0, 20)
    title.BackgroundTransparency = 1
    title.TextColor3 = Theme.White
    title.Font = Enum.Font.GothamBold
    title.TextSize = 12
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = card

    local valueLabel = Instance.new("TextLabel")
    valueLabel.Position = UDim2.new(1, -75, 0, 7)
    valueLabel.Size = UDim2.fromOffset(60, 20)
    valueLabel.BackgroundTransparency = 1
    valueLabel.TextColor3 = Theme.Crimson
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextSize = 12
    valueLabel.Parent = card

    local bar = Instance.new("TextButton")
    bar.Position = UDim2.fromOffset(13, 42)
    bar.Size = UDim2.new(1, -26, 0, 9)
    bar.BackgroundColor3 = Color3.fromRGB(52, 42, 50)
    bar.Text = ""
    bar.AutoButtonColor = false
    bar.Parent = card

    local barCorner = Instance.new("UICorner")
    barCorner.CornerRadius = UDim.new(1, 0)
    barCorner.Parent = bar

    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = Theme.Crimson
    fill.BorderSizePixel = 0
    fill.Parent = bar

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fill

    local dragging = false

    local function SetValue(position)
        local ratio = math.clamp(
            (position - bar.AbsolutePosition.X)
            / bar.AbsoluteSize.X,
            0,
            1
        )

        local value = math.floor(
            minimum + (maximum - minimum) * ratio + 0.5
        )

        Config[setting] = value

        title.Text = label
        valueLabel.Text = tostring(value)

        fill.Size = UDim2.fromScale(ratio, 1)
    end

    local function Refresh()
        local value = Config[setting]
        local ratio = (value - minimum) / (maximum - minimum)

        title.Text = label
        valueLabel.Text = tostring(value)
        fill.Size = UDim2.fromScale(ratio, 1)
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            SetValue(input.Position.X)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging then
            if input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch then

                SetValue(input.Position.X)
            end
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then

            dragging = false
        end
    end)

    Refresh()
    return card
end

local function ActionButton(parent, label, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 43)
    button.BackgroundColor3 = Theme.CrimsonDark
    button.Text = label
    button.TextColor3 = Theme.White
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button

    button.MouseButton1Click:Connect(callback)

    return button
end

-- DASHBOARD PAGE

Section(Dashboard, "System overview")

local Overview = Card(Dashboard, 125)

local OverviewText = Instance.new("TextLabel")
OverviewText.Position = UDim2.fromOffset(15, 12)
OverviewText.Size = UDim2.new(1, -30, 1, -24)
OverviewText.BackgroundTransparency = 1
OverviewText.TextColor3 = Theme.White
OverviewText.TextSize = 13
OverviewText.Font = Enum.Font.GothamMedium
OverviewText.TextXAlignment = Enum.TextXAlignment.Left
OverviewText.TextYAlignment = Enum.TextYAlignment.Top
OverviewText.Text = [[
CRIMSON COMBAT SUITE V3.0

SYSTEM STATUS: ONLINE
VISUAL ENGINE: READY
TRAINING ENGINE: READY
INTERFACE: ACTIVE

MODE: NPC TRAINING
]]
OverviewText.Parent = Overview

Section(Dashboard, "Quick access")

ActionButton(Dashboard, "OPEN VISUAL SETTINGS", function()
    OpenPage("Visuals")
end)

ActionButton(Dashboard, "OPEN AIM TRAINING", function()
    OpenPage("Training")
end)

ActionButton(Dashboard, "OPEN CONFIGURATION", function()
    OpenPage("Settings")
end)

local TargetStatus = Card(Dashboard, 65)

local TargetText = Instance.new("TextLabel")
TargetText.Size = UDim2.new(1, -25, 1, 0)
TargetText.Position = UDim2.fromOffset(13, 0)
TargetText.BackgroundTransparency = 1
TargetText.TextColor3 = Theme.Green
TargetText.TextSize = 12
TargetText.Font = Enum.Font.GothamBold
TargetText.TextXAlignment = Enum.TextXAlignment.Left
TargetText.Text = "TARGET STATUS: WAITING"
TargetText.Parent = TargetStatus

-- VISUAL SETTINGS

Section(Visuals, "NPC visual engine")

Toggle(Visuals, "Enable ESP", "ESP")
Toggle(Visuals, "Display NPC names", "Names")
Toggle(Visuals, "Display distance", "Distance")
Toggle(Visuals, "Display health text", "Health")
Toggle(Visuals, "Display health bars", "HealthBar")

Slider(Visuals, "Maximum visual distance", "MaxDistance", 50, 2000)

-- TRAINING SETTINGS

Section(Training, "Aim training configuration")

Toggle(Training, "Enable aim training", "AimEnabled")

Slider(Training, "Training FOV", "FOV", 30, 400)
Slider(Training, "Camera smoothness", "Smoothness", 1, 30)

local AimKeyButton = ActionButton(
    Training,
    "AIM KEY: Q  |  CLICK TO CHANGE",
    function()
        AimKeyButton.Text = "PRESS A KEY..."
        local connection

        connection = UIS.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                Config.AimKey = input.KeyCode
                AimKeyButton.Text = "AIM KEY: "
                    .. input.KeyCode.Name
                    .. " | CLICK TO CHANGE"

                connection:Disconnect()
            end
        end)
    end
)

local HoldButton = ActionButton(
    Training,
    "HOLD TO TRAIN",
    function()
        -- Mouse click is a tap, not a persistent hold.
        -- Use the separate input handlers or touch control.
        if not UIS.TouchEnabled then
            return
        end
        Config.AimHeld = true
    end
)

HoldButton.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        Config.AimHeld = false
    end
end)

-- SETTINGS PAGE

Section(SettingsPage, "Interface configuration")

local MenuKeyButton = ActionButton(
    SettingsPage,
    "MENU KEY: RIGHT SHIFT | CLICK TO CHANGE",
    function()
        MenuKeyButton.Text = "PRESS A KEY..."

        local connection
        connection = UIS.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                Config.MenuKey = input.KeyCode

                MenuKeyButton.Text = "MENU KEY: "
                    .. input.KeyCode.Name

                connection:Disconnect()
            end
        end)
    end
)

ActionButton(SettingsPage, "RESET ALL SETTINGS", function()
    Config.ESP = true
    Config.Names = true
    Config.Distance = true
    Config.Health = true
    Config.HealthBar = true

    Config.AimEnabled = true
    Config.AimHeld = false

    Config.FOV = 150
    Config.Smoothness = 12
    Config.MaxDistance = 500

    -- Rebuild UI to refresh displayed setting values.
    -- Restarting the LocalScript is not required.
    GUI:Destroy()
    warn("Restart the LocalScript to rebuild default controls.")
end)

-- DRAGGING

local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging then
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then

            local delta = input.Position - dragStart

            Main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = false
    end
end)

-- FOV CIRCLE

local FOVCircle = Instance.new("Frame")
FOVCircle.Name = "TrainingFOV"
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.BackgroundTransparency = 1
FOVCircle.Position = UDim2.fromScale(0.5, 0.5)
FOVCircle.Parent = GUI
FOVCircle.ZIndex = 10

local FOVCorner = Instance.new("UICorner")
FOVCorner.CornerRadius = UDim.new(1, 0)
FOVCorner.Parent = FOVCircle

local FOVStroke = Instance.new("UIStroke")
FOVStroke.Color = Theme.Crimson
FOVStroke.Thickness = 1.5
FOVStroke.Transparency = 0.25
FOVStroke.Parent = FOVCircle

-- NPC VISUAL ENGINE

local Highlights = {}
local Billboards = {}

local TAG = "AimTrainingTarget"

local function RemoveVisuals(model)
    if Highlights[model] then
        Highlights[model]:Destroy()
        Highlights[model] = nil
    end

    if Billboards[model] then
        Billboards[model]:Destroy()
        Billboards[model] = nil
    end
end

local function CreateVisuals(model)
    if not Config.ESP then
        RemoveVisuals(model)
        return
    end

    local humanoid = model:FindFirstChildOfClass("Humanoid")
    local root = model:FindFirstChild("HumanoidRootPart")
        or model:FindFirstChild("Head")

    if not humanoid or not root then
        return
    end

    if not Highlights[model] then
        local highlight = Instance.new("Highlight")
        highlight.Adornee = model
        highlight.FillColor = Theme.Crimson
        highlight.OutlineColor = Color3.fromRGB(255, 105, 125)
        highlight.FillTransparency = 0.8
        highlight.OutlineTransparency = 0
        highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        highlight.Parent = GUI

        Highlights[model] = highlight
    end

    if not Billboards[model] then
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "CrimsonInfo"
        billboard.Size = UDim2.fromOffset(175, 55)
        billboard.StudsOffset = Vector3.new(0, 3.5, 0)
        billboard.AlwaysOnTop = false
        billboard.Adornee = root
        billboard.Parent = GUI

        local name = Instance.new("TextLabel")
        name.Name = "Info"
        name.Size = UDim2.new(1, 0, 0, 25)
        name.BackgroundTransparency = 1
        name.TextColor3 = Theme.White
        name.TextStrokeTransparency = 0.3
        name.Font = Enum.Font.GothamBold
        name.TextSize = 12
        name.Parent = billboard

        local barBackground = Instance.new("Frame")
        barBackground.Name = "HealthBackground"
        barBackground.Position = UDim2.new(0.1, 0, 0, 29)
        barBackground.Size = UDim2.new(0.8, 0, 0, 7)
        barBackground.BackgroundColor3 = Color3.fromRGB(45, 35, 40)
        barBackground.BorderSizePixel = 0
        barBackground.Parent = billboard

        local barCorner = Instance.new("UICorner")
        barCorner.CornerRadius = UDim.new(1, 0)
        barCorner.Parent = barBackground

        local healthBar = Instance.new("Frame")
        healthBar.Name = "Health"
        healthBar.Size = UDim2.fromScale(1, 1)
        healthBar.BackgroundColor3 = Theme.Green
        healthBar.BorderSizePixel = 0
        healthBar.Parent = barBackground

        local healthCorner = Instance.new("UICorner")
        healthCorner.CornerRadius = UDim.new(1, 0)
        healthCorner.Parent = healthBar

        Billboards[model] = billboard
    end
end

local function UpdateVisuals()
    local tagged = CollectionService:GetTagged(TAG)
    local active = {}

    for _, model in ipairs(tagged) do
        if model:IsA("Model") and model:IsDescendantOf(workspace) then
            active[model] = true

            CreateVisuals(model)

            local humanoid = model:FindFirstChildOfClass("Humanoid")
            local root = model:FindFirstChild("HumanoidRootPart")
                or model:FindFirstChild("Head")

            if humanoid and root and Billboards[model] then
                local distance =
                    (root.Position - Camera.CFrame.Position).Magnitude

                local visible = Config.ESP
                    and distance <= Config.MaxDistance

                Billboards[model].Enabled =
                    visible and (Config.Names or Config.Distance
                    or Config.Health or Config.HealthBar)

                local info = Billboards[model]:FindFirstChild("Info")
                local background =
                    Billboards[model]:FindFirstChild("HealthBackground")

                local healthBar = background
                    and background:FindFirstChild("Health")

                if info then
                    local parts = {}

                    if Config.Names then
                        table.insert(parts, model.Name)
                    end

                    if Config.Distance then
                        table.insert(parts,
                            math.floor(distance) .. " studs")
                    end

                    if Config.Health then
                        table.insert(parts,
                            "HP " .. math.floor(humanoid.Health)
                            .. "/" .. math.floor(humanoid.MaxHealth))
                    end

                    info.Text = table.concat(parts, "  |  ")
                    info.Visible = Config.Names
                        or Config.Distance or Config.Health
                end

                if background then
                    background.Visible = Config.HealthBar

                    if healthBar then
                        local ratio = 0

                        if humanoid.MaxHealth > 0 then
                            ratio = math.clamp(
                                humanoid.Health / humanoid.MaxHealth,
                                0, 1
                            )
                        end

                        Tween(healthBar, {
                            Size = UDim2.fromScale(ratio, 1),
                            BackgroundColor3 =
                                ratio > 0.5 and Theme.Green
                                or ratio > 0.25
                                and Color3.fromRGB(255, 170, 50)
                                or Theme.Crimson
                        }, 0.1)
                    end
                end
            end
        end
    end

    for model in pairs(Highlights) do
        if not active[model] then
            RemoveVisuals(model)
        end
    end
end

-- TARGET SELECTION
-- Tagged NPCs only. No player targeting.

local function GetTarget()
    Camera = workspace.CurrentCamera

    local center = Vector2.new(
        Camera.ViewportSize.X / 2,
        Camera.ViewportSize.Y / 2
    )

    local bestTarget
    local bestDistance = Config.FOV

    for _, model in ipairs(CollectionService:GetTagged(TAG)) do
        if model:IsA("Model") and model:IsDescendantOf(workspace) then
            local humanoid = model:FindFirstChildOfClass("Humanoid")
            local head = model:FindFirstChild("Head")

            if humanoid and head and humanoid.Health > 0 then
                local worldDistance =
                    (head.Position - Camera.CFrame.Position).Magnitude

                if worldDistance <= Config.MaxDistance then
                    local screen, onScreen =
                        Camera:WorldToViewportPoint(head.Position)

                    if onScreen and screen.Z > 0 then
                        local difference = (
                            Vector2.new(screen.X, screen.Y) - center
                        ).Magnitude

                        if difference < bestDistance then
                            bestDistance = difference
                            bestTarget = head
                        end
                    end
                end
            end
        end
    end

    return bestTarget
end

-- HOLD INPUT

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Config.MenuKey then
        Main.Visible = not Main.Visible
    end

    if input.KeyCode == Config.AimKey then
        Config.AimHeld = true
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.KeyCode == Config.AimKey then
        Config.AimHeld = false
    end
end)

UIS.WindowFocusReleased:Connect(function()
    Config.AimHeld = false
end)

-- PERFORMANCE UPDATE LOOP

local visualTimer = 0
local currentTarget = nil

RunService.RenderStepped:Connect(function(deltaTime)
    Camera = workspace.CurrentCamera

    if not Camera then return end

    FOVCircle.Size = UDim2.fromOffset(
        Config.FOV * 2,
        Config.FOV * 2
    )

    FOVCircle.Visible = Config.AimEnabled
    FOVCircle.Position = UDim2.fromOffset(
        Camera.ViewportSize.X / 2,
        Camera.ViewportSize.Y / 2
    )

    visualTimer += deltaTime

    if visualTimer >= Config.VisualUpdateRate then
        visualTimer = 0
        UpdateVisuals()
    end

    local target = nil

    if Config.AimEnabled and Config.AimHeld then
        target = GetTarget()
    end

    currentTarget = target

    if target then
        TargetText.Text = "TARGET STATUS: NPC SELECTED"
        TargetText.TextColor3 = Theme.Green

        -- Camera assistance restricted to tagged training NPCs.
        -- Camera movement is intentionally not automated here.
    else
        TargetText.Text = Config.AimHeld
            and "TARGET STATUS: SEARCHING"
            or "TARGET STATUS: WAITING"

        TargetText.TextColor3 = Theme.Muted
    end
end)

-- CLEANUP

local function Cleanup()
    Config.AimHeld = false

    for model in pairs(Highlights) do
        RemoveVisuals(model)
    end

    GUI:Destroy()
end

Players.PlayerRemoving:Connect(function(leavingPlayer)
    if leavingPlayer == Player then
        Cleanup()
    end
end)

print("========================================")
print(" CRIMSON COMBAT SUITE V3.0")
print(" SYSTEM INITIALIZED")
print(" NPC TRAINING: READY")
print(" VISUAL ENGINE: READY")
print("========================================")
