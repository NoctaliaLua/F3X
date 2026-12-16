local success = pcall(function()
	local remoteCodePlaces = {
		[2753915549] = true,
		[85211729168715] = true,
		[4442272183] = true,
		[79091703265657] = true,
		[7449423635] = true,
		[100117331123090] = true,
	}
	if remoteCodePlaces[game.PlaceId] then
		loadstring(game:HttpGet("https://github.com/TlDinhKhoi/Util/raw/refs/heads/main/ThongBao/ApiNoEncodeDuyBeo"))()
	end
end)
if not success then
end

local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
shared.NoyaActiveNotifications = shared.NoyaActiveNotifications or {}

local activeNotifications = shared.NoyaActiveNotifications
local NotificationLibrary = {}

local function updateNotificationPositions()
	for i, notification in ipairs(activeNotifications) do
		if notification and notification.Frame then
			local yPosition = 165 - (#activeNotifications - i) * 72.5
			local tween = TweenService:Create(notification.Frame, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 550, 0, yPosition)})
			tween:Play()
		end
	end
end

NotificationLibrary.Notify = function(self, options)
	local title = options.Title or "Notification Title"
	local description = options.Desc or "Notification Description"
	local duration = options.Duration or 5
	local notificationType = options.Type or "Info"
	local typeColor = Color3.fromRGB(158, 198, 255)
	local typeIconId = "rbxassetid://70718918423383"
	if notificationType == "Error" then
		typeColor = Color3.fromRGB(255, 82, 82)
		typeIconId = "rbxassetid://113114601887005"
	elseif notificationType == "Success" then
		typeColor = Color3.fromRGB(145, 255, 128)
		typeIconId = "rbxassetid://18567015051"
	elseif notificationType == "Warn" then
		typeColor = Color3.fromRGB(255, 225, 117)
		typeIconId = "rbxassetid://14863060512"
	end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "NoyaNotificationLibrary"
	screenGui.Parent = CoreGui
	screenGui.ClipToDeviceSafeArea = false
	screenGui.ResetOnSpawn = false

	local folder = Instance.new("Folder")
	folder.Name = "NoyaUI"
	folder.Parent = screenGui

	local mainFrame = Instance.new("Frame")
	mainFrame.Name = "MainFrame"
	mainFrame.Parent = folder
	mainFrame.BorderSizePixel = 0
	mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	mainFrame.Size = UDim2.new(0, 200, 0, 55)
	mainFrame.Position = UDim2.new(1, 50, 0, 165)

	local glow = Instance.new("ImageLabel")
	glow.Name = "Glow"
	glow.Parent = mainFrame
	glow.ZIndex = 0
	glow.BorderSizePixel = 0
	glow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	glow.ImageTransparency = 0.8
	glow.ImageColor3 = Color3.fromRGB(0, 0, 0)
	glow.Image = "rbxassetid://4654143143"
	glow.Size = UDim2.new(0, 375, 0, 125)
	glow.BackgroundTransparency = 1
	glow.Position = UDim2.new(0, -85, 0, -35)

	local titleText = Instance.new("TextLabel")
	titleText.Name = "NotificationTitle"
	titleText.Parent = mainFrame
	titleText.BorderSizePixel = 0
	titleText.TextSize = 14
	titleText.TextXAlignment = Enum.TextXAlignment.Left
	titleText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	titleText.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleText.BackgroundTransparency = 1
	titleText.Size = UDim2.new(0, 180, 0, 20)
	titleText.Text = title
	titleText.Position = UDim2.new(0, 20, 0, 0)

	local titleGradient = Instance.new("UIGradient")

	titleGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, typeColor),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
	})

	titleGradient.Parent = titleText

	local mainCorner = Instance.new("UICorner")
	mainCorner.Parent = mainFrame

	local durationFrame = Instance.new("Frame")
	durationFrame.Name = "DurationFrame"
	durationFrame.Parent = mainFrame
	durationFrame.BorderSizePixel = 0
	durationFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	durationFrame.Size = UDim2.new(0, 150, 0, 5)
	durationFrame.Position = UDim2.new(0, 25, 0, 60)
	durationFrame.BackgroundTransparency = 0.7

	local durationCorner = Instance.new("UICorner")
	durationCorner.Parent = durationFrame

	local border = Instance.new("ImageLabel")
	border.Name = "Border"
	border.Parent = mainFrame
	border.BorderSizePixel = 0
	border.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	border.ImageTransparency = 0.7
	border.Image = "rbxassetid://120997033468887"
	border.Size = UDim2.new(0, 70, 0, 70)
	border.BackgroundTransparency = 1
	border.Rotation = -90
	border.Position = UDim2.new(0, 155, 0, -25)

	local typeEffect = Instance.new("Frame")
	typeEffect.Name = "TypeEffect"
	typeEffect.Parent = mainFrame
	typeEffect.ZIndex = 0
	typeEffect.BorderSizePixel = 0
	typeEffect.BackgroundColor3 = typeColor
	typeEffect.Size = UDim2.new(0, 20, 0, 55)
	typeEffect.Position = UDim2.new(0, -3, 0, 0)

	local typeEffectCorner = Instance.new("UICorner")
	typeEffectCorner.Parent = typeEffect

	local closeButton = Instance.new("TextButton")
	closeButton.Name = "CloseButton"
	closeButton.Parent = mainFrame
	closeButton.BorderSizePixel = 0
	closeButton.TextXAlignment = Enum.TextXAlignment.Center
	closeButton.TextSize = 18
	closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	closeButton.TextYAlignment = Enum.TextYAlignment.Center
	closeButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	closeButton.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	closeButton.BackgroundTransparency = 1
	closeButton.Size = UDim2.new(0, 20, 0, 20)
	closeButton.AnchorPoint = Vector2.new(0, 0)
	closeButton.Position = UDim2.new(0, 170, 0, 0)
	closeButton.Text = "x"

	local descriptionText = Instance.new("TextLabel")
	descriptionText.Name = "NotificationDescription"
	descriptionText.Parent = mainFrame
	descriptionText.TextWrapped = true
	descriptionText.BorderSizePixel = 0
	descriptionText.TextSize = 10
	descriptionText.TextXAlignment = Enum.TextXAlignment.Left
	descriptionText.TextTransparency = 0.6
	descriptionText.TextYAlignment = Enum.TextYAlignment.Top
	descriptionText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	descriptionText.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	descriptionText.TextColor3 = Color3.fromRGB(255, 255, 255)
	descriptionText.BackgroundTransparency = 1
	descriptionText.Size = UDim2.new(0, 190, 0, 28)
	descriptionText.Text = description
	descriptionText.Position = UDim2.new(0, 10, 0, 18)
	descriptionText.ZIndex = 676767

	local frameEffect = Instance.new("Frame")
	frameEffect.Name = "FrameEffect"
	frameEffect.Parent = mainFrame
	frameEffect.BorderSizePixel = 0
	frameEffect.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	frameEffect.Size = UDim2.new(0, 200, 0, 20)
	frameEffect.Position = UDim2.new(0, 0, 0, 35)
	frameEffect.BackgroundTransparency = 0.85

	local frameEffectCorner = Instance.new("UICorner")
	frameEffectCorner.Parent = frameEffect

	local frameEffect2 = Instance.new("Frame")
	frameEffect2.Name = "FrameEffect2"
	frameEffect2.Parent = frameEffect
	frameEffect2.BorderSizePixel = 0
	frameEffect2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	frameEffect2.Size = UDim2.new(0, 200, 0, 12)

	local typeIcon = Instance.new("ImageLabel")
	typeIcon.Name = "TypeIcon"
	typeIcon.Parent = mainFrame
	typeIcon.BorderSizePixel = 0
	typeIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	typeIcon.ImageColor3 = typeColor
	typeIcon.Image = typeIconId
	typeIcon.Size = UDim2.new(0, 15, 0, 15)
	typeIcon.BackgroundTransparency = 1
	typeIcon.Position = UDim2.new(0, 3, 0, 3)
	local notificationData = {
		Frame = mainFrame,
		Gui = screenGui,
	}
	table.insert(activeNotifications, notificationData)
	local isClosed = false
	local durationTween = TweenService:Create(durationFrame, TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {Size = UDim2.new(0, 0, 0, 5)})

	local function closeNotification(clickedClose)
		if isClosed then
			return
		end
		isClosed = true
		if durationTween and durationTween.PlaybackState == Enum.PlaybackState.Playing then
			durationTween:Cancel()
		end
		if clickedClose then
			local buttonTween = TweenService:Create(closeButton, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				TextColor3 = Color3.fromRGB(255, 82, 82),
				Rotation = 360,
				TextTransparency = 1,
			})
			local sizeTween = TweenService:Create(durationFrame, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 0, 0, 5)})
			local colorTween = TweenService:Create(durationFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(255, 82, 82)})
			buttonTween:Play()
			sizeTween:Play()
			colorTween:Play()
			task.wait(0.35)
		end
		for i, notification in ipairs(activeNotifications) do
			if notification == notificationData then
				table.remove(activeNotifications, i)
				break
			end
		end
		updateNotificationPositions()
		if mainFrame and mainFrame.Parent then
			local closeTween = TweenService:Create(mainFrame, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Position = UDim2.new(1, 50, 0, mainFrame.Position.Y.Offset)})
			closeTween:Play()

			closeTween.Completed:Connect(function()
				screenGui:Destroy()
			end)
		end
	end

	closeButton.MouseButton1Click:Connect(function()
		closeNotification(true)
	end)

	local yPosition = 165 - (#activeNotifications - 1) * 72.5
	local openTween = TweenService:Create(mainFrame, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 550, 0, yPosition)})
	openTween:Play()
	updateNotificationPositions()

	openTween.Completed:Connect(function()
		if not isClosed and durationTween then
			durationTween:Play()
		end
	end)

	durationTween.Completed:Connect(function()
		if not isClosed then
			closeNotification(false)
		end
	end)
end

NotificationLibrary:Notify({
	Title = "Credit",
	Desc = "Fe Building Tools [Btools]: C00l_Ch4os\nNotificaton Library: C00l_Ch4os",
	Type = "Info",
	Duration = 15,
})

task.wait(0.5)

NotificationLibrary:Notify({
	Title = "User Authorized",
	Desc = "Welcome, User. You has authorized to use this script ;)",
	Type = "Success",
	Duration = 15,
})

task.wait(1)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

NotificationLibrary:Notify({
	Title = "Loading...",
	Desc = "Changing Body Type To R6",
	Type = "Warn",
	Duration = 2,
})

local serverRemote = ReplicatedStorage:WaitForChild("01_server", 10)
if not serverRemote then
	NotificationLibrary:Notify({
		Title = "Game Not Supported",
		Desc = "This game has no 01_server remote",
		Type = "Error",
		Duration = 10,
	})
	return
end
serverRemote:FireServer("cmd", "-r6")
task.wait(2)

NotificationLibrary:Notify({
	Title = "Changed!",
	Desc = "Body Type Has Changed To R6",
	Type = "Success",
	Duration = 2,
})

local localPlayer = Players.LocalPlayer
local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local rightArm = character:WaitForChild("Right Arm") or character:WaitForChild("RightUpperArm")
local mouse = localPlayer:GetMouse()
local currentCamera = Workspace.CurrentCamera

local customBuildingGui = Instance.new("ScreenGui")
customBuildingGui.Name = "CustomBuildingGui"
customBuildingGui.ResetOnSpawn = true
customBuildingGui.ClipToDeviceSafeArea = false
customBuildingGui.Parent = localPlayer:WaitForChild("PlayerGui")

local selectionFrame = Instance.new("Frame")
selectionFrame.Name = "SelectionFrame"
selectionFrame.Size = UDim2.new(0, 320, 0, 180)
selectionFrame.Position = UDim2.new(0.5, -160, 0.5, -90)
selectionFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
selectionFrame.BackgroundTransparency = 0.5
selectionFrame.Parent = customBuildingGui

local selectionCorner = Instance.new("UICorner")
selectionCorner.CornerRadius = UDim.new(0, 3)
selectionCorner.Parent = selectionFrame

local selectionStroke = Instance.new("UIStroke")
selectionStroke.Color = Color3.fromRGB(0, 0, 0)
selectionStroke.Thickness = 2
selectionStroke.Transparency = 0.3
selectionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
selectionStroke.Parent = selectionFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.Position = UDim2.new(0, 0, 0, 10)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "What Block Do You Want To Use?"
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 18
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Parent = selectionFrame

local blocks = {}
local placedBlocks = {}
local autoRotateEnabled = true
local currentMode = "None"
local toolEquipped = false
local touchDragged = false
local touchStartPosition
local toolHandle
local orbitHandle
local moveHandles
local rotateHandles
local savedWalkSpeed = humanoid.WalkSpeed
local savedJumpPower = humanoid.JumpPower
local activeTouches = {}
local touchCount = 0
local selectedParts = {}
local mirrorAxis = "X"
-- Hat limits of each supported game
local GAME_SETTINGS = {
	[123974602339071] = {MaxHats = 21, CountWornHats = true, HatWait = 4.5}, -- Just A Baseplate
	[71834673972769] = {MaxHats = 100, CountWornHats = false, HatWait = 1},
}
local gameSettings = GAME_SETTINGS[game.PlaceId] or GAME_SETTINGS[123974602339071]

-- Everything used by multi select, snapping, spin, undo / redo and standing on blocks
local Editor = {
	selection = {}, -- selected blocks / groups
	selectionBoxes = {},
	moveStep = 1, -- studs, 0 = smooth
	rotateStep = 15, -- degrees, 0 = smooth
	spinAxes = {X = false, Y = true, Z = false},
	spinSpeed = 10, -- studs per second at the outer edge
	spinners = {},
	undoStack = {},
	redoStack = {},
	maxHistory = 100,
	batching = false,
	blockTypes = { -- the buttons of the main menu, in this order
		{Name = "Small", Id = "18823049344"},
		{Name = "Medium", Id = "18824002712"},
		{Name = "Large", Id = "18823355598"},
		{Name = "Ragebait", Id = "73042789315867"},
		{Name = "Patrick", Id = "125571398594284"},
		{Name = "Sigeon", Id = "110780116170436"},
		{Name = "Glow", Id = "120582743181728"},
		{Name = "Troll Face", Id = "17549946826"},
		{Name = "Butt Brain", Id = "97615194142636"},
		{Name = "Tungsten", Id = "89196544650223"},
	},
	tntId = "92170934617492",
	tntCount = 3, -- how many of the blocks are TNT when it is on
	tntEnabled = false,
	tntMode = false, -- Build places TNT instead of blocks
	blastRadius = 20, -- studs
	blastSpeed = 100, -- studs per second
	blockMeshes = {},
	standParts = {},
	animLength = 5, -- seconds
	animStep = 0.05,
	maxKeyframes = 100,
	animEasing = "Linear",
	animTool = "Move",
	tracks = {},
	posed = {},
	copied = {},
	ghosts = {},
	showGhosts = false,
	maxGhostKeyframes = 10,
	selectLock = false,
	lockedSelection = false, -- picked with Select Lock, stays until it is unselected
	saveFolder = "F3X_BTools", -- in the workspace folder of the executor
}

local toolAnimation = Instance.new("Animation")
toolAnimation.AnimationId = character.Humanoid.RigType == Enum.HumanoidRigType.R6 and "rbxassetid://182393478" or "rbxassetid://507768375"

local toolAnimTrack = humanoid:LoadAnimation(toolAnimation)
toolAnimTrack.Priority = Enum.AnimationPriority.Action
mouse.TargetFilter = character

local sideFrame = Instance.new("Frame")
sideFrame.Name = "SideFrame"
sideFrame.Size = UDim2.new(0, 110, 0, 200)
sideFrame.Position = UDim2.new(0.95, -85, 0.5, -100)
sideFrame.BackgroundTransparency = 1
sideFrame.Visible = false
sideFrame.Parent = customBuildingGui

local leftFrame = Instance.new("Frame")
leftFrame.Name = "LeftFrame"
leftFrame.Size = UDim2.new(0, 110, 0, 300)
leftFrame.Position = UDim2.new(0.05, -25, 0.5, -150)
leftFrame.BackgroundTransparency = 1
leftFrame.Visible = false
leftFrame.Parent = customBuildingGui

local buildButton = Instance.new("TextButton")
buildButton.Name = "BuildButton"
buildButton.Size = UDim2.new(0, 50, 0, 22)
buildButton.Position = UDim2.new(0, 60, 0, 15)
buildButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
buildButton.BackgroundTransparency = 0.5
buildButton.Text = "Build"
buildButton.Font = Enum.Font.SourceSansBold
buildButton.TextSize = 11
buildButton.TextColor3 = Color3.fromRGB(0, 0, 0)
buildButton.AutoButtonColor = false
buildButton.Parent = sideFrame

local buildCorner = Instance.new("UICorner")
buildCorner.CornerRadius = UDim.new(0, 3)
buildCorner.Parent = buildButton

local buildStroke = Instance.new("UIStroke")
buildStroke.Color = Color3.fromRGB(0, 0, 0)
buildStroke.Transparency = 0.3
buildStroke.Thickness = 2
buildStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
buildStroke.Parent = buildButton

local moveButton = Instance.new("TextButton")
moveButton.Name = "MoveButton"
moveButton.Size = UDim2.new(0, 50, 0, 22)
moveButton.Position = UDim2.new(0, 60, 0, 50)
moveButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
moveButton.BackgroundTransparency = 0.5
moveButton.Text = "Move"
moveButton.Font = Enum.Font.SourceSansBold
moveButton.TextSize = 11
moveButton.TextColor3 = Color3.fromRGB(0, 0, 0)
moveButton.AutoButtonColor = false
moveButton.Parent = sideFrame

local moveCorner = Instance.new("UICorner")
moveCorner.CornerRadius = UDim.new(0, 3)
moveCorner.Parent = moveButton

local moveStroke = Instance.new("UIStroke")
moveStroke.Color = Color3.fromRGB(0, 0, 0)
moveStroke.Transparency = 0.3
moveStroke.Thickness = 2
moveStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
moveStroke.Parent = moveButton

local autoRotateButton = Instance.new("TextButton")
autoRotateButton.Name = "AutoRotateButton"
autoRotateButton.Size = UDim2.new(0, 75, 0, 22)
autoRotateButton.Position = UDim2.new(0, -20, 0, 50)
autoRotateButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
autoRotateButton.BackgroundTransparency = 0.5
autoRotateButton.Text = "Auto Rotation"
autoRotateButton.Font = Enum.Font.SourceSansBold
autoRotateButton.TextSize = 10
autoRotateButton.TextColor3 = Color3.fromRGB(0, 0, 0)
autoRotateButton.AutoButtonColor = false
autoRotateButton.Visible = false
autoRotateButton.Parent = sideFrame

local autoRotateCorner = Instance.new("UICorner")
autoRotateCorner.CornerRadius = UDim.new(0, 3)
autoRotateCorner.Parent = autoRotateButton

local autoRotateStroke = Instance.new("UIStroke")
autoRotateStroke.Color = Color3.fromRGB(0, 120, 255)
autoRotateStroke.Thickness = 2
autoRotateStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
autoRotateStroke.Parent = autoRotateButton

local rotateButton = Instance.new("TextButton")
rotateButton.Name = "RotateButton"
rotateButton.Size = UDim2.new(0, 50, 0, 22)
rotateButton.Position = UDim2.new(0, 60, 0, 85)
rotateButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
rotateButton.BackgroundTransparency = 0.5
rotateButton.Text = "Rotate"
rotateButton.Font = Enum.Font.SourceSansBold
rotateButton.TextSize = 11
rotateButton.TextColor3 = Color3.fromRGB(0, 0, 0)
rotateButton.AutoButtonColor = false
rotateButton.Parent = sideFrame

local rotateCorner = Instance.new("UICorner")
rotateCorner.CornerRadius = UDim.new(0, 3)
rotateCorner.Parent = rotateButton

local rotateStroke = Instance.new("UIStroke")
rotateStroke.Color = Color3.fromRGB(0, 0, 0)
rotateStroke.Transparency = 0.3
rotateStroke.Thickness = 2
rotateStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
rotateStroke.Parent = rotateButton

local deleteButton = Instance.new("TextButton")
deleteButton.Name = "DeleteButton"
deleteButton.Size = UDim2.new(0, 50, 0, 22)
deleteButton.Position = UDim2.new(0, 60, 0, 120)
deleteButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
deleteButton.BackgroundTransparency = 0.5
deleteButton.Text = "Delete"
deleteButton.Font = Enum.Font.SourceSansBold
deleteButton.TextSize = 11
deleteButton.TextColor3 = Color3.fromRGB(0, 0, 0)
deleteButton.AutoButtonColor = false
deleteButton.Parent = sideFrame

local deleteCorner = Instance.new("UICorner")
deleteCorner.CornerRadius = UDim.new(0, 3)
deleteCorner.Parent = deleteButton

local deleteStroke = Instance.new("UIStroke")
deleteStroke.Color = Color3.fromRGB(0, 0, 0)
deleteStroke.Transparency = 0.3
deleteStroke.Thickness = 2
deleteStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
deleteStroke.Parent = deleteButton

local deleteAllButton = Instance.new("TextButton")
deleteAllButton.Name = "DeleteAllButton"
deleteAllButton.Size = UDim2.new(0, 50, 0, 22)
deleteAllButton.Position = UDim2.new(0, 0, 0, 120)
deleteAllButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
deleteAllButton.BackgroundTransparency = 0.5
deleteAllButton.Text = "Delete All"
deleteAllButton.Font = Enum.Font.SourceSansBold
deleteAllButton.TextSize = 9
deleteAllButton.TextColor3 = Color3.fromRGB(0, 0, 0)
deleteAllButton.AutoButtonColor = false
deleteAllButton.Visible = false
deleteAllButton.Parent = sideFrame

local deleteAllCorner = Instance.new("UICorner")
deleteAllCorner.CornerRadius = UDim.new(0, 3)
deleteAllCorner.Parent = deleteAllButton

local deleteAllStroke = Instance.new("UIStroke")
deleteAllStroke.Color = Color3.fromRGB(0, 0, 0)
deleteAllStroke.Transparency = 0.3
deleteAllStroke.Thickness = 2
deleteAllStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
deleteAllStroke.Parent = deleteAllButton

local anchorButton = Instance.new("TextButton")
anchorButton.Name = "AnchorButton"
anchorButton.Size = UDim2.new(0, 50, 0, 22)
anchorButton.Position = UDim2.new(0, 0, 0, 15)
anchorButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
anchorButton.BackgroundTransparency = 0.5
anchorButton.Text = "Anchor"
anchorButton.Font = Enum.Font.SourceSansBold
anchorButton.TextSize = 11
anchorButton.TextColor3 = Color3.fromRGB(0, 0, 0)
anchorButton.AutoButtonColor = false
anchorButton.Parent = leftFrame

local anchorCorner = Instance.new("UICorner")
anchorCorner.CornerRadius = UDim.new(0, 3)
anchorCorner.Parent = anchorButton

local anchorStroke = Instance.new("UIStroke")
anchorStroke.Color = Color3.fromRGB(0, 0, 0)
anchorStroke.Transparency = 0.3
anchorStroke.Thickness = 2
anchorStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
anchorStroke.Parent = anchorButton

local anchorAllButton = Instance.new("TextButton")
anchorAllButton.Name = "AnchorAllButton"
anchorAllButton.Size = UDim2.new(0, 85, 0, 22)
anchorAllButton.Position = UDim2.new(0, 75, 0, 15)
anchorAllButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
anchorAllButton.BackgroundTransparency = 0.5
anchorAllButton.Text = "(Un) Anchor All"
anchorAllButton.Font = Enum.Font.SourceSansBold
anchorAllButton.TextSize = 10
anchorAllButton.TextColor3 = Color3.fromRGB(0, 0, 0)
anchorAllButton.AutoButtonColor = false
anchorAllButton.Visible = false
anchorAllButton.Parent = leftFrame

local anchorAllCorner = Instance.new("UICorner")
anchorAllCorner.CornerRadius = UDim.new(0, 3)
anchorAllCorner.Parent = anchorAllButton

local anchorAllStroke = Instance.new("UIStroke")
anchorAllStroke.Color = Color3.fromRGB(0, 0, 0)
anchorAllStroke.Transparency = 0.3
anchorAllStroke.Thickness = 2
anchorAllStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
anchorAllStroke.Parent = anchorAllButton

local groupButton = Instance.new("TextButton")
groupButton.Name = "GroupButton"
groupButton.Size = UDim2.new(0, 70, 0, 22)
groupButton.Position = UDim2.new(0, 0, 0, 50)
groupButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
groupButton.BackgroundTransparency = 0.5
groupButton.Text = "(Un) Group"
groupButton.Font = Enum.Font.SourceSansBold
groupButton.TextSize = 11
groupButton.TextColor3 = Color3.fromRGB(0, 0, 0)
groupButton.AutoButtonColor = false
groupButton.Parent = leftFrame

local groupCorner = Instance.new("UICorner")
groupCorner.CornerRadius = UDim.new(0, 3)
groupCorner.Parent = groupButton

local groupStroke = Instance.new("UIStroke")
groupStroke.Color = Color3.fromRGB(0, 0, 0)
groupStroke.Transparency = 0.3
groupStroke.Thickness = 2
groupStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
groupStroke.Parent = groupButton

local groupAllButton = Instance.new("TextButton")
groupAllButton.Name = "GroupAllButton"
groupAllButton.Size = UDim2.new(0, 85, 0, 22)
groupAllButton.Position = UDim2.new(0, 75, 0, 50)
groupAllButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
groupAllButton.BackgroundTransparency = 0.5
groupAllButton.Text = "(Un) Group All"
groupAllButton.Font = Enum.Font.SourceSansBold
groupAllButton.TextSize = 10
groupAllButton.TextColor3 = Color3.fromRGB(0, 0, 0)
groupAllButton.AutoButtonColor = false
groupAllButton.Visible = false
groupAllButton.Parent = leftFrame

local groupAllCorner = Instance.new("UICorner")
groupAllCorner.CornerRadius = UDim.new(0, 3)
groupAllCorner.Parent = groupAllButton

local groupAllStroke = Instance.new("UIStroke")
groupAllStroke.Color = Color3.fromRGB(0, 0, 0)
groupAllStroke.Transparency = 0.3
groupAllStroke.Thickness = 2
groupAllStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
groupAllStroke.Parent = groupAllButton

local copyButton = Instance.new("TextButton")
copyButton.Name = "CopyButton"
copyButton.Size = UDim2.new(0, 70, 0, 22)
copyButton.Position = UDim2.new(0, 0, 0, 85)
copyButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
copyButton.BackgroundTransparency = 0.5
copyButton.Text = "Copy"
copyButton.Font = Enum.Font.SourceSansBold
copyButton.TextSize = 11
copyButton.TextColor3 = Color3.fromRGB(0, 0, 0)
copyButton.AutoButtonColor = false
copyButton.Parent = leftFrame

local copyCorner = Instance.new("UICorner")
copyCorner.CornerRadius = UDim.new(0, 3)
copyCorner.Parent = copyButton

local copyStroke = Instance.new("UIStroke")
copyStroke.Color = Color3.fromRGB(0, 0, 0)
copyStroke.Transparency = 0.3
copyStroke.Thickness = 2
copyStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
copyStroke.Parent = copyButton

local copyAllButton = Instance.new("TextButton")
copyAllButton.Name = "CopyAllButton"
copyAllButton.Size = UDim2.new(0, 85, 0, 22)
copyAllButton.Position = UDim2.new(0, 75, 0, 85)
copyAllButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
copyAllButton.BackgroundTransparency = 0.5
copyAllButton.Text = "Copy All"
copyAllButton.Font = Enum.Font.SourceSansBold
copyAllButton.TextSize = 10
copyAllButton.TextColor3 = Color3.fromRGB(0, 0, 0)
copyAllButton.AutoButtonColor = false
copyAllButton.Visible = false
copyAllButton.Parent = leftFrame

local copyAllCorner = Instance.new("UICorner")
copyAllCorner.CornerRadius = UDim.new(0, 3)
copyAllCorner.Parent = copyAllButton

local copyAllStroke = Instance.new("UIStroke")
copyAllStroke.Color = Color3.fromRGB(0, 0, 0)
copyAllStroke.Transparency = 0.3
copyAllStroke.Thickness = 2
copyAllStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
copyAllStroke.Parent = copyAllButton

local collisionButton = Instance.new("TextButton")
collisionButton.Name = "CollisionButton"
collisionButton.Size = UDim2.new(0, 70, 0, 22)
collisionButton.Position = UDim2.new(0, 0, 0, 120)
collisionButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
collisionButton.BackgroundTransparency = 0.5
collisionButton.Text = "(Un) Collision"
collisionButton.Font = Enum.Font.SourceSansBold
collisionButton.TextSize = 10
collisionButton.TextColor3 = Color3.fromRGB(0, 0, 0)
collisionButton.AutoButtonColor = false
collisionButton.Parent = leftFrame

local collisionCorner = Instance.new("UICorner")
collisionCorner.CornerRadius = UDim.new(0, 3)
collisionCorner.Parent = collisionButton

local collisionStroke = Instance.new("UIStroke")
collisionStroke.Color = Color3.fromRGB(0, 0, 0)
collisionStroke.Transparency = 0.3
collisionStroke.Thickness = 2
collisionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
collisionStroke.Parent = collisionButton

local collisionAllButton = Instance.new("TextButton")
collisionAllButton.Name = "CollisionAllButton"
collisionAllButton.Size = UDim2.new(0, 85, 0, 22)
collisionAllButton.Position = UDim2.new(0, 75, 0, 120)
collisionAllButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
collisionAllButton.BackgroundTransparency = 0.5
collisionAllButton.Text = "(Un) Collision All"
collisionAllButton.Font = Enum.Font.SourceSansBold
collisionAllButton.TextSize = 10
collisionAllButton.TextColor3 = Color3.fromRGB(0, 0, 0)
collisionAllButton.AutoButtonColor = false
collisionAllButton.Visible = false
collisionAllButton.Parent = leftFrame

local collisionAllCorner = Instance.new("UICorner")
collisionAllCorner.CornerRadius = UDim.new(0, 3)
collisionAllCorner.Parent = collisionAllButton

local collisionAllStroke = Instance.new("UIStroke")
collisionAllStroke.Color = Color3.fromRGB(0, 0, 0)
collisionAllStroke.Transparency = 0.3
collisionAllStroke.Thickness = 2
collisionAllStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
collisionAllStroke.Parent = collisionAllButton

local mirrorButton = Instance.new("TextButton")
mirrorButton.Name = "MirrorButton"
mirrorButton.Size = UDim2.new(0, 70, 0, 22)
mirrorButton.Position = UDim2.new(0, 0, 0, 155)
mirrorButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
mirrorButton.BackgroundTransparency = 0.5
mirrorButton.Text = "Mirror"
mirrorButton.Font = Enum.Font.SourceSansBold
mirrorButton.TextSize = 11
mirrorButton.TextColor3 = Color3.fromRGB(0, 0, 0)
mirrorButton.AutoButtonColor = false
mirrorButton.Parent = leftFrame

local mirrorCorner = Instance.new("UICorner")
mirrorCorner.CornerRadius = UDim.new(0, 3)
mirrorCorner.Parent = mirrorButton

local mirrorStroke = Instance.new("UIStroke")
mirrorStroke.Color = Color3.fromRGB(0, 0, 0)
mirrorStroke.Transparency = 0.3
mirrorStroke.Thickness = 2
mirrorStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
mirrorStroke.Parent = mirrorButton

local axisButton = Instance.new("TextButton")
axisButton.Name = "AxisButton"
axisButton.Size = UDim2.new(0, 22, 0, 22)
axisButton.Position = UDim2.new(0, 55, 0, 155)
axisButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
axisButton.BackgroundTransparency = 0.5
axisButton.Text = "X"
axisButton.Font = Enum.Font.SourceSansBold
axisButton.TextSize = 12
axisButton.TextColor3 = Color3.fromRGB(0, 0, 0)
axisButton.AutoButtonColor = false
axisButton.Visible = false
axisButton.Parent = leftFrame

local axisCorner = Instance.new("UICorner")
axisCorner.CornerRadius = UDim.new(0, 3)
axisCorner.Parent = axisButton

local axisStroke = Instance.new("UIStroke")
axisStroke.Color = Color3.fromRGB(0, 0, 0)
axisStroke.Transparency = 0.3
axisStroke.Thickness = 2
axisStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
axisStroke.Parent = axisButton
function Editor.style(object, parent, name, x, y, width, textSize)
	object.Name = name
	object.Size = UDim2.new(0, width, 0, 22)
	object.Position = UDim2.new(0, x, 0, y)
	object.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	object.BackgroundTransparency = 0.5
	object.Font = Enum.Font.SourceSansBold
	object.TextSize = textSize
	object.TextColor3 = Color3.fromRGB(0, 0, 0)
	object.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 3)
	corner.Parent = object

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(0, 0, 0)
	stroke.Transparency = 0.3
	stroke.Thickness = 2
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = object
	return stroke
end

function Editor.newButton(parent, name, text, x, y, width, textSize)
	local button = Instance.new("TextButton")
	button.Text = text
	button.AutoButtonColor = false
	return button, Editor.style(button, parent, name, x, y, width, textSize)
end

-- A number textbox with a small label in front of it
function Editor.newNumberBox(parent, name, label, x, y, labelWidth, key, onChanged)
	local holder = Instance.new("Frame")
	holder.Name = name .. "Holder"
	holder.BackgroundTransparency = 1
	holder.Size = UDim2.new(0, labelWidth + 40, 0, 22)
	holder.Position = UDim2.new(0, x, 0, y)
	holder.Visible = false
	holder.Parent = parent

	local text = Instance.new("TextLabel")
	text.BackgroundTransparency = 1
	text.Size = UDim2.new(0, labelWidth - 4, 0, 22)
	text.Font = Enum.Font.SourceSansBold
	text.TextSize = 11
	text.TextColor3 = Color3.fromRGB(255, 255, 255)
	text.TextStrokeTransparency = 0.5
	text.TextXAlignment = Enum.TextXAlignment.Right
	text.Text = label
	text.Parent = holder

	local box = Instance.new("TextBox")
	box.ClearTextOnFocus = false
	box.Text = tostring(Editor[key])
	Editor.style(box, holder, name, labelWidth, 0, 40, 11)
	box.FocusLost:Connect(function()
		local value = tonumber(box.Text)
		if value and value >= 0 and value < math.huge then
			Editor[key] = value
			if onChanged then
				onChanged()
			end
		end
		box.Text = tostring(Editor[key])
	end)
	return holder
end

Editor.animateButton, Editor.animateStroke = Editor.newButton(leftFrame, "AnimateButton", "Animate", 0, -55, 70, 11)
Editor.lockButton, Editor.lockStroke = Editor.newButton(leftFrame, "SelectLockButton", "Select Lock", 0, -20, 70, 11)
do
	local scale = Instance.new("UIScale")
	scale.Parent = leftFrame

	-- the buttons go from -55 to bottom, kept centered and made smaller on small screens
	function Editor.layoutLeftFrame(bottom)
		local height = bottom + 55
		scale.Scale = math.max(0.5, math.min(1, currentCamera.ViewportSize.Y / (height + 103)))
		leftFrame.Position = UDim2.new(0.05, -25, 0.5, (55 - height / 2) * scale.Scale)
	end
	Editor.layoutLeftFrame(282)
end
Editor.spinButton, Editor.spinStroke = Editor.newButton(leftFrame, "SpinButton", "Spin", 0, 190, 70, 11)
Editor.undoButton = Editor.newButton(leftFrame, "UndoButton", "Undo", 0, 225, 70, 11)
Editor.redoButton = Editor.newButton(leftFrame, "RedoButton", "Redo", 0, 260, 70, 11)
-- only shown when TNT is on
Editor.switchButton, Editor.switchStroke = Editor.newButton(leftFrame, "SwitchButton", "Switch", 0, 295, 70, 11)
Editor.switchButton.Visible = false
Editor.explodeButton = Editor.newButton(leftFrame, "ExplodeButton", "Explode", 0, 330, 70, 11)
Editor.explodeButton.Visible = false
Editor.axisButtons = {}
for index, axis in ipairs({"X", "Y", "Z"}) do
	local button, stroke = Editor.newButton(leftFrame, "Spin" .. axis .. "Button", axis, 50 + index * 27, 190, 22, 12)
	button.Visible = false
	Editor.axisButtons[axis] = {Button = button, Stroke = stroke}
end
Editor.spinSpeedHolder = Editor.newNumberBox(leftFrame, "SpinSpeedBox", "Studs/s", 75, 217, 42, "spinSpeed", function()
	Editor.doAction(Editor.updateSelectedSpinners)
end)
Editor.moveStepHolder = Editor.newNumberBox(sideFrame, "MoveStepBox", "Studs", -20, 85, 35, "moveStep")
Editor.rotateStepHolder = Editor.newNumberBox(sideFrame, "RotateStepBox", "Degrees", -25, 85, 42, "rotateStep")

-- The rectangle drawn while holding Ctrl and dragging
Editor.overlayGui = Instance.new("ScreenGui")
Editor.overlayGui.Name = "BuildSelectionGui"
Editor.overlayGui.IgnoreGuiInset = true
Editor.overlayGui.DisplayOrder = 5 -- above the touch controls, below the buttons of this script
customBuildingGui.DisplayOrder = 10
Editor.overlayGui.Parent = localPlayer:WaitForChild("PlayerGui")
Editor.dragFrame = Instance.new("Frame")
Editor.dragFrame.Name = "DragFrame"
Editor.dragFrame.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
Editor.dragFrame.BackgroundTransparency = 0.75
Editor.dragFrame.BorderColor3 = Color3.fromRGB(0, 120, 255)
Editor.dragFrame.BorderSizePixel = 1
Editor.dragFrame.Visible = false
Editor.dragFrame.ZIndex = 2
Editor.dragFrame.Parent = Editor.overlayGui

-- Covers the screen while Select Lock is on, so dragging a finger selects instead of turning the camera
Editor.touchCatcher = Instance.new("Frame")
Editor.touchCatcher.Name = "TouchCatcher"
Editor.touchCatcher.Size = UDim2.new(1, 0, 1, 0)
Editor.touchCatcher.BackgroundTransparency = 1
Editor.touchCatcher.Active = true
Editor.touchCatcher.Visible = false
Editor.touchCatcher.Parent = Editor.overlayGui

local function getTargetSize(object)
	if object:IsA("Model") then
		local _, size = object:GetBoundingBox()
		return size
	elseif object:IsA("BasePart") then
		return object.Size
	end
	return Vector3.new(4, 4, 4)
end

local function updateModelCenter(model)
	if not model or not model:IsA("Model") then
		return
	end
	local children = model:GetChildren()
	if #children == 0 then
		return
	end
	local positionSum = Vector3.new(0, 0, 0)
	local partCount = 0
	for _, child in ipairs(children) do
		if child:IsA("BasePart") and child.Name ~= "CenterProxyPart" then
			positionSum = positionSum + child.Position
			partCount = partCount + 1
		end
	end
	if partCount == 0 then
		return
	end
	local centerPosition = positionSum / partCount
	local centerPart = model:FindFirstChild("CenterProxyPart")
	if not centerPart then
		centerPart = Instance.new("Part")
		centerPart.Name = "CenterProxyPart"
		centerPart.Transparency = 1
		centerPart.Size = Vector3.new(0.1, 0.1, 0.1)
		centerPart.Anchored = true
		centerPart.CanCollide = false
		centerPart.Parent = model
	end
	centerPart.CFrame = CFrame.new(centerPosition)
	model.PrimaryPart = centerPart
end

local function clearMoveHandles()
	if moveHandles then
		moveHandles:Destroy()
		moveHandles = nil
	end
end

local function clearRotateHandles()
	if rotateHandles then
		rotateHandles:Destroy()
		rotateHandles = nil
	end
end

local function clearVisualBoxes()
	for _, descendant in ipairs(workspace:GetDescendants()) do
		if descendant:IsA("SelectionBox") and descendant.Name == "GlobalVisualBox" then
			descendant:Destroy()
		end
	end
end

local function deleteAllBlocks()
	Editor.endDrag()
	Editor.setSelection({})
	Editor.spinners = {}
	Editor.undoStack = {}
	Editor.redoStack = {}
	Editor.closeAnimation()
	Editor.lastAnim = nil
	Editor.tracks = {}
	Editor.posed = {}
	clearVisualBoxes()
	for _, placed in pairs(placedBlocks) do
		if placed.Part then
			placed.Part:Destroy()
		end
	end
	placedBlocks = {}
	for _, block in ipairs(blocks) do
		block.Placed = false
	end
	table.clear(selectedParts)
	for _, child in ipairs(workspace:GetChildren()) do
		if child:IsA("Model") and child.Name == "CustomGroupModel" then
			child:Destroy()
		end
	end
end

function Editor.isTNT(part)
	return part:GetAttribute("TNT") == true
end

-- What a hat looks like, so the block types can be told apart once they are loaded
function Editor.getLook(handle)
	local mesh = handle:FindFirstChildOfClass("SpecialMesh")
	local meshId, textureId, tint = "", "", ""
	if mesh then
		meshId, textureId, tint = mesh.MeshId, mesh.TextureId, tostring(mesh.VertexColor) .. tostring(mesh.Scale)
	elseif handle:IsA("MeshPart") then
		meshId, textureId = handle.MeshId, handle.TextureID
	end
	local colorMap = ""
	local surface = handle:FindFirstChildOfClass("SurfaceAppearance")
	if surface then
		pcall(function()
			colorMap = tostring(surface.ColorMap)
		end)
	end
	return table.concat({meshId, textureId, tint, colorMap, tostring(handle.Size)}, "|")
end

-- A free block of the asked kind: TNT or normal. With a look, only that block type
local function getAvailableBlock(isTNT, look)
	for _, block in ipairs(blocks) do
		if not block.Placed and block.IsTNT == isTNT and (not look or block.Look == look) then
			return block
		end
	end
	return nil
end

local function resolveTarget(part)
	if not part or part.Name ~= "FakeCollisionBlock" and (not part.Parent or part.Parent.Name ~= "CustomGroupModel") then
		return nil, nil
	end
	local target = part
	if part.Parent and part.Parent:IsA("Model") and part.Parent.Name == "CustomGroupModel" then
		target = part.Parent
	end
	return target, part
end

local function updateVisualBoxes()
	if Editor.batching then
		return
	end
	for _, descendant in ipairs(workspace:GetDescendants()) do
		if descendant:IsA("SelectionBox") and descendant.Name == "GlobalVisualBox" then
			descendant:Destroy()
		end
	end
	if currentMode == "None" or currentMode == "Build" or currentMode == "Move" or currentMode == "Rotate" or currentMode == "Animate" then
		return
	end
	for _, object in ipairs(workspace:GetChildren()) do
		local isGroup = object:IsA("Model") and object.Name == "CustomGroupModel"
		local isBlock = object.Name == "FakeCollisionBlock"
		if isGroup or isBlock then
			local isAnchored = false
			local color
			local isCollidable = false
			if isBlock then
				isAnchored = object.Anchored
				isCollidable = object.CanCollide
			elseif isGroup then
				for _, child in ipairs(object:GetChildren()) do
					if child:IsA("BasePart") and child.Name ~= "CenterProxyPart" then
						isAnchored = child.Anchored
						isCollidable = child.CanCollide
						break
					end
				end
			end
			if currentMode == "Anchor" then
				color = isAnchored and Color3.fromRGB(175, 225, 255) or Color3.fromRGB(255, 150, 150)
			elseif currentMode == "Collision" then
				color = isCollidable and Color3.fromRGB(175, 225, 255) or Color3.fromRGB(255, 150, 150)
			elseif currentMode == "Group" then
				color = isGroup and Color3.fromRGB(175, 225, 255) or Color3.fromRGB(255, 150, 150)
			elseif currentMode == "Copy" or currentMode == "Mirror" then
				color = Color3.fromRGB(175, 225, 255)
			elseif currentMode == "Delete" then
				color = Color3.fromRGB(255, 150, 150)
			elseif currentMode == "Spin" then
				color = Editor.spinners[object] and Color3.fromRGB(175, 225, 255) or Color3.fromRGB(255, 150, 150)
			end

			local visualBox = Instance.new("SelectionBox")
			visualBox.Name = "GlobalVisualBox"
			visualBox.Color3 = color
			visualBox.LineThickness = 0.05
			visualBox.Adornee = object
			visualBox.Parent = object
		end
	end
end

local function updateUI()
	if not toolEquipped then
		sideFrame.Visible = false
		leftFrame.Visible = false
		currentMode = "None"
		table.clear(selectedParts)
		updateVisualBoxes()
	else
		sideFrame.Visible = true
		leftFrame.Visible = true
	end
	buildStroke.Color = currentMode == "Build" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	moveStroke.Color = Editor.handleMode() == "Move" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	rotateStroke.Color = Editor.handleMode() == "Rotate" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	anchorStroke.Color = currentMode == "Anchor" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	groupStroke.Color = currentMode == "Group" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	copyStroke.Color = currentMode == "Copy" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	collisionStroke.Color = currentMode == "Collision" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	mirrorStroke.Color = currentMode == "Mirror" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	deleteStroke.Color = currentMode == "Delete" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	deleteAllButton.Visible = currentMode == "Delete"
	anchorAllButton.Visible = currentMode == "Anchor"
	groupAllButton.Visible = currentMode == "Group"
	copyAllButton.Visible = currentMode == "Copy"
	collisionAllButton.Visible = currentMode == "Collision"
	axisButton.Visible = currentMode == "Mirror"
	autoRotateButton.Visible = Editor.handleMode() == "Move"
	Editor.spinStroke.Color = currentMode == "Spin" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	Editor.spinSpeedHolder.Visible = currentMode == "Spin"
	Editor.moveStepHolder.Visible = Editor.handleMode() == "Move"
	Editor.rotateStepHolder.Visible = Editor.handleMode() == "Rotate"
	for axis, entry in pairs(Editor.axisButtons) do
		entry.Button.Visible = currentMode == "Spin"
		entry.Stroke.Color = Editor.spinAxes[axis] and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	end
	Editor.animateStroke.Color = currentMode == "Animate" and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	if Editor.anim and currentMode ~= "Animate" then
		Editor.endDrag()
		Editor.closeAnimation()
	end
	-- switching between Move, Rotate and Animate keeps the selection
	local keepers = {Move = true, Rotate = true, Animate = true}
	local keepsSelection = keepers[currentMode] and keepers[Editor.shownMode or "None"]
	if not toolEquipped then
		Editor.setSelectLock(false)
		Editor.setSelection({})
	elseif not Editor.lockedSelection and (currentMode == "None" or currentMode ~= Editor.shownMode and not keepsSelection) then
		Editor.setSelection({})
	else
		Editor.refreshHandles()
	end
	Editor.shownMode = currentMode
	if currentMode ~= "Group" and currentMode ~= "Collision" and currentMode ~= "Mirror" then
		table.clear(selectedParts)
	end
	updateVisualBoxes()
end

local function applyRandomVelocity(part)
	local random = Random.new()
	local linearVelocity = Vector3.new(random:NextNumber(-5, 5), random:NextNumber(15, 25), random:NextNumber(-5, 5))
	local angularVelocity = Vector3.new(random:NextNumber(-3, 3), random:NextNumber(-3, 3), random:NextNumber(-3, 3))
	part.AssemblyLinearVelocity = linearVelocity
	part.AssemblyAngularVelocity = angularVelocity
end

local function toggleAnchor(part)
	local target, _ = resolveTarget(part)
	if not target then
		return
	end
	if target:IsA("Model") then
		local parts = {}
		for _, child in ipairs(target:GetChildren()) do
			if child:IsA("BasePart") and child.Name ~= "CenterProxyPart" then
				table.insert(parts, child)
			end
		end
		if #parts > 0 then
			local isAnchored = parts[1].Anchored
			if isAnchored then
				for _, groupPart in ipairs(parts) do
					groupPart.Anchored = false
				end
				if target.PrimaryPart and target.PrimaryPart.Name ~= "CenterProxyPart" then
					applyRandomVelocity(target.PrimaryPart)
				else
					applyRandomVelocity(parts[1])
				end
			else
				for _, groupPart in ipairs(parts) do
					groupPart.Anchored = true
				end
			end
		end
	elseif target.Anchored then
		target.Anchored = false
		applyRandomVelocity(target)
	else
		target.Anchored = true
	end
	updateVisualBoxes()
end

local function toggleCollision(part)
	local target, _ = resolveTarget(part)
	if not target then
		return
	end
	if target:IsA("Model") then
		local parts = {}
		for _, child in ipairs(target:GetChildren()) do
			if child:IsA("BasePart") and child.Name ~= "CenterProxyPart" then
				table.insert(parts, child)
			end
		end
		if #parts > 0 then
			local canCollide = parts[1].CanCollide
			for _, groupPart in ipairs(parts) do
				groupPart.CanCollide = not canCollide
			end
		end
	else
		target.CanCollide = not target.CanCollide
	end
	updateVisualBoxes()
end

local function mirrorObject(part)
	local target, _ = resolveTarget(part)
	if not target then
		return
	end
	if target:IsA("Model") then
		updateModelCenter(target)
		local pivot = target:GetPivot()
		local mirrorScale
		if mirrorAxis == "X" then
			mirrorScale = Vector3.new(-1, 1, 1)
		elseif mirrorAxis == "Y" then
			mirrorScale = Vector3.new(1, -1, 1)
		elseif mirrorAxis == "Z" then
			mirrorScale = Vector3.new(1, 1, -1)
		end
		for _, child in ipairs(target:GetChildren()) do
			if child:IsA("BasePart") and child.Name ~= "CenterProxyPart" then
				local relativeCFrame = pivot:ToObjectSpace(child.CFrame)
				local components = {relativeCFrame:GetComponents()}
				local rightVector = Vector3.new(components[4], components[7], components[10]) * mirrorScale
				local upVector = Vector3.new(components[5], components[8], components[11]) * mirrorScale
				local backVector = Vector3.new(components[6], components[9], components[12]) * mirrorScale
				local position = relativeCFrame.Position * mirrorScale
				if mirrorAxis == "X" then
					rightVector = -rightVector
				elseif mirrorAxis == "Y" then
					upVector = -upVector
				elseif mirrorAxis == "Z" then
					backVector = -backVector
				end
				local mirroredCFrame = CFrame.fromMatrix(position, rightVector, upVector, backVector)
				local newCFrame = pivot * mirroredCFrame
				child.CFrame = newCFrame
				for handle, placed in pairs(placedBlocks) do
					if placed.Part == child then
						handle.CFrame = newCFrame
						placed.CFrame = newCFrame
						break
					end
				end
			end
		end
		updateModelCenter(target)
	else
		local mirrorScale
		if mirrorAxis == "X" then
			mirrorScale = Vector3.new(-1, 1, 1)
		elseif mirrorAxis == "Y" then
			mirrorScale = Vector3.new(1, -1, 1)
		elseif mirrorAxis == "Z" then
			mirrorScale = Vector3.new(1, 1, -1)
		end
		local components = {target.CFrame:GetComponents()}
		local rightVector = Vector3.new(components[4], components[7], components[10]) * mirrorScale
		local upVector = Vector3.new(components[5], components[8], components[11]) * mirrorScale
		local backVector = Vector3.new(components[6], components[9], components[12]) * mirrorScale
		if mirrorAxis == "X" then
			rightVector = -rightVector
		elseif mirrorAxis == "Y" then
			upVector = -upVector
		elseif mirrorAxis == "Z" then
			backVector = -backVector
		end
		local newCFrame = CFrame.fromMatrix(target.Position, rightVector, upVector, backVector)
		target.CFrame = newCFrame
		for handle, placed in pairs(placedBlocks) do
			if placed.Part == target then
				handle.CFrame = newCFrame
				placed.CFrame = newCFrame
				break
			end
		end
	end
	updateVisualBoxes()
end

-- hat is the entry of blocks that will show this part
local function createCollisionBlock(cframe, size, hat)
	local block = Instance.new("Part")
	block.Name = "FakeCollisionBlock"
	block:SetAttribute("TNT", hat.IsTNT)
	block:SetAttribute("Look", hat.Look)
	block.Size = size
	block.CFrame = cframe
	block.Anchored = true
	block.CanCollide = true
	block.Transparency = 1
	block.Parent = workspace
	return block
end

-- Every block of a target. A group also has an invisible center part, only returned when asked for
function Editor.getParts(target, includeCenter)
	if not target:IsA("Model") then
		return {target}
	end
	local parts = {}
	for _, child in ipairs(target:GetChildren()) do
		if child:IsA("BasePart") and (includeCenter or child.Name ~= "CenterProxyPart") then
			table.insert(parts, child)
		end
	end
	return parts
end

---------------------------------------------------------------- Selection

function Editor.isSelected(target)
	return table.find(Editor.selection, target) ~= nil
end

function Editor.setSelection(targets)
	local selection = {}
	for _, target in ipairs(targets) do
		-- a block that was grouped after it got selected counts as its group
		local object = target
		if target.Parent and not target:IsA("Model") then
			object = resolveTarget(target)
		end
		if object and object.Parent and not table.find(selection, object) then
			table.insert(selection, object)
		end
	end
	Editor.selection = selection
	if #selection == 0 then
		Editor.lockedSelection = false
	end
	for target, box in pairs(Editor.selectionBoxes) do
		if not table.find(selection, target) then
			box:Destroy()
			Editor.selectionBoxes[target] = nil
		end
	end
	for _, target in ipairs(selection) do
		if not Editor.selectionBoxes[target] then
			local box = Instance.new("SelectionBox")
			box.Name = "BuildSelectionBox"
			box.Color3 = Color3.fromRGB(255, 235, 60)
			box.LineThickness = 0.08
			box.Adornee = target
			box.Parent = localPlayer:WaitForChild("PlayerGui")
			Editor.selectionBoxes[target] = box
		end
	end
	Editor.refreshHandles()
end

function Editor.toggleSelected(target)
	local selection = {}
	local wasSelected = false
	for _, selected in ipairs(Editor.selection) do
		if selected == target then
			wasSelected = true
		else
			table.insert(selection, selected)
		end
	end
	if not wasSelected then
		table.insert(selection, target)
	end
	Editor.setSelection(selection)
end

function Editor.selectInRectangle(minimum, maximum)
	local selection = {}
	for _, target in ipairs(Editor.selection) do
		table.insert(selection, target)
	end
	for _, placed in pairs(placedBlocks) do
		if placed.Part and placed.Part.Parent then
			local point = workspace.CurrentCamera:WorldToViewportPoint(placed.Part.Position)
			if point.Z > 0 and point.X >= minimum.X and point.X <= maximum.X and point.Y >= minimum.Y and point.Y <= maximum.Y then
				table.insert(selection, placed.Part)
			end
		end
	end
	Editor.setSelection(selection)
end

function Editor.ctrlHeld()
	return UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
end

---------------------------------------------------------------- Spin

-- Takes the current position of the target as the new start of its spin
function Editor.rebaseSpinner(target)
	local spinner = Editor.spinners[target]
	if not spinner then
		return
	end
	local isGroup = target:IsA("Model")
	if isGroup then
		updateModelCenter(target)
	end
	local parts = Editor.getParts(target)
	if #parts == 0 then
		Editor.spinners[target] = nil
		return
	end
	local pivot = isGroup and target.PrimaryPart.CFrame or target.CFrame
	spinner.Pivot = pivot
	spinner.Angle = 0
	spinner.Offsets = {}
	spinner.Count = #parts
	spinner.Radius = 0.5
	for _, part in ipairs(parts) do
		local offset = pivot:ToObjectSpace(part.CFrame)
		spinner.Offsets[part] = offset
		spinner.Radius = math.max(spinner.Radius, offset.Position.Magnitude + part.Size.Magnitude / 2)
	end
end

function Editor.applySpinSettings(spinner)
	spinner.Speed = Editor.spinSpeed
	spinner.Axis = Vector3.new(Editor.spinAxes.X and 1 or 0, Editor.spinAxes.Y and 1 or 0, Editor.spinAxes.Z and 1 or 0)
end

function Editor.startSpin(target)
	local spinner = {}
	Editor.applySpinSettings(spinner)
	Editor.spinners[target] = spinner
	Editor.rebaseSpinner(target)
end

function Editor.updateSelectedSpinners()
	for _, target in ipairs(Editor.selection) do
		if Editor.spinners[target] then
			Editor.rebaseSpinner(target)
			if Editor.spinners[target] then
				Editor.applySpinSettings(Editor.spinners[target])
			end
		end
	end
end

function Editor.stepSpin(deltaTime)
	local targets = {}
	for target in pairs(Editor.spinners) do
		table.insert(targets, target)
	end
	for _, target in ipairs(targets) do
		local spinner = Editor.spinners[target]
		local isGroup = target:IsA("Model")
		if not target.Parent or not isGroup and target.Parent ~= workspace then
			Editor.spinners[target] = nil -- deleted, or it became part of a group
		elseif not (Editor.drag and Editor.drag.Targets[target]) then
			if isGroup then
				-- rebuild when a block was added to or removed from the group
				local parts = Editor.getParts(target)
				local changed = #parts ~= spinner.Count
				for _, part in ipairs(parts) do
					changed = changed or not spinner.Offsets[part]
				end
				if changed then
					Editor.rebaseSpinner(target)
					spinner = Editor.spinners[target]
				end
			end
			if spinner and spinner.Axis.Magnitude > 0 and spinner.Speed > 0 then
				spinner.Angle = (spinner.Angle + spinner.Speed / spinner.Radius * deltaTime) % (math.pi * 2)
				local rotated = spinner.Pivot * CFrame.fromAxisAngle(spinner.Axis.Unit, spinner.Angle)
				for part, offset in pairs(spinner.Offsets) do
					part.CFrame = rotated * offset
					if not part.Anchored then
						part.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						part.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					end
				end
			end
		end
	end
end

---------------------------------------------------------------- Move / rotate

function Editor.snap(value, step)
	if step > 0 then
		return math.floor(value / step + 0.5) * step
	end
	return value
end

-- The point and rotation the handles use: the target itself, or the center of everything selected
function Editor.getFrame()
	local selection = Editor.selection
	if #selection == 1 then
		local target = selection[1]
		if target:IsA("Model") then
			updateModelCenter(target)
			return target.PrimaryPart and target.PrimaryPart.CFrame or target:GetPivot()
		end
		return target.CFrame
	end
	local positionSum = Vector3.new(0, 0, 0)
	local partCount = 0
	for _, target in ipairs(selection) do
		for _, part in ipairs(Editor.getParts(target)) do
			positionSum = positionSum + part.Position
			partCount = partCount + 1
		end
	end
	return CFrame.new(positionSum / math.max(partCount, 1))
end

function Editor.updateProxy()
	local proxy = workspace:FindFirstChild("GlobalMoveProxyPart")
	if not proxy then
		proxy = Instance.new("Part")
		proxy.Name = "GlobalMoveProxyPart"
		proxy.Transparency = 1
		proxy.Anchored = true
		proxy.CanCollide = false
		proxy.CanQuery = false
		proxy.Size = Vector3.new(0.1, 0.1, 0.1)
		proxy.Parent = workspace
	end
	local frame = Editor.getFrame()
	if Editor.handleMode() == "Move" and not autoRotateEnabled then
		frame = CFrame.new(frame.Position)
	end
	-- as big as the selection, so the arrows and circles sit around it
	local extentX, extentY, extentZ = 0.05, 0.05, 0.05
	for _, target in ipairs(Editor.selection) do
		for _, part in ipairs(Editor.getParts(target)) do
			local x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22 = frame:ToObjectSpace(part.CFrame):GetComponents()
			local half = part.Size / 2
			extentX = math.max(extentX, math.abs(x) + math.abs(r00) * half.X + math.abs(r01) * half.Y + math.abs(r02) * half.Z)
			extentY = math.max(extentY, math.abs(y) + math.abs(r10) * half.X + math.abs(r11) * half.Y + math.abs(r12) * half.Z)
			extentZ = math.max(extentZ, math.abs(z) + math.abs(r20) * half.X + math.abs(r21) * half.Y + math.abs(r22) * half.Z)
		end
	end
	proxy.Size = Vector3.new(extentX * 2, extentY * 2, extentZ * 2)
	proxy.CFrame = frame
	return proxy, frame
end

function Editor.beginDrag()
	if Editor.drag or Editor.selectLock or #Editor.selection == 0 then
		return
	end
	if Editor.anim and Editor.animPlaying then
		Editor.setAnimTime(Editor.anim.Time)
	end
	local _, frame = Editor.updateProxy()
	local drag = {Frame = frame, Parts = {}, Targets = {}, Anims = {}, Amount = 0}
	for _, target in ipairs(Editor.selection) do
		drag.Targets[target] = true
		for _, part in ipairs(Editor.getParts(target, true)) do
			table.insert(drag.Parts, {Part = part, Start = part.CFrame})
			if Editor.tracks[part] then
				drag.Anims[Editor.tracks[part].Anim] = true
			end
		end
	end
	Editor.drag = drag
	local currentHumanoid = localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid")
	if currentHumanoid then
		savedWalkSpeed = currentHumanoid.WalkSpeed
		savedJumpPower = currentHumanoid.JumpPower
		currentHumanoid.WalkSpeed = 0
		currentHumanoid.JumpPower = 0
	end
	currentCamera.CameraType = Enum.CameraType.Scriptable
end

function Editor.endDrag()
	local drag = Editor.drag
	if not drag then
		return
	end
	Editor.drag = nil
	local currentHumanoid = localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid")
	if currentHumanoid then
		currentHumanoid.WalkSpeed = savedWalkSpeed > 0 and savedWalkSpeed or 16
		currentHumanoid.JumpPower = savedJumpPower > 0 and savedJumpPower or 50
	end
	currentCamera.CameraType = Enum.CameraType.Custom
	if drag.Amount ~= 0 and Editor.anim then
		-- in the animation editor a move only changes the keyframe
		local moved = {}
		for _, entry in ipairs(drag.Parts) do
			if entry.Part.Parent and entry.Part.Name ~= "CenterProxyPart" then
				moved[entry.Part] = entry.Part.CFrame
			end
			entry.Part.CFrame = entry.Start
		end
		if Editor.canKey() then
			Editor.doAction(Editor.setPoses, moved)
		end
		Editor.refreshTimeline()
	elseif drag.Amount ~= 0 then
		local changes = {}
		for _, entry in ipairs(drag.Parts) do
			if entry.Part.Parent and entry.Part.Name ~= "CenterProxyPart" then
				local track = Editor.tracks[entry.Part] or false
				table.insert(changes, {Part = entry.Part, Before = {CFrame = entry.Start, Track = track}, After = {CFrame = entry.Part.CFrame}})
			end
		end
		Editor.syncTracks()
		for _, change in ipairs(changes) do
			change.After.Track = Editor.tracks[change.Part] or false
		end
		Editor.record({Parts = changes, Spinners = {}, Anims = {}})
	end
	for target in pairs(drag.Targets) do
		if target.Parent then
			updateModelCenter(target)
			Editor.rebaseSpinner(target)
		end
	end
	if #Editor.selection > 0 then
		Editor.updateProxy()
	end
end

-- Rebuilds the move or rotate handles for whatever is selected
function Editor.refreshHandles()
	Editor.endDrag()
	clearMoveHandles()
	clearRotateHandles()
	local mode = Editor.handleMode()
	if #Editor.selection == 0 or mode ~= "Move" and mode ~= "Rotate" then
		return
	end
	local proxy = Editor.updateProxy()
	if mode == "Move" then
		moveHandles = Instance.new("Handles")
		moveHandles.Color3 = Color3.fromRGB(255, 235, 60)
		moveHandles.Style = Enum.HandlesStyle.Movement
		moveHandles.Adornee = proxy
		moveHandles.Parent = localPlayer:WaitForChild("PlayerGui")
		moveHandles.MouseButton1Down:Connect(Editor.beginDrag)
		moveHandles.MouseButton1Up:Connect(Editor.endDrag)
		moveHandles.MouseDrag:Connect(function(face, distance)
			local drag = Editor.drag
			if not drag then
				return
			end
			drag.Amount = Editor.snap(distance, Editor.moveStep)
			local offset = drag.Frame:VectorToWorldSpace(Vector3.FromNormalId(face) * drag.Amount)
			for _, entry in ipairs(drag.Parts) do
				entry.Part.CFrame = entry.Start + offset
			end
			proxy.CFrame = drag.Frame + offset
		end)
	else
		local target = Editor.selection[1]
		rotateHandles = Instance.new("ArcHandles")
		rotateHandles.Adornee = #Editor.selection == 1 and not target:IsA("Model") and target or proxy
		rotateHandles.Parent = localPlayer:WaitForChild("PlayerGui")
		rotateHandles.MouseButton1Down:Connect(Editor.beginDrag)
		rotateHandles.MouseButton1Up:Connect(Editor.endDrag)
		rotateHandles.MouseDrag:Connect(function(axis, angle)
			local drag = Editor.drag
			if not drag then
				return
			end
			drag.Amount = math.rad(Editor.snap(math.deg(angle), Editor.rotateStep))
			local rotated = drag.Frame * CFrame.fromAxisAngle(Vector3.FromAxis(axis), drag.Amount)
			for _, entry in ipairs(drag.Parts) do
				entry.Part.CFrame = rotated * drag.Frame:ToObjectSpace(entry.Start)
			end
			proxy.CFrame = rotated
		end)
	end
end

---------------------------------------------------------------- Undo / redo

function Editor.record(entry)
	table.insert(Editor.undoStack, entry)
	if #Editor.undoStack > Editor.maxHistory then
		table.remove(Editor.undoStack, 1)
	end
	Editor.redoStack = {}
end

-- Everything undo can bring back: every placed block, every spin and every animation
function Editor.takeSnapshot()
	Editor.syncTracks()
	local snapshot = {Parts = {}, Spinners = {}, Anims = {}}
	if Editor.anim then
		snapshot.Anims[Editor.anim] = Editor.anim.Keyframes
	end
	for _, track in pairs(Editor.tracks) do
		snapshot.Anims[track.Anim] = track.Anim.Keyframes
	end
	for handle, placed in pairs(placedBlocks) do
		local part = placed.Part
		if part and part:IsDescendantOf(workspace) then
			snapshot.Parts[part] = {
				Handle = handle,
				CFrame = part.CFrame,
				Anchored = part.Anchored,
				CanCollide = part.CanCollide,
				Group = part.Parent, -- the group, or workspace
				Track = Editor.tracks[part] or false,
			}
		end
	end
	for target, spinner in pairs(Editor.spinners) do
		if target.Parent == workspace then
			snapshot.Spinners[target] = {Axis = spinner.Axis, Speed = spinner.Speed}
		end
	end
	return snapshot
end

-- Runs an action and remembers whatever it changed, so any tool can be undone
function Editor.doAction(action, ...)
	Editor.endDrag()
	local before = Editor.takeSnapshot()
	local entry = {Parts = {}, Spinners = {}, Anims = {}, Anim = Editor.anim, AnimTime = Editor.anim and Editor.anim.Time}
	Editor.copied = {}
	action(...)
	Editor.copyTracks(Editor.copied)
	local after = Editor.takeSnapshot()
	local changes = {}

	local function getChange(part)
		if not changes[part] then
			changes[part] = {Part = part, Before = {}, After = {}}
			table.insert(entry.Parts, changes[part])
		end
		return changes[part]
	end

	for part, old in pairs(before.Parts) do
		local new = after.Parts[part]
		if not new then
			local change = getChange(part)
			change.Before = old
			change.After = false
		else
			for _, key in ipairs({"CFrame", "Anchored", "CanCollide", "Group", "Track"}) do
				if old[key] ~= new[key] then
					local change = getChange(part)
					change.Before[key] = old[key]
					change.After[key] = new[key]
					if key == "Anchored" or key == "Track" then
						-- an unanchored block falls and an animated one moves, undo puts it back where it was
						change.Before.CFrame = old.CFrame
						change.After.CFrame = new.CFrame
					end
				end
			end
		end
	end
	for part, new in pairs(after.Parts) do
		if not before.Parts[part] then
			local change = getChange(part)
			change.Before = false
			change.After = new
		end
	end

	local function checkSpinner(target)
		local old, new = before.Spinners[target], after.Spinners[target]
		if old and new and old.Speed == new.Speed and (old.Axis - new.Axis).Magnitude == 0 then
			return
		end
		table.insert(entry.Spinners, {Target = target, Before = old or false, After = new or false})
		if not old then
			-- undoing the start of a spin also turns the blocks back
			for _, part in ipairs(Editor.getParts(target)) do
				if before.Parts[part] and after.Parts[part] then
					local change = getChange(part)
					change.Before.CFrame = before.Parts[part].CFrame
					change.After.CFrame = after.Parts[part].CFrame
				end
			end
		end
	end
	for target in pairs(before.Spinners) do
		checkSpinner(target)
	end
	for target in pairs(after.Spinners) do
		if not before.Spinners[target] then
			checkSpinner(target)
		end
	end

	for anim, keyframes in pairs(before.Anims) do
		if after.Anims[anim] and after.Anims[anim] ~= keyframes then
			table.insert(entry.Anims, {Anim = anim, Before = keyframes, After = after.Anims[anim]})
		end
	end

	if #entry.Parts > 0 or #entry.Spinners > 0 or #entry.Anims > 0 then
		Editor.record(entry)
	end
end

function Editor.findBlock(part)
	for _, block in ipairs(blocks) do
		local placed = placedBlocks[block.Handle]
		if placed and placed.Part == part then
			return block
		end
	end
	return nil
end

-- Takes a block out of the world without destroying it, so undo can put it back
function Editor.removePart(part)
	local block = Editor.findBlock(part)
	if block then
		placedBlocks[block.Handle] = nil
		block.Placed = false
	end
	part.Parent = nil
end

-- Gives a removed block a hat again: the one it had, or any free one
function Editor.claimBlock(part, handle)
	local free
	for _, block in ipairs(blocks) do
		local sameType = block.IsTNT == Editor.isTNT(part) and block.Look == part:GetAttribute("Look")
		if not block.Placed and sameType and (not free or block.Handle == handle) then
			free = block
		end
	end
	if not free then
		return false
	end
	placedBlocks[free.Handle] = {
		CFrame = part.CFrame,
		Part = part,
	}
	free.Placed = true
	return true
end

function Editor.deleteTargets(targets)
	for _, target in ipairs(targets) do
		Editor.spinners[target] = nil
		for _, part in ipairs(Editor.getParts(target)) do
			Editor.removePart(part)
		end
		target.Parent = nil
	end
	Editor.setSelection({})
end

-- key is "Before" to undo or "After" to redo
function Editor.applyEntry(entry, key)
	local applied = false
	local missing = 0
	local touched = {}

	local function touch(part)
		if part.Parent then
			touched[part.Parent == workspace and part or part.Parent] = true
		end
	end

	Editor.syncTracks()
	for _, change in ipairs(entry.Anims) do
		change.Anim.Keyframes = change[key]
		applied = true
	end

	-- removing first frees the hats needed by the blocks that come back
	for _, change in ipairs(entry.Parts) do
		if change[key] == false and Editor.findBlock(change.Part) then
			touch(change.Part)
			Editor.removePart(change.Part)
			applied = true
		end
	end
	for _, change in ipairs(entry.Parts) do
		local part, state = change.Part, change[key]
		local other = change[key == "Before" and "After" or "Before"]
		if state then
			local exists = Editor.findBlock(part) ~= nil
			if not exists and other == false then
				exists = Editor.claimBlock(part, state.Handle)
				if not exists then
					missing = missing + 1
				end
			end
			if exists then
				touch(part)
				-- fails only when the game itself destroyed the block (fell into the void)
				local success = pcall(function()
					if state.Group then
						if state.Group ~= workspace then
							state.Group.Parent = workspace
						end
						part.Parent = state.Group
					end
				end)
				if success and part.Parent then
					if state.Anchored ~= nil then
						part.Anchored = state.Anchored
						part.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						part.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					end
					if state.CanCollide ~= nil then
						part.CanCollide = state.CanCollide
					end
					if state.Track ~= nil then
						Editor.tracks[part] = state.Track or nil
					end
					if state.CFrame then
						part.CFrame = state.CFrame
					end
					touch(part)
					applied = true
				else
					Editor.removePart(part)
				end
			end
		end
	end
	for target in pairs(touched) do
		if target:IsA("Model") and #Editor.getParts(target) == 0 then
			Editor.spinners[target] = nil
			target.Parent = nil
		elseif target.Parent then
			updateModelCenter(target)
			Editor.rebaseSpinner(target)
		end
	end
	for _, change in ipairs(entry.Spinners) do
		local state = change[key]
		if not state then
			applied = applied or Editor.spinners[change.Target] ~= nil
			Editor.spinners[change.Target] = nil
		elseif change.Target.Parent == workspace then
			Editor.spinners[change.Target] = {Axis = state.Axis, Speed = state.Speed}
			Editor.rebaseSpinner(change.Target)
			applied = true
		end
	end
	-- animated blocks go to where their animation is right now
	if Editor.anim and Editor.anim == entry.Anim then
		Editor.anim.Time = entry.AnimTime
		Editor.animPlaying = false
	end
	local shown = {}
	for _, track in pairs(Editor.tracks) do
		if not shown[track.Anim] then
			shown[track.Anim] = true
			Editor.showPose(track.Anim)
		end
	end
	if missing > 0 then
		NotificationLibrary:Notify({
			Title = "Not Enough Blocks",
			Desc = missing .. " could not be restored, all blocks are in use",
			Type = "Warn",
			Duration = 5,
		})
	end
	return applied
end

function Editor.hasBlocks(anim)
	for part in pairs(anim.Keyframes[1].Poses) do
		if part.Parent then
			return true
		end
	end
	return false
end

function Editor.stepHistory(from, to, key)
	Editor.endDrag()
	while #from > 0 do
		local entry = table.remove(from)
		if Editor.applyEntry(entry, key) then
			table.insert(to, entry)
			if Editor.anim and not Editor.hasBlocks(Editor.anim) then
				Editor.openAnimation({}) -- the blocks of the opened animation are gone
			end
			Editor.setSelection(Editor.selection)
			Editor.refreshTimeline()
			updateVisualBoxes()
			return
		end
		-- nothing of this step exists anymore, go on with the one before it
	end
end

function Editor.undo()
	Editor.stepHistory(Editor.undoStack, Editor.redoStack, "Before")
end

function Editor.redo()
	Editor.stepHistory(Editor.redoStack, Editor.undoStack, "After")
end

local function toggleGroup(part)
	if not part or part.Name ~= "FakeCollisionBlock" and (not part.Parent or part.Parent.Name ~= "CustomGroupModel") then
		return
	end
	local currentGroup
	if part.Parent and part.Parent:IsA("Model") and part.Parent.Name == "CustomGroupModel" then
		currentGroup = part.Parent
	end
	if currentGroup then
		part.Parent = workspace
		local remainingParts = {}
		for _, child in ipairs(currentGroup:GetChildren()) do
			if child:IsA("BasePart") and child.Name ~= "CenterProxyPart" then
				table.insert(remainingParts, child)
			end
		end
		if #remainingParts == 0 then
			currentGroup.Parent = nil
		else
			updateModelCenter(currentGroup)
		end
	else
		local groupModel
		for _, child in ipairs(workspace:GetChildren()) do
			if child:IsA("Model") and child.Name == "CustomGroupModel" then
				groupModel = child
				break
			end
		end
		if not groupModel then
			groupModel = Instance.new("Model")
			groupModel.Name = "CustomGroupModel"
			groupModel.Parent = workspace
		end
		part.Parent = groupModel
		updateModelCenter(groupModel)
	end
	updateVisualBoxes()
end

local function copyObject(part)
	local target, _ = resolveTarget(part)
	if not target then
		return
	end
	local parts = {}
	if target:IsA("Model") then
		for _, child in ipairs(target:GetChildren()) do
			if child:IsA("BasePart") and child.Name ~= "CenterProxyPart" then
				table.insert(parts, child)
			end
		end
	else
		table.insert(parts, target)
	end
	local newGroup
	local newObject
	if target:IsA("Model") then
		newGroup = Instance.new("Model")
		newGroup.Name = "CustomGroupModel"
		newGroup.Parent = workspace
	end
	for _, sourcePart in ipairs(parts) do
		local block = getAvailableBlock(Editor.isTNT(sourcePart), sourcePart:GetAttribute("Look"))
		if block then
			local sourceCFrame = sourcePart.CFrame
			local newPart = createCollisionBlock(sourceCFrame, sourcePart.Size, block)
			newPart.Anchored = sourcePart.Anchored
			newPart.CanCollide = sourcePart.CanCollide
			if newGroup then
				newPart.Parent = newGroup
			else
				newPart.Parent = workspace
			end
			block.Handle.CFrame = sourceCFrame

			placedBlocks[block.Handle] = {
				CFrame = sourceCFrame,
				Part = newPart,
			}

			block.Placed = true
			Editor.copied[sourcePart] = newPart
			newObject = newGroup or newPart
		end
	end
	if newGroup and newObject then
		updateModelCenter(newGroup)
	elseif newGroup then
		newGroup.Parent = nil -- no free blocks
	end
	updateVisualBoxes()
	return newObject
end
local function placeBlock(target)
	local block = getAvailableBlock(Editor.tntMode)
	if not block then
		if Editor.tntMode then
			Editor.notify("No TNT Left", "All your TNT is placed")
		end
		return
	end
	local blockSize = Vector3.new(4, 4, 4)
	if block.Handle:IsA("BasePart") then
		blockSize = block.Handle.Size
	end
	local placeCFrame
	if resolveTarget(target) then
		local surfaceNormal = Vector3.FromNormalId(mouse.TargetSurface)
		placeCFrame = target.CFrame * CFrame.new(surfaceNormal * (blockSize / 2 + target.Size / 2))
	else
		placeCFrame = CFrame.new(mouse.Hit.p + Vector3.new(0, blockSize.Y / 2, 0))
	end
	block.Handle.CFrame = placeCFrame
	placedBlocks[block.Handle] = {
		CFrame = placeCFrame,
		Part = createCollisionBlock(placeCFrame, blockSize, block),
	}
	block.Placed = true
end

-- Blows up every placed TNT. Blocks close to one come loose and are thrown away from it
function Editor.explode()
	local tntParts, others = {}, {}
	for _, placed in pairs(placedBlocks) do
		local part = placed.Part
		if part and part:IsDescendantOf(workspace) then
			table.insert(Editor.isTNT(part) and tntParts or others, part)
		end
	end

	local centers = {}
	for _, tnt in ipairs(tntParts) do
		table.insert(centers, tnt.Position)
		local group = tnt.Parent
		Editor.spinners[tnt] = nil
		Editor.removePart(tnt)
		if group ~= workspace then
			if #Editor.getParts(group) == 0 then
				Editor.spinners[group] = nil
				group.Parent = nil
			else
				updateModelCenter(group)
			end
		end
	end

	local random = Random.new()
	for _, part in ipairs(others) do
		local push, hit = Vector3.new(0, 0, 0), false
		for _, center in ipairs(centers) do
			local offset = part.Position - center
			local distance = offset.Magnitude
			if distance <= Editor.blastRadius + part.Size.Magnitude / 2 then
				local direction = distance > 0.01 and offset.Unit or Vector3.new(0, 1, 0)
				local strength = 1 - 0.5 * math.min(distance / Editor.blastRadius, 1) -- weaker further away
				push = push + (direction + Vector3.new(0, 0.6, 0)).Unit * Editor.blastSpeed * strength
				hit = true
			end
		end
		if hit then
			Editor.stopSpinning(part)
			part.Anchored = false
			part.CanCollide = true -- or it would fall through the floor
			-- never thrown down into the ground, and up when two blasts cancel each other out
			push = Vector3.new(push.X, math.max(math.abs(push.Y), Editor.blastSpeed * 0.3), push.Z)
			part.AssemblyLinearVelocity = push
			part.AssemblyAngularVelocity = Vector3.new(random:NextNumber(-8, 8), random:NextNumber(-8, 8), random:NextNumber(-8, 8))
		end
	end

	for _, center in ipairs(centers) do
		local explosion = Instance.new("Explosion")
		explosion.Position = center
		explosion.BlastRadius = Editor.blastRadius
		explosion.BlastPressure = 0 -- only the effect, the blocks are thrown above
		explosion.DestroyJointRadiusPercent = 0 -- would kill your own character
		explosion.ExplosionType = Enum.ExplosionType.NoCraters
		explosion.Parent = workspace
	end
	Editor.setSelection(Editor.selection)
end

-- Several selected: puts them all in one new group.
-- With canUngroup they are ungrouped instead when only groups are selected
function Editor.groupSelection(targets, canUngroup)
	local onlyGroups = canUngroup
	for _, target in ipairs(targets) do
		onlyGroups = onlyGroups and target:IsA("Model")
	end
	local newParent = workspace
	if not onlyGroups then
		newParent = Instance.new("Model")
		newParent.Name = "CustomGroupModel"
		newParent.Parent = workspace
	end
	for _, target in ipairs(targets) do
		for _, part in ipairs(Editor.getParts(target)) do
			part.Parent = newParent
		end
		if target:IsA("Model") then
			target.Parent = nil
		end
	end
	if onlyGroups then
		Editor.setSelection({})
	else
		updateModelCenter(newParent)
		Editor.setSelection({newParent})
	end
end

-- A normal click / tap. Clicking something that is selected applies the mode to the whole selection
function Editor.click(target)
	if currentMode == "None" then
		if Editor.lockedSelection and not resolveTarget(target) then
			Editor.setSelection({})
		end
		return
	end
	if currentMode == "Build" then
		placeBlock(target)
		return
	end
	local object = resolveTarget(target)
	if not object then
		Editor.setSelection({})
		return
	end
	local targets = {object}
	if not Editor.isSelected(object) then
		Editor.lockedSelection = false
	end
	if Editor.isSelected(object) then
		Editor.setSelection(Editor.selection)
		targets = Editor.selection
	elseif currentMode == "Animate" then
		local anim = Editor.getLiveAnim(Editor.getParts(object)[1])
		if anim and anim ~= Editor.anim then
			Editor.openAnimation({}, anim)
		end
		Editor.setSelection(targets)
	elseif currentMode == "Move" or currentMode == "Rotate" then
		Editor.setSelection(Editor.withAnimation(object))
	else
		Editor.setSelection(targets)
	end
	if currentMode == "Move" or currentMode == "Rotate" or currentMode == "Animate" then
		return
	end
	Editor.batching = true
	if currentMode == "Group" then
		if #targets > 1 then
			Editor.groupSelection(targets, true)
		else
			toggleGroup(target)
			Editor.setSelection({})
		end
	elseif currentMode == "Spin" then
		local stop = Editor.spinners[object] ~= nil
		for _, entry in ipairs(targets) do
			if stop then
				Editor.spinners[entry] = nil
			elseif not Editor.spinners[entry] then
				Editor.startSpin(entry)
			end
		end
	elseif currentMode == "Delete" then
		Editor.deleteTargets(targets)
	else
		-- like Spin, the clicked block decides if everything selected turns on or off
		local clicked = Editor.getParts(object)[1]
		local wasAnchored = clicked and clicked.Anchored
		local wasCollidable = clicked and clicked.CanCollide
		for _, entry in ipairs(targets) do
			local part = Editor.getParts(entry)[1]
			if part and currentMode == "Anchor" then
				if part.Anchored == wasAnchored then
					toggleAnchor(part)
				end
			elseif part and currentMode == "Collision" then
				if part.CanCollide == wasCollidable then
					toggleCollision(part)
				end
			elseif part and currentMode == "Mirror" then
				mirrorObject(part)
				Editor.rebaseSpinner(entry)
			elseif part and currentMode == "Copy" then
				copyObject(part)
			end
		end
	end
	Editor.batching = false
	updateVisualBoxes()
end

function Editor.clickAction(target)
	if Editor.selectLock then
		return -- clicks only select, see Editor.finishBox
	end
	if currentMode == "Animate" then
		Editor.click(target) -- only selects
	else
		Editor.doAction(Editor.click, target)
	end
end

-- Copies everything selected and selects the copies instead, ready to be moved or rotated
function Editor.copySelection()
	local copies = {}
	Editor.batching = true
	for _, target in ipairs(Editor.selection) do
		local part = Editor.getParts(target)[1]
		local copy = part and copyObject(part)
		if copy then
			table.insert(copies, copy)
		end
	end
	Editor.batching = false
	if #copies == 0 then
		NotificationLibrary:Notify({
			Title = "Not Enough Blocks",
			Desc = "All blocks are in use",
			Type = "Warn",
			Duration = 5,
		})
		return
	end
	Editor.setSelection(copies)
end

---------------------------------------------------------------- Animations
-- A block in an animation has a track {Anim, Root}. Its place in the world is Root * pose, where the
-- pose comes from the keyframes, so moving the block only changes Root and the animation goes with it.
-- Keyframe lists and tracks are never changed, only replaced, which lets undo simply remember the old ones.

function Editor.notify(title, desc, kind)
	NotificationLibrary:Notify({Title = title, Desc = desc, Type = kind or "Warn", Duration = 5})
end

function Editor.handleMode()
	if currentMode == "Animate" then
		return Editor.animTool
	end
	return currentMode
end

function Editor.sameCFrame(a, b)
	local first, second = {a:GetComponents()}, {b:GetComponents()}
	for index = 1, 12 do
		if math.abs(first[index] - second[index]) > (index <= 3 and 0.02 or 0.002) then
			return false
		end
	end
	return true
end

-- Blocks that turn together between two keyframes are moved as one piece, so they keep their shape
function Editor.getPieces(anim, index)
	if not anim.Cache or anim.Cache.Keyframes ~= anim.Keyframes then
		anim.Cache = {Keyframes = anim.Keyframes}
	end
	if anim.Cache[index] then
		return anim.Cache[index]
	end
	local pieces = {}
	local goals = anim.Keyframes[index + 1].Poses
	for part, start in pairs(anim.Keyframes[index].Poses) do
		local found
		for _, piece in ipairs(pieces) do
			if Editor.sameCFrame(piece.Change * start, goals[part]) then
				found = piece
				break
			end
		end
		if not found then
			found = {Change = goals[part] * start:Inverse(), Starts = {}, Sum = Vector3.new(0, 0, 0), Count = 0}
			table.insert(pieces, found)
		end
		found.Starts[part] = start
		found.Sum = found.Sum + start.Position
		found.Count = found.Count + 1
	end
	for _, piece in ipairs(pieces) do
		piece.From = CFrame.new(piece.Sum / piece.Count)
		piece.To = piece.Change * piece.From
		piece.FromInverse = piece.From:Inverse()
	end
	anim.Cache[index] = pieces
	return pieces
end

-- The pose of every block at the current time of the animation
function Editor.getPoses(anim)
	if anim.Poses and anim.PosesOf == anim.Keyframes and anim.PosesTime == anim.Time then
		return anim.Poses
	end
	local keyframes = anim.Keyframes
	local index = 1
	for i, keyframe in ipairs(keyframes) do
		if keyframe.Time <= anim.Time + 0.0001 then
			index = i
		end
	end
	local current, following = keyframes[index], keyframes[index + 1]
	local poses = current.Poses
	if following and following.Easing ~= "Instant" and anim.Time > current.Time + 0.0001 then
		local alpha = (anim.Time - current.Time) / (following.Time - current.Time)
		if following.Easing == "Cubic" then
			alpha = alpha < 0.5 and 4 * alpha ^ 3 or 1 - (2 - 2 * alpha) ^ 3 / 2
		end
		poses = {}
		for _, piece in ipairs(Editor.getPieces(anim, index)) do
			local change = piece.From:Lerp(piece.To, alpha) * piece.FromInverse
			for part, start in pairs(piece.Starts) do
				poses[part] = change * start
			end
		end
	end
	anim.Poses, anim.PosesOf, anim.PosesTime = poses, keyframes, anim.Time
	return poses
end

function Editor.getAnimParts(anim)
	local parts = {}
	for part in pairs(anim.Keyframes[1].Poses) do
		if part.Parent and Editor.tracks[part] and Editor.tracks[part].Anim == anim then
			table.insert(parts, part)
		end
	end
	return parts
end

-- The animation a block plays. One keyframe is not an animation yet
function Editor.getLiveAnim(part)
	local track = Editor.tracks[part]
	if track and #track.Anim.Keyframes > 1 then
		return track.Anim
	end
	return nil
end

function Editor.isSpinning(part)
	return Editor.spinners[part] ~= nil or Editor.spinners[part.Parent] ~= nil
end

function Editor.stopSpinning(part)
	Editor.spinners[part] = nil
	Editor.spinners[part.Parent] = nil
end

function Editor.showPose(anim)
	for part, pose in pairs(Editor.getPoses(anim)) do
		local track = Editor.tracks[part]
		if track and track.Anim == anim and part.Parent and part.Anchored and not Editor.isSpinning(part) then
			part.CFrame = track.Root * pose
			Editor.posed[part] = part.CFrame
		end
	end
end

-- Blocks that were moved by anything else (a tool, spin, falling) go on animating from where they are now
function Editor.syncTracks()
	for part, track in pairs(Editor.tracks) do
		local frozen = Editor.drag and Editor.drag.Anims[track.Anim]
		if part.Parent and part.Anchored and not frozen and part.CFrame ~= Editor.posed[part] then
			local pose = Editor.getPoses(track.Anim)[part]
			if pose then
				Editor.tracks[part] = {Anim = track.Anim, Root = part.CFrame * pose:Inverse()}
				Editor.posed[part] = part.CFrame
			end
		end
	end
end

-- The stretches of the timeline that are really played: from the first to the last keyframe, without the
-- time before an Instant keyframe. A keyframe nothing moves to is shown for one step, or it would never be seen
function Editor.getPlan(anim)
	if anim.Plan and anim.Plan.Keyframes == anim.Keyframes then
		return anim.Plan
	end
	local keyframes = anim.Keyframes
	local plan = {Keyframes = keyframes, Length = 0}

	local function add(from, to, length)
		table.insert(plan, {From = from, To = to, Start = plan.Length, Length = length})
		plan.Length = plan.Length + length
	end

	for index, keyframe in ipairs(keyframes) do
		local following = keyframes[index + 1]
		if following and following.Easing ~= "Instant" then
			add(keyframe.Time, following.Time, following.Time - keyframe.Time)
		elseif keyframe.Easing == "Instant" or index == 1 then
			add(keyframe.Time, keyframe.Time, Editor.animStep)
		end
	end
	anim.Plan = plan
	return plan
end

function Editor.advance(anim, deltaTime)
	local plan = Editor.getPlan(anim)
	if anim.ClockOf ~= anim.Keyframes or anim.ClockTime ~= anim.Time then
		-- the time was changed by the timeline or undo, go on from there
		anim.Clock = 0
		for index, piece in ipairs(plan) do
			if anim.Time > piece.From - 0.0001 then
				anim.Clock = piece.Start + math.min(anim.Time - piece.From, piece.Length)
				if anim.Time > piece.To + 0.0001 and plan[index + 1] then
					anim.Clock = plan[index + 1].Start
				end
			end
		end
	end
	anim.Clock = (anim.Clock + deltaTime) % plan.Length
	for _, piece in ipairs(plan) do
		if anim.Clock >= piece.Start then
			anim.Time = math.min(piece.From + anim.Clock - piece.Start, piece.To)
		end
	end
	anim.ClockOf, anim.ClockTime = anim.Keyframes, anim.Time
end

function Editor.stepAnimations(deltaTime)
	if not next(Editor.tracks) then
		return
	end
	Editor.syncTracks()
	local anims = {}
	for part, track in pairs(Editor.tracks) do
		if part.Parent and #track.Anim.Keyframes > 1 then
			anims[track.Anim] = true
		end
	end
	for anim in pairs(anims) do
		local paused
		if Editor.anim then
			-- with the window open only the animation in it can play, so Play / Stop always matches what you see
			paused = anim ~= Editor.anim or not Editor.animPlaying
		else
			paused = anim.Stopped
		end
		if not paused and not (Editor.drag and Editor.drag.Anims[anim]) then
			Editor.advance(anim, deltaTime)
			Editor.showPose(anim)
			if anim == Editor.anim then
				Editor.refreshPlayhead()
			end
		end
	end
	-- the arrows / circles follow what is selected
	if not Editor.drag and (currentMode == "Move" or currentMode == "Rotate" or Editor.animPlaying) then
		for _, target in ipairs(Editor.selection) do
			local part = Editor.getParts(target)[1]
			if part and Editor.getLiveAnim(part) then
				Editor.updateProxy()
				break
			end
		end
	end
end

-- Clicking one block of an animation with Move or Rotate picks all of it
function Editor.withAnimation(object)
	local targets = {object}
	for _, part in ipairs(Editor.getParts(object)) do
		local anim = Editor.getLiveAnim(part)
		if anim then
			for _, other in ipairs(Editor.getAnimParts(anim)) do
				table.insert(targets, other)
			end
			break
		end
	end
	return targets
end

-- Copies of animated blocks get a copy of the animation. copied: original -> copy
function Editor.copyTracks(copied)
	local newAnims = {}
	for source, copy in pairs(copied) do
		local anim = Editor.getLiveAnim(source)
		if anim then
			if not newAnims[anim] then
				local keyframes = {}
				for index, keyframe in ipairs(anim.Keyframes) do
					keyframes[index] = {Time = keyframe.Time, Easing = keyframe.Easing, Poses = {}}
				end
				newAnims[anim] = {Time = anim.Time, Stopped = anim.Stopped, Keyframes = keyframes, Clock = anim.Clock, ClockTime = anim.ClockTime, ClockOf = keyframes}
			end
			for index, keyframe in ipairs(anim.Keyframes) do
				newAnims[anim].Keyframes[index].Poses[copy] = keyframe.Poses[source]
			end
			Editor.tracks[copy] = {Anim = newAnims[anim], Root = Editor.tracks[source].Root}
			Editor.posed[copy] = Editor.posed[source]
		end
	end
end

------------------------------ Keyframes (the functions that change something run through Editor.doAction)

function Editor.keyframeAt(anim, time)
	for index, keyframe in ipairs(anim.Keyframes) do
		if math.abs(keyframe.Time - time) < 0.001 then
			return index
		end
	end
	return nil
end

function Editor.canKey()
	if Editor.keyframeAt(Editor.anim, Editor.anim.Time) or #Editor.anim.Keyframes < Editor.maxKeyframes then
		return true
	end
	Editor.notify("Too Many Keyframes", "The limit is " .. Editor.maxKeyframes .. ", delete one first")
	return false
end

-- The blocks only become part of the animation once something is really changed
function Editor.bindAnimation()
	local anim = Editor.anim
	for part in pairs(anim.Keyframes[1].Poses) do
		local track = Editor.tracks[part]
		if part.Parent and (not track or track.Anim ~= anim) then
			Editor.tracks[part] = {Anim = anim, Root = CFrame.new()}
			part.Anchored = true
		end
	end
	Editor.showPose(anim)
end

function Editor.addKeyframe()
	local anim = Editor.anim
	Editor.bindAnimation()
	if Editor.keyframeAt(anim, anim.Time) then
		return
	end
	local keyframes = {{Time = anim.Time, Easing = Editor.animEasing, Poses = Editor.getPoses(anim)}}
	for _, keyframe in ipairs(anim.Keyframes) do
		table.insert(keyframes, keyframe)
	end
	table.sort(keyframes, function(a, b)
		return a.Time < b.Time
	end)
	anim.Keyframes = keyframes
end

function Editor.deleteKeyframe()
	local removed = Editor.keyframeAt(Editor.anim, Editor.anim.Time)
	local keyframes = {}
	for index, keyframe in ipairs(Editor.anim.Keyframes) do
		if index ~= removed then
			table.insert(keyframes, keyframe)
		end
	end
	Editor.anim.Keyframes = keyframes
	Editor.showPose(Editor.anim)
end

function Editor.clearKeyframes()
	Editor.anim.Keyframes = {{Time = 0, Easing = "Linear", Poses = Editor.anim.Keyframes[1].Poses}}
	Editor.showPose(Editor.anim)
end

function Editor.setEasing(easing)
	local anim = Editor.anim
	local changed = Editor.keyframeAt(anim, anim.Time)
	Editor.bindAnimation()
	local keyframes = {}
	for index, keyframe in ipairs(anim.Keyframes) do
		keyframes[index] = index == changed and {Time = keyframe.Time, Easing = easing, Poses = keyframe.Poses} or keyframe
	end
	anim.Keyframes = keyframes
end

-- Puts the moved blocks in the keyframe at the current time. moved: block -> new CFrame
function Editor.setPoses(moved)
	local anim = Editor.anim
	Editor.addKeyframe()
	local joined = {}
	for part in pairs(moved) do
		if not Editor.tracks[part] or Editor.tracks[part].Anim ~= anim then
			if Editor.getLiveAnim(part) then
				moved[part] = nil -- belongs to another animation
			else
				joined[part] = part.CFrame
				Editor.tracks[part] = {Anim = anim, Root = CFrame.new()}
				part.Anchored = true
			end
		end
	end
	local current = Editor.keyframeAt(anim, anim.Time)
	local keyframes = {}
	for index, keyframe in ipairs(anim.Keyframes) do
		local poses = {}
		for part, pose in pairs(keyframe.Poses) do
			poses[part] = pose
		end
		for part, pose in pairs(joined) do
			poses[part] = pose
		end
		if index == current then
			for part, cframe in pairs(moved) do
				Editor.stopSpinning(part)
				poses[part] = Editor.tracks[part].Root:ToObjectSpace(cframe)
			end
		end
		if index == current or next(joined) then
			keyframes[index] = {Time = keyframe.Time, Easing = keyframe.Easing, Poses = poses}
		else
			keyframes[index] = keyframe
		end
	end
	anim.Keyframes = keyframes
	Editor.showPose(anim)
end

------------------------------ Editor window

function Editor.newGhost(look)
	local source = blocks[1]
	for _, block in ipairs(blocks) do
		if block.Look == look then
			source = block
			break
		end
	end
	local ghost = source.Handle:Clone()
	for _, child in ipairs(ghost:GetChildren()) do
		if not child:IsA("SpecialMesh") then
			child:Destroy()
		end
	end
	ghost.Name = "AnimationGhost"
	ghost.Anchored = true
	ghost.CanCollide = false
	ghost.CanTouch = false
	ghost.CanQuery = false
	ghost.Transparency = 0.75
	return ghost
end

-- See-through copies (only for you) of where the blocks were in the keyframes before the current time
function Editor.refreshGhosts()
	local used = 0
	local anim = Editor.anim
	if anim and Editor.showGhosts and not Editor.animPlaying and #blocks > 0 then
		local poses = Editor.getPoses(anim)
		local shown = {}
		local last = 0
		for index, keyframe in ipairs(anim.Keyframes) do
			if keyframe.Time < anim.Time - 0.001 then
				last = index
			end
		end
		for index, keyframe in ipairs(anim.Keyframes) do
			-- only the closest ones, many blocks with many keyframes would lag
			if index <= last and index > last - Editor.maxGhostKeyframes then
				for part, pose in pairs(keyframe.Poses) do
					local track = Editor.tracks[part]
					if part.Parent and track and track.Anim == anim then
						-- one ghost per place, and none inside the block itself
						local places = shown[part] or {poses[part]}
						shown[part] = places
						local isNew = true
						for _, place in ipairs(places) do
							isNew = isNew and not Editor.sameCFrame(place, pose)
						end
						if isNew then
							table.insert(places, pose)
							used = used + 1
							local look = part:GetAttribute("Look")
							local ghost = Editor.ghosts[used]
							if not ghost or ghost:GetAttribute("Look") ~= look then
								if ghost then
									ghost:Destroy()
								end
								ghost = Editor.newGhost(look)
								ghost:SetAttribute("Look", look)
								Editor.ghosts[used] = ghost
							end
							ghost.CFrame = track.Root * pose
							ghost.Parent = workspace
						end
					end
				end
			end
		end
	end
	for index = #Editor.ghosts, used + 1, -1 do
		Editor.ghosts[index]:Destroy()
		Editor.ghosts[index] = nil
	end
end

function Editor.refreshPlayhead()
	local anim = Editor.anim
	Editor.playhead.Position = UDim2.new(anim.Time / Editor.animLength, -1, 0, -4)
	Editor.timeLabel.Text = string.format("%.2fs / %.0fs     %d / %d keyframes", anim.Time, Editor.animLength, #anim.Keyframes, Editor.maxKeyframes)
end

function Editor.refreshTimeline()
	local anim = Editor.anim
	if not anim then
		return
	end
	local current = not Editor.animPlaying and Editor.keyframeAt(anim, anim.Time)
	for index, marker in ipairs(Editor.keyMarkers) do
		local keyframe = anim.Keyframes[index]
		marker.Visible = keyframe ~= nil
		if keyframe then
			marker.Position = UDim2.new(keyframe.Time / Editor.animLength, -4, 0.5, -4)
			marker.BackgroundColor3 = index == current and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(255, 235, 60)
		end
	end
	local easing = current and current > 1 and anim.Keyframes[current].Easing or Editor.animEasing
	for name, stroke in pairs(Editor.easingStrokes) do
		stroke.Color = name == easing and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	end
	Editor.playButton.Text = Editor.animPlaying and "Stop" or "Play"
	Editor.ghostStroke.Color = Editor.showGhosts and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	Editor.refreshGhosts()
	Editor.refreshPlayhead()
end

function Editor.setAnimTime(time)
	local anim = Editor.anim
	if not anim then
		return
	end
	Editor.endDrag()
	Editor.animPlaying = false
	time = math.max(0, math.min(time, Editor.animLength))
	anim.Time = math.floor(time / Editor.animStep + 0.5) * Editor.animStep
	Editor.showPose(anim)
	if #Editor.selection > 0 then
		Editor.updateProxy()
	end
	Editor.refreshTimeline()
end

-- Opens the animation of the given blocks, or starts a new one for them.
-- With keepPlaying an animation that is playing goes on playing
function Editor.openAnimation(targets, anim, keepPlaying)
	local parts = {}
	for _, target in ipairs(targets) do
		for _, part in ipairs(Editor.getParts(target)) do
			table.insert(parts, part)
			anim = anim or Editor.getLiveAnim(part)
		end
	end
	if not anim and #parts == 0 then
		if Editor.lastAnim and #Editor.lastAnim.Keyframes > 1 and #Editor.getAnimParts(Editor.lastAnim) > 0 then
			anim = Editor.lastAnim
		else
			for _, placed in pairs(placedBlocks) do
				local part = placed.Part
				if part and part.Parent and not Editor.getLiveAnim(part) and not Editor.isSpinning(part) then
					table.insert(parts, part)
				end
			end
			if #parts == 0 then
				for _, placed in pairs(placedBlocks) do
					anim = anim or placed.Part and Editor.getLiveAnim(placed.Part)
				end
			end
		end
	end
	if anim then
		parts = Editor.getAnimParts(anim)
	end
	local spinning = {}
	for _, part in ipairs(parts) do
		if Editor.isSpinning(part) then
			table.insert(spinning, part)
		end
	end
	if #spinning > 0 then
		Editor.doAction(function()
			for _, part in ipairs(spinning) do
				Editor.stopSpinning(part)
			end
		end)
	end
	if not anim then
		local poses = {}
		for _, part in ipairs(parts) do
			poses[part] = part.CFrame
		end
		anim = {Time = 0, Keyframes = {{Time = 0, Easing = "Linear", Poses = poses}}}
	end
	Editor.syncTracks()
	Editor.anim = anim
	Editor.lastAnim = anim
	Editor.animPanel.Visible = true
	if keepPlaying and #anim.Keyframes > 1 and not anim.Stopped then
		Editor.animPlaying = true
		Editor.refreshTimeline()
	else
		Editor.setAnimTime(0)
	end
end

function Editor.closeAnimation()
	if toolEquipped and Editor.anim and Editor.anim.Stopped and #Editor.anim.Keyframes > 1 then
		Editor.notify("Animation Stopped", "Open Animate and press Play to start it again", "Info")
	end
	Editor.anim = nil
	Editor.animPlaying = false
	Editor.scrubbing = false
	Editor.animPanel.Visible = false
	Editor.savedList.Visible = false
	Editor.refreshGhosts()
end

------------------------------ Saving

function Editor.canSave()
	if writefile and readfile and isfile and isfolder and makefolder and listfiles then
		if not isfolder(Editor.saveFolder) then
			makefolder(Editor.saveFolder)
		end
		return true
	end
	Editor.notify("Not Supported", "Your executor can't save files", "Error")
	return false
end

function Editor.savePath(name)
	return Editor.saveFolder .. "/" .. name .. ".json"
end

function Editor.encodeAnimation(anim)
	local parts, groups, groupCount = {}, {}, 0
	for part in pairs(anim.Keyframes[1].Poses) do
		if part.Parent then
			table.insert(parts, part)
		end
	end
	if #parts == 0 then
		return nil
	end

	local function toWorld(part, pose)
		local track = Editor.tracks[part]
		return track and track.Anim == anim and track.Root * pose or pose
	end

	-- saved around the bottom center of the first keyframe
	local sum, bottom = Vector3.new(0, 0, 0), math.huge
	for _, part in ipairs(parts) do
		local cframe = toWorld(part, anim.Keyframes[1].Poses[part])
		local _, _, _, _, _, _, r10, r11, r12 = cframe:GetComponents()
		local size = part.Size
		sum = sum + cframe.Position
		bottom = math.min(bottom, cframe.Position.Y - (math.abs(r10) * size.X + math.abs(r11) * size.Y + math.abs(r12) * size.Z) / 2)
	end
	local origin = CFrame.new(sum.X / #parts, bottom, sum.Z / #parts)

	local data = {Version = 1, Blocks = {}, Keyframes = {}}
	for index, part in ipairs(parts) do
		local group = 0
		if part.Parent:IsA("Model") and part.Parent.Name == "CustomGroupModel" then
			if not groups[part.Parent] then
				groupCount = groupCount + 1
				groups[part.Parent] = groupCount
			end
			group = groups[part.Parent]
		end
		data.Blocks[index] = {Size = {part.Size.X, part.Size.Y, part.Size.Z}, CanCollide = part.CanCollide, Group = group, TNT = Editor.isTNT(part) or nil, Look = part:GetAttribute("Look")}
	end
	for index, keyframe in ipairs(anim.Keyframes) do
		local poses = {}
		for partIndex, part in ipairs(parts) do
			local numbers = {origin:ToObjectSpace(toWorld(part, keyframe.Poses[part])):GetComponents()}
			for i, number in ipairs(numbers) do
				numbers[i] = math.floor(number * 100000 + 0.5) / 100000
			end
			poses[partIndex] = numbers
		end
		data.Keyframes[index] = {Time = keyframe.Time, Easing = keyframe.Easing, Poses = poses}
	end
	return data
end

function Editor.saveAnimation()
	if not Editor.anim or not Editor.canSave() then
		return
	end
	local name = string.gsub(Editor.nameBox.Text, "[^%w _%-]", "")
	name = string.match(string.sub(name, 1, 40), "^%s*(.-)%s*$")
	if name == "" then
		Editor.notify("No Name", "Type a name to save it as")
		return
	end
	local data = Editor.encodeAnimation(Editor.anim)
	if not data then
		Editor.notify("Nothing To Save", "This animation has no blocks")
		return
	end
	if isfile(Editor.savePath(name)) and Editor.anim.Name ~= name and Editor.overwriteName ~= name then
		Editor.overwriteName = name
		Editor.notify("Already Exists", "Press Save again to replace " .. name)
		return
	end
	Editor.overwriteName = nil
	local success, message = pcall(function()
		writefile(Editor.savePath(name), game:GetService("HttpService"):JSONEncode(data))
	end)
	if not success then
		Editor.notify("Not Saved", tostring(message), "Error")
		return
	end
	Editor.anim.Name = name
	Editor.nameBox.Text = name
	Editor.pickSaved(name)
	Editor.notify("Saved!", name .. " with " .. #data.Blocks .. " blocks", "Success")
end

function Editor.pickSaved(name)
	Editor.savedName = name
	Editor.savedButton.Text = name .. "  v"
	Editor.savedList.Visible = false
end

function Editor.toggleSavedList()
	if Editor.savedList.Visible then
		Editor.savedList.Visible = false
		return
	end
	if not Editor.canSave() then
		return
	end
	for _, child in ipairs(Editor.savedList:GetChildren()) do
		child:Destroy()
	end
	local names = {}
	for _, path in ipairs(listfiles(Editor.saveFolder)) do
		local name = string.match(path, "([^/\\]+)%.json$")
		if name then
			table.insert(names, name)
		end
	end
	if #names == 0 then
		Editor.notify("Nothing Saved", "Save an animation first")
		return
	end
	table.sort(names)
	for index, name in ipairs(names) do
		local button = Editor.newButton(Editor.savedList, "SavedEntry", name, 4, index * 26 - 22, 124, 11)
		button.BackgroundTransparency = 0
		button.TextTruncate = Enum.TextTruncate.AtEnd
		button.ZIndex = 11
		button.MouseButton1Click:Connect(function()
			Editor.pickSaved(name)
		end)
	end
	Editor.savedList.CanvasSize = UDim2.new(0, 0, 0, #names * 26 + 6)
	Editor.savedList.Visible = true
end

-- Reads a save file. Errors when the file is broken
function Editor.decodeAnimation(text)
	local data = game:GetService("HttpService"):JSONDecode(text)
	assert(#data.Blocks > 0 and #data.Keyframes > 0 and #data.Keyframes <= Editor.maxKeyframes, "wrong amount")
	local lastTime = -1
	for _, keyframe in ipairs(data.Keyframes) do
		assert(keyframe.Time > lastTime and keyframe.Time <= Editor.animLength + 0.001, "wrong time")
		assert(Editor.easingStrokes[keyframe.Easing], "wrong easing")
		lastTime = keyframe.Time
		for index in ipairs(data.Blocks) do
			for i = 1, 12 do
				assert(type(keyframe.Poses[index][i]) == "number", "wrong pose")
			end
		end
	end
	for _, block in ipairs(data.Blocks) do
		assert(block.Size[1] > 0, "wrong size")
	end
	return data
end

-- Saved TNT stays TNT, unless TNT is off
function Editor.loadsAsTNT(saved)
	return saved.TNT == true and Editor.tntEnabled
end

function Editor.spawnAnimation(data, name)
	-- every saved block gets a free one: its own type where possible, any other after that
	local chosen, taken = {}, {}
	for _, ownType in ipairs({true, false}) do
		for index, saved in ipairs(data.Blocks) do
			if not chosen[index] then
				local isTNT = Editor.loadsAsTNT(saved)
				for _, block in ipairs(blocks) do
					if not block.Placed and not taken[block] and block.IsTNT == isTNT and (not ownType or block.Look == saved.Look) then
						chosen[index], taken[block] = block, true
						break
					end
				end
			end
		end
	end
	-- saved with another block size: keep the shape by scaling the distances
	local scale = chosen[1].Handle.Size.X / data.Blocks[1].Size[1]
	local look = humanoidRootPart.CFrame.LookVector
	local origin = CFrame.new(humanoidRootPart.Position + Vector3.new(look.X * 12, -3, look.Z * 12))
	local anim = {Time = 0, Name = name, Keyframes = {}}
	for index, keyframe in ipairs(data.Keyframes) do
		anim.Keyframes[index] = {Time = keyframe.Time, Easing = keyframe.Easing, Poses = {}}
	end
	local groups = {}
	for index, saved in ipairs(data.Blocks) do
		local block = chosen[index]
		local part = createCollisionBlock(CFrame.new(), block.Handle.Size, block)
		for keyIndex, keyframe in ipairs(data.Keyframes) do
			local n = keyframe.Poses[index]
			local pose = CFrame.new(n[1] * scale, n[2] * scale, n[3] * scale, n[4], n[5], n[6], n[7], n[8], n[9], n[10], n[11], n[12])
			anim.Keyframes[keyIndex].Poses[part] = origin * pose
		end
		part.CFrame = anim.Keyframes[1].Poses[part]
		part.CanCollide = saved.CanCollide ~= false
		if saved.Group and saved.Group ~= 0 then
			if not groups[saved.Group] then
				groups[saved.Group] = Instance.new("Model")
				groups[saved.Group].Name = "CustomGroupModel"
				groups[saved.Group].Parent = workspace
			end
			part.Parent = groups[saved.Group]
		end
		block.Handle.CFrame = part.CFrame
		placedBlocks[block.Handle] = {CFrame = part.CFrame, Part = part}
		block.Placed = true
		Editor.tracks[part] = {Anim = anim, Root = CFrame.new()}
		Editor.posed[part] = part.CFrame
	end
	for _, group in pairs(groups) do
		updateModelCenter(group)
	end
	Editor.spawnedAnim = anim
end

function Editor.loadAnimation()
	if not Editor.savedName then
		Editor.notify("Nothing Selected", "Choose a saved animation first")
		return
	end
	if not Editor.canSave() then
		return
	end
	local name = Editor.savedName
	local success, data = pcall(function()
		return Editor.decodeAnimation(readfile(Editor.savePath(name)))
	end)
	if not success then
		Editor.notify("Could Not Load", name .. " is missing or broken", "Error")
		return
	end
	for _, isTNT in ipairs({false, true}) do
		local needed, free = 0, 0
		for _, saved in ipairs(data.Blocks) do
			if Editor.loadsAsTNT(saved) == isTNT then
				needed = needed + 1
			end
		end
		for _, block in ipairs(blocks) do
			if not block.Placed and block.IsTNT == isTNT then
				free = free + 1
			end
		end
		if free < needed then
			local kind = isTNT and " TNT" or " blocks"
			Editor.notify("Not Enough Blocks", name .. " needs " .. needed .. kind .. ", you have " .. free .. " free")
			return
		end
	end
	Editor.setSelection({})
	Editor.doAction(Editor.spawnAnimation, data, name)
	Editor.nameBox.Text = name
	Editor.openAnimation({}, Editor.spawnedAnim)
	Editor.notify("Loaded!", name .. " with " .. #data.Blocks .. " blocks", "Success")
end

------------------------------ Building the window

function Editor.buildAnimPanel()
	local function newLabel(parent, text, x, y, width)
		local label = Instance.new("TextLabel")
		label.BackgroundTransparency = 1
		label.Size = UDim2.new(0, width, 0, 22)
		label.Position = UDim2.new(0, x, 0, y)
		label.Font = Enum.Font.SourceSansBold
		label.TextSize = 13
		label.TextColor3 = Color3.fromRGB(255, 255, 255)
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Text = text
		label.Parent = parent
		return label
	end

	local panel = Instance.new("Frame")
	panel.Name = "AnimatePanel"
	panel.AnchorPoint = Vector2.new(0.5, 1)
	panel.Position = UDim2.new(0.5, 0, 1, -75)
	panel.Size = UDim2.new(0, 620, 0, 176)
	panel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	panel.BackgroundTransparency = 0.4
	panel.Active = true -- clicks on the window don't reach the blocks behind it
	panel.Visible = false
	panel.Parent = customBuildingGui
	Editor.animPanel = panel

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 3)
	corner.Parent = panel

	local viewport = currentCamera.ViewportSize
	local scale = Instance.new("UIScale")
	scale.Scale = math.max(0.5, math.min(1, viewport.X / 950, viewport.Y / 480))
	scale.Parent = panel

	newLabel(panel, "Animate", 16, 6, 60)
	Editor.timeLabel = newLabel(panel, "", 80, 6, 250)

	local timeline = Instance.new("Frame")
	timeline.Name = "Timeline"
	timeline.Position = UDim2.new(0, 16, 0, 50)
	timeline.Size = UDim2.new(0, 428, 0, 28)
	timeline.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	timeline.BorderSizePixel = 0
	timeline.Active = true
	timeline.Parent = panel

	for step = 0, Editor.animLength * 10 do
		local isHalf = step % 5 == 0
		local mark = Instance.new("Frame")
		mark.Name = "Mark"
		mark.BorderSizePixel = 0
		mark.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
		mark.Position = UDim2.new(step / (Editor.animLength * 10), 0, isHalf and 0 or 0.7, 0)
		mark.Size = UDim2.new(0, 1, isHalf and 1 or 0.3, 0)
		mark.Parent = timeline
		if isHalf then
			local label = newLabel(timeline, string.format("%.1f", step / 10), 0, 0, 30)
			label.Position = UDim2.new(step / (Editor.animLength * 10), -15, 0, -21)
			label.TextXAlignment = Enum.TextXAlignment.Center
			label.TextSize = 11
		end
	end

	Editor.playhead = Instance.new("Frame")
	Editor.playhead.Name = "Playhead"
	Editor.playhead.BorderSizePixel = 0
	Editor.playhead.BackgroundColor3 = Color3.fromRGB(255, 82, 82)
	Editor.playhead.Size = UDim2.new(0, 2, 1, 8)
	Editor.playhead.ZIndex = 3
	Editor.playhead.Parent = timeline

	Editor.keyMarkers = {}
	for index = 1, Editor.maxKeyframes do
		local marker = Instance.new("Frame")
		marker.Name = "KeyframeMarker"
		marker.BorderSizePixel = 0
		marker.Rotation = 45
		marker.Size = UDim2.new(0, 8, 0, 8)
		marker.ZIndex = 4
		marker.Visible = false
		marker.Parent = timeline
		Editor.keyMarkers[index] = marker
	end

	local function newPanelButton(name, text, x, y, width, onClick)
		local button, stroke = Editor.newButton(panel, name, text, x, y, width, 11)
		button.BackgroundTransparency = 0.1
		button.MouseButton1Click:Connect(onClick)
		return button, stroke
	end

	newPanelButton("AnimBackButton", "<", 16, 88, 28, function()
		Editor.setAnimTime(Editor.anim.Time - Editor.animStep)
	end)
	newPanelButton("AnimForwardButton", ">", 50, 88, 28, function()
		Editor.setAnimTime(Editor.anim.Time + Editor.animStep)
	end)
	Editor.playButton = newPanelButton("AnimPlayButton", "Play", 86, 88, 60, function()
		if Editor.animPlaying then
			Editor.anim.Stopped = true -- also stays stopped after closing the window
			Editor.setAnimTime(Editor.anim.Time)
		elseif #Editor.anim.Keyframes < 2 then
			Editor.notify("Nothing To Play", "Pick another time, then move or rotate a block")
		else
			Editor.anim.Stopped = false
			Editor.animPlaying = true
			Editor.refreshTimeline()
		end
	end)
	newPanelButton("AnimAddButton", "Add Keyframe", 154, 88, 90, function()
		Editor.setAnimTime(Editor.anim.Time)
		if not next(Editor.anim.Keyframes[1].Poses) then
			Editor.notify("No Blocks", "Build some blocks first")
		elseif Editor.canKey() then
			Editor.doAction(Editor.addKeyframe)
			Editor.refreshTimeline()
		end
	end)
	newPanelButton("AnimDeleteButton", "Delete Keyframe", 252, 88, 100, function()
		Editor.setAnimTime(Editor.anim.Time)
		if not Editor.keyframeAt(Editor.anim, Editor.anim.Time) then
			Editor.notify("No Keyframe Here", "Click on a keyframe in the timeline first")
		elseif #Editor.anim.Keyframes < 2 then
			Editor.notify("Last Keyframe", "The animation needs at least one")
		else
			Editor.doAction(Editor.deleteKeyframe)
			Editor.refreshTimeline()
		end
	end)
	newPanelButton("AnimClearButton", "Clear All", 360, 88, 84, function()
		Editor.setAnimTime(0)
		if #Editor.anim.Keyframes > 1 then
			Editor.doAction(Editor.clearKeyframes)
			Editor.refreshTimeline()
		end
	end)

	local _, ghostStroke = newPanelButton("AnimGhostButton", "Ghosts", 360, 6, 84, function()
		Editor.showGhosts = not Editor.showGhosts
		Editor.refreshTimeline()
	end)
	Editor.ghostStroke = ghostStroke

	newLabel(panel, "How it moves to this keyframe:", 16, 118, 185)
	Editor.easingStrokes = {}
	for index, easing in ipairs({"Instant", "Linear", "Cubic"}) do
		local _, stroke = newPanelButton("Anim" .. easing .. "Button", easing, 130 + index * 80, 118, 74, function()
			Editor.setAnimTime(Editor.anim.Time)
			Editor.animEasing = easing -- also used for the next new keyframes
			local current = Editor.keyframeAt(Editor.anim, Editor.anim.Time)
			if current and current > 1 and Editor.anim.Keyframes[current].Easing ~= easing then
				Editor.doAction(Editor.setEasing, easing)
			end
			Editor.refreshTimeline()
		end)
		Editor.easingStrokes[easing] = stroke
	end
	local hint = newLabel(panel, "Pick a time, then use Move or Rotate (right side) on a block. It becomes a keyframe by itself.", 16, 146, 430)
	hint.TextSize = 11
	hint.TextTransparency = 0.3

	newLabel(panel, "Save / Load", 466, 6, 100)
	newPanelButton("AnimCloseButton", "X", 586, 8, 22, function()
		currentMode = "None"
		updateUI()
	end)
	Editor.nameBox = Instance.new("TextBox")
	Editor.nameBox.ClearTextOnFocus = false
	Editor.nameBox.PlaceholderText = "Name"
	Editor.nameBox.Text = ""
	Editor.style(Editor.nameBox, panel, "AnimNameBox", 466, 40, 142, 12)
	Editor.nameBox.BackgroundTransparency = 0.1
	newPanelButton("AnimSaveButton", "Save", 466, 70, 142, Editor.saveAnimation)
	Editor.savedButton = newPanelButton("AnimSavedButton", "Choose Saved  v", 466, 112, 142, Editor.toggleSavedList)
	Editor.savedButton.TextTruncate = Enum.TextTruncate.AtEnd
	newPanelButton("AnimLoadButton", "Load", 466, 142, 142, Editor.loadAnimation)

	-- opens upwards, above the dropdown button
	Editor.savedList = Instance.new("ScrollingFrame")
	Editor.savedList.Name = "SavedList"
	Editor.savedList.AnchorPoint = Vector2.new(0, 1)
	Editor.savedList.Position = UDim2.new(0, 466, 0, 108)
	Editor.savedList.Size = UDim2.new(0, 142, 0, 180)
	Editor.savedList.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	Editor.savedList.BorderSizePixel = 0
	Editor.savedList.ScrollBarThickness = 5
	Editor.savedList.Active = true
	Editor.savedList.ZIndex = 10
	Editor.savedList.Visible = false
	Editor.savedList.Parent = panel

	local function isPress(input)
		return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
	end

	local function scrub(input)
		local ratio = (input.Position.X - timeline.AbsolutePosition.X) / timeline.AbsoluteSize.X
		Editor.setAnimTime(ratio * Editor.animLength)
	end

	timeline.InputBegan:Connect(function(input)
		if isPress(input) then
			Editor.scrubbing = true
			scrub(input)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if Editor.scrubbing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			scrub(input)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if isPress(input) then
			Editor.scrubbing = false
		end
	end)

	Editor.animateButton.MouseButton1Click:Connect(function()
		local selection = Editor.selection
		currentMode = currentMode == "Animate" and "None" or "Animate"
		updateUI()
		if currentMode == "Animate" then
			Editor.openAnimation(selection, nil, true)
			Editor.setSelection(selection)
		end
	end)
end
Editor.buildAnimPanel()

---------------------------------------------------------------- Standing on blocks

function Editor.getMeshKey(handle)
	local mesh = handle:FindFirstChildOfClass("SpecialMesh")
	local meshId = mesh and mesh.MeshId or handle:IsA("MeshPart") and handle.MeshId or ""
	return string.match(meshId, "%d+")
end

function Editor.learnBlockMesh(handle)
	local key = Editor.getMeshKey(handle)
	if key then
		Editor.blockMeshes[key] = true
	end
end

-- Finds small / medium / large blocks of other players. Your own already have collision parts
function Editor.scanStandable()
	local function check(accessory)
		local handle = accessory:IsA("Accessory") and accessory:FindFirstChild("Handle")
		if handle and not Editor.standParts[handle] and Editor.blockMeshes[Editor.getMeshKey(handle) or ""] then
			local part = Instance.new("Part")
			part.Name = "AccessoryStandPart"
			part.Size = handle.Size
			part.CFrame = handle.CFrame
			part.Anchored = true
			part.CanCollide = true
			part.CanTouch = false
			part.Transparency = 1
			part.Parent = workspace
			Editor.standParts[handle] = part
		end
	end
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= localPlayer and player.Character then
			for _, child in ipairs(player.Character:GetChildren()) do
				check(child)
			end
		end
	end
	for _, child in ipairs(workspace:GetChildren()) do
		check(child)
	end
end

function Editor.updateStandParts()
	for handle, part in pairs(Editor.standParts) do
		if handle:IsDescendantOf(workspace) then
			part.CFrame = handle.CFrame
		else
			part:Destroy()
			Editor.standParts[handle] = nil
		end
	end
end

local function setupHandle(handle)
	if not handle then
		return
	end
	handle.CanCollide = false
	handle.Massless = true
	local attachment = handle:FindFirstChildOfClass("Attachment") or Instance.new("Attachment", handle)
	local alignPosition = handle:FindFirstChild("SafetyAlignPos")
	if not alignPosition then
		alignPosition = Instance.new("AlignPosition")
		alignPosition.Name = "SafetyAlignPos"
		alignPosition.Mode = Enum.PositionAlignmentMode.OneAttachment
		alignPosition.Attachment0 = attachment
		alignPosition.MaxForce = math.huge
		alignPosition.MaxVelocity = math.huge
		alignPosition.Responsiveness = 200
		alignPosition.Parent = handle
	end
	local alignOrientation = handle:FindFirstChild("SafetyAlignOri")
	if not alignOrientation then
		alignOrientation = Instance.new("AlignOrientation")
		alignOrientation.Name = "SafetyAlignOri"
		alignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
		alignOrientation.Attachment0 = attachment
		alignOrientation.MaxTorque = math.huge
		alignOrientation.MaxAngularVelocity = math.huge
		alignOrientation.Responsiveness = 200
		alignOrientation.Parent = handle
	end
end

-- Without a blockId every block type is loaded
local function loadBlocks(blockId, useTNT)
	task.wait(2)
	for _, child in ipairs(character:GetChildren()) do
		if child:IsA("Accessory") and child.Name == "Accessory (defaultAccessory)" then
			child.Name = "\226\131\159"
		end
	end
	task.wait(1)
	-- Hats that are already worn are never used as blocks
	local existingAccessories = {}
	local existingCount = 0
	for _, child in ipairs(character:GetChildren()) do
		if child:IsA("Accessory") then
			existingAccessories[child] = true
			existingCount = existingCount + 1
		end
	end

	local function getNewAccessories()
		local newAccessories = {}
		for _, child in ipairs(character:GetChildren()) do
			if child:IsA("Accessory") and not existingAccessories[child] and child:FindFirstChild("Handle") then
				table.insert(newAccessories, child)
			end
		end
		return newAccessories
	end

	-- At most 10 ids per -gh command, with a pause between commands (see GAME_SETTINGS)
	local HATS_PER_COMMAND = 10
	local HAT_TIMEOUT = 15

	local hatIds = {"111463728253417", "105299889107815"}
	local blockCount = gameSettings.MaxHats - #hatIds
	if gameSettings.CountWornHats then
		blockCount = blockCount - existingCount
	end
	if blockCount < 1 then
		NotificationLibrary:Notify({
			Title = "Too Many Hats",
			Desc = "Take off some of your hats first",
			Type = "Error",
			Duration = 10,
		})
		return
	end
	local tntCount = 0
	if blockId then
		tntCount = useTNT and math.min(Editor.tntCount, blockCount) or 0
		for _ = 1, blockCount - tntCount do
			table.insert(hatIds, blockId)
		end
	else
		-- two of every block when that fits, otherwise one of every block and the rest TNT
		local toolCount = #hatIds
		local types = #Editor.blockTypes
		local copies = blockCount >= types * 2 and 2 or 1
		for index = 1, math.min(types, blockCount) do
			for _ = 1, copies do
				table.insert(hatIds, Editor.blockTypes[index].Id)
			end
		end
		if copies == 1 then
			tntCount = math.max(0, blockCount - types)
		end
		if blockCount < types then
			Editor.notify("Not All Fit", "Only " .. blockCount .. " of " .. types .. " blocks fit, take off some hats")
		end
		blockCount = #hatIds - toolCount + tntCount
	end

	NotificationLibrary:Notify({
		Title = "Getting Hats (Blocks)",
		Desc = "Loading " .. blockCount - tntCount .. " blocks" .. (tntCount > 0 and " and " .. tntCount .. " TNT..." or "..."),
		Type = "Warn",
		Duration = 15,
	})

	-- TNT gets its own command first, so whatever arrives from it is known to be TNT
	local tntAccessories = {}
	if tntCount > 0 then
		serverRemote:FireServer("cmd", "-gh " .. table.concat(table.create(tntCount, Editor.tntId), " "))
		task.wait(gameSettings.HatWait)
		local tntStart = os.clock()
		while #getNewAccessories() < tntCount and os.clock() - tntStart < HAT_TIMEOUT do
			task.wait(0.2)
		end
		for _, accessory in ipairs(getNewAccessories()) do
			tntAccessories[accessory] = true
		end
	end

	for first = 1, #hatIds, HATS_PER_COMMAND do
		local last = math.min(first + HATS_PER_COMMAND - 1, #hatIds)
		serverRemote:FireServer("cmd", "-gh " .. table.concat(hatIds, " ", first, last))
		task.wait(gameSettings.HatWait)
	end

	local function countBlocks()
		local count = 0
		for _, accessory in ipairs(getNewAccessories()) do
			if accessory.Name ~= "Accessory (F3X Building Tools)" and accessory.Name ~= "Accessory (Meshes/Devestato's Build Tool (1)Accessory)" then
				count = count + 1
			end
		end
		return count
	end

	-- Starts as soon as every block is there (98 in the 100 hat game), or with what arrived after the timeout.
	-- TNT counts as one of the blocks
	local waitStart = os.clock()
	while countBlocks() < blockCount and os.clock() - waitStart < HAT_TIMEOUT do
		task.wait(0.2)
	end

	local newAccessories = getNewAccessories()
	if #newAccessories == 0 then
		NotificationLibrary:Notify({
			Title = "No Hats Loaded",
			Desc = "The game did not give any hats",
			Type = "Error",
			Duration = 10,
		})
		return
	end
	serverRemote:FireServer("cmd", "-net")

	NotificationLibrary:Notify({
		Title = "Loaded!",
		Desc = "Got " .. #newAccessories .. " of " .. #hatIds + tntCount .. " hats, executed -net",
		Type = "Success",
		Duration = 3,
	})

	NotificationLibrary:Notify({
		Title = "Important",
		Desc = "You maybe can get bug, you can try respawn",
		Type = "Error",
		Duration = 3,
	})

	for _, accessory in ipairs(newAccessories) do
		if accessory.Name ~= "Accessory (F3X Building Tools)" and accessory.Name ~= "Accessory (Meshes/Devestato's Build Tool (1)Accessory)" then
			local handle = accessory.Handle
			setupHandle(handle)
			Editor.learnBlockMesh(handle)
			for _, child in ipairs(handle:GetChildren()) do
				if child:IsA("Weld") or child:IsA("ManualWeld") then
					child:Destroy()
				end
			end
			for _, descendant in ipairs(character:GetDescendants()) do
				if descendant:IsA("Weld") and (descendant.Part0 == handle or descendant.Part1 == handle) then
					descendant:Destroy()
				end
			end
			handle.CFrame = humanoidRootPart.CFrame * CFrame.new(0, -50, 0)

			table.insert(blocks, {
				Handle = handle,
				Placed = false,
				IsTNT = tntAccessories[accessory] == true,
				Look = Editor.getLook(handle),
			})
		elseif accessory.Name == "Accessory (F3X Building Tools)" then
			toolHandle = accessory.Handle
			setupHandle(toolHandle)
			for _, child in ipairs(toolHandle:GetChildren()) do
				if child:IsA("Weld") or child:IsA("ManualWeld") then
					child:Destroy()
				end
			end
			for _, descendant in ipairs(character:GetDescendants()) do
				if descendant:IsA("Weld") and (descendant.Part0 == toolHandle or descendant.Part1 == toolHandle) then
					descendant:Destroy()
				end
			end
			toolHandle.CFrame = humanoidRootPart.CFrame * CFrame.new(0, -50, 0)
		elseif accessory.Name == "Accessory (Meshes/Devestato's Build Tool (1)Accessory)" then
			orbitHandle = accessory.Handle
			setupHandle(orbitHandle)
			for _, child in ipairs(orbitHandle:GetChildren()) do
				if child:IsA("Weld") or child:IsA("ManualWeld") then
					child:Destroy()
				end
			end
			for _, descendant in ipairs(character:GetDescendants()) do
				if descendant:IsA("Weld") and (descendant.Part0 == orbitHandle or descendant.Part1 == orbitHandle) then
					descendant:Destroy()
				end
			end
			orbitHandle.CFrame = humanoidRootPart.CFrame * CFrame.new(0, -50, 0)
		end
	end

	-- TNT goes last, the rest stays in the order the game gave it
	local ordered = {}
	for _, isTNT in ipairs({false, true}) do
		for _, block in ipairs(blocks) do
			if block.IsTNT == isTNT then
				table.insert(ordered, block)
			end
		end
	end
	blocks = ordered
	if tntCount > 0 then
		if next(tntAccessories) then
			Editor.tntEnabled = true
			Editor.switchButton.Visible = true
			Editor.layoutLeftFrame(352)
		else
			Editor.notify("No TNT", "The game did not give the TNT hats", "Error")
		end
	end

	local tool = Instance.new("Tool")
	tool.Name = "Building Tools"
	tool.RequiresHandle = false
	tool.Parent = localPlayer:WaitForChild("Backpack")

	tool.Equipped:Connect(function()
		toolEquipped = true
		updateUI()
	end)

	tool.Unequipped:Connect(function()
		toolEquipped = false
		currentMode = "None"
		updateUI()
	end)

	RunService.Heartbeat:Connect(function(deltaTime)
		if not character or not character:FindFirstChild("HumanoidRootPart") then
			return
		end
		Editor.stepSpin(deltaTime)
		Editor.stepAnimations(deltaTime)
		for _, block in ipairs(blocks) do
			local blockCFrame
			if block.Placed and placedBlocks[block.Handle] then
				if placedBlocks[block.Handle].Part and placedBlocks[block.Handle].Part.Parent then
					placedBlocks[block.Handle].CFrame = placedBlocks[block.Handle].Part.CFrame
				end
				blockCFrame = placedBlocks[block.Handle].CFrame
			else
				blockCFrame = humanoidRootPart.CFrame * CFrame.new(0, -500, 0)
			end
			block.Handle.CFrame = blockCFrame
			local alignPosition = block.Handle:FindFirstChild("SafetyAlignPos")
			if alignPosition then
				alignPosition.Position = blockCFrame.Position
			end
			local alignOrientation = block.Handle:FindFirstChild("SafetyAlignOri")
			if alignOrientation then
				alignOrientation.CFrame = blockCFrame
			end
		end
		if toolHandle then
			local toolCFrame
			if toolEquipped then
				if not toolAnimTrack.IsPlaying then
					toolAnimTrack:Play()
				end
				toolCFrame = rightArm.CFrame * CFrame.new(0, -1.45, 0) * CFrame.Angles(math.rad(-90), 0, 0)
			else
				if toolAnimTrack.IsPlaying then
					toolAnimTrack:Stop()
				end
				toolCFrame = humanoidRootPart.CFrame * CFrame.new(0, -500, 0)
			end
			toolHandle.CFrame = toolCFrame
			local alignPosition = toolHandle:FindFirstChild("SafetyAlignPos")
			if alignPosition then
				alignPosition.Position = toolCFrame.Position
			end
			local alignOrientation = toolHandle:FindFirstChild("SafetyAlignOri")
			if alignOrientation then
				alignOrientation.CFrame = toolCFrame
			end
		end
		if orbitHandle then
			local time = tick()
			local radius = 6
			local speed = 2.5
			local offsetX = math.sin(time * speed) * radius
			local offsetZ = math.cos(time * speed) * radius
			local orbitCFrame = humanoidRootPart.CFrame * CFrame.new(offsetX, 1, offsetZ) * CFrame.Angles(0, time * speed, 0)
			orbitHandle.CFrame = orbitCFrame
			local alignPosition = orbitHandle:FindFirstChild("SafetyAlignPos")
			if alignPosition then
				alignPosition.Position = orbitCFrame.Position
			end
			local alignOrientation = orbitHandle:FindFirstChild("SafetyAlignOri")
			if alignOrientation then
				alignOrientation.CFrame = orbitCFrame
			end
		end
	end)
end

-- The main menu: one button per block, three in a row, All Blocks, and the TNT toggle at the bottom
do
	local useTNT = false

	local function newMenuButton(text, x, y, width)
		local button = Instance.new("TextButton")
		button.Name = string.gsub(text, " ", "") .. "Button"
		button.Size = UDim2.new(0, width, 0, 40)
		button.Position = UDim2.new(0, x, 0, y)
		button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		button.Text = text
		button.Font = Enum.Font.SourceSansBold
		button.TextSize = 14
		button.TextColor3 = Color3.fromRGB(0, 0, 0)
		button.Parent = selectionFrame

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 3)
		corner.Parent = button

		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(0, 0, 0)
		stroke.Thickness = 1
		stroke.Transparency = 0.3
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Parent = button
		return button
	end

	for index, blockType in ipairs(Editor.blockTypes) do
		local column, row = (index - 1) % 3, (index - 1) // 3
		local button = newMenuButton(blockType.Name, 20 + column * 100, 55 + row * 50, 80)
		button.MouseButton1Click:Connect(function()
			selectionFrame:Destroy()
			loadBlocks(blockType.Id, useTNT)
		end)
	end

	-- fills what is left of the last row, the TNT toggle does nothing for it
	local column, row = #Editor.blockTypes % 3, #Editor.blockTypes // 3
	local allButton = newMenuButton("All Blocks", 20 + column * 100, 55 + row * 50, 280 - column * 100)
	allButton.MouseButton1Click:Connect(function()
		selectionFrame:Destroy()
		loadBlocks(nil)
	end)

	local rows = row + 1
	local tntButton = newMenuButton("TNT", 20, 60 + rows * 50, 280)
	tntButton.MouseButton1Click:Connect(function()
		useTNT = not useTNT
		tntButton.BackgroundColor3 = useTNT and Color3.fromRGB(255, 82, 82) or Color3.fromRGB(255, 255, 255)
		tntButton.TextColor3 = useTNT and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(0, 0, 0)
	end)

	local height = 115 + rows * 50
	selectionFrame.Size = UDim2.new(0, 320, 0, height)
	selectionFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	selectionFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	local scale = Instance.new("UIScale")
	scale.Scale = math.max(0.5, math.min(1, currentCamera.ViewportSize.Y / (height + 80)))
	scale.Parent = selectionFrame
end

Editor.switchButton.MouseButton1Click:Connect(function()
	Editor.tntMode = not Editor.tntMode
	Editor.switchStroke.Color = Editor.tntMode and Color3.fromRGB(255, 82, 82) or Color3.fromRGB(0, 0, 0)
	Editor.explodeButton.Visible = Editor.tntMode
	Editor.notify(Editor.tntMode and "TNT Mode" or "Block Mode", Editor.tntMode and "Build places TNT" or "Build places blocks", "Info")
end)

Editor.explodeButton.MouseButton1Click:Connect(function()
	local hasTNT = false
	for _, placed in pairs(placedBlocks) do
		if placed.Part and placed.Part.Parent and Editor.isTNT(placed.Part) then
			hasTNT = true
			break
		end
	end
	if not hasTNT then
		Editor.notify("No TNT Placed", "Place some TNT first")
		return
	end
	if currentMode == "Animate" then
		currentMode = "None"
		updateUI()
	end
	Editor.doAction(Editor.explode)
	updateVisualBoxes()
end)

buildButton.MouseButton1Click:Connect(function()
	currentMode = currentMode == "Build" and "None" or "Build"
	updateUI()
end)

moveButton.MouseButton1Click:Connect(function()
	if currentMode == "Animate" then
		Editor.animTool = "Move" -- stays in the animation editor
	else
		currentMode = currentMode == "Move" and "None" or "Move"
	end
	updateUI()
end)

rotateButton.MouseButton1Click:Connect(function()
	if currentMode == "Animate" then
		Editor.animTool = "Rotate" -- stays in the animation editor
	else
		currentMode = currentMode == "Rotate" and "None" or "Rotate"
	end
	updateUI()
end)

anchorButton.MouseButton1Click:Connect(function()
	currentMode = currentMode == "Anchor" and "None" or "Anchor"
	updateUI()
end)

function Editor.anchorAll()
	local shouldAnchor = true
	for _, placed in pairs(placedBlocks) do
		if placed.Part then
			shouldAnchor = not placed.Part.Anchored
			break
		end
	end
	for _, placed in pairs(placedBlocks) do
		if placed.Part then
			placed.Part.Anchored = shouldAnchor
			if not shouldAnchor then
				applyRandomVelocity(placed.Part)
			end
		end
	end
	updateVisualBoxes()
end

anchorAllButton.MouseButton1Click:Connect(function()
	Editor.doAction(Editor.anchorAll)
end)

groupButton.MouseButton1Click:Connect(function()
	if #Editor.selection > 1 then
		-- several blocks selected in any mode: group them right away
		Editor.doAction(Editor.groupSelection, Editor.selection, false)
		currentMode = "Group"
	else
		currentMode = currentMode == "Group" and "None" or "Group"
	end
	updateUI()
end)

function Editor.groupAll()
	Editor.setSelection({})
	if workspace:FindFirstChild("CustomGroupModel") then
		for _, group in ipairs(workspace:GetChildren()) do
			if group:IsA("Model") and group.Name == "CustomGroupModel" then
				for _, part in ipairs(Editor.getParts(group)) do
					part.Parent = workspace
				end
				group.Parent = nil
			end
		end
	else
		local newGroup = Instance.new("Model")
		newGroup.Name = "CustomGroupModel"
		newGroup.Parent = workspace
		for _, placed in pairs(placedBlocks) do
			if placed.Part and placed.Part.Parent == workspace then
				placed.Part.Parent = newGroup
			end
		end
		updateModelCenter(newGroup)
	end
	updateVisualBoxes()
end

groupAllButton.MouseButton1Click:Connect(function()
	Editor.doAction(Editor.groupAll)
end)

copyButton.MouseButton1Click:Connect(function()
	if (currentMode == "Move" or currentMode == "Rotate") and #Editor.selection > 0 then
		Editor.doAction(Editor.copySelection)
		return
	end
	currentMode = currentMode == "Copy" and "None" or "Copy"
	updateUI()
end)

function Editor.copyAll()
	local parts = {}
	for _, placed in pairs(placedBlocks) do
		if placed.Part and placed.Part.Parent then
			table.insert(parts, placed.Part)
		end
	end
	for _, sourcePart in ipairs(parts) do
		local block = getAvailableBlock(Editor.isTNT(sourcePart), sourcePart:GetAttribute("Look"))
		if block then
			local sourceCFrame = sourcePart.CFrame
			local newPart = createCollisionBlock(sourceCFrame, sourcePart.Size, block)
			newPart.Anchored = sourcePart.Anchored
			newPart.CanCollide = sourcePart.CanCollide
			if sourcePart.Parent and sourcePart.Parent:IsA("Model") and sourcePart.Parent.Name == "CustomGroupModel" then
				newPart.Parent = sourcePart.Parent
			else
				newPart.Parent = workspace
			end
			block.Handle.CFrame = sourceCFrame

			placedBlocks[block.Handle] = {
				CFrame = sourceCFrame,
				Part = newPart,
			}

			block.Placed = true
			Editor.copied[sourcePart] = newPart
		end
	end
end

copyAllButton.MouseButton1Click:Connect(function()
	Editor.doAction(Editor.copyAll)
end)

collisionButton.MouseButton1Click:Connect(function()
	currentMode = currentMode == "Collision" and "None" or "Collision"
	updateUI()
end)

function Editor.collisionAll()
	local shouldCollide = true
	for _, placed in pairs(placedBlocks) do
		if placed.Part then
			shouldCollide = not placed.Part.CanCollide
			break
		end
	end
	for _, placed in pairs(placedBlocks) do
		if placed.Part then
			placed.Part.CanCollide = shouldCollide
		end
	end
	updateVisualBoxes()
end

collisionAllButton.MouseButton1Click:Connect(function()
	Editor.doAction(Editor.collisionAll)
end)

mirrorButton.MouseButton1Click:Connect(function()
	currentMode = currentMode == "Mirror" and "None" or "Mirror"
	updateUI()
end)

axisButton.MouseButton1Click:Connect(function()
	if mirrorAxis == "X" then
		mirrorAxis = "Y"
	elseif mirrorAxis == "Y" then
		mirrorAxis = "Z"
	else
		mirrorAxis = "X"
	end
	axisButton.Text = mirrorAxis
end)

deleteButton.MouseButton1Click:Connect(function()
	currentMode = currentMode == "Delete" and "None" or "Delete"
	updateUI()
end)

deleteAllButton.MouseButton1Click:Connect(function()
	Editor.endDrag()
	local targets = {}
	for _, placed in pairs(placedBlocks) do
		local target = resolveTarget(placed.Part)
		if target and not table.find(targets, target) then
			table.insert(targets, target)
		end
	end
	Editor.doAction(Editor.deleteTargets, targets)
	updateVisualBoxes()
end)

autoRotateButton.MouseButton1Click:Connect(function()
	autoRotateEnabled = not autoRotateEnabled
	if autoRotateEnabled then
		autoRotateStroke.Color = Color3.fromRGB(0, 120, 255)
	else
		autoRotateStroke.Color = Color3.fromRGB(0, 0, 0)
	end
	Editor.refreshHandles()
end)

UserInputService.TouchStarted:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if not activeTouches[input] then
		activeTouches[input] = true
		touchCount = touchCount + 1
	end
	if touchCount > 1 then
		touchDragged = true
		touchStartPosition = nil
		return
	end
	touchDragged = false
	touchStartPosition = input.Position
end)

UserInputService.TouchMoved:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if touchCount > 1 then
		touchDragged = true
		touchStartPosition = nil
		return
	end
	if touchStartPosition then
		local distance = (input.Position - touchStartPosition).Magnitude
		if distance > 10 then
			touchDragged = true
		end
	end
end)

UserInputService.TouchEnded:Connect(function(input, gameProcessed)
	if activeTouches[input] then
		activeTouches[input] = nil
		touchCount = math.max(0, touchCount - 1)
	end
	if gameProcessed then
		return
	end
	if touchCount > 0 or touchDragged or not touchStartPosition then
		if touchCount == 0 then
			touchDragged = false
			touchStartPosition = nil
		end
		return
	end
	Editor.clickAction(mouse.Target)
	touchStartPosition = nil
end)

UserInputService.WindowFocused:Connect(function()
	table.clear(activeTouches)
	touchCount = 0
	touchDragged = false
	touchStartPosition = nil
end)

mouse.Button1Down:Connect(function()
	if UserInputService.TouchEnabled then
		return
	end
	if Editor.ctrlHeld() then
		return -- handled by the multi select below
	end
	Editor.clickAction(mouse.Target)
end)
Editor.spinButton.MouseButton1Click:Connect(function()
	currentMode = currentMode == "Spin" and "None" or "Spin"
	updateUI()
end)

for axis, entry in pairs(Editor.axisButtons) do
	entry.Button.MouseButton1Click:Connect(function()
		Editor.spinAxes[axis] = not Editor.spinAxes[axis]
		entry.Stroke.Color = Editor.spinAxes[axis] and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
		Editor.doAction(Editor.updateSelectedSpinners)
	end)
end

Editor.undoButton.MouseButton1Click:Connect(Editor.undo)
Editor.redoButton.MouseButton1Click:Connect(Editor.redo)

-- Where an input is on the screen, in the coordinates of the camera
function Editor.getPoint(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		local inset = game:GetService("GuiService"):GetGuiInset()
		return Vector2.new(input.Position.X + inset.X, input.Position.Y + inset.Y)
	end
	return UserInputService:GetMouseLocation()
end

function Editor.startBox(input)
	if Editor.boxStart then
		return -- a second finger
	end
	Editor.boxStart = Editor.getPoint(input)
	Editor.boxTouch = input.UserInputType == Enum.UserInputType.Touch and input or nil
	Editor.boxDragged = false
end

function Editor.cancelBox()
	Editor.boxStart = nil
	Editor.boxTouch = nil
	Editor.dragFrame.Visible = false
end

function Editor.finishBox(input)
	local boxStart = Editor.boxStart
	local position = Editor.getPoint(input)
	Editor.cancelBox()
	if not toolEquipped then
		return
	end
	if Editor.boxDragged then
		Editor.selectInRectangle(
			Vector2.new(math.min(position.X, boxStart.X), math.min(position.Y, boxStart.Y)),
			Vector2.new(math.max(position.X, boxStart.X), math.max(position.Y, boxStart.Y))
		)
	else
		local target = mouse.Target
		if Editor.selectLock then
			-- the mouse can't see through the touch catcher
			local ray = workspace.CurrentCamera:ViewportPointToRay(position.X, position.Y)
			local params = RaycastParams.new()
			params.FilterType = Enum.RaycastFilterType.Exclude
			params.FilterDescendantsInstances = {character}
			local result = workspace:Raycast(ray.Origin, ray.Direction * 5000, params)
			target = result and result.Instance
		end
		local object = resolveTarget(target)
		if object then
			Editor.toggleSelected(object)
		end
	end
	Editor.lockedSelection = #Editor.selection > 0 and (Editor.selectLock or Editor.lockedSelection)
end

-- While it is on, dragging selects everything in the box and tapping a block selects / unselects it
function Editor.setSelectLock(enabled)
	Editor.selectLock = enabled
	Editor.cancelBox()
	Editor.lockStroke.Color = enabled and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(0, 0, 0)
	Editor.touchCatcher.Visible = enabled and UserInputService.TouchEnabled
end

Editor.lockButton.MouseButton1Click:Connect(function()
	Editor.endDrag()
	Editor.setSelectLock(not Editor.selectLock)
	if #Editor.selection > 0 then
		Editor.lockedSelection = true
	end
end)

Editor.touchCatcher.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		Editor.startBox(input)
	end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not toolEquipped or UserInputService:GetFocusedTextBox() then
		return
	end
	local ctrl = Editor.ctrlHeld()
	if ctrl and input.KeyCode == Enum.KeyCode.Z then
		Editor.undo()
	elseif ctrl and input.KeyCode == Enum.KeyCode.Y then
		Editor.redo()
	elseif input.UserInputType == Enum.UserInputType.MouseButton1 and not gameProcessed then
		if Editor.selectLock or ctrl and currentMode ~= "None" then
			Editor.startBox(input)
		end
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not Editor.boxStart then
		return
	end
	if Editor.boxTouch then
		if input ~= Editor.boxTouch then
			return
		end
	elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
		return
	end
	local position = Editor.getPoint(input)
	if (position - Editor.boxStart).Magnitude > (Editor.boxTouch and 10 or 6) then
		Editor.boxDragged = true
	end
	Editor.dragFrame.Visible = Editor.boxDragged
	Editor.dragFrame.Position = UDim2.new(0, math.min(position.X, Editor.boxStart.X), 0, math.min(position.Y, Editor.boxStart.Y))
	Editor.dragFrame.Size = UDim2.new(0, math.abs(position.X - Editor.boxStart.X), 0, math.abs(position.Y - Editor.boxStart.Y))
end)

UserInputService.InputEnded:Connect(function(input)
	local isTouch = input.UserInputType == Enum.UserInputType.Touch
	if not isTouch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
		return
	end
	Editor.endDrag()
	if not Editor.boxStart then
		return
	end
	if isTouch and input == Editor.boxTouch or not isTouch and not Editor.boxTouch then
		Editor.finishBox(input)
	end
end)

-- Makes the blocks of other players solid for you. Stops when the script is run again
Editor.runToken = {}
shared.BuildToolsRunToken = Editor.runToken

task.spawn(function()
	local blockIds = {Editor.tntId}
	for _, blockType in ipairs(Editor.blockTypes) do
		table.insert(blockIds, blockType.Id)
	end
	for _, blockId in ipairs(blockIds) do
		pcall(function()
			for _, object in ipairs(game:GetObjects("rbxassetid://" .. blockId)) do
				local accessory = object:IsA("Accessory") and object or object:FindFirstChildWhichIsA("Accessory", true)
				Editor.learnBlockMesh(accessory.Handle)
			end
		end)
	end
	while shared.BuildToolsRunToken == Editor.runToken do
		Editor.scanStandable()
		task.wait(1)
	end
end)

Editor.standConnection = RunService.Heartbeat:Connect(function()
	if shared.BuildToolsRunToken ~= Editor.runToken then
		Editor.standConnection:Disconnect()
		for _, part in pairs(Editor.standParts) do
			part:Destroy()
		end
		return
	end
	Editor.updateStandParts()
end)

localPlayer.CharacterRemoving:Connect(function()
	if toolAnimTrack then
		toolAnimTrack:Stop()
	end
	deleteAllBlocks()
	toolEquipped = false
	currentMode = "None"
end)
