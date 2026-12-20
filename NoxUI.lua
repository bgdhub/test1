--[[
    Bgd HUB UI  -  thay the thu vien UI cu, giu nguyen API:
    lib.CreateMain / Main.CreatePage / Page.CreateSection /
    Section.CreateToggle | CreateButton | CreateDropdown | CreateSlider |
    CreateBox | CreateLabel | CreateBind  +  lib.CreateNoti, lib.Options
    + Tab Dashboard (xem han su dung key) tu dong them neu co getgenv().NoxLicense
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

------------------------------------------------------------------ theme
local C = {
	Bg = Color3.fromRGB(14, 13, 20),
	Side = Color3.fromRGB(17, 16, 24),
	Card = Color3.fromRGB(24, 22, 33),
	Card2 = Color3.fromRGB(31, 28, 43),
	Stroke = Color3.fromRGB(46, 41, 66),
	Text = Color3.fromRGB(240, 238, 250),
	Sub = Color3.fromRGB(150, 145, 172),
	Accent = Color3.fromRGB(150, 85, 245),
	Accent2 = Color3.fromRGB(104, 58, 205),
	Good = Color3.fromRGB(90, 220, 150),
	Bad = Color3.fromRGB(255, 95, 110),
	Warn = Color3.fromRGB(255, 190, 80),
}

local LIQUID = TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local SOFT = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local FAST = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function tween(obj, info, props)
	local t = TweenService:Create(obj, info, props)
	t:Play()
	return t
end

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do
		o[k] = v
	end
	if parent then
		o.Parent = parent
	end
	return o
end

local function corner(p, r)
	return new("UICorner", { CornerRadius = UDim.new(0, r) }, p)
end

local function stroke(p, col, th, tr)
	return new("UIStroke", {
		Color = col or C.Stroke,
		Thickness = th or 1,
		Transparency = tr or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, p)
end

local function pad(p, l, t, r, b)
	return new("UIPadding", {
		PaddingLeft = UDim.new(0, l or 0),
		PaddingTop = UDim.new(0, t or 0),
		PaddingRight = UDim.new(0, r or 0),
		PaddingBottom = UDim.new(0, b or 0),
	}, p)
end

local function text(parent, props)
	local d = {
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextColor3 = C.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = "",
	}
	for k, v in pairs(props or {}) do
		d[k] = v
	end
	return new("TextLabel", d, parent)
end

local function gradient(p, a, b, rot)
	return new("UIGradient", {
		Color = ColorSequence.new(a, b),
		Rotation = rot or 0,
	}, p)
end

local function safe(fn, ...)
	if type(fn) ~= "function" then
		return
	end
	local ok, err = pcall(fn, ...)
	if not ok then
		warn("[NoxUI] callback error:", err)
	end
end

local function spawnSafe(fn, ...)
	local args = { ... }
	task.spawn(function()
		safe(fn, unpack(args))
	end)
end

local function protect(gui)
	local parent = CoreGui
	pcall(function()
		if gethui then
			parent = gethui()
		elseif syn and syn.protect_gui then
			syn.protect_gui(gui)
		end
	end)
	gui.Parent = parent
end

------------------------------------------------------------------ lib
local Lib = {}
Lib.Options = {}
Lib.Version = "1.0"

if getgenv and getgenv().NoxUIInstance then
	pcall(function()
		getgenv().NoxUIInstance:Destroy()
	end)
end

local Gui = new("ScreenGui", {
	Name = "NoxHubGUI",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
})
protect(Gui)
if getgenv then
	getgenv().NoxUIInstance = Gui
end

------------------------------------------------------------------ notifications
local NotiHolder = new("Frame", {
	Name = "Notis",
	BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -18, 1, -18),
	Size = UDim2.new(0, 300, 1, -36),
	ZIndex = 50,
}, Gui)
new("UIListLayout", {
	SortOrder = Enum.SortOrder.LayoutOrder,
	VerticalAlignment = Enum.VerticalAlignment.Bottom,
	Padding = UDim.new(0, 8),
}, NotiHolder)

function Lib.CreateNoti(o)
	o = o or {}
	local slot = new("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		ClipsDescendants = false,
	}, NotiHolder)
	local card = new("Frame", {
		BackgroundColor3 = C.Card,
		Size = UDim2.new(1, 0, 1, 0),
		Position = UDim2.new(1.2, 0, 0, 0),
		BorderSizePixel = 0,
	}, slot)
	corner(card, 12)
	stroke(card, C.Accent, 1, 0.55)
	local bar = new("Frame", {
		BackgroundColor3 = C.Accent,
		Size = UDim2.new(0, 3, 1, -20),
		Position = UDim2.new(0, 10, 0, 10),
		BorderSizePixel = 0,
	}, card)
	corner(bar, 2)
	text(card, {
		Text = tostring(o.Title or "Bgd Hub"),
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		Position = UDim2.new(0, 24, 0, 9),
		Size = UDim2.new(1, -34, 0, 16),
	})
	local desc = text(card, {
		Text = tostring(o.Desc or o.Content or ""),
		TextColor3 = C.Sub,
		TextSize = 12,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		Position = UDim2.new(0, 24, 0, 27),
		Size = UDim2.new(1, -34, 1, -34),
	})
	local lines = math.max(1, math.ceil(#desc.Text / 44))
	local h = 40 + lines * 14
	tween(slot, LIQUID, { Size = UDim2.new(1, 0, 0, h) })
	tween(card, LIQUID, { Position = UDim2.new(0, 0, 0, 0) })
	local t = tonumber(o.ShowTime) or 4
	task.delay(t, function()
		tween(card, SOFT, { Position = UDim2.new(1.2, 0, 0, 0) })
		task.wait(0.25)
		tween(slot, SOFT, { Size = UDim2.new(1, 0, 0, 0) })
		task.wait(0.3)
		slot:Destroy()
	end)
end

------------------------------------------------------------------ helpers for time
local function fmtDuration(sec)
	if sec < 0 then
		sec = 0
	end
	local d = math.floor(sec / 86400)
	local h = math.floor(sec % 86400 / 3600)
	local m = math.floor(sec % 3600 / 60)
	local s = math.floor(sec % 60)
	if d > 0 then
		return string.format("%dd %02dh %02dm %02ds", d, h, m, s)
	end
	return string.format("%02dh %02dm %02ds", h, m, s)
end

local function fmtDate(ts)
	if not ts or ts <= 0 then
		return "Vinh vien"
	end
	return os.date("!%d/%m/%Y %H:%M UTC", ts)
end

------------------------------------------------------------------ main
local PAGE_GROUPS = {
	{ "GENERAL", { "Dashboard", "Status And Server", "LocalPlayer", "Shop", "Setting" } },
	{ "FARM", { "Setting Farm", "Hold and Select Skill", "Farming", "Stack Farming", "Farming Other" } },
	{ "EVENTS", { "Sea Event", "Volcano Event", "Fruit and Raid, Dungeon", "Upgrade Race", "Get and Upgrade Items" } },
	{ "TOOLS", { "ESP", "PVP", "Tab Webhook" } },
}
local PAGE_ICON = {
	["Dashboard"] = "⌂", ["Status And Server"] = "◉", ["LocalPlayer"] = "☺", ["Shop"] = "✦", ["Setting"] = "⚙",
	["Setting Farm"] = "⚒", ["Hold and Select Skill"] = "✧", ["Farming"] = "✿", ["Stack Farming"] = "☰",
	["Farming Other"] = "❖", ["Sea Event"] = "⚓", ["Volcano Event"] = "▲", ["Fruit and Raid, Dungeon"] = "⚔",
	["Upgrade Race"] = "↟", ["Get and Upgrade Items"] = "✚", ["ESP"] = "◎", ["PVP"] = "✖", ["Tab Webhook"] = "✉",
}

local function groupOf(name)
	for _, g in ipairs(PAGE_GROUPS) do
		for _, n in ipairs(g[2]) do
			if n == name then
				return g[1]
			end
		end
	end
	return "OTHER"
end

function Lib.CreateMain(cfg)
	cfg = cfg or {}
	local Main = {}
	local Title = tostring(cfg.Title or "Bgd Hub")
	local Sub = tostring(cfg.Desc or "")
	Sub = Sub:gsub("^%s*%-%s*", ""):gsub("%s*%(NoKey%)%s*$", "")

	local W, H = 860, 520
	local toggleKey = Enum.KeyCode.RightControl

	-- window root (scale so it fits small screens)
	local Root = new("Frame", {
		Name = "Root",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, W, 0, H),
	}, Gui)
	local Scale = new("UIScale", { Scale = 0.6 }, Root)
	local function fitScale()
		local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		return math.clamp(math.min((vp.X - 40) / W, (vp.Y - 40) / H), 0.5, 1)
	end

	local Win = new("CanvasGroup", {
		Name = "Window",
		BackgroundColor3 = C.Bg,
		Size = UDim2.new(1, 0, 1, 0),
		GroupTransparency = 1,
		BorderSizePixel = 0,
	}, Root)
	corner(Win, 16)
	stroke(Win, C.Stroke, 1, 0.1)

	-- sidebar
	local Side = new("Frame", {
		BackgroundColor3 = C.Side,
		Size = UDim2.new(0, 208, 1, 0),
		BorderSizePixel = 0,
	}, Win)
	new("Frame", {
		BackgroundColor3 = C.Stroke,
		Size = UDim2.new(0, 1, 1, 0),
		Position = UDim2.new(1, -1, 0, 0),
		BorderSizePixel = 0,
	}, Side)

	local Logo = new("Frame", {
		BackgroundColor3 = C.Accent,
		Size = UDim2.new(0, 38, 0, 38),
		Position = UDim2.new(0, 18, 0, 16),
		BorderSizePixel = 0,
	}, Side)
	corner(Logo, 19)
	gradient(Logo, Color3.fromRGB(190, 120, 255), Color3.fromRGB(88, 50, 190), 45)
	text(Logo, {
		Text = "N",
		Font = Enum.Font.GothamBlack,
		TextSize = 21,
		TextXAlignment = Enum.TextXAlignment.Center,
		Size = UDim2.new(1, 0, 1, 0),
	})
	local LogoGlow = stroke(Logo, C.Accent, 2, 0.4)
	text(Side, {
		Text = Title:upper(),
		Font = Enum.Font.GothamBlack,
		TextSize = 17,
		Position = UDim2.new(0, 64, 0, 16),
		Size = UDim2.new(1, -72, 0, 20),
	})
	text(Side, {
		Text = Sub,
		TextColor3 = C.Sub,
		TextSize = 12,
		Position = UDim2.new(0, 64, 0, 36),
		Size = UDim2.new(1, -72, 0, 16),
	})

	-- search
	local SearchBox = new("Frame", {
		BackgroundColor3 = C.Card,
		Position = UDim2.new(0, 12, 0, 68),
		Size = UDim2.new(1, -24, 0, 34),
		BorderSizePixel = 0,
	}, Side)
	corner(SearchBox, 9)
	stroke(SearchBox, C.Stroke, 1, 0.2)
	text(SearchBox, {
		Text = "⌕",
		TextSize = 16,
		TextColor3 = C.Sub,
		Position = UDim2.new(0, 10, 0, 0),
		Size = UDim2.new(0, 18, 1, 0),
	})
	local Search = new("TextBox", {
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		PlaceholderText = "Search tabs...",
		PlaceholderColor3 = C.Sub,
		Text = "",
		TextColor3 = C.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		Position = UDim2.new(0, 32, 0, 0),
		Size = UDim2.new(1, -40, 1, 0),
	}, SearchBox)

	local TabScroll = new("ScrollingFrame", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, 112),
		Size = UDim2.new(1, 0, 1, -158),
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = C.Accent,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, Side)
	pad(TabScroll, 10, 0, 10, 8)
	local TabHolder = new("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 2,
	}, TabScroll)
	new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) }, TabHolder)

	-- liquid blob behind active tab
	local Blob = new("Frame", {
		Name = "Blob",
		BackgroundColor3 = C.Accent2,
		Size = UDim2.new(1, 0, 0, 38),
		Position = UDim2.new(0, 0, 0, 0),
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		ZIndex = 1,
		Visible = false,
	}, TabScroll)
	corner(Blob, 10)
	gradient(Blob, Color3.fromRGB(140, 80, 235), Color3.fromRGB(72, 42, 150), 0)
	stroke(Blob, C.Accent, 1, 0.5)

	-- footer of sidebar
	local SideFoot = new("Frame", {
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 44),
	}, Side)
	new("Frame", {
		BackgroundColor3 = C.Stroke,
		Size = UDim2.new(1, -24, 0, 1),
		Position = UDim2.new(0, 12, 0, 0),
		BorderSizePixel = 0,
	}, SideFoot)
	local av = new("Frame", {
		BackgroundColor3 = C.Card2,
		Position = UDim2.new(0, 14, 0, 9),
		Size = UDim2.new(0, 28, 0, 28),
		BorderSizePixel = 0,
	}, SideFoot)
	corner(av, 14)
	text(av, {
		Text = string.upper(string.sub(LocalPlayer and LocalPlayer.Name or "N", 1, 1)),
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Center,
		Size = UDim2.new(1, 0, 1, 0),
	})
	text(SideFoot, {
		Text = LocalPlayer and LocalPlayer.Name or "Player",
		TextSize = 12,
		Position = UDim2.new(0, 50, 0, 7),
		Size = UDim2.new(1, -60, 0, 16),
	})
	local FootLic = text(SideFoot, {
		Text = "Preview mode",
		TextSize = 11,
		TextColor3 = C.Sub,
		Position = UDim2.new(0, 50, 0, 22),
		Size = UDim2.new(1, -60, 0, 14),
	})

	-- right side
	local Right = new("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 208, 0, 0),
		Size = UDim2.new(1, -208, 1, 0),
	}, Win)

	local TopBar = new("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 40),
	}, Right)
	local Crumb = text(TopBar, {
		Text = "",
		RichText = true,
		TextSize = 12,
		Position = UDim2.new(0, 26, 0, 0),
		Size = UDim2.new(0.5, 0, 1, 0),
	})
	local btnClose = new("TextButton", {
		BackgroundTransparency = 1,
		Text = "✕",
		Font = Enum.Font.GothamMedium,
		TextSize = 14,
		TextColor3 = C.Sub,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -16, 0.5, 0),
		Size = UDim2.new(0, 26, 0, 26),
		AutoButtonColor = false,
	}, TopBar)
	local btnMin = new("TextButton", {
		BackgroundTransparency = 1,
		Text = "—",
		Font = Enum.Font.GothamMedium,
		TextSize = 14,
		TextColor3 = C.Sub,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -44, 0.5, 0),
		Size = UDim2.new(0, 26, 0, 26),
		AutoButtonColor = false,
	}, TopBar)
	local btnKey = new("TextButton", {
		BackgroundTransparency = 1,
		Text = "Key Loader ↗",
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextColor3 = Color3.fromRGB(190, 150, 255),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -78, 0.5, 0),
		Size = UDim2.new(0, 92, 0, 26),
		AutoButtonColor = false,
	}, TopBar)
	for _, b in ipairs({ btnClose, btnMin }) do
		b.MouseEnter:Connect(function()
			tween(b, FAST, { TextColor3 = C.Text })
		end)
		b.MouseLeave:Connect(function()
			tween(b, FAST, { TextColor3 = C.Sub })
		end)
	end

	-- banner
	local Banner = new("Frame", {
		BackgroundColor3 = Color3.fromRGB(34, 20, 62),
		Position = UDim2.new(0, 24, 0, 46),
		Size = UDim2.new(1, -48, 0, 104),
		ClipsDescendants = true,
		BorderSizePixel = 0,
	}, Right)
	corner(Banner, 14)
	stroke(Banner, C.Accent, 1, 0.45)
	local bgGrad = gradient(Banner, Color3.fromRGB(58, 30, 104), Color3.fromRGB(21, 13, 40), 20)

	-- stars
	local stars = {}
	for i = 1, 22 do
		local s = new("Frame", {
			BackgroundColor3 = Color3.new(1, 1, 1),
			Size = UDim2.new(0, i % 4 == 0 and 3 or 2, 0, i % 4 == 0 and 3 or 2),
			Position = UDim2.new(math.random(), 0, math.random() * 0.6, 0),
			BackgroundTransparency = 0.5,
			BorderSizePixel = 0,
			ZIndex = 2,
		}, Banner)
		corner(s, 2)
		stars[i] = { f = s, p = math.random() * 6.28, sp = 0.8 + math.random() * 1.6 }
	end
	-- moon + glow
	local moonGlow = new("Frame", {
		BackgroundColor3 = Color3.fromRGB(190, 150, 255),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.78, 0, 0.3, 0),
		Size = UDim2.new(0, 64, 0, 64),
		BackgroundTransparency = 0.8,
		BorderSizePixel = 0,
		ZIndex = 2,
	}, Banner)
	corner(moonGlow, 32)
	local moon = new("Frame", {
		BackgroundColor3 = Color3.fromRGB(246, 232, 255),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 34, 0, 34),
		BorderSizePixel = 0,
		ZIndex = 3,
	}, moonGlow)
	corner(moon, 17)
	-- mountain layers (rotated squares act as peaks)
	local layers = {}
	local layerCfg = {
		{ col = Color3.fromRGB(70, 38, 128), y = 0.62, size = 74, n = 7, tr = 0.15 },
		{ col = Color3.fromRGB(44, 24, 84), y = 0.78, size = 62, n = 9, tr = 0.05 },
		{ col = Color3.fromRGB(24, 14, 46), y = 0.94, size = 52, n = 11, tr = 0 },
	}
	for li, lc in ipairs(layerCfg) do
		local holder = new("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1.3, 0, 1, 0),
			Position = UDim2.new(-0.15, 0, 0, 0),
			ZIndex = 3 + li,
		}, Banner)
		for i = 1, lc.n do
			local sz = lc.size * (0.7 + ((i * 37 + li * 11) % 10) / 16)
			local peak = new("Frame", {
				BackgroundColor3 = lc.col,
				BackgroundTransparency = lc.tr,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Rotation = 45,
				Size = UDim2.new(0, sz, 0, sz),
				Position = UDim2.new((i - 0.5) / lc.n, 0, lc.y, 0),
				BorderSizePixel = 0,
				ZIndex = 3 + li,
			}, holder)
		end
		layers[li] = { f = holder, amp = 5 + li * 4, sp = 0.25 + li * 0.1 }
	end
	text(Banner, {
		Text = Title:upper() .. "  /  GENERAL",
		RichText = false,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = Color3.fromRGB(225, 215, 250),
		Position = UDim2.new(0, 20, 0, 22),
		Size = UDim2.new(0.6, 0, 0, 14),
		ZIndex = 12,
	})
	local BannerKicker = Banner:FindFirstChildWhichIsA("TextLabel", false)
	local BannerTitle = text(Banner, {
		Text = "Dashboard",
		Font = Enum.Font.GothamBlack,
		TextSize = 28,
		Position = UDim2.new(0, 20, 0, 38),
		Size = UDim2.new(0.6, 0, 0, 36),
		ZIndex = 12,
	})
	local BannerKickerRef = nil
	for _, ch in ipairs(Banner:GetChildren()) do
		if ch:IsA("TextLabel") and ch ~= BannerTitle and ch.TextSize == 11 then
			BannerKickerRef = ch
		end
	end

	-- banner section-filter dropdown
	local Filter = new("TextButton", {
		BackgroundColor3 = Color3.fromRGB(22, 16, 38),
		BackgroundTransparency = 0.1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -18, 0, 18),
		Size = UDim2.new(0, 160, 0, 36),
		Text = "",
		AutoButtonColor = false,
		ZIndex = 20,
		Visible = false,
	}, Banner)
	corner(Filter, 9)
	stroke(Filter, Color3.fromRGB(200, 170, 255), 1, 0.35)
	local FilterText = text(Filter, {
		Text = "All sections",
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		Position = UDim2.new(0, 12, 0, 0),
		Size = UDim2.new(1, -34, 1, 0),
		ZIndex = 21,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	local FilterArrow = text(Filter, {
		Text = "⌄",
		TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Center,
		Position = UDim2.new(1, -26, 0, -2),
		Size = UDim2.new(0, 20, 1, 0),
		ZIndex = 21,
	})

	-- content area
	local Content = new("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, 160),
		Size = UDim2.new(1, 0, 1, -200),
		ClipsDescendants = true,
	}, Right)

	local Foot = new("Frame", {
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 36),
	}, Right)
	local dot = new("Frame", {
		BackgroundColor3 = C.Accent,
		Position = UDim2.new(0, 26, 0.5, -3),
		Size = UDim2.new(0, 6, 0, 6),
		BorderSizePixel = 0,
	}, Foot)
	corner(dot, 3)
	local FootStatus = text(Foot, {
		Text = "Preview mode",
		TextColor3 = C.Sub,
		TextSize = 12,
		Position = UDim2.new(0, 40, 0, 0),
		Size = UDim2.new(0.5, 0, 1, 0),
	})
	local KeyChip = new("TextButton", {
		BackgroundColor3 = C.Card,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -24, 0.5, 0),
		Size = UDim2.new(0, 84, 0, 24),
		Text = "Right Ctrl",
		Font = Enum.Font.GothamMedium,
		TextSize = 11,
		TextColor3 = C.Sub,
		AutoButtonColor = false,
	}, Foot)
	corner(KeyChip, 6)
	stroke(KeyChip, C.Stroke, 1, 0.1)
	text(Foot, {
		Text = "Toggle menu",
		TextColor3 = C.Sub,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Right,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -118, 0, 0),
		Size = UDim2.new(0, 100, 1, 0),
	})

	-- orb for minimized state
	local Orb = new("TextButton", {
		BackgroundColor3 = C.Accent,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 60, 0.5, 0),
		Size = UDim2.new(0, 0, 0, 0),
		Text = "N",
		Font = Enum.Font.GothamBlack,
		TextSize = 22,
		TextColor3 = C.Text,
		AutoButtonColor = false,
		Visible = false,
		ZIndex = 60,
	}, Gui)
	corner(Orb, 40)
	gradient(Orb, Color3.fromRGB(190, 120, 255), Color3.fromRGB(88, 50, 190), 45)
	stroke(Orb, Color3.fromRGB(210, 170, 255), 2, 0.3)

	---------------------------------------------------------------- window open / close (liquid)
	local isOpen = false
	local busy = false
	local function openWin()
		if busy or isOpen then
			return
		end
		busy = true
		isOpen = true
		Orb.Visible = false
		Root.Visible = true
		Scale.Scale = fitScale() * 0.6
		Win.GroupTransparency = 1
		tween(Win, SOFT, { GroupTransparency = 0 })
		local t = tween(Scale, TweenInfo.new(0.6, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0), { Scale = fitScale() })
		task.delay(0.35, function()
			busy = false
		end)
	end
	local function closeWin(toOrb)
		if busy or not isOpen then
			return
		end
		busy = true
		isOpen = false
		tween(Win, SOFT, { GroupTransparency = 1 })
		tween(Scale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Scale = 0.15 })
		if toOrb then
			Orb.Visible = true
			Orb.Size = UDim2.new(0, 0, 0, 0)
			task.delay(0.2, function()
				tween(Orb, LIQUID, { Size = UDim2.new(0, 56, 0, 56) })
			end)
		end
		task.delay(0.34, function()
			if not isOpen then
				Root.Visible = false
			end
			busy = false
		end)
	end
	local function toggleWin()
		if isOpen then
			closeWin(true)
		else
			openWin()
		end
	end
	Main.Toggle = toggleWin
	Main.Open = openWin
	Main.Close = closeWin

	btnMin.MouseButton1Click:Connect(function()
		closeWin(true)
	end)
	btnClose.MouseButton1Click:Connect(function()
		closeWin(true)
		Lib.CreateNoti({ Title = "Bgd Hub", Desc = "Menu da an. Nhan " .. toggleKey.Name .. " hoac bam vao vien N de mo lai.", ShowTime = 4 })
	end)
	Orb.MouseButton1Click:Connect(openWin)
	KeyChip.MouseButton1Click:Connect(function()
		Lib.CreateNoti({ Title = "Toggle menu", Desc = "Vao Setting > Toggle GUI de doi phim.", ShowTime = 3 })
	end)

	-- drag window
	do
		local dragging, start, startPos
		TopBar.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				start = i.Position
				startPos = Root.Position
			end
		end)
		UserInputService.InputChanged:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - start
				Root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end)
		UserInputService.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end)
		-- drag orb
		local od, os_, op
		Orb.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				od = true
				os_ = i.Position
				op = Orb.Position
			end
		end)
		UserInputService.InputChanged:Connect(function(i)
			if od and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - os_
				if d.Magnitude > 4 then
					Orb.Position = UDim2.new(op.X.Scale, op.X.Offset + d.X, op.Y.Scale, op.Y.Offset + d.Y)
				end
			end
		end)
		UserInputService.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				od = false
			end
		end)
	end

	-- toggle key
	local bindConn
	local function setToggleKey(k)
		toggleKey = k
		KeyChip.Text = (k.Name:gsub("Control", " Ctrl"):gsub("([a-z])([A-Z])", "%1 %2"))
	end
	setToggleKey(toggleKey)
	bindConn = UserInputService.InputBegan:Connect(function(i, gp)
		if i.KeyCode == toggleKey and not UserInputService:GetFocusedTextBox() then
			toggleWin()
		end
	end)
	Main._setToggleKey = setToggleKey

	---------------------------------------------------------------- animated banner loop
	local t0 = tick()
	local loopConn
	loopConn = RunService.RenderStepped:Connect(function()
		if not Gui.Parent then
			loopConn:Disconnect()
			return
		end
		if not isOpen then
			return
		end
		local t = tick() - t0
		for _, s in ipairs(stars) do
			s.f.BackgroundTransparency = 0.25 + 0.6 * (0.5 + 0.5 * math.sin(t * s.sp + s.p))
		end
		moonGlow.BackgroundTransparency = 0.78 + 0.1 * math.sin(t * 1.2)
		moonGlow.Size = UDim2.new(0, 64 + 5 * math.sin(t * 1.2), 0, 64 + 5 * math.sin(t * 1.2))
		bgGrad.Rotation = 20 + 14 * math.sin(t * 0.35)
		LogoGlow.Transparency = 0.45 + 0.3 * math.sin(t * 2)
		for _, l in ipairs(layers) do
			l.f.Position = UDim2.new(-0.15, math.sin(t * l.sp) * l.amp, 0, 0)
		end
	end)

	---------------------------------------------------------------- pages
	local pages = {}
	local current
	local groupHeaders = {}
	local layoutCounter = 0

	local function groupOrderIndex(g)
		for i, v in ipairs(PAGE_GROUPS) do
			if v[1] == g then
				return i
			end
		end
		return #PAGE_GROUPS + 1
	end

	local blobMoving = 0
	local function tabY(btn)
		local kids = {}
		for _, k in ipairs(TabHolder:GetChildren()) do
			if k:IsA("GuiObject") and k.Visible then
				table.insert(kids, k)
			end
		end
		table.sort(kids, function(x, y)
			return x.LayoutOrder < y.LayoutOrder
		end)
		local y = 0
		for _, k in ipairs(kids) do
			if k == btn then
				return y
			end
			y = y + k.Size.Y.Offset + 3
		end
		return nil
	end
	local function moveBlob(btn, instant)
		if not btn or not btn.Parent then
			return
		end
		local targetY = tabY(btn)
		if not targetY then
			Blob.Visible = false
			return
		end
		Blob.Visible = true
		local h = btn.Size.Y.Offset
		if instant then
			blobMoving = blobMoving + 1
			Blob.Position = UDim2.new(0, 0, 0, targetY)
			Blob.Size = UDim2.new(1, 0, 0, h)
			return
		end
		blobMoving = blobMoving + 1
		local id = blobMoving
		local curY = Blob.Position.Y.Offset
		local top = math.min(curY, targetY)
		local bottom = math.max(curY, targetY) + h
		-- stretch like a droplet toward the target, then settle (liquid)
		tween(Blob, TweenInfo.new(0.17, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Position = UDim2.new(0, 0, 0, top),
			Size = UDim2.new(1, 0, 0, bottom - top),
		})
		task.delay(0.15, function()
			if id ~= blobMoving then
				return
			end
			tween(Blob, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
				Position = UDim2.new(0, 0, 0, targetY),
				Size = UDim2.new(1, 0, 0, h),
			})
		end)
	end

	local function applyFilter(page, which)
		page._filter = which
		for _, s in ipairs(page.sections) do
			s.card.Visible = (which == nil) or (s.name == which)
		end
		FilterText.Text = which or "All sections"
	end

	local filterMenu
	local function closeFilterMenu()
		if filterMenu then
			local m = filterMenu
			filterMenu = nil
			tween(m, FAST, { Size = UDim2.new(0, 160, 0, 0), BackgroundTransparency = 1 })
			tween(FilterArrow, FAST, { Rotation = 0 })
			task.delay(0.18, function()
				m:Destroy()
			end)
		end
	end
	local function openFilterMenu(page)
		if filterMenu then
			closeFilterMenu()
			return
		end
		local names = { "All sections" }
		for _, s in ipairs(page.sections) do
			table.insert(names, s.name)
		end
		local m = new("ScrollingFrame", {
			BackgroundColor3 = Color3.fromRGB(26, 20, 44),
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -18, 0, 58),
			Size = UDim2.new(0, 160, 0, 0),
			BorderSizePixel = 0,
			ScrollBarThickness = 2,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ZIndex = 30,
		}, Banner)
		corner(m, 9)
		stroke(m, Color3.fromRGB(200, 170, 255), 1, 0.4)
		pad(m, 4, 4, 4, 4)
		new("UIListLayout", { Padding = UDim.new(0, 2) }, m)
		for _, n in ipairs(names) do
			local b = new("TextButton", {
				BackgroundColor3 = Color3.fromRGB(60, 40, 110),
				BackgroundTransparency = 1,
				Size = UDim2.new(1, -2, 0, 28),
				Text = n,
				Font = Enum.Font.GothamMedium,
				TextSize = 12,
				TextColor3 = C.Text,
				AutoButtonColor = false,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 31,
			}, m)
			corner(b, 6)
			b.MouseEnter:Connect(function()
				tween(b, FAST, { BackgroundTransparency = 0.4 })
			end)
			b.MouseLeave:Connect(function()
				tween(b, FAST, { BackgroundTransparency = 1 })
			end)
			b.MouseButton1Click:Connect(function()
				applyFilter(page, n ~= "All sections" and n or nil)
				closeFilterMenu()
			end)
		end
		filterMenu = m
		tween(m, LIQUID, { Size = UDim2.new(0, 160, 0, math.min(#names * 30 + 8, 190)) })
		tween(FilterArrow, FAST, { Rotation = 180 })
	end
	Filter.MouseButton1Click:Connect(function()
		if current then
			openFilterMenu(current)
		end
	end)

	local function showPage(page, instant)
		if current == page then
			return
		end
		closeFilterMenu()
		local old = current
		current = page
		if old then
			old.scroll.Visible = false
			old.btnLabelColor(false)
		end
		page.btnLabelColor(true)
		page.scroll.Visible = true
		BannerTitle.Text = page.title
		if BannerKickerRef then
			BannerKickerRef.Text = Title:upper() .. "  /  " .. page.group
		end
		Crumb.Text = string.format(
			'<font color="#9b96b0">%s</font>   <font color="#5d5878">/</font>   <font color="#f0eefa"><b>%s</b></font>',
			Sub ~= "" and Sub or Title,
			page.name
		)
		Filter.Visible = #page.sections > 1
		applyFilter(page, page._filter)
		if instant then
			task.defer(function()
				RunService.RenderStepped:Wait()
				moveBlob(page.btn, true)
			end)
		else
			moveBlob(page.btn, false)
		end
		-- liquid entrance: cards rise with stagger
		if not instant then
			local idx = 0
			for _, s in ipairs(page.sections) do
				if s.card.Visible then
					idx = idx + 1
					local card = s.inner
					if idx <= 8 and card then
						local sc = card:FindFirstChildOfClass("UIScale")
						if sc then
							sc.Scale = 0.93
						end
						card.BackgroundTransparency = 1
						task.delay(0.045 * idx, function()
							if sc then
								tween(sc, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 })
							end
							tween(card, SOFT, { BackgroundTransparency = 0 })
						end)
					end
				end
			end
		end
	end

	local function rebuildTabs()
		-- order: group order, then creation order; header rows per group
		for _, h in pairs(groupHeaders) do
			h:Destroy()
		end
		groupHeaders = {}
		local order = {}
		for _, p in ipairs(pages) do
			table.insert(order, p)
		end
		table.sort(order, function(a, b)
			local ga, gb = groupOrderIndex(a.group), groupOrderIndex(b.group)
			if ga ~= gb then
				return ga < gb
			end
			-- inside group: use the fixed order from PAGE_GROUPS if listed, else creation order
			local function idx(p)
				for _, g in ipairs(PAGE_GROUPS) do
					for i, n in ipairs(g[2]) do
						if n == p.name then
							return i
						end
					end
				end
				return 999 + p.created
			end
			return idx(a) < idx(b)
		end)
		local lo = 0
		local lastGroup
		for _, p in ipairs(order) do
			if p.group ~= lastGroup then
				lastGroup = p.group
				lo = lo + 1
				local h = text(TabHolder, {
					Text = p.group,
					Font = Enum.Font.GothamBold,
					TextSize = 10,
					TextColor3 = C.Sub,
					Size = UDim2.new(1, 0, 0, 24),
					LayoutOrder = lo,
				})
				pad(h, 8, 8, 0, 0)
				groupHeaders[p.group] = h
			end
			lo = lo + 1
			p.btn.LayoutOrder = lo
		end
		if current then
			task.defer(function()
				moveBlob(current.btn, true)
			end)
		end
	end

	local function applySearch(q)
		q = q:lower()
		for _, p in ipairs(pages) do
			p.btn.Visible = (q == "") or (p.name:lower():find(q, 1, true) ~= nil) or (p.title:lower():find(q, 1, true) ~= nil)
		end
		for g, h in pairs(groupHeaders) do
			local any = false
			for _, p in ipairs(pages) do
				if p.group == g and p.btn.Visible then
					any = true
				end
			end
			h.Visible = any
		end
		if current then
			task.defer(function()
				moveBlob(current.btn, true)
			end)
		end
	end
	Search:GetPropertyChangedSignal("Text"):Connect(function()
		applySearch(Search.Text)
	end)

	function Main.CreatePage(o)
		o = o or {}
		local page = { sections = {}, name = tostring(o.Page_Name or "Page"), created = #pages + 1 }
		page.title = tostring(o.Page_Title or page.name)
		page.group = groupOf(page.name)

		local btn = new("TextButton", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 38),
			Text = "",
			AutoButtonColor = false,
			ZIndex = 3,
		}, TabHolder)
		corner(btn, 10)
		local ic = text(btn, {
			Text = PAGE_ICON[page.name] or "•",
			TextSize = 15,
			TextColor3 = C.Sub,
			TextXAlignment = Enum.TextXAlignment.Center,
			Position = UDim2.new(0, 10, 0, 0),
			Size = UDim2.new(0, 22, 1, 0),
			ZIndex = 4,
		})
		local lb = text(btn, {
			Text = page.name,
			TextSize = 14,
			TextColor3 = C.Sub,
			Position = UDim2.new(0, 42, 0, 0),
			Size = UDim2.new(1, -48, 1, 0),
			ZIndex = 4,
			TextTruncate = Enum.TextTruncate.AtEnd,
		})
		function page.btnLabelColor(active)
			tween(lb, FAST, { TextColor3 = active and C.Text or C.Sub })
			tween(ic, FAST, { TextColor3 = active and C.Text or C.Sub })
		end
		btn.MouseEnter:Connect(function()
			if current ~= page then
				tween(lb, FAST, { TextColor3 = C.Text })
				tween(btn, FAST, { BackgroundTransparency = 0.88, BackgroundColor3 = C.Accent })
			end
		end)
		btn.MouseLeave:Connect(function()
			if current ~= page then
				tween(lb, FAST, { TextColor3 = C.Sub })
			end
			tween(btn, FAST, { BackgroundTransparency = 1 })
		end)
		page.btn = btn

		local scroll = new("ScrollingFrame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = C.Accent,
			BorderSizePixel = 0,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
		}, Content)
		pad(scroll, 24, 4, 24, 12)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 14) }, scroll)
		page.scroll = scroll

		btn.MouseButton1Click:Connect(function()
			showPage(page)
		end)

		table.insert(pages, page)
		rebuildTabs()
		if not current then
			task.defer(function()
				showPage(page, true)
			end)
		end

		function page.CreateSection(name)
			return Lib._section(page, scroll, tostring(name or "Section"), #page.sections + 1)
		end
		return page
	end

	Main._showPage = function(name)
		for _, p in ipairs(pages) do
			if p.name == name then
				showPage(p)
				return true
			end
		end
	end
	btnKey.MouseButton1Click:Connect(function()
		Main._showPage("Dashboard")
	end)

	-- search/blur focus ring
	Search.Focused:Connect(function()
		tween(SearchBox, FAST, { BackgroundColor3 = C.Card2 })
	end)
	Search.FocusLost:Connect(function()
		tween(SearchBox, FAST, { BackgroundColor3 = C.Card })
	end)

	function Main.SetFooter(txt, col)
		FootStatus.Text = txt
		dot.BackgroundColor3 = col or C.Accent
	end
	function Main.SetSideFooter(txt)
		FootLic.Text = txt
	end
	function Main.Destroy()
		pcall(function()
			Gui:Destroy()
		end)
	end

	Lib.Main = Main
	Lib._setToggleKey = setToggleKey
	Lib._rebuildTabs = rebuildTabs

	-- first show
	task.defer(function()
		openWin()
	end)

	Lib._installDashboard(Main)
	return Main
end

------------------------------------------------------------------ section + elements
local function makeCard(scroll, name, order)
	local wrap = new("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = order,
	}, scroll)
	local card = new("Frame", {
		BackgroundColor3 = C.Card,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
	}, wrap)
	new("UIScale", { Scale = 1 }, card)
	corner(card, 14)
	stroke(card, C.Stroke, 1, 0.25)
	pad(card, 18, 12, 18, 12)
	local list = new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 0) }, card)
	local head = text(card, {
		Text = name:upper(),
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = Color3.fromRGB(176, 140, 255),
		Size = UDim2.new(1, 0, 0, 22),
		LayoutOrder = 0,
	})
	return card, wrap
end

local function makeRow(card, order, height)
	local row = new("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, height or 56),
		LayoutOrder = order,
	}, card)
	new("Frame", {
		Name = "Sep",
		BackgroundColor3 = C.Stroke,
		BackgroundTransparency = 0.45,
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
	}, row)
	return row
end

local function rowTitle(row, title, desc, rightPad)
	rightPad = rightPad or 150
	local hasDesc = desc ~= nil and desc ~= ""
	text(row, {
		Text = tostring(title),
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		Position = UDim2.new(0, 0, 0, hasDesc and 11 or 0),
		Size = UDim2.new(1, -rightPad, hasDesc and 0 or 1, hasDesc and 18 or 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	if hasDesc then
		text(row, {
			Text = tostring(desc),
			TextColor3 = C.Sub,
			TextSize = 12,
			Position = UDim2.new(0, 0, 0, 29),
			Size = UDim2.new(1, -rightPad, 0, 16),
			TextTruncate = Enum.TextTruncate.AtEnd,
		})
	end
end

local function register(title, typ, obj)
	if title then
		Lib.Options[tostring(title)] = { type = typ, FunctionCreate = obj, Title = title }
	end
end

-- tolerant: works for obj:Method(v) and obj.Method(v)
local function selfless(obj, a, b)
	if a == obj then
		return b
	end
	return a
end

function Lib._section(page, scroll, name, order)
	local S = {}
	local card, wrap = makeCard(scroll, name, order)
	local n = 0
	table.insert(page.sections, { name = name, card = wrap, inner = card })

	local function nextOrder()
		n = n + 1
		return n
	end

	-------------------------------------------------- toggle
	function S.CreateToggle(o, cb)
		o = o or {}
		local obj = {}
		local state = o.Default and true or false
		local row = makeRow(card, nextOrder(), (o.Desc and o.Desc ~= "") and 58 or 50)
		rowTitle(row, o.Title, o.Desc, 70)
		local sw = new("TextButton", {
			BackgroundColor3 = state and C.Accent or Color3.fromRGB(58, 55, 74),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 44, 0, 24),
			Text = "",
			AutoButtonColor = false,
		}, row)
		corner(sw, 12)
		local knob = new("Frame", {
			BackgroundColor3 = Color3.new(1, 1, 1),
			Position = state and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9),
			Size = UDim2.new(0, 18, 0, 18),
			BorderSizePixel = 0,
		}, sw)
		corner(knob, 9)
		local function render(animate)
			local col = state and C.Accent or Color3.fromRGB(58, 55, 74)
			local pos = state and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
			if not animate then
				sw.BackgroundColor3 = col
				knob.Position = pos
				return
			end
			tween(sw, SOFT, { BackgroundColor3 = col })
			-- liquid: knob stretches first, then settles
			tween(knob, TweenInfo.new(0.12, Enum.EasingStyle.Quad), { Size = UDim2.new(0, 26, 0, 18) })
			task.delay(0.1, function()
				tween(knob, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 18, 0, 18) })
			end)
			local target = state and UDim2.new(1, -29, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
			tween(knob, TweenInfo.new(0.14, Enum.EasingStyle.Quad), { Position = target })
			task.delay(0.12, function()
				tween(knob, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = pos })
			end)
		end
		local function set(v, silent)
			v = v and true or false
			if v == state then
				return
			end
			state = v
			render(true)
			if not silent then
				spawnSafe(cb, state)
			end
		end
		sw.MouseButton1Click:Connect(function()
			set(not state)
		end)
		function obj.SetStage(a, b)
			set(selfless(obj, a, b))
		end
		function obj.SetValue(a, b)
			set(selfless(obj, a, b))
		end
		function obj.Get()
			return state
		end
		register(o.Title, "toggle", obj)
		if state then
			spawnSafe(cb, state)
		end
		return obj
	end

	-------------------------------------------------- button
	function S.CreateButton(o, cb)
		o = o or {}
		local obj = {}
		local row = makeRow(card, nextOrder(), (o.Desc and o.Desc ~= "") and 58 or 50)
		rowTitle(row, o.Title, o.Desc, 110)
		local b = new("TextButton", {
			BackgroundColor3 = C.Accent2,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 86, 0, 30),
			Text = "Run",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = C.Text,
			AutoButtonColor = false,
			ClipsDescendants = true,
		}, row)
		corner(b, 9)
		gradient(b, Color3.fromRGB(150, 85, 245), Color3.fromRGB(104, 58, 205), 90)
		b.MouseEnter:Connect(function()
			tween(b, FAST, { Size = UDim2.new(0, 92, 0, 32) })
		end)
		b.MouseLeave:Connect(function()
			tween(b, FAST, { Size = UDim2.new(0, 86, 0, 30) })
		end)
		b.MouseButton1Click:Connect(function()
			tween(b, TweenInfo.new(0.08), { Size = UDim2.new(0, 76, 0, 26) })
			task.delay(0.08, function()
				tween(b, TweenInfo.new(0.45, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { Size = UDim2.new(0, 86, 0, 30) })
			end)
			spawnSafe(cb)
		end)
		function obj.SetText(a, c)
			b.Text = tostring(selfless(obj, a, c))
		end
		return obj
	end

	-------------------------------------------------- label
	function S.CreateLabel(o)
		o = o or {}
		local obj = {}
		local row = makeRow(card, nextOrder(), 34)
		local lbl = text(row, {
			Text = tostring(o.Title or ""),
			TextSize = 13,
			TextColor3 = C.Text,
			Size = UDim2.new(1, 0, 1, 0),
			TextWrapped = true,
			TextTruncate = Enum.TextTruncate.AtEnd,
		})
		function obj.SetText(a, b)
			lbl.Text = tostring(selfless(obj, a, b))
		end
		function obj.Set(a, b)
			lbl.Text = tostring(selfless(obj, a, b))
		end
		return obj
	end

	-------------------------------------------------- textbox
	function S.CreateBox(o, cb)
		o = o or {}
		local obj = {}
		local row = makeRow(card, nextOrder(), 56)
		rowTitle(row, o.Title, nil, 230)
		local holder = new("Frame", {
			BackgroundColor3 = Color3.fromRGB(16, 15, 24),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 210, 0, 34),
			BorderSizePixel = 0,
		}, row)
		corner(holder, 9)
		local st = stroke(holder, C.Stroke, 1, 0.1)
		local tb = new("TextBox", {
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			PlaceholderText = tostring(o.Placeholder or "Type here"),
			PlaceholderColor3 = C.Sub,
			Text = o.Default ~= nil and tostring(o.Default) or "",
			TextColor3 = C.Text,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ClearTextOnFocus = false,
			ClipsDescendants = true,
			Size = UDim2.new(1, -20, 1, 0),
			Position = UDim2.new(0, 10, 0, 0),
		}, holder)
		tb.Focused:Connect(function()
			tween(st, FAST, { Color = C.Accent })
		end)
		tb.FocusLost:Connect(function()
			tween(st, FAST, { Color = C.Stroke })
			local v = tb.Text
			if o.Number then
				v = tonumber(v) or 0
			end
			spawnSafe(cb, v)
		end)
		function obj.SetValue(a, b)
			local v = selfless(obj, a, b)
			tb.Text = tostring(v)
			if o.Number then
				v = tonumber(v) or 0
			end
			spawnSafe(cb, v)
		end
		register(o.Title, "box", obj)
		if o.Default ~= nil and tostring(o.Default) ~= "" then
			local v = o.Default
			if o.Number then
				v = tonumber(v) or 0
			end
			spawnSafe(cb, v)
		end
		return obj
	end

	-------------------------------------------------- slider
	function S.CreateSlider(o, cb)
		o = o or {}
		local obj = {}
		local min, max = tonumber(o.Min) or 0, tonumber(o.Max) or 100
		local step = (o.Precise and (max - min) <= 10) and 0.1 or 1
		local val = math.clamp(tonumber(o.Default) or min, min, max)
		local row = makeRow(card, nextOrder(), 58)
		rowTitle(row, o.Title, nil, 270)
		local valLbl = text(row, {
			Text = tostring(val),
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = Color3.fromRGB(190, 150, 255),
			TextXAlignment = Enum.TextXAlignment.Right,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 46, 0, 20),
		})
		local track = new("Frame", {
			BackgroundColor3 = Color3.fromRGB(46, 43, 62),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -56, 0.5, 0),
			Size = UDim2.new(0, 190, 0, 6),
			BorderSizePixel = 0,
		}, row)
		corner(track, 3)
		local fill = new("Frame", {
			BackgroundColor3 = C.Accent,
			Size = UDim2.new((val - min) / math.max(max - min, 1e-9), 0, 1, 0),
			BorderSizePixel = 0,
		}, track)
		corner(fill, 3)
		gradient(fill, Color3.fromRGB(190, 130, 255), Color3.fromRGB(120, 70, 220), 0)
		local knob = new("Frame", {
			BackgroundColor3 = Color3.new(1, 1, 1),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 14, 0, 14),
			BorderSizePixel = 0,
		}, fill)
		corner(knob, 7)
		local hit = new("TextButton", {
			BackgroundTransparency = 1,
			Text = "",
			Size = UDim2.new(1, 0, 0, 26),
			Position = UDim2.new(0, 0, 0.5, -13),
		}, track)
		local function fmt(v)
			if step < 1 then
				return string.format("%.1f", v)
			end
			return tostring(math.floor(v + 0.5))
		end
		local function setVisual(v)
			val = v
			valLbl.Text = fmt(v)
			tween(fill, TweenInfo.new(0.08), { Size = UDim2.new((v - min) / math.max(max - min, 1e-9), 0, 1, 0) })
		end
		local function fromX(x)
			local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
			local raw = min + (max - min) * rel
			return math.clamp(math.floor(raw / step + 0.5) * step, min, max)
		end
		local dragging = false
		hit.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				setVisual(fromX(i.Position.X))
				tween(knob, FAST, { Size = UDim2.new(0, 18, 0, 18) })
			end
		end)
		UserInputService.InputChanged:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				setVisual(fromX(i.Position.X))
			end
		end)
		UserInputService.InputEnded:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
				tween(knob, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 14, 0, 14) })
				local v = tonumber(fmt(val)) or val
				spawnSafe(cb, v)
			end
		end)
		function obj.SetValue(a, b)
			local v = tonumber(selfless(obj, a, b))
			if v then
				setVisual(math.clamp(v, min, max))
				spawnSafe(cb, tonumber(fmt(val)) or val)
			end
		end
		register(o.Title, "slider", obj)
		valLbl.Text = fmt(val)
		spawnSafe(cb, tonumber(fmt(val)) or val)
		return obj
	end

	-------------------------------------------------- dropdown (single / multi / slider-list)
	function S.CreateDropdown(o, cb)
		o = o or {}
		local obj = {}
		local multi = o.Selected == true
		local sliderMode = o.Slider == true
		local list = o.List or {}
		local order = nextOrder()
		local row = makeRow(card, order, 56)
		rowTitle(row, o.Title, nil, 230)
		local selectedSingle = nil
		local multiState = {}

		local function names()
			local out = {}
			if #list > 0 then
				for _, v in ipairs(list) do
					table.insert(out, tostring(v))
				end
			else
				for k in pairs(list) do
					table.insert(out, tostring(k))
				end
				table.sort(out)
			end
			return out
		end

		if multi then
			local d = type(o.Default) == "table" and o.Default or {}
			for k, v in pairs(list) do
				if type(k) == "string" then
					multiState[k] = (d[k] ~= nil) and d[k] or (v and true or false)
				end
			end
		else
			selectedSingle = o.Default
		end

		local btn = new("TextButton", {
			BackgroundColor3 = Color3.fromRGB(16, 15, 24),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 210, 0, 34),
			Text = "",
			AutoButtonColor = false,
		}, row)
		corner(btn, 9)
		local st = stroke(btn, C.Stroke, 1, 0.1)
		local face = text(btn, {
			Text = "",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			Position = UDim2.new(0, 12, 0, 0),
			Size = UDim2.new(1, -34, 1, 0),
			TextTruncate = Enum.TextTruncate.AtEnd,
		})
		local arrow = text(btn, {
			Text = "⌄",
			TextSize = 16,
			TextColor3 = C.Sub,
			TextXAlignment = Enum.TextXAlignment.Center,
			Position = UDim2.new(1, -26, 0, -2),
			Size = UDim2.new(0, 20, 1, 0),
		})

		local function refreshFace()
			if multi then
				local sel = {}
				for k, v in pairs(multiState) do
					if v then
						table.insert(sel, k)
					end
				end
				table.sort(sel)
				face.Text = #sel == 0 and "None" or table.concat(sel, ", ")
			elseif sliderMode then
				face.Text = "Adjust values"
			else
				face.Text = selectedSingle ~= nil and tostring(selectedSingle) or "Select..."
			end
			face.TextColor3 = (not multi and not sliderMode and selectedSingle == nil) and C.Sub or C.Text
		end
		refreshFace()

		-- popup, parented to Gui so it never gets clipped by scrolling frames
		local popup
		local function closePopup()
			if popup then
				local p = popup
				popup = nil
				tween(arrow, FAST, { Rotation = 0 })
				tween(st, FAST, { Color = C.Stroke })
				tween(p, FAST, { BackgroundTransparency = 1, Size = UDim2.new(0, p.AbsoluteSize.X, 0, 0) })
				task.delay(0.18, function()
					p:Destroy()
				end)
			end
		end
		local function build()
			local items = names()
			local q = ""
			local frame = new("Frame", {
				BackgroundColor3 = Color3.fromRGB(26, 23, 38),
				Size = UDim2.new(0, math.max(btn.AbsoluteSize.X, sliderMode and 300 or 210), 0, 0),
				BorderSizePixel = 0,
				ZIndex = 80,
				ClipsDescendants = true,
			}, Gui)
			frame.AnchorPoint = Vector2.new(0, 0)
			local absPos = btn.AbsolutePosition
			local scaleF = Scale and 1 or 1
			frame.Position = UDim2.new(0, absPos.X + btn.AbsoluteSize.X - frame.Size.X.Offset, 0, absPos.Y + btn.AbsoluteSize.Y + 6)
			corner(frame, 10)
			stroke(frame, C.Accent, 1, 0.45)
			local top = 6
			local sbox
			if o.Search ~= false and #items > 5 and not sliderMode then
				sbox = new("TextBox", {
					BackgroundColor3 = Color3.fromRGB(16, 15, 24),
					Font = Enum.Font.GothamMedium,
					PlaceholderText = "Search...",
					PlaceholderColor3 = C.Sub,
					Text = "",
					TextColor3 = C.Text,
					TextSize = 12,
					ClearTextOnFocus = false,
					Position = UDim2.new(0, 6, 0, 6),
					Size = UDim2.new(1, -12, 0, 28),
					ZIndex = 81,
				}, frame)
				corner(sbox, 7)
				pad(sbox, 8, 0, 8, 0)
				top = 40
			end
			local sc = new("ScrollingFrame", {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 0, 0, top),
				Size = UDim2.new(1, 0, 1, -top - 4),
				ScrollBarThickness = 2,
				ScrollBarImageColor3 = C.Accent,
				BorderSizePixel = 0,
				CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				ZIndex = 81,
			}, frame)
			pad(sc, 6, 0, 6, 0)
			new("UIListLayout", { Padding = UDim.new(0, 2) }, sc)

			local itemBtns = {}
			local function populate()
				for _, b in ipairs(itemBtns) do
					b:Destroy()
				end
				itemBtns = {}
				for _, nme in ipairs(items) do
					if q == "" or nme:lower():find(q, 1, true) then
						if sliderMode then
							local data = list[nme] or {}
							local mn, mx = tonumber(data.Min) or 0, tonumber(data.Max) or 1
							local v = math.clamp(tonumber(data.Default) or mn, mn, mx)
							local it = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -2, 0, 40), ZIndex = 82 }, sc)
							text(it, { Text = tostring(data.Title or nme), TextSize = 12, Size = UDim2.new(0.3, 0, 1, 0), ZIndex = 83 })
							local vl = text(it, {
								Text = string.format("%.2f", v),
								TextSize = 11,
								TextColor3 = Color3.fromRGB(190, 150, 255),
								TextXAlignment = Enum.TextXAlignment.Right,
								AnchorPoint = Vector2.new(1, 0),
								Position = UDim2.new(1, -4, 0, 0),
								Size = UDim2.new(0, 40, 1, 0),
								ZIndex = 83,
							})
							local tr = new("Frame", {
								BackgroundColor3 = Color3.fromRGB(52, 48, 70),
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -50, 0.5, 0),
								Size = UDim2.new(0.6, -10, 0, 6),
								BorderSizePixel = 0,
								ZIndex = 83,
							}, it)
							corner(tr, 3)
							local fl = new("Frame", {
								BackgroundColor3 = C.Accent,
								Size = UDim2.new((v - mn) / math.max(mx - mn, 1e-9), 0, 1, 0),
								BorderSizePixel = 0,
								ZIndex = 84,
							}, tr)
							corner(fl, 3)
							local hb = new("TextButton", {
								BackgroundTransparency = 1,
								Text = "",
								Size = UDim2.new(1, 0, 0, 24),
								Position = UDim2.new(0, 0, 0.5, -12),
								ZIndex = 85,
							}, tr)
							local drag = false
							local function upd(x)
								local rel = math.clamp((x - tr.AbsolutePosition.X) / math.max(tr.AbsoluteSize.X, 1), 0, 1)
								local nv = mn + (mx - mn) * rel
								nv = math.floor(nv * 100 + 0.5) / 100
								data.Default = nv
								vl.Text = string.format("%.2f", nv)
								fl.Size = UDim2.new(rel, 0, 1, 0)
								return nv
							end
							hb.InputBegan:Connect(function(i)
								if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
									drag = true
									upd(i.Position.X)
								end
							end)
							UserInputService.InputChanged:Connect(function(i)
								if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
									upd(i.Position.X)
								end
							end)
							UserInputService.InputEnded:Connect(function(i)
								if drag and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
									drag = false
									spawnSafe(cb, data.Default, data)
								end
							end)
							table.insert(itemBtns, it)
						else
							local b = new("TextButton", {
								BackgroundColor3 = Color3.fromRGB(70, 46, 130),
								BackgroundTransparency = 1,
								Size = UDim2.new(1, -2, 0, 28),
								Text = "",
								AutoButtonColor = false,
								ZIndex = 82,
							}, sc)
							corner(b, 7)
							local isOn = multi and multiState[nme] or (not multi and tostring(selectedSingle) == nme)
							local lab = text(b, {
								Text = nme,
								TextSize = 12,
								TextColor3 = isOn and C.Text or C.Sub,
								Font = isOn and Enum.Font.GothamBold or Enum.Font.GothamMedium,
								Position = UDim2.new(0, 10, 0, 0),
								Size = UDim2.new(1, -36, 1, 0),
								TextTruncate = Enum.TextTruncate.AtEnd,
								ZIndex = 83,
							})
							local mark = text(b, {
								Text = isOn and "●" or "",
								TextSize = 10,
								TextColor3 = C.Accent,
								TextXAlignment = Enum.TextXAlignment.Center,
								Position = UDim2.new(1, -24, 0, 0),
								Size = UDim2.new(0, 16, 1, 0),
								ZIndex = 83,
							})
							if isOn then
								b.BackgroundTransparency = 0.7
							end
							b.MouseEnter:Connect(function()
								tween(b, FAST, { BackgroundTransparency = 0.5 })
							end)
							b.MouseLeave:Connect(function()
								local on = multi and multiState[nme] or (not multi and tostring(selectedSingle) == nme)
								tween(b, FAST, { BackgroundTransparency = on and 0.7 or 1 })
							end)
							b.MouseButton1Click:Connect(function()
								if multi then
									multiState[nme] = not multiState[nme]
									local on = multiState[nme]
									mark.Text = on and "●" or ""
									lab.TextColor3 = on and C.Text or C.Sub
									lab.Font = on and Enum.Font.GothamBold or Enum.Font.GothamMedium
									tween(b, FAST, { BackgroundTransparency = on and 0.7 or 1 })
									refreshFace()
									spawnSafe(cb, nme, on)
								else
									selectedSingle = nme
									refreshFace()
									closePopup()
									spawnSafe(cb, nme)
								end
							end)
							table.insert(itemBtns, b)
						end
					end
				end
			end
			populate()
			if sbox then
				sbox:GetPropertyChangedSignal("Text"):Connect(function()
					q = sbox.Text:lower()
					populate()
				end)
			end
			local h = math.min(#items * (sliderMode and 42 or 30) + top + 10, 230)
			tween(frame, LIQUID, { Size = UDim2.new(0, frame.Size.X.Offset, 0, h) })
			return frame
		end

		btn.MouseButton1Click:Connect(function()
			if popup then
				closePopup()
				return
			end
			popup = build()
			tween(arrow, FAST, { Rotation = 180 })
			tween(st, FAST, { Color = C.Accent })
			-- click outside closes
			local conn
			conn = UserInputService.InputBegan:Connect(function(i)
				if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
					task.defer(function()
						if not popup then
							conn:Disconnect()
							return
						end
						local p = i.Position
						local ap, as = popup.AbsolutePosition, popup.AbsoluteSize
						local inside = p.X >= ap.X and p.X <= ap.X + as.X and p.Y >= ap.Y and p.Y <= ap.Y + as.Y
						local bp, bs = btn.AbsolutePosition, btn.AbsoluteSize
						local onBtn = p.X >= bp.X and p.X <= bp.X + bs.X and p.Y >= bp.Y and p.Y <= bp.Y + bs.Y
						if not inside and not onBtn then
							closePopup()
							conn:Disconnect()
						end
					end)
				end
			end)
		end)

		function obj.GetNewList(a, b)
			local nl = selfless(obj, a, b)
			list = nl or {}
			if not multi and not sliderMode then
				local found = false
				for _, v in ipairs(names()) do
					if tostring(selectedSingle) == v then
						found = true
					end
				end
				if not found then
					selectedSingle = nil
				end
			end
			refreshFace()
			closePopup()
		end
		obj.SetList = obj.GetNewList
		function obj.SetValue(a, b)
			local v = selfless(obj, a, b)
			if multi and type(v) == "table" then
				for k, on in pairs(v) do
					multiState[k] = on and true or false
				end
				refreshFace()
				for k, on in pairs(multiState) do
					spawnSafe(cb, k, on)
				end
			elseif not multi and not sliderMode then
				selectedSingle = v
				refreshFace()
				spawnSafe(cb, v)
			end
		end
		function obj.Get()
			return multi and multiState or selectedSingle
		end
		register(o.Title, sliderMode and "slider_dropdown" or (multi and "dropdown" or "dropdown"), obj)
		if not multi and not sliderMode and o.Default ~= nil then
			spawnSafe(cb, o.Default)
		end
		return obj
	end

	-------------------------------------------------- keybind
	function S.CreateBind(o, cb)
		o = o or {}
		local obj = {}
		local key = o.Key or Enum.KeyCode.RightControl
		local row = makeRow(card, nextOrder(), 50)
		rowTitle(row, o.Title, nil, 140)
		local b = new("TextButton", {
			BackgroundColor3 = Color3.fromRGB(16, 15, 24),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 110, 0, 30),
			Text = key.Name,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = C.Text,
			AutoButtonColor = false,
		}, row)
		corner(b, 8)
		stroke(b, C.Stroke, 1, 0.1)
		local isMenuToggle = tostring(o.Title or ""):lower():find("toggle gui") ~= nil
		local waiting = false
		if isMenuToggle then
			-- BgdUI handles the menu toggle itself; this row just rebinds it
			Lib._setToggleKey(key)
		end
		b.MouseButton1Click:Connect(function()
			waiting = true
			b.Text = "..."
			tween(b, FAST, { BackgroundColor3 = C.Accent2 })
		end)
		UserInputService.InputBegan:Connect(function(i, gp)
			if waiting and i.UserInputType == Enum.UserInputType.Keyboard then
				waiting = false
				key = i.KeyCode
				b.Text = key.Name
				tween(b, FAST, { BackgroundColor3 = Color3.fromRGB(16, 15, 24) })
				if isMenuToggle then
					Lib._setToggleKey(key)
				end
			elseif not waiting and not isMenuToggle and i.KeyCode == key and not gp then
				spawnSafe(cb)
			end
		end)
		return obj
	end

	return S
end

------------------------------------------------------------------ dashboard (license / key expiry)
function Lib._installDashboard(Main)
	local lic = getgenv and getgenv().NoxLicense or nil
	local page = Main.CreatePage({ Page_Name = "Dashboard", Page_Title = "Dashboard" })

	local function now()
		local off = (lic and lic.Offset) or 0
		return os.time() + off
	end

	local keyStr = lic and tostring(lic.Key or "") or ""
	local masked = keyStr ~= "" and (#keyStr > 10 and (keyStr:sub(1, 5) .. "••••••••" .. keyStr:sub(-4)) or keyStr) or "—"

	local S1 = page.CreateSection("License")
	local lblStatus = S1.CreateLabel({ Title = "Status: …" })
	local lblKey = S1.CreateLabel({ Title = "Key: " .. masked })
	local lblPlan = S1.CreateLabel({ Title = "Plan: " .. (lic and tostring(lic.Plan or "Standard") or "Preview") })
	local lblExp = S1.CreateLabel({ Title = "Expires: " .. (lic and fmtDate(lic.Expires) or "—") })
	local lblLeft = S1.CreateLabel({ Title = "Time left: …" })

	-- progress bar for remaining time
	local progHolder
	do
		-- add a visual bar as an extra row in the License card
		local card
		for _, s in ipairs(page.sections) do
			if s.name == "License" then
				card = s.inner
			end
		end
		local row = Instance.new("Frame")
		row.BackgroundTransparency = 1
		row.Size = UDim2.new(1, 0, 0, 30)
		row.LayoutOrder = 99
		row.Parent = card
		local tr = new("Frame", {
			BackgroundColor3 = Color3.fromRGB(46, 43, 62),
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.new(1, 0, 0, 8),
			BorderSizePixel = 0,
		}, row)
		corner(tr, 4)
		local fl = new("Frame", {
			BackgroundColor3 = C.Good,
			Size = UDim2.new(1, 0, 1, 0),
			BorderSizePixel = 0,
		}, tr)
		corner(fl, 4)
		gradient(fl, Color3.fromRGB(150, 85, 245), Color3.fromRGB(90, 220, 150), 0)
		progHolder = fl
	end

	S1.CreateButton({ Title = "Copy key", Desc = "Copy your license key to clipboard" }, function()
		if setclipboard and keyStr ~= "" then
			setclipboard(keyStr)
			Lib.CreateNoti({ Title = "Bgd Hub", Desc = "Key copied", ShowTime = 3 })
		end
	end)
	S1.CreateButton({ Title = "Remove saved key", Desc = "Delete saved key file (will ask again next time)" }, function()
		pcall(function()
			if isfile and isfile("BgdHub/key.txt") then
				delfile("BgdHub/key.txt")
			end
		end)
		Lib.CreateNoti({ Title = "Bgd Hub", Desc = "Saved key removed", ShowTime = 3 })
	end)

	local S2 = page.CreateSection("Session")
	S2.CreateLabel({ Title = "Player: " .. (LocalPlayer and LocalPlayer.Name or "?") .. "  (" .. (LocalPlayer and LocalPlayer.UserId or 0) .. ")" })
	S2.CreateLabel({ Title = "PlaceId: " .. game.PlaceId })
	local hw = lic and lic.HWID or ""
	S2.CreateLabel({ Title = "HWID: " .. (hw ~= "" and (hw:sub(1, 18) .. "…") or "—") })
	S2.CreateButton({ Title = "Copy HWID", Desc = "Send to admin to lock your key to this device" }, function()
		if setclipboard and hw ~= "" then
			setclipboard(hw)
			Lib.CreateNoti({ Title = "Bgd Hub", Desc = "HWID copied", ShowTime = 3 })
		end
	end)
	if lic and lic.Discord and lic.Discord ~= "" then
		S2.CreateButton({ Title = "Discord", Desc = "Copy community invite" }, function()
			if setclipboard then
				setclipboard(lic.Discord)
				Lib.CreateNoti({ Title = "Bgd Hub", Desc = "Invite copied", ShowTime = 3 })
			end
		end)
	end

	local warned24 = false
	local warned1 = false
	task.spawn(function()
		while Gui.Parent do
			if not lic then
				lblStatus.SetText("Status: Preview (no license)")
				lblLeft.SetText("Time left: —")
				Main.SetFooter("Preview mode", C.Warn)
				Main.SetSideFooter("Preview mode")
			else
				local exp = tonumber(lic.Expires) or 0
				if exp <= 0 then
					lblStatus.SetText("Status: ● Active (Lifetime)")
					lblLeft.SetText("Time left: Lifetime ∞")
					progHolder.Size = UDim2.new(1, 0, 1, 0)
					Main.SetFooter("Licensed  ·  Lifetime", C.Good)
					Main.SetSideFooter("Lifetime key")
				else
					local left = exp - now()
					if left <= 0 then
						lblStatus.SetText("Status: ● Expired")
						lblLeft.SetText("Time left: 00h 00m 00s")
						Main.SetFooter("Key expired", C.Bad)
						if Lib.OnExpired then
							pcall(Lib.OnExpired)
						end
						break
					else
						lblStatus.SetText("Status: ● Active")
						lblLeft.SetText("Time left: " .. fmtDuration(left))
						local total = tonumber(lic.Duration) or (30 * 86400)
						progHolder.Size = UDim2.new(math.clamp(left / total, 0.02, 1), 0, 1, 0)
						local d = math.floor(left / 86400)
						Main.SetFooter("Licensed  ·  " .. (d > 0 and (d .. " day(s) left") or fmtDuration(left)), left < 86400 and C.Warn or C.Good)
						Main.SetSideFooter(d > 0 and (d .. " day(s) left") or "Expires soon")
						if left < 86400 and not warned24 then
							warned24 = true
							Lib.CreateNoti({ Title = "Key sap het han", Desc = "Con duoi 24 gio su dung.", ShowTime = 6 })
						end
						if left < 3600 and not warned1 then
							warned1 = true
							Lib.CreateNoti({ Title = "Key sap het han", Desc = "Con duoi 1 gio su dung!", ShowTime = 8 })
						end
					end
				end
			end
			task.wait(1)
		end
	end)
end

return Lib
