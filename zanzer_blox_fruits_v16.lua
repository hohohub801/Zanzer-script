-- Check for table that is shared between executions.
if not shared then
	return warn("No shared, no script.")
end

-- Fallback for Luraph global in development.
if not LPH_NO_VIRTUALIZE then
	getfenv().LPH_NO_VIRTUALIZE = function(...)
		return ...
	end
end

local Zanzer = { alive = true, flags = {}, connections = {}, instances = {}, count = 0 }

-- Detach the previous execution.
if shared.Zanzer then
	pcall(shared.Zanzer.detach)
end

shared.Zanzer = Zanzer

-- Services.
local playersService = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local lighting = game:GetService("Lighting")
local httpService = game:GetService("HttpService")
local teleportService = game:GetService("TeleportService")
local virtualUser = game:GetService("VirtualUser")
local starterGui = game:GetService("StarterGui")
local tweenService = game:GetService("TweenService")

-- State.
local localPlayer = playersService.LocalPlayer
local currentCamera = workspace.CurrentCamera
local flags = Zanzer.flags
local moveToken = 0
local selectedMob = nil
local selectedBoss = nil
local selectedPlayer = nil

local SEA_IDS = {
	[2753915549] = 1,
	[4442272183] = 2,
	[85211729168715] = 2,
	[7449423635] = 3,
	[100117331123089] = 3,
}

local defaults = {
	farmHeight = 25,
	tweenSpeed = 300,
	attackDelay = 0.15,
	bringRadius = 250,
	skillDelay = 1,
	statPoints = 3,
	walkSpeed = 60,
	jumpPower = 120,
	flySpeed = 120,
	espRange = 5000,
	fov = 70,
	clockTime = 12,
	maxZoom = 400,
	fpsCap = 60,
	weapon = "Melee",
}

for key, value in pairs(defaults) do
	flags[key] = value
end

---@param connection RBXScriptConnection
local function track(connection)
	table.insert(Zanzer.connections, connection)
	return connection
end

local function notify(text)
	if Zanzer.toast then
		return Zanzer.toast(tostring(text))
	end

	pcall(starterGui.SetCore, starterGui, "SendNotification", { Title = "Zanzer", Text = tostring(text), Duration = 4 })
end

local function getCharacter()
	return localPlayer.Character
end

local function getRoot()
	local character = getCharacter()
	return character and character:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid()
	local character = getCharacter()
	return character and character:FindFirstChildOfClass("Humanoid")
end

local function commF(...)
	local remotes = replicatedStorage:FindFirstChild("Remotes")
	local remote = remotes and remotes:FindFirstChild("CommF_")
	if not remote then
		return notify("CommF_ remote not found.")
	end

	local success, result = pcall(remote.InvokeServer, remote, ...)
	return success and result or nil
end

local function getLevel()
	local data = localPlayer:FindFirstChild("Data")
	local level = data and data:FindFirstChild("Level")
	return level and level.Value or 1
end

local function stopMoving()
	moveToken = moveToken + 1
end

---Glide to a position at the configured speed.
---@param goal CFrame
local function moveTo(goal)
	moveToken = moveToken + 1
	local token = moveToken

	while Zanzer.alive and token == moveToken do
		local root = getRoot()
		if not root then
			return false
		end

		local delta = goal.Position - root.Position
		local step = flags.tweenSpeed * runService.Heartbeat:Wait()
		root.AssemblyLinearVelocity = Vector3.zero

		if delta.Magnitude <= math.max(step, 4) then
			root.CFrame = goal
			return true
		end

		root.CFrame = CFrame.new(root.Position + delta.Unit * step) * goal.Rotation
	end

	return false
end

local function equipWeapon(override)
	local wanted = override or flags.weapon
	local character, humanoid = getCharacter(), getHumanoid()
	if not (character and humanoid) then
		return nil
	end

	local held = character:FindFirstChildOfClass("Tool")
	if held and held.ToolTip == wanted then
		return held
	end

	for _, tool in ipairs(localPlayer.Backpack:GetChildren()) do
		if tool:IsA("Tool") and tool.ToolTip == wanted then
			humanoid:EquipTool(tool)
			return tool
		end
	end

	return held
end

local function isAlive(model)
	local humanoid = model and model:FindFirstChildOfClass("Humanoid")
	return humanoid and humanoid.Health > 0 and model:FindFirstChild("HumanoidRootPart") ~= nil
end

local function cleanName(name)
	return (name:gsub("%s*%[.-%]", ""))
end

local function isBoss(model)
	return model.Name:find("Boss") ~= nil
end

local function getEnemyFolders()
	return { workspace:FindFirstChild("Enemies"), replicatedStorage }
end

---@param predicate function
local function findEnemy(predicate)
	local root = getRoot()
	if not root then
		return nil
	end

	for _, folder in ipairs(getEnemyFolders()) do
		local best, bestDistance = nil, math.huge

		for _, model in ipairs(folder:GetChildren()) do
			if model:IsA("Model") and isAlive(model) and predicate(model) then
				local distance = (model.HumanoidRootPart.Position - root.Position).Magnitude
				if distance < bestDistance then
					best, bestDistance = model, distance
				end
			end
		end

		if best then
			return best
		end
	end

	return nil
end

local function findSpawn(name)
	local origin = workspace:FindFirstChild("_WorldOrigin")
	local spawns = origin and origin:FindFirstChild("EnemySpawns")
	if not spawns then
		return nil
	end

	for _, spawnPart in ipairs(spawns:GetChildren()) do
		if cleanName(spawnPart.Name) == name then
			return spawnPart:GetPivot()
		end
	end

	return nil
end

local function pressKey(key)
	local success = pcall(function()
		local virtualInput = game:GetService("VirtualInputManager")
		virtualInput:SendKeyEvent(true, Enum.KeyCode[key], false, game)
		task.wait(0.05)
		virtualInput:SendKeyEvent(false, Enum.KeyCode[key], false, game)
	end)

	if not success then
		pcall(keytap, string.byte(key))
	end
end

local function hitTarget(target)
	local humanoid = target:FindFirstChildOfClass("Humanoid")
	local finishing = flags.mastery and humanoid and humanoid.Health / humanoid.MaxHealth * 100 <= flags.masteryHealth
	local tool = equipWeapon(finishing and flags.masteryWeapon or nil)
	if not tool then
		return
	end

	pcall(tool.Activate, tool)

	if finishing then
		for _, key in ipairs({ "Z", "X", "C" }) do
			pressKey(key)
		end
		return
	end

	local modules = replicatedStorage:FindFirstChild("Modules")
	local net = modules and modules:FindFirstChild("Net")
	local registerAttack = net and net:FindFirstChild("RE/RegisterAttack")
	local registerHit = net and net:FindFirstChild("RE/RegisterHit")
	local part = target:FindFirstChild("Head") or target:FindFirstChild("HumanoidRootPart")

	if registerAttack and registerHit and part then
		registerAttack:FireServer(flags.attackDelay)
		registerHit:FireServer(part, { { target, part } })
	end
end

local function bringMobs(target)
	local anchor = target.HumanoidRootPart.CFrame
	pcall(sethiddenproperty, localPlayer, "SimulationRadius", math.huge)

	for _, model in ipairs(workspace.Enemies:GetChildren()) do
		if model ~= target and model.Name == target.Name and isAlive(model) then
			local root = model.HumanoidRootPart
			if (root.Position - anchor.Position).Magnitude <= flags.bringRadius and isnetworkowner(root) then
				root.CFrame = anchor
				root.CanCollide = false
			end
		end
	end
end

local function attackEnemy(target, flag)
	while Zanzer.alive and flags[flag] and isAlive(target) do
		local root = getRoot()
		if not root then
			break
		end

		local goal = target.HumanoidRootPart.CFrame * CFrame.new(0, flags.farmHeight, 0)

		if (root.Position - goal.Position).Magnitude > 60 then
			moveTo(goal)
		else
			root.CFrame = goal
			root.AssemblyLinearVelocity = Vector3.zero
			if flags.bring then
				pcall(bringMobs, target)
			end
			hitTarget(target)
		end

		task.wait(flags.attackDelay)
	end
end

---Require a game module without leaking the executor environment.
local function safeRequire(name)
	local module = replicatedStorage:FindFirstChild(name)
	if not module then
		return nil
	end

	local identity = getthreadidentity()
	setthreadidentity(2)
	local success, result = pcall(require, module)
	setthreadidentity(identity)

	return success and result or nil
end

local function getBestQuest()
	local quests = safeRequire("Quests")
	if not quests then
		return nil
	end

	local level, best = getLevel(), nil
	local marine = localPlayer.Team and localPlayer.Team.Name == "Marines"

	for questName, entries in pairs(quests) do
		local skip = questName == "CitizenQuest" or questName == "BartiloQuest" or (questName == "BanditQuest1" and marine) or (questName == "MarineQuest" and not marine)

		if not skip then
			for index, entry in pairs(entries) do
				local mob, amount = next(entry.Task)
				if amount > 1 and entry.LevelReq <= level and (not best or entry.LevelReq > best.level) then
					best = { name = questName, index = index, level = entry.LevelReq, mob = cleanName(mob), title = entry.Name }
				end
			end
		end
	end

	return best
end

local function getQuestGiver(quest)
	local guide = safeRequire("GuideModule")
	local list = guide and guide.Data and guide.Data.NPCList
	if not list then
		return nil
	end

	for npc, info in pairs(list) do
		for _, level in pairs(info.Levels or {}) do
			if level == quest.level then
				return typeof(npc) == "Instance" and npc:GetPivot() or npc.CFrame
			end
		end
	end

	return nil
end

local function farmLevel()
	local quest = getBestQuest()
	if not quest then
		local target = findEnemy(function(model)
			return not isBoss(model)
		end)
		if target then
			attackEnemy(target, "farmLevel")
		end
		return
	end

	local main = localPlayer.PlayerGui:FindFirstChild("Main")
	local questFrame = main and main:FindFirstChild("Quest")

	if questFrame and not questFrame.Visible then
		local giver = getQuestGiver(quest)
		if giver then
			moveTo(giver * CFrame.new(0, 3, 4))
		end
		commF("StartQuest", quest.name, quest.index)
		task.wait(0.5)
	end

	local target = findEnemy(function(model)
		return cleanName(model.Name) == quest.mob
	end)

	if target then
		return attackEnemy(target, "farmLevel")
	end

	local spawnCFrame = findSpawn(quest.mob)
	if spawnCFrame then
		moveTo(spawnCFrame * CFrame.new(0, flags.farmHeight, 0))
	end
end

local function findFruit()
	for _, child in ipairs(workspace:GetChildren()) do
		if (child:IsA("Tool") or child:IsA("Model")) and child.Name:find("Fruit") and child:FindFirstChild("Handle") then
			return child
		end
	end

	return nil
end

local function findChest()
	local root = getRoot()
	local models = workspace:FindFirstChild("ChestModels")
	if not (root and models) then
		return nil
	end

	local best, bestDistance = nil, math.huge

	for _, chest in ipairs(models:GetChildren()) do
		local part = chest:FindFirstChildWhichIsA("BasePart", true)
		local distance = (chest:GetPivot().Position - root.Position).Magnitude
		if part and part.CanTouch and distance < bestDistance then
			best, bestDistance = chest, distance
		end
	end

	return best
end

-- One scheduler so farm modes never fight over movement.
local function farmStep()
	if Zanzer.proStep and Zanzer.proStep() then
		return
	end

	local fruit = flags.collectFruit and findFruit()
	if fruit then
		return moveTo(fruit.Handle.CFrame)
	end

	local chest = flags.farmChest and findChest()
	if chest then
		return moveTo(chest:GetPivot())
	end

	if flags.farmAllBosses then
		local boss = findEnemy(isBoss)
		if boss then
			return attackEnemy(boss, "farmAllBosses")
		end
	end

	if flags.farmBoss and selectedBoss then
		local boss = findEnemy(function(model)
			return model.Name == selectedBoss
		end)
		if boss then
			return attackEnemy(boss, "farmBoss")
		end
	end

	if flags.farmSelected and selectedMob then
		local target = findEnemy(function(model)
			return cleanName(model.Name) == selectedMob
		end)
		if target then
			return attackEnemy(target, "farmSelected")
		end
		local spawnCFrame = findSpawn(selectedMob)
		return spawnCFrame and moveTo(spawnCFrame * CFrame.new(0, flags.farmHeight, 0))
	end

	if flags.farmLevel then
		return farmLevel()
	end

	if flags.farmNearest then
		local target = findEnemy(function(model)
			return model.Parent == workspace.Enemies
		end)
		return target and attackEnemy(target, "farmNearest")
	end
end

-- UI.
local screenGui = Instance.new("ScreenGui")
screenGui.Name = httpService:GenerateGUID(false)
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = gethui()

local WHITE = Color3.new(1, 1, 1)
local DARK = Color3.fromRGB(9, 11, 18)
local CENTER = Color3.fromRGB(13, 16, 25)
local PANEL = Color3.fromRGB(21, 25, 38)
local HOVER = Color3.fromRGB(34, 41, 62)
local ACCENT = Color3.fromRGB(146, 96, 255)
local PINK = Color3.fromRGB(255, 72, 170)
local CYAN = Color3.fromRGB(60, 255, 200)

local function tween(object, duration, goal, style, direction, repeats, reverses)
	local animation = tweenService:Create(object, TweenInfo.new(duration, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out, repeats or 0, reverses or false), goal)
	animation:Play()
	return animation
end

local function corner(object, radius)
	Instance.new("UICorner", object).CornerRadius = UDim.new(0, radius or 9)
end

local function create(class, properties, parent)
	local instance = Instance.new(class)
	for key, value in pairs(properties) do
		instance[key] = value
	end
	instance.Parent = parent
	return instance
end

local function stroke(object, color, transparency)
	return create("UIStroke", { Color = color, Transparency = transparency or 0.2, Thickness = 1.2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, object)
end

local function ripple(button)
	local size = math.max(button.AbsoluteSize.X, 40) * 2
	local circle = create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = WHITE, BackgroundTransparency = 0.7, BorderSizePixel = 0 }, button)
	corner(circle, 200)
	tween(circle, 0.45, { Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1 })
	task.delay(0.5, circle.Destroy, circle)
end

-- Dark-glass button with hover grow, press squash and ripple.
local function textButton(properties, parent)
	properties.TextColor3 = WHITE
	properties.Font = Enum.Font.GothamBold
	properties.TextSize = properties.TextSize or 12
	properties.BorderSizePixel = 0
	properties.AutoButtonColor = false
	if properties.ClipsDescendants == nil then
		properties.ClipsDescendants = true
	end
	properties.TextWrapped = true
	local button = create("TextButton", properties, parent)
	corner(button)
	stroke(button, ACCENT, 0.45)
	local scale = nil
	local function zoom(duration, value, style)
		scale = scale or create("UIScale", {}, button)
		tween(scale, duration, { Scale = value }, style)
	end

	track(button.MouseEnter:Connect(function()
		zoom(0.2, 1.04, Enum.EasingStyle.Back)
	end))
	track(button.MouseLeave:Connect(function()
		zoom(0.2, 1)
	end))
	track(button.MouseButton1Down:Connect(function()
		zoom(0.07, 0.93, Enum.EasingStyle.Quad)
		ripple(button)
	end))
	track(button.MouseButton1Up:Connect(function()
		zoom(0.22, 1, Enum.EasingStyle.Back)
	end))

	return button
end

local function makeDraggable(handle, frame)
	local dragInput, start, origin = nil, nil, nil

	track(handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragInput, start, origin = input, input.Position, frame.Position
		end
	end))

	track(userInputService.InputChanged:Connect(function(input)
		if dragInput and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
			local delta = input.Position - start
			frame.Position = UDim2.new(origin.X.Scale, origin.X.Offset + delta.X, origin.Y.Scale, origin.Y.Offset + delta.Y)
		end
	end))

	track(userInputService.InputEnded:Connect(function(input)
		if input == dragInput then
			dragInput = nil
		end
	end))
end

local viewport = currentCamera.ViewportSize
local fit = math.clamp(math.min(viewport.X / 900, viewport.Y / 520), 0.58, 1)
local width = math.clamp(math.floor(viewport.X / fit - 20), 380, 780)
local height = math.clamp(math.floor(viewport.Y / fit - 20), 300, 500)
local gradientColors = ColorSequence.new({ ColorSequenceKeypoint.new(0, CYAN), ColorSequenceKeypoint.new(0.5, ACCENT), ColorSequenceKeypoint.new(1, PINK) })

local window = create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(width, height), BackgroundColor3 = DARK, BackgroundTransparency = 0.04, BorderSizePixel = 0, Active = true, Visible = false }, screenGui)
corner(window, 16)
local windowScale = create("UIScale", { Scale = fit }, window)
local windowStroke = stroke(window, WHITE, 0.15)
windowStroke.Thickness = 1.6
local borderGradient = create("UIGradient", { Color = gradientColors }, windowStroke)
create("UIGradient", { Color = ColorSequence.new(WHITE, Color3.fromRGB(188, 196, 228)), Rotation = 90 }, window)

-- Aurora glow behind the glass panels.
local backdrop = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ClipsDescendants = true }, window)
corner(backdrop, 16)

for _, orb in ipairs({ { CYAN, 0.12, 0.1, 420, 40, 30, 7 }, { ACCENT, 0.92, 0.95, 460, -50, -30, 9 }, { PINK, 0.72, 0, 300, -30, 40, 8 } }) do
	local holder = create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(orb[2], orb[3]), Size = UDim2.fromOffset(orb[4], orb[4]), BackgroundTransparency = 1 }, backdrop)
	for _, layer in ipairs({ { 1, 0.95 }, { 0.74, 0.94 }, { 0.5, 0.93 }, { 0.3, 0.9 } }) do
		local circle = create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(layer[1], layer[1]), BackgroundColor3 = orb[1], BackgroundTransparency = layer[2], BorderSizePixel = 0 }, holder)
		corner(circle, orb[4])
	end
	Zanzer.auroras = Zanzer.auroras or {}
	Zanzer.auroras[#Zanzer.auroras + 1] = tween(holder, orb[7], { Position = UDim2.new(orb[2], orb[5], orb[3], orb[6]) }, Enum.EasingStyle.Sine, nil, -1, true)
end

-- Top bar.
local top = create("Frame", { Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -24, 0, 48), BackgroundTransparency = 1, Active = true }, window)
local accentLine = create("Frame", { Position = UDim2.new(0, 0, 1, 2), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, top)
local lineGradient = create("UIGradient", { Color = gradientColors, Offset = Vector2.new(-0.6, 0), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.35), NumberSequenceKeypoint.new(0.7, 0.35), NumberSequenceKeypoint.new(1, 1) }) }, accentLine)
tween(lineGradient, 3.2, { Offset = Vector2.new(0.6, 0) }, Enum.EasingStyle.Sine, nil, -1, true)

local logo = create("TextLabel", { Position = UDim2.new(0, 0, 0.5, -18), Size = UDim2.fromOffset(36, 36), BackgroundColor3 = PANEL, Text = "Z", TextColor3 = CYAN, Font = Enum.Font.GothamBlack, TextSize = 21 }, top)
corner(logo, 18)
local logoGradient = create("UIGradient", { Color = gradientColors }, stroke(logo, WHITE, 0.05))
local titleBar = create("TextLabel", { Position = UDim2.fromOffset(48, 4), Size = UDim2.new(1, -140, 0, 22), BackgroundTransparency = 1, Text = "ZANZER", TextColor3 = WHITE, Font = Enum.Font.GothamBlack, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left }, top)
local subtitle = create("TextLabel", { Position = UDim2.fromOffset(48, 25), Size = UDim2.new(1, -140, 0, 16), BackgroundTransparency = 1, Text = "Starting...", TextColor3 = Color3.fromRGB(176, 186, 214), Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left }, top)
local minimize = textButton({ Position = UDim2.new(1, -72, 0.5, -16), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = PANEL, Text = "-" }, top)
local close = textButton({ Position = UDim2.new(1, -34, 0.5, -16), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = PANEL, Text = "X" }, top)

-- Center panel with search, category chips and sliding tab bar.
local center = create("Frame", { Position = UDim2.fromOffset(12, 64), Size = UDim2.new(1, -24, 1, -98), BackgroundColor3 = CENTER, BorderSizePixel = 0, ClipsDescendants = true }, window)
corner(center, 12)
stroke(center, WHITE, 0.92)

local searchWrap = create("Frame", { Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(128, 34), BackgroundColor3 = PANEL, BorderSizePixel = 0 }, center)
corner(searchWrap, 17)
local searchStroke = stroke(searchWrap, CYAN, 0.78)
local searchBox = create("TextBox", { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -18, 1, 0), BackgroundTransparency = 1, TextColor3 = WHITE, PlaceholderText = "/ Search...", Text = "", Font = Enum.Font.GothamMedium, TextSize = 12, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left }, searchWrap)
track(searchBox.Focused:Connect(function()
	tween(searchStroke, 0.25, { Transparency = 0.05, Thickness = 1.8 })
	tween(searchWrap, 0.25, { BackgroundColor3 = HOVER, Size = UDim2.fromOffset(160, 34) }, Enum.EasingStyle.Back)
end))
track(searchBox.FocusLost:Connect(function()
	tween(searchStroke, 0.3, { Transparency = 0.78, Thickness = 1 })
	tween(searchWrap, 0.3, { BackgroundColor3 = PANEL, Size = UDim2.fromOffset(128, 34) })
end))

local function strip(position, size)
	local frame = create("ScrollingFrame", { Position = position, Size = size, BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X, ScrollingDirection = Enum.ScrollingDirection.X }, center)
	create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), VerticalAlignment = Enum.VerticalAlignment.Center }, frame)
	return frame
end

local chipRow = strip(UDim2.fromOffset(174, 8), UDim2.new(1, -182, 0, 34))
local nav = strip(UDim2.fromOffset(8, 48), UDim2.new(1, -16, 0, 36))
local indicator = create("Frame", { Size = UDim2.fromOffset(40, 3), Position = UDim2.fromOffset(8, 86), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, center)
corner(indicator, 2)
create("UIGradient", { Color = ColorSequence.new(CYAN, ACCENT) }, indicator)
local holder = create("Frame", { Position = UDim2.fromOffset(8, 96), Size = UDim2.new(1, -16, 1, -102), BackgroundTransparency = 1, ClipsDescendants = true }, center)
local pageVeil = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = CENTER, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 50 }, holder)

-- Status bar.
local dot = create("Frame", { Position = UDim2.new(0, 16, 1, -20), Size = UDim2.fromOffset(6, 6), BackgroundColor3 = Color3.fromRGB(62, 255, 168), BorderSizePixel = 0 }, window)
corner(dot, 3)
tween(dot, 1.1, { BackgroundTransparency = 0.65 }, Enum.EasingStyle.Sine, nil, -1, true)
local status = create("TextLabel", { Position = UDim2.new(0, 28, 1, -27), Size = UDim2.new(1, -44, 0, 20), BackgroundTransparency = 1, Text = "Ready", TextColor3 = Color3.fromRGB(176, 186, 214), Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, window)
local veil = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = DARK, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 60 }, window)
corner(veil, 16)

-- Toasts slide in from the right with a draining bar.
local toastLayer = create("Frame", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -10, 1, -10), Size = UDim2.new(0, 250, 1, -20), BackgroundTransparency = 1 }, screenGui)
create("UIListLayout", { Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Bottom, SortOrder = Enum.SortOrder.LayoutOrder }, toastLayer)
local toastOrder = 0

function Zanzer.toast(text)
	toastOrder = toastOrder + 1
	status.Text = text
	local wrap = create("Frame", { Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 1, LayoutOrder = toastOrder }, toastLayer)
	local card = create("Frame", { Position = UDim2.fromOffset(330, 0), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(14, 17, 27), BorderSizePixel = 0 }, wrap)
	corner(card, 12)
	stroke(card, CYAN, 0.35)
	create("TextLabel", { Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -24, 1, -4), BackgroundTransparency = 1, Text = text, TextColor3 = WHITE, Font = Enum.Font.GothamMedium, TextSize = 12, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left }, card)
	local bar = create("Frame", { Position = UDim2.new(0, 12, 1, -4), Size = UDim2.new(1, -24, 0, 2), BackgroundColor3 = CYAN, BorderSizePixel = 0 }, card)
	tween(card, 0.5, { Position = UDim2.new() }, Enum.EasingStyle.Back)
	tween(bar, 3, { Size = UDim2.fromOffset(0, 2) }, Enum.EasingStyle.Linear)

	task.delay(3, function()
		tween(card, 0.3, { Position = UDim2.fromOffset(330, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		task.wait(0.35)
		wrap:Destroy()
	end)
end

-- Launcher with breathing halo.
local openButton = textButton({ AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(52, 52), Position = UDim2.new(0, 38, 0.4, 0), BackgroundColor3 = PANEL, Text = "Z", TextSize = 22, ClipsDescendants = false }, screenGui)
openButton.UICorner.CornerRadius = UDim.new(1, 0)
openButton.UIStroke.Color = WHITE
openButton.UIStroke.Transparency = 0.05
local launcherGradient = create("UIGradient", { Color = gradientColors }, openButton.UIStroke)
local halo = create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(70, 70), BackgroundTransparency = 1 }, openButton)
corner(halo, 40)
tween(stroke(halo, ACCENT, 0.6), 1.6, { Transparency = 0.95, Thickness = 3 }, Enum.EasingStyle.Sine, nil, -1, true)
tween(halo, 1.6, { Size = UDim2.fromOffset(80, 80) }, Enum.EasingStyle.Sine, nil, -1, true)

local opened = false
local homePosition = window.Position
local openToken = 0

local function launcherPosition()
	return openButton.Position
end

local function setOpen(state)
	if opened == state then
		return
	end

	opened = state
	openToken = openToken + 1
	local token = openToken

	if state then
		window.Position = launcherPosition()
		windowScale.Scale = fit * 0.12
		veil.BackgroundTransparency = 0
		window.Visible = true
		tween(windowScale, 0.55, { Scale = fit }, Enum.EasingStyle.Back)
		tween(window, 0.45, { Position = homePosition })
		tweenService:Create(veil, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0.1), { BackgroundTransparency = 1 }):Play()
		return
	end

	homePosition = window.Position
	tween(windowScale, 0.34, { Scale = fit * 0.1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
	tween(window, 0.34, { Position = launcherPosition() }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
	tween(veil, 0.2, { BackgroundTransparency = 0 }, Enum.EasingStyle.Quad)
	task.delay(0.36, function()
		if token == openToken then
			window.Visible = false
		end
	end)
end

local pressPosition = nil
track(openButton.MouseButton1Down:Connect(function()
	pressPosition = openButton.AbsolutePosition
end))
track(openButton.Activated:Connect(function()
	if pressPosition and (openButton.AbsolutePosition - pressPosition).Magnitude > 8 then
		return
	end
	setOpen(not opened)
end))
track(minimize.Activated:Connect(function()
	setOpen(false)
end))
track(close.Activated:Connect(function()
	setOpen(false)
end))

local frames, elapsed = 0, 0
track(runService.RenderStepped:Connect(function(delta)
	if not window.Visible or flags.lowLag then
		return
	end

	borderGradient.Rotation = (borderGradient.Rotation + delta * 18) % 360
	logoGradient.Rotation = (logoGradient.Rotation - delta * 70) % 360
	launcherGradient.Rotation = (launcherGradient.Rotation + delta * 50) % 360
	frames, elapsed = frames + 1, elapsed + delta
	if elapsed >= 0.5 then
		subtitle.Text = string.format("FPS %d  |  %d players", frames / elapsed, #playersService:GetPlayers())
		frames, elapsed = 0, 0
	end
end))

setOpen(true)
makeDraggable(top, window)
makeDraggable(openButton, openButton)

local pages = {}
local activeEntry = nil
local chips = {}
local CATEGORIES = { Farm = "Main", Combat = "Main", Stats = "Main", Player = "Main", Shop = "Main", Fruits = "Main", Misc = "World", ESP = "World", Visual = "World", Travel = "World", Server = "World", ["Spawn Fruit"] = "Spawner", ["Drop Fruit"] = "Spawner", ["Fruit Pets"] = "Spawner", Effects = "Style", Materials = "Style", Catalog = "Style", ["Game Items"] = "Spawner", ["Pro Farm"] = "Pro", Raids = "Pro", Hoppers = "Pro", Events = "Pro", Safety = "Pro", Config = "Pro", ["Auto Get"] = "Auto", Chalice = "Auto", ["Item Getter"] = "Auto", Inventory = "Auto", Admin = "Admin", HUD = "Extra", Waypoints = "Extra", Goals = "Extra", Moves = "Extra", Camera = "Extra", Themes = "Extra", Gallery = "Spawner", Stock = "Auto", Fun = "Extra", Weather = "Extra", Players = "Extra", Home = "Main", ["Find Fruits"] = "Spawner", ["Sea 1"] = "Mobs", ["Sea 2"] = "Mobs", ["Sea 3"] = "Mobs", Bosses = "Mobs", Helper = "Main", Notifier = "Main", Rules = "Pro", Macros = "Pro", Patrol = "Pro", Watchdog = "Pro", ["Fruit Watch"] = "Auto", Builds = "Auto" }

local function moveIndicator()
	if not activeEntry then
		return
	end

	local button = activeEntry.button
	local scale = math.max(windowScale.Scale, 0.01)
	local x = (button.AbsolutePosition.X - center.AbsolutePosition.X) / scale
	indicator.Visible = button.Visible
	tween(indicator, 0.4, { Position = UDim2.fromOffset(x, 86), Size = UDim2.fromOffset(button.AbsoluteSize.X / scale, 3) }, Enum.EasingStyle.Back)
end

track(nav:GetPropertyChangedSignal("CanvasPosition"):Connect(moveIndicator))

local function filterPage()
	local query = searchBox.Text:lower()
	for _, child in ipairs(activeEntry.page:GetChildren()) do
		if child:IsA("GuiObject") then
			local label = child:IsA("TextButton") and child or child:FindFirstChildOfClass("TextLabel")
			child.Visible = query == "" or (label ~= nil and label.Text:lower():find(query, 1, true) ~= nil)
		end
	end
end

track(searchBox:GetPropertyChangedSignal("Text"):Connect(filterPage))

local function selectTab(entry)
	if activeEntry then
		activeEntry.page.Visible = false
		tween(activeEntry.button, 0.25, { BackgroundColor3 = PANEL })
	end

	activeEntry = entry
	entry.page.Visible = true
	tween(entry.button, 0.25, { BackgroundColor3 = HOVER })
	status.Text = ({
		Home = "Search every feature or pin your favorites here.", Farm = "Turn on a farm mode, then pick your weapon.",
		["Find Fruits"] = "1: choose a fruit. 2: search. 3: pick a model.", Gallery = "Spawn fruits you captured or downloaded.",
		["Spawn Fruit"] = "Tap a fruit to put it in your backpack.", ["Item Getter"] = "Choose an item, then turn on Get Selected.",
		Chalice = "Shows what you still need for Sweet Chalice.", Commands = "Type a command, then press Enter.",
		Config = "Save your settings and load them next time.",
	})[entry.button.Text] or (entry.button.Text .. ": tap a button to use it.")
	searchBox.Text = ""
	filterPage()
	pageVeil.BackgroundTransparency = 0
	tween(pageVeil, 0.35, { BackgroundTransparency = 1 })
	entry.page.Position = UDim2.fromOffset(0, 18)
	tween(entry.page, 0.4, { Position = UDim2.new() }, Enum.EasingStyle.Back)
	task.defer(moveIndicator)
end

local function selectCategory(category)
	local first = nil
	for _, entry in ipairs(pages) do
		entry.button.Visible = entry.category == category
		first = first or (entry.button.Visible and entry)
	end
	for name, chip in pairs(chips) do
		tween(chip, 0.25, { BackgroundColor3 = name == category and ACCENT or PANEL })
	end
	nav.CanvasPosition = Vector2.zero
	if first then
		selectTab(first)
	end
end

for _, category in ipairs({ "Main", "Auto", "Admin", "Pro", "World", "Spawner", "Style", "Wearables", "Extra", "Mobs" }) do
	local chip = textButton({ Size = UDim2.fromOffset(76, 28), BackgroundColor3 = category == "Main" and ACCENT or PANEL, Text = ({ Main = "Farming", Auto = "Get Items", Admin = "Commands", Pro = "Advanced", World = "World", Spawner = "Fruits", Style = "Looks", Wearables = "Hats", Extra = "Tools", Mobs = "Mobs" })[category] }, chipRow)
	chips[category] = chip
	track(chip.Activated:Connect(function()
		selectCategory(category)
	end))
end

local function addTab(name)
	local page = create("ScrollingFrame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = ACCENT, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), Visible = false }, holder)
	create("UIGridLayout", { CellSize = UDim2.new(width < 520 and 0.5 or 0.333, -6, 0, 34), CellPadding = UDim2.fromOffset(5, 5), SortOrder = Enum.SortOrder.LayoutOrder }, page)
	create("UIPadding", { PaddingLeft = UDim.new(0, 3), PaddingTop = UDim.new(0, 3) }, page)

	local category = CATEGORIES[name] or "Wearables"
	local button = textButton({ Size = UDim2.fromOffset(88, 32), BackgroundColor3 = PANEL, Text = ({ Admin = "Commands", ["Pro Farm"] = "Special Farm", Misc = "Extras", ["Spawn Fruit"] = "Hold Fruit", Stats = "Auto Stats", ["Auto Get"] = "Auto Buy", Moves = "Movement", Stock = "Dealer Stock" })[name] or name, Visible = category == "Main" }, nav)
	local entry = { page = page, button = button, category = category }
	table.insert(pages, entry)

	track(button.Activated:Connect(function()
		selectTab(entry)
	end))

	if not activeEntry then
		selectTab(entry)
	end

	return page
end

local function addButton(page, text, callback)
	Zanzer.count = Zanzer.count + 1
	local button = textButton({ BackgroundColor3 = PANEL, Text = text, LayoutOrder = Zanzer.count }, page)

	track(button.Activated:Connect(function()
		task.spawn(function()
			xpcall(callback, warn, button)
		end)
	end))

	return button
end

local function addToggle(page, text, key, callback)
	local rail, knob
	local button
	local function apply(on)
		local self = button
		flags[key] = on
		tween(rail, 0.25, { BackgroundColor3 = on and CYAN or HOVER })
		tween(knob, 0.32, { Position = on and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6) }, Enum.EasingStyle.Back)
		tween(self.UIStroke, 0.25, { Color = on and CYAN or ACCENT, Transparency = on and 0.05 or 0.45 })
		if not on then
			stopMoving()
		end
		if callback then
			callback(on)
		end
	end

	button = addButton(page, "  " .. text, function()
		apply(not flags[key])
	end)

	button:SetAttribute("ToggleKey", key)
	Zanzer.toggles = Zanzer.toggles or {}
	Zanzer.toggles[key] = function(state)
		if (flags[key] == true) ~= state then
			task.spawn(apply, state)
		end
	end

	button.TextXAlignment = Enum.TextXAlignment.Left
	button.TextSize = 11
	rail = create("Frame", { Position = UDim2.new(1, -34, 0.5, -8), Size = UDim2.fromOffset(28, 16), BackgroundColor3 = HOVER, BorderSizePixel = 0 }, button)
	corner(rail, 8)
	knob = create("Frame", { Position = UDim2.new(0, 2, 0.5, -6), Size = UDim2.fromOffset(12, 12), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, rail)
	corner(knob, 6)
	return button
end

local function addLoop(page, text, key, delayTime, callback)
	local generation = 0

	addToggle(page, text, key, function(enabled)
		generation = generation + 1
		local current = generation

		while enabled and Zanzer.alive and flags[key] and current == generation do
			local success, result = pcall(callback)
			if not success then
				warn(result)
			end
			task.wait(delayTime)
		end
	end)
end

local function addCycle(page, text, getOptions, callback)
	addButton(page, text .. ": choose ▼", function(self)
		local options = getOptions()
		if #options == 0 then
			return notify("Nothing to pick yet. Get closer to it first.")
		end

		local window = page.Parent.Parent.Parent
		local overlay = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = DARK, ZIndex = 70, Active = true }, window)
		corner(overlay, 16)
		local search = create("TextBox", { Position = UDim2.fromOffset(12, 10), Size = UDim2.new(1, -64, 0, 34), BackgroundColor3 = PANEL, TextColor3 = WHITE, PlaceholderText = "Search " .. text, Text = "", Font = Enum.Font.GothamMedium, TextSize = 13, ClearTextOnFocus = false }, overlay)
		corner(search)
		local exit = textButton({ Position = UDim2.new(1, -44, 0, 10), Size = UDim2.fromOffset(34, 34), BackgroundColor3 = PANEL, Text = "X" }, overlay)
		local list = create("ScrollingFrame", { Position = UDim2.fromOffset(12, 52), Size = UDim2.new(1, -24, 1, -62), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new() }, overlay)
		create("UIListLayout", { Padding = UDim.new(0, 4) }, list)
		local rows = {}

		for _, option in ipairs(options) do
			local row = textButton({ Size = UDim2.new(1, -8, 0, 34), BackgroundColor3 = PANEL, Text = tostring(option) }, list)
			rows[row] = tostring(option):lower()
			row.Activated:Connect(function()
				self.Text = text .. ": " .. tostring(option) .. " ▼"
				overlay:Destroy()
				callback(option)
			end)
		end

		search:GetPropertyChangedSignal("Text"):Connect(function()
			for row, name in pairs(rows) do
				row.Visible = name:find(search.Text:lower(), 1, true) ~= nil
			end
		end)
		exit.Activated:Connect(function()
			overlay:Destroy()
		end)
	end)
end

local function addSlider(page, text, key, minimum, maximum, step, callback)
	Zanzer.count = Zanzer.count + 1
	local row = create("Frame", { BackgroundColor3 = PANEL, BorderSizePixel = 0, LayoutOrder = Zanzer.count }, page)
	corner(row)
	local label = create("TextLabel", { Size = UDim2.new(1, -80, 1, 0), Position = UDim2.fromOffset(40, 0), BackgroundTransparency = 1, TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 13, Text = text .. ": " .. tostring(flags[key] or minimum) }, row)

	Zanzer.sliders = Zanzer.sliders or {}
	Zanzer.sliders[key] = function(value)
		flags[key] = value
		label.Text = text .. ": " .. tostring(value)
		if callback then
			callback(value)
		end
	end

	local function change(direction)
		local value = math.clamp((flags[key] or minimum) + direction * step, minimum, maximum)
		flags[key] = math.floor(value * 100 + 0.5) / 100
		label.Text = text .. ": " .. tostring(flags[key])
		if callback then
			callback(flags[key])
		end
	end

	local minus = textButton({ Size = UDim2.new(0, 36, 1, 0), BackgroundColor3 = ACCENT, Text = "-" }, row)
	local plus = textButton({ Size = UDim2.new(0, 36, 1, 0), Position = UDim2.new(1, -36, 0, 0), BackgroundColor3 = ACCENT, Text = "+" }, row)
	track(minus.Activated:Connect(function()
		change(-1)
	end))
	track(plus.Activated:Connect(function()
		change(1)
	end))
end

local function enemyNames(bossOnly)
	local seen, names = {}, {}

	for _, folder in ipairs(getEnemyFolders()) do
		for _, model in ipairs(folder:GetChildren()) do
			if model:IsA("Model") and model:FindFirstChildOfClass("Humanoid") and isBoss(model) == bossOnly then
				local name = bossOnly and model.Name or cleanName(model.Name)
				if not seen[name] then
					seen[name] = true
					table.insert(names, name)
				end
			end
		end
	end

	table.sort(names)
	return names
end

-- Farm tab.
local farmTab = addTab("Farm")
addToggle(farmTab, "Auto Farm Level", "farmLevel")
addToggle(farmTab, "Auto Farm Nearest", "farmNearest")
addCycle(farmTab, "Mob", function()
	return enemyNames(false)
end, function(name)
	selectedMob = name
end)
addToggle(farmTab, "Auto Farm Selected Mob", "farmSelected")
addCycle(farmTab, "Boss", function()
	return enemyNames(true)
end, function(name)
	selectedBoss = name
end)
addToggle(farmTab, "Auto Farm Selected Boss", "farmBoss")
addToggle(farmTab, "Auto Farm All Bosses", "farmAllBosses")
addToggle(farmTab, "Auto Collect Chests", "farmChest")
addToggle(farmTab, "Auto Collect Fruits", "collectFruit")
addToggle(farmTab, "Bring Mobs", "bring")
addCycle(farmTab, "Weapon", function()
	return { "Sword", "Gun", "Blox Fruit", "Melee" }
end, function(value)
	flags.weapon = value
end)
addSlider(farmTab, "Farm Height", "farmHeight", 5, 60, 5)
addSlider(farmTab, "Tween Speed", "tweenSpeed", 100, 350, 25)
addSlider(farmTab, "Attack Delay", "attackDelay", 0.05, 1, 0.05)
addSlider(farmTab, "Bring Radius", "bringRadius", 50, 400, 50)

do
	-- Combat tab.
	local combatTab = addTab("Combat")
	addLoop(combatTab, "Kill Aura (NPCs)", "killAura", 0.15, function()
		local root = getRoot()
		local target = findEnemy(function(model)
			return model.Parent == workspace.Enemies and (model.HumanoidRootPart.Position - root.Position).Magnitude <= 60
		end)
		if target then
			hitTarget(target)
		end
	end)
	addLoop(combatTab, "Auto Click", "autoClick", 0.1, function()
		local tool = getCharacter() and getCharacter():FindFirstChildOfClass("Tool")
		if tool then
			tool:Activate()
		end
	end)
	addLoop(combatTab, "Auto Equip Weapon", "autoEquip", 0.5, equipWeapon)
	addLoop(combatTab, "Auto Buso Haki", "autoBuso", 2, function()
		local character = getCharacter()
		if character and not character:FindFirstChild("HasBuso") then
			commF("Buso")
		end
	end)
	addLoop(combatTab, "Auto Observation", "autoKen", 5, function()
		replicatedStorage.Remotes.CommE:FireServer("Ken", true)
	end)

	for _, key in ipairs({ "Z", "X", "C", "V", "F" }) do
		addLoop(combatTab, "Auto Skill " .. key, "skill" .. key, 0.2, function()
			pressKey(key)
			task.wait(flags.skillDelay)
		end)
	end

	addSlider(combatTab, "Skill Delay", "skillDelay", 0.5, 10, 0.5)
end

-- Stats tab.
local statsTab = addTab("Stats")
for _, stat in ipairs({ "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }) do
	addLoop(statsTab, "Auto Add " .. stat, "stat" .. stat, 1, function()
		commF("AddPoint", stat, flags.statPoints)
	end)
end
addSlider(statsTab, "Points Per Add", "statPoints", 1, 100, 1)
addButton(statsTab, "Refund Stats", function()
	commF("BlackbeardReward", "Refund", "2")
end)
addButton(statsTab, "Reroll Race", function()
	commF("BlackbeardReward", "Reroll", "2")
end)

do
	-- Player tab.
	local playerTab = addTab("Player")
	addToggle(playerTab, "WalkSpeed", "speedOn", function(enabled)
		if not enabled and getHumanoid() then
			getHumanoid().WalkSpeed = 16
		end
	end)
	addSlider(playerTab, "Speed Value", "walkSpeed", 16, 250, 10)
	addToggle(playerTab, "JumpPower", "jumpOn", function(enabled)
		if not enabled and getHumanoid() then
			getHumanoid().JumpPower = 50
		end
	end)
	addSlider(playerTab, "Jump Value", "jumpPower", 50, 300, 10)
	addToggle(playerTab, "Fly", "fly")
	addSlider(playerTab, "Fly Speed", "flySpeed", 20, 300, 20)
	addToggle(playerTab, "Noclip", "noclip")
	addToggle(playerTab, "Infinite Jump", "infiniteJump")
	addToggle(playerTab, "Tap/Click Teleport (Ctrl on PC)", "clickTp")
	addToggle(playerTab, "Walk On Water", "waterWalk", function(enabled)
		local map = workspace:FindFirstChild("Map")
		local water = map and map:FindFirstChild("WaterBase-Plane")
		if water then
			water.Size = Vector3.new(water.Size.X, enabled and 112 or 80, water.Size.Z)
		end
	end)
	addButton(playerTab, "Stop Movement", stopMoving)
	addButton(playerTab, "Sit", function()
		getHumanoid().Sit = true
	end)
	addButton(playerTab, "Reset Character", function()
		getHumanoid().Health = 0
	end)
	addCycle(playerTab, "Player", function()
		local names = {}
		for _, player in ipairs(playersService:GetPlayers()) do
			if player ~= localPlayer then
				table.insert(names, player.Name)
			end
		end
		return names
	end, function(name)
		selectedPlayer = name
	end)

	local function getSelectedCharacter()
		local player = selectedPlayer and playersService:FindFirstChild(selectedPlayer)
		return player and player.Character
	end

	addButton(playerTab, "Teleport To Player", function()
		local character = getSelectedCharacter()
		if character then
			moveTo(character:GetPivot())
		end
	end)
	addButton(playerTab, "Spectate Player", function()
		local character = getSelectedCharacter()
		if character then
			currentCamera.CameraSubject = character:FindFirstChildOfClass("Humanoid")
		end
	end)
	addButton(playerTab, "Stop Spectating", function()
		currentCamera.CameraSubject = getHumanoid()
	end)
end

do
	-- ESP tab.
	local espTab = addTab("ESP")
	local espObjects = {}
	local espTypes = {
		{ "Players", Color3.fromRGB(255, 80, 80), function()
			local found = {}
			for _, player in ipairs(playersService:GetPlayers()) do
				if player ~= localPlayer and player.Character then
					table.insert(found, player.Character)
				end
			end
			return found
		end },
		{ "Fruits", Color3.fromRGB(255, 120, 255), function()
			local found = {}
			for _, child in ipairs(workspace:GetChildren()) do
				if child.Name:find("Fruit") and child:FindFirstChild("Handle") then
					table.insert(found, child)
				end
			end
			return found
		end },
		{ "Chests", Color3.fromRGB(255, 215, 0), function()
			local models = workspace:FindFirstChild("ChestModels")
			return models and models:GetChildren() or {}
		end },
		{ "Mobs", Color3.fromRGB(255, 160, 60), function()
			local enemies = workspace:FindFirstChild("Enemies")
		return enemies and enemies:GetChildren() or {}
		end },
		{ "Bosses", Color3.fromRGB(255, 0, 0), function()
			local found = {}
			for _, model in ipairs(workspace.Enemies:GetChildren()) do
				if isBoss(model) then
					table.insert(found, model)
				end
			end
			return found
		end },
		{ "Flowers", Color3.fromRGB(80, 200, 255), function()
			local found = {}
			for _, child in ipairs(workspace:GetChildren()) do
				if child.Name == "Flower1" or child.Name == "Flower2" then
					table.insert(found, child)
				end
			end
			return found
		end },
	}

	local function clearEsp(kind)
		for _, gui in pairs(espObjects[kind] or {}) do
			gui:Destroy()
		end
		espObjects[kind] = {}
	end

	for _, data in ipairs(espTypes) do
		local kind, color, getTargets = data[1], data[2], data[3]

		addToggle(espTab, kind .. " ESP", "esp" .. kind, function(enabled)
			while enabled and Zanzer.alive and flags["esp" .. kind] do
				clearEsp(kind)
				local root = getRoot()

				for _, target in ipairs(getTargets()) do
					local position = target:GetPivot().Position
					local distance = root and (position - root.Position).Magnitude or 0

					if distance <= flags.espRange then
						local billboard = create("BillboardGui", { Adornee = target, AlwaysOnTop = true, Size = UDim2.fromOffset(200, 30) }, screenGui)
						local humanoid = target:FindFirstChildOfClass("Humanoid")
						local health = humanoid and string.format(" | %d HP", humanoid.Health) or ""
						create("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, TextColor3 = color, TextStrokeTransparency = 0, Font = Enum.Font.GothamBold, TextSize = 12, Text = string.format("%s [%d]%s", target.Name, distance, health) }, billboard)
						table.insert(espObjects[kind], billboard)
					end
				end

				task.wait(1)
			end

			clearEsp(kind)
		end)
	end
	addSlider(espTab, "ESP Range", "espRange", 500, 20000, 500)
end

do
	-- Visual tab.
	local visualTab = addTab("Visual")
	local originalLight = { Brightness = lighting.Brightness, Ambient = lighting.Ambient, FogEnd = lighting.FogEnd, GlobalShadows = lighting.GlobalShadows }

	addLoop(visualTab, "Fullbright", "fullbright", 1, function()
		lighting.Brightness = 2
		lighting.Ambient = WHITE
		lighting.GlobalShadows = false
	end)
	addLoop(visualTab, "No Fog", "noFog", 1, function()
		lighting.FogEnd = 1e6
		for _, child in ipairs(lighting:GetChildren()) do
			if child:IsA("Atmosphere") then
				child.Density = 0
			end
		end
	end)
	addButton(visualTab, "Restore Lighting", function()
		for key, value in pairs(originalLight) do
			lighting[key] = value
		end
	end)
	addSlider(visualTab, "Field Of View", "fov", 70, 120, 5, function(value)
		currentCamera.FieldOfView = value
	end)
	addSlider(visualTab, "Time Of Day", "clockTime", 0, 23, 1, function(value)
		lighting.ClockTime = value
	end)
	addSlider(visualTab, "Max Zoom", "maxZoom", 100, 2000, 100, function(value)
		localPlayer.CameraMaxZoomDistance = value
	end)
	addButton(visualTab, "FPS Boost", function()
		for _, object in ipairs(workspace:GetDescendants()) do
			if object:IsA("BasePart") then
				object.Material = Enum.Material.SmoothPlastic
				object.CastShadow = false
			elseif object:IsA("ParticleEmitter") or object:IsA("Trail") then
				object.Enabled = false
			end
		end
	end)
	addButton(visualTab, "Remove Textures", function()
		for _, object in ipairs(workspace:GetDescendants()) do
			if object:IsA("Texture") or object:IsA("Decal") then
				object.Transparency = 1
			end
		end
	end)
	addToggle(visualTab, "Disable 3D Rendering", "no3d", function(enabled)
		runService:Set3dRenderingEnabled(not enabled)
	end)
	addToggle(visualTab, "Hide Notifications", "hideNotifications", function(enabled)
		local notifications = localPlayer.PlayerGui:FindFirstChild("Notifications")
		if notifications then
			notifications.Enabled = not enabled
		end
	end)
	addSlider(visualTab, "FPS Cap", "fpsCap", 30, 240, 30, setfpscap)
end

do
	-- Shop tab.
	local shopTab = addTab("Shop")
	local shopItems = {
		{ "Black Leg", "BuyBlackLeg" }, { "Electro", "BuyElectro" }, { "Fishman Karate", "BuyFishmanKarate" },
		{ "Dragon Claw", "BlackbeardReward", "DragonClaw", "2" }, { "Superhuman", "BuySuperhuman" }, { "Death Step", "BuyDeathStep" },
		{ "Sharkman Karate", "BuySharkmanKarate" }, { "Electric Claw", "BuyElectricClaw" }, { "Dragon Talon", "BuyDragonTalon" },
		{ "Godhuman", "BuyGodhuman" }, { "Sanguine Art", "BuySanguineArt" },
		{ "Sky Jump", "BuyHaki", "Geppo" }, { "Buso Haki", "BuyHaki", "Buso" }, { "Soru", "BuyHaki", "Soru" }, { "Observation", "KenTalk", "Buy" },
		{ "Katana", "BuyItem", "Katana" }, { "Cutlass", "BuyItem", "Cutlass" }, { "Dual Katana", "BuyItem", "Dual Katana" },
		{ "Iron Mace", "BuyItem", "Iron Mace" }, { "Triple Katana", "BuyItem", "Triple Katana" }, { "Pipe", "BuyItem", "Pipe" },
		{ "Dual-Headed Blade", "BuyItem", "Dual-Headed Blade" }, { "Soul Cane", "BuyItem", "Soul Cane" }, { "Bisento", "BuyItem", "Bisento" },
		{ "Slingshot", "BuyItem", "Slingshot" }, { "Musket", "BuyItem", "Musket" }, { "Flintlock", "BuyItem", "Flintlock" },
		{ "Refined Flintlock", "BuyItem", "Refined Flintlock" }, { "Cannon", "BuyItem", "Cannon" }, { "Black Cape", "BuyItem", "Black Cape" },
		{ "Swordsman Hat", "BuyItem", "Swordsman Hat" }, { "Tomoe Ring", "BuyItem", "Tomoe Ring" },
	}

	for _, item in ipairs(shopItems) do
		Zanzer.shopButtons = Zanzer.shopButtons or {}
		Zanzer.shopButtons[item[1]] = addButton(shopTab, "Buy " .. item[1], function()
			notify(commF(unpack(item, 2)) or "Request sent.")
		end)
	end
end

-- Fruit tab.
local fruitTab = addTab("Fruits")
local function storeFruits()
	for _, container in ipairs({ localPlayer.Backpack, getCharacter() }) do
		for _, tool in ipairs(container:GetChildren()) do
			if tool:IsA("Tool") and tool.Name:find("Fruit") and not tool:GetAttribute("ZanzerFake") then
				local base = tool.Name:gsub(" Fruit", "")
				commF("StoreFruit", tool:GetAttribute("OriginalName") or (base .. "-" .. base), tool)
			end
		end
	end
end

addButton(fruitTab, "Random Fruit", function()
	notify(commF("Cousin", "Buy") or "Request sent.")
end)
addLoop(fruitTab, "Auto Random Fruit", "autoRandom", 30, function()
	commF("Cousin", "Buy")
end)
addButton(fruitTab, "Store Fruits", storeFruits)
addLoop(fruitTab, "Auto Store Fruits", "autoStore", 3, storeFruits)
addButton(fruitTab, "Go To Spawned Fruit", function()
	local fruit = findFruit()
	if not fruit then
		return notify("No fruit spawned.")
	end
	moveTo(fruit.Handle.CFrame)
end)
addLoop(fruitTab, "Fruit Spawn Alert", "fruitAlert", 10, function()
	local fruit = findFruit()
	if fruit then
		notify(fruit.Name .. " spawned!")
	end
end)

do
	-- Travel tab.
	local travelTab = addTab("Travel")
	for _, data in ipairs({ { "Sea 1", "TravelMain" }, { "Sea 2", "TravelDressrosa" }, { "Sea 3", "TravelZou" } }) do
		addButton(travelTab, "Travel To " .. data[1], function()
			commF(data[2])
		end)
	end
	addButton(travelTab, "Join Pirates", function()
		commF("SetTeam", "Pirates")
	end)
	addButton(travelTab, "Join Marines", function()
		commF("SetTeam", "Marines")
	end)
	addButton(travelTab, "Set Spawn Point", function()
		commF("SetSpawnPoint")
	end)

	local origin = workspace:FindFirstChild("_WorldOrigin")
	local locations = origin and origin:FindFirstChild("Locations")
	local seenIslands = {}

	for _, location in ipairs(locations and locations:GetChildren() or {}) do
		if not seenIslands[location.Name] then
			seenIslands[location.Name] = true
			addButton(travelTab, "Island: " .. location.Name, function()
				moveTo(location:GetPivot() + Vector3.new(0, 60, 0))
			end)
		end
	end
end

do
	-- Server tab.
	local serverTab = addTab("Server")

	local function hopServer(order)
		local response = request({
			Url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100", game.PlaceId, order),
			Method = "GET",
		})
		if not response.Success then
			return notify("Server list failed: " .. response.StatusCode)
		end

		local servers = {}
		for _, server in ipairs(httpService:JSONDecode(response.Body).data) do
			if server.id ~= game.JobId and server.playing < server.maxPlayers then
				table.insert(servers, server)
			end
		end

		if #servers == 0 then
			return notify("No server found.")
		end

		local choice = order == "Asc" and servers[1] or servers[math.random(#servers)]
		teleportService:TeleportToPlaceInstance(game.PlaceId, choice.id, localPlayer)
	end

	Zanzer.hop = hopServer
	addButton(serverTab, "Server Hop", function()
		hopServer("Desc")
	end)
	addButton(serverTab, "Join Low Server", function()
		hopServer("Asc")
	end)
	addButton(serverTab, "Rejoin", function()
		teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
	end)
	addButton(serverTab, "Copy Job ID", function()
		setclipboard(game.JobId)
	end)
	addButton(serverTab, "Copy Game Link", function()
		setclipboard("https://www.roblox.com/games/" .. game.PlaceId)
	end)

	local jobBox = create("TextBox", { LayoutOrder = Zanzer.count, BackgroundColor3 = PANEL, TextColor3 = WHITE, PlaceholderText = "Paste Job ID", Text = "", Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false }, serverTab)
	addButton(serverTab, "Join Job ID", function()
		if jobBox.Text ~= "" then
			teleportService:TeleportToPlaceInstance(game.PlaceId, jobBox.Text, localPlayer)
		end
	end)
	addButton(serverTab, "Server Info", function()
		notify(string.format("Sea %s | %d players | up %d min", tostring(SEA_IDS[game.PlaceId] or "?"), #playersService:GetPlayers(), workspace.DistributedGameTime / 60))
	end)
end

-- Misc tab.
local miscTab = addTab("Misc")
addToggle(miscTab, "Anti AFK", "antiAfk")
addButton(miscTab, "Redeem All Codes", function()
	local codes = { "KITT_RESET", "Sub2UncleKizaru", "Sub2Fer999", "Enyu_is_Pro", "Magicbus", "JCWK", "Starcodeheo", "Bluxxy", "fudd10_v2", "Sub2NoobMaster123", "Sub2Daigrock", "Axiore", "TantaiGaming", "StrawHatMaine", "Sub2OfficialNoobie", "TheGreatAce" }
	for _, code in ipairs(codes) do
		pcall(function()
			replicatedStorage.Remotes.Redeem:InvokeServer(code)
		end)
		task.wait(0.5)
	end
	notify("Finished redeeming.")
end)
addButton(miscTab, "Check Level", function()
	notify("Level " .. getLevel())
end)
addButton(miscTab, "Buy Bones Roll", function()
	commF("Bones", "Buy", 1, 1)
end)
addButton(miscTab, "Check Cake Prince", function()
	notify(commF("CakePrinceSpawner") or "No info.")
end)
addButton(miscTab, "Buy Haki Color", function()
	commF("ColorsDealer", "2")
end)
addButton(miscTab, "Buy Legendary Sword", function()
	commF("LegendarySwordDealer", "2")
end)
addButton(miscTab, "Abandon Quest", function()
	commF("AbandonQuest")
end)
addButton(miscTab, "Unload Zanzer", function()
	Zanzer.detach()
end)

-- Client-side spawner (only visible to you).
local fxFolder = Instance.new("Folder")
fxFolder.Name = "ZanzerFx"
fxFolder.Parent = workspace
local spawned = {}
local orbiters = {}

local function remember(object)
	table.insert(spawned, object)
	return object
end

local function part(properties, parent)
	properties.CanCollide = false
	properties.CanTouch = false
	properties.CanQuery = false
	properties.Massless = true
	return create("Part", properties, parent)
end

local function weld(base, piece, offset)
	piece.CFrame = base.CFrame * offset
	create("Weld", { Part0 = base, Part1 = piece, C0 = offset }, piece)
end

local FRUITS = { "Rocket", "Spin", "Blade", "Spring", "Bomb", "Smoke", "Spike", "Flame", "Ice", "Sand", "Dark", "Eagle", "Diamond", "Light", "Rubber", "Ghost", "Magma", "Quake", "Buddha", "Love", "Creation", "Spider", "Sound", "Phoenix", "Portal", "Lightning", "Pain", "Blizzard", "Gravity", "Mammoth", "T-Rex", "Dough", "Shadow", "Venom", "Gas", "Spirit", "Leopard", "Yeti", "Kitsune", "Control", "Dragon" }

local templates = {}

---Keep a copy of any real fruit model the game sends to this client.
local function capture(object)
	if not (object:IsA("Tool") or object:IsA("Model")) or object:GetAttribute("ZanzerFake") or object:IsDescendantOf(fxFolder) then
		return
	end

	for _, name in ipairs(FRUITS) do
		if not templates[name] and (object.Name == name .. " Fruit" or object.Name == name .. "-" .. name) and object:FindFirstChildWhichIsA("BasePart", true) then
			local archivable = object.Archivable
			object.Archivable = true
			templates[name] = object:Clone()
			object.Archivable = archivable
			return
		end
	end

	if not object.Name:find("Fruit") or not object:FindFirstChild("Handle") or object:FindFirstChildWhichIsA("Humanoid", true) then
		return
	end

	local mesh = object:FindFirstChildWhichIsA("MeshPart", true)
	local signature = mesh and mesh.MeshId:match("%d+") or object.Name
	local key = object.Name:match("^%s*Fruit%s*$") and ("Wild Fruit " .. signature) or object.Name

	if not templates[key] then
		local archivable = object.Archivable
		object.Archivable = true
		templates[key] = object:Clone()
		object.Archivable = archivable
	end
end

local function scanFruitModels()
	for _, list in ipairs({ replicatedStorage:GetDescendants(), workspace:GetDescendants(), getnilinstances() }) do
		for _, object in ipairs(list) do
			pcall(capture, object)
		end
	end

	local total = 0
	for _ in pairs(templates) do
		total = total + 1
	end
	return total
end

track(workspace.DescendantAdded:Connect(function(object)
	if (object:IsA("Tool") or object:IsA("Model")) and (object.Name:find("Fruit") or object.Name:find("-")) then
		task.delay(1, pcall, capture, object)
	end
end))
task.spawn(scanFruitModels)

local MODEL_FILE = "zanzer_fruit_models.json"

---Write captured fruit meshes to disk so other games can rebuild them.
local function saveFruitModels()
	local data = isfile(MODEL_FILE) and httpService:JSONDecode(readfile(MODEL_FILE)) or {}

	for name, template in pairs(templates) do
		local base = template:FindFirstChild("Handle", true) or template:FindFirstChildWhichIsA("BasePart", true)
		local parts = {}

		for _, piece in ipairs(template:GetDescendants()) do
			if piece:IsA("BasePart") then
				local special = piece:FindFirstChildOfClass("SpecialMesh")
				local entry = {
					size = { piece.Size.X, piece.Size.Y, piece.Size.Z },
					color = { piece.Color.R, piece.Color.G, piece.Color.B },
					material = piece.Material.Name,
					alpha = piece.Transparency,
					offset = { base.CFrame:ToObjectSpace(piece.CFrame):GetComponents() },
					base = piece == base,
				}

				if piece:IsA("MeshPart") then
					local original = piece.MeshSize
					entry.mesh, entry.texture = piece.MeshId, piece.TextureID
					entry.scale = { piece.Size.X / original.X, piece.Size.Y / original.Y, piece.Size.Z / original.Z }
				elseif special then
					entry.mesh, entry.texture = special.MeshId, special.TextureId
					entry.scale = { special.Scale.X, special.Scale.Y, special.Scale.Z }
				end

				table.insert(parts, entry)
			end
		end

		data[name] = parts
	end

	writefile(MODEL_FILE, httpService:JSONEncode(data))
end

local function loadFruitModels()
	if not isfile(MODEL_FILE) then
		return
	end

	for name, parts in pairs(httpService:JSONDecode(readfile(MODEL_FILE))) do
		if not templates[name] then
			local model = Instance.new("Model")

			for _, entry in ipairs(parts) do
				local piece = part({ Name = entry.base and "Handle" or "Piece", Size = Vector3.new(unpack(entry.size)), Color = Color3.new(unpack(entry.color)), Material = Enum.Material[entry.material], Transparency = entry.alpha, CFrame = CFrame.new(unpack(entry.offset)) }, model)
				if entry.mesh and entry.mesh ~= "" then
					create("SpecialMesh", { MeshType = Enum.MeshType.FileMesh, MeshId = entry.mesh, TextureId = entry.texture, Scale = Vector3.new(unpack(entry.scale)) }, piece)
				end
			end

			templates[name] = model
		end
	end
end

pcall(loadFruitModels)

local function fruitColor(index)
	return Color3.fromHSV((index * 0.137) % 1, 0.7, 1)
end

local function attachTemplate(handle, template)
	local model = Instance.new("Model")
	for _, child in ipairs(template:Clone():GetChildren()) do
		child.Parent = model
	end

	for _, object in ipairs(model:GetDescendants()) do
		if object:IsA("LuaSourceContainer") or object:IsA("TouchTransmitter") then
			object:Destroy()
		end
	end

	local base = model:FindFirstChild("Handle", true) or model:FindFirstChildWhichIsA("BasePart", true)
	local origin = base.CFrame
	local rigged = model:FindFirstChildWhichIsA("Motor6D", true) ~= nil

	for _, piece in ipairs(model:GetDescendants()) do
		if piece:IsA("BasePart") then
			local offset = origin:ToObjectSpace(piece.CFrame)
			piece.Anchored, piece.CanCollide, piece.CanTouch, piece.Massless = false, false, false, true
			if not rigged or piece == base then
				weld(handle, piece, offset)
			end
		end
	end

	model.Parent = handle
	handle.Transparency = 1
end

---Procedural swirl fruit used until the real model has been seen.
local function buildSwirl(handle, color)
	local dark = color:Lerp(Color3.new(), 0.35)

	for i = 1, 14 do
		local angle = i * 0.9
		local y = -0.65 + i * 0.09
		local radius = math.sqrt(math.max(0.8 * 0.8 - y * y, 0.05))
		local bump = part({ Shape = Enum.PartType.Ball, Size = Vector3.one * 0.42, Color = dark, Material = Enum.Material.SmoothPlastic }, handle)
		weld(handle, bump, CFrame.new(math.cos(angle) * radius, y, math.sin(angle) * radius))
	end

	for i = 1, 5 do
		local stem = part({ Size = Vector3.new(0.18, 0.28, 0.18), Color = Color3.fromRGB(70, 140, 55) }, handle)
		weld(handle, stem, CFrame.new(math.sin(i * 0.6) * 0.22, 0.75 + i * 0.17, 0) * CFrame.Angles(0, 0, -i * 0.28))
	end

	local leaf = part({ Shape = Enum.PartType.Ball, Size = Vector3.new(0.7, 0.2, 0.35), Color = Color3.fromRGB(90, 200, 70) }, handle)
	weld(handle, leaf, CFrame.new(-0.35, 1, 0) * CFrame.Angles(0, 0, 0.4))
end

local function makeFruit(name, index)
	local color = fruitColor(index)
	local handle = part({ Name = "Handle", Shape = Enum.PartType.Ball, Size = Vector3.one * 1.6, Color = color, Material = Enum.Material.SmoothPlastic }, nil)

	if not (templates[name] and pcall(attachTemplate, handle, templates[name])) then
		buildSwirl(handle, color)
	end

	create("PointLight", { Color = color, Range = 8 }, handle)
	create("ParticleEmitter", { Color = ColorSequence.new(color), LightEmission = 1, Rate = 6, Lifetime = NumberRange.new(1), Speed = NumberRange.new(0.5, 1.5), Size = NumberSequence.new(0.2, 0), SpreadAngle = Vector2.new(180, 180) }, handle)
	return handle
end

local function playAnimations(object)
	local controller = object:FindFirstChildWhichIsA("AnimationController", true) or object:FindFirstChildWhichIsA("Humanoid", true)
	if not controller then
		return
	end

	for _, animation in ipairs(object:GetDescendants()) do
		if animation:IsA("Animation") then
			pcall(function()
				local animationTrack = controller:LoadAnimation(animation)
				animationTrack.Looped = true
				animationTrack:Play()
			end)
		end
	end
end

---Raise the arm to the mouth, burst, then give a matching aura.
local function eatFruit(tool, color)
	local character = getCharacter()
	local shoulder = character and (character:FindFirstChild("RightShoulder", true) or character:FindFirstChild("Right Shoulder", true))
	if not shoulder or tool:GetAttribute("Eating") then
		return
	end

	tool:SetAttribute("Eating", true)
	local original = shoulder.C0
	tween(shoulder, 0.35, { C0 = original * CFrame.Angles(math.rad(125), 0, math.rad(-25)) }, Enum.EasingStyle.Back)
	task.wait(1)
	tween(shoulder, 0.3, { C0 = original })

	local burst = create("ParticleEmitter", { Color = ColorSequence.new(color), LightEmission = 1, Rate = 0, Lifetime = NumberRange.new(0.6, 1.2), Speed = NumberRange.new(8, 16), SpreadAngle = Vector2.new(180, 180) }, getRoot())
	burst:Emit(80)
	task.delay(1.5, burst.Destroy, burst)
	remember(create("Highlight", { FillColor = color, OutlineColor = color, FillTransparency = 0.8 }, character))
	notify("You ate the " .. tool.Name .. " (visual only).")
	tool:Destroy()
end

local function giveFruit(name, index)
	local tool = create("Tool", { Name = name .. " Fruit", ToolTip = "Zanzer", CanBeDropped = false }, nil)
	tool:SetAttribute("ZanzerFake", true)
	local handle = makeFruit(name, index)
	handle.Parent = tool
	tool.Parent = localPlayer.Backpack
	remember(tool)

	track(tool.Equipped:Connect(function()
		playAnimations(tool)
	end))
	track(tool.Activated:Connect(function()
		eatFruit(tool, fruitColor(index))
	end))
	notify(name .. " Fruit added. Tap while holding it to eat.")
end

local worldFruits = {}

---Drop a spinning fruit that can be picked up by walking into it.
local function dropFruit(name, index, offset)
	local root = getRoot()
	if not root then
		return
	end

	local handle = makeFruit(name, index)
	handle.Anchored = true
	handle.CFrame = root.CFrame * CFrame.new(offset or Vector3.new(0, 0, -8))
	handle.Parent = fxFolder
	playAnimations(handle)

	local billboard = create("BillboardGui", { Size = UDim2.fromOffset(140, 22), StudsOffset = Vector3.new(0, 2.6, 0), AlwaysOnTop = true }, handle)
	create("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = name .. " Fruit", TextColor3 = fruitColor(index), TextStrokeTransparency = 0, Font = Enum.Font.GothamBold, TextSize = 13 }, billboard)
	table.insert(worldFruits, { handle = remember(handle), base = handle.Position, born = os.clock(), name = name, index = index })
end

---Gacha reel that slows down before landing on a fruit.
local function rollFruit()
	local label = create("TextLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.3), Size = UDim2.fromOffset(250, 60), BackgroundColor3 = DARK, TextColor3 = WHITE, Font = Enum.Font.GothamBlack, TextSize = 22 }, screenGui)
	corner(label, 14)
	local labelStroke = stroke(label, CYAN, 0)
	local scale = create("UIScale", { Scale = 0 }, label)
	tween(scale, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
	local index = 1

	for step = 1, 32 do
		index = math.random(#FRUITS)
		label.Text = FRUITS[index]
		labelStroke.Color = fruitColor(index)
		task.wait(0.03 + (step / 32) ^ 3 * 0.3)
	end

	tween(scale, 0.3, { Scale = 1.3 }, Enum.EasingStyle.Back)
	task.wait(1)
	label:Destroy()
	giveFruit(FRUITS[index], index)
end

local holdTab = addTab("Spawn Fruit")
local groundTab = addTab("Drop Fruit")
local petTab = addTab("Fruit Pets")

addButton(holdTab, "Roll Random Fruit", rollFruit)
addButton(holdTab, "Fruit Rain", function()
	for _ = 1, 12 do
		local index = math.random(#FRUITS)
		dropFruit(FRUITS[index], index, Vector3.new(math.random(-25, 25), 0, math.random(-25, 25)))
		task.wait(0.15)
	end
end)
addButton(holdTab, "Load Real Models", function()
	local total = scanFruitModels()
	pcall(saveFruitModels)
	notify(total .. " real fruit models saved.")
end)

for index, name in ipairs(FRUITS) do
	addButton(holdTab, name .. " Fruit", function()
		giveFruit(name, index)
	end)
	addButton(groundTab, "Drop " .. name, function()
		dropFruit(name, index)
	end)
	addButton(petTab, "Pet " .. name, function()
		local handle = makeFruit(name, index)
		handle.Anchored = true
		handle.CFrame = getRoot().CFrame
		handle.Parent = fxFolder
		playAnimations(handle)
		table.insert(orbiters, remember(handle))
	end)
end

track(runService.Heartbeat:Connect(function(delta)
	local root = getRoot()
	if not root then
		return
	end

	for i = #worldFruits, 1, -1 do
		local fruit = worldFruits[i]
		local age = os.clock() - fruit.born

		if not fruit.handle.Parent then
			table.remove(worldFruits, i)
		else
			local landed = tweenService:GetValue(math.min(age / 1.4, 1), Enum.EasingStyle.Bounce, Enum.EasingDirection.Out)
			local height = (1 - landed) * 30 + math.sin(age * 2.5) * 0.35
			fruit.handle.CFrame = CFrame.new(fruit.base + Vector3.new(0, height, 0)) * CFrame.Angles(0, age * 1.6, 0)

			if age > 1.5 and (root.Position - fruit.base).Magnitude < 4 then
				table.remove(worldFruits, i)
				fruit.handle:Destroy()
				giveFruit(fruit.name, fruit.index)
			end
		end
	end

	for index, handle in ipairs(orbiters) do
		if handle.Parent then
			local angle = os.clock() * 0.9 + index / #orbiters * math.pi * 2
			local goal = root.Position + Vector3.new(math.cos(angle) * 5, 1.5 + math.sin(os.clock() * 3 + index) * 0.6, math.sin(angle) * 5)
			local position = handle.Position:Lerp(goal, 1 - math.exp(-delta * 5))
			handle.CFrame = CFrame.new(position) * CFrame.Angles(0, os.clock() * 2, math.sin(os.clock() * 4 + index) * 0.15)
		end
	end
end))

do
	local COLORS = {
		{ "Red", 255, 50, 50 }, { "Orange", 255, 140, 30 }, { "Yellow", 255, 230, 40 }, { "Lime", 150, 255, 50 }, { "Green", 40, 190, 80 },
		{ "Mint", 110, 255, 200 }, { "Cyan", 0, 220, 255 }, { "Sky", 120, 190, 255 }, { "Blue", 40, 90, 255 }, { "Navy", 25, 35, 110 },
		{ "Purple", 140, 60, 255 }, { "Violet", 200, 110, 255 }, { "Magenta", 255, 40, 220 }, { "Pink", 255, 130, 190 }, { "Crimson", 160, 10, 40 },
		{ "Gold", 255, 190, 40 }, { "Brown", 130, 80, 45 }, { "White", 255, 255, 255 }, { "Gray", 130, 130, 140 }, { "Black", 15, 15, 18 },
	}

	-- Each shape is a list of { size, offset, round } pieces.
	local function ring(count, radius, y, size)
		local pieces = {}
		for i = 1, count do
			local angle = i / count * math.pi * 2
			table.insert(pieces, { size, CFrame.new(math.cos(angle) * radius, y, math.sin(angle) * radius) * CFrame.Angles(0, -angle, 0) })
		end
		return pieces
	end

	local wings = {}
	for side = -1, 1, 2 do
		for i = 1, 5 do
			table.insert(wings, { Vector3.new(2.6 - i * 0.25, 0.35, 0.1), CFrame.new(side * (1.3 + i * 0.3), 1.2 - i * 0.45, 0.8) * CFrame.Angles(0, 0, side * math.rad(35 - i * 12)) })
		end
	end

	local ACCESSORIES = {
		{ "Halo", "Head", ring(16, 0.9, 1.3, Vector3.new(0.15, 0.15, 0.4)) },
		{ "Crown", "Head", ring(8, 0.65, 0.85, Vector3.new(0.18, 0.7, 0.45)) },
		{ "Horns", "Head", { { Vector3.new(0.25, 1, 0.25), CFrame.new(-0.5, 0.9, 0) * CFrame.Angles(0, 0, 0.5) }, { Vector3.new(0.25, 1, 0.25), CFrame.new(0.5, 0.9, 0) * CFrame.Angles(0, 0, -0.5) } } },
		{ "Cat Ears", "Head", { { Vector3.new(0.4, 0.55, 0.2), CFrame.new(-0.4, 0.8, 0) * CFrame.Angles(0, 0, 0.3) }, { Vector3.new(0.4, 0.55, 0.2), CFrame.new(0.4, 0.8, 0) * CFrame.Angles(0, 0, -0.3) } } },
		{ "Top Hat", "Head", { { Vector3.new(1.8, 0.12, 1.8), CFrame.new(0, 0.65, 0) }, { Vector3.new(1.1, 1.1, 1.1), CFrame.new(0, 1.2, 0) } } },
		{ "Visor", "Head", { { Vector3.new(1.3, 0.3, 0.15), CFrame.new(0, 0.15, -0.65) } } },
		{ "Wings", "HumanoidRootPart", wings },
		{ "Cape", "HumanoidRootPart", { { Vector3.new(2, 3.4, 0.1), CFrame.new(0, -0.7, 0.85) * CFrame.Angles(0.18, 0, 0) } } },
		{ "Back Sword", "HumanoidRootPart", { { Vector3.new(0.3, 3.6, 0.12), CFrame.new(0, 0.2, 0.75) * CFrame.Angles(0, 0, 0.7) }, { Vector3.new(1.1, 0.18, 0.22), CFrame.new(-0.8, 1.15, 0.75) * CFrame.Angles(0, 0, 0.7) } } },
		{ "Waist Ring", "HumanoidRootPart", ring(24, 2.2, -0.8, Vector3.new(0.15, 0.15, 0.6)) },
	}

	local function addAccessory(data, color)
		local character = getCharacter()
		local base = character and character:FindFirstChild(data[2])
		if not base then
			return
		end

		local model = create("Model", { Name = "ZanzerAccessory" }, character)
		for _, piece in ipairs(data[3]) do
			weld(base, part({ Size = piece[1], Color = color, Material = Enum.Material.Neon }, model), piece[2])
		end
		remember(model)
	end

	for _, data in ipairs(ACCESSORIES) do
		local tab = addTab(data[1])
		for _, entry in ipairs(COLORS) do
			addButton(tab, entry[1] .. " " .. data[1], function()
				addAccessory(data, Color3.fromRGB(entry[2], entry[3], entry[4]))
			end)
		end
	end

	function Zanzer.wearShape(name, color)
		for _, data in ipairs(ACCESSORIES) do
			if data[1]:lower():gsub(" ", "") == name then
				addAccessory(data, color)
			end
		end
	end

	local effectsTab = addTab("Effects")
	for _, entry in ipairs(COLORS) do
		local name, color = entry[1], Color3.fromRGB(entry[2], entry[3], entry[4])

		addButton(effectsTab, name .. " Aura", function()
			remember(create("ParticleEmitter", { Color = ColorSequence.new(color), LightEmission = 0.7, Rate = 30, Lifetime = NumberRange.new(1), Speed = NumberRange.new(1, 3) }, getRoot()))
		end)
		addButton(effectsTab, name .. " Trail", function()
			local root = getRoot()
			local top = remember(create("Attachment", { Position = Vector3.new(0, 1, 0) }, root))
			local bottom = remember(create("Attachment", { Position = Vector3.new(0, -1, 0) }, root))
			remember(create("Trail", { Attachment0 = top, Attachment1 = bottom, Color = ColorSequence.new(color), Lifetime = 0.8, LightEmission = 1 }, root))
		end)
		addButton(effectsTab, name .. " Outline", function()
			remember(create("Highlight", { FillColor = color, OutlineColor = color, FillTransparency = 0.75 }, getCharacter()))
		end)
		addButton(effectsTab, name .. " Glow", function()
			remember(create("PointLight", { Color = color, Range = 20, Brightness = 3 }, getRoot()))
		end)
		addButton(effectsTab, name .. " Body", function()
			for _, object in ipairs(getCharacter():GetChildren()) do
				if object:IsA("BasePart") then
					object.Color = color
				end
			end
		end)
	end

	local materialTab = addTab("Materials")
	for _, material in ipairs(Enum.Material:GetEnumItems()) do
		if material ~= Enum.Material.Air and material ~= Enum.Material.Water then
			addButton(materialTab, "Body " .. material.Name, function()
				for _, object in ipairs(getCharacter():GetChildren()) do
					if object:IsA("BasePart") then
						object.Material = material
					end
				end
			end)
		end
	end

	---Weld a loaded accessory to the matching attachment on the character.
	local function wearAccessory(accessory)
		local character = getCharacter()
		local handle = accessory:FindFirstChild("Handle")
		if not (character and handle) then
			return false
		end

		local attachment = handle:FindFirstChildOfClass("Attachment")
		local target = attachment and character:FindFirstChild(attachment.Name, true)
		local base = target and target.Parent or character:FindFirstChild("Head")

		handle.Anchored, handle.CanCollide, handle.Massless = false, false, true
		accessory.Parent = character
		create("Weld", { Part0 = base, Part1 = handle, C0 = target and target.CFrame or CFrame.new(0, 0.6, 0), C1 = attachment and attachment.CFrame or CFrame.new() }, handle)
		remember(accessory)
		return true
	end

	local function loadAsset(id)
		local success, objects = pcall(game.GetObjects, game, "rbxassetid://" .. id)
		local object = success and objects[1]
		if not (object and object:IsA("Accessory") and wearAccessory(object)) then
			notify("Could not wear asset " .. id)
		end
	end

	local catalogTab = addTab("Catalog")
	local catalogBox = create("TextBox", { LayoutOrder = Zanzer.count, BackgroundColor3 = PANEL, TextColor3 = WHITE, PlaceholderText = "Accessory name or asset ID", Text = "", Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false }, catalogTab)
	corner(catalogBox)
	local results = {}

	local function searchCatalog(keyword)
		local response = request({
			Url = "https://catalog.roblox.com/v1/search/items/details?Category=11&Limit=30&Keyword=" .. httpService:UrlEncode(keyword),
			Method = "GET",
		})
		if not response.Success then
			return notify("Catalog failed: " .. response.StatusCode)
		end

		for _, button in ipairs(results) do
			button:Destroy()
			Zanzer.count = Zanzer.count - 1
		end
		results = {}

		for _, item in ipairs(httpService:JSONDecode(response.Body).data) do
			table.insert(results, addButton(catalogTab, item.name, function()
				loadAsset(item.id)
			end))
		end
	end

	addButton(catalogTab, "Search Catalog", function()
		searchCatalog(catalogBox.Text)
	end)
	addButton(catalogTab, "Wear By ID", function()
		local id = tonumber(catalogBox.Text)
		if id then
			loadAsset(id)
		end
	end)
	for _, keyword in ipairs({ "hat", "hair", "wings", "mask", "glasses", "cape", "sword", "crown", "horns", "halo", "backpack", "anime" }) do
		addButton(catalogTab, "Browse " .. keyword, function()
			searchCatalog(keyword)
		end)
	end

	-- Everything the client can see in this game.
	local gameTab = addTab("Game Items")
	local found = {}

	local function scanItems(className)
		for _, button in ipairs(found) do
			button:Destroy()
			Zanzer.count = Zanzer.count - 1
		end
		found = {}
		local seen = {}

		for _, container in ipairs({ replicatedStorage, lighting, workspace }) do
			for _, object in ipairs(container:GetDescendants()) do
				local own = object:IsDescendantOf(fxFolder) or (getCharacter() and object:IsDescendantOf(getCharacter()))
				if object:IsA(className) and not seen[object.Name] and not own and #found < 300 then
					seen[object.Name] = true
					table.insert(found, addButton(gameTab, object.Name, function()
						local copy = object:Clone()
						if not copy then
							return notify("Cannot copy this item.")
						end
						if copy:IsA("Accessory") then
							return wearAccessory(copy)
						end
						if copy:IsA("Tool") then
							copy:SetAttribute("ZanzerFake", true)
							copy.Parent = localPlayer.Backpack
						else
							copy.Parent = fxFolder
							copy:PivotTo(getRoot().CFrame * CFrame.new(0, 0, -10))
							for _, piece in ipairs(copy:GetDescendants()) do
								if piece:IsA("BasePart") then
									piece.Anchored = true
								end
							end
						end
						remember(copy)
					end))
				end
			end
		end

		notify("Found " .. #found .. " items.")
	end

	for _, data in ipairs({ { "Scan Accessories", "Accessory" }, { "Scan Tools", "Tool" }, { "Scan Models", "Model" } }) do
		addButton(gameTab, data[1], function()
			scanItems(data[2])
		end)
	end
end

local function clearSpawned()
	for _, object in ipairs(spawned) do
		object:Destroy()
	end
	table.clear(spawned)
	table.clear(orbiters)
	table.clear(worldFruits)
end

addButton(miscTab, "Clear All Spawned", clearSpawned)

-- Pro tabs.
do
	flags.masteryHealth = 30
	flags.masteryWeapon = "Blox Fruit"
	flags.safeHealth = 30
	flags.raidType = "Flame"

	local CONFIG_FILE = "zanzer_config.json"
	local SCRIPT_FILE = "zanzer_blox_fruits_v16.lua"
	local webhookUrl = ""

	local MATERIALS = {
		["Leather"] = { "Pirate", "Brute" },
		["Scrap Metal"] = { "Brute", "Pirate", "Mercenary", "Swan Pirate" },
		["Magma Ore"] = { "Military Soldier", "Military Spy", "Lava Pirate" },
		["Fish Tail"] = { "Fishman Warrior", "Fishman Commando", "Fishman Raider", "Fishman Captain" },
		["Angel Wings"] = { "God's Guard", "Shanda", "Royal Squad", "Royal Soldier" },
		["Radioactive Material"] = { "Factory Staff" },
		["Mystic Droplet"] = { "Sea Soldier", "Water Fighter" },
		["Vampire Fang"] = { "Vampire" },
		["Ectoplasm"] = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" },
		["Conjured Cocoa"] = { "Cocoa Warrior", "Chocolate Bar Battler" },
		["Dragon Scale"] = { "Dragon Crew Warrior", "Dragon Crew Archer" },
		["Gunpowder"] = { "Pistol Billionaire" },
		["Mini Tusk"] = { "Mythological Pirate" },
	}
	local BONE_MOBS = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
	local CAKE_MOBS = { "Cake Prince", "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }
	local ELITES = { "Diablo", "Deandre", "Urban" }
	local selectedMaterial = nil

	local function farmNames(names, flag)
		local target = findEnemy(function(model)
			return table.find(names, cleanName(model.Name)) ~= nil
		end)
		if target then
			attackEnemy(target, flag)
			return true
		end

		for _, name in ipairs(names) do
			local spawnCFrame = findSpawn(name)
			if spawnCFrame then
				moveTo(spawnCFrame * CFrame.new(0, flags.farmHeight, 0))
				return true
			end
		end

		return false
	end

	local function raidStep()
		local root = getRoot()
		local target = root and findEnemy(function(model)
			return model.Parent == workspace.Enemies and (model.HumanoidRootPart.Position - root.Position).Magnitude <= 1000
		end)
		if target then
			attackEnemy(target, "autoRaid")
			return true
		end

		local origin = workspace:FindFirstChild("_WorldOrigin")
		local locations = origin and origin:FindFirstChild("Locations")
		for index = 5, 1, -1 do
			local island = locations and locations:FindFirstChild("Island " .. index)
			if island and root and (island.Position - root.Position).Magnitude <= 4500 then
				moveTo(island.CFrame * CFrame.new(0, 60, 0))
				return true
			end
		end

		return false
	end

	---Runs before the normal farm modes; true means it handled this tick.
	function Zanzer.proStep()
		local humanoid, root = getHumanoid(), getRoot()
		if flags.safeMode and humanoid and root and humanoid.Health / humanoid.MaxHealth * 100 <= flags.safeHealth then
			moveTo(root.CFrame + Vector3.new(0, 250, 0))
			task.wait(1)
			return true
		end

		if flags.autoRaid then
			return raidStep()
		end
		if flags.eliteFarm and farmNames(ELITES, "eliteFarm") then
			return true
		end
		if flags.cakeFarm then
			return farmNames(CAKE_MOBS, "cakeFarm")
		end
		if flags.boneFarm then
			return farmNames(BONE_MOBS, "boneFarm")
		end
		if flags.materialFarm and selectedMaterial then
			return farmNames(MATERIALS[selectedMaterial], "materialFarm")
		end

		return false
	end

	Zanzer.farmNames = farmNames

	local proTab = addTab("Pro Farm")
	addToggle(proTab, "Mastery Farm", "mastery")
	addSlider(proTab, "Finish Below HP %", "masteryHealth", 5, 90, 5)
	addCycle(proTab, "Finisher", function()
		return { "Blox Fruit", "Gun", "Sword" }
	end, function(value)
		flags.masteryWeapon = value
	end)
	addCycle(proTab, "Material", function()
		local names = {}
		for name in pairs(MATERIALS) do
			table.insert(names, name)
		end
		table.sort(names)
		return names
	end, function(value)
		selectedMaterial = value
	end)
	addToggle(proTab, "Farm Material", "materialFarm")
	addToggle(proTab, "Farm Bones", "boneFarm")
	addLoop(proTab, "Auto Roll Bones", "autoBones", 3, function()
		commF("Bones", "Buy", 1, 1)
	end)
	addToggle(proTab, "Farm Cake Prince", "cakeFarm")
	addLoop(proTab, "Auto Spawn Cake Prince", "autoCake", 10, function()
		commF("CakePrinceSpawner")
	end)
	addToggle(proTab, "Farm Elite Pirates", "eliteFarm")
	addLoop(proTab, "Auto Elite Quest", "eliteQuest", 15, function()
		commF("EliteHunter")
	end)
	addButton(proTab, "Elite Progress", function()
		notify("Elites defeated: " .. tostring(commF("EliteHunter", "Progress")))
	end)

	local function startRaid()
		for _, object in ipairs(workspace:GetDescendants()) do
			if object:IsA("ClickDetector") and object:FindFirstAncestor("RaidSummon2") then
				return fireclickdetector(object)
			end
		end
		notify("Raid button not loaded. Go to the raid room.")
	end

	local raidTab = addTab("Raids")
	addCycle(raidTab, "Chip", function()
		return { "Flame", "Ice", "Quake", "Light", "Dark", "Spider", "Rumble", "Magma", "Buddha", "Sand", "Phoenix", "Dough" }
	end, function(value)
		flags.raidType = value
	end)
	addButton(raidTab, "Buy Chip", function()
		notify(commF("RaidsNpc", "Select", flags.raidType) or "Request sent.")
	end)
	addButton(raidTab, "Start Raid", startRaid)
	addToggle(raidTab, "Auto Complete Raid", "autoRaid")
	addLoop(raidTab, "Auto Awaken", "autoAwaken", 15, function()
		commF("Awakener", "Awaken")
	end)

	local function saveConfig()
		local data = {}
		for key, value in pairs(flags) do
			local kind = type(value)
			if kind == "boolean" or kind == "number" or kind == "string" then
				data[key] = value
			end
		end
		data.webhook = webhookUrl
		writefile(CONFIG_FILE, httpService:JSONEncode(data))
	end

	local function loadConfig()
		if not isfile(CONFIG_FILE) then
			return notify("No saved config.")
		end

		local data = httpService:JSONDecode(readfile(CONFIG_FILE))
		webhookUrl = data.webhook or ""
		for key, value in pairs(data) do
			if type(value) == "boolean" and Zanzer.toggles[key] then
				Zanzer.toggles[key](value)
			elseif Zanzer.sliders[key] then
				Zanzer.sliders[key](value)
			elseif key ~= "webhook" and type(value) ~= "boolean" then
				flags[key] = value
			end
		end
		notify("Config loaded.")
	end

	local function hop()
		saveConfig()
		if isfile(SCRIPT_FILE) then
			queue_on_teleport(string.format("repeat task.wait() until game:IsLoaded() task.wait(5) shared.ZanzerResume = true loadstring(readfile(%q))()", SCRIPT_FILE))
		end
		Zanzer.hop("Desc")
	end

	local function sendWebhook(message)
		if webhookUrl == "" then
			return
		end

		request({
			Url = webhookUrl,
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = httpService:JSONEncode({ content = message }),
		})
	end

	local function findRealFruit()
		for _, child in ipairs(workspace:GetChildren()) do
			if (child:IsA("Tool") or child:IsA("Model")) and child.Name:find("Fruit") and child:FindFirstChild("Handle") then
				return child
			end
		end
		return nil
	end

	local hopTab = addTab("Hoppers")
	addLoop(hopTab, "Fruit Sniper (stay)", "fruitSniper", 8, function()
		local fruit = findRealFruit()
		if fruit then
			sendWebhook("Fruit found: " .. fruit.Name .. " | " .. game.JobId)
			moveTo(fruit.Handle.CFrame)
		end
	end)
	addButton(hopTab, "Hop Now (Resume)", hop)

	local function isFullMoon()
		local sky = lighting:FindFirstChildOfClass("Sky")
		return sky ~= nil and sky.MoonTextureId:find("9709149431") ~= nil
	end

	local function hasMirage()
		local map = workspace:FindFirstChild("Map")
		return map ~= nil and map:FindFirstChild("MysticIsland") ~= nil
	end

	local eventTab = addTab("Events")
	addButton(eventTab, "Check Full Moon", function()
		notify(isFullMoon() and "Full moon is up." or "No full moon.")
	end)
	addButton(eventTab, "Check Mirage", function()
		notify(hasMirage() and "Mirage Island is here." or "No Mirage Island.")
	end)
	addButton(eventTab, "Go To Mirage", function()
		if hasMirage() then
			moveTo(workspace.Map.MysticIsland:GetPivot() + Vector3.new(0, 300, 0))
		end
	end)
	addButton(eventTab, "Go To Sea Beast", function()
		local beasts = workspace:FindFirstChild("SeaBeasts")
		local beast = beasts and beasts:GetChildren()[1]
		if not beast then
			return notify("No sea beast.")
		end
		moveTo(beast:GetPivot() + Vector3.new(0, 150, 0))
	end)

	local alerted = {}
	addLoop(eventTab, "Event Alerts", "eventAlerts", 10, function()
		local fruit = findRealFruit()
		local events = { ["Full moon"] = isFullMoon(), ["Mirage Island"] = hasMirage(), ["Fruit spawn"] = fruit ~= nil }
		for name, active in pairs(events) do
			if active and not alerted[name] then
				notify(name .. " detected!")
				sendWebhook(name .. " detected | " .. game.JobId)
			end
			alerted[name] = active
		end
	end)

	local safetyTab = addTab("Safety")
	addToggle(safetyTab, "Escape At Low HP", "safeMode")
	addSlider(safetyTab, "Escape Below HP %", "safeHealth", 10, 80, 5)
	addButton(safetyTab, "Panic (Stop All)", function()
		for _, toggle in pairs(Zanzer.toggles) do
			toggle(false)
		end
		stopMoving()
	end)

	local configTab = addTab("Config")
	local webhookBox = create("TextBox", { LayoutOrder = Zanzer.count, BackgroundColor3 = PANEL, TextColor3 = WHITE, PlaceholderText = "Discord webhook URL", Text = "", Font = Enum.Font.Gotham, TextSize = 11, ClearTextOnFocus = false, ClipsDescendants = true }, configTab)
	corner(webhookBox)
	track(webhookBox.FocusLost:Connect(function()
		webhookUrl = webhookBox.Text
	end))
	addButton(configTab, "Test Webhook", function()
		sendWebhook("Zanzer connected.")
	end)
	addButton(configTab, "Save Config", function()
		saveConfig()
		notify("Config saved.")
	end)
	addButton(configTab, "Load Config", loadConfig)
	addButton(configTab, "Delete Config", function()
		if isfile(CONFIG_FILE) then
			delfile(CONFIG_FILE)
		end
	end)

	-- Resume saved settings after a hop.
	if shared.ZanzerResume then
		shared.ZanzerResume = nil
		task.defer(loadConfig)
	end
end

-- Auto progression and admin commands.
do
	local inventory = {}

	local function refreshInventory()
		local result = commF("getInventory")
		if type(result) ~= "table" then
			return false
		end

		table.clear(inventory)
		for _, item in pairs(result) do
			if type(item) == "table" and item.Name then
				inventory[item.Name] = item
			end
		end
		return true
	end

	local function findTool(name)
		local character = getCharacter()
		return localPlayer.Backpack:FindFirstChild(name) or (character and character:FindFirstChild(name))
	end

	local function owns(name)
		return inventory[name] ~= nil or findTool(name) ~= nil
	end

	local function amountOf(name)
		local item = inventory[name]
		return item and item.Count or 0
	end

	local function markShop()
		for name, button in pairs(Zanzer.shopButtons or {}) do
			button.Text = owns(name) and ("OWNED: " .. name) or ("Buy " .. name)
		end
	end

	local function buyMissing(names)
		refreshInventory()
		local bought, had = 0, 0

		for _, name in ipairs(names) do
			if owns(name) then
				had = had + 1
			else
				commF("BuyItem", name)
				task.wait(0.4)
				refreshInventory()
				if owns(name) then
					bought = bought + 1
				end
			end
		end

		markShop()
		notify(string.format("Already had %d, bought %d of %d.", had, bought, #names))
	end

	local ACCESSORY_SHOP = { "Black Cape", "Swordsman Hat", "Tomoe Ring" }
	local SWORDS = { "Katana", "Cutlass", "Dual Katana", "Iron Mace", "Pipe", "Triple Katana", "Dual-Headed Blade", "Soul Cane", "Bisento" }
	local GUNS = { "Slingshot", "Musket", "Flintlock", "Refined Flintlock", "Cannon" }
	local STYLES = {
		{ "Black Leg", "BuyBlackLeg" }, { "Electro", "BuyElectro" }, { "Fishman Karate", "BuyFishmanKarate" }, { "Superhuman", "BuySuperhuman" },
		{ "Death Step", "BuyDeathStep" }, { "Sharkman Karate", "BuySharkmanKarate" }, { "Electric Claw", "BuyElectricClaw" },
		{ "Dragon Talon", "BuyDragonTalon" }, { "Godhuman", "BuyGodhuman" }, { "Sanguine Art", "BuySanguineArt" },
	}

	local function hasStyle(style)
		return findTool(style[1]) ~= nil or commF(style[2], true) == 1
	end

	local getTab = addTab("Auto Get")
	addButton(getTab, "Get All Accessories", function()
		buyMissing(ACCESSORY_SHOP)
	end)
	addButton(getTab, "Get All Swords", function()
		buyMissing(SWORDS)
	end)
	addButton(getTab, "Get All Guns", function()
		buyMissing(GUNS)
	end)
	-- Levels the four base styles to 300, then tries Superhuman.
	local chainIndex = 1
	addLoop(getTab, "Auto Superhuman Chain", "styleChain", 5, function()
		local chain = { STYLES[1], STYLES[2], STYLES[3], { "Dragon Claw", "BlackbeardReward" }, STYLES[4] }
		local style = chain[chainIndex]
		local tool = findTool(style[1])

		if not tool then
			if style[1] == "Dragon Claw" then
				commF("BlackbeardReward", "DragonClaw", "2")
			else
				commF(style[2])
			end
			return
		end

		flags.weapon = "Melee"
		Zanzer.toggles.farmLevel(true)
		local mastery = tool:FindFirstChild("Level")
		if chainIndex < #chain and mastery and mastery.Value >= 300 then
			chainIndex = chainIndex + 1
			notify(style[1] .. " done. Next: " .. chain[chainIndex][1])
		end
	end)

	local materialIndex = 0
	addButton(getTab, "Material Counts", function()
		refreshInventory()
		for name, item in pairs(inventory) do
			if item.Type == "Material" then
				materialIndex = materialIndex + 1
				notify(name .. ": " .. tostring(item.Count))
				if materialIndex % 6 == 0 then
					task.wait(3)
				end
			end
		end
	end)

	-- Sweet Chalice: God's Chalice plus 10 Conjured Cocoa.
	local chaliceTab = addTab("Chalice")
	local progress = addButton(chaliceTab, "Check Progress", function()
		refreshInventory()
	end)
	progress.TextSize = 10

	local function chaliceStatus()
		if owns("Sweet Chalice") then
			return "DONE: you have Sweet Chalice"
		end
		return string.format("God's Chalice: %s | Cocoa: %d/10", owns("God's Chalice") and "YES" or "NO", amountOf("Conjured Cocoa"))
	end

	track(progress.Activated:Connect(function()
		task.wait(1)
		progress.Text = chaliceStatus()
	end))

	addToggle(chaliceTab, "Auto Sweet Chalice", "sweetChalice", function(enabled)
		while enabled and Zanzer.alive and flags.sweetChalice do
			refreshInventory()
			progress.Text = chaliceStatus()

			if owns("Sweet Chalice") then
				notify("You have the Sweet Chalice.")
				Zanzer.toggles.sweetChalice(false)
				break
			end

			if owns("God's Chalice") and amountOf("Conjured Cocoa") >= 10 then
				commF("SweetChaliceNpc")
			elseif not owns("God's Chalice") then
				commF("EliteHunter")
			end
			task.wait(8)
		end
	end)

	local previousStep = Zanzer.proStep
	function Zanzer.proStep()
		if previousStep() then
			return true
		end
		if not flags.sweetChalice or owns("Sweet Chalice") then
			return false
		end
		if not owns("God's Chalice") then
			return Zanzer.farmNames({ "Diablo", "Deandre", "Urban" }, "sweetChalice")
		end
		if amountOf("Conjured Cocoa") < 10 then
			return Zanzer.farmNames({ "Cocoa Warrior", "Chocolate Bar Battler" }, "sweetChalice")
		end
		return false
	end

	local inventoryTab = addTab("Inventory")
	local shown = {}
	local function showInventory(kind)
		if not refreshInventory() then
			return notify("Inventory not available.")
		end
		for _, button in ipairs(shown) do
			button:Destroy()
			Zanzer.count = Zanzer.count - 1
		end
		table.clear(shown)

		for name, item in pairs(inventory) do
			if item.Type == kind then
				local label = item.Count and (name .. " x" .. item.Count) or name
				table.insert(shown, addButton(inventoryTab, label, function()
					commF("LoadItem", name)
				end))
			end
		end
		markShop()
	end

	for _, data in ipairs({ { "My Swords", "Sword" }, { "My Guns", "Gun" }, { "My Accessories", "Wear" }, { "My Materials", "Material" }, { "My Fruits", "Blox Fruit" } }) do
		addButton(inventoryTab, data[1], function()
			showInventory(data[2])
		end)
	end

	local ITEMS = {}
	local function item(name, method, source)
		ITEMS[name] = { method = method, source = source }
	end

	for _, name in ipairs(SWORDS) do
		item(name, "buy")
	end
	for _, name in ipairs(GUNS) do
		item(name, "buy")
	end
	for _, name in ipairs(ACCESSORY_SHOP) do
		item(name, "buy")
	end
	for name, boss in pairs({
		["Pole (1st Form)"] = "Thunder God", ["Warden Sword"] = "Chief Warden", ["Trident"] = "Fishman Lord", ["Gravity Cane"] = "Fajita",
		["Longsword"] = "Diamond", ["Jitte"] = "Smoke Admiral", ["Dragon Trident"] = "Tide Keeper", ["Canvander"] = "Beautiful Pirate",
		["Twin Hooks"] = "Captain Elephant", ["Buddy Sword"] = "Cake Queen", ["Hallow Scythe"] = "Soul Reaper", ["Dark Dagger"] = "rip_indra True Form",
		["Spikey Trident"] = "Dough King", ["Coat"] = "Vice Admiral", ["Pink Coat"] = "Swan", ["Swan Glasses"] = "Don Swan",
		["Pale Scarf"] = "Cake Prince", ["Valkyrie Helm"] = "rip_indra True Form",
	}) do
		item(name, "boss", boss)
	end
	for name, hint in pairs({
		["Saber"] = "Level 200, then solve the Jungle button puzzle.", ["Rengoku"] = "Get a Hidden Key in the Ice Castle.",
		["Yama"] = "Defeat 30 elite pirates, then pull the sword.", ["Tushita"] = "Do the torch puzzle during rip_indra, then beat Longma.",
		["True Triple Katana"] = "Master Saddi, Shisui and Wando to 300.", ["Cursed Dual Katana"] = "Master Yama and Tushita, then do the trials.",
		["Soul Guitar"] = "Full moon puzzle at Haunted Castle.", ["Musketeer Hat"] = "Finish the Citizen quest after level 1800.",
	}) do
		item(name, "quest", hint)
	end

	local selectedItem = nil
	local bossTarget = nil

	---Buy, farm or explain one item. Returns true once owned.
	local function obtain(name)
		if owns(name) then
			return true
		end

		local info = ITEMS[name]
		if info.method == "buy" then
			commF("BuyItem", name)
		elseif info.method == "boss" then
			bossTarget = info.source
		else
			notify(name .. ": " .. info.source)
		end
		return false
	end

	local itemTab = addTab("Item Getter")
	addCycle(itemTab, "Item", function()
		refreshInventory()
		local names = {}
		for name, info in pairs(ITEMS) do
			table.insert(names, name .. (owns(name) and " [OWNED]" or " [" .. info.method .. "]"))
		end
		table.sort(names)
		return names
	end, function(label)
		selectedItem = label:gsub("%s*%[.-%]$", "")
	end)

	addToggle(itemTab, "Get Selected Item", "getItem", function(enabled)
		while enabled and Zanzer.alive and flags.getItem and selectedItem do
			refreshInventory()
			if obtain(selectedItem) then
				notify("You have " .. selectedItem)
				break
			end
			task.wait(8)
		end
		bossTarget = nil
		Zanzer.toggles.getItem(false)
	end)

	addToggle(itemTab, "Get ALL Items", "getAll", function(enabled)
		while enabled and Zanzer.alive and flags.getAll do
			refreshInventory()
			bossTarget = nil
			for name, info in pairs(ITEMS) do
				if not owns(name) and info.method == "buy" then
					commF("BuyItem", name)
					task.wait(0.5)
				elseif not owns(name) and info.method == "boss" and findEnemy(function(model)
					return cleanName(model.Name) == info.source
				end) then
					bossTarget = info.source
				end
			end
			task.wait(10)
		end
		bossTarget = nil
	end)

	local itemStep = Zanzer.proStep
	function Zanzer.proStep()
		if itemStep() then
			return true
		end
		if not (bossTarget and (flags.getItem or flags.getAll)) then
			return false
		end

		local flag = flags.getItem and "getItem" or "getAll"
		return Zanzer.farmNames({ bossTarget }, flag)
	end

	-- Private command bar; nothing is sent to chat.
	local commands = {}

	local function number(value, fallback)
		return tonumber(value) or fallback
	end

	local function setToggle(key, state)
		return function()
			Zanzer.toggles[key](state)
		end
	end

	commands.fly = setToggle("fly", true)
	commands.unfly = setToggle("fly", false)
	commands.noclip = setToggle("noclip", true)
	commands.clip = setToggle("noclip", false)
	commands.infjump = setToggle("infiniteJump", true)
	commands.uninfjump = setToggle("infiniteJump", false)
	commands.bright = setToggle("fullbright", true)
	commands.speed = function(value)
		Zanzer.sliders.walkSpeed(number(value, 60))
		Zanzer.toggles.speedOn(true)
	end
	commands.unspeed = function()
		Zanzer.toggles.speedOn(false)
		getHumanoid().WalkSpeed = 16
	end
	commands.jump = function(value)
		Zanzer.sliders.jumpPower(number(value, 120))
		Zanzer.toggles.jumpOn(true)
	end
	commands.gravity = function(value)
		workspace.Gravity = number(value, 196.2)
	end
	commands.time = function(value)
		lighting.ClockTime = number(value, 12)
	end
	commands.fov = function(value)
		currentCamera.FieldOfView = number(value, 70)
	end
	commands.size = function(value)
		getCharacter():ScaleTo(math.clamp(number(value, 1), 0.2, 10))
	end
	commands.sit = function()
		getHumanoid().Sit = true
	end
	commands.re = function()
		getHumanoid().Health = 0
	end

	local function setHidden(amount)
		for _, object in ipairs(getCharacter():GetDescendants()) do
			if object:IsA("BasePart") or object:IsA("Decal") then
				object.LocalTransparencyModifier = amount
			end
		end
	end
	commands.invisible = function()
		setHidden(1)
	end
	commands.visible = function()
		setHidden(0)
	end

	local function matchPlayer(text)
		for _, player in ipairs(playersService:GetPlayers()) do
			if text and player ~= localPlayer and player.Name:lower():sub(1, #text) == text then
				return player
			end
		end
		return nil
	end
	commands.tp = function(value)
		local player = matchPlayer(value)
		if player and player.Character then
			moveTo(player.Character:GetPivot())
		end
	end
	commands.view = function(value)
		local player = matchPlayer(value)
		if player and player.Character then
			currentCamera.CameraSubject = player.Character:FindFirstChildOfClass("Humanoid")
		end
	end
	commands.unview = function()
		currentCamera.CameraSubject = getHumanoid()
	end

	local function matchFruit(text)
		for index, name in ipairs(FRUITS) do
			if text and name:lower():sub(1, #text) == text then
				return name, index
			end
		end
		return nil
	end
	commands.fruit = function(value)
		local name, index = matchFruit(value)
		if name then
			giveFruit(name, index)
		end
	end
	commands.drop = function(value)
		local name, index = matchFruit(value)
		if name then
			dropFruit(name, index)
		end
	end
	commands.hat = function(value)
		Zanzer.wearShape(value or "halo", ACCENT)
	end
	commands.clear = clearSpawned
	commands.btools = function()
		local tool = create("Tool", { Name = "Delete (client)", RequiresHandle = false, ToolTip = "Zanzer" }, nil)
		tool.Parent = localPlayer.Backpack
		track(tool.Activated:Connect(function()
			local target = localPlayer:GetMouse().Target
			if target and not target:IsA("Terrain") then
				target.Transparency = 1
				target.CanCollide = false
			end
		end))
	end

	local function run(line)
		local words = string.split(line:lower():gsub("^[;/:]", ""), " ")
		local command = commands[words[1]]
		if not command then
			return notify("Unknown command: " .. tostring(words[1]))
		end

		local success = pcall(command, words[2])
		notify((success and "Ran " or "Failed ") .. words[1])
	end

	local adminTab = addTab("Admin")
	local commandBox = create("TextBox", { LayoutOrder = Zanzer.count, BackgroundColor3 = PANEL, TextColor3 = WHITE, PlaceholderText = ";speed 100", Text = "", Font = Enum.Font.GothamBold, TextSize = 13, ClearTextOnFocus = false }, adminTab)
	corner(commandBox)
	track(commandBox.FocusLost:Connect(function(enterPressed)
		if enterPressed and commandBox.Text ~= "" then
			run(commandBox.Text)
			commandBox.Text = ""
		end
	end))

	local names = {}
	for name in pairs(commands) do
		table.insert(names, name)
	end
	table.sort(names)

	-- Commands needing a value are typed in the box.
	local NEEDS_VALUE = { tp = true, view = true, fruit = true, drop = true }
	for _, name in ipairs(names) do
		addButton(adminTab, ";" .. name, function()
			if NEEDS_VALUE[name] then
				commandBox.Text = ";" .. name .. " "
				commandBox:CaptureFocus()
			else
				run(name)
			end
		end)
	end

	addToggle(miscTab, "Low Lag Mode", "lowLag", function(enabled)
		for _, animation in ipairs(Zanzer.auroras or {}) do
			if enabled then
				animation:Pause()
			else
				animation:Play()
			end
		end
	end)

	task.spawn(function()
		if refreshInventory() then
			markShop()
		end
	end)
end

-- Extra tools.
do
	local WAYPOINT_FILE = "zanzer_waypoints.json"

	local function dataValue(name)
		local data = localPlayer:FindFirstChild("Data")
		local value = data and data:FindFirstChild(name)
		return value and value.Value or 0
	end

	local function stopAll()
		for _, toggle in pairs(Zanzer.toggles) do
			toggle(false)
		end
		stopMoving()
	end

	-- HUD.
	local session = { started = os.clock(), level = getLevel(), beli = dataValue("Beli"), fragments = dataValue("Fragments") }
	local hud = create("TextLabel", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), Size = UDim2.fromOffset(360, 24), BackgroundColor3 = DARK, BackgroundTransparency = 0.25, TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 12, Text = "", Visible = false }, screenGui)
	corner(hud, 12)
	stroke(hud, CYAN, 0.4)

	local hudTab = addTab("HUD")
	addLoop(hudTab, "Session HUD", "hud", 1, function()
		local minutes = (os.clock() - session.started) / 60
		hud.Text = string.format("%dm | +%d Lv | +%d Beli | +%d Frag", minutes, getLevel() - session.level, dataValue("Beli") - session.beli, dataValue("Fragments") - session.fragments)
		hud.Visible = flags.hud
		task.delay(1.5, function()
			hud.Visible = flags.hud == true
		end)
	end)
	addButton(hudTab, "Reset Session", function()
		session = { started = os.clock(), level = getLevel(), beli = dataValue("Beli"), fragments = dataValue("Fragments") }
	end)
	addButton(hudTab, "My Stats", function()
		notify(string.format("Lv %d | Beli %d | Fragments %d", getLevel(), dataValue("Beli"), dataValue("Fragments")))
	end)
	addButton(hudTab, "Nearest Island", function()
		local root = getRoot()
		local origin = workspace:FindFirstChild("_WorldOrigin")
		local locations = origin and origin:FindFirstChild("Locations")
		local best, bestDistance = "unknown", math.huge
		for _, location in ipairs(locations and locations:GetChildren() or {}) do
			local distance = (location:GetPivot().Position - root.Position).Magnitude
			if distance < bestDistance then
				best, bestDistance = location.Name, distance
			end
		end
		notify("Nearest: " .. best)
	end)

	-- Waypoints are kept per game.
	local function readWaypoints()
		return isfile(WAYPOINT_FILE) and httpService:JSONDecode(readfile(WAYPOINT_FILE)) or {}
	end

	local selected = nil
	local key = tostring(game.PlaceId)

	local function names()
		local list = {}
		for name in pairs(readWaypoints()[key] or {}) do
			table.insert(list, name)
		end
		table.sort(list)
		return list
	end

	local wayTab = addTab("Waypoints")
	addButton(wayTab, "Save This Spot", function()
		local data = readWaypoints()
		data[key] = data[key] or {}
		local name = "Spot " .. os.date("%H:%M:%S")
		data[key][name] = { getRoot().CFrame:GetComponents() }
		writefile(WAYPOINT_FILE, httpService:JSONEncode(data))
		notify("Saved " .. name)
	end)
	addCycle(wayTab, "Waypoint", names, function(value)
		selected = value
	end)
	addButton(wayTab, "Go To Waypoint", function()
		local spot = (readWaypoints()[key] or {})[selected]
		if spot then
			moveTo(CFrame.new(unpack(spot)))
		end
	end)
	addButton(wayTab, "Delete Waypoint", function()
		local data = readWaypoints()
		if data[key] and selected then
			data[key][selected] = nil
			writefile(WAYPOINT_FILE, httpService:JSONEncode(data))
			notify("Deleted " .. selected)
		end
	end)

	-- Goals stop everything once reached.
	flags.targetLevel = getLevel() + 50
	flags.targetBeli = 1000000
	flags.timerMinutes = 30

	local goalTab = addTab("Goals")
	addSlider(goalTab, "Target Level", "targetLevel", 1, 3000, 25)
	addLoop(goalTab, "Stop At Level", "stopLevel", 2, function()
		if getLevel() >= flags.targetLevel then
			stopAll()
			notify("Target level reached.")
		end
	end)
	addSlider(goalTab, "Target Beli", "targetBeli", 100000, 50000000, 500000)
	addLoop(goalTab, "Stop At Beli", "stopBeli", 2, function()
		if dataValue("Beli") >= flags.targetBeli then
			stopAll()
			notify("Target Beli reached.")
		end
	end)
	addSlider(goalTab, "Timer Minutes", "timerMinutes", 5, 240, 5)
	local timerStart, lastTick = nil, 0
	addLoop(goalTab, "Stop After Timer", "stopTimer", 1, function()
		-- A gap means the toggle was off, so start over.
		if not timerStart or os.clock() - lastTick > 3 then
			timerStart = os.clock()
		end
		lastTick = os.clock()

		if os.clock() - timerStart >= flags.timerMinutes * 60 then
			timerStart = nil
			stopAll()
			notify("Timer finished.")
		end
	end)

	-- Movement extras.
	local moveTab = addTab("Moves")
	local function push(forward, up)
		local root = getRoot()
		root.AssemblyLinearVelocity = root.CFrame.LookVector * forward + Vector3.new(0, up, 0)
	end
	addButton(moveTab, "Dash", function()
		push(200, 10)
	end)
	addButton(moveTab, "Long Jump", function()
		push(120, 100)
	end)
	addButton(moveTab, "Super Jump", function()
		push(0, 220)
	end)
	addButton(moveTab, "Up 100 Studs", function()
		moveTo(getRoot().CFrame + Vector3.new(0, 100, 0))
	end)
	addButton(moveTab, "Forward 100 Studs", function()
		local root = getRoot()
		moveTo(root.CFrame + root.CFrame.LookVector * 100)
	end)

	local lastSafe = nil
	addLoop(moveTab, "Anti Void", "antiVoid", 0.3, function()
		local root, humanoid = getRoot(), getHumanoid()
		if humanoid.FloorMaterial ~= Enum.Material.Air then
			lastSafe = root.CFrame
		elseif lastSafe and root.Position.Y < workspace.FallenPartsDestroyHeight + 150 then
			root.AssemblyLinearVelocity = Vector3.zero
			root.CFrame = lastSafe
		end
	end)

	-- Camera: free cam moves a focus part, so touch rotation keeps working.
	local cameraTab = addTab("Camera")
	addToggle(cameraTab, "Free Cam", "freecam", function(enabled)
		local root, humanoid = getRoot(), getHumanoid()
		if not (enabled and root) then
			return
		end

		local focus = part({ Anchored = true, Transparency = 1, Size = Vector3.one, CFrame = root.CFrame }, fxFolder)
		currentCamera.CameraSubject = focus
		root.Anchored = true

		while Zanzer.alive and flags.freecam and root.Parent do
			local delta = runService.RenderStepped:Wait()
			local direction = humanoid.MoveDirection
			local look = currentCamera.CFrame.LookVector
			local vertical = look.Y * direction:Dot(Vector3.new(look.X, 0, look.Z))
			focus.CFrame = focus.CFrame + (direction + Vector3.new(0, vertical, 0)) * 80 * delta
		end

		root.Anchored = false
		currentCamera.CameraSubject = getHumanoid()
		focus:Destroy()
	end)
	addToggle(cameraTab, "Cinematic Mode", "cinematic", function(enabled)
		starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, not enabled)
		local main = localPlayer.PlayerGui:FindFirstChild("Main")
		if main then
			main.Enabled = not enabled
		end
	end)
	addButton(cameraTab, "First Person", function()
		localPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
	end)
	addButton(cameraTab, "Third Person", function()
		localPlayer.CameraMode = Enum.CameraMode.Classic
	end)

	-- Themes recolor every accent gradient.
	local themes = {
		{ "Aurora", Color3.fromRGB(60, 255, 200), Color3.fromRGB(146, 96, 255), Color3.fromRGB(255, 72, 170) },
		{ "Sunset", Color3.fromRGB(255, 200, 60), Color3.fromRGB(255, 110, 60), Color3.fromRGB(255, 50, 120) },
		{ "Ocean", Color3.fromRGB(80, 255, 255), Color3.fromRGB(50, 140, 255), Color3.fromRGB(60, 60, 220) },
		{ "Forest", Color3.fromRGB(200, 255, 90), Color3.fromRGB(60, 210, 110), Color3.fromRGB(20, 140, 120) },
		{ "Blood", Color3.fromRGB(255, 120, 120), Color3.fromRGB(220, 30, 50), Color3.fromRGB(100, 0, 20) },
		{ "Gold", Color3.fromRGB(255, 245, 180), Color3.fromRGB(255, 190, 40), Color3.fromRGB(180, 110, 10) },
		{ "Mono", Color3.fromRGB(255, 255, 255), Color3.fromRGB(160, 160, 175), Color3.fromRGB(80, 80, 95) },
	}

	local accents = {}
	for _, object in ipairs(screenGui:GetDescendants()) do
		if object:IsA("UIGradient") and object.Color.Keypoints[1].Value ~= WHITE then
			table.insert(accents, object)
		end
	end

	local themeTab = addTab("Themes")
	for _, theme in ipairs(themes) do
		addButton(themeTab, theme[1] .. " Theme", function()
			local colors = ColorSequence.new({ ColorSequenceKeypoint.new(0, theme[2]), ColorSequenceKeypoint.new(0.5, theme[3]), ColorSequenceKeypoint.new(1, theme[4]) })
			for _, gradient in ipairs(accents) do
				gradient.Color = colors
			end
		end)
	end
end

-- Gallery, stock, fun, weather and player info.
do
	local function savedNames()
		local list = {}
		for name in pairs(templates) do
			table.insert(list, name)
		end
		table.sort(list)
		return list
	end

	local picked = nil
	local galleryTab = addTab("Gallery")
	addCycle(galleryTab, "Real Fruit", savedNames, function(value)
		picked = value
	end)

	local function withPicked(callback)
		return function()
			if not (picked and templates[picked]) then
				return notify("Pick a saved fruit first.")
			end
			callback(picked)
		end
	end

	addButton(galleryTab, "Hold Picked", withPicked(function(name)
		giveFruit(name, 1)
	end))
	addButton(galleryTab, "Drop Picked", withPicked(function(name)
		dropFruit(name, 1)
	end))
	addButton(galleryTab, "Pet Picked", withPicked(function(name)
		local handle = makeFruit(name, 1)
		handle.Anchored = true
		handle.CFrame = getRoot().CFrame
		handle.Parent = fxFolder
		playAnimations(handle)
		table.insert(orbiters, remember(handle))
	end))
	addButton(galleryTab, "Showcase All Saved", function()
		local names = savedNames()
		for index, name in ipairs(names) do
			local angle = index / #names * math.pi * 2
			dropFruit(name, index, Vector3.new(math.cos(angle) * 18, 0, math.sin(angle) * 18))
			task.wait(0.1)
		end
	end)
	addButton(galleryTab, "Which Are Missing?", function()
		local missing = {}
		for _, name in ipairs(FRUITS) do
			if not templates[name] then
				table.insert(missing, name)
			end
		end
		notify(#missing .. " not captured: " .. table.concat(missing, ", "))
	end)
	addLoop(galleryTab, "Auto Capture Models", "autoCapture", 20, function()
		scanFruitModels()
		saveFruitModels()
	end)

	-- Dealer stock.
	local function onSale()
		local result = commF("GetFruits")
		local list = {}
		for _, fruit in pairs(type(result) == "table" and result or {}) do
			if fruit.OnSale then
				table.insert(list, fruit)
			end
		end
		return list
	end

	local stockTab = addTab("Stock")
	addButton(stockTab, "Show Fruit Stock", function()
		local lines = {}
		for _, fruit in ipairs(onSale()) do
			table.insert(lines, string.format("%s (%s)", fruit.Name, tostring(fruit.Price)))
		end
		notify(#lines > 0 and table.concat(lines, ", ") or "No stock data.")
	end)

	local seenStock = ""
	addLoop(stockTab, "Stock Change Alert", "stockAlert", 60, function()
		local names = {}
		for _, fruit in ipairs(onSale()) do
			table.insert(names, fruit.Name)
		end
		table.sort(names)
		local joined = table.concat(names, ", ")
		if joined ~= seenStock then
			seenStock = joined
			notify("Stock: " .. joined)
		end
	end)

	local function burst(position, color)
		local anchor = part({ Anchored = true, Transparency = 1, Size = Vector3.one, CFrame = CFrame.new(position) }, fxFolder)
		local emitter = create("ParticleEmitter", { Color = ColorSequence.new(color), LightEmission = 1, Rate = 0, Lifetime = NumberRange.new(1, 2), Speed = NumberRange.new(20, 40), SpreadAngle = Vector2.new(180, 180) }, anchor)
		emitter:Emit(120)
		task.delay(2.5, anchor.Destroy, anchor)
	end

	local funTab = addTab("Fun")
	addButton(funTab, "Fireworks", function()
		for _ = 1, 10 do
			burst(getRoot().Position + Vector3.new(math.random(-30, 30), math.random(20, 45), math.random(-30, 30)), Color3.fromHSV(math.random(), 0.8, 1))
			task.wait(0.25)
		end
	end)
	addLoop(funTab, "Rainbow Body", "rainbow", 0.1, function()
		local color = Color3.fromHSV(os.clock() % 5 / 5, 0.8, 1)
		for _, limb in ipairs(getCharacter():GetChildren()) do
			if limb:IsA("BasePart") then
				limb.Color = color
			end
		end
	end)
	addLoop(funTab, "Disco Lights", "disco", 0.3, function()
		lighting.Ambient = Color3.fromHSV(math.random(), 0.7, 1)
	end)
	addLoop(funTab, "Step Sparks", "sparks", 0.25, function()
		if getHumanoid().MoveDirection.Magnitude > 0 then
			burst(getRoot().Position - Vector3.new(0, 3, 0), Color3.fromHSV(math.random(), 0.7, 1))
		end
	end)
	addToggle(funTab, "Spin", "spin", function(enabled)
		while enabled and Zanzer.alive and flags.spin do
			local root = getRoot()
			if root then
				root.CFrame = root.CFrame * CFrame.Angles(0, 0.3, 0)
			end
			task.wait()
		end
	end)
	for _, emote in ipairs({ "wave", "point", "dance", "dance2", "dance3", "laugh", "cheer" }) do
		addButton(funTab, "Emote " .. emote, function()
			getHumanoid():PlayEmote(emote)
		end)
	end

	-- Weather that follows the camera.
	local weather = nil
	local function setWeather(color, speed, size, rate)
		if weather then
			weather:Destroy()
			weather = nil
		end
		if not color then
			return
		end

		weather = remember(part({ Anchored = true, Transparency = 1, Size = Vector3.new(80, 1, 80) }, fxFolder))
		create("ParticleEmitter", { Color = ColorSequence.new(color), EmissionDirection = Enum.NormalId.Bottom, Speed = NumberRange.new(speed), Lifetime = NumberRange.new(3), Rate = rate, Size = NumberSequence.new(size), LightEmission = 0.5 }, weather)
	end

	track(runService.Heartbeat:Connect(function()
		if weather and weather.Parent then
			weather.CFrame = CFrame.new(currentCamera.CFrame.Position + Vector3.new(0, 30, 0))
		end
	end))

	Zanzer.setWeather = setWeather

	local weatherTab = addTab("Weather")
	for _, data in ipairs({
		{ "Rain", Color3.fromRGB(150, 180, 255), 60, 0.15, 300 }, { "Snow", WHITE, 10, 0.3, 120 },
		{ "Sakura", Color3.fromRGB(255, 160, 200), 8, 0.4, 80 }, { "Embers", Color3.fromRGB(255, 120, 30), 6, 0.25, 90 },
		{ "Leaves", Color3.fromRGB(120, 200, 60), 9, 0.4, 60 }, { "Gold Dust", Color3.fromRGB(255, 210, 60), 5, 0.2, 150 },
	}) do
		addButton(weatherTab, data[1], function()
			setWeather(data[2], data[3], data[4], data[5])
		end)
	end
	addButton(weatherTab, "Clear Weather", function()
		setWeather(nil)
	end)
	for _, data in ipairs({ { "Dawn", 6 }, { "Noon", 12 }, { "Sunset", 18 }, { "Midnight", 0 } }) do
		addButton(weatherTab, data[1], function()
			lighting.ClockTime = data[2]
		end)
	end

	local target = nil
	local playerTab = addTab("Players")
	addCycle(playerTab, "Player", function()
		local list = {}
		for _, player in ipairs(playersService:GetPlayers()) do
			table.insert(list, player.Name)
		end
		return list
	end, function(value)
		target = value
	end)
	addButton(playerTab, "Player Info", function()
		local player = target and playersService:FindFirstChild(target)
		if not player then
			return notify("Pick a player first.")
		end
		local data = player:FindFirstChild("Data")
		local level = data and data:FindFirstChild("Level")
		notify(string.format("%s | Lv %s | %s | account %d days", player.Name, level and level.Value or "?", player.Team and player.Team.Name or "no team", player.AccountAge))
	end)
	addButton(playerTab, "Distance To Player", function()
		local player = target and playersService:FindFirstChild(target)
		if player and player.Character then
			notify(string.format("%d studs", (player.Character:GetPivot().Position - getRoot().Position).Magnitude))
		end
	end)
end

-- One-tap mob and boss farming, fruit watch and stat builds.
do
	local function split(text)
		return string.split(text, ",")
	end

	local SEAS = {
		{ "Sea 1", split("Bandit,Monkey,Gorilla,Pirate,Brute,Desert Bandit,Desert Officer,Snow Bandit,Snowman,Chief Petty Officer,Sky Bandit,Dark Master,Prisoner,Dangerous Prisoner,Toga Warrior,Gladiator,Military Soldier,Military Spy,Fishman Warrior,Fishman Commando,God's Guard,Shanda,Royal Squad,Royal Soldier,Galley Pirate,Galley Captain") },
		{ "Sea 2", split("Raider,Mercenary,Swan Pirate,Factory Staff,Marine Lieutenant,Marine Captain,Zombie,Vampire,Snow Trooper,Winter Warrior,Lab Subordinate,Horned Warrior,Magma Ninja,Lava Pirate,Ship Deckhand,Ship Engineer,Ship Steward,Ship Officer,Arctic Warrior,Snow Lurker,Sea Soldier,Water Fighter") },
		{ "Sea 3", split("Pirate Millionaire,Pistol Billionaire,Dragon Crew Warrior,Dragon Crew Archer,Female Islander,Giant Islander,Marine Commodore,Marine Rear Admiral,Fishman Raider,Fishman Captain,Forest Pirate,Mythological Pirate,Jungle Pirate,Musketeer Pirate,Reborn Skeleton,Living Zombie,Demonic Soul,Posessed Mummy,Peanut Scout,Peanut President,Ice Cream Chef,Ice Cream Commander,Cookie Crafter,Cake Guard,Baking Staff,Head Baker,Cocoa Warrior,Chocolate Bar Battler,Sweet Thief,Candy Rebel,Candy Pirate,Snow Demon,Isle Outlaw,Island Boy,Sun-kissed Warrior,Isle Champion") },
	}
	local BOSSES = split("Gorilla King,Bobby,Yeti,Mob Leader,Vice Admiral,Warden,Chief Warden,Swan,Magma Admiral,Fishman Lord,Wysper,Thunder God,Cyborg,Saber Expert,Diamond,Jeremy,Fajita,Don Swan,Smoke Admiral,Awakened Ice Admiral,Tide Keeper,Darkbeard,Order,Cursed Captain,Stone,Island Empress,Kilo Admiral,Captain Elephant,Beautiful Pirate,Cake Queen,Longma,Soul Reaper,Cake Prince,Dough King,rip_indra True Form,Diablo,Deandre,Urban")

	---Point the selected-mob farm at one enemy.
	local function hunt(name)
		selectedMob = name
		Zanzer.toggles.farmSelected(true)
		notify("Farming " .. name)
	end

	for _, sea in ipairs(SEAS) do
		local tab = addTab(sea[1])
		for _, name in ipairs(sea[2]) do
			addButton(tab, "Farm " .. name, function()
				hunt(name)
			end)
			addButton(tab, "Go To " .. name, function()
				local spawnCFrame = findSpawn(name)
				if not spawnCFrame then
					return notify(name .. " spawn is not in this sea.")
				end
				moveTo(spawnCFrame * CFrame.new(0, flags.farmHeight, 0))
			end)
		end
	end

	local bossTab = addTab("Bosses")
	for _, name in ipairs(BOSSES) do
		addButton(bossTab, "Hunt " .. name, function()
			hunt(name)
		end)
	end

	local watchTab = addTab("Fruit Watch")
	for _, name in ipairs(FRUITS) do
		addToggle(watchTab, "Watch " .. name, "watch" .. name)
	end

	local alerted = {}
	task.spawn(function()
		while Zanzer.alive do
			for _, child in ipairs(workspace:GetChildren()) do
				local name = child.Name:gsub(" Fruit$", "")
				if flags["watch" .. name] and child:FindFirstChild("Handle") and not alerted[child] then
					alerted[child] = true
					notify(name .. " is on the ground!")
				end
			end
			task.wait(5)
		end
	end)

	local buildTab = addTab("Builds")
	local activeBuild = nil
	for _, build in ipairs({
		{ "Sword Build", { "Melee", "Defense", "Sword" } }, { "Fruit Build", { "Melee", "Defense", "Demon Fruit" } },
		{ "Gun Build", { "Melee", "Defense", "Gun" } }, { "Melee Build", { "Melee", "Defense" } },
		{ "Tank Build", { "Defense" } }, { "Hybrid Build", { "Melee", "Defense", "Sword", "Demon Fruit" } },
	}) do
		addButton(buildTab, "Use " .. build[1], function()
			activeBuild = build
			notify(build[1] .. " selected.")
		end)
	end
	addLoop(buildTab, "Auto Apply Build", "autoBuild", 2, function()
		if not activeBuild then
			return
		end
		for _, stat in ipairs(activeBuild[2]) do
			commF("AddPoint", stat, flags.statPoints)
		end
	end)
end

-- Online fruit model finder and home screen.
do
	local fruitName, keyword = nil, ""

	---Turn a downloaded asset into a fruit template with no scripts.
	local function useModel(id, name)
		local success, objects = pcall(game.GetObjects, game, "rbxassetid://" .. id)
		if not (success and objects[1]) then
			return notify("That model could not be loaded.")
		end

		local model = Instance.new("Model")
		objects[1].Parent = model
		for _, object in ipairs(model:GetDescendants()) do
			if object:IsA("LuaSourceContainer") then
				object:Destroy()
			end
		end

		local base = model:FindFirstChild("Handle", true) or model:FindFirstChildWhichIsA("BasePart", true)
		if not (base and base:IsA("BasePart")) then
			return notify("That model has no parts.")
		end

		base.Name = "Handle"
		templates[name] = model
		pcall(saveFruitModels)
		giveFruit(name, table.find(FRUITS, name) or 1)
	end

	local function getJson(url)
		local response = request({ Url = url, Method = "GET" })
		if not response.Success then
			notify("Model search failed: " .. response.StatusCode)
			return nil
		end
		return httpService:JSONDecode(response.Body)
	end

	local finderTab = addTab("Find Fruits")
	addCycle(finderTab, "1. Fruit", function()
		return FRUITS
	end, function(value)
		fruitName = value
		keyword = "blox fruits " .. value .. " fruit"
	end)

	local results = {}
	addButton(finderTab, "2. Search Models", function()
		if not fruitName then
			return notify("Choose a fruit first.")
		end

		local search = getJson("https://apis.roblox.com/toolbox-service/v1/marketplace/10?limit=20&keyword=" .. httpService:UrlEncode(keyword))
		if not search then
			return
		end

		local ids = {}
		for _, item in ipairs(search.data or {}) do
			table.insert(ids, tostring(item.id))
		end
		if #ids == 0 then
			return notify("No models found.")
		end

		local details = getJson("https://apis.roblox.com/toolbox-service/v1/items/details?assetIds=" .. table.concat(ids, "%2C"))
		if not details then
			return
		end

		for _, button in ipairs(results) do
			button:Destroy()
			Zanzer.count = Zanzer.count - 1
		end
		table.clear(results)

		local chosen = fruitName
		for _, item in ipairs(details.data or {}) do
			table.insert(results, addButton(finderTab, "3. " .. item.asset.name, function()
				useModel(item.asset.id, chosen)
			end))
		end
		notify("Pick a model. Try another if it looks wrong.")
	end)

	-- Home: global search and pinned shortcuts.
	local PIN_FILE = "zanzer_pins.json"
	local pins = isfile(PIN_FILE) and httpService:JSONDecode(readfile(PIN_FILE)) or {}
	local homeTab = addTab("Home")

	for _, entry in ipairs(pages) do
		if entry.page == homeTab then
			entry.button.LayoutOrder = -1
		end
	end

	local function catalogue()
		local lookup, list = {}, {}
		for _, entry in ipairs(pages) do
			if entry.page ~= homeTab then
				for _, child in ipairs(entry.page:GetChildren()) do
					if child:IsA("TextButton") then
						local label = entry.button.Text .. " > " .. child.Text:gsub("^%s+", "")
						lookup[label] = { entry = entry, button = child }
						table.insert(list, label)
					end
				end
			end
		end
		table.sort(list)
		return list, lookup
	end

	local function addPin(label)
		addButton(homeTab, "★ " .. label, function()
			local _, lookup = catalogue()
			if lookup[label] then
				firesignal(lookup[label].button.Activated)
				notify("Used " .. label)
			end
		end)
	end

	addCycle(homeTab, "Find Feature", function()
		return (catalogue())
	end, function(label)
		local _, lookup = catalogue()
		local found = lookup[label]
		selectCategory(found.entry.category)
		selectTab(found.entry)
		searchBox.Text = found.button.Text:gsub("^%s+", "")
	end)
	addCycle(homeTab, "Pin Feature", function()
		return (catalogue())
	end, function(label)
		if not table.find(pins, label) then
			table.insert(pins, label)
			writefile(PIN_FILE, httpService:JSONEncode(pins))
			addPin(label)
		end
	end)
	addButton(homeTab, "Clear Pins (next launch)", function()
		table.clear(pins)
		writefile(PIN_FILE, httpService:JSONEncode(pins))
	end)

	for _, label in ipairs(pins) do
		addPin(label)
	end
end

-- Library: hundreds of actions drawn one page at a time to avoid lag.
do
	local library = {}
	local FAVORITE_FILE = "zanzer_favorites.json"
	local favorites = isfile(FAVORITE_FILE) and httpService:JSONDecode(readfile(FAVORITE_FILE)) or {}
	local PAGE_SIZE = 8

	local function register(category, name, run)
		table.insert(library, { category = category, name = name, run = run })
	end

	-- Value presets.
	local function presets(label, minimum, maximum, step, apply)
		for value = minimum, maximum, step do
			register("Presets", label .. " " .. value, function()
				apply(value)
			end)
		end
	end

	local function slider(key)
		return function(value)
			Zanzer.sliders[key](value)
		end
	end

	presets("WalkSpeed", 20, 250, 10, function(value)
		Zanzer.sliders.walkSpeed(value)
		Zanzer.toggles.speedOn(true)
	end)
	presets("JumpPower", 50, 300, 10, function(value)
		Zanzer.sliders.jumpPower(value)
		Zanzer.toggles.jumpOn(true)
	end)
	presets("Fly Speed", 20, 300, 20, slider("flySpeed"))
	presets("Tween Speed", 100, 350, 25, slider("tweenSpeed"))
	presets("Farm Height", 5, 60, 5, slider("farmHeight"))
	presets("Bring Radius", 50, 400, 50, slider("bringRadius"))
	presets("ESP Range", 1000, 20000, 1000, slider("espRange"))
	presets("Field Of View", 40, 120, 5, slider("fov"))
	presets("Max Zoom", 100, 2000, 100, slider("maxZoom"))
	presets("Time Of Day", 0, 23, 1, slider("clockTime"))
	presets("Gravity", 20, 200, 10, function(value)
		workspace.Gravity = value
	end)
	presets("Menu Size %", 50, 130, 10, function(value)
		fit = value / 100
		window:FindFirstChildOfClass("UIScale").Scale = fit
	end)
	presets("Menu See-Through %", 0, 60, 10, function(value)
		window.BackgroundTransparency = value / 100
	end)

	-- Color looks.
	local correction = nil
	local function getCorrection()
		if not (correction and correction.Parent) then
			correction = remember(create("ColorCorrectionEffect", {}, lighting))
		end
		return correction
	end

	local crosshair = create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(8, 8), BorderSizePixel = 0, Visible = false }, screenGui)
	corner(crosshair, 4)

	local colors = {
		{ "Red", 255, 60, 60 }, { "Orange", 255, 140, 30 }, { "Amber", 255, 190, 30 }, { "Yellow", 255, 235, 60 }, { "Lime", 160, 255, 60 },
		{ "Green", 50, 200, 90 }, { "Mint", 120, 255, 200 }, { "Teal", 20, 170, 160 }, { "Cyan", 0, 220, 255 }, { "Sky", 130, 195, 255 },
		{ "Blue", 50, 100, 255 }, { "Indigo", 80, 60, 200 }, { "Purple", 145, 65, 255 }, { "Violet", 205, 120, 255 }, { "Magenta", 255, 45, 220 },
		{ "Pink", 255, 135, 190 }, { "Rose", 255, 80, 120 }, { "Gold", 255, 195, 50 }, { "White", 255, 255, 255 }, { "Silver", 170, 175, 190 },
	}

	for _, entry in ipairs(colors) do
		local name, color = entry[1], Color3.fromRGB(entry[2], entry[3], entry[4])

		register("Looks", name .. " Screen Tint", function()
			getCorrection().TintColor = color:Lerp(WHITE, 0.5)
		end)
		register("Looks", name .. " Ambient Light", function()
			lighting.Ambient = color
		end)
		register("Looks", name .. " Outdoor Light", function()
			lighting.OutdoorAmbient = color
		end)
		register("Looks", name .. " Fog", function()
			lighting.FogColor = color
			lighting.FogStart, lighting.FogEnd = 100, 1500
		end)
		register("Looks", name .. " Crosshair", function()
			crosshair.BackgroundColor3 = color
			crosshair.Visible = true
		end)
		register("Looks", name .. " Menu Color", function()
			window.BackgroundColor3 = color:Lerp(Color3.new(), 0.85)
		end)
		register("Looks", name .. " Spark Burst", function()
			local emitter = create("ParticleEmitter", { Color = ColorSequence.new(color), LightEmission = 1, Rate = 0, Speed = NumberRange.new(10, 25), SpreadAngle = Vector2.new(180, 180) }, getRoot())
			emitter:Emit(100)
			task.delay(2, emitter.Destroy, emitter)
		end)
		register("Looks", name .. " Light Beam", function()
			local beam = remember(part({ Anchored = true, Size = Vector3.new(2, 200, 2), Color = color, Material = Enum.Material.Neon, Transparency = 0.4, CFrame = getRoot().CFrame * CFrame.new(0, 95, -8) }, fxFolder))
			task.delay(5, beam.Destroy, beam)
		end)
		register("Looks", name .. " Ground Ring", function()
			local ring = remember(part({ Anchored = true, Shape = Enum.PartType.Cylinder, Size = Vector3.new(0.2, 12, 12), Color = color, Material = Enum.Material.Neon, Transparency = 0.5, CFrame = getRoot().CFrame * CFrame.new(0, -2.9, 0) * CFrame.Angles(0, 0, math.pi / 2) }, fxFolder))
			task.delay(8, ring.Destroy, ring)
		end)
		register("Looks", name .. " Water", function()
			workspace.Terrain.WaterColor = color
		end)
	end

	register("Looks", "Hide Crosshair", function()
		crosshair.Visible = false
	end)
	register("Looks", "Reset Screen Tint", function()
		getCorrection().TintColor = WHITE
	end)

	-- Per-enemy highlighting.
	local marked = {}
	local function addEnemyMarks()
		local names = {}
		local origin = workspace:FindFirstChild("_WorldOrigin")
		local spawns = origin and origin:FindFirstChild("EnemySpawns")
		for _, spawnPart in ipairs(spawns and spawns:GetChildren() or {}) do
			names[cleanName(spawnPart.Name)] = true
		end
		for _, name in ipairs(enemyNames(false)) do
			names[name] = true
		end
		for _, name in ipairs(enemyNames(true)) do
			names[cleanName(name)] = true
		end
		for _, name in ipairs(string.split("Bandit,Monkey,Gorilla,Pirate,Brute,Desert Bandit,Desert Officer,Snow Bandit,Snowman,Chief Petty Officer,Sky Bandit,Dark Master,Prisoner,Toga Warrior,Gladiator,Military Soldier,Military Spy,Fishman Warrior,God's Guard,Shanda,Royal Squad,Galley Pirate,Raider,Mercenary,Swan Pirate,Factory Staff,Zombie,Vampire,Snow Trooper,Winter Warrior,Lab Subordinate,Magma Ninja,Lava Pirate,Ship Deckhand,Arctic Warrior,Sea Soldier,Water Fighter,Pirate Millionaire,Female Islander,Marine Commodore,Forest Pirate,Reborn Skeleton,Living Zombie,Demonic Soul,Cookie Crafter,Cocoa Warrior,Candy Rebel,Isle Champion", ",")) do
			names[name] = true
		end

		for name in pairs(names) do
			register("Enemies", "Highlight " .. name, function()
				marked[name] = not marked[name] or nil
				notify(name .. (marked[name] and " highlighted." or " highlight off."))
			end)
			register("Enemies", "Travel To " .. name, function()
				local spawnCFrame = findSpawn(name)
				if not spawnCFrame then
					return notify(name .. " spawn is not in this sea.")
				end
				moveTo(spawnCFrame * CFrame.new(0, flags.farmHeight, 0))
			end)
		end
	end
	addEnemyMarks()

	local highlights = {}
	task.spawn(function()
		while Zanzer.alive do
			local enemies = workspace:FindFirstChild("Enemies")
			for model, highlight in pairs(highlights) do
				if not (model.Parent and marked[cleanName(model.Name)]) then
					highlight:Destroy()
					highlights[model] = nil
				end
			end
			for _, model in ipairs(enemies and enemies:GetChildren() or {}) do
				if marked[cleanName(model.Name)] and not highlights[model] then
					highlights[model] = remember(create("Highlight", { FillColor = CYAN, FillTransparency = 0.6 }, model))
				end
			end
			task.wait(1)
		end
	end)

	-- Character styles: every material in eight colors, with a way back.
	local originals = {}

	local function paintBody(material, color)
		for _, limb in ipairs(getCharacter():GetChildren()) do
			if limb:IsA("BasePart") then
				originals[limb] = originals[limb] or { limb.Material, limb.Color }
				limb.Material, limb.Color = material, color
			end
		end
	end

	register("Styles", "Reset Body Style", function()
		for limb, look in pairs(originals) do
			limb.Material, limb.Color = look[1], look[2]
		end
		table.clear(originals)
	end)

	local bodyColors = {
		{ "Red", Color3.fromRGB(255, 60, 60) }, { "Orange", Color3.fromRGB(255, 140, 30) }, { "Green", Color3.fromRGB(50, 200, 90) }, { "Cyan", Color3.fromRGB(0, 220, 255) },
		{ "Blue", Color3.fromRGB(50, 100, 255) }, { "Purple", Color3.fromRGB(145, 65, 255) }, { "Gold", Color3.fromRGB(255, 195, 50) }, { "Black", Color3.fromRGB(20, 20, 24) },
	}

	for _, material in ipairs(Enum.Material:GetEnumItems()) do
		if material ~= Enum.Material.Air and material ~= Enum.Material.Water then
			for _, entry in ipairs(bodyColors) do
				register("Styles", entry[1] .. " " .. material.Name .. " Body", function()
					paintBody(material, entry[2])
				end)
			end
		end
	end

	-- Twenty extra shades for lighting and effects.
	local shades = {
		{ "Coral", 255, 127, 80 }, { "Salmon", 250, 128, 114 }, { "Peach", 255, 204, 170 }, { "Maroon", 128, 0, 30 }, { "Olive", 128, 128, 40 },
		{ "Emerald", 0, 160, 100 }, { "Jade", 0, 168, 107 }, { "Aqua", 127, 255, 212 }, { "Azure", 0, 127, 255 }, { "Cobalt", 0, 71, 171 },
		{ "Navy", 20, 30, 100 }, { "Lavender", 190, 160, 255 }, { "Plum", 142, 69, 133 }, { "Orchid", 218, 112, 214 }, { "Ruby", 224, 17, 95 },
		{ "Sapphire", 15, 82, 186 }, { "Bronze", 205, 127, 50 }, { "Copper", 184, 115, 51 }, { "Ivory", 255, 255, 230 }, { "Charcoal", 54, 60, 70 },
	}

	for _, entry in ipairs(shades) do
		local name, color = entry[1], Color3.fromRGB(entry[2], entry[3], entry[4])

		register("Looks", name .. " Screen Tint", function()
			getCorrection().TintColor = color:Lerp(WHITE, 0.5)
		end)
		register("Looks", name .. " Ambient Light", function()
			lighting.Ambient = color
		end)
		register("Looks", name .. " Outdoor Light", function()
			lighting.OutdoorAmbient = color
		end)
		register("Looks", name .. " Fog", function()
			lighting.FogColor = color
			lighting.FogStart, lighting.FogEnd = 100, 1500
		end)
		register("Looks", name .. " Crosshair", function()
			crosshair.BackgroundColor3 = color
			crosshair.Visible = true
		end)
		register("Looks", name .. " Menu Color", function()
			window.BackgroundColor3 = color:Lerp(Color3.new(), 0.85)
		end)
		register("Looks", name .. " Water", function()
			workspace.Terrain.WaterColor = color
		end)
		register("Looks", name .. " Body Glow", function()
			remember(create("PointLight", { Color = color, Range = 20, Brightness = 3 }, getRoot()))
		end)
		register("Looks", name .. " Body Outline", function()
			remember(create("Highlight", { FillColor = color, OutlineColor = color, FillTransparency = 0.75 }, getCharacter()))
		end)
		register("Looks", name .. " Body Aura", function()
			remember(create("ParticleEmitter", { Color = ColorSequence.new(color), LightEmission = 0.7, Rate = 30, Speed = NumberRange.new(1, 3) }, getRoot()))
		end)
	end

	-- Fast attack hits every nearby NPC at once.
	flags.fastDelay = 0.15
	flags.fastRange = 60

	local helperTab = addTab("Helper")
	addLoop(helperTab, "Fast Attack", "fastAttack", 0, function()
		local root = getRoot()
		local enemies = workspace:FindFirstChild("Enemies")
		local modules = replicatedStorage:FindFirstChild("Modules")
		local net = modules and modules:FindFirstChild("Net")
		local registerAttack = net and net:FindFirstChild("RE/RegisterAttack")
		local registerHit = net and net:FindFirstChild("RE/RegisterHit")

		if root and enemies and registerAttack and registerHit and equipWeapon() then
			local hits, first = {}, nil
			for _, model in ipairs(enemies:GetChildren()) do
				local head = model:FindFirstChild("Head")
				if head and isAlive(model) and (head.Position - root.Position).Magnitude <= flags.fastRange then
					first = first or head
					table.insert(hits, { model, head })
				end
			end

			if first then
				registerAttack:FireServer(0)
				registerHit:FireServer(first, hits)
			end
		end

		task.wait(flags.fastDelay)
	end)
	addSlider(helperTab, "Fast Attack Delay", "fastDelay", 0.05, 1, 0.05)
	addSlider(helperTab, "Fast Attack Range", "fastRange", 20, 100, 10)

	local SETUP = { "autoBuso", "fastAttack", "bring", "antiAfk", "farmLevel" }
	addButton(helperTab, "Start Farm Setup", function()
		for _, key in ipairs(SETUP) do
			Zanzer.toggles[key](true)
		end
		notify("Farming with haki, fast attack and bring.")
	end)
	addButton(helperTab, "Stop Everything", function()
		for _, toggle in pairs(Zanzer.toggles) do
			toggle(false)
		end
		stopMoving()
	end)
	addButton(helperTab, "What Is Running?", function()
		local running = {}
		for key in pairs(Zanzer.toggles) do
			if flags[key] then
				table.insert(running, key)
			end
		end
		notify(#running > 0 and table.concat(running, ", ") or "Nothing is running.")
	end)

	-- Farm presets.
	for _, preset in ipairs({
		{ "Safe", 30, 200, 0.3 }, { "Balanced", 25, 300, 0.15 }, { "Fast", 20, 350, 0.1 },
	}) do
		for _, weapon in ipairs({ "Melee", "Sword", "Gun", "Blox Fruit" }) do
			register("Profiles", preset[1] .. " " .. weapon .. " Farm", function()
				flags.weapon = weapon
				Zanzer.sliders.farmHeight(preset[2])
				Zanzer.sliders.tweenSpeed(preset[3])
				Zanzer.sliders.fastDelay(preset[4])
				notify("Preset set. Now turn on a farm mode.")
			end)
		end
	end

	-- Fruit effects for every fruit.
	for index, name in ipairs(FRUITS) do
		local function ringOf(count, radius, rise)
			for i = 1, count do
				local angle = i / count * math.pi * 2
				dropFruit(name, index, Vector3.new(math.cos(angle) * radius, i * rise, math.sin(angle) * radius))
			end
		end

		register("Fruits", name .. " Ring", function()
			ringOf(8, 12, 0)
		end)
		register("Fruits", name .. " Rain", function()
			for _ = 1, 8 do
				dropFruit(name, index, Vector3.new(math.random(-20, 20), 0, math.random(-20, 20)))
				task.wait(0.15)
			end
		end)
		register("Fruits", name .. " Line", function()
			for i = 1, 6 do
				dropFruit(name, index, Vector3.new(0, 0, -6 - i * 4))
				task.wait(0.1)
			end
		end)
		register("Fruits", name .. " Spiral", function()
			ringOf(10, 9, 0.7)
		end)
		register("Fruits", name .. " Pet Squad", function()
			for _ = 1, 3 do
				local handle = makeFruit(name, index)
				handle.Anchored = true
				handle.CFrame = getRoot().CFrame
				handle.Parent = fxFolder
				playAnimations(handle)
				table.insert(orbiters, remember(handle))
			end
		end)
	end

	-- Hats and weather in the extra shades.
	for _, entry in ipairs(shades) do
		local color = Color3.fromRGB(entry[2], entry[3], entry[4])

		for _, shape in ipairs({ "Halo", "Crown", "Horns", "Cat Ears", "Top Hat", "Visor", "Wings", "Cape", "Back Sword", "Waist Ring" }) do
			register("Hats", entry[1] .. " " .. shape, function()
				local key = shape:lower():gsub(" ", "")
				Zanzer.wearShape(key, color)
			end)
		end

		for _, weather in ipairs({ { "Rain", 60, 0.15, 300 }, { "Snow", 10, 0.3, 120 }, { "Petals", 8, 0.4, 80 }, { "Embers", 6, 0.25, 90 }, { "Confetti", 12, 0.35, 150 }, { "Stardust", 4, 0.2, 180 } }) do
			register("Weather", entry[1] .. " " .. weather[1], function()
				Zanzer.setWeather(color, weather[2], weather[3], weather[4])
			end)
		end
	end

	-- Browser window.
	local CATEGORY_LIST = { "All", "Favorites", "Presets", "Looks", "Styles", "Enemies", "Profiles", "Fruits", "Hats", "Weather" }
	local panel = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = DARK, ZIndex = 65, Active = true, Visible = false }, window)
	corner(panel, 16)
	local search = create("TextBox", { Position = UDim2.fromOffset(12, 10), Size = UDim2.new(1, -184, 0, 32), BackgroundColor3 = PANEL, TextColor3 = WHITE, PlaceholderText = "Search " .. #library .. " actions", Text = "", Font = Enum.Font.GothamMedium, TextSize = 12, ClearTextOnFocus = false }, panel)
	corner(search)
	local filter = textButton({ Position = UDim2.new(1, -164, 0, 10), Size = UDim2.fromOffset(108, 32), BackgroundColor3 = ACCENT, Text = "All" }, panel)
	local exit = textButton({ Position = UDim2.new(1, -46, 0, 10), Size = UDim2.fromOffset(34, 32), BackgroundColor3 = PANEL, Text = "X" }, panel)
	local previous = textButton({ Position = UDim2.new(0, 12, 1, -38), Size = UDim2.fromOffset(70, 28), BackgroundColor3 = PANEL, Text = "< Prev" }, panel)
	local following = textButton({ Position = UDim2.new(1, -82, 1, -38), Size = UDim2.fromOffset(70, 28), BackgroundColor3 = PANEL, Text = "Next >" }, panel)
	local pageLabel = create("TextLabel", { Position = UDim2.new(0, 90, 1, -38), Size = UDim2.new(1, -180, 0, 28), BackgroundTransparency = 1, TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 12 }, panel)

	local rows, shown = {}, {}
	local current, categoryIndex = 1, 1
	local rowHeight = math.floor((height - 100) / PAGE_SIZE)

	local function render()
		local query = search.Text:lower()
		local category = CATEGORY_LIST[categoryIndex]
		local matches = {}
		for _, action in ipairs(library) do
			local inCategory = category == "All" or action.category == category or (category == "Favorites" and table.find(favorites, action.name))
			if inCategory and action.name:lower():find(query, 1, true) then
				table.insert(matches, action)
			end
		end

		local total = math.max(math.ceil(#matches / PAGE_SIZE), 1)
		current = math.clamp(current, 1, total)
		pageLabel.Text = string.format("Page %d/%d  (%d)", current, total, #matches)

		for index, row in ipairs(rows) do
			local action = matches[(current - 1) * PAGE_SIZE + index]
			shown[index] = action
			row.main.Visible, row.star.Visible = action ~= nil, action ~= nil
			if action then
				row.main.Text = action.name
				row.star.Text = table.find(favorites, action.name) and "★" or "☆"
			end
		end
	end

	for index = 1, PAGE_SIZE do
		local y = 50 + (index - 1) * rowHeight
		local main = textButton({ Position = UDim2.fromOffset(12, y), Size = UDim2.new(1, -68, 0, rowHeight - 3), BackgroundColor3 = PANEL, Text = "" }, panel)
		local star = textButton({ Position = UDim2.new(1, -50, 0, y), Size = UDim2.fromOffset(38, rowHeight - 3), BackgroundColor3 = PANEL, Text = "☆" }, panel)
		rows[index] = { main = main, star = star }

		track(main.Activated:Connect(function()
			local action = shown[index]
			if action then
				task.spawn(xpcall, action.run, warn)
				status.Text = "Used " .. action.name
			end
		end))
		track(star.Activated:Connect(function()
			local action = shown[index]
			if not action then
				return
			end
			local found = table.find(favorites, action.name)
			if found then
				table.remove(favorites, found)
			else
				table.insert(favorites, action.name)
			end
			writefile(FAVORITE_FILE, httpService:JSONEncode(favorites))
			render()
		end))
	end

	track(search:GetPropertyChangedSignal("Text"):Connect(function()
		current = 1
		render()
	end))
	track(filter.Activated:Connect(function()
		categoryIndex = categoryIndex % #CATEGORY_LIST + 1
		filter.Text = CATEGORY_LIST[categoryIndex]
		current = 1
		render()
	end))
	track(previous.Activated:Connect(function()
		current = current - 1
		render()
	end))
	track(following.Activated:Connect(function()
		current = current + 1
		render()
	end))
	track(exit.Activated:Connect(function()
		panel.Visible = false
	end))

	local openLibrary = textButton({ AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -90, 0, 16), Size = UDim2.fromOffset(84, 32), BackgroundColor3 = ACCENT, Text = "Library" }, window)
	track(openLibrary.Activated:Connect(function()
		panel.Visible = true
		render()
	end))

	Zanzer.libraryCount = #library
end

-- Notifier: tells you at the top of the screen when things you picked appear.
do
	local ALERT_FILE = "zanzer_alerts.json"
	local saved = isfile(ALERT_FILE) and httpService:JSONDecode(readfile(ALERT_FILE)) or nil
	local choices = saved and saved.choices or { alertFruit = true, alertMoon = true, alertMirage = true, alertBeast = true, alertBoss = true, alertElite = true }
	local keywords = saved and saved.keywords or {}
	local history, queue, seen = {}, {}, {}

	local banner = create("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, -70), Size = UDim2.fromOffset(330, 46), BackgroundColor3 = DARK, BorderSizePixel = 0, Visible = false }, screenGui)
	corner(banner, 14)
	stroke(banner, CYAN, 0.1)
	local message = create("TextLabel", { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -100, 1, 0), BackgroundTransparency = 1, TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 12, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left }, banner)
	local go = textButton({ Position = UDim2.new(1, -84, 0.5, -15), Size = UDim2.fromOffset(44, 30), BackgroundColor3 = ACCENT, Text = "GO" }, banner)
	local dismiss = textButton({ Position = UDim2.new(1, -36, 0.5, -15), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = PANEL, Text = "X" }, banner)
	local ping = create("Sound", { SoundId = "rbxasset://sounds/electronicpingshort.wav", Volume = 0.6 }, screenGui)

	local current = nil
	local skip = false

	track(go.Activated:Connect(function()
		if current and current.target and current.target.Parent then
			skip = true
			moveTo(current.target:GetPivot() + Vector3.new(0, 30, 0))
		end
	end))
	track(dismiss.Activated:Connect(function()
		skip = true
	end))

	local function announce(text, target)
		table.insert(queue, { text = text, target = target })
		table.insert(history, 1, os.date("%H:%M ") .. text)
		history[9] = nil
	end

	-- Show one alert at a time so none cover each other.
	task.spawn(function()
		while Zanzer.alive do
			current = table.remove(queue, 1)
			if current then
				skip = false
				message.Text = current.text
				go.Visible = current.target ~= nil
				banner.Visible = true
				if flags.alertSound then
					ping:Play()
				end
				tween(banner, 0.4, { Position = UDim2.new(0.5, 0, 0, 34) }, Enum.EasingStyle.Back)

				local started = os.clock()
				while Zanzer.alive and not skip and os.clock() - started < 6 do
					task.wait(0.1)
				end

				tween(banner, 0.25, { Position = UDim2.new(0.5, 0, 0, -70) })
				task.wait(0.3)
				banner.Visible = false
			end
			task.wait(0.2)
		end
	end)

	local function once(key, text, target)
		if not seen[key] then
			announce(text, target)
		end
	end

	---Report only things that were not there on the last check.
	local function scan()
		local found = {}
		local function report(flag, key, text, target)
			if flags[flag] and not found[key] then
				once(key, text, target)
				found[key] = true
			end
		end

		for _, child in ipairs(workspace:GetChildren()) do
			if child.Name:find("Fruit") and child:FindFirstChild("Handle") then
				report("alertFruit", child, "Fruit spawned: " .. child.Name, child)
			end
		end

		local sky = lighting:FindFirstChildOfClass("Sky")
		if sky and sky.MoonTextureId:find("9709149431") then
			report("alertMoon", "moon", "Full moon is up!")
		end

		local map = workspace:FindFirstChild("Map")
		local mirage = map and map:FindFirstChild("MysticIsland")
		if mirage then
			report("alertMirage", mirage, "Mirage Island appeared!", mirage)
		end

		local beasts = workspace:FindFirstChild("SeaBeasts")
		for _, beast in ipairs(beasts and beasts:GetChildren() or {}) do
			report("alertBeast", beast, "Sea beast spawned!", beast)
		end

		for _, folder in ipairs({ workspace:FindFirstChild("Enemies") or replicatedStorage, replicatedStorage }) do
			for _, model in ipairs(folder:GetChildren()) do
				if model:IsA("Model") and isAlive(model) then
					local name = cleanName(model.Name)
					if name == "Diablo" or name == "Deandre" or name == "Urban" then
						report("alertElite", "elite" .. name, "Elite pirate spawned: " .. name, model)
					elseif isBoss(model) then
						report("alertBoss", "boss" .. name, "Boss spawned: " .. name, model)
					end
				end
			end
		end

		for _, child in ipairs(workspace:GetChildren()) do
			for _, word in ipairs(keywords) do
				if child ~= fxFolder and child.Name:lower():find(word, 1, true) then
					report("alertCustom", child, "Found: " .. child.Name, child)
				end
			end
		end

		seen = found
	end

	task.spawn(function()
		while Zanzer.alive do
			local success, result = pcall(scan)
			if not success then
				warn(result)
			end
			task.wait(3)
		end
	end)

	track(playersService.PlayerAdded:Connect(function(player)
		if flags.alertJoin then
			announce(player.Name .. " joined the server.")
		end
	end))

	local lastStock = nil
	task.spawn(function()
		while Zanzer.alive do
			if flags.alertStock and replicatedStorage:FindFirstChild("Remotes") then
				local names = {}
				local result = commF("GetFruits")
				for _, fruit in pairs(type(result) == "table" and result or {}) do
					if fruit.OnSale then
						table.insert(names, fruit.Name)
					end
				end
				table.sort(names)
				local joined = table.concat(names, ", ")
				if joined ~= "" and joined ~= lastStock then
					lastStock = joined
					announce("Dealer stock: " .. joined)
				end
			end
			task.wait(60)
		end
	end)

	local function save()
		writefile(ALERT_FILE, httpService:JSONEncode({ choices = choices, keywords = keywords }))
	end

	local switches = {}
	local tab = addTab("Notifier")
	for _, option in ipairs({
		{ "Fruit Spawns", "alertFruit" }, { "Full Moon", "alertMoon" }, { "Mirage Island", "alertMirage" }, { "Sea Beasts", "alertBeast" },
		{ "Boss Spawns", "alertBoss" }, { "Elite Pirates", "alertElite" }, { "Dealer Stock", "alertStock" }, { "Players Joining", "alertJoin" },
		{ "My Custom Words", "alertCustom" }, { "Alert Sound", "alertSound" },
	}) do
		addToggle(tab, option[1], option[2], function(enabled)
			choices[option[2]] = enabled
			save()
		end)
		if choices[option[2]] then
			Zanzer.toggles[option[2]](true)
		end
		-- Stop Everything and unload must not wipe alert choices.
		switches[option[2]] = Zanzer.toggles[option[2]]
		Zanzer.toggles[option[2]] = nil
	end

	local wordBox = create("TextBox", { LayoutOrder = Zanzer.count, BackgroundColor3 = PANEL, TextColor3 = WHITE, PlaceholderText = "Type a name to watch", Text = "", Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false }, tab)
	corner(wordBox)
	addButton(tab, "Add Word", function()
		local word = wordBox.Text:lower()
		if #word >= 3 and not table.find(keywords, word) then
			table.insert(keywords, word)
			wordBox.Text = ""
			switches.alertCustom(true)
			save()
			notify("Watching for " .. word)
		end
	end)
	addButton(tab, "Clear Words", function()
		table.clear(keywords)
		save()
	end)
	addButton(tab, "Alert History", function()
		for _, line in ipairs(history) do
			table.insert(queue, { text = line })
		end
		if #history == 0 then
			table.insert(queue, { text = "No alerts yet." })
		end
	end)
	addButton(tab, "Test Alert", function()
		announce("This is how alerts look.")
	end)
end

-- Advanced automation: rules, macros, patrol and watchdog.
do
	local RULE_FILE = "zanzer_rules.json"
	local MACRO_FILE = "zanzer_macro.json"

	local function load(path)
		return isfile(path) and httpService:JSONDecode(readfile(path)) or {}
	end

	-- Index every feature built so far. Server moving buttons are never automated.
	local actions, names = {}, {}
	for _, entry in ipairs(pages) do
		for _, child in ipairs(entry.page:GetChildren()) do
			if child:IsA("TextButton") then
				local text = child.Text:gsub("^%s+", "")
				local label = entry.button.Text .. " > " .. text
				local blocked = text:find("Hop") or text:find("Rejoin") or text:find("Join") or text:find("Travel To Sea") or text:find("Unload")
				if not blocked and not text:find("choose") then
					actions[label] = child
					table.insert(names, label)
				end
			end
		end
	end
	table.sort(names)

	local function perform(label)
		local button = actions[label]
		if not (button and button.Parent) then
			return
		end

		local key = button:GetAttribute("ToggleKey")
		if key and Zanzer.toggles[key] then
			return Zanzer.toggles[key](true)
		end
		firesignal(button.Activated)
	end

	local function dataValue(name)
		local data = localPlayer:FindFirstChild("Data")
		local value = data and data:FindFirstChild(name)
		return value and value.Value or 0
	end

	local CONDITIONS = {
		["HP below 30%"] = function()
			local humanoid = getHumanoid()
			return humanoid and humanoid.Health / humanoid.MaxHealth < 0.3
		end,
		["HP above 80%"] = function()
			local humanoid = getHumanoid()
			return humanoid and humanoid.Health / humanoid.MaxHealth > 0.8
		end,
		["Fruit on ground"] = function()
			for _, child in ipairs(workspace:GetChildren()) do
				if child.Name:find("Fruit") and child:FindFirstChild("Handle") then
					return true
				end
			end
			return false
		end,
		["Boss spawned"] = function()
			return findEnemy(isBoss) ~= nil
		end,
		["Full moon"] = function()
			local sky = lighting:FindFirstChildOfClass("Sky")
			return sky and sky.MoonTextureId:find("9709149431") ~= nil
		end,
		["Level 700+"] = function()
			return getLevel() >= 700
		end,
		["Level 1500+"] = function()
			return getLevel() >= 1500
		end,
		["Beli 1M+"] = function()
			return dataValue("Beli") >= 1000000
		end,
		["Fragments 5000+"] = function()
			return dataValue("Fragments") >= 5000
		end,
		["Start or respawn"] = function()
			local humanoid = getHumanoid()
			return humanoid and humanoid.Health > 0
		end,
	}

	-- Rules run once each time their condition becomes true.
	local rules = load(RULE_FILE)
	local draftCondition, draftAction = nil, nil
	local wasTrue = {}
	local rulesTab = addTab("Rules")

	addCycle(rulesTab, "When", function()
		local list = {}
		for name in pairs(CONDITIONS) do
			table.insert(list, name)
		end
		table.sort(list)
		return list
	end, function(value)
		draftCondition = value
	end)
	addCycle(rulesTab, "Do", function()
		return names
	end, function(value)
		draftAction = value
	end)
	addButton(rulesTab, "Add Rule", function()
		if not (draftCondition and draftAction) then
			return notify("Choose When and Do first.")
		end
		table.insert(rules, { when = draftCondition, action = draftAction })
		writefile(RULE_FILE, httpService:JSONEncode(rules))
		notify("Rule " .. #rules .. " added.")
	end)
	addButton(rulesTab, "Show Rules", function()
		for index, rule in ipairs(rules) do
			notify(index .. ". " .. rule.when .. " -> " .. rule.action)
		end
		if #rules == 0 then
			notify("No rules yet.")
		end
	end)
	addButton(rulesTab, "Remove Last Rule", function()
		table.remove(rules)
		table.clear(wasTrue)
		writefile(RULE_FILE, httpService:JSONEncode(rules))
	end)
	addLoop(rulesTab, "Run My Rules", "runRules", 2, function()
		for index, rule in ipairs(rules) do
			local check = CONDITIONS[rule.when]
			local active = check and check() and true or false
			if active and not wasTrue[index] then
				perform(rule.action)
			end
			wasTrue[index] = active
		end
	end)

	-- Macro: record button presses with their timing, then replay.
	local macro = load(MACRO_FILE)
	local recording, lastPress = false, 0

	for label, button in pairs(actions) do
		track(button.Activated:Connect(function()
			if recording then
				table.insert(macro, { label = label, wait = math.min(os.clock() - lastPress, 10) })
				lastPress = os.clock()
			end
		end))
	end

	local function replay()
		for _, step in ipairs(macro) do
			task.wait(step.wait)
			if not Zanzer.alive then
				break
			end
			perform(step.label)
		end
	end

	local macroTab = addTab("Macros")
	addButton(macroTab, "Start Recording", function()
		table.clear(macro)
		recording, lastPress = true, os.clock()
		notify("Recording. Use any features.")
	end)
	addButton(macroTab, "Stop And Save", function()
		recording = false
		writefile(MACRO_FILE, httpService:JSONEncode(macro))
		notify("Saved " .. #macro .. " steps.")
	end)
	addButton(macroTab, "Play Once", function()
		recording = false
		replay()
	end)
	addLoop(macroTab, "Loop Macro", "loopMacro", 1, replay)

	-- Patrol walks the saved waypoints for this game in order.
	local patrolTab = addTab("Patrol")
	flags.patrolPause = 2
	addSlider(patrolTab, "Pause Seconds", "patrolPause", 0, 30, 1)
	addLoop(patrolTab, "Patrol Waypoints", "patrol", 1, function()
		local spots = load("zanzer_waypoints.json")[tostring(game.PlaceId)] or {}
		local order = {}
		for name in pairs(spots) do
			table.insert(order, name)
		end
		table.sort(order)

		if #order == 0 then
			notify("Save spots in Tools > Waypoints first.")
			return task.wait(5)
		end

		for _, name in ipairs(order) do
			if not flags.patrol then
				break
			end
			moveTo(CFrame.new(unpack(spots[name])))
			task.wait(flags.patrolPause)
		end
	end)

	-- Watchdog frees a farm that has stopped moving.
	local watchTab = addTab("Watchdog")
	local lastPosition, stillSince = nil, os.clock()
	addLoop(watchTab, "Anti Stuck", "antiStuck", 3, function()
		local root = getRoot()
		local farming = flags.farmLevel or flags.farmNearest or flags.farmSelected or flags.farmChest
		if not (root and farming) or not lastPosition or (root.Position - lastPosition).Magnitude > 8 then
			lastPosition, stillSince = root and root.Position, os.clock()
		elseif os.clock() - stillSince > 30 then
			stopMoving()
			root.CFrame = root.CFrame + Vector3.new(0, 60, 0)
			stillSince = os.clock()
			notify("Unstuck the farm.")
		end
	end)
	addButton(watchTab, "Save Session Report", function()
		local report = string.format("%s | Lv %d | Beli %d | Fragments %d\n", os.date("%c"), getLevel(), dataValue("Beli"), dataValue("Fragments"))
		appendfile("zanzer_report.txt", report)
		notify("Saved to zanzer_report.txt")
	end)
end

-- Runtime connections.
track(runService.Stepped:Connect(LPH_NO_VIRTUALIZE(function()
	local character, humanoid = getCharacter(), getHumanoid()
	if not (character and humanoid) then
		return
	end

	local farming = flags.farmLevel or flags.farmNearest or flags.farmSelected or flags.farmBoss or flags.farmAllBosses or flags.farmChest or flags.collectFruit or flags.materialFarm or flags.boneFarm or flags.cakeFarm or flags.eliteFarm or flags.autoRaid or flags.chestHop or flags.sweetChalice or flags.styleChain or flags.getItem or flags.getAll

	if flags.noclip or flags.fly or farming then
		for _, limb in ipairs(character:GetChildren()) do
			if limb:IsA("BasePart") then
				limb.CanCollide = false
			end
		end
	end

	if flags.speedOn then
		humanoid.WalkSpeed = flags.walkSpeed
	end

	if flags.jumpOn then
		humanoid.UseJumpPower = true
		humanoid.JumpPower = flags.jumpPower
	end
end)))

track(runService.Heartbeat:Connect(function(delta)
	local root, humanoid = getRoot(), getHumanoid()
	if not (flags.fly and root and humanoid) then
		return
	end

	local direction = humanoid.MoveDirection
	local look = currentCamera.CFrame.LookVector
	local forward = direction:Dot(Vector3.new(look.X, 0, look.Z))
	local vertical = direction.Magnitude > 0 and look.Y * math.sign(forward) or 0

	root.AssemblyLinearVelocity = Vector3.zero
	root.CFrame = root.CFrame + (direction + Vector3.new(0, vertical, 0)) * flags.flySpeed * delta
end))

track(userInputService.JumpRequest:Connect(function()
	local humanoid = getHumanoid()
	if flags.infiniteJump and humanoid then
		humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end))

track(userInputService.TouchTapInWorld:Connect(function(position, processed)
	if processed or not flags.clickTp or not getRoot() then
		return
	end

	local ray = currentCamera:ViewportPointToRay(position.X, position.Y)
	local result = workspace:Raycast(ray.Origin, ray.Direction * 5000)
	if result then
		moveTo(CFrame.new(result.Position + Vector3.new(0, 4, 0)))
	end
end))

track(userInputService.InputBegan:Connect(function(input, processed)
	if processed or not flags.clickTp or input.UserInputType ~= Enum.UserInputType.MouseButton1 then
		return
	end

	if userInputService:IsKeyDown(Enum.KeyCode.LeftControl) and getRoot() then
		moveTo(localPlayer:GetMouse().Hit + Vector3.new(0, 4, 0))
	end
end))

track(localPlayer.Idled:Connect(function()
	if flags.antiAfk then
		virtualUser:CaptureController()
		virtualUser:ClickButton2(Vector2.zero)
	end
end))

---Stop every feature and remove the interface.
function Zanzer.detach()
	-- Let each toggle restore what it changed.
	for _, toggle in pairs(Zanzer.toggles or {}) do
		toggle(false)
	end
	task.wait()

	Zanzer.alive = false
	stopMoving()

	for key, value in pairs(flags) do
		if value == true then
			flags[key] = false
		end
	end

	for _, connection in ipairs(Zanzer.connections) do
		connection:Disconnect()
	end

	runService:Set3dRenderingEnabled(true)
	clearSpawned()
	fxFolder:Destroy()
	screenGui:Destroy()
end

titleBar.Text = string.format("ZANZER | %d features", Zanzer.count + Zanzer.libraryCount)
selectCategory("Main")

task.spawn(function()
	while Zanzer.alive do
		local success, result = pcall(farmStep)
		if not success then
			warn(result)
		end
		task.wait(0.2)
	end
end)

notify("Loaded " .. (Zanzer.count + Zanzer.libraryCount) .. " features.")
