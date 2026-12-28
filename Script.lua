_G.BodySize = 30
_G.BodyTransparency = 0.5
_G.BodyEnabled = false

_G.HeadSize = 30
_G.HeadTransparency = 0.5
_G.HeadEnabled = false

_G.Running = true
_G.AimbotEnabled = false
_G.AimbotPart = "Head"
_G.AimbotSmoothness = 0.35
_G.AimbotFOV = 250
_G.NoClipEnabled = false
_G.GuiTransparency = 0
_G.ESPMobsEnabled = false

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local camera = workspace.CurrentCamera

local ESPFolder = {}
local ModifiedParts = {}
local smallButtons = {}
local pages = {}
local currentPage = "main"

-- ==================== CACHE SYSTEM ====================
local cachedMobs = {}
local lastCacheUpdate = 0
local CACHE_INTERVAL = 1.2

local function isEnemyMob(model)
	if not model or not model:IsA("Model") then return false end
	local humanoid = model:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then return false end
	if Players:GetPlayerFromCharacter(model) then return false end
	local myChar = LocalPlayer.Character
	if myChar and model == myChar then return false end
	return true
end

local function updateCache()
	local list = {}
	for _, v in ipairs(workspace:GetDescendants()) do
		if v:IsA("Model") and isEnemyMob(v) then
			table.insert(list, v)
		end
	end
	cachedMobs = list
	lastCacheUpdate = os.clock()
end
-- ======================================================

local function createCorner(parent, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius or 12)
	corner.Parent = parent
	return corner
end

local function createGradient(parent)
	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(74, 69, 90)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 27, 43))
	}
	gradient.Rotation = 45
	gradient.Parent = parent
	return gradient
end

local function createStroke(parent, thickness, color)
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = thickness or 2
	stroke.Color = color or Color3.fromRGB(108, 158, 254)
	stroke.Transparency = 0.5
	stroke.Parent = parent
	return stroke
end

local guiParent = pcall(function() return game:GetService("CoreGui") end) and game:GetService("CoreGui") or LocalPlayer:WaitForChild("PlayerGui")
local oldGui = guiParent:FindFirstChild("Hamimsfy V3")
if oldGui then oldGui:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "Hamimsfy V3"
gui.ResetOnSpawn = false
gui.Parent = guiParent

pages.main = Instance.new("Frame")
local mainFrame = pages.main
mainFrame.Parent = gui
mainFrame.Size = UDim2.new(0, 220, 0, 300)
mainFrame.Position = UDim2.new(0, 100, 0, 100)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 27, 43)
mainFrame.Active = true
mainFrame.Draggable = true
createCorner(mainFrame, 18)
createGradient(mainFrame)
createStroke(mainFrame, 2, Color3.fromRGB(108, 158, 254))

local sunBtn = Instance.new("TextButton")
sunBtn.Parent = mainFrame
sunBtn.Size = UDim2.new(0, 24, 0, 24)
sunBtn.Position = UDim2.new(0, 8, 0, 8)
sunBtn.Text = "☀"
sunBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
sunBtn.TextColor3 = Color3.fromRGB(30, 30, 30)
sunBtn.TextSize = 16
sunBtn.Font = Enum.Font.GothamBold
createCorner(sunBtn, 12)
createStroke(sunBtn, 2, Color3.fromRGB(255, 150, 0))

local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Parent = mainFrame
scrollFrame.Size = UDim2.new(1, -10, 1, -60)
scrollFrame.Position = UDim2.new(0, 5, 0, 35)
scrollFrame.BackgroundTransparency = 1
scrollFrame.ScrollBarThickness = 8
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(108, 158, 254)
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 320)

local title = Instance.new("TextLabel")
title.Parent = mainFrame
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundTransparency = 1
title.Text = "Hamimsfy V3"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 16
title.Font = Enum.Font.GothamBold

local mini = Instance.new("TextButton")
mini.Parent = mainFrame
mini.Size = UDim2.new(0, 24, 0, 24)
mini.Position = UDim2.new(1, -48, 0, 2)
mini.Text = "−"
mini.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
mini.TextColor3 = Color3.fromRGB(255, 255, 255)
mini.TextSize = 18
mini.Font = Enum.Font.GothamBold
createCorner(mini, 8)
createStroke(mini, 1)

local close = Instance.new("TextButton")
close.Parent = mainFrame
close.Size = UDim2.new(0, 24, 0, 24)
close.Position = UDim2.new(1, -22, 0, 2)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
close.TextColor3 = Color3.fromRGB(255, 255, 255)
close.TextSize = 16
close.Font = Enum.Font.GothamBold
createCorner(close, 8)

local icon = Instance.new("TextButton")
icon.Parent = gui
icon.Size = UDim2.new(0, 48, 0, 48)
icon.Position = UDim2.new(0, 100, 0, 100)
icon.Text = "🎮"
icon.Visible = false
icon.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
icon.TextColor3 = Color3.fromRGB(255, 255, 255)
icon.TextSize = 24
icon.Font = Enum.Font.GothamBold
icon.Active = true
icon.Draggable = true
createCorner(icon, 20)
createStroke(icon, 2, Color3.fromRGB(108, 158, 254))

pages.transparency = Instance.new("Frame")
local transFrame = pages.transparency
transFrame.Parent = gui
transFrame.Size = UDim2.new(0, 220, 0, 300)
transFrame.Position = mainFrame.Position
transFrame.BackgroundColor3 = Color3.fromRGB(30, 27, 43)
transFrame.Visible = false
transFrame.Active = true
transFrame.Draggable = true
createCorner(transFrame, 18)
createGradient(transFrame)
createStroke(transFrame, 2, Color3.fromRGB(108, 158, 254))

local transTitle = Instance.new("TextLabel")
transTitle.Parent = transFrame
transTitle.Size = UDim2.new(1, 0, 0, 30)
transTitle.BackgroundTransparency = 1
transTitle.Text = "Transparency"
transTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
transTitle.TextSize = 16
transTitle.Font = Enum.Font.GothamBold

local backBtn = Instance.new("TextButton")
backBtn.Parent = transFrame
backBtn.Size = UDim2.new(0, 24, 0, 24)
backBtn.Position = UDim2.new(0, 8, 0, 8)
backBtn.Text = "←"
backBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
backBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
backBtn.TextSize = 16
backBtn.Font = Enum.Font.GothamBold
createCorner(backBtn, 8)
createStroke(backBtn, 1.5)

local transScrollFrame = Instance.new("ScrollingFrame")
transScrollFrame.Parent = transFrame
transScrollFrame.Size = UDim2.new(1, -10, 1, -60)
transScrollFrame.Position = UDim2.new(0, 5, 0, 35)
transScrollFrame.BackgroundTransparency = 1
transScrollFrame.ScrollBarThickness = 8
transScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(108, 158, 254)
transScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 150)

local opacityLabel = Instance.new("TextLabel")
opacityLabel.Parent = transScrollFrame
opacityLabel.Size = UDim2.new(1, 0, 0, 25)
opacityLabel.Position = UDim2.new(0, 10, 0, 10)
opacityLabel.BackgroundTransparency = 1
opacityLabel.Text = "Opacity: 100%"
opacityLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
opacityLabel.TextSize = 16
opacityLabel.Font = Enum.Font.GothamBold

local opacityUpBtn = Instance.new("TextButton")
opacityUpBtn.Parent = transScrollFrame
opacityUpBtn.Size = UDim2.new(0, 85, 0, 30)
opacityUpBtn.Position = UDim2.new(0, 10, 0, 40)
opacityUpBtn.Text = "+ Up"
opacityUpBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 100)
opacityUpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
opacityUpBtn.TextSize = 14
opacityUpBtn.Font = Enum.Font.GothamBold
createCorner(opacityUpBtn, 10)
createStroke(opacityUpBtn, 2)

local opacityDownBtn = Instance.new("TextButton")
opacityDownBtn.Parent = transScrollFrame
opacityDownBtn.Size = UDim2.new(0, 85, 0, 30)
opacityDownBtn.Position = UDim2.new(0, 105, 0, 40)
opacityDownBtn.Text = "- Down"
opacityDownBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
opacityDownBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
opacityDownBtn.TextSize = 14
opacityDownBtn.Font = Enum.Font.GothamBold
createCorner(opacityDownBtn, 10)
createStroke(opacityDownBtn, 2)

local function label(parent, text, y, size)
	local l = Instance.new("TextLabel")
	l.Parent = parent
	l.Size = UDim2.new(0.45, 0, 0, 18)
	l.Position = UDim2.new(0, 10, 0, y)
	l.BackgroundTransparency = 1
	l.TextColor3 = Color3.fromRGB(200, 200, 210)
	l.Text = text
	l.TextSize = size or 13
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Font = Enum.Font.Gotham
	return l
end

local function btn_small(parent, text, x, y)
	local b = Instance.new("TextButton")
	b.Parent = parent
	b.Size = UDim2.new(0, 85, 0, 20)
	b.Position = UDim2.new(0, x, 0, y)
	b.Text = text
	b.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.TextSize = 11
	b.Font = Enum.Font.GothamSemibold
	createCorner(b, 8)
	createStroke(b, 1.5)
	table.insert(smallButtons, b)
	return b
end

local function createToggleBtn(parent, text, posY, width)
	local btn = Instance.new("TextButton")
	btn.Parent = parent
	btn.Size = UDim2.new(0, width or 85, 0, 26)
	btn.Position = UDim2.new(0, 10, 0, posY)
	btn.Text = text
	btn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 10
	btn.Font = Enum.Font.GothamBold
	createCorner(btn, 10)
	createStroke(btn, 2)
	return btn
end

local bodyToggle = createToggleBtn(scrollFrame, "BODY OFF", 5, 180)
local bodySizeLabel = label(scrollFrame, "Body: " .. _G.BodySize, 35, 13)
local bodyTransLabel = label(scrollFrame, "Trans: " .. string.format("%.1f", _G.BodyTransparency), 35, 13)
bodyTransLabel.Position = UDim2.new(0.55, 0, 0, 35)
local bPlus = btn_small(scrollFrame, "Size +", 10, 58)
local bMinus = btn_small(scrollFrame, "Size −", 100, 58)
local btPlus = btn_small(scrollFrame, "Trans +", 10, 83)
local btMinus = btn_small(scrollFrame, "Trans −", 100, 83)

local headToggle = createToggleBtn(scrollFrame, "HEAD OFF", 115, 180)
local headSizeLabel = label(scrollFrame, "Head: " .. _G.HeadSize, 145, 13)
local headTransLabel = label(scrollFrame, "Trans: " .. string.format("%.1f", _G.HeadTransparency), 145, 13)
headTransLabel.Position = UDim2.new(0.55, 0, 0, 145)
local hPlus = btn_small(scrollFrame, "Size +", 10, 167)
local hMinus = btn_small(scrollFrame, "Size −", 100, 167)
local htPlus = btn_small(scrollFrame, "Trans +", 10, 192)
local htMinus = btn_small(scrollFrame, "Trans −", 100, 192)

local aimbotToggle = createToggleBtn(scrollFrame, "AIMBOT OFF", 225, 85)
local espToggle = createToggleBtn(scrollFrame, "ESP OFF", 225, 85)
espToggle.Position = UDim2.new(0, 100, 0, 225)

local noclipToggle = createToggleBtn(scrollFrame, "NOCLIP OFF", 265, 85)
noclipToggle.Position = UDim2.new(0, 10, 0, 265)

local function showPage(pageName)
	for name, frame in pairs(pages) do
		frame.Visible = (name == pageName)
	end
	currentPage = pageName
end

sunBtn.MouseButton1Click:Connect(function() showPage("transparency") end)
backBtn.MouseButton1Click:Connect(function() showPage("main") end)

mini.MouseButton1Click:Connect(function()
	for _, frame in pairs(pages) do frame.Visible = false end
	icon.Visible = true
end)

icon.MouseButton1Click:Connect(function()
	icon.Visible = false
	showPage("main")
end)

local function updateESPTransparency()
	local t = math.clamp(_G.GuiTransparency + 0.3, 0, 0.95)
	for _, data in pairs(ESPFolder) do
		if data.box then data.box.Transparency = t end
		if data.nameLabel then data.nameLabel.TextTransparency = t end
	end
end

local function updateOpacityLabel()
	local percent = math.floor((1 - _G.GuiTransparency) * 100)
	opacityLabel.Text = "Opacity: " .. percent .. "%"
end

local function applyGuiTransparency()
	local t = math.clamp(_G.GuiTransparency, 0, 0.85)
	mainFrame.BackgroundTransparency = t * 0.35
	title.TextTransparency = t * 0.35
	sunBtn.TextTransparency = t * 0.35
	sunBtn.BackgroundTransparency = 0.25
	mini.TextTransparency = t * 0.35
	close.TextTransparency = t * 0.35

	transFrame.BackgroundTransparency = t
	transTitle.TextTransparency = t
	opacityLabel.TextTransparency = t
	opacityUpBtn.BackgroundTransparency = t * 0.6
	opacityUpBtn.TextTransparency = t * 0.6
	opacityDownBtn.BackgroundTransparency = t * 0.6
	opacityDownBtn.TextTransparency = t * 0.6
	backBtn.TextTransparency = t * 0.5

	for _, b in ipairs(smallButtons) do
		b.BackgroundTransparency = math.clamp(0.25 + t * 0.5, 0.25, 0.85)
		b.TextTransparency = t * 0.35
	end

	for _, lbl in ipairs({bodySizeLabel, bodyTransLabel, headSizeLabel, headTransLabel}) do
		lbl.TextTransparency = t * 0.35
	end
	for _, btn in ipairs({bodyToggle, headToggle, aimbotToggle, espToggle, noclipToggle}) do
		btn.TextTransparency = t * 0.35
	end

	updateESPTransparency()
end

opacityUpBtn.MouseButton1Click:Connect(function()
	_G.GuiTransparency = math.max(0, _G.GuiTransparency - 0.1)
	applyGuiTransparency()
	updateOpacityLabel()
end)

opacityDownBtn.MouseButton1Click:Connect(function()
	_G.GuiTransparency = math.min(0.85, _G.GuiTransparency + 0.1)
	applyGuiTransparency()
	updateOpacityLabel()
end)

local NoClipConnection, ESPConnection, AimbotConnection

local function setCharacterCollision(character, state)
	if not character then return end
	for _, part in ipairs(character:GetDescendants()) do
		if part:IsA("BasePart") then
			part.CanCollide = state
		end
	end
end

noclipToggle.MouseButton1Click:Connect(function()
	_G.NoClipEnabled = not _G.NoClipEnabled
	noclipToggle.Text = _G.NoClipEnabled and "NOCLIP ON" or "NOCLIP OFF"
	noclipToggle.BackgroundColor3 = _G.NoClipEnabled and Color3.fromRGB(50, 200, 100) or Color3.fromRGB(220, 50, 50)

	if NoClipConnection then
		NoClipConnection:Disconnect()
		NoClipConnection = nil
	end

	if _G.NoClipEnabled then
		NoClipConnection = RunService.Stepped:Connect(function()
			if _G.NoClipEnabled and LocalPlayer.Character then
				setCharacterCollision(LocalPlayer.Character, false)
			end
		end)
	else
		setCharacterCollision(LocalPlayer.Character, true)
	end
end)

local function removeESP(target)
	local data = ESPFolder[target]
	if data then
		pcall(function()
			if data.box then data.box:Destroy() end
			if data.name then data.name:Destroy() end
		end)
		ESPFolder[target] = nil
	end
end

local function clearAllESP()
	for target in pairs(ESPFolder) do
		removeESP(target)
	end
end

local function createBoxESP(character)
	if ESPFolder[character] then return end
	local hrp = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
	if not hrp or not hrp:IsA("BasePart") then return end

	local box = Instance.new("BoxHandleAdornment")
	box.Name = "BoxESP"
	box.Adornee = hrp
	box.Size = hrp.Size + Vector3.new(0.5, 3, 0.5)
	box.Color3 = Color3.fromRGB(0, 255, 0)
	box.Transparency = math.clamp(_G.GuiTransparency + 0.3, 0, 0.95)
	box.AlwaysOnTop = true
	box.ZIndex = 10
	box.Parent = hrp

	local nameTag = Instance.new("BillboardGui")
	nameTag.Name = "NameESP"
	nameTag.Adornee = hrp
	nameTag.Size = UDim2.new(0, 90, 0, 18)
	nameTag.StudsOffset = Vector3.new(0, 4, 0)
	nameTag.AlwaysOnTop = true
	nameTag.Parent = hrp

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Parent = nameTag
	nameLabel.Size = UDim2.new(1, 0, 1, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = character.Name
	nameLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
	nameLabel.TextTransparency = box.Transparency
	nameLabel.TextSize = 12
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.TextStrokeTransparency = 0
	nameLabel.TextStrokeColor3 = Color3.new(0, 0, 0)

	ESPFolder[character] = {box = box, name = nameTag, nameLabel = nameLabel}
end

espToggle.MouseButton1Click:Connect(function()
	_G.ESPMobsEnabled = not _G.ESPMobsEnabled
	espToggle.Text = _G.ESPMobsEnabled and "ESP ON" or "ESP OFF"
	espToggle.BackgroundColor3 = _G.ESPMobsEnabled and Color3.fromRGB(50, 200, 100) or Color3.fromRGB(220, 50, 50)
	if not _G.ESPMobsEnabled then
		clearAllESP()
	end
end)

local espFrameCounter = 0
ESPConnection = RunService.Heartbeat:Connect(function()
	if not _G.ESPMobsEnabled then
		if next(ESPFolder) then clearAllESP() end
		return
	end
	espFrameCounter += 1
	if espFrameCounter < 3 then return end
	espFrameCounter = 0

	local activeSet = {}
	for _, model in ipairs(cachedMobs) do
		if model.Parent and isEnemyMob(model) then
			activeSet[model] = true
			if not ESPFolder[model] then
				createBoxESP(model)
			end
		end
	end
	for target in pairs(ESPFolder) do
		if not activeSet[target] then
			removeESP(target)
		end
	end
end)

aimbotToggle.MouseButton1Click:Connect(function()
	_G.AimbotEnabled = not _G.AimbotEnabled
	aimbotToggle.Text = _G.AimbotEnabled and "AIMBOT ON" or "AIMBOT OFF"
	aimbotToggle.BackgroundColor3 = _G.AimbotEnabled and Color3.fromRGB(50, 200, 100) or Color3.fromRGB(220, 50, 50)

	if AimbotConnection then
		AimbotConnection:Disconnect()
		AimbotConnection = nil
	end

	if _G.AimbotEnabled then
		AimbotConnection = RunService.RenderStepped:Connect(function()
			if not _G.AimbotEnabled or not camera then return end
			local targetPart = nil
			local closestDist = _G.AimbotFOV
			local camCenter = Vector2.new(camera.ViewportSize.X * 0.5, camera.ViewportSize.Y * 0.5)

			for _, model in ipairs(cachedMobs) do
				if model.Parent and isEnemyMob(model) then
					local part = model:FindFirstChild(_G.AimbotPart) or model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart")
					if part and part:IsA("BasePart") then
						local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
						if onScreen and screenPos.Z > 0 then
							local dist = (Vector2.new(screenPos.X, screenPos.Y) - camCenter).Magnitude
							if dist < closestDist then
								closestDist = dist
								targetPart = part
							end
						end
					end
				end
			end

			if targetPart then
				local desired = CFrame.lookAt(camera.CFrame.Position, targetPart.Position)
				camera.CFrame = camera.CFrame:Lerp(desired, math.clamp(_G.AimbotSmoothness, 0.05, 1))
			end
		end)
	end
end)

bodyToggle.MouseButton1Click:Connect(function()
	_G.BodyEnabled = not _G.BodyEnabled
	bodyToggle.Text = _G.BodyEnabled and "BODY ON" or "BODY OFF"
	bodyToggle.BackgroundColor3 = _G.BodyEnabled and Color3.fromRGB(50, 200, 100) or Color3.fromRGB(220, 50, 50)
end)

headToggle.MouseButton1Click:Connect(function()
	_G.HeadEnabled = not _G.HeadEnabled
	headToggle.Text = _G.HeadEnabled and "HEAD ON" or "HEAD OFF"
	headToggle.BackgroundColor3 = _G.HeadEnabled and Color3.fromRGB(50, 200, 100) or Color3.fromRGB(220, 50, 50)
end)

bPlus.MouseButton1Click:Connect(function()
	_G.BodySize = math.clamp(_G.BodySize + 5, 5, 40)
	bodySizeLabel.Text = "Body: " .. _G.BodySize
end)
bMinus.MouseButton1Click:Connect(function()
	_G.BodySize = math.clamp(_G.BodySize - 5, 5, 40)
	bodySizeLabel.Text = "Body: " .. _G.BodySize
end)
btPlus.MouseButton1Click:Connect(function()
	_G.BodyTransparency = math.clamp(_G.BodyTransparency + 0.1, 0.1, 0.9)
	bodyTransLabel.Text = "Trans: " .. string.format("%.1f", _G.BodyTransparency)
end)
btMinus.MouseButton1Click:Connect(function()
	_G.BodyTransparency = math.clamp(_G.BodyTransparency - 0.1, 0.1, 0.9)
	bodyTransLabel.Text = "Trans: " .. string.format("%.1f", _G.BodyTransparency)
end)

hPlus.MouseButton1Click:Connect(function()
	_G.HeadSize = math.clamp(_G.HeadSize + 5, 5, 40)
	headSizeLabel.Text = "Head: " .. _G.HeadSize
end)
hMinus.MouseButton1Click:Connect(function()
	_G.HeadSize = math.clamp(_G.HeadSize - 5, 5, 40)
	headSizeLabel.Text = "Head: " .. _G.HeadSize
end)
htPlus.MouseButton1Click:Connect(function()
	_G.HeadTransparency = math.clamp(_G.HeadTransparency + 0.1, 0.1, 0.9)
	headTransLabel.Text = "Trans: " .. string.format("%.1f", _G.HeadTransparency)
end)
htMinus.MouseButton1Click:Connect(function()
	_G.HeadTransparency = math.clamp(_G.HeadTransparency - 0.1, 0.1, 0.9)
	headTransLabel.Text = "Trans: " .. string.format("%.1f", _G.HeadTransparency)
end)

local function recordOriginal(part)
	if part and part:IsA("BasePart") and not ModifiedParts[part] then
		ModifiedParts[part] = {
			Size = part.Size,
			Transparency = part.Transparency,
			Material = part.Material,
			CanCollide = part.CanCollide,
		}
	end
end

local function restorePart(part)
	local orig = ModifiedParts[part]
	if orig and part and part.Parent then
		pcall(function()
			part.Size = orig.Size
			part.Transparency = orig.Transparency
			part.Material = orig.Material
			part.CanCollide = orig.CanCollide
		end)
	end
	ModifiedParts[part] = nil
end

local function process(v)
	local humanoid = v:FindFirstChildOfClass("Humanoid")
	local hrp = v:FindFirstChild("HumanoidRootPart")
	local head = v:FindFirstChild("Head")

	if not humanoid or humanoid.Health <= 0 then
		if hrp then restorePart(hrp) end
		if head then restorePart(head) end
		return
	end

	if hrp and hrp:IsA("BasePart") then
		if _G.BodyEnabled then
			recordOriginal(hrp)
			hrp.Size = Vector3.new(_G.BodySize, _G.BodySize, _G.BodySize)
			hrp.Transparency = _G.BodyTransparency
			hrp.Material = Enum.Material.Neon
			hrp.CanCollide = false
		else
			restorePart(hrp)
		end
	end

	if head and head:IsA("BasePart") then
		if _G.HeadEnabled then
			recordOriginal(head)
			head.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
			head.Transparency = _G.HeadTransparency
			head.Material = Enum.Material.Neon
			head.CanCollide = false
		else
			restorePart(head)
		end
	end
end

-- ==================== CACHED PROCESS LOOP ====================
updateCache()
task.spawn(function()
	while _G.Running do
		if os.clock() - lastCacheUpdate > CACHE_INTERVAL then
			updateCache()
		end

		for i = #cachedMobs, 1, -1 do
			local v = cachedMobs[i]
			if v and v.Parent and isEnemyMob(v) then
				pcall(process, v)
			else
				table.remove(cachedMobs, i)
			end
		end
		task.wait(0.35)
	end
end)
-- ==============================================================

close.MouseButton1Click:Connect(function()
	_G.Running = false
	_G.AimbotEnabled = false
	_G.ESPMobsEnabled = false
	_G.NoClipEnabled = false

	for part in pairs(ModifiedParts) do
		restorePart(part)
	end
	clearAllESP()

	if NoClipConnection then NoClipConnection:Disconnect() end
	if ESPConnection then ESPConnection:Disconnect() end
	if AimbotConnection then AimbotConnection:Disconnect() end
	setCharacterCollision(LocalPlayer.Character, true)
	gui:Destroy()
end)

applyGuiTransparency()
updateOpacityLabel()
