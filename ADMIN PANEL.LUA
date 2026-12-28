-- LocalScript / Executor Script

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Удаляем старую версию UI, если есть
if playerGui:FindFirstChild("AdminPanelUI") then
    playerGui.AdminPanelUI:Destroy()
end

-- ================= UI =================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AdminPanelUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Контейнер для верхних кнопок (встроен в ряд системной панели Roblox справа сверху)
-- На вашем скриншоте ряд иконок заканчивается примерно на 60% ширины экрана.
-- Ставим контейнер сразу после системной иконки меню/звука:
local topBarContainer = Instance.new("Frame")
topBarContainer.Name = "TopBarContainer"
topBarContainer.Size = UDim2.new(0, 92, 0, 36)
topBarContainer.Position = UDim2.new(0.5, 120, 0, 6) -- ← при необходимости сдвиньте по X
topBarContainer.BackgroundTransparency = 1
topBarContainer.Parent = screenGui

-- Кнопка F2 (терминал)
local cmdButton = Instance.new("TextButton")
cmdButton.Name = "CommandToggleButton"
cmdButton.Size = UDim2.new(0, 36, 0, 36)
cmdButton.Position = UDim2.new(0, 0, 0, 0)
cmdButton.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
cmdButton.BackgroundTransparency = 0.15
cmdButton.Text = ""
cmdButton.AutoButtonColor = true
cmdButton.Parent = topBarContainer

local cmdCorner = Instance.new("UICorner")
cmdCorner.CornerRadius = UDim.new(1, 0)
cmdCorner.Parent = cmdButton

local cmdStroke = Instance.new("UIStroke")
cmdStroke.Color = Color3.fromRGB(70, 70, 70)
cmdStroke.Thickness = 1
cmdStroke.Parent = cmdButton

-- Иконка терминала внутри кнопки F2
local iconFrame = Instance.new("Frame")
iconFrame.Size = UDim2.new(0, 18, 0, 16)
iconFrame.Position = UDim2.new(0.5, -9, 0.5, -8)
iconFrame.BackgroundTransparency = 1
iconFrame.Parent = cmdButton

local iconBorder = Instance.new("Frame")
iconBorder.Size = UDim2.new(1, 0, 1, 0)
iconBorder.BackgroundTransparency = 1
iconBorder.Parent = iconFrame

local iconStroke = Instance.new("UIStroke")
iconStroke.Color = Color3.fromRGB(255, 255, 255)
iconStroke.Thickness = 1.5
iconStroke.Parent = iconBorder
local iconCorner = Instance.new("UICorner")
iconCorner.CornerRadius = UDim.new(0, 3)
iconCorner.Parent = iconBorder

local iconPrompt = Instance.new("TextLabel")
iconPrompt.Size = UDim2.new(1, 0, 1, 0)
iconPrompt.BackgroundTransparency = 1
iconPrompt.Text = ">_"
iconPrompt.TextColor3 = Color3.fromRGB(255, 255, 255)
iconPrompt.TextScaled = true
iconPrompt.Font = Enum.Font.Code
iconPrompt.Parent = iconFrame

-- Подпись F2
local f2Label = Instance.new("TextLabel")
f2Label.Size = UDim2.new(0, 18, 0, 12)
f2Label.Position = UDim2.new(1, -16, 1, -12)
f2Label.BackgroundTransparency = 1
f2Label.Text = "F2"
f2Label.TextColor3 = Color3.fromRGB(255, 255, 255)
f2Label.TextStrokeTransparency = 0
f2Label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
f2Label.TextScaled = true
f2Label.Font = Enum.Font.GothamBold
f2Label.Parent = cmdButton

-- Кнопка F5 (список всех команд)
local listButton = Instance.new("TextButton")
listButton.Name = "CommandListButton"
listButton.Size = UDim2.new(0, 36, 0, 36)
listButton.Position = UDim2.new(0, 42, 0, 0)
listButton.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
listButton.BackgroundTransparency = 0.15
listButton.Text = ""
listButton.AutoButtonColor = true
listButton.Parent = topBarContainer

local listCorner = Instance.new("UICorner")
listCorner.CornerRadius = UDim.new(1, 0)
listCorner.Parent = listButton

local listStroke = Instance.new("UIStroke")
listStroke.Color = Color3.fromRGB(70, 70, 70)
listStroke.Thickness = 1
listStroke.Parent = listButton

local listIcon = Instance.new("TextLabel")
listIcon.Size = UDim2.new(0, 20, 0, 20)
listIcon.Position = UDim2.new(0.5, -10, 0.5, -10)
listIcon.BackgroundTransparency = 1
listIcon.Text = "☰"
listIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
listIcon.TextScaled = true
listIcon.Font = Enum.Font.GothamBold
listIcon.Parent = listButton

local f5Label = Instance.new("TextLabel")
f5Label.Size = UDim2.new(0, 18, 0, 12)
f5Label.Position = UDim2.new(1, -16, 1, -12)
f5Label.BackgroundTransparency = 1
f5Label.Text = "F5"
f5Label.TextColor3 = Color3.fromRGB(255, 255, 255)
f5Label.TextStrokeTransparency = 0
f5Label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
f5Label.TextScaled = true
f5Label.Font = Enum.Font.GothamBold
f5Label.Parent = listButton

-- ================= ГЛАВНОЕ МЕНЮ КОМАНД (как на 2 фото) =================
local commandMenu = Instance.new("Frame")
commandMenu.Name = "CommandMenu"
commandMenu.Size = UDim2.new(0, 280, 0, 115)
commandMenu.Position = UDim2.new(0, 12, 1, -135)
commandMenu.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
commandMenu.BackgroundTransparency = 0.03
commandMenu.BorderSizePixel = 0
commandMenu.Visible = false
commandMenu.Parent = screenGui

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 10)
menuCorner.Parent = commandMenu

local menuStroke = Instance.new("UIStroke")
menuStroke.Color = Color3.fromRGB(50, 50, 50)
menuStroke.Thickness = 1
menuStroke.Parent = commandMenu

local inputContainer = Instance.new("Frame")
inputContainer.Size = UDim2.new(1, -16, 0, 34)
inputContainer.Position = UDim2.new(0, 8, 0, 8)
inputContainer.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
inputContainer.BorderSizePixel = 0
inputContainer.Parent = commandMenu

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 6)
inputCorner.Parent = inputContainer

local inputTextBox = Instance.new("TextBox")
inputTextBox.Name = "CommandInput"
inputTextBox.Size = UDim2.new(1, -24, 1, 0)
inputTextBox.Position = UDim2.new(0, 24, 0, 0)
inputTextBox.BackgroundTransparency = 1
inputTextBox.PlaceholderText = "Enter a command..."
inputTextBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
inputTextBox.Text = ""
inputTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
inputTextBox.TextXAlignment = Enum.TextXAlignment.Left
inputTextBox.Font = Enum.Font.Gotham
inputTextBox.TextSize = 14
inputTextBox.ClearTextOnFocus = false
inputTextBox.Parent = inputContainer

local promptArrow = Instance.new("TextLabel")
promptArrow.Size = UDim2.new(0, 20, 1, 0)
promptArrow.Position = UDim2.new(0, 2, 0, 0)
promptArrow.BackgroundTransparency = 1
promptArrow.Text = "›"
promptArrow.TextColor3 = Color3.fromRGB(160, 160, 160)
promptArrow.TextSize = 18
promptArrow.Font = Enum.Font.GothamBold
promptArrow.Parent = inputContainer

local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -16, 0, 1)
divider.Position = UDim2.new(0, 8, 0, 46)
divider.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
divider.BorderSizePixel = 0
divider.Parent = commandMenu

local headerLabel = Instance.new("TextLabel")
headerLabel.Size = UDim2.new(1, -16, 0, 20)
headerLabel.Position = UDim2.new(0, 10, 0, 52)
headerLabel.BackgroundTransparency = 1
headerLabel.Text = "Enter a command"
headerLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
headerLabel.TextXAlignment = Enum.TextXAlignment.Left
headerLabel.Font = Enum.Font.Gotham
headerLabel.TextSize = 13
headerLabel.Parent = commandMenu

local bottomBar = Instance.new("Frame")
bottomBar.Size = UDim2.new(1, -16, 0, 36)
bottomBar.Position = UDim2.new(0, 8, 1, -40)
bottomBar.BackgroundTransparency = 1
bottomBar.Parent = commandMenu

local bottomIcon = Instance.new("Frame")
bottomIcon.Size = UDim2.new(0, 24, 0, 24)
bottomIcon.Position = UDim2.new(0, 2, 0.5, -12)
bottomIcon.BackgroundTransparency = 1
bottomIcon.Parent = bottomBar

local bIconStroke = Instance.new("UIStroke")
bIconStroke.Color = Color3.fromRGB(255, 255, 255)
bIconStroke.Thickness = 1.5
bIconStroke.Parent = bottomIcon
local bIconCorner = Instance.new("UICorner")
bIconCorner.CornerRadius = UDim.new(0, 3)
bIconCorner.Parent = bottomIcon

local bIconText = Instance.new("TextLabel")
bIconText.Size = UDim2.new(1, 0, 1, 0)
bIconText.BackgroundTransparency = 1
bIconText.Text = ">_"
bIconText.TextColor3 = Color3.fromRGB(255, 255, 255)
bIconText.TextScaled = true
bIconText.Font = Enum.Font.Code
bIconText.Parent = bottomIcon

local adminPanelLabel = Instance.new("TextLabel")
adminPanelLabel.Size = UDim2.new(0, 120, 0, 24)
adminPanelLabel.Position = UDim2.new(0, 34, 0.5, -12)
adminPanelLabel.BackgroundTransparency = 1
adminPanelLabel.Text = "Admin panel"
adminPanelLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
adminPanelLabel.TextXAlignment = Enum.TextXAlignment.Left
adminPanelLabel.Font = Enum.Font.Gotham
adminPanelLabel.TextSize = 14
adminPanelLabel.Parent = bottomBar

local runButton = Instance.new("TextButton")
runButton.Name = "RunButton"
runButton.Size = UDim2.new(0, 65, 0, 26)
runButton.Position = UDim2.new(1, -65, 0.5, -13)
runButton.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
runButton.Text = "Run ↵"
runButton.TextColor3 = Color3.fromRGB(240, 240, 240)
runButton.Font = Enum.Font.Gotham
runButton.TextSize = 13
runButton.AutoButtonColor = true
runButton.Parent = bottomBar

local runCorner = Instance.new("UICorner")
runCorner.CornerRadius = UDim.new(0, 6)
runCorner.Parent = runButton

local runStroke = Instance.new("UIStroke")
runStroke.Color = Color3.fromRGB(65, 65, 65)
runStroke.Thickness = 1
runStroke.Parent = runButton

-- ================= МЕНЮ СПИСКА КОМАНД (F5) =================
local commandListMenu = Instance.new("Frame")
commandListMenu.Name = "CommandListMenu"
commandListMenu.Size = UDim2.new(0, 260, 0, 350)
commandListMenu.Position = UDim2.new(0, 12, 0.5, -175)
commandListMenu.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
commandListMenu.BackgroundTransparency = 0.03
commandListMenu.BorderSizePixel = 0
commandListMenu.Visible = false
commandListMenu.Parent = screenGui

local clCorner = Instance.new("UICorner")
clCorner.CornerRadius = UDim.new(0, 10)
clCorner.Parent = commandListMenu

local clStroke = Instance.new("UIStroke")
clStroke.Color = Color3.fromRGB(50, 50, 50)
clStroke.Thickness = 1
clStroke.Parent = commandListMenu

local clTitle = Instance.new("TextLabel")
clTitle.Size = UDim2.new(1, -16, 0, 32)
clTitle.Position = UDim2.new(0, 10, 0, 6)
clTitle.BackgroundTransparency = 1
clTitle.Text = "Available Commands (F5)"
clTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
clTitle.TextXAlignment = Enum.TextXAlignment.Left
clTitle.Font = Enum.Font.GothamBold
clTitle.TextSize = 14
clTitle.Parent = commandListMenu

local clDivider = Instance.new("Frame")
clDivider.Size = UDim2.new(1, -16, 0, 1)
clDivider.Position = UDim2.new(0, 8, 0, 38)
clDivider.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
clDivider.BorderSizePixel = 0
clDivider.Parent = commandListMenu

local clScroll = Instance.new("ScrollingFrame")
clScroll.Size = UDim2.new(1, -16, 1, -48)
clScroll.Position = UDim2.new(0, 8, 0, 42)
clScroll.BackgroundTransparency = 1
clScroll.BorderSizePixel = 0
clScroll.ScrollBarThickness = 4
clScroll.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 100)
clScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
clScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
clScroll.Parent = commandListMenu

local clLayout = Instance.new("UIListLayout")
clLayout.Padding = UDim.new(0, 4)
clLayout.SortOrder = Enum.SortOrder.LayoutOrder
clLayout.Parent = clScroll

local commandsList = {
    "/gravity coil",
    "/mention",
    "/mention creator",
    "/sled",
    "/snowy gravity coil",
    "/Magic carpet",
    "/dual gravity coil",
    "/Dark pegasus",
    "/jetpack",
    "/Crossbow",
    "/pink Crossbow",
    "/red Crossbow",
    "/hair dryer",
    "/bomb",
    "/Fake Bomb"
}

for i, cmd in ipairs(commandsList) do
    local item = Instance.new("TextButton")
    item.Name = "Cmd_" .. i
    item.Size = UDim2.new(1, -6, 0, 26)
    item.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
    item.Text = cmd
    item.TextColor3 = Color3.fromRGB(220, 220, 220)
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.Font = Enum.Font.Gotham
    item.TextSize = 13
    item.AutoButtonColor = true
    item.Parent = clScroll

    local itemCorner = Instance.new("UICorner")
    itemCorner.CornerRadius = UDim.new(0, 5)
    itemCorner.Parent = item

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 8)
    pad.Parent = item

    item.MouseButton1Click:Connect(function()
        inputTextBox.Text = cmd
        commandListMenu.Visible = false
        commandMenu.Visible = true
    end)
end

-- ================= ЛОГИКА КОМАНД =================
local function loadScriptByCommand(cmd)
    cmd = string.lower(cmd)

    if cmd == "/gravity coil" then
        loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Gravity-Coil-script-works-in-all-games-63523"))()

    elseif cmd == "/mention" then
        local function createCreatorTag(character)
            local head = character:WaitForChild("Head", 10)
            if not head then return end
            local oldTag = head:FindFirstChild("CreatorTag")
            if oldTag then oldTag:Destroy() end

            local billboard = Instance.new("BillboardGui")
            billboard.Name = "CreatorTag"
            billboard.Size = UDim2.new(0, 300, 0, 60)
            billboard.StudsOffset = Vector3.new(0, 2.5, 0)
            billboard.AlwaysOnTop = true
            billboard.MaxDistance = 1000
            billboard.Adornee = head
            billboard.Parent = head

            local label = Instance.new("TextLabel")
            label.Name = "MainText"
            label.Size = UDim2.new(1, 0, 1, 0)
            label.BackgroundTransparency = 1
            label.Text = "CONTENT CREATOR"
            label.TextScaled = true
            label.Font = Enum.Font.GothamBold
            label.TextColor3 = Color3.fromRGB(255, 0, 0)
            label.TextStrokeTransparency = 0
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            label.Parent = billboard
        end

        if player.Character then createCreatorTag(player.Character) end
        player.CharacterAdded:Connect(createCreatorTag)

    elseif cmd == "/mention creator" then
        local RunService = game:GetService("RunService")

        local function createCreatorTag(character)
            local head = character:WaitForChild("Head", 10)
            if not head then return end
            local oldTag = head:FindFirstChild("CreatorTag")
            if oldTag then oldTag:Destroy() end

            local billboard = Instance.new("BillboardGui")
            billboard.Name = "CreatorTag"
            billboard.Size = UDim2.new(0, 250, 0, 60)
            billboard.StudsOffset = Vector3.new(0, 2.5, 0)
            billboard.AlwaysOnTop = true
            billboard.MaxDistance = 1000
            billboard.Adornee = head
            billboard.Parent = head

            local label = Instance.new("TextLabel")
            label.Name = "MainText"
            label.Size = UDim2.new(0.62, 0, 1, 0)
            label.Position = UDim2.new(0.19, 0, 0, 0)
            label.BackgroundTransparency = 1
            label.Text = "CREATOR"
            label.TextScaled = true
            label.Font = Enum.Font.GothamBold
            label.TextColor3 = Color3.fromRGB(255, 255, 255)
            label.TextStrokeTransparency = 0
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            label.Parent = billboard

            local crownLeft = Instance.new("TextLabel")
            crownLeft.Name = "CrownLeft"
            crownLeft.Size = UDim2.new(0.2, 0, 0.85, 0)
            crownLeft.Position = UDim2.new(0.0, 0, 0.075, 0)
            crownLeft.BackgroundTransparency = 1
            crownLeft.Text = "👑"
            crownLeft.TextScaled = true
            crownLeft.Font = Enum.Font.GothamBold
            crownLeft.TextColor3 = Color3.fromRGB(255, 215, 0)
            crownLeft.TextStrokeTransparency = 0
            crownLeft.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            crownLeft.Parent = billboard

            local crownRight = Instance.new("TextLabel")
            crownRight.Name = "CrownRight"
            crownRight.Size = UDim2.new(0.2, 0, 0.85, 0)
            crownRight.Position = UDim2.new(0.8, 0, 0.075, 0)
            crownRight.BackgroundTransparency = 1
            crownRight.Text = "👑"
            crownRight.TextScaled = true
            crownRight.Font = Enum.Font.GothamBold
            crownRight.TextColor3 = Color3.fromRGB(255, 215, 0)
            crownRight.TextStrokeTransparency = 0
            crownRight.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            crownRight.Parent = billboard

            return billboard
        end

        local function startRainbow(billboard)
            local label = billboard:WaitForChild("MainText")
            local t = 0
            local connection
            connection = RunService.RenderStepped:Connect(function(dt)
                if not billboard or not billboard.Parent then
                    connection:Disconnect()
                    return
                end
                t = t + dt * 0.5
                label.TextColor3 = Color3.fromHSV(t % 1, 1, 1)
            end)
        end

        local function onCharacter(character)
            local billboard = createCreatorTag(character)
            if billboard then startRainbow(billboard) end
        end

        if player.Character then onCharacter(player.Character) end
        player.CharacterAdded:Connect(onCharacter)

    elseif cmd == "/sled" then
        local RunService = game:GetService("RunService")
        local Debris = game:GetService("Debris")
        local camera = workspace.CurrentCamera
        local backpack = player:WaitForChild("Backpack")
        local gearId = 99119261
        local animId = "rbxassetid://855828754"

        local success, objects = pcall(function()
            return game:GetObjects("rbxassetid://" .. gearId)
        end)

        if success and objects and #objects > 0 then
            local tool = objects[1]
            for _, v in ipairs(tool:GetDescendants()) do
                if v:IsA("Script") or v:IsA("LocalScript") or v:IsA("ModuleScript") then
                    v:Destroy()
                end
            end

            tool.TextureId = "rbxassetid://99167204"
            tool.RequiresHandle = true

            local function setupHandle(t)
                local handle = t:FindFirstChild("Handle")
                if handle then
                    handle.Transparency = 0
                    handle.CanCollide = false
                    local mesh = handle:FindFirstChildOfClass("SpecialMesh")
                    if not mesh then
                        mesh = Instance.new("SpecialMesh")
                        mesh.Parent = handle
                    end
                    mesh.MeshType = Enum.MeshType.FileMesh
                    mesh.MeshId = "rbxassetid://99167224"
                    mesh.TextureId = "rbxassetid://99167239"
                    mesh.Scale = Vector3.new(2.4, 2.4, 2.4)
                    mesh.VertexColor = Vector3.new(1, 1, 1)
                end
            end

            setupHandle(tool)
            tool.Parent = backpack

            local GRIP_HAND = CFrame.new(0, -1, 0) * CFrame.Angles(math.rad(90), math.rad(90), 0)
            local SIT_OFFSET = CFrame.new(0, 1.85, 0.2) * CFrame.Angles(math.rad(5), 0, 0)
            tool.Grip = GRIP_HAND

            local equipped, isFlying = false, false
            local FLY_SPEED = 70
            local bodyVel, bodyGyro, sitWeld, lastTrailPos, currentAnimTrack

            local SledColors = {
                Color3.fromRGB(255, 0, 0),
                Color3.fromRGB(255, 50, 50),
                Color3.fromRGB(0, 255, 0),
                Color3.fromRGB(50, 255, 50),
                Color3.fromRGB(255, 0, 0)
            }

            local function createTrail(fromPos, toPos)
                local dist = (toPos - fromPos).Magnitude
                if dist < 1 then return end
                local mid = fromPos:Lerp(toPos, 0.5)
                local lookCF = CFrame.lookAt(mid, toPos)
                local model = Instance.new("Model")
                model.Name = "SledTrail"
                local partWidth, height = 0.7, 0.45
                for i, color in ipairs(SledColors) do
                    local p = Instance.new("Part")
                    p.Size = Vector3.new(partWidth, height, dist + 2)
                    p.Anchored = true
                    p.CanCollide = false
                    p.Material = Enum.Material.Neon
                    p.Color = color
                    p.Transparency = 0.05
                    p.CastShadow = false
                    local offsetX = (i - 3) * partWidth
                    p.CFrame = lookCF * CFrame.new(offsetX, -1.6, 0)
                    local light = Instance.new("PointLight")
                    light.Color = color
                    light.Brightness = 9
                    light.Range = 14
                    light.Parent = p
                    p.Parent = model
                end
                model.Parent = workspace
                Debris:AddItem(model, 1.4)
            end

            local function cleanupMovers()
                if bodyVel then bodyVel:Destroy() bodyVel = nil end
                if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
            end
            local function removeSitWeld()
                if sitWeld then sitWeld:Destroy() sitWeld = nil end
            end
            local function stopAnimation()
                if currentAnimTrack then
                    currentAnimTrack:Stop()
                    currentAnimTrack:Destroy()
                    currentAnimTrack = nil
                end
            end
            local function stopFlying()
                isFlying = false
                lastTrailPos = nil
                cleanupMovers()
                stopAnimation()
                removeSitWeld()
                tool.Grip = GRIP_HAND
                setupHandle(tool)
                local char = player.Character
                if char then
                    local humanoid = char:FindFirstChild("Humanoid")
                    if humanoid then
                        humanoid.PlatformStand = false
                        humanoid.AutoRotate = true
                    end
                end
            end
            local function startAnimation(humanoid)
                stopAnimation()
                local animator = humanoid:FindFirstChildOfClass("Animator") or humanoid:WaitForChild("Animator", 2)
                if animator then
                    local animObj = Instance.new("Animation")
                    animObj.AnimationId = animId
                    currentAnimTrack = animator:LoadAnimation(animObj)
                    currentAnimTrack.Priority = Enum.AnimationPriority.Action
                    currentAnimTrack:Play()
                end
            end
            local function startFlying()
                local char = player.Character
                if not char then return end
                local hrp = char:FindFirstChild("HumanoidRootPart")
                local humanoid = char:FindFirstChild("Humanoid")
                local handle = tool:FindFirstChild("Handle")
                if not hrp or not humanoid or not handle then return end

                isFlying = true
                lastTrailPos = hrp.Position
                removeSitWeld()

                sitWeld = Instance.new("Weld")
                sitWeld.Name = "SledSitWeld"
                sitWeld.Part0 = hrp
                sitWeld.Part1 = handle
                sitWeld.C0 = CFrame.new()
                sitWeld.C1 = SIT_OFFSET
                sitWeld.Parent = handle

                tool.Grip = CFrame.new()
                setupHandle(tool)
                humanoid.PlatformStand = true
                humanoid.AutoRotate = false
                cleanupMovers()
                startAnimation(humanoid)

                bodyVel = Instance.new("BodyVelocity")
                bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bodyVel.Velocity = Vector3.zero
                bodyVel.Parent = hrp

                bodyGyro = Instance.new("BodyGyro")
                bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                bodyGyro.P = 12000
                bodyGyro.CFrame = hrp.CFrame
                bodyGyro.Parent = hrp

                hrp.AssemblyLinearVelocity = Vector3.new(0, 18, 0)
            end

            tool.Activated:Connect(function()
                if not equipped then return end
                if isFlying then stopFlying() else startFlying() end
            end)

            tool.Equipped:Connect(function()
                equipped = true
                tool.Grip = GRIP_HAND
                setupHandle(tool)
            end)

            tool.Unequipped:Connect(function()
                equipped = false
                stopFlying()
            end)

            local function onCharacterAdded(char)
                stopFlying()
                local humanoid = char:WaitForChild("Humanoid", 5)
                if humanoid then humanoid.Died:Connect(stopFlying) end
            end

            if player.Character then onCharacterAdded(player.Character) end
            player.CharacterAdded:Connect(onCharacterAdded)

            local trailCooldown = 0
            RunService.RenderStepped:Connect(function(dt)
                if not (equipped and isFlying and player.Character) then return end
                local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                local humanoid = player.Character:FindFirstChild("Humanoid")
                if not hrp or not bodyVel or not bodyGyro then return end

                local camCF = camera.CFrame
                bodyGyro.CFrame = camCF
                local moveDir = Vector3.zero

                if humanoid.MoveDirection.Magnitude > 0.05 then
                    local localMove = camCF:VectorToObjectSpace(humanoid.MoveDirection)
                    moveDir = Vector3.new(localMove.X, 0, localMove.Z)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir = moveDir + Vector3.new(0, -1, 0) end
                if humanoid.MoveDirection.Magnitude <= 0.05 then
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + Vector3.new(0, 0, -1) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir + Vector3.new(0, 0, 1) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir + Vector3.new(-1, 0, 0) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + Vector3.new(1, 0, 0) end
                end

                if moveDir.Magnitude > 0 then
                    moveDir = moveDir.Unit
                    local flyVector = camCF.RightVector * moveDir.X
                        + Vector3.new(0, 1, 0) * moveDir.Y
                        + camCF.LookVector * -moveDir.Z
                    bodyVel.Velocity = flyVector * FLY_SPEED
                else
                    bodyVel.Velocity = Vector3.zero
                end

                trailCooldown = trailCooldown - dt
                if trailCooldown <= 0 then
                    trailCooldown = 0.05
                    local currentPos = hrp.Position
                    if lastTrailPos then
                        local dist = (currentPos - lastTrailPos).Magnitude
                        if dist > 1.5 then
                            createTrail(lastTrailPos, currentPos)
                            lastTrailPos = currentPos
                        end
                    else
                        lastTrailPos = currentPos
                    end
                end
            end)
        end

    elseif cmd == "/snowy gravity coil" then
        local InsertService = game:GetService("InsertService")
        local GEAR_ID = 186868758
        local GRAVITY = 50
        local DEFAULT_GRAVITY = workspace.Gravity

        local function stripScripts(tool)
            for _, d in ipairs(tool:GetDescendants()) do
                if d:IsA("Script") or d:IsA("LocalScript") then
                    pcall(function() d:Destroy() end)
                end
            end
        end

        local function setupGravity(tool, g)
            tool.Equipped:Connect(function() workspace.Gravity = g end)
            tool.Unequipped:Connect(function() workspace.Gravity = DEFAULT_GRAVITY end)
            tool.Destroying:Connect(function() workspace.Gravity = DEFAULT_GRAVITY end)
        end

        local ok = pcall(function()
            local model = InsertService:LoadAsset(GEAR_ID)
            local tool = model:FindFirstChildWhichIsA("Tool", true)
            if not tool then error("Tool не найден") end
            tool.Name = "Snowy Gravity Coil"
            stripScripts(tool)
            setupGravity(tool, GRAVITY)
            tool.Parent = player:WaitForChild("Backpack")
            model:Destroy()
        end)

        if not ok then
            pcall(function()
                local objs = game:GetObjects("rbxassetid://" .. GEAR_ID)
                local tool
                for _, o in ipairs(objs) do
                    tool = o:IsA("Tool") and o or o:FindFirstChildWhichIsA("Tool", true)
                    if tool then break end
                end
                if not tool then error("Tool не найден") end
                tool.Name = "Snowy Gravity Coil"
                stripScripts(tool)
                setupGravity(tool, GRAVITY)
                tool.Parent = player:WaitForChild("Backpack")
            end)
        end

    elseif cmd == "/magic carpet" then
        local RunService = game:GetService("RunService")
        local Debris = game:GetService("Debris")
        local camera = workspace.CurrentCamera
        local backpack = player:WaitForChild("Backpack")
        local gearId = 402305186
        local animId = "rbxassetid://855828754"

        local success, objects = pcall(function()
            return game:GetObjects("rbxassetid://" .. gearId)
        end)

        if success and objects and #objects > 0 then
            local tool = objects[1]
            for _, v in ipairs(tool:GetDescendants()) do
                if v:IsA("Script") or v:IsA("LocalScript") or v:IsA("ModuleScript") then
                    v:Destroy()
                end
            end

            tool.TextureId = "rbxassetid://1014109561"

            local function setupHandle(t)
                local handle = t:FindFirstChild("Handle")
                if handle then
                    handle.Transparency = 0
                    local mesh = handle:FindFirstChildOfClass("SpecialMesh")
                    if not mesh then
                        mesh = Instance.new("SpecialMesh")
                        mesh.Parent = handle
                    end
                    mesh.MeshType = Enum.MeshType.FileMesh
                    mesh.MeshId = "rbxassetid://223079737"
                    mesh.TextureId = "rbxassetid://1014108463"
                    mesh.Scale = Vector3.new(1.4, 1.4, 1.4)
                    mesh.VertexColor = Vector3.new(1, 1, 1)
                end
            end

            setupHandle(tool)
            tool.Parent = backpack

            local GRIP_DOC = CFrame.new(-1.47, 0.35, -1.65, 0, 0, -1, -1, 0, 0, 0, 1, 0)
            local GRIP_NGANG = CFrame.new(-1.5, 0.8, -1.65, -1, 0, 0, 0, 0, 1, 0, 1, 0)
            tool.Grip = GRIP_DOC

            local equipped, isFlying = false, false
            local FLY_SPEED = 70
            local bodyVel, bodyGyro, lastTrailPos, currentAnimTrack

            local GoldenColors = {
                Color3.fromRGB(255, 240, 100),
                Color3.fromRGB(255, 223, 0),
                Color3.fromRGB(255, 215, 0),
                Color3.fromRGB(238, 201, 0),
                Color3.fromRGB(255, 230, 50)
            }

            local function createRainbow(fromPos, toPos)
                local dist = (toPos - fromPos).Magnitude
                if dist < 1 then return end
                local mid = fromPos:Lerp(toPos, 0.5)
                local lookCF = CFrame.lookAt(mid, toPos)
                local model = Instance.new("Model")
                model.Name = "GoldenTrail"
                local partWidth, height = 0.65, 0.5
                for i, color in ipairs(GoldenColors) do
                    local p = Instance.new("Part")
                    p.Size = Vector3.new(partWidth, height, dist + 2)
                    p.Anchored = true
                    p.CanCollide = false
                    p.Material = Enum.Material.Neon
                    p.Color = color
                    p.Transparency = 0.02
                    p.CastShadow = false
                    local offsetX = (i - 3) * partWidth
                    p.CFrame = lookCF * CFrame.new(offsetX, -2.2, 0)
                    local light = Instance.new("PointLight")
                    light.Color = color
                    light.Brightness = 15.0
                    light.Range = 18
                    light.Parent = p
                    p.Parent = model
                end
                model.Parent = workspace
                Debris:AddItem(model, 1.5)
            end

            local function cleanupMovers()
                if bodyVel then bodyVel:Destroy() bodyVel = nil end
                if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
            end
            local function stopAnimation()
                if currentAnimTrack then
                    currentAnimTrack:Stop()
                    currentAnimTrack:Destroy()
                    currentAnimTrack = nil
                end
            end
            local function stopFlying()
                isFlying = false
                tool.Grip = GRIP_DOC
                lastTrailPos = nil
                cleanupMovers()
                stopAnimation()
                setupHandle(tool)
                local char = player.Character
                if char then
                    local humanoid = char:FindFirstChild("Humanoid")
                    if humanoid then
                        humanoid.PlatformStand = false
                        humanoid.AutoRotate = true
                    end
                end
            end
            local function startAnimation(humanoid)
                stopAnimation()
                local animator = humanoid:FindFirstChildOfClass("Animator") or humanoid:WaitForChild("Animator", 2)
                if animator then
                    local animObj = Instance.new("Animation")
                    animObj.AnimationId = animId
                    currentAnimTrack = animator:LoadAnimation(animObj)
                    currentAnimTrack.Priority = Enum.AnimationPriority.Action
                    currentAnimTrack:Play()
                end
            end
            local function startFlying()
                local char = player.Character
                if not char then return end
                local hrp = char:FindFirstChild("HumanoidRootPart")
                local humanoid = char:FindFirstChild("Humanoid")
                if not hrp or not humanoid then return end

                isFlying = true
                tool.Grip = GRIP_NGANG
                lastTrailPos = hrp.Position
                setupHandle(tool)
                humanoid.PlatformStand = true
                humanoid.AutoRotate = false
                cleanupMovers()
                startAnimation(humanoid)

                bodyVel = Instance.new("BodyVelocity")
                bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bodyVel.Velocity = Vector3.zero
                bodyVel.Parent = hrp

                bodyGyro = Instance.new("BodyGyro")
                bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                bodyGyro.P = 12000
                bodyGyro.CFrame = hrp.CFrame
                bodyGyro.Parent = hrp

                hrp.AssemblyLinearVelocity = Vector3.new(0, 25, 0)
            end

            tool.Activated:Connect(function()
                if not equipped then return end
                if isFlying then stopFlying() else startFlying() end
            end)

            tool.Equipped:Connect(function()
                equipped = true
                tool.Grip = GRIP_DOC
                setupHandle(tool)
            end)

            tool.Unequipped:Connect(function()
                equipped = false
                stopFlying()
            end)

            local function onCharacterAdded(char)
                stopFlying()
                local humanoid = char:WaitForChild("Humanoid", 5)
                if humanoid then humanoid.Died:Connect(stopFlying) end
            end

            if player.Character then onCharacterAdded(player.Character) end
            player.CharacterAdded:Connect(onCharacterAdded)

            local trailCooldown = 0
            RunService.RenderStepped:Connect(function(dt)
                if not (equipped and isFlying and player.Character) then return end
                local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                local humanoid = player.Character:FindFirstChild("Humanoid")
                if not hrp or not bodyVel or not bodyGyro then return end

                local camCF = camera.CFrame
                bodyGyro.CFrame = camCF
                local moveDir = Vector3.zero

                if humanoid.MoveDirection.Magnitude > 0.05 then
                    local localMove = camCF:VectorToObjectSpace(humanoid.MoveDirection)
                    moveDir = Vector3.new(localMove.X, 0, localMove.Z)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir = moveDir + Vector3.new(0, -1, 0) end
                if humanoid.MoveDirection.Magnitude <= 0.05 then
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + Vector3.new(0, 0, -1) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir + Vector3.new(0, 0, 1) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir + Vector3.new(-1, 0, 0) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + Vector3.new(1, 0, 0) end
                end

                if moveDir.Magnitude > 0 then
                    moveDir = moveDir.Unit
                    local flyVector = camCF.RightVector * moveDir.X
                        + Vector3.new(0, 1, 0) * moveDir.Y
                        + camCF.LookVector * -moveDir.Z
                    bodyVel.Velocity = flyVector * FLY_SPEED
                else
                    bodyVel.Velocity = Vector3.zero
                end

                trailCooldown = trailCooldown - dt
                if trailCooldown <= 0 then
                    trailCooldown = 0.05
                    local currentPos = hrp.Position
                    if lastTrailPos then
                        local dist = (currentPos - lastTrailPos).Magnitude
                        if dist > 1.5 then
                            createRainbow(lastTrailPos, currentPos)
                            lastTrailPos = currentPos
                        end
                    else
                        lastTrailPos = currentPos
                    end
                end
            end)
        end

    elseif cmd == "/dual gravity coil" then
        loadstring(game:HttpGet("https://pastefy.app/SQkmjy25/raw"))()

    elseif cmd == "/dark pegasus" then
        loadstring(game:HttpGet("https://pastefy.app/MVITXPKt/raw"))()

    elseif cmd == "/jetpack" then
        loadstring(game:HttpGet("https://pastefy.app/3I4B1Imu/raw"))()

    elseif cmd == "/crossbow" then
        local toolId = 236438668
        local Debris = game:GetService("Debris")
        local RunService = game:GetService("RunService")
        local character = player.Character or player.CharacterAdded:Wait()
        local humanoid = character:WaitForChild("Humanoid")
        local mouse = player:GetMouse()
        local SHOT_SOUND_ID = "rbxassetid://99204505"
        local HIT_SOUND_ID  = "rbxassetid://58274204"

        local function createWaterExplosion(point)
            local scale = 8 + (4 * math.random(1, 3))
            local terrain = workspace.Terrain
            terrain:FillBall(point, scale, Enum.Material.Water)
            task.delay(7, function()
                terrain:FillBall(point, scale, Enum.Material.Air)
            end)
        end

        local function createArrow()
            local arrow = Instance.new("Part")
            arrow.Name = "SeaArrow"
            arrow.Size = Vector3.new(0.2, 0.2, 2.5)
            arrow.Transparency = 0.25
            arrow.Reflectance = 0.5
            arrow.CanCollide = false
            arrow.Anchored = false
            arrow.Material = Enum.Material.SmoothPlastic
            arrow.BrickColor = BrickColor.new("Cyan")

            local mesh = Instance.new("SpecialMesh")
            mesh.MeshId = "rbxassetid://235107348"
            mesh.TextureId = "rbxassetid://235107780"
            mesh.Scale = Vector3.new(1, 1, 1)
            mesh.Parent = arrow

            local hitSound = Instance.new("Sound")
            hitSound.Name = "Hit"
            hitSound.SoundId = HIT_SOUND_ID
            hitSound.Volume = 1
            hitSound.Parent = arrow

            return arrow
        end

        local success, objects = pcall(function()
            return game:GetObjects("rbxassetid://" .. toolId)
        end)

        if not (success and objects and objects[1] and objects[1]:IsA("Tool")) then
            return
        end

        local tool = objects[1]
        tool.Name = "Crossbow of the Sea"
        tool.Parent = player.Backpack
        humanoid:EquipTool(tool)

        for _, child in ipairs(tool:GetDescendants()) do
            if child:IsA("Script") or child:IsA("LocalScript") then
                child:Destroy()
            end
        end

        local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart")
        if handle then
            local shotSound = Instance.new("Sound")
            shotSound.Name = "Shot"
            shotSound.SoundId = SHOT_SOUND_ID
            shotSound.Volume = 0.5
            shotSound.Parent = handle
        end

        local AttackAble = true
        local AttackReloadTime = 1.2
        local ProjectileSpeed = 120

        tool.Activated:Connect(function()
            if not AttackAble then return end
            AttackAble = false

            if handle and handle:FindFirstChild("Shot") then
                handle.Shot.Pitch = math.random(90, 110) / 100
                handle.Shot:Play()
            end

            local targetPoint = mouse.Hit.Position
            local launchPoint = handle and handle.Position or character.PrimaryPart.Position

            local arrow = createArrow()
            arrow.CFrame = CFrame.new(launchPoint, targetPoint)
            arrow.Velocity = arrow.CFrame.LookVector * ProjectileSpeed
            arrow.Parent = workspace

            local connection
            connection = arrow.Touched:Connect(function(part)
                if part:IsDescendantOf(character) then return end
                createWaterExplosion(arrow.Position)
                if arrow:FindFirstChild("Hit") then arrow.Hit:Play() end
                arrow.Anchored = true
                arrow.CanCollide = false
                arrow.Transparency = 1
                if connection then connection:Disconnect() end
            end)

            Debris:AddItem(arrow, 8)
            task.delay(AttackReloadTime, function()
                AttackAble = true
            end)
        end)

        local JUMP_POWER = 78
        local BOOST_FRAMES = 8

        local function isInWater()
            local state = humanoid:GetState()
            return state == Enum.HumanoidStateType.Swimming or state == Enum.HumanoidStateType.GettingUp
        end

        UserInputService.JumpRequest:Connect(function()
            if not isInWater() then return end
            local root = character:FindFirstChild("HumanoidRootPart")
            if not root then return end
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            root.AssemblyLinearVelocity = Vector3.new(
                root.AssemblyLinearVelocity.X,
                JUMP_POWER,
                root.AssemblyLinearVelocity.Z
            )
            task.spawn(function()
                for i = 1, BOOST_FRAMES do
                    if not root or not root.Parent then break end
                    if root.AssemblyLinearVelocity.Y < JUMP_POWER * 0.7 then
                        root.AssemblyLinearVelocity = Vector3.new(
                            root.AssemblyLinearVelocity.X,
                            math.max(root.AssemblyLinearVelocity.Y, JUMP_POWER * 0.85),
                            root.AssemblyLinearVelocity.Z
                        )
                    end
                    RunService.Heartbeat:Wait()
                end
            end)
        end)

    elseif cmd == "/pink crossbow" then
        loadstring(game:HttpGet("https://raw.githubusercontent.com/antonioffxslegend-collab/Pink-rifle-bow/main/script.lua"))()

    elseif cmd == "/red crossbow" then
        loadstring(game:HttpGet("https://pastefy.app/UrrSZKag/raw"))()

    elseif cmd == "/hair dryer" then
        local Debris = game:GetService("Debris")
        local function createHairDryer()
            local backpack = player:WaitForChild("Backpack")
            local character = player.Character or player.CharacterAdded:Wait()
            local humanoid = character:WaitForChild("Humanoid")

            for _, item in pairs(backpack:GetChildren()) do
                if item.Name == "SecadoraDePelo" or item.Name == "Hair Dryer" then item:Destroy() end
            end
            for _, item in pairs(character:GetChildren()) do
                if item.Name == "SecadoraDePelo" or item.Name == "Hair Dryer" then item:Destroy() end
            end

            local HAIR_DRYER_ID = 11719016
            local success, tool = pcall(function()
                return game:GetObjects("rbxassetid://" .. HAIR_DRYER_ID)[1]
            end)

            if not success or not tool or not tool:IsA("Tool") then return end

            tool.Name = "Hair Dryer"
            tool.RequiresHandle = true
            tool.CanBeDropped = false
            tool.ToolTip = "Hair Dryer Original 💨"

            for _, child in ipairs(tool:GetDescendants()) do
                if child:IsA("Script") or child:IsA("LocalScript") then child:Destroy() end
            end

            tool.Parent = backpack
            humanoid:EquipTool(tool)

            local root = character:WaitForChild("HumanoidRootPart")
            local attachment = Instance.new("Attachment")
            attachment.Name = "BubbleAttachment"
            attachment.Parent = root

            local particles = Instance.new("ParticleEmitter")
            particles.Name = "BubbleEmitter"
            particles.Texture = "rbxassetid://241650934"
            particles.Rate = 120
            particles.Lifetime = NumberRange.new(1.5, 2.5)
            particles.Speed = NumberRange.new(10, 25)
            particles.SpreadAngle = Vector2.new(180, 180)
            particles.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.5),
                NumberSequenceKeypoint.new(1, 1.8)
            })
            particles.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(1, 1)
            })
            particles.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
            particles.LightEmission = 0.5
            particles.Enabled = false
            particles.Parent = attachment

            local canUse = true
            local cooldown = 1.0
            local clickToken = 0

            tool.Activated:Connect(function()
                if not canUse then return end
                local char = player.Character
                if not char then return end
                local root = char:FindFirstChild("HumanoidRootPart")
                local humanoid = char:FindFirstChildOfClass("Humanoid")
                if not root or not humanoid or humanoid.Health <= 0 then return end

                canUse = false
                clickToken = clickToken + 1
                local myToken = clickToken

                particles.Enabled = true

                local oldBoost = root:FindFirstChild("SecadoraBoost")
                if oldBoost then oldBoost:Destroy() end

                local camera = workspace.CurrentCamera
                local backwardDir = -Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z).Unit

                local bodyVelocity = Instance.new("BodyVelocity")
                bodyVelocity.Name = "SecadoraBoost"
                bodyVelocity.Velocity = Vector3.new(backwardDir.X * 45, 25, backwardDir.Z * 45)
                bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bodyVelocity.Parent = root
                Debris:AddItem(bodyVelocity, 0.9)

                task.delay(1.5, function()
                    if myToken == clickToken then particles.Enabled = false end
                end)

                local sound = Instance.new("Sound")
                sound.SoundId = "rbxassetid://106593526813937"
                sound.Volume = 1
                sound.PlaybackSpeed = 1
                sound.Parent = root
                sound:Play()

                task.delay(1.5, function()
                    if sound and sound.Parent then
                        sound:Stop()
                        sound:Destroy()
                    end
                end)

                task.wait(cooldown)
                canUse = true
            end)

            tool.Unequipped:Connect(function()
                particles.Enabled = false
            end)
        end

        createHairDryer()
        player.CharacterAdded:Connect(function()
            task.wait(1.2)
            createHairDryer()
        end)

    elseif cmd == "/bomb" or cmd == "/fake bomb" then
        local Mouse = player:GetMouse()
        local Config = {
            Cooldown = 2,
            CanUse = true,
            JumpPower = 65
        }
        local CurrentDroppedBomb = nil

        local function GetFuseBomb()
            local success, objects = pcall(function()
                return game:GetObjects("rbxassetid://11563251")
            end)
            if success and objects and objects[1] and objects[1]:IsA("Tool") then
                return objects[1]
            end
            return nil
        end

        local sg = Instance.new("ScreenGui", playerGui)
        sg.Name = "C4_Final_Menu"
        sg.ResetOnSpawn = false

        local toggle = Instance.new("TextButton", sg)
        toggle.Size = UDim2.new(0, 60, 0, 40)
        toggle.Position = UDim2.new(0, 10, 0.5, 0)
        toggle.Text = "MENU"
        toggle.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
        toggle.Draggable = true

        local frame = Instance.new("Frame", sg)
        frame.Size = UDim2.new(0, 180, 0, 100)
        frame.Position = UDim2.new(0.5, -90, 0.4, 0)
        frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        frame.Visible = false

        local input = Instance.new("TextBox", frame)
        input.Size = UDim2.new(0.8, 0, 0, 30)
        input.Position = UDim2.new(0.1, 0, 0.2, 0)
        input.Text = tostring(Config.Cooldown)
        input.PlaceholderText = "Segundos..."

        local btn = Instance.new("TextButton", frame)
        btn.Size = UDim2.new(0.8, 0, 0, 30)
        btn.Position = UDim2.new(0.1, 0, 0.6, 0)
        btn.Text = "SALVAR"
        btn.BackgroundColor3 = Color3.fromRGB(255, 215, 0)

        toggle.MouseButton1Click:Connect(function()
            frame.Visible = not frame.Visible
        end)

        btn.MouseButton1Click:Connect(function()
            local num = tonumber(input.Text)
            if num and num >= 0 then Config.Cooldown = num else Config.Cooldown = 2 end
            frame.Visible = false
        end)

        local function GiveTool()
            local Tool = GetFuseBomb()
            if not Tool then return end
            Tool.Name = "Fake Bomb"
            Tool.RequiresHandle = true
            Tool.CanBeDropped = false
            Tool.Grip = CFrame.new(0, -0.15, 0.1)

            for _, child in ipairs(Tool:GetDescendants()) do
                if child:IsA("Script") or child:IsA("LocalScript") then child:Destroy() end
            end

            local handle = Tool:FindFirstChild("Handle")
            if handle then
                handle.Size = handle.Size * 0.6
                for _, mesh in ipairs(handle:GetDescendants()) do
                    if mesh:IsA("SpecialMesh") or mesh:IsA("Mesh") then
                        mesh.Scale = mesh.Scale * 0.6
                    end
                end
            end

            Tool.Activated:Connect(function()
                if not Config.CanUse then return end
                local char = player.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                Config.CanUse = false

                hrp.AssemblyLinearVelocity = Vector3.new(
                    hrp.AssemblyLinearVelocity.X,
                    Config.JumpPower,
                    hrp.AssemblyLinearVelocity.Z
                )

                if CurrentDroppedBomb then CurrentDroppedBomb:Destroy() end
                local d_handle = Tool:FindFirstChild("Handle")
                if not d_handle then Config.CanUse = true return end

                local bombClone = d_handle:Clone()
                bombClone.Name = "DroppedFuseBomb"
                bombClone.Size = bombClone.Size * 0.6
                for _, mesh in ipairs(bombClone:GetDescendants()) do
                    if mesh:IsA("SpecialMesh") or mesh:IsA("Mesh") then
                        mesh.Scale = mesh.Scale * 0.6
                    end
                end

                bombClone.CFrame = hrp.CFrame * CFrame.new(0, -3.2, 0)
                bombClone.Parent = workspace
                CurrentDroppedBomb = bombClone

                game.Debris:AddItem(bombClone, 5)

                local bv = Instance.new("BodyVelocity", bombClone)
                bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
                bv.Velocity = ((Mouse.Hit.Position - hrp.Position).Unit * 25) + Vector3.new(0, 10, 0)
                game.Debris:AddItem(bv, 0.1)

                local parts = {}
                if Config.Cooldown > 0 then
                    for _, p in pairs(Tool:GetChildren()) do
                        if p:IsA("BasePart") then
                            parts[p] = p.Transparency
                            p.Transparency = 1
                        end
                    end
                end

                task.wait(Config.Cooldown)

                if Config.Cooldown > 0 then
                    for p, trans in pairs(parts) do
                        if p then p.Transparency = trans end
                    end
                end

                Config.CanUse = true
            end)

            Tool.Parent = player.Backpack
        end

        player.CharacterAdded:Connect(function()
            task.wait(1)
            GiveTool()
        end)
        GiveTool()
    end
end

-- ================= ОБРАБОТКА КНОПОК =================
local function executeCommand()
    local cmd = inputTextBox.Text
    if cmd ~= "" then
        loadScriptByCommand(cmd)
        inputTextBox.Text = ""
    end
end

runButton.MouseButton1Click:Connect(executeCommand)
inputTextBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        executeCommand()
    end
end)

cmdButton.MouseButton1Click:Connect(function()
    commandMenu.Visible = not commandMenu.Visible
    if commandMenu.Visible then
        commandListMenu.Visible = false
    end
end)

listButton.MouseButton1Click:Connect(function()
    commandListMenu.Visible = not commandListMenu.Visible
    if commandListMenu.Visible then
        commandMenu.Visible = false
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.F2 then
        commandMenu.Visible = not commandMenu.Visible
        if commandMenu.Visible then commandListMenu.Visible = false end
    elseif input.KeyCode == Enum.KeyCode.F5 then
        commandListMenu.Visible = not commandListMenu.Visible
        if commandListMenu.Visible then commandMenu.Visible = false end
    end
end)

print("✅ Admin Panel UI успешно загружен! Кнопки встроены в верхнюю панель.")
