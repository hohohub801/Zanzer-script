-- ===== ORIGINAL BUNDLE ENGINE (hidden, runs first) =====
task.spawn(function()
	local Players = game:GetService("Players")
	local AvatarEditorService = game:GetService("AvatarEditorService")
	local TeleportService = game:GetService("TeleportService")
	local RunService = game:GetService("RunService")
	local Workspace = game:GetService("Workspace")
	local Lighting = game:GetService("Lighting")
	local UserInputService = game:GetService("UserInputService")

	local player = Players.LocalPlayer
	if not player then return end

	local playerGui = player:WaitForChild("PlayerGui", 30)
	if not playerGui then return end

	local oldOverlay = playerGui:FindFirstChild("ZanzerEngineHost25")
	if oldOverlay then oldOverlay:Destroy() end
	local oldOverlay2 = playerGui:FindFirstChild("RobEngineHost25")
	if oldOverlay2 then oldOverlay2:Destroy() end

	local overlayGui = Instance.new("ScreenGui")
	overlayGui.Name = "ZanzerEngineHost25"
	overlayGui.ResetOnSpawn = false
	overlayGui.DisplayOrder = 2000
	overlayGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	overlayGui.Parent = playerGui
	overlayGui.Enabled = false -- engine only: the old window stays hidden

	local function styleVibrantBtn(btn, c1, c2, txtSize, font)
		btn.BackgroundColor3 = Color3.fromRGB(42, 36, 78)
		btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		btn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		btn.TextStrokeTransparency = 0.25
		btn.Font = font or Enum.Font.GothamBold
		btn.TextSize = txtSize or 11
		btn.BorderSizePixel = 0
		local corner = btn:FindFirstChildOfClass("UICorner") or Instance.new("UICorner", btn)
		corner.CornerRadius = UDim.new(0, 7)
		local stroke = btn:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", btn)
		stroke.Color = Color3.fromRGB(220, 190, 255)
		stroke.Transparency = 0.45
		stroke.Thickness = 1.1
		local grad = btn:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient", btn)
		grad.Color = ColorSequence.new(c1 or Color3.fromRGB(135, 70, 255), c2 or Color3.fromRGB(255, 75, 175))
		grad.Rotation = 18
	end

	-- Always-visible floating launcher pill
	local launcherBtn = Instance.new("TextButton")
	launcherBtn.Name = "ZanzerModdedLauncher"
	launcherBtn.Text = "Zanzer Modded"
	launcherBtn.Size = UDim2.new(0, 108, 0, 28)
	launcherBtn.Position = UDim2.new(0, 10, 0, 6)
	launcherBtn.ZIndex = 20
	launcherBtn.Visible = true
	launcherBtn.Parent = overlayGui
	styleVibrantBtn(launcherBtn, Color3.fromRGB(135, 65, 255), Color3.fromRGB(255, 70, 175), 11)

	-- Quick bar: one scrollable row at the top of the screen
	local quickBar = Instance.new("ScrollingFrame")
	quickBar.Name = "ZanzerQuickBar"
	quickBar.Size = UDim2.new(1, -130, 0, 28)
	quickBar.Position = UDim2.new(0, 124, 0, 6)
	quickBar.BackgroundTransparency = 1
	quickBar.BorderSizePixel = 0
	quickBar.ScrollBarThickness = 0
	quickBar.ScrollingDirection = Enum.ScrollingDirection.X
	quickBar.CanvasSize = UDim2.new(0, 0, 0, 0)
	quickBar.AutomaticCanvasSize = Enum.AutomaticSize.X
	quickBar.ZIndex = 20
	quickBar.Parent = overlayGui
	local quickList = Instance.new("UIListLayout")
	quickList.FillDirection = Enum.FillDirection.Horizontal
	quickList.SortOrder = Enum.SortOrder.LayoutOrder
	quickList.Padding = UDim.new(0, 5)
	quickList.VerticalAlignment = Enum.VerticalAlignment.Center
	quickList.Parent = quickBar

	local emotesBtn = Instance.new("TextButton")
	emotesBtn.Name = "ZanzerModdedEmotesBtn"
	emotesBtn.Text = "Emotes"
	emotesBtn.Size = UDim2.new(0, 58, 0, 24)
	emotesBtn.ZIndex = 20
	emotesBtn.LayoutOrder = 1
	emotesBtn.Parent = quickBar
	styleVibrantBtn(emotesBtn, Color3.fromRGB(0, 185, 255), Color3.fromRGB(115, 85, 255), 10)

	local skinsBtn = Instance.new("TextButton")
	skinsBtn.Name = "ZanzerModdedSkinsBtn"
	skinsBtn.Text = "Skins"
	skinsBtn.Size = UDim2.new(0, 52, 0, 24)
	skinsBtn.ZIndex = 20
	skinsBtn.LayoutOrder = 2
	skinsBtn.Parent = quickBar
	styleVibrantBtn(skinsBtn, Color3.fromRGB(255, 85, 150), Color3.fromRGB(255, 165, 55), 10)

	local makeupQuickBtn = Instance.new("TextButton")
	makeupQuickBtn.Name = "ZanzerModdedMakeupBtn"
	makeupQuickBtn.Text = "Makeup"
	makeupQuickBtn.Size = UDim2.new(0, 62, 0, 24)
	makeupQuickBtn.ZIndex = 20
	makeupQuickBtn.LayoutOrder = 3
	makeupQuickBtn.Parent = quickBar
	styleVibrantBtn(makeupQuickBtn, Color3.fromRGB(235, 60, 165), Color3.fromRGB(155, 70, 255), 10)

	local shadersQuickBtn = Instance.new("TextButton")
	shadersQuickBtn.Name = "ZanzerModdedShadersBtn"
	shadersQuickBtn.Text = "AI Shader"
	shadersQuickBtn.Size = UDim2.new(0, 68, 0, 24)
	shadersQuickBtn.ZIndex = 20
	shadersQuickBtn.LayoutOrder = 4
	shadersQuickBtn.Parent = quickBar
	styleVibrantBtn(shadersQuickBtn, Color3.fromRGB(255, 120, 45), Color3.fromRGB(255, 50, 130), 10)

	local gearQuickBtn = Instance.new("TextButton")
	gearQuickBtn.Name = "ZanzerModdedGearBtn"
	gearQuickBtn.Text = "Hand Tools"
	gearQuickBtn.Size = UDim2.new(0, 76, 0, 24)
	gearQuickBtn.ZIndex = 20
	gearQuickBtn.LayoutOrder = 5
	gearQuickBtn.Parent = quickBar
	styleVibrantBtn(gearQuickBtn, Color3.fromRGB(45, 215, 155), Color3.fromRGB(0, 155, 235), 10)

	local moreBtn = Instance.new("TextButton")
	moreBtn.Name = "ZanzerModdedMoreBtn"
	moreBtn.Text = "Mods"
	moreBtn.Size = UDim2.new(0, 74, 0, 24)
	moreBtn.ZIndex = 20
	moreBtn.LayoutOrder = 6
	moreBtn.Parent = quickBar
	styleVibrantBtn(moreBtn, Color3.fromRGB(130, 70, 255), Color3.fromRGB(255, 65, 185), 10)

	local getOffBtn = Instance.new("TextButton")
	getOffBtn.Name = "ZanzerModdedGetOffBtn"
	getOffBtn.Text = "Get Off"
	getOffBtn.Size = UDim2.new(0, 58, 0, 24)
	getOffBtn.ZIndex = 20
	getOffBtn.LayoutOrder = 7
	getOffBtn.Parent = quickBar
	styleVibrantBtn(getOffBtn, Color3.fromRGB(255, 65, 85), Color3.fromRGB(165, 25, 55), 10)

	-- Main Panel (draggable via headerBar)
	local panelFrame = Instance.new("Frame")
	panelFrame.Name = "ZanzerModdedPanel"
	panelFrame.Size = UDim2.new(0, 384, 0, 326)
	panelFrame.Position = UDim2.new(0, 10, 0, 40)
	panelFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
	panelFrame.BorderSizePixel = 0
	panelFrame.ZIndex = 25
	panelFrame.Visible = false
	panelFrame.Parent = overlayGui
	Instance.new("UICorner", panelFrame).CornerRadius = UDim.new(0, 10)
	local panelStroke = Instance.new("UIStroke", panelFrame)
	panelStroke.Color = Color3.fromRGB(185, 110, 255)
	panelStroke.Thickness = 1.5
	panelStroke.Transparency = 0.2

	local headerBar = Instance.new("TextButton")
	headerBar.Name = "DragHeader"
	headerBar.Text = ""
	headerBar.Size = UDim2.new(1, -16, 0, 24)
	headerBar.Position = UDim2.new(0, 8, 0, 6)
	headerBar.BackgroundTransparency = 1
	headerBar.ZIndex = 26
	headerBar.Parent = panelFrame

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Size = UDim2.new(1, -92, 1, 0)
	titleLabel.Position = UDim2.new(0, 2, 0, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = "Zanzer Modded • Drag & 500+"
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	titleLabel.TextStrokeTransparency = 0.3
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 13
	titleLabel.ZIndex = 26
	titleLabel.Parent = headerBar

	local statusBadge = Instance.new("TextLabel")
	statusBadge.Size = UDim2.new(0, 44, 0, 20)
	statusBadge.Position = UDim2.new(1, -80, 0, 2)
	statusBadge.Text = "R15"
	statusBadge.ZIndex = 26
	statusBadge.Parent = headerBar
	styleVibrantBtn(statusBadge, Color3.fromRGB(0, 195, 255), Color3.fromRGB(150, 85, 255), 10)

	local closePanelBtn = Instance.new("TextButton")
	closePanelBtn.Text = "X"
	closePanelBtn.Size = UDim2.new(0, 32, 0, 22)
	closePanelBtn.Position = UDim2.new(1, -32, 0, 1)
	closePanelBtn.ZIndex = 26
	closePanelBtn.Parent = headerBar
	styleVibrantBtn(closePanelBtn, Color3.fromRGB(255, 70, 105), Color3.fromRGB(180, 35, 75), 11)

	-- Dragging logic for panelFrame
	local draggingPanel = false
	local dragStartPos = Vector2.zero
	local panelStartPos = UDim2.zero
	local userMovedPanel = false

	headerBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingPanel = true
			userMovedPanel = true
			dragStartPos = Vector2.new(input.Position.X, input.Position.Y)
			panelStartPos = Vector2.new(panelFrame.AbsolutePosition.X, panelFrame.AbsolutePosition.Y)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if draggingPanel and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStartPos
			local cam = Workspace.CurrentCamera
			local vw = cam and cam.ViewportSize.X or 800
			local vh = cam and cam.ViewportSize.Y or 600
			local nx = math.clamp(panelStartPos.X + delta.X, 6, math.max(6, vw - panelFrame.AbsoluteSize.X - 6))
			local ny = math.clamp(panelStartPos.Y + delta.Y, 6, math.max(6, vh - panelFrame.AbsoluteSize.Y - 6))
			panelFrame.Position = UDim2.new(0, nx, 0, ny)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingPanel = false
		end
	end)

	local subBar = Instance.new("Frame")
	subBar.Size = UDim2.new(1, -16, 0, 24)
	subBar.Position = UDim2.new(0, 8, 0, 32)
	subBar.BackgroundTransparency = 1
	subBar.ZIndex = 26
	subBar.Parent = panelFrame

	local function makeSubBtn(txt, xPos, w, c1, c2)
		local b = Instance.new("TextButton")
		b.Text = txt
		b.Size = UDim2.new(0, w, 1, 0)
		b.Position = UDim2.new(0, xPos, 0, 0)
		b.ZIndex = 26
		b.Parent = subBar
		styleVibrantBtn(b, c1, c2, 9)
		return b
	end

	local subEmotesBtn = makeSubBtn("Emotes", 0, 50, Color3.fromRGB(0, 175, 255), Color3.fromRGB(110, 80, 255))
	local subSkinsBtn = makeSubBtn("Skins", 53, 46, Color3.fromRGB(255, 80, 145), Color3.fromRGB(255, 165, 55))
	local subMakeupBtn = makeSubBtn("Makeup", 102, 54, Color3.fromRGB(235, 60, 165), Color3.fromRGB(155, 70, 255))
	local subSearchBtn = makeSubBtn("Catalog", 159, 54, Color3.fromRGB(55, 210, 165), Color3.fromRGB(0, 155, 245))
	local subGearBtn = makeSubBtn("Tools", 216, 46, Color3.fromRGB(45, 215, 155), Color3.fromRGB(0, 155, 235))
	local subShaderBtn = makeSubBtn("Shader", 265, 48, Color3.fromRGB(255, 115, 45), Color3.fromRGB(255, 45, 145))
	local subToolsBtn = makeSubBtn("500+", 316, 52, Color3.fromRGB(135, 70, 255), Color3.fromRGB(255, 65, 185))

	local catBar = Instance.new("Frame")
	catBar.Size = UDim2.new(1, -16, 0, 20)
	catBar.Position = UDim2.new(0, 8, 0, 59)
	catBar.BackgroundTransparency = 1
	catBar.ZIndex = 26
	catBar.Visible = false
	catBar.Parent = panelFrame

	local categories = {
		{ label = "All", assetType = nil, kw = "" },
		{ label = "Hats", assetType = Enum.AvatarAssetType.Hat, kw = "" },
		{ label = "Hair", assetType = Enum.AvatarAssetType.HairAccessory, kw = "" },
		{ label = "Makeup", assetType = Enum.AvatarAssetType.FaceAccessory, kw = "makeup" },
		{ label = "Faces", assetType = Enum.AvatarAssetType.Face, kw = "" },
		{ label = "Back", assetType = Enum.AvatarAssetType.BackAccessory, kw = "" },
		{ label = "Shirts", assetType = Enum.AvatarAssetType.Shirt, kw = "" },
		{ label = "Pants", assetType = Enum.AvatarAssetType.Pants, kw = "" },
	}
	local selectedCategoryIndex = 1
	local catButtons = {}

	local modCatBar = Instance.new("ScrollingFrame")
	modCatBar.ScrollBarThickness = 0
	modCatBar.ScrollingDirection = Enum.ScrollingDirection.X
	modCatBar.BorderSizePixel = 0
	modCatBar.Size = UDim2.new(1, -16, 0, 20)
	modCatBar.Position = UDim2.new(0, 8, 0, 59)
	modCatBar.BackgroundTransparency = 1
	modCatBar.ZIndex = 26
	modCatBar.Visible = false
	modCatBar.Parent = panelFrame

	local modCategories = { "All", "TakeOff", "Avatar", "BodyCol", "Physics", "Camera", "World", "Server", "Extras" }
	modCatBar.CanvasSize = UDim2.new(0, #modCategories * 45, 0, 0)
	local selectedModCat = "All"
	local modCatButtons = {}

	local searchBox = Instance.new("TextBox")
	searchBox.Size = UDim2.new(1, -16, 0, 26)
	searchBox.Position = UDim2.new(0, 8, 0, 60)
	searchBox.PlaceholderText = "Search items, emotes, makeup, tool ID + Enter, or shader..."
	searchBox.PlaceholderColor3 = Color3.fromRGB(185, 185, 215)
	searchBox.Text = ""
	searchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
	searchBox.BackgroundColor3 = Color3.fromRGB(32, 32, 48)
	searchBox.Font = Enum.Font.Gotham
	searchBox.TextSize = 11
	searchBox.BorderSizePixel = 0
	searchBox.ClearTextOnFocus = false
	searchBox.ZIndex = 26
	searchBox.Parent = panelFrame
	Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 7)
	local searchStroke = Instance.new("UIStroke", searchBox)
	searchStroke.Color = Color3.fromRGB(0, 215, 255)
	searchStroke.Transparency = 0.45
	searchStroke.Thickness = 1

	local toastLabel = Instance.new("TextLabel")
	toastLabel.Size = UDim2.new(1, -16, 0, 16)
	toastLabel.Position = UDim2.new(0, 8, 0, 88)
	toastLabel.BackgroundTransparency = 1
	toastLabel.Text = "Ready — Drag header, Orbit, Disco Shader & Hand Tools active"
	toastLabel.TextXAlignment = Enum.TextXAlignment.Left
	toastLabel.TextColor3 = Color3.fromRGB(120, 250, 205)
	toastLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	toastLabel.TextStrokeTransparency = 0.3
	toastLabel.Font = Enum.Font.GothamBold
	toastLabel.TextSize = 10
	toastLabel.ZIndex = 26
	toastLabel.TextTruncate = Enum.TextTruncate.AtEnd
	toastLabel.Parent = panelFrame

	local function notify(msg)
		toastLabel.Text = tostring(msg or "")
	end

	local gridScroll = Instance.new("ScrollingFrame")
	gridScroll.Size = UDim2.new(1, -16, 1, -128)
	gridScroll.Position = UDim2.new(0, 8, 0, 105)
	gridScroll.BackgroundTransparency = 1
	gridScroll.ScrollBarThickness = 4
	gridScroll.ScrollBarImageColor3 = Color3.fromRGB(185, 110, 255)
	gridScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	gridScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	gridScroll.ZIndex = 26
	gridScroll.Parent = panelFrame

	local gridLayout = Instance.new("UIGridLayout")
	gridLayout.CellSize = UDim2.new(0, 115, 0, 88)
	gridLayout.CellPadding = UDim2.new(0, 6, 0, 6)
	gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
	gridLayout.Parent = gridScroll

	local creditNote = Instance.new("TextLabel")
	creditNote.Name = "MadeByNote"
	creditNote.Size = UDim2.new(1, -16, 0, 16)
	creditNote.Position = UDim2.new(0, 8, 1, -19)
	creditNote.BackgroundTransparency = 1
	creditNote.Text = "made by IUwUlm"
	creditNote.TextXAlignment = Enum.TextXAlignment.Right
	creditNote.TextColor3 = Color3.fromRGB(205, 195, 240)
	creditNote.Font = Enum.Font.GothamBold
	creditNote.TextSize = 10
	creditNote.ZIndex = 26
	creditNote.Parent = panelFrame

	-- Fallback lists & presets
	local fallbackMakeup = {
		{ Id = 14808519948, Name = "Soft Blush Makeup", AssetType = Enum.AvatarAssetType.FaceAccessory },
		{ Id = 14808526182, Name = "Glossy Lip Makeup", AssetType = Enum.AvatarAssetType.FaceAccessory },
		{ Id = 15284083495, Name = "Winged Eyeliner", AssetType = Enum.AvatarAssetType.FaceAccessory },
		{ Id = 15284091204, Name = "Cute Freckles Makeup", AssetType = Enum.AvatarAssetType.FaceAccessory },
		{ Id = 16123984512, Name = "Rosy Cheeks Overlay", AssetType = Enum.AvatarAssetType.FaceAccessory },
		{ Id = 16123992108, Name = "Sparkle Eye Makeup", AssetType = Enum.AvatarAssetType.FaceAccessory },
	}

	local fallbackCatalog = {
		{ Id = 134082579, Name = "Headless Head", AssetType = Enum.AvatarAssetType.Head },
		{ Id = 139607718, Name = "Korblox Right Leg", AssetType = Enum.AvatarAssetType.RightLeg },
		{ Id = 1029025, Name = "Classic Baseball Cap", AssetType = Enum.AvatarAssetType.Hat },
		{ Id = 6369000876, Name = "Messy Anime Hair", AssetType = Enum.AvatarAssetType.HairAccessory },
		{ Id = 144075659, Name = "Silly Fun Face", AssetType = Enum.AvatarAssetType.Face },
		{ Id = 250395631, Name = "Ninja Scarf Back", AssetType = Enum.AvatarAssetType.BackAccessory },
	}

	local presetHandTools = {
		{ Id = 125013769, Name = "Linked Sword", Color = Color3.fromRGB(185, 210, 235), Size = Vector3.new(0.25, 0.12, 3.8) },
		{ Id = 166889341, Name = "Gravity Coil", Color = Color3.fromRGB(65, 165, 255), Size = Vector3.new(0.65, 1.1, 0.65) },
		{ Id = 99119240, Name = "Speed Coil", Color = Color3.fromRGB(60, 235, 130), Size = Vector3.new(0.65, 1.1, 0.65) },
		{ Id = 212641536, Name = "Boombox", Color = Color3.fromRGB(255, 70, 165), Size = Vector3.new(1.8, 1.1, 0.8) },
		{ Id = 16641274, Name = "Super Ball", Color = Color3.fromRGB(255, 195, 45), Size = Vector3.new(1.1, 1.1, 1.1), Shape = Enum.PartType.Ball },
		{ Id = 73089190, Name = "Paintball Gun", Color = Color3.fromRGB(95, 120, 255), Size = Vector3.new(0.35, 0.65, 1.4) },
		{ Id = 69499437, Name = "Magic Wand", Color = Color3.fromRGB(215, 110, 255), Size = Vector3.new(0.22, 0.22, 2.2) },
		{ Id = 12645646, Name = "Flashlight", Color = Color3.fromRGB(255, 235, 140), Size = Vector3.new(0.35, 0.35, 1.1) },
		{ Id = 0, Name = "Grapple Wand", Color = Color3.fromRGB(0, 225, 255), Size = Vector3.new(0.24, 0.24, 2.5) },
		{ Id = 0, Name = "Shield Orb", Color = Color3.fromRGB(165, 85, 255), Size = Vector3.new(1.3, 1.3, 1.3), Shape = Enum.PartType.Ball },
		{ Id = 0, Name = "Jetpack Boost", Color = Color3.fromRGB(255, 115, 45), Size = Vector3.new(1.1, 1.4, 0.6) },
	}

	local function safeApplyDescription(hum, desc, forceReset)
		if not hum or not desc then return false end
		local ok = false
		if forceReset and hum.ApplyDescriptionResetAsync then
			ok = pcall(function() hum:ApplyDescriptionResetAsync(desc) end)
		end
		if not ok and hum.ApplyDescriptionAsync then
			ok = pcall(function() hum:ApplyDescriptionAsync(desc) end)
		end
		if not ok then
			ok = pcall(function() hum:ApplyDescription(desc) end)
		end
		return ok
	end

	local function giveHandTool(toolInfo)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local bp = player:FindFirstChildOfClass("Backpack")
		if not char or not hum or not bp then
			notify("Character or Backpack not ready")
			return false
		end

		local toolName = (type(toolInfo) == "table" and toolInfo.Name) or ("Tool_" .. tostring(toolInfo))
		local assetId = (type(toolInfo) == "table" and toolInfo.Id) or tonumber(toolInfo)

		if assetId and assetId > 0 then
			local okObjs, objects = pcall(function()
				return game:GetObjects("rbxassetid://" .. tostring(assetId))
			end)
			if okObjs and objects then
				for _, obj in ipairs(objects) do
					local foundTool = obj:IsA("Tool") and obj or obj:FindFirstChildWhichIsA("Tool", true)
					if foundTool then
						local cloneT = foundTool:Clone()
						cloneT.Parent = bp
						pcall(function() hum:EquipTool(cloneT) end)
						notify("Equipped in hand: " .. cloneT.Name)
						return true
					end
				end
			end
		end

		local newTool = Instance.new("Tool")
		newTool.Name = toolName
		newTool.RequiresHandle = true
		newTool.CanBeDropped = true

		local handle = Instance.new("Part")
		handle.Name = "Handle"
		handle.Shape = (type(toolInfo) == "table" and toolInfo.Shape) or Enum.PartType.Block
		handle.Size = (type(toolInfo) == "table" and toolInfo.Size) or Vector3.new(0.4, 0.4, 1.5)
		handle.Color = (type(toolInfo) == "table" and toolInfo.Color) or Color3.fromRGB(150, 90, 255)
		handle.Material = Enum.Material.Neon
		handle.Massless = true
		handle.Parent = newTool

		newTool.Parent = bp
		pcall(function() hum:EquipTool(newTool) end)
		notify("In hand: " .. toolName)
		return true
	end

	-- ===== Smart shader engine (prompt -> lighting, effects, particles) =====
	local rgb = Color3.fromRGB
	local function lerpN(a, b, w) return a + (b - a) * w end
	local function clampN(v, lo, hi) return math.max(lo, math.min(hi, v)) end

	local CW = {
		red = rgb(255, 50, 60), orange = rgb(255, 140, 40), yellow = rgb(255, 225, 60), green = rgb(60, 220, 100),
		lime = rgb(160, 255, 60), teal = rgb(30, 200, 190), cyan = rgb(0, 230, 255), aqua = rgb(70, 230, 230),
		blue = rgb(60, 110, 255), navy = rgb(30, 50, 150), purple = rgb(150, 70, 255), violet = rgb(170, 90, 255),
		magenta = rgb(255, 40, 200), pink = rgb(255, 120, 190), hotpink = rgb(255, 60, 150), white = rgb(255, 255, 255),
		gold = rgb(255, 200, 60), silver = rgb(200, 205, 215), brown = rgb(150, 95, 60), lavender = rgb(190, 160, 255),
		mint = rgb(150, 255, 200), peach = rgb(255, 190, 150), crimson = rgb(220, 20, 60), turquoise = rgb(60, 225, 210),
		indigo = rgb(90, 50, 200), rose = rgb(255, 110, 140), black = rgb(25, 25, 40), nude = rgb(215, 160, 140),
		coral = rgb(255, 110, 100), burgundy = rgb(120, 20, 45), plum = rgb(130, 40, 110), maroon = rgb(120, 20, 40),
	}

	local Sh = { history = {}, pool = {}, dyn = {}, active = false, t = 0, gt = 0, stack = {} }
	local resetShader, applyRecipe, describe, generateAIShader

	local function snap(inst, list)
		local t = {}
		for _, p in ipairs(list) do
			pcall(function() t[p] = inst[p] end)
		end
		return t
	end
	local function restore(inst, t)
		for p, v in pairs(t) do
			pcall(function() inst[p] = v end)
		end
	end
	do
	local function getFX(class, name)
		local e = Lighting:FindFirstChild(name)
		if not e or e.ClassName ~= class then
			if e then e:Destroy() end
			e = Instance.new(class)
			e.Name = name
			e.Parent = Lighting
		end
		return e
	end

	local oldFolder = Lighting:FindFirstChild("ZanzerModdedShaders")
	if oldFolder then oldFolder:Destroy() end

	local Sh = { history = {}, pool = {}, dyn = {}, active = false, t = 0, gt = 0 }
	local origLighting = snap(Lighting, { "Ambient", "OutdoorAmbient", "Brightness", "ClockTime", "FogEnd", "FogStart", "FogColor", "ExposureCompensation", "GlobalShadows" })
	local ccEffect = getFX("ColorCorrectionEffect", "ZanzerCC")
	local bloomEffect = getFX("BloomEffect", "ZanzerBloom")
	local sunRaysEffect = getFX("SunRaysEffect", "ZanzerSunRays")
	local blurEffect = getFX("BlurEffect", "ZanzerBlur")
	local dofEffect = getFX("DepthOfFieldEffect", "ZanzerDOF")
	local atmoEffect = nil
	for _, ch in ipairs(Lighting:GetChildren()) do
		if ch:IsA("Atmosphere") and ch.Name ~= "ZanzerAtmo" then
			atmoEffect = ch
			break
		end
	end
	local atmoIsMine = false
	if not atmoEffect then
		atmoEffect = getFX("Atmosphere", "ZanzerAtmo")
		atmoIsMine = true
	end
	local origAtmo = snap(atmoEffect, { "Density", "Offset", "Color", "Decay", "Glare", "Haze" })
	local skyObj = nil
	local skyMine = false
	local origSky = nil
	local function ensureSky()
		if skyObj and skyObj.Parent then return skyObj end
		skyObj = Lighting:FindFirstChildOfClass("Sky")
		if not skyObj then
			skyObj = Instance.new("Sky")
			skyObj.Name = "ZanzerSky"
			skyObj.Parent = Lighting
			skyMine = true
		elseif not origSky then
			origSky = snap(skyObj, { "StarCount", "CelestialBodiesShown", "SunAngularSize", "MoonAngularSize" })
		end
		return skyObj
	end

	-- screen-space effects layer (particles, vignette, bars, scanlines, grain, lightning flash)
	local fxGui = playerGui:FindFirstChild("ZanzerShaderFX")
	if fxGui then fxGui:Destroy() end
	fxGui = Instance.new("ScreenGui")
	fxGui.Name = "ZanzerShaderFX"
	fxGui.ResetOnSpawn = false
	fxGui.IgnoreGuiInset = true
	fxGui.DisplayOrder = 3
	fxGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	fxGui.Parent = playerGui

	local function fxFrame(name, color, tr)
		local f = Instance.new("Frame")
		f.Name = name
		f.BackgroundColor3 = color or Color3.new(0, 0, 0)
		f.BackgroundTransparency = tr or 1
		f.BorderSizePixel = 0
		f.Size = UDim2.new(1, 0, 1, 0)
		f.Visible = false
		f.Parent = fxGui
		return f
	end

	local partHolder = fxFrame("Particles")
	partHolder.Visible = true
	partHolder.ClipsDescendants = true
	local vigHolder = fxFrame("Vignette")
	local vigEdges = {}
	for i = 1, 4 do
		local e = Instance.new("Frame")
		e.BorderSizePixel = 0
		e.BackgroundColor3 = Color3.new(0, 0, 0)
		local g = Instance.new("UIGradient")
		g.Parent = e
		if i == 1 then
			e.Size = UDim2.new(1, 0, 0.32, 0)
			e.Position = UDim2.new(0, 0, 0, 0)
			g.Rotation = 90
		elseif i == 2 then
			e.Size = UDim2.new(1, 0, 0.32, 0)
			e.Position = UDim2.new(0, 0, 0.68, 0)
			g.Rotation = 270
		elseif i == 3 then
			e.Size = UDim2.new(0.22, 0, 1, 0)
			e.Position = UDim2.new(0, 0, 0, 0)
			g.Rotation = 0
		else
			e.Size = UDim2.new(0.22, 0, 1, 0)
			e.Position = UDim2.new(0.78, 0, 0, 0)
			g.Rotation = 180
		end
		e.Parent = vigHolder
		vigEdges[i] = g
	end
	local barTop = fxFrame("BarTop", Color3.new(0, 0, 0), 0)
	barTop.Size = UDim2.new(1, 0, 0.11, 0)
	local barBot = fxFrame("BarBot", Color3.new(0, 0, 0), 0)
	barBot.Size = UDim2.new(1, 0, 0.11, 0)
	barBot.Position = UDim2.new(0, 0, 0.89, 0)
	local scanHolder = fxFrame("Scan")
	for i = 0, 89 do
		local l = Instance.new("Frame")
		l.BorderSizePixel = 0
		l.BackgroundColor3 = Color3.new(0, 0, 0)
		l.BackgroundTransparency = 0.82
		l.Size = UDim2.new(1, 0, 0, 1)
		l.Position = UDim2.new(0, 0, i / 90, 0)
		l.Parent = scanHolder
	end
	local grainHolder = fxFrame("Grain")
	local grainDots = {}
	for i = 1, 70 do
		local d = Instance.new("Frame")
		d.BorderSizePixel = 0
		d.Size = UDim2.new(0, 2, 0, 2)
		d.BackgroundColor3 = (i % 2 == 0) and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
		d.BackgroundTransparency = 0.6
		d.Parent = grainHolder
		grainDots[i] = d
	end
	local flashFrame = fxFrame("Flash", Color3.new(1, 1, 1), 1)
	flashFrame.Visible = true

	-- particle kinds
	local PK = {
		rain = { n = 80, shape = "rect", w = { 1, 2 }, h = { 16, 30 }, vy = { 1.2, 1.9 }, vx = { -0.12, -0.08 }, tr = { 0.45, 0.75 }, cols = { rgb(190, 215, 255) }, rot = 6 },
		neonrain = { n = 70, shape = "rect", w = { 1, 2 }, h = { 18, 34 }, vy = { 1.1, 1.8 }, vx = { -0.1, -0.06 }, tr = { 0.2, 0.6 }, cols = { rgb(0, 235, 255), rgb(255, 60, 200) }, rot = 5 },
		snow = { n = 70, shape = "circle", w = { 3, 7 }, vy = { 0.08, 0.26 }, vx = { -0.03, 0.03 }, tr = { 0.1, 0.5 }, cols = { rgb(255, 255, 255) }, wb = 0.012 },
		blizzard = { n = 130, shape = "circle", w = { 2, 6 }, vy = { 0.25, 0.55 }, vx = { -0.35, -0.2 }, tr = { 0.1, 0.5 }, cols = { rgb(255, 255, 255) }, wb = 0.01 },
		embers = { n = 50, shape = "circle", w = { 2, 6 }, vy = { -0.34, -0.12 }, vx = { -0.03, 0.05 }, tr = { 0.05, 0.5 }, cols = { rgb(255, 140, 40), rgb(255, 200, 70), rgb(255, 90, 30) }, wb = 0.02, tw = true },
		petals = { n = 40, shape = "rect", w = { 6, 10 }, h = { 4, 7 }, vy = { 0.08, 0.2 }, vx = { -0.05, 0.02 }, tr = { 0.05, 0.35 }, cols = { rgb(255, 185, 210), rgb(255, 150, 190), rgb(255, 225, 235) }, wb = 0.03, spin = 140 },
		leaves = { n = 40, shape = "rect", w = { 7, 12 }, h = { 5, 8 }, vy = { 0.1, 0.24 }, vx = { -0.06, 0.03 }, tr = { 0.05, 0.3 }, cols = { rgb(230, 120, 40), rgb(200, 70, 30), rgb(170, 110, 40), rgb(235, 175, 50) }, wb = 0.035, spin = 170 },
		stars = { n = 90, shape = "circle", w = { 1, 3 }, vy = { 0, 0 }, vx = { 0, 0 }, tr = { 0.1, 0.6 }, cols = { rgb(255, 255, 255), rgb(200, 220, 255) }, tw = true, still = true },
		fireflies = { n = 34, shape = "circle", w = { 3, 6 }, vy = { -0.02, 0.02 }, vx = { -0.02, 0.02 }, tr = { 0.1, 0.5 }, cols = { rgb(220, 255, 120), rgb(255, 240, 130) }, wb = 0.04, tw = true },
		bubbles = { n = 28, shape = "ring", w = { 8, 26 }, vy = { -0.18, -0.05 }, vx = { -0.01, 0.01 }, tr = { 0.3, 0.6 }, cols = { rgb(200, 235, 255) }, wb = 0.015 },
		matrix = { n = 36, shape = "text", w = { 14, 14 }, vy = { 0.5, 1.1 }, vx = { 0, 0 }, tr = { 0.1, 0.6 }, cols = { rgb(0, 255, 90) } },
		ash = { n = 55, shape = "circle", w = { 2, 5 }, vy = { 0.05, 0.18 }, vx = { -0.02, 0.04 }, tr = { 0.2, 0.6 }, cols = { rgb(150, 150, 150), rgb(95, 95, 95) }, wb = 0.02 },
		confetti = { n = 60, shape = "rect", w = { 5, 9 }, h = { 8, 14 }, vy = { 0.2, 0.5 }, vx = { -0.03, 0.03 }, tr = { 0.05, 0.3 }, cols = { rgb(255, 80, 120), rgb(80, 220, 255), rgb(255, 225, 70), rgb(140, 255, 120), rgb(190, 110, 255) }, wb = 0.02, spin = 220 },
		dust = { n = 60, shape = "circle", w = { 1, 3 }, vy = { -0.01, 0.03 }, vx = { 0.04, 0.12 }, tr = { 0.4, 0.8 }, cols = { rgb(235, 210, 160) }, wb = 0.01 },
		sand = { n = 90, shape = "rect", w = { 10, 22 }, h = { 1, 2 }, vy = { 0, 0.02 }, vx = { 0.7, 1.3 }, tr = { 0.5, 0.8 }, cols = { rgb(230, 190, 120) } },
		spores = { n = 45, shape = "circle", w = { 2, 6 }, vy = { -0.1, -0.02 }, vx = { -0.03, 0.03 }, tr = { 0.2, 0.6 }, cols = { rgb(150, 255, 70), rgb(200, 255, 90) }, wb = 0.03, tw = true },
		bokeh = { n = 22, shape = "circle", w = { 26, 80 }, vy = { -0.03, 0.03 }, vx = { -0.02, 0.02 }, tr = { 0.82, 0.93 }, cols = { rgb(255, 200, 255), rgb(200, 230, 255), rgb(255, 230, 190) }, wb = 0.02 },
	}
	local MCH = { "0", "1", "ア", "ミ", "7", "3", "9", "Z", "=", "+" }
	local function rnd(r) return r[1] + (r[2] - r[1]) * math.random() end

	function Sh.setParticles(kind, scale)
		for _, p in ipairs(Sh.pool) do p.f:Destroy() end
		Sh.pool = {}
		local cfg = PK[kind]
		if not cfg then return end
		local n = math.floor(cfg.n * (scale or 1))
		for i = 1, n do
			local isText = cfg.shape == "text"
			local f = isText and Instance.new("TextLabel") or Instance.new("Frame")
			local w = rnd(cfg.w)
			local h = (cfg.shape == "rect") and rnd(cfg.h) or w
			local col = cfg.cols[math.random(1, #cfg.cols)]
			local tr = rnd(cfg.tr)
			f.BorderSizePixel = 0
			f.AnchorPoint = Vector2.new(0.5, 0.5)
			f.Size = UDim2.new(0, w, 0, h)
			if isText then
				f.BackgroundTransparency = 1
				f.Font = Enum.Font.Code
				f.TextSize = 14
				f.TextColor3 = col
				f.TextTransparency = tr
				f.Text = MCH[math.random(1, #MCH)]
			elseif cfg.shape == "ring" then
				f.BackgroundTransparency = 1
				local st = Instance.new("UIStroke")
				st.Color = col
				st.Thickness = 1.5
				st.Transparency = tr
				st.Parent = f
				Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
			else
				f.BackgroundColor3 = col
				f.BackgroundTransparency = tr
				if cfg.shape == "circle" then
					Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
				end
			end
			f.Rotation = cfg.rot or 0
			f.Parent = partHolder
			Sh.pool[#Sh.pool + 1] = {
				f = f, x = math.random(), y = math.random(), vx = rnd(cfg.vx), vy = rnd(cfg.vy),
				wb = cfg.wb or 0, wf = 0.6 + math.random() * 1.6, ph = math.random() * 6.28,
				sp = cfg.spin and ((math.random() < 0.5 and -1 or 1) * cfg.spin * (0.5 + math.random())) or 0,
				tw = cfg.tw and cfg.shape ~= "ring", tr = tr, still = cfg.still, isText = isText,
			}
		end
	end

	function Sh.stepParticles(dt, t)
		for _, p in ipairs(Sh.pool) do
			if not p.still then
				p.x = p.x + p.vx * dt
				p.y = p.y + p.vy * dt
				if p.y > 1.06 then
					p.y = -0.06
					p.x = math.random()
				elseif p.y < -0.08 then
					p.y = 1.06
					p.x = math.random()
				end
				if p.x > 1.08 then
					p.x = -0.06
				elseif p.x < -0.08 then
					p.x = 1.06
				end
			end
			local wx = (p.wb > 0) and (math.sin(t * p.wf + p.ph) * p.wb) or 0
			p.f.Position = UDim2.new(p.x + wx, 0, p.y, 0)
			if p.sp ~= 0 then p.f.Rotation = (p.f.Rotation + p.sp * dt) % 360 end
			if p.tw then
				local a = 0.5 + 0.5 * math.sin(t * p.wf * 1.3 + p.ph)
				local tr = p.tr + (1 - p.tr) * (1 - a) * 0.9
				if p.isText then p.f.TextTransparency = tr else p.f.BackgroundTransparency = tr end
			end
			if p.isText and math.random() < 0.03 then
				p.f.Text = MCH[math.random(1, #MCH)]
			end
		end
	end

	function resetShader()
		Sh.active = false
		Sh.dyn = {}
		Sh.grain = false
		Sh.setParticles(nil)
		restore(Lighting, origLighting)
		ccEffect.Enabled = false
		bloomEffect.Enabled = false
		sunRaysEffect.Enabled = false
		blurEffect.Enabled = false
		dofEffect.Enabled = false
		restore(atmoEffect, origAtmo)
		if atmoIsMine then atmoEffect.Density = 0 end
		if skyObj and skyObj.Parent then
			if skyMine then
				skyObj:Destroy()
				skyObj = nil
				skyMine = false
			elseif origSky then
				restore(skyObj, origSky)
			end
		end
		vigHolder.Visible = false
		barTop.Visible = false
		barBot.Visible = false
		scanHolder.Visible = false
		grainHolder.Visible = false
		flashFrame.BackgroundTransparency = 1
	end
	resetShader()

	-- animated modes (rainbow, pulse, lightning, ...)
	RunService.Heartbeat:Connect(function(dt)
		if not Sh.active then return end
		Sh.t = Sh.t + dt
		local t = Sh.t
		pcall(function()
			Sh.stepParticles(dt, t)
			local d = Sh.dyn
			if d.rainbow then
				local h = (t * 0.08) % 1
				ccEffect.TintColor = Color3.fromHSV(h, 0.35, 1)
				atmoEffect.Color = Color3.fromHSV(h, 0.5, 1)
				Lighting.OutdoorAmbient = Color3.fromHSV((h + 0.5) % 1, 0.45, 0.8)
			end
			if d.disco then
				local beat = math.floor(t * 2.2)
				if beat ~= Sh.lastBeat then
					Sh.lastBeat = beat
					local h = math.random()
					ccEffect.TintColor = Color3.fromHSV(h, 0.5, 1)
					Lighting.OutdoorAmbient = Color3.fromHSV(h, 0.8, 0.9)
					bloomEffect.Intensity = 2.2
				else
					bloomEffect.Intensity = math.max(Sh.bloomBase or 1, bloomEffect.Intensity - dt * 2.5)
				end
			elseif d.pulse then
				bloomEffect.Intensity = (Sh.bloomBase or 1) * (0.75 + 0.45 * math.sin(t * 3.2))
			end
			if d.cycle then
				Lighting.ClockTime = (Lighting.ClockTime + dt * 0.8) % 24
			end
			if d.breathe then
				atmoEffect.Density = clampN((Sh.atmoBase or 0.3) * (0.8 + 0.3 * math.sin(t * 0.7)), 0, 1)
			end
			if d.flicker then
				if math.random() < 0.05 then
					Lighting.ExposureCompensation = (Sh.expBase or 0) - math.random() * 0.8
				else
					Lighting.ExposureCompensation = Sh.expBase or 0
				end
			end
			if d.lightning then
				if not Sh.nextBolt then Sh.nextBolt = t + 3 end
				if t >= Sh.nextBolt then
					Sh.nextBolt = t + 3 + math.random() * 8
					Sh.boltT = t
				end
				if Sh.boltT then
					local k = t - Sh.boltT
					local tr = 1
					if k < 0.07 then tr = 0.5
					elseif k < 0.12 then tr = 1
					elseif k < 0.2 then tr = 0.35
					elseif k < 0.38 then tr = 0.35 + (k - 0.2) / 0.18 * 0.65
					else Sh.boltT = nil end
					flashFrame.BackgroundTransparency = tr
					Lighting.Brightness = (Sh.brightBase or 2) + (1 - tr) * 3
					if not Sh.boltT then Lighting.Brightness = Sh.brightBase or 2 end
				end
			end
			if Sh.grain and t - Sh.gt > 0.08 then
				Sh.gt = t
				for _, g in ipairs(grainDots) do
					g.Position = UDim2.new(math.random(), 0, math.random(), 0)
				end
			end
		end)
	end)

	-- ===== theme library =====
	local TH = {}
	local function theme(id, label, words, patch)
		TH[#TH + 1] = { id = id, label = label, words = words, p = patch }
	end

	theme("cyber", "Cyberpunk", { "cyber", "neon", "synth", "retrowave", "tron", "glitch", "punk" }, { clock = 21.5, bright = 1.5, amb = rgb(100, 50, 200), out = rgb(255, 60, 180), expo = 0.2, tint = rgb(235, 190, 255), sat = 0.5, con = 0.22, bloomI = 1.3, bloomT = 0.72, bloomS = 32, atmoD = 0.3, atmoCol = rgb(170, 70, 255), atmoDecay = rgb(40, 15, 95), glare = 0.3, vig = 0.35, particles = "neonrain", dyn = { "pulse" } })
	theme("vapor", "Vaporwave", { "vapor", "aesthetic", "outrun", "miami" }, { clock = 19.2, bright = 1.8, amb = rgb(255, 120, 200), out = rgb(120, 220, 255), tint = rgb(255, 210, 245), sat = 0.55, con = 0.12, bloomI = 1.1, bloomT = 0.78, bloomS = 30, atmoD = 0.35, atmoCol = rgb(255, 130, 210), atmoDecay = rgb(90, 40, 150), vig = 0.2, particles = "bokeh", stars = 800 })
	theme("sunset", "Golden Sunset", { "sunset", "dusk", "golden", "sundown" }, { clock = 17.8, bright = 2.3, amb = rgb(255, 170, 110), out = rgb(255, 140, 90), expo = 0.2, tint = rgb(255, 222, 185), sat = 0.34, con = 0.16, bloomI = 0.9, bloomT = 0.85, bloomS = 26, rays = 0.18, raysS = 0.9, atmoD = 0.38, atmoCol = rgb(255, 160, 95), atmoDecay = rgb(120, 60, 45), glare = 0.6, haze = 1.2, vig = 0.18 })
	theme("sunrise", "Sunrise", { "sunrise", "daybreak", "dawn" }, { clock = 6.1, bright = 2.0, amb = rgb(255, 200, 150), out = rgb(255, 170, 170), tint = rgb(255, 235, 215), sat = 0.28, con = 0.1, bloomI = 0.8, rays = 0.2, atmoD = 0.4, atmoCol = rgb(255, 190, 150), atmoDecay = rgb(170, 100, 110), haze = 1.5, glare = 0.5 })
	theme("day", "Bright Day", { "sunny", "daylight", "noon", "midday", "clear", "sunshine" }, { clock = 13.2, bright = 2.8, amb = rgb(140, 160, 190), out = rgb(170, 190, 220), tint = rgb(255, 250, 240), sat = 0.22, con = 0.12, bloomI = 0.5, bloomT = 0.9, rays = 0.12, atmoD = 0.28, atmoCol = rgb(199, 215, 240), atmoDecay = rgb(106, 135, 175) })
	theme("night", "Night", { "night", "midnight", "moonlight", "moonlit", "moon", "dark", "darkness", "nighttime" }, { clock = 0, bright = 1.1, amb = rgb(40, 50, 100), out = rgb(55, 70, 130), tint = rgb(200, 215, 255), sat = 0.1, con = 0.2, bloomI = 0.8, bloomT = 0.8, atmoD = 0.25, atmoCol = rgb(40, 55, 110), atmoDecay = rgb(15, 20, 50), stars = 2500, vig = 0.25 })
	theme("horror", "Horror", { "horror", "scary", "creepy", "haunted", "spooky", "nightmare", "blood", "bloody", "evil", "creepypasta" }, { clock = 0.3, bright = 0.9, amb = rgb(60, 15, 25), out = rgb(80, 20, 30), expo = -0.25, tint = rgb(255, 190, 190), sat = -0.2, con = 0.3, bloomI = 0.7, bloomT = 0.7, bloomS = 20, atmoD = 0.5, atmoCol = rgb(100, 30, 40), atmoDecay = rgb(20, 5, 10), haze = 2.5, fogEnd = 260, fogCol = rgb(25, 8, 10), vig = 0.6, grain = 1, particles = "ash", dyn = { "flicker" } })
	theme("hell", "Hellfire", { "hell", "lava", "volcano", "inferno", "fire", "flame", "burning", "magma", "demon", "crimson" }, { clock = 17, bright = 1.8, amb = rgb(255, 80, 30), out = rgb(255, 60, 20), expo = 0.1, tint = rgb(255, 190, 150), sat = 0.4, con = 0.3, bloomI = 1.3, bloomT = 0.7, bloomS = 34, rays = 0.2, atmoD = 0.45, atmoCol = rgb(255, 90, 40), atmoDecay = rgb(90, 20, 10), haze = 3, vig = 0.4, particles = "embers", dyn = { "flicker" } })
	theme("toxic", "Toxic", { "toxic", "radioactive", "acid", "slime", "poison", "poisonous", "nuclear", "fallout", "swamp", "biohazard" }, { clock = 15, bright = 1.6, amb = rgb(110, 200, 40), out = rgb(150, 230, 60), tint = rgb(220, 255, 170), sat = 0.5, con = 0.22, bloomI = 1, bloomT = 0.75, atmoD = 0.5, atmoCol = rgb(140, 220, 60), atmoDecay = rgb(40, 80, 10), haze = 2.5, fogEnd = 400, vig = 0.35, particles = "spores" })
	theme("matrix", "Matrix", { "matrix", "hacker", "hacking", "code=", "terminal", "digital", "cyberspace" }, { clock = 1, bright = 1.2, amb = rgb(20, 90, 40), out = rgb(40, 140, 70), tint = rgb(170, 255, 190), sat = 0.2, con = 0.3, bloomI = 1, bloomT = 0.75, bloomS = 22, atmoD = 0.2, atmoCol = rgb(40, 160, 80), atmoDecay = rgb(5, 30, 12), vig = 0.3, scan = 1, particles = "matrix" })
	theme("forest", "Forest", { "forest", "jungle", "woods", "woodland", "nature", "rainforest", "wild", "garden" }, { clock = 10.5, bright = 2.2, amb = rgb(70, 130, 70), out = rgb(110, 180, 90), tint = rgb(225, 255, 215), sat = 0.32, con = 0.14, bloomI = 0.7, bloomT = 0.85, bloomS = 22, rays = 0.28, raysS = 1, atmoD = 0.4, atmoCol = rgb(150, 205, 150), atmoDecay = rgb(40, 80, 45), haze = 1.2, particles = "dust", vig = 0.18, dofF = 0.15 })
	theme("ocean", "Ocean", { "ocean", "sea=", "aqua", "reef", "water", "lagoon" }, { clock = 12, bright = 2.4, amb = rgb(60, 150, 200), out = rgb(80, 190, 230), tint = rgb(190, 240, 255), sat = 0.35, con = 0.12, bloomI = 0.8, bloomT = 0.85, rays = 0.2, atmoD = 0.3, atmoCol = rgb(110, 200, 240), atmoDecay = rgb(20, 80, 130), haze = 1 })
	theme("underwater", "Underwater", { "underwater", "submarine", "deepsea", "abyss", "aquarium", "diving" }, { clock = 11, bright = 1.6, amb = rgb(20, 100, 150), out = rgb(30, 140, 190), tint = rgb(160, 225, 255), sat = 0.3, con = 0.15, bloomI = 0.9, bloomT = 0.8, bloomS = 26, rays = 0.35, raysS = 1, atmoD = 0.6, atmoCol = rgb(40, 150, 200), atmoDecay = rgb(5, 50, 90), haze = 4, fogEnd = 300, fogCol = rgb(10, 70, 110), blur = 3, particles = "bubbles", dyn = { "breathe" } })
	theme("arctic", "Arctic", { "ice=", "icy", "frost", "frozen", "arctic", "winter", "glacier", "snow", "snowy", "snowing", "freezing", "antarctic", "tundra" }, { clock = 11.5, bright = 2.5, amb = rgb(130, 190, 240), out = rgb(170, 215, 255), tint = rgb(200, 235, 255), sat = 0.15, con = 0.12, bloomI = 0.8, bloomT = 0.88, rays = 0.15, atmoD = 0.35, atmoCol = rgb(200, 230, 255), atmoDecay = rgb(110, 150, 200), haze = 1.5, particles = "snow" })
	theme("blizzard", "Blizzard", { "blizzard", "snowstorm", "whiteout" }, { clock = 10, bright = 1.8, amb = rgb(150, 170, 200), out = rgb(180, 195, 220), tint = rgb(215, 230, 250), sat = -0.1, con = 0.05, bloomI = 0.6, atmoD = 0.75, atmoCol = rgb(215, 225, 240), atmoDecay = rgb(150, 165, 190), haze = 4, fogEnd = 160, fogCol = rgb(205, 215, 230), particles = "blizzard", blur = 1 })
	theme("desert", "Desert", { "desert", "dune", "dunes", "sahara", "egypt", "egyptian", "arid", "savanna" }, { clock = 13.5, bright = 3, amb = rgb(230, 180, 110), out = rgb(255, 200, 120), tint = rgb(255, 230, 190), sat = 0.28, con = 0.2, bloomI = 0.8, rays = 0.2, atmoD = 0.4, atmoCol = rgb(240, 200, 140), atmoDecay = rgb(160, 110, 60), haze = 2.5, particles = "dust" })
	theme("sandstorm", "Sandstorm", { "sandstorm", "duststorm", "dusty", "sandy" }, { clock = 14, bright = 1.8, amb = rgb(210, 150, 80), out = rgb(220, 170, 100), tint = rgb(255, 215, 165), sat = 0.2, con = 0.1, atmoD = 0.8, atmoCol = rgb(215, 165, 100), atmoDecay = rgb(150, 100, 50), haze = 5, fogEnd = 140, fogCol = rgb(200, 150, 90), particles = "sand", vig = 0.3 })
	theme("mars", "Mars", { "mars", "martian", "redplanet" }, { clock = 14, bright = 2.2, amb = rgb(210, 100, 60), out = rgb(235, 120, 70), tint = rgb(255, 200, 170), sat = 0.35, con = 0.2, bloomI = 0.8, atmoD = 0.45, atmoCol = rgb(230, 120, 80), atmoDecay = rgb(110, 45, 30), haze = 3, particles = "dust" })
	theme("alien", "Alien World", { "alien", "aliens", "extraterrestrial", "bioluminescent", "pandora", "ufo" }, { clock = 3, bright = 1.5, amb = rgb(80, 200, 150), out = rgb(150, 90, 230), tint = rgb(200, 255, 235), sat = 0.55, con = 0.2, bloomI = 1.2, bloomT = 0.72, bloomS = 30, atmoD = 0.45, atmoCol = rgb(110, 230, 190), atmoDecay = rgb(50, 20, 110), haze = 2, stars = 1500, particles = "spores", dyn = { "breathe" } })
	theme("space", "Deep Space", { "space", "galaxy", "cosmos", "cosmic", "nebula", "universe", "starry", "stars", "astral", "interstellar", "void", "milkyway" }, { clock = 0, bright = 1, amb = rgb(60, 40, 120), out = rgb(90, 60, 170), expo = 0.1, tint = rgb(215, 205, 255), sat = 0.4, con = 0.25, bloomI = 1.4, bloomT = 0.7, bloomS = 34, atmoD = 0.1, atmoCol = rgb(80, 60, 170), atmoDecay = rgb(10, 5, 40), glare = 0, stars = 5000, vig = 0.3, particles = "stars" })
	theme("fantasy", "Fantasy", { "fantasy", "magic", "magical", "fairy", "fairytale", "enchanted", "dream", "ethereal", "mystic", "mystical", "wonderland", "unicorn" }, { clock = 18.6, bright = 2, amb = rgb(180, 140, 255), out = rgb(140, 230, 230), tint = rgb(240, 225, 255), sat = 0.45, con = 0.08, bloomI = 1.25, bloomT = 0.78, bloomS = 34, rays = 0.2, atmoD = 0.4, atmoCol = rgb(200, 170, 255), atmoDecay = rgb(90, 70, 160), haze = 2, blur = 1.5, dofF = 0.2, particles = "bokeh", dyn = { "breathe" } })
	theme("pastel", "Pastel", { "pastel", "soft", "cute", "kawaii", "candy", "bubblegum", "sweet", "sugar", "cotton" }, { clock = 15, bright = 2.4, amb = rgb(255, 200, 225), out = rgb(205, 200, 255), tint = rgb(255, 235, 245), sat = 0.1, con = -0.05, ccb = 0.04, bloomI = 1, bloomT = 0.8, bloomS = 30, rays = 0.1, atmoD = 0.25, atmoCol = rgb(255, 215, 235), atmoDecay = rgb(210, 190, 240), haze = 1, particles = "bokeh" })
	theme("sakura", "Sakura", { "sakura", "cherry", "blossom", "spring", "japan", "japanese", "hanami", "petals" }, { clock = 15.5, bright = 2.4, amb = rgb(255, 190, 210), out = rgb(255, 205, 215), tint = rgb(255, 230, 238), sat = 0.3, con = 0.1, bloomI = 1, bloomT = 0.8, rays = 0.15, atmoD = 0.3, atmoCol = rgb(255, 200, 215), atmoDecay = rgb(230, 150, 170), haze = 1.2, particles = "petals" })
	theme("anime", "Anime", { "anime", "ghibli", "cartoon", "vibrant", "colorful", "colourful", "manga", "toon" }, { clock = 14.5, bright = 2.6, amb = rgb(150, 190, 255), out = rgb(200, 220, 255), tint = rgb(255, 245, 235), sat = 0.55, con = 0.18, bloomI = 0.9, bloomT = 0.82, bloomS = 26, rays = 0.2, atmoD = 0.3, atmoCol = rgb(190, 220, 255), atmoDecay = rgb(120, 160, 220), haze = 0.8, vig = 0.1 })
	theme("retro", "Retro VHS", { "retro", "vhs", "vintage", "analog", "crt", "oldschool", "nostalgic", "nostalgia", "eighties", "nineties" }, { clock = 16.5, bright = 1.8, amb = rgb(210, 170, 130), out = rgb(220, 180, 140), tint = rgb(255, 225, 190), sat = -0.15, con = 0.1, ccb = 0.02, bloomI = 0.6, bloomT = 0.85, atmoD = 0.2, atmoCol = rgb(220, 185, 150), atmoDecay = rgb(120, 90, 70), vig = 0.5, grain = 1, scan = 1, dyn = { "flicker" } })
	theme("sepia", "Sepia", { "sepia", "western", "antique", "historical", "old=" }, { clock = 15.5, bright = 2, amb = rgb(180, 140, 100), out = rgb(200, 160, 115), tint = rgb(255, 225, 180), sat = -0.65, con = 0.15, bloomI = 0.5, atmoD = 0.2, atmoCol = rgb(210, 175, 130), atmoDecay = rgb(100, 75, 50), vig = 0.55, grain = 1 })
	theme("noir", "Noir", { "noir", "monochrome", "grayscale", "greyscale", "gray", "grey", "bw", "detective", "mono=", "blackandwhite" }, { clock = 14, bright = 1.6, amb = rgb(110, 110, 110), out = rgb(150, 150, 150), tint = rgb(255, 255, 255), sat = -1, con = 0.45, bloomI = 0.6, bloomT = 0.85, atmoD = 0.2, atmoCol = rgb(190, 190, 190), atmoDecay = rgb(60, 60, 60), vig = 0.65, grain = 1 })
	theme("cinematic", "Cinematic", { "cinematic", "movie", "epic", "cinema", "film", "filmic", "blockbuster", "hollywood" }, { bright = 2, tint = rgb(255, 230, 205), sat = 0.15, con = 0.28, bloomI = 0.8, bloomT = 0.82, bloomS = 24, rays = 0.15, atmoD = 0.25, haze = 1, vig = 0.4, bars = true, dofF = 0.25, grain = 1 })
	theme("storm", "Thunderstorm", { "storm", "stormy", "thunder", "thunderstorm", "lightning", "tempest", "hurricane" }, { clock = 15, bright = 0.9, amb = rgb(70, 80, 100), out = rgb(90, 100, 125), expo = -0.2, tint = rgb(205, 215, 235), sat = -0.15, con = 0.25, bloomI = 0.5, atmoD = 0.6, atmoCol = rgb(95, 105, 125), atmoDecay = rgb(35, 40, 55), haze = 3, fogEnd = 380, fogCol = rgb(70, 78, 95), vig = 0.4, particles = "rain", dyn = { "lightning" } })
	theme("rain", "Rain", { "rain=", "rainy", "raining", "drizzle", "monsoon", "shower", "wet=" }, { clock = 14, bright = 1.4, amb = rgb(100, 115, 135), out = rgb(120, 135, 155), tint = rgb(215, 225, 240), sat = -0.1, con = 0.1, bloomI = 0.5, atmoD = 0.5, atmoCol = rgb(150, 162, 180), atmoDecay = rgb(70, 80, 95), haze = 2.5, fogEnd = 500, fogCol = rgb(120, 130, 145), vig = 0.25, particles = "rain", blur = 0.5 })
	theme("fog", "Foggy", { "fog", "foggy", "mist", "misty", "haze", "hazy", "smog", "cloudy", "overcast" }, { tint = rgb(225, 230, 235), sat = -0.1, bloomI = 0.4, atmoD = 0.8, atmoCol = rgb(200, 205, 215), atmoDecay = rgb(150, 155, 170), haze = 5, fogEnd = 180, fogCol = rgb(190, 195, 205) })
	theme("autumn", "Autumn", { "autumn", "fall=", "leaves", "harvest", "thanksgiving" }, { clock = 16.5, bright = 2.1, amb = rgb(220, 140, 70), out = rgb(235, 160, 80), tint = rgb(255, 225, 190), sat = 0.35, con = 0.14, bloomI = 0.7, rays = 0.2, atmoD = 0.35, atmoCol = rgb(235, 165, 95), atmoDecay = rgb(130, 70, 40), haze = 1.5, vig = 0.25, particles = "leaves" })
	theme("halloween", "Halloween", { "halloween", "pumpkin", "witch", "spooktober" }, { clock = 19, bright = 1.4, amb = rgb(130, 60, 170), out = rgb(255, 120, 30), tint = rgb(255, 215, 185), sat = 0.4, con = 0.25, bloomI = 1, bloomT = 0.75, atmoD = 0.5, atmoCol = rgb(230, 110, 40), atmoDecay = rgb(50, 20, 80), haze = 2.5, fogEnd = 350, vig = 0.5, particles = "embers", stars = 1500 })
	theme("christmas", "Christmas", { "christmas", "xmas", "holiday", "santa", "festive", "noel" }, { clock = 17.5, bright = 1.7, amb = rgb(200, 230, 255), out = rgb(255, 200, 200), tint = rgb(255, 240, 240), sat = 0.3, con = 0.1, bloomI = 1.1, bloomT = 0.78, bloomS = 32, atmoD = 0.3, atmoCol = rgb(230, 240, 255), atmoDecay = rgb(150, 175, 215), haze = 1, particles = "snow", vig = 0.2 })
	theme("lofi", "Lo-Fi Chill", { "lofi", "cozy", "chill", "relax", "relaxing", "calm", "comfy", "comfort", "peaceful" }, { clock = 19.5, bright = 1.5, amb = rgb(170, 120, 170), out = rgb(255, 160, 120), tint = rgb(255, 225, 235), sat = 0.15, con = 0.05, bloomI = 1.1, bloomT = 0.75, bloomS = 34, atmoD = 0.35, atmoCol = rgb(255, 170, 150), atmoDecay = rgb(100, 60, 110), haze = 2, vig = 0.45, grain = 1, blur = 1, particles = "bokeh" })
	theme("disco", "Disco", { "disco", "party=", "club", "rave", "festival", "dance=", "nightclub", "concert" }, { clock = 22, bright = 1.4, amb = rgb(120, 60, 200), out = rgb(255, 70, 170), tint = rgb(255, 210, 255), sat = 0.7, con = 0.25, bloomI = 1.6, bloomT = 0.65, bloomS = 40, atmoD = 0.3, atmoCol = rgb(200, 80, 255), atmoDecay = rgb(40, 10, 90), vig = 0.3, particles = "confetti", dyn = { "disco" } })
	theme("rainbow", "Rainbow", { "rainbow", "prism", "prismatic", "spectrum", "hue=", "colorcycle" }, { tint = rgb(255, 240, 255), sat = 0.6, con = 0.12, bloomI = 1, bloomT = 0.8, atmoD = 0.3, dyn = { "rainbow" } })
	theme("real", "Realistic HDR", { "realistic", "real=", "photorealistic", "hdr", "graphics", "rtx", "raytracing", "realism", "lifelike", "hyperrealistic", "shaders" }, { bright = 2.6, expo = 0.05, tint = rgb(255, 250, 245), sat = 0.12, con = 0.18, bloomI = 0.45, bloomT = 0.92, bloomS = 18, rays = 0.12, raysS = 0.8, atmoD = 0.3, atmoCol = rgb(199, 215, 240), atmoDecay = rgb(106, 135, 175), haze = 1, glare = 0.2, dofF = 0.12, vig = 0.12 })
	theme("heaven", "Heavenly", { "heaven", "angelic", "holy", "divine", "celestial", "glory", "godrays", "angel" }, { clock = 12, bright = 3, amb = rgb(255, 245, 215), out = rgb(255, 250, 230), expo = 0.35, tint = rgb(255, 250, 235), sat = 0.15, con = -0.05, ccb = 0.05, bloomI = 1.8, bloomT = 0.6, bloomS = 40, rays = 0.4, raysS = 1, atmoD = 0.45, atmoCol = rgb(255, 245, 215), atmoDecay = rgb(255, 225, 170), haze = 2.5, glare = 1, particles = "bokeh" })
	theme("dystopia", "Dystopia", { "dystopia", "dystopian", "industrial", "grim", "gritty", "apocalypse", "apocalyptic", "ruin", "ruins", "abandoned", "zombie", "survival" }, { clock = 15, bright = 1.3, amb = rgb(90, 100, 95), out = rgb(110, 120, 110), expo = -0.1, tint = rgb(215, 225, 210), sat = -0.45, con = 0.3, bloomI = 0.5, atmoD = 0.7, atmoCol = rgb(130, 140, 125), atmoDecay = rgb(55, 60, 55), haze = 4, fogEnd = 260, fogCol = rgb(110, 118, 108), vig = 0.5, grain = 1, particles = "ash" })
	theme("tropical", "Tropical", { "tropical", "beach", "island", "hawaii", "vacation", "summer", "paradise", "resort", "caribbean", "maldives" }, { clock = 12.5, bright = 3, amb = rgb(120, 210, 200), out = rgb(255, 220, 150), tint = rgb(255, 245, 225), sat = 0.5, con = 0.18, bloomI = 0.8, bloomT = 0.85, rays = 0.2, atmoD = 0.28, atmoCol = rgb(150, 230, 235), atmoDecay = rgb(60, 150, 170), haze = 0.8, vig = 0.1 })
	theme("moody", "Moody", { "moody", "melancholy", "sad=", "lonely", "gloomy", "somber", "bleak" }, { clock = 18.2, bright = 1.3, amb = rgb(100, 110, 140), out = rgb(130, 125, 150), expo = -0.1, tint = rgb(220, 225, 245), sat = -0.3, con = 0.22, bloomI = 0.6, atmoD = 0.5, atmoCol = rgb(140, 145, 175), atmoDecay = rgb(55, 58, 85), haze = 2.5, fogEnd = 450, vig = 0.45, grain = 1 })

	-- single-word effects
	local EF = {}
	local function ef(words, fn) EF[#EF + 1] = { words = words, fn = fn } end
	ef({ "snowfall", "flurries" }, function(R) R.particles = "snow" end)
	ef({ "fireflies", "firefly", "glowworm" }, function(R) R.particles = "fireflies" end)
	ef({ "embers", "ember", "sparks", "spark", "cinders" }, function(R) R.particles = "embers" end)
	ef({ "bubbles", "bubble" }, function(R) R.particles = "bubbles" end)
	ef({ "ash", "ashes", "soot" }, function(R) R.particles = "ash" end)
	ef({ "confetti", "sprinkles" }, function(R) R.particles = "confetti" end)
	ef({ "bokeh", "orbs" }, function(R) R.particles = "bokeh" end)
	ef({ "stars", "starlight", "starry" }, function(R) R.stars = 4000 R.particles = R.particles or "stars" end)
	ef({ "blur", "blurry", "dreamy", "hazey" }, function(R) R.blur = (R.blur or 0) + 3 end)
	ef({ "dof", "focus", "tiltshift", "depth" }, function(R) R.dofF = 0.55 end)
	ef({ "glow", "glowing", "bloom", "glowy", "radiant", "luminous", "shiny" }, function(R) R.bloomI = (R.bloomI or 0.6) + 0.8 R.bloomT = 0.7 R.bloomS = 36 end)
	ef({ "sunrays", "rays", "sunbeams", "beams" }, function(R) R.rays = 0.45 R.raysS = 1 end)
	ef({ "vignette", "vignetting" }, function(R) R.vig = 0.55 end)
	ef({ "grain", "grainy", "noise", "noisy" }, function(R) R.grain = 1 end)
	ef({ "scanlines", "scanline", "crt" }, function(R) R.scan = 1 end)
	ef({ "letterbox", "bars", "widescreen" }, function(R) R.bars = true end)
	ef({ "pulse", "pulsing", "beat", "throb" }, function(R) R.dyn.pulse = true end)
	ef({ "flicker", "flickering", "glitchy" }, function(R) R.dyn.flicker = true end)
	ef({ "timelapse", "cycle", "daynight", "fastforward" }, function(R) R.dyn.cycle = true end)
	ef({ "breathing", "breathe", "wavy" }, function(R) R.dyn.breathe = true end)
	ef({ "vivid", "saturated", "punchy", "pop=" }, function(R) R.sat = (R.sat or 0.1) + 0.3 end)
	ef({ "desaturated", "dull", "muted", "faded", "washed" }, function(R) R.sat = (R.sat or 0.1) - 0.4 end)
	ef({ "contrast", "contrasty", "crisp", "sharp" }, function(R) R.con = (R.con or 0.1) + 0.2 end)
	ef({ "brighter", "bright", "lit", "sunlit" }, function(R) R.bright = (R.bright or origLighting.Brightness or 2) + 0.7 end)
	ef({ "darker", "dim", "dimmed", "gloomier" }, function(R) R.bright = (R.bright or origLighting.Brightness or 2) * 0.6 R.expo = (R.expo or 0) - 0.15 end)
	ef({ "warm", "warmer", "hot" }, function(R) R.tint = (R.tint or rgb(255, 255, 255)):Lerp(rgb(255, 190, 120), 0.5) R.amb = (R.amb or rgb(150, 150, 160)):Lerp(rgb(255, 160, 90), 0.4) end)
	ef({ "cold", "cool", "cooler", "chilly" }, function(R) R.tint = (R.tint or rgb(255, 255, 255)):Lerp(rgb(150, 200, 255), 0.5) R.amb = (R.amb or rgb(150, 150, 160)):Lerp(rgb(90, 150, 255), 0.4) end)
	ef({ "fisheye", "wide" }, function(R) R.fov = 95 end)

	local TIMEW = { { "midnight", 0 }, { "morning", 8 }, { "noon", 12 }, { "midday", 12 }, { "afternoon", 15.5 }, { "evening", 19.2 }, { "twilight", 18.8 }, { "dawn", 5.8 } }
	local STRONG = { "very", "extremely", "extreme", "super", "ultra", "insane", "intense", "heavy", "heavily", "strong", "max", "maximum", "hard", "crazy" }
	local WEAK = { "slightly", "slight", "subtle", "lightly", "mild", "gentle", "little", "bit", "low", "weak", "barely" }
	local NEG = { no = true, without = true, remove = true, minus = true, nothing = true }

	local function wordHit(tok, w)
		if string.sub(w, -1) == "=" then return tok == string.sub(w, 1, #w - 1) end
		if #w <= 3 then return tok == w end
		return string.sub(tok, 1, #w) == w
	end
	local function anyHit(tok, list)
		for _, w in ipairs(list) do
			if wordHit(tok, w) then return true end
		end
		return false
	end

	local function mergeInto(R, patch, w)
		for k, v in pairs(patch) do
			if k == "dyn" then
				for _, d in ipairs(v) do R.dyn[d] = true end
			elseif type(v) == "number" then
				if R[k] == nil then R[k] = v else R[k] = lerpN(R[k], v, w) end
			elseif typeof(v) == "Color3" then
				if R[k] == nil then R[k] = v else R[k] = R[k]:Lerp(v, w) end
			elseif R[k] == nil then
				R[k] = v
			end
		end
	end

	local function applyColorWord(R, c, w)
		local white = rgb(255, 255, 255)
		local dark = rgb(0, 0, 0)
		R.tint = (R.tint or white):Lerp(c:Lerp(white, 0.5), 0.65 * w)
		R.amb = (R.amb or origLighting.Ambient):Lerp(c:Lerp(dark, 0.25), 0.6 * w)
		R.out = (R.out or origLighting.OutdoorAmbient):Lerp(c, 0.55 * w)
		R.atmoCol = (R.atmoCol or rgb(199, 215, 240)):Lerp(c, 0.7 * w)
		R.atmoDecay = (R.atmoDecay or rgb(106, 135, 175)):Lerp(c:Lerp(dark, 0.65), 0.7 * w)
		R.sat = (R.sat or 0.1) + 0.12 * w
		R.atmoD = R.atmoD or 0.3
	end

	local function buildRecipe(words)
		local R = { dyn = {}, fx = {}, labels = {}, cols = {} }
		local function negated(i)
			return i > 1 and NEG[words[i - 1]] == true
		end
		-- intensity
		local m = 1
		for _, tok in ipairs(words) do
			if anyHit(tok, STRONG) then m = math.max(m, 1.5) end
		end
		if m == 1 then
			for _, tok in ipairs(words) do
				if anyHit(tok, WEAK) then m = 0.6 end
			end
		end
		-- themes
		local hits = {}
		for _, th in ipairs(TH) do
			local first = nil
			for i, tok in ipairs(words) do
				if anyHit(tok, th.words) and not negated(i) then
					first = i
					break
				end
			end
			if first then hits[#hits + 1] = { th = th, pos = first } end
		end
		table.sort(hits, function(a, b) return a.pos < b.pos end)
		for i, h in ipairs(hits) do
			if i <= 4 then
				mergeInto(R, h.th.p, (i == 1) and 1 or 0.5)
				R.labels[#R.labels + 1] = h.th.label
			end
		end
		-- colors
		local ccount = 0
		for i, tok in ipairs(words) do
			if CW[tok] and not negated(i) then
				ccount = ccount + 1
				R.cols[#R.cols + 1] = tok
				applyColorWord(R, CW[tok], 1 / ccount)
			end
		end
		-- effects
		for i, tok in ipairs(words) do
			if not negated(i) then
				for _, e in ipairs(EF) do
					if anyHit(tok, e.words) then
						e.fn(R)
						R.fx[#R.fx + 1] = tok
						break
					end
				end
			end
			for _, tw in ipairs(TIMEW) do
				if tok == tw[1] then R.clock = tw[2] end
			end
		end
		-- scale by intensity
		if m ~= 1 then
			for _, k in ipairs({ "sat", "con", "bloomI", "rays", "atmoD", "vig", "blur", "dofF" }) do
				if R[k] then R[k] = R[k] * m end
			end
			R.pscale = m
			R.mult = m
		end
		return R
	end

	function applyRecipe(R)
		resetShader()
		local o = origLighting
		Lighting.ClockTime = R.clock or o.ClockTime
		Lighting.Brightness = clampN(R.bright or o.Brightness, 0, 8)
		Lighting.Ambient = R.amb or o.Ambient
		Lighting.OutdoorAmbient = R.out or o.OutdoorAmbient
		Lighting.ExposureCompensation = clampN(R.expo or o.ExposureCompensation, -3, 3)
		if R.fogEnd then
			Lighting.FogEnd = R.fogEnd
			Lighting.FogStart = R.fogStart or 0
			Lighting.FogColor = R.fogCol or rgb(150, 155, 165)
		end
		ccEffect.Enabled = true
		ccEffect.TintColor = R.tint or rgb(255, 255, 255)
		ccEffect.Saturation = clampN(R.sat or 0.1, -1, 1)
		ccEffect.Contrast = clampN(R.con or 0.08, -1, 1)
		ccEffect.Brightness = clampN(R.ccb or 0, -1, 1)
		bloomEffect.Enabled = true
		bloomEffect.Intensity = clampN(R.bloomI or 0.6, 0, 3)
		bloomEffect.Threshold = clampN(R.bloomT or 0.85, 0, 3)
		bloomEffect.Size = clampN(R.bloomS or 24, 0, 56)
		sunRaysEffect.Enabled = (R.rays or 0) > 0.01
		sunRaysEffect.Intensity = clampN(R.rays or 0.1, 0, 1)
		sunRaysEffect.Spread = clampN(R.raysS or 0.8, 0, 1)
		blurEffect.Enabled = (R.blur or 0) > 0.05
		blurEffect.Size = clampN(R.blur or 0, 0, 40)
		dofEffect.Enabled = (R.dofF or 0) > 0.01
		dofEffect.FarIntensity = clampN(R.dofF or 0, 0, 1)
		dofEffect.NearIntensity = clampN((R.dofF or 0) * 0.5, 0, 1)
		dofEffect.FocusDistance = 25
		dofEffect.InFocusRadius = 60
		local ad = clampN(R.atmoD or (atmoIsMine and 0.2 or (origAtmo.Density or 0.3)), 0, 1)
		atmoEffect.Density = ad
		atmoEffect.Offset = 0.25
		if R.atmoCol then atmoEffect.Color = R.atmoCol end
		if R.atmoDecay then atmoEffect.Decay = R.atmoDecay end
		atmoEffect.Glare = clampN(R.glare or 0.2, 0, 10)
		atmoEffect.Haze = clampN(R.haze or 1, 0, 10)
		if R.stars then
			local s = ensureSky()
			s.StarCount = clampN(R.stars, 0, 5000)
			s.CelestialBodiesShown = true
		end
		vigHolder.Visible = (R.vig or 0) > 0.02
		for _, g in ipairs(vigEdges) do
			g.Transparency = NumberSequence.new(1 - clampN(R.vig or 0, 0, 1) * 0.85, 1)
		end
		barTop.Visible = R.bars == true
		barBot.Visible = R.bars == true
		scanHolder.Visible = (R.scan or 0) > 0
		Sh.grain = (R.grain or 0) > 0
		grainHolder.Visible = Sh.grain
		Sh.setParticles(R.particles, R.pscale or 1)
		Sh.dyn = R.dyn
		Sh.bloomBase = bloomEffect.Intensity
		Sh.atmoBase = ad
		Sh.expBase = Lighting.ExposureCompensation
		Sh.brightBase = Lighting.Brightness
		Sh.nextBolt = nil
		Sh.boltT = nil
		if R.fov and Workspace.CurrentCamera then Workspace.CurrentCamera.FieldOfView = R.fov end
		Sh.active = true
	end

	function describe(R)
		local s = (#R.labels > 0) and table.concat(R.labels, " + ") or "Custom"
		if #R.cols > 0 then s = s .. " (" .. table.concat(R.cols, "/") .. ")" end
		local bits = {}
		if R.particles then bits[#bits + 1] = R.particles end
		if R.blur then bits[#bits + 1] = "blur" end
		if R.dofF then bits[#bits + 1] = "dof" end
		if R.rays then bits[#bits + 1] = "sunrays" end
		if R.vig then bits[#bits + 1] = "vignette" end
		if R.bars then bits[#bits + 1] = "cinema bars" end
		if R.grain then bits[#bits + 1] = "grain" end
		if R.scan then bits[#bits + 1] = "scanlines" end
		if R.stars then bits[#bits + 1] = "stars" end
		for k in pairs(R.dyn) do bits[#bits + 1] = k end
		if R.mult then bits[#bits + 1] = "x" .. tostring(R.mult) end
		if #bits > 0 then s = s .. " | " .. table.concat(bits, ", ") end
		return s
	end

	function generateAIShader(promptText)
		local raw = tostring(promptText or "")
		local words = {}
		for w in string.gmatch(string.lower(raw), "%a+") do
			words[#words + 1] = w
		end
		local isReset = (#words == 0)
		for _, w in ipairs(words) do
			if w == "reset" or w == "default" or w == "original" or w == "clear" or w == "normal" or w == "off" then
				isReset = true
			end
		end
		if isReset and #words <= 3 then
			resetShader()
			return "Shader reset to default"
		end
		local R = buildRecipe(words)
		if #R.labels == 0 and #R.cols == 0 and #R.fx == 0 then
			-- nothing recognised: invent a look from the text itself
			local hash = 0
			for i = 1, #raw do
				hash = (hash * 31 + string.byte(raw, i)) % 100003
			end
			local th = TH[(hash % #TH) + 1]
			mergeInto(R, th.p, 1)
			R.labels[1] = "Custom " .. th.label
			local hue = (hash % 360) / 360
			applyColorWord(R, Color3.fromHSV(hue, 0.7, 1), 0.8)
		end
		applyRecipe(R)
		local text = describe(R)
		Sh.lastPrompt = raw
		Sh.lastText = text
		for i = #Sh.history, 1, -1 do
			if Sh.history[i] == raw then table.remove(Sh.history, i) end
		end
		table.insert(Sh.history, 1, raw)
		while #Sh.history > 6 do table.remove(Sh.history) end
		return "Shader: " .. text
	end

	function Sh.randomPrompt()
		local mods = { "very", "soft", "extreme", "subtle", "" }
		local effs = { "glow", "vignette", "fireflies", "bokeh", "sunrays", "grain", "pulse", "dreamy", "stars", "rain", "fog", "snow" }
		local cols = { "pink", "blue", "purple", "teal", "gold", "red", "green", "cyan", "orange", "" }
		local a = TH[math.random(#TH)].words[1]
		local b = TH[math.random(#TH)].words[1]
		local parts = { mods[math.random(#mods)], a, b, effs[math.random(#effs)], cols[math.random(#cols)] }
		local out = {}
		for _, w in ipairs(parts) do
			if w ~= "" then out[#out + 1] = string.gsub(w, "=", "") end
		end
		return table.concat(out, " ")
	end

	Sh.presets = {
		{ "Cyberpunk", "cyberpunk neon night rain", 0.78 }, { "Vaporwave", "vaporwave sunset glow", 0.88 },
		{ "Golden Hour", "golden sunset warm glow", 0.08 }, { "Sunrise", "sunrise soft mist", 0.05 },
		{ "Crystal Day", "sunny bright clear", 0.55 }, { "Moonlit Night", "moonlight night stars", 0.62 },
		{ "Horror", "horror fog flicker", 0.0 }, { "Hellfire", "hell lava embers", 0.03 },
		{ "Toxic Waste", "toxic radioactive spores", 0.25 }, { "Matrix", "matrix green code rain", 0.37 },
		{ "Magic Forest", "forest sunrays fireflies", 0.33 }, { "Ocean", "ocean bright sunrays", 0.52 },
		{ "Underwater", "underwater bubbles", 0.5 }, { "Arctic", "arctic frost snow", 0.56 },
		{ "Blizzard", "blizzard whiteout", 0.58 }, { "Desert", "desert hot haze", 0.1 },
		{ "Sandstorm", "sandstorm", 0.09 }, { "Mars", "mars red dust", 0.02 },
		{ "Alien World", "alien bioluminescent spores", 0.45 }, { "Deep Space", "space galaxy nebula stars", 0.72 },
		{ "Fantasy", "fantasy magic dreamy glow", 0.8 }, { "Pastel Dream", "pastel dreamy pink bokeh", 0.92 },
		{ "Sakura", "sakura spring petals", 0.95 }, { "Anime", "anime vibrant sunny", 0.6 },
		{ "Retro VHS", "retro vhs grain scanlines", 0.12 }, { "Sepia West", "sepia western dust", 0.09 },
		{ "Noir", "noir rain", 0.66 }, { "Cinematic", "cinematic teal orange", 0.5 },
		{ "Thunderstorm", "thunderstorm heavy rain", 0.62 }, { "Rainy Day", "rainy mist", 0.58 },
		{ "Foggy Morning", "foggy morning", 0.55 }, { "Autumn", "autumn leaves warm", 0.07 },
		{ "Halloween", "halloween pumpkin fog", 0.08 }, { "Christmas", "christmas snow festive", 0.0 },
		{ "Lo-Fi Chill", "lofi chill cozy bokeh", 0.83 }, { "Disco Party", "disco party rainbow", 0.9 },
		{ "Rainbow Flow", "rainbow", 0.15 }, { "Realistic HDR", "realistic hdr ultra", 0.58 },
		{ "Heavenly", "heaven angel glow sunrays", 0.13 }, { "Dystopia", "dystopia ash grim", 0.3 },
		{ "Tropical", "tropical beach sunny", 0.48 }, { "Moody Blue", "moody melancholy rain", 0.65 },
		{ "Day-Night Cycle", "realistic timelapse", 0.2 },
	}
	Sh.PK = PK
	end


	-- State
	local activeTab = nil
	local currentPages = nil
	local isFetching = false
	local activeTrack = nil
	local activeEmoteId = nil
	local savedDesc = nil
	local customScale = nil
	local noclipEnabled = false
	local spinSpeed = 0
	local infJumpEnabled = false
	local espEnabled = false
	local antiafkEnabled = false
	local frozenEnabled = false
	local headlessActive = false
	local korbloxActive = false
	local rainbowAuraEnabled = false
	local rainbowBodyEnabled = false
	local flyEnabled = false
	local orbitTargetPlr = nil
	local walkSpeedVal = nil
	local jumpPowerVal = nil
	local floatPlatform = nil
	local espHighlights = {}
	local customAppliedParts = {}
	local renderSkinsFn = nil
	local origGravity = Workspace.Gravity
	local flySpeedVal = 60
	local bodySnap = {}

	-- ===== Procedural makeup engine =====
	local Makeup = {}
	local E = { on = {}, orb = {}, wp = {}, bodyOrig = {}, t = 0 }
	do local g = (getgenv and getgenv()) or _G g.ZanzerEngine25 = E end
	do
	local MEX = { 0.335, 0.665 }
	local MEY = 0.44

	local function mkEll(parent, W, H, fx, fy, rw, rh, col, tr, rot, z)
		local f = Instance.new("Frame")
		f.AnchorPoint = Vector2.new(0.5, 0.5)
		f.Position = UDim2.new(0, fx * W, 0, fy * H)
		f.Size = UDim2.new(0, rw * 2, 0, rh * 2)
		f.BackgroundColor3 = col
		f.BackgroundTransparency = tr
		f.BorderSizePixel = 0
		f.Rotation = rot or 0
		f.ZIndex = z or 1
		f.Parent = parent
		Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
		return f
	end
	local function mkRect(parent, W, H, fx, fy, w, h, col, tr, rot, z)
		local f = Instance.new("Frame")
		f.AnchorPoint = Vector2.new(0.5, 0.5)
		f.Position = UDim2.new(0, fx * W, 0, fy * H)
		f.Size = UDim2.new(0, w, 0, h)
		f.BackgroundColor3 = col
		f.BackgroundTransparency = tr
		f.BorderSizePixel = 0
		f.Rotation = rot or 0
		f.ZIndex = z or 1
		f.Parent = parent
		return f
	end
	local function mkSoft(parent, W, H, fx, fy, rw, rh, col, str, rot)
		local a = 1 - (1 - math.clamp(str, 0.02, 0.98)) ^ (1 / 6)
		for i = 1, 6 do
			local k = 1 - (i - 1) * 0.15
			mkEll(parent, W, H, fx, fy, rw * k, rh * k, col, 1 - a, rot, 1)
		end
	end

	Makeup.cfg = { off = 0.03, scale = 1, dy = 0 }
	Makeup.stack = false
	Makeup.cur = {}

	function Makeup.clear()
		local char = player.Character
		local head = char and char:FindFirstChild("Head")
		if head then
			for _, d in ipairs(head:GetChildren()) do
				if d.Name == "ZanzerMakeup" then d:Destroy() end
			end
		end
		Makeup.cur = {}
	end

	function Makeup.fit()
		local char = player.Character
		local head = char and char:FindFirstChild("Head")
		local plate = head and head:FindFirstChild("ZanzerMakeup")
		if plate then
			local c = Makeup.cfg
			plate.Size = Vector3.new(head.Size.X * c.scale, head.Size.Y * c.scale, 0.05)
			local w = plate:FindFirstChild("ZanzerMakeupWeld")
			if w then w.C0 = CFrame.new(0, c.dy, -(head.Size.Z / 2 + c.off)) end
		end
		return plate ~= nil
	end

	function Makeup.apply(layers, label)
		local char = player.Character
		local head = char and char:FindFirstChild("Head")
		if not head then
			notify("No character head found")
			return false
		end
		local previous = Makeup.cur
		Makeup.clear()
		if Makeup.stack then
			local merged = {}
			for _, l in ipairs(previous) do merged[#merged + 1] = l end
			for _, l in ipairs(layers) do merged[#merged + 1] = l end
			layers = merged
		end
		Makeup.cur = layers
		-- a thin invisible plate floats just in front of the face so the makeup never sinks into the head mesh
		local plate = Instance.new("Part")
		plate.Name = "ZanzerMakeup"
		plate.Transparency = 1
		plate.CanCollide = false
		plate.CanTouch = false
		plate.CanQuery = false
		plate.Massless = true
		plate.CastShadow = false
		plate.Size = Vector3.new(head.Size.X, head.Size.Y, 0.05)
		plate.CFrame = head.CFrame * CFrame.new(0, 0, -(head.Size.Z / 2 + Makeup.cfg.off))
		local weld = Instance.new("Weld")
		weld.Name = "ZanzerMakeupWeld"
		weld.Part0 = head
		weld.Part1 = plate
		weld.C0 = CFrame.new(0, Makeup.cfg.dy, -(head.Size.Z / 2 + Makeup.cfg.off))
		weld.Parent = plate
		plate.Parent = head
		Makeup.fit()
		local ratio = math.clamp(head.Size.X / math.max(head.Size.Y, 0.1), 0.6, 2.2)
		local H = 512
		local W = math.floor(H * ratio)
		local sg = Instance.new("SurfaceGui")
		sg.Name = "ZanzerMakeupGui"
		sg.Face = Enum.NormalId.Front
		sg.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
		sg.CanvasSize = Vector2.new(W, H)
		sg.LightInfluence = 0.4
		sg.Adornee = plate
		sg.Parent = plate
		local rng = Random.new(11)
		local rainbowCols = { rgb(255, 70, 90), rgb(255, 170, 50), rgb(255, 235, 70), rgb(80, 220, 110), rgb(70, 150, 255), rgb(170, 90, 255) }
		for _, L in ipairs(layers) do
			local kind = L[1]
			local col = L[2] or rgb(255, 255, 255)
			local str = L[3] or 0.6
			if kind == "blush" then
				for _, fx in ipairs({ 0.25, 0.75 }) do
					mkSoft(sg, W, H, fx, 0.61, 64, 46, col, str, 0)
				end
			elseif kind == "lips" then
				mkEll(sg, W, H, 0.5, 0.703, 34, 10, col, 1 - str, 0, 2)
				mkEll(sg, W, H, 0.5, 0.727, 31, 12, col, 1 - str, 0, 2)
				mkEll(sg, W, H, 0.5, 0.7285, 14, 3, rgb(255, 255, 255), 0.55, 0, 3)
			elseif kind == "shadow" then
				local dy = L[4] or 0
				for _, ex in ipairs(MEX) do
					mkSoft(sg, W, H, ex, MEY - 0.045 + dy, 48, 22, col, str, 0)
				end
			elseif kind == "lowshadow" then
				for _, ex in ipairs(MEX) do
					mkSoft(sg, W, H, ex, MEY + 0.05, 38, 12, col, str, 0)
				end
			elseif kind == "liner" then
				for i, ex in ipairs(MEX) do
					local s = (i == 1) and -1 or 1
					mkEll(sg, W, H, ex, MEY - 0.032, 32, 3, col, 1 - str, 0, 3)
					mkEll(sg, W, H, ex + s * 0.082, MEY - 0.056, 20, 2.6, col, 1 - str, -s * 24, 3)
				end
			elseif kind == "lowliner" then
				for _, ex in ipairs(MEX) do
					mkEll(sg, W, H, ex, MEY + 0.042, 30, 1.8, col, 1 - str, 0, 3)
				end
			elseif kind == "freckles" then
				for i = 1, 20 do
					local side = (i % 2 == 0) and 1 or -1
					local fx = 0.5 + side * (0.05 + rng:NextNumber() * 0.22)
					local fy = 0.52 + rng:NextNumber() * 0.1
					local r = 2 + rng:NextNumber() * 2.2
					mkEll(sg, W, H, fx, fy, r, r, col, 1 - str, 0, 2)
				end
			elseif kind == "glitter" then
				for i = 1, 30 do
					local fx = 0.2 + rng:NextNumber() * 0.6
					local fy = 0.33 + rng:NextNumber() * 0.3
					local sz = 3 + rng:NextNumber() * 4
					local tc = (i % 3 == 0) and rgb(255, 255, 255) or col
					mkRect(sg, W, H, fx, fy, sz, sz, tc, 0.1 + rng:NextNumber() * 0.4, 45, 4)
				end
			elseif kind == "stripes" then
				for _, ex in ipairs(MEX) do
					for k = -1, 1 do
						mkRect(sg, W, H, ex + k * 0.022, MEY + 0.105, 3.5, 40, col, 1 - str, 0, 2)
					end
				end
			elseif kind == "nose" then
				mkEll(sg, W, H, 0.5, 0.575, 16, 16, col, 1 - str, 0, 3)
			elseif kind == "star" then
				for _, fx in ipairs({ 0.2, 0.8 }) do
					mkRect(sg, W, H, fx, 0.6, 9, 9, col, 1 - str, 0, 3)
					mkRect(sg, W, H, fx, 0.6, 9, 9, col, 1 - str, 45, 3)
				end
			elseif kind == "bar" then
				mkSoft(sg, W, H, 0.5, 0.545, 190, 16, col, str, 0)
			elseif kind == "rainbow" then
				for i, c in ipairs(rainbowCols) do
					for _, ex in ipairs(MEX) do
						mkEll(sg, W, H, ex, MEY - 0.025 - (i - 1) * 0.0155, 40 - i * 2, 7, c, 0.2, 0, 2)
					end
				end
			elseif kind == "tintface" then
				mkEll(sg, W, H, 0.5, 0.5, W * 0.5, H * 0.5, col, 1 - str, 0, 0)
			end
		end
		table.insert(customAppliedParts, plate)
		if label then notify("Makeup: " .. tostring(label)) end
		return true
	end

	local MK_BLACK = rgb(15, 12, 18)
	Makeup.BLACK = MK_BLACK
	Makeup.looks = {
		{ "Soft Blush", { { "blush", rgb(255, 125, 135), 0.5 }, { "lips", rgb(230, 120, 125), 0.5 } } },
		{ "Rosy Cheeks", { { "blush", rgb(255, 90, 120), 0.65 }, { "freckles", rgb(140, 80, 60), 0.6 }, { "lips", rgb(240, 140, 150), 0.5 } } },
		{ "Glossy Pink Lips", { { "lips", rgb(255, 90, 150), 0.78 }, { "blush", rgb(255, 150, 170), 0.35 } } },
		{ "Red Lip Glam", { { "lips", rgb(205, 20, 45), 0.92 }, { "liner", MK_BLACK, 0.9 }, { "blush", rgb(240, 110, 110), 0.3 } } },
		{ "Winged Liner", { { "liner", MK_BLACK, 0.95 }, { "lips", rgb(200, 100, 110), 0.55 } } },
		{ "Smokey Eyes", { { "shadow", rgb(60, 50, 62), 0.85 }, { "lowshadow", rgb(70, 60, 72), 0.6 }, { "liner", MK_BLACK, 0.9 }, { "lips", rgb(180, 90, 100), 0.5 } } },
		{ "Freckles", { { "freckles", rgb(140, 80, 60), 0.65 }, { "blush", rgb(255, 150, 140), 0.3 } } },
		{ "E-Girl", { { "blush", rgb(255, 110, 140), 0.6 }, { "bar", rgb(255, 120, 160), 0.4 }, { "liner", MK_BLACK, 0.95 }, { "star", rgb(255, 120, 190), 0.9 }, { "lips", rgb(240, 110, 150), 0.6 } } },
		{ "Galaxy Glitter", { { "shadow", rgb(120, 60, 220), 0.8 }, { "shadow", rgb(60, 140, 255), 0.55, 0.012 }, { "glitter", rgb(200, 230, 255), 0.9 }, { "lips", rgb(150, 70, 220), 0.6 } } },
		{ "Rainbow Lids", { { "rainbow", rgb(255, 255, 255), 0.8 }, { "glitter", rgb(255, 255, 255), 0.9 }, { "lips", rgb(255, 130, 170), 0.6 } } },
		{ "Vampire", { { "tintface", rgb(235, 225, 235), 0.25 }, { "shadow", rgb(90, 20, 60), 0.6 }, { "lips", rgb(120, 0, 25), 0.92 }, { "liner", MK_BLACK, 0.9 } } },
		{ "Goth Queen", { { "lips", rgb(20, 15, 25), 0.95 }, { "shadow", rgb(30, 25, 40), 0.85 }, { "liner", MK_BLACK, 1 }, { "lowshadow", rgb(30, 25, 40), 0.6 } } },
		{ "Clown", { { "tintface", rgb(255, 255, 255), 0.2 }, { "shadow", rgb(255, 255, 255), 0.9 }, { "shadow", rgb(50, 110, 255), 0.6, -0.012 }, { "nose", rgb(230, 20, 30), 0.95 }, { "lips", rgb(230, 20, 30), 0.95 } } },
		{ "Neon Cyber", { { "liner", rgb(0, 240, 255), 0.95 }, { "lowliner", rgb(255, 60, 200), 0.95 }, { "lips", rgb(255, 40, 190), 0.85 }, { "glitter", rgb(0, 255, 240), 0.9 } } },
		{ "Scene Emo", { { "stripes", MK_BLACK, 0.9 }, { "liner", MK_BLACK, 0.95 }, { "shadow", rgb(50, 40, 60), 0.7 }, { "lips", rgb(120, 40, 70), 0.7 } } },
		{ "Warpaint", { { "bar", rgb(200, 30, 30), 0.85 }, { "stripes", rgb(255, 255, 255), 0.9 }, { "liner", MK_BLACK, 0.9 } } },
		{ "Gold Glam", { { "shadow", rgb(235, 175, 60), 0.8 }, { "glitter", rgb(255, 215, 90), 0.9 }, { "liner", rgb(120, 70, 30), 0.9 }, { "lips", rgb(190, 90, 70), 0.6 } } },
		{ "Cottagecore", { { "blush", rgb(240, 130, 120), 0.5 }, { "freckles", rgb(150, 90, 70), 0.6 }, { "lips", rgb(210, 110, 100), 0.45 } } },
		{ "Kawaii Pastel", { { "blush", rgb(255, 150, 200), 0.7 }, { "star", rgb(255, 200, 240), 0.9 }, { "shadow", rgb(255, 190, 230), 0.6 }, { "lips", rgb(255, 150, 190), 0.6 }, { "glitter", rgb(255, 255, 255), 0.9 } } },
		{ "Blue Ice", { { "shadow", rgb(100, 200, 255), 0.75 }, { "lowliner", rgb(180, 235, 255), 0.9 }, { "lips", rgb(150, 200, 255), 0.6 }, { "glitter", rgb(220, 245, 255), 0.9 } } },
		{ "Witch", { { "shadow", rgb(90, 40, 140), 0.8 }, { "lips", rgb(70, 20, 90), 0.9 }, { "liner", MK_BLACK, 0.95 } } },
	}

	function Makeup.parse(text)
		local words = {}
		for w in string.gmatch(string.lower(tostring(text or "")), "%a+") do
			words[#words + 1] = w
		end
		local function has(key)
			for _, w in ipairs(words) do
				if string.find(w, key, 1, true) then return true end
			end
			return false
		end
		local function colorFor(key, default)
			for i, w in ipairs(words) do
				if string.find(w, key, 1, true) then
					for j = i - 1, math.max(1, i - 2), -1 do
						if CW[words[j]] then return CW[words[j]] end
					end
					if words[i + 1] and CW[words[i + 1]] then return CW[words[i + 1]] end
				end
			end
			return default
		end
		local L = {}
		if has("vampire") then
			L = { { "tintface", rgb(235, 225, 235), 0.25 }, { "shadow", rgb(90, 20, 60), 0.6 }, { "lips", rgb(120, 0, 25), 0.92 }, { "liner", MK_BLACK, 0.9 } }
			return L
		end
		if has("goth") then
			L = { { "lips", rgb(20, 15, 25), 0.95 }, { "shadow", rgb(30, 25, 40), 0.85 }, { "liner", MK_BLACK, 1 } }
			return L
		end
		if has("blush") or has("cheek") then
			L[#L + 1] = { "blush", colorFor("blush", colorFor("cheek", rgb(255, 120, 135))), 0.55 }
		end
		if has("lip") then
			L[#L + 1] = { "lips", colorFor("lip", rgb(225, 70, 100)), 0.8 }
		end
		if has("shadow") or has("smok") then
			L[#L + 1] = { "shadow", colorFor("shadow", rgb(90, 60, 100)), 0.8 }
		end
		if has("liner") or has("wing") then
			L[#L + 1] = { "liner", colorFor("liner", MK_BLACK), 0.95 }
		end
		if has("freckle") then
			L[#L + 1] = { "freckles", rgb(140, 80, 60), 0.65 }
		end
		if has("glitter") or has("sparkle") or has("shimmer") then
			L[#L + 1] = { "glitter", colorFor("glitter", rgb(255, 235, 150)), 0.9 }
		end
		if has("star") then
			L[#L + 1] = { "star", colorFor("star", rgb(255, 150, 210)), 0.9 }
		end
		if has("stripe") or has("emo") or has("scene") then
			L[#L + 1] = { "stripes", MK_BLACK, 0.9 }
		end
		if has("rainbow") then
			L[#L + 1] = { "rainbow", rgb(255, 255, 255), 0.8 }
		end
		if has("clown") or has("nose") then
			L[#L + 1] = { "nose", rgb(230, 20, 30), 0.95 }
		end
		if has("warpaint") or has("paint") then
			L[#L + 1] = { "bar", colorFor("paint", rgb(200, 30, 30)), 0.85 }
		end
		if #L == 0 then
			local hash = 0
			for i = 1, #words do hash = hash + #words[i] * i end
			return Makeup.looks[(hash % #Makeup.looks) + 1][2]
		end
		return L
	end

	-- ===== Extra mods (fly, auras, body styles, ...) =====
	E.emotes = { "dance", "dance2", "dance3", "cheer", "laugh", "wave", "point" }
	local function myParts()
		local c = player.Character
		return c, c and c:FindFirstChildOfClass("Humanoid"), c and c:FindFirstChild("HumanoidRootPart")
	end

	function E.clearAura()
		local _, _, root = myParts()
		if root then
			for _, d in ipairs(root:GetChildren()) do
				if string.sub(d.Name, 1, 7) == "ZanzerAura" then d:Destroy() end
			end
		end
	end

	local AU = {
		galaxy = { c1 = rgb(150, 70, 255), c2 = rgb(70, 200, 255), rate = 45, life = { 1, 2 }, speed = { 2, 6 }, size = 0.6 },
		ice = { c1 = rgb(255, 255, 255), c2 = rgb(120, 200, 255), rate = 30, life = { 1.5, 2.5 }, speed = { 1, 3 }, size = 0.5 },
		electric = { c1 = rgb(120, 255, 255), c2 = rgb(255, 255, 255), rate = 70, life = { 0.2, 0.5 }, speed = { 6, 14 }, size = 0.4 },
		gold = { c1 = rgb(255, 230, 100), c2 = rgb(255, 160, 30), rate = 50, life = { 1, 2 }, speed = { 2, 5 }, size = 0.5 },
		toxic = { c1 = rgb(140, 255, 60), c2 = rgb(40, 140, 30), rate = 40, life = { 1, 2 }, speed = { 1, 4 }, size = 0.6 },
		love = { c1 = rgb(255, 90, 150), c2 = rgb(255, 190, 220), rate = 25, life = { 1.5, 2.5 }, speed = { 1, 3 }, size = 0.7 },
	}
	function E.setAura(kind)
		E.clearAura()
		local _, _, root = myParts()
		if not root or not kind then return end
		if kind == "fire" then
			local f = Instance.new("Fire")
			f.Name = "ZanzerAuraFire"
			f.Size = 9
			f.Heat = 8
			f.Parent = root
		elseif kind == "smoke" then
			local s = Instance.new("Smoke")
			s.Name = "ZanzerAuraSmoke"
			s.Size = 6
			s.Opacity = 0.35
			s.RiseVelocity = 4
			s.Color = rgb(80, 80, 90)
			s.Parent = root
		elseif kind == "sparkles" then
			local s = Instance.new("Sparkles")
			s.Name = "ZanzerAuraSparkles"
			s.SparkleColor = rgb(255, 220, 90)
			s.Parent = root
		elseif AU[kind] then
			local cfg = AU[kind]
			local pe = Instance.new("ParticleEmitter")
			pe.Name = "ZanzerAuraPE"
			pe.Rate = cfg.rate
			pe.Lifetime = NumberRange.new(cfg.life[1], cfg.life[2])
			pe.Speed = NumberRange.new(cfg.speed[1], cfg.speed[2])
			pe.SpreadAngle = Vector2.new(180, 180)
			pe.Color = ColorSequence.new(cfg.c1, cfg.c2)
			pe.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, cfg.size), NumberSequenceKeypoint.new(1, 0) })
			pe.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
			pe.LightEmission = 1
			pe.Parent = root
		end
	end

	function E.setTrail(on)
		local _, _, root = myParts()
		if not root then return end
		for _, n in ipairs({ "ZanzerTrail", "ZanzerTrA0", "ZanzerTrA1" }) do
			local o = root:FindFirstChild(n)
			if o then o:Destroy() end
		end
		if on then
			local a0 = Instance.new("Attachment")
			a0.Name = "ZanzerTrA0"
			a0.Position = Vector3.new(0, 1.2, 0)
			a0.Parent = root
			local a1 = Instance.new("Attachment")
			a1.Name = "ZanzerTrA1"
			a1.Position = Vector3.new(0, -1.2, 0)
			a1.Parent = root
			local tr = Instance.new("Trail")
			tr.Name = "ZanzerTrail"
			tr.Attachment0 = a0
			tr.Attachment1 = a1
			tr.Lifetime = 1.1
			tr.LightEmission = 1
			tr.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(255, 60, 120)), ColorSequenceKeypoint.new(0.33, rgb(255, 220, 60)),
				ColorSequenceKeypoint.new(0.66, rgb(60, 230, 255)), ColorSequenceKeypoint.new(1, rgb(170, 80, 255)),
			})
			tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
			tr.Parent = root
		end
	end

	function E.setOrbs(on)
		for _, p in ipairs(E.orb) do p:Destroy() end
		E.orb = {}
		if on then
			for i = 1, 6 do
				local p = Instance.new("Part")
				p.Shape = Enum.PartType.Ball
				p.Size = Vector3.new(0.8, 0.8, 0.8)
				p.Material = Enum.Material.Neon
				p.Anchored = true
				p.CanCollide = false
				p.CastShadow = false
				p.Parent = Workspace
				E.orb[i] = p
			end
		end
	end

	function E.setHalo(on)
		if E.halo then
			E.halo:Destroy()
			E.halo = nil
		end
		if on then
			local h = Instance.new("Part")
			h.Shape = Enum.PartType.Cylinder
			h.Size = Vector3.new(0.12, 1.9, 1.9)
			h.Material = Enum.Material.Neon
			h.Color = rgb(255, 225, 90)
			h.Anchored = true
			h.CanCollide = false
			h.CastShadow = false
			h.Parent = Workspace
			E.halo = h
		end
	end

	function E.saveBody()
		local c = player.Character
		if not c then return end
		for _, d in ipairs(c:GetDescendants()) do
			if not E.bodyOrig[d] and d.Name ~= "HumanoidRootPart" then
				if d:IsA("BasePart") then
					E.bodyOrig[d] = { Material = d.Material, Color = d.Color, Transparency = d.Transparency, Reflectance = d.Reflectance }
				elseif d:IsA("Decal") then
					E.bodyOrig[d] = { Transparency = d.Transparency }
				end
			end
		end
	end
	function E.restoreBody()
		for inst, props in pairs(E.bodyOrig) do
			if inst and inst.Parent then
				for k, v in pairs(props) do
					pcall(function() inst[k] = v end)
				end
			end
		end
		E.bodyOrig = {}
		E.on.rainbowbody = false
	end
	function E.paint(mat, col, tr, refl)
		E.on.rainbowbody = false
		E.saveBody()
		local c = player.Character
		if not c then return end
		for _, d in ipairs(c:GetDescendants()) do
			if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" then
				if mat then d.Material = mat end
				if col then d.Color = col end
				d.Transparency = tr or 0
				d.Reflectance = refl or 0
			elseif d:IsA("Decal") and tr and tr >= 0.99 then
				d.Transparency = 1
			end
		end
	end

	function E.headScale(v)
		local _, hum = myParts()
		if not hum then return false end
		if v == 1 and not customScale then return true end
		customScale = customScale or E.newScale()
		customScale.head = v
		customScale.headExplicit = true
		if E.scaleHook then task.spawn(E.scaleHook, hum) end
		return true
	end

	function E.tpRay(ray)
		local _, _, root = myParts()
		if not root then return end
		local rp = RaycastParams.new()
		rp.FilterDescendantsInstances = { player.Character }
		rp.FilterType = Enum.RaycastFilterType.Exclude
		local hit = Workspace:Raycast(ray.Origin, ray.Direction * 2500, rp)
		if hit then root.CFrame = CFrame.new(hit.Position + Vector3.new(0, 3.5, 0)) end
	end
	UserInputService.TouchTapInWorld:Connect(function(pos, processed)
		if processed or not E.on.taptp then return end
		pcall(function()
			local cam = Workspace.CurrentCamera
			if cam then E.tpRay(cam:ScreenPointToRay(pos.X, pos.Y)) end
		end)
	end)
	UserInputService.InputBegan:Connect(function(inp, processed)
		if processed or not E.on.taptp then return end
		if inp.UserInputType == Enum.UserInputType.MouseButton1 and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			pcall(function()
				local cam = Workspace.CurrentCamera
				local mp = UserInputService:GetMouseLocation()
				if cam then E.tpRay(cam:ViewportPointToRay(mp.X, mp.Y)) end
			end)
		end
	end)

	function E.setHud(on)
		if E.hud then
			E.hud:Destroy()
			E.hud = nil
		end
		if on then
			local l = Instance.new("TextLabel")
			l.Name = "ZanzerHUD"
			l.Size = UDim2.new(0, 260, 0, 22)
			l.Position = UDim2.new(0.5, -130, 0, 4)
			l.BackgroundColor3 = Color3.new(0, 0, 0)
			l.BackgroundTransparency = 0.5
			l.TextColor3 = Color3.new(1, 1, 1)
			l.Font = Enum.Font.GothamBold
			l.TextSize = 12
			l.Text = "..."
			l.Parent = overlayGui
			Instance.new("UICorner", l).CornerRadius = UDim.new(0, 8)
			E.hud = l
		end
	end

	local hudAcc = 0
	local hudFrames = 0
	RunService.Heartbeat:Connect(function(dt)
		pcall(function()
			local char, hum, root = myParts()
			if not (char and hum and root) then return end
			local cam = Workspace.CurrentCamera
			E.t = E.t + dt
			local t = E.t
			if E.on.bhop and hum.MoveDirection.Magnitude > 0 and hum.FloorMaterial ~= Enum.Material.Air then
				hum.Jump = true
			end
			if E.on.orbs and #E.orb > 0 then
				for i, part in ipairs(E.orb) do
					local a = t * 2.4 + (i / #E.orb) * math.pi * 2
					part.CFrame = CFrame.new(root.Position + Vector3.new(math.cos(a) * 3.2, math.sin(t * 2 + i) * 0.7, math.sin(a) * 3.2))
					part.Color = Color3.fromHSV((t * 0.2 + i / #E.orb) % 1, 0.8, 1)
				end
			end
			if E.halo and E.halo.Parent then
				local head = char:FindFirstChild("Head")
				if head then E.halo.CFrame = head.CFrame * CFrame.new(0, 1.2, 0) * CFrame.Angles(0, 0, math.pi / 2) end
			end
			if E.on.rainbowbody then
				local c = Color3.fromHSV((t * 0.25) % 1, 0.8, 1)
				for _, d in ipairs(char:GetChildren()) do
					if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" then d.Color = c end
				end
			end
			if E.on.party then
				E.partyT = (E.partyT or 0) - dt
				if E.partyT <= 0 then
					E.partyT = 5
					pcall(function() hum:PlayEmote(E.emotes[math.random(#E.emotes)]) end)
				end
			end
			if E.camKind and cam then
				local hd = char:FindFirstChild("Head") or root
				local pos = hd.Position
				if E.camKind == "orbit" then
					local a = t * 0.5
					cam.CFrame = CFrame.lookAt(pos + Vector3.new(math.cos(a) * 9, 3, math.sin(a) * 9), pos)
				else
					cam.CFrame = CFrame.lookAt(pos + root.CFrame.LookVector * 5 + Vector3.new(0, 0.8, 0), pos)
				end
			end
			if E.on.hideothers then
				E.hideT = (E.hideT or 0) - dt
				if E.hideT <= 0 then
					E.hideT = 0.6
					E.hidePass()
				end
			end
			if E.on.timelapse then
				Lighting.ClockTime = (Lighting.ClockTime + dt * 1.2) % 24
			end
			if E.on.fullbright then
				Lighting.Brightness = 3
				Lighting.ClockTime = 14
				Lighting.Ambient = rgb(200, 200, 200)
				Lighting.GlobalShadows = false
			end
			if E.hud then
				hudAcc = hudAcc + dt
				hudFrames = hudFrames + 1
				if hudAcc >= 0.5 then
					local okp, pg = pcall(function() return player:GetNetworkPing() end)
					local ping = okp and math.floor(pg * 1000) or 0
					E.hud.Text = string.format("FPS %d | Ping %d ms | Players %d", math.floor(hudFrames / hudAcc + 0.5), ping, #Players:GetPlayers())
					hudAcc = 0
					hudFrames = 0
				end
			end
		end)
	end)

	function E.camMode(kind)
		local cam = Workspace.CurrentCamera
		E.camKind = kind
		if cam then
			cam.CameraType = kind and Enum.CameraType.Scriptable or Enum.CameraType.Custom
		end
	end

	function E.setBoost(on)
		if on then
			E.boostShadows = Lighting.GlobalShadows
			Lighting.GlobalShadows = false
			E.boostList = {}
			for _, d in ipairs(Workspace:GetDescendants()) do
				if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") then
					if d.Enabled then
						d.Enabled = false
						E.boostList[#E.boostList + 1] = d
					end
				end
			end
			pcall(function()
				E.boostQ = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
		elseif E.boostList then
			for _, d in ipairs(E.boostList) do
				if d.Parent then d.Enabled = true end
			end
			E.boostList = nil
			if E.boostShadows ~= nil then Lighting.GlobalShadows = E.boostShadows end
			pcall(function()
				if E.boostQ then settings().Rendering.QualityLevel = E.boostQ end
			end)
		end
	end

	E.hidden = {}
	function E.hidePass()
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= player and p.Character then
				for _, d in ipairs(p.Character:GetDescendants()) do
					if (d:IsA("BasePart") or d:IsA("Decal")) and not E.hidden[d] then
						E.hidden[d] = d.Transparency
						d.Transparency = 1
					end
				end
			end
		end
	end
	function E.hideOthers(on)
		if on then
			E.hidePass()
		else
			for d, tr in pairs(E.hidden) do
				if d and d.Parent then d.Transparency = tr end
			end
			E.hidden = {}
		end
	end

	function E.resetAll()
		E.camMode(nil)
		E.setBoost(false)
		E.hideOthers(false)
		do
			local _, h = myParts()
			if h then h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer end
		end
		E.setOrbs(false)
		E.setHalo(false)
		E.setTrail(false)
		E.clearAura()
		E.restoreBody()
		E.headScale(1)
		E.setHud(false)
		Workspace.Gravity = origGravity
		for k in pairs(E.on) do E.on[k] = false end
		if E.fbOrig then
			restore(Lighting, E.fbOrig)
			E.fbOrig = nil
		end
		Makeup.clear()
		local cam = Workspace.CurrentCamera
		local _, hum = myParts()
		if cam and hum then cam.CameraSubject = hum end
		pcall(function() player.CameraMaxZoomDistance = 128 end)
	end

	player.CharacterAdded:Connect(function()
		E.setOrbs(false)
		E.setHalo(false)
		E.bodyOrig = {}
		E.on.orbs = false
		E.on.halo = false
		E.on.trail = false
		E.on.rainbowbody = false
	end)
	E.parts = myParts
	end

	-- ===== Talk-to-AI shader designer (real chat) =====
	local Chat = { log = {}, hist = {}, busy = false }
	Sh.saved = {}
	Sh.presetMode = false
	do
		local HttpService = game:GetService("HttpService")
		local SAVEFILE = "ZanzerShaders.json"
pcall(function()
	local o = "RobShaders.json"
	if isfile and readfile and writefile and isfile(o) and not isfile(SAVEFILE) then writefile(SAVEFILE, readfile(o)) end
end)

		pcall(function()
			if readfile and isfile and isfile(SAVEFILE) then
				local d = HttpService:JSONDecode(readfile(SAVEFILE))
				if type(d) == "table" then Sh.saved = d end
			end
		end)

		-- chat UI
		local scroll = Instance.new("ScrollingFrame")
		scroll.Name = "ZanzerChat"
		scroll.Size = UDim2.new(1, -16, 1, -127)
		scroll.Position = UDim2.new(0, 8, 0, 105)
		scroll.BackgroundTransparency = 1
		scroll.ScrollBarThickness = 4
		scroll.ScrollBarImageColor3 = Color3.fromRGB(175, 95, 255)
		scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
		scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
		scroll.ZIndex = 26
		scroll.Visible = false
		scroll.Parent = panelFrame
		local list = Instance.new("UIListLayout")
		list.Padding = UDim.new(0, 5)
		list.SortOrder = Enum.SortOrder.LayoutOrder
		list.Parent = scroll
		Chat.scroll = scroll

		local sendBtn = Instance.new("TextButton")
		sendBtn.Name = "ZanzerChatSend"
		sendBtn.Text = "Send"
		sendBtn.Size = UDim2.new(0, 60, 0, 26)
		sendBtn.Position = UDim2.new(1, -68, 0, 60)
		sendBtn.ZIndex = 27
		sendBtn.Visible = false
		sendBtn.Parent = panelFrame
		styleVibrantBtn(sendBtn, rgb(255, 115, 45), rgb(255, 45, 145), 11)
		Chat.sendBtn = sendBtn

		local order = 0
		function Chat.add(role, text)
			order = order + 1
			local l = Instance.new("TextLabel")
			l.Size = UDim2.new(1, -8, 0, 0)
			l.AutomaticSize = Enum.AutomaticSize.Y
			l.BackgroundColor3 = (role == "user") and rgb(66, 44, 128) or rgb(26, 40, 62)
			l.TextColor3 = rgb(255, 255, 255)
			l.Font = Enum.Font.Gotham
			l.TextSize = 11
			l.TextWrapped = true
			l.TextXAlignment = Enum.TextXAlignment.Left
			l.TextYAlignment = Enum.TextYAlignment.Top
			l.LayoutOrder = order
		l.ZIndex = 27
			l.Text = ((role == "user") and "You: " or "AI: ") .. text
			l.Parent = scroll
			Instance.new("UICorner", l).CornerRadius = UDim.new(0, 8)
			local pad = Instance.new("UIPadding", l)
			pad.PaddingLeft = UDim.new(0, 7)
			pad.PaddingRight = UDim.new(0, 7)
			pad.PaddingTop = UDim.new(0, 5)
			pad.PaddingBottom = UDim.new(0, 5)
			Chat.log[#Chat.log + 1] = l
			task.defer(function()
				task.wait()
				scroll.CanvasPosition = Vector2.new(0, 100000)
			end)
			return l
		end
		function Chat.setText(l, text)
			if l and l.Parent then
				l.Text = "AI: " .. text
				task.defer(function()
					task.wait()
					scroll.CanvasPosition = Vector2.new(0, 100000)
				end)
			end
		end
		function Chat.clear()
			for _, l in ipairs(Chat.log) do l:Destroy() end
			Chat.log = {}
			Chat.hist = {}
		end
		function Chat.show()
			if #Chat.log == 0 then
				Chat.add("ai", "Hi! I'm your shader AI. Describe the look you want in your own words, like 'rainy cyberpunk city at night with neon glow'. Then keep talking to tweak it: 'darker', 'more fog', 'add fireflies', 'make the sky purple'. I can also do face makeup: 'give me red lips and glitter'.\nCommands: /undo /reset /save name /load name /list /presets /clear")
			end
		end

		-- recipe <-> json
		local NUMK = {
			clock = { "clock", 0, 24 }, bright = { "bright", 0, 6 }, expo = { "expo", -1.5, 1.5 }, sat = { "sat", -1, 1 }, con = { "con", -1, 1 },
			bloom = { "bloomI", 0, 3 }, bloomSize = { "bloomS", 0, 56 }, rays = { "rays", 0, 1 }, fogEnd = { "fogEnd", 40, 20000 },
			atmo = { "atmoD", 0, 1 }, haze = { "haze", 0, 10 }, glare = { "glare", 0, 5 }, blur = { "blur", 0, 30 }, dof = { "dofF", 0, 1 },
			stars = { "stars", 0, 5000 }, vignette = { "vig", 0, 1 }, pcount = { "pscale", 0.3, 2 }, fov = { "fov", 40, 120 },
		}
		local COLK = { amb = "amb", out = "out", tint = "tint", fogColor = "fogCol", atmoColor = "atmoCol", atmoDecay = "atmoDecay" }
		local DYNOK = { rainbow = true, pulse = true, lightning = true, cycle = true, breathe = true, flicker = true, disco = true }

		local function toColor(v)
			if type(v) == "table" and #v >= 3 then
				local r, g, b = tonumber(v[1]), tonumber(v[2]), tonumber(v[3])
				if r and g and b then
					return Color3.fromRGB(clampN(r, 0, 255), clampN(g, 0, 255), clampN(b, 0, 255))
				end
			end
			return nil
		end
		local function copyR(base)
			local R = { dyn = {}, fx = {}, labels = {}, cols = {} }
			if base then
				for k, v in pairs(base) do
					if k ~= "dyn" and k ~= "fx" and k ~= "labels" and k ~= "cols" then R[k] = v end
				end
				for k, v in pairs(base.dyn or {}) do R.dyn[k] = v end
			end
			return R
		end

		function Chat.fromJson(j, base)
			local R = j.fresh and copyR(nil) or copyR(base)
			local changed = false
			for k, spec in pairs(NUMK) do
				local v = tonumber(j[k])
				if v then
					if k == "fogEnd" and v <= 0 then
						R.fogEnd = nil
					else
						R[spec[1]] = clampN(v, spec[2], spec[3])
					end
					changed = true
				end
			end
			for k, rk in pairs(COLK) do
				local c = toColor(j[k])
				if c then
					R[rk] = c
					changed = true
				end
			end
			if j.bars ~= nil then
				R.bars = (j.bars == true) or nil
				changed = true
			end
			if j.scan ~= nil then
				R.scan = (j.scan == true) and 1 or nil
				changed = true
			end
			if j.grain ~= nil then
				R.grain = (j.grain == true) and 1 or nil
				changed = true
			end
			if type(j.particles) == "string" then
				local pk = string.lower(j.particles)
				if Sh.PK[pk] then R.particles = pk else R.particles = nil end
				changed = true
			end
			if type(j.dyn) == "table" then
				R.dyn = {}
				for _, d in ipairs(j.dyn) do
					if type(d) == "string" and DYNOK[string.lower(d)] then R.dyn[string.lower(d)] = true end
				end
				changed = true
			end
			if j.fresh then changed = true end
			if changed then R.labels = { tostring(j.name or "AI look") } end
			return R, changed
		end

		local function c3(c)
			return { math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5) }
		end
		function Chat.toTable(R)
			local o = {}
			if not R then return o end
			for k, spec in pairs(NUMK) do
				local v = R[spec[1]]
				if v ~= nil then o[k] = math.floor(v * 100 + 0.5) / 100 end
			end
			for k, rk in pairs(COLK) do
				if R[rk] then o[k] = c3(R[rk]) end
			end
			o.bars = R.bars == true
			o.scan = R.scan ~= nil
			o.grain = R.grain ~= nil
			o.particles = R.particles or "none"
			local d = {}
			for k in pairs(R.dyn or {}) do d[#d + 1] = k end
			o.dyn = d
			return o
		end
		function Chat.state()
			local ok, js = pcall(function() return HttpService:JSONEncode(Chat.toTable(Sh.curR)) end)
			return ok and js or "{}"
		end

		-- saving
		local function persist()
			pcall(function()
				if writefile then writefile(SAVEFILE, HttpService:JSONEncode(Sh.saved)) end
			end)
		end
		function Sh.saveCurrent(name)
			if not Sh.curR then return "No shader to save yet" end
			Sh.saved[name] = Chat.toTable(Sh.curR)
			persist()
			return "Saved shader '" .. name .. "'"
		end
		function Sh.loadSaved(name)
			local t = Sh.saved[name]
			if not t then return "No saved shader called '" .. name .. "'" end
			local j = {}
			for k, v in pairs(t) do j[k] = v end
			j.fresh = true
			j.name = name
			local R = Chat.fromJson(j, nil)
			applyRecipe(R)
			Sh.lastText = describe(R)
			return "Loaded '" .. name .. "'"
		end
		function Sh.undo()
			local n = #Sh.stack
			if n == 0 then return "Nothing to undo" end
			local prev = Sh.stack[n]
			Sh.stack[n] = nil
			if prev then
				Sh.noPush = true
				applyRecipe(prev)
				Sh.noPush = false
				Sh.lastText = describe(prev)
			else
				resetShader()
			end
			return "Undid the last change"
		end

		-- AI request
		local SYSTEM = [=[You are the shader designer inside a Roblox script. The player chats with you in any language and describes the look they want. They can also ask for small changes like "darker", "more fog", "less blur", "add rain", "make the sky purple". Reply with ONE JSON object only. No markdown, no code fences, no text outside the JSON.
	Keys (all optional except reply):
	reply: string, max 150 chars, friendly, say what you did
	name: string, short name of the look
	fresh: true if the player wants a completely new look (then give a full recipe), otherwise only include the keys you want to CHANGE from the current state
	clock: 0-24 (time of day), bright: 0-6, expo: -1..1, sat: -1..1, con: -1..1
	amb, out, tint: [r,g,b] 0-255 (ambient light, outdoor ambient, color grading tint)
	bloom: 0-3, bloomSize: 0-56, rays: 0-1 (sun rays), blur: 0-30, dof: 0-1 (depth of field)
	atmo: 0-1 (fog density), atmoColor: [r,g,b], atmoDecay: [r,g,b], haze: 0-10, glare: 0-5
	fogEnd: 60-5000 (distance fog end, 0 = no fog), fogColor: [r,g,b]
	stars: 0-5000, vignette: 0-1, bars: true/false (cinema bars), scan: true/false (scanlines), grain: true/false, fov: 40-120
	particles: none, rain, neonrain, snow, blizzard, embers, petals, leaves, stars, fireflies, bubbles, matrix, ash, confetti, dust, sand, spores, bokeh
	pcount: 0.3-2 (particle amount)
	dyn: array of rainbow, pulse, lightning, cycle, breathe, flicker, disco (animated effects)
	makeup: string, optional short face makeup description like "red lips, winged liner, glitter"
	reset: true to remove the whole shader
	If the player is only chatting or asking a question, return just {"reply":"..."}.]=]

		local function doRequest(url, bodyTbl, headers)
			local fn = request or http_request or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request)
			if not fn then return nil, "no HTTP function in this executor" end
			local okE, body = pcall(function() return HttpService:JSONEncode(bodyTbl) end)
			if not okE then return nil, "encode failed" end
			local hdr = { ["Content-Type"] = "application/json" }
			if headers then
				for k, v in pairs(headers) do hdr[k] = v end
			end
			local ok, res = pcall(fn, { Url = url, Method = "POST", Headers = hdr, Body = body })
			if not ok then return nil, tostring(res) end
			if type(res) ~= "table" then return nil, "bad response" end
			local code = tonumber(res.StatusCode or res.status_code) or 0
			if not (res.Success or (code >= 200 and code < 300)) then return nil, "HTTP " .. tostring(code) end
			return res.Body or res.body
		end
		local function contentOf(body)
			local okd, d = pcall(function() return HttpService:JSONDecode(body) end)
			if okd and type(d) == "table" then
				if d.choices and d.choices[1] and d.choices[1].message and d.choices[1].message.content then
					return tostring(d.choices[1].message.content)
				end
				if d.reply then return body end
				if d.content then return tostring(d.content) end
			end
			return body
		end
		local function parseJson(text)
			local a = string.find(text, "{", 1, true)
			if not a then return nil end
			local b = nil
			for i = #text, a, -1 do
				if string.sub(text, i, i) == "}" then
					b = i
					break
				end
			end
			if not b then return nil end
			local okd, d = pcall(function() return HttpService:JSONDecode(string.sub(text, a, b)) end)
			if okd and type(d) == "table" then return d end
			return nil
		end

		function Chat.ask(userText)
			local msgs = { { role = "system", content = SYSTEM .. "\nCURRENT STATE JSON: " .. Chat.state() } }
			for i = math.max(1, #Chat.hist - 7), #Chat.hist do
				msgs[#msgs + 1] = Chat.hist[i]
			end
			msgs[#msgs + 1] = { role = "user", content = userText }
			local eps = {}
			local g = getgenv and getgenv() or {}
			if g.ZANZER_AI_URL then
				eps[#eps + 1] = { g.ZANZER_AI_URL, { model = g.ZANZER_AI_MODEL or "gpt-4o-mini", messages = msgs, temperature = 0.7 }, g.ZANZER_AI_KEY and { Authorization = "Bearer " .. g.ZANZER_AI_KEY } or nil }
			end
			eps[#eps + 1] = { "https://text.pollinations.ai/openai", { model = "openai", messages = msgs, temperature = 0.7, private = true } }
			eps[#eps + 1] = { "https://text.pollinations.ai/", { model = "openai", messages = msgs, private = true } }
			local lastErr = "no answer"
			for _, e in ipairs(eps) do
				local body, err = doRequest(e[1], e[2], e[3])
				if body and #body > 0 then return contentOf(body) end
				lastErr = err or lastErr
			end
			return nil, lastErr
		end

		local function remember(role, text)
			Chat.hist[#Chat.hist + 1] = { role = role, content = text }
			while #Chat.hist > 20 do table.remove(Chat.hist, 1) end
		end

		function Chat.process(text)
			local bubble = Chat.add("ai", "thinking...")
			local reply, err = Chat.ask(text)
			if not reply then
				local msg = generateAIShader(text)
				Chat.setText(bubble, "I can't reach the AI right now (" .. tostring(err) .. "), so I used the built-in parser.\n" .. msg)
				Chat.busy = false
				return
			end
			local j = parseJson(reply)
			remember("user", text)
			if not j then
				local plain = string.sub(reply, 1, 500)
				Chat.setText(bubble, plain)
				remember("assistant", plain)
				Chat.busy = false
				return
			end
			local say = tostring(j.reply or "Done.")
			if j.reset == true then
				resetShader()
				say = say .. "\n[shader removed]"
			else
				local R, changed = Chat.fromJson(j, Sh.curR)
				if changed then
					applyRecipe(R)
					local text2 = describe(R)
					Sh.lastText = text2
					Sh.lastPrompt = text
					table.insert(Sh.history, 1, text)
					while #Sh.history > 6 do table.remove(Sh.history) end
					say = say .. "\n[" .. text2 .. "]"
				end
			end
			if type(j.makeup) == "string" and j.makeup ~= "" then
				local okM = Makeup.apply(Makeup.parse(j.makeup), j.makeup)
				if okM then say = say .. "\n[makeup: " .. j.makeup .. "]" end
			end
			Chat.setText(bubble, say)
			remember("assistant", tostring(j.reply or "ok"))
			Chat.busy = false
		end

		function Chat.submit(raw)
			local text = string.gsub(tostring(raw or ""), "^%s+", "")
			text = string.gsub(text, "%s+$", "")
			if text == "" then return end
			if Chat.busy then
				notify("The AI is still thinking...")
				return
			end
			local low = string.lower(text)
			Chat.add("user", text)
			if low == "/clear" then
				Chat.clear()
				Chat.show()
			elseif low == "/presets" then
				Sh.presetMode = true
				if Chat.refresh then Chat.refresh() end
			elseif low == "/reset" then
				resetShader()
				Chat.add("ai", "Shader removed.")
			elseif low == "/undo" or low == "undo" then
				Chat.add("ai", Sh.undo())
			elseif string.sub(low, 1, 6) == "/save " then
				Chat.add("ai", Sh.saveCurrent(string.sub(text, 7)))
			elseif string.sub(low, 1, 6) == "/load " then
				Chat.add("ai", Sh.loadSaved(string.sub(text, 7)))
			elseif low == "/list" then
				local names = {}
				for k in pairs(Sh.saved) do names[#names + 1] = k end
				Chat.add("ai", (#names > 0) and ("Saved shaders: " .. table.concat(names, ", ")) or "No saved shaders yet. Use /save name")
			elseif low == "/help" then
				Chat.add("ai", "Just talk to me about the look you want. Commands: /undo /reset /save name /load name /list /presets /clear")
			else
				Chat.busy = true
				task.spawn(function()
					local ok, e = pcall(Chat.process, text)
					if not ok then
						Chat.busy = false
						Chat.add("ai", "Something broke: " .. tostring(e))
					end
				end)
			end
		end

		sendBtn.MouseButton1Click:Connect(function()
			local t = searchBox.Text
			searchBox.Text = ""
			Chat.submit(t)
		end)
	end


	-- ===== Wearing helpers (take off / get off) =====
	local Wear = { stack = {} }
	local function wearPush(list)
		if #list > 0 then
			Wear.stack[#Wear.stack + 1] = list
			while #Wear.stack > 30 do table.remove(Wear.stack, 1) end
		end
	end

	local function accKind(acc)
		local h = acc:FindFirstChild("Handle")
		local att = h and h:FindFirstChildOfClass("Attachment")
		local n = att and string.lower(att.Name) or ""
		if string.find(n, "hair", 1, true) then return "hair" end
		if string.find(n, "face", 1, true) then return "face" end
		if string.find(n, "hat", 1, true) or acc:IsA("Hat") then return "hat" end
		return "other"
	end

	local function takeOffCategory(kind)
		local char = player.Character
		if not char then
			notify("No character found")
			return
		end
		local removed = 0
		local function kill(inst)
			pcall(function() inst:Destroy() end)
			removed = removed + 1
		end
		if kind == "last" then
			local grp = table.remove(Wear.stack)
			if not grp then
				notify("Nothing of yours to take off yet")
				return
			end
			for _, inst in ipairs(grp) do
				if inst and inst.Parent then kill(inst) end
			end
			notify("Took off the last item")
			return
		end
		if kind == "tools" then
			local bp = player:FindFirstChildOfClass("Backpack")
			for _, t in ipairs(char:GetChildren()) do
				if t:IsA("Tool") then kill(t) end
			end
			if bp then
				for _, t in ipairs(bp:GetChildren()) do
					if t:IsA("Tool") then kill(t) end
				end
			end
			notify("Cleared hand & backpack tools")
			return
		end
		if kind == "makeup" then
			Makeup.clear()
			for _, item in ipairs(char:GetChildren()) do
				if item:IsA("Accoutrement") and accKind(item) == "face" then kill(item) end
			end
			notify("Makeup taken off")
			return
		end
		for _, item in ipairs(char:GetChildren()) do
			if item:IsA("Accoutrement") then
				local k = accKind(item)
				if kind == "all" or (kind == "hats" and (k == "hat" or k == "other")) or (kind == "hair" and k == "hair") then
					kill(item)
				end
			elseif kind == "all" or kind == "clothes" then
				if item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") then kill(item) end
			end
		end
		if kind == "all" then
			Makeup.clear()
			Wear.stack = {}
		end
		notify(tostring(removed) .. " item(s) taken off")
	end

	local function getOff()
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		orbitTargetPlr = nil
		frozenEnabled = false
		E.on.orbit = false
		E.on.selfie = false
		E.camMode(nil)
		if root then root.Anchored = false end
		if hum then
			local wasSeated = hum.Sit or hum.SeatPart ~= nil
			hum.Sit = false
			hum.PlatformStand = false
			if wasSeated then hum.Jump = true end
			pcall(function() Workspace.CurrentCamera.CameraSubject = hum end)
		end
		notify("Got off: seat, orbit, freeze & spectate released")
	end


	local function refreshRigBadge()
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then
			statusBadge.Text = (hum.RigType == Enum.HumanoidRigType.R6) and "R6" or "R15"
		end
	end

	local function clearCustomOverlays()
		for _, inst in ipairs(customAppliedParts) do
			if inst and inst.Parent then pcall(function() inst:Destroy() end) end
		end
		table.clear(customAppliedParts)
	end

	local function unstickCharacter()
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if root then root.Anchored = false end
		if hum then
			hum.Sit = false
			hum.PlatformStand = false
			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
		end
		if char then
			for _, p in ipairs(char:GetDescendants()) do
				if p:IsA("BasePart") and p.Name == "HumanoidRootPart" then
					p.CanCollide = false
				end
			end
		end
		notify("Unstuck character state")
	end

	-- ===== Body-part engine (bundles / Korblox / heads) + manual scaler =====
	-- NOTE: everything lives in the E table on purpose (the main function is at Lua's local-variable limit).
	E.Body = { recs = {}, wear = {}, cache = {} }
	E.Log = { lines = {}, last = "(nothing yet)" }
	function E.Log.add(msg)
		msg = tostring(msg)
		E.Log.last = msg
		table.insert(E.Log.lines, 1, string.format("%.1f  ", os.clock() % 1000) .. msg)
		while #E.Log.lines > 80 do table.remove(E.Log.lines) end
		local lb = E.Log.label
		if lb and lb.Parent then lb.Text = table.concat(E.Log.lines, "\n") end
		if writefile then pcall(writefile, "ZanzerStudio_log.txt", table.concat(E.Log.lines, "\n")) end
	end
	function E.Body.onDeath()
		if E.Body.lastApply and os.clock() - E.Body.lastApply < 12 then
			E.Body.wear = {}
			notify("You died right after a body swap - auto re-apply is off. Open the Log tab.")
		end
	end
	E.Man = { f = nil, orig = nil, char = nil, engineWorked = false }
	E.ONE = Vector3.new(1, 1, 1)
	E.R15N = {
		Head = true, UpperTorso = true, LowerTorso = true,
		LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
		RightUpperArm = true, RightLowerArm = true, RightHand = true,
		LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
		RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
	}
	E.R6N = { Head = true, Torso = true, ["Left Arm"] = true, ["Right Arm"] = true, ["Left Leg"] = true, ["Right Leg"] = true }
	E.BODYTYPES = { Head = true, Torso = true, LeftArm = true, RightArm = true, LeftLeg = true, RightLeg = true, DynamicHead = true }
	E.TYPEPROP = { [11] = "Shirt", [12] = "Pants", [79] = "Head", [17] = "Head", [18] = "Face", [27] = "Torso", [28] = "RightArm", [29] = "LeftArm", [30] = "LeftLeg", [31] = "RightLeg" }

	E.PROPNAME = { Head = "Head", Torso = "UpperTorso", RightArm = "RightUpperArm", LeftArm = "LeftUpperArm", LeftLeg = "LeftUpperLeg", RightLeg = "RightUpperLeg" }

	function E.typeName(x)
		return string.match(tostring(x or ""), "([%w_]+)$") or ""
	end

	function E.newScale()
		local s = savedDesc
		return {
			h = (s and s.HeightScale) or 1,
			w = (s and s.WidthScale) or 1,
			d = (s and s.DepthScale) or 1,
			head = (s and s.HeadScale) or 1,
		}
	end

	-- ---------- manual scaler (works even when the game blocks the normal scale values) ----------
	function E.Man.factorOf(part, f)
		if not part or part.Name == "HumanoidRootPart" then return E.ONE end
		if part.Name == "Head" then return Vector3.new(f.head, f.head, f.head) end
		local par = part.Parent
		if par and par:IsA("Accoutrement") then
			local w = part:FindFirstChild("AccessoryWeld")
			local p0 = w and w.Part0
			if p0 and p0 ~= part and not (p0.Parent and p0.Parent:IsA("Accoutrement")) then
				return E.Man.factorOf(p0, f)
			end
			local att = part:FindFirstChildOfClass("Attachment")
			local n = att and string.lower(att.Name) or ""
			if string.find(n, "hat", 1, true) or string.find(n, "hair", 1, true) or string.find(n, "face", 1, true) then
				return Vector3.new(f.head, f.head, f.head)
			end
		end
		return Vector3.new(f.w, f.h, f.d)
	end

	function E.Man.capture(char)
		if E.Man.char ~= char or not E.Man.orig then
			E.Man.char = char
			E.Man.orig = { parts = {}, joints = {}, atts = {}, meshes = {}, hip = nil }
		end
		local o = E.Man.orig
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum and not o.hip then o.hip = hum.HipHeight end
		for _, d in ipairs(char:GetDescendants()) do
			if not d:FindFirstAncestorWhichIsA("Tool") then
				if d:IsA("BasePart") then
					if d.Name ~= "HumanoidRootPart" and not o.parts[d] then o.parts[d] = d.Size end
				elseif (d:IsA("Motor6D") or d:IsA("Weld")) and d.Name ~= "RightGrip" then
					if not o.joints[d] then o.joints[d] = { d.C0, d.C1 } end
				elseif d:IsA("Attachment") then
					if not o.atts[d] then o.atts[d] = d.CFrame end
				elseif d:IsA("SpecialMesh") then
					if not o.meshes[d] then o.meshes[d] = { d.Scale, d.Offset } end
				end
			end
		end
	end

	function E.Man.apply(hS, wS, dS, hdS)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not char or not hum then return false end
		E.Man.capture(char)
		local o = E.Man.orig
		local f = { h = hS, w = wS, d = dS, head = hdS }
		E.Man.f = f
		for p, s in pairs(o.parts) do
			if p.Parent then
				local v = E.Man.factorOf(p, f)
				pcall(function()
					p.Size = Vector3.new(
						math.clamp(s.X * v.X, 0.05, 2048),
						math.clamp(s.Y * v.Y, 0.05, 2048),
						math.clamp(s.Z * v.Z, 0.05, 2048)
					)
				end)
			end
		end
		for j, cs in pairs(o.joints) do
			if j.Parent then
				pcall(function()
					local v0 = E.Man.factorOf(j.Part0, f)
					local v1 = E.Man.factorOf(j.Part1, f)
					j.C0 = CFrame.new(cs[1].Position * v0) * (cs[1] - cs[1].Position)
					j.C1 = CFrame.new(cs[2].Position * v1) * (cs[2] - cs[2].Position)
				end)
			end
		end
		for a, cf in pairs(o.atts) do
			if a.Parent and a.Parent:IsA("BasePart") then
				pcall(function()
					local v = E.Man.factorOf(a.Parent, f)
					a.CFrame = CFrame.new(cf.Position * v) * (cf - cf.Position)
				end)
			end
		end
		for m, d in pairs(o.meshes) do
			if m.Parent and m.Parent:IsA("BasePart") then
				pcall(function()
					local v = E.Man.factorOf(m.Parent, f)
					m.Scale = d[1] * v
					m.Offset = d[2] * v
				end)
			end
		end
		if hum.RigType == Enum.HumanoidRigType.R15 and o.hip then
			pcall(function() hum.HipHeight = math.max(0, (o.hip + 1) * hS - 1) end)
		end
		return true
	end

	function E.Man.restore()
		local o = E.Man.orig
		if not o then return end
		for p, s in pairs(o.parts) do
			if p.Parent then pcall(function() p.Size = s end) end
		end
		for j, cs in pairs(o.joints) do
			if j.Parent then pcall(function() j.C0 = cs[1]; j.C1 = cs[2] end) end
		end
		for a, cf in pairs(o.atts) do
			if a.Parent then pcall(function() a.CFrame = cf end) end
		end
		for m, d in pairs(o.meshes) do
			if m.Parent then pcall(function() m.Scale = d[1]; m.Offset = d[2] end) end
		end
		local char = E.Man.char
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum and o.hip then pcall(function() hum.HipHeight = o.hip end) end
		E.Man.orig = nil
	end

	function E.Man.refresh()
		local f = E.Man.f
		if f then E.Man.apply(f.h, f.w, f.d, f.head) end
	end

	function E.Man.probe(char)
		local h = char and char:FindFirstChild("Head")
		local t = char and (char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
		return { h and h.Size, t and t.Size }
	end

	function E.Man.differs(a, b)
		for i = 1, 2 do
			local x, y = a[i], b[i]
			if x and y then
				if math.abs(y.X / math.max(x.X, 0.001) - 1) > 0.03
					or math.abs(y.Y / math.max(x.Y, 0.001) - 1) > 0.03
					or math.abs(y.Z / math.max(x.Z, 0.001) - 1) > 0.03 then
					return true
				end
			end
		end
		return false
	end

	-- ---------- body-part engine ----------
	-- ===== Body overlay: the bundle's body is drawn on top, your real parts are only hidden =====
	E.Over = { parts = {}, hidden = {}, conn = nil, valid = nil, blinkT = 3, blinkEnd = 0 }
	E.Over.JOINT = {
		Head = "NeckRigAttachment", UpperTorso = "WaistRigAttachment", LowerTorso = "RootRigAttachment",
		LeftUpperArm = "LeftShoulderRigAttachment", LeftLowerArm = "LeftElbowRigAttachment", LeftHand = "LeftWristRigAttachment",
		RightUpperArm = "RightShoulderRigAttachment", RightLowerArm = "RightElbowRigAttachment", RightHand = "RightWristRigAttachment",
		LeftUpperLeg = "LeftHipRigAttachment", LeftLowerLeg = "LeftKneeRigAttachment", LeftFoot = "LeftAnkleRigAttachment",
		RightUpperLeg = "RightHipRigAttachment", RightLowerLeg = "RightKneeRigAttachment", RightFoot = "RightAnkleRigAttachment",
	}
	E.Over.FACEPROPS = {
		"Corrugator", "EyesLookDown", "EyesLookLeft", "EyesLookRight", "EyesLookUp", "JawDrop", "JawLeft", "JawRight",
		"LeftBrowLowerer", "LeftCheekPuff", "LeftCheekRaiser", "LeftDimpler", "LeftEyeClosed", "LeftEyeUpperLidRaiser",
		"LeftInnerBrowRaiser", "LeftLipCornerDown", "LeftLipCornerPuller", "LeftLipStretcher", "LeftLowerLipDepressor",
		"LeftNoseWrinkler", "LeftOuterBrowRaiser", "LeftUpperLipRaiser", "LipPresser", "LipsTogether", "LowerLipSuck",
		"MouthLeft", "MouthRight", "Pucker", "RightBrowLowerer", "RightCheekPuff", "RightCheekRaiser", "RightDimpler",
		"RightEyeClosed", "RightEyeUpperLidRaiser", "RightInnerBrowRaiser", "RightLipCornerDown", "RightLipCornerPuller",
		"RightLipStretcher", "RightLowerLipDepressor", "RightNoseWrinkler", "RightOuterBrowRaiser", "RightUpperLipRaiser",
		"TongueDown", "TongueOut", "TongueUp", "UpperLipSuck",
	}

	E.Over.PARENT = {
		LowerTorso = "HumanoidRootPart", UpperTorso = "LowerTorso", Head = "UpperTorso",
		LeftUpperArm = "UpperTorso", LeftLowerArm = "LeftUpperArm", LeftHand = "LeftLowerArm",
		RightUpperArm = "UpperTorso", RightLowerArm = "RightUpperArm", RightHand = "RightLowerArm",
		LeftUpperLeg = "LowerTorso", LeftLowerLeg = "LeftUpperLeg", LeftFoot = "LeftLowerLeg",
		RightUpperLeg = "LowerTorso", RightLowerLeg = "RightUpperLeg", RightFoot = "RightLowerLeg",
	}
	E.Over.MOTOR = {
		LowerTorso = "Root", UpperTorso = "Waist", Head = "Neck",
		LeftUpperArm = "LeftShoulder", LeftLowerArm = "LeftElbow", LeftHand = "LeftWrist",
		RightUpperArm = "RightShoulder", RightLowerArm = "RightElbow", RightHand = "RightWrist",
		LeftUpperLeg = "LeftHip", LeftLowerLeg = "LeftKnee", LeftFoot = "LeftAnkle",
		RightUpperLeg = "RightHip", RightLowerLeg = "RightKnee", RightFoot = "RightAnkle",
	}
	E.Over.ORDER = {
		"LowerTorso", "UpperTorso", "Head", "LeftUpperArm", "LeftLowerArm", "LeftHand",
		"RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
		"RightUpperLeg", "RightLowerLeg", "RightFoot",
	}

	function E.Over.getFolder(char)
		local f = char:FindFirstChild("ZanzerOverlay")
		if not f then
			f = Instance.new("Folder")
			f.Name = "ZanzerOverlay"
			f.Parent = char
		end
		return f
	end

	function E.Over.put(char, name, src, tag)
		local real = char:FindFirstChild(name)
		if not real or not real:IsA("BasePart") then return false end
		local old = E.Over.parts[name]
		if old then pcall(function() old.clone:Destroy() end) end
		local c = src:Clone()
		for _, d in ipairs(c:GetDescendants()) do
			if d:IsA("JointInstance") or d:IsA("WeldConstraint") or d:IsA("BaseScript") or d:IsA("Constraint") then
				pcall(function() d:Destroy() end)
			end
		end
		c.Name = "Ov_" .. name
		c.Anchored = true
		c.CanCollide = false
		c.CanTouch = false
		c.CanQuery = false
		c.Massless = true
		c.Transparency = 0
		local sm0 = c:FindFirstChildOfClass("SpecialMesh")
		local textured = (c:IsA("MeshPart") and c.TextureID ~= "") or c:FindFirstChildOfClass("SurfaceAppearance") ~= nil
			or (sm0 ~= nil and sm0.TextureId ~= "")
		if not textured then c.Color = real.Color end
		if name == "Head" and not c:FindFirstChildOfClass("FaceControls") and not c:FindFirstChild("face") then
			local fd = real:FindFirstChild("face") or real:FindFirstChildWhichIsA("Decal")
			if fd then fd:Clone().Parent = c end
		end
		c.CFrame = real.CFrame
		c.Parent = E.Over.getFolder(char)
		if E.Over.hidden[real] == nil then E.Over.hidden[real] = real.Transparency end
		real.Transparency = 1
		E.Over.parts[name] = { clone = c, real = real, tag = tag, motor = nil }
		pcall(E.Over.link, name)
		E.Over.startTick()
		if name == "Head" then E.Over.startFace() end
		E.Log.add(name .. ": body overlay on (real part only hidden)")
		return true
	end

	function E.Over.clear(tag)
		for name, o in pairs(E.Over.parts) do
			if tag == nil or o.tag == tag then
				pcall(function() o.clone:Destroy() end)
				E.Over.parts[name] = nil
				if o.real and o.real.Parent and E.Over.hidden[o.real] ~= nil then
					pcall(function() o.real.Transparency = E.Over.hidden[o.real] end)
					E.Over.hidden[o.real] = nil
				end
			end
		end
		if next(E.Over.parts) == nil then
			E.Over.stopFace()
			E.Over.restoreHip()
		else
			E.Over.relink()
		end
	end

	-- places every overlay part on your real part so it follows every animation
	function E.Over.link(name)
		local o = E.Over.parts[name]
		if not o or not o.clone.Parent or not o.real.Parent then return end
		local an = E.Over.JOINT[name]
		local ra = an and o.real:FindFirstChild(an)
		local ca = an and o.clone:FindFirstChild(an)
		if ra and ca and ra:IsA("Attachment") and ca:IsA("Attachment") then
			o.off = ra.CFrame * ca.CFrame:Inverse()
		else
			o.off = CFrame.new()
		end
		if o.motor then pcall(function() o.motor:Destroy() end) o.motor = nil end
		o.rm = nil
		o.clone.Anchored = true
		o.clone.CFrame = o.real.CFrame * o.off
	end

	function E.Over.relink()
		for _, name in ipairs(E.Over.ORDER) do
			if E.Over.parts[name] then pcall(E.Over.link, name) end
		end
	end

	-- copies your animation pose onto the new body every frame.
	-- each part hangs from its parent by the matching joint points, exactly like a real rig,
	-- so arms, legs and torso of a different size still connect with no overlap.
	function E.Over.startTick()
		if E.Over.tconn then return end
		E.Over.tconn = game:GetService("RunService").RenderStepped:Connect(function()
			local char = player.Character
			if not char then return end
			for _, name in ipairs(E.Over.ORDER) do
				local o = E.Over.parts[name]
				if o and o.clone.Parent and o.real.Parent then
					local an = E.Over.JOINT[name]
					local pname = E.Over.PARENT[name]
					local po = E.Over.parts[pname]
					local pPart = (po and po.clone.Parent and po.clone) or char:FindFirstChild(pname)
					local pa = pPart and an and pPart:FindFirstChild(an)
					local ca = an and o.clone:FindFirstChild(an)
					local rm = o.rm
					if not (rm and rm.Parent) then
						rm = o.real:FindFirstChild(E.Over.MOTOR[name])
						o.rm = rm
					end
					local rp = char:FindFirstChild(pname)
					local rpa = rp and an and rp:FindFirstChild(an)
					local rca = an and o.real:FindFirstChild(an)
					if pa and ca and rpa and rca and pa:IsA("Attachment") and ca:IsA("Attachment") and rpa:IsA("Attachment") and rca:IsA("Attachment") then
						-- how the real joint is bent right now
						local tr = (rp.CFrame * rpa.CFrame):Inverse() * (o.real.CFrame * rca.CFrame)
						o.clone.CFrame = pPart.CFrame * pa.CFrame * tr * ca.CFrame:Inverse()
					elseif o.off then
						o.clone.CFrame = o.real.CFrame * o.off
					end
				end
			end
		end)
	end

	function E.Over.lowest(parts)
		local low = math.huge
		for _, p in ipairs(parts) do
			local cf, s = p.CFrame, p.Size
			local ext = (math.abs(cf.RightVector.Y) * s.X + math.abs(cf.UpVector.Y) * s.Y + math.abs(cf.LookVector.Y) * s.Z) / 2
			low = math.min(low, cf.Position.Y - ext)
		end
		return low
	end

	function E.Over.restoreHip()
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum and E.Over.hipBase and not E.Body.hip then
			pcall(function() hum.HipHeight = E.Over.hipBase end)
		end
		E.Over.hipBase = nil
	end

	-- moves your HipHeight so the new feet touch the floor
	function E.Over.autoHip()
		E.Over.hipTok = (E.Over.hipTok or 0) + 1
		local tok = E.Over.hipTok
		task.spawn(function()
			task.wait(0.7)
			if tok ~= E.Over.hipTok or E.Body.hip then return end
			local char = player.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if not hum or not hrp then return end
			local legNames = { "LeftFoot", "RightFoot", "LeftLowerLeg", "RightLowerLeg", "LeftUpperLeg", "RightUpperLeg" }
			local ov = {}
			for _, n in ipairs(legNames) do
				local o = E.Over.parts[n]
				if o and o.clone.Parent then ov[#ov + 1] = o.clone end
			end
			if #ov == 0 then
				E.Over.restoreHip()
				return
			end
			local waited = 0
			while hum.FloorMaterial == Enum.Material.Air and waited < 2 do
				task.wait(0.1)
				waited = waited + 0.1
			end
			if tok ~= E.Over.hipTok then return end
			local rp = RaycastParams.new()
			rp.FilterType = Enum.RaycastFilterType.Exclude
			rp.FilterDescendantsInstances = { char }
			local res = Workspace:Raycast(hrp.Position, Vector3.new(0, -30, 0), rp)
			if not res then return end
			local delta = res.Position.Y - E.Over.lowest(ov)
			if math.abs(delta) < 0.05 then return end
			delta = math.clamp(delta, -3, 3)
			if not E.Over.hipBase then E.Over.hipBase = hum.HipHeight end
			local newHip = math.clamp(hum.HipHeight + delta, 0, 10)
			pcall(function() hum.HipHeight = newHip end)
			E.Log.add(string.format("feet auto-fixed: HipHeight %.2f -> %.2f", hum.HipHeight, newHip))
		end)
	end

	function E.Over.has(tag)
		for _, o in pairs(E.Over.parts) do
			if o.tag == tag and o.clone.Parent then return true end
		end
		return false
	end

	function E.Over.stopFace()
		if E.Over.conn then
			pcall(function() E.Over.conn:Disconnect() end)
			E.Over.conn = nil
		end
		if E.Over.tconn then
			pcall(function() E.Over.tconn:Disconnect() end)
			E.Over.tconn = nil
		end
		E.Over.valid = nil
	end

	-- the new head copies your real face (or just blinks) so the mouth/eyes stay alive
	function E.Over.startFace()
		if E.Over.conn then return end
		E.Over.valid = nil
		E.Over.conn = game:GetService("RunService").Heartbeat:Connect(function(dt)
			local o = E.Over.parts.Head
			if not o or not o.clone.Parent then return end
			local ofc = o.clone:FindFirstChildOfClass("FaceControls")
			if not ofc then return end
			local rfc = o.real:FindFirstChildOfClass("FaceControls")
			if rfc then
				if not E.Over.valid then
					E.Over.valid = {}
					for _, p in ipairs(E.Over.FACEPROPS) do
						if pcall(function() ofc[p] = rfc[p] end) then E.Over.valid[#E.Over.valid + 1] = p end
					end
				end
				pcall(function()
					for _, p in ipairs(E.Over.valid) do ofc[p] = rfc[p] end
				end)
			else
				E.Over.blinkT = E.Over.blinkT - dt
				if E.Over.blinkT <= 0 then
					E.Over.blinkT = 3 + math.random() * 3
					E.Over.blinkEnd = 0.12
				end
				local closing = E.Over.blinkEnd > 0
				if closing then E.Over.blinkEnd = E.Over.blinkEnd - dt end
				pcall(function()
					local v = closing and 1 or 0
					ofc.LeftEyeClosed = v
					ofc.RightEyeClosed = v
				end)
			end
		end)
	end

	function E.Body.guardBegin(hum)
		if not hum then return end
		E.Body.lastApply = os.clock()
		E.Body.guardTok = (E.Body.guardTok or 0) + 1
		E.Body.guardUntil = os.clock() + 60
		if E.Body.neckOrig == nil then E.Body.neckOrig = hum.RequiresNeck end
		pcall(function() hum.RequiresNeck = false end)
		pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end)
		if E.Body.guardConn then pcall(function() E.Body.guardConn:Disconnect() end) end
		E.Body.guardConn = hum.HealthChanged:Connect(function(h)
			if h <= 0 and os.clock() < (E.Body.guardUntil or 0) then
				E.Log.add("health hit 0 during a swap - putting it back")
				pcall(function() hum.Health = math.max(hum.MaxHealth, 1) end)
			end
		end)
		E.Log.add("guard ON (death blocked)")
	end

	function E.Body.guardEnd(hum)
		local tok = E.Body.guardTok
		E.Body.guardUntil = os.clock() + 6
		task.delay(6.5, function()
			if E.Body.guardTok ~= tok then return end
			if hum and hum.Parent then
				if hum.Health <= 0 then pcall(function() hum.Health = math.max(hum.MaxHealth, 1) end) end
				pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true) end)
			end
			if E.Body.guardConn then
				pcall(function() E.Body.guardConn:Disconnect() end)
				E.Body.guardConn = nil
			end
			E.Log.add("guard OFF")
		end)
	end

	function E.Body.repoint(char, from, to)
		for _, j in ipairs(char:GetDescendants()) do
			if j:IsA("JointInstance") or j:IsA("WeldConstraint") then
				if j.Part0 == from then j.Part0 = to end
				if j.Part1 == from then j.Part1 = to end
			end
		end
	end

	function E.Body.realign(char, head)
		for _, acc in ipairs(char:GetChildren()) do
			if acc:IsA("Accoutrement") then
				local handle = acc:FindFirstChild("Handle")
				local w = handle and handle:FindFirstChild("AccessoryWeld")
				if w and w.Part0 == head then
					local att = handle:FindFirstChildWhichIsA("Attachment")
					local na = att and head:FindFirstChild(att.Name)
					if na and na:IsA("Attachment") then
						pcall(function() w.C0 = na.CFrame end)
					end
				end
			end
		end
	end

	function E.Body.faceLoop()
		E.Over.startFace()
	end

	function E.Body.cloneSwap(char, target, src, tag, rec)
		local c = src:Clone()
		for _, ch in ipairs(c:GetDescendants()) do
			if ch:IsA("JointInstance") or ch:IsA("WeldConstraint") or ch:IsA("BaseScript") then
				pcall(function() ch:Destroy() end)
			end
		end
		c.Name = target.Name
		c.Anchored = false
		c.CanCollide = target.CanCollide
		local sm0 = c:FindFirstChildOfClass("SpecialMesh")
		local textured = (c:IsA("MeshPart") and c.TextureID ~= "") or c:FindFirstChildOfClass("SurfaceAppearance") ~= nil
			or (sm0 ~= nil and sm0.TextureId ~= "")
		if not textured then c.Color = target.Color end
		-- keep the classic face (mouth etc.) when the new head has no dynamic face of its own
		if target.Name == "Head" and not c:FindFirstChildOfClass("FaceControls") and not c:FindFirstChild("face") then
			local fd = target:FindFirstChild("face") or target:FindFirstChildWhichIsA("Decal")
			if fd then fd:Clone().Parent = c end
		end
		c.CFrame = target.CFrame
		c.Parent = char
		E.Body.repoint(char, target, c)
		if rec then
			rec.clone = c
			rec.tag = tag
			pcall(function() target:Destroy() end)
		else
			target.Parent = nil
			E.Body.recs[#E.Body.recs + 1] = { tag = tag, kind = "clone", orig = target, clone = c }
		end
		if c.Name == "Head" then E.Body.realign(char, c) end
		return true
	end

	function E.Body.swapPart(char, target, src, tag)
		local isClone, rec = false, nil
		for _, r in ipairs(E.Body.recs) do
			if r.kind == "clone" and r.clone == target then isClone = true; rec = r; break end
			if r.kind ~= "clone" and r.inst == target then rec = r; break end
		end

		if target:IsA("MeshPart") and src:IsA("MeshPart") then
			local ratio = E.ONE
			local o = target.OriginalSize
			if o.X > 0.001 and o.Y > 0.001 and o.Z > 0.001 then
				ratio = Vector3.new(
					math.clamp(target.Size.X / o.X, 0.2, 6),
					math.clamp(target.Size.Y / o.Y, 0.2, 6),
					math.clamp(target.Size.Z / o.Z, 0.2, 6)
				)
			end
			local created = false
			if not rec and not isClone then
				rec = { tag = tag, kind = "mesh", inst = target, mesh = target.MeshId, tex = target.TextureID,
					size = target.Size, color = target.Color, atts = {}, sa = nil, ref = nil }
				for _, a in ipairs(target:GetChildren()) do
					if a:IsA("Attachment") then rec.atts[a] = a.CFrame end
				end
				local sa0 = target:FindFirstChildOfClass("SurfaceAppearance")
				if sa0 then rec.sa = sa0:Clone() end
				pcall(function() rec.ref = target:Clone() end)
				E.Body.recs[#E.Body.recs + 1] = rec
				created = true
			end
			if rec then rec.tag = tag end

			local ok = pcall(function() target.MeshId = src.MeshId end)
			if not ok or target.MeshId ~= src.MeshId then
				ok = pcall(function() target:ApplyMesh(src) end) and (target.MeshId == src.MeshId)
			end
			if ok then
				pcall(function() target.TextureID = src.TextureID end)
				local oldSA = target:FindFirstChildOfClass("SurfaceAppearance")
				if oldSA then oldSA:Destroy() end
				local newSA = src:FindFirstChildOfClass("SurfaceAppearance")
				if newSA then newSA:Clone().Parent = target end
				if src.TextureID ~= "" or newSA then
					pcall(function() target.Color = src.Color end)
				end
				pcall(function()
					target.Size = Vector3.new(src.Size.X * ratio.X, src.Size.Y * ratio.Y, src.Size.Z * ratio.Z)
				end)
				for _, sa in ipairs(src:GetChildren()) do
					if sa:IsA("Attachment") then
						local ta = target:FindFirstChild(sa.Name)
						if ta and ta:IsA("Attachment") then
							pcall(function()
								ta.CFrame = CFrame.new(sa.CFrame.Position * ratio) * (sa.CFrame - sa.CFrame.Position)
							end)
						end
					end
				end
				if rec then rec.newMesh = target.MeshId end
				E.Log.add(target.Name .. ": mesh changed in place")
				if target.Name == "Head" then
					pcall(E.Body.copyHeadExtras, target, src, rec)
					E.Body.faceLoop()
				end
				return true
			end
			E.Log.add(target.Name .. ": game blocks changing MeshId")
			if created then table.remove(E.Body.recs, #E.Body.recs) end
		elseif not target:IsA("MeshPart") then
			local sm = src:FindFirstChildOfClass("SpecialMesh")
			local tm = target:FindFirstChildOfClass("SpecialMesh")
			if sm and tm then
				if not rec then
					rec = { tag = tag, kind = "special", inst = target, tm = tm, mesh = tm.MeshId, tex = tm.TextureId,
						scale = tm.Scale, off = tm.Offset, mtype = tm.MeshType }
					E.Body.recs[#E.Body.recs + 1] = rec
				end
				rec.tag = tag
				local ok = pcall(function()
					tm.MeshType = sm.MeshType
					tm.MeshId = sm.MeshId
					tm.TextureId = sm.TextureId
					tm.Scale = sm.Scale
					tm.Offset = sm.Offset
				end)
				if ok then return true end
			end
		end

		-- replacing the real part can kill your character, so it is off unless forced
		if E.Body.allowClone then
			return E.Body.cloneSwap(char, target, src, tag, isClone and rec or nil)
		end
		return false
	end

	-- dynamic-head face stuff (FaceControls, bones) and the classic face decal, copied in place
	function E.Body.copyHeadExtras(target, src, rec)
		local function isExtra(o)
			return o:IsA("FaceControls") or o:IsA("Bone") or o:IsA("Decal")
		end
		if rec and not rec.oldExtras then
			rec.oldExtras = {}
			for _, ch in ipairs(target:GetChildren()) do
				if isExtra(ch) then rec.oldExtras[#rec.oldExtras + 1] = ch:Clone() end
			end
		end
		local srcHasFace = false
		for _, ch in ipairs(src:GetChildren()) do
			if isExtra(ch) then srcHasFace = true end
		end
		if not srcHasFace then return end
		for _, ch in ipairs(target:GetChildren()) do
			if isExtra(ch) then pcall(function() ch:Destroy() end) end
		end
		for _, ch in ipairs(src:GetChildren()) do
			if isExtra(ch) then
				pcall(function() ch:Clone().Parent = target end)
			end
		end
	end

	function E.Body.applyParts(obj, tag, allowed)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not char or not hum then return 0 end
		if hum.RigType ~= Enum.HumanoidRigType.R15 then
			E.Log.add("this avatar is R6 - body overlays need R15")
			return 0
		end
		local roots = {}
		for _, nm in ipairs({ "R15ArtistIntent", "R15Fixed" }) do
			local fld = obj:FindFirstChild(nm, true)
			if fld then roots[#roots + 1] = fld end
		end
		roots[#roots + 1] = obj
		local found = {}
		for _, root in ipairs(roots) do
			for _, d in ipairs(root:GetDescendants()) do
				if d:IsA("BasePart") and E.R15N[d.Name] and ((not allowed) or allowed[d.Name]) and not found[d.Name]
					and not d:FindFirstAncestorWhichIsA("Accoutrement") then
					found[d.Name] = d
				end
			end
		end
		local n = 0
		for name, src in pairs(found) do
			local ok, res = pcall(E.Over.put, char, name, src, tag)
			if ok and res then n = n + 1 end
		end
		if n > 0 then
			E.Over.relink()
			E.Over.autoHip()
		end
		return n
	end

	function E.Body.applyExtras(obj, mode)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not char or not hum then return 0 end
		local n = 0
		local made = {}
		for _, d in ipairs(obj:GetChildren()) do
			if mode == true and d:IsA("Accoutrement") then
				local c = d:Clone()
				if E.attach and E.attach(c, char, hum) then
					made[#made + 1] = c
					n = n + 1
				else
					c:Destroy()
				end
			elseif mode == true and (d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic")) then
				for _, old in ipairs(char:GetChildren()) do
					if old.ClassName == d.ClassName then old:Destroy() end
				end
				local c = d:Clone()
				c.Parent = char
				made[#made + 1] = c
				n = n + 1
			elseif d:IsA("Decal") then
				local head = char:FindFirstChild("Head")
				if head and not head:FindFirstChildOfClass("FaceControls") then
					local oldFace = head:FindFirstChild("face")
					if oldFace then oldFace:Destroy() end
					local c = d:Clone()
					c.Name = "face"
					c.Parent = head
					made[#made + 1] = c
					n = n + 1
				end
			end
		end
		for _, inst in ipairs(made) do table.insert(customAppliedParts, inst) end
		wearPush(made)
		return n
	end

	function E.Body.wearAsset(id, tag, extras, allowed)
		local obj = E.Body.cache[id]
		if not obj then
			local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
			if ok and objs and #objs > 0 then
				local holder = Instance.new("Folder")
				for _, o in ipairs(objs) do o.Parent = holder end
				obj = holder
				E.Body.cache[id] = obj
			end
		end
		if not obj then return 0 end
		local n = E.Body.applyParts(obj, tag, allowed)
		if extras then n = n + E.Body.applyExtras(obj, extras) end
		return n
	end

	function E.Body.setWear(tag, ids, allowed, extras)
		E.Body.seq = (E.Body.seq or 0) + 1
		E.Body.wear[tag] = { ids = ids, allowed = allowed, extras = extras, seq = E.Body.seq }
	end

	function E.Body.bundleAssetIds(bundleId)
		local ids = {}
		local function take(items)
			for _, it in ipairs(items or {}) do
				local ty = tostring(it.Type or it.type or it.ItemType or "Asset")
				local iid = tonumber(it.Id or it.id)
				if iid and string.find(ty, "Asset", 1, true) then ids[#ids + 1] = iid end
			end
		end
		local ok, det = pcall(function()
			return AvatarEditorService:GetItemDetails(bundleId, Enum.AvatarItemType.Bundle)
		end)
		if ok and det and det.Items then take(det.Items) end
		if #ids == 0 then
			local ok2, info = pcall(function()
				return game:GetService("MarketplaceService"):GetProductInfo(bundleId, Enum.InfoType.Bundle)
			end)
			if ok2 and info and info.Items then take(info.Items) end
		end
		if #ids == 0 then
			for _, host in ipairs({ "https://catalog.roproxy.com", "https://catalog.roblox.com" }) do
				local body
				pcall(function() body = game:HttpGet(host .. "/v1/bundles/" .. tostring(bundleId) .. "/details") end)
				if body and #body > 2 then
					local okj, data = pcall(function() return game:GetService("HttpService"):JSONDecode(body) end)
					if okj and data then
						take(data.items)
						if #ids > 0 then break end
					end
				end
			end
		end
		return ids
	end

	function E.Body.assetTypeId(aid)
		E.Body.typeCache = E.Body.typeCache or {}
		local t0 = E.Body.typeCache[aid]
		if t0 then return t0 end
		local ok, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(aid) end)
		t0 = (ok and info and info.AssetTypeId) or -1
		E.Body.typeCache[aid] = t0
		return t0
	end

	function E.Body.allSet()
		local s = {}
		for k in pairs(E.R15N) do s[k] = true end
		for k in pairs(E.R6N) do s[k] = true end
		return s
	end

	-- description = your current look + the bundle's selected parts
	function E.Body.makeDesc(ids, allowed, clothes)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local desc
		if hum then
			local ok, d = pcall(function() return hum:GetAppliedDescription() end)
			if ok and d then desc = d end
		end
		if not desc then desc = Instance.new("HumanoidDescription") end
		local used = 0
		for _, aid in ipairs(ids) do
			local prop = E.TYPEPROP[E.Body.assetTypeId(aid)]
			local pn = prop and E.PROPNAME[prop]
			local use = prop and ((pn and allowed[pn]) or (prop == "Face" and allowed.Head)
				or (clothes and (prop == "Shirt" or prop == "Pants")))
			if use then
				pcall(function() desc[prop] = aid end)
				used = used + 1
			end
		end
		return desc, used
	end

	-- builds the real bundle avatar, then moves its body parts onto your character
	function E.Body.applyModelBundle(ids, allowed, clothes, tag)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum or hum.RigType ~= Enum.HumanoidRigType.R15 then
			E.Log.add("this avatar is R6 - body overlays need R15")
			return 0
		end
		local desc, used = E.Body.makeDesc(ids, allowed, clothes)
		if used == 0 then return 0 end
		E.Log.add("building the bundle avatar...")
		local ok, model = pcall(function()
			return game:GetService("Players"):CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R15)
		end)
		if not ok or not model then
			E.Log.add("could not build the bundle avatar: " .. tostring(model))
			return 0
		end
		E.Log.add("bundle avatar built")
		local n = 0
		for name in pairs(E.R15N) do
			if allowed[name] then
				local src = model:FindFirstChild(name)
				if src and src:IsA("BasePart") then
					local okp, res = pcall(E.Over.put, char, name, src, tag)
					if okp and res then n = n + 1 end
				end
			end
		end
		pcall(function() model:Destroy() end)
		if n > 0 then
			E.Over.relink()
			E.Over.autoHip()
		end
		return n
	end

	function E.Body.descFallback(ids, allowed)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum then return false end
		return pcall(function()
			local d = hum:GetAppliedDescription()
			local any = false
			for _, aid in ipairs(ids) do
				local info = game:GetService("MarketplaceService"):GetProductInfo(aid)
				local prop = info and E.TYPEPROP[info.AssetTypeId]
				local pn = prop and E.PROPNAME[prop]
				if prop and ((not allowed) or (pn and allowed[pn]) or (prop == "Face" and allowed.Head)) then
					d[prop] = aid
					any = true
				end
			end
			if not any then error("no matching parts") end
			if not safeApplyDescription(hum, d, false) then error("apply blocked") end
		end)
	end

	-- stops every playing animation and restarts the Animate script so the new body moves
	function E.Body.restartMotion()
		local c = player.Character
		local h = c and c:FindFirstChildOfClass("Humanoid")
		if not h then return end
		pcall(function()
			for _, tr in ipairs(h:GetPlayingAnimationTracks()) do tr:Stop(0) end
		end)
		local an = c:FindFirstChild("Animate")
		if an then
			pcall(function() an.Disabled = true end)
			task.wait(0.1)
			pcall(function() an.Disabled = false end)
		end
		pcall(function() h:ChangeState(Enum.HumanoidStateType.Running) end)
	end

	-- moves the body up or down by itself so the feet touch the floor
	function E.Body.autoHeight()
		task.wait(0.9)
		for _ = 1, 2 do
			local c = player.Character
			local h = c and c:FindFirstChildOfClass("Humanoid")
			local hrp = c and c:FindFirstChild("HumanoidRootPart")
			if not (h and hrp) or h.RigType ~= Enum.HumanoidRigType.R15 then return end
			if h.FloorMaterial == Enum.Material.Air then task.wait(0.8) end
			local function bottomOf(p)
				local cf, s = p.CFrame, p.Size
				local ex = (math.abs(cf.RightVector.Y) * s.X + math.abs(cf.UpVector.Y) * s.Y + math.abs(cf.LookVector.Y) * s.Z) / 2
				return p.Position.Y - ex
			end
			local lowest
			for _, p in ipairs(c:GetDescendants()) do
				if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
					local n = p.Name
					if (n:find("Foot") or n:find("LowerLeg")) and (p.Transparency < 1 or n:sub(1, 3) == "Ov_") then
						local b = bottomOf(p)
						if not lowest or b < lowest then lowest = b end
					end
				end
			end
			if not lowest then return end
			-- distance from the middle of the body down to the soles, minus half the root part = the exact hip height
			local want = math.clamp((hrp.Position.Y - lowest) - hrp.Size.Y / 2, 0, 30)
			if math.abs(want - h.HipHeight) < 0.03 then return end
			h.HipHeight = want
			task.wait(0.8)
		end
	end

	-- puts hats and hair back where they belong in the 3D preview
	function E.Body.fixPreviewAcc(m)
		local head = m:FindFirstChild("Head")
		local defaults = {
			HatAttachment = CFrame.new(0, 0.6, 0), HairAttachment = CFrame.new(0, 0.6, 0),
			FaceFrontAttachment = CFrame.new(0, 0, -0.6), FaceCenterAttachment = CFrame.new(0, 0, 0),
		}
		for _, acc in ipairs(m:GetChildren()) do
			if acc:IsA("Accessory") then
				local handle = acc:FindFirstChild("Handle")
				local att = handle and handle:FindFirstChildWhichIsA("Attachment")
				if att then
					local target
					for _, d in ipairs(m:GetDescendants()) do
						if d:IsA("Attachment") and d.Name == att.Name and not d:IsDescendantOf(acc) then target = d break end
					end
					local wcf
					if target then wcf = target.WorldCFrame
					elseif head and defaults[att.Name] then wcf = head.CFrame * defaults[att.Name] end
					if wcf then handle.CFrame = wcf * att.CFrame:Inverse() end
				end
			end
		end
	end

	function E.Body.wearBundle(bundleId, name, allowed, extras)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		E.Body.guardBegin(hum)
		local ok, res = pcall(E.Body.wearBundleInner, bundleId, name, allowed, extras)
		E.Body.guardEnd(hum)
		if not ok then
			E.Log.add("ERROR: " .. tostring(res))
			notify("Bundle error - see the Log tab")
			return false
		end
		return res
	end

	function E.Body.wearBundleInner(bundleId, name, allowed, extras)
		E.Log.add("start bundle " .. tostring(bundleId))
		notify("Loading bundle: " .. tostring(name or bundleId))
		local ids = E.Body.bundleAssetIds(bundleId)
		if #ids == 0 then
			notify("Could not read that bundle's items")
			return false
		end
		E.Log.add("bundle has " .. tostring(#ids) .. " items")
		allowed = allowed or E.Body.allSet()
		local tag = "bundle" .. tostring(bundleId)
		E.Body.setWear(tag, ids, allowed, extras)
		E.Body.wear[tag].model = true
		local n = 0
		local okm, cm = pcall(E.Body.applyModelBundle, ids, allowed, extras == true, tag)
		if okm and cm and cm > 0 then
			n = cm
			if extras == true then
				for _, aid in ipairs(ids) do
					pcall(E.Body.wearAsset, aid, tag, true, {})
				end
			end
		else
			if not okm then E.Log.add("avatar build error: " .. tostring(cm)) end
			E.Body.wear[tag].model = nil
			E.Log.add("trying the asset files instead")
			for _, aid in ipairs(ids) do
				local ok, c = pcall(E.Body.wearAsset, aid, tag, extras, allowed)
				if ok and c then n = n + c end
			end
		end
		if n > 0 then
			pcall(E.Man.refresh)
			notify("Bundle on: " .. tostring(name or bundleId) .. " (" .. tostring(n) .. " parts)")
		else
			E.Body.wear[tag] = nil
			notify("Nothing applied (no matching parts, or this game blocked it)")
		end
		return n > 0
	end

	function E.Body.hasTag(tag)
		if E.Over.has(tag) then return true end
		for _, r in ipairs(E.Body.recs) do
			if r.tag == tag and ((r.inst and r.inst.Parent) or (r.clone and r.clone.Parent)) then return true end
		end
		return false
	end

	function E.Body.restore(tag)
		local char = player.Character
		local keepF = E.Man.f
		local hum0 = char and char:FindFirstChildOfClass("Humanoid")
		E.Body.guardBegin(hum0)
		pcall(E.Over.clear, tag)
		E.Man.restore()
		local keep = {}
		for _, r in ipairs(E.Body.recs) do
			if tag == nil or r.tag == tag then
				pcall(function()
					if r.kind == "mesh" then
						local t = r.inst
						if t then
							local ok = pcall(function() t.MeshId = r.mesh end)
							if (not ok or t.MeshId ~= r.mesh) and r.ref then
								pcall(function() t:ApplyMesh(r.ref) end)
							end
							pcall(function() t.TextureID = r.tex end)
							pcall(function() t.Color = r.color end)
							local sa = t:FindFirstChildOfClass("SurfaceAppearance")
							if sa then sa:Destroy() end
							if r.sa then r.sa:Clone().Parent = t end
							t.Size = r.size
							for a, cf in pairs(r.atts) do
								if a.Parent then a.CFrame = cf end
							end
							if r.oldExtras then
								for _, ch in ipairs(t:GetChildren()) do
									if ch:IsA("FaceControls") or ch:IsA("Bone") or ch:IsA("Decal") then ch:Destroy() end
								end
								for _, ch in ipairs(r.oldExtras) do ch:Clone().Parent = t end
							end
						end
					elseif r.kind == "special" then
						local m = r.tm
						if m then
							m.MeshType = r.mtype
							m.MeshId = r.mesh
							m.TextureId = r.tex
							m.Scale = r.scale
							m.Offset = r.off
						end
					elseif r.kind == "clone" then
						if r.clone and r.clone.Parent and r.orig and char then
							r.orig.CFrame = r.clone.CFrame
							r.orig.Parent = char
							E.Body.repoint(char, r.clone, r.orig)
							r.clone:Destroy()
							if r.orig.Name == "Head" then E.Body.realign(char, r.orig) end
						end
					end
				end)
			else
				keep[#keep + 1] = r
			end
		end
		E.Body.recs = keep
		if tag == nil and E.Body.jointOrig then
			for j, o in pairs(E.Body.jointOrig) do
				if j.Parent then
					pcall(function()
						j.C0 = o[1]
						j.C1 = o[2]
					end)
				end
			end
			E.Body.jointOrig = {}
		end
		E.Man.orig = nil
		if keepF then E.Man.apply(keepF.h, keepF.w, keepF.d, keepF.head) end
		E.Body.guardEnd(hum0)
	end

	function E.Body.restoreAll()
		E.Body.wear = {}
		E.Body.korbloxState = nil
		E.Body.korbloxBusy = false
		E.Body.faceRunning = false
		pcall(E.Draw.clear, true)
		E.Body.restore(nil)
		local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if h and E.Body.hipOrig then pcall(function() h.HipHeight = E.Body.hipOrig end) end
		if h and E.Body.neckOrig ~= nil then pcall(function() h.RequiresNeck = E.Body.neckOrig end) end
		E.Body.neckOrig = nil
		E.Body.hip, E.Body.hipOrig = nil, nil
	end

	function E.Body.reapply(useExtras)
		local list = {}
		for tag, ent in pairs(E.Body.wear) do list[#list + 1] = { tag = tag, ent = ent } end
		table.sort(list, function(a, b) return (a.ent.seq or 0) < (b.ent.seq or 0) end)
		for _, it in ipairs(list) do
			local ent = it.ent
			local done = 0
			if ent.model then
				local ok, c = pcall(E.Body.applyModelBundle, ent.ids, ent.allowed or E.Body.allSet(), ent.extras == true, it.tag)
				done = (ok and c) or 0
			end
			if done == 0 then
				for _, aid in ipairs(ent.ids) do
					pcall(E.Body.wearAsset, aid, it.tag, (useExtras and ent.extras) or false, ent.allowed)
				end
			end
		end
		if E.Body.hip then
			local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if h then pcall(function() h.HipHeight = E.Body.hip end) end
		end
	end

	function E.Body.verify()
		local lost = false
		for _, r in ipairs(E.Body.recs) do
			if r.kind == "mesh" then
				if not r.inst.Parent or (r.newMesh and r.inst.MeshId ~= r.newMesh) then lost = true end
			elseif r.kind == "clone" then
				if not r.clone.Parent then lost = true end
			end
		end
		for _, o in pairs(E.Over.parts) do
			if not o.real.Parent or not o.clone.Parent then lost = true end
		end
		if lost then
			E.Body.recs = {}
			E.Over.clear(nil)
			E.Man.orig = nil
			pcall(E.Body.reapply, false)
			pcall(E.Man.refresh)
		end
	end


	-- ===== Zanzer Bundle Studio (window, bundles, draw + placement) =====
	E.UI = {}
	E.St = { tab = "body", gen = 0, loading = false, search = "", sort = 1, pick = false }
	E.Draw = {
		N = 32, grid = {}, color = Color3.fromRGB(255, 60, 60), size = 1, erase = false,
		src = "draw", image = nil, layers = {}, sel = nil, cells = {},
	}
	E.GROUPS = {
		head = { "Head" },
		torso = { "UpperTorso", "LowerTorso", "Torso" },
		larm = { "LeftUpperArm", "LeftLowerArm", "LeftHand", "Left Arm" },
		rarm = { "RightUpperArm", "RightLowerArm", "RightHand", "Right Arm" },
		lleg = { "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "Left Leg" },
		rleg = { "RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg" },
	}
	E.GROUPLIST = {
		{ "head", "Head" }, { "torso", "Torso" },
		{ "larm", "Left Arm" }, { "rarm", "Right Arm" },
		{ "lleg", "Left Leg" }, { "rleg", "Right Leg" },
	}

	function E.UI.allowed(sel)
		local set = {}
		for key, on in pairs(sel) do
			if on and E.GROUPS[key] then
				for _, nm in ipairs(E.GROUPS[key]) do set[nm] = true end
			end
		end
		return set
	end

	function E.UI.isPress(input)
		return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
	end

	function E.UI.isMove(input)
		return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
	end

	function E.UI.corner(obj, r)
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, r or 6)
		c.Parent = obj
		return c
	end

	function E.UI.label(parent, text, x, y, w, h, z, size)
		local l = Instance.new("TextLabel")
		l.BackgroundTransparency = 1
		l.Text = text
		l.Position = UDim2.new(0, x, 0, y)
		l.Size = UDim2.new(0, w, 0, h)
		l.TextColor3 = Color3.fromRGB(255, 255, 255)
		l.Font = Enum.Font.GothamBold
		l.TextSize = size or 12
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.TextWrapped = true
		l.ZIndex = z or 1
		l.Parent = parent
		return l
	end

	function E.UI.button(parent, text, x, y, w, h, z, c1, c2, size, fn)
		local b = Instance.new("TextButton")
		b.Text = text
		b.Position = UDim2.new(0, x, 0, y)
		b.Size = UDim2.new(0, w, 0, h)
		b.ZIndex = z or 1
		b.Parent = parent
		styleVibrantBtn(b, c1, c2, size or 11)
		if fn then b.MouseButton1Click:Connect(fn) end
		return b
	end

	function E.UI.setOn(btn, on)
		if on then
			styleVibrantBtn(btn, Color3.fromRGB(30, 170, 115), Color3.fromRGB(0, 120, 190), 11)
		else
			styleVibrantBtn(btn, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 11)
		end
	end

	-- drag anything by a handle; if it was only a tap, run onClick
	function E.UI.makeDraggable(handle, target, onClick)
		local UIS = game:GetService("UserInputService")
		local dragging, moved, startIn, startPos = false, false, Vector2.new(0, 0), UDim2.new()
		handle.InputBegan:Connect(function(input)
			if E.UI.isPress(input) then
				dragging, moved = true, false
				startIn = Vector2.new(input.Position.X, input.Position.Y)
				startPos = target.Position
			end
		end)
		UIS.InputChanged:Connect(function(input)
			if dragging and E.UI.isMove(input) then
				local d = Vector2.new(input.Position.X, input.Position.Y) - startIn
				if d.Magnitude > 6 then moved = true end
				if moved then
					target.Position = UDim2.new(0, startPos.X.Offset + d.X, 0, startPos.Y.Offset + d.Y)
				end
			end
		end)
		UIS.InputEnded:Connect(function(input)
			if dragging and E.UI.isPress(input) then
				dragging = false
				if not moved and onClick then onClick() end
			end
		end)
	end

	function E.UI.slider(parent, text, x, y, w, minV, maxV, val, fmt, cb)
		local lab = E.UI.label(parent, "", x, y, w, 16, 1, 11)
		local track = Instance.new("TextButton")
		track.Text = ""
		track.AutoButtonColor = false
		track.Position = UDim2.new(0, x, 0, y + 20)
		track.Size = UDim2.new(0, w, 0, 12)
		track.BackgroundColor3 = Color3.fromRGB(58, 58, 68)
		track.BorderSizePixel = 0
		track.Parent = parent
		E.UI.corner(track, 6)
		local fill = Instance.new("Frame")
		fill.BackgroundColor3 = Color3.fromRGB(0, 150, 235)
		fill.BorderSizePixel = 0
		fill.Parent = track
		E.UI.corner(fill, 6)
		local knob = Instance.new("Frame")
		knob.AnchorPoint = Vector2.new(0.5, 0.5)
		knob.Size = UDim2.new(0, 18, 0, 18)
		knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		knob.BorderSizePixel = 0
		knob.Parent = track
		E.UI.corner(knob, 9)
		local S = {}
		local cur = val
		local function show(v)
			cur = math.clamp(v, minV, maxV)
			local a = (cur - minV) / (maxV - minV)
			fill.Size = UDim2.new(a, 0, 1, 0)
			knob.Position = UDim2.new(a, 0, 0.5, 0)
			lab.Text = text .. ": " .. string.format(fmt or "%.2f", cur)
		end
		function S.set(v) show(v) end
		function S.get() return cur end
		local dragging = false
		local function fromInput(pos)
			local a = math.clamp((pos.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
			show(minV + (maxV - minV) * a)
			if cb then cb(cur) end
		end
		track.InputBegan:Connect(function(i)
			if E.UI.isPress(i) then
				dragging = true
				fromInput(i.Position)
			end
		end)
		track.InputChanged:Connect(function(i)
			if dragging and E.UI.isMove(i) then fromInput(i.Position) end
		end)
		track.InputEnded:Connect(function(i)
			if E.UI.isPress(i) then dragging = false end
		end)
		show(val)
		return S
	end

	-- ---------- placed drawings (layers) ----------
	function E.Draw.resolve(layer)
		local char = player.Character
		if not char then return nil end
		local p = layer.path
		if p.acc then
			local a = char:FindFirstChild(p.acc)
			return a and a:FindFirstChild(p.name)
		end
		return char:FindFirstChild(p.name)
	end

	function E.Draw.faceDims(part, face)
		local s = part.Size
		if face == Enum.NormalId.Front or face == Enum.NormalId.Back then return s.X, s.Y end
		if face == Enum.NormalId.Left or face == Enum.NormalId.Right then return s.Z, s.Y end
		return s.X, s.Z
	end

	function E.Draw.build(parent, grid, N)
		for y = 0, N - 1 do
			local x = 0
			while x < N do
				local c = grid[y * N + x + 1]
				if c then
					local x2 = x
					while x2 + 1 < N and grid[y * N + x2 + 2] == c do x2 = x2 + 1 end
					local f = Instance.new("Frame")
					f.BorderSizePixel = 0
					f.BackgroundColor3 = c
					f.Size = UDim2.new((x2 - x + 1) / N, 0, 1 / N, 0)
					f.Position = UDim2.new(x / N, 0, y / N, 0)
					f.Parent = parent
					x = x2 + 1
				else
					x = x + 1
				end
			end
		end
	end

	E.Draw.PPS = 100

	function E.Draw.render(layer)
		if layer.sg then
			pcall(function() layer.sg:Destroy() end)
			layer.sg, layer.box = nil, nil
		end
		local part = E.Draw.resolve(layer)
		if not part or not part:IsA("BasePart") then return end
		local PPS = E.Draw.PPS
		local fw, fh = E.Draw.faceDims(part, layer.face)
		local sg = Instance.new("SurfaceGui")
		sg.Name = "ZanzerDraw"
		sg.Face = layer.face
		sg.LightInfluence = 0
		sg.ResetOnSpawn = false
		sg.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
		sg.PixelsPerStud = PPS
		sg.Adornee = part
		local box = Instance.new("Frame")
		box.BackgroundTransparency = 1
		box.BorderSizePixel = 0
		box.AnchorPoint = Vector2.new(0.5, 0.5)
		box.Parent = sg
		if layer.kind == "draw" then
			E.Draw.build(box, layer.grid, layer.N)
		elseif layer.kind == "image" then
			local img = Instance.new("ImageLabel")
			img.BackgroundTransparency = 1
			img.Size = UDim2.new(1, 0, 1, 0)
			img.Image = layer.image or ""
			img.Parent = box
		else
			local f = Instance.new("Frame")
			f.BorderSizePixel = 0
			f.BackgroundColor3 = layer.color
			f.Size = UDim2.new(1, 0, 1, 0)
			f.Parent = box
		end
		sg.Parent = part
		layer.sg, layer.box, layer.rpart = sg, box, part
		E.Draw.update(layer, false)
	end

	function E.Draw.update(layer, full)
		if full or not layer.sg or not layer.sg.Parent then
			if full then
				E.Draw.render(layer)
				return
			end
			if not layer.sg then
				E.Draw.render(layer)
				return
			end
		end
		local part = layer.rpart
		local box = layer.box
		if not part or not box then return end
		local PPS = E.Draw.PPS
		local fw, fh = E.Draw.faceDims(part, layer.face)
		box.Size = UDim2.new(0, layer.size * PPS, 0, layer.size * PPS)
		box.Position = UDim2.new(0, fw * PPS * (0.5 + layer.x * 0.5), 0, fh * PPS * (0.5 + layer.y * 0.5))
		box.Rotation = layer.rot
	end

	function E.Draw.clear(removeLayers)
		for _, L in ipairs(E.Draw.layers) do
			if L.sg then pcall(function() L.sg:Destroy() end) end
			L.sg, L.box = nil, nil
		end
		local char = player.Character
		if char and removeLayers then
			for _, d in ipairs(char:GetDescendants()) do
				if d:IsA("SurfaceGui") and d.Name == "ZanzerDraw" then pcall(function() d:Destroy() end) end
			end
		end
		if removeLayers then
			E.Draw.layers = {}
			E.Draw.sel = nil
			if E.St.refreshLayers then pcall(E.St.refreshLayers) end
		end
	end

	function E.Draw.reapply()
		for _, L in ipairs(E.Draw.layers) do
			L.sg, L.box = nil, nil
			pcall(E.Draw.render, L)
		end
	end

	function E.Draw.addLayer(L)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local r6 = hum and hum.RigType == Enum.HumanoidRigType.R6
		L.path = L.path or { name = r6 and "Torso" or "UpperTorso" }
		L.face = L.face or Enum.NormalId.Front
		L.x = L.x or 0
		L.y = L.y or 0
		L.size = L.size or 1.2
		L.rot = L.rot or 0
		table.insert(E.Draw.layers, L)
		E.Draw.sel = L
		E.Draw.render(L)
		return L
	end

	function E.Draw.removeLayer(L)
		if L.sg then pcall(function() L.sg:Destroy() end) end
		for i, v in ipairs(E.Draw.layers) do
			if v == L then
				table.remove(E.Draw.layers, i)
				break
			end
		end
		if E.Draw.sel == L then E.Draw.sel = E.Draw.layers[#E.Draw.layers] end
	end

	function E.Draw.copyLayer(L, newPartName)
		local C = {}
		for k, v in pairs(L) do C[k] = v end
		C.sg, C.box, C.rpart = nil, nil, nil
		C.path = { acc = L.path.acc, name = newPartName or L.path.name }
		if not newPartName then
			C.x = math.clamp(L.x + 0.3, -1, 1)
			C.y = math.clamp(L.y + 0.2, -1, 1)
		end
		return E.Draw.addLayer(C)
	end

	function E.Draw.mirrorName(name)
		local n = name
		if string.find(n, "Left", 1, true) then
			n = string.gsub(n, "Left", "Right")
		elseif string.find(n, "Right", 1, true) then
			n = string.gsub(n, "Right", "Left")
		else
			return nil
		end
		return n
	end

	-- where on a part did the tap land?  returns face, x, y  (x,y in -1..1, y down)
	function E.Draw.faceFromHit(part, pos, normal)
		local cf = part.CFrame
		local n = cf:VectorToObjectSpace(normal)
		local ax, ay, az = math.abs(n.X), math.abs(n.Y), math.abs(n.Z)
		local face, fwd
		if az >= ax and az >= ay then
			if n.Z < 0 then
				face, fwd = Enum.NormalId.Front, Vector3.new(0, 0, 1)
			else
				face, fwd = Enum.NormalId.Back, Vector3.new(0, 0, -1)
			end
		elseif ax >= ay then
			if n.X > 0 then
				face, fwd = Enum.NormalId.Right, Vector3.new(-1, 0, 0)
			else
				face, fwd = Enum.NormalId.Left, Vector3.new(1, 0, 0)
			end
		else
			return (n.Y > 0) and Enum.NormalId.Top or Enum.NormalId.Bottom, 0, 0
		end
		local right = fwd:Cross(Vector3.new(0, 1, 0))
		local lp = cf:PointToObjectSpace(pos)
		local width = (math.abs(right.X) > 0.5) and part.Size.X or part.Size.Z
		local x = lp:Dot(right) / math.max(width / 2, 0.01)
		local y = -lp.Y / math.max(part.Size.Y / 2, 0.01)
		return face, math.clamp(x, -1, 1), math.clamp(y, -1, 1)
	end

	function E.Draw.loadImage(src)
		src = tostring(src or "")
		src = string.gsub(src, "^%s+", "")
		src = string.gsub(src, "%s+$", "")
		if src == "" then return nil, "type a file name, a link or an asset id" end
		local n = tonumber(src)
		if n then return "rbxassetid://" .. tostring(math.floor(n)) end
		if string.find(src, "^rbxassetid://") or string.find(src, "^rbxasset://") or string.find(src, "^rbxthumb://") then
			return src
		end
		local getAsset = getcustomasset or getsynasset
		if not getAsset then return nil, "this executor has no getcustomasset" end
		if string.find(src, "^https?://") then
			local data
			pcall(function() data = game:HttpGet(src) end)
			if (not data or #data < 16) and request then
				pcall(function()
					local r = request({ Url = src, Method = "GET" })
					data = r and r.Body
				end)
			end
			if not data or #data < 16 then return nil, "download failed" end
			local ext = (string.sub(data, 1, 3) == "\255\216\255") and "jpg" or "png"
			local fname = "ZanzerStudio_" .. tostring(#src) .. "_" .. tostring(#data) .. "." .. ext
			if not pcall(function() writefile(fname, data) end) then return nil, "writefile is blocked" end
			local ok, asset = pcall(getAsset, fname)
			if ok and asset then return asset end
			return nil, "could not read the downloaded image"
		end
		local asset, err = E.Draw.fileToAsset(src)
		return asset, err
	end

	function E.Draw.fileToAsset(path)
		local getAsset = getcustomasset or getsynasset
		if not getAsset then return nil, "this executor has no getcustomasset" end
		local ok, a = pcall(getAsset, path)
		if ok and a then return a end
		if readfile and writefile then
			local okr, data = pcall(readfile, path)
			if okr and data and #data > 16 then
				local ext = string.lower(string.match(path, "%.(%w+)$") or "png")
				local fname = "ZanzerImg_" .. tostring(#data) .. "_" .. tostring(#path) .. "." .. ext
				if pcall(writefile, fname, data) then
					local ok2, a2 = pcall(getAsset, fname)
					if ok2 and a2 then return a2 end
				end
			end
		end
		return nil, "could not open " .. tostring(path)
	end

	-- looks for png / jpg pictures the executor is allowed to see
	function E.Draw.scanImages()
		local found, seen, scanned, readable = {}, {}, 0, {}
		local lf = listfiles
		if not lf then return found, 0, "this executor has no listfiles" end
		local roots = {
			"", ".", "images", "Images", "Pictures", "pictures", "Photos", "photos", "Download", "Downloads",
			"DCIM", "Camera", "Screenshots", "Delta", "Workspace",
			"/storage/emulated/0/Pictures", "/storage/emulated/0/DCIM/Camera", "/storage/emulated/0/DCIM",
			"/storage/emulated/0/Download", "/storage/emulated/0/Pictures/Screenshots",
			"/storage/emulated/0/Delta/Workspace", "/storage/emulated/0/Delta", "/storage/emulated/0/Codex/Workspace",
			"/storage/emulated/0/Arceus x/Workspace", "/storage/emulated/0/Hydrogen/Workspace",
			"/storage/emulated/0/Fluxus/Workspace", "/storage/emulated/0/DCIM/Screenshots",
			"/storage/emulated/0/Pictures/Telegram", "/storage/emulated/0/Pictures/Instagram",
			"/storage/emulated/0/Android/media/com.whatsapp/WhatsApp/Media/WhatsApp Images",
			"/sdcard/Pictures", "/sdcard/DCIM/Camera", "/sdcard/DCIM", "/sdcard/Download",
			"../../DCIM/Camera", "../../DCIM/Screenshots", "../../DCIM", "../../Pictures", "../../Pictures/Screenshots",
			"../../Download", "../../Documents", "../DCIM/Camera", "../Pictures", "../Download", "../../Delta/Workspace",
		}
		local function isImg(p)
			local e = string.lower(string.match(p, "%.(%w+)$") or "")
			return e == "png" or e == "jpg" or e == "jpeg"
		end
		local function scan(root, depth)
			local ok, list = pcall(lf, root)
			if not ok or type(list) ~= "table" then return end
			scanned = scanned + 1
			readable[#readable + 1] = (root == "" and "(workspace)" or root)
			for _, p in ipairs(list) do
				if type(p) == "string" then
					if isImg(p) then
						if not seen[p] and #found < 300 then
							seen[p] = true
							found[#found + 1] = p
						end
					elseif depth < 2 and isfolder then
						local okf, isf = pcall(isfolder, p)
						if okf and isf then scan(p, depth + 1) end
					end
				end
			end
		end
		for _, r in ipairs(roots) do scan(r, 0) end
		return found, scanned, nil, readable
	end

	-- ---------- studio window ----------
	E.St.TABS = {
		{ "body", "Body Bundles", 96 }, { "heads", "Dynamic Heads", 100 },
		{ "catalog", "Catalog", 60 }, { "emotes", "Emotes", 56 }, { "skins", "Skins", 52 },
		{ "makeup", "Makeup", 62 }, { "shaders", "AI Shader", 68 }, { "gear", "Gear", 48 }, { "tools", "Mods", 50 },
		{ "draw", "Draw", 52 }, { "web", "Web Images", 84 }, { "layers", "Placed", 60 }, { "log", "Log", 44 },
	}
	E.St.CLASSIC = { catalog = true, emotes = true, skins = true, makeup = true, shaders = true, gear = true, tools = true }

	function E.St.toggle()
		if E.St.win and E.St.win.Parent and E.St.win.Visible then
			E.St.win.Visible = false
		else
			E.St.open(E.St.tab)
		end
	end

	function E.St.open(tab)
		local St = E.St
		if not St.win or not St.win.Parent then St.build() end
		St.win.Visible = true
		St.show(tab or St.tab or "body")
	end

	function E.St.build()
		local St = E.St
		local cam = Workspace.CurrentCamera
		local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
		local W, H = 520, 340
		local win = Instance.new("Frame")
		win.Name = "ZanzerStudio"
		win.Size = UDim2.new(0, W, 0, H)
		win.BackgroundColor3 = Color3.fromRGB(26, 26, 30)
		win.BorderSizePixel = 0
		win.Active = true
		win.ZIndex = 100
		win.ClipsDescendants = true
		win.Parent = overlayGui
		E.UI.corner(win, 8)
		local sc = Instance.new("UIScale")
		sc.Scale = math.clamp(math.min((vs.X - 20) / W, (vs.Y - 20) / H), 0.45, 1)
		sc.Parent = win
		win.Position = UDim2.new(0, math.max(4, (vs.X - W * sc.Scale) / 2), 0, math.max(4, (vs.Y - H * sc.Scale) / 2))
		St.win, St.scale = win, sc

		-- title bar
		local bar = Instance.new("Frame")
		bar.Size = UDim2.new(1, 0, 0, 30)
		bar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
		bar.BorderSizePixel = 0
		bar.Parent = win
		local ttl = Instance.new("TextLabel")
		ttl.BackgroundTransparency = 1
		ttl.Size = UDim2.new(1, -100, 1, 0)
		ttl.Position = UDim2.new(0, 10, 0, 0)
		ttl.Text = "Zanzer's Bundle Studio  (drag here)"
		ttl.TextColor3 = Color3.fromRGB(255, 255, 255)
		ttl.Font = Enum.Font.GothamBold
		ttl.TextSize = 14
		ttl.TextXAlignment = Enum.TextXAlignment.Left
		ttl.Parent = bar
		E.UI.makeDraggable(bar, win, nil)
		local xb = E.UI.button(bar, "X", 0, 3, 40, 24, 2, Color3.fromRGB(190, 55, 60), Color3.fromRGB(130, 35, 45), 13, function()
			win.Visible = false
		end)
		xb.Position = UDim2.new(1, -46, 0, 3)
		local rb = E.UI.button(bar, "Reset", 0, 3, 52, 24, 2, Color3.fromRGB(255, 125, 55), Color3.fromRGB(235, 55, 95), 11, function()
			pcall(E.Body.restoreAll)
			notify("Body parts + drawings reset")
		end)
		rb.Position = UDim2.new(1, -104, 0, 3)

		-- tab strip (scrolls)
		local tabs = Instance.new("ScrollingFrame")
		tabs.Position = UDim2.new(0, 4, 0, 32)
		tabs.Size = UDim2.new(1, -8, 0, 26)
		tabs.BackgroundTransparency = 1
		tabs.BorderSizePixel = 0
		tabs.ScrollBarThickness = 0
		tabs.ScrollingDirection = Enum.ScrollingDirection.X
		tabs.CanvasSize = UDim2.new(0, 0, 0, 0)
		tabs.AutomaticCanvasSize = Enum.AutomaticSize.X
		tabs.Parent = win
		local tl = Instance.new("UIListLayout")
		tl.FillDirection = Enum.FillDirection.Horizontal
		tl.Padding = UDim.new(0, 4)
		tl.Parent = tabs
		St.tabBtns = {}
		for _, t in ipairs(E.St.TABS) do
			local b = Instance.new("TextButton")
			b.Size = UDim2.new(0, t[3], 1, 0)
			b.Text = t[2]
			b.Parent = tabs
			styleVibrantBtn(b, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 11)
			b.MouseButton1Click:Connect(function() St.show(t[1]) end)
			St.tabBtns[t[1]] = b
		end

		-- search row
		local sr = Instance.new("Frame")
		sr.Position = UDim2.new(0, 6, 0, 62)
		sr.Size = UDim2.new(1, -12, 0, 26)
		sr.BackgroundTransparency = 1
		sr.Parent = win
		St.searchRow = sr
		local sb = Instance.new("TextBox")
		sb.Size = UDim2.new(1, -96, 1, 0)
		sb.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
		sb.BorderSizePixel = 0
		sb.PlaceholderText = "Search bundles (or paste a bundle ID + Enter)..."
		sb.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
		sb.Text = ""
		sb.TextColor3 = Color3.fromRGB(255, 255, 255)
		sb.Font = Enum.Font.Gotham
		sb.TextSize = 12
		sb.ClearTextOnFocus = false
		sb.Parent = sr
		E.UI.corner(sb, 6)
		St.searchBox = sb
		local sortNames = { "Relevance", "Bestselling", "MostFavorited", "RecentlyCreated" }
		local sortBtn = E.UI.button(sr, "Sort: Relevance", 0, 0, 90, 26, 2, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10, function()
			St.sort = St.sort % #sortNames + 1
			St.sortBtn.Text = "Sort: " .. sortNames[St.sort]
			St.fetch(false)
		end)
		sortBtn.Position = UDim2.new(1, -90, 0, 0)
		St.sortBtn = sortBtn
		St.sortNames = sortNames
		sb.FocusLost:Connect(function(enter)
			if not enter then return end
			local n = tonumber(sb.Text)
			if n then
				E.UI.chooseBundle({ Id = n, Name = "Bundle " .. tostring(n) })
			else
				St.search = sb.Text
				St.fetch(false)
			end
		end)

		-- content holder
		local content = Instance.new("Frame")
		content.BackgroundTransparency = 1
		content.Position = UDim2.new(0, 6, 0, 94)
		content.Size = UDim2.new(1, -12, 1, -100)
		content.Parent = win
		St.content = content

		-- grid of bundle cards
		local grid = Instance.new("ScrollingFrame")
		grid.Size = UDim2.new(1, 0, 1, 0)
		grid.BackgroundTransparency = 1
		grid.BorderSizePixel = 0
		grid.ScrollBarThickness = 4
		grid.CanvasSize = UDim2.new(0, 0, 0, 0)
		grid.AutomaticCanvasSize = Enum.AutomaticSize.Y
		grid.Parent = content
		local gl = Instance.new("UIGridLayout")
		gl.CellSize = UDim2.new(0, 92, 0, 108)
		gl.CellPadding = UDim2.new(0, 6, 0, 6)
		gl.Parent = grid
		St.grid = grid
		grid:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
			if grid.CanvasPosition.Y + grid.AbsoluteSize.Y >= grid.AbsoluteCanvasSize.Y - 80 then
				St.fetch(true)
			end
		end)

		local dp = Instance.new("Frame")
		dp.Size = UDim2.new(1, 0, 1, 0)
		dp.BackgroundTransparency = 1
		dp.Visible = false
		dp.Parent = content
		St.drawPane = dp
		local lp = Instance.new("Frame")
		lp.Size = UDim2.new(1, 0, 1, 0)
		lp.BackgroundTransparency = 1
		lp.Visible = false
		lp.Parent = content
		St.layersPane = lp
		St.buildDraw(dp)
		St.buildLayers(lp)
		local cp = Instance.new("Frame")
		cp.Size = UDim2.new(1, 0, 1, 0)
		cp.BackgroundTransparency = 1
		cp.ClipsDescendants = true
		cp.Visible = false
		cp.Parent = content
		St.classicPane = cp
		local gp = Instance.new("Frame")
		gp.Size = UDim2.new(1, 0, 1, 0)
		gp.BackgroundTransparency = 1
		gp.Visible = false
		gp.Parent = content
		St.logPane = gp
		St.buildLog(gp)
		local wp = Instance.new("Frame")
		wp.Size = UDim2.new(1, 0, 1, 0)
		wp.BackgroundTransparency = 1
		wp.Visible = false
		wp.Parent = content
		St.webPane = wp
		St.buildWeb(wp)

		-- resize grip (bottom-right)
		local grip = Instance.new("TextButton")
		grip.Text = "::"
		grip.TextColor3 = Color3.fromRGB(200, 200, 210)
		grip.Font = Enum.Font.GothamBold
		grip.TextSize = 12
		grip.BackgroundColor3 = Color3.fromRGB(50, 50, 58)
		grip.BorderSizePixel = 0
		grip.AnchorPoint = Vector2.new(1, 1)
		grip.Position = UDim2.new(1, 0, 1, 0)
		grip.Size = UDim2.new(0, 20, 0, 20)
		grip.ZIndex = 5
		grip.Parent = win
		local UIS = game:GetService("UserInputService")
		local rsz, rStart, rW, rH = false, Vector2.new(0, 0), W, H
		grip.InputBegan:Connect(function(input)
			if E.UI.isPress(input) then
				rsz = true
				rStart = Vector2.new(input.Position.X, input.Position.Y)
				rW, rH = win.Size.X.Offset, win.Size.Y.Offset
			end
		end)
		UIS.InputChanged:Connect(function(input)
			if rsz and E.UI.isMove(input) then
				local d = Vector2.new(input.Position.X, input.Position.Y) - rStart
				local s = sc.Scale
				win.Size = UDim2.new(0, math.clamp(rW + d.X / s, 380, 900), 0, math.clamp(rH + d.Y / s, 270, 700))
			end
		end)
		UIS.InputEnded:Connect(function(input)
			if rsz and E.UI.isPress(input) then rsz = false end
		end)
	end

	function E.St.show(tab)
		local St = E.St
		if not St.win then return end
		St.tab = tab
		for key, b in pairs(St.tabBtns) do
			E.UI.setOn(b, key == tab)
		end
		local isList = (tab == "body" or tab == "heads")
		local isClassic = E.St.CLASSIC[tab] == true
		St.searchRow.Visible = isList
		St.grid.Visible = isList
		St.drawPane.Visible = (tab == "draw")
		St.layersPane.Visible = (tab == "layers")
		St.classicPane.Visible = isClassic
		St.logPane.Visible = (tab == "log")
		St.webPane.Visible = (tab == "web")
		St.content.Position = UDim2.new(0, 6, 0, isList and 94 or 62)
		St.content.Size = UDim2.new(1, -12, 1, isList and -100 or -68)
		if isList then
			St.searchBox.PlaceholderText = (tab == "heads") and "Search dynamic heads..." or "Search body bundles..."
			St.fetch(false)
		elseif tab == "layers" then
			St.refreshLayers()
			St.refreshParts()
		elseif isClassic then
			St.embedClassic(tab)
		end
	end

	-- the original catalog / emotes / skins / shader / mods panel lives inside the studio now
	function E.St.embedClassic(tab)
		local St = E.St
		if panelFrame.Parent ~= St.classicPane then
			panelFrame.Parent = St.classicPane
			panelFrame.BackgroundTransparency = 1
			for _, o in ipairs(panelFrame:GetChildren()) do
				if o:IsA("UIStroke") then o.Enabled = false end
			end
			headerBar.Visible = false
			subBar.Visible = false
		end
		St.hooked = true
		if St.switch then pcall(St.switch, tab) end
		St.hooked = false
		panelFrame.Position = UDim2.new(0, 0, 0, -58)
		panelFrame.Size = UDim2.new(1, 0, 1, 58)
		panelFrame.Visible = true
	end

	function E.St.fetch(append)
		local St = E.St
		if not append then
			St.gen = St.gen + 1
			St.loading = false
			for _, c in ipairs(St.grid:GetChildren()) do
				if c:IsA("GuiObject") then c:Destroy() end
			end
			St.grid.CanvasPosition = Vector2.new(0, 0)
			St.pages = nil
		end
		if St.loading then return end
		if append and (not St.pages or St.pages.IsFinished) then return end
		St.loading = true
		local gen = St.gen
		local tab = St.tab
		task.spawn(function()
			local ok = pcall(function()
				local items
				if not append then
					local params = CatalogSearchParams.new()
					params.SearchKeyword = St.search or ""
					local bt = {}
					if tab == "heads" then
						pcall(function() bt[#bt + 1] = Enum.BundleType.DynamicHead end)
					else
						pcall(function() bt[#bt + 1] = Enum.BundleType.BodyParts end)
					end
					params.BundleTypes = bt
					pcall(function() params.SortType = Enum.CatalogSortType[St.sortNames[St.sort]] end)
					params.IncludeOffSale = true
					St.pages = AvatarEditorService:SearchCatalog(params)
					items = St.pages:GetCurrentPage()
				else
					St.pages:AdvanceToNextPageAsync()
					items = St.pages:GetCurrentPage()
				end
				if gen ~= St.gen then return end
				E.St.addCards(items, tab)
			end)
			if not ok and gen == St.gen then notify("Bundle search failed (try again)") end
			if gen == St.gen then St.loading = false end
		end)
	end

	function E.St.addCards(items, tab)
		local St = E.St
		for _, item in ipairs(items or {}) do
			local id = item.Id or item.id
			if id then
				local card = Instance.new("TextButton")
				card.Text = ""
				card.Parent = St.grid
				styleVibrantBtn(card, Color3.fromRGB(46, 46, 54), Color3.fromRGB(34, 34, 42), 10)
				local th = Instance.new("ImageLabel")
				th.BackgroundTransparency = 1
				th.Position = UDim2.new(0, 4, 0, 4)
				th.Size = UDim2.new(1, -8, 0, 72)
				th.Image = "rbxthumb://type=BundleThumbnail&id=" .. tostring(id) .. "&w=150&h=150"
				th.ScaleType = Enum.ScaleType.Fit
				th.Parent = card
				local lb = Instance.new("TextLabel")
				lb.BackgroundTransparency = 1
				lb.Position = UDim2.new(0, 3, 0, 78)
				lb.Size = UDim2.new(1, -6, 0, 28)
				lb.Text = tostring(item.Name or item.name or "Bundle")
				lb.TextColor3 = Color3.fromRGB(255, 255, 255)
				lb.Font = Enum.Font.GothamBold
				lb.TextSize = 9
				lb.TextWrapped = true
				lb.TextTruncate = Enum.TextTruncate.AtEnd
				lb.Parent = card
				card.MouseButton1Click:Connect(function()
					item._heads = (tab == "heads")
					E.UI.chooseBundle(item)
				end)
			end
		end
	end

	-- ---------- world tap to place ----------
	function E.St.setPick(on)
		E.St.pick = on
		local b = E.St.ed and E.St.ed.pickBtn
		if b then
			b.Text = on and "TAP YOUR AVATAR NOW (tap to cancel)" or "Tap my avatar to place it"
			E.UI.setOn(b, on)
		end
		if on then notify("Tap the exact spot on your avatar") end
	end

	function E.St.onWorldInput(input, gp)
		local St = E.St
		if not St.pick or gp then return end
		if not E.UI.isPress(input) then return end
		local L = E.Draw.sel
		if not L then
			notify("Make a drawing first (Draw tab -> Place)")
			St.setPick(false)
			return
		end
		local char = player.Character
		local cam = Workspace.CurrentCamera
		if not char or not cam then return end
		local list = {}
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" then list[#list + 1] = d end
		end
		local rp = RaycastParams.new()
		rp.FilterType = Enum.RaycastFilterType.Include
		rp.FilterDescendantsInstances = list
		local ray = cam:ScreenPointToRay(input.Position.X, input.Position.Y)
		local res = Workspace:Raycast(ray.Origin, ray.Direction * 600, rp)
		if not res or not res.Instance then
			notify("Tap directly on your avatar")
			return
		end
		local part = res.Instance
		local acc = part.Parent and part.Parent:IsA("Accoutrement") and part.Parent.Name or nil
		local face, x, y = E.Draw.faceFromHit(part, res.Position, res.Normal)
		L.path = { acc = acc, name = part.Name }
		L.face, L.x, L.y = face, x, y
		E.Draw.update(L, true)
		St.setPick(false)
		St.syncEditor()
		notify("Placed on " .. part.Name)
	end

	-- ---------- Draw tab ----------
	function E.St.buildDraw(pane)
		local D = E.Draw
		local St = E.St
		St.dr = {}

		local canvas = Instance.new("TextButton")
		canvas.Text = ""
		canvas.AutoButtonColor = false
		canvas.Position = UDim2.new(0, 4, 0, 4)
		canvas.Size = UDim2.new(0, 224, 0, 224)
		canvas.BackgroundColor3 = Color3.fromRGB(215, 215, 228)
		canvas.BorderSizePixel = 0
		canvas.Parent = pane
		St.dr.canvas = canvas

		local imgPrev = Instance.new("ImageLabel")
		imgPrev.Position = canvas.Position
		imgPrev.Size = canvas.Size
		imgPrev.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
		imgPrev.BorderSizePixel = 0
		imgPrev.ScaleType = Enum.ScaleType.Fit
		imgPrev.Image = ""
		imgPrev.Visible = false
		imgPrev.Parent = pane

		local colPrev = Instance.new("Frame")
		colPrev.Position = canvas.Position
		colPrev.Size = canvas.Size
		colPrev.BackgroundColor3 = D.color
		colPrev.BorderSizePixel = 0
		colPrev.Visible = false
		colPrev.Parent = pane

		-- canvas cells (rebuilt when the resolution changes)
		local function buildCells()
			for _, c in ipairs(canvas:GetChildren()) do
				if c:IsA("Frame") then c:Destroy() end
			end
			local N = D.N
			D.cells = {}
			for y = 0, N - 1 do
				for x = 0, N - 1 do
					local f = Instance.new("Frame")
					f.BorderSizePixel = 0
					f.Size = UDim2.new(1 / N, 0, 1 / N, 0)
					f.Position = UDim2.new(x / N, 0, y / N, 0)
					f.BackgroundTransparency = 1
					local c = D.grid[y * N + x + 1]
					if c then
						f.BackgroundColor3 = c
						f.BackgroundTransparency = 0
					end
					f.Parent = canvas
					D.cells[y * N + x + 1] = f
				end
			end
		end
		buildCells()

		local function paint(pos)
			local N = D.N
			local rel = Vector2.new(pos.X, pos.Y) - canvas.AbsolutePosition
			local sz = canvas.AbsoluteSize
			if sz.X < 1 or sz.Y < 1 then return end
			local cx = math.floor(rel.X / sz.X * N)
			local cy = math.floor(rel.Y / sz.Y * N)
			local b = D.size
			local off = -math.floor((b - 1) / 2)
			local col = (not D.erase) and D.color or nil
			for dy = 0, b - 1 do
				for dx = 0, b - 1 do
					local x, y = cx + off + dx, cy + off + dy
					if x >= 0 and x < N and y >= 0 and y < N then
						local idx = y * N + x + 1
						D.grid[idx] = col
						local f = D.cells[idx]
						if f then
							if col then
								f.BackgroundColor3 = col
								f.BackgroundTransparency = 0
							else
								f.BackgroundTransparency = 1
							end
						end
					end
				end
			end
		end
		local painting = false
		canvas.InputBegan:Connect(function(input)
			if E.UI.isPress(input) then
				painting = true
				paint(input.Position)
			end
		end)
		canvas.InputChanged:Connect(function(input)
			if painting and E.UI.isMove(input) then paint(input.Position) end
		end)
		canvas.InputEnded:Connect(function(input)
			if E.UI.isPress(input) then painting = false end
		end)

		-- right column (scrolls)
		local rs = Instance.new("ScrollingFrame")
		rs.Position = UDim2.new(0, 236, 0, 4)
		rs.Size = UDim2.new(1, -240, 1, -8)
		rs.BackgroundTransparency = 1
		rs.BorderSizePixel = 0
		rs.ScrollBarThickness = 4
		rs.CanvasSize = UDim2.new(0, 0, 0, 430)
		rs.Parent = pane

		local grpDraw, grpImage = {}, {}
		local srcBtns = {}
		local function setSrc(mode)
			D.src = mode
			canvas.Visible = (mode == "draw")
			imgPrev.Visible = (mode == "image")
			colPrev.Visible = (mode == "color")
			for _, o in ipairs(grpDraw) do o.Visible = (mode == "draw") end
			for _, o in ipairs(grpImage) do o.Visible = (mode == "image") end
			for k, b in pairs(srcBtns) do E.UI.setOn(b, k == mode) end
		end
		local function srcBtn(key, text, x)
			srcBtns[key] = E.UI.button(rs, text, x, 0, 80, 26, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 11, function()
				setSrc(key)
			end)
		end
		srcBtn("draw", "Draw", 0)
		srcBtn("image", "PNG / JPG", 84)
		srcBtn("color", "Color", 168)

		-- color: swatches + RGB sliders + hex
		local palette = {
			"FF3C3C", "FF9628", "FFE632", "3CD25A", "32DCE6", "3C6EFF",
			"A050FF", "FF64BE", "82502D", "FFFFFF", "808090", "0F0F14",
		}
		local sR, sG, sB, hexBox, hexPrev
		local function setColor(c, fromSlider)
			D.color = c
			D.erase = false
			colPrev.BackgroundColor3 = c
			if hexPrev then hexPrev.BackgroundColor3 = c end
			if hexBox then hexBox.Text = "#" .. c:ToHex() end
			if not fromSlider and sR then
				sR.set(c.R * 255)
				sG.set(c.G * 255)
				sB.set(c.B * 255)
			end
		end
		for i, hx in ipairs(palette) do
			local sw = Instance.new("TextButton")
			sw.Text = ""
			sw.AutoButtonColor = false
			sw.BackgroundColor3 = Color3.fromHex(hx)
			sw.BorderSizePixel = 0
			sw.Size = UDim2.new(0, 36, 0, 26)
			sw.Position = UDim2.new(0, ((i - 1) % 6) * 42, 0, 32 + math.floor((i - 1) / 6) * 32)
			sw.Parent = rs
			E.UI.corner(sw, 6)
			sw.MouseButton1Click:Connect(function() setColor(Color3.fromHex(hx), false) end)
		end
		local function fromSliders()
			setColor(Color3.fromRGB(math.floor(sR.get()), math.floor(sG.get()), math.floor(sB.get())), true)
		end
		sR = E.UI.slider(rs, "Red", 0, 98, 250, 0, 255, 255, "%d", fromSliders)
		sG = E.UI.slider(rs, "Green", 0, 138, 250, 0, 255, 60, "%d", fromSliders)
		sB = E.UI.slider(rs, "Blue", 0, 178, 250, 0, 255, 60, "%d", fromSliders)
		hexBox = Instance.new("TextBox")
		hexBox.Position = UDim2.new(0, 0, 0, 218)
		hexBox.Size = UDim2.new(0, 120, 0, 26)
		hexBox.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
		hexBox.BorderSizePixel = 0
		hexBox.Text = "#" .. D.color:ToHex()
		hexBox.PlaceholderText = "#RRGGBB"
		hexBox.TextColor3 = Color3.fromRGB(255, 255, 255)
		hexBox.Font = Enum.Font.GothamBold
		hexBox.TextSize = 12
		hexBox.ClearTextOnFocus = false
		hexBox.Parent = rs
		E.UI.corner(hexBox, 6)
		hexBox.FocusLost:Connect(function()
			local ok, c = pcall(Color3.fromHex, hexBox.Text)
			if ok and c then setColor(c, false) else hexBox.Text = "#" .. D.color:ToHex() end
		end)
		hexPrev = Instance.new("Frame")
		hexPrev.Position = UDim2.new(0, 128, 0, 218)
		hexPrev.Size = UDim2.new(0, 40, 0, 26)
		hexPrev.BackgroundColor3 = D.color
		hexPrev.BorderSizePixel = 0
		hexPrev.Parent = rs
		E.UI.corner(hexPrev, 6)

		-- draw rows
		local sizes = { 1, 2, 3, 5 }
		local brushBtns = {}
		local function markBrush()
			for i, b in ipairs(brushBtns) do E.UI.setOn(b, sizes[i] == D.size) end
		end
		for i, s in ipairs(sizes) do
			local b = E.UI.button(rs, tostring(s) .. "x" .. tostring(s), (i - 1) * 63, 252, 59, 26, 1,
				Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 11, function()
					D.size = s
					D.erase = false
					markBrush()
				end)
			brushBtns[i] = b
			grpDraw[#grpDraw + 1] = b
		end
		markBrush()
		local eraseBtn
		eraseBtn = E.UI.button(rs, "Eraser", 0, 284, 80, 26, 1, Color3.fromRGB(255, 125, 55), Color3.fromRGB(235, 55, 95), 11, function()
			D.erase = not D.erase
			eraseBtn.Text = D.erase and "Eraser ON" or "Eraser"
		end)
		grpDraw[#grpDraw + 1] = eraseBtn
		grpDraw[#grpDraw + 1] = E.UI.button(rs, "Fill", 86, 284, 80, 26, 1, Color3.fromRGB(0, 185, 255), Color3.fromRGB(95, 85, 255), 11, function()
			for idx, f in pairs(D.cells) do
				D.grid[idx] = D.color
				f.BackgroundColor3 = D.color
				f.BackgroundTransparency = 0
			end
		end)
		grpDraw[#grpDraw + 1] = E.UI.button(rs, "Clear", 172, 284, 78, 26, 1, Color3.fromRGB(255, 65, 95), Color3.fromRGB(175, 25, 70), 11, function()
			D.grid = {}
			for _, f in pairs(D.cells) do f.BackgroundTransparency = 1 end
		end)
		for i, n in ipairs({ 16, 32, 48 }) do
			grpDraw[#grpDraw + 1] = E.UI.button(rs, tostring(n) .. "x" .. tostring(n), (i - 1) * 86, 316, 80, 26, 1,
				Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 11, function()
					if D.N ~= n then
						D.N = n
						D.grid = {}
						buildCells()
						notify("Canvas " .. tostring(n) .. "x" .. tostring(n))
					end
				end)
		end

		-- image rows
		local browse = E.UI.button(rs, "Browse my pictures", 0, 250, 250, 32, 1, Color3.fromRGB(255, 190, 40), Color3.fromRGB(255, 70, 120), 13, function()
			E.St.openFiles(function(asset)
				D.image = asset
				imgPrev.Image = asset
			end)
		end)
		grpImage[#grpImage + 1] = browse
		local il = E.UI.label(rs, "...or type a file name / link / asset id:", 0, 288, 250, 16, 1, 10)
		grpImage[#grpImage + 1] = il
		local ib = Instance.new("TextBox")
		ib.Position = UDim2.new(0, 0, 0, 306)
		ib.Size = UDim2.new(0, 250, 0, 28)
		ib.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
		ib.BorderSizePixel = 0
		ib.PlaceholderText = "pic.png  /  https://...  /  123456"
		ib.PlaceholderColor3 = Color3.fromRGB(140, 140, 150)
		ib.Text = ""
		ib.TextColor3 = Color3.fromRGB(255, 255, 255)
		ib.Font = Enum.Font.Gotham
		ib.TextSize = 12
		ib.ClearTextOnFocus = false
		ib.Parent = rs
		E.UI.corner(ib, 6)
		grpImage[#grpImage + 1] = ib
		grpImage[#grpImage + 1] = E.UI.button(rs, "Load image", 0, 340, 120, 26, 1, Color3.fromRGB(45, 215, 155), Color3.fromRGB(0, 155, 235), 12, function()
			task.spawn(function()
				local asset, err = E.Draw.loadImage(ib.Text)
				if asset then
					D.image = asset
					imgPrev.Image = asset
					notify("Image loaded")
				else
					notify("Image: " .. tostring(err))
				end
			end)
		end)

		-- DONE
		E.UI.button(rs, "DONE  ->  place it", 0, 384, 250, 36, 1, Color3.fromRGB(45, 215, 155), Color3.fromRGB(0, 155, 235), 14, function()
			local L = { kind = D.src, color = D.color, N = D.N }
			if D.src == "draw" then
				if next(D.grid) == nil then
					notify("Draw something first")
					return
				end
				local g = {}
				for k, v in pairs(D.grid) do g[k] = v end
				L.grid = g
			elseif D.src == "image" then
				if not D.image then
					notify("Load an image first")
					return
				end
				L.image = D.image
			end
			E.Draw.addLayer(L)
			St.show("layers")
			St.syncEditor()
			St.setPick(true)
		end)

		St.dr.setImage = function(asset)
			D.image = asset
			imgPrev.Image = asset
			setSrc("image")
		end
		setColor(D.color, false)
		setSrc(D.src)
	end

	-- ---------- Placed tab ----------
	function E.St.buildLayers(pane)
		local St = E.St
		local ed = {}
		St.ed = ed

		local list = Instance.new("ScrollingFrame")
		list.Position = UDim2.new(0, 4, 0, 4)
		list.Size = UDim2.new(0, 124, 1, -8)
		list.BackgroundColor3 = Color3.fromRGB(32, 32, 38)
		list.BorderSizePixel = 0
		list.ScrollBarThickness = 3
		list.CanvasSize = UDim2.new(0, 0, 0, 0)
		list.AutomaticCanvasSize = Enum.AutomaticSize.Y
		list.Parent = pane
		E.UI.corner(list, 6)
		local ll = Instance.new("UIListLayout")
		ll.Padding = UDim.new(0, 3)
		ll.Parent = list
		St.list = list

		local rs = Instance.new("ScrollingFrame")
		rs.Position = UDim2.new(0, 134, 0, 4)
		rs.Size = UDim2.new(1, -138, 1, -8)
		rs.BackgroundTransparency = 1
		rs.BorderSizePixel = 0
		rs.ScrollBarThickness = 4
		rs.CanvasSize = UDim2.new(0, 0, 0, 440)
		rs.Parent = pane

		ed.target = E.UI.label(rs, "No drawing yet. Go to the Draw tab and press DONE.", 0, 0, 250, 30, 1, 11)
		ed.pickBtn = E.UI.button(rs, "Tap my avatar to place it", 0, 34, 250, 28, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 11, function()
			St.setPick(not St.pick)
		end)
		E.UI.label(rs, "...or choose a body part:", 0, 66, 250, 16, 1, 11)
		local ps = Instance.new("ScrollingFrame")
		ps.Position = UDim2.new(0, 0, 0, 84)
		ps.Size = UDim2.new(0, 250, 0, 32)
		ps.BackgroundTransparency = 1
		ps.BorderSizePixel = 0
		ps.ScrollBarThickness = 3
		ps.ScrollingDirection = Enum.ScrollingDirection.X
		ps.CanvasSize = UDim2.new(0, 0, 0, 0)
		ps.AutomaticCanvasSize = Enum.AutomaticSize.X
		ps.Parent = rs
		local pl = Instance.new("UIListLayout")
		pl.FillDirection = Enum.FillDirection.Horizontal
		pl.Padding = UDim.new(0, 4)
		pl.Parent = ps
		St.partsRow = ps

		E.UI.label(rs, "Side of the part:", 0, 122, 250, 16, 1, 11)
		ed.faceBtns = {}
		local faces = {
			{ "Front", Enum.NormalId.Front }, { "Back", Enum.NormalId.Back }, { "Left", Enum.NormalId.Left },
			{ "Right", Enum.NormalId.Right }, { "Top", Enum.NormalId.Top }, { "Bottom", Enum.NormalId.Bottom },
		}
		for i, f in ipairs(faces) do
			local b = E.UI.button(rs, f[1], ((i - 1) % 3) * 84, 140 + math.floor((i - 1) / 3) * 28, 80, 24, 1,
				Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10, function()
					St.edit("face", f[2])
					St.syncEditor()
				end)
			ed.faceBtns[i] = { b, f[2] }
		end
		ed.sSize = E.UI.slider(rs, "Size (studs)", 0, 204, 250, 0.1, 6, 1.2, "%.2f", function(v) St.edit("size", v) end)
		ed.sX = E.UI.slider(rs, "Left / Right", 0, 244, 250, -1, 1, 0, "%.2f", function(v) St.edit("x", v) end)
		ed.sY = E.UI.slider(rs, "Up / Down", 0, 284, 250, -1, 1, 0, "%.2f", function(v) St.edit("y", v) end)
		ed.sRot = E.UI.slider(rs, "Rotation", 0, 324, 250, -180, 180, 0, "%d", function(v) St.edit("rot", v) end)

		E.UI.button(rs, "Copy it", 0, 368, 80, 28, 1, Color3.fromRGB(0, 185, 255), Color3.fromRGB(95, 85, 255), 11, function()
			local L = E.Draw.sel
			if not L then return end
			E.Draw.copyLayer(L, nil)
			St.refreshLayers()
			notify("Copied - move the new one")
		end)
		E.UI.button(rs, "Other side", 86, 368, 80, 28, 1, Color3.fromRGB(235, 60, 165), Color3.fromRGB(155, 70, 255), 11, function()
			local L = E.Draw.sel
			if not L then return end
			local m = E.Draw.mirrorName(L.path.name)
			if not m then
				notify("This part has no left/right twin")
				return
			end
			E.Draw.copyLayer(L, m)
			St.refreshLayers()
			notify("Copied to " .. m)
		end)
		E.UI.button(rs, "Delete", 172, 368, 78, 28, 1, Color3.fromRGB(255, 65, 95), Color3.fromRGB(175, 25, 70), 11, function()
			local L = E.Draw.sel
			if not L then return end
			E.Draw.removeLayer(L)
			St.refreshLayers()
		end)
		E.UI.button(rs, "Delete ALL drawings", 0, 402, 250, 26, 1, Color3.fromRGB(95, 85, 130), Color3.fromRGB(55, 50, 85), 11, function()
			E.Draw.clear(true)
		end)
	end

	function E.St.syncEditor()
		local ed = E.St.ed
		local L = E.Draw.sel
		if not ed or not ed.target then return end
		if not L then
			ed.target.Text = "No drawing yet. Go to the Draw tab and press DONE."
			return
		end
		local acc = L.path.acc and (L.path.acc .. " > ") or ""
		ed.target.Text = "On: " .. acc .. L.path.name .. "  (" .. tostring(L.face):match("(%w+)$") .. ")"
		ed.sSize.set(L.size)
		ed.sX.set(L.x)
		ed.sY.set(L.y)
		ed.sRot.set(L.rot)
		for _, fb in ipairs(ed.faceBtns) do E.UI.setOn(fb[1], fb[2] == L.face) end
	end

	function E.St.edit(field, val)
		local L = E.Draw.sel
		if not L then return end
		L[field] = val
		E.Draw.update(L, field == "face")
	end

	function E.St.refreshLayers()
		local St = E.St
		if not St.list then return end
		for _, c in ipairs(St.list:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
		for i, L in ipairs(E.Draw.layers) do
			local b = Instance.new("TextButton")
			b.Size = UDim2.new(1, -4, 0, 34)
			b.Text = tostring(i) .. ". " .. L.kind .. " - " .. L.path.name
			b.TextWrapped = true
			b.Parent = St.list
			styleVibrantBtn(b, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10)
			E.UI.setOn(b, L == E.Draw.sel)
			b.TextSize = 10
			b.MouseButton1Click:Connect(function()
				E.Draw.sel = L
				St.refreshLayers()
				St.syncEditor()
			end)
		end
		St.syncEditor()
	end

	function E.St.refreshParts()
		local St = E.St
		if not St.partsRow then return end
		for _, c in ipairs(St.partsRow:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
		local char = player.Character
		if not char then return end
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" then
				local acc = d.Parent and d.Parent:IsA("Accoutrement") and d.Parent.Name or nil
				local label = acc and (acc .. ">" .. d.Name) or d.Name
				local b = Instance.new("TextButton")
				b.Size = UDim2.new(0, math.clamp(#label * 7 + 14, 50, 150), 1, -4)
				b.Text = label
				b.Parent = St.partsRow
				styleVibrantBtn(b, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10)
				b.MouseButton1Click:Connect(function()
					local L = E.Draw.sel
					if not L then
						notify("Make a drawing first")
						return
					end
					L.path = { acc = acc, name = d.Name }
					L.x, L.y = 0, 0
					E.Draw.update(L, true)
					St.refreshLayers()
				end)
			end
		end
	end

	-- ---------- log tab ----------
	function E.St.buildLog(pane)
		E.UI.button(pane, "Copy log", 4, 4, 90, 26, 1, Color3.fromRGB(0, 185, 255), Color3.fromRGB(95, 85, 255), 11, function()
			local txt = table.concat(E.Log.lines, "\n")
			if setclipboard then
				pcall(setclipboard, txt)
				notify("Log copied")
			else
				notify("This executor can't copy - screenshot the log")
			end
		end)
		E.UI.button(pane, "Clear", 100, 4, 70, 26, 1, Color3.fromRGB(255, 65, 95), Color3.fromRGB(175, 25, 70), 11, function()
			E.Log.lines = {}
			E.Log.label.Text = "(empty)"
		end)
		E.UI.button(pane, "Run death test", 176, 4, 130, 26, 1, Color3.fromRGB(255, 190, 40), Color3.fromRGB(255, 70, 120), 11, function()
			E.St.deathTest()
		end)
		E.UI.label(pane, "Newest line is on top.", 312, 4, 190, 26, 1, 9)
		local sf = Instance.new("ScrollingFrame")
		sf.Position = UDim2.new(0, 4, 0, 36)
		sf.Size = UDim2.new(1, -8, 1, -40)
		sf.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
		sf.BorderSizePixel = 0
		sf.ScrollBarThickness = 4
		sf.CanvasSize = UDim2.new(0, 0, 0, 0)
		sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
		sf.Parent = pane
		local lb = Instance.new("TextLabel")
		lb.BackgroundTransparency = 1
		lb.Size = UDim2.new(1, -8, 0, 0)
		lb.AutomaticSize = Enum.AutomaticSize.Y
		lb.Position = UDim2.new(0, 4, 0, 2)
		lb.TextWrapped = true
		lb.TextXAlignment = Enum.TextXAlignment.Left
		lb.TextYAlignment = Enum.TextYAlignment.Top
		lb.Font = Enum.Font.Code
		lb.TextSize = 11
		lb.TextColor3 = Color3.fromRGB(210, 255, 220)
		lb.Text = #E.Log.lines > 0 and table.concat(E.Log.lines, "\n") or "(nothing yet)"
		lb.Parent = sf
		E.Log.label = lb
	end

	-- ---------- picture browser ----------
	function E.St.openFiles(onPick)
		local old = overlayGui:FindFirstChild("ZanzerFiles")
		if old then old:Destroy() end
		local cam = Workspace.CurrentCamera
		local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
		local W, H = 440, 320
		local dlg = Instance.new("Frame")
		dlg.Name = "ZanzerFiles"
		dlg.Size = UDim2.new(0, W, 0, H)
		dlg.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
		dlg.BorderSizePixel = 0
		dlg.Active = true
		dlg.ZIndex = 210
		dlg.Parent = overlayGui
		E.UI.corner(dlg, 10)
		local sc = Instance.new("UIScale")
		sc.Scale = math.clamp(math.min((vs.X - 16) / W, (vs.Y - 16) / H), 0.4, 1)
		sc.Parent = dlg
		dlg.Position = UDim2.new(0, math.max(4, (vs.X - W * sc.Scale) / 2), 0, math.max(4, (vs.Y - H * sc.Scale) / 2))
		local tbar = Instance.new("Frame")
		tbar.Size = UDim2.new(1, 0, 0, 40)
		tbar.BackgroundTransparency = 1
		tbar.Parent = dlg
		E.UI.makeDraggable(tbar, dlg, nil)
		E.UI.label(tbar, "Pick a picture (png / jpg)", 14, 8, 250, 24, 1, 15)
		E.UI.button(dlg, "X", W - 50, 6, 40, 28, 3, Color3.fromRGB(190, 55, 60), Color3.fromRGB(130, 35, 45), 13, function()
			dlg:Destroy()
		end)
		local status = E.UI.label(dlg, "Looking for pictures...", 14, 40, W - 130, 32, 2, 9)
		status.TextColor3 = Color3.fromRGB(190, 190, 205)
		local grid = Instance.new("ScrollingFrame")
		grid.Position = UDim2.new(0, 10, 0, 74)
		grid.Size = UDim2.new(1, -20, 1, -84)
		grid.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
		grid.BorderSizePixel = 0
		grid.ScrollBarThickness = 4
		grid.CanvasSize = UDim2.new(0, 0, 0, 0)
		grid.AutomaticCanvasSize = Enum.AutomaticSize.Y
		grid.Parent = dlg
		E.UI.corner(grid, 6)
		local gl = Instance.new("UIGridLayout")
		gl.CellSize = UDim2.new(0, 92, 0, 108)
		gl.CellPadding = UDim2.new(0, 6, 0, 6)
		gl.Parent = grid
		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, 6)
		pad.PaddingTop = UDim.new(0, 6)
		pad.Parent = grid

		local alive = true
		dlg.Destroying:Connect(function() alive = false end)
		local gen = 0
		local function refresh()
			gen = gen + 1
			local my = gen
			for _, ch in ipairs(grid:GetChildren()) do
				if ch:IsA("GuiObject") then ch:Destroy() end
			end
			status.Text = "Looking for pictures..."
			task.spawn(function()
				local files, scanned, err, readable = E.Draw.scanImages()
				if not alive or my ~= gen then return end
				if err then
					status.Text = "Can't list files: " .. tostring(err) .. ". Type a name instead."
					return
				end
				if #files == 0 then
					local exn = "your executor"
					pcall(function() exn = tostring(identifyexecutor()) end)
					local rd = (readable and #readable > 0) and table.concat(readable, ", ") or "none"
					status.Text = "Readable folders: " .. rd .. ". No png/jpg in them. " .. exn .. " may block the Gallery - copy pictures into " .. exn .. " > Workspace, then Refresh."
					return
				end
				status.Text = "Found " .. tostring(#files) .. " pictures (checked " .. tostring(scanned) .. " folders). Tap one."
				local thumbs = {}
				for i, path in ipairs(files) do
					local card = Instance.new("TextButton")
					card.Text = ""
					card.Parent = grid
					styleVibrantBtn(card, Color3.fromRGB(46, 46, 54), Color3.fromRGB(34, 34, 42), 10)
					local th = Instance.new("ImageLabel")
					th.BackgroundTransparency = 1
					th.Position = UDim2.new(0, 4, 0, 4)
					th.Size = UDim2.new(1, -8, 0, 72)
					th.ScaleType = Enum.ScaleType.Fit
					th.Parent = card
					local lb = Instance.new("TextLabel")
					lb.BackgroundTransparency = 1
					lb.Position = UDim2.new(0, 3, 0, 78)
					lb.Size = UDim2.new(1, -6, 0, 28)
					lb.Text = string.match(path, "([^/\\]+)$") or path
					lb.TextColor3 = Color3.fromRGB(255, 255, 255)
					lb.Font = Enum.Font.GothamBold
					lb.TextSize = 9
					lb.TextWrapped = true
					lb.TextTruncate = Enum.TextTruncate.AtEnd
					lb.Parent = card
					thumbs[#thumbs + 1] = { path = path, img = th }
					card.MouseButton1Click:Connect(function()
						task.spawn(function()
							local asset, e2 = E.Draw.fileToAsset(path)
							if asset then
								onPick(asset)
								notify("Picture loaded")
								if dlg.Parent then dlg:Destroy() end
							else
								notify("Image: " .. tostring(e2))
							end
						end)
					end)
				end
				for i, t in ipairs(thumbs) do
					if not alive or my ~= gen then return end
					if i > 80 then break end
					local asset = E.Draw.fileToAsset(t.path)
					if asset and t.img.Parent then t.img.Image = asset end
					task.wait(0.03)
				end
			end)
		end
		E.UI.button(dlg, "Refresh", W - 118, 42, 100, 26, 3, Color3.fromRGB(0, 130, 220), Color3.fromRGB(0, 100, 190), 12, refresh)
		refresh()
	end

	-- ---------- bundle dialog with 3D preview ----------
	function E.UI.chooseBundle(item)
		local id = tonumber(item.Id or item.id)
		if not id then return false end
		local name = tostring(item.Name or item.name or ("Bundle " .. tostring(id)))
		local headsOnly = item._heads or string.find(tostring(item.BundleType or ""), "DynamicHead", 1, true) ~= nil
		local dlgHost = E.dlgHost or overlayGui
		local old = dlgHost:FindFirstChild("ZanzerBundleDlg")
		if old then old:Destroy() end

		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local rig = (hum and hum.RigType == Enum.HumanoidRigType.R6) and "R6" or "R15"
		local cam = Workspace.CurrentCamera
		local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
		local W, H = 470, 424

		local dlg = Instance.new("Frame")
		dlg.Name = "ZanzerBundleDlg"
		dlg.Size = UDim2.new(0, W, 0, H)
		dlg.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
		dlg.BorderSizePixel = 0
		dlg.Active = true
		dlg.ZIndex = 200
		dlg.Parent = dlgHost
		E.UI.corner(dlg, 10)
		if E.redSkin then pcall(E.redSkin, dlg) end
		local sc = Instance.new("UIScale")
		sc.Scale = math.clamp(math.min((vs.X - 16) / W, (vs.Y - 16) / H), 0.4, 1)
		sc.Parent = dlg
		dlg.Position = UDim2.new(0, math.max(4, (vs.X - W * sc.Scale) / 2), 0, math.max(4, (vs.Y - H * sc.Scale) / 2))

		local tbar = Instance.new("Frame")
		tbar.Size = UDim2.new(1, 0, 0, 44)
		tbar.BackgroundTransparency = 1
		tbar.Parent = dlg
		E.UI.makeDraggable(tbar, dlg, nil)
		local ttl = E.UI.label(tbar, name .. " · " .. rig, 16, 8, W - 90, 28, 1, 17)
		ttl.TextTruncate = Enum.TextTruncate.AtEnd
		local xb = E.UI.button(dlg, "X", W - 54, 8, 40, 30, 3, Color3.fromRGB(190, 55, 60), Color3.fromRGB(130, 35, 45), 14, function()
			dlg:Destroy()
		end)

		-- 3D preview
		local vp = Instance.new("ViewportFrame")
		vp.Position = UDim2.new(0, 14, 0, 52)
		vp.Size = UDim2.new(0, 206, 0, 244)
		vp.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
		vp.BorderSizePixel = 0
		vp.Ambient = Color3.fromRGB(165, 165, 175)
		vp.LightColor = Color3.fromRGB(255, 255, 255)
		vp.LightDirection = Vector3.new(-1, -1, -1)
		vp.Parent = dlg
		E.UI.corner(vp, 8)
		local status = E.UI.label(dlg, "Loading preview...", 24, 170, 186, 40, 4, 12)
		status.TextXAlignment = Enum.TextXAlignment.Center
		local foot = E.UI.label(dlg, "Loading bundle and building preview...", 14, 398, W - 28, 18, 2, 10)
		foot.TextColor3 = Color3.fromRGB(170, 170, 185)
		foot.TextXAlignment = Enum.TextXAlignment.Center

		-- right side
		local nameBox = E.UI.label(dlg, name, 232, 56, 140, 26, 2, 12)
		nameBox.BackgroundTransparency = 0
		nameBox.BackgroundColor3 = Color3.fromRGB(44, 44, 50)
		nameBox.TextXAlignment = Enum.TextXAlignment.Center
		nameBox.TextTruncate = Enum.TextTruncate.AtEnd
		E.UI.corner(nameBox, 6)

		local sel = {}
		for _, g in ipairs(E.GROUPLIST) do
			sel[g[1]] = (not headsOnly) or g[1] == "head"
		end
		local btns = {}
		local ids = {}
		local alive = true
		local reloadToken = 0
		local angle, dragging, model, basePivot = 0, false, nil, CFrame.new()

		local function loadPreview()
			reloadToken = reloadToken + 1
			local my = reloadToken
			status.Visible = true
			status.Text = "Loading preview..."
			if model then
				model:Destroy()
				model = nil
			end
			task.spawn(function()
				if #ids == 0 then
					E.Log.add("preview: reading bundle items")
					ids = E.Body.bundleAssetIds(id)
				end
				if not alive or my ~= reloadToken then return end
				if #ids == 0 then
					status.Text = "Could not read this bundle"
					return
				end
				local desc = E.Body.makeDesc(ids, E.UI.allowed(sel), true)
				if not alive or my ~= reloadToken then return end
				E.Log.add("preview: building model")
				local okm, m = pcall(function()
					return game:GetService("Players"):CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R15)
				end)
				if not alive or my ~= reloadToken then
					if okm and m then m:Destroy() end
					return
				end
				if not okm or not m then
					status.Text = "3D preview unavailable here"
					local th = Instance.new("ImageLabel")
					th.Name = "Fallback"
					th.BackgroundTransparency = 1
					th.Size = UDim2.new(1, 0, 1, 0)
					th.Image = "rbxthumb://type=BundleThumbnail&id=" .. tostring(id) .. "&w=420&h=420"
					th.Parent = vp
					return
				end
				for _, d in ipairs(m:GetDescendants()) do
					if d:IsA("BasePart") then d.Anchored = true end
				end
				pcall(E.Body.fixPreviewAcc, m)
				m.Parent = vp
				local cf, size = m:GetBoundingBox()
				local c2 = Instance.new("Camera")
				c2.FieldOfView = 35
				local dist = (size.Y / 2) / math.tan(math.rad(35 / 2)) * 1.2
				c2.CFrame = CFrame.lookAt(cf.Position + Vector3.new(0, 0, -dist), cf.Position)
				c2.Parent = vp
				vp.CurrentCamera = c2
				basePivot = CFrame.new(m:GetPivot().Position)
				model = m
				status.Visible = false
				foot.Text = "Preview loaded from catalog. Adjust HipHeight until the feet rest on the floor."
			end)
		end

				-- your character, live, with take-off buttons under it
		local removed = {}
		local function liveView()
			reloadToken = reloadToken + 1
			if model then model:Destroy() model = nil end
			for _, ch in ipairs(vp:GetChildren()) do
				if ch:IsA("Camera") or ch.Name == "Fallback" then ch:Destroy() end
			end
			local c = player.Character
			if not c then return end
			local okc, m = pcall(function()
				c.Archivable = true
				return c:Clone()
			end)
			if not okc or not m then return end
			for _, d in ipairs(m:GetDescendants()) do
				if d:IsA("BaseScript") then d:Destroy()
				elseif d:IsA("BasePart") then
					d.Anchored = true
					d.LocalTransparencyModifier = 0
				end
			end
			m.Parent = vp
			local cf, size = m:GetBoundingBox()
			local c2 = Instance.new("Camera")
			c2.FieldOfView = 35
			local dist = (size.Y / 2) / math.tan(math.rad(35 / 2)) * 1.2
			c2.CFrame = CFrame.lookAt(cf.Position + Vector3.new(0, 0, -dist), cf.Position)
			c2.Parent = vp
			vp.CurrentCamera = c2
			basePivot = CFrame.new(m:GetPivot().Position)
			model = m
			status.Visible = false
			foot.Text = "This is your character right now."
		end
		local function offClass(...)
			local c = player.Character
			if not c then return end
			local names = { ... }
			for _, d in ipairs(c:GetChildren()) do
				for _, cn in ipairs(names) do
					if d:IsA(cn) then
						removed[#removed + 1] = { inst = d, parent = c }
						d.Parent = nil
						break
					end
				end
			end
		end
		local function underBtn(text, x, y, c1, c2, fn)
			E.UI.button(dlg, text, x, y, 100, 26, 2, c1, c2, 11, function()
				fn()
				task.delay(0.5, liveView)
			end)
		end
		local g1, g2 = Color3.fromRGB(120, 60, 170), Color3.fromRGB(85, 40, 125)
		local r1, r2 = Color3.fromRGB(190, 55, 60), Color3.fromRGB(130, 35, 45)
		local b1, b2 = Color3.fromRGB(60, 75, 110), Color3.fromRGB(45, 55, 85)
		local n1, n2 = Color3.fromRGB(5, 150, 95), Color3.fromRGB(5, 120, 80)
		underBtn("Clothes off", 14, 302, g1, g2, function()
			offClass("Shirt", "Pants", "ShirtGraphic")
			if E.extraOff then pcall(E.extraOff, "clothes") end
		end)
		underBtn("Accessories off", 120, 302, g1, g2, function() offClass("Accessory") end)
		underBtn("Take off ALL", 14, 332, r1, r2, function()
			offClass("Shirt", "Pants", "ShirtGraphic", "Accessory")
			if E.extraOff then pcall(E.extraOff, "all") end
			pcall(function() E.Body.restoreAll() end)
			local h2 = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if E.Body.realBackup and h2 then
				safeApplyDescription(h2, E.Body.realBackup, false)
				E.Body.realBackup = nil
			end
		end)
		underBtn("Put back", 120, 332, n1, n2, function()
			for _, r in ipairs(removed) do
				if r.parent and r.inst then pcall(function() r.inst.Parent = r.parent end) end
			end
			removed = {}
		end)
		E.UI.button(dlg, "My character", 14, 362, 100, 26, 2, b1, b2, 11, liveView)
		E.UI.button(dlg, "Bundle preview", 120, 362, 100, 26, 2, b1, b2, 11, loadPreview)

		local rsConn = game:GetService("RunService").RenderStepped:Connect(function(dt)
			if model and model.Parent then
				if not dragging then angle = angle + dt * 0.9 end
				model:PivotTo(basePivot * CFrame.Angles(0, angle, 0))
			end
		end)
		dlg.Destroying:Connect(function()
			alive = false
			rsConn:Disconnect()
		end)
		local dStart = 0
		vp.InputBegan:Connect(function(input)
			if E.UI.isPress(input) then
				dragging = true
				dStart = input.Position.X
			end
		end)
		vp.InputChanged:Connect(function(input)
			if dragging and E.UI.isMove(input) then
				angle = angle + (input.Position.X - dStart) * 0.012
				dStart = input.Position.X
			end
		end)
		vp.InputEnded:Connect(function(input)
			if E.UI.isPress(input) then dragging = false end
		end)

		E.UI.button(dlg, "Reload Preview", 376, 56, 80, 26, 2, Color3.fromRGB(0, 130, 220), Color3.fromRGB(0, 100, 190), 9, loadPreview)

		E.UI.label(dlg, "Body parts to apply", 232, 92, 224, 18, 2, 13)
		local pendingReload = 0
		local function refreshBtns()
			for _, g in ipairs(E.GROUPLIST) do E.UI.setOn(btns[g[1]], sel[g[1]]) end
		end
		local function schedule()
			pendingReload = pendingReload + 1
			local mine = pendingReload
			task.delay(0.4, function()
				if alive and mine == pendingReload then loadPreview() end
			end)
		end
		for i, g in ipairs(E.GROUPLIST) do
			local key = g[1]
			local b = E.UI.button(dlg, g[2], 232 + ((i - 1) % 2) * 116, 114 + math.floor((i - 1) / 2) * 32, 108, 28, 2,
				Color3.fromRGB(30, 170, 115), Color3.fromRGB(0, 120, 190), 12, function()
					sel[key] = not sel[key]
					refreshBtns()
					schedule()
				end)
			btns[key] = b
		end
		refreshBtns()
		E.UI.button(dlg, "Select All", 232, 212, 108, 28, 2, Color3.fromRGB(60, 75, 110), Color3.fromRGB(45, 55, 85), 12, function()
			for _, g in ipairs(E.GROUPLIST) do sel[g[1]] = true end
			refreshBtns()
			schedule()
		end)
		E.UI.button(dlg, "Select None", 348, 212, 108, 28, 2, Color3.fromRGB(85, 70, 70), Color3.fromRGB(60, 50, 50), 12, function()
			for _, g in ipairs(E.GROUPLIST) do sel[g[1]] = false end
			refreshBtns()
			schedule()
		end)
		local hip0 = hum and hum.HipHeight or 2
		E.UI.slider(dlg, "HipHeight", 232, 246, 224, 0, 8, hip0, "%.2f", function(v)
			local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if h then pcall(function() h.HipHeight = v end) end
			E.Body.hip = v
		end)
		local function pickInfo()
			local any, all = false, true
			for _, g in ipairs(E.GROUPLIST) do
				if sel[g[1]] then any = true else all = false end
			end
			return any, all
		end
		-- real avatar change (like Roblox does it), then check that it really changed
		local function realWay(list, allowedSet)
			local h0 = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if not h0 then return false end
			if not E.Body.realBackup then
				pcall(function() E.Body.realBackup = h0:GetAppliedDescription() end)
			end
			local okS = E.Body.descFallback(list, allowedSet)
			if not okS then return false end
			task.wait(1.2)
			local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if not h then return false end
			local okd, d = pcall(function() return h:GetAppliedDescription() end)
			if not okd or not d then return false end
			local changed = false
			for _, aid in ipairs(list) do
				local prop = E.TYPEPROP[E.Body.assetTypeId(aid)]
				if prop then
					local okp, v = pcall(function() return d[prop] end)
					if okp and tostring(v) == tostring(aid) then changed = true end
				end
			end
			if changed then
				E.Body.restartMotion()
				task.spawn(E.Body.autoHeight)
			end
			return changed
		end
		E.UI.button(dlg, "Overlay", 340, 288, 62, 30, 2, Color3.fromRGB(60, 75, 110), Color3.fromRGB(45, 55, 85), 11, function()
			local any, all = pickInfo()
			if not any then notify("Pick at least one part") return end
			local extras = all and true or (sel.head and "face" or false)
			local allowed = (all and not headsOnly) and nil or E.UI.allowed(sel)
			foot.Text = "Applying with the overlay way..."
			task.spawn(function()
				local okO = E.Body.wearBundle(id, name, allowed, extras)
				foot.Text = okO and "Overlay applied." or "Overlay could not apply."
				if okO then E.Body.autoHeight() end
			end)
		end)
		E.UI.button(dlg, "Auto height", W - 214, 10, 76, 26, 5, Color3.fromRGB(60, 75, 110), Color3.fromRGB(45, 55, 85), 11, function()
			task.spawn(function()
				E.Body.autoHeight()
				foot.Text = "Height adjusted so your feet touch the floor."
			end)
		end)
		E.UI.button(dlg, "Fix move", W - 132, 10, 72, 26, 5, Color3.fromRGB(60, 75, 110), Color3.fromRGB(45, 55, 85), 11, function()
			task.spawn(function()
				E.Body.restartMotion()
				foot.Text = "Animations restarted."
			end)
		end)
		E.UI.button(dlg, "Take Off", 406, 288, 50, 30, 2, Color3.fromRGB(190, 55, 60), Color3.fromRGB(130, 35, 45), 11, function()
			task.spawn(function()
				pcall(function() E.Body.restoreAll() end)
				local h2 = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
				if E.Body.realBackup and h2 then
					safeApplyDescription(h2, E.Body.realBackup, false)
					E.Body.realBackup = nil
				end
				foot.Text = "Bundle is off. Your own body is back."
				E.Body.autoHeight()
			end)
		end)
		local apply = E.UI.button(dlg, "Apply", 232, 288, 104, 30, 2, Color3.fromRGB(5, 150, 95), Color3.fromRGB(5, 120, 80), 13, function()
			local any, all = pickInfo()
			if not any then notify("Pick at least one part") return end
			local allowed = (all and not headsOnly) and nil or E.UI.allowed(sel)
			local extras = all and true or (sel.head and "face" or false)
			foot.Text = "Applying..."
			task.spawn(function()
				local list = (#ids > 0) and ids or E.Body.bundleAssetIds(id)
				if realWay(list, allowed) then
					foot.Text = "Applied. Take Off undoes it. Nothing changed? Press Overlay."
					if E.onWorn then pcall(E.onWorn, name or "bundle") end
					return
				end
				foot.Text = "Real way did not change you. Trying overlay..."
				local okA = E.Body.wearBundle(id, name, allowed, extras)
				if okA then
					foot.Text = "Applied with overlay. Take Off undoes it."
					if E.onWorn then pcall(E.onWorn, name or "bundle") end
				else
					foot.Text = "Could not apply - try again or pick other parts"
				end
			end)
		end)

		loadPreview()
		return true
	end

	-- ---------- launcher + quick buttons ----------
	function E.UI.init(switchTab)
		local lb = Instance.new("TextButton")
		lb.Name = "ZanzerStudioLauncher"
		lb.Text = "Studio"
		lb.Size = UDim2.new(0, 74, 0, 30)
		lb.Position = UDim2.new(0, 10, 0, 170)
		lb.ZIndex = 90
		lb.Parent = overlayGui
		styleVibrantBtn(lb, Color3.fromRGB(255, 190, 40), Color3.fromRGB(255, 70, 120), 13)
		E.UI.makeDraggable(lb, lb, function() E.St.toggle() end)

		local function qbtn(text, w, c1, c2, fn)
			local b = Instance.new("TextButton")
			b.Text = text
			b.Size = UDim2.new(0, w, 0, 24)
			b.ZIndex = 20
			b.LayoutOrder = 0
			b.Parent = quickBar
			styleVibrantBtn(b, c1, c2, 10)
			b.MouseButton1Click:Connect(fn)
		end
		E.St.switch = switchTab
		qbtn("Bundles", 62, Color3.fromRGB(255, 190, 40), Color3.fromRGB(255, 70, 120), function() E.St.open("body") end)
		qbtn("Draw", 48, Color3.fromRGB(60, 230, 160), Color3.fromRGB(40, 140, 255), function() E.St.open("draw") end)

		game:GetService("UserInputService").InputBegan:Connect(E.St.onWorldInput)

		local function hookDeath(char)
			task.spawn(function()
				local h = char:WaitForChild("Humanoid", 10)
				if h then
					h.Died:Connect(function()
						E.Log.add("*** YOU DIED. Last step before it: " .. tostring(E.Log.last))
						E.Body.onDeath()
						pcall(function() E.St.open("log") end)
						if setclipboard then
							pcall(setclipboard, table.concat(E.Log.lines, "\n"))
							notify("You died - the log was copied. Paste it to me.")
						end
					end)
				end
			end)
		end
		if player.Character then hookDeath(player.Character) end
		player.CharacterAdded:Connect(hookDeath)
	end

	-- ===== Web image search + death test =====
	E.Web = {
		cache = {},
		UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36",
	}

	function E.Web.get(url, extraHeaders)
		local reqFn = request or http_request or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request)
		if type(reqFn) == "function" then
			local hdr = {
				["User-Agent"] = E.Web.UA,
				["Accept"] = "image/avif,image/webp,image/apng,image/*,text/html,application/xhtml+xml,*/*;q=0.8",
				["Accept-Language"] = "en-US,en;q=0.9",
			}
			if extraHeaders then for k, v in pairs(extraHeaders) do hdr[k] = v end end
			local ok, r = pcall(reqFn, { Url = url, Method = "GET", Headers = hdr })
			if ok and type(r) == "table" then
				local body = r.Body or r.body
				local status = r.StatusCode or r.Status or r.status_code
				if type(body) == "string" and #body > 0 and (not status or tonumber(status) == 200) and r.Success ~= false then
					return body
				end
			end
		end
		local body
		pcall(function() body = game:HttpGet(url) end)
		if type(body) == "string" and #body > 0 then return body end
		return nil
	end

	function E.Web.hash(s)
		local h = 5381
		for i = 1, #s do h = (h * 33 + string.byte(s, i)) % 4294967296 end
		return tostring(h)
	end

	function E.Web.unescape(s)
		s = string.gsub(s, "&quot;", '"')
		s = string.gsub(s, "&#39;", "'")
		s = string.gsub(s, "&lt;", "<")
		s = string.gsub(s, "&gt;", ">")
		s = string.gsub(s, "&amp;", "&")
		s = string.gsub(s, "\\/", "/")
		return s
	end

	-- Multi-engine image search. Uses moderate filtering to allow a wider range of ordinary images.
	function E.Web.openGoogle(q)
		local HttpService = game:GetService("HttpService")
		local url = "https://www.google.com/search?tbm=isch&q=" .. HttpService:UrlEncode(q or "") .. "&safe=active"
		-- Open through Roblox's browser bridge (normally the device's default browser).
		local opened = false
		pcall(function()
			game:GetService("GuiService"):OpenBrowserWindow(url)
			opened = true
		end)
		-- Some executors expose a direct URL opener; try it if the Roblox bridge is unavailable.
		if not opened then
			local openFn = openurl or open_url
			if type(openFn) == "function" then
				opened = pcall(openFn, url)
			end
		end
		-- Clipboard fallback lets the user paste the Google Images search into any browser app.
		if not opened and type(setclipboard) == "function" then
			pcall(setclipboard, url)
		end
		return url, opened
	end

	function E.Web.search(q, offset)
		local HttpService = game:GetService("HttpService")
		local enc = HttpService:UrlEncode(q or "")
		local off = tonumber(offset) or 0
		local out, seen = {}, {}

		local function decodeUrl(v)
			if not v then return nil end
			v = E.Web.unescape(v)
			v = string.gsub(v, "\\/", "/")
			v = string.gsub(v, "\\u0026", "&")
			v = string.gsub(v, "\\u003d", "=")
			v = string.gsub(v, "\\u003f", "?")
			v = string.gsub(v, "\\u003a", ":")
			v = string.gsub(v, "\\u002f", "/")
			v = string.gsub(v, "^%s+", "")
			v = string.gsub(v, "%s+$", "")
			return v
		end

		local function push(full, thumb, title)
			full, thumb = decodeUrl(full), decodeUrl(thumb or full)
			local key = full or thumb
			if key and string.match(key, "^https?://") and not seen[key] then
				seen[key] = true
				out[#out + 1] = {
					full = full,
					thumb = thumb or full,
					title = decodeUrl(title) or "Image result",
				}
			end
		end

		-- Google Images first: collect paired original (ou) and thumbnail (tu) URLs.
		-- Google embeds these in JSON-like page data and escapes slashes/entities.
		local googleUrl = "https://www.google.com/search?tbm=isch&q=" .. enc .. "&safe=active&ijn=" .. tostring(math.floor(off / 100))
		local gBody = E.Web.get(googleUrl, {
			["Referer"] = "https://www.google.com/",
			["Accept"] = "text/html,application/xhtml+xml,*/*;q=0.8",
		})
		if gBody then
			gBody = string.gsub(gBody, "&quot;", '"')
			gBody = string.gsub(gBody, "&#x3d;", "=")
			local originals, thumbs, titles = {}, {}, {}
			for v in string.gmatch(gBody, '"ou"%s*:%s*"(.-)"') do originals[#originals + 1] = decodeUrl(v) end
			for v in string.gmatch(gBody, '"tu"%s*:%s*"(.-)"') do thumbs[#thumbs + 1] = decodeUrl(v) end
			for v in string.gmatch(gBody, '"pt"%s*:%s*"(.-)"') do titles[#titles + 1] = decodeUrl(v) end
			for i, full in ipairs(originals) do
				if string.match(full or "", "^https?://") then push(full, thumbs[i] or full, titles[i] or "Google Images") end
			end
		end

		-- Bing fallback. Its async endpoint returns JSON inside HTML attributes;
		-- handle both entity-escaped and plain JSON attribute formats.
		if #out == 0 then
			local bingUrl = "https://www.bing.com/images/async?q=" .. enc .. "&first=" .. tostring(off)
				.. "&count=35&adlt=moderate&mmasync=1"
			local body = E.Web.get(bingUrl, {
				["Referer"] = "https://www.bing.com/images/search?q=" .. enc,
				["Accept"] = "text/html,application/xhtml+xml,*/*;q=0.8",
			})
			if body then
				for m in string.gmatch(body, 'm=["\'](.-)["\']') do
					local decoded = string.gsub(m, "&quot;", '"')
					local full = string.match(decoded, '"murl"%s*:%s*"(.-)"') or string.match(decoded, 'murl:(.-),')
					local thumb = string.match(decoded, '"turl"%s*:%s*"(.-)"')
					local title = string.match(decoded, '"t"%s*:%s*"(.-)"')
					if full or thumb then push(full, thumb or full, title or "Bing Images") end
				end
			end
		end

		-- DuckDuckGo JSON fallback.
		if #out == 0 then
			local ddgInit = E.Web.get("https://duckduckgo.com/?q=" .. enc .. "&iax=images&ia=images&kp=1")
			local vqd = ddgInit and (string.match(ddgInit, 'vqd="([^\"]+)"') or string.match(ddgInit, "vqd=([%w%-_]+)"))
			if vqd then
				local ddgApi = "https://duckduckgo.com/i.js?l=us-en&o=json&q=" .. enc
					.. "&vqd=" .. HttpService:UrlEncode(vqd) .. "&f=,,,,,&p=1&s=" .. tostring(off)
				local jBody = E.Web.get(ddgApi, { ["Referer"] = "https://duckduckgo.com/" })
				if jBody then
					local ok, data = pcall(function() return HttpService:JSONDecode(jBody) end)
					if ok and data and data.results then
						for _, r in ipairs(data.results) do push(r.image, r.thumbnail or r.image, r.title) end
					end
				end
			end
		end

		-- Openverse fallback (mature content excluded).
		if #out == 0 then
			local page = math.floor(off / 30) + 1
			local b2 = E.Web.get("https://api.openverse.org/v1/images/?q=" .. enc .. "&mature=false&page_size=30&page=" .. tostring(page))
			if b2 then
				local ok, data = pcall(function() return HttpService:JSONDecode(b2) end)
				if ok and data and data.results then
					for _, r in ipairs(data.results) do push(r.url, r.thumbnail or r.url, r.title) end
				end
			end
		end
		return out
	end

	function E.Web.toAsset(url)
		if type(url) ~= "string" or not string.match(url, "^https?://") then return nil, "invalid image URL" end
		if E.Web.cache[url] then return E.Web.cache[url] end
		local getAsset = getcustomasset or getsynasset
		if type(getAsset) ~= "function" or type(writefile) ~= "function" then
			return nil, "executor needs getcustomasset/getsynasset and writefile to show web thumbnails"
		end

		local origin = string.match(url, "^(https?://[^/]+)")
		local data = E.Web.get(url, origin and { ["Referer"] = origin .. "/", ["Accept"] = "image/*,*/*;q=0.8" } or nil)
		local function imageType(bytes)
			if type(bytes) ~= "string" or #bytes < 64 then return nil end
			local b1, b2, b3, b4 = string.byte(bytes, 1, 4)
			if b1 == 137 and b2 == 80 and b3 == 78 and b4 == 71 then return "png" end
			if b1 == 255 and b2 == 216 then return "jpg" end
			return nil
		end
		local ext = imageType(data)
		-- Convert WebP/GIF/blocked-host responses to PNG through the image proxy.
		if not ext then
			local encUrl = game:GetService("HttpService"):UrlEncode(url)
			data = E.Web.get("https://wsrv.nl/?url=" .. encUrl .. "&output=png", { ["Referer"] = "https://wsrv.nl/", ["Accept"] = "image/png,*/*;q=0.8" })
			ext = imageType(data)
		end
		if not ext then return nil, "download failed or source did not return a supported image" end
		local fname = "ZanzerWeb_" .. E.Web.hash(url) .. "." .. ext
		local wrote = pcall(writefile, fname, data)
		if not wrote then return nil, "executor blocked writefile" end
		local ok, asset = pcall(getAsset, fname)
		if ok and asset then E.Web.cache[url] = asset return asset end
		return nil, "executor could not create a local image asset"
	end

	function E.St.buildWeb(pane)
		local St = E.St
		local box = Instance.new("TextBox")
		box.Position = UDim2.new(0, 4, 0, 2)
		box.Size = UDim2.new(1, -158, 0, 28)
		box.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
		box.BorderSizePixel = 0
		box.PlaceholderText = "Search any picture on the web..."
		box.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
		box.Text = ""
		box.TextColor3 = Color3.fromRGB(255, 255, 255)
		box.Font = Enum.Font.Gotham
		box.TextSize = 12
		box.ClearTextOnFocus = false
		box.Parent = pane
		E.UI.corner(box, 6)
		local info = E.UI.label(pane, "Browse thumbnails below. Tap any picture to load it into Draw.", 4, 32, 400, 14, 1, 9)
		info.TextColor3 = Color3.fromRGB(170, 170, 185)
		local grid = Instance.new("ScrollingFrame")
		grid.Position = UDim2.new(0, 0, 0, 50)
		grid.Size = UDim2.new(1, 0, 1, -52)
		grid.BackgroundTransparency = 1
		grid.BorderSizePixel = 0
		grid.ScrollBarThickness = 4
		grid.CanvasSize = UDim2.new(0, 0, 0, 0)
		grid.AutomaticCanvasSize = Enum.AutomaticSize.Y
		grid.Parent = pane
		local gl = Instance.new("UIGridLayout")
		gl.CellSize = UDim2.new(0, 92, 0, 92)
		gl.CellPadding = UDim2.new(0, 6, 0, 6)
		gl.Parent = grid

		local W = { q = "", offset = 0, loading = false, gen = 0 }
		St.web = W
		local function run(append)
			if W.q == "" then return end
			if not append then
				W.gen = W.gen + 1
				W.offset = 0
				W.loading = false
				for _, c in ipairs(grid:GetChildren()) do
					if c:IsA("GuiObject") then c:Destroy() end
				end
				grid.CanvasPosition = Vector2.new(0, 0)
			end
			if W.loading then return end
			W.loading = true
			local gen = W.gen
			info.Text = "Searching image sources..."
			task.spawn(function()
				local okSearch, items = pcall(function()
					if not append and string.match(W.q, "^https?://") then
						return {{ full = W.q, thumb = W.q, title = "Image URL" }}
					end
					return E.Web.search(W.q, W.offset)
				end)
				if gen ~= W.gen then W.loading = false return end
				if not okSearch or type(items) ~= "table" then
					info.Text = "Search request failed. Check executor HTTP access and try again."
					W.loading = false
					return
				end
				W.offset = W.offset + 35
				if #items == 0 then
					info.Text = append and "No more results." or "No results. Executor may block HTTP requests or the search page changed."
					W.loading = false
					return
				end
				info.Text = "Found " .. tostring(#items) .. " results. Loading thumbnails..."
				local failedThumbs = 0
				for i, item in ipairs(items) do
					local card = Instance.new("TextButton")
					card.Text = ""
					card.Parent = grid
					styleVibrantBtn(card, Color3.fromRGB(46, 46, 54), Color3.fromRGB(34, 34, 42), 10)
					local th = Instance.new("ImageLabel")
					th.BackgroundTransparency = 1
					th.Position = UDim2.new(0, 3, 0, 3)
					th.Size = UDim2.new(1, -6, 1, -6)
					th.ScaleType = Enum.ScaleType.Fit
					th.Parent = card
					local label = Instance.new("TextLabel")
					label.BackgroundTransparency = 0.2
					label.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
					label.Text = "Loading..."
					label.TextColor3 = Color3.fromRGB(220, 220, 230)
					label.Font = Enum.Font.Gotham
					label.TextSize = 9
					label.Size = UDim2.new(1, -6, 0, 16)
					label.Position = UDim2.new(0, 3, 1, -19)
					label.Parent = card
					task.spawn(function()
						task.wait(0.06 * (i - 1))
						if gen ~= W.gen or not th.Parent then return end
						local okAsset, asset, err = pcall(function() return E.Web.toAsset(item.thumb or item.full) end)
						if okAsset and asset and th.Parent then
							th.Image = asset
							label.Visible = false
						else
							failedThumbs = failedThumbs + 1
							label.Text = "Preview unavailable"
						end
					end)
					card.MouseButton1Click:Connect(function()
						task.spawn(function()
							info.Text = "Loading selected picture..."
							local asset, err
							local okFull, a, e = pcall(function() return E.Web.toAsset(item.full or item.thumb) end)
							if okFull then asset, err = a, e else err = a end
							if not asset and item.thumb and item.thumb ~= item.full then
								local okThumb, a2, e2 = pcall(function() return E.Web.toAsset(item.thumb) end)
								if okThumb then asset, err = a2, e2 else err = a2 end
							end
							if asset and St.dr and St.dr.setImage then
								St.dr.setImage(asset)
								St.show("draw")
								info.Text = "Picture loaded - press DONE to place it"
								notify("Picture loaded into Draw")
							else
								info.Text = "Could not load picture: " .. tostring(err or "unknown error")
								notify("Picture: " .. tostring(err or "unknown error"))
							end
						end)
					end)
				end
				task.delay(2, function()
					if gen == W.gen and info.Parent then
						info.Text = "Showing results. Tap a thumbnail to import it."
					end
				end)
				W.loading = false
			end)
		end

		local go = E.UI.button(pane, "Search", 0, 2, 68, 28, 1, Color3.fromRGB(45, 215, 155), Color3.fromRGB(0, 155, 235), 12, function()
			W.q = box.Text
			run(false)
		end)
		go.Position = UDim2.new(1, -148, 0, 2)
		local google = E.UI.button(pane, "Google", 0, 2, 72, 28, 1, Color3.fromRGB(66, 133, 244), Color3.fromRGB(52, 103, 190), 11, function()
			local q = box.Text
			if q == "" then notify("Type an image search first") return end
			local _, opened = E.Web.openGoogle(q)
			if opened then
				notify("Opening Google Images in your device browser")
			else
				notify("Google Images link copied - paste it into any browser app")
			end
		end)
		google.Position = UDim2.new(1, -74, 0, 2)
		box.FocusLost:Connect(function(enter)
			if enter then
				W.q = box.Text
				run(false)
			end
		end)
		grid:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
			if grid.CanvasPosition.Y + grid.AbsoluteSize.Y >= grid.AbsoluteCanvasSize.Y - 60 then run(true) end
		end)
	end

	-- ---------- death test: tries one risky thing at a time and logs which one kills you ----------
	function E.St.deathTest()
		if E.St.testing then
			notify("Test already running")
			return
		end
		E.St.testing = true
		E.Log.add("=== DEATH TEST START (no protection on) ===")
		task.spawn(function()
			local function state()
				local c = player.Character
				local h = c and c:FindFirstChildOfClass("Humanoid")
				return c, h, (h ~= nil and h.Parent ~= nil and h.Health > 0)
			end
			local function step(label, fn)
				local c, h, ok = state()
				if not ok then
					E.Log.add("TEST stopped (you are dead) before: " .. label)
					return false
				end
				E.Log.add("TEST running: " .. label)
				local okf, err = pcall(fn, c, h)
				if not okf then E.Log.add("TEST error in step: " .. tostring(err)) end
				task.wait(2.5)
				local _, _, ok2 = state()
				if ok2 then
					E.Log.add("TEST ok, still alive: " .. label)
				else
					E.Log.add("*** DIED DURING: " .. label)
				end
				return ok2
			end
			local model
			local go = step("1) build a bundle avatar model (nothing is changed on you)", function(c, h)
				local d = h:GetAppliedDescription()
				model = game:GetService("Players"):CreateHumanoidModelFromDescription(d, Enum.HumanoidRigType.R15)
			end)
			if go then
				go = step("2) add a tiny welded part to your torso", function(c, h)
					local torso = c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso")
					local p = Instance.new("Part")
					p.Size = Vector3.new(0.3, 0.3, 0.3)
					p.Massless = true
					p.CanCollide = false
					p.CanTouch = false
					p.CanQuery = false
					p.Transparency = 0.4
					p.CFrame = torso.CFrame
					local w = Instance.new("Weld")
					w.Part0 = torso
					w.Part1 = p
					w.Parent = p
					p.Parent = E.Over.getFolder(c)
					task.wait(1.5)
					p:Destroy()
				end)
			end
			if go then
				go = step("3) hide your head for a moment (Transparency 1)", function(c, h)
					local head = c:FindFirstChild("Head")
					local old = head.Transparency
					head.Transparency = 1
					task.wait(1.5)
					head.Transparency = old
				end)
			end
			if go then
				go = step("4) weld a copy of your own head on top of it", function(c, h)
					local head = c:FindFirstChild("Head")
					local cl = head:Clone()
					for _, d in ipairs(cl:GetDescendants()) do
						if d:IsA("JointInstance") or d:IsA("BaseScript") then d:Destroy() end
					end
					cl.Name = "Ov_TestHead"
					cl.Massless = true
					cl.CanCollide = false
					cl.CanTouch = false
					cl.CanQuery = false
					cl.CFrame = head.CFrame
					local w = Instance.new("Weld")
					w.Part0 = head
					w.Part1 = cl
					w.Parent = cl
					cl.Parent = E.Over.getFolder(c)
					task.wait(1.5)
					cl:Destroy()
				end)
			end
			if go and model then
				go = step("5) overlay the bundle avatar's torso and hide your real torso", function(c, h)
					local src = model:FindFirstChild("UpperTorso")
					if src then E.Over.put(c, "UpperTorso", src, "test"); E.Over.relink() end
					task.wait(1.5)
					E.Over.clear("test")
				end)
			end
			if go and model then
				go = step("6) overlay the bundle avatar's head (face + bones)", function(c, h)
					local src = model:FindFirstChild("Head")
					if src then E.Over.put(c, "Head", src, "test"); E.Over.relink() end
					task.wait(1.5)
					E.Over.clear("test")
				end)
			end
			if model then pcall(function() model:Destroy() end) end
			if go then
				E.Log.add("=== DEATH TEST FINISHED: none of these killed you. So the death comes from somewhere else - tell me exactly what you press. ===")
			else
				E.Log.add("=== DEATH TEST ENDED EARLY: the last 'DIED DURING' line is the killer ===")
			end
			E.St.testing = false
			notify("Death test done - open the Log tab")
		end)
	end


	local function applyScalesNow(hum)
		if not hum then return end
		local hS, wS, dS, hdS, prS, btS = 1, 1, 1, 1, 0, 0
		local bH, bW, bD, bHd = 1, 1, 1, 1
		if savedDesc then
			bH = savedDesc.HeightScale or 1
			bW = savedDesc.WidthScale or 1
			bD = savedDesc.DepthScale or 1
			bHd = savedDesc.HeadScale or 1
		end
		if customScale then
			hS, wS, dS, hdS = customScale.h, customScale.w, customScale.d, customScale.head
		elseif savedDesc then
			hS, wS, dS, hdS = bH, bW, bD, bHd
			prS = savedDesc.ProportionScale or 0
			btS = savedDesc.BodyTypeScale or 0
		end

		-- undo any manual scaling first so we measure the real base size
		E.Man.restore()
		local before = E.Man.probe(hum.Parent)

		-- method A: the normal Roblox way (HumanoidDescription + scale values)
		E.Body.guardBegin(hum)
		pcall(function()
			local d = hum:GetAppliedDescription()
			d.HeightScale = hS
			d.WidthScale = wS
			d.DepthScale = dS
			d.HeadScale = hdS
			d.ProportionScale = prS
			d.BodyTypeScale = btS
			safeApplyDescription(hum, d, false)
		end)
		for _, c in ipairs(hum:GetChildren()) do
			if c:IsA("NumberValue") then
				if c.Name == "BodyHeightScale" then c.Value = hS
				elseif c.Name == "BodyWidthScale" then c.Value = wS
				elseif c.Name == "BodyDepthScale" then c.Value = dS
				elseif c.Name == "HeadScale" then c.Value = hdS
				elseif c.Name == "BodyProportionScale" then c.Value = prS
				elseif c.Name == "BodyTypeScale" then c.Value = btS
				end
			end
		end

		-- did the game accept method A?  if not, scale the parts directly (method B)
		task.wait(0.2)
		if hum.Parent then
			local after = E.Man.probe(hum.Parent)
			if E.Man.differs(before, after) then E.Man.engineWorked = true end
		end
		local rh, rw, rd, rhd = hS / math.max(bH, 0.01), wS / math.max(bW, 0.01), dS / math.max(bD, 0.01), hdS / math.max(bHd, 0.01)
		local needed = math.abs(rh - 1) > 0.02 or math.abs(rw - 1) > 0.02 or math.abs(rd - 1) > 0.02 or math.abs(rhd - 1) > 0.02
		if customScale and needed and not E.Man.engineWorked then
			E.Man.apply(rh, rw, rd, rhd)
		else
			E.Man.f = nil
		end
		pcall(E.Body.verify)
		E.Body.guardEnd(hum)
	end
	E.scaleHook = applyScalesNow

	local function applyHeadlessNow(char)
		if not char then return end
		local head = char:FindFirstChild("Head")
		if head and head:IsA("BasePart") then
			head.Transparency = 1
			head.LocalTransparencyModifier = 1
			for _, d in ipairs(head:GetDescendants()) do
				if d:IsA("Decal") or d:IsA("Texture") then d.Transparency = 1 end
			end
		end
	end

	function E.korbFallback(char)
		if not char then return end
		for _, partName in ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg" }) do
			local p = char:FindFirstChild(partName)
			if p and p:IsA("BasePart") then
				p.Transparency = (partName == "RightUpperLeg") and 0 or 1
				if partName == "Right Leg" then p.Transparency = 0.85 end
			end
		end
		local rightLeg = char:FindFirstChild("RightLowerLeg") or char:FindFirstChild("Right Leg") or char:FindFirstChild("RightUpperLeg")
		if rightLeg and not char:FindFirstChild("ZanzerModdedKorbloxLeg") then
			local legPart = Instance.new("Part")
			legPart.Name = "ZanzerModdedKorbloxLeg"
			legPart.Size = Vector3.new(0.75, 1.35, 0.75)
			legPart.Color = Color3.fromRGB(24, 24, 30)
			legPart.Material = Enum.Material.SmoothPlastic
			legPart.CanCollide = false
			legPart.Massless = true
			legPart.Parent = char
			local weld = Instance.new("WeldConstraint")
			weld.Part0 = rightLeg
			weld.Part1 = legPart
			weld.Parent = legPart
			table.insert(customAppliedParts, legPart)
		end
	end

	local function applyKorbloxNow(char)
		if not char then return end
		if E.Body.korbloxState ~= "failed" then
			if E.Body.hasTag("korblox") or E.Body.korbloxBusy then return end
			E.Body.korbloxBusy = true
			task.spawn(function()
				local n = 0
				pcall(function() n = E.Body.wearAsset(139607718, "korblox", false) end)
				local was = E.Body.korbloxState
				E.Body.korbloxState = (n > 0) and "ok" or "failed"
				E.Body.korbloxBusy = false
				if was ~= "ok" then
					notify(n > 0 and "Korblox leg applied" or "Korblox mesh blocked here - using look-alike leg")
				end
			end)
			return
		end
		E.korbFallback(char)
	end

	local function snapBody()
		local c = player.Character
		if not c then return end
		bodySnap = {}
		for _, d in ipairs(c:GetDescendants()) do
			if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" then
				bodySnap[d] = { Material = d.Material, Color = d.Color, Transparency = d.Transparency, Reflectance = d.Reflectance }
			elseif d:IsA("Decal") or d:IsA("Texture") then
				bodySnap[d] = { Transparency = d.Transparency }
			end
		end
	end

	local function restoreBody()
		for inst, props in pairs(bodySnap) do
			if inst and inst.Parent then
				for k, v in pairs(props) do
					pcall(function() inst[k] = v end)
				end
				pcall(function()
					if inst:IsA("BasePart") then inst.LocalTransparencyModifier = 0 end
				end)
			end
		end
	end

	local function restoreHeadless(char)
		if not char then return end
		local head = char:FindFirstChild("Head")
		if head then
			head.LocalTransparencyModifier = 0
			head.Transparency = 0
			for _, d in ipairs(head:GetDescendants()) do
				if d:IsA("Decal") or d:IsA("Texture") then d.Transparency = 0 end
			end
		end
	end

	local function restoreKorblox(char)
		if not char then return end
		E.Body.korbloxState = nil
		E.Body.korbloxBusy = false
		pcall(E.Body.restore, "korblox")
		local lg = char:FindFirstChild("ZanzerModdedKorbloxLeg")
		if lg then lg:Destroy() end
		for _, nm in ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg" }) do
			local p = char:FindFirstChild(nm)
			if p and p:IsA("BasePart") then p.Transparency = 0 end
		end
	end

	local function resetEverythingToNormal()
		customScale = nil
		E.Man.f = nil
		pcall(E.Body.restoreAll)
		headlessActive = false
		korbloxActive = false
		rainbowAuraEnabled = false
		rainbowBodyEnabled = false
		flyEnabled = false
		orbitTargetPlr = nil
		walkSpeedVal = nil
		jumpPowerVal = nil
		flySpeedVal = 60
		spinSpeed = 0
		noclipEnabled = false
		frozenEnabled = false
		infJumpEnabled = false
		Workspace.Gravity = origGravity
		clearCustomOverlays()
		resetShader()
		E.resetAll()

		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if root then
			root.Anchored = false
			local bv = root:FindFirstChild("ZanzerModdedFlyBV")
			if bv then bv:Destroy() end
		end
		if floatPlatform then
			floatPlatform:Destroy()
			floatPlatform = nil
		end

		if char then
			restoreBody()
			restoreHeadless(char)
			restoreKorblox(char)
			for _, p in ipairs(char:GetDescendants()) do
				if p:IsA("Highlight") and p.Name == "ZanzerModdedRainbowAura" then p:Destroy() end
			end
		end

		if hum then
			hum.WalkSpeed = 16
			hum.JumpPower = 50
			hum.Sit = false
			hum.PlatformStand = false
			hum.CameraOffset = Vector3.new(0, 0, 0)
			applyScalesNow(hum)
			local restored = false
			if savedDesc then
				restored = safeApplyDescription(hum, savedDesc, true)
			end
			if not restored then
				pcall(function()
					local fresh = Players:GetHumanoidDescriptionFromUserIdAsync(player.UserId)
					safeApplyDescription(hum, fresh, true)
				end)
			end
		end
		task.delay(1.2, function() pcall(snapBody) end)
	end


	pcall(function()
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then
			savedDesc = hum:GetAppliedDescription()
			refreshRigBadge()
		end
	end)
	pcall(snapBody)

	player.CharacterAdded:Connect(function(char)
		task.wait(0.35)
		refreshRigBadge()
		task.delay(0.8, function() pcall(snapBody) end)
		clearCustomOverlays()
		local h = char:FindFirstChildOfClass("Humanoid")
		E.Body.recs = {}
		E.Over.parts = {}
		E.Over.hidden = {}
		pcall(E.Over.stopFace)
		E.Over.hipBase = nil
		E.Man.orig = nil
		E.Man.char = nil
		if h and customScale then pcall(applyScalesNow, h) end
		task.delay(1.2, function()
			if player.Character ~= char then return end
			pcall(E.Body.reapply, true)
			pcall(E.Draw.reapply)
			local h2 = char:FindFirstChildOfClass("Humanoid")
			if h2 and customScale then pcall(applyScalesNow, h2) end
		end)
		if headlessActive then applyHeadlessNow(char) end
		if korbloxActive then applyKorbloxNow(char) end
	end)

	UserInputService.JumpRequest:Connect(function()
		if infJumpEnabled then
			local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
		end
	end)

	task.spawn(function()
		local okVU, vu = pcall(function() return game:GetService("VirtualUser") end)
		player.Idled:Connect(function()
			if antiafkEnabled and okVU and vu then
				pcall(function() vu:CaptureController() vu:ClickButton2(Vector2.new()) end)
			end
		end)
	end)

	local function updateESP()
		for plr, hl in pairs(espHighlights) do
			if not espEnabled or not plr or not plr.Parent or not plr.Character then
				if hl then hl:Destroy() end
				espHighlights[plr] = nil
			end
		end
		if espEnabled then
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= player and plr.Character then
					local hl = espHighlights[plr]
					if not hl or hl.Parent ~= plr.Character then
						if hl then hl:Destroy() end
						local newHl = Instance.new("Highlight")
						newHl.Name = "ZanzerModdedESP"
						newHl.FillColor = Color3.fromRGB(0, 215, 255)
						newHl.OutlineColor = Color3.fromRGB(255, 95, 210)
						newHl.FillTransparency = 0.5
						newHl.Parent = plr.Character
						espHighlights[plr] = newHl
					end
				end
			end
		end
	end

	local hueClock = 0
	local espT = 0
	local orbitAngle = 0
	RunService.Heartbeat:Connect(function(dt)
		local step = dt or 0.016
		hueClock = (hueClock + step * 0.35) % 1
		espT = espT - step
		if espEnabled and espT <= 0 then
			espT = 1.5
			updateESP()
		end

		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if char and hum then
			if noclipEnabled then
				for _, part in ipairs(char:GetDescendants()) do
					if part:IsA("BasePart") then part.CanCollide = false end
				end
			end
			if spinSpeed ~= 0 and root then
				root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(spinSpeed), 0)
			end
			if orbitTargetPlr and orbitTargetPlr.Character and root then
				local tRoot = orbitTargetPlr.Character:FindFirstChild("HumanoidRootPart")
				if tRoot then
					orbitAngle = (orbitAngle + step * 3.2) % (math.pi * 2)
					local offset = Vector3.new(math.cos(orbitAngle) * 5.5, 1.5, math.sin(orbitAngle) * 5.5)
					root.CFrame = CFrame.lookAt(tRoot.Position + offset, tRoot.Position)
				end
			end
			if flyEnabled and root then
				local bv = root:FindFirstChild("ZanzerModdedFlyBV") or Instance.new("BodyVelocity")
				bv.Name = "ZanzerModdedFlyBV"
				bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
				local cam = Workspace.CurrentCamera
				local md = hum.MoveDirection
				if cam and md.Magnitude > 0 then
					local look = cam.CFrame.LookVector
					local right = cam.CFrame.RightVector
					local fl = Vector3.new(look.X, 0, look.Z)
					fl = (fl.Magnitude > 0.01) and fl.Unit or Vector3.new(0, 0, -1)
					local fr = Vector3.new(right.X, 0, right.Z)
					fr = (fr.Magnitude > 0.01) and fr.Unit or Vector3.new(1, 0, 0)
					local v = look * md:Dot(fl) + right * md:Dot(fr)
					if hum.Jump then v = v + Vector3.new(0, 1, 0) end
					bv.Velocity = v * flySpeedVal
				else
					bv.Velocity = hum.Jump and Vector3.new(0, flySpeedVal * 0.6, 0) or Vector3.new(0, 0.5, 0)
				end
				bv.Parent = root
			elseif root then
				local bv = root:FindFirstChild("ZanzerModdedFlyBV")
				if bv then bv:Destroy() end
			end
			if walkSpeedVal and hum.WalkSpeed ~= walkSpeedVal then hum.WalkSpeed = walkSpeedVal end
			if jumpPowerVal then
				hum.UseJumpPower = true
				if hum.JumpPower ~= jumpPowerVal then hum.JumpPower = jumpPowerVal end
			end
			if headlessActive then applyHeadlessNow(char) end
			if korbloxActive then applyKorbloxNow(char) end
			if rainbowAuraEnabled then
				local aura = char:FindFirstChild("ZanzerModdedRainbowAura")
				if not aura then
					aura = Instance.new("Highlight")
					aura.Name = "ZanzerModdedRainbowAura"
					aura.FillTransparency = 0.65
					aura.Parent = char
				end
				aura.FillColor = Color3.fromHSV(hueClock, 0.85, 1)
				aura.OutlineColor = Color3.fromHSV((hueClock + 0.3) % 1, 0.85, 1)
			end
			if rainbowBodyEnabled then
				local col = Color3.fromHSV(hueClock, 0.8, 1)
				for _, p in ipairs(char:GetChildren()) do
					if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then p.Color = col end
				end
			end
			if floatPlatform and root then
				floatPlatform.CFrame = root.CFrame * CFrame.new(0, -3.5, 0)
			end
		end
	end)

	local function stopEmote()
		if activeTrack then
			pcall(function()
				activeTrack:Stop()
				activeTrack:Destroy()
			end)
			activeTrack = nil
		end
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		local animator = hum and hum:FindFirstChildOfClass("Animator")
		if animator then
			pcall(function()
				for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
					if tr.Priority.Value >= Enum.AnimationPriority.Action.Value then tr:Stop(0.1) end
				end
			end)
		end
		activeEmoteId = nil
		notify("Emote stopped")
	end

	local function playEmote(assetId)
		local numId = tonumber(assetId)
		if not numId then
			notify("Enter a valid numeric Emote ID")
			return false
		end
		if activeEmoteId == numId then
			stopEmote()
			return false
		end
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if not hum then return false end
		stopEmote()

		-- 1) plain animation track (does not rebuild your character)
		local okAnim = pcall(function()
			local animator = hum:FindFirstChildOfClass("Animator") or Instance.new("Animator", hum)
			local anim = Instance.new("Animation")
			anim.AnimationId = "rbxassetid://" .. tostring(numId)
			local track = animator:LoadAnimation(anim)
			local waited = 0
			while track.Length == 0 and waited < 1.5 do
				task.wait(0.1)
				waited = waited + 0.1
			end
			if track.Length == 0 then error("not loaded") end
			track.Looped = true
			track.Priority = Enum.AnimationPriority.Action
			track:Play()
			activeTrack = track
		end)
		if okAnim and activeTrack then
			activeEmoteId = numId
			notify("Playing emote " .. tostring(numId))
			return true
		end

		-- 2) emote slot on the humanoid description
		local okDesc = pcall(function()
			local desc = hum:GetAppliedDescription()
			desc:AddEmote("ZanzerModdedEmote", numId)
			safeApplyDescription(hum, desc, false)
			hum:PlayEmote("ZanzerModdedEmote")
		end)
		if okDesc then
			activeEmoteId = numId
			notify("Playing emote " .. tostring(numId))
			return true
		end

		-- 3) load the asset and use its animation
		local okObjs, objects = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(numId)) end)
		if okObjs and objects then
			for _, obj in ipairs(objects) do
				local anim = obj:IsA("Animation") and obj or obj:FindFirstChildWhichIsA("Animation", true)
				if anim then
					local animator = hum:FindFirstChildOfClass("Animator") or Instance.new("Animator", hum)
					local track = animator:LoadAnimation(anim)
					track.Looped = true
					track:Play()
					activeTrack = track
					activeEmoteId = numId
					notify("Playing animation " .. tostring(numId))
					return true
				end
			end
		end
		notify("Could not play emote " .. tostring(numId))
		return false
	end


	local function attachAccessory(acc, char, hum)
		local ok = pcall(function() hum:AddAccessory(acc) end)
		local handle = acc:FindFirstChild("Handle")
		if not handle then return ok end
		local welded = false
		for _, j in ipairs(handle:GetJoints()) do welded = true break end
		if welded then
			handle.CanCollide = false
			return true
		end
		-- manual weld (same as Roblox's AccessoryWeld) so it never falls off
		local hAtt = handle:FindFirstChildWhichIsA("Attachment")
		if not hAtt then return false end
		local cAtt, cPart
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("Attachment") and d.Name == hAtt.Name and d.Parent ~= handle and d.Parent:IsA("BasePart") then
				cAtt, cPart = d, d.Parent
				break
			end
		end
		if not cAtt then
			cPart = char:FindFirstChild("Head")
			if not cPart then return false end
		end
		if acc.Parent ~= char then acc.Parent = char end
		local w = Instance.new("Weld")
		w.Name = "AccessoryWeld"
		w.Part0 = cPart
		w.Part1 = handle
		w.C0 = cAtt and cAtt.CFrame or CFrame.new()
		w.C1 = hAtt.CFrame
		w.Parent = handle
		handle.CanCollide = false
		return true
	end


	E.attach = attachAccessory

	local function appendAssetId(existingStr, newId)
		local idStr = tostring(newId)
		if not existingStr or existingStr == "" then return idStr end
		return existingStr .. "," .. idStr
	end

	local function applySkinFromPlayer(targetPlr)
		if not targetPlr then return end
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum then return end
		if not savedDesc then pcall(function() savedDesc = hum:GetAppliedDescription() end) end

		local desc = nil
		if targetPlr.Character then
			local tHum = targetPlr.Character:FindFirstChildOfClass("Humanoid")
			if tHum then pcall(function() desc = tHum:GetAppliedDescription() end) end
		end
		if not desc then pcall(function() desc = Players:GetHumanoidDescriptionFromUserIdAsync(targetPlr.UserId) end) end

		local applied = false
		if desc then
			applied = safeApplyDescription(hum, desc, true)
			if not applied then pcall(function() AvatarEditorService:PromptSaveAvatar(desc, hum.RigType) end) end
		end
		-- fall back to copying the items one by one (welded so nothing drops)
		if not applied and targetPlr.Character and char then
			pcall(function()
				for _, item in ipairs(char:GetChildren()) do
					if item:IsA("Accoutrement") or item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") or item:IsA("BodyColors") then item:Destroy() end
				end
				for _, item in ipairs(targetPlr.Character:GetChildren()) do
					if item:IsA("Accoutrement") then
						local clone = item:Clone()
						if not attachAccessory(clone, char, hum) then clone:Destroy() end
					elseif item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") or item:IsA("BodyColors") then
						item:Clone().Parent = char
					end
				end
			end)
		end
		notify("Stole skin: " .. tostring(targetPlr.DisplayName or targetPlr.Name))
	end

	local function applyCatalogItem(item, forceMakeup)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum or not char or not item then return false end
		local id = tonumber(item.Id or item.id)
		if not id then return false end
		local aType = item.AssetType or item.assetType
		local applied = false
		local created = {}

		-- 0) bundles (id is a BUNDLE id, not an asset id) and body-part assets (torso/arms/legs/heads)
		local itemKind = tostring(item.ItemType or item.itemType or "")
		if string.find(itemKind, "Bundle", 1, true) or (item.BundleType ~= nil and item.AssetType == nil) then
			return E.UI.chooseBundle(item)
		end
		local tn = E.typeName(aType)
		if E.BODYTYPES[tn] then
			local tag = "part_" .. tn
			E.Body.setWear(tag, { id })
			local n = E.Body.wearAsset(id, tag, false)
			if n > 0 then
				pcall(E.Man.refresh)
				notify("Applied: " .. tostring(item.Name or id))
				return true
			end
			E.Body.wear[tag] = nil
		end

		-- 1) load the real asset and attach it directly (welded, so nothing drops off)
		local skipObjects = (aType == Enum.AvatarAssetType.Head or aType == Enum.AvatarAssetType.RightLeg)
		if not skipObjects then
			local okObjs, objects = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
			if okObjs and objects then
				for _, obj in ipairs(objects) do
					local head = char:FindFirstChild("Head")
					if obj:IsA("Accoutrement") then
						local c = obj:Clone()
						if attachAccessory(c, char, hum) then
							created[#created + 1] = c
							applied = true
						else
							c:Destroy()
						end
					elseif obj:IsA("Decal") and head then
						if aType == Enum.AvatarAssetType.Face then
							local oldFace = head:FindFirstChild("face")
							if oldFace then oldFace:Destroy() end
						end
						local c = obj:Clone()
						if aType == Enum.AvatarAssetType.Face then c.Name = "face" end
						c.Parent = head
						created[#created + 1] = c
						applied = true
					elseif obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") then
						for _, old in ipairs(char:GetChildren()) do
							if old.ClassName == obj.ClassName then old:Destroy() end
						end
						local c = obj:Clone()
						c.Parent = char
						created[#created + 1] = c
						applied = true
					elseif obj:IsA("Tool") then
						local bp = player:FindFirstChildOfClass("Backpack")
						local tClone = obj:Clone()
						tClone.Parent = bp or char
						pcall(function() hum:EquipTool(tClone) end)
						applied = true
					end
				end
			end
		end
		for _, inst in ipairs(created) do table.insert(customAppliedParts, inst) end
		wearPush(created)

		-- 2) body parts (and anything step 1 could not load): HumanoidDescription
		if not applied then
			local okDesc, desc = pcall(function() return hum:GetAppliedDescription() end)
			if okDesc and desc then
				local okMutate = pcall(function()
					if forceMakeup or aType == Enum.AvatarAssetType.FaceAccessory then
						desc.FaceAccessory = appendAssetId(desc.FaceAccessory, id)
					elseif aType == Enum.AvatarAssetType.HairAccessory then
						desc.HairAccessory = appendAssetId(desc.HairAccessory, id)
					elseif aType == Enum.AvatarAssetType.Face then
						desc.Face = id
					elseif aType == Enum.AvatarAssetType.Shirt then
						desc.Shirt = id
					elseif aType == Enum.AvatarAssetType.Pants then
						desc.Pants = id
					elseif aType == Enum.AvatarAssetType.BackAccessory then
						desc.BackAccessory = appendAssetId(desc.BackAccessory, id)
					elseif aType == Enum.AvatarAssetType.Head then
						desc.Head = id
					elseif aType == Enum.AvatarAssetType.RightLeg then
						desc.RightLeg = id
					else
						desc.HatAccessory = appendAssetId(desc.HatAccessory, id)
					end
					if not safeApplyDescription(hum, desc, false) then error("apply failed") end
				end)
				applied = okMutate
			end
		end

		-- 3) makeup last resort: draw it from the item name
		if not applied and forceMakeup then
			applied = Makeup.apply(Makeup.parse(item.Name or ""), item.Name)
		end

		pcall(E.Man.refresh)
		notify((applied and "Applied: " or "Tried: ") .. tostring(item.Name or id))
		return applied
	end


	local function clearGrid()
		for _, child in ipairs(gridScroll:GetChildren()) do
			if child:IsA("GuiObject") then child:Destroy() end
		end
	end

	local function addVibrantCard(title, c1, c2, fn, order)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0, 115, 0, 68)
		b.Text = tostring(title)
		b.TextWrapped = true
		b.LayoutOrder = order or 0
		b.ZIndex = 27
		b.Parent = gridScroll
		styleVibrantBtn(b, c1, c2, 10)
		b.MouseButton1Click:Connect(fn)
		return b
	end

	local function addEmoteControls()
		addVibrantCard("STOP\nEMOTE", Color3.fromRGB(255, 65, 85), Color3.fromRGB(165, 25, 55), stopEmote, -10)
	end

	local function addTakeOffControls(kind)
		local r1, r2 = Color3.fromRGB(255, 65, 95), Color3.fromRGB(175, 25, 70)
		if kind == "makeup" then
			addVibrantCard("Take Off\nMakeup", r1, r2, function() takeOffCategory("makeup") end, -20)
			addVibrantCard("Take Off\nLast Item", Color3.fromRGB(255, 110, 65), Color3.fromRGB(200, 45, 95), function() takeOffCategory("last") end, -19)
		else
			addVibrantCard("Take Off\nALL", r1, r2, function() takeOffCategory("all") end, -20)
			addVibrantCard("Take Off\nHats", Color3.fromRGB(255, 110, 65), Color3.fromRGB(200, 45, 95), function() takeOffCategory("hats") end, -19)
			addVibrantCard("Take Off\nHair", Color3.fromRGB(235, 60, 165), Color3.fromRGB(155, 70, 255), function() takeOffCategory("hair") end, -18)
			addVibrantCard("Take Off\nClothes", Color3.fromRGB(0, 185, 255), Color3.fromRGB(115, 85, 255), function() takeOffCategory("clothes") end, -17)
			addVibrantCard("Take Off\nLast Item", Color3.fromRGB(255, 125, 55), Color3.fromRGB(235, 55, 95), function() takeOffCategory("last") end, -16)
		end
	end

	local function addAssetBatch(items, modeKind)
		for _, item in ipairs(items or {}) do
			local id = item.Id or item.id
			if id then
				local card = Instance.new("TextButton")
				card.Size = UDim2.new(0, 115, 0, 88)
				card.Text = ""
				card.ZIndex = 27
				card.Parent = gridScroll
				styleVibrantBtn(card, Color3.fromRGB(48, 42, 82), Color3.fromRGB(28, 30, 52), 10)

				local thumb = Instance.new("ImageLabel")
				thumb.Size = UDim2.new(1, -10, 0, 48)
				thumb.Position = UDim2.new(0, 5, 0, 4)
				thumb.BackgroundTransparency = 1
				thumb.Image = "rbxthumb://type=" .. ((modeKind == "bundles" or string.find(tostring(item.ItemType or ""), "Bundle", 1, true) or (item.BundleType ~= nil and item.AssetType == nil)) and "BundleThumbnail" or "Asset") .. "&id=" .. tostring(id) .. "&w=150&h=150"
				thumb.ScaleType = Enum.ScaleType.Fit
				thumb.ZIndex = 28
				thumb.Parent = card

				local label = Instance.new("TextLabel")
				label.Size = UDim2.new(1, -8, 0, 28)
				label.Position = UDim2.new(0, 4, 0, 55)
				label.BackgroundTransparency = 1
				label.Text = tostring(item.Name or item.name or "Item")
				label.TextColor3 = Color3.fromRGB(255, 255, 255)
				label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
				label.TextStrokeTransparency = 0.25
				label.Font = Enum.Font.GothamBold
				label.TextSize = 10
				label.TextWrapped = true
				label.TextTruncate = Enum.TextTruncate.AtEnd
				label.ZIndex = 28
				label.Parent = card

				card.MouseButton1Click:Connect(function()
					if modeKind == "emotes" then
						playEmote(id)
					elseif modeKind == "makeup" then
						applyCatalogItem(item, true)
					elseif modeKind == "gear" then
						giveHandTool(item)
					else
						applyCatalogItem(item, false)
					end
				end)
			end
		end
	end

	local function fetchCatalog(keyword, append, modeKind)
		if isFetching then return end
		isFetching = true
		local okF, errF = pcall(function()
			if not append then
				clearGrid()
				currentPages = nil
				if modeKind == "emotes" then
					addEmoteControls()
				elseif modeKind == "catalog" or modeKind == "makeup" then
					addTakeOffControls(modeKind)
				end
				notify("Searching...")

				local params = CatalogSearchParams.new()
				local kw = keyword or ""

				if modeKind == "emotes" then
					params.SearchKeyword = kw
					params.AssetTypes = { Enum.AvatarAssetType.EmoteAnimation }
				elseif modeKind == "makeup" then
					params.SearchKeyword = (kw ~= "" and ("makeup " .. kw) or "makeup")
					params.AssetTypes = { Enum.AvatarAssetType.FaceAccessory, Enum.AvatarAssetType.Face }
				elseif modeKind == "gear" then
					params.SearchKeyword = kw
					params.AssetTypes = { Enum.AvatarAssetType.Gear }
				elseif modeKind == "catalog" then
					local cat = categories[selectedCategoryIndex]
					local prefix = (cat and cat.kw) or ""
					params.SearchKeyword = (prefix ~= "" and not string.find(string.lower(kw), string.lower(prefix), 1, true)) and (prefix .. " " .. kw) or kw
					if cat and cat.assetType then params.AssetTypes = { cat.assetType } end
				end

				params.SortType = Enum.CatalogSortType.Relevance
				params.IncludeOffSale = true

				local ok, pages = pcall(function() return AvatarEditorService:SearchCatalog(params) end)
				local list = (ok and pages) and (pages:GetCurrentPage() or {}) or {}
				if #list > 0 then
					currentPages = pages
					addAssetBatch(list, modeKind)
					notify("Loaded " .. tostring(#list) .. " items")
				else
					local fallback = (modeKind == "makeup" and fallbackMakeup) or (modeKind == "catalog" and fallbackCatalog) or nil
					if fallback then
						addAssetBatch(fallback, modeKind)
						notify("Loaded " .. tostring(#fallback) .. " preset items")
					else
						notify("Nothing found - try another word")
					end
				end
			elseif currentPages and not currentPages.IsFinished then
				local okNext = pcall(function() currentPages:AdvanceToNextPageAsync() end)
				if okNext then
					local list = currentPages:GetCurrentPage() or {}
					addAssetBatch(list, modeKind)
					notify("Loaded more (" .. tostring(#list) .. ")")
				end
			end
		end)
		isFetching = false
		if not okF then notify("Catalog error: " .. tostring(errF)) end
	end

	local function renderGearTab(filterText)
		clearGrid()
		local q = string.lower(filterText or "")
		addVibrantCard("Take Off\nAll Worn", Color3.fromRGB(255, 65, 95), Color3.fromRGB(175, 25, 70), function()
			takeOffCategory("all")
		end)
		addVibrantCard("Take Off\nHats", Color3.fromRGB(255, 110, 65), Color3.fromRGB(200, 45, 95), function()
			takeOffCategory("hats")
		end)
		addVibrantCard("Take Off\nHair", Color3.fromRGB(235, 60, 165), Color3.fromRGB(155, 70, 255), function()
			takeOffCategory("hair")
		end)
		addVibrantCard("Take Off\nClothes", Color3.fromRGB(0, 185, 255), Color3.fromRGB(115, 85, 255), function()
			takeOffCategory("clothes")
		end)
		addVibrantCard("Clear Hand\nTools", Color3.fromRGB(120, 80, 255), Color3.fromRGB(255, 80, 180), function()
			takeOffCategory("tools")
		end)

		for _, tItem in ipairs(presetHandTools) do
			if q == "" or string.find(string.lower(tItem.Name), q, 1, true) then
				addVibrantCard("Equip:\n" .. tItem.Name, Color3.fromRGB(45, 215, 155), Color3.fromRGB(0, 155, 235), function()
					giveHandTool(tItem)
				end)
			end
		end

		if q ~= "" then
			fetchCatalog(filterText, false, "gear")
		else
			notify("Tap any tool to equip in hand, or enter a Tool ID + Enter")
		end
	end

	for idx, cat in ipairs(categories) do
		local b = Instance.new("TextButton")
		b.Text = cat.label
		b.Size = UDim2.new(0, 42, 1, 0)
		b.Position = UDim2.new(0, (idx - 1) * 44, 0, 0)
		b.ZIndex = 26
		b.Parent = catBar
		styleVibrantBtn(b, Color3.fromRGB(0, 200, 255), Color3.fromRGB(130, 85, 255), 8)
		catButtons[idx] = b
		b.MouseButton1Click:Connect(function()
			selectedCategoryIndex = idx
			if activeTab == "catalog" then fetchCatalog(searchBox.Text, false, "catalog") end
		end)
	end

	-- 500+ Mods list
	local allMods = {}
	local function regMod(cat, title, c1, c2, fn)
		table.insert(allMods, { cat = cat, title = title, c1 = c1, c2 = c2, fn = fn })
	end

	local function regInput(cat, title, placeholder, apply)
		table.insert(allMods, { cat = cat, title = title, input = true, placeholder = placeholder, apply = apply })
	end
	local function myHum()
		return player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	end

	regInput("Physics", "Walk Speed", "e.g. 80", function(v)
		walkSpeedVal = math.clamp(v, 0, 2000)
		local h = myHum()
		if h then h.WalkSpeed = walkSpeedVal end
		return "Walk speed = " .. tostring(walkSpeedVal)
	end)
	regInput("Physics", "Jump Power", "e.g. 120", function(v)
		jumpPowerVal = math.clamp(v, 0, 2000)
		local h = myHum()
		if h then
			h.UseJumpPower = true
			h.JumpPower = jumpPowerVal
		end
		return "Jump power = " .. tostring(jumpPowerVal)
	end)
	regInput("Physics", "Fly Speed", "e.g. 90", function(v)
		flySpeedVal = math.clamp(v, 1, 2000)
		return "Fly speed = " .. tostring(flySpeedVal)
	end)
	regInput("Physics", "Gravity", "196 = normal", function(v)
		Workspace.Gravity = math.clamp(v, 0, 2000)
		return "Gravity = " .. tostring(Workspace.Gravity)
	end)
	regInput("Physics", "Spin Speed", "0 = off", function(v)
		spinSpeed = math.clamp(v, -90, 90)
		return "Spin speed = " .. tostring(spinSpeed)
	end)
	regInput("Physics", "Hip Height", "e.g. 4", function(v)
		local h = myHum()
		if h then h.HipHeight = math.clamp(v, 0, 100) end
		return "Hip height = " .. tostring(v)
	end)
	regInput("Camera", "Field of View", "1 - 120", function(v)
		if Workspace.CurrentCamera then Workspace.CurrentCamera.FieldOfView = math.clamp(v, 1, 120) end
		return "FOV = " .. tostring(math.clamp(v, 1, 120))
	end)
	regInput("World", "Time of Day", "0 - 24", function(v)
		Lighting.ClockTime = v % 24
		return "Time = " .. tostring(v % 24)
	end)
	regInput("Avatar", "Body Scale", "e.g. 1.5", function(v)
		local f = math.clamp(v, 0.2, 10)
		local keepHead = (customScale and customScale.headExplicit) and customScale.head or nil
		customScale = { h = f, w = f, d = f, head = keepHead or math.max(0.5, f * 0.9), headExplicit = keepHead ~= nil }
		task.spawn(applyScalesNow, myHum())
		return "Body scale = " .. tostring(f)
	end)
	regInput("Avatar", "Head Scale", "e.g. 2", function(v)
		local f = math.clamp(v, 0.2, 10)
		customScale = customScale or E.newScale()
		customScale.head = f
		customScale.headExplicit = true
		task.spawn(applyScalesNow, myHum())
		return "Head scale = " .. tostring(f)
	end)
	regMod("Physics", "Reset Speed\n& Jump", Color3.fromRGB(255, 125, 55), Color3.fromRGB(235, 55, 95), function()
		walkSpeedVal = nil
		jumpPowerVal = nil
		flySpeedVal = 60
		local h = myHum()
		if h then
			h.WalkSpeed = 16
			h.JumpPower = 50
		end
		notify("Speed, jump & fly speed back to normal")
	end)


	regMod("TakeOff", "Take Off ALL\nWorn Items", Color3.fromRGB(255, 65, 95), Color3.fromRGB(175, 25, 70), function() takeOffCategory("all") end)
	regMod("TakeOff", "Take Off Hats", Color3.fromRGB(255, 110, 65), Color3.fromRGB(200, 45, 95), function() takeOffCategory("hats") end)
	regMod("TakeOff", "Take Off Hair", Color3.fromRGB(235, 60, 165), Color3.fromRGB(155, 70, 255), function() takeOffCategory("hair") end)
	regMod("TakeOff", "Take Off\nShirt & Pants", Color3.fromRGB(0, 185, 255), Color3.fromRGB(115, 85, 255), function() takeOffCategory("clothes") end)
	regMod("TakeOff", "Clear Hand\nTools", Color3.fromRGB(120, 80, 255), Color3.fromRGB(255, 80, 180), function() takeOffCategory("tools") end)

	regMod("Avatar", "Reset ALL\nMods & Skin", Color3.fromRGB(255, 65, 95), Color3.fromRGB(175, 25, 70), function()
		resetEverythingToNormal()
		notify("All mods & skin reset")
	end)
	regMod("Avatar", "Get Off\n(seat/orbit)", Color3.fromRGB(255, 65, 85), Color3.fromRGB(165, 25, 55), getOff)
	regMod("Avatar", "Unstick\nCharacter", Color3.fromRGB(55, 220, 155), Color3.fromRGB(0, 165, 215), unstickCharacter)
	regMod("Avatar", "Headless\nToggle", Color3.fromRGB(140, 65, 255), Color3.fromRGB(235, 65, 175), function()
		headlessActive = not headlessActive
		if headlessActive then applyHeadlessNow(player.Character) else restoreHeadless(player.Character) end
		notify("Headless " .. (headlessActive and "ON" or "OFF"))
	end)
	regMod("Avatar", "Korblox\nToggle", Color3.fromRGB(0, 185, 255), Color3.fromRGB(95, 85, 255), function()
		korbloxActive = not korbloxActive
		E.Body.korbloxState = nil
		E.Body.korbloxBusy = false
		if korbloxActive then applyKorbloxNow(player.Character) else restoreKorblox(player.Character) end
		notify("Korblox " .. (korbloxActive and "ON" or "OFF"))
	end)
	regMod("Avatar", "Rainbow Aura", Color3.fromRGB(255, 90, 130), Color3.fromRGB(70, 220, 255), function()
		rainbowAuraEnabled = not rainbowAuraEnabled
		if not rainbowAuraEnabled and player.Character and player.Character:FindFirstChild("ZanzerModdedRainbowAura") then
			player.Character.ZanzerModdedRainbowAura:Destroy()
		end
		notify("Rainbow Aura " .. (rainbowAuraEnabled and "ON" or "OFF"))
	end)
	regMod("Avatar", "Rainbow Body", Color3.fromRGB(255, 145, 55), Color3.fromRGB(155, 75, 255), function()
		rainbowBodyEnabled = not rainbowBodyEnabled
		notify("Rainbow Body " .. (rainbowBodyEnabled and "ON" or "OFF"))
	end)

	for i = 1, 90 do
		local factor = math.floor((0.25 + (i * 0.03)) * 100 + 0.5) / 100
		regMod("Avatar", "Scale " .. tostring(factor) .. "x", Color3.fromRGB(125, 70, 255), Color3.fromRGB(235, 65, 175), function()
			local keepHead = (customScale and customScale.headExplicit) and customScale.head or nil
			customScale = { h = factor, w = factor, d = factor, head = keepHead or math.max(0.5, factor * 0.9), headExplicit = keepHead ~= nil }
			task.spawn(applyScalesNow, myHum())
			notify("Scale set to " .. tostring(factor) .. "x")
		end)
	end
	for i = 1, 15 do
		local headS = math.floor((0.5 + i * 0.25) * 100 + 0.5) / 100
		regMod("Avatar", "Head " .. tostring(headS) .. "x", Color3.fromRGB(255, 110, 65), Color3.fromRGB(255, 55, 155), function()
			customScale = customScale or E.newScale()
			customScale.head = headS
			customScale.headExplicit = true
			task.spawn(applyScalesNow, myHum())
			notify("Head scale " .. tostring(headS) .. "x")
		end)
	end

	for i = 1, 120 do
		local hue = (i - 1) / 120
		local deg = math.floor(hue * 360)
		local col = Color3.fromHSV(hue, 0.78, 1)
		local col2 = Color3.fromHSV((hue + 0.08) % 1, 0.85, 0.9)
		regMod("BodyCol", "Tone " .. deg .. "°", col, col2, function()
			local char = player.Character
			if char then
				for _, p in ipairs(char:GetChildren()) do
					if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then p.Color = col end
				end
				notify("Body color " .. deg .. "°")
			end
		end)
	end

	regMod("Physics", "Fly Mode", Color3.fromRGB(0, 210, 255), Color3.fromRGB(150, 75, 255), function()
		flyEnabled = not flyEnabled notify("Fly " .. (flyEnabled and "ON" or "OFF"))
	end)
	regMod("Physics", "Noclip", Color3.fromRGB(0, 195, 255), Color3.fromRGB(85, 235, 185), function()
		noclipEnabled = not noclipEnabled notify("Noclip " .. (noclipEnabled and "ON" or "OFF"))
	end)
	regMod("Physics", "Inf Jump", Color3.fromRGB(70, 225, 145), Color3.fromRGB(45, 130, 255), function()
		infJumpEnabled = not infJumpEnabled notify("Inf Jump " .. (infJumpEnabled and "ON" or "OFF"))
	end)
	regMod("Physics", "Freeze", Color3.fromRGB(255, 125, 55), Color3.fromRGB(235, 55, 95), function()
		frozenEnabled = not frozenEnabled
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if root then root.Anchored = frozenEnabled end
		notify("Freeze " .. (frozenEnabled and "ON" or "OFF"))
	end)

	for gr = 0, 300, 15 do
		regMod("Physics", "Gravity " .. gr, Color3.fromRGB(80, 165, 255), Color3.fromRGB(175, 95, 255), function()
			Workspace.Gravity = gr notify("Gravity " .. gr)
		end)
	end
	for sn = 0, 45, 3 do
		regMod("Physics", sn == 0 and "Spin OFF" or ("Spin " .. sn .. "x"), Color3.fromRGB(255, 105, 65), Color3.fromRGB(235, 55, 165), function()
			spinSpeed = sn notify("Spin " .. sn)
		end)
	end

	for fov = 30, 120, 2 do
		regMod("Camera", "FOV " .. fov, Color3.fromRGB(95, 120, 255), Color3.fromRGB(0, 205, 255), function()
			if Workspace.CurrentCamera then Workspace.CurrentCamera.FieldOfView = fov notify("FOV " .. fov) end
		end)
	end

	for hr = 0, 23 do
		regMod("World", "Time " .. hr .. ":00", Color3.fromRGB(255, 165, 55), Color3.fromRGB(155, 75, 255), function()
			Lighting.ClockTime = hr notify("Time " .. hr .. ":00")
		end)
	end
	for _, shName in ipairs({ "Cyberpunk Neon", "Golden Sunset", "Frost Ocean", "Disco Pulse", "Reset Shader" }) do
		regMod("World", shName, Color3.fromRGB(255, 115, 45), Color3.fromRGB(255, 45, 145), function()
			notify(generateAIShader(shName))
		end)
	end

	regMod("Server", "ESP Toggle", Color3.fromRGB(0, 210, 255), Color3.fromRGB(255, 80, 200), function()
		espEnabled = not espEnabled updateESP() notify("ESP " .. (espEnabled and "ON" or "OFF"))
	end)
	regMod("Server", "Stop Orbit", Color3.fromRGB(255, 110, 65), Color3.fromRGB(200, 45, 95), function()
		orbitTargetPlr = nil notify("Stopped orbiting")
	end)
	regMod("Server", "Anti-AFK", Color3.fromRGB(55, 220, 155), Color3.fromRGB(0, 160, 220), function()
		antiafkEnabled = not antiafkEnabled notify("Anti-AFK " .. (antiafkEnabled and "ON" or "OFF"))
	end)
	regMod("Server", "Rejoin", Color3.fromRGB(70, 145, 255), Color3.fromRGB(145, 80, 255), function()
		pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player) end)
	end)
	regMod("Server", "Server Hop", Color3.fromRGB(55, 220, 155), Color3.fromRGB(0, 175, 210), function()
		pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
	end)
	regMod("Server", "Respawn", Color3.fromRGB(255, 65, 95), Color3.fromRGB(175, 25, 70), function()
		pcall(function() player:LoadCharacter() end)
	end)

	renderSkinsFn = function(filterText)
		clearGrid()
		local query = string.lower(filterText or "")

		local resetCard = Instance.new("TextButton")
		resetCard.Size = UDim2.new(0, 115, 0, 88)
		resetCard.Text = "RESET\nSKIN & SIZE"
		resetCard.LayoutOrder = 0
		resetCard.ZIndex = 27
		resetCard.Parent = gridScroll
		styleVibrantBtn(resetCard, Color3.fromRGB(255, 65, 95), Color3.fromRGB(175, 30, 75), 10)
		resetCard.MouseButton1Click:Connect(function()
			resetEverythingToNormal()
			notify("Reset skin, size & mods")
		end)

		local stopOrbitCard = Instance.new("TextButton")
		stopOrbitCard.Size = UDim2.new(0, 115, 0, 88)
		stopOrbitCard.Text = orbitTargetPlr and ("STOP ORBIT\n" .. (orbitTargetPlr.DisplayName or orbitTargetPlr.Name)) or "TAKE OFF\nALL WORN"
		stopOrbitCard.LayoutOrder = 1
		stopOrbitCard.ZIndex = 27
		stopOrbitCard.Parent = gridScroll
		styleVibrantBtn(stopOrbitCard, Color3.fromRGB(255, 115, 45), Color3.fromRGB(235, 45, 145), 10)
		stopOrbitCard.MouseButton1Click:Connect(function()
			if orbitTargetPlr then
				orbitTargetPlr = nil
				notify("Stopped orbit")
				renderSkinsFn(searchBox.Text)
			else
				takeOffCategory("all")
			end
		end)

		local order = 2
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player then
				local dName = plr.DisplayName or plr.Name
				local uName = plr.Name or ""
				if query == "" or string.find(string.lower(dName), query, 1, true) or string.find(string.lower(uName), query, 1, true) then
					order += 1
					local card = Instance.new("TextButton")
					card.Size = UDim2.new(0, 115, 0, 88)
					card.Text = ""
					card.LayoutOrder = order
					card.ZIndex = 27
					card.Parent = gridScroll
					styleVibrantBtn(card, Color3.fromRGB(52, 46, 86), Color3.fromRGB(34, 36, 62), 10)

					local thumb = Instance.new("ImageLabel")
					thumb.Size = UDim2.new(1, -10, 0, 48)
					thumb.Position = UDim2.new(0, 5, 0, 4)
					thumb.BackgroundTransparency = 1
					thumb.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(plr.UserId) .. "&w=150&h=150"
					thumb.ScaleType = Enum.ScaleType.Fit
					thumb.ZIndex = 28
					thumb.Parent = card

					local label = Instance.new("TextLabel")
					label.Size = UDim2.new(1, -8, 0, 28)
					label.Position = UDim2.new(0, 4, 0, 55)
					label.BackgroundTransparency = 1
					label.Text = tostring(dName)
					label.TextColor3 = Color3.fromRGB(255, 255, 255)
					label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
					label.TextStrokeTransparency = 0.25
					label.Font = Enum.Font.GothamBold
					label.TextSize = 10
					label.TextWrapped = true
					label.TextTruncate = Enum.TextTruncate.AtEnd
					label.ZIndex = 28
					label.Parent = card

					card.MouseButton1Click:Connect(function()
						applySkinFromPlayer(plr)
						orbitTargetPlr = plr
						notify("Stole skin & orbiting " .. tostring(dName))
						renderSkinsFn(searchBox.Text)
					end)
				end
			end
		end
		notify("Tap a player to steal skin & orbit")
	end

	local function hueCols(h)
		return Color3.fromHSV(h % 1, 0.75, 1), Color3.fromHSV((h + 0.1) % 1, 0.8, 0.8)
	end
	local function hcard(label, h, fn)
		local a, b = hueCols(h)
		addVibrantCard(label, a, b, fn)
	end

	local function renderShadersTab()
		clearGrid()
		hcard("<< Back to\nAI Chat", 0.05, function()
			Sh.presetMode = false
			Chat.refresh()
		end)
		for name, tbl in pairs(Sh.saved) do
			hcard("Saved:\n" .. name, 0.3, function()
				notify(Sh.loadSaved(name))
			end)
		end
		hcard("Quick Build\nfrom search box", 0.04, function()
			notify(generateAIShader(searchBox.Text))
		end)
		hcard("Surprise Me\n(random mix)", 0.85, function()
			local pr = Sh.randomPrompt()
			searchBox.Text = pr
			notify(generateAIShader(pr))
		end)
		hcard("Stronger", 0.0, function()
			if Sh.lastPrompt then notify(generateAIShader("very " .. Sh.lastPrompt)) else notify("Make a shader first") end
		end)
		hcard("Softer", 0.55, function()
			if Sh.lastPrompt then notify(generateAIShader("subtle " .. Sh.lastPrompt)) else notify("Make a shader first") end
		end)
		hcard("Show Recipe", 0.15, function()
			notify(Sh.lastText or "No shader yet - type a description and press Enter")
		end)
		addVibrantCard("Reset Shader", Color3.fromRGB(110, 115, 145), Color3.fromRGB(65, 70, 95), function()
			notify(generateAIShader("reset"))
		end)
		for i, h in ipairs(Sh.history) do
			if i <= 4 then
				local short = (#h > 18) and (string.sub(h, 1, 17) .. "..") or h
				hcard("Again:\n" .. short, 0.3 + i * 0.07, function()
					searchBox.Text = h
					notify(generateAIShader(h))
				end)
			end
		end
		for _, pr in ipairs(Sh.presets) do
			hcard(pr[1], pr[3], function()
				searchBox.Text = pr[2]
				notify(generateAIShader(pr[2]))
			end)
		end
	end

	local renderMakeupTab
	renderMakeupTab = function()
		clearGrid()
		addTakeOffControls("makeup")
		hcard("CUSTOM LOOK\nfrom search box", 0.9, function()
			local txt = searchBox.Text
			Makeup.apply(Makeup.parse(txt), (txt ~= "") and txt or "random look")
		end)
		hcard("Catalog Makeup\n(real items)", 0.5, function()
			fetchCatalog(searchBox.Text, false, "makeup")
		end)
		hcard("Random Look", 0.1, function()
			local look = Makeup.looks[math.random(#Makeup.looks)]
			Makeup.apply(look[2], look[1])
		end)
		hcard("Stack looks:\n" .. (Makeup.stack and "ON" or "OFF"), 0.7, function()
			Makeup.stack = not Makeup.stack
			notify(Makeup.stack and "New looks add on top of the current one" or "New looks replace the current one")
			renderMakeupTab()
		end)
		local function fitCard(label, h, fn)
			hcard(label, h, function()
				fn(Makeup.cfg)
				if not Makeup.fit() then notify("Apply a look first") else notify("Makeup adjusted") end
			end)
		end
		fitCard("Move OUT\n(if inside head)", 0.55, function(c) c.off = c.off + 0.02 end)
		fitCard("Move IN", 0.35, function(c) c.off = math.max(-0.3, c.off - 0.02) end)
		fitCard("Bigger", 0.15, function(c) c.scale = math.min(2, c.scale * 1.08) end)
		fitCard("Smaller", 0.0, function(c) c.scale = math.max(0.4, c.scale / 1.08) end)
		fitCard("Move Up", 0.45, function(c) c.dy = c.dy + 0.03 end)
		fitCard("Move Down", 0.8, function(c) c.dy = c.dy - 0.03 end)
		for _, look in ipairs(Makeup.looks) do
			local layers = look[2]
			local a = layers[1][2]
			local b = layers[2] and layers[2][2] or a
			if a == Makeup.BLACK then a = rgb(70, 60, 90) end
			if b == Makeup.BLACK then b = rgb(110, 60, 130) end
			addVibrantCard(look[1], a, b, function()
				Makeup.apply(layers, look[1])
			end)
		end
	end

	function E.render(refresh)
		local myParts = E.parts
		local function again()
			local pos = gridScroll.CanvasPosition
			refresh()
			task.defer(function() gridScroll.CanvasPosition = pos end)
		end
		local function tog(label, key, h, setter)
			hcard(label .. ":\n" .. (E.on[key] and "ON" or "OFF"), h, function()
				local v = not E.on[key]
				E.on[key] = v
				setter(v)
				notify(label .. (v and " ON" or " OFF"))
				again()
			end)
		end
		local function act(label, h, fn)
			hcard(label, h, function()
				local ok, res = pcall(fn)
				if not ok then
					notify("Error: " .. tostring(res))
				elseif type(res) == "string" then
					notify(res)
				end
			end)
		end

		-- flying & movement
		tog("Bunny Hop", "bhop", 0.3, function() end)
		tog("Tap TP", "taptp", 0.12, function() end)
		act("Dash Forward", 0.7, function()
			local _, _, root = myParts()
			if root then root.CFrame = root.CFrame + root.CFrame.LookVector * 30 end
		end)
		act("Sky Launch", 0.6, function()
			local _, _, root = myParts()
			if root then root.AssemblyLinearVelocity = Vector3.new(0, 160, 0) end
		end)
		act("Gravity: Moon", 0.62, function() Workspace.Gravity = 40 return "Moon gravity" end)
		act("Gravity: Zero", 0.75, function() Workspace.Gravity = 0 return "Zero gravity" end)
		act("Gravity: Heavy", 0.0, function() Workspace.Gravity = 350 return "Heavy gravity" end)
		act("Gravity: Normal", 0.4, function() Workspace.Gravity = origGravity return "Normal gravity" end)
		tog("No Fall Damage", "nofall", 0.2, function(v)
			local _, hum = myParts()
			if hum then
				hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, not v)
				hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, not v)
			end
		end)
		for i = 1, 3 do
			act("Set Waypoint " .. i, 0.5 + i * 0.05, function()
				local _, _, root = myParts()
				if root then
					E.wp[i] = root.CFrame
					return "Saved waypoint " .. i
				end
			end)
			act("Go Waypoint " .. i, 0.1 + i * 0.05, function()
				local _, _, root = myParts()
				if root and E.wp[i] then
					root.CFrame = E.wp[i]
					return "Teleported to waypoint " .. i
				end
				return "Waypoint " .. i .. " is empty"
			end)
		end
		act("TP Next Player", 0.78, function()
			local list = {}
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then list[#list + 1] = p end
			end
			if #list == 0 then return "No other players" end
			E.tpIdx = ((E.tpIdx or 0) % #list) + 1
			local _, _, root = myParts()
			if root then root.CFrame = list[E.tpIdx].Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4) end
			return "TP to " .. list[E.tpIdx].Name
		end)
		act("Spectate Next", 0.45, function()
			local list = {}
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= player and p.Character and p.Character:FindFirstChildOfClass("Humanoid") then list[#list + 1] = p end
			end
			if #list == 0 then return "No other players" end
			E.spIdx = ((E.spIdx or 0) % #list) + 1
			Workspace.CurrentCamera.CameraSubject = list[E.spIdx].Character:FindFirstChildOfClass("Humanoid")
			return "Watching " .. list[E.spIdx].Name
		end)
		act("Stop Spectate", 0.9, function()
			local _, hum = myParts()
			if hum then Workspace.CurrentCamera.CameraSubject = hum end
			return "Camera back on you"
		end)

		-- auras & effects
		act("Fire Aura", 0.05, function() E.setAura("fire") end)
		act("Smoke Aura", 0.65, function() E.setAura("smoke") end)
		act("Sparkle Aura", 0.13, function() E.setAura("sparkles") end)
		act("Galaxy Aura", 0.75, function() E.setAura("galaxy") end)
		act("Ice Aura", 0.55, function() E.setAura("ice") end)
		act("Electric Aura", 0.5, function() E.setAura("electric") end)
		act("Gold Aura", 0.11, function() E.setAura("gold") end)
		act("Toxic Aura", 0.3, function() E.setAura("toxic") end)
		act("Love Aura", 0.93, function() E.setAura("love") end)
		act("Remove Aura", 0.62, function() E.clearAura() return "Aura removed" end)
		tog("Rainbow Trail", "trail", 0.85, function(v) E.setTrail(v) end)
		tog("Orbiting Orbs", "orbs", 0.5, function(v) E.setOrbs(v) end)
		tog("Neon Halo", "halo", 0.14, function(v) E.setHalo(v) end)

		-- body styles
		act("Ghost Body", 0.6, function() E.paint(Enum.Material.SmoothPlastic, Color3.fromRGB(230, 240, 255), 0.65, 0) end)
		act("Invisible (you)", 0.7, function() E.paint(nil, nil, 1, 0) end)
		act("Hologram", 0.5, function() E.paint(Enum.Material.ForceField, Color3.fromRGB(0, 225, 255), 0.2, 0) end)
		act("Chrome", 0.58, function() E.paint(Enum.Material.Metal, Color3.fromRGB(205, 210, 225), 0, 0.6) end)
		act("Lava Body", 0.04, function() E.paint(Enum.Material.Neon, Color3.fromRGB(255, 90, 20), 0, 0) end)
		act("Ice Body", 0.55, function() E.paint(Enum.Material.Ice, Color3.fromRGB(160, 220, 255), 0.15, 0.1) end)
		act("Shadow Body", 0.75, function() E.paint(Enum.Material.SmoothPlastic, Color3.fromRGB(15, 12, 22), 0, 0) end)
		act("Slime Body", 0.28, function() E.paint(Enum.Material.Neon, Color3.fromRGB(120, 255, 60), 0.1, 0) end)
		act("Candy Pink", 0.92, function() E.paint(Enum.Material.SmoothPlastic, Color3.fromRGB(255, 150, 205), 0, 0) end)
		tog("Rainbow Body", "rainbowbody", 0.2, function(v)
			if v then E.saveBody() else E.restoreBody() end
		end)
		act("Restore Body", 0.4, function() E.restoreBody() return "Body restored" end)
		act("Big Head", 0.1, function() return E.headScale(2.5) and "Big head" or "Needs an R15 avatar" end)
		act("Tiny Head", 0.65, function() return E.headScale(0.5) and "Tiny head" or "Needs an R15 avatar" end)
		act("Normal Head", 0.4, function() return E.headScale(1) and "Normal head" or "Needs an R15 avatar" end)

		-- emotes
		for i, nm in ipairs({ "wave", "cheer", "dance", "dance2", "dance3", "laugh", "point" }) do
			act("Emote:\n" .. nm, 0.05 + i * 0.12, function()
				local _, hum = myParts()
				if hum then hum:PlayEmote(nm) end
			end)
		end
		tog("Dance Party", "party", 0.88, function() E.partyT = 0 end)

		-- world, camera & info
		act("Make it Day", 0.13, function() Lighting.ClockTime = 14 return "Daytime" end)
		act("Make it Night", 0.65, function() Lighting.ClockTime = 0 return "Nighttime" end)
		tog("Timelapse", "timelapse", 0.45, function() end)
		tog("Fullbright", "fullbright", 0.15, function(v)
			if v then
				E.fbOrig = snap(Lighting, { "Brightness", "ClockTime", "Ambient", "OutdoorAmbient", "GlobalShadows" })
			elseif E.fbOrig then
				restore(Lighting, E.fbOrig)
				E.fbOrig = nil
			end
		end)
		tog("No Shadows", "noshadow", 0.7, function(v) Lighting.GlobalShadows = not v end)
		act("Zoom Unlock", 0.5, function()
			player.CameraMaxZoomDistance = 2000
			player.CameraMinZoomDistance = 0.5
			return "Camera zoom unlocked"
		end)
		act("First Person", 0.3, function() player.CameraMode = Enum.CameraMode.LockFirstPerson return "First person" end)
		act("Third Person", 0.58, function() player.CameraMode = Enum.CameraMode.Classic return "Third person" end)
		act("FOV 30", 0.7, function() Workspace.CurrentCamera.FieldOfView = 30 end)
		act("FOV 140", 0.2, function() Workspace.CurrentCamera.FieldOfView = 140 end)
		tog("FPS/Ping HUD", "hud", 0.4, function(v) E.setHud(v) end)
	tog("Orbit Cam", "orbit", 0.62, function(v)
		E.on.selfie = false
		E.camMode(v and "orbit" or nil)
	end)
	tog("Selfie Cam", "selfie", 0.92, function(v)
		E.on.orbit = false
		E.camMode(v and "selfie" or nil)
	end)
	act("Photo Mode\n(hide UI 6s)", 0.5, function()
		overlayGui.Enabled = false
		task.delay(6, function() overlayGui.Enabled = true end)
	end)
	tog("Hide Name Tag", "nametag", 0.7, function(v)
		local _, hum = myParts()
		if hum then
			hum.DisplayDistanceType = v and Enum.HumanoidDisplayDistanceType.None or Enum.HumanoidDisplayDistanceType.Viewer
		end
	end)
	act("Copy Position", 0.3, function()
		local _, _, root = myParts()
		if not root then return "No character" end
		local p = root.Position
		local txt = string.format("%.1f, %.1f, %.1f", p.X, p.Y, p.Z)
		if setclipboard then pcall(setclipboard, txt) end
		return "Position: " .. txt
	end)
	tog("FPS Boost", "boost", 0.25, function(v) E.setBoost(v) end)
	tog("Hide Others", "hideothers", 0.85, function(v) E.hideOthers(v) end)
	end



	local modLimit = 80
	local renderTools

	local function addInputCard(m)
		local f = Instance.new("Frame")
		f.Size = UDim2.new(0, 115, 0, 68)
		f.BackgroundColor3 = Color3.fromRGB(38, 34, 70)
		f.BorderSizePixel = 0
		f.ZIndex = 27
		f.Parent = gridScroll
		Instance.new("UICorner", f).CornerRadius = UDim.new(0, 7)
		local st = Instance.new("UIStroke", f)
		st.Color = Color3.fromRGB(0, 215, 255)
		st.Transparency = 0.45
		st.Thickness = 1.1

		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -8, 0, 14)
		title.Position = UDim2.new(0, 4, 0, 3)
		title.BackgroundTransparency = 1
		title.Text = m.title
		title.TextColor3 = Color3.fromRGB(255, 255, 255)
		title.Font = Enum.Font.GothamBold
		title.TextSize = 10
		title.ZIndex = 28
		title.Parent = f

		local box = Instance.new("TextBox")
		box.Size = UDim2.new(1, -12, 0, 20)
		box.Position = UDim2.new(0, 6, 0, 20)
		box.BackgroundColor3 = Color3.fromRGB(22, 20, 38)
		box.TextColor3 = Color3.fromRGB(255, 255, 255)
		box.PlaceholderText = m.placeholder or "number"
		box.PlaceholderColor3 = Color3.fromRGB(150, 150, 185)
		box.Text = ""
		box.Font = Enum.Font.Gotham
		box.TextSize = 11
		box.ClearTextOnFocus = false
		box.BorderSizePixel = 0
		box.ZIndex = 28
		box.Parent = f
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 5)

		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, -12, 0, 20)
		btn.Position = UDim2.new(0, 6, 0, 44)
		btn.Text = "Set"
		btn.ZIndex = 28
		btn.Parent = f
		styleVibrantBtn(btn, Color3.fromRGB(45, 215, 155), Color3.fromRGB(0, 155, 235), 10)

		local function submit()
			local v = tonumber(box.Text)
			if not v then
				notify("Type a number in the box first")
				return
			end
			local ok, msg = pcall(m.apply, v)
			if ok then
				notify(msg or (m.title .. " = " .. tostring(v)))
			else
				notify("Error: " .. tostring(msg))
			end
		end
		btn.MouseButton1Click:Connect(submit)
		box.FocusLost:Connect(function(enter)
			if enter then submit() end
		end)
	end

	renderTools = function(filterText)
		clearGrid()
		local q = string.lower(filterText or "")
		if selectedModCat == "Extras" then
			if q == "" then
				E.render(function() renderTools(searchBox.Text) end)
				notify("Extra mods - tap to turn on/off")
			else
				notify("Clear the search box to see the Extras")
			end
			return
		end
		local list = {}
		for _, m in ipairs(allMods) do
			if (selectedModCat == "All" or m.cat == selectedModCat) and (q == "" or string.find(string.lower(m.title), q, 1, true) or string.find(string.lower(m.cat), q, 1, true)) then
				list[#list + 1] = m
			end
		end
		local shown = math.min(#list, modLimit)
		for i = 1, shown do
			local m = list[i]
			if m.input then
				addInputCard(m)
			else
				addVibrantCard(m.title, m.c1, m.c2, m.fn)
			end
		end
		if #list > shown then
			addVibrantCard("Show more\n(" .. tostring(#list - shown) .. " left)", Color3.fromRGB(110, 115, 145), Color3.fromRGB(65, 70, 95), function()
				modLimit = modLimit + 80
				renderTools(searchBox.Text)
			end, 100000)
		end
		notify("Showing " .. tostring(shown) .. " of " .. tostring(#list) .. " mods")
	end


	for idx, mCat in ipairs(modCategories) do
		local b = Instance.new("TextButton")
		b.Text = mCat
		b.Size = UDim2.new(0, 43, 1, 0)
		b.Position = UDim2.new(0, (idx - 1) * 45, 0, 0)
		b.ZIndex = 26
		b.Parent = modCatBar
		styleVibrantBtn(b, Color3.fromRGB(150, 70, 255), Color3.fromRGB(255, 65, 175), 8)
		modCatButtons[mCat] = b
		b.MouseButton1Click:Connect(function()
			selectedModCat = mCat
			modLimit = 80
			if activeTab == "tools" then renderTools(searchBox.Text) end
		end)
	end

	local function switchTab(tabName)
		if E.St and E.St.switch and not E.St.hooked then
			E.St.open(tabName)
			return
		end
		activeTab = tabName
		panelFrame.Visible = true
		catBar.Visible = (tabName == "catalog")
		modCatBar.Visible = (tabName == "tools")
		Chat.scroll.Visible = false
		Chat.sendBtn.Visible = false
		gridScroll.Visible = true
		searchBox.Size = UDim2.new(1, -16, 0, 26)
		searchBox.PlaceholderText = "Search items, emotes, makeup, tool ID + Enter..."
		if not userMovedPanel then
			local vcam = Workspace.CurrentCamera
			local vh = vcam and vcam.ViewportSize.Y or 600
			panelFrame.Position = UDim2.new(0, 10, 0, math.clamp(40, 4, math.max(4, vh - 334)))
		end

		if tabName == "emotes" then
			searchBox.Visible = true
			searchBox.Position = UDim2.new(0, 8, 0, 60)
			gridScroll.Position = UDim2.new(0, 8, 0, 105)
			gridScroll.Size = UDim2.new(1, -16, 1, -127)
			fetchCatalog(searchBox.Text, false, "emotes")
		elseif tabName == "makeup" then
			searchBox.Visible = true
			searchBox.Position = UDim2.new(0, 8, 0, 60)
			gridScroll.Position = UDim2.new(0, 8, 0, 105)
			gridScroll.Size = UDim2.new(1, -16, 1, -127)
			searchBox.PlaceholderText = "Describe makeup: red lips, pink blush, glitter..."
			currentPages = nil
			renderMakeupTab()
		elseif tabName == "catalog" then
			searchBox.Visible = true
			searchBox.Position = UDim2.new(0, 8, 0, 82)
			gridScroll.Position = UDim2.new(0, 8, 0, 127)
			gridScroll.Size = UDim2.new(1, -16, 1, -149)
			fetchCatalog(searchBox.Text, false, "catalog")
		elseif tabName == "gear" then
			searchBox.Visible = true
			searchBox.Position = UDim2.new(0, 8, 0, 60)
			gridScroll.Position = UDim2.new(0, 8, 0, 105)
			gridScroll.Size = UDim2.new(1, -16, 1, -127)
			renderGearTab(searchBox.Text)
		elseif tabName == "skins" then
			searchBox.Visible = true
			searchBox.Position = UDim2.new(0, 8, 0, 60)
			gridScroll.Position = UDim2.new(0, 8, 0, 105)
			gridScroll.Size = UDim2.new(1, -16, 1, -127)
			renderSkinsFn(searchBox.Text)
		elseif tabName == "shaders" then
			searchBox.Visible = true
			searchBox.Position = UDim2.new(0, 8, 0, 60)
			gridScroll.Position = UDim2.new(0, 8, 0, 105)
			gridScroll.Size = UDim2.new(1, -16, 1, -127)
			if Sh.presetMode then
				searchBox.PlaceholderText = "Describe a shader and press Enter..."
				renderShadersTab()
			else
				searchBox.PlaceholderText = "Talk to the AI: describe the shader you want..."
				searchBox.Size = UDim2.new(1, -76, 0, 26)
				gridScroll.Visible = false
				Chat.scroll.Position = gridScroll.Position
				Chat.scroll.Size = gridScroll.Size
				Chat.scroll.Visible = true
				Chat.sendBtn.Visible = true
				Chat.show()
			end
		elseif tabName == "tools" then
			searchBox.Visible = true
			searchBox.Position = UDim2.new(0, 8, 0, 82)
			gridScroll.Position = UDim2.new(0, 8, 0, 127)
			gridScroll.Size = UDim2.new(1, -16, 1, -149)
			renderTools(searchBox.Text)
		end
	end

	Chat.refresh = function() switchTab("shaders") end
	getOffBtn.MouseButton1Click:Connect(getOff)

	launcherBtn.MouseButton1Click:Connect(function()
		E.St.toggle()
	end)
	emotesBtn.MouseButton1Click:Connect(function() switchTab("emotes") end)
	skinsBtn.MouseButton1Click:Connect(function() switchTab("skins") end)
	makeupQuickBtn.MouseButton1Click:Connect(function() switchTab("makeup") end)
	shadersQuickBtn.MouseButton1Click:Connect(function() switchTab("shaders") end)
	gearQuickBtn.MouseButton1Click:Connect(function() switchTab("gear") end)
	moreBtn.MouseButton1Click:Connect(function() switchTab("tools") end)

	subEmotesBtn.MouseButton1Click:Connect(function() switchTab("emotes") end)
	subSkinsBtn.MouseButton1Click:Connect(function() switchTab("skins") end)
	subMakeupBtn.MouseButton1Click:Connect(function() switchTab("makeup") end)
	subSearchBtn.MouseButton1Click:Connect(function() switchTab("catalog") end)
	subGearBtn.MouseButton1Click:Connect(function() switchTab("gear") end)
	subShaderBtn.MouseButton1Click:Connect(function() switchTab("shaders") end)
	subToolsBtn.MouseButton1Click:Connect(function() switchTab("tools") end)
	E.UI.init(switchTab)

	closePanelBtn.MouseButton1Click:Connect(function()
		panelFrame.Visible = false
		activeTab = nil
	end)

	local searchToken = 0
	searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		searchToken = searchToken + 1
		local mine = searchToken
		task.delay(0.3, function()
			if mine ~= searchToken then return end
			modLimit = 80
			if activeTab == "skins" and renderSkinsFn then
				renderSkinsFn(searchBox.Text)
			elseif activeTab == "tools" then
				renderTools(searchBox.Text)
			elseif activeTab == "gear" then
				renderGearTab(searchBox.Text)
			end
		end)
	end)

	searchBox.FocusLost:Connect(function(enterPressed)
		if not enterPressed then return end
		if activeTab == "emotes" then
			if tonumber(searchBox.Text) then playEmote(tonumber(searchBox.Text)) else fetchCatalog(searchBox.Text, false, "emotes") end
		elseif activeTab == "makeup" then
			Makeup.apply(Makeup.parse(searchBox.Text), searchBox.Text)
		elseif activeTab == "catalog" then
			local bid = string.match(searchBox.Text, "^%s*bundle%s*(%d+)%s*$")
			local pid = string.match(searchBox.Text, "^%s*part%s*(%d+)%s*$")
			if bid then
				E.UI.chooseBundle({ Id = tonumber(bid), Name = "Bundle " .. bid })
			elseif pid then
				task.spawn(function()
					local tag = "part_id" .. pid
					E.Body.setWear(tag, { tonumber(pid) }, nil, true)
					local n = E.Body.wearAsset(tonumber(pid), tag, true)
					notify(n > 0 and ("Body part applied: " .. pid) or "Could not apply that part")
				end)
			else
				fetchCatalog(searchBox.Text, false, "catalog")
			end
		elseif activeTab == "gear" then
			if tonumber(searchBox.Text) then giveHandTool(tonumber(searchBox.Text)) else fetchCatalog(searchBox.Text, false, "gear") end
		elseif activeTab == "shaders" then
			if Sh.presetMode then
				notify(generateAIShader(searchBox.Text))
			else
				local typed = searchBox.Text
				searchBox.Text = ""
				Chat.submit(typed)
			end
		elseif activeTab == "tools" then
			renderTools(searchBox.Text)
		elseif activeTab == "skins" and renderSkinsFn then
			renderSkinsFn(searchBox.Text)
		end
	end)

	gridScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		if (activeTab ~= "emotes" and activeTab ~= "makeup" and activeTab ~= "catalog" and activeTab ~= "gear") or isFetching or not currentPages or currentPages.IsFinished then return end
		local maxS = gridScroll.AbsoluteCanvasSize.Y - gridScroll.AbsoluteWindowSize.Y
		if maxS > 0 and gridScroll.CanvasPosition.Y >= maxS - 120 then
			fetchCatalog(searchBox.Text, true, activeTab)
		end
	end)

-- ===== PATCH v25: STYLE TAB (part 1 of 2) =====
	-- Paste above the last "end)" line. Part 2 goes right after this part.
	-- Wrapped in its own function so it does not hit the 200-locals limit of the main script.
	xpcall(function()
		if E and E.St and E.UI and not E.Cls25 then
			E.Cls25 = {}
			local P = E.Cls25
			P.page = "real"
			P.pages = {}
			P.pageBtns = {}
			P.fit = 1
			P.scale = 1
			P.shells = {}
			P.acc = {}
			P.sticky = true
			P.busy = false
			P.saved = {}
			P.slots = {}
			P.cat = "Shirt"
			P.search = ""
			P.pages2 = nil
			P.cards = {}
			P.fetched = false

			local function say(t)
				if notify then pcall(notify, tostring(t)) end
			end

			local function me()
				return player or game:GetService("Players").LocalPlayer
			end

			local function char()
				local p = me()
				return p and p.Character
			end

			local function hum()
				local c = char()
				return c and c:FindFirstChildOfClass("Humanoid")
			end

			local function find(names)
				local c = char()
				local out = {}
				if not c then return out end
				for _, n in ipairs(names) do
					local p = c:FindFirstChild(n)
					if p and p:IsA("BasePart") then out[#out + 1] = p end
				end
				return out
			end

			local TORSO = { "UpperTorso", "Torso", "LowerTorso" }
			local UP = { "UpperTorso", "Torso" }
			local LO = { "LowerTorso", "Torso" }
			local AL = { "LeftUpperArm", "Left Arm" }
			local AL2 = { "LeftLowerArm" }
			local AR = { "RightUpperArm", "Right Arm" }
			local AR2 = { "RightLowerArm" }
			local LL = { "LeftUpperLeg", "Left Leg" }
			local LL2 = { "LeftLowerLeg" }
			local LR = { "RightUpperLeg", "Right Leg" }
			local LR2 = { "RightLowerLeg" }
			local FL = { "LeftFoot", "Left Leg" }
			local FR = { "RightFoot", "Right Leg" }
			local HL = { "LeftHand", "Left Arm" }
			local HR = { "RightHand", "Right Arm" }

			-- ===== PART 1: REAL ROBLOX CLOTHES =====
			local function strip(cls)
				local c = char()
				if not c then return end
				for _, o in ipairs(c:GetChildren()) do
					if o.ClassName == cls then pcall(function() o:Destroy() end) end
				end
			end

			local function realOn(cls, id, quiet)
				local c = char()
				if not c then
					if not quiet then say("No body yet. Wait a moment.") end
					return false
				end
				id = tostring(id or ""):gsub("%D", "")
				if id == "" then
					if not quiet then say("Type an item number first.") end
					return false
				end
				local ok = pcall(function()
					strip(cls)
					local it = Instance.new(cls)
					if cls == "Shirt" then
						it.ShirtTemplate = "rbxassetid://" .. id
					elseif cls == "Pants" then
						it.PantsTemplate = "rbxassetid://" .. id
					else
						it.Graphic = "rbxassetid://" .. id
					end
					it.Parent = c
				end)
				if not ok then
					if not quiet then say("That item did not load. Try another one.") end
					return false
				end
				P.saved[cls] = id
				if not quiet then
					local name = (cls == "Shirt" and "Shirt") or (cls == "Pants" and "Pants") or "T-Shirt"
					say(name .. " is on")
				end
				return true
			end

			local function classOf(item)
				local t = tostring(item.AssetType or "")
				if t:find("Pants") then return "Pants" end
				if t:find("TShirt") then return "ShirtGraphic" end
				return "Shirt"
			end

			local function clearGrid()
				local g = P.grid
				if not g then return end
				for _, c in ipairs(g:GetChildren()) do
					if c:IsA("GuiObject") then c:Destroy() end
				end
				P.cards = {}
			end

			local function addCards(items)
				local g = P.grid
				if not g then return end
				for _, item in ipairs(items or {}) do
					local id = item.Id or item.id
					if id then
						local b = Instance.new("TextButton")
						b.Text = ""
						b.Size = UDim2.new(0, 66, 0, 74)
						b.AutoButtonColor = false
						b.BackgroundColor3 = Color3.fromRGB(46, 46, 54)
						b.BorderSizePixel = 0
						b.Parent = g
						E.UI.corner(b, 9)
						local im = Instance.new("ImageLabel")
						im.BackgroundTransparency = 1
						im.Position = UDim2.new(0, 3, 0, 3)
						im.Size = UDim2.new(1, -6, 0, 44)
						im.ScaleType = Enum.ScaleType.Fit
						im.Image = "rbxthumb://type=Asset&id=" .. tostring(id) .. "&w=150&h=150"
						im.Parent = b
						local lb = Instance.new("TextLabel")
						lb.BackgroundTransparency = 1
						lb.Position = UDim2.new(0, 2, 0, 48)
						lb.Size = UDim2.new(1, -4, 0, 22)
						lb.Text = tostring(item.Name or "Item")
						lb.TextColor3 = Color3.fromRGB(255, 255, 255)
						lb.Font = Enum.Font.GothamBold
						lb.TextSize = 9
						lb.TextWrapped = true
						lb.TextTruncate = Enum.TextTruncate.AtEnd
						lb.Parent = b
						local cls = classOf(item)
						b.MouseButton1Click:Connect(function()
							realOn(cls, id)
						end)
						P.cards[#P.cards + 1] = b
					end
				end
			end

			P.fetch = function(append)
				if P.busy then return end
				P.busy = true
				if not append then
					clearGrid()
					P.pages2 = nil
					if P.status then P.status.Text = "Looking in the Roblox catalog..." end
				end
				task.spawn(function()
					local ok = pcall(function()
						local svc = game:GetService("AvatarEditorService")
						if not P.asked then
							P.asked = true
							pcall(function() svc:PromptAllowInventoryReadAccess() end)
						end
						local params = CatalogSearchParams.new()
						params.SearchKeyword = P.search or ""
						local at = nil
						pcall(function() at = Enum.AvatarAssetType[P.cat] end)
						if at then params.AssetTypes = { at } end
						pcall(function() params.SortType = Enum.CatalogSortType.Relevance end)
						pcall(function() params.IncludeOffSale = true end)
						if not append or not P.pages2 then
							P.pages2 = svc:SearchCatalog(params)
						else
							P.pages2:AdvanceToNextPageAsync()
						end
						local list = P.pages2:GetCurrentPage() or {}
						addCards(list)
						if P.status then
							if #list > 0 then
								P.status.Text = "Tap an item to wear it. Use More for more items."
							else
								P.status.Text = "Nothing found. Try another word or a number."
							end
						end
					end)
					P.busy = false
					if not ok then
						if P.status then P.status.Text = "Search is blocked here. Paste an item number below." end
						say("Catalog search failed. Use the number box.")
					end
				end)
			end

			-- ===== PART 2: PICTURE CLOTHES =====
			P.clearShells = function()
				for _, p in ipairs(P.shells or {}) do
					if p and p.Parent then pcall(function() p:Destroy() end) end
				end
				P.shells = {}
			end

			local function shell(b, pad, img)
				local p = Instance.new("Part")
				p.Name = "Cloth25"
				p.Size = b.Size + Vector3.new(pad, pad, pad)
				p.Anchored = false
				p.CanCollide = false
				p.CanQuery = false
				p.Massless = true
				p.TopSurface = Enum.SurfaceType.Smooth
				p.BottomSurface = Enum.SurfaceType.Smooth
				p.Material = Enum.Material.SmoothPlastic
				p.Color = Color3.fromRGB(70, 70, 82)
				p.Transparency = img and 1 or 0
				p.CFrame = b.CFrame
				p.Parent = b.Parent
				if img then
					for _, f in ipairs({ Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right }) do
						local sg = Instance.new("SurfaceGui")
						sg.Face = f
						sg.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
						sg.PixelsPerStud = 100
						sg.LightInfluence = 0
						sg.Adornee = p
						sg.Parent = p
						local il = Instance.new("ImageLabel")
						il.Size = UDim2.new(1, 0, 1, 0)
						il.BackgroundTransparency = 1
						il.Image = img
						il.ScaleType = Enum.ScaleType.Stretch
						il.Parent = sg
					end
				end
				local w = Instance.new("Weld")
				w.Part0 = b
				w.Part1 = p
				w.C0 = CFrame.new()
				w.C1 = CFrame.new()
				w.Parent = p
				return p
			end

			P.pictureTargets = {
				{ key = "tee", label = "T-shirt", pad = 0.06, groups = { TORSO, AL, AR, AL2, AR2 } },
				{ key = "pants", label = "Pants", pad = 0.08, groups = { LL, LR, LL2, LR2 } },
				{ key = "suit", label = "Full suit", pad = 0.09, groups = { TORSO, AL, AR, AL2, AR2, LL, LR, LL2, LR2 } },
				{ key = "shoes", label = "Shoes", pad = 0.06, groups = { FL, FR } },
				{ key = "body", label = "Body skin", pad = 0.01, groups = { TORSO, AL, AR, AL2, AR2, LL, LR, LL2, LR2, FL, FR, { "Head" } } },
			}

			P.wearPicture = function(key)
				local tgt
				for _, t in ipairs(P.pictureTargets) do
					if t.key == key then tgt = t end
				end
				if not tgt then return end
				if not P.picture then
					say("Pick a picture first.")
					return
				end
				if not char() then
					say("No body yet.")
					return
				end
				P.clearShells()
				for _, grp in ipairs(tgt.groups) do
					for _, b in ipairs(find(grp)) do
						P.shells[#P.shells + 1] = shell(b, tgt.pad * P.fit, P.picture)
					end
				end
				P.picTarget = key
				if P.infoPhoto then P.infoPhoto.Text = "Picture on: " .. tgt.label end
				say(tgt.label .. " has your picture")
			end

			P.redrawPicture = function()
				if P.picTarget then P.wearPicture(P.picTarget) end
			end

			P.pickPicture = function()
				if not E.St.openFiles then
					say("No picture window here. Use the link box.")
					return
				end
				E.St.openFiles(function(asset)
					if asset then
						P.picture = asset
						P.applyAccPic()
						if P.infoPhoto then P.infoPhoto.Text = "Picture is ready. Tap a target." end
						say("Picture is ready")
					end
				end)
			end

			P.useLink = function()
				local t = P.linkBox and P.linkBox.Text or ""
				t = tostring(t):gsub("%s+", "")
				if t == "" then
					say("Type a link or a number first.")
					return
				end
				if t:match("^%d+$") then
					P.picture = "rbxassetid://" .. t
				else
					P.picture = t
				end
				P.applyAccPic()
				if P.infoPhoto then P.infoPhoto.Text = "Picture link is set. Tap a target." end
				say("Picture link is set")
			end

			-- ===== PART 3: 3D ACCESSORIES AND JACKET =====
			P.clearAcc = function()
				for _, p in ipairs(P.acc or {}) do
					if p and p.Parent then pcall(function() p:Destroy() end) end
				end
				P.acc = {}
			end

			P.accPic = nil
			P.accSel = nil

			local function decorate(p)
				if not P.accPic then return end
				p.Color = Color3.fromRGB(255, 255, 255)
				for _, f in ipairs({ Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom }) do
					local d = Instance.new("Decal")
					d.Texture = P.accPic
					d.Face = f
					d.Parent = p
				end
			end

			local function newAccPart(b, size, off, rot, color, tr, shape)
				local p = Instance.new("Part")
				p.Name = "Acc25"
				p.Size = size
				p.Anchored = false
				p.CanCollide = false
				p.CanQuery = false
				p.Massless = true
				p.Transparency = tr or 0
				p.Color = color or Color3.fromRGB(70, 70, 82)
				p.Material = Enum.Material.SmoothPlastic
				p.TopSurface = Enum.SurfaceType.Smooth
				p.BottomSurface = Enum.SurfaceType.Smooth
				if shape == "Cylinder" then p.Shape = Enum.PartType.Cylinder end
				p.CFrame = b.CFrame * CFrame.new(off) * rot
				p.Parent = b.Parent
				local w = Instance.new("Weld")
				w.Part0 = b
				w.Part1 = p
				w.C0 = CFrame.new(off) * rot
				w.C1 = CFrame.new()
				w.Parent = p
				P.acc[#P.acc + 1] = p
				decorate(p)
				return p
			end

			P.buildAcc = function(item)
				if not char() then say("No body yet.") return end
				P.clearAcc()
				P.accSel = item
				for _, pc in ipairs(item.pieces) do
					local rx = math.rad(pc.r and pc.r[1] or 0)
					local ry = math.rad(pc.r and pc.r[2] or 0)
					local rz = math.rad(pc.r and pc.r[3] or 0)
					local rot = CFrame.Angles(rx, ry, rz)
					for _, b in ipairs(find(pc.part)) do
						local off = Vector3.new(
							(pc.o[1] or 0) * b.Size.X,
							(pc.o[2] or 0) * b.Size.Y,
							(pc.o[3] or 0) * b.Size.Z
						) * P.scale
						local size = Vector3.new(pc.s[1], pc.s[2], pc.s[3]) * P.scale
						newAccPart(b, size, off, rot, pc.color, pc.tr, pc.shape)
					end
				end
				if #P.acc == 0 then
					say("No body part found for that piece.")
					return
				end
				if P.info3D then P.info3D.Text = "3D on: " .. item.label end
				say(item.label .. " is on")
			end

			P.applyAccPic = function()
				P.accPic = P.picture
				if P.accSel then P.buildAcc(P.accSel) end
			end

			P.catalog = {
				{ group = "HATS", label = "Cap", pieces = {
					{ part = "Head", s = { 2.1, 0.4, 2.1 }, o = { 0, 0.55, 0 }, color = Color3.fromRGB(30, 60, 140) },
					{ part = "Head", s = { 2.0, 0.12, 0.9 }, o = { 0, 0.4, -0.7 }, color = Color3.fromRGB(20, 40, 100) },
				} },
				{ group = "HATS", label = "Top hat", pieces = {
					{ part = "Head", s = { 1.9, 0.12, 1.9 }, o = { 0, 0.56, 0 } },
					{ part = "Head", s = { 1.1, 1.2, 1.1 }, o = { 0, 1.2, 0 } },
				} },
				{ group = "HATS", label = "Beanie", pieces = {
					{ part = "Head", s = { 2.05, 0.7, 2.05 }, o = { 0, 0.45, 0 }, color = Color3.fromRGB(220, 60, 70) },
				} },
				{ group = "HATS", label = "Crown", pieces = {
					{ part = "Head", s = { 1.5, 0.25, 1.5 }, o = { 0, 0.62, 0 }, color = Color3.fromRGB(240, 200, 40) },
					{ part = "Head", s = { 1.5, 0.55, 0.18 }, o = { 0, 0.95, -0.66 }, color = Color3.fromRGB(240, 200, 40) },
					{ part = "Head", s = { 1.5, 0.55, 0.18 }, o = { 0, 0.95, 0.66 }, color = Color3.fromRGB(240, 200, 40) },
					{ part = "Head", s = { 0.18, 0.55, 1.5 }, o = { -0.66, 0.95, 0 }, color = Color3.fromRGB(240, 200, 40) },
					{ part = "Head", s = { 0.18, 0.55, 1.5 }, o = { 0.66, 0.95, 0 }, color = Color3.fromRGB(240, 200, 40) },
				} },
				{ group = "HATS", label = "Halo", pieces = {
					{ part = "Head", s = { 0.12, 1.1, 1.1 }, o = { 0, 1.15, 0 }, r = { 0, 0, 90 }, shape = "Cylinder", color = Color3.fromRGB(255, 220, 90) },
				} },
				{ group = "HATS", label = "Horns", pieces = {
					{ part = "Head", s = { 0.2, 0.7, 0.2 }, o = { 0.35, 0.65, 0 }, r = { 0, 0, -20 }, color = Color3.fromRGB(160, 30, 30) },
					{ part = "Head", s = { 0.2, 0.7, 0.2 }, o = { -0.35, 0.65, 0 }, r = { 0, 0, 20 }, color = Color3.fromRGB(160, 30, 30) },
				} },
				{ group = "HATS", label = "Cat ears", pieces = {
					{ part = "Head", s = { 0.55, 0.55, 0.16 }, o = { 0.34, 0.62, 0 }, r = { 0, 0, -15 }, color = Color3.fromRGB(40, 40, 46) },
					{ part = "Head", s = { 0.55, 0.55, 0.16 }, o = { -0.34, 0.62, 0 }, r = { 0, 0, 15 }, color = Color3.fromRGB(40, 40, 46) },
				} },
				{ group = "HATS", label = "Bunny ears", pieces = {
					{ part = "Head", s = { 0.24, 1.1, 0.14 }, o = { 0.22, 1.15, 0 }, color = Color3.fromRGB(245, 245, 250) },
					{ part = "Head", s = { 0.24, 1.1, 0.14 }, o = { -0.22, 1.15, 0 }, color = Color3.fromRGB(245, 245, 250) },
				} },
				{ group = "HATS", label = "Headphones", pieces = {
					{ part = "Head", s = { 2.1, 0.16, 0.3 }, o = { 0, 0.55, 0 }, color = Color3.fromRGB(25, 25, 30) },
					{ part = "Head", s = { 0.35, 0.85, 0.85 }, o = { 0.95, 0.1, 0 }, color = Color3.fromRGB(25, 25, 30) },
					{ part = "Head", s = { 0.35, 0.85, 0.85 }, o = { -0.95, 0.1, 0 }, color = Color3.fromRGB(25, 25, 30) },
				} },
				{ group = "FACE", label = "Glasses", pieces = {
					{ part = "Head", s = { 1.7, 0.24, 0.1 }, o = { 0, 0.1, -0.5 }, color = Color3.fromRGB(20, 20, 24) },
				} },
				{ group = "FACE", label = "Sunglasses", pieces = {
					{ part = "Head", s = { 1.8, 0.36, 0.12 }, o = { 0, 0.1, -0.5 }, color = Color3.fromRGB(10, 10, 12) },
				} },
				{ group = "FACE", label = "Mask", pieces = {
					{ part = "Head", s = { 1.5, 0.6, 0.12 }, o = { 0, -0.15, -0.5 }, color = Color3.fromRGB(20, 20, 24) },
				} },
				{ group = "FACE", label = "Bandana", pieces = {
					{ part = "Head", s = { 2.0, 0.5, 2.0 }, o = { 0, 0.15, 0 }, color = Color3.fromRGB(200, 40, 60) },
				} },
				{ group = "FACE", label = "Beard", pieces = {
					{ part = "Head", s = { 1.4, 0.55, 0.35 }, o = { 0, -0.4, -0.42 }, color = Color3.fromRGB(70, 45, 30) },
				} },
				{ group = "BODY", label = "Backpack", pieces = {
					{ part = UP, s = { 1.4, 1.3, 0.6 }, o = { 0, 0, 0.62 }, color = Color3.fromRGB(120, 70, 30) },
				} },
				{ group = "BODY", label = "Cape", pieces = {
					{ part = UP, s = { 1.8, 2.1, 0.1 }, o = { 0, -0.3, 0.62 }, color = Color3.fromRGB(150, 20, 40) },
				} },
				{ group = "BODY", label = "Wings", pieces = {
					{ part = UP, s = { 0.12, 1.7, 1.2 }, o = { 0.75, 0.3, 0.55 }, r = { 0, 25, 0 }, color = Color3.fromRGB(245, 245, 250), tr = 0.2 },
					{ part = UP, s = { 0.12, 1.7, 1.2 }, o = { -0.75, 0.3, 0.55 }, r = { 0, -25, 0 }, color = Color3.fromRGB(245, 245, 250), tr = 0.2 },
				} },
				{ group = "BODY", label = "Sword on back", pieces = {
					{ part = UP, s = { 0.12, 2.8, 0.12 }, o = { 0, 0.15, 0.7 }, r = { 0, 0, 35 }, color = Color3.fromRGB(180, 180, 190) },
					{ part = UP, s = { 0.32, 0.45, 0.32 }, o = { -0.45, 0.85, 0.7 }, r = { 0, 0, 35 }, color = Color3.fromRGB(90, 50, 20) },
				} },
				{ group = "BODY", label = "Scarf", pieces = {
					{ part = UP, s = { 1.2, 0.3, 1.2 }, o = { 0, 0.52, 0 }, color = Color3.fromRGB(200, 50, 50) },
				} },
				{ group = "BODY", label = "Chain", pieces = {
					{ part = UP, s = { 0.95, 0.14, 0.14 }, o = { 0, -0.15, -0.52 }, color = Color3.fromRGB(240, 200, 60) },
				} },
				{ group = "BODY", label = "Belt", pieces = {
					{ part = LO, s = { 1.1, 0.22, 1.1 }, o = { 0, -0.4, 0 }, color = Color3.fromRGB(35, 30, 28) },
					{ part = LO, s = { 0.28, 0.26, 0.1 }, o = { 0, -0.4, -0.52 }, color = Color3.fromRGB(240, 200, 60) },
				} },
				{ group = "BODY", label = "Jetpack", pieces = {
					{ part = UP, s = { 0.42, 1.0, 0.42 }, o = { 0.45, 0, 0.7 }, color = Color3.fromRGB(150, 150, 160) },
					{ part = UP, s = { 0.42, 1.0, 0.42 }, o = { -0.45, 0, 0.7 }, color = Color3.fromRGB(150, 150, 160) },
				} },
				{ group = "BODY", label = "Tail", pieces = {
					{ part = LO, s = { 0.18, 0.18, 0.95 }, o = { 0, -0.3, 0.62 }, color = Color3.fromRGB(120, 70, 30) },
				} },
				{ group = "BODY", label = "3D Jacket", pieces = {
					{ part = "UpperTorso", s = { 1.14, 1.1, 1.14 }, o = { 0, 0, 0 }, color = Color3.fromRGB(55, 70, 130) },
					{ part = "Torso", s = { 1.14, 1.1, 1.14 }, o = { 0, 0, 0 }, color = Color3.fromRGB(55, 70, 130) },
					{ part = "LeftUpperArm", s = { 1.14, 1.06, 1.14 }, o = { 0, 0, 0 }, color = Color3.fromRGB(45, 58, 110) },
					{ part = "Left Arm", s = { 1.14, 1.06, 1.14 }, o = { 0, 0, 0 }, color = Color3.fromRGB(45, 58, 110) },
					{ part = "RightUpperArm", s = { 1.14, 1.06, 1.14 }, o = { 0, 0, 0 }, color = Color3.fromRGB(45, 58, 110) },
					{ part = "Right Arm", s = { 1.14, 1.06, 1.14 }, o = { 0, 0, 0 }, color = Color3.fromRGB(45, 58, 110) },
					{ part = "LeftLowerArm", s = { 1.1, 1.0, 1.1 }, o = { 0, 0, 0 }, color = Color3.fromRGB(55, 70, 130) },
					{ part = "RightLowerArm", s = { 1.1, 1.0, 1.1 }, o = { 0, 0, 0 }, color = Color3.fromRGB(55, 70, 130) },
				} },
				{ group = "HANDS & FEET", label = "Boots", pieces = {
					{ part = FL, s = { 0.85, 0.55, 1.05 }, o = { 0, -0.35, 0.05 }, color = Color3.fromRGB(85, 50, 25) },
					{ part = FR, s = { 0.85, 0.55, 1.05 }, o = { 0, -0.35, 0.05 }, color = Color3.fromRGB(85, 50, 25) },
				} },
				{ group = "HANDS & FEET", label = "3D gloves", pieces = {
					{ part = HL, s = { 0.75, 0.55, 0.75 }, o = { 0, -0.35, 0 }, color = Color3.fromRGB(25, 25, 30) },
					{ part = HR, s = { 0.75, 0.55, 0.75 }, o = { 0, -0.35, 0 }, color = Color3.fromRGB(25, 25, 30) },
				} },
				{ group = "HANDS & FEET", label = "Wristbands", pieces = {
					{ part = AL2, s = { 0.72, 0.26, 0.72 }, o = { 0, -0.3, 0 }, color = Color3.fromRGB(245, 245, 250) },
					{ part = AR2, s = { 0.72, 0.26, 0.72 }, o = { 0, -0.3, 0 }, color = Color3.fromRGB(245, 245, 250) },
				} },
				{ group = "HANDS & FEET", label = "Ankle socks", pieces = {
					{ part = LL2, s = { 0.72, 0.35, 0.72 }, o = { 0, -0.3, 0 }, color = Color3.fromRGB(245, 245, 250) },
					{ part = LR2, s = { 0.72, 0.35, 0.72 }, o = { 0, -0.3, 0 }, color = Color3.fromRGB(245, 245, 250) },
				} },
			}

			P.refresh3D = function()
				local box = P.list3D
				if not box or not box.Parent then return end
				for _, c in ipairs(box:GetChildren()) do
					if c:IsA("GuiObject") then c:Destroy() end
				end
				P.listBtns = {}
				local y = 4
				local last
				for _, it in ipairs(P.catalog) do
					if it.group ~= last then
						E.UI.label(box, it.group, 4, y, 180, 14, 1, 10)
						y = y + 18
						last = it.group
					end
					local b
					b = E.UI.button(box, it.label, 0, y, 186, 24, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 9, function()
						for _, ob in ipairs(P.listBtns) do E.UI.setOn(ob, ob == b) end
						E.UI.setOn(b, true)
						P.buildAcc(it)
					end)
					P.listBtns[#P.listBtns + 1] = b
					y = y + 28
				end
				box.CanvasSize = UDim2.new(0, 0, 0, y + 6)
			end

			-- ===== PART 4: HEAD, FACE, BODY SIZE =====
			local function head()
				local c = char()
				return c and c:FindFirstChild("Head")
			end

			P.headBase = nil
			P.headSize = function(v)
				local h = head()
				if not h then say("No head yet.") return end
				if not P.headBase then P.headBase = h.Size end
				pcall(function() h.Size = P.headBase * v end)
			end

			P.headShape = function(shape)
				local h = head()
				if not h then say("No head yet.") return end
				if h:IsA("MeshPart") then
					say("This body has a mesh head. Size works, shape does not.")
					return
				end
				if shape then
					pcall(function() h.Shape = shape end)
					say("Head shape changed")
				else
					pcall(function() h.Shape = Enum.PartType.Block end)
					say("Head is a block again")
				end
			end

			P.bodyScale = function(v)
				local h = hum()
				if not h then say("No body yet.") return end
				pcall(function()
					h.BodyHeightScale = v
					h.BodyWidthScale = v
					h.BodyDepthScale = v
					h.HeadScale = math.min(2, v)
				end)
			end

			P.wearFace = function(tex)
				local h = head()
				if not h then say("No head yet.") return end
				if not tex or tex == "" then say("Type a face number first.") return end
				if tostring(tex):match("^%d+$") then tex = "rbxassetid://" .. tex end
				for _, o in ipairs(h:GetChildren()) do
					if o:IsA("Decal") and o.Name == "Face" then pcall(function() o:Destroy() end) end
				end
				local ok = pcall(function()
					local d = Instance.new("Decal")
					d.Name = "Face"
					d.Texture = tex
					d.Face = Enum.NormalId.Front
					d.Parent = h
				end)
				if ok then say("New face is on") else say("That face did not load.") end
			end

			P.noFace = function()
				local h = head()
				if not h then return end
				for _, o in ipairs(h:GetChildren()) do
					if o:IsA("Decal") and o.Name == "Face" then pcall(function() o:Destroy() end) end
				end
				say("Face is off")
			end

			-- ===== PART 5: SETTINGS =====
			local function overlayRoot()
				local w = E.St.win
				return w and w.Parent
			end

			P.barOn = true
			P.showBar = function(on)
				P.barOn = on and true or false
				local o = overlayRoot()
				local b = o and o:FindFirstChild("ZanzerQuickBar")
				if b then b.Visible = P.barOn end
			end

			P.bright = false
			P.lightOld = nil
			P.setBright = function(on)
				local L = game:GetService("Lighting")
				if on and not P.lightOld then
					P.lightOld = { b = L.Brightness, a = L.Ambient, o = L.OutdoorAmbient }
					pcall(function()
						L.Brightness = 2
						L.Ambient = Color3.fromRGB(180, 180, 190)
						L.OutdoorAmbient = Color3.fromRGB(180, 180, 190)
						L.GlobalShadows = false
					end)
				elseif (not on) and P.lightOld then
					local s = P.lightOld
					pcall(function()
						L.Brightness = s.b
						L.Ambient = s.a
						L.OutdoorAmbient = s.o
						L.GlobalShadows = true
					end)
					P.lightOld = nil
				end
				P.bright = on and true or false
			end

			P.centerPanel = function()
				local w = E.St.win
				local cam = Workspace.CurrentCamera
				if not w or not cam then return end
				local vs = cam.ViewportSize
				local s = (E.St.scale and E.St.scale.Scale) or 1
				w.Position = UDim2.new(0, math.max(4, (vs.X - w.Size.X.Offset * s) / 2), 0, math.max(4, (vs.Y - w.Size.Y.Offset * s) / 2))
			end

			P.reapply = function()
				for _, cls in ipairs({ "Shirt", "ShirtGraphic", "Pants" }) do
					local id = P.saved[cls]
					if id then
						local c = char()
						local ok = false
						if c then
							for _, o in ipairs(c:GetChildren()) do
								if o.ClassName == cls then ok = true end
							end
						end
						if not ok then realOn(cls, id, true) end
					end
				end
				if P.picture and P.picTarget then
					local ok = false
					for _, s in ipairs(P.shells or {}) do
						if s and s.Parent then ok = true end
					end
					if not ok then P.wearPicture(P.picTarget) end
				end
			end

			P.saveLook = function(i)
				if not char() then say("No body yet.") return end
				P.slots[i] = {
					shirt = P.saved.Shirt,
					tshirt = P.saved.ShirtGraphic,
					pants = P.saved.Pants,
					pic = P.picture,
					target = P.picTarget,
					acc = P.accSel and P.accSel.label,
				}
				say("Look " .. tostring(i) .. " is saved")
			end

			P.wearLook = function(i)
				local l = P.slots[i]
				if not l then say("Look " .. tostring(i) .. " is empty.") return end
				if l.shirt then realOn("Shirt", l.shirt, true) else strip("Shirt") end
				if l.tshirt then realOn("ShirtGraphic", l.tshirt, true) else strip("ShirtGraphic") end
				if l.pants then realOn("Pants", l.pants, true) else strip("Pants") end
				if l.pic then
					P.picture = l.pic
					if l.target then P.wearPicture(l.target) end
				end
				if l.acc then
					for _, it in ipairs(P.catalog) do
						if it.label == l.acc then P.buildAcc(it) end
					end
				end
				say("Look " .. tostring(i) .. " is on")
			end

-- ===== PART 6: THE PAGE =====
			local function scrollBox(parent, x2, y2, w, h, canvas)
				local sf = Instance.new("ScrollingFrame")
				sf.Position = UDim2.new(0, x2, 0, y2)
				sf.Size = UDim2.new(w, 0, h, 0)
				sf.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
				sf.BorderSizePixel = 0
				sf.ScrollBarThickness = 4
				sf.CanvasSize = UDim2.new(0, 0, 0, canvas or 0)
				sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
				sf.Parent = parent
				E.UI.corner(sf, 6)
				return sf
			end

			local function buildReal(v)
				local sb = Instance.new("TextBox")
				sb.Position = UDim2.new(0, 4, 0, 4)
				sb.Size = UDim2.new(0, 164, 0, 26)
				sb.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
				sb.BorderSizePixel = 0
				sb.Text = ""
				sb.PlaceholderText = "Search: hoodie, jeans, tuxedo..."
				sb.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
				sb.TextColor3 = Color3.fromRGB(255, 255, 255)
				sb.Font = Enum.Font.Gotham
				sb.TextSize = 11
				sb.ClearTextOnFocus = false
				sb.ZIndex = 2
				sb.Parent = v
				E.UI.corner(sb, 6)
				P.box = sb

				local function go()
					P.search = sb.Text
					P.fetch(false)
				end

				sb.FocusLost:Connect(function(enter)
					if enter then go() end
				end)

				E.UI.button(v, "Find", 172, 4, 56, 26, 1, Color3.fromRGB(0, 185, 255), Color3.fromRGB(95, 85, 255), 10, go)
				E.UI.button(v, "More", 232, 4, 44, 26, 1, Color3.fromRGB(45, 215, 155), Color3.fromRGB(0, 155, 235), 10, function()
					P.fetch(true)
				end)
				E.UI.button(v, "Off all", 280, 4, 70, 26, 1, Color3.fromRGB(255, 125, 55), Color3.fromRGB(235, 55, 95), 10, function()
					strip("Shirt")
					strip("Pants")
					strip("ShirtGraphic")
					P.saved = {}
					say("All real clothes are off")
				end)

				P.status = E.UI.label(v, "Tap a word, or type one and press Enter.", 4, 88, 470, 14, 1, 10)

				local cats = {
					{ "Shirts", "Shirt", 60 },
					{ "T-Shirts", "TShirt", 68 },
					{ "Pants", "Pants", 56 },
				}
				local x = 4
				P.catBtns = {}
				for _, c in ipairs(cats) do
					local b
					b = E.UI.button(v, c[1], x, 34, c[3], 24, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 9, function()
						P.cat = c[2]
						for _, ob in ipairs(P.catBtns) do E.UI.setOn(ob, ob == b) end
						E.UI.setOn(b, true)
						if P.idNote then P.idNote.Text = "Number box gives a " .. (c[2] == "Pants" and "Pants" or (c[2] == "TShirt" and "T-Shirt" or "Shirt")) .. " item." end
						P.fetch(false)
					end)
					P.catBtns[#P.catBtns + 1] = b
					x = x + c[3] + 4
				end
				E.UI.setOn(P.catBtns[1], true)

				local chips = {
					{ "Hoodie", "Shirt" }, { "Jacket", "Shirt" }, { "Jeans", "Pants" },
					{ "Tuxedo", "Shirt" }, { "Jersey", "Shirt" }, { "Dress", "Shirt" },
				}
				x = 4
				for _, c in ipairs(chips) do
					E.UI.button(v, c[1], x, 62, 78, 22, 1, Color3.fromRGB(46, 46, 54), Color3.fromRGB(34, 34, 42), 9, function()
						P.cat = c[2]
						P.search = string.lower(c[1])
						if sb.Text ~= P.search then sb.Text = P.search end
						P.fetch(false)
					end)
					x = x + 82
				end

				local idb = Instance.new("TextBox")
				idb.Position = UDim2.new(0, 200, 0, 34)
				idb.Size = UDim2.new(0, 158, 0, 24)
				idb.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
				idb.BorderSizePixel = 0
				idb.Text = ""
				idb.PlaceholderText = "Item number from roblox.com"
				idb.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
				idb.TextColor3 = Color3.fromRGB(255, 255, 255)
				idb.Font = Enum.Font.Gotham
				idb.TextSize = 11
				idb.ClearTextOnFocus = false
				idb.ZIndex = 2
				idb.Parent = v
				E.UI.corner(idb, 6)
				P.idBox = idb

				E.UI.button(v, "Wear number", 362, 34, 96, 24, 1, Color3.fromRGB(130, 70, 255), Color3.fromRGB(255, 65, 185), 9, function()
					realOn(P.cat == "TShirt" and "ShirtGraphic" or P.cat, idb.Text)
				end)
				E.UI.button(v, "Retry", 462, 34, 46, 24, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 9, function()
					P.fetch(false)
				end)

				P.idNote = E.UI.label(v, "The number box wears the item from roblox.com. Copy the number in the item link.", 4, 108, 470, 14, 1, 9)

				local g = Instance.new("ScrollingFrame")
				g.Position = UDim2.new(0, 4, 0, 124)
				g.Size = UDim2.new(1, -8, 1, -128)
				g.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
				g.BorderSizePixel = 0
				g.ScrollBarThickness = 4
				g.CanvasSize = UDim2.new(0, 0, 0, 0)
				g.AutomaticCanvasSize = Enum.AutomaticSize.Y
				g.Parent = v
				E.UI.corner(g, 6)
				local gl = Instance.new("UIGridLayout")
				gl.CellSize = UDim2.new(0, 66, 0, 74)
				gl.CellPadding = UDim2.new(0, 6, 0, 6)
				gl.Parent = g
				P.grid = g
				g:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
					if g.AbsoluteCanvasSize.Y > g.AbsoluteSize.Y + 20 then
						if g.CanvasPosition.Y + g.AbsoluteSize.Y >= g.AbsoluteCanvasSize.Y - 40 then
							P.fetch(true)
						end
					end
				end)
			end

			local function build3D(v)
				local lb = scrollBox(v, 4, 4, 190, 1, -8)
				lb.Position = UDim2.new(0, 4, 0, 4)
				lb.Size = UDim2.new(0, 190, 1, -8)
				P.list3D = lb

				local rs = scrollBox(v, 200, 4, 0, 0, 400)
				rs.Position = UDim2.new(0, 200, 0, 4)
				rs.Size = UDim2.new(1, -204, 1, -8)
				rs.BackgroundTransparency = 1

				P.info3D = E.UI.label(rs, "Tap a 3D piece on the left.", 4, 0, 290, 30, 1, 10)
				E.UI.button(rs, "Put my picture on the 3D piece", 4, 34, 280, 26, 1, Color3.fromRGB(0, 185, 255), Color3.fromRGB(95, 85, 255), 10, function()
					if not P.picture then
						P.pickPicture()
						return
					end
					P.applyAccPic()
					say("Picture is on the 3D piece")
				end)
				E.UI.button(rs, "Take my picture off 3D", 4, 64, 280, 24, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10, function()
					P.accPic = nil
					if P.accSel then P.buildAcc(P.accSel) end
					say("Picture is off the 3D piece")
				end)
				E.UI.slider(rs, "3D piece size", 4, 96, 280, 0.4, 3, 1, "%.2f", function(val)
					P.scale = val
					if P.accSel then P.buildAcc(P.accSel) end
				end)
				E.UI.button(rs, "3D off", 4, 140, 132, 26, 1, Color3.fromRGB(255, 125, 55), Color3.fromRGB(235, 55, 95), 10, function()
					P.clearAcc()
					P.accSel = nil
					say("3D pieces are off")
				end)
				E.UI.label(rs, "Hats, glasses, jackets, wings, boots and more. 3D pieces move with your body. Press a piece again to change it.", 4, 172, 290, 56, 1, 9)
			end

			local function buildPhoto(outer)
				local v = Instance.new("ScrollingFrame")
				v.Position = UDim2.new(0, 4, 0, 4)
				v.Size = UDim2.new(1, -8, 1, -8)
				v.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
				v.BorderSizePixel = 0
				v.ScrollBarThickness = 4
				v.CanvasSize = UDim2.new(0, 0, 0, 230)
				v.Parent = outer
				E.UI.corner(v, 6)
				E.UI.button(v, "Pick from my pictures", 4, 4, 160, 28, 1, Color3.fromRGB(0, 185, 255), Color3.fromRGB(95, 85, 255), 11, P.pickPicture)
				E.UI.button(v, "Remove picture", 168, 4, 120, 28, 1, Color3.fromRGB(255, 125, 55), Color3.fromRGB(235, 55, 95), 11, function()
					P.picture = nil
					P.clearShells()
					P.picTarget = nil
					P.accPic = nil
					if P.infoPhoto then P.infoPhoto.Text = "No picture now." end
					say("Picture is off")
				end)
				E.UI.button(v, "Picture clothes off", 292, 4, 140, 28, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 11, function()
					P.clearShells()
					P.picTarget = nil
					if P.infoPhoto then P.infoPhoto.Text = "Picture clothes are off." end
				end)

				local lk = Instance.new("TextBox")
				lk.Position = UDim2.new(0, 4, 0, 38)
				lk.Size = UDim2.new(0, 230, 0, 24)
				lk.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
				lk.BorderSizePixel = 0
				lk.Text = ""
				lk.PlaceholderText = "picture link or asset number"
				lk.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
				lk.TextColor3 = Color3.fromRGB(255, 255, 255)
				lk.Font = Enum.Font.Gotham
				lk.TextSize = 11
				lk.ClearTextOnFocus = false
				lk.ZIndex = 2
				lk.Parent = v
				E.UI.corner(lk, 6)
				P.linkBox = lk
				E.UI.button(v, "Use link", 238, 38, 80, 24, 1, Color3.fromRGB(45, 215, 155), Color3.fromRGB(0, 155, 235), 10, P.useLink)

				P.infoPhoto = E.UI.label(v, "Any picture from your phone goes on your clothes, like a real shirt.", 4, 66, 460, 16, 1, 10)

				E.UI.label(v, "Put the picture on:", 4, 86, 200, 14, 1, 10)
				local targets = {
					{ "T-shirt", 4, 96 },
					{ "Pants", 108, 88 },
					{ "Full suit", 200, 92 },
					{ "Shoes", 296, 80 },
					{ "Body skin", 380, 88 },
				}
				local keys = { "tee", "pants", "suit", "shoes", "body" }
				for i, t in ipairs(targets) do
					local k = keys[i]
					E.UI.button(v, t[1], t[2], 102, t[3], 26, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10, function()
						P.wearPicture(k)
					end)
				end

				E.UI.slider(v, "Fit (tight / loose)", 4, 136, 300, 0.3, 4, 1, "%.2f", function(val)
					P.fit = val
					P.redrawPicture()
				end)
				E.UI.label(v, "Tip: pick a picture with no background. Then press T-shirt. The picture goes on the front, the back and the sides.", 4, 180, 470, 40, 1, 9)
			end

			local function buildHead(outer)
				local v = Instance.new("ScrollingFrame")
				v.Position = UDim2.new(0, 4, 0, 4)
				v.Size = UDim2.new(1, -8, 1, -8)
				v.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
				v.BorderSizePixel = 0
				v.ScrollBarThickness = 4
				v.CanvasSize = UDim2.new(0, 0, 0, 240)
				v.Parent = outer
				E.UI.corner(v, 6)
				E.UI.slider(v, "Head size", 4, 4, 300, 0.5, 3, 1, "%.2f", function(val)
					P.headSize(val)
				end)
				E.UI.slider(v, "Body size", 4, 44, 300, 0.5, 2, 1, "%.2f", function(val)
					P.bodyScale(val)
				end)

				E.UI.label(v, "HEAD SHAPE (normal body only)", 4, 84, 260, 14, 1, 10)
				E.UI.button(v, "Block", 4, 102, 84, 26, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10, function()
					P.headShape(Enum.PartType.Block)
				end)
				E.UI.button(v, "Ball", 92, 102, 84, 26, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10, function()
					P.headShape(Enum.PartType.Ball)
				end)
				E.UI.button(v, "Cylinder", 180, 102, 92, 26, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10, function()
					P.headShape(Enum.PartType.Cylinder)
				end)

				P.faceBox = Instance.new("TextBox")
				P.faceBox.Position = UDim2.new(0, 4, 0, 140)
				P.faceBox.Size = UDim2.new(0, 190, 0, 24)
				P.faceBox.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
				P.faceBox.BorderSizePixel = 0
				P.faceBox.Text = ""
				P.faceBox.PlaceholderText = "face number from roblox.com"
				P.faceBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
				P.faceBox.TextColor3 = Color3.fromRGB(255, 255, 255)
				P.faceBox.Font = Enum.Font.Gotham
				P.faceBox.TextSize = 11
				P.faceBox.ClearTextOnFocus = false
				P.faceBox.ZIndex = 2
				P.faceBox.Parent = v
				E.UI.corner(P.faceBox, 6)

				E.UI.button(v, "Wear face", 198, 140, 88, 24, 1, Color3.fromRGB(0, 185, 255), Color3.fromRGB(95, 85, 255), 9, function()
					P.wearFace(P.faceBox.Text)
				end)
				E.UI.button(v, "My picture as face", 290, 140, 124, 24, 1, Color3.fromRGB(130, 70, 255), Color3.fromRGB(255, 65, 185), 9, function()
					if not E.St.openFiles then say("No picture window here.") return end
					E.St.openFiles(function(asset)
						if asset then P.wearFace(asset) end
					end)
				end)
				E.UI.button(v, "No face", 418, 140, 74, 24, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 9, P.noFace)

				E.UI.label(v, "A real dynamic head is not possible here. This page changes the head size, the head shape and the face picture. Big head also works.", 4, 172, 470, 44, 1, 9)
			end

			local function buildSet(v)
				local sf = Instance.new("ScrollingFrame")
				sf.Position = UDim2.new(0, 4, 0, 4)
				sf.Size = UDim2.new(1, -8, 1, -8)
				sf.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
				sf.BorderSizePixel = 0
				sf.ScrollBarThickness = 4
				sf.CanvasSize = UDim2.new(0, 0, 0, 470)
				sf.Parent = v
				E.UI.corner(sf, 6)

				local function toggle(text, y, get, set)
					local b
					b = E.UI.button(sf, text, 4, y, 300, 26, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10, function()
						set(not get())
						if E.UI.setOn then E.UI.setOn(b, get()) end
					end)
					if E.UI.setOn then E.UI.setOn(b, get()) end
					return b
				end

				toggle("Top quick bar", 4, function() return P.barOn end, function(val)
					P.showBar(val)
					say(val and "Top bar is on" or "Top bar is off")
				end)

				E.UI.slider(sf, "Panel size", 4, 36, 300, 0.5, 1.6, (E.St.scale and E.St.scale.Scale) or 1, "%.2f", function(val)
					if E.St.scale then E.St.scale.Scale = val end
				end)

				E.UI.slider(sf, "Walk speed", 4, 76, 300, 0, 200, 16, "%d", function(val)
					local h = hum()
					if h then h.WalkSpeed = val end
				end)

				E.UI.slider(sf, "Jump power", 4, 116, 300, 0, 300, 50, "%d", function(val)
					local h = hum()
					if h then
						h.UseJumpPower = true
						h.JumpPower = val
					end
				end)

				local cam = Workspace.CurrentCamera
				E.UI.slider(sf, "Camera view", 4, 156, 300, 20, 120, (cam and cam.FieldOfView) or 70, "%d", function(val)
					if Workspace.CurrentCamera then Workspace.CurrentCamera.FieldOfView = val end
				end)

				toggle("Full bright", 196, function() return P.bright end, P.setBright)
				toggle("Clothes stay after you die", 226, function() return P.sticky end, function(val)
					P.sticky = val
				end)

				E.UI.button(sf, "Put panel in the middle", 4, 262, 150, 26, 1, Color3.fromRGB(0, 185, 255), Color3.fromRGB(95, 85, 255), 10, P.centerPanel)
				E.UI.button(sf, "Normal speed + jump", 158, 262, 150, 26, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10, function()
					local h = hum()
					if h then
						h.WalkSpeed = 16
						h.JumpPower = 50
					end
					say("Speed and jump are normal")
				end)
				E.UI.button(sf, "Take off all clothes", 4, 292, 150, 26, 1, Color3.fromRGB(255, 125, 55), Color3.fromRGB(235, 55, 95), 10, function()
					strip("Shirt")
					strip("Pants")
					strip("ShirtGraphic")
					P.saved = {}
					say("All clothes are off")
				end)
				E.UI.button(sf, "Clear 3D pieces", 158, 292, 150, 26, 1, Color3.fromRGB(130, 70, 255), Color3.fromRGB(255, 65, 185), 10, function()
					P.clearAcc()
					say("3D pieces are off")
				end)

				E.UI.label(sf, "OUTFITS - save what you wear now, and put it back later", 4, 324, 400, 14, 1, 10)
				for i = 1, 3 do
					local sx = 4 + (i - 1) * 72
					E.UI.button(sf, "Save " .. i, sx, 342, 68, 24, 1, Color3.fromRGB(45, 215, 155), Color3.fromRGB(0, 155, 235), 10, function()
						P.saveLook(i)
					end)
					E.UI.button(sf, "Wear " .. i, sx, 370, 68, 24, 1, Color3.fromRGB(255, 190, 40), Color3.fromRGB(255, 70, 120), 10, function()
						P.wearLook(i)
					end)
				end
				E.UI.label(sf, "Real clothes are Roblox Shirt, Pants and T-shirt items, the same as on the Roblox website. Picture clothes are your own pictures. 3D pieces are real parts on your body.", 4, 402, 480, 56, 1, 9)
			end

			-- ===== PART 7: BUILD THE TAB =====
			P.setPage = function(name)
				P.page = name or "real"
				for k, f in pairs(P.pages) do
					if f and f.Parent then f.Visible = (k == P.page) end
				end
				for k, b in pairs(P.pageBtns) do
					if E.UI.setOn then E.UI.setOn(b, k == P.page) end
				end
			end

			P.buildPane = function()
				if P.pane and P.pane.Parent then return end
				if not E.St.content then return end
				local pane = Instance.new("Frame")
				pane.Name = "StylePane"
				pane.Size = UDim2.new(1, 0, 1, 0)
				pane.BackgroundTransparency = 1
				pane.Visible = false
				pane.Parent = E.St.content
				P.pane = pane

				local list = {
					{ "real", "Real", 52 },
					{ "three", "3D", 44 },
					{ "photo", "Photo", 56 },
					{ "head", "Head", 52 },
					{ "set", "Set", 44 },
				}
				local x = 2
				for _, it in ipairs(list) do
					local b
					b = E.UI.button(pane, it[2], x, 2, it[3], 24, 1, Color3.fromRGB(64, 58, 82), Color3.fromRGB(44, 42, 60), 10, function()
						P.setPage(it[1])
					end)
					P.pageBtns[it[1]] = b
					x = x + it[3] + 4
				end

				local holder = Instance.new("Frame")
				holder.Position = UDim2.new(0, 0, 0, 30)
				holder.Size = UDim2.new(1, 0, 1, -30)
				holder.BackgroundTransparency = 1
				holder.Parent = pane

				for _, it in ipairs(list) do
					local f = Instance.new("Frame")
					f.Name = "Page_" .. it[1]
					f.Size = UDim2.new(1, 0, 1, 0)
					f.BackgroundTransparency = 1
					f.Visible = false
					f.Parent = holder
					P.pages[it[1]] = f
				end

				buildReal(P.pages.real)
				build3D(P.pages.three)
				buildPhoto(P.pages.photo)
				buildHead(P.pages.head)
				buildSet(P.pages.set)
				P.refresh3D()
				P.setPage(P.page)
			end

			P.dropOld = function()
				E.St.TABS = E.St.TABS or {}
				E.St.tabBtns = E.St.tabBtns or {}
				local kill = { wd = true, cloth = true, set = true, acc = true }
				for i = #E.St.TABS, 1, -1 do
					local k = E.St.TABS[i][1]
					if kill[k] then table.remove(E.St.TABS, i) end
				end
				for k in pairs(kill) do
					local b = E.St.tabBtns[k]
					if b and b.Parent then pcall(function() b:Destroy() end) end
					E.St.tabBtns[k] = nil
				end
				if E.Cls22 then
					if E.Cls22.pane and E.Cls22.pane.Parent then E.Cls22.pane.Visible = false end
					if E.Cls22.clearClothes then pcall(E.Cls22.clearClothes) end
				end
				if E.Cls23 then
					if E.Cls23.clothPane and E.Cls23.clothPane.Parent then E.Cls23.clothPane.Visible = false end
					if E.Cls23.setPane and E.Cls23.setPane.Parent then E.Cls23.setPane.Visible = false end
					E.Cls23.fetched = true
				end
			end

			P.addTabs = function()
				if not E.St.win or not E.St.win.Parent then return end
				P.dropOld()
				E.St.TABS = E.St.TABS or {}
				local has = false
				for _, t in ipairs(E.St.TABS) do
					if t[1] == "style" then
						t[2] = "Style"
						t[3] = 54
						has = true
					end
				end
				if not has then table.insert(E.St.TABS, { "style", "Style", 54 }) end
				local btn = E.St.tabBtns["style"]
				if not btn then
					local tmpl = E.St.tabBtns["body"]
					local stripF = tmpl and tmpl.Parent
					if stripF then
						btn = Instance.new("TextButton")
						btn.Size = UDim2.new(0, 54, 1, 0)
						btn.Text = "Style"
						btn.TextSize = 10
						btn.Parent = stripF
						styleVibrantBtn(btn, Color3.fromRGB(0, 185, 255), Color3.fromRGB(95, 85, 255), 11)
						btn.MouseButton1Click:Connect(function() E.St.show("style") end)
						E.St.tabBtns["style"] = btn
					end
				end
				if btn then
					btn.Text = "Style"
					btn.TextSize = 10
				end
				P.buildPane()
			end

			local rawBuild = E.St.build
			E.St.build = function()
				rawBuild()
				P.addTabs()
			end

			local rawShow = E.St.show
			E.St.show = function(tab)
				rawShow(tab)
				if P.pane then P.pane.Visible = (tab == "style") end
				if tab == "style" then
					P.addTabs()
					P.setPage(P.page)
					if E.Cls24 and E.Cls24.pane then E.Cls24.pane.Visible = false end
					if E.Cls22 and E.Cls22.pane then E.Cls22.pane.Visible = false end
					if E.Cls23 and E.Cls23.clothPane then E.Cls23.clothPane.Visible = false end
					if E.Cls23 and E.Cls23.setPane then E.Cls23.setPane.Visible = false end
					if E.Acc21 and E.Acc21.pane then E.Acc21.pane.Visible = false end
					if E.AccTab and E.AccTab.pane then E.AccTab.pane.Visible = false end
				end
			end

			local plr = me()
			if plr then
				plr.CharacterAdded:Connect(function()
					if not P.sticky then return end
					task.wait(1.5)
					pcall(P.reapply)
				end)
			end
			task.spawn(function()
				while true do
					task.wait(3)
					if P.sticky and (P.saved.Shirt or P.saved.Pants or P.saved.ShirtGraphic) then
						pcall(P.reapply)
					end
				end
			end)

			P.addTabs()
			P.showBar(false)
			say("Style is ready: Real clothes, 3D, Photo, Head, Set")
		end
	end, function(e)
		warn("[Style tab v25] failed: " .. tostring(e))
		if notify then pcall(notify, "Style tab error: " .. tostring(e)) end
	end)

end)

-- ===== STUDIO =====
-- =====================================================================
--  ZANZER STYLE STUDIO v43  -  one file, one "Studio" button, one "Style" tab
--  Pages: Clothes, 3D, Picture, Wardrobe, Acc Editor, Shader, Blocks,
--         Body, Settings, Tools, Explorer, Buffy
--  The original bundle engine runs hidden inside this file (nothing is downloaded).
-- =====================================================================
task.spawn(function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
if not player then return end
local playerGui = player:WaitForChild("PlayerGui", 30)
if not playerGui then return end

-- ---------- clean up an older copy (and the old Zanzer Modded gui) ----------
local genv = (getgenv and getgenv()) or _G
if genv.ZanzerStyle27 and genv.ZanzerStyle27.destroy then pcall(genv.ZanzerStyle27.destroy) end
local oldG = genv.RobStyle27
if oldG and oldG.destroy then pcall(oldG.destroy) end
for _, n in ipairs({ "ZanzerModdedGui", "ZanzerStyleGui27", "RobModdedGui", "RobStyleGui27" }) do
	local o = playerGui:FindFirstChild(n)
	if o then pcall(function() o:Destroy() end) end
end

local S = {
	alive = true, page = "real", cat = "Shirt", search = "", busy = false,
	saved = {}, savedAcc = {}, wornAcc = {}, shells = {}, pieces = {}, blocks = {},
	pic = nil, picSpec = nil, picTarget = nil, ward = {}, wardBtns = {},
	scale = 1, fit = 1, sticky = true, stack = false, safe = true,
	slots = {}, pscale = {}, pbase = {}, picOnPieces = false,
}
local conns = {}
local function conn(sig, fn)
	local c = sig:Connect(fn)
	conns[#conns + 1] = c
	return c
end

local gui = Instance.new("ScreenGui")
gui.Name = "ZanzerStyleGui27"
gui.ResetOnSpawn = false
gui.DisplayOrder = 2000
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

-- ---------- body helpers ----------
local function char() return player.Character end
local function hum()
	local c = player.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end
local function root()
	local c = player.Character
	return c and c:FindFirstChild("HumanoidRootPart")
end
local function find(names)
	local c = player.Character
	local out = {}
	if not c then return out end
	if type(names) == "string" then names = { names } end
	for _, n in ipairs(names) do
		local p = c:FindFirstChild(n)
		if p and p:IsA("BasePart") then out[#out + 1] = p end
	end
	return out
end

local UP = { "UpperTorso", "Torso" }
local LO = { "LowerTorso", "Torso" }
local AL = { "LeftUpperArm", "Left Arm" }
local AR = { "RightUpperArm", "Right Arm" }
local AL2 = { "LeftLowerArm" }
local AR2 = { "RightLowerArm" }
local LL = { "LeftUpperLeg", "Left Leg" }
local LR = { "RightUpperLeg", "Right Leg" }
local LL2 = { "LeftLowerLeg" }
local LR2 = { "RightLowerLeg" }
local FL = { "LeftFoot", "Left Leg" }
local FR = { "RightFoot", "Right Leg" }
local HL = { "LeftHand", "Left Arm" }
local HR = { "RightHand", "Right Arm" }
local HEAD = { "Head" }
local ALLBODY = { UP, LO, AL, AR, AL2, AR2, LL, LR, LL2, LR2, FL, FR, HL, HR, HEAD }

local function bodyParts()
	local out, seen = {}, {}
	for _, g in ipairs(ALLBODY) do
		for _, b in ipairs(find(g)) do
			if not seen[b] then
				seen[b] = true
				out[#out + 1] = b
			end
		end
	end
	return out
end

local function kill(o)
	if o then pcall(function() o:Destroy() end) end
end

-- ---------- UI toolkit ----------
local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end
local K = {
	blue = { rgb(0, 185, 255), rgb(95, 85, 255) },
	green = { rgb(45, 215, 155), rgb(0, 155, 235) },
	orange = { rgb(255, 125, 55), rgb(235, 55, 95) },
	red = { rgb(220, 50, 60), rgb(150, 30, 45) },
	grey = { rgb(64, 58, 82), rgb(44, 42, 60) },
	violet = { rgb(130, 70, 255), rgb(255, 65, 185) },
	gold = { rgb(255, 190, 40), rgb(255, 70, 120) },
}
local WHITE = rgb(255, 255, 255)

local function corner(o, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 6)
	c.Parent = o
	return c
end

local function styleBtn(b, k, ts)
	local c = K[k or "grey"] or K.grey
	b.BackgroundColor3 = rgb(42, 36, 78)
	b.TextColor3 = WHITE
	b.Font = Enum.Font.GothamBold
	b.TextSize = ts or 10
	b.BorderSizePixel = 0
	b.AutoButtonColor = true
	corner(b, 7)
	local st = Instance.new("UIStroke")
	st.Color = rgb(220, 190, 255)
	st.Transparency = 0.45
	st.Thickness = 1.1
	st.Parent = b
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new(c[1], c[2])
	g.Rotation = 18
	g.Parent = b
	local sc = Instance.new("UIScale")
	sc.Parent = b
	local TSv = game:GetService("TweenService")
	local function to(v, t)
		pcall(function() TSv:Create(sc, TweenInfo.new(t or 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = v }):Play() end)
	end
	local hover = false
	b.MouseEnter:Connect(function() hover = true to(1.06) end)
	b.MouseLeave:Connect(function() hover = false to(1) end)
	b.MouseButton1Down:Connect(function() to(0.93, 0.07) end)
	b.MouseButton1Up:Connect(function() to(hover and 1.06 or 1, 0.1) end)
	local now = os.clock()
	S.anim = S.anim or { t0 = 0, n = 0 }
	if now - S.anim.t0 > 0.12 then S.anim.t0 = now S.anim.n = 0 end
	S.anim.n = S.anim.n + 1
	if S.anim.n <= 36 then
		sc.Scale = 0.82
		to(1, 0.22)
	end
	return b
end

local function setOn(b, on)
	if not b or not b.Parent then return end
	local st = b:FindFirstChildOfClass("UIStroke")
	if st then
		st.Color = on and rgb(120, 255, 170) or rgb(220, 190, 255)
		st.Thickness = on and 2.4 or 1.1
		st.Transparency = on and 0 or 0.45
	end
end

-- red edges and a red top tab for every big window
local function redSkin(dlg)
	local st = Instance.new("UIStroke")
	st.Color = rgb(235, 38, 48)
	st.Thickness = 2
	st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	st.Parent = dlg
	for _, side in ipairs({ 0, 1 }) do
		local strip = Instance.new("Frame")
		strip.Size = UDim2.new(0, 4, 1, 0)
		strip.Position = UDim2.new(side, side == 1 and -4 or 0, 0, 0)
		strip.BorderSizePixel = 0
		strip.BackgroundColor3 = rgb(235, 38, 48)
		strip.ZIndex = 3
		strip.Parent = dlg
		local g = Instance.new("UIGradient")
		g.Rotation = 90
		g.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.65), NumberSequenceKeypoint.new(1, 0.1),
		})
		g.Parent = strip
	end
	local tab = Instance.new("Frame")
	tab.Size = UDim2.new(1, 0, 0, 3)
	tab.BorderSizePixel = 0
	tab.BackgroundColor3 = rgb(235, 38, 48)
	tab.ZIndex = 3
	tab.Parent = dlg
end

local function navStyle(b, on)
	local g = b:FindFirstChildOfClass("UIGradient")
	local st = b:FindFirstChildOfClass("UIStroke")
	if g then
		g.Color = on and ColorSequence.new(rgb(255, 60, 70), rgb(190, 25, 40)) or ColorSequence.new(rgb(110, 24, 32), rgb(62, 16, 24))
	end
	if st then
		st.Color = on and rgb(255, 170, 175) or rgb(235, 60, 70)
		st.Thickness = on and 2.2 or 1
		st.Transparency = on and 0 or 0.35
	end
end

local function btn(parent, text, w, k, fn, h, ts)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, w, 0, h or 24)
	b.Text = text
	b.Parent = parent
	styleBtn(b, k, ts)
	if fn then
		b.MouseButton1Click:Connect(function()
			local ok, err = pcall(fn)
			if not ok then warn("[Studio] " .. tostring(err)) end
		end)
	end
	return b
end

local function tbox(parent, w, ph, default)
	local b = Instance.new("TextBox")
	b.Size = UDim2.new(0, w, 0, 24)
	b.BackgroundColor3 = rgb(40, 40, 46)
	b.BorderSizePixel = 0
	b.Text = default and tostring(default) or ""
	b.PlaceholderText = ph or ""
	b.PlaceholderColor3 = rgb(150, 150, 160)
	b.TextColor3 = WHITE
	b.Font = Enum.Font.Gotham
	b.TextSize = 11
	b.ClearTextOnFocus = false
	b.Parent = parent
	corner(b, 6)
	return b
end

local function num(box, default)
	local n = tonumber(box and box.Text)
	if n == nil then return default end
	return n
end

local function ilbl(parent, text, w, ts, color)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(0, w or 60, 0, 24)
	l.BackgroundTransparency = 1
	l.Text = text
	l.TextColor3 = color or rgb(210, 210, 225)
	l.Font = Enum.Font.GothamBold
	l.TextSize = ts or 10
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = parent
	return l
end

local function lbl(parent, text, color, ts)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, -10, 0, 0)
	l.AutomaticSize = Enum.AutomaticSize.Y
	l.BackgroundTransparency = 1
	l.Text = text
	l.TextWrapped = true
	l.TextColor3 = color or rgb(170, 170, 190)
	l.Font = Enum.Font.Gotham
	l.TextSize = ts or 10
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextYAlignment = Enum.TextYAlignment.Top
	l.Parent = parent
	return l
end

local function row(page, h)
	local f = Instance.new("Frame")
	f.BackgroundTransparency = 1
	f.Size = UDim2.new(1, -10, 0, h or 24)
	f.AutomaticSize = Enum.AutomaticSize.Y
	f.Parent = page
	local l = Instance.new("UIListLayout")
	l.FillDirection = Enum.FillDirection.Horizontal
	l.Padding = UDim.new(0, 4)
	l.SortOrder = Enum.SortOrder.LayoutOrder
	pcall(function() l.Wraps = true end)
	l.Parent = f
	return f
end

local function toggle(parent, text, w, get, set)
	local b
	local function paint()
		b.Text = text .. (get() and ": ON" or ": OFF")
		setOn(b, get())
	end
	b = btn(parent, text, w, "grey", function()
		set(not get())
		paint()
	end)
	paint()
	return b
end

local function cycle(parent, w, list, get, set)
	local b
	local function paint() b.Text = tostring(list[get()] or list[1]) end
	b = btn(parent, "", w, "grey", function()
		local i = get() % #list + 1
		set(i)
		paint()
	end)
	paint()
	return b
end

local function newPage()
	local sf = Instance.new("ScrollingFrame")
	sf.Size = UDim2.new(1, 0, 1, 0)
	sf.BackgroundTransparency = 1
	sf.BorderSizePixel = 0
	sf.ScrollBarThickness = 4
	sf.CanvasSize = UDim2.new(0, 0, 0, 0)
	sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
	sf.Visible = false
	local l = Instance.new("UIListLayout")
	l.Padding = UDim.new(0, 5)
	l.SortOrder = Enum.SortOrder.LayoutOrder
	l.Parent = sf
	local p = Instance.new("UIPadding")
	p.PaddingLeft = UDim.new(0, 3)
	p.PaddingTop = UDim.new(0, 3)
	p.PaddingBottom = UDim.new(0, 10)
	p.Parent = sf
	return sf
end

local function clearGui(parent)
	if not parent then return end
	for _, c in ipairs(parent:GetChildren()) do
		if c:IsA("GuiObject") then kill(c) end
	end
end

local function gridBox(parent, cw, ch)
	local f = Instance.new("Frame")
	f.BackgroundTransparency = 1
	f.Size = UDim2.new(1, -10, 0, 0)
	f.AutomaticSize = Enum.AutomaticSize.Y
	f.Parent = parent
	local g = Instance.new("UIGridLayout")
	g.CellSize = UDim2.new(0, cw, 0, ch)
	g.CellPadding = UDim2.new(0, 5, 0, 5)
	g.SortOrder = Enum.SortOrder.LayoutOrder
	g.Parent = f
	return f
end

local function draggable(handle, target, onTap)
	local dragging, moved = false, false
	local dragStart, startPos
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			moved = false
			dragStart = input.Position
			startPos = target.Position
		end
	end)
	conn(UIS.InputChanged, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - dragStart
			if d.Magnitude > 6 then moved = true end
			if moved then
				target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end
	end)
	conn(UIS.InputEnded, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
			dragging = false
			if not moved and onTap then onTap() end
		end
	end)
end

local function say(t)
	t = tostring(t)
	if S.status and S.status.Parent then
		S.status.Text = t
		S.status.TextTransparency = 0.7
		pcall(function() game:GetService("TweenService"):Create(S.status, TweenInfo.new(0.25), { TextTransparency = 0 }):Play() end)
	end
end

local function parseColor(txt, default)
	txt = tostring(txt or ""):gsub("%s+", "")
	if txt == "" then return default end
	local hex = txt:match("^#?(%x%x%x%x%x%x)$")
	if hex then
		return Color3.fromRGB(tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16))
	end
	local r, g, b = txt:match("^(%d+),(%d+),(%d+)$")
	if r then
		return Color3.fromRGB(math.min(255, tonumber(r)), math.min(255, tonumber(g)), math.min(255, tonumber(b)))
	end
	return default
end

-- =====================================================================
--  PICTURES: files from your phone, web images, picture numbers
-- =====================================================================
local getAsset = getcustomasset or getsynasset

local function fileToAsset(path)
	if not getAsset then return nil, "this executor has no getcustomasset" end
	local ok, a = pcall(getAsset, path)
	if ok and a then return a end
	if readfile and writefile then
		local okr, data = pcall(readfile, path)
		if okr and data and #data > 16 then
			local ext = string.lower(string.match(path, "%.(%w+)$") or "png")
			local fname = "ZanzerImg_" .. tostring(#data) .. "_" .. tostring(#path) .. "." .. ext
			if pcall(writefile, fname, data) then
				local ok2, a2 = pcall(getAsset, fname)
				if ok2 and a2 then return a2 end
			end
		end
	end
	return nil, "could not open " .. tostring(path)
end

local function scanImages(extraRoot)
	local found, seen = {}, {}
	local lf = listfiles
	if not lf then return found, "this executor has no listfiles" end
	local roots = {
		"", ".", "images", "Images", "Pictures", "pictures", "Photos", "photos", "Download", "Downloads",
		"/storage/emulated/0/WhatsApp/Media/WhatsApp Images", "/storage/emulated/0/Pictures/Telegram",
		"/storage/emulated/0/Download/Telegram", "/storage/emulated/0/Pictures/Screenshots",
		"../../../DCIM/Camera", "../../../DCIM", "../../../Pictures", "../../../Download",
		"DCIM", "Camera", "Screenshots", "Delta", "Workspace",
		"/storage/emulated/0/Pictures", "/storage/emulated/0/DCIM/Camera", "/storage/emulated/0/DCIM",
		"/storage/emulated/0/Download", "/storage/emulated/0/Pictures/Screenshots",
		"/storage/emulated/0/Delta/Workspace", "/storage/emulated/0/Delta", "/storage/emulated/0/Codex/Workspace",
		"/storage/emulated/0/Arceus x/Workspace", "/storage/emulated/0/Hydrogen/Workspace",
		"/storage/emulated/0/Fluxus/Workspace", "/storage/emulated/0/DCIM/Screenshots",
		"/sdcard/Pictures", "/sdcard/DCIM/Camera", "/sdcard/DCIM", "/sdcard/Download",
		"../../DCIM/Camera", "../../DCIM/Screenshots", "../../DCIM", "../../Pictures", "../../Download",
		"../DCIM/Camera", "../Pictures", "../Download", "../../Delta/Workspace",
		"/storage/emulated/0/Pictures/Instagram", "/storage/emulated/0/Pictures/Messenger", "/storage/emulated/0/Pictures/Snapchat",
		"/storage/emulated/0/Android/media/com.whatsapp/WhatsApp/Media/WhatsApp Images",
		"/storage/emulated/0/Movies", "/storage/emulated/0/Documents", "/storage/emulated/0/Snapchat",
	}
	if extraRoot and extraRoot ~= "" then table.insert(roots, 1, extraRoot) end
	local function isImg(p)
		local e = string.lower(string.match(p, "%.(%w+)$") or "")
		return e == "png" or e == "jpg" or e == "jpeg" or e == "bmp" or e == "webp"
	end
	local function scan(r, depth)
		local ok, list = pcall(lf, r)
		if not ok or type(list) ~= "table" then return end
		for _, p in ipairs(list) do
			if type(p) == "string" then
				if isImg(p) then
					if not seen[p] and #found < 1500 then
						seen[p] = true
						found[#found + 1] = p
					end
				elseif depth < 5 and isfolder then
					local low = string.lower(p)
					if not (low:find("/android/data", 1, true) or low:find("/android/obb", 1, true) or low:find("/.thumbnails", 1, true)) then
						local okf, isf = pcall(isfolder, p)
						if okf and isf then scan(p, depth + 1) end
					end
				end
			end
		end
	end
	for _, r in ipairs(roots) do scan(r, 0) end
	table.sort(found, function(x, y) return x > y end)
	return found, nil
end

-- ---------- web (search + download) ----------
local WEB_UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36"
local webCache = {}

local function webGet(url, extra)
	local reqFn = request or http_request or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request)
	if type(reqFn) == "function" then
		local hdr = {
			["User-Agent"] = WEB_UA,
			["Accept"] = "image/avif,image/webp,image/apng,image/*,text/html,application/xhtml+xml,*/*;q=0.8",
			["Accept-Language"] = "en-US,en;q=0.9",
		}
		if extra then for k, v in pairs(extra) do hdr[k] = v end end
		local ok, r = pcall(reqFn, { Url = url, Method = "GET", Headers = hdr })
		if ok and type(r) == "table" then
			local body = r.Body or r.body
			local status = r.StatusCode or r.Status or r.status_code
			if type(body) == "string" and #body > 0 and (not status or tonumber(status) == 200) and r.Success ~= false then
				return body
			end
		end
	end
	local body
	pcall(function() body = game:HttpGet(url) end)
	if type(body) == "string" and #body > 0 then return body end
	return nil
end

local function hash(s)
	local h = 5381
	for i = 1, #s do h = (h * 33 + string.byte(s, i)) % 4294967296 end
	return tostring(h)
end

local function unesc(s)
	s = string.gsub(s, "&quot;", '"')
	s = string.gsub(s, "&#39;", "'")
	s = string.gsub(s, "&lt;", "<")
	s = string.gsub(s, "&gt;", ">")
	s = string.gsub(s, "&amp;", "&")
	s = string.gsub(s, "\\/", "/")
	return s
end

-- Safe search ON = strict filters. OFF = filters removed.
local function webSearch(q, offset)
	local enc = HttpService:UrlEncode(q or "")
	local off = tonumber(offset) or 0
	local out, seen = {}, {}
	local safeG = S.safe and "&safe=active" or "&safe=off"
	local safeB = S.safe and "&adlt=strict" or "&adlt=off"
	local safeD = S.safe and "&kp=1" or "&kp=-2"
	local mature = S.safe and "false" or "true"

	local function dec(v)
		if not v then return nil end
		v = unesc(v)
		v = string.gsub(v, "\\u0026", "&")
		v = string.gsub(v, "\\u003d", "=")
		v = string.gsub(v, "\\u003f", "?")
		v = string.gsub(v, "\\u003a", ":")
		v = string.gsub(v, "\\u002f", "/")
		v = string.gsub(v, "^%s+", "")
		v = string.gsub(v, "%s+$", "")
		return v
	end
	local function push(full, thumb, title)
		full, thumb = dec(full), dec(thumb or full)
		local key = full or thumb
		if key and string.match(key, "^https?://") and not seen[key] then
			seen[key] = true
			out[#out + 1] = { full = full, thumb = thumb or full, title = dec(title) or "Image" }
		end
	end

	local g = webGet("https://www.google.com/search?tbm=isch&q=" .. enc .. safeG .. "&ijn=" .. tostring(math.floor(off / 100)), {
		["Referer"] = "https://www.google.com/",
		["Accept"] = "text/html,application/xhtml+xml,*/*;q=0.8",
	})
	if g then
		g = string.gsub(g, "&quot;", '"')
		g = string.gsub(g, "&#x3d;", "=")
		local originals, thumbs, titles = {}, {}, {}
		for v in string.gmatch(g, '"ou"%s*:%s*"(.-)"') do originals[#originals + 1] = dec(v) end
		for v in string.gmatch(g, '"tu"%s*:%s*"(.-)"') do thumbs[#thumbs + 1] = dec(v) end
		for v in string.gmatch(g, '"pt"%s*:%s*"(.-)"') do titles[#titles + 1] = dec(v) end
		for i, full in ipairs(originals) do
			if string.match(full or "", "^https?://") then push(full, thumbs[i] or full, titles[i] or "Google") end
		end
	end

	if #out == 0 then
		local body = webGet("https://www.bing.com/images/async?q=" .. enc .. "&first=" .. tostring(off) .. "&count=35" .. safeB .. "&mmasync=1", {
			["Referer"] = "https://www.bing.com/images/search?q=" .. enc,
			["Accept"] = "text/html,application/xhtml+xml,*/*;q=0.8",
		})
		if body then
			for m in string.gmatch(body, "m=[\"'](.-)[\"']") do
				local d = string.gsub(m, "&quot;", '"')
				local full = string.match(d, '"murl"%s*:%s*"(.-)"')
				local thumb = string.match(d, '"turl"%s*:%s*"(.-)"')
				local title = string.match(d, '"t"%s*:%s*"(.-)"')
				if full or thumb then push(full, thumb or full, title or "Bing") end
			end
		end
	end

	if #out == 0 then
		local init = webGet("https://duckduckgo.com/?q=" .. enc .. "&iax=images&ia=images" .. safeD)
		local vqd = init and (string.match(init, 'vqd="([^"]+)"') or string.match(init, "vqd=([%w%-_]+)"))
		if vqd then
			local jb = webGet("https://duckduckgo.com/i.js?l=us-en&o=json&q=" .. enc .. "&vqd=" .. HttpService:UrlEncode(vqd) .. "&f=,,,,,&p=" .. (S.safe and "1" or "-1") .. "&s=" .. tostring(off), { ["Referer"] = "https://duckduckgo.com/" })
			if jb then
				local ok, data = pcall(function() return HttpService:JSONDecode(jb) end)
				if ok and data and data.results then
					for _, r in ipairs(data.results) do push(r.image, r.thumbnail or r.image, r.title) end
				end
			end
		end
	end

	if #out == 0 then
		local page = math.floor(off / 30) + 1
		local b2 = webGet("https://api.openverse.org/v1/images/?q=" .. enc .. "&mature=" .. mature .. "&page_size=30&page=" .. tostring(page))
		if b2 then
			local ok, data = pcall(function() return HttpService:JSONDecode(b2) end)
			if ok and data and data.results then
				for _, r in ipairs(data.results) do push(r.url, r.thumbnail or r.url, r.title) end
			end
		end
	end
	return out
end

local function webToAsset(url)
	if type(url) ~= "string" or not string.match(url, "^https?://") then return nil, "not an image link" end
	if webCache[url] then return webCache[url] end
	if type(getAsset) ~= "function" or type(writefile) ~= "function" then
		return nil, "this executor needs getcustomasset and writefile"
	end
	local origin = string.match(url, "^(https?://[^/]+)")
	local data = webGet(url, origin and { ["Referer"] = origin .. "/", ["Accept"] = "image/*,*/*;q=0.8" } or nil)
	local function kind(bytes)
		if type(bytes) ~= "string" or #bytes < 64 then return nil end
		local b1, b2, b3, b4 = string.byte(bytes, 1, 4)
		if b1 == 137 and b2 == 80 and b3 == 78 and b4 == 71 then return "png" end
		if b1 == 255 and b2 == 216 then return "jpg" end
		return nil
	end
	local ext = kind(data)
	if not ext then
		data = webGet("https://wsrv.nl/?url=" .. HttpService:UrlEncode(url) .. "&output=png", { ["Referer"] = "https://wsrv.nl/", ["Accept"] = "image/png,*/*;q=0.8" })
		ext = kind(data)
	end
	if not ext then return nil, "download failed or not a png/jpg" end
	local fname = "ZanzerWeb_" .. hash(url) .. "." .. ext
	if not pcall(writefile, fname, data) then return nil, "writefile is blocked" end
	local ok, asset = pcall(getAsset, fname)
	if ok and asset then
		webCache[url] = asset
		return asset
	end
	return nil, "could not make a local image"
end

-- spec -> asset.  spec looks like "file:NAME.png", "web:https://...", "id:12345"
local function resolveSpec(spec)
	spec = tostring(spec or "")
	local kind, rest = spec:match("^(%a+):(.+)$")
	if kind == "id" then return "rbxassetid://" .. rest end
	if kind == "file" then return fileToAsset(rest) end
	if kind == "web" then return webToAsset(rest) end
	return nil, "unknown picture"
end

local function makeSpec(txt)
	txt = tostring(txt or ""):gsub("^%s+", ""):gsub("%s+$", "")
	if txt == "" then return nil end
	if txt:match("^%d+$") then return "id:" .. txt end
	if txt:match("^rbxassetid://%d+$") then return "id:" .. txt:match("(%d+)") end
	if txt:match("^https?://") then return "web:" .. txt end
	return "file:" .. txt
end

-- ---------- wardrobe (saved pictures) ----------
local WARD_FILE = "ZanzerWardrobe27.txt"
pcall(function()
	local o = "RobWardrobe27.txt"
	if isfile and readfile and writefile and isfile(o) and not isfile(WARD_FILE) then writefile(WARD_FILE, readfile(o)) end
end)
local function saveWard()
	if type(writefile) ~= "function" then return end
	pcall(writefile, WARD_FILE, table.concat(S.ward, "\n"))
end
local function loadWard()
	if type(readfile) ~= "function" then return end
	local ok, txt = pcall(readfile, WARD_FILE)
	if not ok or type(txt) ~= "string" then return end
	for line in string.gmatch(txt, "[^\r\n]+") do
		if line:match("^%a+:") then S.ward[#S.ward + 1] = line end
	end
end
loadWard()

local function wardHas(spec)
	for _, s in ipairs(S.ward) do
		if s == spec then return true end
	end
	return false
end

-- sets the current picture (runs the download in the background)
local function usePicture(spec, quiet)
	if not spec then return end
	task.spawn(function()
		say("Loading picture...")
		local asset, err = resolveSpec(spec)
		if not asset then
			say("Picture: " .. tostring(err))
			return
		end
		S.pic, S.picSpec = asset, spec
		if not wardHas(spec) then
			S.ward[#S.ward + 1] = spec
			saveWard()
		end
		if S.onPicture then pcall(S.onPicture) end
		if S.onPictureExtra then pcall(S.onPictureExtra) end
		if not quiet then say("Picture is ready. Pick what to put it on.") end
	end)
end

-- ---------- picture browser dialog ----------
local function openFiles(onPick)
	local old = gui:FindFirstChild("ZanzerFiles27")
	if old then kill(old) end
	local cam = Workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
	local W, H = 440, 330
	local dlg = Instance.new("Frame")
	dlg.Name = "ZanzerFiles27"
	dlg.Size = UDim2.new(0, W, 0, H)
	dlg.BackgroundColor3 = rgb(28, 28, 32)
	dlg.BorderSizePixel = 0
	dlg.Active = true
	dlg.ZIndex = 210
	dlg.Parent = gui
	corner(dlg, 10)
	local sc = Instance.new("UIScale")
	sc.Scale = math.clamp(math.min((vs.X - 16) / W, (vs.Y - 16) / H), 0.4, 1)
	sc.Parent = dlg
	dlg.Position = UDim2.new(0, math.max(4, (vs.X - W * sc.Scale) / 2), 0, math.max(4, (vs.Y - H * sc.Scale) / 2))

	local tbar = Instance.new("Frame")
	tbar.Size = UDim2.new(1, -60, 0, 36)
	tbar.BackgroundTransparency = 1
	tbar.Parent = dlg
	draggable(tbar, dlg, nil)
	local t = ilbl(tbar, "Pick a picture (png / jpg)", 200, 14, WHITE)
	t.Position = UDim2.new(0, 12, 0, 6)
	local xb = btn(dlg, "X", 40, "red", function() kill(dlg) end, 26, 13)
	xb.Position = UDim2.new(1, -48, 0, 5)

	local status = Instance.new("TextLabel")
	status.BackgroundTransparency = 1
	status.Position = UDim2.new(0, 12, 0, 38)
	status.Size = UDim2.new(1, -130, 0, 30)
	status.TextWrapped = true
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.TextYAlignment = Enum.TextYAlignment.Top
	status.TextColor3 = rgb(190, 190, 205)
	status.Font = Enum.Font.Gotham
	status.TextSize = 9
	status.Text = "Looking for pictures..."
	status.Parent = dlg

	local refreshFn
	local nameBox = tbox(dlg, W - 130, "type a file name (me.png) or a FOLDER path to scan it", "")
	nameBox.Position = UDim2.new(0, 12, 0, 70)
	local useBtn = btn(dlg, "Use name", 90, "green", function()
		local nm = nameBox.Text
		if nm == "" then return end
		local okF, isF = false, false
		if type(isfolder) == "function" then okF, isF = pcall(isfolder, nm) end
		if okF and isF then
			S.extraRoot = nm
			if refreshFn then refreshFn() end
			return
		end
		task.spawn(function()
			local asset, e = fileToAsset(nm)
			if asset then
				onPick("file:" .. nm)
				kill(dlg)
			else
				status.Text = tostring(e)
			end
		end)
	end)
	useBtn.Position = UDim2.new(1, -102, 0, 70)

	local grid = Instance.new("ScrollingFrame")
	grid.Position = UDim2.new(0, 10, 0, 100)
	grid.Size = UDim2.new(1, -20, 1, -110)
	grid.BackgroundColor3 = rgb(20, 20, 24)
	grid.BorderSizePixel = 0
	grid.ScrollBarThickness = 4
	grid.CanvasSize = UDim2.new(0, 0, 0, 0)
	grid.AutomaticCanvasSize = Enum.AutomaticSize.Y
	grid.Parent = dlg
	corner(grid, 6)
	local gl = Instance.new("UIGridLayout")
	gl.CellSize = UDim2.new(0, 92, 0, 108)
	gl.CellPadding = UDim2.new(0, 6, 0, 6)
	gl.Parent = grid
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 6)
	pad.PaddingTop = UDim.new(0, 6)
	pad.Parent = grid

	local alive, gen = true, 0
	dlg.Destroying:Connect(function() alive = false end)
	local function refresh()
		gen = gen + 1
		local my = gen
		clearGui(grid)
		status.Text = "Looking for pictures..."
		task.spawn(function()
			local files, err = scanImages(S.extraRoot)
			if not alive or my ~= gen then return end
			if err then
				status.Text = "Can't list files: " .. tostring(err) .. ". Type a file name below."
				return
			end
			if #files == 0 then
				status.Text = "No png/jpg found. Copy pictures into your executor Workspace folder, press Refresh, or type the file name below."
				return
			end
			status.Text = "Found " .. tostring(#files) .. " pictures. Tap one."
			local thumbs = {}
			for _, path in ipairs(files) do
				local card = Instance.new("TextButton")
				card.Text = ""
				card.Parent = grid
				styleBtn(card, "grey", 10)
				local th = Instance.new("ImageLabel")
				th.BackgroundTransparency = 1
				th.Position = UDim2.new(0, 4, 0, 4)
				th.Size = UDim2.new(1, -8, 0, 72)
				th.ScaleType = Enum.ScaleType.Fit
				th.Parent = card
				local l = Instance.new("TextLabel")
				l.BackgroundTransparency = 1
				l.Position = UDim2.new(0, 3, 0, 78)
				l.Size = UDim2.new(1, -6, 0, 28)
				l.Text = string.match(path, "([^/\\]+)$") or path
				l.TextColor3 = WHITE
				l.Font = Enum.Font.GothamBold
				l.TextSize = 9
				l.TextWrapped = true
				l.TextTruncate = Enum.TextTruncate.AtEnd
				l.Parent = card
				thumbs[#thumbs + 1] = { path = path, img = th }
				card.MouseButton1Click:Connect(function()
					task.spawn(function()
						local asset, e2 = fileToAsset(path)
						if asset then
							onPick("file:" .. path)
							if dlg.Parent then kill(dlg) end
						else
							status.Text = "Image: " .. tostring(e2)
						end
					end)
				end)
			end
			for i, th in ipairs(thumbs) do
				if not alive or my ~= gen then return end
				if i > 150 then break end
				local asset = fileToAsset(th.path)
				if asset and th.img.Parent then th.img.Image = asset end
				task.wait(0.03)
			end
		end)
	end
	refreshFn = refresh
	local rf = btn(dlg, "Refresh", 100, "blue", refresh, 24, 11)
	rf.Position = UDim2.new(1, -112, 0, 40)
	refresh()
end

-- =====================================================================
--  REAL ROBLOX CLOTHES + ACCESSORIES (loads the real item, like the avatar editor)
-- =====================================================================
local CLS = { Shirt = "Shirt", Pants = "Pants", TShirt = "ShirtGraphic" }
local CATS = {
	{ "Shirt", "Shirts" }, { "Pants", "Pants" }, { "TShirt", "T-Shirts" }, { "Hat", "Hats" },
	{ "HairAccessory", "Hair" }, { "FaceAccessory", "Face acc" }, { "NeckAccessory", "Neck" },
	{ "ShoulderAccessory", "Shoulder" }, { "FrontAccessory", "Front" }, { "BackAccessory", "Back" },
	{ "WaistAccessory", "Waist" }, { "Face", "Faces" },
	-- layered clothing (fits your body like in the avatar editor)
	{ "JacketAccessory", "Jackets" }, { "SweaterAccessory", "Sweaters" }, { "ShirtAccessory", "L. Shirts" },
	{ "TShirtAccessory", "L. Tees" }, { "PantsAccessory", "L. Pants" }, { "ShortsAccessory", "Shorts" },
	{ "DressSkirtAccessory", "Dresses" }, { "LeftShoeAccessory", "Left shoe" }, { "RightShoeAccessory", "Right shoe" },
	-- makeup and face details
	{ "Makeup", "Makeup" }, { "Lipstick", "Lipstick" }, { "Eyeshadow", "Eyeshadow" }, { "Blush", "Blush" },
	{ "Eyeliner", "Eyeliner" }, { "Freckles", "Freckles" }, { "EyebrowAccessory", "Brows" }, { "EyelashAccessory", "Lashes" },
}
S.layerMode = S.layerMode or "skin"
S.layered = {
	JacketAccessory = { "Jacket", 4 }, SweaterAccessory = { "Sweater", 3 }, ShirtAccessory = { "Shirt", 2 },
	TShirtAccessory = { "TShirt", 1 }, PantsAccessory = { "Pants", 2 }, ShortsAccessory = { "Shorts", 3 },
	DressSkirtAccessory = { "DressSkirt", 5 }, LeftShoeAccessory = { "LeftShoe", 1 }, RightShoeAccessory = { "RightShoe", 1 },
	EyebrowAccessory = { "Eyebrow", 1 }, EyelashAccessory = { "Eyelash", 1 },
}
S.makeup = { Makeup = "makeup", Lipstick = "lipstick", Eyeshadow = "eyeshadow", Blush = "blush", Eyeliner = "eyeliner", Freckles = "freckles" }
local function catLabel(key)
	for _, c in ipairs(CATS) do
		if c[1] == key then return c[2] end
	end
	return key
end
local function catIndex(key)
	for i, c in ipairs(CATS) do
		if c[1] == key then return i end
	end
	return 1
end

local function loadObjects(id)
	local objs
	local ok = pcall(function() objs = game:GetObjects("rbxassetid://" .. tostring(id)) end)
	if not ok or type(objs) ~= "table" or #objs == 0 then
		objs = nil
		pcall(function() objs = { game:GetService("InsertService"):LoadAsset(tonumber(id)) } end)
	end
	return objs
end

local function firstOf(objs, class)
	for _, o in ipairs(objs or {}) do
		if o:IsA(class) then return o end
		local d = o:FindFirstChildWhichIsA(class, true)
		if d then return d end
	end
	return nil
end

local function strip(cls)
	local c = char()
	if not c then return end
	for _, o in ipairs(c:GetChildren()) do
		if o.ClassName == cls then kill(o) end
	end
end

-- accessories are PINNED to the body every frame: they cannot fall, even if the game breaks the weld
do
	local pins = {}
	local pconn
	local function step()
		for i = #pins, 1, -1 do
			local e = pins[i]
			local h, w = e.h, e.w
			if not (h and h.Parent and w and w.Parent) then
				table.remove(pins, i)
			else
				local p0, p1 = w.Part0, w.Part1
				if p0 and p1 and p0.Parent and p1.Parent then
					if p1 == h then
						h.CFrame = p0.CFrame * w.C0 * w.C1:Inverse()
					elseif p0 == h then
						h.CFrame = p1.CFrame * w.C1 * w.C0:Inverse()
					end
				end
			end
		end
		if #pins == 0 and pconn then
			pconn:Disconnect()
			pconn = nil
		end
	end
	S.pinAcc = function(h, w)
		for _, e in ipairs(pins) do
			if e.h == h then e.w = w return end
		end
		pins[#pins + 1] = { h = h, w = w }
		if not pconn then pconn = RunService.RenderStepped:Connect(step) end
	end
end

S.ensureAccWeld = function(acc)
	local c = char()
	if not c or not acc then return false end
	local handle = acc:FindFirstChild("Handle")
	if not handle or not handle:IsA("BasePart") then return false end
	if acc:GetAttribute("ZanzerSkin") then return true end
	handle.CanCollide = false
	handle.CanTouch = false
	handle.Massless = true
	-- use the weld the game made, if there is one
	local w
	for _, d in ipairs(handle:GetChildren()) do
		if d:IsA("JointInstance") then
			local other = (d.Part0 == handle) and d.Part1 or d.Part0
			if other and other ~= handle and other:IsDescendantOf(c) and not other:IsDescendantOf(acc) then w = d break end
		end
	end
	-- otherwise make our own (matching attachment on the body, or the head)
	if not w then
		local hAtt, cAtt, cPart
		for _, a in ipairs(handle:GetChildren()) do
			if a:IsA("Attachment") then
				for _, p in ipairs(c:GetChildren()) do
					if p:IsA("BasePart") then
						local m = p:FindFirstChild(a.Name)
						if m and m:IsA("Attachment") then hAtt, cAtt, cPart = a, m, p break end
					end
				end
				if hAtt then break end
			end
		end
		w = Instance.new("Weld")
		w.Name = "AccessoryWeld"
		if hAtt then
			w.Part0, w.Part1 = cPart, handle
			w.C0, w.C1 = cAtt.CFrame, hAtt.CFrame
		elseif handle:FindFirstChildWhichIsA("WrapLayer") then
			local base = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso")
			if not base then w:Destroy() return false end
			w.Part0, w.Part1 = base, handle
			w.C0, w.C1 = CFrame.new(), CFrame.new()
		else
			local head = c:FindFirstChild("Head")
			if not head then w:Destroy() return false end
			local ap = CFrame.new()
			pcall(function() ap = acc.AttachmentPoint end)
			w.Part0, w.Part1 = head, handle
			w.C0, w.C1 = CFrame.new(0, head.Size.Y / 2, 0), ap
		end
		w.Parent = handle
	end
	-- the weld only tells us WHERE it goes; the pin moves it, so physics can never drop it
	pcall(function() w.Enabled = false end)
	handle.Anchored = true
	S.pinAcc(handle, w)
	return true
end

-- number only; the item must be a catalog number from roblox.com
local function wearReal(cat, id, quiet, asTemplate)
	local c = char()
	if not c then say("Wait for your body, then press again.") return false end
	id = tostring(id or ""):match("(%d+)")
	if not id then say("Type the item number from roblox.com first.") return false end
	local h = hum()
	local cls = CLS[cat]

	-- clothes ---------------------------------------------------------
	if cls then
		local made
		if not asTemplate then
			local inst = firstOf(loadObjects(id), cls)
			if inst then
				strip(cls)
				made = inst
				made.Parent = c
			end
		end
		if not made and not asTemplate and h then
			-- second way: the avatar description (same as the avatar editor)
			local ok = pcall(function()
				local d = h:GetAppliedDescription()
				if cat == "Shirt" then d.Shirt = tonumber(id) end
				if cat == "Pants" then d.Pants = tonumber(id) end
				if cat == "TShirt" then d.GraphicTShirt = tonumber(id) end
				h:ApplyDescription(d)
			end)
			if ok then made = true end
		end
		if not made then
			-- last way: the number is the picture (template) itself
			strip(cls)
			local ok = pcall(function()
				local it = Instance.new(cls)
				local url = "rbxassetid://" .. id
				if cls == "Shirt" then it.ShirtTemplate = url end
				if cls == "Pants" then it.PantsTemplate = url end
				if cls == "ShirtGraphic" then it.Graphic = url end
				it.Parent = c
				made = it
			end)
			if not ok then say("That number did not load. Try another one.") return false end
		end
		S.saved[cat] = { id = id, tpl = asTemplate and true or false }
		if not quiet then
			task.delay(0.8, function()
				local cc = char()
				local has = false
				if cc then
					for _, o in ipairs(cc:GetChildren()) do
						if o.ClassName == cls then has = true end
					end
				end
				if has then
					say(catLabel(cat) .. " is on your body.")
				else
					say("The game removed it. Keep 'Keep after respawn' ON in Settings and press again.")
				end
			end)
		end
		return true
	end

	-- face -------------------------------------------------------------
	if cat == "Face" then
		local head = c:FindFirstChild("Head")
		local dec = firstOf(loadObjects(id), "Decal")
		if not head or not dec then say("That face did not load.") return false end
		for _, o in ipairs(head:GetChildren()) do
			if o:IsA("Decal") then kill(o) end
		end
		dec.Parent = head
		S.savedAcc.Face = id
		if not quiet then say("Face is on.") end
		return true
	end

	-- accessories -------------------------------------------------------
	if S.layered[cat] or S.makeup[cat] then
		S.layerMode = S.layerMode or "skin"
		if S.layerMode == "auto" then
			if S.layerWear(cat, id, quiet) then
				if not quiet then say(catLabel(cat) .. " sent to the avatar system.") end
				return true
			end
			if not quiet then say("Avatar system said no (" .. tostring(S.layerErr) .. "). Fitting it myself.") end
		end
		local accL = firstOf(loadObjects(id), "Accoutrement")
		if not accL then say("That item did not load. Check the number.") return false end
		for _, a in ipairs(S.wornAcc) do
			if a.cat == cat and a.obj and a.obj.Parent then kill(a.obj) end
		end
		local oldPin = S.layerPins[cat]
		if oldPin and oldPin.acc then
			pcall(function() oldPin.acc:Destroy() end)
			S.layerPins[cat] = nil
		end
		local placed
		if S.layerMode == "manual" then
			accL.Parent = c
			placed = S.layerPin(accL, cat)
		else
			placed = S.layerSkin(accL, cat)
		end
		if not placed then
			pcall(function() accL:Destroy() end)
			say("Could not attach it to your body.")
			return false
		end
		S.wornAcc[#S.wornAcc + 1] = { cat = cat, id = id, obj = accL }
		S.savedAcc[cat] = id
		if not quiet then
			if S.layerMode == "manual" then
				say(catLabel(cat) .. " is on (raw shape, placed by hand). Use the arrows to line it up.")
			else
				say(catLabel(cat) .. " is on and set to bend around your body.")
			end
		end
		return true
	end
	local acc = firstOf(loadObjects(id), "Accoutrement")
	if not acc then say("That accessory did not load. Check the number.") return false end
	if not S.stack then
		for _, a in ipairs(S.wornAcc) do
			if a.cat == cat and a.obj and a.obj.Parent then kill(a.obj) end
		end
	end
	local okAdd = false
	if h then okAdd = pcall(function() h:AddAccessory(acc) end) end
	if not okAdd then acc.Parent = c end
	local layered = acc:FindFirstChildWhichIsA("WrapLayer", true) ~= nil
	if layered and h and h.RigType ~= Enum.HumanoidRigType.R15 then
		say("Layered clothing and makeup need an R15 body.")
	end
	S.ensureAccWeld(acc)
	task.delay(0.35, function() S.ensureAccWeld(acc) end)
	S.wornAcc[#S.wornAcc + 1] = { cat = cat, id = id, obj = acc }
	S.savedAcc[cat] = id
	if not quiet then say(catLabel(cat) .. " is on.") end
	return true
end

local function takeOffClothes()
	strip("Shirt")
	strip("Pants")
	strip("ShirtGraphic")
	S.saved = {}
end

local function takeOffAcc()
	for _, a in ipairs(S.wornAcc) do kill(a.obj) end
	S.wornAcc = {}
	S.savedAcc = {}
end

local function whatIsOn()
	local c = char()
	if not c then say("No body yet.") return end
	local lines = {}
	for _, o in ipairs(c:GetChildren()) do
		if o.ClassName == "Shirt" then lines[#lines + 1] = "Shirt" end
		if o.ClassName == "Pants" then lines[#lines + 1] = "Pants" end
		if o.ClassName == "ShirtGraphic" then lines[#lines + 1] = "T-shirt" end
		if o:IsA("Accoutrement") then lines[#lines + 1] = o.Name end
	end
	if #lines == 0 then say("Nothing from this tool on your body now.") else say(table.concat(lines, " | ")) end
end

-- ---------- catalog search (real Roblox items) ----------
-- one pager object per grid (clothes / bundles / gear)
local function newPager()
	local pg = { busy = false, pages = nil, gen = 0 }
	function pg.cards(items, onPick)
		for _, item in ipairs(items or {}) do
			local id = item.Id or item.id
			if id then
				local isBundle = tostring(item.ItemType or ""):find("Bundle") ~= nil
				local b = Instance.new("TextButton")
				b.Text = ""
				b.AutoButtonColor = false
				b.BackgroundColor3 = rgb(46, 46, 54)
				b.BorderSizePixel = 0
				b.Parent = pg.grid
				corner(b, 9)
				local im = Instance.new("ImageLabel")
				im.BackgroundTransparency = 1
				im.Position = UDim2.new(0, 3, 0, 3)
				im.Size = UDim2.new(1, -6, 0, 52)
				im.ScaleType = Enum.ScaleType.Fit
				im.Image = "rbxthumb://type=" .. (isBundle and "BundleThumbnail" or "Asset") .. "&id=" .. tostring(id) .. "&w=150&h=150"
				im.Parent = b
				local l = Instance.new("TextLabel")
				l.BackgroundTransparency = 1
				l.Position = UDim2.new(0, 2, 0, 56)
				l.Size = UDim2.new(1, -4, 0, 24)
				l.Text = tostring(item.Name or "Item")
				l.TextColor3 = WHITE
				l.Font = Enum.Font.GothamBold
				l.TextSize = 9
				l.TextWrapped = true
				l.TextTruncate = Enum.TextTruncate.AtEnd
				l.Parent = b
				b.MouseButton1Click:Connect(function() onPick(id, item) end)
			end
		end
	end
	-- build(params) fills CatalogSearchParams. onPick(id, item) runs when a card is tapped.
	function pg.run(append, build, onPick)
		if pg.busy then return end
		if not append then
			pg.gen = pg.gen + 1
			pg.pages = nil
			clearGui(pg.grid)
			if pg.status then pg.status.Text = "Looking in the Roblox catalog..." end
		elseif not pg.pages then
			return
		end
		pg.busy = true
		local gen = pg.gen
		task.spawn(function()
			local ok, err = pcall(function()
				local svc = game:GetService("AvatarEditorService")
				if not append then
					local params = CatalogSearchParams.new()
					build(params)
					pg.pages = svc:SearchCatalog(params)
				else
					pg.pages:AdvanceToNextPageAsync()
				end
				local list = pg.pages:GetCurrentPage() or {}
				if gen ~= pg.gen then return end
				pg.cards(list, onPick)
				if pg.status then
					pg.status.Text = (#list > 0) and "Tap one. 'More' loads more." or "Nothing found. Try another word."
				end
			end)
			pg.busy = false
			if not ok then
				if pg.status then pg.status.Text = "Search is blocked here. Use the number box." end
				warn("[Studio] catalog: " .. tostring(err))
			end
		end)
	end
	return pg
end

local function takeOffReal(cat, id)
	if CLS[cat] then
		strip(CLS[cat])
		S.saved[cat] = nil
	elseif cat == "Face" then
		local c = char()
		local head = c and c:FindFirstChild("Head")
		if head then
			for _, o in ipairs(head:GetChildren()) do
				if o:IsA("Decal") then kill(o) end
			end
		end
		S.savedAcc.Face = nil
	else
		for i = #S.wornAcc, 1, -1 do
			local a = S.wornAcc[i]
			if a.cat == cat and tostring(a.id) == tostring(id) then
				if a.obj then kill(a.obj) end
				table.remove(S.wornAcc, i)
			end
		end
		S.savedAcc[cat] = nil
	end
end

local function tryOnCatalog(cat, id, name, asTpl)
	id = tostring(id or ""):match("(%d+)")
	if not id then say("Type the item number from roblox.com first.") return end
	local label = name or ("item " .. id)
	local function doWear()
		if wearReal(cat, id, false, asTpl) and S.setLast then
			S.setLast(label, "real", function() takeOffReal(cat, id) end)
		end
	end
	if not S.tryOn then task.spawn(doWear) return end
	say("Showing it on your character first (see the panel on the right).")
	S.tryOn(label, function(model)
		local cls = CLS[cat]
		if cls then
			local inst = (not asTpl) and firstOf(loadObjects(id), cls) or nil
			if not inst then
				inst = Instance.new(cls)
				local url = "rbxassetid://" .. id
				if cls == "Shirt" then inst.ShirtTemplate = url
				elseif cls == "Pants" then inst.PantsTemplate = url
				else inst.Graphic = url end
			end
			for _, o in ipairs(model:GetChildren()) do
				if o.ClassName == cls then o:Destroy() end
			end
			inst.Parent = model
		elseif cat == "Face" then
			local head = model:FindFirstChild("Head")
			local dec = firstOf(loadObjects(id), "Decal")
			if head and dec then
				for _, o in ipairs(head:GetChildren()) do
					if o:IsA("Decal") then o:Destroy() end
				end
				dec.Parent = head
			end
		else
			local acc = firstOf(loadObjects(id), "Accoutrement")
			if acc and S.placeAcc then S.placeAcc(model, acc) end
		end
	end, doWear)
end

-- layered clothing and makeup: the avatar system must fit them to the body, a loose
-- accessory can never fit (it just hangs or falls). This is how the avatar editor does it.
S.layerSaved = {}
S.layerWear = function(cat, id, quiet)
	local h = hum()
	if not h then return false end
	local info = S.layered[cat]
	if not info and S.makeup[cat] then info = { "Face", 5 } end
	if not info then return false end
	local okT, at = pcall(function() return Enum.AccessoryType[info[1]] end)
	if not okT or not at then return false end
	local nid = tonumber(id)
	if not nid then return false end
	local ok, perr = pcall(function()
		local d = h:GetAppliedDescription()
		local out = {}
		for _, a in ipairs(d:GetAccessories(true)) do
			local same = a.AccessoryType == at
			if (info[1] == "Face" and a.AssetId ~= nid) or (info[1] ~= "Face" and not same) then
				out[#out + 1] = a
			end
		end
		out[#out + 1] = { AssetId = nid, AccessoryType = at, IsLayered = true, Order = info[2], Puffiness = 0.5 }
		d:SetAccessories(out, true)
		h:ApplyDescription(d)
	end)
	if not ok then S.layerErr = string.sub(tostring(perr), 1, 80) return false end
	S.layerSaved[cat] = { id = nid, at = info[1], order = info[2] }
	S.layerFor = char()
	if h.RigType ~= Enum.HumanoidRigType.R15 then say("Layered clothing and makeup need an R15 body.") end
	-- the avatar system rebuilds accessories, so put back the hats, hair and clothes you picked here
	S.tries = 0
	task.delay(1.5, function()
		if S.reapplyFn then pcall(S.reapplyFn) end
	end)
	return true
end
S.layerReapply = function()
	local c, h = char(), hum()
	if not c or not h or next(S.layerSaved) == nil then return end
	if S.layerFor == c then return end
	S.layerFor = c
	pcall(function()
		local d = h:GetAppliedDescription()
		local drop = {}
		for _, v in pairs(S.layerSaved) do drop[v.at] = true end
		local out = {}
		for _, a in ipairs(d:GetAccessories(true)) do
			local nm = a.AccessoryType.Name
			if nm == "Face" or not drop[nm] then out[#out + 1] = a end
		end
		for _, v in pairs(S.layerSaved) do
			out[#out + 1] = { AssetId = v.id, AccessoryType = Enum.AccessoryType[v.at], IsLayered = true, Order = v.order, Puffiness = 0.5 }
		end
		d:SetAccessories(out, true)
		h:ApplyDescription(d)
	end)
end

S.layerFit = {}
S.layerPins = {}
S.layerTarget = function(cat, c)
	local up = c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso")
	local lo = c:FindFirstChild("LowerTorso") or up
	local head = c:FindFirstChild("Head")
	if cat == "PantsAccessory" or cat == "ShortsAccessory" then return lo, "top" end
	if cat == "LeftShoeAccessory" then return c:FindFirstChild("LeftFoot") or c:FindFirstChild("Left Leg"), "mid" end
	if cat == "RightShoeAccessory" then return c:FindFirstChild("RightFoot") or c:FindFirstChild("Right Leg"), "mid" end
	if cat == "EyebrowAccessory" or cat == "EyelashAccessory" or S.makeup[cat] then return head, "mid" end
	return up, "top"
end
S.layerApplyFit = function(cat)
	local pin = S.layerPins[cat]
	if not pin or not pin.handle.Parent then return end
	local f = S.layerFit[cat]
	pin.handle.Size = pin.base * f.k
	local dy = 0
	if pin.mode == "top" then dy = pin.part.Size.Y / 2 - pin.handle.Size.Y / 2 end
	pin.w.C0 = CFrame.new(f.x, dy + f.y, f.z)
end
S.layerPin = function(acc, cat)
	local c = char()
	local handle = acc:FindFirstChild("Handle")
	if not c or not handle or not handle:IsA("BasePart") then return false end
	local part, mode = S.layerTarget(cat, c)
	if not part then return false end
	local old = S.layerPins[cat]
	if old and old.acc and old.acc ~= acc then pcall(function() old.acc:Destroy() end) end
	for _, d in ipairs(handle:GetChildren()) do
		if d:IsA("JointInstance") or d:IsA("WeldConstraint") then pcall(function() d:Destroy() end) end
	end
	handle.CanCollide = false
	handle.CanTouch = false
	handle.Massless = true
	S.layerFit[cat] = S.layerFit[cat] or { x = 0, y = 0, z = 0, k = 1 }
	local w = Instance.new("Weld")
	w.Name = "AccessoryWeld"
	w.Part0, w.Part1 = part, handle
	w.C1 = CFrame.new()
	w.Parent = handle
	S.layerPins[cat] = { acc = acc, handle = handle, part = part, w = w, mode = mode, base = handle.Size }
	S.layerApplyFit(cat)
	pcall(function() w.Enabled = false end)
	handle.Anchored = true
	S.pinAcc(handle, w)
	return true
end

-- The layered part of an item only bends around the body when its WrapLayer has AutoSkin on
-- and the item is attached to the body by a normal enabled weld. Items taken straight from the
-- catalog have AutoSkin off, so they show as a stiff raw shape. This turns it on.
S.layerSkin = function(acc, cat)
	local c, h = char(), hum()
	local handle = acc:FindFirstChild("Handle")
	if not c or not h or not handle or not handle:IsA("BasePart") then return false end
	local info = S.layered[cat] or { "Face", 5 }
	local layers = 0
	for _, d in ipairs(acc:GetDescendants()) do
		if d:IsA("WrapLayer") then
			layers = layers + 1
			pcall(function() d.AutoSkin = Enum.WrapLayerAutoSkin.EnabledPreserve end)
			pcall(function() d.Order = info[2] end)
			pcall(function() d.Puffiness = 0.5 end)
			pcall(function() d.Enabled = true end)
		end
	end
	if layers == 0 then
		-- not a layered item at all: treat it as a normal accessory
		acc.Parent = c
		pcall(function() h:AddAccessory(acc) end)
		S.ensureAccWeld(acc)
		return true
	end
	acc:SetAttribute("ZanzerSkin", true)
	handle.Anchored = false
	handle.CanCollide = false
	handle.CanTouch = false
	handle.Massless = true
	local okAdd = pcall(function() h:AddAccessory(acc) end)
	if not okAdd or acc.Parent ~= c then acc.Parent = c end
	task.wait(0.3)
	local has = false
	for _, d in ipairs(handle:GetChildren()) do
		if d:IsA("JointInstance") then
			local other = (d.Part0 == handle) and d.Part1 or d.Part0
			if other and other:IsDescendantOf(c) and not other:IsDescendantOf(acc) then has = true end
		end
	end
	if not has then
		local part = S.layerTarget(cat, c) or c:FindFirstChild("HumanoidRootPart")
		if not part then return false end
		local w = Instance.new("Weld")
		w.Name = "AccessoryWeld"
		w.Part0, w.Part1 = part, handle
		w.C0, w.C1 = CFrame.new(), CFrame.new()
		w.Parent = handle
	end
	return true
end

local PGC = newPager()
local function fetchCatalog(append)
	PGC.run(append, function(params)
		local key, kw = S.cat, ""
		if S.makeup[key] then kw = S.makeup[key] key = "FaceAccessory" end
		params.SearchKeyword = string.match((S.search or "") .. " " .. kw, "^%s*(.-)%s*$")
		local at
		pcall(function() at = Enum.AvatarAssetType[key] end)
		if at then params.AssetTypes = { at } end
		pcall(function() params.SortType = Enum.CatalogSortType.Relevance end)
		pcall(function() params.IncludeOffSale = true end)
		pcall(function() params.Limit = 30 end)
	end, function(id, item)
		tryOnCatalog(S.cat, id, item and item.Name)
	end)
end

-- ---------- keep clothes after respawn ----------
local function reapplyWorn()
	local c = char()
	if not c then return end
	if S.layerReapply then S.layerReapply() end
	for _, a in ipairs(S.wornAcc) do
		if a.obj and a.obj.Parent then pcall(S.ensureAccWeld, a.obj) end
	end
	for cat, v in pairs(S.saved) do
		local has = false
		for _, o in ipairs(c:GetChildren()) do
			if o.ClassName == CLS[cat] then has = true end
		end
		if not has then
			S.tries = (S.tries or 0) + 1
			if S.tries <= 6 then wearReal(cat, v.id, true, v.tpl) end
		end
	end
	local missing = false
	for cat, id in pairs(S.savedAcc) do
		local alive = false
		for _, a in ipairs(S.wornAcc) do
			if a.cat == cat and a.obj and a.obj.Parent == c then alive = true end
		end
		if not alive then
			missing = true
			S.tries = (S.tries or 0) + 1
			if S.tries <= 6 then
				local keep = S.stack
				S.stack = true
				wearReal(cat, id, true)
				S.stack = keep
			end
		end
	end
	if not missing then
		local allThere = true
		for cat, _ in pairs(S.saved) do
			local has = false
			for _, o in ipairs(c:GetChildren()) do
				if o.ClassName == CLS[cat] then has = true end
			end
			if not has then allThere = false end
		end
		if allThere then S.tries = 0 end
	end
	if S.rebuildPicture then pcall(S.rebuildPicture) end
	if S.rebuildPieces then pcall(S.rebuildPieces) end
end

-- =====================================================================
--  PICTURE ON CLOTHES (real T-shirt / shirt / pants objects + wrap shells)
-- =====================================================================
local FACES4 = { Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right }
local FACES6 = { Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom }
local FACES2 = { Enum.NormalId.Front, Enum.NormalId.Back }

-- picture on an opaque part (decals)
local function decorate(p, asset)
	asset = asset or S.pic
	if not asset then return end
	p.Color = rgb(255, 255, 255)
	for _, f in ipairs(FACES6) do
		local d = Instance.new("Decal")
		d.Texture = asset
		d.Face = f
		d.Parent = p
	end
end

-- picture on an invisible part (keeps see-through parts of the picture)
local function stickerGui(p, faces, asset)
	asset = asset or S.pic
	if not asset then return end
	for _, f in ipairs(faces) do
		local sg = Instance.new("SurfaceGui")
		sg.Face = f
		sg.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
		sg.PixelsPerStud = 100
		sg.LightInfluence = 0
		sg.Adornee = p
		sg.Parent = p
		local il = Instance.new("ImageLabel")
		il.Size = UDim2.new(1, 0, 1, 0)
		il.BackgroundTransparency = 1
		il.Image = asset
		il.ScaleType = Enum.ScaleType.Stretch
		il.Parent = sg
	end
end

local function weldTo(b, p, off, rot)
	local w = Instance.new("Weld")
	w.Part0 = b
	w.Part1 = p
	w.C0 = CFrame.new(off) * (rot or CFrame.new())
	w.C1 = CFrame.new()
	w.Parent = p
end

local function clearShells()
	for _, p in ipairs(S.shells) do kill(p) end
	S.shells = {}
end

local function shell(b, pad, faces)
	local p = Instance.new("Part")
	p.Name = "Cloth27"
	p.Size = b.Size + Vector3.new(pad, pad, pad)
	p.Anchored = false
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.Massless = true
	p.Transparency = 1
	p.CFrame = b.CFrame
	p.Parent = b.Parent
	stickerGui(p, faces, S.pic)
	weldTo(b, p, Vector3.new(0, 0, 0), CFrame.new())
	return p
end

local function hasPart(name)
	local c = char()
	return c and c:FindFirstChild(name) ~= nil
end

local TARGETS = {
	{ key = "tee", label = "T-shirt print", pad = 0.05, faces = FACES2, groups = { UP } },
	{ key = "shirt", label = "Shirt wrap", pad = 0.06, faces = FACES4, groups = { UP, AL, AR, AL2, AR2 } },
	{ key = "pants", label = "Pants wrap", pad = 0.08, faces = FACES4, groups = { LO, LL, LR, LL2, LR2 }, needLower = true },
	{ key = "suit", label = "Full suit", pad = 0.09, faces = FACES4, groups = { UP, LO, AL, AR, AL2, AR2, LL, LR, LL2, LR2 } },
	{ key = "shoes", label = "Shoes", pad = 0.06, faces = FACES4, groups = { FL, FR } },
	{ key = "gloves", label = "Gloves", pad = 0.06, faces = FACES4, groups = { HL, HR } },
	{ key = "headp", label = "Head", pad = 0.05, faces = FACES4, groups = { HEAD } },
	{ key = "body", label = "Body skin", pad = 0.02, faces = FACES6, groups = ALLBODY },
}

local function wearWrap(key)
	local tgt
	for _, t in ipairs(TARGETS) do
		if t.key == key then tgt = t end
	end
	if not tgt then return end
	if not S.pic then say("Pick a picture first (Picture page).") return end
	if not char() then say("No body yet.") return end
	clearShells()
	local seen = {}
	for gi, grp in ipairs(tgt.groups) do
		local skip = false
		if tgt.needLower and gi == 1 and not hasPart("LowerTorso") then skip = true end
		if not skip then
			for _, b in ipairs(find(grp)) do
				if not seen[b] then
					seen[b] = true
					S.shells[#S.shells + 1] = shell(b, tgt.pad * S.fit, tgt.faces)
				end
			end
		end
	end
	S.picTarget = key
	say(tgt.label .. " has your picture.")
end

-- =====================================================================
--  TEMPLATE CLOTHES: any Roblox shirt / pants template picture, cut up and wrapped
--  onto your body exactly like real clothing (works with your own pictures)
-- =====================================================================
local TW, TH = 585, 559
local TREG = {
	torso = { Front = { 231, 74, 128, 128 }, Back = { 427, 74, 128, 128 }, Right = { 165, 74, 64, 128 }, Left = { 361, 74, 64, 128 }, Top = { 231, 8, 128, 64 }, Bottom = { 231, 204, 128, 64 } },
	rlimb = { Front = { 217, 355, 64, 128 }, Right = { 151, 355, 64, 128 }, Back = { 85, 355, 64, 128 }, Left = { 19, 355, 64, 128 }, Top = { 217, 289, 64, 64 }, Bottom = { 217, 485, 64, 64 } },
	llimb = { Front = { 308, 355, 64, 128 }, Left = { 374, 355, 64, 128 }, Back = { 440, 355, 64, 128 }, Right = { 506, 355, 64, 128 }, Top = { 308, 289, 64, 64 }, Bottom = { 308, 485, 64, 64 } },
}
local TCHAIN = {
	torso = { { "UpperTorso", "LowerTorso" }, { "Torso" } },
	rarm = { { "RightUpperArm", "RightLowerArm", "RightHand" }, { "Right Arm" } },
	larm = { { "LeftUpperArm", "LeftLowerArm", "LeftHand" }, { "Left Arm" } },
	rleg = { { "RightUpperLeg", "RightLowerLeg", "RightFoot" }, { "Right Leg" } },
	lleg = { { "LeftUpperLeg", "LeftLowerLeg", "LeftFoot" }, { "Left Leg" } },
}
local TKIND = {
	shirt = { { "torso", "torso" }, { "rarm", "rlimb" }, { "larm", "llimb" } },
	pants = { { "torso", "torso" }, { "rleg", "rlimb" }, { "lleg", "llimb" } },
}
S.tpl = {}

local function templateShell(part, pad, region, t0, t1, asset, isTop, isBottom)
	local p = Instance.new("Part")
	p.Name = "Cloth27"
	p.Size = part.Size + Vector3.new(pad, pad, pad)
	p.Anchored = false
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.Massless = true
	p.Transparency = 1
	p.CFrame = part.CFrame
	p.Parent = part.Parent
	for faceName, rc in pairs(region) do
		local side = (faceName ~= "Top" and faceName ~= "Bottom")
		local show = side or (faceName == "Top" and isTop) or (faceName == "Bottom" and isBottom)
		if show then
			local fx, fw = rc[1] / TW, rc[3] / TW
			local fy, fh = rc[2] / TH, rc[4] / TH
			if side then
				fy = fy + t0 * fh
				fh = fh * (t1 - t0)
			end
			if fh > 0.0001 then
				local sg = Instance.new("SurfaceGui")
				sg.Face = Enum.NormalId[faceName]
				sg.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
				sg.PixelsPerStud = 80
				sg.LightInfluence = 0
				sg.Adornee = p
				sg.Parent = p
				local fr = Instance.new("Frame")
				fr.Size = UDim2.new(1, 0, 1, 0)
				fr.BackgroundTransparency = 1
				fr.BorderSizePixel = 0
				fr.ClipsDescendants = true
				fr.Parent = sg
				local il = Instance.new("ImageLabel")
				il.BackgroundTransparency = 1
				il.BorderSizePixel = 0
				il.Size = UDim2.new(1 / fw, 0, 1 / fh, 0)
				il.Position = UDim2.new(-fx / fw, 0, -fy / fh, 0)
				il.Image = asset
				il.ScaleType = Enum.ScaleType.Stretch
				il.Parent = fr
			end
		end
	end
	weldTo(part, p, Vector3.new(0, 0, 0), CFrame.new())
	return p
end

local function buildTemplate(kind, asset, pad)
	local made = {}
	local c = char()
	if not c then return made end
	for _, def in ipairs(TKIND[kind]) do
		local chain
		for _, names in ipairs(TCHAIN[def[1]]) do
			local all = true
			for _, n in ipairs(names) do
				if not c:FindFirstChild(n) then all = false end
			end
			if all then chain = names break end
		end
		if chain then
			local total, hs = 0, {}
			for i, n in ipairs(chain) do
				hs[i] = math.max(0.01, c:FindFirstChild(n).Size.Y)
				total = total + hs[i]
			end
			local t0 = 0
			for i, n in ipairs(chain) do
				local t1 = t0 + hs[i] / total
				made[#made + 1] = templateShell(c:FindFirstChild(n), pad, TREG[def[2]], t0, t1, asset, i == 1, i == #chain)
				t0 = t1
			end
		end
	end
	return made
end

local function removeTemplate(kind)
	local t = S.tpl[kind]
	if t then
		for _, p in ipairs(t.shells) do kill(p) end
	end
	S.tpl[kind] = nil
end

local function wearTemplate(kind)
	if not S.pic then say("Pick a picture first (Picture page).") return end
	if not char() then say("No body yet.") return end
	removeTemplate(kind)
	local pad = (kind == "shirt" and 0.09 or 0.05) * S.fit
	local shells = buildTemplate(kind, S.pic, pad)
	if #shells == 0 then say("No body parts found.") return end
	S.tpl[kind] = { asset = S.pic, shells = shells }
	say((kind == "shirt" and "Shirt" or "Pants") .. " template is on. You can wear a shirt AND pants together.")
end

-- real Roblox objects that take your picture as the texture
local function pictureAsClothes(cls)
	local c = char()
	if not c then say("No body yet.") return end
	if not S.pic then say("Pick a picture first (Picture page).") return end
	strip(cls)
	local it = Instance.new(cls)
	if cls == "Shirt" then it.ShirtTemplate = S.pic end
	if cls == "Pants" then it.PantsTemplate = S.pic end
	if cls == "ShirtGraphic" then it.Graphic = S.pic end
	it.Name = "Pic" .. cls
	it.Parent = c
	S.picClothes = S.picClothes or {}
	S.picClothes[cls] = true
	local label = (cls == "ShirtGraphic") and "T-shirt" or cls
	task.delay(0.7, function()
		local cc = char()
		if it and cc and it.Parent == cc then
			say(label .. " with your picture is on. (Shirt/Pants need a Roblox template picture. A normal photo looks best as a T-shirt.)")
		else
			say("The game removed it. Try 'T-shirt print' or 'Shirt wrap' instead.")
		end
	end)
end

S.rebuildPicture = function()
	if S.picClothes and S.pic then
		local c = char()
		for cls, on in pairs(S.picClothes) do
			if on and c then
				local has = false
				for _, o in ipairs(c:GetChildren()) do
					if o.ClassName == cls then has = true end
				end
				if not has then pictureAsClothes(cls) end
			end
		end
	end
	local kinds2 = {}
	for kind in pairs(S.tpl) do kinds2[#kinds2 + 1] = kind end
	for _, kind in ipairs(kinds2) do
		local t = S.tpl[kind]
		local ok = false
		for _, sh in ipairs(t.shells) do
			if sh and sh.Parent then ok = true end
		end
		if not ok then
			local asset = t.asset
			S.tpl[kind] = nil
			local pad = (kind == "shirt" and 0.09 or 0.05) * S.fit
			local shells = buildTemplate(kind, asset, pad)
			if #shells > 0 then S.tpl[kind] = { asset = asset, shells = shells } end
		end
	end
	if S.picTarget and S.pic then
		local ok = false
		for _, s in ipairs(S.shells) do
			if s and s.Parent then ok = true end
		end
		if not ok then wearWrap(S.picTarget) end
	end
end

S.rebuildAfterSize = function()
	if S.picTarget and S.pic then wearWrap(S.picTarget) end
	local kinds = {}
	for kind in pairs(S.tpl) do kinds[#kinds + 1] = kind end
	for _, kind in ipairs(kinds) do
		local asset = S.tpl[kind].asset
		removeTemplate(kind)
		local shells = buildTemplate(kind, asset, (kind == "shirt" and 0.09 or 0.05) * S.fit)
		if #shells > 0 then S.tpl[kind] = { asset = asset, shells = shells } end
	end
end

-- =====================================================================
--  3D PIECES  (ready-made things + your own pieces)
-- =====================================================================
local SHAPES = { "Block", "Ball", "Cylinder", "Wedge" }
local MATS = { "SmoothPlastic", "Neon", "Metal", "Glass", "Wood", "Foil", "Marble", "Granite", "Ice", "Fabric", "ForceField" }
local PARTLIST = {
	{ "Head", HEAD, "Head" }, { "Torso", UP, "Torso" }, { "Hips", LO, "Hips" },
	{ "Left arm", AL, "Right arm" }, { "Right arm", AR, "Left arm" },
	{ "Left forearm", AL2, "Right forearm" }, { "Right forearm", AR2, "Left forearm" },
	{ "Left hand", HL, "Right hand" }, { "Right hand", HR, "Left hand" },
	{ "Left leg", LL, "Right leg" }, { "Right leg", LR, "Left leg" },
	{ "Left shin", LL2, "Right shin" }, { "Right shin", LR2, "Left shin" },
	{ "Left foot", FL, "Right foot" }, { "Right foot", FR, "Left foot" },
	{ "Root", { "HumanoidRootPart" }, "Root" },
}
local function partNames()
	local t = {}
	for _, p in ipairs(PARTLIST) do t[#t + 1] = p[1] end
	return t
end
local function partIndexByLabel(label)
	for i, p in ipairs(PARTLIST) do
		if p[1] == label then return i end
	end
	return 1
end

local function buildPartObj(b, spec, scale)
	local size = spec.size * scale
	local off = spec.off
	if spec.frac then off = Vector3.new(off.X * b.Size.X, off.Y * b.Size.Y, off.Z * b.Size.Z) end
	off = off * scale
	local rot = CFrame.Angles(math.rad(spec.rot.X), math.rad(spec.rot.Y), math.rad(spec.rot.Z))
	local p
	if spec.shape == "Wedge" then p = Instance.new("WedgePart") else p = Instance.new("Part") end
	p.Name = "Acc27"
	p.Anchored = false
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.Massless = true
	p.Size = Vector3.new(math.max(0.05, size.X), math.max(0.05, size.Y), math.max(0.05, size.Z))
	p.Transparency = spec.tr or 0
	p.Color = spec.color or rgb(70, 70, 82)
	p.Material = Enum.Material.SmoothPlastic
	if spec.mat then pcall(function() p.Material = Enum.Material[spec.mat] end) end
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	if spec.shape == "Cylinder" then pcall(function() p.Shape = Enum.PartType.Cylinder end) end
	if spec.shape == "Ball" then pcall(function() p.Shape = Enum.PartType.Ball end) end
	p.CFrame = b.CFrame * CFrame.new(off) * rot
	p.Parent = b.Parent
	if spec.mesh and spec.mesh ~= "" then
		pcall(function()
			local m = Instance.new("SpecialMesh")
			m.MeshType = Enum.MeshType.FileMesh
			m.MeshId = "rbxassetid://" .. spec.mesh
			if spec.tex and spec.tex ~= "" then m.TextureId = "rbxassetid://" .. spec.tex end
			m.Scale = Vector3.new(spec.mscale or 1, spec.mscale or 1, spec.mscale or 1)
			m.Parent = p
		end)
	end
	weldTo(b, p, off, rot)
	if spec.pic == "decal" and S.pic then decorate(p, S.pic) end
	if spec.pic == "sticker" and S.pic then
		p.Transparency = 1
		stickerGui(p, FACES6, S.pic)
	end
	return p
end

local function addPiece(spec, scale)
	local entry = { spec = spec, scale = scale or 1, parts = {} }
	local group = spec.group
	local list = find(group)
	if spec.rootGroup then list = find(spec.rootGroup) end
	for _, b in ipairs(list) do
		entry.parts[#entry.parts + 1] = buildPartObj(b, spec, entry.scale)
	end
	S.pieces[#S.pieces + 1] = entry
	return entry
end

local function removeEntry(entry)
	for _, p in ipairs(entry.parts) do kill(p) end
	for i, e in ipairs(S.pieces) do
		if e == entry then table.remove(S.pieces, i) break end
	end
end

local function clearPieces()
	if S.wingsClear then pcall(S.wingsClear) end
	for _, e in ipairs(S.pieces) do
		for _, p in ipairs(e.parts) do kill(p) end
	end
	S.pieces = {}
	S.premade = {}
	if S.refreshPieces then S.refreshPieces() end
end

local function mirrorSpec(spec, otherGroup)
	local m = {}
	for k, v in pairs(spec) do m[k] = v end
	m.group = otherGroup
	m.off = Vector3.new(-spec.off.X, spec.off.Y, spec.off.Z)
	m.rot = Vector3.new(spec.rot.X, -spec.rot.Y, -spec.rot.Z)
	return m
end

S.rebuildPieces = function()
	local anyAlive = false
	for _, e in ipairs(S.pieces) do
		for _, p in ipairs(e.parts) do
			if p and p.Parent then anyAlive = true end
		end
	end
	if anyAlive or #S.pieces == 0 then return end
	local old = S.pieces
	S.pieces = {}
	S.premade = {}
	for _, e in ipairs(old) do
		local ne = addPiece(e.spec, e.scale)
		if e.premadeKey then
			ne.premadeKey = e.premadeKey
			S.premade[e.premadeKey] = S.premade[e.premadeKey] or {}
			table.insert(S.premade[e.premadeKey], ne)
		end
	end
	if S.refreshPieces then S.refreshPieces() end
end

-- ready-made 3D things: part group, size, offset (fraction of the body part), turn, color
local function V(t) return Vector3.new(t[1] or 0, t[2] or 0, t[3] or 0) end
local DARK = rgb(70, 70, 82)
local PREMADE = {
	{ g = "HATS", label = "Cap", pcs = {
		{ HEAD, { 2.1, 0.4, 2.1 }, { 0, 0.55, 0 }, nil, rgb(30, 60, 140) },
		{ HEAD, { 2.0, 0.12, 0.9 }, { 0, 0.4, -0.7 }, nil, rgb(20, 40, 100) } } },
	{ g = "HATS", label = "Top hat", pcs = {
		{ HEAD, { 1.9, 0.12, 1.9 }, { 0, 0.56, 0 }, nil, rgb(25, 25, 30) },
		{ HEAD, { 1.1, 1.2, 1.1 }, { 0, 1.2, 0 }, nil, rgb(25, 25, 30) } } },
	{ g = "HATS", label = "Beanie", pcs = { { HEAD, { 2.05, 0.7, 2.05 }, { 0, 0.45, 0 }, nil, rgb(220, 60, 70) } } },
	{ g = "HATS", label = "Crown", pcs = {
		{ HEAD, { 1.5, 0.25, 1.5 }, { 0, 0.62, 0 }, nil, rgb(240, 200, 40) },
		{ HEAD, { 1.5, 0.55, 0.18 }, { 0, 0.95, -0.66 }, nil, rgb(240, 200, 40) },
		{ HEAD, { 1.5, 0.55, 0.18 }, { 0, 0.95, 0.66 }, nil, rgb(240, 200, 40) },
		{ HEAD, { 0.18, 0.55, 1.5 }, { -0.66, 0.95, 0 }, nil, rgb(240, 200, 40) },
		{ HEAD, { 0.18, 0.55, 1.5 }, { 0.66, 0.95, 0 }, nil, rgb(240, 200, 40) } } },
	{ g = "HATS", label = "Halo", pcs = { { HEAD, { 0.12, 1.1, 1.1 }, { 0, 1.15, 0 }, { 0, 0, 90 }, rgb(255, 220, 90), 0, "Cylinder", "Neon" } } },
	{ g = "HATS", label = "Horns", pcs = {
		{ HEAD, { 0.2, 0.7, 0.2 }, { 0.35, 0.65, 0 }, { 0, 0, -20 }, rgb(160, 30, 30) },
		{ HEAD, { 0.2, 0.7, 0.2 }, { -0.35, 0.65, 0 }, { 0, 0, 20 }, rgb(160, 30, 30) } } },
	{ g = "HATS", label = "Cat ears", pcs = {
		{ HEAD, { 0.55, 0.55, 0.16 }, { 0.34, 0.62, 0 }, { 0, 0, -15 }, rgb(40, 40, 46), 0, "Wedge" },
		{ HEAD, { 0.55, 0.55, 0.16 }, { -0.34, 0.62, 0 }, { 0, 0, 15 }, rgb(40, 40, 46), 0, "Wedge" } } },
	{ g = "HATS", label = "Bunny ears", pcs = {
		{ HEAD, { 0.24, 1.1, 0.14 }, { 0.22, 1.15, 0 }, nil, rgb(245, 245, 250) },
		{ HEAD, { 0.24, 1.1, 0.14 }, { -0.22, 1.15, 0 }, nil, rgb(245, 245, 250) } } },
	{ g = "HATS", label = "Headphones", pcs = {
		{ HEAD, { 2.1, 0.16, 0.3 }, { 0, 0.55, 0 }, nil, rgb(25, 25, 30) },
		{ HEAD, { 0.35, 0.85, 0.85 }, { 0.95, 0.1, 0 }, nil, rgb(25, 25, 30) },
		{ HEAD, { 0.35, 0.85, 0.85 }, { -0.95, 0.1, 0 }, nil, rgb(25, 25, 30) } } },
	{ g = "HATS", label = "Fedora", pcs = {
		{ HEAD, { 2.3, 0.1, 2.3 }, { 0, 0.55, 0 }, nil, rgb(70, 70, 78) },
		{ HEAD, { 1.5, 0.6, 1.5 }, { 0, 0.85, 0 }, nil, rgb(70, 70, 78) },
		{ HEAD, { 1.56, 0.16, 1.56 }, { 0, 0.68, 0 }, nil, rgb(190, 40, 50) } } },
	{ g = "HATS", label = "Cowboy hat", pcs = {
		{ HEAD, { 2.8, 0.1, 2.8 }, { 0, 0.55, 0 }, nil, rgb(150, 100, 55) },
		{ HEAD, { 1.5, 0.75, 1.5 }, { 0, 0.95, 0 }, nil, rgb(150, 100, 55) },
		{ HEAD, { 1.56, 0.16, 1.56 }, { 0, 0.72, 0 }, nil, rgb(70, 45, 25) } } },
	{ g = "HATS", label = "Pirate hat", pcs = {
		{ HEAD, { 2.5, 0.45, 1.5 }, { 0, 0.72, 0 }, nil, rgb(25, 25, 30) },
		{ HEAD, { 1.8, 0.35, 1.2 }, { 0, 1.05, 0 }, nil, rgb(25, 25, 30) },
		{ HEAD, { 0.4, 0.4, 0.05 }, { 0, 0.75, -0.8 }, nil, rgb(245, 245, 250) } } },
	{ g = "HATS", label = "Viking helmet", pcs = {
		{ HEAD, { 2.0, 0.8, 2.0 }, { 0, 0.72, 0 }, nil, rgb(150, 150, 160), 0, "Block", "Metal" },
		{ HEAD, { 0.28, 0.9, 0.28 }, { 0.5, 0.95, 0 }, { 0, 0, -30 }, rgb(240, 235, 215) },
		{ HEAD, { 0.28, 0.9, 0.28 }, { -0.5, 0.95, 0 }, { 0, 0, 30 }, rgb(240, 235, 215) } } },
	{ g = "HATS", label = "Wizard hat", pcs = {
		{ HEAD, { 2.4, 0.1, 2.4 }, { 0, 0.55, 0 }, nil, rgb(60, 40, 120) },
		{ HEAD, { 1.7, 0.5, 1.7 }, { 0, 0.85, 0 }, nil, rgb(60, 40, 120) },
		{ HEAD, { 1.3, 0.5, 1.3 }, { 0, 1.3, 0 }, nil, rgb(60, 40, 120) },
		{ HEAD, { 0.9, 0.5, 0.9 }, { 0, 1.75, 0 }, nil, rgb(60, 40, 120) },
		{ HEAD, { 0.5, 0.45, 0.5 }, { 0, 2.2, 0 }, nil, rgb(60, 40, 120) },
		{ HEAD, { 1.76, 0.15, 1.76 }, { 0, 0.65, 0 }, nil, rgb(240, 200, 40) } } },
	{ g = "HATS", label = "Santa hat", pcs = {
		{ HEAD, { 2.0, 0.35, 2.0 }, { 0, 0.62, 0 }, nil, rgb(245, 245, 250) },
		{ HEAD, { 1.7, 0.55, 1.7 }, { 0, 1.0, 0 }, nil, rgb(200, 30, 40) },
		{ HEAD, { 1.2, 0.55, 1.2 }, { 0, 1.45, 0 }, nil, rgb(200, 30, 40) },
		{ HEAD, { 0.8, 0.5, 0.8 }, { 0, 1.85, 0 }, nil, rgb(200, 30, 40) },
		{ HEAD, { 0.45, 0.45, 0.45 }, { 0, 2.2, 0 }, nil, rgb(245, 245, 250), 0, "Ball" } } },
	{ g = "HATS", label = "Chef hat", pcs = {
		{ HEAD, { 1.9, 0.5, 1.9 }, { 0, 0.7, 0 }, nil, rgb(245, 245, 250) },
		{ HEAD, { 2.2, 0.9, 2.2 }, { 0, 1.35, 0 }, nil, rgb(245, 245, 250) } } },
	{ g = "HATS", label = "Party hat", pcs = {
		{ HEAD, { 1.3, 0.4, 1.3 }, { 0, 0.7, 0 }, nil, rgb(255, 90, 160) },
		{ HEAD, { 0.95, 0.4, 0.95 }, { 0, 1.1, 0 }, nil, rgb(255, 215, 60) },
		{ HEAD, { 0.6, 0.4, 0.6 }, { 0, 1.5, 0 }, nil, rgb(255, 90, 160) },
		{ HEAD, { 0.3, 0.3, 0.3 }, { 0, 1.85, 0 }, nil, rgb(90, 200, 255), 0, "Ball" } } },
	{ g = "HATS", label = "Hard hat", pcs = {
		{ HEAD, { 2.0, 0.55, 2.0 }, { 0, 0.72, 0 }, nil, rgb(250, 200, 30) },
		{ HEAD, { 0.3, 0.2, 2.0 }, { 0, 1.02, 0 }, nil, rgb(250, 200, 30) },
		{ HEAD, { 2.0, 0.12, 0.9 }, { 0, 0.5, -0.75 }, nil, rgb(250, 200, 30) } } },
	{ g = "HATS", label = "Knight helmet", pcs = {
		{ HEAD, { 2.1, 1.3, 2.1 }, { 0, 0.15, 0 }, nil, rgb(160, 165, 175), 0, "Block", "Metal" },
		{ HEAD, { 1.6, 0.14, 0.1 }, { 0, 0.1, -1.06 }, nil, rgb(20, 20, 24) },
		{ HEAD, { 0.25, 0.5, 1.3 }, { 0, 1.0, 0 }, nil, rgb(200, 30, 40) } } },
	{ g = "HATS", label = "Propeller cap", pcs = {
		{ HEAD, { 2.05, 0.6, 2.05 }, { 0, 0.58, 0 }, nil, rgb(235, 60, 70) },
		{ HEAD, { 0.12, 0.3, 0.12 }, { 0, 1.0, 0 }, nil, rgb(150, 150, 160) },
		{ HEAD, { 1.7, 0.05, 0.28 }, { 0, 1.2, 0 }, nil, rgb(255, 220, 60) },
		{ HEAD, { 0.28, 0.05, 1.7 }, { 0, 1.2, 0 }, nil, rgb(90, 170, 255) } } },
	{ g = "HATS", label = "Straw hat", pcs = {
		{ HEAD, { 2.9, 0.08, 2.9 }, { 0, 0.55, 0 }, nil, rgb(225, 200, 130) },
		{ HEAD, { 1.5, 0.5, 1.5 }, { 0, 0.82, 0 }, nil, rgb(225, 200, 130) },
		{ HEAD, { 1.56, 0.12, 1.56 }, { 0, 0.68, 0 }, nil, rgb(190, 50, 50) } } },
	{ g = "HATS", label = "Bucket hat", pcs = {
		{ HEAD, { 2.5, 0.08, 2.5 }, { 0, 0.4, 0 }, nil, rgb(90, 140, 90) },
		{ HEAD, { 2.0, 0.6, 2.0 }, { 0, 0.7, 0 }, nil, rgb(90, 140, 90) } } },
	{ g = "HATS", label = "Beret", pcs = {
		{ HEAD, { 2.0, 0.28, 2.0 }, { 0, 0.6, 0 }, nil, rgb(120, 30, 50) },
		{ HEAD, { 1.5, 0.28, 1.5 }, { 0, 0.86, 0 }, nil, rgb(120, 30, 50) },
		{ HEAD, { 0.14, 0.18, 0.14 }, { 0, 1.05, 0 }, nil, rgb(120, 30, 50) } } },
	{ g = "HATS", label = "Ninja headband", pcs = {
		{ HEAD, { 2.05, 0.28, 2.05 }, { 0, 0.32, 0 }, nil, rgb(25, 25, 30) },
		{ HEAD, { 0.7, 0.3, 0.05 }, { 0, 0.32, -1.04 }, nil, rgb(190, 195, 205), 0, "Block", "Metal" } } },
	{ g = "HATS", label = "Bear ears", pcs = {
		{ HEAD, { 0.7, 0.7, 0.35 }, { 0.45, 0.6, 0 }, nil, rgb(120, 80, 45), 0, "Ball" },
		{ HEAD, { 0.7, 0.7, 0.35 }, { -0.45, 0.6, 0 }, nil, rgb(120, 80, 45), 0, "Ball" },
		{ HEAD, { 0.4, 0.4, 0.2 }, { 0.45, 0.6, -0.08 }, nil, rgb(230, 170, 150), 0, "Ball" },
		{ HEAD, { 0.4, 0.4, 0.2 }, { -0.45, 0.6, -0.08 }, nil, rgb(230, 170, 150), 0, "Ball" } } },
	{ g = "HATS", label = "Antlers", pcs = {
		{ HEAD, { 0.14, 1.0, 0.14 }, { 0.4, 1.0, 0 }, { 0, 0, -12 }, rgb(130, 90, 50) },
		{ HEAD, { 0.14, 1.0, 0.14 }, { -0.4, 1.0, 0 }, { 0, 0, 12 }, rgb(130, 90, 50) },
		{ HEAD, { 0.12, 0.55, 0.12 }, { 0.62, 1.2, 0 }, { 0, 0, -50 }, rgb(130, 90, 50) },
		{ HEAD, { 0.12, 0.55, 0.12 }, { -0.62, 1.2, 0 }, { 0, 0, 50 }, rgb(130, 90, 50) },
		{ HEAD, { 0.12, 0.45, 0.12 }, { 0.33, 1.35, 0 }, { 0, 0, 35 }, rgb(130, 90, 50) },
		{ HEAD, { 0.12, 0.45, 0.12 }, { -0.33, 1.35, 0 }, { 0, 0, -35 }, rgb(130, 90, 50) } } },
	{ g = "HATS", label = "Flower crown", pcs = {
		{ HEAD, { 2.0, 0.12, 2.0 }, { 0, 0.55, 0 }, nil, rgb(70, 140, 70) },
		{ HEAD, { 0.38, 0.38, 0.38 }, { -0.7, 0.65, -0.9 }, nil, rgb(255, 120, 170), 0, "Ball" },
		{ HEAD, { 0.38, 0.38, 0.38 }, { -0.35, 0.68, -0.95 }, nil, rgb(255, 220, 80), 0, "Ball" },
		{ HEAD, { 0.38, 0.38, 0.38 }, { 0, 0.7, -0.98 }, nil, rgb(245, 245, 250), 0, "Ball" },
		{ HEAD, { 0.38, 0.38, 0.38 }, { 0.35, 0.68, -0.95 }, nil, rgb(170, 110, 240), 0, "Ball" },
		{ HEAD, { 0.38, 0.38, 0.38 }, { 0.7, 0.65, -0.9 }, nil, rgb(255, 150, 70), 0, "Ball" } } },
	{ g = "HATS", label = "Space helmet", pcs = {
		{ HEAD, { 2.7, 2.7, 2.7 }, { 0, 0, 0 }, nil, rgb(180, 220, 255), 0.75, "Ball", "Glass" } } },
	{ g = "HAIR", label = "Short hair", pcs = {
		{ HEAD, { 2.05, 0.5, 2.05 }, { 0, 0.55, 0 }, nil, rgb(90, 60, 40) } } },
	{ g = "HAIR", label = "Spiky hair", pcs = {
		{ HEAD, { 2.05, 0.4, 2.05 }, { 0, 0.55, 0 }, nil, rgb(30, 30, 36) },
		{ HEAD, { 0.4, 0.8, 0.4 }, { 0, 1.0, 0 }, nil, rgb(30, 30, 36) },
		{ HEAD, { 0.4, 0.7, 0.4 }, { 0.4, 0.95, 0.3 }, { 0, 0, -15 }, rgb(30, 30, 36) },
		{ HEAD, { 0.4, 0.7, 0.4 }, { -0.4, 0.95, 0.3 }, { 0, 0, 15 }, rgb(30, 30, 36) },
		{ HEAD, { 0.4, 0.7, 0.4 }, { 0.4, 0.95, -0.3 }, { 0, 0, -15 }, rgb(30, 30, 36) },
		{ HEAD, { 0.4, 0.7, 0.4 }, { -0.4, 0.95, -0.3 }, { 0, 0, 15 }, rgb(30, 30, 36) } } },
	{ g = "HAIR", label = "Mohawk", pcs = {
		{ HEAD, { 0.3, 0.6, 2.0 }, { 0, 0.8, 0 }, nil, rgb(220, 40, 60) } } },
	{ g = "HAIR", label = "Afro", pcs = {
		{ HEAD, { 2.5, 2.5, 2.5 }, { 0, 0.45, 0 }, nil, rgb(45, 30, 25), 0, "Ball" } } },
	{ g = "HAIR", label = "Hair bun", pcs = {
		{ HEAD, { 2.05, 0.45, 2.05 }, { 0, 0.55, 0 }, nil, rgb(90, 60, 40) },
		{ HEAD, { 0.85, 0.85, 0.85 }, { 0, 1.0, 0.2 }, nil, rgb(90, 60, 40), 0, "Ball" } } },
	{ g = "HAIR", label = "Pigtails", pcs = {
		{ HEAD, { 2.05, 0.45, 2.05 }, { 0, 0.55, 0 }, nil, rgb(240, 190, 80) },
		{ HEAD, { 0.45, 1.3, 0.45 }, { 0.55, -0.25, 0.1 }, nil, rgb(240, 190, 80) },
		{ HEAD, { 0.45, 1.3, 0.45 }, { -0.55, -0.25, 0.1 }, nil, rgb(240, 190, 80) },
		{ HEAD, { 0.5, 0.14, 0.5 }, { 0.55, 0.35, 0.1 }, nil, rgb(220, 40, 60) },
		{ HEAD, { 0.5, 0.14, 0.5 }, { -0.55, 0.35, 0.1 }, nil, rgb(220, 40, 60) } } },
	{ g = "HAIR", label = "Ponytail", pcs = {
		{ HEAD, { 2.05, 0.45, 2.05 }, { 0, 0.55, 0 }, nil, rgb(90, 60, 40) },
		{ HEAD, { 0.5, 1.4, 0.5 }, { 0, -0.2, 0.75 }, { 15, 0, 0 }, rgb(90, 60, 40) },
		{ HEAD, { 0.55, 0.14, 0.55 }, { 0, 0.4, 0.75 }, nil, rgb(220, 40, 60) } } },
	{ g = "HAIR", label = "Long hair", pcs = {
		{ HEAD, { 2.05, 0.5, 2.05 }, { 0, 0.55, 0 }, nil, rgb(60, 40, 30) },
		{ HEAD, { 1.9, 2.0, 0.35 }, { 0, -0.6, 0.6 }, nil, rgb(60, 40, 30) },
		{ HEAD, { 0.3, 1.5, 1.0 }, { 0.55, -0.35, 0.1 }, nil, rgb(60, 40, 30) },
		{ HEAD, { 0.3, 1.5, 1.0 }, { -0.55, -0.35, 0.1 }, nil, rgb(60, 40, 30) } } },
	{ g = "FACE", label = "Glasses", pcs = { { HEAD, { 1.7, 0.24, 0.1 }, { 0, 0.1, -0.5 }, nil, rgb(20, 20, 24) } } },
	{ g = "FACE", label = "Sunglasses", pcs = { { HEAD, { 1.8, 0.36, 0.12 }, { 0, 0.1, -0.5 }, nil, rgb(10, 10, 12) } } },
	{ g = "FACE", label = "Mask", pcs = { { HEAD, { 1.5, 0.6, 0.12 }, { 0, -0.15, -0.5 }, nil, rgb(20, 20, 24) } } },
	{ g = "FACE", label = "Bandana", pcs = { { HEAD, { 2.0, 0.5, 2.0 }, { 0, 0.15, 0 }, nil, rgb(200, 40, 60) } } },
	{ g = "FACE", label = "Beard", pcs = { { HEAD, { 1.4, 0.55, 0.35 }, { 0, -0.4, -0.42 }, nil, rgb(70, 45, 30) } } },
	{ g = "FACE", label = "Monocle", pcs = {
		{ HEAD, { 0.06, 0.5, 0.5 }, { -0.2, 0.12, -0.52 }, { 0, 90, 0 }, rgb(240, 200, 60), 0.4, "Cylinder", "Metal" },
		{ HEAD, { 0.04, 0.6, 0.04 }, { -0.2, -0.2, -0.5 }, nil, rgb(240, 200, 60) } } },
	{ g = "FACE", label = "Eyepatch", pcs = {
		{ HEAD, { 0.5, 0.4, 0.08 }, { 0.2, 0.1, -0.52 }, nil, rgb(20, 20, 24) },
		{ HEAD, { 2.04, 0.07, 1.04 }, { 0, 0.2, 0 }, nil, rgb(20, 20, 24) } } },
	{ g = "FACE", label = "Mustache", pcs = {
		{ HEAD, { 0.9, 0.16, 0.1 }, { 0, -0.22, -0.52 }, nil, rgb(60, 40, 30) },
		{ HEAD, { 0.2, 0.14, 0.1 }, { 0.42, -0.3, -0.52 }, nil, rgb(60, 40, 30) },
		{ HEAD, { 0.2, 0.14, 0.1 }, { -0.42, -0.3, -0.52 }, nil, rgb(60, 40, 30) } } },
	{ g = "FACE", label = "Clown nose", pcs = {
		{ HEAD, { 0.34, 0.34, 0.34 }, { 0, -0.02, -0.55 }, nil, rgb(230, 40, 50), 0, "Ball" } } },
	{ g = "FACE", label = "Goggles", pcs = {
		{ HEAD, { 2.04, 0.2, 1.04 }, { 0, 0.2, 0 }, nil, rgb(60, 60, 66) },
		{ HEAD, { 0.08, 0.5, 0.5 }, { 0.22, 0.2, -0.55 }, { 0, 90, 0 }, rgb(90, 200, 255), 0.3, "Cylinder" },
		{ HEAD, { 0.08, 0.5, 0.5 }, { -0.22, 0.2, -0.55 }, { 0, 90, 0 }, rgb(90, 200, 255), 0.3, "Cylinder" } } },
	{ g = "FACE", label = "Fangs", pcs = {
		{ HEAD, { 0.1, 0.2, 0.06 }, { 0.12, -0.28, -0.52 }, nil, rgb(245, 245, 250) },
		{ HEAD, { 0.1, 0.2, 0.06 }, { -0.12, -0.28, -0.52 }, nil, rgb(245, 245, 250) } } },
	{ g = "BODY", label = "Backpack", pcs = { { UP, { 1.4, 1.3, 0.6 }, { 0, 0, 0.62 }, nil, rgb(120, 70, 30) } } },
	{ g = "BODY", label = "Cape", pcs = { { UP, { 1.8, 2.1, 0.1 }, { 0, -0.3, 0.62 }, nil, rgb(150, 20, 40) } } },
	{ g = "BODY", label = "Wings", pcs = {
		{ UP, { 0.12, 1.7, 1.2 }, { 0.75, 0.3, 0.55 }, { 0, 25, 0 }, rgb(245, 245, 250), 0.2 },
		{ UP, { 0.12, 1.7, 1.2 }, { -0.75, 0.3, 0.55 }, { 0, -25, 0 }, rgb(245, 245, 250), 0.2 } } },
	{ g = "BODY", label = "Sword on back", pcs = {
		{ UP, { 0.12, 2.8, 0.12 }, { 0, 0.15, 0.7 }, { 0, 0, 35 }, rgb(180, 180, 190) },
		{ UP, { 0.32, 0.45, 0.32 }, { -0.45, 0.85, 0.7 }, { 0, 0, 35 }, rgb(90, 50, 20) } } },
	{ g = "BODY", label = "Scarf", pcs = { { UP, { 1.2, 0.3, 1.2 }, { 0, 0.52, 0 }, nil, rgb(200, 50, 50) } } },
	{ g = "BODY", label = "Chain", pcs = { { UP, { 0.95, 0.14, 0.14 }, { 0, -0.15, -0.52 }, nil, rgb(240, 200, 60), 0, "Block", "Foil" } } },
	{ g = "BODY", label = "Belt", pcs = {
		{ LO, { 1.1, 0.22, 1.1 }, { 0, -0.4, 0 }, nil, rgb(35, 30, 28) },
		{ LO, { 0.28, 0.26, 0.1 }, { 0, -0.4, -0.52 }, nil, rgb(240, 200, 60) } } },
	{ g = "BODY", label = "Jetpack", pcs = {
		{ UP, { 0.42, 1.0, 0.42 }, { 0.45, 0, 0.7 }, nil, rgb(150, 150, 160), 0, "Cylinder" },
		{ UP, { 0.42, 1.0, 0.42 }, { -0.45, 0, 0.7 }, nil, rgb(150, 150, 160), 0, "Cylinder" } } },
	{ g = "BODY", label = "Tail", pcs = { { LO, { 0.18, 0.18, 0.95 }, { 0, -0.3, 0.62 }, nil, rgb(120, 70, 30) } } },
	{ g = "BODY", label = "3D Jacket", pcs = {
		{ UP, { 1.14, 1.1, 1.14 }, { 0, 0, 0 }, nil, rgb(55, 70, 130) },
		{ AL, { 1.14, 1.06, 1.14 }, { 0, 0, 0 }, nil, rgb(45, 58, 110) },
		{ AR, { 1.14, 1.06, 1.14 }, { 0, 0, 0 }, nil, rgb(45, 58, 110) },
		{ AL2, { 1.1, 1.0, 1.1 }, { 0, 0, 0 }, nil, rgb(55, 70, 130) },
		{ AR2, { 1.1, 1.0, 1.1 }, { 0, 0, 0 }, nil, rgb(55, 70, 130) } } },
	{ g = "BODY", label = "Shoulder pads", pcs = {
		{ AL, { 1.0, 0.7, 1.0 }, { 0, 0.45, 0 }, nil, rgb(150, 155, 165), 0, "Ball", "Metal" },
		{ AR, { 1.0, 0.7, 1.0 }, { 0, 0.45, 0 }, nil, rgb(150, 155, 165), 0, "Ball", "Metal" } } },
	{ g = "BODY", label = "Chest armor", pcs = {
		{ UP, { 1.2, 1.1, 0.3 }, { 0, 0, -0.55 }, nil, rgb(150, 155, 165), 0, "Block", "Metal" },
		{ UP, { 1.3, 0.18, 0.32 }, { 0, 0.5, -0.55 }, nil, rgb(240, 200, 60), 0, "Block", "Metal" } } },
	{ g = "BODY", label = "Bow tie", pcs = {
		{ UP, { 0.7, 0.28, 0.12 }, { 0, 0.42, -0.53 }, nil, rgb(190, 30, 50) },
		{ UP, { 0.18, 0.2, 0.14 }, { 0, 0.42, -0.53 }, nil, rgb(150, 20, 40) } } },
	{ g = "BODY", label = "Necktie", pcs = {
		{ UP, { 0.25, 1.0, 0.1 }, { 0, 0, -0.54 }, nil, rgb(190, 30, 50) },
		{ UP, { 0.3, 0.2, 0.12 }, { 0, 0.44, -0.54 }, nil, rgb(150, 20, 40) } } },
	{ g = "BODY", label = "Medal", pcs = {
		{ UP, { 0.06, 0.35, 0.35 }, { 0.25, 0.15, -0.53 }, { 0, 90, 0 }, rgb(240, 200, 60), 0, "Cylinder", "Metal" },
		{ UP, { 0.18, 0.45, 0.04 }, { 0.25, 0.4, -0.52 }, nil, rgb(40, 80, 200) } } },
	{ g = "BODY", label = "Shield on back", pcs = {
		{ UP, { 1.5, 1.7, 0.18 }, { 0, 0, 0.62 }, nil, rgb(150, 35, 40) },
		{ UP, { 0.2, 0.5, 0.5 }, { 0, 0, 0.75 }, { 0, 90, 0 }, rgb(240, 200, 60), 0, "Cylinder", "Metal" } } },
	{ g = "BODY", label = "Fanny pack", pcs = {
		{ LO, { 1.0, 0.45, 0.35 }, { 0, -0.2, -0.62 }, nil, rgb(40, 120, 200) } } },
	{ g = "BODY", label = "Tutu", pcs = {
		{ LO, { 2.0, 0.15, 2.0 }, { 0, -0.4, 0 }, nil, rgb(255, 140, 200) } } },
	{ g = "HANDS & FEET", label = "Boots", pcs = {
		{ FL, { 0.85, 0.55, 1.05 }, { 0, -0.35, 0.05 }, nil, rgb(85, 50, 25) },
		{ FR, { 0.85, 0.55, 1.05 }, { 0, -0.35, 0.05 }, nil, rgb(85, 50, 25) } } },
	{ g = "HANDS & FEET", label = "3D gloves", pcs = {
		{ HL, { 0.75, 0.55, 0.75 }, { 0, -0.35, 0 }, nil, rgb(25, 25, 30) },
		{ HR, { 0.75, 0.55, 0.75 }, { 0, -0.35, 0 }, nil, rgb(25, 25, 30) } } },
	{ g = "HANDS & FEET", label = "Wristbands", pcs = {
		{ AL2, { 0.72, 0.26, 0.72 }, { 0, -0.3, 0 }, nil, rgb(245, 245, 250) },
		{ AR2, { 0.72, 0.26, 0.72 }, { 0, -0.3, 0 }, nil, rgb(245, 245, 250) } } },
	{ g = "HANDS & FEET", label = "Ankle socks", pcs = {
		{ LL2, { 0.72, 0.35, 0.72 }, { 0, -0.3, 0 }, nil, rgb(245, 245, 250) },
		{ LR2, { 0.72, 0.35, 0.72 }, { 0, -0.3, 0 }, nil, rgb(245, 245, 250) } } },
	{ g = "PICTURE STICKERS", label = "Face sticker", sticker = true, pcs = { { HEAD, { 1.4, 1.4, 0.05 }, { 0, 0, -0.55 } } } },
	{ g = "PICTURE STICKERS", label = "Chest badge", sticker = true, pcs = { { UP, { 1.5, 1.5, 0.05 }, { 0, 0.05, -0.54 } } } },
	{ g = "PICTURE STICKERS", label = "Back poster", sticker = true, pcs = { { UP, { 2.0, 2.2, 0.05 }, { 0, 0, 0.55 } } } },
	{ g = "PICTURE STICKERS", label = "Hat picture", sticker = true, pcs = { { HEAD, { 1.8, 0.05, 1.8 }, { 0, 0.55, 0 } } } },
}
S.premade = {}

-- ===== ANIMATED WINGS, SPINNING HALO AND GLOW (flap when you jump, sway when idle, sweep back when you run) =====
do
	local WG = { flap = 1, speed = 1, scale = 1, style = nil, haloWanted = false, auraWanted = false,
		feathers = {}, parts = {}, hparts = {}, amp = 9, rate = 0.7, back = 0.25, phase = 0 }
	S.WG = WG
	local WSTYLES = {
		{ "Angel", { c1 = rgb(252, 252, 255), c2 = rgb(255, 238, 180), w = 0.55, spread = { -8, 100 },
			len = { 1.9, 2.4, 2.8, 3.1, 3.2, 3.0, 2.6, 2.1 }, glow = rgb(255, 240, 170) } },
		{ "Gold", { c1 = rgb(255, 205, 70), c2 = rgb(255, 245, 170), mat = "Foil", w = 0.55, spread = { -8, 100 },
			len = { 1.9, 2.4, 2.8, 3.1, 3.2, 3.0, 2.6, 2.1 }, glow = rgb(255, 220, 90) } },
		{ "Demon", { c1 = rgb(28, 8, 12), c2 = rgb(175, 14, 24), w = 0.85, spread = { 0, 88 },
			len = { 2.2, 3.0, 3.6, 3.8, 3.2, 2.4 }, glow = rgb(255, 50, 40) } },
		{ "Dragon", { c1 = rgb(30, 110, 70), c2 = rgb(235, 150, 40), w = 0.9, spread = { 0, 90 },
			len = { 2.0, 2.8, 3.4, 3.6, 3.0, 2.2 }, glow = rgb(255, 150, 40) } },
		{ "Fairy", { c1 = rgb(180, 225, 255), c2 = rgb(255, 185, 235), tr = 0.35, w = 1.0, spread = { 10, 75 },
			len = { 1.3, 2.0, 1.9, 1.3 }, glow = rgb(255, 200, 255) } },
		{ "Cyber", { c1 = rgb(0, 230, 255), c2 = rgb(150, 80, 255), mat = "Neon", w = 0.3, spread = { 0, 95 },
			len = { 2.0, 2.6, 3.0, 3.2, 3.0, 2.6, 2.0 }, glow = rgb(0, 230, 255) } },
		{ "Phoenix", { c1 = rgb(255, 110, 20), c2 = rgb(255, 235, 90), mat = "Neon", w = 0.5, spread = { -8, 100 },
			len = { 1.9, 2.4, 2.8, 3.1, 3.2, 3.0, 2.6, 2.1 }, glow = rgb(255, 150, 40), fire = true } },
		{ "Ice", { c1 = rgb(200, 240, 255), c2 = rgb(255, 255, 255), mat = "Glass", tr = 0.15, w = 0.6, spread = { -5, 95 },
			len = { 1.8, 2.3, 2.7, 3.0, 3.1, 2.9, 2.5, 2.0 }, glow = rgb(190, 235, 255) } },
	}
	S.wingStyles = {}
	for _, s in ipairs(WSTYLES) do S.wingStyles[#S.wingStyles + 1] = s[1] end

	local function mk(name, size, color, mat, tr, base)
		local p = Instance.new("Part")
		p.Name = name
		p.Anchored = false
		p.CanCollide = false
		p.CanQuery = false
		p.CanTouch = false
		p.Massless = true
		p.Size = size
		p.Color = color
		p.TopSurface = Enum.SurfaceType.Smooth
		p.BottomSurface = Enum.SurfaceType.Smooth
		p.Material = Enum.Material.SmoothPlastic
		if mat then pcall(function() p.Material = Enum.Material[mat] end) end
		p.Transparency = tr or 0
		p.CFrame = base.CFrame
		p.Parent = base.Parent
		return p
	end
	local function fixedWeld(a, b, c0)
		local w = Instance.new("Weld")
		w.Part0 = a
		w.Part1 = b
		w.C0 = c0
		w.Parent = b
		return w
	end

	local function stop()
		if not WG.hb then return end
		if #WG.feathers == 0 and not WG.haloBase then
			WG.hb:Disconnect()
			WG.hb = nil
		end
	end
	local function step(dt)
		local c = char()
		if not c then return end
		local h = hum()
		local rp = c:FindFirstChild("HumanoidRootPart")
		local air = h and h.FloorMaterial == Enum.Material.Air
		local spd = 0
		if rp then
			local v = rp.AssemblyLinearVelocity
			spd = Vector3.new(v.X, 0, v.Z).Magnitude
		end
		local amp, rate, back
		if air then amp, rate, back = 32, 2.6, 0.12
		elseif spd > 12 then amp, rate, back = 6, 1.2, 0.8
		else amp, rate, back = 9, 0.7, 0.25 end
		amp = amp * WG.flap
		rate = rate * WG.speed
		local a = math.min(1, dt * 6)
		WG.amp = WG.amp + (amp - WG.amp) * a
		WG.rate = WG.rate + (rate - WG.rate) * a
		WG.back = WG.back + (back - WG.back) * a
		WG.phase = WG.phase + dt * WG.rate * math.pi * 2
		for _, f in ipairs(WG.feathers) do
			if f.w.Parent then
				local frac = f.i / f.n
				local flap = math.rad(WG.amp) * math.sin(WG.phase - f.i * 0.28) * (0.3 + 0.7 * frac)
				local ang = f.phi + flap
				local zr = (f.side == 1) and ang or (math.pi - ang)
				f.w.C0 = CFrame.new(f.px * f.side, f.py, f.pz + f.zo)
					* CFrame.Angles(0, -f.side * WG.back, 0)
					* CFrame.Angles(0, 0, zr)
					* CFrame.new(f.L * 0.25, 0, 0)
			end
		end
		if WG.haloBase and WG.haloBase.Parent and WG.haloWeld and WG.haloWeld.Parent then
			local head = WG.haloWeld.Part0
			if head then
				local t = os.clock()
				WG.haloWeld.C0 = CFrame.new(0, head.Size.Y / 2 + 0.8 * WG.haloK + 0.07 * math.sin(t * 2), 0) * CFrame.Angles(0, t * 1.4, 0)
			end
		end
	end
	local function start()
		if not WG.hb then WG.hb = RunService.Heartbeat:Connect(step) end
	end

	local function clearWings()
		for _, p in ipairs(WG.parts) do kill(p) end
		WG.parts, WG.feathers, WG.style = {}, {}, nil
		stop()
	end
	local function clearHalo()
		for _, p in ipairs(WG.hparts) do kill(p) end
		WG.hparts, WG.haloBase, WG.haloWeld = {}, nil, nil
		stop()
	end
	local function setAura(on)
		WG.auraWanted = on and true or false
		if WG.aura then kill(WG.aura) WG.aura = nil end
		if not on then return end
		local torso = find(UP)[1]
		if not torso then return end
		local glow, fire = rgb(255, 235, 150), false
		for _, s in ipairs(WSTYLES) do
			if s[1] == WG.style then glow, fire = s[2].glow, s[2].fire end
		end
		local e = Instance.new("ParticleEmitter")
		e.Texture = fire and "rbxasset://textures/particles/fire_main.dng" or "rbxasset://textures/particles/sparkles_main.dng"
		e.Rate = 14
		e.Lifetime = NumberRange.new(1.2, 2.2)
		e.Speed = NumberRange.new(0.5, 2)
		e.SpreadAngle = Vector2.new(180, 180)
		e.Color = ColorSequence.new(glow)
		e.LightEmission = 1
		e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 0) })
		e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
		e.Acceleration = Vector3.new(0, 1.5, 0)
		e.Parent = torso
		WG.aura = e
	end
	local function setHalo(on)
		WG.haloWanted = on and true or false
		clearHalo()
		if not on then return end
		local head = find(HEAD)[1]
		if not head then say("No body yet.") return end
		local k = math.max(0.6, head.Size.X / 2)
		WG.haloK = k
		local base = mk("Halo27", Vector3.new(0.2, 0.2, 0.2), rgb(255, 225, 100), "Neon", 1, head)
		WG.haloBase = base
		WG.hparts[#WG.hparts + 1] = base
		WG.haloWeld = fixedWeld(head, base, CFrame.new(0, head.Size.Y / 2 + 0.8 * k, 0))
		local n = 16
		for i = 1, n do
			local th = (i - 1) / n * math.pi * 2
			local seg = mk("Halo27", Vector3.new(0.36 * k, 0.13 * k, 0.13 * k), rgb(255, 225, 100), "Neon", 0, head)
			fixedWeld(base, seg, CFrame.new(math.cos(th) * 0.9 * k, 0, math.sin(th) * 0.9 * k) * CFrame.Angles(0, -(th + math.pi / 2), 0))
			WG.hparts[#WG.hparts + 1] = seg
		end
		local lt = Instance.new("PointLight")
		lt.Color = rgb(255, 225, 100)
		lt.Brightness = 1.2
		lt.Range = 10
		lt.Parent = base
		start()
	end
	local function build(name, scale)
		local st
		for _, s in ipairs(WSTYLES) do
			if s[1] == name then st = s[2] end
		end
		if not st then return false end
		clearWings()
		local c = char()
		local torso = find(UP)[1]
		if not c or not torso then say("No body yet.") return false end
		WG.scale = scale or WG.scale or 1
		local ts = torso.Size
		local k = WG.scale * math.max(0.6, ts.Y / 2)
		local n = #st.len
		local mat, tr = st.mat or "SmoothPlastic", st.tr or 0
		for _, side in ipairs({ 1, -1 }) do
			for i = 1, n do
				local L = st.len[i] * k
				local wd = st.w * k
				local th = 0.09 * k
				local col = st.c1:Lerp(st.c2, (i - 1) / math.max(1, n - 1))
				local A = mk("Wing27", Vector3.new(L * 0.5, wd, th), col, mat, tr, torso)
				local B = mk("Wing27", Vector3.new(L * 0.3, wd * 0.75, th), col, mat, tr, torso)
				local C2 = mk("Wing27", Vector3.new(L * 0.2, wd * 0.45, th), col, mat, tr, torso)
				fixedWeld(A, B, CFrame.new(L * 0.4, 0, 0))
				fixedWeld(A, C2, CFrame.new(L * 0.65, 0, 0))
				local w = Instance.new("Weld")
				w.Part0 = torso
				w.Part1 = A
				w.Parent = A
				if st.fire then
					local fi = Instance.new("Fire")
					fi.Size = 2 * k
					fi.Heat = 6
					fi.Color = st.c1
					fi.SecondaryColor = st.c2
					fi.Parent = C2
				end
				WG.parts[#WG.parts + 1] = A
				WG.parts[#WG.parts + 1] = B
				WG.parts[#WG.parts + 1] = C2
				local phi = math.rad(st.spread[1] + (st.spread[2] - st.spread[1]) * (i - 1) / math.max(1, n - 1))
				WG.feathers[#WG.feathers + 1] = {
					w = w, i = i, n = n, side = side, L = L, phi = phi,
					px = 0.3 * ts.X, py = 0.15 * ts.Y, pz = ts.Z / 2 + 0.05, zo = (i - 1) * 0.012 * k,
				}
			end
		end
		WG.style = name
		if WG.auraWanted then setAura(true) end
		start()
		return true
	end
	S.wingsBuild = build
	S.wingsOff = clearWings
	S.haloSet = setHalo
	S.auraSet = setAura
	S.wingsClear = function()
		clearWings()
		clearHalo()
		setAura(false)
	end
	conn(player.CharacterAdded, function()
		local st, ha, au = WG.style, WG.haloWanted, WG.auraWanted
		WG.parts, WG.feathers, WG.hparts, WG.haloBase, WG.haloWeld, WG.aura = {}, {}, {}, nil, nil, nil
		task.delay(2, function()
			if st then build(st, WG.scale) end
			if ha then setHalo(true) end
			if au then setAura(true) end
		end)
	end)
end

local function togglePremade(item, colorTxt, scale)
	local key = item.label
	if S.premade[key] then
		for _, e in ipairs(S.premade[key]) do removeEntry(e) end
		S.premade[key] = nil
		if S.refreshPieces then S.refreshPieces() end
		say(key .. " is off.")
		return
	end
	if not char() then say("No body yet.") return end
	if item.sticker and not S.pic then say("Pick a picture first (Picture page), then press this again.") return end
	local over = parseColor(colorTxt, nil)
	S.premade[key] = {}
	local count = 0
	for _, pc in ipairs(item.pcs) do
		local spec = {
			group = pc[1], size = V(pc[2]), off = V(pc[3]), rot = V(pc[4] or { 0, 0, 0 }),
			color = over or pc[5] or DARK, tr = pc[6] or 0, shape = pc[7] or "Block", mat = pc[8],
			frac = true, pic = item.sticker and "sticker" or (S.picOnPieces and "decal" or nil),
		}
		local e = addPiece(spec, scale)
		e.premadeKey = key
		count = count + #e.parts
		S.premade[key][#S.premade[key] + 1] = e
	end
	if count == 0 then
		for _, e in ipairs(S.premade[key]) do removeEntry(e) end
		S.premade[key] = nil
		say("No matching body part found for " .. key .. ".")
	else
		say(key .. " is on. Tap it again to take it off.")
		if S.setLast then
			S.setLast(key, "fake", function()
				for _, e2 in ipairs(S.premade[key] or {}) do removeEntry(e2) end
				S.premade[key] = nil
			end)
		end
	end
	if S.refreshPieces then S.refreshPieces() end
end

-- =====================================================================
--  SHADERS (no AI, no internet, no errors)
-- =====================================================================
local FXN = "RS27_"
local function clearFx()
	for _, o in ipairs(Lighting:GetChildren()) do
		if string.sub(o.Name, 1, #FXN) == FXN then kill(o) end
	end
end

local function lightSave()
	if S.lightOld then return end
	S.lightOld = {}
	for _, k in ipairs({ "Brightness", "Ambient", "OutdoorAmbient", "ClockTime", "FogEnd", "FogStart", "FogColor", "ExposureCompensation", "GlobalShadows", "ColorShift_Top", "EnvironmentDiffuseScale", "EnvironmentSpecularScale" }) do
		pcall(function() S.lightOld[k] = Lighting[k] end)
	end
end

local function worldOff()
	clearFx()
	for k, v in pairs(S.lightOld or {}) do
		pcall(function() Lighting[k] = v end)
	end
	S.lightOld = nil
	S.worldOn = nil
	say("World shader is off.")
end

local function fx(class, props)
	local o = Instance.new(class)
	o.Name = FXN .. class
	for k, v in pairs(props) do pcall(function() o[k] = v end) end
	o.Parent = Lighting
	return o
end

local WORLD = {
	{ "Sunset", { "sunset", "evening", "orange", "warm", "dusk" }, { ClockTime = 17.6, Brightness = 2, Ambient = rgb(120, 80, 70), OutdoorAmbient = rgb(150, 100, 80), ColorShift_Top = rgb(255, 150, 80) },
		{ cc = { Saturation = 0.25, Contrast = 0.1, TintColor = rgb(255, 215, 190) }, bloom = { 0.7, 24, 0.9 }, rays = { 0.25, 0.8 } } },
	{ "Night", { "night", "dark", "moon", "midnight" }, { ClockTime = 0, Brightness = 1, Ambient = rgb(30, 35, 70), OutdoorAmbient = rgb(40, 45, 90) },
		{ cc = { Brightness = -0.03, Contrast = 0.15, TintColor = rgb(190, 205, 255) }, bloom = { 0.5, 20, 1 } } },
	{ "Neon city", { "neon", "cyber", "city", "synth", "vapor", "purple" }, { ClockTime = 23, Brightness = 2, Ambient = rgb(70, 40, 120), OutdoorAmbient = rgb(90, 50, 150) },
		{ cc = { Saturation = 0.6, Contrast = 0.2, TintColor = rgb(235, 190, 255) }, bloom = { 1.4, 30, 0.6 } } },
	{ "Cinematic", { "cinematic", "movie", "film", "epic" }, { Brightness = 2.2, ExposureCompensation = 0.1 },
		{ cc = { Saturation = -0.1, Contrast = 0.25, TintColor = rgb(255, 240, 220) }, bloom = { 0.4, 22, 1 }, dof = { 0.2, 40, 0.5, 0 } } },
	{ "Anime bright", { "anime", "bright", "cute", "happy", "pastel", "soft" }, { Brightness = 3, Ambient = rgb(170, 170, 190), OutdoorAmbient = rgb(190, 190, 210) },
		{ cc = { Saturation = 0.5, Contrast = 0.05, Brightness = 0.04, TintColor = rgb(255, 235, 250) }, bloom = { 0.8, 28, 0.85 } } },
	{ "Horror", { "horror", "scary", "creepy", "spooky", "fear" }, { ClockTime = 2, Brightness = 0.5, Ambient = rgb(20, 10, 10), OutdoorAmbient = rgb(25, 10, 10), FogColor = rgb(25, 10, 10), FogEnd = 220, FogStart = 10 },
		{ cc = { Saturation = -0.4, Contrast = 0.3, TintColor = rgb(255, 200, 200), Brightness = -0.05 } } },
	{ "Underwater", { "underwater", "water", "ocean", "sea", "blue", "aqua" }, { Brightness = 1.5, Ambient = rgb(20, 80, 120), OutdoorAmbient = rgb(30, 100, 150), FogColor = rgb(20, 90, 140), FogEnd = 260, FogStart = 0 },
		{ cc = { Saturation = 0.2, TintColor = rgb(170, 225, 255) }, blur = 6 } },
	{ "Winter", { "winter", "snow", "ice", "cold", "frozen" }, { ClockTime = 13, Brightness = 2.4, Ambient = rgb(150, 165, 190), OutdoorAmbient = rgb(170, 185, 215), FogColor = rgb(200, 215, 235), FogEnd = 700 },
		{ cc = { Saturation = -0.1, Contrast = 0.05, TintColor = rgb(215, 235, 255) }, bloom = { 0.5, 24, 0.9 } } },
	{ "Desert", { "desert", "hot", "sand", "summer", "dry" }, { ClockTime = 12.5, Brightness = 3, Ambient = rgb(160, 130, 90), OutdoorAmbient = rgb(190, 150, 100), FogColor = rgb(230, 200, 150), FogEnd = 900 },
		{ cc = { Saturation = 0.2, Contrast = 0.1, TintColor = rgb(255, 235, 195) }, rays = { 0.3, 0.9 } } },
	{ "Dream", { "dream", "glow", "magic", "fantasy", "fairy" }, { ClockTime = 19, Brightness = 2, Ambient = rgb(120, 100, 150), OutdoorAmbient = rgb(150, 120, 180) },
		{ cc = { Saturation = 0.35, TintColor = rgb(255, 215, 255) }, bloom = { 1.2, 40, 0.7 }, blur = 2 } },
	{ "Black & white", { "black", "white", "bw", "grey", "gray", "noir" }, { Brightness = 2 },
		{ cc = { Saturation = -1, Contrast = 0.2 } } },
	{ "Fullbright", { "fullbright", "light", "lamp", "see" }, { Brightness = 2, Ambient = rgb(190, 190, 200), OutdoorAmbient = rgb(190, 190, 200), GlobalShadows = false, FogEnd = 1000000 }, {} },
}

local function applyWorld(idx)
	local w = WORLD[idx]
	if not w then return end
	lightSave()
	clearFx()
	for k, v in pairs(w[3]) do pcall(function() Lighting[k] = v end) end
	local e = w[4] or {}
	if e.cc then fx("ColorCorrectionEffect", e.cc) end
	if e.bloom then fx("BloomEffect", { Intensity = e.bloom[1], Size = e.bloom[2], Threshold = e.bloom[3] }) end
	if e.rays then fx("SunRaysEffect", { Intensity = e.rays[1], Spread = e.rays[2] }) end
	if e.blur then fx("BlurEffect", { Size = e.blur }) end
	if e.dof then fx("DepthOfFieldEffect", { FarIntensity = e.dof[1], FocusDistance = e.dof[2], InFocusRadius = e.dof[3], NearIntensity = e.dof[4] }) end
	S.worldOn = w[1]
	say(w[1] .. " world shader is on.")
end

local function smartShader(text)
	text = string.lower(tostring(text or ""))
	if text == "" then say("Type a word like sunset, night, neon, horror, anime, winter...") return end
	local best, score = nil, 0
	for i, w in ipairs(WORLD) do
		local s = 0
		for _, kw in ipairs(w[2]) do
			if string.find(text, kw, 1, true) then s = s + 1 end
		end
		if string.find(text, string.lower(w[1]), 1, true) then s = s + 2 end
		if s > score then best, score = i, s end
	end
	if best then applyWorld(best) else say("I do not know that word. Try: sunset, night, neon, cinematic, anime, horror, underwater, winter, desert, dream.") end
end

-- manual world numbers (no limit)
local function setLight(prop, v)
	lightSave()
	pcall(function() Lighting[prop] = v end)
end

-- ---------- body shaders ----------
local function shSaveBase()
	if S.shSaved then return end
	S.shSaved = {}
	for _, p in ipairs(bodyParts()) do
		S.shSaved[p] = { c = p.Color, m = p.Material, t = p.Transparency, r = p.Reflectance }
	end
end

local function shStopJob()
	if S.shJob then
		pcall(function() task.cancel(S.shJob) end)
		S.shJob = nil
	end
end

local function bodyShaderOff()
	shStopJob()
	for p, s in pairs(S.shSaved or {}) do
		pcall(function()
			if p.Parent then
				p.Color, p.Material, p.Transparency, p.Reflectance = s.c, s.m, s.t, s.r
			end
		end)
	end
	S.shSaved = nil
	S.shOn = nil
	if S.picTarget == "body" then
		clearShells()
		S.picTarget = nil
	end
	say("Body shader is off.")
end

local BODYSH = {
	{ "Neon", { m = "Neon" } }, { "Glass", { t = 0.55, m = "Glass" } }, { "Metal", { m = "DiamondPlate", r = 0.3 } },
	{ "Marble", { m = "Marble" } }, { "Wood", { m = "Wood" } }, { "Ice", { m = "Ice", t = 0.15, r = 0.2 } },
	{ "Lava", { m = "CrackedLava" } }, { "Gold", { m = "Foil", c = rgb(240, 200, 60) } }, { "Ghost", { t = 0.75 } },
	{ "Rainbow", { rainbow = true } }, { "My picture", { picture = true } },
}

local function applyBodyShader(idx, col)
	local it = BODYSH[idx]
	if not it then return end
	if #bodyParts() == 0 then say("No body yet.") return end
	local o = it[2]
	if o.picture then
		if S.shSaved then bodyShaderOff() end
		wearWrap("body")
		S.shOn = it[1]
		return
	end
	shSaveBase()
	shStopJob()
	for p, s in pairs(S.shSaved) do
		if p.Parent then
			pcall(function()
				p.Color = col or o.c or s.c
				p.Material = o.m and Enum.Material[o.m] or Enum.Material.SmoothPlastic
				p.Transparency = o.t or 0
				p.Reflectance = o.r or 0
			end)
		end
	end
	if o.rainbow then
		S.shJob = task.spawn(function()
			local h = 0
			while S.alive do
				h = (h + 0.02) % 1
				for p in pairs(S.shSaved or {}) do
					pcall(function() if p.Parent then p.Color = Color3.fromHSV(h, 0.8, 1) end end)
				end
				task.wait(0.1)
			end
		end)
	end
	S.shOn = it[1]
	say(it[1] .. " body shader is on.")
end

-- =====================================================================
--  BLOCKS (your picture on blocks; type how many; delete one or all)
-- =====================================================================
local LAYOUTS = { "Grid in front", "Tower", "Ring around me", "Scatter" }
local blockSerial = 0

local function makeBlocks(n, sx, sy, sz, layout, anchored, usePic, colTxt)
	local r = root()
	if not r then say("Wait for your body.") return end
	n = math.floor(math.max(1, math.min(5000, n or 10)))
	sx, sy, sz = math.max(0.05, sx or 2), math.max(0.05, sy or 2), math.max(0.05, sz or 2)
	local col = parseColor(colTxt, rgb(70, 70, 82))
	local base = r.CFrame
	local gap = math.max(sx, sz) + 0.4
	local perRow = math.max(1, math.floor(math.sqrt(n)))
	for i = 1, n do
		local p = Instance.new("Part")
		p.Name = "PicBlock27"
		p.Size = Vector3.new(sx, sy, sz)
		p.Anchored = anchored
		p.CanCollide = true
		p.TopSurface = Enum.SurfaceType.Smooth
		p.BottomSurface = Enum.SurfaceType.Smooth
		p.Material = Enum.Material.SmoothPlastic
		p.Color = col
		local cf
		if layout == 2 then
			cf = base * CFrame.new(0, sy * (i - 0.5) - 2, -6)
		elseif layout == 3 then
			local a = (i / n) * math.pi * 2
			local rad = math.max(8, n * gap / (math.pi * 2))
			cf = base * CFrame.new(math.cos(a) * rad, sy * 0.5 - 2, math.sin(a) * rad)
		elseif layout == 4 then
			cf = base * CFrame.new(math.random(-40, 40), sy * 0.5 + math.random(0, 20), math.random(-40, 40))
		else
			local c0 = (i - 1) % perRow
			local r0 = math.floor((i - 1) / perRow)
			cf = base * CFrame.new((c0 - (perRow - 1) / 2) * gap, sy * 0.5 - 2 + r0 * 0 , -8 - r0 * gap)
		end
		p.CFrame = cf
		p.Parent = Workspace
		if usePic and S.pic then decorate(p, S.pic) end
		S.blocks[#S.blocks + 1] = p
		blockSerial = blockSerial + 1
		if i % 100 == 0 then task.wait() end
	end
	if S.refreshBlocks then S.refreshBlocks() end
	say(n .. " blocks made. You now have " .. #S.blocks .. ".")
end

local function deleteBlock(p)
	for i, b in ipairs(S.blocks) do
		if b == p then table.remove(S.blocks, i) break end
	end
	kill(p)
	if S.refreshBlocks then S.refreshBlocks() end
end

local function deleteAllBlocks()
	local n = #S.blocks
	for _, p in ipairs(S.blocks) do kill(p) end
	S.blocks = {}
	if S.refreshBlocks then S.refreshBlocks() end
	say(n .. " blocks deleted.")
end

-- tap a block in the world to delete it
local mouse = player:GetMouse()
conn(mouse.Button1Down, function()
	if not S.tapDelete then return end
	local t = mouse.Target
	if t and t.Name == "PicBlock27" then deleteBlock(t) end
end)

-- =====================================================================
--  BODY SIZE (any number, no limit) + head
-- =====================================================================
local function captureBase()
	local c = char()
	if not c then return false end
	if S.pbaseChar == c and next(S.pbase) then return true end
	S.pbase, S.mbase, S.pscale = {}, {}, {}
	S.pbaseChar = c
	local function addPart(o)
		local rec = { size = o.Size, att = {} }
		for _, a in ipairs(o:GetChildren()) do
			if a:IsA("Attachment") then rec.att[a] = a.Position end
		end
		S.pbase[o] = rec
	end
	for _, o in ipairs(c:GetChildren()) do
		if o:IsA("BasePart") and o.Name ~= "Cloth27" and o.Name ~= "Acc27" then
			addPart(o)
		elseif o:IsA("Accoutrement") then
			local hd = o:FindFirstChild("Handle")
			if hd and hd:IsA("BasePart") then addPart(hd) end
		end
	end
	for _, o in ipairs(c:GetDescendants()) do
		if o:IsA("Motor6D") or (o:IsA("Weld") and o.Name == "AccessoryWeld") then
			S.mbase[o] = { c0 = o.C0, c1 = o.C1 }
		end
	end
	local h = hum()
	S.hipBase = h and h.HipHeight or 0
	return true
end

local function vec(p)
	return S.pscale[p] or Vector3.new(1, 1, 1)
end

local function applyManual()
	for p, rec in pairs(S.pbase) do
		if p.Parent then
			local v = vec(p)
			pcall(function()
				p.Size = Vector3.new(math.max(0.01, rec.size.X * v.X), math.max(0.01, rec.size.Y * v.Y), math.max(0.01, rec.size.Z * v.Z))
				for a, pos in pairs(rec.att) do
					if a.Parent then a.Position = pos * v end
				end
			end)
		end
	end
	for m, rec in pairs(S.mbase or {}) do
		if m.Parent then
			pcall(function()
				local v0, v1 = Vector3.new(1, 1, 1), Vector3.new(1, 1, 1)
				if m.Part0 then v0 = vec(m.Part0) end
				if m.Part1 then v1 = vec(m.Part1) end
				m.C0 = CFrame.new(rec.c0.Position * v0) * (rec.c0 - rec.c0.Position)
				m.C1 = CFrame.new(rec.c1.Position * v1) * (rec.c1 - rec.c1.Position)
			end)
		end
	end
	local h = hum()
	if h and h.RigType == Enum.HumanoidRigType.R15 then
		local legs = find(LL)[1]
		local ly = legs and vec(legs).Y or 1
		pcall(function() h.HipHeight = (S.hipBase or 2) * ly end)
	end
end

local function resetManual()
	S.pscale = {}
	if next(S.pbase) then applyManual() end
	S.pbase = {}
	S.mbase = {}
	S.pbaseChar = nil
end

local function bodyReset()
	resetManual()
	if S.rebuildAfterSize then pcall(S.rebuildAfterSize) end
	say("Body and head are normal.")
end

-- whole body: wide, tall, deep, head (any number above 0, no limit)
local function bodySize(w, h, d, headv)
	if not char() then say("No body yet.") return end
	w, h, d = math.max(0.001, w or 1), math.max(0.001, h or 1), math.max(0.001, d or 1)
	resetManual()
	captureBase()
	local v = Vector3.new(w, h, d)
	for p in pairs(S.pbase) do S.pscale[p] = v end
	local hd = char():FindFirstChild("Head")
	if hd and S.pbase[hd] and headv then S.pscale[hd] = v * math.max(0.001, headv) end
	applyManual()
	if S.rebuildAfterSize then pcall(S.rebuildAfterSize) end
	say("Body size " .. tostring(w) .. " / " .. tostring(h) .. " / " .. tostring(d))
end

-- one part only
local function partSize(group, w, h, d)
	if not char() then say("No body yet.") return end
	captureBase()
	local list = find(group)
	if #list == 0 then say("That part is not on this body.") return end
	for _, p in ipairs(list) do
		if S.pbase[p] then S.pscale[p] = Vector3.new(math.max(0.001, w), math.max(0.001, h), math.max(0.001, d)) end
	end
	applyManual()
	if S.rebuildAfterSize then pcall(S.rebuildAfterSize) end
	say("Part size " .. tostring(w) .. " / " .. tostring(h) .. " / " .. tostring(d))
end

local function headShape(shape)
	local hd = char() and char():FindFirstChild("Head")
	if not hd then say("No head yet.") return end
	if hd:IsA("MeshPart") then say("This body has a mesh head. Size works, shape does not.") return end
	local ok = pcall(function() hd.Shape = Enum.PartType[shape] end)
	say(ok and "Head shape changed." or "This game blocks the head shape.")
end

local function wearFace(tex)
	local hd = char() and char():FindFirstChild("Head")
	if not hd then say("No head yet.") return end
	tex = tostring(tex or ""):gsub("%s+", "")
	if tex == "" then say("Type a face number first.") return end
	if tex:match("^%d+$") then
		task.spawn(function() wearReal("Face", tex) end)
		return
	end
	say("Type the face number from roblox.com.")
end

local function noFace()
	local hd = char() and char():FindFirstChild("Head")
	if not hd then return end
	for _, o in ipairs(hd:GetChildren()) do
		if o:IsA("Decal") then kill(o) end
	end
	S.savedAcc.Face = nil
	say("Face is off.")
end

local function headVisible(on)
	local hd = char() and char():FindFirstChild("Head")
	if not hd then return end
	pcall(function() hd.LocalTransparencyModifier = on and 0 or 1 end)
	for _, o in ipairs(hd:GetChildren()) do
		if o:IsA("Decal") then pcall(function() o.Transparency = on and 0 or 1 end) end
	end
end

-- =====================================================================
--  TOOLS
-- =====================================================================
local function setSpeed(v)
	local h = hum()
	if h then h.WalkSpeed = v end
end
local function setJump(v)
	local h = hum()
	if h then
		pcall(function() h.UseJumpPower = true end)
		h.JumpPower = v
	end
end
local function setGravity(v) pcall(function() Workspace.Gravity = v end) end

S.noclipOn = false
local function noclip(on)
	S.noclipOn = on and true or false
	if S.noclipConn then pcall(function() S.noclipConn:Disconnect() end) S.noclipConn = nil end
	local c = char()
	if c and not on then
		for _, o in ipairs(c:GetDescendants()) do
			if o:IsA("BasePart") and o.Name ~= "HumanoidRootPart" and o.Name:sub(1, 3) ~= "Acc" and o.Name ~= "Cloth27" then
				pcall(function() o.CanCollide = true end)
			end
		end
	end
	if on then
		S.noclipConn = RunService.Stepped:Connect(function()
			local cc = char()
			if not cc then return end
			for _, o in ipairs(cc:GetDescendants()) do
				if o:IsA("BasePart") and o.CanCollide then pcall(function() o.CanCollide = false end) end
			end
		end)
	end
	say(on and "No clip is on." or "No clip is off.")
end

S.flyOn, S.flySpeed, S.flyUp, S.flyDown = false, 60, false, false
local function flyOff()
	S.flyOn = false
	if S.flyConn then pcall(function() S.flyConn:Disconnect() end) S.flyConn = nil end
	kill(S.flyBV)
	kill(S.flyBG)
	S.flyBV, S.flyBG = nil, nil
	local h = hum()
	if h then pcall(function() h.PlatformStand = false end) end
	if S.flyBtns then S.flyBtns.Visible = false end
end
local function fly(on)
	flyOff()
	if not on then say("Fly is off.") return end
	local r, h = root(), hum()
	if not r or not h then say("No body yet.") return end
	S.flyOn = true
	local bv = Instance.new("BodyVelocity")
	bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
	bv.Velocity = Vector3.new(0, 0, 0)
	bv.Parent = r
	local bg = Instance.new("BodyGyro")
	bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
	bg.P = 9000
	bg.CFrame = r.CFrame
	bg.Parent = r
	S.flyBV, S.flyBG = bv, bg
	pcall(function() h.PlatformStand = true end)
	if S.flyBtns then S.flyBtns.Visible = true end
	S.flyConn = RunService.RenderStepped:Connect(function()
		local cam = Workspace.CurrentCamera
		local hh, rr = hum(), root()
		if not cam or not hh or not rr or not bv.Parent then return end
		local md = hh.MoveDirection
		local look = cam.CFrame.LookVector
		local flat = Vector3.new(look.X, 0, look.Z)
		local vel = md * S.flySpeed
		if flat.Magnitude > 0.01 and md.Magnitude > 0.01 then
			local fwd = md:Dot(flat.Unit)
			vel = vel + Vector3.new(0, look.Y * fwd * S.flySpeed, 0)
		end
		local up = (S.flyUp and 1 or 0) - (S.flyDown and 1 or 0)
		if UIS:IsKeyDown(Enum.KeyCode.Space) or UIS:IsKeyDown(Enum.KeyCode.E) then up = up + 1 end
		if UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.Q) then up = up - 1 end
		vel = vel + Vector3.new(0, up * S.flySpeed, 0)
		bv.Velocity = vel
		bg.CFrame = CFrame.new(rr.Position, rr.Position + Vector3.new(look.X, 0.0001, look.Z))
	end)
	say("Fly is on. Use the up/down buttons or Space/Shift.")
end

S.infJump = false
conn(UIS.JumpRequest, function()
	if S.infJump then
		local h = hum()
		if h then pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end) end
	end
end)

S.clickTP = false
conn(mouse.Button1Down, function()
	if not S.clickTP then return end
	local r = root()
	if r and mouse.Hit then
		pcall(function() r.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3.5, 0)) end)
	end
end)

local function invisible(on)
	local c = char()
	if not c then return end
	for _, o in ipairs(c:GetDescendants()) do
		if o:IsA("BasePart") or o:IsA("Decal") then
			pcall(function() o.LocalTransparencyModifier = on and 1 or 0 end)
		end
	end
	S.invisOn = on
	say(on and "You are invisible here." or "You are visible again.")
end

local function sit(on)
	local h = hum()
	if not h then return end
	h.Sit = on
	if not on then pcall(function() h.Jump = true end) end
end

local function respawn()
	local h = hum()
	if h then h.Health = 0 end
end

local function emote(name)
	local h = hum()
	if not h then say("No body yet.") return end
	local ok = pcall(function() h:PlayEmote(name) end)
	if not ok then say("This game blocks emotes.") end
end

local function playAnim(id)
	local h = hum()
	id = tostring(id or ""):match("(%d+)")
	if not h or not id then say("Type an animation number.") return end
	if S.animTrack then pcall(function() S.animTrack:Stop() end) end
	pcall(function()
		local a = Instance.new("Animation")
		a.AnimationId = "rbxassetid://" .. id
		local animator = h:FindFirstChildOfClass("Animator") or h
		S.animTrack = animator:LoadAnimation(a)
		S.animTrack.Looped = true
		S.animTrack:Play()
	end)
	say("Animation " .. id .. " is playing.")
end

local function stopAnim()
	if S.animTrack then pcall(function() S.animTrack:Stop() end) S.animTrack = nil end
	local h = hum()
	if h then
		for _, t in ipairs(h:GetPlayingAnimationTracks()) do
			if t.Priority == Enum.AnimationPriority.Action then pcall(function() t:Stop() end) end
		end
	end
end

local function fov(v)
	local cam = Workspace.CurrentCamera
	if cam then pcall(function() cam.FieldOfView = v end) end
end
local function zoom(v)
	pcall(function()
		player.CameraMaxZoomDistance = v
		player.CameraMinZoomDistance = 0.5
	end)
end
local function sunHour(hr)
	setLight("ClockTime", hr)
	say("Time is " .. tostring(hr) .. ":00")
end

S.brightOn = false
local function bright(on)
	S.brightOn = on
	if on then
		setLight("Brightness", 2)
		setLight("Ambient", rgb(180, 180, 190))
		setLight("OutdoorAmbient", rgb(180, 180, 190))
		setLight("GlobalShadows", false)
	elseif S.lightOld then
		for _, k in ipairs({ "Brightness", "Ambient", "OutdoorAmbient", "GlobalShadows" }) do
			pcall(function() Lighting[k] = S.lightOld[k] end)
		end
	end
end
local function noFog(on)
	if on then
		setLight("FogEnd", 1000000)
		setLight("FogStart", 1000000)
	elseif S.lightOld then
		pcall(function() Lighting.FogEnd = S.lightOld.FogEnd end)
		pcall(function() Lighting.FogStart = S.lightOld.FogStart end)
	end
end

S.xrayParts = {}
local function xray(on)
	if on then
		local n = 0
		for _, o in ipairs(Workspace:GetDescendants()) do
			if o:IsA("BasePart") and not o:IsDescendantOf(char() or Workspace) and not Players:GetPlayerFromCharacter(o.Parent) and o.Transparency < 0.5 and o.Name ~= "PicBlock27" then
				pcall(function() o.LocalTransparencyModifier = 0.6 end)
				S.xrayParts[#S.xrayParts + 1] = o
				n = n + 1
				if n > 6000 then break end
			end
		end
		say("X-ray is on (" .. n .. " parts).")
	else
		for _, o in ipairs(S.xrayParts) do pcall(function() o.LocalTransparencyModifier = 0 end) end
		S.xrayParts = {}
		say("X-ray is off.")
	end
end

local function teleportBy(x, y, z)
	local r = root()
	if not r then say("No body yet.") return end
	pcall(function() r.CFrame = r.CFrame * CFrame.new(x, y, z) end)
end

local function gotoPlayer(p)
	local r, tr = root(), p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
	if r and tr then pcall(function() r.CFrame = tr.CFrame * CFrame.new(0, 0, 4) end) end
end
local function viewPlayer(p)
	local cam = Workspace.CurrentCamera
	local h = p and p.Character and p.Character:FindFirstChildOfClass("Humanoid")
	if cam and h then cam.CameraSubject = h end
end
local function viewSelf()
	local cam = Workspace.CurrentCamera
	if cam and hum() then cam.CameraSubject = hum() end
end

-- gear (hand tools)
local GEAR = {
	{ "Linked Sword", 125013769 }, { "Gravity Coil", 166889341 }, { "Speed Coil", 99119240 },
	{ "Boombox", 212641536 }, { "Super Ball", 16641274 }, { "Paintball Gun", 73089190 },
	{ "Magic Wand", 69499437 }, { "Flashlight", 12645646 },
}
local function giveTool(id, name)
	local c, h, bp = char(), hum(), player:FindFirstChildOfClass("Backpack")
	if not c or not h or not bp then say("Body or backpack not ready.") return end
	id = tonumber(tostring(id or ""):match("(%d+)"))
	if not id then say("Type a tool number.") return end
	local t = firstOf(loadObjects(id), "Tool")
	if t then
		t.Parent = bp
		pcall(function() h:EquipTool(t) end)
		say("In your hand: " .. t.Name)
	else
		say("That number is not a tool (or the game blocks loading it).")
	end
end

local function makeBuiltinTool(kind)
	local bp, h = player:FindFirstChildOfClass("Backpack"), hum()
	if not bp then say("Backpack not ready.") return end
	local t = Instance.new("Tool")
	t.RequiresHandle = false
	t.CanBeDropped = false
	if kind == "tp" then
		t.Name = "Click TP"
		t.Activated:Connect(function()
			local r = root()
			if r and mouse.Hit then pcall(function() r.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3.5, 0)) end) end
		end)
	else
		t.Name = "Click Delete (only you see it)"
		t.Activated:Connect(function()
			local tg = mouse.Target
			if tg and not tg:IsDescendantOf(char() or Workspace) and not Players:GetPlayerFromCharacter(tg.Parent) then
				pcall(function() tg.LocalTransparencyModifier = 1 tg.CanCollide = false end)
			end
		end)
	end
	t.Parent = bp
	if h then pcall(function() h:EquipTool(t) end) end
	say(t.Name .. " is in your hand.")
end

-- fps counter
local function setFps(on)
	if not S.fpsLbl then
		local l = Instance.new("TextLabel")
		l.Size = UDim2.new(0, 110, 0, 22)
		l.Position = UDim2.new(1, -118, 0, 6)
		l.BackgroundColor3 = rgb(20, 20, 24)
		l.BackgroundTransparency = 0.25
		l.TextColor3 = rgb(140, 255, 200)
		l.Font = Enum.Font.GothamBold
		l.TextSize = 12
		l.Text = "FPS ..."
		l.Parent = gui
		corner(l, 6)
		S.fpsLbl = l
		local frames, clock = 0, os.clock()
		conn(RunService.RenderStepped, function()
			if not S.fpsLbl or not S.fpsLbl.Visible then return end
			frames = frames + 1
			local now = os.clock()
			if now - clock >= 0.5 then
				local ping = ""
				pcall(function() ping = "  " .. tostring(math.floor(player:GetNetworkPing() * 2000)) .. "ms" end)
				S.fpsLbl.Text = "FPS " .. tostring(math.floor(frames / (now - clock) + 0.5)) .. ping
				frames, clock = 0, now
			end
		end)
	end
	S.fpsLbl.Visible = on and true or false
end

-- fix lag
local function fixLag()
	bodyShaderOff()
	worldOff()
	clearPieces()
	clearShells()
	setGravity(196.2)
	xray(false)
	say("Shaders, pieces and wraps are off. Gravity is normal.")
end

-- =====================================================================
--  EXPLORER (browse the game, copy paths, list remotes)
-- =====================================================================
local EXPLORE_ROOTS = { "Workspace", "ReplicatedStorage", "ReplicatedFirst", "Players", "Lighting", "StarterGui", "StarterPack", "StarterPlayer", "SoundService", "Teams" }

local function pathOf(o)
	local parts = {}
	local cur = o
	while cur and cur ~= game do
		table.insert(parts, 1, cur.Name)
		cur = cur.Parent
	end
	local out = "game"
	for i, n in ipairs(parts) do
		if i == 1 then
			out = out .. ':GetService("' .. n .. '")'
		elseif n:match("^[%a_][%w_]*$") then
			out = out .. "." .. n
		else
			out = out .. '["' .. n .. '"]'
		end
	end
	return out
end

local function copyText(t)
	if type(setclipboard) == "function" then
		pcall(setclipboard, t)
		say("Copied: " .. string.sub(t, 1, 60))
	else
		say(string.sub(t, 1, 90))
	end
end

local function findRemotes()
	local out = {}
	for _, o in ipairs(game:GetDescendants()) do
		if o:IsA("RemoteEvent") or o:IsA("RemoteFunction") or o:IsA("UnreliableRemoteEvent") then
			if not o:IsDescendantOf(game:GetService("CoreGui")) then
				out[#out + 1] = o
				if #out >= 400 then break end
			end
		end
	end
	return out
end

-- =====================================================================
--  BUNDLES (body bundles + dynamic heads) - bundle body drawn over your body
-- =====================================================================
local OV = { parts = {}, hidden = {}, tag = nil }
OV.ORDER = { "LowerTorso", "UpperTorso", "Head", "LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot" }
OV.JOINT = {
	Head = "NeckRigAttachment", UpperTorso = "WaistRigAttachment", LowerTorso = "RootRigAttachment",
	LeftUpperArm = "LeftShoulderRigAttachment", LeftLowerArm = "LeftElbowRigAttachment", LeftHand = "LeftWristRigAttachment",
	RightUpperArm = "RightShoulderRigAttachment", RightLowerArm = "RightElbowRigAttachment", RightHand = "RightWristRigAttachment",
	LeftUpperLeg = "LeftHipRigAttachment", LeftLowerLeg = "LeftKneeRigAttachment", LeftFoot = "LeftAnkleRigAttachment",
	RightUpperLeg = "RightHipRigAttachment", RightLowerLeg = "RightKneeRigAttachment", RightFoot = "RightAnkleRigAttachment",
}
OV.PARENT = {
	LowerTorso = "HumanoidRootPart", UpperTorso = "LowerTorso", Head = "UpperTorso",
	LeftUpperArm = "UpperTorso", LeftLowerArm = "LeftUpperArm", LeftHand = "LeftLowerArm",
	RightUpperArm = "UpperTorso", RightLowerArm = "RightUpperArm", RightHand = "RightLowerArm",
	LeftUpperLeg = "LowerTorso", LeftLowerLeg = "LeftUpperLeg", LeftFoot = "LeftLowerLeg",
	RightUpperLeg = "LowerTorso", RightLowerLeg = "RightUpperLeg", RightFoot = "RightLowerLeg",
}
OV.MOTOR = {
	LowerTorso = "Root", UpperTorso = "Waist", Head = "Neck",
	LeftUpperArm = "LeftShoulder", LeftLowerArm = "LeftElbow", LeftHand = "LeftWrist",
	RightUpperArm = "RightShoulder", RightLowerArm = "RightElbow", RightHand = "RightWrist",
	LeftUpperLeg = "LeftHip", LeftLowerLeg = "LeftKnee", LeftFoot = "LeftAnkle",
	RightUpperLeg = "RightHip", RightLowerLeg = "RightKnee", RightFoot = "RightAnkle",
}
-- asset type id -> HumanoidDescription property
OV.TYPEPROP = { [11] = "Shirt", [12] = "Pants", [79] = "Head", [17] = "Head", [18] = "Face", [27] = "Torso", [28] = "RightArm", [29] = "LeftArm", [30] = "LeftLeg", [31] = "RightLeg" }

function OV.put(c, name, src)
	local real = c:FindFirstChild(name)
	if not real or not real:IsA("BasePart") then return false end
	local old = OV.parts[name]
	if old then kill(old.clone) end
	local cl = src:Clone()
	for _, d in ipairs(cl:GetDescendants()) do
		if d:IsA("JointInstance") or d:IsA("WeldConstraint") or d:IsA("BaseScript") or d:IsA("Constraint") then kill(d) end
	end
	cl.Name = "Ov_" .. name
	cl.Anchored = false
	cl.CanCollide = false
	cl.CanTouch = false
	cl.CanQuery = false
	cl.Massless = true
	cl.Transparency = 0
	if name == "Head" and not cl:FindFirstChild("face") then
		local fd = real:FindFirstChild("face") or real:FindFirstChildWhichIsA("Decal")
		if fd then fd:Clone().Parent = cl end
	end
	cl.CFrame = real.CFrame
	local fold = c:FindFirstChild("ZanzerOverlay27")
	if not fold then
		fold = Instance.new("Folder")
		fold.Name = "ZanzerOverlay27"
		fold.Parent = c
	end
	cl.Parent = fold
	if OV.hidden[real] == nil then OV.hidden[real] = real.Transparency end
	real.Transparency = 1
	OV.parts[name] = { clone = cl, real = real }
	return true
end

function OV.link(name)
	-- v29: weld each bundle part straight to the MATCHING REAL part (no chain through
	-- other clones, no per-frame Transform copy). It then moves in the same physics step
	-- as your real head, so hair / glasses (which sit on the real head) never lag.
	local o = OV.parts[name]
	if not o or not o.clone.Parent or not o.real.Parent then return end
	local an = OV.JOINT[name]
	local ra = an and o.real:FindFirstChild(an)
	local ca = an and o.clone:FindFirstChild(an)
	local c0 = CFrame.new()
	if ra and ca and ra:IsA("Attachment") and ca:IsA("Attachment") then
		c0 = ra.CFrame * ca.CFrame:Inverse()
	end
	local w = o.motor
	if not w or not w.Parent or not w:IsA("Weld") then
		kill(w)
		w = Instance.new("Weld")
		w.Name = "OvWeld"
		w.Parent = o.clone
		o.motor = w
	end
	w.Part0 = o.real
	w.Part1 = o.clone
	w.C0 = c0
	w.C1 = CFrame.new()
end

function OV.relink()
	for _, name in ipairs(OV.ORDER) do
		if OV.parts[name] then pcall(OV.link, name) end
	end
end

function OV.tick()
	-- v29: nothing to do per frame any more, the welds follow the real body by themselves.
	if OV.tconn then return end
	OV.tconn = true
end

function OV.clearOverlay()
	for name, o in pairs(OV.parts) do
		kill(o.clone)
		if o.real and o.real.Parent and OV.hidden[o.real] ~= nil then
			pcall(function() o.real.Transparency = OV.hidden[o.real] end)
		end
	end
	OV.parts, OV.hidden = {}, {}
	S.bundleWear = nil
end

function OV.assetIds(bundleId)
	local ids = {}
	local function take(items)
		for _, it in ipairs(items or {}) do
			local ty = tostring(it.Type or it.type or it.ItemType or "Asset")
			local iid = tonumber(it.Id or it.id)
			if iid and string.find(ty, "Asset", 1, true) then ids[#ids + 1] = iid end
		end
	end
	local ok, det = pcall(function()
		return game:GetService("AvatarEditorService"):GetItemDetails(bundleId, Enum.AvatarItemType.Bundle)
	end)
	if ok and det and det.Items then take(det.Items) end
	if #ids == 0 then
		local ok2, info = pcall(function()
			return game:GetService("MarketplaceService"):GetProductInfo(bundleId, Enum.InfoType.Bundle)
		end)
		if ok2 and info and info.Items then take(info.Items) end
	end
	if #ids == 0 then
		for _, host in ipairs({ "https://catalog.roproxy.com", "https://catalog.roblox.com" }) do
			local body = webGet(host .. "/v1/bundles/" .. tostring(bundleId) .. "/details")
			if body and #body > 2 then
				local okj, data = pcall(function() return HttpService:JSONDecode(body) end)
				if okj and data then
					take(data.items)
					if #ids > 0 then break end
				end
			end
		end
	end
	return ids
end

OV.typeCache = {}
function OV.typeOf(aid)
	if OV.typeCache[aid] then return OV.typeCache[aid] end
	local ok, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(aid) end)
	local t = (ok and info and info.AssetTypeId) or -1
	OV.typeCache[aid] = t
	return t
end

-- bundleId -> puts the bundle's body on you
function OV.wearOverlay(bundleId, name, withClothes)
	local c, h = char(), hum()
	if not c or not h then say("Wait for your body.") return false end
	say("Loading bundle " .. tostring(name or bundleId) .. "...")
	local ids = OV.assetIds(bundleId)
	if #ids == 0 then say("Could not read that bundle.") return false end
	local desc
	pcall(function() desc = h:GetAppliedDescription() end)
	if not desc then desc = Instance.new("HumanoidDescription") end
	local used = 0
	for _, aid in ipairs(ids) do
		local prop = OV.TYPEPROP[OV.typeOf(aid)]
		if prop and (withClothes or (prop ~= "Shirt" and prop ~= "Pants")) then
			if pcall(function() desc[prop] = aid end) then used = used + 1 end
		end
	end
	if used == 0 then say("Nothing in that bundle can be worn.") return false end
	if h.RigType ~= Enum.HumanoidRigType.R15 then
		local ok = pcall(function() h:ApplyDescription(desc) end)
		say(ok and "Bundle applied (R6 body)." or "This game blocks it.")
		return ok
	end
	local ok, model = pcall(function()
		return Players:CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R15)
	end)
	if not ok or not model then say("Could not build the bundle avatar: " .. tostring(model)) return false end
	OV.clearOverlay()
	local n = 0
	for _, pname in ipairs(OV.ORDER) do
		local src = model:FindFirstChild(pname)
		if src and src:IsA("BasePart") and OV.put(c, pname, src) then n = n + 1 end
	end
	kill(model)
	if n > 0 then
		OV.relink()
		OV.tick()
		S.bundleWear = { id = bundleId, name = name, clothes = withClothes }
		say("Bundle on: " .. tostring(name or bundleId) .. " (" .. n .. " parts).")
		return true
	end
	say("Nothing applied.")
	return false
end

-- =====================================================================
--  PICTURE PLACER: tap anywhere in the world to put your picture there
-- =====================================================================
local PLC = { on = false, mode = 1, w = 4, h = 4, roll = 0, items = {}, glue = true }

function PLC.put(pos, normal, target, body)
	if not S.pic then say("Pick a picture first (Picture page or Wardrobe).") return end
	local p = Instance.new("Part")
	p.Name = "Placed27"
	p.Size = Vector3.new(math.max(0.05, PLC.w), math.max(0.05, PLC.h), 0.05)
	p.Transparency = 1
	p.CanCollide = false
	p.CanQuery = true
	p.CanTouch = false
	p.Massless = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	local up = Vector3.new(0, 1, 0)
	if math.abs(normal.Y) > 0.95 then up = Vector3.new(0, 0, -1) end
	local at = pos + normal * 0.03
	p.CFrame = CFrame.lookAt(at, at + normal, up) * CFrame.Angles(0, 0, math.rad(PLC.roll))
	if body and target and target:IsA("BasePart") then
		p.Anchored = false
		p.CanQuery = false
		p.Parent = char() or Workspace
		local w = Instance.new("WeldConstraint")
		w.Part0 = p
		w.Part1 = target
		w.Parent = p
	elseif PLC.glue and target and target:IsA("BasePart") and not target.Anchored then
		p.Anchored = false
		p.Parent = Workspace
		local w = Instance.new("WeldConstraint")
		w.Part0 = p
		w.Part1 = target
		w.Parent = p
	else
		p.Anchored = true
		p.Parent = Workspace
	end
	stickerGui(p, FACES2, S.pic)
	PLC.items[#PLC.items + 1] = p
	if PLC.refresh then PLC.refresh() end
	say("Picture placed. " .. #PLC.items .. " in the world.")
end

function PLC.remove(p)
	for i, q in ipairs(PLC.items) do
		if q == p then table.remove(PLC.items, i) break end
	end
	kill(p)
	if PLC.refresh then PLC.refresh() end
end

function PLC.clearAll()
	for _, p in ipairs(PLC.items) do kill(p) end
	PLC.items = {}
	if PLC.refresh then PLC.refresh() end
	say("All placed pictures are deleted.")
end

function PLC.clearBody()
	local c = char()
	local n = 0
	for i = #PLC.items, 1, -1 do
		local it = PLC.items[i]
		if c and it.Parent and it:IsDescendantOf(c) then
			table.remove(PLC.items, i)
			kill(it)
			n = n + 1
		end
	end
	if PLC.refresh then PLC.refresh() end
	say("Removed " .. n .. " picture(s) from your body.")
end

function PLC.bodyAt(which)
	local c = char()
	if not c then say("Wait for your body.") return end
	local part
	if which == "face" then part = c:FindFirstChild("Head")
	else part = c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso") end
	if not part then say("Could not find that body part.") return end
	local look = part.CFrame.LookVector
	local n = (which == "back") and -look or look
	PLC.put(part.Position + n * (part.Size.Z / 2), n, part, true)
end

function PLC.here()
	local r = root()
	if not r then return end
	PLC.put(r.Position + r.CFrame.LookVector * 6, -r.CFrame.LookVector, nil)
end

do
	local startPos
	conn(UIS.InputBegan, function(input, gp)
		if gp or not PLC.on then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			startPos = input.Position
		end
	end)
	conn(UIS.InputEnded, function(input, gp)
		if not PLC.on or not startPos then return end
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		local moved = (input.Position - startPos).Magnitude
		local sp = startPos
		startPos = nil
		if moved > 14 then return end
		local cam = Workspace.CurrentCamera
		if not cam then return end
		local ray = cam:ScreenPointToRay(sp.X, sp.Y)
		local rp = RaycastParams.new()
		local ign = {}
		if char() then ign[#ign + 1] = char() end
		if PLC.mode == 3 then
			if not char() then return end
			rp.FilterType = Enum.RaycastFilterType.Include
		else
			rp.FilterType = Enum.RaycastFilterType.Exclude
		end
		rp.FilterDescendantsInstances = ign
		local res = Workspace:Raycast(ray.Origin, ray.Direction * 3000, rp)
		if not res then
			if PLC.mode == 3 then say("Tap your own body (third person camera works best).") end
			return
		end
		if PLC.mode == 2 then
			if res.Instance and res.Instance.Name == "Placed27" then PLC.remove(res.Instance) end
		elseif PLC.mode == 3 then
			PLC.put(res.Position, res.Normal, res.Instance, true)
		else
			PLC.put(res.Position, res.Normal, res.Instance)
		end
	end)
end

-- =====================================================================
--  GEAR / TOOLS in the game
-- =====================================================================
local PGG = newPager()
local function findGameTools()
	local out, seen = {}, {}
	local roots = { game:GetService("ReplicatedStorage"), game:GetService("StarterPack"), Workspace, game:GetService("Lighting"), game:GetService("ReplicatedFirst") }
	local bp = player:FindFirstChildOfClass("Backpack")
	if bp then roots[#roots + 1] = bp end
	for _, r in ipairs(roots) do
		for _, o in ipairs(r:GetDescendants()) do
			if o:IsA("Tool") and not seen[o] and not o:IsDescendantOf(char() or r) then
				seen[o] = true
				out[#out + 1] = o
				if #out >= 150 then return out end
			end
		end
	end
	return out
end

local function cloneGameTool(t)
	local bp, h = player:FindFirstChildOfClass("Backpack"), hum()
	if not bp then say("Backpack not ready.") return end
	local ok, cl = pcall(function() return t:Clone() end)
	if not ok or not cl then say("The game blocks copying that tool.") return end
	cl.Parent = bp
	if h then pcall(function() h:EquipTool(cl) end) end
	say("In your hand: " .. cl.Name)
end

-- =====================================================================
--  WINDOW  (flat: two panels side by side, every page on its own)
-- =====================================================================
local function buildUI()
local PG = {}
local PAGES = {
	{ "pics", "Pic Placer" }, { "real", "Clothes" }, { "bundle", "Bundles" }, { "three", "3D" }, { "photo", "Picture" },
	{ "ward", "Wardrobe" }, { "place", "Placer" }, { "accx", "Acc Editor" }, { "acc", "Make Piece" }, { "anim", "Anim Packs" }, { "shade", "Shader" },
	{ "block", "Blocks" }, { "body", "Body" }, { "move", "Move" }, { "tools", "Tools" },
	{ "explore", "Explorer" }, { "buffy", "Buffy" }, { "set", "Settings" },
	{ "emote", "Emotes" }, { "game", "Game Tools" }, { "labs", "Labs" }, { "scripts", "Scripts" },
}
local pageFrames, pageL, pageR, navBtns = {}, {}, {}, {}

local camera0 = Workspace.CurrentCamera
local vs0 = camera0 and camera0.ViewportSize or Vector2.new(800, 600)
local WW, WH = 860, 470
local win = Instance.new("Frame")
win.Name = "StyleWindow"
win.Size = UDim2.new(0, WW, 0, WH)
win.BackgroundColor3 = rgb(24, 18, 21)
win.BorderSizePixel = 0
win.Active = true
win.ZIndex = 100
win.ClipsDescendants = true
win.Parent = gui
corner(win, 8)
local uiScale = Instance.new("UIScale")
uiScale.Scale = math.clamp(math.min((vs0.X - 20) / WW, (vs0.Y - 20) / WH), 0.4, 1)
uiScale.Parent = win
win.Position = UDim2.new(0, math.max(4, (vs0.X - WW * uiScale.Scale) / 2), 0, math.max(4, (vs0.Y - WH * uiScale.Scale) / 2))
S.win, S.uiScale = win, uiScale
do
	local TSw = game:GetService("TweenService")
	win:GetPropertyChangedSignal("Visible"):Connect(function()
		if not win.Visible then
			if not S.opening then S.uiBase = uiScale.Scale end
		else
			local base = S.uiBase or uiScale.Scale
			S.opening = true
			uiScale.Scale = base * 0.86
			pcall(function() TSw:Create(uiScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = base }):Play() end)
			task.delay(0.32, function() S.opening = false end)
		end
	end)
end

local bar = Instance.new("Frame")
bar.Size = UDim2.new(1, 0, 0, 28)
bar.BackgroundColor3 = rgb(36, 12, 16)
bar.BorderSizePixel = 0
bar.Parent = win
local ttl = Instance.new("TextLabel")
ttl.BackgroundTransparency = 1
ttl.Position = UDim2.new(0, 40, 0, 0)
ttl.Size = UDim2.new(1, -330, 1, 0)
ttl.Text = "Zanzer Style Studio  (drag here)"
ttl.TextColor3 = WHITE
ttl.Font = Enum.Font.GothamBold
ttl.TextSize = 13
ttl.TextXAlignment = Enum.TextXAlignment.Left
ttl.Parent = bar
draggable(bar, win, nil)

local xBtn = btn(bar, "X", 36, "red", function() win.Visible = false end, 22, 12)
conn(UIS.InputBegan, function(i, gp)
	if not gp and i.KeyCode == Enum.KeyCode.RightShift then win.Visible = not win.Visible end
end)
do
	local RSa = game:GetService("RunService")
	local tg = Instance.new("UIGradient")
	tg.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, rgb(255, 255, 255)),
		ColorSequenceKeypoint.new(0.5, rgb(255, 120, 130)),
		ColorSequenceKeypoint.new(1, rgb(255, 255, 255)),
	})
	tg.Parent = ttl
	local ws
	conn(RSa.Heartbeat, function()
		if not win.Visible then return end
		local k = os.clock()
		tg.Offset = Vector2.new(((k * 0.35) % 2) - 1, 0)
		ws = ws or win:FindFirstChildOfClass("UIStroke")
		if ws then
			local sv = math.sin(k * 2.2)
			ws.Thickness = 2 + (sv + 1) * 0.5
			ws.Color = rgb(235 + math.floor(sv * 15), 38 + math.floor((sv + 1) * 30), 48)
		end
	end)
end
xBtn.Position = UDim2.new(1, -42, 0, 3)
local resetBtn = btn(bar, "Reset all", 66, "orange", function()
	if S.resetAll then S.resetAll() end
end, 22, 10)
resetBtn.Position = UDim2.new(1, -112, 0, 3)
local safeBtn
safeBtn = btn(bar, "", 100, "grey", function()
	S.safe = not S.safe
	safeBtn.Text = "Safe search: " .. (S.safe and "ON" or "OFF")
	setOn(safeBtn, S.safe)
	say("Safe search is " .. (S.safe and "ON" or "OFF") .. ".")
	if S.safeBtn2 then S.safeBtn2.Text = safeBtn.Text setOn(S.safeBtn2, S.safe) end
end, 22, 9)
safeBtn.Position = UDim2.new(1, -218, 0, 3)
safeBtn.Text = "Safe search: ON"
setOn(safeBtn, true)
S.safeBtn1 = safeBtn

local tabBtn = btn(win, "Style", 80, "gold", nil, 22, 11)
tabBtn.Position = UDim2.new(0, 6, 0, 32)
setOn(tabBtn, true)

local nav = Instance.new("Frame")
nav.Position = UDim2.new(0, 6, 0, 58)
nav.Size = UDim2.new(1, -12, 0, 78)
nav.BackgroundTransparency = 1
nav.Parent = win
local ng = Instance.new("UIGridLayout")
ng.CellSize = UDim2.new(0, 68, 0, 22)
ng.CellPadding = UDim2.new(0, 4, 0, 4)
ng.FillDirectionMaxCells = 11
ng.SortOrder = Enum.SortOrder.LayoutOrder
ng.Parent = nav

local holder = Instance.new("Frame")
holder.Position = UDim2.new(0, 6, 0, 140)
holder.Size = UDim2.new(1, -224, 1, -164)
holder.BackgroundTransparency = 1
holder.Parent = win

local status = Instance.new("TextLabel")
status.Position = UDim2.new(0, 8, 1, -22)
status.Size = UDim2.new(1, -270, 0, 18)
status.BackgroundTransparency = 1
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextColor3 = rgb(120, 250, 205)
status.Font = Enum.Font.GothamBold
status.TextSize = 10
status.TextTruncate = Enum.TextTruncate.AtEnd
status.Text = "Ready. Pick a page above."
status.Parent = win
S.status = status

-- ===== credit =====
do
	local cr = Instance.new("TextLabel")
	cr.BackgroundTransparency = 1
	cr.Position = UDim2.new(1, -262, 1, -22)
	cr.Size = UDim2.new(0, 220, 0, 18)
	cr.Text = "Made by IUwUlm in Roblox"
	cr.TextColor3 = rgb(255, 90, 98)
	cr.Font = Enum.Font.GothamBold
	cr.TextSize = 11
	cr.TextXAlignment = Enum.TextXAlignment.Right
	cr.ZIndex = 7
	cr.Parent = win
end

-- ===== red look: glowing red edges, red Z logo, floating red particles =====
do
	local RED = rgb(235, 38, 48)
	local stroke = Instance.new("UIStroke")
	stroke.Color = RED
	stroke.Thickness = 2
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = win
	local sg = Instance.new("UIGradient")
	sg.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, rgb(235, 38, 48)),
		ColorSequenceKeypoint.new(0.5, rgb(255, 150, 150)),
		ColorSequenceKeypoint.new(1, rgb(235, 38, 48)),
	})
	sg.Parent = stroke
	for _, side in ipairs({ 0, 1 }) do
		local strip = Instance.new("Frame")
		strip.Size = UDim2.new(0, 4, 1, 0)
		strip.Position = UDim2.new(side, side == 1 and -4 or 0, 0, 0)
		strip.BorderSizePixel = 0
		strip.BackgroundColor3 = RED
		strip.ZIndex = 4
		strip.Parent = win
		local g = Instance.new("UIGradient")
		g.Rotation = 90
		g.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.65), NumberSequenceKeypoint.new(1, 0.1),
		})
		g.Parent = strip
	end
	-- same round Z logo as the Studio button, in the title bar
	local logo = Instance.new("TextLabel")
	logo.Size = UDim2.new(0, 24, 0, 24)
	logo.Position = UDim2.new(0, 8, 0, 2)
	logo.BackgroundColor3 = rgb(12, 12, 16)
	logo.Text = "Z"
	logo.TextColor3 = RED
	logo.Font = Enum.Font.GothamBlack
	logo.TextSize = 16
	logo.Parent = bar
	local lc = Instance.new("UICorner")
	lc.CornerRadius = UDim.new(1, 0)
	lc.Parent = logo
	local ls = Instance.new("UIStroke")
	ls.Color = RED
	ls.Thickness = 1.5
	ls.Parent = logo

	-- particles: some go up, some down, some diagonal
	local fx = Instance.new("Frame")
	fx.Name = "ZanzerParticles"
	fx.Size = UDim2.new(1, 0, 1, 0)
	fx.BackgroundTransparency = 1
	fx.ClipsDescendants = true
	fx.Active = false
	fx.ZIndex = 6
	fx.Parent = win
	local dirs = { { 0, -1 }, { 0, 1 }, { 1, -1 }, { -1, -1 }, { 1, 1 }, { -1, 1 } }
	local dots = {}
	for i = 1, 36 do
		local d = dirs[math.random(1, #dirs)]
		local sp = math.random(14, 46)
		local sz = math.random(2, 6)
		local f = Instance.new("Frame")
		f.Size = UDim2.new(0, sz, 0, sz)
		f.BackgroundColor3 = RED
		f.BorderSizePixel = 0
		f.ZIndex = 6
		f.Active = false
		f.Parent = fx
		local fc = Instance.new("UICorner")
		fc.CornerRadius = UDim.new(1, 0)
		fc.Parent = f
		dots[i] = { f = f, x = math.random(0, WW), y = math.random(0, WH), vx = d[1] * sp * (0.5 + math.random() * 0.6), vy = d[2] * sp, ph = math.random() * 6, base = 0.35 + math.random() * 0.4 }
	end
	conn(RunService.RenderStepped, function(dt)
		if not win.Visible then return end
		local w, h = win.AbsoluteSize.X / uiScale.Scale, win.AbsoluteSize.Y / uiScale.Scale
		local now = os.clock()
		sg.Rotation = (sg.Rotation + dt * 60) % 360
		for _, p in ipairs(dots) do
			p.x = p.x + p.vx * dt
			p.y = p.y + p.vy * dt
			if p.x < -8 then p.x = w + 4 elseif p.x > w + 8 then p.x = -4 end
			if p.y < -8 then p.y = h + 4 elseif p.y > h + 8 then p.y = -4 end
			p.f.Position = UDim2.new(0, p.x, 0, p.y)
			p.f.BackgroundTransparency = math.clamp(p.base + math.sin(now * 2 + p.ph) * 0.25, 0.15, 0.9)
		end
	end)
end

-- ===== character dock on the right: you, live, with take-off buttons under you =====
do
	local dock = Instance.new("Frame")
	dock.Name = "CharacterDock"
	dock.Position = UDim2.new(1, -212, 0, 140)
	dock.Size = UDim2.new(0, 204, 1, -164)
	dock.BackgroundColor3 = rgb(20, 20, 24)
	dock.BorderSizePixel = 0
	dock.Parent = win
	corner(dock, 8)
	local dstroke = Instance.new("UIStroke")
	dstroke.Color = rgb(150, 30, 38)
	dstroke.Thickness = 1
	dstroke.Parent = dock
	local dt = Instance.new("TextLabel")
	dt.BackgroundTransparency = 1
	dt.Position = UDim2.new(0, 8, 0, 2)
	dt.Size = UDim2.new(1, -16, 0, 18)
	dt.Text = "My character (drag to turn)"
	dt.TextColor3 = rgb(255, 120, 125)
	dt.Font = Enum.Font.GothamBold
	dt.TextSize = 12
	dt.TextXAlignment = Enum.TextXAlignment.Left
	dt.Parent = dock
	local vp = Instance.new("ViewportFrame")
	vp.Position = UDim2.new(0, 6, 0, 22)
	vp.Size = UDim2.new(1, -12, 0, 150)
	vp.BackgroundColor3 = rgb(12, 12, 14)
	vp.BorderSizePixel = 0
	vp.Ambient = rgb(165, 165, 175)
	vp.LightColor = rgb(255, 255, 255)
	vp.LightDirection = Vector3.new(-1, -1, -1)
	vp.Parent = dock
	corner(vp, 8)
	local model, angle, basePivot, cam2 = nil, 0, CFrame.new(), nil
	local function loadPreview()
		if model then model:Destroy() model = nil end
		if cam2 then cam2:Destroy() cam2 = nil end
		local c = char()
		if not c then return end
		local okc, m = pcall(function()
			c.Archivable = true
			return c:Clone()
		end)
		if not okc or not m then return end
		for _, d in ipairs(m:GetDescendants()) do
			if d:IsA("BaseScript") then d:Destroy()
			elseif d:IsA("BasePart") then
				d.Anchored = true
				d.LocalTransparencyModifier = 0
			end
		end
		m.Parent = vp
		local cf, size = m:GetBoundingBox()
		cam2 = Instance.new("Camera")
		cam2.FieldOfView = 35
		local dist = (size.Y / 2) / math.tan(math.rad(35 / 2)) * 1.15
		cam2.CFrame = CFrame.lookAt(cf.Position + Vector3.new(0, 0, -dist), cf.Position)
		cam2.Parent = vp
		vp.CurrentCamera = cam2
		basePivot = CFrame.new(m:GetPivot().Position)
		model = m
	end
	-- no auto spin: drag the preview left/right to turn it, up/down to tilt it
	local pitch, dragging, lastPos, track = 0, false, nil, nil
	vp.Active = true
	vp.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			track = i
			lastPos = i.Position
		end
	end)
	conn(UIS.InputChanged, function(i)
		if dragging and lastPos and (i == track or i.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = i.Position - lastPos
			lastPos = i.Position
			angle = angle + d.X * 0.012
			pitch = math.clamp(pitch - d.Y * 0.008, -1.3, 1.3)
		end
	end)
	conn(UIS.InputEnded, function(i)
		if i == track or i.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
			track = nil
		end
	end)
	conn(RunService.RenderStepped, function()
		if model and model.Parent and win.Visible then
			model:PivotTo(basePivot * CFrame.Angles(pitch, 0, 0) * CFrame.Angles(0, angle, 0))
		end
	end)
	local removed = {}
	local function offClass(...)
		local c = char()
		if not c then return end
		local names = { ... }
		for _, d in ipairs(c:GetChildren()) do
			for _, cn in ipairs(names) do
				if d:IsA(cn) then
					removed[#removed + 1] = { inst = d, parent = c }
					d.Parent = nil
					break
				end
			end
		end
	end
	local function restoreBody()
		OV.clear()
		local E = genv.ZanzerEngine25
		local h = hum()
		if E and E.Body and E.Body.realBackup and h then
			pcall(function() h:ApplyDescription(E.Body.realBackup) end)
			E.Body.realBackup = nil
		end
	end
	local function dbtn(text, col, row0, kind, fn)
		local b = Instance.new("TextButton")
		b.Text = text
		b.Position = UDim2.new(0, 6 + col * 95, 0, 210 + row0 * 28)
		b.Size = UDim2.new(0, 92, 0, 25)
		b.Parent = dock
		styleBtn(b, kind, 10)
		b.MouseButton1Click:Connect(function()
			fn()
			task.delay(0.5, function() task.spawn(loadPreview) end)
		end)
	end
	dbtn("Clothes off", 0, 0, "violet", function()
		offClass("Shirt", "Pants", "ShirtGraphic")
		removeTemplate("shirt")
		removeTemplate("pants")
	end)
	dbtn("Accessories off", 1, 0, "violet", function() offClass("Accessory") end)
	dbtn("Take off ALL", 0, 1, "red", function()
		offClass("Shirt", "Pants", "ShirtGraphic", "Accessory")
		removeTemplate("shirt")
		removeTemplate("pants")
		clearShells()
		for i = #S.pieces, 1, -1 do pcall(removeEntry, S.pieces[i]) end
		restoreBody()
		say("Everything is off.")
	end)
	dbtn("Put back", 1, 1, "green", function()
		for _, r in ipairs(removed) do
			if r.parent and r.inst then pcall(function() r.inst.Parent = r.parent end) end
		end
		removed = {}
	end)
	dbtn("Bundle off", 0, 2, "orange", restoreBody)
	dbtn("Auto height", 1, 2, "blue", function()
		local E = genv.ZanzerEngine25
		if E and E.Body and E.Body.autoHeight then task.spawn(E.Body.autoHeight) end
	end)
	-- put hats / hair / faces on the preview model
	S.placeAcc = function(model, acc)
		local ph = model:FindFirstChildOfClass("Humanoid")
		if ph and acc:FindFirstChildWhichIsA("WrapLayer", true) then
			if pcall(function() ph:AddAccessory(acc) end) then return end
		end
		for _, d in ipairs(acc:GetDescendants()) do
			if d:IsA("JointInstance") or d:IsA("BaseScript") or d:IsA("Constraint") then pcall(function() d:Destroy() end) end
		end
		local handle = acc:FindFirstChild("Handle")
		for _, d in ipairs(acc:GetDescendants()) do
			if d:IsA("BasePart") then d.Anchored = true end
		end
		if handle and handle:IsA("BasePart") then
			local att = handle:FindFirstChildWhichIsA("Attachment")
			local head = model:FindFirstChild("Head")
			local defaults = {
				HatAttachment = CFrame.new(0, 0.6, 0), HairAttachment = CFrame.new(0, 0.6, 0),
				FaceFrontAttachment = CFrame.new(0, 0, -0.6), FaceCenterAttachment = CFrame.new(0, 0, 0),
			}
			if att then
				local target
				for _, d in ipairs(model:GetDescendants()) do
					if d:IsA("Attachment") and d.Name == att.Name and not d:IsDescendantOf(acc) then target = d break end
				end
				local wcf
				if target then wcf = target.WorldCFrame
				elseif head and defaults[att.Name] then wcf = head.CFrame * defaults[att.Name] end
				if wcf then handle.CFrame = wcf * att.CFrame:Inverse() end
			elseif head then
				handle.CFrame = head.CFrame * CFrame.new(0, 0.6, 0)
			end
		end
		acc.Parent = model
	end

	-- the red "try on" tab: see it on you first, then press Wear it
	local mode = nil
	local tryBar = Instance.new("Frame")
	tryBar.Position = UDim2.new(0, 6, 0, 176)
	tryBar.Size = UDim2.new(1, -12, 0, 118)
	tryBar.BackgroundColor3 = rgb(60, 14, 20)
	tryBar.BorderSizePixel = 0
	tryBar.Visible = false
	tryBar.ZIndex = 5
	tryBar.Parent = dock
	corner(tryBar, 8)
	local ts = Instance.new("UIStroke")
	ts.Color = rgb(235, 38, 48)
	ts.Thickness = 1.5
	ts.Parent = tryBar
	local tryTab = Instance.new("TextLabel")
	tryTab.Size = UDim2.new(1, 0, 0, 24)
	tryTab.BackgroundColor3 = rgb(215, 35, 46)
	tryTab.BorderSizePixel = 0
	tryTab.Text = "TRY ON"
	tryTab.TextColor3 = WHITE
	tryTab.Font = Enum.Font.GothamBold
	tryTab.TextSize = 11
	tryTab.TextTruncate = Enum.TextTruncate.AtEnd
	tryTab.ZIndex = 6
	tryTab.Parent = tryBar
	corner(tryTab, 8)
	local tryHint = Instance.new("TextLabel")
	tryHint.BackgroundTransparency = 1
	tryHint.Position = UDim2.new(0, 6, 0, 28)
	tryHint.Size = UDim2.new(1, -12, 0, 40)
	tryHint.Text = "This is how it looks on you. Press Wear it to put it on, or Cancel."
	tryHint.TextWrapped = true
	tryHint.TextColor3 = rgb(255, 205, 208)
	tryHint.Font = Enum.Font.Gotham
	tryHint.TextSize = 10
	tryHint.TextXAlignment = Enum.TextXAlignment.Left
	tryHint.TextYAlignment = Enum.TextYAlignment.Top
	tryHint.ZIndex = 6
	tryHint.Parent = tryBar
	local function tbtn(text, x, kind, fn)
		local b = Instance.new("TextButton")
		b.Text = text
		b.Position = UDim2.new(0, x, 1, -34)
		b.Size = UDim2.new(0, 90, 0, 28)
		b.ZIndex = 7
		b.Parent = tryBar
		styleBtn(b, kind, 11)
		b.MouseButton1Click:Connect(fn)
	end
	tbtn("Wear it", 6, "green", function()
		local m = mode
		mode = nil
		tryBar.Visible = false
		if m then
			task.spawn(function()
				pcall(m.wear)
				task.wait(0.7)
				pcall(loadPreview)
			end)
		end
	end)
	tbtn("Cancel", 102, "red", function()
		mode = nil
		tryBar.Visible = false
		task.spawn(loadPreview)
	end)
	S.tryOn = function(title, applyFn, wearFn)
		mode = { wear = wearFn, title = title }
		tryTab.Text = "TRY ON: " .. tostring(title)
		tryBar.Visible = true
		task.spawn(function()
			loadPreview()
			if model and mode then pcall(applyFn, model) end
		end)
	end

	-- under your character: take off the last thing you put on (real or fake)
	local lastData = nil
	local lastRow = Instance.new("Frame")
	lastRow.Position = UDim2.new(0, 6, 0, 176)
	lastRow.Size = UDim2.new(1, -12, 0, 28)
	lastRow.BackgroundColor3 = rgb(52, 16, 22)
	lastRow.BorderSizePixel = 0
	lastRow.Visible = false
	lastRow.Parent = dock
	corner(lastRow, 6)
	local ls2 = Instance.new("UIStroke")
	ls2.Color = rgb(235, 38, 48)
	ls2.Thickness = 1
	ls2.Parent = lastRow
	local lastLbl = Instance.new("TextLabel")
	lastLbl.BackgroundTransparency = 1
	lastLbl.Position = UDim2.new(0, 6, 0, 0)
	lastLbl.Size = UDim2.new(1, -74, 1, 0)
	lastLbl.TextColor3 = rgb(255, 205, 208)
	lastLbl.Font = Enum.Font.GothamBold
	lastLbl.TextSize = 10
	lastLbl.TextXAlignment = Enum.TextXAlignment.Left
	lastLbl.TextTruncate = Enum.TextTruncate.AtEnd
	lastLbl.Parent = lastRow
	local lastBtn = Instance.new("TextButton")
	lastBtn.Text = "Take off"
	lastBtn.Position = UDim2.new(1, -66, 0, 3)
	lastBtn.Size = UDim2.new(0, 62, 0, 22)
	lastBtn.Parent = lastRow
	styleBtn(lastBtn, "red", 10)
	lastBtn.MouseButton1Click:Connect(function()
		local d = lastData
		if not d then return end
		lastData = nil
		lastRow.Visible = false
		pcall(d.off)
		say("Took off: " .. tostring(d.name))
		task.delay(0.5, function() task.spawn(loadPreview) end)
	end)
	S.setLast = function(name, kind, offFn)
		lastData = { name = name, off = offFn }
		lastLbl.Text = "On: " .. tostring(name) .. " (" .. tostring(kind) .. ")"
		lastRow.Visible = true
	end

	task.spawn(function()
		while dock.Parent do
			if win.Visible and not mode then pcall(loadPreview) end
			task.wait(3)
		end
	end)
	conn(player.CharacterAdded, function() task.delay(1.5, function() if not mode then pcall(loadPreview) end end) end)
end

S.autoload = S.autoload or {}
local function showPage(name)
	S.page = name
	local al = S.autoload[name]
	if al then task.defer(al) end
	if name == "bundle" and S.openBundleBrowser then task.defer(S.openBundleBrowser, 1) end
	if name == "outfit" and S.outfitRefresh then task.defer(S.outfitRefresh) end
	for k, f in pairs(pageFrames) do f.Visible = (k == name) end
	for k, b in pairs(navBtns) do navStyle(b, k == name) end
	local pfN = pageFrames[name]
	if pfN then
		pfN.Position = UDim2.new(0, 18, 0, 0)
		pcall(function() game:GetService("TweenService"):Create(pfN, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(0, 0, 0, 0) }):Play() end)
	end
	if name == "ward" and S.refreshWard then S.refreshWard() end
	if name == "move" and S.refreshPlayers then S.refreshPlayers() end
	if name == "emote" and S.emoteOpen then pcall(S.emoteOpen) end
	if name == "game" and S.gameOpen then pcall(S.gameOpen) end
end
S.showPage = showPage

for i, p in ipairs(PAGES) do
	local b = btn(nav, p[2], 76, "grey", function() showPage(p[1]) end, 22, 10)
	b.LayoutOrder = i
	navBtns[p[1]] = b
	navStyle(b, false)
	local pf = Instance.new("Frame")
	pf.Size = UDim2.new(1, 0, 1, 0)
	pf.BackgroundTransparency = 1
	pf.Visible = false
	pf.Parent = holder
	local L = newPage()
	L.Size = UDim2.new(0, 300, 1, 0)
	L.Visible = true
	L.Parent = pf
	local R = newPage()
	R.Position = UDim2.new(0, 306, 0, 0)
	R.Size = UDim2.new(1, -306, 1, 0)
	R.BackgroundColor3 = rgb(22, 22, 26)
	R.BackgroundTransparency = 0
	R.Visible = true
	R.Parent = pf
	corner(R, 6)
	pageFrames[p[1]], pageL[p[1]], pageR[p[1]] = pf, L, R
end

-- resize corner
do
	local grip = Instance.new("TextButton")
	grip.Text = "::"
	grip.TextColor3 = rgb(200, 200, 210)
	grip.Font = Enum.Font.GothamBold
	grip.TextSize = 12
	grip.BackgroundColor3 = rgb(50, 50, 58)
	grip.BorderSizePixel = 0
	grip.AnchorPoint = Vector2.new(1, 1)
	grip.Position = UDim2.new(1, 0, 1, 0)
	grip.Size = UDim2.new(0, 22, 0, 20)
	grip.ZIndex = 120
	grip.Parent = win
	local rsz, rStart, rW, rH = false, Vector3.new(), WW, WH
	grip.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			rsz = true
			rStart = input.Position
			rW, rH = win.Size.X.Offset, win.Size.Y.Offset
		end
	end)
	conn(UIS.InputChanged, function(input)
		if rsz and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - rStart
			local s = uiScale.Scale
			win.Size = UDim2.new(0, math.clamp(rW + d.X / s, 760, 1400), 0, math.clamp(rH + d.Y / s, 300, 900))
		end
	end)
	conn(UIS.InputEnded, function(input)
		if rsz and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then rsz = false end
	end)
end

local launch = Instance.new("TextButton")
launch.Name = "StudioButton"
launch.Text = "Z"
launch.Size = UDim2.new(0, 54, 0, 54)
launch.Position = UDim2.new(0, 10, 0, 170)
launch.BackgroundColor3 = rgb(12, 12, 16)
launch.TextColor3 = rgb(235, 38, 48)
launch.Font = Enum.Font.GothamBlack
launch.TextSize = 32
launch.AutoButtonColor = false
launch.ZIndex = 90
launch.Parent = gui
do
	local rc = Instance.new("UICorner")
	rc.CornerRadius = UDim.new(1, 0)
	rc.Parent = launch
	local stroke = Instance.new("UIStroke")
	stroke.Color = rgb(235, 38, 48)
	stroke.Thickness = 2.5
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = launch
	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, rgb(235, 38, 48)),
		ColorSequenceKeypoint.new(0.5, rgb(255, 205, 205)),
		ColorSequenceKeypoint.new(1, rgb(235, 38, 48)),
	})
	grad.Parent = stroke
	local ls = Instance.new("UIScale")
	ls.Parent = launch
	local TweenService = game:GetService("TweenService")
	local dragging, moved, dragStart, startPos = false, false, nil, nil
	local function pop(scale)
		TweenService:Create(ls, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = scale }):Play()
	end
	launch.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, moved = true, false
			dragStart, startPos = input.Position, launch.Position
		end
	end)
	conn(UIS.InputChanged, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - dragStart
			if d.Magnitude > 6 and not moved then
				moved = true
				pop(1.22)
			end
			if moved then
				launch.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end
	end)
	conn(UIS.InputEnded, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
			dragging = false
			if moved then pop(1) else
				pop(0.88)
				task.delay(0.12, function() pop(1) end)
				win.Visible = not win.Visible
			end
		end
	end)
	-- ring spins slowly all the time and fast while you move it; the Z wobbles and the ring glows
	conn(RunService.RenderStepped, function(dt)
		local fast = dragging and moved
		grad.Rotation = (grad.Rotation + dt * (fast and 520 or 70)) % 360
		local t0 = os.clock()
		if fast then
			launch.Rotation = math.sin(t0 * 16) * 14
			stroke.Thickness = 4 + math.sin(t0 * 10) * 1.2
		else
			launch.Rotation = launch.Rotation * 0.8
			stroke.Thickness = 2.5 + math.sin(t0 * 2.2) * 0.5
		end
	end)
end

local function sec(parent, text)
	return lbl(parent, text, rgb(255, 210, 120), 10)
end

-- picture buttons shared by Picture and Wardrobe
local function pictureActions(L)
	sec(L, "Put the current picture on:")
	local r1 = row(L)
	btn(r1, "Shirt (template)", 96, "green", function() wearTemplate("shirt") end)
	btn(r1, "Pants (template)", 96, "green", function() wearTemplate("pants") end)
	btn(r1, "T-shirt print", 90, "green", function() wearWrap("tee") end)
	lbl(L, "Template = a Roblox shirt/pants template picture, cut up and wrapped on your body. Wear shirt AND pants together.", rgb(150, 150, 170), 9)
	local r2 = row(L)
	btn(r2, "Shirt off", 66, "red", function() removeTemplate("shirt") say("Shirt template is off.") end)
	btn(r2, "Pants off", 66, "red", function() removeTemplate("pants") say("Pants template is off.") end)
	btn(r2, "Real T-shirt", 84, "blue", function() pictureAsClothes("ShirtGraphic") end)
	btn(r2, "Real Shirt", 76, "blue", function() pictureAsClothes("Shirt") end)
	btn(r2, "Real Pants", 76, "blue", function() pictureAsClothes("Pants") end)
	sec(L, "Wrap your whole body or one part:")
	local r3 = row(L)
	for _, t in ipairs(TARGETS) do
		local key = t.key
		if key ~= "tee" then btn(r3, t.label, 86, "violet", function() wearWrap(key) end) end
	end
	local r4 = row(L)
	btn(r4, "Take picture off", 110, "red", function()
		clearShells()
		S.picTarget = nil
		S.picClothes = nil
		removeTemplate("shirt")
		removeTemplate("pants")
		local c = char()
		if c then
			for _, o in ipairs(c:GetChildren()) do
				if string.sub(o.Name, 1, 3) == "Pic" and (o.ClassName == "Shirt" or o.ClassName == "Pants" or o.ClassName == "ShirtGraphic") then kill(o) end
			end
		end
		say("Picture clothes are off.")
	end)
	ilbl(r4, "Fit", 22)
	local fitBox = tbox(r4, 46, "1", S.fit)
	btn(r4, "Set fit", 52, "grey", function()
		S.fit = num(fitBox, 1)
		if S.rebuildAfterSize then S.rebuildAfterSize() end
	end)
end

-- =====================================================================
--  PAGE: CLOTHES
-- =====================================================================
PG.real = function(L, R)
	lbl(L, "Real Roblox items, including layered jackets, sweaters, dresses, shoes and makeup. Tap one on the right and it goes on your body. Layered items need an R15 body.", rgb(200, 200, 220))
	local catRow = row(L)
	local catBtns = {}
	for _, c in ipairs(CATS) do
		local key = c[1]
		catBtns[key] = btn(catRow, c[2], 66, "grey", function()
			S.cat = key
			for k, bb in pairs(catBtns) do setOn(bb, k == key) end
			fetchCatalog(false)
		end)
	end
	setOn(catBtns[S.cat], true)
	local r2 = row(L)
	local sb = tbox(r2, 180, "Search (hat, jacket, hoodie...)", "")
	btn(r2, "Search", 56, "green", function() S.search = sb.Text fetchCatalog(false) end)
	btn(r2, "More", 44, "blue", function() fetchCatalog(true) end)
	sb.FocusLost:Connect(function(enter) if enter then S.search = sb.Text fetchCatalog(false) end end)
	local r3 = row(L)
	local nb = tbox(r3, 110, "item number", "")
	btn(r3, "Wear number", 86, "gold", function() tryOnCatalog(S.cat, nb.Text, nil, S.asTpl) end)
	toggle(r3, "Number is picture", 120, function() return S.asTpl end, function(v) S.asTpl = v end)
	local r4 = row(L)
	btn(r4, "Clothes off", 76, "red", function() takeOffClothes() say("Clothes are off.") end)
	btn(r4, "Acc. off", 62, "red", function() takeOffAcc() say("Accessories are off.") end)
	btn(r4, "What is on?", 80, "grey", whatIsOn)
	local rL = row(L)
	cycle(rL, 180, { "Layered: fit to body", "Layered: avatar system", "Layered: raw by hand" }, function()
		return (S.layerMode == "auto" and 2) or (S.layerMode == "manual" and 3) or 1
	end, function(v)
		S.layerMode = (v == 2 and "auto") or (v == 3 and "manual") or "skin"
		say((v == 1 and "Layered items are set to bend around your body. Wear one again.") or (v == 2 and "Layered items go through the avatar system first.") or "Layered items are placed by hand as a raw shape. Use the arrows.")
	end)
	btn(rL, "Clear layered", 92, "red", function()
		local idset = {}
		for cat, pin in pairs(S.layerPins) do
			if pin.acc then pcall(function() pin.acc:Destroy() end) end
			S.layerPins[cat] = nil
			S.savedAcc[cat] = nil
		end
		for _, v in pairs(S.layerSaved) do idset[v.id] = true end
		if next(idset) ~= nil then
			S.layerSaved = {}
			local h = hum()
			if h then
				pcall(function()
					local d = h:GetAppliedDescription()
					local out = {}
					for _, a in ipairs(d:GetAccessories(true)) do
						if not idset[a.AssetId] then out[#out + 1] = a end
					end
					d:SetAccessories(out, true)
					h:ApplyDescription(d)
				end)
			end
		end
		say("Layered and makeup items from this script were removed.")
	end)
	btn(rL, "Report", 60, "grey", function()
		local c, h = char(), hum()
		local lines = { "Rig: " .. (h and h.RigType.Name or "?"), "Mode: " .. tostring(S.layerMode or "auto"), "Last avatar error: " .. tostring(S.layerErr) }
		for cat, v in pairs(S.layerSaved) do lines[#lines + 1] = "avatar system: " .. cat .. " id " .. tostring(v.id) end
		for cat, pin in pairs(S.layerPins) do lines[#lines + 1] = "by hand: " .. cat .. " " .. tostring(pin.acc and pin.acc.Name) end
		if c then
			for _, a in ipairs(c:GetChildren()) do
				if a:IsA("Accessory") then
					local hd = a:FindFirstChild("Handle")
					local wl = hd and hd:FindFirstChildWhichIsA("WrapLayer", true)
					lines[#lines + 1] = a.Name .. " | " .. tostring(a.AccessoryType.Name) .. " | layered " .. tostring(wl ~= nil) .. " | anchored " .. tostring(hd and hd.Anchored)
				end
			end
		end
		copyText(table.concat(lines, "\n"))
		say("Report copied. Paste it to me.")
	end)
	local function fitMove(dx, dy, dz, dk)
		local cat = S.cat
		local pin = S.layerPins[cat]
		if not pin or not pin.handle.Parent then
			say("Wear a " .. catLabel(cat) .. " with Layered: manual fit first.")
			return
		end
		local f = S.layerFit[cat]
		local st = S.fitStep or 0.2
		f.x, f.y, f.z = f.x + dx * st, f.y + dy * st, f.z + dz * st
		f.k = math.max(0.3, f.k * (1 + dk * 0.05))
		S.layerApplyFit(cat)
	end
	local rF = row(L)
	btn(rF, "Up", 40, "blue", function() fitMove(0, 1, 0, 0) end)
	btn(rF, "Down", 48, "blue", function() fitMove(0, -1, 0, 0) end)
	btn(rF, "Left", 42, "blue", function() fitMove(-1, 0, 0, 0) end)
	btn(rF, "Right", 48, "blue", function() fitMove(1, 0, 0, 0) end)
	btn(rF, "Front", 48, "blue", function() fitMove(0, 0, -1, 0) end)
	btn(rF, "Back", 44, "blue", function() fitMove(0, 0, 1, 0) end)
	local rG = row(L)
	btn(rG, "Bigger", 52, "violet", function() fitMove(0, 0, 0, 1) end)
	btn(rG, "Smaller", 56, "violet", function() fitMove(0, 0, 0, -1) end)
	btn(rG, "Reset fit", 60, "grey", function()
		local f = S.layerFit[S.cat]
		if f then f.x, f.y, f.z, f.k = 0, 0, 0, 1 S.layerApplyFit(S.cat) end
	end)
	cycle(rG, 90, { "Step: small", "Step: medium", "Step: big" }, function() return (S.fitStep == 0.05 and 1) or (S.fitStep == 0.6 and 3) or 2 end, function(v)
		S.fitStep = (v == 1 and 0.05) or (v == 3 and 0.6) or 0.2
	end)
	lbl(L, "Jackets and other layered items: the default Layered: fit to body makes them bend around your body. If you see leftover pieces inside your body, tap Clear layered and wear the item again. The arrows only work in Layered: raw by hand.", rgb(150, 150, 170), 9)
	PGC.status = lbl(L, "Pick a type above to see items.", rgb(120, 250, 205))
	PGC.grid = gridBox(R, 64, 86)
end

-- =====================================================================
--  PAGE: BUNDLES
-- =====================================================================
-- v32: bundles are worn by the original Zanzer Bundle engine (running hidden), so they
-- look exactly like they always did. These two functions just hand the job over.
local function bundleEngine()
	local t = 0
	while t < 20 do
		local E = genv.ZanzerEngine25
		if E and E.Body and E.Body.wearBundle and E.UI and E.UI.allowed then return E end
		task.wait(0.25)
		t = t + 0.25
	end
	return nil
end
-- "Roblox way": put the whole bundle on through the avatar system, exactly like the avatar editor.
-- Real head, torso, arms and legs are REPLACED (nothing is hidden, so no invisible parts),
-- the bundle's animations, hair and layered clothes come with it.
-- A bundle head can end up solid black (its color is copied but its texture is not shown).
-- This repaints a black head so it shows its texture or matches your body.
S.fixHeadOn = true
S.fixHeadNow = function()
	local c = char()
	local head = c and c:FindFirstChild("Head")
	local torso = c and (c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso"))
	if not head or not torso or not head:IsA("BasePart") then return false end
	local function lum(col) return col.R * 0.3 + col.G * 0.59 + col.B * 0.11 end
	if lum(head.Color) >= 0.12 or lum(torso.Color) < 0.2 then return false end
	local textured = (head:IsA("MeshPart") and head.TextureID ~= "") or head:FindFirstChildOfClass("SurfaceAppearance") ~= nil
	if textured then
		head.Color = Color3.new(1, 1, 1)
	else
		local arm = c:FindFirstChild("RightUpperArm") or c:FindFirstChild("Right Arm")
		head.Color = (arm and lum(arm.Color) >= 0.2) and arm.Color or Color3.fromRGB(234, 184, 146)
	end
	return true
end
task.spawn(function()
	while S.alive do
		task.wait(1.5)
		if S.fixHeadOn and char() then pcall(S.fixHeadNow) end
	end
end)

-- Gaps in the waist, elbows, wrists, knees and ankles: when a bundle swaps the body parts, the parts
-- carry their own joint points but the joints keep the old positions, so the pieces drift apart.
-- This lines every joint up with the joint points of the parts again (what the avatar system does).
S.fixRigOn = true
S.rigFixNow = function()
	local c = char()
	if not c then return 0 end
	local n = 0
	for _, m in ipairs(c:GetDescendants()) do
		if m:IsA("Motor6D") and m.Part0 and m.Part1 then
			local a0 = m.Part0:FindFirstChild(m.Name .. "RigAttachment")
			local a1 = m.Part1:FindFirstChild(m.Name .. "RigAttachment")
			if a0 and a1 and a0:IsA("Attachment") and a1:IsA("Attachment") then
				local d0 = (m.C0.Position - a0.CFrame.Position).Magnitude
				local d1 = (m.C1.Position - a1.CFrame.Position).Magnitude
				if d0 > 0.03 or d1 > 0.03 then
					m.C0 = a0.CFrame
					m.C1 = a1.CFrame
					n = n + 1
				end
			end
		end
	end
	return n
end
task.spawn(function()
	while S.alive do
		task.wait(0.7)
		if S.fixRigOn and char() then pcall(S.rigFixNow) end
	end
end)

S.bundleRobloxWay = false
S.bundleRoblox = function(bundleId, name)
	local c, h = char(), hum()
	if not c or not h then say("Wait for your body.") return false end
	say("Loading bundle " .. tostring(name or bundleId) .. " the Roblox way...")
	local ids = OV.assetIds(bundleId)
	if #ids == 0 then say("Could not read that bundle.") return false end
	pcall(OV.clearOverlay)
	local E = genv.ZanzerEngine25
	if E and E.Body and E.Body.restoreAll then pcall(E.Body.restoreAll) end
	if not S.rbBackup then pcall(function() S.rbBackup = h:GetAppliedDescription() end) end
	local desc
	pcall(function() desc = h:GetAppliedDescription() end)
	if not desc then desc = Instance.new("HumanoidDescription") end
	local PROP = {
		[11] = "Shirt", [12] = "Pants", [17] = "Head", [79] = "Head", [18] = "Face",
		[27] = "Torso", [28] = "RightArm", [29] = "LeftArm", [30] = "LeftLeg", [31] = "RightLeg",
		[48] = "ClimbAnimation", [50] = "FallAnimation", [51] = "IdleAnimation", [52] = "JumpAnimation",
		[53] = "RunAnimation", [54] = "SwimAnimation", [55] = "WalkAnimation",
	}
	local ACC = {
		[8] = "Hat", [41] = "Hair", [42] = "Face", [43] = "Neck", [44] = "Shoulder", [45] = "Front", [46] = "Back", [47] = "Waist",
		[64] = "TShirt", [65] = "Shirt", [66] = "Pants", [67] = "Jacket", [68] = "Sweater", [69] = "Shorts",
		[70] = "LeftShoe", [71] = "RightShoe", [72] = "DressSkirt",
	}
	local acc, used = {}, 0
	for _, aid in ipairs(ids) do
		local ty = OV.typeOf(aid)
		if PROP[ty] then
			if pcall(function() desc[PROP[ty]] = aid end) then used = used + 1 end
		elseif ACC[ty] then
			local okT, at = pcall(function() return Enum.AccessoryType[ACC[ty]] end)
			if okT and at then
				acc[#acc + 1] = { AssetId = aid, AccessoryType = at, IsLayered = ty >= 64, Order = 3, Puffiness = 0.5 }
				used = used + 1
			end
		end
	end
	if used == 0 then say("Nothing in that bundle can be worn.") return false end
	if #acc > 0 then
		local drop, keep = {}, {}
		for _, a in ipairs(acc) do drop[a.AccessoryType.Name] = true end
		pcall(function()
			for _, a in ipairs(desc:GetAccessories(true)) do
				if not drop[a.AccessoryType.Name] then keep[#keep + 1] = a end
			end
		end)
		for _, a in ipairs(acc) do keep[#keep + 1] = a end
		pcall(function() desc:SetAccessories(keep, true) end)
	end
	local ok, err = pcall(function() h:ApplyDescription(desc) end)
	if not ok then say("The game blocked it: " .. string.sub(tostring(err), 1, 70)) return false end
	S.bundleWear = { id = bundleId, name = name, clothes = true }
	task.delay(1.5, function()
		if S.reapplyFn then pcall(S.reapplyFn) end
	end)
	say("Bundle on (Roblox way): " .. tostring(name or bundleId) .. ".")
	return true
end

function OV.wear(bundleId, name, withClothes, headsOnly)
	if S.bundleRobloxWay then return S.bundleRoblox(bundleId, name) end
	local E = bundleEngine()
	if not E then
		say("Bundle engine is not ready - using the backup way...")
		local okB, resB = pcall(OV.wearOverlay, bundleId, name, withClothes ~= false)
		return okB and resB == true
	end
	say("Loading bundle " .. tostring(name or bundleId) .. "...")
	local allowed, extras = nil, (withClothes == false) and "face" or true
	if headsOnly then
		local okA, a = pcall(E.UI.allowed, { head = true })
		allowed = okA and a or nil
		extras = "face"
	end
	local ok, res = pcall(E.Body.wearBundle, bundleId, name, allowed, extras)
	if ok and res then
		say("Bundle on: " .. tostring(name or bundleId) .. ".")
		return true
	end
	say("The engine could not wear it - trying the backup way...")
	pcall(function() if E.Body.restoreAll then E.Body.restoreAll() end end)
	local okB, resB = pcall(OV.wearOverlay, bundleId, name, withClothes ~= false)
	if okB and resB == true then return true end
	say("Could not wear that bundle (the game may block it). Try another one.")
	return false
end
function OV.clear()
	if S.rbBackup then
		local h0 = hum()
		if h0 then pcall(function() h0:ApplyDescription(S.rbBackup) end) end
		S.rbBackup = nil
	end
	local E = genv.ZanzerEngine25
	if E and E.Body and E.Body.restoreAll then pcall(E.Body.restoreAll) end
	pcall(OV.clearOverlay)
	S.bundleWear = nil
end

local function openBundleChooser(id, name, heads)
	task.spawn(function()
		local E = bundleEngine()
		if E and E.UI and E.UI.chooseBundle then
			E.dlgHost = gui
			E.redSkin = redSkin
			E.onWorn = function(nm)
				if S.setLast then
					S.setLast(tostring(nm), "real bundle", function()
						OV.clear()
						local E2 = genv.ZanzerEngine25
						local h = hum()
						if E2 and E2.Body and E2.Body.realBackup and h then
							pcall(function() h:ApplyDescription(E2.Body.realBackup) end)
							E2.Body.realBackup = nil
						end
					end)
				end
			end
			E.extraOff = function(kind)
				pcall(function() removeTemplate("shirt") removeTemplate("pants") end)
				if kind == "all" then
					pcall(clearShells)
					for i = #S.pieces, 1, -1 do pcall(removeEntry, S.pieces[i]) end
				end
			end
			local okD = pcall(E.UI.chooseBundle, { Id = id, Name = name or ("Bundle " .. tostring(id)), _heads = heads })
			if okD then return end
		end
		OV.wear(id, name, S.bundleClothes ~= false, heads)
	end)
end

local function openBundleBrowser(startMode)
	local old = gui:FindFirstChild("ZanzerBundleBrowser")
	if old then old:Destroy() end
	local cam = Workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
	local W, H = 500, 380
	local dlg = Instance.new("Frame")
	dlg.Name = "ZanzerBundleBrowser"
	dlg.Size = UDim2.new(0, W, 0, H)
	dlg.BackgroundColor3 = rgb(28, 28, 32)
	dlg.BorderSizePixel = 0
	dlg.Active = true
	dlg.ZIndex = 150
	dlg.Parent = gui
	corner(dlg, 10)
	redSkin(dlg)
	local sc = Instance.new("UIScale")
	sc.Scale = math.clamp(math.min((vs.X - 16) / W, (vs.Y - 16) / H), 0.4, 1)
	sc.Parent = dlg
	dlg.Position = UDim2.new(0, math.max(4, (vs.X - W * sc.Scale) / 2), 0, math.max(4, (vs.Y - H * sc.Scale) / 2))
	local tbar = Instance.new("TextLabel")
	tbar.BackgroundTransparency = 1
	tbar.Position = UDim2.new(0, 14, 0, 0)
	tbar.Size = UDim2.new(1, -70, 0, 40)
	tbar.Text = "Bundles (drag here)"
	tbar.TextColor3 = WHITE
	tbar.Font = Enum.Font.GothamBold
	tbar.TextSize = 16
	tbar.TextXAlignment = Enum.TextXAlignment.Left
	tbar.Parent = dlg
	draggable(tbar, dlg)
	local xb = Instance.new("TextButton")
	xb.Text = "X"
	xb.Size = UDim2.new(0, 40, 0, 28)
	xb.Position = UDim2.new(1, -50, 0, 6)
	xb.Parent = dlg
	styleBtn(xb, "red", 14)
	xb.MouseButton1Click:Connect(function() dlg:Destroy() end)

	local content = Instance.new("Frame")
	content.BackgroundTransparency = 1
	content.Position = UDim2.new(0, 12, 0, 44)
	content.Size = UDim2.new(1, -24, 1, -52)
	content.Parent = dlg
	local cl = Instance.new("UIListLayout")
	cl.Padding = UDim.new(0, 5)
	cl.SortOrder = Enum.SortOrder.LayoutOrder
	cl.Parent = content

	local B = { mode = startMode or 1, q = "" }
	local PGB = newPager()
	local function go(append)
		PGB.run(append, function(params)
			params.SearchKeyword = B.q or ""
			local bt = {}
			pcall(function() bt[1] = (B.mode == 2) and Enum.BundleType.DynamicHead or Enum.BundleType.BodyParts end)
			params.BundleTypes = bt
			pcall(function() params.SortType = Enum.CatalogSortType.Relevance end)
			pcall(function() params.IncludeOffSale = true end)
		end, function(id, item)
			openBundleChooser(id, item and item.Name, B.mode == 2)
		end)
	end
	local r1 = row(content)
	r1.LayoutOrder = 1
	cycle(r1, 140, { "Body bundles", "Dynamic heads" }, function() return B.mode end, function(v) B.mode = v go(false) end)
	local sb = tbox(r1, 190, "search (korblox, headless...)", "")
	btn(r1, "Search", 56, "green", function() B.q = sb.Text go(false) end)
	btn(r1, "More", 46, "blue", function() go(true) end)
	sb.FocusLost:Connect(function(enter) if enter then B.q = sb.Text go(false) end end)
	PGB.status = lbl(content, "Looking in the catalog...", rgb(120, 250, 205), 10)
	PGB.status.LayoutOrder = 2
	local scroll = Instance.new("ScrollingFrame")
	scroll.LayoutOrder = 3
	scroll.Size = UDim2.new(1, 0, 0, 212)
	scroll.BackgroundColor3 = rgb(18, 18, 22)
	scroll.BorderSizePixel = 0
	scroll.ScrollBarThickness = 6
	scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.Parent = content
	corner(scroll, 8)
	local gl = Instance.new("UIGridLayout")
	gl.CellSize = UDim2.new(0, 84, 0, 92)
	gl.CellPadding = UDim2.new(0, 6, 0, 6)
	gl.SortOrder = Enum.SortOrder.LayoutOrder
	gl.Parent = scroll
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft, pad.PaddingTop = UDim.new(0, 6), UDim.new(0, 6)
	pad.Parent = scroll
	PGB.grid = scroll
	local r3 = row(content)
	r3.LayoutOrder = 4
	local nb = tbox(r3, 120, "bundle number", "")
	btn(r3, "Open", 50, "gold", function()
		local id = tonumber(nb.Text)
		if id then openBundleChooser(id, "Bundle " .. id, B.mode == 2) else say("Type a bundle number.") end
	end)
	btn(r3, "Take off bundle", 100, "red", function() OV.clear() say("Bundle is off. Your own body is back.") end)
	go(false)
end
S.openBundleBrowser = openBundleBrowser

PG.bundle = function(L, R)
	lbl(L, "Bundles open in their own big window so nothing is cut off. Tap a bundle, pick Head / Torso / arms / legs, press Apply.", rgb(200, 200, 220))
	local r1 = row(L)
	btn(r1, "OPEN BUNDLE BROWSER", 210, "gold", function() openBundleBrowser(1) end, 30, 12)
	local r2 = row(L)
	btn(r2, "Dynamic heads", 100, "violet", function() openBundleBrowser(2) end)
	btn(r2, "Take off bundle", 100, "red", function() OV.clear() say("Bundle is off. Your own body is back.") end)
	local rFix = row(L)
	toggle(rFix, "Auto-fix black head", 160, function() return S.fixHeadOn end, function(v) S.fixHeadOn = v end)
	btn(rFix, "Fix head now", 100, "orange", function()
		say(S.fixHeadNow() and "Head repainted." or "Your head is not black, nothing to fix.")
	end)
	local rFix2 = row(L)
	toggle(rFix2, "Auto-fix gaps", 130, function() return S.fixRigOn end, function(v) S.fixRigOn = v end)
	btn(rFix2, "Fix gaps now", 110, "orange", function()
		local n = S.rigFixNow()
		say(n > 0 and ("Closed " .. n .. " gap(s) in your body.") or "No gaps found.")
	end)
	local r3 = row(L)
	local nb = tbox(r3, 110, "bundle number", "")
	btn(r3, "Open", 50, "green", function()
		local id = tonumber(nb.Text)
		if id then openBundleChooser(id, "Bundle " .. id, false) else say("Type a bundle number.") end
	end)
	btn(r3, "Whole bundle (Roblox way)", 170, "violet", function()
		local id = tonumber(nb.Text)
		if id then task.spawn(function() S.bundleRoblox(id, "Bundle " .. id) end) else say("Type a bundle number.") end
	end)
	lbl(R, "Tap OPEN BUNDLE BROWSER on the left. It opens a big window with every bundle.", rgb(150, 150, 170), 10)
end

-- =====================================================================
--  PAGE: 3D
-- =====================================================================
PG.three = function(L, R)
	lbl(L, "Ready-made 3D things (right side). Tap to put on, tap again to take off. Stickers use your picture.", rgb(200, 200, 220))
	local r1 = row(L)
	ilbl(r1, "Size x", 40)
	local sizeBox = tbox(r1, 54, "1", "1")
	ilbl(r1, "Color", 34)
	local colBox = tbox(r1, 90, "#hex or r,g,b", "")
	local r2 = row(L)
	toggle(r2, "Picture on pieces", 130, function() return S.picOnPieces end, function(v) S.picOnPieces = v end)
	btn(r2, "Clear all 3D", 86, "red", function() clearPieces() say("All 3D pieces are off.") end)
	sec(L, "Animated wings, halo and glow")
	local rw = row(L)
	ilbl(rw, "Flap", 28)
	local flapBox = tbox(rw, 40, "1", "1")
	ilbl(rw, "Speed", 36)
	local spdBox = tbox(rw, 40, "1", "1")
	btn(rw, "Set", 36, "blue", function()
		S.WG.flap = math.max(0, num(flapBox, 1))
		S.WG.speed = math.max(0.1, num(spdBox, 1))
		say("Wings flap strength " .. S.WG.flap .. ", speed " .. S.WG.speed)
	end)
	local rw2 = row(L)
	toggle(rw2, "Spinning halo", 110, function() return S.WG.haloWanted == true end, function(v) S.haloSet(v) end)
	toggle(rw2, "Glow sparkles", 110, function() return S.WG.auraWanted == true end, function(v) S.auraSet(v) end)
	local rw3 = row(L)
	btn(rw3, "Wings off", 80, "red", function() S.wingsOff() say("Wings are off.") end)
	lbl(L, "Wings flap when you jump, sway when you stand still and sweep back when you run. Use Size x above to make them bigger.", rgb(150, 150, 170), 9)
	S.preBtns = {}
	sec(R, "ANIMATED WINGS (tap one, tap again to remove)")
	local wrow = row(R)
	for _, st in ipairs(S.wingStyles) do
		btn(wrow, st, 96, "violet", function()
			if S.WG.style == st then
				S.wingsOff()
				say(st .. " wings are off.")
			elseif S.wingsBuild(st, math.max(0.05, num(sizeBox, 1))) then
				say(st .. " wings are on. Jump to see them flap!")
			end
		end)
	end
	local last, rr
	for _, it in ipairs(PREMADE) do
		if it.g ~= last then
			sec(R, it.g)
			last = it.g
			rr = row(R)
		end
		local item = it
		S.preBtns[it.label] = btn(rr, it.label, 96, "grey", function()
			togglePremade(item, colBox.Text, math.max(0.05, num(sizeBox, 1)))
		end)
	end
end

-- =====================================================================
--  PAGE: PICTURE (+ web search on the right)
-- =====================================================================
-- =====================================================================
--  PICTURE ON BODY DIALOG (shows your character)
-- =====================================================================
local function picBodyDialog()
	local old = gui:FindFirstChild("ZanzerPicBodyDlg")
	if old then old:Destroy() end
	if not S.pic then say("Pick a picture first.") return end
	local cam = Workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
	local W, H = 470, 340
	local dlg = Instance.new("Frame")
	dlg.Name = "ZanzerPicBodyDlg"
	dlg.Size = UDim2.new(0, W, 0, H)
	dlg.BackgroundColor3 = rgb(28, 28, 32)
	dlg.BorderSizePixel = 0
	dlg.Active = true
	dlg.ZIndex = 200
	dlg.Parent = gui
	corner(dlg, 10)
	redSkin(dlg)
	local sc = Instance.new("UIScale")
	sc.Scale = math.clamp(math.min((vs.X - 16) / W, (vs.Y - 16) / H), 0.4, 1)
	sc.Parent = dlg
	dlg.Position = UDim2.new(0, math.max(4, (vs.X - W * sc.Scale) / 2), 0, math.max(4, (vs.Y - H * sc.Scale) / 2))
	local tbar = Instance.new("TextLabel")
	tbar.BackgroundTransparency = 1
	tbar.Size = UDim2.new(1, -60, 0, 44)
	tbar.Position = UDim2.new(0, 16, 0, 0)
	tbar.Text = "Picture on my body (drag here)"
	tbar.TextColor3 = WHITE
	tbar.Font = Enum.Font.GothamBold
	tbar.TextSize = 16
	tbar.TextXAlignment = Enum.TextXAlignment.Left
	tbar.ZIndex = 201
	tbar.Parent = dlg
	draggable(tbar, dlg)
	local xb = Instance.new("TextButton")
	xb.Text = "X"
	xb.Size = UDim2.new(0, 40, 0, 30)
	xb.Position = UDim2.new(1, -50, 0, 8)
	xb.ZIndex = 202
	xb.Parent = dlg
	styleBtn(xb, "red", 14)
	xb.MouseButton1Click:Connect(function() dlg:Destroy() end)

	local vp = Instance.new("ViewportFrame")
	vp.Position = UDim2.new(0, 14, 0, 52)
	vp.Size = UDim2.new(0, 206, 0, 274)
	vp.BackgroundColor3 = rgb(14, 14, 16)
	vp.BorderSizePixel = 0
	vp.Ambient = rgb(165, 165, 175)
	vp.LightColor = rgb(255, 255, 255)
	vp.LightDirection = Vector3.new(-1, -1, -1)
	vp.ZIndex = 201
	vp.Parent = dlg
	corner(vp, 8)
	local alive, model, angle, basePivot = true, nil, 0, CFrame.new()
	local vstat = Instance.new("TextLabel")
	vstat.BackgroundTransparency = 1
	vstat.Size = UDim2.new(1, 0, 0, 30)
	vstat.Position = UDim2.new(0, 0, 0.5, -15)
	vstat.TextColor3 = rgb(200, 200, 210)
	vstat.Font = Enum.Font.Gotham
	vstat.TextSize = 12
	vstat.Text = "Loading your character..."
	vstat.ZIndex = 203
	vstat.Parent = vp
	local function loadPreview()
		if model then model:Destroy() model = nil end
		local c = char()
		if not c then vstat.Text = "No body yet" return end
		local okc, m = pcall(function()
			c.Archivable = true
			return c:Clone()
		end)
		if not okc or not m then vstat.Text = "Preview not available here" return end
		for _, d in ipairs(m:GetDescendants()) do
			if d:IsA("BaseScript") then d:Destroy()
			elseif d:IsA("BasePart") then d.Anchored = true end
		end
		m.Parent = vp
		local cf, size = m:GetBoundingBox()
		local c2 = Instance.new("Camera")
		c2.FieldOfView = 35
		local dist = (size.Y / 2) / math.tan(math.rad(35 / 2)) * 1.25
		c2.CFrame = CFrame.lookAt(cf.Position + Vector3.new(0, 0, -dist), cf.Position)
		c2.Parent = vp
		vp.CurrentCamera = c2
		basePivot = CFrame.new(m:GetPivot().Position)
		model = m
		vstat.Visible = false
	end
	local rs = RunService.RenderStepped:Connect(function(dt)
		if model and model.Parent then
			angle = angle + dt * 0.8
			model:PivotTo(basePivot * CFrame.Angles(0, angle, 0))
		end
	end)
	dlg.Destroying:Connect(function() alive = false rs:Disconnect() end)
	task.spawn(loadPreview)

	local th = Instance.new("ImageLabel")
	th.Position = UDim2.new(0, 232, 0, 52)
	th.Size = UDim2.new(0, 46, 0, 46)
	th.BackgroundColor3 = rgb(20, 20, 24)
	th.BorderSizePixel = 0
	th.ScaleType = Enum.ScaleType.Fit
	th.Image = S.pic or ""
	th.ZIndex = 201
	th.Parent = dlg
	corner(th, 6)
	local hint = Instance.new("TextLabel")
	hint.BackgroundTransparency = 1
	hint.Position = UDim2.new(0, 286, 0, 52)
	hint.Size = UDim2.new(0, 172, 0, 46)
	hint.TextWrapped = true
	hint.TextXAlignment = Enum.TextXAlignment.Left
	hint.TextColor3 = rgb(120, 250, 205)
	hint.Font = Enum.Font.GothamBold
	hint.TextSize = 11
	hint.Text = "Tap a part to wrap your picture on it."
	hint.ZIndex = 201
	hint.Parent = dlg
	local function afterChange()
		task.delay(0.8, function() if alive then loadPreview() end end)
	end
	local function dbtn(text, x, y, w, kind, fn)
		local b = Instance.new("TextButton")
		b.Text = text
		b.Position = UDim2.new(0, x, 0, y)
		b.Size = UDim2.new(0, w, 0, 28)
		b.ZIndex = 202
		b.Parent = dlg
		styleBtn(b, kind, 11)
		b.MouseButton1Click:Connect(function()
			fn()
			afterChange()
		end)
	end
	local i = 0
	for _, tg in ipairs(TARGETS) do
		if tg.key ~= "tee" then
			local key = tg.key
			dbtn(tg.label, 232 + (i % 2) * 116, 106 + math.floor(i / 2) * 32, 108, "violet", function() wearWrap(key) end)
			i = i + 1
		end
	end
	local y2 = 106 + math.ceil(i / 2) * 32
	dbtn("Shirt (template)", 232, y2, 108, "green", function() wearTemplate("shirt") end)
	dbtn("Pants (template)", 348, y2, 108, "green", function() wearTemplate("pants") end)
	dbtn("Take picture off", 232, y2 + 32, 224, "red", function()
		clearShells()
		S.picTarget, S.picClothes = nil, nil
		removeTemplate("shirt")
		removeTemplate("pants")
		say("Picture is off.")
	end)
end

-- =====================================================================
--  PAGE: ANIM PACKS
-- =====================================================================
local ANIMPATH = {
	idle = { "idle", "Animation1" }, walk = { "walk", "WalkAnim" }, run = { "run", "RunAnim" },
	jump = { "jump", "JumpAnim" }, fall = { "fall", "FallAnim" }, climb = { "climb", "ClimbAnim" },
	swim = { "swim", "Swim" },
}
local ANIMSLOTS = { { "idle", "Idle" }, { "walk", "Walk" }, { "run", "Run" }, { "jump", "Jump" },
	{ "fall", "Fall" }, { "climb", "Climb" }, { "swim", "Swim" } }
local ANIMTYPE = { [51] = "idle", [55] = "walk", [53] = "run", [52] = "jump", [50] = "fall", [48] = "climb", [54] = "swim" }
local ANIMFILE = "ZanzerAnimPacks.json"

local function loadAnimPacks()
	if S.animPacks then return S.animPacks end
	S.animPacks = {}
	pcall(function()
		if isfile and readfile and isfile(ANIMFILE) then
			local d = HttpService:JSONDecode(readfile(ANIMFILE))
			if type(d) == "table" then S.animPacks = d end
		end
	end)
	return S.animPacks
end
local function saveAnimPacks()
	pcall(function()
		if writefile then writefile(ANIMFILE, HttpService:JSONEncode(S.animPacks or {})) end
	end)
end

local function animSet(an, folder, name, id)
	local f = an:FindFirstChild(folder)
	local a = f and f:FindFirstChild(name)
	if a and a:IsA("Animation") then
		S.animOrig = S.animOrig or {}
		local key = folder .. "/" .. name
		if S.animOrig[key] == nil then S.animOrig[key] = a.AnimationId end
		a.AnimationId = id
		return true
	end
	return false
end

local function applyAnimSet(set)
	local c, h = char(), hum()
	local an = c and c:FindFirstChild("Animate")
	if not an or not h then say("Your body has no Animate script (needs the normal Roblox animations).") return false end
	local n = 0
	for slot, val in pairs(set) do
		local p = ANIMPATH[slot]
		if p and val and val ~= "" then
			local list = type(val) == "table" and val or { val }
			if slot == "idle" then
				if animSet(an, "idle", "Animation1", list[1]) then n = n + 1 end
				animSet(an, "idle", "Animation2", list[2] or list[1])
			elseif animSet(an, p[1], p[2], list[1]) then
				n = n + 1
			end
		end
	end
	pcall(function()
		for _, tr in ipairs(h:GetPlayingAnimationTracks()) do tr:Stop(0) end
	end)
	pcall(function()
		an.Disabled = true
		task.wait()
		an.Disabled = false
	end)
	if n > 0 then S.animCur = set end
	return n > 0
end

local function animReset()
	local c = char()
	local an = c and c:FindFirstChild("Animate")
	S.animCur = nil
	if not an or not S.animOrig then return end
	for key, id in pairs(S.animOrig) do
		local f, n = key:match("^(.-)/(.+)$")
		local fo = an:FindFirstChild(f)
		local a = fo and fo:FindFirstChild(n)
		if a then a.AnimationId = id end
	end
	pcall(function()
		an.Disabled = true
		task.wait()
		an.Disabled = false
	end)
end

-- bundle id -> { idle = id, walk = id, ... } as rbxassetid strings
local function packFromBundle(bundleId)
	local set = {}
	for _, aid in ipairs(OV.assetIds(bundleId)) do
		local slot = ANIMTYPE[OV.typeOf(aid)]
		if slot then
			local found = {}
			local okO, objs = pcall(function() return game:GetObjects("rbxassetid://" .. aid) end)
			if not okO or type(objs) ~= "table" or not objs[1] then
				okO, objs = pcall(function() return { game:GetService("InsertService"):LoadAsset(aid) } end)
			end
			if okO and objs and objs[1] then
				local root0 = objs[1]
				local list = {}
				if root0:IsA("Animation") then list[1] = root0 end
				for _, d in ipairs(root0:GetDescendants()) do
					if d:IsA("Animation") then list[#list + 1] = d end
				end
				table.sort(list, function(a, b) return a.Name < b.Name end)
				for _, a in ipairs(list) do found[#found + 1] = a.AnimationId end
			end
			if #found == 0 then found[1] = "rbxassetid://" .. aid end
			set[slot] = (slot == "idle") and found or found[1]
		end
	end
	return set
end

-- =====================================================================
--  PAGE: SCRIPTS (ScriptBlox search + run)
-- =====================================================================
PG.scripts = function(L, R)
	local SC = { q = "", mode = 1, key = 1, page = 1, busy = false, loaded = false }
	lbl(L, "Search ScriptBlox, then Run. Scripts are made by other people: only run ones you trust.", rgb(200, 200, 220))
	local r1 = row(L)
	local sb = tbox(r1, 220, "search scripts (empty = newest)", "")
	local r2 = row(L)
	cycle(r2, 220, { "All scripts", "Universal only", "This game only" }, function() return SC.mode end, function(v) SC.mode = v end)
	local r2b = row(L)
	cycle(r2b, 220, { "Any key status", "Keyless only", "Key needed only" }, function() return SC.key end, function(v) SC.key = v end)
	local r3 = row(L)
	local status = lbl(L, "Press Search.", rgb(120, 250, 205), 10)
	local list

	local function enc(s) return HttpService:UrlEncode(s) end
	local function getJson(url)
		local body = webGet(url, { ["Accept"] = "application/json" })
		if not body then return nil end
		local ok, d = pcall(function() return HttpService:JSONDecode(body) end)
		if ok then return d end
		return nil
	end
	local function gameName()
		local ok, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
		return (ok and info and info.Name) or ""
	end
	local function getCode(s)
		if type(s.script) == "string" and s.script ~= "" then return s.script end
		if s.slug then
			local d = getJson("https://scriptblox.com/api/script/" .. enc(s.slug))
			local sc = d and d.script
			if type(sc) == "table" and type(sc.script) == "string" then return sc.script end
			if d and d.result and type(d.result.script) == "string" then return d.result.script end
		end
		return nil
	end
	local function runCode(code, name)
		if type(code) ~= "string" or code == "" then say("This script has no code.") return end
		if type(loadstring) ~= "function" then say("Your executor has no loadstring, so it cannot run scripts.") return end
		local f, err = loadstring(code)
		if not f then say("Script error: " .. tostring(err)) return end
		say("Running: " .. tostring(name))
		task.spawn(function()
			local ok, e = pcall(f)
			if not ok then say("Script stopped: " .. tostring(e)) end
		end)
	end

	local function addCard(s)
		local card = Instance.new("Frame")
		card.Size = UDim2.new(1, -6, 0, 52)
		card.BackgroundColor3 = rgb(32, 32, 38)
		card.BorderSizePixel = 0
		card.Parent = list
		corner(card, 6)
		local strip = Instance.new("Frame")
		strip.Size = UDim2.new(0, 4, 1, -10)
		strip.Position = UDim2.new(0, 3, 0, 5)
		strip.BorderSizePixel = 0
		strip.BackgroundColor3 = s.key and rgb(235, 60, 60) or rgb(70, 224, 140)
		strip.Parent = card
		corner(strip, 2)
		local title = Instance.new("TextLabel")
		title.BackgroundTransparency = 1
		title.Position = UDim2.new(0, 14, 0, 4)
		title.Size = UDim2.new(1, -150, 0, 20)
		title.Text = tostring(s.title or "Untitled")
		title.TextColor3 = WHITE
		title.Font = Enum.Font.GothamBold
		title.TextSize = 12
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.TextTruncate = Enum.TextTruncate.AtEnd
		title.Parent = card
		local sub = Instance.new("TextLabel")
		sub.BackgroundTransparency = 1
		sub.Position = UDim2.new(0, 14, 0, 26)
		sub.Size = UDim2.new(1, -150, 0, 20)
		local gname = (s.game and s.game.name) or "Universal"
		if s.isUniversal then gname = "Universal" end
		sub.RichText = true
		local badge = s.key and '<font color="#ff5a5a"><b>KEY NEEDED</b></font>' or '<font color="#46e08c"><b>KEYLESS</b></font>'
		sub.Text = badge .. "  -  " .. gname .. "  -  " .. tostring(s.views or 0) .. " views" .. (s.verified and "  -  verified" or "")
		sub.TextColor3 = rgb(150, 150, 170)
		sub.Font = Enum.Font.Gotham
		sub.TextSize = 10
		sub.TextXAlignment = Enum.TextXAlignment.Left
		sub.TextTruncate = Enum.TextTruncate.AtEnd
		sub.Parent = card
		local function mk(text, x, kind, fn)
			local b = Instance.new("TextButton")
			b.Text = text
			b.Position = UDim2.new(1, x, 0, 10)
			b.Size = UDim2.new(0, 60, 0, 32)
			b.Parent = card
			styleBtn(b, kind, 12)
			b.MouseButton1Click:Connect(fn)
		end
		mk("Run", -134, "green", function()
			task.spawn(function()
				status.Text = "Getting the script..."
				local code = getCode(s)
				if not code then status.Text = "Could not get that script's code." return end
				status.Text = "Ran: " .. tostring(s.title)
				runCode(code, s.title)
			end)
		end)
		mk("Copy", -70, "blue", function()
			task.spawn(function()
				local code = getCode(s)
				if code then copyText(code) else say("Could not get that script's code.") end
			end)
		end)
	end

	local function search(append, chained)
		if SC.busy then return end
		SC.busy = true
		if not chained then SC.chain = 0 end
		if not append then SC.page = 1 SC.noMore = false clearGui(list) else SC.page = SC.page + 1 end
		status.Text = "Searching..."
		task.spawn(function()
			local q = SC.q
			if SC.mode == 3 and q == "" then q = gameName() end
			local url
			if q == "" then
				url = "https://scriptblox.com/api/script/fetch?page=" .. SC.page
			else
				url = "https://scriptblox.com/api/script/search?q=" .. enc(q) .. "&page=" .. SC.page .. "&max=20"
				if SC.mode == 2 then url = url .. "&universal=1" end
			end
			local d = getJson(url)
			local scripts = d and d.result and d.result.scripts
			if type(scripts) ~= "table" then
				status.Text = "Could not reach ScriptBlox (your executor may block web requests)."
				SC.loaded = false
				SC.busy = false
				if append then SC.page = math.max(1, SC.page - 1) end
				return
			end
			if #scripts == 0 then SC.noMore = true end
			local tp = tonumber(d.result.totalPages or d.result.totalpages)
			if tp and SC.page >= tp then SC.noMore = true end
			local shown, pid = 0, tostring(game.PlaceId)
			local pool = {}
			for _, s in ipairs(scripts) do
				local keep = true
				if SC.mode == 2 then keep = s.isUniversal == true
				elseif SC.mode == 3 then keep = (s.game and tostring(s.game.gameId) == pid) or false end
				if keep and SC.key == 2 then keep = s.key ~= true end
				if keep and SC.key == 3 then keep = s.key == true end
				if keep then pool[#pool + 1] = s end
			end
			local note = ""
			if SC.mode == 3 and #pool == 0 then
				pool = scripts
				note = " (no exact match for this game, showing name matches)"
			end
			for _, s in ipairs(pool) do
				addCard(s)
				shown = shown + 1
			end
			SC.total = (append and (SC.total or 0) or 0) + shown
			status.Text = SC.total .. " scripts" .. note .. (SC.noMore and " (that is all)." or ". Keep scrolling for more.")
			SC.busy = false
			-- filters can leave a page almost empty: quietly grab the next page so scrolling never stalls
			if shown < 6 and not SC.noMore and (SC.chain or 0) < 4 then
				SC.chain = (SC.chain or 0) + 1
				search(true, true)
			end
		end)
	end
	btn(r1, "Search", 56, "green", function() SC.q = sb.Text search(false) end)
	sb.FocusLost:Connect(function(enter) if enter then SC.q = sb.Text search(false) end end)
	btn(r3, "More", 50, "blue", function() search(true) end)
	btn(r3, "Newest", 60, "violet", function() SC.q = "" sb.Text = "" search(false) end)

	sec(L, "Run my own")
	local r4 = row(L)
	local codeBox = tbox(r4, 220, "paste code, or a link to a script", "")
	local r5 = row(L)
	btn(r5, "Run code", 70, "green", function()
		local txt = codeBox.Text
		if txt == "" then say("Paste a script first.") return end
		if txt:match("^https?://") then
			task.spawn(function()
				local body = webGet(txt)
				if not body then say("Could not open that link.") return end
				runCode(body, "link")
			end)
		else
			runCode(txt, "my script")
		end
	end)
	btn(r5, "Clear", 50, "grey", function() codeBox.Text = "" end)

	sec(R, "Results (tap Run)")
	list = Instance.new("Frame")
	list.BackgroundTransparency = 1
	list.Size = UDim2.new(1, -10, 0, 0)
	list.AutomaticSize = Enum.AutomaticSize.Y
	list.Parent = R
	local ll = Instance.new("UIListLayout")
	ll.Padding = UDim.new(0, 4)
	ll.Parent = list
	-- endless scrolling: near the bottom of the list, load the next page by itself
	R:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		if SC.busy or not SC.loaded or SC.noMore then return end
		local maxS = R.AbsoluteCanvasSize.Y - R.AbsoluteWindowSize.Y
		if maxS > 0 and R.CanvasPosition.Y >= maxS - 160 then search(true) end
	end)
	S.autoload = S.autoload or {}
	S.autoload.scripts = function()
		if SC.loaded then return end
		SC.loaded = true
		search(false)
	end
end

PG.anim = function(L, R)
	lbl(L, "Wear any Roblox animation pack (right side), or make your own below and save it.", rgb(200, 200, 220))
	local A = { q = "" }
	local boxes = {}
	local PGA = newPager()
	PGA.status = lbl(L, "Press Search to list animation packs.", rgb(120, 250, 205))

	local function fillBoxes(set)
		for _, s in ipairs(ANIMSLOTS) do
			local v = set[s[1]]
			if type(v) == "table" then v = v[1] end
			boxes[s[1]].Text = v and tostring(v):match("(%d+)") or ""
		end
	end
	local function readBoxes()
		local set, any = {}, false
		for _, s in ipairs(ANIMSLOTS) do
			local n = boxes[s[1]].Text:match("(%d+)")
			if n then set[s[1]] = "rbxassetid://" .. n any = true end
		end
		return any and set or nil
	end

	-- search
	local r1 = row(L)
	local sb = tbox(r1, 150, "search packs (ninja, zombie...)", "")
	local function go(append)
		PGA.run(append, function(params)
			params.SearchKeyword = A.q or ""
			local bt = {}
			pcall(function() bt[1] = Enum.BundleType.Animations end)
			params.BundleTypes = bt
			pcall(function() params.SortType = Enum.CatalogSortType.Relevance end)
			pcall(function() params.IncludeOffSale = true end)
		end, function(id, item)
			task.spawn(function()
				say("Loading pack " .. tostring(item and item.Name or id) .. "...")
				local set = packFromBundle(id)
				if next(set) == nil then say("Could not read that pack.") return end
				fillBoxes(set)
				if applyAnimSet(set) then say("Pack on: " .. tostring(item and item.Name or id)) else say("Could not apply the pack.") end
			end)
		end)
	end
	btn(r1, "Search", 56, "green", function() A.q = sb.Text go(false) end)
	btn(r1, "More", 44, "blue", function() go(true) end)
	sb.FocusLost:Connect(function(enter) if enter then A.q = sb.Text go(false) end end)
	local chips = { "Ninja", "Zombie", "Robot", "Mage", "Cartoony", "Stylish", "Superhero", "Toy", "Vampire",
		"Werewolf", "Knight", "Astronaut", "Elder", "Bubbly", "Pirate", "Oldschool", "Sneaky", "Levitation", "Rthro", "Confident" }
	local cr = row(L, 52)
	for _, w in ipairs(chips) do
		btn(cr, w, 56, "violet", function() A.q = w sb.Text = w go(false) end, 22, 9)
	end
	local r2 = row(L)
	btn(r2, "Default animations", 110, "red", function() animReset() say("Your normal animations are back.") end)

	sec(L, "Make my own pack (animation numbers)")
	for _, s in ipairs(ANIMSLOTS) do
		local rr = row(L)
		ilbl(rr, s[2], 40)
		boxes[s[1]] = tbox(rr, 150, "animation number", "")
	end
	local r3 = row(L)
	btn(r3, "Apply my pack", 100, "green", function()
		local set = readBoxes()
		if not set then say("Type at least one animation number.") return end
		if applyAnimSet(set) then say("Your pack is on.") else say("Could not apply it.") end
	end)
	local r4 = row(L)
	local nameBox = tbox(r4, 110, "pack name", "")
	local myList
	local function refreshMine()
		if not myList or not myList.Parent then return end
		clearGui(myList)
		local packs = loadAnimPacks()
		if #packs == 0 then
			lbl(myList, "No saved packs yet.", rgb(150, 150, 170), 9)
		end
		for i, p in ipairs(packs) do
			local rr = row(myList)
			ilbl(rr, p.name or ("Pack " .. i), 100)
			btn(rr, "Wear", 44, "green", function()
				fillBoxes(p.set or {})
				local set = {}
				for k, v in pairs(p.set or {}) do set[k] = v end
				if applyAnimSet(set) then say("Pack on: " .. tostring(p.name)) end
			end, 22)
			btn(rr, "x", 28, "red", function() table.remove(packs, i) saveAnimPacks() refreshMine() end, 22)
		end
	end
	btn(r4, "Save pack", 70, "blue", function()
		local set = readBoxes()
		if not set then say("Type at least one animation number first.") return end
		local packs = loadAnimPacks()
		packs[#packs + 1] = { name = (nameBox.Text ~= "" and nameBox.Text) or ("My pack " .. (#packs + 1)), set = set }
		saveAnimPacks()
		refreshMine()
		say("Pack saved.")
	end)

	sec(R, "My packs")
	myList = Instance.new("Frame")
	myList.BackgroundTransparency = 1
	myList.Size = UDim2.new(1, -10, 0, 0)
	myList.AutomaticSize = Enum.AutomaticSize.Y
	myList.Parent = R
	local ml = Instance.new("UIListLayout")
	ml.Padding = UDim.new(0, 3)
	ml.Parent = myList
	refreshMine()
	sec(R, "Roblox animation packs (tap to wear)")
	PGA.grid = gridBox(R, 70, 90)
	local animLoaded = false
	S.autoload = S.autoload or {}
	S.autoload.anim = function()
		if animLoaded and #PGA.grid:GetChildren() > 1 then return end
		animLoaded = true
		go(false)
	end
end

-- keep the animation pack after you respawn
conn(player.CharacterAdded, function(c)
	task.spawn(function()
		if not S.animCur then return end
		c:WaitForChild("Animate", 10)
		task.wait(1.5)
		if S.animCur then applyAnimSet(S.animCur) end
	end)
end)

-- =====================================================================
--  PAGE: ACCESSORY EDITOR (real + fake)
-- =====================================================================
PG.accx = function(L, R)
	lbl(L, "Edit accessories on you: real ones, ones from the catalog/game, and your fake 3D pieces. Tap Edit on the right.", rgb(200, 200, 220))
	local X = { sel = nil, orig = {}, hidden = {} }
	local selLbl2 = lbl(L, "Nothing selected", rgb(255, 215, 120), 10)
	local r1 = row(L)
	ilbl(r1, "Move", 30)
	local mx, my, mz = tbox(r1, 50, "x", "0"), tbox(r1, 50, "y", "0"), tbox(r1, 50, "z", "0")
	local r2 = row(L)
	ilbl(r2, "Turn", 30)
	local rx, ry, rz = tbox(r2, 50, "x", "0"), tbox(r2, 50, "y", "0"), tbox(r2, 50, "z", "0")
	local r3 = row(L)
	ilbl(r3, "Size x", 36)
	local kb = tbox(r3, 50, "1", "1")
	ilbl(r3, "See", 24)
	local tb = tbox(r3, 44, "0-1", "")
	local r4 = row(L)
	ilbl(r4, "Color", 34)
	local cb = tbox(r4, 100, "#hex or r,g,b (empty = keep)", "")
	local list

	local function rad(v) return math.rad(v) end
	local function weldOf(acc)
		local h = acc:FindFirstChild("Handle")
		if not h then return nil, nil end
		return h, h:FindFirstChild("AccessoryWeld") or h:FindFirstChildWhichIsA("Weld")
	end
	local function fillFrom(vals)
		mx.Text, my.Text, mz.Text = tostring(vals[1]), tostring(vals[2]), tostring(vals[3])
		rx.Text, ry.Text, rz.Text = tostring(vals[4]), tostring(vals[5]), tostring(vals[6])
		kb.Text = "1"
	end
	local function applyReal(acc)
		local h, w = weldOf(acc)
		if not h then say("This accessory has no handle.") return end
		local o = X.orig[acc]
		if not o then
			local sm = h:FindFirstChildOfClass("SpecialMesh")
			o = { c1 = w and w.C1, size = h.Size, color = h.Color, tr = h.Transparency, mesh = sm and sm.Scale }
			X.orig[acc] = o
		end
		if w and o.c1 then
			w.C1 = o.c1 * CFrame.new(num(mx, 0), num(my, 0), num(mz, 0)) * CFrame.Angles(rad(num(rx, 0)), rad(num(ry, 0)), rad(num(rz, 0)))
		end
		local k = math.max(0.05, num(kb, 1))
		if h:IsA("MeshPart") then
			h.Size = o.size * k
		else
			local sm = h:FindFirstChildOfClass("SpecialMesh")
			if sm and o.mesh then sm.Scale = o.mesh * k end
		end
		if cb.Text ~= "" then h.Color = parseColor(cb.Text, o.color) end
		if tb.Text ~= "" then h.Transparency = math.clamp(num(tb, 0), 0, 1) end
		say("Accessory updated.")
	end
	local function resetReal(acc)
		local h, w = weldOf(acc)
		local o = X.orig[acc]
		if not h or not o then say("Nothing to reset.") return end
		if w and o.c1 then w.C1 = o.c1 end
		if h:IsA("MeshPart") then h.Size = o.size else
			local sm = h:FindFirstChildOfClass("SpecialMesh")
			if sm and o.mesh then sm.Scale = o.mesh end
		end
		h.Color, h.Transparency = o.color, o.tr
		fillFrom({ 0, 0, 0, 0, 0, 0 })
		say("Accessory is back to normal.")
	end
	local function applyPiece(e)
		local s = {}
		for k2, v in pairs(e.spec) do s[k2] = v end
		local base = X.baseSize or s.size
		s.off = Vector3.new(num(mx, 0), num(my, 0), num(mz, 0))
		s.rot = Vector3.new(num(rx, 0), num(ry, 0), num(rz, 0))
		s.size = base * math.max(0.05, num(kb, 1))
		if cb.Text ~= "" then s.color = parseColor(cb.Text, s.color or rgb(90, 140, 255)) end
		if tb.Text ~= "" then s.tr = math.clamp(num(tb, 0), 0, 1) end
		local ne = addPiece(s, 1)
		table.remove(S.pieces, #S.pieces)
		for _, p in ipairs(e.parts) do kill(p) end
		e.spec, e.parts, e.scale = ne.spec, ne.parts, 1
		say("Piece updated.")
	end

	local function selectReal(acc)
		X.sel = { kind = "real", inst = acc }
		selLbl2.Text = "Editing (real): " .. acc.Name
		local o = X.orig[acc]
		fillFrom({ 0, 0, 0, 0, 0, 0 })
		cb.Text, tb.Text = "", ""
	end
	local function selectPiece(e, n)
		X.sel = { kind = "piece", e = e }
		selLbl2.Text = "Editing (fake piece): " .. (e.premadeKey or "My piece") .. " #" .. n
		local s = e.spec
		X.baseSize = s.size
		local off, rot = s.off or Vector3.zero, s.rot or Vector3.zero
		fillFrom({ off.X, off.Y, off.Z, rot.X, rot.Y, rot.Z })
		local c0 = s.color or rgb(90, 140, 255)
		cb.Text = string.format("#%02x%02x%02x", math.floor(c0.R * 255 + 0.5), math.floor(c0.G * 255 + 0.5), math.floor(c0.B * 255 + 0.5))
		tb.Text = tostring(s.tr or 0)
	end

	local r5 = row(L)
	btn(r5, "Apply", 56, "green", function()
		local s = X.sel
		if not s then say("Tap Edit on an item first.") return end
		if s.kind == "real" then
			if s.inst and s.inst.Parent then applyReal(s.inst) else say("That accessory is gone.") end
		else
			applyPiece(s.e)
		end
	end)
	btn(r5, "Reset", 50, "blue", function()
		local s = X.sel
		if s and s.kind == "real" and s.inst then resetReal(s.inst) else say("Reset works on real accessories.") end
	end)
	local r6 = row(L)
	local refresh
	btn(r6, "Hide / show", 80, "grey", function()
		local s = X.sel
		if not s or s.kind ~= "real" or not s.inst then say("Select a real accessory first.") return end
		local hid = not X.hidden[s.inst]
		X.hidden[s.inst] = hid or nil
		for _, d in ipairs(s.inst:GetDescendants()) do
			if d:IsA("BasePart") then d.LocalTransparencyModifier = hid and 1 or 0 end
		end
	end)
	btn(r6, "Copy it", 56, "violet", function()
		local s = X.sel
		local h = hum()
		if not s or s.kind ~= "real" or not s.inst or not h then say("Select a real accessory first.") return end
		local cl
		pcall(function() s.inst.Archivable = true cl = s.inst:Clone() end)
		if cl then pcall(function() h:AddAccessory(cl) end) say("Copied. The copy is a fake extra one.") refresh() end
	end)
	btn(r6, "Delete", 50, "red", function()
		local s = X.sel
		if not s then return end
		if s.kind == "real" then kill(s.inst) else removeEntry(s.e) if S.refreshPieces then S.refreshPieces() end end
		X.sel = nil
		selLbl2.Text = "Nothing selected"
		refresh()
	end)
	local r7 = row(L)
	btn(r7, "Make fake piece", 96, "gold", function() showPage("acc") end)
	btn(r7, "Wear from catalog", 108, "gold", function() showPage("real") end)
	lbl(L, "Real = accessories you are wearing. Fake = 3D pieces you made. Move/Turn are in studs/degrees.", rgb(150, 150, 170), 9)

	local cnt = lbl(R, "", rgb(120, 250, 205))
	btn(R, "Refresh list", 90, "blue", function() refresh() end, 24)
	list = Instance.new("Frame")
	list.BackgroundTransparency = 1
	list.Size = UDim2.new(1, -10, 0, 0)
	list.AutomaticSize = Enum.AutomaticSize.Y
	list.Parent = R
	local ll2 = Instance.new("UIListLayout")
	ll2.Padding = UDim.new(0, 3)
	ll2.Parent = list
	refresh = function()
		if not list.Parent then return end
		clearGui(list)
		local c = char()
		local n = 0
		if c then
			for _, a in ipairs(c:GetChildren()) do
				if a:IsA("Accessory") then
					n = n + 1
					local rr = row(list)
					local tag = "real"
					for _, w in ipairs(S.wornAcc or {}) do if w.obj == a then tag = "catalog" end end
					ilbl(rr, a.Name .. " (" .. tag .. ")", 170)
					btn(rr, "Edit", 44, "blue", function() selectReal(a) end, 22)
				end
			end
		end
		for i = #S.pieces, math.max(1, #S.pieces - 30), -1 do
			local e = S.pieces[i]
			n = n + 1
			local rr = row(list)
			ilbl(rr, (e.premadeKey or "My piece") .. " #" .. i .. " (fake)", 170)
			btn(rr, "Edit", 44, "blue", function() selectPiece(e, i) end, 22)
		end
		cnt.Text = n .. " accessory / piece on you"
	end
	refresh()
end

-- =====================================================================
--  PAGE: MY CHARACTER (see yourself, take anything off)
-- =====================================================================
PG.outfit = function(L, R)
	local X = { removed = {} }
	lbl(L, "This is your character right now. Take things off with the buttons under it or the list on the right.", rgb(200, 200, 220), 10)
	local holder = row(L, 226)
	local vp = Instance.new("ViewportFrame")
	vp.Size = UDim2.new(0, 214, 0, 224)
	vp.BackgroundColor3 = rgb(14, 14, 16)
	vp.BorderSizePixel = 0
	vp.Ambient = rgb(165, 165, 175)
	vp.LightColor = rgb(255, 255, 255)
	vp.LightDirection = Vector3.new(-1, -1, -1)
	vp.Parent = holder
	corner(vp, 8)
	local vstat = Instance.new("TextLabel")
	vstat.BackgroundTransparency = 1
	vstat.Size = UDim2.new(1, 0, 0, 24)
	vstat.Position = UDim2.new(0, 0, 0.5, -12)
	vstat.TextColor3 = rgb(200, 200, 210)
	vstat.Font = Enum.Font.Gotham
	vstat.TextSize = 11
	vstat.Text = "Loading..."
	vstat.Parent = vp
	local model, angle, basePivot, cam2 = nil, 0, CFrame.new(), nil
	local function loadPreview()
		if model then model:Destroy() model = nil end
		if cam2 then cam2:Destroy() cam2 = nil end
		local c = char()
		if not c then vstat.Text = "No body yet" vstat.Visible = true return end
		local okc, m = pcall(function()
			c.Archivable = true
			return c:Clone()
		end)
		if not okc or not m then vstat.Text = "Preview not available" vstat.Visible = true return end
		for _, d in ipairs(m:GetDescendants()) do
			if d:IsA("BaseScript") then d:Destroy()
			elseif d:IsA("BasePart") then
				d.Anchored = true
				d.LocalTransparencyModifier = 0
			end
		end
		m.Parent = vp
		local cf, size = m:GetBoundingBox()
		cam2 = Instance.new("Camera")
		cam2.FieldOfView = 35
		local dist = (size.Y / 2) / math.tan(math.rad(35 / 2)) * 1.2
		cam2.CFrame = CFrame.lookAt(cf.Position + Vector3.new(0, 0, -dist), cf.Position)
		cam2.Parent = vp
		vp.CurrentCamera = cam2
		basePivot = CFrame.new(m:GetPivot().Position)
		model = m
		vstat.Visible = false
	end
	conn(RunService.RenderStepped, function(dt)
		if model and model.Parent then
			angle = angle + dt * 0.9
			model:PivotTo(basePivot * CFrame.Angles(0, angle, 0))
		end
	end)

	local list
	local function refresh()
		task.spawn(loadPreview)
		if not list or not list.Parent then return end
		clearGui(list)
		local c = char()
		if not c then return end
		local n = 0
		local function item(text, fn)
			n = n + 1
			local rr = row(list)
			ilbl(rr, text, 190)
			btn(rr, "Off", 40, "red", function() fn() task.delay(0.3, refresh) end, 22)
		end
		for _, d in ipairs(c:GetChildren()) do
			if d:IsA("Accessory") then item(d.Name .. " (accessory)", function() X.removed[#X.removed + 1] = { inst = d, parent = c } d.Parent = nil end)
			elseif d:IsA("Shirt") then item("Shirt", function() X.removed[#X.removed + 1] = { inst = d, parent = c } d.Parent = nil end)
			elseif d:IsA("Pants") then item("Pants", function() X.removed[#X.removed + 1] = { inst = d, parent = c } d.Parent = nil end)
			elseif d:IsA("ShirtGraphic") then item("T-shirt print", function() X.removed[#X.removed + 1] = { inst = d, parent = c } d.Parent = nil end)
			end
		end
		local head = c:FindFirstChild("Head")
		local face = head and head:FindFirstChildWhichIsA("Decal")
		if face and face.Transparency < 1 then
			item("Face", function()
				X.removed[#X.removed + 1] = { inst = face, tr = face.Transparency }
				face.Transparency = 1
			end)
		end
		if c:FindFirstChild("ZanzerOverlay27") or (OV.parts and next(OV.parts)) or (genv.ZanzerEngine25 and genv.ZanzerEngine25.Over and next(genv.ZanzerEngine25.Over.parts or {})) then
			item("Bundle body", function()
				OV.clear()
				local E = genv.ZanzerEngine25
				local h = hum()
				if E and E.Body and E.Body.realBackup and h then
					pcall(function() h:ApplyDescription(E.Body.realBackup) end)
					E.Body.realBackup = nil
				end
			end)
		end
		for i, e in ipairs(S.pieces or {}) do
			item((e.premadeKey or "Fake piece") .. " #" .. i .. " (fake)", function() removeEntry(e) end)
		end
		if n == 0 then lbl(list, "Nothing on you right now.", rgb(150, 150, 170), 10) end
	end

	local function offClass(...)
		local c = char()
		if not c then return end
		local names = { ... }
		for _, d in ipairs(c:GetChildren()) do
			for _, cn in ipairs(names) do
				if d:IsA(cn) then
					X.removed[#X.removed + 1] = { inst = d, parent = c }
					d.Parent = nil
					break
				end
			end
		end
	end
	local r1 = row(L)
	btn(r1, "Clothes off", 80, "violet", function()
		offClass("Shirt", "Pants", "ShirtGraphic")
		removeTemplate("shirt")
		removeTemplate("pants")
		refresh()
	end)
	btn(r1, "Accessories off", 100, "violet", function() offClass("Accessory") refresh() end)
	local r2 = row(L)
	btn(r2, "Bundle off", 80, "violet", function()
		OV.clear()
		local E = genv.ZanzerEngine25
		local h = hum()
		if E and E.Body and E.Body.realBackup and h then
			pcall(function() h:ApplyDescription(E.Body.realBackup) end)
			E.Body.realBackup = nil
		end
		refresh()
	end)
	btn(r2, "Fake pieces off", 100, "violet", function()
		for i = #S.pieces, 1, -1 do removeEntry(S.pieces[i]) end
		refresh()
	end)
	local r3 = row(L)
	btn(r3, "TAKE OFF EVERYTHING", 190, "red", function()
		offClass("Shirt", "Pants", "ShirtGraphic", "Accessory")
		removeTemplate("shirt")
		removeTemplate("pants")
		clearShells()
		for i = #S.pieces, 1, -1 do removeEntry(S.pieces[i]) end
		OV.clear()
		refresh()
		say("Everything is off.")
	end, 28)
	local r4 = row(L)
	btn(r4, "Put back", 70, "green", function()
		for _, r in ipairs(X.removed) do
			if r.parent and r.inst then pcall(function() r.inst.Parent = r.parent end) end
			if r.tr and r.inst then pcall(function() r.inst.Transparency = r.tr end) end
		end
		X.removed = {}
		refresh()
		say("Put everything back.")
	end)
	btn(r4, "Refresh", 60, "blue", refresh)

	sec(R, "What you are wearing")
	list = Instance.new("Frame")
	list.BackgroundTransparency = 1
	list.Size = UDim2.new(1, -10, 0, 0)
	list.AutomaticSize = Enum.AutomaticSize.Y
	list.Parent = R
	local ll = Instance.new("UIListLayout")
	ll.Padding = UDim.new(0, 3)
	ll.Parent = list
	S.outfitRefresh = refresh
	refresh()
end

PG.pics = function(L, R)
	lbl(L, "Step 1: pick a picture.  Step 2: wear it on your body, or place it anywhere in the world.", rgb(200, 200, 220))
	local top = row(L, 66)
	local prev = Instance.new("ImageLabel")
	prev.Size = UDim2.new(0, 62, 0, 62)
	prev.BackgroundColor3 = rgb(20, 20, 24)
	prev.BorderSizePixel = 0
	prev.ScaleType = Enum.ScaleType.Fit
	prev.Image = S.pic or ""
	prev.Parent = top
	corner(prev, 6)
	local col = Instance.new("Frame")
	col.BackgroundTransparency = 1
	col.Size = UDim2.new(0, 250, 0, 62)
	col.Parent = top
	local cl = Instance.new("UIListLayout")
	cl.Padding = UDim.new(0, 4)
	cl.Parent = col
	btn(col, "PICK PICTURE FROM MY GALLERY", 220, "gold", function()
		openFiles(function(spec) usePicture(spec) end)
	end, 28, 11)
	local ra = row(col)
	local linkBox = tbox(ra, 170, "or paste a link / number", "")
	btn(ra, "Use", 40, "blue", function()
		local sp = makeSpec(linkBox.Text)
		if sp then usePicture(sp) else say("Type a link or a number first.") end
	end)
	local info = lbl(L, S.picSpec and ("Picture ready: " .. tostring(S.picSpec)) or "No picture yet.", rgb(120, 250, 205), 9)
	local bigRow = row(L, 30)
	btn(bigRow, "PUT PICTURE ON MY BODY (see my character)", 270, "green", function() picBodyDialog() end, 28, 11)

	local rg
	local function refreshRecent()
		if not rg or not rg.Parent then return end
		clearGui(rg)
		local n = #S.ward
		for i = n, math.max(1, n - 29), -1 do
			local spec = S.ward[i]
			local card = Instance.new("TextButton")
			card.Text = ""
			card.LayoutOrder = n - i
			card.Parent = rg
			styleBtn(card, "grey", 10)
			local th = Instance.new("ImageLabel")
			th.BackgroundTransparency = 1
			th.Position = UDim2.new(0, 3, 0, 3)
			th.Size = UDim2.new(1, -6, 1, -6)
			th.ScaleType = Enum.ScaleType.Fit
			th.Parent = card
			task.spawn(function()
				local a = resolveSpec(spec)
				if a and th.Parent then th.Image = a end
			end)
			card.MouseButton1Click:Connect(function() usePicture(spec) end)
		end
	end
	S.onPictureExtra = function()
		if prev.Parent then prev.Image = S.pic or "" end
		if info.Parent then info.Text = "Picture ready: " .. tostring(S.picSpec) end
		refreshRecent()
	end

	sec(L, "A) Put it on my body")
	pictureActions(L)

	sec(L, "B) Place it anywhere in the world")
	local r1 = row(L)
	toggle(r1, "Tap world to place", 150, function() return PLC.on end, function(v) PLC.on = v end)
	local r2 = row(L)
	ilbl(r2, "Wide", 28)
	local wb = tbox(r2, 46, "4", tostring(PLC.w))
	ilbl(r2, "Tall", 24)
	local hb = tbox(r2, 46, "4", tostring(PLC.h))
	ilbl(r2, "Turn", 28)
	local rb = tbox(r2, 46, "0", tostring(PLC.roll))
	btn(r2, "Set", 36, "blue", function()
		PLC.w, PLC.h, PLC.roll = num(wb, 4), num(hb, 4), num(rb, 0)
		say("Picture size " .. PLC.w .. " x " .. PLC.h .. ", turn " .. PLC.roll)
	end)
	local r3 = row(L)
	toggle(r3, "Stick to moving things", 150, function() return PLC.glue end, function(v) PLC.glue = v end)
	local r4 = row(L)
	btn(r4, "Place in front of me", 130, "gold", function() PLC.here() end)
	btn(r4, "Delete ALL", 80, "red", function() PLC.clearAll() end)
	lbl(L, "Turn 'Tap world to place' ON, then tap any wall, floor or object. The Placer page has delete mode.", rgb(150, 150, 170), 9)

	sec(R, "My pictures (tap one to use it)")
	rg = gridBox(R, 84, 84)
	refreshRecent()
end

PG.photo = function(L, R)
	local top = row(L, 56)
	local prev = Instance.new("ImageLabel")
	prev.Size = UDim2.new(0, 54, 0, 54)
	prev.BackgroundColor3 = rgb(20, 20, 24)
	prev.BorderSizePixel = 0
	prev.ScaleType = Enum.ScaleType.Fit
	prev.Parent = top
	corner(prev, 6)
	S.prevImg = prev
	local col = Instance.new("Frame")
	col.BackgroundTransparency = 1
	col.Size = UDim2.new(0, 230, 0, 54)
	col.Parent = top
	local cl = Instance.new("UIListLayout")
	cl.Padding = UDim.new(0, 4)
	cl.Parent = col
	local ra = row(col)
	btn(ra, "My pictures", 84, "green", function() openFiles(function(spec) usePicture(spec) end) end)
	local linkBox = tbox(ra, 90, "link / number", "")
	btn(ra, "Use", 34, "blue", function()
		local sp = makeSpec(linkBox.Text)
		if sp then usePicture(sp) else say("Type a link or a number first.") end
	end)
	S.picInfo = lbl(col, "No picture yet.", rgb(120, 250, 205), 9)
	S.onPicture = function()
		if S.prevImg and S.prevImg.Parent then S.prevImg.Image = S.pic or "" end
		if S.picInfo then S.picInfo.Text = "Picture ready: " .. tostring(S.picSpec) end
		if S.refreshWard then S.refreshWard() end
	end
	pictureActions(L)

	sec(R, "Web pictures (uses the Safe search switch at the top)")
	local rs = row(R)
	local wq = tbox(rs, 190, "search any picture", "")
	local W = { q = "", offset = 0, loading = false, gen = 0 }
	local grid = gridBox(R, 84, 84)
	local info = lbl(R, "", rgb(170, 170, 190))
	local function run(append)
		if not append then
			W.gen = W.gen + 1
			W.offset = 0
			W.loading = false
			clearGui(grid)
		end
		if W.q == "" or W.loading then return end
		W.loading = true
		local gen = W.gen
		info.Text = "Searching..."
		task.spawn(function()
			local ok, items = pcall(function()
				if not append and string.match(W.q, "^https?://") then return { { full = W.q, thumb = W.q } } end
				return webSearch(W.q, W.offset)
			end)
			if gen ~= W.gen then W.loading = false return end
			if not ok or type(items) ~= "table" then
				info.Text = "Search failed. Your executor may block web requests."
				W.loading = false
				return
			end
			W.offset = W.offset + 35
			if #items == 0 then
				info.Text = append and "No more results." or "No results."
				W.loading = false
				return
			end
			info.Text = "Tap a picture to use it."
			for i, item in ipairs(items) do
				local card = Instance.new("TextButton")
				card.Text = ""
				card.Parent = grid
				styleBtn(card, "grey", 10)
				local th = Instance.new("ImageLabel")
				th.BackgroundTransparency = 1
				th.Position = UDim2.new(0, 3, 0, 3)
				th.Size = UDim2.new(1, -6, 1, -6)
				th.ScaleType = Enum.ScaleType.Fit
				th.Parent = card
				task.spawn(function()
					task.wait(0.05 * (i - 1))
					if gen ~= W.gen or not th.Parent then return end
					local okA, asset = pcall(function() return webToAsset(item.thumb or item.full) end)
					if okA and asset and th.Parent then th.Image = asset end
				end)
				card.MouseButton1Click:Connect(function()
					task.spawn(function()
						info.Text = "Loading picture..."
						local url = item.full or item.thumb
						local a = webToAsset(url)
						if not a and item.thumb and item.thumb ~= url then
							url = item.thumb
							a = webToAsset(url)
						end
						if a then
							usePicture("web:" .. url)
							info.Text = "Picture loaded."
						else
							info.Text = "Could not load that picture. Try another."
						end
					end)
				end)
			end
			W.loading = false
		end)
	end
	btn(rs, "Search", 56, "green", function() W.q = wq.Text run(false) end)
	btn(rs, "More", 44, "blue", function() run(true) end)
	wq.FocusLost:Connect(function(enter) if enter then W.q = wq.Text run(false) end end)
end

-- =====================================================================
--  PAGE: WARDROBE
-- =====================================================================
PG.ward = function(L, R)
	lbl(L, "Your saved pictures (right). Tap one to use it, then tap what to put it on. They stay saved.", rgb(200, 200, 220))
	local r1 = row(L)
	btn(r1, "Add from my pictures", 140, "green", function() openFiles(function(spec) usePicture(spec) end) end)
	btn(r1, "Web search", 80, "violet", function() showPage("photo") end)
	local r1b = row(L)
	local lb = tbox(r1b, 130, "link or number", "")
	btn(r1b, "Add", 40, "blue", function()
		local sp = makeSpec(lb.Text)
		if sp then usePicture(sp) end
	end)
	btn(r1b, "Delete all", 70, "red", function() S.ward = {} saveWard() S.refreshWard() end)
	local info = lbl(L, "", rgb(120, 250, 205))
	pictureActions(L)
	local grid = gridBox(R, 78, 86)
	S.refreshWard = function()
		if not grid.Parent then return end
		clearGui(grid)
		info.Text = (#S.ward == 0) and "Nothing saved yet." or (tostring(#S.ward) .. " saved. Selected: " .. tostring(S.picSpec or "none"))
		for i, spec in ipairs(S.ward) do
			local card = Instance.new("TextButton")
			card.Text = ""
			card.Parent = grid
			styleBtn(card, "grey", 10)
			setOn(card, spec == S.picSpec)
			local th = Instance.new("ImageLabel")
			th.BackgroundTransparency = 1
			th.Position = UDim2.new(0, 3, 0, 3)
			th.Size = UDim2.new(1, -6, 0, 62)
			th.ScaleType = Enum.ScaleType.Fit
			th.Parent = card
			local nm = Instance.new("TextLabel")
			nm.BackgroundTransparency = 1
			nm.Position = UDim2.new(0, 2, 0, 66)
			nm.Size = UDim2.new(1, -4, 0, 18)
			nm.Text = (spec:match("([^/\\:]+)$") or spec)
			nm.TextColor3 = WHITE
			nm.Font = Enum.Font.Gotham
			nm.TextSize = 8
			nm.TextTruncate = Enum.TextTruncate.AtEnd
			nm.Parent = card
			local del = btn(card, "x", 18, "red", function()
				table.remove(S.ward, i)
				saveWard()
				S.refreshWard()
			end, 18, 10)
			del.Position = UDim2.new(1, -20, 0, 2)
			card.MouseButton1Click:Connect(function() usePicture(spec) end)
			task.spawn(function()
				task.wait(0.04 * i)
				local a = resolveSpec(spec)
				if a and th.Parent then th.Image = a end
			end)
		end
	end
end

-- =====================================================================
--  PAGE: PLACER (tap anywhere in the world to put the picture there)
-- =====================================================================
PG.place = function(L, R)
	lbl(L, "Turn Placing ON, then tap anywhere in the world (wall, floor, anything). Your picture is placed right there.", rgb(200, 200, 220))
	local info = lbl(L, "", rgb(120, 250, 205))
	local function refreshInfo() info.Text = "Picture: " .. tostring(S.picSpec or "none yet (pick one on the Picture page)") end
	refreshInfo()
	local r0 = row(L)
	btn(r0, "Pick picture", 90, "green", function()
		openFiles(function(spec) usePicture(spec) task.delay(1, refreshInfo) end)
	end)
	btn(r0, "Wardrobe", 70, "violet", function() showPage("ward") end)
	local r1 = row(L)
	toggle(r1, "Placing", 90, function() return PLC.on end, function(v) PLC.on = v if v then refreshInfo() end end)
	cycle(r1, 130, { "Mode: place", "Mode: delete", "Mode: my body" }, function() return PLC.mode end, function(v) PLC.mode = v end)
	local r2 = row(L)
	ilbl(r2, "Wide", 28)
	local wb = tbox(r2, 46, "4", "4")
	ilbl(r2, "Tall", 24)
	local hb = tbox(r2, 46, "4", "4")
	ilbl(r2, "Turn", 28)
	local rb = tbox(r2, 46, "0", "0")
	btn(r2, "Set", 36, "blue", function()
		PLC.w, PLC.h, PLC.roll = num(wb, 4), num(hb, 4), num(rb, 0)
		say("Picture size " .. PLC.w .. " x " .. PLC.h .. ", turn " .. PLC.roll)
	end)
	local r3 = row(L)
	toggle(r3, "Stick to moving things", 150, function() return PLC.glue end, function(v) PLC.glue = v end)
	local r4 = row(L)
	btn(r4, "Place in front of me", 130, "gold", function() PLC.here() end)
	btn(r4, "Delete ALL", 80, "red", function() PLC.clearAll() end)
	local r5 = row(L)
	btn(r5, "On my chest", 84, "violet", function() PLC.bodyAt("chest") end)
	btn(r5, "On my back", 78, "violet", function() PLC.bodyAt("back") end)
	btn(r5, "On my face", 78, "violet", function() PLC.bodyAt("face") end)
	btn(r5, "Clear my body", 92, "red", function() PLC.clearBody() end)
	lbl(L, "Mode: my body = tap your own body and the picture sticks to exactly that spot and moves with you. Set Wide and Tall small first (try 1 and 1).", rgb(150, 150, 170), 9)
	lbl(L, "Delete mode: tap a placed picture to remove it. Any size works (type any number).", rgb(150, 150, 170), 9)
	sec(R, "MY GALLERY (all my photos - tap one to use it)")
	local gr = row(R)
	local gfolder = tbox(gr, 150, "extra folder (optional)", "")
	local gInfo = lbl(R, "Opening your photos...", rgb(170, 170, 190), 9)
	local galGrid = gridBox(R, 84, 84)
	local G = { cards = {}, gen = 0, loaded = false, sel = nil }
	local function galleryThumbs(gen)
		task.spawn(function()
			while G.gen == gen and galGrid.Parent do
				local did = 0
				local top = R.AbsolutePosition.Y
				local hgt = R.AbsoluteWindowSize.Y
				for _, c in ipairs(G.cards) do
					if not c.done and c.img.Parent then
						local ay = c.card.AbsolutePosition.Y
						if ay + 90 > top - 250 and ay < top + hgt + 250 then
							c.done = true
							did = did + 1
							local asset = fileToAsset(c.path)
							if asset and c.img.Parent then c.img.Image = asset end
							if did >= 3 then break end
						end
					end
				end
				task.wait(did > 0 and 0.05 or 0.3)
			end
		end)
	end
	local function galleryRefresh()
		G.gen = G.gen + 1
		local gen = G.gen
		clearGui(galGrid)
		G.cards, G.sel = {}, nil
		gInfo.Text = "Looking for your photos (every folder)..."
		task.spawn(function()
			local files, err = scanImages(S.extraRoot)
			if gen ~= G.gen then return end
			if err then gInfo.Text = "Can't read folders: " .. tostring(err) return end
			if #files == 0 then
				gInfo.Text = "No photos found. This executor can only see its own folders. Copy photos into its Workspace folder (or type a folder above), then press Refresh."
				return
			end
			gInfo.Text = #files .. " photos found. Tap one to use it."
			for i, path in ipairs(files) do
				if i > 900 then break end
				local card = Instance.new("TextButton")
				card.Text = ""
				card.LayoutOrder = i
				card.Parent = galGrid
				styleBtn(card, "grey", 10)
				local th = Instance.new("ImageLabel")
				th.BackgroundTransparency = 1
				th.Position = UDim2.new(0, 3, 0, 3)
				th.Size = UDim2.new(1, -6, 1, -6)
				th.ScaleType = Enum.ScaleType.Fit
				th.Parent = card
				local rec = { card = card, img = th, path = path }
				G.cards[#G.cards + 1] = rec
				card.MouseButton1Click:Connect(function()
					task.spawn(function()
						local asset, e2 = fileToAsset(path)
						if not asset then gInfo.Text = "Could not open that photo: " .. tostring(e2) return end
						usePicture("file:" .. path)
						if G.sel and G.sel.card.Parent then
							local o = G.sel.card:FindFirstChildOfClass("UIStroke")
							if o then o.Color = rgb(220, 190, 255) o.Thickness = 1.1 end
						end
						local st = card:FindFirstChildOfClass("UIStroke")
						if st then st.Color = rgb(255, 215, 60) st.Thickness = 3 end
						G.sel = rec
						refreshInfo()
						gInfo.Text = "Using: " .. (string.match(path, "([^/\\]+)$") or path)
					end)
				end)
				if i % 40 == 0 then task.wait() end
			end
			galleryThumbs(gen)
		end)
	end
	btn(gr, "Refresh", 60, "blue", function()
		if gfolder.Text ~= "" then S.extraRoot = gfolder.Text end
		galleryRefresh()
	end)
	S.autoload = S.autoload or {}
	S.autoload.place = function()
		if G.loaded then return end
		G.loaded = true
		galleryRefresh()
	end
	local cnt = lbl(R, "", rgb(120, 250, 205))
	local list = Instance.new("Frame")
	list.BackgroundTransparency = 1
	list.Size = UDim2.new(1, -10, 0, 0)
	list.AutomaticSize = Enum.AutomaticSize.Y
	list.Parent = R
	local lg = Instance.new("UIGridLayout")
	lg.CellSize = UDim2.new(0, 120, 0, 24)
	lg.CellPadding = UDim2.new(0, 4, 0, 4)
	lg.SortOrder = Enum.SortOrder.LayoutOrder
	lg.Parent = list
	PLC.refresh = function()
		if not list.Parent then return end
		clearGui(list)
		cnt.Text = tostring(#PLC.items) .. " pictures placed"
		local k = 0
		for n = #PLC.items, math.max(1, #PLC.items - 39), -1 do
			local p = PLC.items[n]
			k = k + 1
			local b = btn(list, "Picture " .. n .. "  x", 120, "red", function() PLC.remove(p) end, 24, 10)
			b.LayoutOrder = k
		end
	end
	PLC.refresh()
end

-- =====================================================================
--  PAGE: ACCESSORY EDITOR
-- =====================================================================
PG.acc = function(L, R)
	lbl(L, "Make your own piece. Choose where it goes, then size, place, turn and color. Any number works.", rgb(200, 200, 220))
	local E = { part = 1, shape = 1, mat = 1, pic = 1, both = false, sel = nil }
	local names = partNames()
	local r1 = row(L)
	ilbl(r1, "Part", 28)
	cycle(r1, 100, names, function() return E.part end, function(v) E.part = v end)
	ilbl(r1, "Shape", 34)
	cycle(r1, 70, SHAPES, function() return E.shape end, function(v) E.shape = v end)
	local r1b = row(L)
	ilbl(r1b, "Material", 46)
	cycle(r1b, 110, MATS, function() return E.mat end, function(v) E.mat = v end)
	cycle(r1b, 130, { "Picture: none", "Picture: on faces", "Picture: sticker" }, function() return E.pic end, function(v) E.pic = v end)
	local r2 = row(L)
	ilbl(r2, "Size", 28)
	local sx, sy, sz = tbox(r2, 52, "x", "1"), tbox(r2, 52, "y", "1"), tbox(r2, 52, "z", "1")
	local r2b = row(L)
	ilbl(r2b, "Place", 28)
	local px, py, pz = tbox(r2b, 52, "x", "0"), tbox(r2b, 52, "y", "1"), tbox(r2b, 52, "z", "0")
	local r3 = row(L)
	ilbl(r3, "Turn", 28)
	local rx, ry, rz = tbox(r3, 52, "x", "0"), tbox(r3, 52, "y", "0"), tbox(r3, 52, "z", "0")
	local r3b = row(L)
	ilbl(r3b, "Color", 34)
	local cb = tbox(r3b, 84, "#hex or r,g,b", "#5a8cff")
	ilbl(r3b, "See", 24)
	local tb = tbox(r3b, 44, "0-1", "0")
	local r4 = row(L)
	ilbl(r4, "Mesh id", 44)
	local mb = tbox(r4, 76, "number", "")
	ilbl(r4, "Texture", 40)
	local xb2 = tbox(r4, 76, "number", "")
	local r4b = row(L)
	ilbl(r4b, "Mesh x", 36)
	local msb = tbox(r4b, 44, "1", "1")
	toggle(r4b, "Both sides", 96, function() return E.both end, function(v) E.both = v end)

	local function formSpec()
		return {
			group = PARTLIST[E.part][2],
			size = Vector3.new(num(sx, 1), num(sy, 1), num(sz, 1)),
			off = Vector3.new(num(px, 0), num(py, 0), num(pz, 0)),
			rot = Vector3.new(num(rx, 0), num(ry, 0), num(rz, 0)),
			color = parseColor(cb.Text, rgb(90, 140, 255)),
			tr = math.clamp(num(tb, 0), 0, 1),
			shape = SHAPES[E.shape], mat = MATS[E.mat],
			mesh = mb.Text:match("(%d+)"), tex = xb2.Text:match("(%d+)"), mscale = num(msb, 1),
			frac = false,
			pic = (E.pic == 2 and "decal") or (E.pic == 3 and "sticker") or nil,
		}
	end
	local r6 = row(L)
	btn(r6, "Add piece", 76, "green", function()
		if not char() then say("No body yet.") return end
		local spec = formSpec()
		local e = addPiece(spec, 1)
		local made = #e.parts
		if made == 0 then
			removeEntry(e)
			say("That body part is not on your body. Try Head or Torso.")
			return
		end
		if E.both then
			local mi = partIndexByLabel(PARTLIST[E.part][3])
			if mi ~= E.part then
				local e2 = addPiece(mirrorSpec(spec, PARTLIST[mi][2]), 1)
				made = made + #e2.parts
			end
		end
		S.refreshPieces()
		say(made .. " piece(s) added.")
		if S.setLast then S.setLast("my piece", "fake", function() removeEntry(e) S.refreshPieces() end) end
	end)
	btn(r6, "Update selected", 104, "blue", function()
		local e = E.sel and S.pieces[E.sel]
		if not e then say("Tap Edit next to a piece first.") return end
		local ne = addPiece(formSpec(), 1)
		table.remove(S.pieces, #S.pieces)
		for _, p in ipairs(e.parts) do kill(p) end
		e.spec, e.parts, e.scale = ne.spec, ne.parts, 1
		S.refreshPieces()
		say("Piece updated.")
	end)
	local r7 = row(L)
	btn(r7, "Delete all pieces", 110, "red", function() clearPieces() say("All pieces deleted.") end)
	local cnt = lbl(R, "", rgb(120, 250, 205))
	local list = Instance.new("Frame")
	list.BackgroundTransparency = 1
	list.Size = UDim2.new(1, -10, 0, 0)
	list.AutomaticSize = Enum.AutomaticSize.Y
	list.Parent = R
	local ll = Instance.new("UIListLayout")
	ll.Padding = UDim.new(0, 3)
	ll.Parent = list
	S.refreshPieces = function()
		if S.preBtns then
			for label, b in pairs(S.preBtns) do setOn(b, S.premade[label] ~= nil) end
		end
		if not list.Parent then return end
		clearGui(list)
		cnt.Text = tostring(#S.pieces) .. " piece group(s) on you"
		for n = #S.pieces, math.max(1, #S.pieces - 30), -1 do
			local e = S.pieces[n]
			local r = row(list)
			ilbl(r, (e.premadeKey or "My piece") .. " #" .. n, 110)
			btn(r, "Edit", 44, "blue", function()
				E.sel = n
				local s = e.spec
				sx.Text, sy.Text, sz.Text = tostring(s.size.X), tostring(s.size.Y), tostring(s.size.Z)
				px.Text, py.Text, pz.Text = tostring(s.off.X), tostring(s.off.Y), tostring(s.off.Z)
				rx.Text, ry.Text, rz.Text = tostring(s.rot.X), tostring(s.rot.Y), tostring(s.rot.Z)
				say("Piece " .. n .. " loaded. Change numbers, then Update selected.")
			end, 22)
			btn(r, "x", 30, "red", function()
				removeEntry(e)
				if e.premadeKey and S.premade[e.premadeKey] then S.premade[e.premadeKey] = nil end
				S.refreshPieces()
			end, 22)
		end
	end
	S.refreshPieces()
end

-- =====================================================================
--  PAGE: SHADER
-- =====================================================================
PG.shade = function(L, R)
	lbl(L, "World shaders change how the game looks (only for you). Offline, no AI, no errors.", rgb(200, 200, 220))
	local r1 = row(L)
	local sbx = tbox(r1, 190, "type: sunset, night, neon, horror...", "")
	btn(r1, "Apply word", 80, "green", function() smartShader(sbx.Text) end)
	sbx.FocusLost:Connect(function(enter) if enter then smartShader(sbx.Text) end end)
	local r2 = row(L)
	for i, w in ipairs(WORLD) do
		local idx = i
		btn(r2, w[1], 92, "violet", function() applyWorld(idx) end)
	end
	btn(r2, "World OFF", 92, "red", worldOff)
	sec(R, "World numbers (any number, press Set)")
	local function numRow(label, prop, default)
		local r = row(R)
		ilbl(r, label, 120)
		local b = tbox(r, 70, tostring(default), "")
		btn(r, "Set", 44, "blue", function()
			local v = tonumber(b.Text)
			if v then setLight(prop, v) say(label .. " = " .. tostring(v)) end
		end)
	end
	numRow("Brightness", "Brightness", 2)
	numRow("Exposure", "ExposureCompensation", 0)
	numRow("Time of day (0-24)", "ClockTime", 14)
	numRow("Fog end", "FogEnd", 100000)
	numRow("Fog start", "FogStart", 0)
	sec(R, "Body shaders (your body only)")
	local rc = row(R)
	ilbl(rc, "Color", 34)
	local colBox = tbox(rc, 110, "optional #hex or r,g,b", "")
	local r3 = row(R)
	for i, sh in ipairs(BODYSH) do
		local idx = i
		btn(r3, sh[1], 76, "orange", function() applyBodyShader(idx, parseColor(colBox.Text, nil)) end)
	end
	local r4 = row(R)
	btn(r4, "Body shader OFF", 110, "red", bodyShaderOff)
	btn(r4, "Everything OFF", 110, "red", function() bodyShaderOff() worldOff() end)
end

-- =====================================================================
--  PAGE: BLOCKS
-- =====================================================================
PG.block = function(L, R)
	lbl(L, "Make as many blocks as you type with one tap. Put your picture on them. Delete one or all.", rgb(200, 200, 220))
	local B = { layout = 1, anchored = true, usePic = true }
	local r1 = row(L)
	ilbl(r1, "How many", 56)
	local cnt = tbox(r1, 60, "10", "10")
	ilbl(r1, "Color", 32)
	local colb = tbox(r1, 70, "#hex", "")
	local r1b = row(L)
	ilbl(r1b, "Size", 28)
	local bx, by, bz = tbox(r1b, 52, "wide", "2"), tbox(r1b, 52, "tall", "2"), tbox(r1b, 52, "deep", "2")
	local r2 = row(L)
	cycle(r2, 120, LAYOUTS, function() return B.layout end, function(v) B.layout = v end)
	toggle(r2, "Stay in air", 100, function() return B.anchored end, function(v) B.anchored = v end)
	local r2b = row(L)
	toggle(r2b, "My picture", 100, function() return B.usePic end, function(v) B.usePic = v end)
	toggle(r2b, "Tap block = delete", 130, function() return S.tapDelete end, function(v) S.tapDelete = v end)
	local r3 = row(L)
	btn(r3, "MAKE BLOCKS", 120, "green", function()
		task.spawn(function()
			makeBlocks(num(cnt, 10), num(bx, 2), num(by, 2), num(bz, 2), B.layout, B.anchored, B.usePic, colb.Text)
		end)
	end, 28, 12)
	btn(r3, "Delete ALL", 84, "red", deleteAllBlocks, 28, 11)
	btn(r3, "Delete last", 76, "red", function()
		local p = S.blocks[#S.blocks]
		if p then deleteBlock(p) end
	end, 28, 11)
	local info = lbl(R, "", rgb(120, 250, 205))
	local list = Instance.new("Frame")
	list.BackgroundTransparency = 1
	list.Size = UDim2.new(1, -10, 0, 0)
	list.AutomaticSize = Enum.AutomaticSize.Y
	list.Parent = R
	local lg = Instance.new("UIGridLayout")
	lg.CellSize = UDim2.new(0, 110, 0, 24)
	lg.CellPadding = UDim2.new(0, 4, 0, 4)
	lg.SortOrder = Enum.SortOrder.LayoutOrder
	lg.Parent = list
	S.refreshBlocks = function()
		if not list.Parent then return end
		clearGui(list)
		info.Text = tostring(#S.blocks) .. " blocks in the world" .. ((#S.blocks > 40) and " (showing the last 40)" or "")
		local k = 0
		for n = #S.blocks, math.max(1, #S.blocks - 39), -1 do
			local p = S.blocks[n]
			k = k + 1
			local b = btn(list, "Block " .. n .. "  x", 110, "red", function() deleteBlock(p) end, 24, 10)
			b.LayoutOrder = k
		end
	end
	S.refreshBlocks()
end

-- =====================================================================
--  PAGE: BODY
-- =====================================================================
PG.body = function(L, R)
	-- ===== PICTURE ON MY BODY: tap any spot on your body and the picture appears right there =====
	do
		local BP = { on = false, mode = 1, w = 1.2, h = 1.2, roll = 0, items = {} }
		sec(R, "Picture on my body (tap to place)")
		local binfo = lbl(R, "", rgb(120, 250, 205), 10)
		local function refreshB()
			binfo.Text = "Picture: " .. tostring(S.picSpec or "none yet - tap Pick picture") .. "   |   " .. #BP.items .. " on my body"
		end
		refreshB()
		local b0 = row(R)
		btn(b0, "Pick picture", 90, "green", function()
			openFiles(function(spec) usePicture(spec) task.delay(1, refreshB) end)
		end)
		btn(b0, "Wardrobe", 70, "violet", function() showPage("ward") end)
		local b1 = row(R)
		toggle(b1, "Tap my body", 110, function() return BP.on end, function(v)
			BP.on = v
			if v then refreshB() say("Now tap your body. Zoom the camera out so you can see yourself.") end
		end)
		cycle(b1, 110, { "Mode: place", "Mode: delete" }, function() return BP.mode end, function(v) BP.mode = v end)
		local b2 = row(R)
		ilbl(b2, "Wide", 28)
		local bpw = tbox(b2, 44, "1.2", "1.2")
		ilbl(b2, "Tall", 24)
		local bph = tbox(b2, 44, "1.2", "1.2")
		ilbl(b2, "Turn", 28)
		local bpr = tbox(b2, 44, "0", "0")
		btn(b2, "Set", 36, "blue", function()
			BP.w, BP.h, BP.roll = num(bpw, 1.2), num(bph, 1.2), num(bpr, 0)
			say("Body picture size " .. BP.w .. " x " .. BP.h .. ", turn " .. BP.roll)
		end)
		local b3 = row(R)
		btn(b3, "Undo last", 80, "orange", function()
			local p = table.remove(BP.items)
			if p then kill(p) end
			refreshB()
		end)
		local function clearBodyPics()
			for _, p in ipairs(BP.items) do kill(p) end
			BP.items = {}
			refreshB()
		end
		S.bodyPicClear = clearBodyPics
		btn(b3, "Delete all", 80, "red", function() clearBodyPics() say("All body pictures are deleted.") end)
		lbl(R, "Delete mode: tap a picture on your body to remove it. Put pictures on after you set your body size.", rgb(150, 150, 170), 9)

		local function bodyRay(sp, stickersOnly)
			local c = char()
			local cam = Workspace.CurrentCamera
			if not c or not cam then return nil end
			local list = {}
			for _, d in ipairs(c:GetDescendants()) do
				if d:IsA("BasePart") then
					local isSt = d.Name == "BodyPic27"
					if stickersOnly then
						if isSt then list[#list + 1] = d end
					elseif not isSt and d.Name ~= "HumanoidRootPart" and d.Transparency < 0.95 then
						list[#list + 1] = d
					end
				end
			end
			if #list == 0 then return nil end
			local rp = RaycastParams.new()
			rp.FilterType = Enum.RaycastFilterType.Include
			rp.FilterDescendantsInstances = list
			local ray = cam:ScreenPointToRay(sp.X, sp.Y)
			return Workspace:Raycast(ray.Origin, ray.Direction * 1000, rp)
		end
		local function placeOnBody(hit)
			if not S.pic then say("Pick a picture first (Pick picture button).") return end
			local target = hit.Instance
			local p = Instance.new("Part")
			p.Name = "BodyPic27"
			p.Size = Vector3.new(math.max(0.05, BP.w), math.max(0.05, BP.h), 0.05)
			p.Transparency = 1
			p.CanCollide = false
			p.CanQuery = true
			p.CanTouch = false
			p.Massless = true
			p.Anchored = false
			p.TopSurface = Enum.SurfaceType.Smooth
			p.BottomSurface = Enum.SurfaceType.Smooth
			local normal = hit.Normal
			local up = Vector3.new(0, 1, 0)
			if math.abs(normal.Y) > 0.95 then up = Vector3.new(0, 0, -1) end
			local at = hit.Position + normal * 0.03
			p.CFrame = CFrame.lookAt(at, at + normal, up) * CFrame.Angles(0, 0, math.rad(BP.roll))
			p.Parent = char()
			local w = Instance.new("WeldConstraint")
			w.Part0 = p
			w.Part1 = target
			w.Parent = p
			stickerGui(p, { Enum.NormalId.Front }, S.pic)
			BP.items[#BP.items + 1] = p
			refreshB()
			say("Picture placed on your " .. target.Name .. ".")
		end
		local startPos
		conn(UIS.InputBegan, function(input, gp)
			if gp or not BP.on then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				startPos = input.Position
			end
		end)
		conn(UIS.InputEnded, function(input)
			if not BP.on or not startPos then return end
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
			local sp = startPos
			startPos = nil
			if (input.Position - sp).Magnitude > 14 then return end
			if BP.mode == 2 then
				local res = bodyRay(sp, true)
				if res and res.Instance then
					for i, q in ipairs(BP.items) do
						if q == res.Instance then table.remove(BP.items, i) break end
					end
					kill(res.Instance)
					refreshB()
				end
			else
				local res = bodyRay(sp, false)
				if res then placeOnBody(res) end
			end
		end)
		conn(player.CharacterAdded, function() BP.items = {} task.defer(refreshB) end)
	end
	lbl(L, "Any number works: 0.1 = tiny, 1 = normal, 10 = giant, 1000 = enormous. No limit.", rgb(200, 200, 220))
	local r1 = row(L)
	ilbl(r1, "Wide", 30)
	local bw = tbox(r1, 52, "1", "1")
	ilbl(r1, "Tall", 28)
	local bh = tbox(r1, 52, "1", "1")
	local r1b = row(L)
	ilbl(r1b, "Deep", 30)
	local bd = tbox(r1b, 52, "1", "1")
	ilbl(r1b, "Head", 28)
	local bhd = tbox(r1b, 52, "1", "1")
	local function applyAll() bodySize(num(bw, 1), num(bh, 1), num(bd, 1), num(bhd, 1)) end
	local r2 = row(L)
	btn(r2, "Apply size", 80, "green", applyAll)
	local function mul(f)
		bw.Text, bh.Text, bd.Text = tostring(num(bw, 1) * f), tostring(num(bh, 1) * f), tostring(num(bd, 1) * f)
		applyAll()
	end
	btn(r2, "x2", 38, "blue", function() mul(2) end)
	btn(r2, "/2", 38, "blue", function() mul(0.5) end)
	btn(r2, "x10", 38, "blue", function() mul(10) end)
	btn(r2, "/10", 38, "blue", function() mul(0.1) end)
	local r3 = row(L)
	ilbl(r3, "Same for all", 70)
	local ub = tbox(r3, 60, "number", "")
	btn(r3, "Apply", 52, "green", function()
		local v = tonumber(ub.Text)
		if v then
			bw.Text, bh.Text, bd.Text = tostring(v), tostring(v), tostring(v)
			applyAll()
		end
	end)
	local r4 = row(L)
	btn(r4, "Reset body", 90, "red", function()
		bw.Text, bh.Text, bd.Text, bhd.Text = "1", "1", "1", "1"
		bodyReset()
	end)
	ilbl(r4, "Hip height", 60)
	local hb = tbox(r4, 50, "2", "")
	btn(r4, "Set", 40, "blue", function()
		local h, v = hum(), tonumber(hb.Text)
		if h and v then pcall(function() h.HipHeight = v end) end
	end)
	lbl(L, "Put clothes on after you change the size, or they are rebuilt to fit automatically.", rgb(150, 150, 170), 9)

	sec(R, "One part only (set the whole body first, then a part)")
	local P1 = { part = 1 }
	local r5 = row(R)
	cycle(r5, 110, partNames(), function() return P1.part end, function(v) P1.part = v end)
	local r5b = row(R)
	local pw, ph, pd = tbox(r5b, 52, "wide", "1"), tbox(r5b, 52, "tall", "1"), tbox(r5b, 52, "deep", "1")
	btn(r5b, "Apply part", 76, "green", function()
		partSize(PARTLIST[P1.part][2], num(pw, 1), num(ph, 1), num(pd, 1))
	end)
	sec(R, "Head and face")
	local r6 = row(R)
	for _, sh in ipairs({ "Block", "Ball", "Cylinder", "Wedge" }) do
		local shape = sh
		btn(r6, "Head " .. sh, 84, "violet", function() headShape(shape) end)
	end
	local r6b = row(R)
	toggle(r6b, "Show head", 90, function() return S.headShown ~= false end, function(v) S.headShown = v headVisible(v) end)
	local r7 = row(R)
	local fb = tbox(r7, 110, "face number", "")
	btn(r7, "Wear face", 80, "gold", function() wearFace(fb.Text) end)
	btn(r7, "Face off", 70, "red", noFace)
end

-- =====================================================================
--  PAGE: MOVE
-- =====================================================================
-- on-screen up/down for flying
do
	local f = Instance.new("Frame")
	f.Size = UDim2.new(0, 56, 0, 116)
	f.Position = UDim2.new(1, -66, 1, -190)
	f.BackgroundTransparency = 1
	f.Visible = false
	f.Parent = gui
	S.flyBtns = f
	local function hold(text, y, key)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0, 56, 0, 54)
		b.Position = UDim2.new(0, 0, 0, y)
		b.Text = text
		b.Parent = f
		styleBtn(b, "blue", 22)
		b.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then S[key] = true end
		end)
		b.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then S[key] = false end
		end)
	end
	hold("UP", 0, "flyUp")
	hold("DN", 62, "flyDown")
end

PG.move = function(L, R)
	local function setRow(parent, label, default, fn, w)
		local r = row(parent)
		ilbl(r, label, w or 96)
		local b = tbox(r, 64, tostring(default), "")
		btn(r, "Set", 40, "blue", function()
			local v = tonumber(b.Text)
			if v then fn(v) say(label .. " = " .. tostring(v)) end
		end)
		return r
	end
	sec(L, "Anti-fling (stops other players flinging you)")
	local AF = S.af or { on = false }
	S.af = AF
	local function afStop()
		AF.on = false
		if AF.c1 then AF.c1:Disconnect() AF.c1 = nil end
		if AF.c2 then AF.c2:Disconnect() AF.c2 = nil end
	end
	local function afStart()
		afStop()
		AF.on = true
		AF.safe = nil
		local RS = game:GetService("RunService")
		-- other players' bodies stop pushing you (runs before physics every frame)
		AF.c1 = RS.Stepped:Connect(function()
			for _, pl in ipairs(Players:GetPlayers()) do
				if pl ~= player and pl.Character then
					for _, d in ipairs(pl.Character:GetDescendants()) do
						if d:IsA("BasePart") and d.CanCollide then d.CanCollide = false end
					end
				end
			end
		end)
		-- if something launches or spins you anyway, stop it and put you back
		AF.c2 = RS.Heartbeat:Connect(function()
			local r = root()
			if not r then return end
			local v = r.AssemblyLinearVelocity
			local w = r.AssemblyAngularVelocity.Magnitude
			local flat = Vector3.new(v.X, 0, v.Z).Magnitude
			if flat > 200 or v.Y > 250 or w > 50 then
				r.AssemblyLinearVelocity = Vector3.zero
				r.AssemblyAngularVelocity = Vector3.zero
				if AF.safe then r.CFrame = AF.safe end
			else
				AF.safe = r.CFrame
			end
		end)
	end
	local af0 = row(L)
	toggle(af0, "Anti-fling", 110, function() return AF.on end, function(v)
		if v then afStart() say("Anti-fling is ON. Other players can't push or fling you.") else afStop() say("Anti-fling is off.") end
	end)
	lbl(L, "Other players' bodies stop colliding with you, and if you get launched or spun anyway you are stopped and put back where you were.", rgb(150, 150, 170), 9)
	sec(L, "Freeze me and move my character")
	local FRZ = S.frz or { on = false, step = 2, spin = false, spot = nil }
	S.frz = FRZ
	if not FRZ.hooked then
		FRZ.hooked = true
		conn(player.CharacterAdded, function() FRZ.on = false end)
	end
	local function frzSet(v)
		FRZ.on = v
		local r = root()
		if r then r.Anchored = v end
		say(v and "You are frozen. Use the arrows to move yourself." or "You can walk again.")
	end
	local function nudge(dir, scale)
		local r = root()
		if not r then return end
		local f, rt = Vector3.new(0, 0, -1), Vector3.new(1, 0, 0)
		local cam = Workspace.CurrentCamera
		if cam then
			local cf = cam.CFrame
			local ff = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
			local rr = Vector3.new(cf.RightVector.X, 0, cf.RightVector.Z)
			if ff.Magnitude > 0.01 then f = ff.Unit end
			if rr.Magnitude > 0.01 then rt = rr.Unit end
		end
		local d
		if dir == "left" then d = -rt
		elseif dir == "right" then d = rt
		elseif dir == "forward" then d = f
		elseif dir == "back" then d = -f
		elseif dir == "up" then d = Vector3.new(0, 1, 0)
		else d = Vector3.new(0, -1, 0) end
		r.CFrame = r.CFrame + d * FRZ.step * (scale or 1)
	end
	local function turnMe(deg)
		local r = root()
		if r then r.CFrame = r.CFrame * CFrame.Angles(0, math.rad(deg), 0) end
	end
	local function holdBtn(parent, text, w, k, fn)
		local b = btn(parent, text, w, k, nil, 30, 11)
		local held = false
		b.InputBegan:Connect(function(i)
			if (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1) and not held then
				held = true
				task.spawn(function()
					fn(1)
					task.wait(0.3)
					while held do
						fn(0.25)
						task.wait(0.04)
					end
				end)
			end
		end)
		b.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then held = false end
		end)
		return b
	end
	local fr0 = row(L)
	toggle(fr0, "Freeze me", 90, function() return FRZ.on end, function(v) frzSet(v) end)
	ilbl(fr0, "Step", 30)
	local stepBox = tbox(fr0, 46, "2", tostring(FRZ.step))
	btn(fr0, "Set", 36, "blue", function()
		local v = tonumber(stepBox.Text)
		if v and v > 0 then FRZ.step = v say("Each tap moves you " .. v .. " studs.") end
	end)
	local fr1 = row(L)
	holdBtn(fr1, "Forward", 70, "blue", function(sc) nudge("forward", sc) end)
	local fr2 = row(L)
	holdBtn(fr2, "Left", 70, "blue", function(sc) nudge("left", sc) end)
	holdBtn(fr2, "Back", 70, "blue", function(sc) nudge("back", sc) end)
	holdBtn(fr2, "Right", 70, "blue", function(sc) nudge("right", sc) end)
	local fr3 = row(L)
	holdBtn(fr3, "Up", 70, "green", function(sc) nudge("up", sc) end)
	holdBtn(fr3, "Down", 70, "green", function(sc) nudge("down", sc) end)
	holdBtn(fr3, "Turn left", 70, "violet", function(sc) turnMe(-15 * sc) end)
	holdBtn(fr3, "Turn right", 70, "violet", function(sc) turnMe(15 * sc) end)
	local fr4 = row(L)
	btn(fr4, "Save spot", 70, "grey", function()
		local r = root()
		if r then FRZ.spot = r.CFrame say("Spot saved.") end
	end)
	btn(fr4, "Back to spot", 84, "grey", function()
		local r = root()
		if r and FRZ.spot then r.CFrame = FRZ.spot say("Back at your saved spot.") else say("Save a spot first.") end
	end)
	btn(fr4, "Drop to floor", 84, "orange", function()
		local r = root()
		if not r then return end
		local rp = RaycastParams.new()
		rp.FilterType = Enum.RaycastFilterType.Exclude
		rp.FilterDescendantsInstances = { char() }
		local res = Workspace:Raycast(r.Position, Vector3.new(0, -2000, 0), rp)
		if res then r.CFrame = r.CFrame + Vector3.new(0, (res.Position.Y + 3.2) - r.Position.Y, 0) say("Dropped to the floor.") end
	end)
	toggle(fr4, "Spin", 56, function() return FRZ.spin end, function(v)
		FRZ.spin = v
		if v then
			task.spawn(function()
				while FRZ.spin do
					turnMe(8)
					task.wait(0.03)
				end
			end)
		end
	end)
	lbl(L, "Freeze stops your walking. Hold an arrow to keep moving. Left and Right follow your camera. Turn spins your character in place.", rgb(150, 150, 170), 9)
	sec(L, "Move (others see you moving, flying and teleporting)")
	setRow(L, "Walk speed", 16, setSpeed)
	setRow(L, "Jump power", 50, setJump)
	local rg = setRow(L, "Gravity", 196.2, setGravity)
	btn(rg, "Normal", 52, "grey", function() setGravity(196.2) end)
	setRow(L, "Fly speed", 60, function(v) S.flySpeed = v end)
	local r1 = row(L)
	toggle(r1, "Fly", 60, function() return S.flyOn end, function(v) fly(v) end)
	toggle(r1, "No clip", 74, function() return S.noclipOn end, function(v) noclip(v) end)
	toggle(r1, "Infinite jump", 104, function() return S.infJump end, function(v) S.infJump = v end)
	local r1b = row(L)
	toggle(r1b, "Tap to teleport", 110, function() return S.clickTP end, function(v) S.clickTP = v end)
	local r2 = row(L)
	btn(r2, "Up 20", 52, "blue", function() teleportBy(0, 20, 0) end)
	btn(r2, "Forward 50", 76, "blue", function() teleportBy(0, 0, -50) end)
	btn(r2, "Back 50", 62, "blue", function() teleportBy(0, 0, 50) end)
	local r2b = row(L)
	btn(r2b, "Sit", 40, "grey", function() sit(true) end)
	btn(r2b, "Stand", 50, "grey", function() sit(false) end)
	btn(r2b, "Reset me", 70, "red", respawn)
	sec(L, "View (only you)")
	setRow(L, "Field of view", 70, fov)
	setRow(L, "Max zoom", 128, zoom)
	setRow(L, "Time of day", 14, sunHour)
	local r3 = row(L)
	toggle(r3, "Bright", 76, function() return S.brightOn end, function(v) bright(v) end)
	toggle(r3, "No fog", 76, function() return S.noFog end, function(v) S.noFog = v noFog(v) end)
	toggle(r3, "X-ray", 70, function() return #S.xrayParts > 0 end, function(v) xray(v) end)
	local r3b = row(L)
	toggle(r3b, "Invisible", 86, function() return S.invisOn end, function(v) invisible(v) end)
	toggle(r3b, "FPS + ping", 90, function() return S.fpsLbl and S.fpsLbl.Visible or false end, function(v) setFps(v) end)

	sec(R, "Emotes and animations (other players see these)")
	local r4 = row(R)
	for _, e in ipairs({ "wave", "point", "dance", "dance2", "dance3", "laugh", "cheer" }) do
		local name = e
		btn(r4, name, 56, "violet", function() emote(name) end)
	end
	local r5 = row(R)
	local ab = tbox(r5, 110, "animation number", "")
	btn(r5, "Play", 44, "green", function() playAnim(ab.Text) end)
	btn(r5, "Stop", 44, "red", stopAnim)
	sec(R, "Players")
	local r9 = row(R)
	btn(r9, "Refresh list", 90, "blue", function() S.refreshPlayers() end)
	btn(r9, "View me", 70, "grey", viewSelf)
	local plist = Instance.new("Frame")
	plist.BackgroundTransparency = 1
	plist.Size = UDim2.new(1, -10, 0, 0)
	plist.AutomaticSize = Enum.AutomaticSize.Y
	plist.Parent = R
	local pl = Instance.new("UIListLayout")
	pl.Padding = UDim.new(0, 3)
	pl.Parent = plist
	S.refreshPlayers = function()
		if not plist.Parent then return end
		clearGui(plist)
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= player then
				local r = row(plist)
				ilbl(r, p.DisplayName, 120)
				btn(r, "Go to", 52, "blue", function() gotoPlayer(p) end, 22)
				btn(r, "Watch", 52, "violet", function() viewPlayer(p) end, 22)
			end
		end
	end
	S.refreshPlayers()
end

-- =====================================================================
--  PAGE: TOOLS (hand tools / gear)
-- =====================================================================
PG.tools = function(L, R)
	lbl(L, "Hand tools. Search real Roblox gear, type a tool number, or copy a tool from the game you are in.", rgb(200, 200, 220))
	PGG.status = lbl(L, "Search gear, then tap one on the right.", rgb(120, 250, 205))
	PGG.grid = gridBox(R, 70, 90)
	local G = { q = "" }
	local function go(append)
		PGG.run(append, function(params)
			params.SearchKeyword = G.q or ""
			pcall(function() params.AssetTypes = { Enum.AvatarAssetType.Gear } end)
			pcall(function() params.SortType = Enum.CatalogSortType.Relevance end)
			pcall(function() params.IncludeOffSale = true end)
		end, function(id, item)
			task.spawn(function() giveTool(id, item and item.Name) end)
		end)
	end
	local r1 = row(L)
	local sb = tbox(r1, 160, "search gear (sword, coil, gun...)", "")
	btn(r1, "Search", 56, "green", function() G.q = sb.Text go(false) end)
	btn(r1, "More", 44, "blue", function() go(true) end)
	sb.FocusLost:Connect(function(enter) if enter then G.q = sb.Text go(false) end end)
	local r2 = row(L)
	local gb = tbox(r2, 110, "tool number", "")
	btn(r2, "Get tool", 70, "gold", function() task.spawn(function() giveTool(gb.Text) end) end)
	sec(L, "Popular tools")
	local r3 = row(L)
	for _, g in ipairs(GEAR) do
		local gid, gname = g[2], g[1]
		btn(r3, gname, 88, "blue", function() task.spawn(function() giveTool(gid, gname) end) end)
	end
	sec(L, "Built-in tools")
	local r4 = row(L)
	btn(r4, "Click TP tool", 90, "gold", function() makeBuiltinTool("tp") end)
	btn(r4, "Click Delete tool", 110, "gold", function() makeBuiltinTool("del") end)
	local r5 = row(L)
	btn(r5, "Tools from this game", 140, "violet", function() S.showGameTools() end)
	btn(r5, "Drop my tools", 100, "red", function()
		local bp = player:FindFirstChildOfClass("Backpack")
		if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then kill(t) end end end
		local c = char()
		if c then for _, t in ipairs(c:GetChildren()) do if t:IsA("Tool") then kill(t) end end end
		say("Tools removed.")
	end)
	sec(L, "Picture on a tool")
	local TPIC = S.toolPics or {}
	S.toolPics = TPIC
	local function pickTool()
		local c = char()
		local t = c and c:FindFirstChildOfClass("Tool")
		if not t then
			local bp = player:FindFirstChildOfClass("Backpack")
			t = bp and bp:FindFirstChildOfClass("Tool")
		end
		return t
	end
	local function undoPic(t)
		local rec = TPIC[t]
		if not rec then return end
		for _, o in ipairs(rec.add) do kill(o) end
		for p, tr in pairs(rec.tr) do if p.Parent then p.Transparency = tr end end
		for p, col in pairs(rec.col) do if p.Parent then p.Color = col end end
		TPIC[t] = nil
	end
	local rt = row(L)
	btn(rt, "Wrap tool in picture", 120, "green", function()
		if not S.pic then say("Pick a picture first (Placer or Picture tab).") return end
		local t = pickTool()
		if not t then say("Hold or carry a tool first.") return end
		undoPic(t)
		local rec = { add = {}, tr = {}, col = {} }
		for _, p in ipairs(t:GetDescendants()) do
			if p:IsA("BasePart") then
				local had = {}
				for _, d in ipairs(p:GetChildren()) do had[d] = true end
				rec.col[p] = p.Color
				decorate(p, S.pic)
				for _, d in ipairs(p:GetChildren()) do
					if not had[d] then rec.add[#rec.add + 1] = d end
				end
			end
		end
		TPIC[t] = rec
		say("Your picture is on " .. t.Name .. ".")
	end)
	btn(rt, "Tool = flat picture", 120, "blue", function()
		if not S.pic then say("Pick a picture first (Placer or Picture tab).") return end
		local t = pickTool()
		if not t then say("Hold or carry a tool first.") return end
		undoPic(t)
		local rec = { add = {}, tr = {}, col = {} }
		local handle = t:FindFirstChild("Handle")
		if not (handle and handle:IsA("BasePart")) then handle = t:FindFirstChildWhichIsA("BasePart", true) end
		if not handle then say("That tool has no parts.") return end
		for _, p in ipairs(t:GetDescendants()) do
			if p:IsA("BasePart") then
				rec.tr[p] = p.Transparency
				p.Transparency = 1
			end
		end
		local panel = Instance.new("Part")
		panel.Name = "ToolPic27"
		panel.Size = Vector3.new(2.6, 2.6, 0.06)
		panel.Transparency = 1
		panel.CanCollide = false
		panel.CanQuery = false
		panel.CanTouch = false
		panel.Massless = true
		panel.CFrame = handle.CFrame
		panel.Parent = t
		local w = Instance.new("Weld")
		w.Part0 = handle
		w.Part1 = panel
		w.Parent = panel
		stickerGui(panel, { Enum.NormalId.Front, Enum.NormalId.Back }, S.pic)
		rec.add[#rec.add + 1] = panel
		TPIC[t] = rec
		say(t.Name .. " now looks like your picture.")
	end)
	local rt2 = row(L)
	btn(rt2, "Undo picture", 90, "orange", function()
		local t = pickTool()
		if t and TPIC[t] then undoPic(t) say("Tool is back to normal.") else say("No picture on that tool.") end
	end)
	btn(rt2, "Picture as a tool", 110, "gold", function()
		if not S.pic then say("Pick a picture first (Placer or Picture tab).") return end
		local bp = player:FindFirstChildOfClass("Backpack")
		if not bp then say("No backpack yet.") return end
		local tool = Instance.new("Tool")
		tool.Name = "Picture"
		tool.RequiresHandle = true
		tool.CanBeDropped = false
		local h = Instance.new("Part")
		h.Name = "Handle"
		h.Size = Vector3.new(2.4, 2.4, 0.08)
		h.Transparency = 1
		h.CanCollide = false
		h.Massless = true
		h.Parent = tool
		stickerGui(h, { Enum.NormalId.Front, Enum.NormalId.Back }, S.pic)
		tool.Parent = bp
		local hm = hum()
		if hm then pcall(function() hm:EquipTool(tool) end) end
		say("Your picture is now a tool in your hand.")
	end)
	lbl(L, "Gear from the catalog works on your screen. Its server effects only work if the game itself uses that tool.", rgb(150, 150, 170), 9)
	local glist = Instance.new("Frame")
	glist.BackgroundTransparency = 1
	glist.Size = UDim2.new(1, -10, 0, 0)
	glist.AutomaticSize = Enum.AutomaticSize.Y
	glist.Parent = R
	local gl = Instance.new("UIListLayout")
	gl.Padding = UDim.new(0, 3)
	gl.Parent = glist
	S.showGameTools = function()
		clearGui(glist)
		local list = findGameTools()
		if #list == 0 then
			lbl(glist, "No tools found in this game.", rgb(170, 170, 190))
			return
		end
		for _, t in ipairs(list) do
			local r = row(glist)
			ilbl(r, t.Name, 140)
			btn(r, "Get", 44, "green", function() cloneGameTool(t) end, 22)
		end
		say(#list .. " tools found in this game.")
	end
end

-- =====================================================================
--  PAGE: EXPLORER
-- =====================================================================
PG.explore = function(L, R)
	lbl(L, "Look inside the game like a file browser. Tap a name to open it. Copy gives you its path.", rgb(200, 200, 220))
	local X = { cur = nil }
	local pathLbl = lbl(L, "game", rgb(120, 250, 205))
	local r1 = row(L)
	local list = Instance.new("Frame")
	list.BackgroundTransparency = 1
	list.Size = UDim2.new(1, -10, 0, 0)
	list.AutomaticSize = Enum.AutomaticSize.Y
	list.Parent = R
	local ll = Instance.new("UIListLayout")
	ll.Padding = UDim.new(0, 3)
	ll.Parent = list

	local function entry(o, label)
		local r = row(list)
		local isRemote = o:IsA("RemoteEvent") or o:IsA("RemoteFunction") or o:IsA("UnreliableRemoteEvent")
		local b = btn(r, label, 200, isRemote and "orange" or "grey", nil, 22, 9)
		b.TextXAlignment = Enum.TextXAlignment.Left
		b.MouseButton1Click:Connect(function()
			if #o:GetChildren() > 0 then
				X.cur = o
				S.exploreShow()
			else
				copyText(pathOf(o))
			end
		end)
		btn(r, "Path", 40, "blue", function() copyText(pathOf(o)) end, 22, 9)
		btn(r, "Name", 40, "grey", function() copyText(o.Name) end, 22, 9)
	end

	S.exploreShow = function()
		clearGui(list)
		if not X.cur then
			pathLbl.Text = "game"
			for _, n in ipairs(EXPLORE_ROOTS) do
				local ok, svc = pcall(function() return game:GetService(n) end)
				if ok and svc then entry(svc, n .. "  <" .. svc.ClassName .. ">  (" .. #svc:GetChildren() .. ")") end
			end
			return
		end
		pathLbl.Text = pathOf(X.cur)
		local kids = X.cur:GetChildren()
		table.sort(kids, function(a, b) return a.Name:lower() < b.Name:lower() end)
		for i, o in ipairs(kids) do
			if i > 250 then
				lbl(list, "... " .. (#kids - 250) .. " more not shown", rgb(170, 170, 190))
				break
			end
			local n = #o:GetChildren()
			entry(o, o.Name .. "  <" .. o.ClassName .. ">" .. (n > 0 and ("  (" .. n .. ")") or ""))
		end
	end
	btn(r1, "Top", 40, "grey", function() X.cur = nil S.exploreShow() end)
	btn(r1, "Up", 40, "grey", function()
		if X.cur and X.cur.Parent and X.cur.Parent ~= game then X.cur = X.cur.Parent else X.cur = nil end
		S.exploreShow()
	end)
	local r2 = row(L)
	btn(r2, "All remotes", 84, "orange", function()
		clearGui(list)
		pathLbl.Text = "All RemoteEvents / RemoteFunctions"
		local rem = findRemotes()
		if #rem == 0 then lbl(list, "None found.", rgb(170, 170, 190)) end
		for _, o in ipairs(rem) do entry(o, o.Name .. "  <" .. o.ClassName .. ">  " .. (o.Parent and o.Parent.Name or "")) end
	end)
	btn(r2, "Local scripts", 90, "violet", function()
		clearGui(list)
		pathLbl.Text = "Scripts you can see"
		local n = 0
		for _, o in ipairs(game:GetDescendants()) do
			if (o:IsA("LocalScript") or o:IsA("ModuleScript")) and not o:IsDescendantOf(game:GetService("CoreGui")) then
				n = n + 1
				if n > 250 then break end
				entry(o, o.Name .. "  <" .. o.ClassName .. ">")
			end
		end
	end)
	btn(r2, "Tools", 50, "gold", function()
		clearGui(list)
		pathLbl.Text = "Tools in the game"
		for i, o in ipairs(findGameTools()) do entry(o, o.Name .. "  <Tool>  " .. (o.Parent and o.Parent.Name or "")) end
	end)
	S.exploreShow()
end

-- =====================================================================
--  PAGE: BUFFY
-- =====================================================================
local function buffyAnswer(text)
	local s = string.lower(tostring(text or ""))
	if s == "" then return "Type something first." end
	local function has(...)
		for _, w in ipairs({ ... }) do
			if string.find(s, w, 1, true) then return true end
		end
		return false
	end
	local nums = {}
	for n in string.gmatch(s, "%-?%d+%.?%d*") do nums[#nums + 1] = tonumber(n) end
	local bigId = string.match(s, "(%d%d%d%d%d+)")
	local n1 = nums[1]
	if has("hello") or s == "hi" or has("hey") then
		return "Hi, I am Buffy. I live inside this script. Tell me what you want, like: make 50 blocks, head 5, big, shirt 123456, shader sunset, fly, speed 100, delete blocks, or help."
	end
	if has("help", "what can you") then
		return "I can: 'make 20 blocks', 'delete blocks', 'big' / 'small' / 'tall 3' / 'wide 2', 'head 4', 'shirt 123', 'pants 123', 'hat 123', 'shader night', 'shader off', 'fly', 'noclip', 'speed 80', 'jump 120', 'gravity 50', 'invisible', 'safe on' / 'safe off', 'fix lag', 'reset', 'place picture', 'go tools'. I am not a live AI, I know these words."
	end
	if has("who sees", "others see", "fe ", "other players") then
		return "Only you see clothes, blocks, sizes, shaders and pictures (Roblox does not let one player change what others see). Others DO see you move, fly, teleport, emote and play animations."
	end
	if has("block") then
		if has("delete", "remove", "clear", "erase") then deleteAllBlocks() return "All blocks are deleted." end
		local n = n1 or 10
		task.spawn(function() makeBlocks(n, 2, 2, 2, 1, true, true, "") end)
		return "Making " .. tostring(math.floor(n)) .. " blocks" .. (S.pic and " with your picture." or ". (Pick a picture first if you want it on them.)")
	end
	if has("place") and has("pic") then
		PLC.on = true
		S.showPage("place")
		return "Placing is ON. Tap anywhere in the world to put your picture there."
	end
	if has("shader", "shade") or has("sunset", "night", "neon", "horror", "anime", "winter", "desert", "underwater", "cinematic", "dream") then
		if has("off", "stop") then bodyShaderOff() worldOff() return "Shaders are off." end
		smartShader(s)
		return "Done. Say 'shader off' to undo."
	end
	if has("head") and n1 then partSize(HEAD, n1, n1, n1) return "Head size is " .. tostring(n1) .. "." end
	if has("reset body", "normal size", "normal body") then bodyReset() return "Body is normal." end
	if has("giant", "big", "huge") then local v = n1 or 3 bodySize(v, v, v, 1) return "Body size " .. tostring(v) .. "." end
	if has("tiny", "small", "mini") then local v = n1 or 0.4 bodySize(v, v, v, 1) return "Body size " .. tostring(v) .. "." end
	if has("tall") and n1 then bodySize(1, n1, 1, 1) return "Height is " .. tostring(n1) .. "." end
	if has("wide", "fat") and n1 then bodySize(n1, 1, 1, 1) return "Width is " .. tostring(n1) .. "." end
	if has("shirt", "pants", "tshirt", "t-shirt", "hat", "hair", "back", "face") and bigId then
		local cat = "Shirt"
		if has("pants") then cat = "Pants" elseif has("tshirt", "t-shirt") then cat = "TShirt"
		elseif has("hat") then cat = "Hat" elseif has("hair") then cat = "HairAccessory"
		elseif has("back") then cat = "BackAccessory" elseif has("face") then cat = "Face" end
		task.spawn(function() wearReal(cat, bigId) end)
		return "Putting " .. catLabel(cat) .. " " .. bigId .. " on you."
	end
	if has("cloth", "shirt", "pants") then return "Open Clothes. Tap a type, tap an item. Or type the number from roblox.com and press Wear number. For your own picture, use Picture then Shirt/Pants (template)." end
	if has("picture", "photo", "image") then S.showPage("photo") return "Opened Picture." end
	if has("wardrobe") then S.showPage("ward") return "Opened Wardrobe." end
	if has("bundle") then S.showPage("bundle") return "Opened Bundles." end
	if has("fly") then fly(not S.flyOn) return S.flyOn and "Fly is on." or "Fly is off." end
	if has("noclip", "no clip") then noclip(not S.noclipOn) return "No clip is " .. (S.noclipOn and "on." or "off.") end
	if has("invisible") then invisible(not S.invisOn) return "Done." end
	if has("speed") and n1 then setSpeed(n1) return "Walk speed " .. tostring(n1) .. "." end
	if has("jump") and n1 then setJump(n1) return "Jump power " .. tostring(n1) .. "." end
	if has("gravity") and n1 then setGravity(n1) return "Gravity " .. tostring(n1) .. "." end
	if has("safe") then
		S.safe = not has("off")
		local t = "Safe search: " .. (S.safe and "ON" or "OFF")
		if S.safeBtn1 then S.safeBtn1.Text = t setOn(S.safeBtn1, S.safe) end
		if S.safeBtn2 then S.safeBtn2.Text = t setOn(S.safeBtn2, S.safe) end
		return "Safe search is " .. (S.safe and "ON." or "OFF.")
	end
	if has("lag", "slow", "fps") then fixLag() return "Done. Shaders, pieces and wraps are off." end
	if has("reset", "everything") then S.resetAll() return "Everything is reset." end
	if has("go ", "open ") then
		for _, p in ipairs(PAGES) do
			if has(string.lower(p[2])) or has(p[1]) then S.showPage(p[1]) return "Opened " .. p[2] .. "." end
		end
	end
	if has("thank") then return "You are welcome." end
	if has("who", "you") then return "I am Buffy, a helper built into this script. I am not a live AI, but I press the buttons for you when you say a command. Say help." end
	return "I did not get that. Say 'help' to see what I can do."
end

PG.buffy = function(L, R)
	local log = Instance.new("ScrollingFrame")
	log.Size = UDim2.new(1, -8, 1, -36)
	log.BackgroundColor3 = rgb(20, 20, 24)
	log.BorderSizePixel = 0
	log.ScrollBarThickness = 4
	log.CanvasSize = UDim2.new(0, 0, 0, 0)
	log.AutomaticCanvasSize = Enum.AutomaticSize.Y
	log.Parent = R
	corner(log, 6)
	local ll = Instance.new("UIListLayout")
	ll.Padding = UDim.new(0, 3)
	ll.Parent = log
	local lp = Instance.new("UIPadding")
	lp.PaddingLeft = UDim.new(0, 5)
	lp.PaddingTop = UDim.new(0, 4)
	lp.PaddingRight = UDim.new(0, 5)
	lp.Parent = log
	local function talk(who, text)
		local l = Instance.new("TextLabel")
		l.Size = UDim2.new(1, -8, 0, 0)
		l.AutomaticSize = Enum.AutomaticSize.Y
		l.BackgroundTransparency = 1
		l.Font = Enum.Font.Gotham
		l.TextSize = 11
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.TextYAlignment = Enum.TextYAlignment.Top
		l.TextWrapped = true
		l.TextColor3 = (who == "Buffy") and rgb(200, 150, 255) or rgb(180, 255, 210)
		l.Text = who .. ": " .. tostring(text)
		l.Parent = log
		task.defer(function() if log.Parent then log.CanvasPosition = Vector2.new(0, 100000) end end)
	end
	local inp = tbox(R, 250, "Tell Buffy what to do...", "")
	inp.Position = UDim2.new(0, 4, 1, -28)
	local function send(t)
		if not t or t == "" then return end
		talk("You", t)
		local ok, ans = pcall(buffyAnswer, t)
		talk("Buffy", ok and ans or ("Oops: " .. tostring(ans)))
	end
	local sendBtn = btn(R, "Send", 60, "green", function()
		local t = inp.Text
		inp.Text = ""
		send(t)
	end)
	sendBtn.Position = UDim2.new(0, 258, 1, -28)
	inp.FocusLost:Connect(function(enter)
		if enter then
			local t = inp.Text
			inp.Text = ""
			send(t)
		end
	end)
	lbl(L, "Buffy lives in this script. She is not a live AI: she understands the commands below and presses the buttons for you.", rgb(200, 200, 220))
	local r2 = row(L)
	for _, q in ipairs({ "help", "make 30 blocks", "delete blocks", "big", "head 4", "shader sunset", "shader off", "fly", "who sees", "fix lag" }) do
		local qq = q
		btn(r2, qq, 90, "grey", function() send(qq) end)
	end
	talk("Buffy", "Hi, I am Buffy. Tell me what you want, like 'make 50 blocks' or 'shader night'. Say help.")
end

-- =====================================================================
--  PAGE: SETTINGS
-- =====================================================================
local function saveLook(i)
	if not char() then say("No body yet.") return end
	local function copy(t)
		local o = {}
		for k, v in pairs(t) do o[k] = v end
		return o
	end
	S.slots[i] = { saved = copy(S.saved), acc = copy(S.savedAcc), spec = S.picSpec, target = S.picTarget, clothes = S.picClothes and copy(S.picClothes) or nil }
	say("Look " .. i .. " is saved.")
end

local function wearLook(i)
	local l = S.slots[i]
	if not l then say("Look " .. i .. " is empty.") return end
	task.spawn(function()
		takeOffClothes()
		takeOffAcc()
		clearShells()
		for cat, v in pairs(l.saved) do wearReal(cat, v.id, true, v.tpl) end
		for cat, id in pairs(l.acc) do
			local keep = S.stack
			S.stack = true
			wearReal(cat, id, true)
			S.stack = keep
		end
		if l.spec then
			local a = resolveSpec(l.spec)
			if a then
				S.pic, S.picSpec = a, l.spec
				if l.clothes then
					S.picClothes = {}
					for cls in pairs(l.clothes) do pictureAsClothes(cls) end
				end
				if l.target then wearWrap(l.target) end
			end
		end
		say("Look " .. i .. " is on.")
	end)
end

PG.set = function(L, R)
	sec(L, "Switches")
	local r1 = row(L)
	local sb2
	sb2 = btn(r1, "Safe search: ON", 120, "grey", function()
		S.safe = not S.safe
		sb2.Text = "Safe search: " .. (S.safe and "ON" or "OFF")
		setOn(sb2, S.safe)
		if S.safeBtn1 then S.safeBtn1.Text = sb2.Text setOn(S.safeBtn1, S.safe) end
		say("Safe search is " .. (S.safe and "ON" or "OFF") .. ".")
	end)
	S.safeBtn2 = sb2
	sb2.Text = "Safe search: " .. (S.safe and "ON" or "OFF")
	setOn(sb2, S.safe)
	toggle(r1, "Keep after respawn", 130, function() return S.sticky end, function(v) S.sticky = v end)
	local r1b = row(L)
	toggle(r1b, "Stack accessories", 126, function() return S.stack end, function(v) S.stack = v end)
	toggle(r1b, "Bright world", 100, function() return S.brightOn end, function(v) bright(v) end)
	local r2 = row(L)
	toggle(r2, "FPS + ping", 90, function() return S.fpsLbl and S.fpsLbl.Visible or false end, function(v) setFps(v) end)
	sec(L, "Window")
	local r3 = row(L)
	ilbl(r3, "UI size", 44)
	local ub = tbox(r3, 50, "1", tostring(math.floor(uiScale.Scale * 100) / 100))
	btn(r3, "Set size", 64, "blue", function()
		local v = tonumber(ub.Text)
		if v and v > 0.2 then uiScale.Scale = v end
	end)
	btn(r3, "Center", 56, "blue", function()
		local cam = Workspace.CurrentCamera
		if not cam then return end
		local vs = cam.ViewportSize
		win.Position = UDim2.new(0, math.max(4, (vs.X - win.Size.X.Offset * uiScale.Scale) / 2), 0, math.max(4, (vs.Y - win.Size.Y.Offset * uiScale.Scale) / 2))
		win.Visible = true
	end)
	local r4 = row(L)
	btn(r4, "RESET EVERYTHING", 140, "red", function() if S.resetAll then S.resetAll() end end, 26, 11)
	btn(r4, "Fix lag", 80, "orange", fixLag, 26, 11)
	sec(R, "Looks (save what you wear, put it on later)")
	for i = 1, 3 do
		local r = row(R)
		ilbl(r, "Look " .. i, 46)
		btn(r, "Save", 60, "green", function() saveLook(i) end)
		btn(r, "Wear", 60, "blue", function() wearLook(i) end)
	end
	sec(R, "Who can see what")
	lbl(R, "ONLY YOU see: clothes, bundles, 3D pieces, pictures, blocks, sizes, shaders, tools from the catalog. Roblox does not let one player change what other players see.", rgb(190, 190, 210), 10)
	lbl(R, "EVERYONE sees: you walking, flying, teleporting, no-clip movement, emotes and animations you play.", rgb(120, 250, 205), 10)
	lbl(R, "To look different to everybody for real: change your avatar on roblox.com (or upload your shirt/pants template there as clothing) and rejoin.", rgb(190, 190, 210), 10)
end

-- =====================================================================
--  v31 PAGE: EMOTES  (basic + the whole emote catalog, favorites, quick bar)
-- =====================================================================
PG.emote = function(L, R)
	local AES = game:GetService("AvatarEditorService")
	local Em = { favs = {}, items = {}, seen = {}, loop = true, speedIdx = 2, mode = "Catalog", sortIdx = 1,
		query = "", loading = false, pages = nil, gen = 0, track = nil, activeId = nil, quickOn = false }
	local SPEEDS = { 0.5, 1, 1.5, 2, 3 }
	local SORTS = { "Relevance", "Favorited", "Sales", "Updated" }
	local BASIC = { "wave", "point", "dance", "dance2", "dance3", "laugh", "cheer" }
	local FAVFILE = "ZanzerStudioEmoteFavs.json"
pcall(function()
	local o = "RobStudioEmoteFavs.json"
	if isfile and readfile and writefile and isfile(o) and not isfile(FAVFILE) then writefile(FAVFILE, readfile(o)) end
end)
	do
		if type(readfile) == "function" then
			local ok, txt = pcall(readfile, FAVFILE)
			if ok and type(txt) == "string" and txt ~= "" then
				local ok2, d = pcall(function() return HttpService:JSONDecode(txt) end)
				if ok2 and type(d) == "table" then Em.favs = d end
			end
		end
	end
	local function saveFavs()
		if type(writefile) == "function" then
			pcall(function() writefile(FAVFILE, HttpService:JSONEncode(Em.favs)) end)
		end
	end
	local function isFav(id)
		for _, f in ipairs(Em.favs) do
			if f.id == id then return true end
		end
		return false
	end
	local function toggleFav(id, name)
		for i, f in ipairs(Em.favs) do
			if f.id == id then
				table.remove(Em.favs, i)
				saveFavs()
				return false
			end
		end
		Em.favs[#Em.favs + 1] = { id = id, name = name or ("Emote " .. tostring(id)) }
		saveFavs()
		return true
	end
	local function thumb(id) return "rbxthumb://type=Asset&id=" .. tostring(id) .. "&w=150&h=150&filters=Default" end

	-- ===== MY OWN MOVES: made-up animations drawn by code (no catalog needed) =====
	sec(L, "My own moves (made up, no catalog needed)")
	local MV = S.mv or { speed = 1 }
	S.mv = MV
	local function rx(a) return CFrame.Angles(a, 0, 0) end
	local function ry(a) return CFrame.Angles(0, a, 0) end
	local function rz(a) return CFrame.Angles(0, 0, a) end
	local function setJ(j, cf) if j then j.Transform = cf end end
	local function mvJoints()
		local c = char()
		if not c then return nil end
		local J = {}
		local function m(n)
			local x = c:FindFirstChild(n, true)
			return (x and x:IsA("Motor6D")) and x or nil
		end
		J.neck, J.waist = m("Neck"), m("Waist")
		J.rs, J.ls = m("RightShoulder"), m("LeftShoulder")
		J.re, J.le = m("RightElbow"), m("LeftElbow")
		J.rh, J.lh = m("RightHip"), m("LeftHip")
		J.rk, J.lk = m("RightKnee"), m("LeftKnee")
		J.root = m("Root")
		return J
	end
	local MOVES = {
		{ "Wave", function(t, J)
			setJ(J.rs, rz(2.6))
			setJ(J.re, rz(math.sin(t * 9) * 0.5))
			setJ(J.neck, ry(math.sin(t * 2) * 0.15))
		end },
		{ "Dance", function(t, J)
			local b = math.sin(t * 6)
			setJ(J.root, CFrame.new(0, math.abs(b) * 0.35 - 0.2, 0))
			setJ(J.rs, rz(0.8 + b * 0.6))
			setJ(J.ls, rz(-0.8 + b * 0.6))
			setJ(J.waist, CFrame.Angles(0, math.sin(t * 3) * 0.3, b * 0.08))
			setJ(J.rh, rx(b * 0.4))
			setJ(J.lh, rx(-b * 0.4))
			setJ(J.rk, rx(-math.max(0, -b) * 0.6))
			setJ(J.lk, rx(-math.max(0, b) * 0.6))
		end },
		{ "Robot", function(t, J)
			local k = math.floor(t * 3) % 4
			local a = (k % 2 == 0) and 1.2 or -0.2
			setJ(J.rs, rx(a))
			setJ(J.ls, rx(1.2 - a))
			setJ(J.re, rx(1.4))
			setJ(J.le, rx(1.4))
			setJ(J.neck, ry(((k < 2) and 0.5 or -0.5)))
			setJ(J.waist, ry(((k < 2) and -0.2 or 0.2)))
		end },
		{ "Flex", function(t, J)
			local pulse = 0.15 * math.sin(t * 5)
			setJ(J.rs, rz(1.57))
			setJ(J.ls, rz(-1.57))
			setJ(J.re, rz(1.8 + pulse))
			setJ(J.le, rz(-1.8 - pulse))
			setJ(J.neck, rx(-0.1))
			setJ(J.root, CFrame.new(0, math.sin(t * 5) * 0.05, 0))
		end },
		{ "Superhero", function(t, J)
			setJ(J.root, CFrame.new(0, 0.6 + math.sin(t * 2) * 0.2, 0) * rx(-1.2))
			setJ(J.rs, rx(3.0))
			setJ(J.ls, rx(0.2))
			setJ(J.rh, rx(-0.2 + math.sin(t * 4) * 0.1))
			setJ(J.lh, rx(-0.2 - math.sin(t * 4) * 0.1))
			setJ(J.neck, rx(0.8))
		end },
		{ "Zombie", function(t, J)
			setJ(J.rs, rx(1.5))
			setJ(J.ls, rx(1.5))
			setJ(J.re, rx(0.2))
			setJ(J.le, rx(0.2))
			setJ(J.neck, rz(0.3))
			setJ(J.waist, rx(-0.15))
			setJ(J.rh, rx(math.sin(t * 3) * 0.35))
			setJ(J.lh, rx(-math.sin(t * 3) * 0.35))
		end },
		{ "Headbang", function(t, J)
			local b = math.sin(t * 8)
			setJ(J.neck, rx(b * 0.7))
			setJ(J.waist, rx(b * 0.12))
			setJ(J.rs, rz(0.3))
			setJ(J.ls, rz(-0.3))
		end },
		{ "Hover", function(t, J)
			setJ(J.root, CFrame.new(0, 0.5 + math.sin(t * 2) * 0.2, 0))
			setJ(J.rs, rz(0.35))
			setJ(J.ls, rz(-0.35))
			setJ(J.rk, rx(-0.5))
			setJ(J.lk, rx(-0.5))
			setJ(J.rh, rx(-0.1))
			setJ(J.lh, rx(-0.1))
		end },
		{ "Bow", function(t, J)
			setJ(J.waist, rx(-0.9))
			setJ(J.neck, rx(-0.3))
		end },
		{ "Sit", function(t, J)
			setJ(J.root, CFrame.new(0, -1.0, 0))
			setJ(J.rh, rx(1.5))
			setJ(J.lh, rx(1.5))
			setJ(J.rk, rx(-1.5))
			setJ(J.lk, rx(-1.5))
		end },
		{ "Victory", function(t, J)
			local b = math.abs(math.sin(t * 6))
			setJ(J.root, CFrame.new(0, b * 0.3, 0))
			setJ(J.rs, rz(2.7))
			setJ(J.ls, rz(-2.7))
			setJ(J.neck, rx(0.2))
		end },
	}
	local function mvStop()
		if MV.c then MV.c:Disconnect() MV.c = nil end
		if MV.J then
			for _, j in pairs(MV.J) do pcall(function() j.Transform = CFrame.new() end) end
		end
		MV.J, MV.name = nil, nil
	end
	local function mvStart(name, fn)
		local h = hum()
		if not h then say("Wait for your body.") return end
		if h.RigType ~= Enum.HumanoidRigType.R15 then say("These moves need an R15 body.") return end
		mvStop()
		MV.J = mvJoints()
		MV.name = name
		local t0 = os.clock()
		MV.c = game:GetService("RunService").RenderStepped:Connect(function()
			if not char() or not MV.J or not MV.J.rs or not MV.J.rs.Parent then mvStop() return end
			local ok = pcall(fn, (os.clock() - t0) * MV.speed, MV.J)
			if not ok then mvStop() end
		end)
		say("Move: " .. name .. ". Tap Stop moves to end it.")
	end
	local mvr = row(L)
	for _, mv in ipairs(MOVES) do
		btn(mvr, mv[1], 76, "violet", function() mvStart(mv[1], mv[2]) end)
	end
	local mvc = row(L)
	btn(mvc, "Stop moves", 90, "red", function() mvStop() say("Moves stopped.") end)
	btn(mvc, "Slower", 60, "grey", function() MV.speed = math.max(0.3, MV.speed - 0.25) say("Move speed " .. MV.speed) end)
	btn(mvc, "Faster", 60, "grey", function() MV.speed = math.min(3, MV.speed + 0.25) say("Move speed " .. MV.speed) end)
	lbl(L, "These are drawn by code, so they need no catalog or asset. They play on your R15 body and may only show on your screen.", rgb(150, 150, 170), 9)

	local grid
	local renderEmotes, rebuildQuick

	local function stopEmote()
		if Em.track then pcall(function() Em.track:Stop(0.15) end) end
		Em.track = nil
		Em.activeId = nil
	end
	local function tryTrack(animId)
		local h = hum()
		if not h then return nil end
		local animator = h:FindFirstChildOfClass("Animator") or Instance.new("Animator", h)
		local a = Instance.new("Animation")
		a.AnimationId = animId
		local ok, track = pcall(function() return animator:LoadAnimation(a) end)
		if not ok or not track then return nil end
		local w = 0
		while track.Length == 0 and w < 2 do
			task.wait(0.1)
			w = w + 0.1
		end
		if track.Length == 0 then
			pcall(function() track:Destroy() end)
			return nil
		end
		return track
	end
	local function playEmoteId(id, name)
		id = tonumber(id)
		if not id then say("Type a number for an emote ID.") return end
		if not hum() then say("Wait for your body.") return end
		if Em.activeId == id then
			stopEmote()
			say("Emote stopped.")
			return
		end
		stopEmote()
		say("Loading emote...")
		task.spawn(function()
			local track = tryTrack("rbxassetid://" .. tostring(id))
			if not track then
				local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
				if ok and objs then
					for _, o in ipairs(objs) do
						local an = o:IsA("Animation") and o or o:FindFirstChildWhichIsA("Animation", true)
						if an and an.AnimationId ~= "" then
							track = tryTrack(an.AnimationId)
							if track then break end
						end
					end
				end
			end
			if track then
				track.Priority = Enum.AnimationPriority.Action
				track.Looped = Em.loop
				track:Play(0.15, 1, SPEEDS[Em.speedIdx])
				Em.track = track
				Em.activeId = id
				say("Playing: " .. tostring(name or id))
				return
			end
			local h2 = hum()
			local okD = h2 and pcall(function()
				local d = h2:GetAppliedDescription()
				d:AddEmote("ZanzerStudio" .. tostring(id), id)
				h2:ApplyDescription(d)
				task.wait(0.4)
				h2:PlayEmote("ZanzerStudio" .. tostring(id))
			end)
			say(okD and ("Playing: " .. tostring(name or id)) or "This game blocks that emote.")
		end)
	end

	local function addEmoteCard(entry)
		local b = Instance.new("TextButton")
		b.Text = ""
		b.LayoutOrder = #grid:GetChildren()
		b.Parent = grid
		styleBtn(b, "blue", 9)
		local img = Instance.new("ImageLabel")
		img.BackgroundTransparency = 1
		img.Size = UDim2.new(1, -10, 1, -30)
		img.Position = UDim2.new(0, 5, 0, 4)
		img.Image = thumb(entry.id)
		img.ScaleType = Enum.ScaleType.Fit
		img.ZIndex = 3
		img.Parent = b
		local lb = Instance.new("TextLabel")
		lb.BackgroundTransparency = 1
		lb.Size = UDim2.new(1, -6, 0, 24)
		lb.Position = UDim2.new(0, 3, 1, -25)
		lb.Text = entry.name
		lb.TextColor3 = WHITE
		lb.TextWrapped = true
		lb.TextTruncate = Enum.TextTruncate.AtEnd
		lb.Font = Enum.Font.GothamBold
		lb.TextSize = 9
		lb.ZIndex = 3
		lb.Parent = b
		b.MouseButton1Click:Connect(function() playEmoteId(entry.id, entry.name) end)
		local star = Instance.new("TextButton")
		star.Size = UDim2.new(0, 22, 0, 22)
		star.Position = UDim2.new(1, -24, 0, 2)
		star.BackgroundTransparency = 1
		star.Text = isFav(entry.id) and "★" or "☆"
		star.TextColor3 = rgb(255, 215, 70)
		star.Font = Enum.Font.GothamBold
		star.TextSize = 16
		star.ZIndex = 5
		star.Parent = b
		star.MouseButton1Click:Connect(function()
			local on = toggleFav(entry.id, entry.name)
			star.Text = on and "★" or "☆"
			say(on and "Added to favorites." or "Removed from favorites.")
			if Em.mode == "Favorites" then renderEmotes() end
			if rebuildQuick then rebuildQuick() end
		end)
	end

	local function loadEmotes(append)
		if Em.loading then return end
		if append and (not Em.pages or Em.pages.IsFinished) then return end
		Em.loading = true
		local gen = Em.gen
		task.spawn(function()
			local ok, err = pcall(function()
				if not append then
					local p = CatalogSearchParams.new()
					p.SearchKeyword = Em.query
					p.AssetTypes = { Enum.AvatarAssetType.EmoteAnimation }
					pcall(function() p.SortType = Enum.CatalogSortType[SORTS[Em.sortIdx]] end)
					pcall(function() p.IncludeOffSale = true end)
					pcall(function() p.Limit = 30 end)
					Em.pages = AES:SearchCatalog(p)
				else
					Em.pages:AdvanceToNextPageAsync()
				end
				if gen ~= Em.gen then return end
				for _, it in ipairs(Em.pages:GetCurrentPage() or {}) do
					local id = tonumber(it.Id or it.id)
					if id and not Em.seen[id] then
						Em.seen[id] = true
						local entry = { id = id, name = tostring(it.Name or it.name or ("Emote " .. tostring(id))) }
						Em.items[#Em.items + 1] = entry
						if Em.mode == "Catalog" then addEmoteCard(entry) end
					end
				end
				if #Em.items == 0 then
					say("No emotes found. Try another word.")
				else
					say(#Em.items .. " emotes loaded" .. (Em.pages.IsFinished and " (that is all)." or ". Scroll down for more."))
				end
			end)
			Em.loading = false
			if not ok then say("Emote list problem: " .. tostring(err)) end
		end)
	end
	local function resetCatalog()
		Em.gen = Em.gen + 1
		Em.items, Em.seen, Em.pages, Em.loading = {}, {}, nil, false
		clearGui(grid)
	end
	renderEmotes = function()
		clearGui(grid)
		local q = string.lower(Em.query or "")
		if Em.mode == "Catalog" then
			for _, e in ipairs(Em.items) do addEmoteCard(e) end
			if #Em.items == 0 then loadEmotes(false) end
		elseif Em.mode == "Favorites" then
			local n = 0
			for _, f in ipairs(Em.favs) do
				if q == "" or string.find(string.lower(f.name or ""), q, 1, true) then
					addEmoteCard(f)
					n = n + 1
				end
			end
			say(n == 0 and "No favorites yet. Tap the star on any emote." or (n .. " favorites."))
		else
			for i, nm in ipairs(BASIC) do
				local b = btn(grid, "Emote:\n" .. nm, 100, "green", function()
					stopEmote()
					emote(nm)
				end, 40, 10)
				b.LayoutOrder = i
			end
			say("Built-in emotes. The Catalog has thousands more.")
		end
	end

	-- quick bar: your favorites as one-tap thumbnails at the bottom of the screen
	local qb = Instance.new("ScrollingFrame")
	qb.Name = "QuickEmotes"
	qb.Size = UDim2.new(0, 300, 0, 50)
	qb.AnchorPoint = Vector2.new(0.5, 1)
	qb.Position = UDim2.new(0.5, 0, 1, -76)
	qb.BackgroundColor3 = rgb(18, 18, 28)
	qb.BackgroundTransparency = 0.25
	qb.BorderSizePixel = 0
	qb.ScrollBarThickness = 0
	qb.ScrollingDirection = Enum.ScrollingDirection.X
	qb.AutomaticCanvasSize = Enum.AutomaticSize.X
	qb.CanvasSize = UDim2.new(0, 0, 0, 0)
	qb.Visible = false
	qb.ZIndex = 120
	qb.Parent = gui
	corner(qb, 10)
	do
		local l = Instance.new("UIListLayout")
		l.FillDirection = Enum.FillDirection.Horizontal
		l.Padding = UDim.new(0, 4)
		l.VerticalAlignment = Enum.VerticalAlignment.Center
		l.Parent = qb
		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, 6)
		pad.PaddingRight = UDim.new(0, 6)
		pad.Parent = qb
	end
	rebuildQuick = function()
		for _, c in ipairs(qb:GetChildren()) do
			if c:IsA("GuiButton") then c:Destroy() end
		end
		qb.Visible = Em.quickOn
		if not Em.quickOn then return end
		if #Em.favs == 0 then
			local t = btn(qb, "Star some emotes and they show up here", 280, "grey", nil, 38, 9)
			t.ZIndex = 121
			return
		end
		for _, f in ipairs(Em.favs) do
			local b = Instance.new("ImageButton")
			b.Size = UDim2.new(0, 38, 0, 38)
			b.BackgroundColor3 = rgb(42, 36, 78)
			b.Image = thumb(f.id)
			b.ZIndex = 121
			b.Parent = qb
			corner(b, 8)
			b.MouseButton1Click:Connect(function() playEmoteId(f.id, f.name) end)
		end
	end
	conn(player.CharacterAdded, function() stopEmote() end)
	S.stopEmote = stopEmote

	-- ---------- left side: controls ----------
	sec(L, "Find emotes")
	local sr = row(L)
	local sbox = tbox(sr, 170, "Search emotes...")
	btn(sr, "Search", 56, "blue", function()
		Em.query = (sbox.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
		if Em.mode == "Catalog" then
			resetCatalog()
			loadEmotes(false)
		else
			renderEmotes()
		end
	end)
	local modeBtns = {}
	local mr = row(L)
	for _, m in ipairs({ "Catalog", "Favorites", "Basic" }) do
		modeBtns[m] = btn(mr, m, 84, "violet", function()
			Em.mode = m
			for k, b in pairs(modeBtns) do setOn(b, k == m) end
			renderEmotes()
		end)
	end
	setOn(modeBtns.Catalog, true)
	local sr2 = row(L)
	cycle(sr2, 130, { "Sort: Relevance", "Sort: Favorited", "Sort: Sales", "Sort: Updated" },
		function() return Em.sortIdx end,
		function(i)
			Em.sortIdx = i
			resetCatalog()
			if Em.mode == "Catalog" then loadEmotes(false) end
		end)
	btn(sr2, "Load every page", 110, "orange", function()
		if Em.mode ~= "Catalog" then return end
		task.spawn(function()
			say("Loading every page...")
			local guard = 0
			while Em.pages and not Em.pages.IsFinished and #Em.items < 900 and guard < 40 and S.alive do
				loadEmotes(true)
				repeat task.wait(0.2) until not Em.loading
				guard = guard + 1
			end
			say(#Em.items .. " emotes loaded.")
		end)
	end)

	sec(L, "Play")
	local pr = row(L)
	toggle(pr, "Loop", 80, function() return Em.loop end, function(v)
		Em.loop = v
		if Em.track then pcall(function() Em.track.Looped = v end) end
	end)
	cycle(pr, 76, { "Speed 0.5x", "Speed 1x", "Speed 1.5x", "Speed 2x", "Speed 3x" },
		function() return Em.speedIdx end,
		function(i)
			Em.speedIdx = i
			if Em.track then pcall(function() Em.track:AdjustSpeed(SPEEDS[i]) end) end
		end)
	local pr2 = row(L)
	btn(pr2, "Stop", 60, "red", function() stopEmote() say("Emote stopped.") end)
	btn(pr2, "Freeze", 60, "grey", function()
		if Em.track then pcall(function() Em.track:AdjustSpeed(0) end) say("Frozen. Change Speed to go on.") end
	end)
	btn(pr2, "Random", 70, "gold", function()
		local pool = (#Em.items > 0) and Em.items or Em.favs
		if #pool == 0 then say("Nothing loaded yet.") return end
		local e = pool[math.random(1, #pool)]
		playEmoteId(e.id, e.name)
	end)
	local party = false
	toggle(pr2, "Party", 70, function() return party end, function(v)
		party = v
		if v then
			task.spawn(function()
				while party and S.alive do
					local pool = (#Em.favs > 0) and Em.favs or Em.items
					if #pool > 0 then
						local e = pool[math.random(1, #pool)]
						Em.activeId = nil
						playEmoteId(e.id, e.name)
					end
					task.wait(7)
				end
			end)
		end
	end)
	local qr = row(L)
	toggle(qr, "Quick bar", 100, function() return Em.quickOn end, function(v)
		Em.quickOn = v
		rebuildQuick()
	end)
	sec(L, "Play by number")
	local ir = row(L)
	local idBox = tbox(ir, 150, "emote / animation ID")
	btn(ir, "Play", 56, "green", function() playEmoteId(idBox.Text, "ID " .. tostring(idBox.Text)) end)
	lbl(L, "Tap an emote to play it, tap it again to stop. Tap the star to keep it in Favorites and in the Quick bar.", rgb(170, 170, 190), 10)

	-- ---------- right side: the emotes ----------
	grid = gridBox(R, 100, 96)
	R:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		if Em.mode ~= "Catalog" or Em.loading then return end
		local maxS = R.AbsoluteCanvasSize.Y - R.AbsoluteWindowSize.Y
		if maxS > 0 and R.CanvasPosition.Y >= maxS - 120 then loadEmotes(true) end
	end)
	S.emoteOpen = function()
		if Em.mode == "Catalog" and #Em.items == 0 then loadEmotes(false) end
	end
	task.defer(function() loadEmotes(false) end)
end

-- =====================================================================
--  v31 PAGE: GAME TOOLS  (every tool, maps, models, NPCs, seats, spawns, music, players)
-- =====================================================================
PG.labs = function(L, R)
	local RS = game:GetService("RunService")
	local Lighting = game:GetService("Lighting")
	local TSv = game:GetService("TweenService")
	local Debris = game:GetService("Debris")
	local LB = S.labs or { orig = {}, way = {} }
	S.labs = LB
	LB.orig = LB.orig or {}
	LB.way = LB.way or {}
	local function cam() return Workspace.CurrentCamera end
	local function bodyParts()
		local t, c = {}, char()
		if c then
			for _, d in ipairs(c:GetDescendants()) do
				if d:IsA("BasePart") then t[#t + 1] = d end
			end
		end
		return t
	end
	-- a toggle that runs a function every frame; returns getter and setter for the toggle button
	local function feature(name, step, off)
		LB[name] = LB[name] or { on = false }
		local F = LB[name]
		local function stop()
			F.on = false
			if F.c then F.c:Disconnect() F.c = nil end
			if off then pcall(off) end
		end
		local function set(v)
			if v then
				stop()
				F.on = true
				F.c = RS.Heartbeat:Connect(function(dt) pcall(step, dt) end)
			else
				stop()
			end
		end
		return function() return F.on end, set
	end

	sec(L, "Labs: extra toys (they change your screen, not other players)")
	local AURACOLS = { rgb(255, 120, 40), rgb(120, 200, 255), rgb(180, 90, 255), rgb(120, 255, 150), rgb(255, 230, 90), rgb(255, 255, 255) }
	LB.auraIdx = LB.auraIdx or 1

	-- 1 aura, 2 glow trail, 3 rainbow body, 4 ghost
	local r1 = row(L)
	local gA, sA = feature("aura", function()
		local r = root()
		if not r then return end
		local em = r:FindFirstChild("ZanzerAura")
		if not em then
			em = Instance.new("ParticleEmitter")
			em.Name = "ZanzerAura"
			em.Texture = "rbxasset://textures/particles/sparkles_main.dds"
			em.Rate = 70
			em.Lifetime = NumberRange.new(0.6, 1.1)
			em.Speed = NumberRange.new(2, 6)
			em.SpreadAngle = Vector2.new(180, 180)
			em.LightEmission = 1
			em.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.7), NumberSequenceKeypoint.new(1, 0) })
			em.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
			em.Parent = r
		end
		em.Color = ColorSequence.new(AURACOLS[LB.auraIdx])
	end, function()
		local r = root()
		local em = r and r:FindFirstChild("ZanzerAura")
		if em then em:Destroy() end
	end)
	toggle(r1, "Aura", 64, gA, sA)
	cycle(r1, 76, { "Orange", "Ice", "Purple", "Green", "Gold", "White" }, function() return LB.auraIdx end, function(v) LB.auraIdx = v end)
	local gT, sT = feature("trail", function()
		local r = root()
		if not r or r:FindFirstChild("ZanzerTrail") then return end
		local a0 = Instance.new("Attachment")
		a0.Name = "ZanzerTrailA0"
		a0.Position = Vector3.new(0, 1.2, 0)
		a0.Parent = r
		local a1 = Instance.new("Attachment")
		a1.Name = "ZanzerTrailA1"
		a1.Position = Vector3.new(0, -1.2, 0)
		a1.Parent = r
		local tr = Instance.new("Trail")
		tr.Name = "ZanzerTrail"
		tr.Attachment0, tr.Attachment1 = a0, a1
		tr.Lifetime = 0.8
		tr.LightEmission = 1
		tr.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, rgb(255, 90, 120)),
			ColorSequenceKeypoint.new(0.5, rgb(255, 220, 90)),
			ColorSequenceKeypoint.new(1, rgb(90, 190, 255)),
		})
		tr.Transparency = NumberSequence.new(0.1, 1)
		tr.Parent = r
	end, function()
		local r = root()
		if not r then return end
		for _, n in ipairs({ "ZanzerTrail", "ZanzerTrailA0", "ZanzerTrailA1" }) do
			local x = r:FindFirstChild(n)
			if x then x:Destroy() end
		end
	end)
	toggle(r1, "Glow trail", 84, gT, sT)
	local r2 = row(L)
	local gR, sR = feature("rainbow", function()
		local hue = (os.clock() * 0.3) % 1
		for _, pt in ipairs(bodyParts()) do
			if pt.Name ~= "HumanoidRootPart" then
				if not LB.orig[pt] then LB.orig[pt] = pt.Color end
				pt.Color = Color3.fromHSV(hue, 0.8, 1)
			end
		end
	end, function()
		for pt, c in pairs(LB.orig) do
			if pt.Parent then pt.Color = c end
		end
		LB.orig = {}
	end)
	toggle(r2, "Rainbow body", 100, gR, sR)
	local gG, sG = feature("ghost", function()
		for _, pt in ipairs(bodyParts()) do pt.LocalTransparencyModifier = 0.7 end
	end, function()
		for _, pt in ipairs(bodyParts()) do pt.LocalTransparencyModifier = 0 end
	end)
	toggle(r2, "Ghost me", 80, gG, sG)

	-- 5 light show, 6 footsteps, 7 orbit camera, 8 head looks at camera
	local r3 = row(L)
	local gL, sL = feature("lights", function()
		local r = root()
		if not r then return end
		local pl = r:FindFirstChild("ZanzerLight")
		if not pl then
			pl = Instance.new("PointLight")
			pl.Name = "ZanzerLight"
			pl.Range = 22
			pl.Brightness = 3
			pl.Parent = r
		end
		pl.Color = Color3.fromHSV((os.clock() * 0.5) % 1, 0.8, 1)
	end, function()
		local r = root()
		local pl = r and r:FindFirstChild("ZanzerLight")
		if pl then pl:Destroy() end
	end)
	toggle(r3, "Light show", 90, gL, sL)
	local gS, sS = feature("steps", function()
		local h, r = hum(), root()
		if not h or not r then return end
		if h.MoveDirection.Magnitude < 0.1 or h.FloorMaterial == Enum.Material.Air then return end
		if os.clock() - (LB.lastStep or 0) < 0.16 then return end
		LB.lastStep = os.clock()
		local rp = RaycastParams.new()
		rp.FilterType = Enum.RaycastFilterType.Exclude
		rp.FilterDescendantsInstances = { char() }
		local res = Workspace:Raycast(r.Position, Vector3.new(0, -8, 0), rp)
		if not res then return end
		local pt = Instance.new("Part")
		pt.Anchored = true
		pt.CanCollide = false
		pt.CanQuery = false
		pt.CanTouch = false
		pt.Material = Enum.Material.Neon
		pt.Size = Vector3.new(1.8, 0.1, 2.4)
		pt.Color = Color3.fromHSV((os.clock() * 0.4) % 1, 0.8, 1)
		pt.CFrame = CFrame.new(res.Position + Vector3.new(0, 0.06, 0)) * CFrame.Angles(0, math.atan2(-h.MoveDirection.X, -h.MoveDirection.Z), 0)
		pt.Parent = Workspace
		TSv:Create(pt, TweenInfo.new(1.2), { Transparency = 1 }):Play()
		Debris:AddItem(pt, 1.3)
	end)
	toggle(r3, "Glow steps", 90, gS, sS)
	local r4 = row(L)
	local gO, sO = feature("orbit", function(dt)
		local c, r = cam(), root()
		if not c or not r then return end
		c.CameraType = Enum.CameraType.Scriptable
		LB.ang = (LB.ang or 0) + dt * 0.5
		local pos = r.Position + Vector3.new(math.cos(LB.ang) * 14, 5, math.sin(LB.ang) * 14)
		c.CFrame = CFrame.lookAt(pos, r.Position + Vector3.new(0, 1.5, 0))
	end, function()
		local c = cam()
		if c then c.CameraType = Enum.CameraType.Custom end
	end)
	toggle(r4, "Orbit camera", 100, gO, sO)
	local gH, sH = feature("headlook", function()
		local c, r, ch = cam(), root(), char()
		if not c or not r or not ch then return end
		local neck = ch:FindFirstChild("Neck", true)
		if not neck or not neck:IsA("Motor6D") then return end
		local rel = r.CFrame:VectorToObjectSpace(c.CFrame.LookVector)
		local yaw = math.clamp(math.atan2(-rel.X, -rel.Z), -1.0, 1.0)
		local pitch = math.clamp(math.asin(math.clamp(rel.Y, -1, 1)), -0.6, 0.6)
		neck.Transform = CFrame.Angles(pitch, yaw, 0)
	end, function()
		local ch = char()
		local neck = ch and ch:FindFirstChild("Neck", true)
		if neck and neck:IsA("Motor6D") then neck.Transform = CFrame.new() end
	end)
	toggle(r4, "Head follows camera", 140, gH, sH)

	-- 9 bunny hop, 10 ragdoll, 11 info bar
	local r5 = row(L)
	local gB, sB = feature("bhop", function()
		local h = hum()
		if h and h.MoveDirection.Magnitude > 0.1 and h.FloorMaterial ~= Enum.Material.Air then h.Jump = true end
	end)
	toggle(r5, "Auto bunny hop", 110, gB, sB)
	local gD, sD = feature("ragdoll", function()
		local h = hum()
		if h then h.PlatformStand = true end
	end, function()
		local h = hum()
		if h then
			h.PlatformStand = false
			h:ChangeState(Enum.HumanoidStateType.GettingUp)
		end
	end)
	toggle(r5, "Ragdoll", 70, gD, sD)
	local gI, sI = feature("hud", function(dt)
		if not LB.hud or not LB.hud.Parent then
			local l = Instance.new("TextLabel")
			l.Name = "ZanzerHud"
			l.Size = UDim2.new(0, 270, 0, 22)
			l.Position = UDim2.new(0, 12, 0, 76)
			l.BackgroundColor3 = rgb(20, 16, 20)
			l.BackgroundTransparency = 0.3
			l.BorderSizePixel = 0
			l.TextColor3 = rgb(255, 255, 255)
			l.Font = Enum.Font.GothamBold
			l.TextSize = 12
			l.ZIndex = 60
			l.Parent = gui
			corner(l, 6)
			LB.hud = l
			LB.fps = 60
		end
		LB.fps = LB.fps * 0.9 + (1 / math.max(dt, 0.001)) * 0.1
		if os.clock() - (LB.hudT or 0) > 0.25 then
			LB.hudT = os.clock()
			local ping = 0
			pcall(function() ping = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()) end)
			local r = root()
			local pos = r and r.Position or Vector3.zero
			LB.hud.Text = "FPS " .. math.floor(LB.fps) .. "   Ping " .. ping .. "ms   XYZ " .. math.floor(pos.X) .. " " .. math.floor(pos.Y) .. " " .. math.floor(pos.Z)
		end
	end, function()
		if LB.hud then LB.hud:Destroy() LB.hud = nil end
	end)
	toggle(r5, "Info bar", 80, gI, sI)

	-- 12 cinematic look
	local r6 = row(L)
	toggle(r6, "Cinematic look", 110, function() return LB.cine ~= nil end, function(v)
		if v then
			local cc = Instance.new("ColorCorrectionEffect")
			cc.Name = "ZanzerCine"
			cc.Contrast = 0.15
			cc.Saturation = 0.25
			cc.TintColor = rgb(255, 240, 230)
			cc.Parent = Lighting
			local bl = Instance.new("BloomEffect")
			bl.Name = "ZanzerBloom"
			bl.Intensity = 0.6
			bl.Size = 30
			bl.Threshold = 0.9
			bl.Parent = Lighting
			LB.cine = { cc, bl }
		else
			for _, x in ipairs(LB.cine or {}) do pcall(function() x:Destroy() end) end
			LB.cine = nil
		end
	end)

	-- 13 time of day, 14 camera zoom, 15 gravity
	sec(L, "Time, camera and gravity")
	local r7 = row(L)
	for _, t in ipairs({ { "Dawn", 6 }, { "Noon", 12 }, { "Dusk", 18 }, { "Midnight", 0 } }) do
		btn(r7, t[1], 64, "blue", function() Lighting.ClockTime = t[2] say("Time set to " .. t[1] .. " (your screen).") end)
	end
	local r8 = row(L)
	for _, z in ipairs({ { "Zoom in", 40 }, { "Normal", 70 }, { "Wide", 100 }, { "Fisheye", 120 } }) do
		btn(r8, z[1], 64, "violet", function()
			local c = cam()
			if c then c.FieldOfView = z[2] say("Field of view " .. z[2]) end
		end)
	end
	LB.gravOrig = LB.gravOrig or Workspace.Gravity
	LB.gravIdx = LB.gravIdx or 1
	local GRAV = { { "Gravity: normal", LB.gravOrig }, { "Gravity: moon", 60 }, { "Gravity: heavy", 400 }, { "Gravity: zero", 0 } }
	local r9 = row(L)
	local gl = {}
	for i, g in ipairs(GRAV) do gl[i] = g[1] end
	cycle(r9, 130, gl, function() return LB.gravIdx end, function(v)
		LB.gravIdx = v
		Workspace.Gravity = GRAV[v][2]
		say(GRAV[v][1])
	end)

	-- 16 waypoints
	sec(L, "Waypoints (4 saved spots)")
	local r10 = row(L)
	for i = 1, 4 do
		btn(r10, "Save " .. i, 60, "grey", function()
			local r = root()
			if r then LB.way[i] = r.CFrame say("Spot " .. i .. " saved.") end
		end)
	end
	local r11 = row(L)
	for i = 1, 4 do
		btn(r11, "Go " .. i, 60, "green", function()
			local r = root()
			if r and LB.way[i] then r.CFrame = LB.way[i] say("Went to spot " .. i .. ".") else say("Save spot " .. i .. " first.") end
		end)
	end
	lbl(L, "Everything here changes only what you see unless it moves your own character. Turn a toy off with its button. Gravity and teleports move your own character, so other players may see that.", rgb(150, 150, 170), 9)
	lbl(R, "Labs", rgb(255, 255, 255), 14)
	lbl(R, "Aura, glow trail, rainbow body, ghost, light show, glow steps, orbit camera, head follows camera, auto bunny hop, ragdoll, info bar, cinematic look, time of day, zoom, gravity and 4 waypoints.", rgb(170, 170, 190), 10)
end

PG.game = function(L, R)
	local SoundService = game:GetService("SoundService")
	local Gm = { cat = "Gear", data = {}, scanning = false, lastScan = 0, limit = 90, sel = nil, q = "", armed = false, clickTP = false, worn = {}, vol = 1, loop = true }
	local CATS = { "Favs", "Vault", "Gear", "Tools", "Accessories", "Anims", "Maps", "Models", "NPCs", "Seats", "Spawns", "Effects", "Clothes", "Skies", "Vehicles", "Music", "Players" }
	local MAPWORDS = { "map", "world", "level", "stage", "arena", "lobby", "island", "obby", "course", "city", "town",
		"castle", "dungeon", "room", "house", "building", "village", "park", "school", "base", "mansion", "zone" }
	local grid, actRow, selLbl, catBtns = nil, nil, nil, {}
	local render
	local Fav = { list = {}, auto = false }
	local Vault = { list = {}, auto = false, busy = false, stop = false }

	local function topName(o)
		local cur = o
		while cur and cur.Parent and cur.Parent ~= game do cur = cur.Parent end
		return cur and cur.Name or "?"
	end
	local function posOf(inst)
		if not inst then return nil end
		if inst:IsA("Player") then
			local c = inst.Character
			local r = c and c:FindFirstChild("HumanoidRootPart")
			return r and r.Position
		end
		if inst:IsA("BasePart") then return inst.Position end
		if inst:IsA("Model") then
			local ok, cf, sz = pcall(function() return inst:GetBoundingBox() end)
			if ok and cf then return cf.Position, sz end
			local ok2, p = pcall(function() return inst:GetPivot().Position end)
			if ok2 then return p end
		end
		local bp = inst:FindFirstChildWhichIsA("BasePart", true)
		return bp and bp.Position
	end
	local function tpTo(inst, up)
		local r = root()
		if not r then say("Wait for your body.") return end
		local p, sz = posOf(inst)
		if not p then say("Can not find where that is.") return end
		local lift = up or (sz and (sz.Y / 2 + 5)) or 6
		r.CFrame = CFrame.new(p + Vector3.new(0, lift, 0))
		say("Teleported.")
	end
	local function safeClone(inst)
		if not inst then return nil end
		local was = inst.Archivable
		pcall(function() inst.Archivable = true end)
		local ok, cl = pcall(function() return inst:Clone() end)
		pcall(function() inst.Archivable = was end)
		if ok then return cl end
		return nil
	end
	local function grabTool(t, equip)
		local bp = player:FindFirstChildOfClass("Backpack")
		if not bp then say("Backpack is not ready.") return false end
		local cl = safeClone(t)
		if not cl then say("The game blocks copying that tool.") return false end
		cl.Parent = bp
		if equip then
			local h = hum()
			if h then pcall(function() h:EquipTool(cl) end) end
		end
		return true
	end
	local function cloneToMe(inst)
		local r = root()
		if not r then return end
		local cl = safeClone(inst)
		if not cl then say("The game blocks copying that.") return end
		local target = r.CFrame * CFrame.new(0, 0, -8)
		if cl:IsA("Model") then
			pcall(function() cl:PivotTo(target) end)
		elseif cl:IsA("BasePart") then
			cl.CFrame = target
		end
		cl.Parent = Workspace
		innerAnims(cl)
		say("Cloned in front of you: " .. cl.Name)
	end
	local function toggleHide(entry)
		local inst = entry.inst
		if not inst or not inst.Parent then say("It is gone.") return end
		if not entry.orig then
			entry.orig = {}
			local list = inst:GetDescendants()
			list[#list + 1] = inst
			for _, d in ipairs(list) do
				if d:IsA("BasePart") then
					entry.orig[d] = { d.Transparency, d.CanCollide }
					d.Transparency = 1
					d.CanCollide = false
				elseif d:IsA("Decal") or d:IsA("Texture") then
					entry.orig[d] = { d.Transparency }
					d.Transparency = 1
				end
			end
			say("Hidden (only for you).")
		else
			for d, v in pairs(entry.orig) do
				if d.Parent then
					pcall(function()
						d.Transparency = v[1]
						if v[2] ~= nil then d.CanCollide = v[2] end
					end)
				end
			end
			entry.orig = nil
			say("Shown again.")
		end
	end


	-- ---------- gear: every tool in the Roblox catalog + load anything by number ----------
	local AESg = game:GetService("AvatarEditorService")
	local Ge = { items = {}, seen = {}, pages = nil, loading = false, gen = 0, q = "" }
	local PRESETS = {
		{ 125013769, "Linked Sword" }, { 166889341, "Gravity Coil" }, { 99119240, "Speed Coil" }, { 212641536, "Boombox" },
		{ 16641274, "Super Ball" }, { 73089190, "Paintball Gun" }, { 69499437, "Magic Wand" }, { 12645646, "Flashlight" },
	}
	local function thumbG(id) return "rbxthumb://type=Asset&id=" .. tostring(id) .. "&w=150&h=150&filters=Default" end
	local function stripScripts(o)
		for _, d in ipairs(o:GetDescendants()) do
			if d:IsA("BaseScript") then pcall(function() d:Destroy() end) end
		end
	end
	local function giveTool(id, name)
		local bp = player:FindFirstChildOfClass("Backpack")
		local h = hum()
		if not bp or not h then say("Backpack is not ready.") return false end
		local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
		if ok and objs then
			for _, o in ipairs(objs) do
				local tool = o:IsA("Tool") and o or o:FindFirstChildWhichIsA("Tool", true)
				if tool then
					local cl = tool:Clone()
					cl.Parent = bp
					pcall(function() h:EquipTool(cl) end)
					say("In your hand: " .. cl.Name)
					return true
				end
			end
		end
		say("Could not load " .. tostring(name or id) .. " (not a tool, or this game blocks it).")
		return false
	end
	local function loadById(txt)
		local id = tonumber(tostring(txt or ""):match("%d+"))
		if not id then say("Type a number first.") return end
		say("Loading " .. id .. "...")
		task.spawn(function()
			local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
			if not ok or not objs or #objs == 0 then say("Could not load that number.") return end
			local tools, things = 0, 0
			for _, o in ipairs(objs) do
				if o:IsA("Tool") then
					local bp = player:FindFirstChildOfClass("Backpack")
					if bp then
						o.Parent = bp
						local h = hum()
						if h then pcall(function() h:EquipTool(o) end) end
						tools = tools + 1
					end
				elseif o:IsA("Model") or o:IsA("BasePart") or o:IsA("Folder") then
					stripScripts(o)
					local r = root()
					if r then
						if o:IsA("Model") then
							pcall(function() o:PivotTo(r.CFrame * CFrame.new(0, 0, -15)) end)
						elseif o:IsA("BasePart") then
							o.CFrame = r.CFrame * CFrame.new(0, 0, -10)
						end
					end
					o.Parent = Workspace
					things = things + 1
				else
					pcall(function() o.Parent = Workspace end)
				end
			end
			say("Loaded: " .. tools .. " tool(s), " .. things .. " model/map(s). Only you see them unless the game shares them.")
		end)
	end
	local function addGearCard(entry, order)
		local b = Instance.new("TextButton")
		b.Text = ""
		b.LayoutOrder = order
		b.Parent = grid
		styleBtn(b, "green", 9)
		local img = Instance.new("ImageLabel")
		img.BackgroundTransparency = 1
		img.Size = UDim2.new(1, -10, 1, -32)
		img.Position = UDim2.new(0, 5, 0, 4)
		img.Image = thumbG(entry.id)
		img.ScaleType = Enum.ScaleType.Fit
		img.ZIndex = 3
		img.Parent = b
		local lb = Instance.new("TextLabel")
		lb.BackgroundTransparency = 1
		lb.Size = UDim2.new(1, -6, 0, 26)
		lb.Position = UDim2.new(0, 3, 1, -27)
		lb.Text = entry.name
		lb.TextColor3 = WHITE
		lb.TextWrapped = true
		lb.TextTruncate = Enum.TextTruncate.AtEnd
		lb.Font = Enum.Font.GothamBold
		lb.TextSize = 9
		lb.ZIndex = 3
		lb.Parent = b
		b.MouseButton1Click:Connect(function()
			task.spawn(function() giveTool(entry.id, entry.name) end)
		end)
		Fav.addStar(b, { k = "gear", id = entry.id, name = entry.name })
	end
	local function loadGear(append)
		if Ge.loading then return end
		if append and (not Ge.pages or Ge.pages.IsFinished) then return end
		Ge.loading = true
		local gen = Ge.gen
		task.spawn(function()
			local ok, err = pcall(function()
				if not append then
					local p = CatalogSearchParams.new()
					p.SearchKeyword = Ge.q
					p.AssetTypes = { Enum.AvatarAssetType.Gear }
					pcall(function() p.SortType = Enum.CatalogSortType.Relevance end)
					pcall(function() p.IncludeOffSale = true end)
					pcall(function() p.Limit = 120 end)
					Ge.pages = AESg:SearchCatalog(p)
				else
					Ge.pages:AdvanceToNextPageAsync()
				end
				if gen ~= Ge.gen then return end
				for _, it in ipairs(Ge.pages:GetCurrentPage() or {}) do
					local id = tonumber(it.Id or it.id)
					if id and not Ge.seen[id] then
						Ge.seen[id] = true
						local e = { id = id, name = tostring(it.Name or it.name or ("Gear " .. tostring(id))) }
						Ge.items[#Ge.items + 1] = e
						if Gm.cat == "Gear" then addGearCard(e, 1000 + #Ge.items) end
					end
				end
				if Gm.cat == "Gear" then
					say(#Ge.items .. " tools loaded" .. (Ge.pages.IsFinished and " (that is all)." or ". Scroll down for more."))
				end
			end)
			Ge.loading = false
			if not ok then say("Gear list problem: " .. tostring(err)) end
		end)
	end
	local function resetGear()
		Ge.gen = Ge.gen + 1
		Ge.items, Ge.seen, Ge.pages, Ge.loading = {}, {}, nil, false
	end
	local function renderGear()
		clearGui(grid)
		if Ge.q == "" then
			for i, pr in ipairs(PRESETS) do
				addGearCard({ id = pr[1], name = pr[2] }, i)
			end
		end
		for i, e in ipairs(Ge.items) do addGearCard(e, 1000 + i) end
		if #Ge.items == 0 then loadGear(false) else say(#Ge.items .. " tools loaded. Tap one to hold it.") end
	end

	-- ---------- scanning (each root on its own, each instance guarded) ----------
	local function groupAdd(list, map, key, entry)
		local e = map[key]
		if e then
			e.count = e.count + 1
			return
		end
		entry.count = 1
		map[key] = entry
		list[#list + 1] = entry
	end
	local function countParts(m)
		local n = 0
		local ok, ds = pcall(function() return m:GetDescendants() end)
		if not ok then return 0 end
		for _, d in ipairs(ds) do
			if d:IsA("BasePart") then n = n + 1 end
		end
		return n
	end
	local scanAudioFiles
	local function scanGame()
		if Gm.scanning then return end
		Gm.scanning = true
		say("Scanning the game...")
		task.spawn(function()
			local D = { Tools = {}, Accessories = {}, Anims = {}, Maps = {}, Models = {}, NPCs = {}, Seats = {}, Spawns = {}, Music = {}, Players = {}, Effects = {}, Clothes = {}, Skies = {}, Vehicles = {} }
			local seenInst = {}
			local M = { Tools = {}, Accessories = {}, Anims = {}, Models = {}, NPCs = {}, Seats = {}, Music = {}, Effects = {}, Clothes = {}, Skies = {}, Vehicles = {} }
			local scanned = 0
			local function classify(o)
				local cn = o.ClassName
				if cn == "Tool" or cn == "HopperBin" then
					local par = o.Parent
					local src = topName(o)
					if par and par:IsA("Backpack") and par.Parent and par.Parent:IsA("Player") then
						src = par.Parent.Name .. " backpack"
					elseif par and par:IsA("Model") and Players:GetPlayerFromCharacter(par) then
						src = par.Name .. " holding"
					end
					groupAdd(D.Tools, M.Tools, o.Name .. "|" .. tostring(src), { inst = o, name = o.Name, sub = src })
				elseif cn == "Accessory" or cn == "Hat" then
					local par = o.Parent
					local src = topName(o)
					if par and par:IsA("Model") and Players:GetPlayerFromCharacter(par) then src = par.Name .. " wearing" end
					groupAdd(D.Accessories, M.Accessories, o.Name .. "|" .. tostring(src), { inst = o, name = o.Name, sub = src })
				elseif cn == "Animation" then
					local aid = o.AnimationId
					if aid ~= "" and not string.find(aid, "rbxasset://", 1, true) then
						local par = o.Parent
						local sub = par and par.Name or "?"
						groupAdd(D.Anims, M.Anims, aid, { inst = o, name = o.Name, sub = sub .. " - " .. (aid:gsub("rbxassetid://", "id ")), aid = aid })
					end
				elseif (cn == "LocalScript" or cn == "Script") and o.Name == "Animate" then
					local set = Fav.packOf(o)
					if set then
						local owner = o.Parent and o.Parent.Name or "?"
						local key = "pack" .. tostring(set.walk or set.idle or set.run) .. tostring(set.idle or "")
						groupAdd(D.Anims, M.Anims, key, { inst = o, name = owner .. " pack", sub = "full animation pack", pack = set })
					end
				elseif cn == "ParticleEmitter" or cn == "Trail" or cn == "Fire" or cn == "Smoke" or cn == "Sparkles" then
					if not o:GetAttribute("ZanzerFx") then
						groupAdd(D.Effects, M.Effects, o.Name .. cn, { inst = o, name = o.Name, sub = cn .. " - " .. topName(o) })
					end
				elseif cn == "Shirt" or cn == "Pants" or cn == "ShirtGraphic" then
					local tmpl = (cn == "Shirt" and o.ShirtTemplate) or (cn == "Pants" and o.PantsTemplate) or o.Graphic
					if tmpl and tmpl ~= "" then
						local par = o.Parent
						groupAdd(D.Clothes, M.Clothes, tmpl, { inst = o, name = (par and par.Name or "?") .. " " .. cn, sub = (tmpl:gsub("rbxassetid://", "id ")), cls = cn, tmpl = tmpl })
					end
				elseif cn == "Sky" or cn == "Atmosphere" or cn == "ColorCorrectionEffect" or cn == "BloomEffect" then
					if not o:GetAttribute("ZanzerSky") then
						groupAdd(D.Skies, M.Skies, cn .. o.Name .. topName(o), { inst = o, name = o.Name, sub = cn .. " - " .. topName(o) })
					end
				elseif cn == "Seat" or cn == "VehicleSeat" then
					groupAdd(D.Seats, M.Seats, o.Name .. cn, { inst = o, name = o.Name, sub = cn })
					if cn == "VehicleSeat" then
						local m = o:FindFirstAncestorOfClass("Model")
						if m then
							while m.Parent and m.Parent:IsA("Model") do m = m.Parent end
							if not Players:GetPlayerFromCharacter(m) then
								groupAdd(D.Vehicles, M.Vehicles, m.Name, { inst = m, name = m.Name, sub = topName(m) })
							end
						end
					end
				elseif cn == "SpawnLocation" then
					D.Spawns[#D.Spawns + 1] = { inst = o, name = o.Name, sub = topName(o), count = 1 }
				elseif cn == "Sound" then
					local sid = o.SoundId
					if sid ~= "" and not string.find(sid, "rbxasset://", 1, true) then
						groupAdd(D.Music, M.Music, sid, { inst = o, name = o.Name, sub = (sid:gsub("rbxassetid://", "id ")) })
					end
				elseif cn == "Humanoid" then
					local m = o.Parent
					if m and m:IsA("Model") and not Players:GetPlayerFromCharacter(m) then
						groupAdd(D.NPCs, M.NPCs, m.Name, { inst = m, name = m.Name, sub = "NPC" })
					end
				elseif cn == "Model" then
					if not o:FindFirstAncestorOfClass("Model") and not o:FindFirstAncestorOfClass("Tool")
						and not Players:GetPlayerFromCharacter(o) and not o:FindFirstChildOfClass("Humanoid") then
						if o:FindFirstChildWhichIsA("BasePart", true) then
							groupAdd(D.Models, M.Models, o.Name, { inst = o, name = o.Name, sub = topName(o) })
						end
					end
				end
			end
			local rootNames = {}
			for _, svc0 in ipairs(game:GetChildren()) do
				local n0 = svc0.Name
				if n0 ~= "CoreGui" and n0 ~= "CorePackages" and n0 ~= "RobloxPluginGuiService" then rootNames[#rootNames + 1] = n0 end
			end
			for _, rn in ipairs(rootNames) do
				local okR, svc = pcall(function() return game:FindFirstChild(rn) end)
				if okR and svc then
					local okD, ds = pcall(function() return svc:GetDescendants() end)
					if okD and ds then
						for i, o in ipairs(ds) do
							scanned = scanned + 1
							seenInst[o] = true
							pcall(classify, o)
							if scanned % 2500 == 0 then
								say("Scanning... " .. scanned .. " things checked")
								task.wait()
							end
						end
					end
				end
			end
			if type(getinstances) == "function" then
				local okI, all = pcall(getinstances)
				if okI and type(all) == "table" then
					for i, o in ipairs(all) do
						if not seenInst[o] then
							pcall(function()
								local cn = o.ClassName
								if cn == "Tool" or cn == "HopperBin" or cn == "Accessory" or cn == "Hat" or cn == "Humanoid" then
									seenInst[o] = true
									classify(o)
								end
							end)
						end
						if i % 4000 == 0 then task.wait() end
					end
				end
			end
			if type(getnilinstances) == "function" then
				local okN, nils = pcall(getnilinstances)
				if okN and type(nils) == "table" then
					for _, o in ipairs(nils) do
						pcall(function()
							if o:IsA("Tool") then groupAdd(D.Tools, M.Tools, o.Name, { inst = o, name = o.Name, sub = "hidden (nil)" }) end
						end)
					end
				end
			end
			-- maps: big containers and anything named like a map
			local seenMap = {}
			local function consider(c, src)
				if seenMap[c] or c:IsA("Terrain") or c:IsA("Camera") then return end
				if Players:GetPlayerFromCharacter(c) then return end
				local nm = string.lower(c.Name)
				local hit = false
				for _, w in ipairs(MAPWORDS) do
					if string.find(nm, w, 1, true) then hit = true break end
				end
				local parts = countParts(c)
				if hit or parts >= 25 then
					seenMap[c] = true
					D.Maps[#D.Maps + 1] = { inst = c, name = c.Name, sub = src .. " - " .. parts .. " parts", count = 1 }
				end
				if (c:IsA("Folder") or c:IsA("Model")) and hit then
					for _, ch in ipairs(c:GetChildren()) do
						if (ch:IsA("Model") or ch:IsA("Folder")) and not seenMap[ch] then
							local p2 = countParts(ch)
							if p2 >= 10 then
								seenMap[ch] = true
								D.Maps[#D.Maps + 1] = { inst = ch, name = ch.Name, sub = c.Name .. " - " .. p2 .. " parts", count = 1 }
							end
						end
					end
				end
			end
			for _, rn in ipairs({ "Workspace", "ReplicatedStorage", "ReplicatedFirst", "Lighting", "ServerStorage" }) do
				local okR, svc = pcall(function() return game:GetService(rn) end)
				if okR and svc then
					for _, c in ipairs(svc:GetChildren()) do
						if c:IsA("Model") or c:IsA("Folder") then pcall(consider, c, rn) end
					end
					task.wait()
				end
			end
			pcall(function()
				for _, fp in ipairs(scanAudioFiles()) do
					D.Music[#D.Music + 1] = { file = fp, name = string.match(fp, "([^/\\]+)$") or fp, sub = "my file", count = 1 }
				end
			end)
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= player then D.Players[#D.Players + 1] = { inst = p, name = p.DisplayName, sub = "@" .. p.Name, count = 1 } end
			end
			for _, list in pairs(D) do
				pcall(table.sort, list, function(a, b) return string.lower(a.name) < string.lower(b.name) end)
			end
			Gm.data = D
			Gm.scanning = false
			Gm.lastScan = os.clock()
			say("Scan done: " .. #D.Tools .. " tools, " .. #D.Accessories .. " accessories, " .. #D.Maps .. " maps, " .. #D.Models .. " models, " ..
				#D.NPCs .. " NPCs, " .. #D.Seats .. " seats, " .. #D.Effects .. " effects, " .. #D.Clothes .. " clothes, " .. #D.Skies .. " skies, " .. #D.Vehicles .. " vehicles, " .. #D.Players .. " players (" .. scanned .. " things checked).")
			if render then render() end
		end)
	end

	-- ---------- v33 helpers: maps, NPCs, accessories, music ----------
	local function goMap(entry)
		local inst = entry.inst
		local r = root()
		if not r then say("Wait for your body.") return end
		if not inst or not inst.Parent then say("That map is gone.") return end
		if not inst:IsDescendantOf(Workspace) then
			local cl = safeClone(inst)
			if not cl then say("This map is outside the world and the game blocks copying it.") return end
			cl.Parent = Workspace
			entry.inst = cl
			inst = cl
			say("Map loaded into the world.")
		end
		local sp = inst:FindFirstChildWhichIsA("SpawnLocation", true)
		if sp then
			r.CFrame = sp.CFrame + Vector3.new(0, 5, 0)
			say("Teleported to the map spawn: " .. entry.name)
			return
		end
		local p, sz = posOf(inst)
		if not p then say("Can not find where that map is.") return end
		local top = p.Y + ((sz and sz.Y / 2) or 20) + 60
		local rp = RaycastParams.new()
		rp.FilterType = Enum.RaycastFilterType.Include
		rp.FilterDescendantsInstances = { inst }
		local res = Workspace:Raycast(Vector3.new(p.X, top, p.Z), Vector3.new(0, -(top - p.Y + 2000), 0), rp)
		if res then
			r.CFrame = CFrame.new(res.Position + Vector3.new(0, 5, 0))
			say("Teleported to the map: " .. entry.name)
		else
			tpTo(inst)
		end
	end

	local function tpNpc(entry)
		local inst = entry.inst
		if not inst or not inst.Parent then say("That NPC is gone.") return end
		if not inst:IsDescendantOf(Workspace) then
			say("This NPC is not in the world right now. Tap Spawn NPC instead.")
			return
		end
		local p = posOf(inst)
		local r = root()
		if not p or not r then say("Can not find that NPC.") return end
		r.CFrame = CFrame.new(p + Vector3.new(3, 4, 3))
		say("Teleported to " .. entry.name)
	end

	local function spawnNpc(entry)
		local r = root()
		if not r then say("Wait for your body.") return end
		local cl = safeClone(entry.inst)
		if not cl then say("The game blocks copying that NPC.") return end
		local pos = r.Position + r.CFrame.LookVector * 8
		local look = CFrame.lookAt(pos, Vector3.new(r.Position.X, pos.Y, r.Position.Z))
		if cl:IsA("Model") then
			pcall(function() cl:PivotTo(look) end)
		end
		cl.Parent = Workspace
		say("Spawned " .. entry.name .. " in front of you. Only you see it unless the game shares it.")
	end

	local function spawnDummyOfMe()
		task.spawn(function()
			local r = root()
			if not r then say("Wait for your body.") return end
			local ok, m = pcall(function() return Players:CreateHumanoidModelFromUserId(player.UserId) end)
			if not ok or not m then say("This game does not let me build a copy of you.") return end
			m.Name = player.DisplayName .. " (copy)"
			local pos = r.Position + r.CFrame.LookVector * 8
			pcall(function() m:PivotTo(CFrame.lookAt(pos, Vector3.new(r.Position.X, pos.Y, r.Position.Z))) end)
			m.Parent = Workspace
			say("Spawned a copy of you in front of you.")
		end)
	end

	-- play the Animation objects that came inside a copied accessory or model
	local function innerAnims(rootInst)
		if not rootInst then return end
		task.spawn(function()
			task.wait(0.5)
			if not rootInst.Parent then return end
			local list = {}
			for _, d in ipairs(rootInst:GetDescendants()) do
				if d:IsA("Animation") and tostring(d.AnimationId) ~= "" then list[#list + 1] = d end
			end
			if #list == 0 then return end
			local animator
			for _, d in ipairs(rootInst:GetDescendants()) do
				if d:IsA("Animator") then animator = d break end
				if d:IsA("AnimationController") or d:IsA("Humanoid") then
					animator = d:FindFirstChildOfClass("Animator") or Instance.new("Animator", d)
					break
				end
			end
			if not animator then
				local ctl = Instance.new("AnimationController")
				ctl.Name = "ZanzerAnimCtl"
				ctl.Parent = rootInst
				animator = Instance.new("Animator")
				animator.Parent = ctl
			end
			for i, a in ipairs(list) do
				if i > 4 then break end
				local ok, tr = pcall(function() return animator:LoadAnimation(a) end)
				if ok and tr then
					pcall(function() tr.Looped = true end)
					pcall(function() tr:Play() end)
				end
			end
		end)
	end

	local function wearAcc(inst, name)
		local h, c = hum(), char()
		if not h or not c then say("Wait for your body.") return end
		if not inst or not inst.Parent then say("That accessory is gone.") return end
		local cl = safeClone(inst)
		if not cl then say("The game blocks copying that accessory.") return end
		for _, d in ipairs(cl:GetDescendants()) do
			if d:IsA("JointInstance") or d:IsA("WeldConstraint") or d:IsA("Constraint") or d:IsA("BaseScript") or d:IsA("TouchTransmitter") then
				pcall(function() d:Destroy() end)
			end
		end
		local handle = cl:FindFirstChild("Handle")
		if handle and handle:IsA("BasePart") then
			handle.Anchored = false
			handle.CanCollide = false
			handle.CanTouch = false
			handle.CanQuery = false
			handle.Massless = true
		end
		local ok = pcall(function() h:AddAccessory(cl) end)
		if not ok or not cl.Parent then pcall(function() cl.Parent = c end) end
		Gm.worn[#Gm.worn + 1] = cl
		innerAnims(cl)
		task.delay(0.4, function()
			if not (handle and handle.Parent) or handle:FindFirstChildWhichIsA("Weld") then return end
			-- the game did not weld it: join it to the body ourselves
			local att = handle:FindFirstChildWhichIsA("Attachment")
			local part, att2
			if att then
				for _, p in ipairs(c:GetChildren()) do
					if p:IsA("BasePart") then
						local m = p:FindFirstChild(att.Name)
						if m and m:IsA("Attachment") then part, att2 = p, m break end
					end
				end
			end
			part = part or c:FindFirstChild("Head")
			if not part then return end
			local w = Instance.new("Weld")
			w.Name = "AccessoryWeld"
			w.Part0, w.Part1 = handle, part
			w.C0 = att and att.CFrame or CFrame.new()
			w.C1 = att2 and att2.CFrame or CFrame.new(0, part.Size.Y / 2, 0)
			w.Parent = handle
		end)
		task.delay(0.9, function() S.ensureAccWeld(cl) end)
		if S.setLast then S.setLast(tostring(name), "game item", function() kill(cl) end) end
		say("Wearing: " .. tostring(name))
	end

	local function tryAcc(inst, name)
		if not S.tryOn or not inst then wearAcc(inst, name) return end
		S.tryOn(tostring(name), function(model)
			local cl = safeClone(inst)
			if cl and S.placeAcc then S.placeAcc(model, cl) end
		end, function() wearAcc(inst, name) end)
	end

	local function offAcc()
		for _, a in ipairs(Gm.worn) do kill(a) end
		Gm.worn = {}
		say("Game accessories are off.")
	end

	local function stopMusic()
		if Gm.snd then
			pcall(function() Gm.snd:Stop() end)
			kill(Gm.snd)
			Gm.snd = nil
		end
		if Gm.nowLbl and Gm.nowLbl.Parent then Gm.nowLbl.Text = "Music: stopped" end
	end
	S.stopMusic = stopMusic

	local function normId(txt)
		txt = tostring(txt or "")
		local n = txt:match("^%s*(%d+)%s*$")
		if n then return "rbxassetid://" .. n end
		local n2 = txt:match("[?&]id=(%d+)") or txt:match("rbxassetid://(%d+)") or txt:match("/(%d+)%s*$")
		if n2 then return "rbxassetid://" .. n2 end
		return (txt:gsub("^%s+", ""):gsub("%s+$", ""))
	end

	local function playSoundId(sid, name)
		if not sid or sid == "" then say("Type an audio number first.") return false end
		stopMusic()
		local s = Instance.new("Sound")
		s.Name = "ZanzerMusic"
		s.SoundId = sid
		s.Volume = Gm.vol
		s.Looped = Gm.loop
		s.Parent = SoundService
		Gm.snd = s
		say("Loading music...")
		if Gm.nowLbl and Gm.nowLbl.Parent then Gm.nowLbl.Text = "Music: loading..." end
		pcall(function() s:Play() end)
		local t0 = os.clock()
		while Gm.snd == s and not s.IsLoaded and os.clock() - t0 < 8 do task.wait(0.1) end
		if Gm.snd ~= s then return false end
		if not s.IsLoaded or s.TimeLength <= 0 then
			stopMusic()
			say("Could not play that audio (private, deleted, or not an audio number). Try another one.")
			return false
		end
		pcall(function() s:Play() end)
		local len = math.floor(s.TimeLength)
		local txt = "Playing: " .. tostring(name or sid) .. " (" .. math.floor(len / 60) .. ":" .. string.format("%02d", len % 60) .. ")"
		if Gm.nowLbl and Gm.nowLbl.Parent then Gm.nowLbl.Text = txt end
		say(txt)
		return true
	end

	local function playEntry(entry)
		if entry.file then
			local asset, err = fileToAsset(entry.file)
			if not asset then say("Music file: " .. tostring(err)) return end
			return playSoundId(asset, entry.name)
		end
		if entry.inst then return playSoundId(entry.inst.SoundId, entry.name) end
	end

	scanAudioFiles = function()
		local found, seen = {}, {}
		if type(listfiles) ~= "function" then return found end
		local roots = { "", ".", "music", "Music", "audio", "Audio", "sounds", "Sounds", "Download", "Downloads",
			"/storage/emulated/0/Music", "/storage/emulated/0/Download", "/storage/emulated/0/Delta/Workspace",
			"/storage/emulated/0/Codex/Workspace", "/sdcard/Music", "../../Music", "../../Download" }
		local function isAud(p)
			local e = string.lower(string.match(p, "%.(%w+)$") or "")
			return e == "mp3" or e == "ogg" or e == "wav"
		end
		local function scan(r, depth)
			local ok, list = pcall(listfiles, r)
			if not ok or type(list) ~= "table" then return end
			for _, p in ipairs(list) do
				if type(p) == "string" then
					if isAud(p) then
						if not seen[p] and #found < 300 then
							seen[p] = true
							found[#found + 1] = p
						end
					elseif depth < 3 and type(isfolder) == "function" then
						local okf, isf = pcall(isfolder, p)
						if okf and isf then scan(p, depth + 1) end
					end
				end
			end
		end
		for _, r in ipairs(roots) do scan(r, 0) end
		return found
	end

	-- tap the world = teleport there
	do
		local startPos
		conn(UIS.InputBegan, function(input, gp)
			if gp or not Gm.clickTP then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				startPos = input.Position
			end
		end)
		conn(UIS.InputEnded, function(input)
			if not Gm.clickTP or not startPos then return end
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
			local sp = startPos
			startPos = nil
			if (input.Position - sp).Magnitude > 14 then return end
			local cam = Workspace.CurrentCamera
			local r = root()
			if not cam or not r then return end
			local ray = cam:ScreenPointToRay(sp.X, sp.Y)
			local rp = RaycastParams.new()
			rp.FilterType = Enum.RaycastFilterType.Exclude
			rp.FilterDescendantsInstances = { char() }
			local res = Workspace:Raycast(ray.Origin, ray.Direction * 5000, rp)
			if not res then return end
			r.CFrame = CFrame.new(res.Position + Vector3.new(0, 4, 0))
			say("Teleported.")
		end)
	end

	-- ---------- FAVORITES: saved in files on your phone, so they follow you into every game ----------
	Fav.FILE = "ZanzerGameFavs.json"
	Fav.DIR = "ZanzerFavs"
	function Fav.save()
		if type(writefile) ~= "function" then return end
		pcall(writefile, Fav.FILE, HttpService:JSONEncode({ list = Fav.list, auto = Fav.auto }))
	end
	function Fav.load()
		if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
		local okf, ex = pcall(isfile, Fav.FILE)
		if not okf or not ex then return end
		local okr, txt = pcall(readfile, Fav.FILE)
		if not okr or type(txt) ~= "string" then return end
		local okd, d = pcall(function() return HttpService:JSONDecode(txt) end)
		if okd and type(d) == "table" then
			if type(d.list) == "table" then Fav.list = d.list end
			Fav.auto = d.auto == true
		end
	end
	Fav.load()
	function Fav.gname()
		if Fav._gn then return Fav._gn end
		local ok, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
		Fav._gn = (ok and info and info.Name) or ("place " .. tostring(game.PlaceId))
		return Fav._gn
	end
	function Fav.keyOf(f)
		if f.k == "gear" or f.k == "asset" then return f.k .. tostring(f.id) end
		if f.k == "sound" then return "s" .. tostring(f.sid) end
		if f.k == "file" then return "f" .. tostring(f.file) end
		if f.k == "anim" then return "a" .. tostring(f.aid) end
		if f.k == "pack" then return "p" .. tostring(f.name) .. tostring(f.set and (f.set.walk or f.set.idle) or "") end
		return "i" .. tostring(f.cat) .. "|" .. tostring(f.name) .. "|" .. tostring(f.place)
	end
	function Fav.find(key)
		for i, f in ipairs(Fav.list) do
			if Fav.keyOf(f) == key then return i end
		end
		return nil
	end

	-- ----- copy a whole tool / accessory / model into a file, and build it again in ANY game -----
	do
		local PROPS = {
			{ "Tool", { "CanBeDropped:b", "RequiresHandle:b", "ToolTip:s", "ManualActivationOnly:b", "Enabled:b", "TextureId:s", "Grip:cf" } },
			{ "Accoutrement", { "AttachmentPoint:cf" } },
			{ "BasePart", { "Size:v3", "Color:c3", "Material:e", "Transparency:n", "Reflectance:n", "CanCollide:b", "Anchored:b", "Massless:b", "CastShadow:b" } },
			{ "Part", { "Shape:e" } },
			{ "SpecialMesh", { "MeshType:e" } },
			{ "FileMesh", { "MeshId:s", "TextureId:s" } },
			{ "DataModelMesh", { "Scale:v3", "Offset:v3", "VertexColor:v3" } },
			{ "Decal", { "Texture:s", "Face:e", "Transparency:n", "Color3:c3" } },
			{ "Texture", { "StudsPerTileU:n", "StudsPerTileV:n" } },
			{ "Attachment", { "CFrame:cf", "Visible:b" } },
			{ "ParticleEmitter", { "Texture:s", "Rate:n", "Lifetime:nr", "Speed:nr", "Rotation:nr", "RotSpeed:nr", "SpreadAngle:v2",
				"Size:ns", "Transparency:ns", "Color:cs", "LightEmission:n", "LightInfluence:n", "Acceleration:v3", "Drag:n",
				"EmissionDirection:e", "Orientation:e", "ZOffset:n", "LockedToPart:b", "Squash:ns", "Enabled:b" } },
			{ "Fire", { "Color:c3", "SecondaryColor:c3", "Heat:n", "Size:n", "Enabled:b" } },
			{ "Smoke", { "Color:c3", "Opacity:n", "RiseVelocity:n", "Size:n", "Enabled:b" } },
			{ "Sparkles", { "SparkleColor:c3", "Enabled:b" } },
			{ "Light", { "Brightness:n", "Color:c3", "Enabled:b", "Shadows:b" } },
			{ "PointLight", { "Range:n" } },
			{ "SpotLight", { "Range:n", "Angle:n", "Face:e" } },
			{ "Trail", { "Color:cs", "Transparency:ns", "Lifetime:n", "MinLength:n", "WidthScale:ns", "LightEmission:n", "Texture:s",
				"FaceCamera:b", "Enabled:b", "Attachment0:r", "Attachment1:r" } },
			{ "Beam", { "Color:cs", "Transparency:ns", "Width0:n", "Width1:n", "LightEmission:n", "Texture:s", "FaceCamera:b",
				"Segments:n", "Enabled:b", "CurveSize0:n", "CurveSize1:n", "TextureSpeed:n", "Attachment0:r", "Attachment1:r" } },
			{ "Sound", { "SoundId:s", "Volume:n", "Looped:b", "PlaybackSpeed:n" } },
			{ "Animation", { "AnimationId:s" } },
			{ "JointInstance", { "C0:cf", "C1:cf", "Part0:r", "Part1:r" } },
			{ "WeldConstraint", { "Part0:r", "Part1:r" } },
			{ "Humanoid", { "RigType:e", "WalkSpeed:n", "HipHeight:n", "DisplayName:s" } },
			{ "Shirt", { "ShirtTemplate:s" } },
			{ "Pants", { "PantsTemplate:s" } },
			{ "ShirtGraphic", { "Graphic:s" } },
			{ "BodyColors", { "HeadColor3:c3", "TorsoColor3:c3", "LeftArmColor3:c3", "RightArmColor3:c3", "LeftLegColor3:c3", "RightLegColor3:c3" } },
			{ "StringValue", { "Value:s" } },
			{ "NumberValue", { "Value:n" } },
			{ "IntValue", { "Value:n" } },
			{ "BoolValue", { "Value:b" } },
			{ "Color3Value", { "Value:c3" } },
			{ "Vector3Value", { "Value:v3" } },
			{ "CFrameValue", { "Value:cf" } },
			{ "Model", { "PrimaryPart:r" } },
		}
		local OKCLASS = { "Tool", "Accoutrement", "BasePart", "Model", "Folder", "Configuration", "DataModelMesh", "Decal", "Attachment",
			"ParticleEmitter", "Fire", "Smoke", "Sparkles", "Trail", "Beam", "Light", "Sound", "Animation", "JointInstance",
			"WeldConstraint", "Humanoid", "Shirt", "Pants", "ShirtGraphic", "BodyColors", "ValueBase", "RemoteEvent",
			"RemoteFunction", "BindableEvent", "BindableFunction", "LocalScript", "ModuleScript", "Script" }
		local MAKEPART = { Part = true, WedgePart = true, CornerWedgePart = true, TrussPart = true }

		local function okInst(i)
			if i:IsA("ObjectValue") or i:IsA("Terrain") then return false end
			if i:IsA("Script") then
				local ok, rc = pcall(function() return i.RunContext end)
				if not (ok and rc == Enum.RunContext.Client) then return false end
				return true
			end
			for _, c in ipairs(OKCLASS) do
				if i:IsA(c) then return true end
			end
			return false
		end
		local function assign(inst, ctx)
			if ctx.n >= 2500 then ctx.over = true return end
			if not okInst(inst) then return end
			ctx.n = ctx.n + 1
			ctx.ids[inst] = ctx.n
			for _, ch in ipairs(inst:GetChildren()) do assign(ch, ctx) end
		end
		local function enc(ty, v, ctx)
			if ty == "b" then return v and true or false end
			if ty == "s" then return tostring(v) end
			if ty == "n" then
				v = tonumber(v) or 0
				if v ~= v or v == math.huge or v == -math.huge then return 0 end
				return v
			end
			if ty == "v3" then return { v.X, v.Y, v.Z } end
			if ty == "v2" then return { v.X, v.Y } end
			if ty == "c3" then return { v.R, v.G, v.B } end
			if ty == "e" then return tostring(v):match("^Enum%.([%w_]+%.[%w_]+)$") end
			if ty == "cf" then return { v:GetComponents() } end
			if ty == "nr" then return { v.Min, v.Max } end
			if ty == "ns" then
				local t = {}
				for _, kp in ipairs(v.Keypoints) do t[#t + 1] = { kp.Time, kp.Value, kp.Envelope } end
				return t
			end
			if ty == "cs" then
				local t = {}
				for _, kp in ipairs(v.Keypoints) do t[#t + 1] = { kp.Time, kp.Value.R, kp.Value.G, kp.Value.B } end
				return t
			end
			if ty == "r" then return ctx.ids[v] end
			return nil
		end
		local function dec(ty, v)
			if ty == "b" or ty == "s" or ty == "n" then return v end
			if ty == "v3" then return Vector3.new(v[1], v[2], v[3]) end
			if ty == "v2" then return Vector2.new(v[1], v[2]) end
			if ty == "c3" then return Color3.new(v[1], v[2], v[3]) end
			if ty == "e" then
				local en, it = tostring(v):match("^([%w_]+)%.([%w_]+)$")
				if en then return Enum[en][it] end
				return nil
			end
			if ty == "cf" then return CFrame.new(table.unpack(v)) end
			if ty == "nr" then return NumberRange.new(v[1], v[2]) end
			if ty == "ns" then
				local t = {}
				for _, k in ipairs(v) do t[#t + 1] = NumberSequenceKeypoint.new(k[1], k[2], k[3] or 0) end
				if #t >= 2 then return NumberSequence.new(t) end
				return nil
			end
			if ty == "cs" then
				local t = {}
				for _, k in ipairs(v) do t[#t + 1] = ColorSequenceKeypoint.new(k[1], Color3.new(k[2], k[3], k[4])) end
				if #t >= 2 then return ColorSequence.new(t) end
				return nil
			end
			return nil
		end

		local function ser(inst, ctx)
			local cls = inst.ClassName
			local save = cls
			local node = { n = inst.Name, id = ctx.ids[inst], p = {}, k = {} }
			if inst:IsA("MeshPart") then
				save = "Part"
				pcall(function()
					local ms = inst.MeshSize
					node.mesh = { id = inst.MeshId, tex = inst.TextureID, ms = { ms.X, ms.Y, ms.Z } }
				end)
			elseif inst:IsA("BasePart") and not MAKEPART[cls] then
				save = "Part"
			end
			if inst:IsA("Script") or inst:IsA("LocalScript") then
				save = "LocalScript"
				pcall(function() node.dis = inst.Disabled end)
			end
			if inst:IsA("ModuleScript") then save = "ModuleScript" end
			node.c = save
			for _, grp in ipairs(PROPS) do
				if inst:IsA(grp[1]) then
					for _, spec in ipairs(grp[2]) do
						local pn, ty = spec:match("^(%w+):(%w+)$")
						local ok, v = pcall(function() return inst[pn] end)
						if ok and v ~= nil then
							local okE, ev = pcall(enc, ty, v, ctx)
							if okE and ev ~= nil then node.p[pn] = { ty, ev } end
						end
					end
				end
			end
			if inst:IsA("BasePart") and ctx.root then
				pcall(function() node.rel = { ctx.root.CFrame:ToObjectSpace(inst.CFrame):GetComponents() } end)
			end
			if save == "LocalScript" or save == "ModuleScript" then
				if type(decompile) == "function" then
					local ok, src = pcall(decompile, inst)
					if ok and type(src) == "string" and #src > 0 then node.src = src ctx.scripts = ctx.scripts + 1 end
				end
			end
			ctx.done = (ctx.done or 0) + 1
			if ctx.done % 120 == 0 then task.wait() end
			for _, ch in ipairs(inst:GetChildren()) do
				if ctx.ids[ch] then
					local sub = ser(ch, ctx)
					if sub then node.k[#node.k + 1] = sub end
				end
			end
			return node
		end

		function Fav.capture(inst, rec)
			local root
			if inst:IsA("Model") and inst.PrimaryPart then root = inst.PrimaryPart end
			if not root and (inst:IsA("Tool") or inst:IsA("Accoutrement")) then root = inst:FindFirstChild("Handle") end
			if not (root and root:IsA("BasePart")) then root = inst:FindFirstChildWhichIsA("BasePart", true) end
			if not root then return nil, "nothing to copy" end
			local ctx = { ids = {}, n = 0, root = root, scripts = 0 }
			assign(inst, ctx)
			if ctx.over then return nil, "too big" end
			local tree = ser(inst, ctx)
			local data = { v = 1, root = ctx.ids[root], tree = tree, name = inst.Name,
				kind = inst:IsA("Tool") and "tool" or (inst:IsA("Accoutrement") and "acc" or "model") }
			local okJ, json = pcall(function() return HttpService:JSONEncode(data) end)
			if not okJ then return nil, "could not pack it" end
			if type(writefile) ~= "function" then return nil, "this executor cannot save files" end
			local safe = tostring(inst.Name):gsub("[^%w]", "")
			if safe == "" then safe = "item" end
			local fname = safe .. "_" .. tostring(os.time()) .. tostring(math.random(100, 999)) .. ".json"
			local path = fname
			if type(makefolder) == "function" then
				pcall(function()
					if type(isfolder) ~= "function" or not isfolder(Fav.DIR) then makefolder(Fav.DIR) end
				end)
				path = Fav.DIR .. "/" .. fname
			end
			local okW = pcall(writefile, path, json)
			if not okW and path ~= fname then
				path = fname
				okW = pcall(writefile, path, json)
			end
			if not okW then return nil, "could not write the file" end
			return path, { scripts = ctx.scripts, kind = data.kind }
		end

		local function build(node, parent, ctx)
			local cls = node.c
			local inst
			if cls == "WeldConstraint" then
				pcall(function() inst = Instance.new("Weld") end)
				ctx.wcs[#ctx.wcs + 1] = { inst = inst, node = node }
			else
				pcall(function() inst = Instance.new(cls) end)
			end
			if not inst then return nil end
			inst.Name = node.n
			ctx.map[node.id] = inst
			for pn, tv in pairs(node.p or {}) do
				local ty, ev = tv[1], tv[2]
				if ty == "r" then
					if cls ~= "WeldConstraint" then ctx.refs[#ctx.refs + 1] = { inst, pn, ev } end
				else
					local okD, dv = pcall(dec, ty, ev)
					if okD and dv ~= nil then pcall(function() inst[pn] = dv end) end
				end
			end
			if node.mesh and cls == "Part" then
				pcall(function()
					local m = Instance.new("SpecialMesh")
					m.MeshType = Enum.MeshType.FileMesh
					m.MeshId = node.mesh.id
					m.TextureId = node.mesh.tex or ""
					local ms = node.mesh.ms
					local sz = inst.Size
					m.Scale = Vector3.new(sz.X / math.max(0.001, ms[1]), sz.Y / math.max(0.001, ms[2]), sz.Z / math.max(0.001, ms[3]))
					m.Parent = inst
				end)
			end
			if node.rel then ctx.rel[node.id] = CFrame.new(table.unpack(node.rel)) end
			if cls == "Part" or cls == "WedgePart" or cls == "CornerWedgePart" or cls == "TrussPart" then
				ctx.rel[node.id] = ctx.rel[node.id] or CFrame.new()
				ctx.parts[#ctx.parts + 1] = { inst = inst, id = node.id }
			end
			if node.src then ctx.scripts[#ctx.scripts + 1] = { inst = inst, src = node.src, kind = cls, dis = node.dis } end
			if cls == "LocalScript" then pcall(function() inst.Disabled = true end) end
			for _, ch in ipairs(node.k or {}) do build(ch, inst, ctx) end
			inst.Parent = parent
			return inst
		end

		local function runScripts(ctx, quiet)
			Fav.errors = Fav.errors or {}
			local base = (type(getgenv) == "function" and getgenv()) or getfenv(0)
			local srcOf, cache = {}, {}
			for _, s in ipairs(ctx.scripts) do srcOf[s.inst] = s end
			local function mkEnv(stub)
				local env = setmetatable({ script = stub }, { __index = base })
				env.require = function(m)
					local rec = srcOf[m]
					if rec and rec.kind == "ModuleScript" then
						if cache[m] == nil then
							local fn = loadstring(rec.src, "=" .. m.Name)
							local res
							if fn then
								pcall(setfenv, fn, mkEnv(m))
								local okm, r = pcall(fn)
								if okm then res = r end
							end
							cache[m] = { res }
						end
						return cache[m][1]
					end
					return require(m)
				end
				return env
			end
			local n, errs = 0, {}
			for _, s in ipairs(ctx.scripts) do
				if s.kind == "LocalScript" and not s.dis then
					n = n + 1
					task.spawn(function()
						local fn, lerr = loadstring(s.src, "=" .. s.inst.Name)
						if not fn then errs[#errs + 1] = s.inst.Name .. ": " .. tostring(lerr) return end
						pcall(setfenv, fn, mkEnv(s.inst))
						local okR, err = xpcall(fn, function(e) return tostring(e) end)
						if not okR then errs[#errs + 1] = s.inst.Name .. ": " .. tostring(err) end
					end)
				end
			end
			task.delay(2, function()
				for _, e in ipairs(errs) do Fav.errors[#Fav.errors + 1] = e end
				if #errs > 0 and not quiet then
					say("A copied script had an error: " .. string.sub(errs[1], 1, 110) .. "  (Vault panel > Copy script errors)")
				end
			end)
			return n
		end

		function Fav.readData(file)
			if type(readfile) ~= "function" then return nil end
			local ok, txt = pcall(readfile, file)
			if not ok or type(txt) ~= "string" then return nil end
			local okd, d = pcall(function() return HttpService:JSONDecode(txt) end)
			if okd and type(d) == "table" then return d end
			return nil
		end

		-- builds the saved item again here. quiet = no equip / no message
		function Fav.rebuild(f, quiet, equip)
			local data = f.file and Fav.readData(f.file)
			if not data or not data.tree then
				if not quiet then say("The saved copy of " .. tostring(f.name) .. " is missing from your files.") end
				return false
			end
			local c = char()
			if not c then if not quiet then say("Wait for your body.") end return false end
			local ctx = { map = {}, refs = {}, rel = {}, parts = {}, scripts = {}, wcs = {}, joined = {} }
			local inst = build(data.tree, nil, ctx)
			if not inst then return false end
			for _, r in ipairs(ctx.refs) do
				local tgt = ctx.map[r[3]]
				if tgt then pcall(function() r[1][r[2]] = tgt end) end
			end
			for id, o in pairs(ctx.map) do
				if o:IsA("JointInstance") then
					pcall(function()
						if o.Part0 then ctx.joined[o.Part0] = true end
						if o.Part1 then ctx.joined[o.Part1] = true end
					end)
				end
			end
			for _, w in ipairs(ctx.wcs) do
				if w.inst then
					local p0 = w.node.p.Part0 and ctx.map[w.node.p.Part0[2]]
					local p1 = w.node.p.Part1 and ctx.map[w.node.p.Part1[2]]
					if p0 and p1 then
						w.inst.Part0, w.inst.Part1 = p0, p1
						local r0 = ctx.rel[w.node.p.Part0[2]] or CFrame.new()
						local r1 = ctx.rel[w.node.p.Part1[2]] or CFrame.new()
						w.inst.C0 = r0:Inverse() * r1
						w.inst.C1 = CFrame.new()
						ctx.joined[p0], ctx.joined[p1] = true, true
					end
				end
			end
			local root = ctx.map[data.root]
			if root then
				for _, pp in ipairs(ctx.parts) do
					local p = pp.inst
					if p ~= root and not ctx.joined[p] and not p.Anchored then
						local w = Instance.new("Weld")
						w.Part0 = root
						w.Part1 = p
						w.C0 = ctx.rel[pp.id] or CFrame.new()
						w.Parent = p
					end
				end
			end
			local kind = data.kind
			if kind == "tool" then
				local bp = player:FindFirstChildOfClass("Backpack")
				if not bp then inst:Destroy() return false end
				inst.Parent = bp
				local h = hum()
				if equip and h then pcall(function() h:EquipTool(inst) end) end
			elseif kind == "acc" then
				local h = hum()
				if h then pcall(function() h:AddAccessory(inst) end) end
				if not inst.Parent then inst.Parent = c end
				S.ensureAccWeld(inst)
				task.delay(0.35, function() S.ensureAccWeld(inst) end)
				Gm.worn[#Gm.worn + 1] = inst
				innerAnims(inst)
			else
				local rp = c:FindFirstChild("HumanoidRootPart")
				local at = rp and (rp.CFrame * CFrame.new(0, 0, -8)) or CFrame.new(0, 10, 0)
				for _, pp in ipairs(ctx.parts) do
					pcall(function() pp.inst.CFrame = at * (ctx.rel[pp.id] or CFrame.new()) end)
				end
				inst.Parent = Workspace
				innerAnims(inst)
			end
			local ns = runScripts(ctx, quiet)
			if not quiet then
				local extra = ""
				if data.kind == "tool" then
					if ns > 0 then extra = " (" .. ns .. " of its scripts are running on your screen)"
					elseif type(decompile) ~= "function" then extra = " (looks only: this executor cannot copy scripts)" end
				end
				say("Built " .. tostring(f.name) .. " from your saved copy." .. extra)
			end
			return true, inst
		end
	end

	function Fav.toggle(f)
		local key = Fav.keyOf(f)
		local i = Fav.find(key)
		if i then
			local old = table.remove(Fav.list, i)
			if old.file and type(delfile) == "function" then pcall(delfile, old.file) end
			Fav.save()
			say("Removed from favorites: " .. tostring(f.name))
			return false
		end
		local rec = {}
		for k, v in pairs(f) do
			if k ~= "capInst" then rec[k] = v end
		end
		if f.capInst then
			say("Saving a copy of " .. tostring(f.name) .. " so it works in every game...")
			local ok, file, info = pcall(Fav.capture, f.capInst, rec)
			if ok and file then
				rec.file = file
				rec.sc = type(info) == "table" and info.scripts or 0
			else
				say("Saved the name only (" .. tostring(ok and info or file) .. "). It will only work in this game.")
			end
		end
		Fav.list[#Fav.list + 1] = rec
		Fav.save()
		if rec.file then
			say("Saved " .. tostring(f.name) .. ". It works in every game now." .. ((rec.sc or 0) > 0 and (" " .. rec.sc .. " scripts copied.") or ""))
		else
			say("Saved to favorites: " .. tostring(f.name))
		end
		return true
	end
	function Fav.fromEntry(cat, e)
		if cat == "Players" or cat == "Effects" or cat == "Clothes" or cat == "Skies" then return nil end
		if cat == "Music" then
			if e.file then return { k = "file", file = e.file, name = e.name } end
			if e.inst then return { k = "sound", sid = e.inst.SoundId, name = e.name } end
			return nil
		end
		if cat == "Anims" then
			if e.pack then return { k = "pack", set = e.pack, name = e.name } end
			if e.aid then return { k = "anim", aid = e.aid, name = e.name } end
			return nil
		end
		local f = { k = "inst", cat = cat, name = e.name, game = Fav.gname(), place = game.PlaceId }
		if cat == "Tools" or cat == "Accessories" or cat == "Models" or cat == "NPCs" or cat == "Vehicles" then f.capInst = e.inst end
		return f
	end
	function Fav.addStar(card, f)
		if not f then return end
		local key = Fav.keyOf(f)
		local st = Instance.new("TextButton")
		st.Name = "FavStar"
		st.Size = UDim2.new(0, 22, 0, 22)
		st.Position = UDim2.new(1, -24, 0, 1)
		st.BackgroundTransparency = 1
		st.AutoButtonColor = false
		st.Text = "★"
		st.Font = Enum.Font.GothamBold
		st.TextSize = 18
		st.TextStrokeTransparency = 0.5
		st.ZIndex = 8
		st.Parent = card
		local function paint()
			if st.Parent then st.TextColor3 = Fav.find(key) and rgb(255, 215, 60) or rgb(190, 190, 205) end
		end
		paint()
		st.MouseButton1Click:Connect(function()
			task.spawn(function()
				Fav.toggle(f)
				paint()
				if Gm.cat == "Favs" and render then render() end
			end)
		end)
	end
	function Fav.quietTool(id)
		local bp = player:FindFirstChildOfClass("Backpack")
		if not bp then return false end
		local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
		if not ok or not objs then return false end
		for _, o in ipairs(objs) do
			local tool = o:IsA("Tool") and o or o:FindFirstChildWhichIsA("Tool", true)
			if tool then
				tool:Clone().Parent = bp
				return true
			end
		end
		return false
	end
	function Fav.giveAll()
		task.spawn(function()
			local n = 0
			for _, f in ipairs(Fav.list) do
				if f.k == "gear" or f.k == "asset" then
					if Fav.quietTool(f.id) then n = n + 1 end
				elseif f.k == "inst" and f.cat == "Tools" and f.file then
					if Fav.rebuild(f, true, false) then n = n + 1 end
				end
			end
			say(n > 0 and (n .. " favorite tools are in your backpack.") or "No favorite tools to give (star some tools first).")
		end)
	end
	function Fav.packOf(an)
		local set, n = {}, 0
		for slot, p in pairs(ANIMPATH) do
			local fo = an:FindFirstChild(p[1])
			local a = fo and fo:FindFirstChild(p[2])
			if a and a:IsA("Animation") and a.AnimationId ~= "" then
				set[slot] = a.AnimationId
				n = n + 1
			end
		end
		if n >= 2 then return set end
		return nil
	end
	function Fav.stopAnim()
		if Fav._track then pcall(function() Fav._track:Stop(0.2) end) Fav._track = nil end
	end
	function Fav.playAnim(aid, name)
		local h = hum()
		if not h then say("No body yet.") return end
		if Fav._track and Fav._trackId == aid and Fav._track.IsPlaying then
			Fav.stopAnim()
			say("Stopped: " .. tostring(name))
			return
		end
		Fav.stopAnim()
		local animator = h:FindFirstChildOfClass("Animator") or Instance.new("Animator", h)
		local a = Instance.new("Animation")
		a.AnimationId = aid
		local ok, tr = pcall(function() return animator:LoadAnimation(a) end)
		if not ok or not tr then say("That animation will not load here.") return end
		tr.Looped = true
		pcall(function() tr.Priority = Enum.AnimationPriority.Action end)
		tr:Play()
		Fav._track, Fav._trackId = tr, aid
		say("Playing: " .. tostring(name) .. " (tap again to stop). Animations made by one game may only play inside that game.")
	end
	function Fav.activate(cat, e)
		if cat == "Tools" then
			if grabTool(e.inst, true) then say("In your hand: " .. e.name) end
		elseif cat == "Accessories" then tryAcc(e.inst, e.name)
		elseif cat == "Maps" then task.spawn(goMap, e)
		elseif cat == "Models" or cat == "Vehicles" then cloneToMe(e.inst)
		elseif cat == "NPCs" then spawnNpc(e)
		elseif cat == "Seats" then tpTo(e.inst, 3)
		elseif cat == "Spawns" then tpTo(e.inst, 4)
		elseif cat == "Music" then task.spawn(playEntry, e)
		elseif cat == "Anims" then
			if e.pack then
				task.spawn(function()
					if applyAnimSet(e.pack) then say("Animation pack on: " .. tostring(e.name)) end
				end)
			else
				Fav.playAnim(e.aid, e.name)
			end
		end
	end
	function Fav.run(f)
		task.spawn(function()
			if f.k == "gear" then giveTool(f.id, f.name)
			elseif f.k == "asset" then loadById(f.id)
			elseif f.k == "sound" then playSoundId(f.sid, f.name)
			elseif f.k == "file" then playEntry({ file = f.file, name = f.name })
			elseif f.k == "anim" then Fav.playAnim(f.aid, f.name)
			elseif f.k == "pack" then
				if applyAnimSet(f.set) then say("Animation pack on: " .. tostring(f.name)) end
			elseif f.k == "inst" then
				local hit
				if f.place == game.PlaceId then
					for _, e in ipairs(Gm.data[f.cat] or {}) do
						if e.name == f.name and e.inst and e.inst.Parent then hit = e break end
					end
				end
				if hit then
					Fav.activate(f.cat, hit)
				elseif f.file then
					Fav.rebuild(f, false, true)
				else
					say("\"" .. tostring(f.name) .. "\" belongs to " .. tostring(f.game or "another game") .. " and has no saved copy.")
				end
			end
		end)
	end
	function Fav.addAsset(txt)
		local id = tonumber(tostring(txt or ""):match("%d+"))
		if not id then say("Type a number first.") return end
		task.spawn(function()
			local f = { k = "asset", id = id, name = "Item " .. id }
			local ok, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(id) end)
			if ok and info and info.Name then f.name = info.Name end
			if Fav.find(Fav.keyOf(f)) then say("Already in favorites: " .. f.name) return end
			Fav.toggle(f)
		end)
	end
	function Fav.addSound(txt)
		local sid = normId(txt)
		if not sid or sid == "" then say("Type an audio number first.") return end
		local num0 = tostring(txt):match("%d+") or tostring(txt)
		local f = { k = "sound", sid = sid, name = "Audio " .. num0 }
		if Fav.find(Fav.keyOf(f)) then say("Already in favorites.") return end
		Fav.toggle(f)
	end
	function Fav.card(f, order)
		local b = Instance.new("TextButton")
		b.Text = ""
		b.LayoutOrder = order
		b.Parent = grid
		local thumb = (f.k == "gear" or f.k == "asset")
		styleBtn(b, thumb and "green" or (f.k == "inst" and "blue" or "orange"), 9)
		local subt
		if thumb then subt = "tool - any game"
		elseif f.k == "inst" then subt = f.file and ("saved copy - any game") or tostring(f.game or "")
		elseif f.k == "anim" or f.k == "pack" then subt = "animation"
		else subt = "music - any game" end
		local lb = Instance.new("TextLabel")
		lb.BackgroundTransparency = 1
		lb.TextColor3 = WHITE
		lb.TextWrapped = true
		lb.TextTruncate = Enum.TextTruncate.AtEnd
		lb.Font = Enum.Font.GothamBold
		lb.TextSize = 9
		lb.ZIndex = 3
		lb.Text = tostring(f.name) .. "\n" .. subt
		if thumb then
			local img = Instance.new("ImageLabel")
			img.BackgroundTransparency = 1
			img.Size = UDim2.new(1, -10, 1, -36)
			img.Position = UDim2.new(0, 5, 0, 4)
			img.Image = thumbG(f.id)
			img.ScaleType = Enum.ScaleType.Fit
			img.ZIndex = 3
			img.Parent = b
			lb.Size = UDim2.new(1, -6, 0, 30)
			lb.Position = UDim2.new(0, 3, 1, -31)
		else
			lb.Size = UDim2.new(1, -8, 1, -8)
			lb.Position = UDim2.new(0, 4, 0, 4)
		end
		lb.Parent = b
		b.MouseButton1Click:Connect(function() Fav.run(f) end)
		Fav.addStar(b, f)
	end
	function Fav.render()
		clearGui(grid)
		local q = string.lower(Gm.q or "")
		local n = 0
		for _, f in ipairs(Fav.list) do
			if q == "" or string.find(string.lower(tostring(f.name)), q, 1, true) then
				n = n + 1
				Fav.card(f, n)
			end
		end
		if n == 0 then
			local b = btn(grid, "No favorites yet.\nTap the star on any card\nin any tab to save it.", 210, "grey", nil, 62, 9)
			b.TextWrapped = true
		end
		say(n .. " favorites. Tap one to use it. Tap its star to remove it.")
	end

	-- ---------- VAULT: copy this whole game's items into files, use them in any other game ----------
	Vault.FILE = "ZanzerVault.json"
	function Vault.save()
		if type(writefile) ~= "function" then return end
		pcall(writefile, Vault.FILE, HttpService:JSONEncode({ list = Vault.list, auto = Vault.auto }))
	end
	function Vault.load()
		if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
		local okf, ex = pcall(isfile, Vault.FILE)
		if not okf or not ex then return end
		local okr, txt = pcall(readfile, Vault.FILE)
		if not okr or type(txt) ~= "string" then return end
		local okd, d = pcall(function() return HttpService:JSONDecode(txt) end)
		if okd and type(d) == "table" then
			if type(d.list) == "table" then Vault.list = d.list end
			Vault.auto = d.auto == true
		end
	end
	Vault.load()
	function Vault.addInst(cat, e)
		local inst = e.inst
		if not inst then return false end
		for _, v in ipairs(Vault.list) do
			if v.place == game.PlaceId and v.cat == cat and v.name == e.name then return "dup" end
		end
		local ok, file, info = pcall(Fav.capture, inst, {})
		if ok and file then
			Vault.list[#Vault.list + 1] = {
				k = "inst", cat = cat, name = e.name, game = Fav.gname(), place = game.PlaceId,
				file = file, sc = type(info) == "table" and info.scripts or 0,
				kind = type(info) == "table" and info.kind or "model",
			}
			return true
		end
		return false
	end
	function Vault.bulk(plan)
		if Vault.busy then say("Already saving. Tap Stop first.") return end
		if type(writefile) ~= "function" then say("This executor cannot save files, so the vault cannot work.") return end
		if Gm.scanning then say("Wait for the scan to finish, then try again.") return end
		Vault.busy, Vault.stop = true, false
		task.spawn(function()
			local done, dup, fail = 0, 0, 0
			for _, step in ipairs(plan) do
				local taken = 0
				for _, e in ipairs(Gm.data[step[1]] or {}) do
					if Vault.stop or taken >= step[2] then break end
					local r = Vault.addInst(step[1], e)
					if r == true then done = done + 1 taken = taken + 1
					elseif r == "dup" then dup = dup + 1
					else fail = fail + 1 end
					if done > 0 and done % 10 == 0 then Vault.save() end
					if (done + fail + dup) % 3 == 0 then
						say("Vault: " .. done .. " saved, " .. dup .. " already there, " .. fail .. " could not copy... (" .. step[1] .. ")")
						task.wait()
					end
				end
				if Vault.stop then break end
			end
			Vault.save()
			Vault.busy = false
			say("Vault done: " .. done .. " saved, " .. dup .. " already saved, " .. fail .. " could not be copied. Open the Vault tab in any game.")
			if Gm.cat == "Vault" and render then render() end
		end)
	end
	function Vault.has(cat, name)
		for _, v in ipairs(Vault.list) do
			if v.place == game.PlaceId and v.cat == cat and v.name == name then return true end
		end
		return false
	end
	function Vault.addCopy(card, cat, e)
		if not (cat == "Tools" or cat == "Accessories" or cat == "Models" or cat == "Vehicles" or cat == "NPCs") then return end
		local b = Instance.new("TextButton")
		b.Name = "VaultCopy"
		b.Size = UDim2.new(0, 42, 0, 18)
		b.Position = UDim2.new(1, -44, 0, 2)
		local star = card:FindFirstChild("FavStar")
		if star then star.Position = UDim2.new(1, -33, 0, 22) end
		b.BackgroundColor3 = rgb(36, 36, 48)
		b.BackgroundTransparency = 0.1
		b.BorderSizePixel = 0
		b.Font = Enum.Font.GothamBold
		b.TextSize = 10
		b.ZIndex = 8
		local saved = Vault.has(cat, e.name)
		b.Text = saved and "Saved" or "Save"
		b.TextColor3 = saved and rgb(120, 230, 150) or rgb(255, 215, 90)
		b.Parent = card
		corner(b, 5)
		b.MouseButton1Click:Connect(function()
			if type(writefile) ~= "function" then say("This executor cannot save files, so it cannot copy items.") return end
			task.spawn(function()
				b.Text = "..."
				local r = Vault.addInst(cat, e)
				if r == true then
					Vault.save()
					b.Text = "Saved"
					b.TextColor3 = rgb(120, 230, 150)
					say("Copied " .. tostring(e.name) .. " to the Vault. Open the Vault tab in any game.")
				elseif r == "dup" then
					b.Text = "Saved"
					b.TextColor3 = rgb(120, 230, 150)
					say(tostring(e.name) .. " is already in the Vault.")
				else
					b.Text = "Failed"
					b.TextColor3 = rgb(255, 120, 120)
					say("Could not copy " .. tostring(e.name) .. " (the game blocks it).")
				end
			end)
		end)
	end
	function Vault.use(f)
		task.spawn(function() Fav.rebuild(f, false, true) end)
	end
	function Vault.giveTools(onlyHere)
		task.spawn(function()
			local n = 0
			for _, f in ipairs(Vault.list) do
				if f.cat == "Tools" and (not onlyHere or f.place == game.PlaceId) then
					if Fav.rebuild(f, true, false) then n = n + 1 end
				end
			end
			say(n > 0 and (n .. " vault tools are in your backpack.") or "No vault tools to give (use Save ALL tools in a game first).")
		end)
	end
	function Vault.del(f)
		for i, v in ipairs(Vault.list) do
			if v == f then table.remove(Vault.list, i) break end
		end
		if f.file and type(delfile) == "function" then pcall(delfile, f.file) end
		Vault.save()
	end
	function Vault.delGame(place)
		for i = #Vault.list, 1, -1 do
			local v = Vault.list[i]
			if v.place == place then
				if v.file and type(delfile) == "function" then pcall(delfile, v.file) end
				table.remove(Vault.list, i)
			end
		end
		Vault.save()
	end
	function Vault.actions(f)
		clearGui(actRow)
		if not f then return end
		btn(actRow, "Use", 50, "green", function() Vault.use(f) end, 24, 9)
		btn(actRow, "Delete", 56, "red", function()
			Vault.del(f)
			Vault.actions(nil)
			if selLbl then selLbl.Text = "Tap one on the right" end
			render()
		end, 24, 9)
		btn(actRow, "Delete whole game", 110, "red", function()
			Vault.delGame(f.place)
			Vault.actions(nil)
			if selLbl then selLbl.Text = "Tap one on the right" end
			render()
		end, 24, 9)
	end
	function Vault.render()
		clearGui(grid)
		local q = string.lower(Gm.q or "")
		local n, shown = 0, 0
		for _, f in ipairs(Vault.list) do
			if q == "" or string.find(string.lower(tostring(f.name)), q, 1, true) or string.find(string.lower(tostring(f.game)), q, 1, true) then
				n = n + 1
				if shown < Gm.limit then
					shown = shown + 1
					local b = btn(grid, tostring(f.name) .. "\n" .. tostring(f.game) .. " - " .. tostring(f.cat), 100, f.cat == "Tools" and "green" or "blue", function()
						Gm.sel = f
						Vault.actions(f)
						if selLbl then selLbl.Text = "Selected: " .. tostring(f.name) end
						Vault.use(f)
					end, 86, 9)
					b.TextWrapped = true
					b.LayoutOrder = shown
				end
			end
		end
		if n == 0 then
			local b = btn(grid, "The vault is empty.\nIn a game, tap Save ALL tools\n(or Save EVERYTHING) on the left.", 210, "grey", nil, 62, 9)
			b.TextWrapped = true
		end
		if n > shown then
			local b = btn(grid, "Show more\n(" .. (n - shown) .. " left)", 100, "grey", function()
				Gm.limit = Gm.limit + 90
				render()
			end, 62, 9)
			b.LayoutOrder = 100000
		end
		say("Vault: " .. n .. " saved items. Tap one to use it in this game.")
	end

	-- ---------- actions for the selected card ----------
	local Lighting = game:GetService("Lighting")
	Gm.skyHidden = {}
	local function fxRemove()
		local c = char()
		local n = 0
		if c then
			for _, d in ipairs(c:GetDescendants()) do
				if d:GetAttribute("ZanzerFx") then
					pcall(function() d:Destroy() end)
					n = n + 1
				end
			end
		end
		return n
	end
	local function fxApply(inst, name)
		local r = root()
		if not r then say("Wait for your body.") return end
		local cl = safeClone(inst)
		if not cl then say("The game blocks copying that effect.") return end
		cl:SetAttribute("ZanzerFx", true)
		if cl:IsA("Trail") then
			local a0 = Instance.new("Attachment")
			a0.Position = Vector3.new(0, 1, 0)
			a0:SetAttribute("ZanzerFx", true)
			a0.Parent = r
			local a1 = Instance.new("Attachment")
			a1.Position = Vector3.new(0, -1, 0)
			a1:SetAttribute("ZanzerFx", true)
			a1.Parent = r
			cl.Attachment0, cl.Attachment1 = a0, a1
		end
		pcall(function() cl.Enabled = true end)
		cl.Parent = r
		say("On you: " .. tostring(name) .. " (only you see it).")
	end
	local function clothWear(e)
		local c = char()
		if not c then say("Wait for your body.") return end
		pcall(strip, e.cls)
		local it = Instance.new(e.cls)
		if e.cls == "Shirt" then it.ShirtTemplate = e.tmpl
		elseif e.cls == "Pants" then it.PantsTemplate = e.tmpl
		else it.Graphic = e.tmpl end
		it.Name = "Zanzer" .. e.cls
		it.Parent = c
		say("Wearing: " .. tostring(e.name))
	end
	local function skyApply(e)
		local inst = e.inst
		if not inst then return end
		local cn = inst.ClassName
		for _, o in ipairs(Lighting:GetChildren()) do
			if o.ClassName == cn then
				if o:GetAttribute("ZanzerSky") then
					pcall(function() o:Destroy() end)
				elseif cn == "Sky" or cn == "Atmosphere" then
					Gm.skyHidden[#Gm.skyHidden + 1] = o
					o.Parent = nil
				end
			end
		end
		local cl = safeClone(inst)
		if not cl then say("The game blocks copying that.") return end
		cl:SetAttribute("ZanzerSky", true)
		cl.Parent = Lighting
		say("Applied: " .. tostring(e.name) .. " (only on your screen).")
	end
	local function skyReset()
		for _, o in ipairs(Lighting:GetChildren()) do
			if o:GetAttribute("ZanzerSky") then pcall(function() o:Destroy() end) end
		end
		for _, o in ipairs(Gm.skyHidden) do pcall(function() o.Parent = Lighting end) end
		Gm.skyHidden = {}
		say("Sky and lighting are back to normal.")
	end

	-- ---------- copier tool + fake swing (all on your screen only) ----------
	local Sw = { on = true, all = false, anims = { Slash = "rbxassetid://522635514", Lunge = "rbxassetid://522638767" }, hooked = setmetatable({}, { __mode = "k" }), last = 0 }
	Sw.anim = Sw.anims.Slash

	local function slashTrail(t)
		local handle = t:FindFirstChild("Handle") or t:FindFirstChildWhichIsA("BasePart", true)
		if not handle then return end
		local sz = handle.Size
		local axis, half = Vector3.new(0, 1, 0), sz.Y / 2
		if sz.X >= sz.Y and sz.X >= sz.Z then
			axis, half = Vector3.new(1, 0, 0), sz.X / 2
		elseif sz.Z >= sz.Y and sz.Z >= sz.X then
			axis, half = Vector3.new(0, 0, 1), sz.Z / 2
		end
		half = math.max(half, 1.5)
		local a0 = Instance.new("Attachment")
		a0.Position = axis * half
		a0.Parent = handle
		local a1 = Instance.new("Attachment")
		a1.Position = -axis * half
		a1.Parent = handle
		local tr = Instance.new("Trail")
		tr.Attachment0, tr.Attachment1 = a0, a1
		tr.Lifetime = 0.3
		tr.LightEmission = 1
		tr.FaceCamera = true
		tr.Color = ColorSequence.new(Color3.fromRGB(190, 230, 255), Color3.fromRGB(140, 90, 255))
		tr.Transparency = NumberSequence.new(0.1, 1)
		tr.Parent = handle
		task.delay(0.5, function() pcall(function() tr.Enabled = false end) end)
		task.delay(1, function() pcall(function() tr:Destroy() a0:Destroy() a1:Destroy() end) end)
	end
	local Pw = { themes = {}, order = {}, pickIdx = 1, meleeIdx = 1 }
	local function toolAnims(t)
		local idle, act = {}, {}
		for _, d in ipairs(t:GetDescendants()) do
			if d:IsA("Animation") and tostring(d.AnimationId) ~= "" then
				local n = string.lower(d.Name)
				if n:find("idle") or n:find("hold") or n:find("equip") or n:find("stance") or n:find("pose") or n:find("hover") then
					idle[#idle + 1] = d
				else
					act[#act + 1] = d
				end
			end
		end
		return idle, act
	end
	local function doSwing(t)
		if Sw.on and not t:GetAttribute("ZanzerCopier") and (Sw.all or not t:FindFirstChildWhichIsA("LuaSourceContainer", true)) then
			local thm = Pw.cur(t)
			if thm and thm.melee then Pw.hit(thm) return end
		end
		if not Sw.on or os.clock() - Sw.last < 0.45 then return end
		if t:GetAttribute("ZanzerCopier") then return end
		if not Sw.all and t:FindFirstChildWhichIsA("LuaSourceContainer", true) then return end
		Sw.last = os.clock()
		local animId, custom = Sw.anim, false
		local _, act = toolAnims(t)
		if #act > 0 then
			Sw.k = (Sw.k or 0) + 1
			animId = act[(Sw.k - 1) % #act + 1].AnimationId
			custom = true
		end
		local h = hum()
		if h then
			local animator = h:FindFirstChildOfClass("Animator") or h
			local a = Instance.new("Animation")
			a.AnimationId = animId
			local ok, tr = pcall(function() return animator:LoadAnimation(a) end)
			if ok and tr then
				pcall(function() tr.Priority = Enum.AnimationPriority.Action end)
				pcall(function() tr:Play() end)
			end
		end
		if not custom then pcall(slashTrail, t) end
	end
	local function hookTool(t)
		if not t:IsA("Tool") or Sw.hooked[t] then return end
		Sw.hooked[t] = true
		conn(t.Activated, function() doSwing(t) end)
		local tracks = {}
		conn(t.Equipped, function()
			if not Sw.on or t:GetAttribute("ZanzerCopier") then return end
			if not Sw.all and t:FindFirstChildWhichIsA("LuaSourceContainer", true) then return end
			local idle = toolAnims(t)
			local h = hum()
			if not h or #idle == 0 then return end
			local animator = h:FindFirstChildOfClass("Animator") or h
			for _, a in ipairs(idle) do
				local ok, tr = pcall(function() return animator:LoadAnimation(a) end)
				if ok and tr then
					pcall(function()
						tr.Looped = true
						tr.Priority = Enum.AnimationPriority.Action
						tr:Play()
					end)
					tracks[#tracks + 1] = tr
				end
			end
		end)
		conn(t.Unequipped, function()
			for _, tr in ipairs(tracks) do pcall(function() tr:Stop() end) end
			tracks = {}
		end)
	end
	local function hookChar(c)
		for _, ch in ipairs(c:GetChildren()) do hookTool(ch) end
		conn(c.ChildAdded, hookTool)
	end

	-- ===== BLOX-FRUITS STYLE SKILLS: hold a tool, press Z X C V F (or tap the bar) =====
	local TweenService = game:GetService("TweenService")
	local Debris = game:GetService("Debris")
	local SKRS = game:GetService("RunService")
	local Sk = { on = true, showBar = true, cd = {}, cdTotal = {}, skipPose = false }
	local SKILLS = {
		{ "Z", Enum.KeyCode.Z, "Slash Wave", 2 },
		{ "X", Enum.KeyCode.X, "Dash Strike", 3 },
		{ "C", Enum.KeyCode.C, "Shockwave", 4 },
		{ "V", Enum.KeyCode.V, "Spin Slash", 5 },
		{ "F", Enum.KeyCode.F, "Sky Slam", 7 },
	}
	local function skTool()
		local c = char()
		if not c then return nil end
		for _, t in ipairs(c:GetChildren()) do
			if t:IsA("Tool") and not t:GetAttribute("ZanzerCopier") then
				if Sw.all or not t:FindFirstChildWhichIsA("LuaSourceContainer", true) then return t end
			end
		end
		return nil
	end
	local function skColor(t)
		local h = t and (t:FindFirstChild("Handle") or t:FindFirstChildWhichIsA("BasePart", true))
		if h and h:IsA("BasePart") then
			local c = h.Color
			return Color3.new(math.min(1, c.R + 0.3), math.min(1, c.G + 0.3), math.min(1, c.B + 0.3))
		end
		return Color3.fromRGB(120, 200, 255)
	end
	local function skFx(size, cf, col, shape, tr, life)
		local p = Instance.new("Part")
		p.Name = "ZanzerSkillFx"
		p.Anchored = true
		p.CanCollide = false
		p.CanQuery = false
		p.CanTouch = false
		p.Material = Enum.Material.Neon
		p.Color = col
		p.Size = size
		p.CFrame = cf
		p.Transparency = tr or 0.2
		p.TopSurface = Enum.SurfaceType.Smooth
		p.BottomSurface = Enum.SurfaceType.Smooth
		if shape == "Cylinder" then pcall(function() p.Shape = Enum.PartType.Cylinder end) end
		if shape == "Ball" then pcall(function() p.Shape = Enum.PartType.Ball end) end
		p.Parent = Workspace
		Debris:AddItem(p, life or 3)
		return p
	end
	local function skTw(p, t, props, style)
		pcall(function()
			TweenService:Create(p, TweenInfo.new(t, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
		end)
	end
	local function skShake(power, dur)
		local h = hum()
		if not h then return end
		task.spawn(function()
			local t0 = os.clock()
			while os.clock() - t0 < dur do
				local k = power * (1 - (os.clock() - t0) / dur)
				h.CameraOffset = Vector3.new((math.random() - 0.5) * k, (math.random() - 0.5) * k, 0)
				task.wait()
			end
			h.CameraOffset = Vector3.zero
		end)
	end
	local function skJoints()
		local c = char()
		if not c then return nil end
		local J = {}
		local function m(n)
			local x = c:FindFirstChild(n, true)
			return (x and x:IsA("Motor6D")) and x or nil
		end
		J.neck, J.waist = m("Neck"), m("Waist")
		J.rs, J.ls = m("RightShoulder"), m("LeftShoulder")
		J.re, J.le = m("RightElbow"), m("LeftElbow")
		J.rh, J.lh = m("RightHip"), m("LeftHip")
		J.rk, J.lk = m("RightKnee"), m("LeftKnee")
		J.root = m("Root")
		return J
	end
	local function sx(a) return CFrame.Angles(a, 0, 0) end
	local function sz(a) return CFrame.Angles(0, 0, a) end
	local function sset(j, cf) if j then j.Transform = cf end end
	-- body pose drawn by code for a short time (R15 only; skipped if the tool brings its own animation)
	local function skPose(dur, fn)
		if Sk.skipPose then return end
		local h = hum()
		if not h or h.RigType ~= Enum.HumanoidRigType.R15 then return end
		local J = skJoints()
		if not J or not J.rs then return end
		task.spawn(function()
			local t0 = os.clock()
			local done = false
			local c = SKRS.RenderStepped:Connect(function()
				local a = (os.clock() - t0) / dur
				if a >= 1 or not J.rs.Parent then done = true return end
				pcall(fn, a, J)
			end)
			while not done do task.wait() end
			c:Disconnect()
			for _, j in pairs(J) do pcall(function() j.Transform = CFrame.new() end) end
		end)
	end
	local function skRing(pos, col, grow, life)
		local ring = skFx(Vector3.new(0.4, 3, 3), CFrame.new(pos) * CFrame.Angles(0, 0, math.pi / 2), col, "Cylinder", 0.15)
		skTw(ring, life, { Size = Vector3.new(0.4, grow, grow), Transparency = 1 })
	end
	local function skDust(pos, n, spread)
		for i = 1, n do
			local ang = (i / n) * math.pi * 2
			local d = 4
			local sz0 = 0.6 + math.random()
			local rock = skFx(Vector3.new(sz0, sz0, sz0), CFrame.new(pos + Vector3.new(math.cos(ang) * d, 0.5, math.sin(ang) * d)) * CFrame.Angles(math.random(), math.random(), math.random()), Color3.fromRGB(115, 105, 95), nil, 0)
			rock.Material = Enum.Material.Slate
			skTw(rock, 0.7, { CFrame = rock.CFrame + Vector3.new(math.cos(ang) * spread, 6, math.sin(ang) * spread), Transparency = 1 })
		end
	end

	local function skZ(t, col)
		local r = root()
		if not r then return end
		skPose(0.4, function(a, J)
			local ang = (a < 0.4) and (2.9 * (a / 0.4)) or (2.9 - 2.5 * ((a - 0.4) / 0.6))
			sset(J.rs, sx(ang))
			sset(J.ls, sx(ang * 0.4))
			sset(J.waist, sx(-0.4 * math.sin(a * math.pi)))
		end)
		task.delay(0.17, function()
			local rr = root()
			if not rr then return end
			local base = rr.CFrame * CFrame.new(0, 0.5, -3)
			local main = skFx(Vector3.new(0.5, 7, 0.6), base, col, nil, 0.1)
			skTw(main, 0.9, { CFrame = base * CFrame.new(0, 0, -60), Size = Vector3.new(0.2, 14, 0.2), Transparency = 1 }, Enum.EasingStyle.Linear)
			local core = skFx(Vector3.new(0.2, 5, 0.3), base * CFrame.new(0, 0, 0.5), Color3.new(1, 1, 1), nil, 0.2)
			skTw(core, 0.8, { CFrame = base * CFrame.new(0, 0, -55), Transparency = 1 }, Enum.EasingStyle.Linear)
			skShake(0.25, 0.15)
		end)
	end
	local function skX(t, col)
		local r = root()
		if not r then return end
		local look = r.CFrame.LookVector * Vector3.new(1, 0, 1)
		if look.Magnitude < 0.01 then look = Vector3.new(0, 0, -1) end
		look = look.Unit
		skPose(0.3, function(a, J)
			sset(J.waist, sx(-0.6))
			sset(J.rs, sx(-0.9))
			sset(J.ls, sx(-0.9))
			sset(J.rh, sx(0.5))
			sset(J.lh, sx(-0.4))
		end)
		task.spawn(function()
			local t0 = os.clock()
			while os.clock() - t0 < 0.28 do
				local rr = root()
				if not rr then break end
				rr.AssemblyLinearVelocity = look * 95 + Vector3.new(0, rr.AssemblyLinearVelocity.Y, 0)
				local g = skFx(Vector3.new(2, 4, 1), rr.CFrame, col, nil, 0.45)
				skTw(g, 0.35, { Transparency = 1, Size = Vector3.new(2.6, 4.6, 1.4) })
				task.wait(0.04)
			end
		end)
	end
	local function skC(t, col)
		skPose(0.5, function(a, J)
			local s0 = math.sin(a * math.pi)
			sset(J.root, CFrame.new(0, -0.7 * s0, 0))
			sset(J.rs, sz(1.5 * (1 - a)))
			sset(J.ls, sz(-1.5 * (1 - a)))
			sset(J.waist, sx(-0.3 * s0))
		end)
		task.delay(0.25, function()
			local rr = root()
			if not rr then return end
			local pos = rr.Position - Vector3.new(0, 2.8, 0)
			skRing(pos, col, 48, 0.7)
			skRing(pos, Color3.new(1, 1, 1), 62, 0.9)
			skDust(pos, 10, 14)
			skShake(0.7, 0.3)
		end)
	end
	local function skV(t, col)
		local r = root()
		if not r then return end
		local h = hum()
		if h then h.AutoRotate = false end
		skPose(0.55, function(a, J)
			sset(J.rs, sz(1.57))
			sset(J.ls, sz(-1.57))
			sset(J.waist, sx(-0.1))
		end)
		task.spawn(function()
			local dur, t0 = 0.55, os.clock()
			local ring = skFx(Vector3.new(0.5, 9, 9), r.CFrame * CFrame.Angles(0, 0, math.pi / 2), col, "Cylinder", 0.35)
			while os.clock() - t0 < dur do
				local rr = root()
				if not rr then break end
				local dt = task.wait()
				rr.CFrame = rr.CFrame * CFrame.Angles(0, (2 * math.pi / dur) * dt, 0)
				ring.CFrame = CFrame.new(rr.Position) * CFrame.Angles(0, (os.clock() - t0) * 14, 0) * CFrame.Angles(0, 0, math.pi / 2)
			end
			if h then h.AutoRotate = true end
			skTw(ring, 0.25, { Transparency = 1, Size = Vector3.new(0.5, 15, 15) })
			skShake(0.3, 0.12)
		end)
	end
	local function skF(t, col)
		local r = root()
		if not r then return end
		r.AssemblyLinearVelocity = Vector3.new(r.AssemblyLinearVelocity.X, 85, r.AssemblyLinearVelocity.Z)
		skPose(0.75, function(a, J)
			if a < 0.7 then
				sset(J.rs, sx(3.0))
				sset(J.ls, sx(3.0))
				sset(J.waist, sx(0.15))
			else
				sset(J.rs, sx(0.3))
				sset(J.ls, sx(0.3))
				sset(J.waist, sx(-0.6))
			end
		end)
		task.delay(0.55, function()
			local r2 = root()
			if not r2 then return end
			r2.AssemblyLinearVelocity = Vector3.new(0, -170, 0)
			local t0 = os.clock()
			while os.clock() - t0 < 2 do
				local h = hum()
				if h and h.FloorMaterial ~= Enum.Material.Air then break end
				task.wait()
			end
			local r3 = root()
			if not r3 then return end
			local pos = r3.Position - Vector3.new(0, 2.8, 0)
			skRing(pos, col, 70, 0.9)
			skRing(pos, Color3.new(1, 1, 1), 90, 1.1)
			skDust(pos, 14, 20)
			skShake(1.2, 0.4)
		end)
	end
	local SKFN = { skZ, skX, skC, skV, skF }
	-- ===== POWER THEMES (fruit style) and MELEE styles. All visuals are on your screen only. =====
	local RGBc = Color3.fromRGB
	local function pwGround(pos)
		local rp = RaycastParams.new()
		rp.FilterType = Enum.RaycastFilterType.Exclude
		local c = char()
		if c then rp.FilterDescendantsInstances = { c } end
		local res = Workspace:Raycast(pos + Vector3.new(0, 6, 0), Vector3.new(0, -80, 0), rp)
		return res and res.Position or (pos - Vector3.new(0, 3, 0))
	end
	local function pwProj(r, col, col2, o)
		local n = o.n or 1
		for i = 1, n do
			task.delay((i - 1) * 0.1, function()
				local rr = root()
				if not rr then return end
				local cf = rr.CFrame * CFrame.new(0, 0.5, -3)
				if n > 1 then cf = cf * CFrame.Angles(0, math.rad((i - (n + 1) / 2) * 9), 0) end
				local size = o.size or 4
				local ball = skFx(Vector3.one * size, cf, col, "Ball", 0.05)
				local core = skFx(Vector3.one * size * 0.55, cf, col2, "Ball", 0)
				local dir = cf.LookVector
				local t0 = os.clock()
				task.spawn(function()
					while os.clock() - t0 < (o.life or 0.85) and ball.Parent do
						local dt = task.wait()
						ball.CFrame = ball.CFrame + dir * ((o.speed or 110) * dt)
						core.CFrame = ball.CFrame
						local g = skFx(Vector3.one * size * 0.6, ball.CFrame, col, "Ball", 0.4)
						skTw(g, 0.3, { Transparency = 1, Size = Vector3.one * 0.2 })
					end
					local pos = ball.Position
					skRing(pwGround(pos), col, 14 + size * 3, 0.4)
					skTw(ball, 0.25, { Size = Vector3.one * size * 3, Transparency = 1 })
					core:Destroy()
					skShake(0.2, 0.1)
				end)
			end)
		end
	end
	local function pwBeam(r, col, col2, o)
		local len, w, dur = o.len or 70, o.w or 4, o.t or 0.7
		local c0 = r.CFrame * CFrame.new(0, 0.5, -3 - len / 2)
		local beam = skFx(Vector3.new(w, w, len), c0, col, nil, 0.15, dur + 1)
		local core = skFx(Vector3.new(w * 0.45, w * 0.45, len), c0, col2, nil, 0, dur + 1)
		local t0 = os.clock()
		task.spawn(function()
			while os.clock() - t0 < dur do
				local rr = root()
				if not rr then break end
				local c = rr.CFrame * CFrame.new(0, 0.5, -3 - len / 2)
				local pulse = 1 + math.sin((os.clock() - t0) * 40) * 0.15
				beam.CFrame = c
				core.CFrame = c
				beam.Size = Vector3.new(w * pulse, w * pulse, len)
				task.wait()
			end
			skTw(beam, 0.2, { Transparency = 1, Size = Vector3.new(0.2, 0.2, len) })
			skTw(core, 0.2, { Transparency = 1 })
		end)
		skShake(0.35, dur)
	end
	local function pwPillars(r, col, col2, o)
		local fwd = r.CFrame
		local w, h = o.w or 3, o.h or 14
		for i = 1, (o.n or 7) do
			task.delay(i * 0.07, function()
				local g = pwGround((fwd * CFrame.new(0, 0, -6 * i)).Position)
				local pil = skFx(Vector3.new(w, 0.5, w), CFrame.new(g), col, nil, 0.1)
				skTw(pil, 0.18, { Size = Vector3.new(w, h, w), CFrame = CFrame.new(g + Vector3.new(0, h / 2, 0)) })
				task.delay(0.35, function() skTw(pil, 0.4, { Transparency = 1, Size = Vector3.new(0.5, h, 0.5) }) end)
				skRing(g + Vector3.new(0, 0.2, 0), col2, 10, 0.4)
			end)
		end
		skShake(0.3, 0.5)
	end
	local function pwNova(r, col, col2, o)
		local rad = o.r or 40
		local pos = r.Position
		local gp = pwGround(pos)
		local sph = skFx(Vector3.one * 3, CFrame.new(pos), col, "Ball", 0.3)
		skTw(sph, 0.5, { Size = Vector3.one * rad, Transparency = 1 })
		skRing(gp, col, rad * 1.4, 0.7)
		skRing(gp, col2, rad * 1.9, 0.95)
		skDust(gp, 12, rad * 0.4)
		skShake(0.8, 0.35)
	end
	local function pwRain(r, col, col2, o)
		local fwd = r.CFrame
		for i = 1, (o.n or 14) do
			task.delay(math.random() * 0.8, function()
				local off = Vector3.new((math.random() - 0.5) * 40, 0, -10 - math.random() * 40)
				local target = pwGround((fwd * CFrame.new(off)).Position)
				local obj = skFx(Vector3.one * 2.5, CFrame.new(target + Vector3.new(0, 70, 0)), col, "Ball", 0.05)
				pcall(function()
					TweenService:Create(obj, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { CFrame = CFrame.new(target) }):Play()
				end)
				task.delay(0.5, function()
					skRing(target + Vector3.new(0, 0.2, 0), col2, 14, 0.4)
					skTw(obj, 0.2, { Transparency = 1, Size = Vector3.one * 6 })
					skShake(0.2, 0.1)
				end)
			end)
		end
	end
	local function pwBuff(r, col, col2, o)
		local dur = o.t or 8
		local aura = skFx(Vector3.one * 7, r.CFrame, col, "Ball", 0.75, dur + 1)
		local orbs = {}
		for i = 1, 6 do orbs[i] = skFx(Vector3.one * 0.9, r.CFrame, (i % 2 == 0) and col or col2, "Ball", 0.1, dur + 1) end
		pwNova(r, col, col2, { r = o.r or 50 })
		local t0 = os.clock()
		local c
		c = SKRS.Heartbeat:Connect(function()
			local rr = root()
			local k = os.clock() - t0
			if not rr or k > dur then
				c:Disconnect()
				skTw(aura, 0.4, { Transparency = 1 })
				for _, ob in ipairs(orbs) do skTw(ob, 0.4, { Transparency = 1 }) end
				return
			end
			aura.CFrame = rr.CFrame
			aura.Transparency = 0.7 + math.sin(k * 6) * 0.08
			for i, ob in ipairs(orbs) do
				local a = k * 3 + i * (math.pi * 2 / #orbs)
				ob.CFrame = rr.CFrame * CFrame.new(math.cos(a) * 4, math.sin(k * 2 + i) * 1.5, math.sin(a) * 4)
			end
		end)
	end
	local function pwTornado(r, col, col2, o)
		local dur = o.t or 2.4
		local center = pwGround((r.CFrame * CFrame.new(0, 0, -14)).Position)
		local parts = {}
		for i = 1, 18 do parts[i] = skFx(Vector3.one * 1.3, CFrame.new(center), (i % 2 == 0) and col or col2, nil, 0.2, dur + 1) end
		local t0 = os.clock()
		task.spawn(function()
			while os.clock() - t0 < dur do
				local k = os.clock() - t0
				for i, pt in ipairs(parts) do
					local hh = (i / #parts) * 18
					local rad = 2 + hh * 0.35
					local a = k * 7 + i * 1.3
					pt.CFrame = CFrame.new(center + Vector3.new(math.cos(a) * rad, hh, math.sin(a) * rad)) * CFrame.Angles(a, a, 0)
				end
				task.wait()
			end
			for _, pt in ipairs(parts) do skTw(pt, 0.3, { Transparency = 1 }) end
			skRing(center, col, 30, 0.5)
		end)
	end
	local function pwBlackhole(r, col, col2, o)
		local center = pwGround((r.CFrame * CFrame.new(0, 0, -22)).Position) + Vector3.new(0, 8, 0)
		local dur = 3
		local core = skFx(Vector3.one * 4, CFrame.new(center), RGBc(10, 5, 20), "Ball", 0, dur + 1)
		local halo = skFx(Vector3.new(0.5, 12, 12), CFrame.new(center) * CFrame.Angles(0, 0, math.pi / 2), col, "Cylinder", 0.4, dur + 1)
		local bits = {}
		for i = 1, 16 do bits[i] = skFx(Vector3.one * (0.6 + math.random()), CFrame.new(center), (i % 2 == 0) and col or col2, nil, 0.2, dur + 1) end
		local t0 = os.clock()
		task.spawn(function()
			while os.clock() - t0 < dur do
				local k = os.clock() - t0
				core.Size = Vector3.one * (4 + k * 3)
				halo.CFrame = CFrame.new(center) * CFrame.Angles(k * 3, 0, math.pi / 2)
				for i, b in ipairs(bits) do
					local a = k * 5 + i * 0.7
					local rad = math.max(1, 16 - k * 5 + math.sin(i) * 3)
					b.CFrame = CFrame.new(center + Vector3.new(math.cos(a) * rad, math.sin(a * 0.7 + i) * rad * 0.4, math.sin(a) * rad))
				end
				task.wait()
			end
			skTw(core, 0.3, { Size = Vector3.one * 40, Transparency = 1 })
			skTw(halo, 0.3, { Transparency = 1 })
			for _, b in ipairs(bits) do skTw(b, 0.3, { Transparency = 1 }) end
			skRing(pwGround(center), col, 60, 0.6)
			skShake(0.8, 0.3)
		end)
	end
	local function pwPose(k)
		if k == "proj" or k == "beam" then
			skPose(0.5, function(a, J)
				local s0 = math.sin(math.min(a * 1.6, 1) * math.pi / 2)
				sset(J.rs, sx(1.5 * s0))
				sset(J.ls, sx(1.5 * s0))
				sset(J.waist, sx(-0.12 * s0))
			end)
		elseif k == "pillars" then
			skPose(0.45, function(a, J)
				local ang = (a < 0.4) and (2.8 * (a / 0.4)) or (2.8 - 2.4 * ((a - 0.4) / 0.6))
				sset(J.rs, sx(ang))
				sset(J.waist, sx(-0.35 * math.sin(a * math.pi)))
			end)
		elseif k == "rain" then
			skPose(0.7, function(a, J)
				sset(J.rs, sx(3.0))
				sset(J.ls, sx(3.0))
				sset(J.neck, sx(0.5))
			end)
		elseif k == "nova" or k == "buff" then
			skPose(0.7, function(a, J)
				local s0 = math.sin(a * math.pi)
				sset(J.rs, sz(1.4 * s0))
				sset(J.ls, sz(-1.4 * s0))
				sset(J.root, CFrame.new(0, -0.5 * (1 - s0), 0))
			end)
		else
			skPose(0.6, function(a, J)
				sset(J.rs, sx(1.6))
				sset(J.ls, sx(1.6))
				sset(J.waist, CFrame.Angles(0, math.sin(a * 6) * 0.3, 0))
			end)
		end
	end
	local PWK = { proj = pwProj, beam = pwBeam, pillars = pwPillars, nova = pwNova, rain = pwRain, buff = pwBuff, tornado = pwTornado, blackhole = pwBlackhole }
	function Pw.run(mv, col, col2)
		local r = root()
		if not r then return end
		local k, o = mv.kind, mv.o or {}
		if k == "dash" then skX(nil, col) return end
		pwPose(k)
		task.delay(0.15, function()
			local rr = root()
			if not rr then return end
			local fn = PWK[k]
			if fn then fn(rr, col, col2, o) end
		end)
	end
	local function mvl(n, kind, o) return { n, kind = kind, o = o or {} } end
	local mFlame = { mvl("Fire Bolt", "proj", { n = 1, size = 5, speed = 120 }), mvl("Flame Pillars", "pillars", { n = 8, w = 3.5, h = 16 }), mvl("Fire Burst", "nova", { r = 44 }), mvl("Meteor Rain", "rain", { n = 16 }), mvl("Inferno", "buff", { t = 8, r = 60 }) }
	local mIce = { mvl("Ice Spear", "proj", { n = 3, size = 2.5, speed = 140, life = 0.7 }), mvl("Ice Spikes", "pillars", { n = 9, w = 2.2, h = 14 }), mvl("Freeze", "nova", { r = 50 }), mvl("Hail", "rain", { n = 20 }), mvl("Absolute Zero", "buff", { t = 8, r = 70 }) }
	local mLight = { mvl("Thunder Bolt", "beam", { len = 80, w = 3, t = 0.5 }), mvl("Chain Strikes", "pillars", { n = 8, w = 1.4, h = 40 }), mvl("Storm Burst", "nova", { r = 46 }), mvl("Thunder Rain", "rain", { n = 18 }), mvl("Thunder God", "buff", { t = 8, r = 60 }) }
	local mDark = { mvl("Dark Orb", "proj", { n = 1, size = 6, speed = 90 }), mvl("Void Dash", "dash"), mvl("Black Hole", "blackhole"), mvl("Shadow Rain", "rain", { n = 14 }), mvl("Darkness", "buff", { t = 9, r = 64 }) }
	local mLumen = { mvl("Light Beam", "beam", { len = 90, w = 2.5, t = 0.8 }), mvl("Flash Step", "dash"), mvl("Radiance", "nova", { r = 52 }), mvl("Light Rain", "rain", { n = 22 }), mvl("Sun God", "buff", { t = 8, r = 70 }) }
	local mMagma = { mvl("Magma Fist", "proj", { n = 1, size = 6, speed = 100 }), mvl("Lava Pillars", "pillars", { n = 8, w = 4, h = 15 }), mvl("Eruption", "nova", { r = 50 }), mvl("Meteors", "rain", { n = 18 }), mvl("Volcano", "buff", { t = 8, r = 64 }) }
	local mQuake = { mvl("Shock Wave", "beam", { len = 60, w = 6, t = 0.35 }), mvl("Crack Line", "pillars", { n = 10, w = 2, h = 8 }), mvl("Quake Nova", "nova", { r = 60 }), mvl("Rubble Rain", "rain", { n = 16 }), mvl("Earthquake", "nova", { r = 95 }) }
	local mSand = { mvl("Sand Ball", "proj", { n = 3, size = 3, speed = 100 }), mvl("Sand Wall", "pillars", { n = 5, w = 5, h = 10 }), mvl("Sandstorm", "tornado"), mvl("Sand Rain", "rain", { n = 16 }), mvl("Desert Burst", "nova", { r = 56 }) }
	local mWater = { mvl("Water Bolt", "proj", { n = 2, size = 3.5, speed = 120 }), mvl("Tidal Wave", "beam", { len = 70, w = 9, t = 0.6 }), mvl("Whirlpool", "tornado"), mvl("Downpour", "rain", { n = 24 }), mvl("Tsunami", "nova", { r = 75 }) }
	local mVenom = { mvl("Venom Bolt", "proj", { n = 2, size = 3, speed = 100 }), mvl("Poison Pillars", "pillars", { n = 7, w = 3, h = 12 }), mvl("Toxic Cloud", "nova", { r = 48 }), mvl("Acid Rain", "rain", { n = 18 }), mvl("Hydra", "buff", { t = 8, r = 60 }) }
	local mWind = { mvl("Air Slash", "proj", { n = 5, size = 2, speed = 150, life = 0.6 }), mvl("Gust Dash", "dash"), mvl("Tornado", "tornado"), mvl("Cyclone Rain", "rain", { n = 14 }), mvl("Storm", "buff", { t = 8, r = 60 }) }
	local function pwMk(name, words, c1, c2, melee, moves)
		local th = { name = name, words = words, col = c1, col2 = c2, melee = melee, moves = moves }
		Pw.themes[name] = th
		Pw.order[#Pw.order + 1] = th
		return th
	end
	-- melee styles first so "Dragon Claw" is not mistaken for the Dragon fruit
	pwMk("Combat", { "combat" }, RGBc(235, 235, 245), RGBc(150, 160, 255), true, mQuake)
	pwMk("Black Leg", { "black leg", "blackleg" }, RGBc(255, 110, 40), RGBc(255, 220, 90), true, mFlame)
	pwMk("Electro", { "electro" }, RGBc(255, 235, 90), RGBc(120, 190, 255), true, mLight)
	pwMk("Fishman Karate", { "fishman", "karate", "sharkman" }, RGBc(70, 150, 255), RGBc(190, 235, 255), true, mWater)
	pwMk("Dragon Claw", { "dragon claw", "dragonclaw" }, RGBc(255, 70, 60), RGBc(255, 180, 90), true, mFlame)
	pwMk("Superhuman", { "superhuman" }, RGBc(255, 215, 90), RGBc(255, 255, 255), true, mQuake)
	pwMk("Death Step", { "death step", "deathstep" }, RGBc(150, 60, 220), RGBc(40, 10, 60), true, mDark)
	pwMk("Lightning", { "rumble", "lightning", "thunder", "electric" }, RGBc(255, 235, 90), RGBc(120, 190, 255), false, mLight)
	pwMk("Flame", { "flame", "fire", "phoenix", "dragon" }, RGBc(255, 120, 40), RGBc(255, 220, 90), false, mFlame)
	pwMk("Ice", { "ice", "snow", "frost" }, RGBc(140, 220, 255), RGBc(255, 255, 255), false, mIce)
	pwMk("Dark", { "dark", "shadow" }, RGBc(120, 50, 200), RGBc(30, 10, 50), false, mDark)
	pwMk("Light", { "light", "sun", "shine" }, RGBc(255, 245, 170), RGBc(255, 255, 255), false, mLumen)
	pwMk("Magma", { "magma", "lava" }, RGBc(255, 80, 30), RGBc(120, 20, 10), false, mMagma)
	pwMk("Quake", { "quake", "tremor" }, RGBc(235, 235, 245), RGBc(130, 200, 255), false, mQuake)
	pwMk("Sand", { "sand", "desert" }, RGBc(225, 195, 130), RGBc(170, 135, 80), false, mSand)
	pwMk("Water", { "water", "ocean", "sea" }, RGBc(70, 150, 255), RGBc(190, 235, 255), false, mWater)
	pwMk("Venom", { "venom", "poison", "toxic" }, RGBc(150, 70, 210), RGBc(90, 220, 90), false, mVenom)
	pwMk("Wind", { "wind", "gale" }, RGBc(200, 255, 230), RGBc(255, 255, 255), false, mWind)
	Pw.pickList = { "Auto power", "Flame", "Ice", "Lightning", "Dark", "Light", "Magma", "Quake", "Sand", "Water", "Venom", "Wind" }
	Pw.meleeList = { "Melee: off", "Combat", "Black Leg", "Electro", "Fishman Karate", "Dragon Claw", "Superhuman", "Death Step" }
	function Pw.cur(t)
		if Pw.manual then return Pw.themes[Pw.manual] end
		if t then
			local n = string.lower(t.Name)
			for _, th in ipairs(Pw.order) do
				for _, w in ipairs(th.words) do
					if string.find(n, w, 1, true) then return th end
				end
			end
		end
		if not t and Pw.melee then return Pw.themes[Pw.melee] end
		return nil
	end
	function Pw.hit(thIn)
		local th = thIn or (Pw.melee and Pw.themes[Pw.melee]) or Pw.cur(skTool())
		local r = root()
		if not r then return end
		if os.clock() - (Pw.lastHit or 0) < 0.22 then return end
		Pw.combo = ((os.clock() - (Pw.lastHit or 0)) < 1.0) and ((Pw.combo or 0) % 4 + 1) or 1
		Pw.lastHit = os.clock()
		local n = Pw.combo
		local col = th and th.col or RGBc(235, 235, 245)
		local col2 = th and th.col2 or Color3.new(1, 1, 1)
		if n == 1 then
			skPose(0.25, function(a, J)
				local s0 = math.sin(a * math.pi)
				sset(J.rs, sx(1.55 * s0))
				sset(J.waist, CFrame.Angles(0, -0.5 * s0, 0))
			end)
		elseif n == 2 then
			skPose(0.25, function(a, J)
				local s0 = math.sin(a * math.pi)
				sset(J.ls, sx(1.55 * s0))
				sset(J.waist, CFrame.Angles(0, 0.5 * s0, 0))
			end)
		elseif n == 3 then
			skPose(0.3, function(a, J)
				local s0 = math.sin(a * math.pi)
				sset(J.rh, sx(1.5 * s0))
				sset(J.waist, sx(0.2 * s0))
				sset(J.rs, sz(0.8 * s0))
			end)
		else
			skPose(0.4, function(a, J)
				local s0 = math.sin(a * math.pi)
				sset(J.rs, sx(3.0 * s0))
				sset(J.ls, sx(3.0 * s0))
				sset(J.waist, sx(0.3 * s0))
			end)
		end
		local vy = (n == 4) and 38 or r.AssemblyLinearVelocity.Y
		r.AssemblyLinearVelocity = r.CFrame.LookVector * ((n == 4) and 30 or 20) + Vector3.new(0, vy, 0)
		local pos = (r.CFrame * CFrame.new(0, 0.5, -4.5)).Position
		local sp = skFx(Vector3.one * 1.5, CFrame.new(pos), col, "Ball", 0.2)
		skTw(sp, 0.2, { Size = Vector3.one * (n == 4 and 8 or 5), Transparency = 1 })
		local sp2 = skFx(Vector3.one * 0.8, CFrame.new(pos), col2, "Ball", 0)
		skTw(sp2, 0.15, { Size = Vector3.one * 3, Transparency = 1 })
		if n == 4 then
			skRing(pwGround(r.Position), col, 34, 0.5)
			skDust(pwGround(r.Position), 8, 10)
			skShake(0.6, 0.25)
		else
			skShake(0.12, 0.08)
		end
	end
	local function skCast(i)
		if not Sk.on then return end
		local t = skTool()
		local th = Pw.cur(t)
		if not t and not th then return end
		if (Sk.cd[i] or 0) > os.clock() then return end
		Sk.cd[i] = os.clock() + SKILLS[i][4]
		Sk.cdTotal[i] = SKILLS[i][4]
		local col = th and th.col or skColor(t)
		local col2 = th and th.col2 or Color3.new(1, 1, 1)
		local act = {}
		if t then
			local _, a2 = toolAnims(t)
			act = a2
		end
		Sk.skipPose = #act > 0
		if #act > 0 then
			local h = hum()
			if h then
				local animator = h:FindFirstChildOfClass("Animator") or h
				local ok, tr = pcall(function() return animator:LoadAnimation(act[(i - 1) % #act + 1]) end)
				if ok and tr then
					pcall(function()
						tr.Priority = Enum.AnimationPriority.Action4
						tr:Play()
					end)
				end
			end
		end
		if th then
			pcall(Pw.run, th.moves[i], col, col2)
			say(SKILLS[i][1] .. ": " .. th.moves[i][1] .. " (" .. th.name .. ")")
		else
			pcall(SKFN[i], t, col)
			say(SKILLS[i][1] .. ": " .. SKILLS[i][3])
		end
		Sk.skipPose = false
	end
	-- the skill bar (works on phone and PC)
	local function skBuild()
		if Sk.bar and Sk.bar.Parent then return end
		local f = Instance.new("Frame")
		f.Name = "ZanzerSkillBar"
		f.AnchorPoint = Vector2.new(0.5, 1)
		f.Position = UDim2.new(0.5, 0, 1, -76)
		f.Size = UDim2.new(0, 5 * 62 - 6, 0, 52)
		f.BackgroundTransparency = 1
		f.Visible = false
		f.ZIndex = 50
		f.Parent = gui
		Sk.bar = f
		Sk.btns = {}
		Sk.btnObj = {}
		for i, sd in ipairs(SKILLS) do
			local b = Instance.new("TextButton")
			b.Size = UDim2.new(0, 56, 0, 52)
			b.Position = UDim2.new(0, (i - 1) * 62, 0, 0)
			b.BackgroundColor3 = rgb(22, 22, 30)
			b.BackgroundTransparency = 0.1
			b.BorderSizePixel = 0
			b.Text = sd[1] .. "\n" .. sd[3]
			b.TextColor3 = WHITE
			b.TextSize = 10
			b.Font = Enum.Font.GothamBold
			b.TextWrapped = true
			b.AutoButtonColor = true
			b.ZIndex = 51
			b.Parent = f
			corner(b, 8)
			local st = Instance.new("UIStroke")
			st.Color = rgb(235, 60, 70)
			st.Thickness = 1.5
			st.Parent = b
			local cv = Instance.new("Frame")
			cv.AnchorPoint = Vector2.new(0, 1)
			cv.Position = UDim2.new(0, 0, 1, 0)
			cv.Size = UDim2.new(1, 0, 0, 0)
			cv.BackgroundColor3 = rgb(0, 0, 0)
			cv.BackgroundTransparency = 0.4
			cv.BorderSizePixel = 0
			cv.ZIndex = 52
			cv.Parent = b
			corner(cv, 8)
			b.MouseButton1Click:Connect(function() skCast(i) end)
			Sk.btns[i] = cv
			Sk.btnObj[i] = b
		end
		local hb = Instance.new("TextButton")
		hb.Size = UDim2.new(0, 56, 0, 52)
		hb.Position = UDim2.new(0, 5 * 62, 0, 0)
		hb.BackgroundColor3 = rgb(120, 20, 30)
		hb.BackgroundTransparency = 0.1
		hb.BorderSizePixel = 0
		hb.Text = "HIT"
		hb.TextColor3 = WHITE
		hb.TextSize = 13
		hb.Font = Enum.Font.GothamBold
		hb.ZIndex = 51
		hb.Visible = false
		hb.Parent = f
		corner(hb, 8)
		hb.MouseButton1Click:Connect(function() Pw.hit() end)
		Sk.hitBtn = hb
		conn(SKRS.Heartbeat, function()
			local tool0 = skTool()
			local th0 = Pw.cur(tool0)
			local show = Sk.on and Sk.showBar and (tool0 ~= nil or th0 ~= nil)
			local key0 = th0 and th0.name or "-"
			if Sk.lastTheme ~= key0 then
				Sk.lastTheme = key0
				for i2, b2 in ipairs(Sk.btnObj) do
					b2.Text = SKILLS[i2][1] .. "\n" .. (th0 and th0.moves[i2][1] or SKILLS[i2][3])
				end
			end
			if Sk.hitBtn then Sk.hitBtn.Visible = show and Pw.melee ~= nil and tool0 == nil end
			f.Visible = show
			if not show then return end
			for i, cv in ipairs(Sk.btns) do
				local left = (Sk.cd[i] or 0) - os.clock()
				local tot = Sk.cdTotal[i] or 1
				cv.Size = UDim2.new(1, 0, left > 0 and math.clamp(left / tot, 0, 1) or 0, 0)
			end
		end)
	end
	skBuild()
	conn(UIS.InputBegan, function(input, gp)
		if gp or not Sk.on then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 and Pw.melee and not skTool() then Pw.hit() return end
		for i, sd in ipairs(SKILLS) do
			if input.KeyCode == sd[2] then skCast(i) return end
		end
	end)

	local function copyTarget(part)
		if not part then say("Aim at something and tap.") return end
		local mine = char()
		if mine and part:IsDescendantOf(mine) then say("That is you.") return end
		local tool = part:FindFirstAncestorOfClass("Tool")
		if tool then
			if grabTool(tool, false) then say("Copied tool: " .. tool.Name) end
			return
		end
		local acc = part:FindFirstAncestorOfClass("Accessory") or part:FindFirstAncestorOfClass("Hat")
		if acc then
			tryAcc(acc, acc.Name)
			say("Copied accessory: " .. acc.Name)
			return
		end
		local m = part:FindFirstAncestorOfClass("Model")
		while m and m.Parent and m.Parent:IsA("Model") do m = m.Parent end
		local pl = m and Players:GetPlayerFromCharacter(m)
		if pl then
			local nt, na = 0, 0
			local function takeFrom(c)
				if not c then return end
				for _, t in ipairs(c:GetChildren()) do
					if t:IsA("Tool") and grabTool(t, false) then nt = nt + 1 end
				end
			end
			takeFrom(pl.Character)
			takeFrom(pl:FindFirstChildOfClass("Backpack"))
			if pl.Character then
				for _, a in ipairs(pl.Character:GetChildren()) do
					if (a:IsA("Accessory") or a:IsA("Hat")) and na < 10 then
						pcall(tryAcc, a, a.Name)
						na = na + 1
					end
				end
			end
			say("Copied from " .. pl.DisplayName .. ": " .. nt .. " tool(s), " .. na .. " accessory(ies).")
			return
		end
		if m and m:FindFirstChildOfClass("Humanoid") then
			spawnNpc({ inst = m, name = m.Name })
			return
		end
		if m then cloneToMe(m) else cloneToMe(part) end
	end
	local function removeCopier()
		local n = 0
		for _, host in ipairs({ player:FindFirstChildOfClass("Backpack"), char() }) do
			if host then
				for _, t in ipairs(host:GetChildren()) do
					if t:IsA("Tool") and t:GetAttribute("ZanzerCopier") then pcall(function() t:Destroy() end) n = n + 1 end
				end
			end
		end
		return n
	end
	local function giveCopier()
		local bp = player:FindFirstChildOfClass("Backpack")
		if not bp then say("Backpack is not ready.") return end
		removeCopier()
		local t = Instance.new("Tool")
		t.Name = "Copier"
		t.RequiresHandle = false
		t.CanBeDropped = false
		t.ToolTip = "Tap something to copy it"
		t:SetAttribute("ZanzerCopier", true)
		t.Activated:Connect(function()
			local target
			local okM, mouse = pcall(function() return player:GetMouse() end)
			if okM and mouse then target = mouse.Target end
			if not target then
				local cam = Workspace.CurrentCamera
				local okL, loc = pcall(function() return game:GetService("UserInputService"):GetMouseLocation() end)
				if cam and okL and loc then
					local ray = cam:ViewportPointToRay(loc.X, loc.Y)
					local rp = RaycastParams.new()
					local mc = char()
					if mc then rp.FilterDescendantsInstances = { mc } end
					local res = Workspace:Raycast(ray.Origin, ray.Direction * 1000, rp)
					target = res and res.Instance
				end
			end
			copyTarget(target)
		end)
		t.Parent = bp
		local h = hum()
		if h then pcall(function() h:EquipTool(t) end) end
		say("Copier is in your hand. Tap a tool, accessory, player, NPC or model to copy it.")
	end

	local function setActions(entry)
		clearGui(actRow)
		if not entry then return end
		local inst = entry.inst
		local function add(text, k, w, fn) return btn(actRow, text, w, k, fn, 24, 9) end
		local function copyPath()
			local p = pathOf and pathOf(inst) or inst:GetFullName()
			say(copyText(p) and "Path copied." or tostring(p))
		end
		local cat = Gm.cat
		if cat == "Tools" or cat == "Accessories" or cat == "Models" or cat == "Vehicles" or cat == "NPCs" then
			add("Copy this 1", "gold", 78, function()
				if type(writefile) ~= "function" then say("This executor cannot save files, so it cannot copy items.") return end
				task.spawn(function()
					local r = Vault.addInst(cat, entry)
					if r == true then
						Vault.save()
						say("Copied " .. tostring(entry.name) .. " to the Vault. Open the Vault tab in any game and tap it.")
					elseif r == "dup" then
						say(tostring(entry.name) .. " is already in the Vault.")
					else
						say("Could not copy " .. tostring(entry.name) .. " (the game blocks it or it has no parts).")
					end
				end)
			end)
		end
		if cat == "Tools" then
			add("Grab + equip", "green", 82, function() if grabTool(inst, true) then say("In your hand: " .. entry.name) end end)
			add("Grab", "blue", 50, function() if grabTool(inst, false) then say("In your backpack: " .. entry.name) end end)
			add("Drop at me", "orange", 70, function() cloneToMe(inst) end)
			add("Copy path", "grey", 70, copyPath)
		elseif cat == "Accessories" then
			add("Try on / wear", "green", 90, function() tryAcc(inst, entry.name) end)
			add("Take mine off", "red", 84, offAcc)
			add("Copy path", "grey", 70, copyPath)
		elseif cat == "Maps" then
			add("Teleport", "green", 66, function() task.spawn(goMap, entry) end)
			add("Load map", "blue", 66, function()
				if inst:IsDescendantOf(Workspace) then say("Already in the game world.") return end
				local cl = safeClone(inst)
				if cl then cl.Parent = Workspace say("Map loaded into the world.") else say("The game blocks copying it.") end
			end)
			add("Hide / Show", "violet", 74, function() toggleHide(entry) end)
			add("Delete", "red", 56, function() kill(inst) say("Deleted for you.") Gm.sel = nil setActions(nil) end)
		elseif cat == "Models" then
			add("Clone to me", "green", 78, function() cloneToMe(inst) end)
			add("Teleport", "blue", 66, function() tpTo(inst) end)
			add("Hide / Show", "violet", 74, function() toggleHide(entry) end)
			add("Copy path", "grey", 70, copyPath)
		elseif cat == "NPCs" then
			add("TP to NPC", "green", 70, function() tpNpc(entry) end)
			add("Spawn NPC", "blue", 70, function() spawnNpc(entry) end)
			add("Spawn copy of me", "violet", 104, spawnDummyOfMe)
			add("Copy path", "grey", 70, copyPath)
		elseif cat == "Seats" then
			add("Teleport", "green", 66, function() tpTo(inst, 3) end)
			add("Sit", "blue", 50, function()
				tpTo(inst, 3)
				task.wait(0.4)
				local h = hum()
				if h and inst:IsA("Seat") then pcall(function() inst:Sit(h) end) end
			end)
		elseif cat == "Spawns" then
			add("Teleport", "green", 66, function() tpTo(inst, 4) end)
		elseif cat == "Music" then
			add("Play", "green", 50, function() task.spawn(playEntry, entry) end)
			add("Stop", "red", 44, stopMusic)
			if inst then
				add("Copy ID", "grey", 64, function() copyText(inst.SoundId) end)
			end
		elseif cat == "Anims" then
			if entry.pack then
				add("Wear pack", "green", 76, function() Fav.activate("Anims", entry) end)
				add("Reset animations", "red", 100, function() task.spawn(animReset) say("Animations are back to normal.") end)
			else
				add("Play / stop", "green", 80, function() Fav.activate("Anims", entry) end)
				add("Stop", "red", 44, function() Fav.stopAnim() end)
				add("Copy ID", "grey", 64, function() copyText(entry.aid) end)
			end
		elseif cat == "Effects" then
			add("Put on me", "green", 74, function() fxApply(inst, entry.name) end)
			add("Remove mine", "red", 84, function() say("Removed " .. fxRemove() .. " effect(s).") end)
			add("Copy path", "grey", 70, copyPath)
		elseif cat == "Clothes" then
			add("Wear", "green", 50, function() clothWear(entry) end)
			add("Take off", "red", 64, function() pcall(strip, entry.cls) say("Took it off.") end)
			add("Copy ID", "grey", 64, function() copyText(entry.tmpl) end)
		elseif cat == "Skies" then
			add("Apply", "green", 56, function() skyApply(entry) end)
			add("Reset all", "red", 70, skyReset)
			add("Copy path", "grey", 70, copyPath)
		elseif cat == "Vehicles" then
			add("Clone to me", "green", 78, function() cloneToMe(inst) end)
			add("Teleport", "blue", 66, function() tpTo(inst) end)
			add("Hide / Show", "violet", 74, function() toggleHide(entry) end)
			add("Copy path", "grey", 70, copyPath)
		elseif cat == "Players" then
			add("Teleport", "green", 66, function() tpTo(inst) end)
			add("Watch", "blue", 54, function()
				local c = inst.Character
				local h = c and c:FindFirstChildOfClass("Humanoid")
				if h and Workspace.CurrentCamera then Workspace.CurrentCamera.CameraSubject = h say("Watching " .. entry.name) end
			end)
			add("Stop watch", "orange", 70, function()
				local h = hum()
				if h and Workspace.CurrentCamera then Workspace.CurrentCamera.CameraSubject = h end
			end)
			add("Their tools", "violet", 76, function()
				local n = 0
				local function take(c)
					if not c then return end
					for _, t in ipairs(c:GetChildren()) do
						if t:IsA("Tool") and grabTool(t, false) then n = n + 1 end
					end
				end
				take(inst.Character)
				take(inst:FindFirstChildOfClass("Backpack"))
				say(n > 0 and ("Copied " .. n .. " tool(s) to you.") or "They hold nothing you can copy.")
			end)
		end
	end

	render = function()
		if not grid then return end
		if Gm.cat == "Gear" then renderGear() return end
		if Gm.cat == "Favs" then Fav.render() return end
		if Gm.cat == "Vault" then Vault.render() return end
		clearGui(grid)
		local list = Gm.data[Gm.cat] or {}
		local q = string.lower(Gm.q or "")
		local shown, total = 0, 0
		for _, e in ipairs(list) do
			if q == "" or string.find(string.lower(e.name), q, 1, true) or string.find(string.lower(tostring(e.sub or "")), q, 1, true) then
				total = total + 1
				if shown < Gm.limit then
					shown = shown + 1
					local label = e.name .. ((e.count or 1) > 1 and (" x" .. e.count) or "") .. "\n" .. tostring(e.sub or "")
					local b = btn(grid, label, 100, (Gm.sel == e) and "gold" or ((Gm.cat == "Tools" or Gm.cat == "Accessories") and "green" or ((Gm.cat == "Maps" or Gm.cat == "Music") and "orange" or "blue")), function()
						Gm.sel = e
						setActions(e)
						selLbl.Text = "Selected: " .. e.name
						if Gm.cat == "Tools" then
							if grabTool(e.inst, true) then say("In your hand: " .. e.name) end
						elseif Gm.cat == "Maps" then
							task.spawn(goMap, e)
						elseif Gm.cat == "Spawns" then
							tpTo(e.inst, 4)
						elseif Gm.cat == "Accessories" then
							tryAcc(e.inst, e.name)
						elseif Gm.cat == "Music" then
							task.spawn(playEntry, e)
						elseif Gm.cat == "Anims" then
							Fav.activate("Anims", e)
						elseif Gm.cat == "Effects" then
							fxApply(e.inst, e.name)
						elseif Gm.cat == "Clothes" then
							clothWear(e)
						elseif Gm.cat == "Skies" then
							skyApply(e)
						else
							say("Selected: " .. e.name .. ". Pick an action on the left.")
						end
					end, 86, 9)
					b.TextWrapped = true
					b.LayoutOrder = shown
					Fav.addStar(b, Fav.fromEntry(Gm.cat, e))
					Vault.addCopy(b, Gm.cat, e)
				end
			end
		end
		if total == 0 and not Gm.scanning then
			local b = btn(grid, "Nothing here in this game.\nTry the Gear list or load by number.", 210, "grey", function() Gm.cat = "Gear" for k, bb in pairs(catBtns) do setOn(bb, k == "Gear") end render() end, 62, 9)
			b.TextWrapped = true
			b.LayoutOrder = 1
		end
		if total > shown then
			local b = btn(grid, "Show more\n(" .. (total - shown) .. " left)", 100, "grey", function()
				Gm.limit = Gm.limit + 90
				render()
			end, 62, 9)
			b.LayoutOrder = 100000
		end
		if not Gm.scanning then
			say(Gm.cat .. ": " .. total .. " found" .. (total > shown and (", showing " .. shown) or "") .. ".")
		end
	end

	-- ---------- left side ----------
	sec(L, "What do you want to see?")
	local cr = row(L)
	for _, c in ipairs(CATS) do
		catBtns[c] = btn(cr, c, 66, "violet", function()
			Gm.cat = c
			Gm.limit = 90
			Gm.sel = nil
			setActions(nil)
			if selLbl then selLbl.Text = "Tap one on the right" end
			for k, b in pairs(catBtns) do setOn(b, k == c) end
			if c ~= "Gear" and not Gm.scanning and os.clock() - Gm.lastScan > 30 then scanGame() end
			render()
		end)
	end
	setOn(catBtns.Gear, true)
	local sr = row(L)
	local sbox = tbox(sr, 150, "Search by name...")
	btn(sr, "Rescan", 60, "green", function() scanGame() end)
	local gr = row(L)
	local grabAll
	grabAll = btn(gr, "Grab ALL tools", 120, "gold", function()
		if not Gm.armed then
			Gm.armed = true
			grabAll.Text = "Sure? tap again"
			task.delay(3, function() Gm.armed = false grabAll.Text = "Grab ALL tools" end)
			return
		end
		Gm.armed = false
		grabAll.Text = "Grab ALL tools"
		local n = 0
		for _, e in ipairs(Gm.data.Tools or {}) do
			if grabTool(e.inst, false) then n = n + 1 end
		end
		say("Copied " .. n .. " tools into your backpack.")
	end)
	sec(L, "Copier and fake swing")
	local cpr = row(L)
	btn(cpr, "Get Copier tool", 110, "gold", giveCopier)
	btn(cpr, "Remove", 56, "red", function() say("Removed " .. removeCopier() .. " copier(s).") end)
	local swr = row(L)
	toggle(swr, "Fake swing", 100, function() return Sw.on end, function(v) Sw.on = v end)
	toggle(swr, "Also scripted tools", 150, function() return Sw.all end, function(v) Sw.all = v end)
	btn(swr, "Slash", 50, "blue", function() Sw.anim = Sw.anims.Slash say("Swing style: slash.") end)
	btn(swr, "Lunge", 50, "blue", function() Sw.anim = Sw.anims.Lunge say("Swing style: lunge.") end)
	lbl(L, "Copier: hold it, then tap a tool, accessory, player, NPC or model in the world to copy it. Fake swing is ON for tools that have no scripts of their own (the look-only copies), so they do something. Tools with working scripts are left alone unless you turn on Also scripted tools. Only you see it and it does no damage.", rgb(170, 170, 190), 9)
	toggle(swr, "Skills Z X C V F", 130, function() return Sk.on end, function(v) Sk.on = v end)
	toggle(swr, "Skill bar", 84, function() return Sk.showBar end, function(v) Sk.showBar = v end)
	local pwr = row(L)
	cycle(pwr, 150, Pw.pickList, function() return Pw.pickIdx end, function(v)
		Pw.pickIdx = v
		local n = Pw.pickList[v]
		Pw.manual = (n ~= "Auto power") and n or nil
		say(Pw.manual and ("Power: " .. n .. ". Z X C V F now use it, even with empty hands.") or "Power: auto (picked from the name of the tool you hold).")
	end)
	cycle(pwr, 150, Pw.meleeList, function() return Pw.meleeIdx end, function(v)
		Pw.meleeIdx = v
		local n = Pw.meleeList[v]
		Pw.melee = (n ~= "Melee: off") and n or nil
		say(Pw.melee and (n .. " on. Click (or tap HIT) with empty hands for a 4 hit combo, Z X C V F for the moves.") or "Melee is off.")
	end)
	lbl(L, "Powers: hold a fruit or melee tool and its name picks the power (Flame, Ice, Rumble, Dark, Light, Magma, Quake, Sand, Water, Venom, Wind, Combat, Black Leg, Electro, Fishman, Dragon Claw, Superhuman, Death Step). Press Z X C V F or tap the bar. You can also force a power above. All the glow and effects are on your screen only, they do not hurt anyone. Dash, spin and jumps really move you.", rgb(170, 170, 190), 9)
	if char() then hookChar(char()) end
	conn(player.CharacterAdded, hookChar)
	sec(L, "Vault: copy this game's items, use them in any game")
	local vr1 = row(L)
	btn(vr1, "Save ALL tools", 100, "gold", function() Vault.bulk({ { "Tools", 150 } }) end)
	btn(vr1, "Save accessories", 110, "gold", function() Vault.bulk({ { "Accessories", 150 } }) end)
	local vr2 = row(L)
	btn(vr2, "Save models", 84, "gold", function() Vault.bulk({ { "Models", 40 }, { "Vehicles", 20 } }) end)
	btn(vr2, "Save EVERYTHING", 114, "orange", function() Vault.bulk({ { "Tools", 150 }, { "Accessories", 150 }, { "Models", 40 }, { "Vehicles", 20 } }) end)
	btn(vr2, "Stop", 44, "red", function() Vault.stop = true say("Stopping after this item...") end)
	local vr3 = row(L)
	btn(vr3, "Give ALL vault tools", 130, "green", function() Vault.giveTools(false) end)
	toggle(vr3, "Auto-give on join", 140, function() return Vault.auto end, function(v) Vault.auto = v Vault.save() end)
	local vr4 = row(L)
	btn(vr4, "Copy script errors", 120, "grey", function()
		local t = table.concat(Fav.errors or {}, "\n")
		if t == "" then say("No script errors so far.") else say(copyText(t) and "Script errors copied." or "Could not copy.") end
	end)
	lbl(L, "Do this in the game you want to copy from: wait for the scan, then tap Save. Then open the Vault tab in any other game and tap a card. Copies show on your screen only; scripts inside run only if your executor can read them.", rgb(170, 170, 190), 9)
	if Vault.auto then task.delay(5, function() Vault.giveTools(false) end) end
	conn(player.CharacterAdded, function()
		if Vault.auto then task.delay(4, function() Vault.giveTools(false) end) end
	end)
	sec(L, "Favorites (saved, work in every game)")
	local fvr = row(L)
	btn(fvr, "Give all fav tools", 110, "gold", function() Fav.giveAll() end)
	toggle(fvr, "Auto-give on join", 140, function() return Fav.auto end, function(v) Fav.auto = v Fav.save() end)
	lbl(L, "Tap the star on any card, in any tab. Open the Favs tab in any game to use them. Gear and music work everywhere. Things found inside one game only work in that game.", rgb(170, 170, 190), 9)
	sec(L, "Music player (works with any audio number)")
	local mr = row(L)
	local mbox = tbox(mr, 120, "audio number or link")
	btn(mr, "Play", 44, "green", function()
		local sid = normId(mbox.Text)
		task.spawn(playSoundId, sid, "ID " .. tostring(mbox.Text))
	end)
	btn(mr, "Stop", 44, "red", stopMusic)
	btn(mr, "Fav", 36, "gold", function() Fav.addSound(mbox.Text) end)
	local mr2 = row(L)
	ilbl(mr2, "Vol", 22)
	local vbox = tbox(mr2, 40, "1", "1")
	btn(mr2, "Set", 36, "blue", function()
		Gm.vol = math.clamp(num(vbox, 1), 0, 10)
		if Gm.snd then Gm.snd.Volume = Gm.vol end
	end)
	toggle(mr2, "Loop", 78, function() return Gm.loop end, function(v)
		Gm.loop = v
		if Gm.snd then Gm.snd.Looped = v end
	end)
	Gm.nowLbl = lbl(L, "Music: nothing playing. Or open the Music list and tap a song.", rgb(120, 250, 205), 10)
	sec(L, "Teleport")
	local tr = row(L)
	toggle(tr, "Tap world = teleport", 150, function() return Gm.clickTP end, function(v) Gm.clickTP = v end)
	selLbl = lbl(L, "Tap one on the right", rgb(255, 215, 120), 10)
	sec(L, "Actions")
	actRow = row(L)
	lbl(L, "Tools: one tap puts the tool in your hand. Copies and loaded maps only show on your screen unless the game shares them.", rgb(170, 170, 190), 10)
	sbox:GetPropertyChangedSignal("Text"):Connect(function()
		if Gm.cat == "Gear" then return end
		Gm.q = (sbox.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
		Gm.limit = 90
		render()
	end)
	sbox.FocusLost:Connect(function(enter)
		if not enter or Gm.cat ~= "Gear" then return end
		Ge.q = (sbox.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
		resetGear()
		renderGear()
	end)
	sec(L, "Load by number (tool, model or map)")
	local lr = row(L)
	local lbox = tbox(lr, 150, "asset number")
	btn(lr, "Load", 56, "green", function() loadById(lbox.Text) end)
	btn(lr, "Fav", 40, "gold", function() Fav.addAsset(lbox.Text) end)

	-- ---------- right side ----------
	grid = gridBox(R, 100, 86)
	R:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		if Gm.cat ~= "Gear" or Ge.loading then return end
		local maxS = R.AbsoluteCanvasSize.Y - R.AbsoluteWindowSize.Y
		if maxS > 0 and R.CanvasPosition.Y >= maxS - 120 then loadGear(true) end
	end)
	if Fav.auto then task.delay(4, Fav.giveAll) end
	conn(player.CharacterAdded, function()
		if Fav.auto then task.delay(3, Fav.giveAll) end
	end)
	S.gameOpen = function()
		if Gm.cat == "Gear" then renderGear()
		elseif os.clock() - Gm.lastScan > 30 and not Gm.scanning then scanGame() else render() end
	end
	task.defer(function()
		renderGear()
		scanGame()
	end)
end

-- =====================================================================
--  START
-- =====================================================================
for _, p in ipairs(PAGES) do
	local ok, err = pcall(PG[p[1]], pageL[p[1]], pageR[p[1]])
	if not ok then
		warn("[Studio] page " .. p[1] .. " failed: " .. tostring(err))
		lbl(pageL[p[1]], "This page had an error: " .. tostring(err), rgb(255, 120, 120))
	end
end

S.resetAll = function()
	pcall(bodyReset)
	pcall(bodyShaderOff)
	pcall(worldOff)
	pcall(clearPieces)
	pcall(clearShells)
	pcall(takeOffClothes)
	pcall(takeOffAcc)
	pcall(deleteAllBlocks)
	pcall(PLC.clearAll)
	if S.bodyPicClear then pcall(S.bodyPicClear) end
	if S.wingsClear then pcall(S.wingsClear) end
	pcall(OV.clear)
	if S.stopEmote then pcall(S.stopEmote) end
	pcall(removeTemplate, "shirt")
	pcall(removeTemplate, "pants")
	pcall(noclip, false)
	pcall(fly, false)
	pcall(xray, false)
	pcall(invisible, false)
	S.picTarget, S.picClothes = nil, nil
	if S.stopMusic then pcall(S.stopMusic) end
	say("Everything is reset.")
end

S.reapplyFn = reapplyWorn
conn(player.CharacterAdded, function(c)
	flyOff()
	S.shSaved, S.shOn = nil, nil
	shStopJob()
	S.pbase, S.pscale, S.mbase, S.pbaseChar = {}, {}, {}, nil
	OV.parts, OV.hidden = {}, {}
	if not S.sticky then return end
	task.wait(1.5)
	pcall(reapplyWorn)
	local bw = S.bundleWear
	if bw then task.spawn(function() OV.wear(bw.id, bw.name, bw.clothes) end) end
end)

task.spawn(function()
	while S.alive do
		task.wait(3)
		if S.sticky and char() then pcall(reapplyWorn) end
	end
end)

genv.ZanzerStyle27 = {
	destroy = function()
		S.alive = false
		pcall(S.resetAll)
		pcall(function() if S.fpsLbl then S.fpsLbl:Destroy() end end)
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		kill(gui)
		genv.ZanzerStyle27 = nil
	end,
}

showPage("real")
-- load the lists by themselves when the script starts
task.spawn(function()
	task.wait(2)
	for _, nm in ipairs({ "scripts", "anim" }) do
		local al = S.autoload[nm]
		if al then pcall(al) end
		task.wait(1)
	end
	if S.gameOpen then pcall(S.gameOpen) end
end)
fetchCatalog(false)
say("Studio is ready. Every page is on its own. Tap a page name above.")
end
buildUI()
end)
