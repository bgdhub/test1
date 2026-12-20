--[[
    NOX HUB - KEY LOADER
    Chay file nay (loadstring(game:HttpGet("<link raw NoxLoader.lua>"))())
    -> hien GUI nhap key -> kiem tra tren GitHub (keys.json) -> load NoxUI + NoxHub_Main

    SUA 5 LINK DUOI DAY thanh link RAW GitHub cua ban.
]]

local CONFIG = {
	Name = "Bgd Hub",
	KeyListURL = "https://raw.githubusercontent.com/bogiadatindo-dot/test1/refs/heads/main/keys.json",
	UIURL = "https://raw.githubusercontent.com/bogiadatindo-dot/test1/refs/heads/main/NoxUI.lua",
	MainURL = "https://raw.githubusercontent.com/bogiadatindo-dot/test1/refs/heads/main/NoxHubMain.lua",
	LoaderURL = "https://raw.githubusercontent.com/bogiadatindo-dot/test1/refs/heads/main/NoxLoader.lua",
	GetKeyURL = "https://discord.gg/YOUR_INVITE", -- nut "Get Key" se copy link nay
	Discord = "https://discord.gg/YOUR_INVITE",
	SaveFolder = "BgdHub",
	SaveFile = "BgdHub/key.txt",
	RecheckMinutes = 10, -- kiem tra lai key (bi thu hoi / het han) moi N phut
}

------------------------------------------------------------------ services
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")

if not game:IsLoaded() then
	game.Loaded:Wait()
end

if getgenv().NoxLoaderRunning then
	return
end
getgenv().NoxLoaderRunning = true
getgenv().NoxCfg = CONFIG

local C = {
	Bg = Color3.fromRGB(14, 13, 20),
	Card = Color3.fromRGB(24, 22, 33),
	Stroke = Color3.fromRGB(46, 41, 66),
	Text = Color3.fromRGB(240, 238, 250),
	Sub = Color3.fromRGB(150, 145, 172),
	Accent = Color3.fromRGB(150, 85, 245),
	Accent2 = Color3.fromRGB(104, 58, 205),
	Good = Color3.fromRGB(90, 220, 150),
	Bad = Color3.fromRGB(255, 95, 110),
	Warn = Color3.fromRGB(255, 190, 80),
}

local function tween(o, info, p)
	local t = TweenService:Create(o, info, p)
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
local function label(parent, props)
	local d = {
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextColor3 = C.Text,
		TextSize = 13,
		Text = "",
		TextXAlignment = Enum.TextXAlignment.Center,
	}
	for k, v in pairs(props) do
		d[k] = v
	end
	return new("TextLabel", d, parent)
end

------------------------------------------------------------------ time helpers
local MONTHS = { Jan = 1, Feb = 2, Mar = 3, Apr = 4, May = 5, Jun = 6, Jul = 7, Aug = 8, Sep = 9, Oct = 10, Nov = 11, Dec = 12 }

local function daysFromCivil(y, m, d)
	if m <= 2 then
		y = y - 1
	end
	local era = math.floor(y / 400)
	local yoe = y - era * 400
	local mp = (m + 9) % 12
	local doy = math.floor((153 * mp + 2) / 5) + d - 1
	local doe = yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy
	return era * 146097 + doe - 719468
end
local function toUnix(y, m, d, h, mi, s)
	return daysFromCivil(y, m, d) * 86400 + (h or 0) * 3600 + (mi or 0) * 60 + (s or 0)
end

local function parseHttpDate(str)
	if type(str) ~= "string" then
		return nil
	end
	local d, mon, y, h, mi, s = str:match("%a+,%s*(%d+)%s+(%a+)%s+(%d+)%s+(%d+):(%d+):(%d+)")
	if not d or not MONTHS[mon] then
		return nil
	end
	return toUnix(tonumber(y), MONTHS[mon], tonumber(d), tonumber(h), tonumber(mi), tonumber(s))
end

-- expires: so unix | "YYYY-MM-DD" | "YYYY-MM-DD HH:MM[:SS]" | 0 / "lifetime" -> vinh vien
local function parseExpire(v)
	if v == nil then
		return 0
	end
	if type(v) == "number" then
		if v > 1e12 then
			v = math.floor(v / 1000)
		end
		return v
	end
	if type(v) == "string" then
		local s = v:lower():gsub("%s+", " ")
		if s == "lifetime" or s == "never" or s == "0" or s == "" then
			return 0
		end
		local y, m, d, h, mi, sec = v:match("(%d%d%d%d)%-(%d%d?)%-(%d%d?)[ T]?(%d*):?(%d*):?(%d*)")
		if y then
			return toUnix(tonumber(y), tonumber(m), tonumber(d), tonumber(h) or 0, tonumber(mi) or 0, tonumber(sec) or 0)
		end
		return tonumber(v) or 0
	end
	return 0
end

------------------------------------------------------------------ http
local function plainGet(url)
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and type(body) == "string" and #body > 0 then
		return body
	end
	return nil
end

local function fetchWithDate(url)
	url = url .. (url:find("?", 1, true) and "&" or "?") .. "nox=" .. os.time() .. math.random(100, 999)
	local req = (syn and syn.request) or (http and http.request) or http_request or request
	if req then
		local ok, res = pcall(req, { Url = url, Method = "GET" })
		if ok and type(res) == "table" and (res.StatusCode == 200 or res.Success) and type(res.Body) == "string" then
			local date
			for k, v in pairs(res.Headers or {}) do
				if tostring(k):lower() == "date" then
					date = v
				end
			end
			return res.Body, parseHttpDate(date)
		end
	end
	return plainGet(url), nil
end

local function getHWID()
	local ok, id = pcall(function()
		return game:GetService("RbxAnalyticsService"):GetClientId()
	end)
	return ok and tostring(id) or ""
end

------------------------------------------------------------------ key verification
local HWID = getHWID()

local function verifyKey(key)
	key = tostring(key or ""):gsub("^%s+", ""):gsub("%s+$", "")
	if key == "" then
		return false, "Hay nhap key"
	end
	local body, serverTime = fetchWithDate(CONFIG.KeyListURL)
	if not body then
		return false, "Khong ket noi duoc may chu key"
	end
	local ok, data = pcall(function()
		return HttpService:JSONDecode(body)
	end)
	if not ok or type(data) ~= "table" then
		return false, "File keys.json sai dinh dang"
	end
	if data.disabled == true then
		return false, tostring(data.message or "Script dang bao tri")
	end
	local keys = data.keys or data
	local entry = keys[key]
	if entry == nil then
		-- khong phan biet hoa thuong
		local lk = key:lower()
		for k, v in pairs(keys) do
			if type(k) == "string" and k:lower() == lk then
				entry = v
				key = k
				break
			end
		end
	end
	if entry == nil then
		return false, "Key khong ton tai"
	end
	if type(entry) ~= "table" then
		entry = { expires = entry }
	end
	if entry.banned == true or entry.disabled == true or entry.revoked == true then
		return false, "Key da bi khoa"
	end
	if type(entry.hwid) == "string" and entry.hwid ~= "" and entry.hwid ~= HWID then
		return false, "Key da gan voi thiet bi khac"
	end
	local offset = serverTime and (serverTime - os.time()) or 0
	local now = os.time() + offset
	local expires = parseExpire(entry.expires or entry.expire)
	if expires > 0 and now >= expires then
		return false, "Key het han (" .. os.date("!%d/%m/%Y %H:%M UTC", expires) .. ")"
	end
	local issued = parseExpire(entry.issued)
	local duration = (issued > 0 and expires > issued) and (expires - issued) or nil
	local lic = {
		Valid = true,
		Key = key,
		Plan = entry.plan or entry.Plan or (expires == 0 and "Lifetime" or "Standard"),
		Note = entry.note or "",
		Expires = expires,
		Duration = duration,
		Offset = offset,
		HWID = HWID,
		Discord = CONFIG.Discord,
		CheckedAt = now,
	}
	return true, lic
end

local function saveKey(key)
	pcall(function()
		if not isfolder(CONFIG.SaveFolder) then
			makefolder(CONFIG.SaveFolder)
		end
		writefile(CONFIG.SaveFile, key)
	end)
end
local function loadSavedKey()
	local ok, k = pcall(function()
		if isfile and isfile(CONFIG.SaveFile) then
			return readfile(CONFIG.SaveFile)
		end
	end)
	if ok and type(k) == "string" and #k > 3 then
		return (k:gsub("%s+", ""))
	end
end

------------------------------------------------------------------ launch main script after success
local function killScript()
	-- tat moi toggle dang bat de dung cac vong lap cua script
	pcall(function()
		local S = getgenv().Settings or _G.Settings or Settings
		if type(S) == "table" then
			for k, v in pairs(S) do
				if v == true then
					S[k] = false
				end
			end
		end
	end)
end

local function launch(lic)
	getgenv().NoxLicense = lic
	getgenv().Key = lic.Key
	local uiSrc = plainGet(CONFIG.UIURL)
	if not uiSrc then
		return false, "Khong tai duoc NoxUI.lua"
	end
	local fn, err = loadstring(uiSrc)
	if not fn then
		return false, "NoxUI loi: " .. tostring(err)
	end
	local ok, lib = pcall(fn)
	if not ok or type(lib) ~= "table" then
		return false, "NoxUI loi: " .. tostring(lib)
	end
	lib.OnExpired = function()
		killScript()
		pcall(function()
			lib.CreateNoti({ Title = CONFIG.Name, Desc = "Key het han / bi thu hoi. Script da dung.", ShowTime = 6 })
		end)
		task.wait(1.2)
		pcall(function()
			if lib.Main then
				lib.Main.Destroy()
			end
		end)
		getgenv().NoxLicense = nil
	end
	getgenv().NoxUILib = lib

	local mainSrc = plainGet(CONFIG.MainURL)
	if not mainSrc then
		return false, "Khong tai duoc NoxHub_Main.lua"
	end
	local mf, merr = loadstring(mainSrc)
	if not mf then
		return false, "Main loi: " .. tostring(merr)
	end
	task.spawn(function()
		local okRun, runErr = pcall(mf)
		if not okRun then
			warn("[Nox] main error:", runErr)
		end
	end)

	-- kiem tra lai dinh ky (thu hoi key tu xa)
	task.spawn(function()
		while getgenv().NoxLicense do
			task.wait(CONFIG.RecheckMinutes * 60)
			if not getgenv().NoxLicense then
				break
			end
			local okV, res = verifyKey(lic.Key)
			if not okV and tostring(res):find("ket noi") == nil then
				if lib.OnExpired then
					lib.OnExpired()
				end
				break
			elseif okV then
				lic.Expires = res.Expires
				lic.Offset = res.Offset
				lic.Plan = res.Plan
			end
		end
	end)
	return true
end

------------------------------------------------------------------ login GUI
local parent = CoreGui
pcall(function()
	if gethui then
		parent = gethui()
	end
end)
pcall(function()
	local old = parent:FindFirstChild("NoxKeyLogin")
	if old then
		old:Destroy()
	end
end)

local Gui = new("ScreenGui", {
	Name = "NoxKeyLogin",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 1000,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
pcall(function()
	if syn and syn.protect_gui then
		syn.protect_gui(Gui)
	end
end)
Gui.Parent = parent

local Dim = new("Frame", {
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 1,
	Size = UDim2.new(1, 0, 1, 0),
	BorderSizePixel = 0,
}, Gui)
tween(Dim, TweenInfo.new(0.5), { BackgroundTransparency = 0.45 })

local Root = new("Frame", {
	BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 420, 0, 360),
}, Gui)
local Scale = new("UIScale", { Scale = 0.2 }, Root)

local Card = new("CanvasGroup", {
	BackgroundColor3 = C.Bg,
	Size = UDim2.new(1, 0, 1, 0),
	GroupTransparency = 1,
	BorderSizePixel = 0,
}, Root)
corner(Card, 20)
local Rim = new("UIStroke", {
	Color = Color3.new(1, 1, 1),
	Thickness = 2,
	Transparency = 0.1,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, Card)
local RimGrad = new("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 100, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(60, 36, 120)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(170, 100, 255)),
	}),
}, Rim)

-- drifting liquid glows
local glows = {}
for i = 1, 3 do
	local g = new("Frame", {
		BackgroundColor3 = i == 2 and Color3.fromRGB(110, 70, 230) or Color3.fromRGB(170, 90, 240),
		BackgroundTransparency = 0.82,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.new(0, 150 + i * 30, 0, 150 + i * 30),
		Position = UDim2.new(0.2 + i * 0.25, 0, 0.1 + i * 0.25, 0),
		BorderSizePixel = 0,
		ZIndex = 1,
	}, Card)
	corner(g, 200)
	glows[i] = { f = g, p = i * 2.1, bx = 0.2 + i * 0.25, by = 0.1 + i * 0.25 }
end

local Logo = new("Frame", {
	BackgroundColor3 = C.Accent,
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 28),
	Size = UDim2.new(0, 64, 0, 64),
	BorderSizePixel = 0,
	ZIndex = 3,
}, Card)
corner(Logo, 32)
new("UIGradient", {
	Color = ColorSequence.new(Color3.fromRGB(196, 130, 255), Color3.fromRGB(84, 48, 190)),
	Rotation = 45,
}, Logo)
local LogoRing = new("UIStroke", { Color = Color3.fromRGB(210, 170, 255), Thickness = 3, Transparency = 0.4 }, Logo)
label(Logo, {
	Text = "N",
	Font = Enum.Font.GothamBlack,
	TextSize = 34,
	Size = UDim2.new(1, 0, 1, 0),
	ZIndex = 4,
})

label(Card, {
	Text = "NOX HUB",
	Font = Enum.Font.GothamBlack,
	TextSize = 24,
	Position = UDim2.new(0, 0, 0, 104),
	Size = UDim2.new(1, 0, 0, 30),
	ZIndex = 3,
})
local Sub = label(Card, {
	Text = "Nhap key de tiep tuc",
	TextColor3 = C.Sub,
	TextSize = 13,
	Position = UDim2.new(0, 0, 0, 134),
	Size = UDim2.new(1, 0, 0, 18),
	ZIndex = 3,
})

local InputHolder = new("Frame", {
	BackgroundColor3 = Color3.fromRGB(18, 16, 28),
	Position = UDim2.new(0, 36, 0, 172),
	Size = UDim2.new(1, -72, 0, 44),
	BorderSizePixel = 0,
	ZIndex = 3,
}, Card)
corner(InputHolder, 12)
local InputStroke = new("UIStroke", { Color = C.Stroke, Thickness = 1.2 }, InputHolder)
label(InputHolder, {
	Text = "🔑",
	TextSize = 16,
	Position = UDim2.new(0, 8, 0, 0),
	Size = UDim2.new(0, 30, 1, 0),
	ZIndex = 4,
})
local Input = new("TextBox", {
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamMedium,
	PlaceholderText = "NOX-XXXX-XXXX-XXXX",
	PlaceholderColor3 = C.Sub,
	Text = "",
	TextColor3 = C.Text,
	TextSize = 14,
	ClearTextOnFocus = false,
	ClipsDescendants = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.new(0, 42, 0, 0),
	Size = UDim2.new(1, -52, 1, 0),
	ZIndex = 4,
}, InputHolder)
Input.Focused:Connect(function()
	tween(InputStroke, TweenInfo.new(0.2), { Color = C.Accent })
end)
Input.FocusLost:Connect(function()
	tween(InputStroke, TweenInfo.new(0.2), { Color = C.Stroke })
end)

-- remember switch
local remember = true
local RemRow = new("TextButton", {
	BackgroundTransparency = 1,
	Text = "",
	Position = UDim2.new(0, 36, 0, 226),
	Size = UDim2.new(0, 160, 0, 24),
	ZIndex = 3,
}, Card)
local RemSw = new("Frame", {
	BackgroundColor3 = C.Accent,
	Size = UDim2.new(0, 34, 0, 18),
	Position = UDim2.new(0, 0, 0.5, -9),
	BorderSizePixel = 0,
	ZIndex = 4,
}, RemRow)
corner(RemSw, 9)
local RemKnob = new("Frame", {
	BackgroundColor3 = Color3.new(1, 1, 1),
	Size = UDim2.new(0, 14, 0, 14),
	Position = UDim2.new(1, -16, 0.5, -7),
	BorderSizePixel = 0,
	ZIndex = 5,
}, RemSw)
corner(RemKnob, 7)
label(RemRow, {
	Text = "Luu key",
	TextColor3 = C.Sub,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.new(0, 44, 0, 0),
	Size = UDim2.new(1, -44, 1, 0),
	ZIndex = 4,
})
RemRow.MouseButton1Click:Connect(function()
	remember = not remember
	tween(RemSw, TweenInfo.new(0.25), { BackgroundColor3 = remember and C.Accent or Color3.fromRGB(58, 55, 74) })
	tween(RemKnob, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = remember and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
	})
end)

local Status = label(Card, {
	Text = "",
	TextColor3 = C.Sub,
	TextSize = 12,
	Position = UDim2.new(0, 20, 0, 252),
	Size = UDim2.new(1, -40, 0, 18),
	ZIndex = 3,
})

local function makeButton(txt, x, w, primary)
	local b = new("TextButton", {
		BackgroundColor3 = primary and C.Accent2 or Color3.fromRGB(32, 29, 46),
		Position = UDim2.new(0, x, 0, 280),
		Size = UDim2.new(0, w, 0, 44),
		Text = txt,
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextColor3 = C.Text,
		AutoButtonColor = false,
		ZIndex = 3,
	}, Card)
	corner(b, 12)
	if primary then
		new("UIGradient", {
			Color = ColorSequence.new(Color3.fromRGB(160, 92, 250), Color3.fromRGB(100, 56, 205)),
			Rotation = 90,
		}, b)
	else
		new("UIStroke", { Color = C.Stroke, Thickness = 1 }, b)
	end
	local base = b.Size
	b.MouseEnter:Connect(function()
		tween(b, TweenInfo.new(0.15), { Size = UDim2.new(0, w + 6, 0, 46), Position = UDim2.new(0, x - 3, 0, 279) })
	end)
	b.MouseLeave:Connect(function()
		tween(b, TweenInfo.new(0.15), { Size = base, Position = UDim2.new(0, x, 0, 280) })
	end)
	b.MouseButton1Down:Connect(function()
		tween(b, TweenInfo.new(0.08), { Size = UDim2.new(0, w - 8, 0, 40), Position = UDim2.new(0, x + 4, 0, 282) })
	end)
	b.MouseButton1Up:Connect(function()
		tween(b, TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { Size = UDim2.new(0, w, 0, 44), Position = UDim2.new(0, x, 0, 280) })
	end)
	return b
end
local BtnVerify = makeButton("Verify Key", 36, 208, true)
local BtnGet = makeButton("Get Key", 254, 130, false)

label(Card, {
	Text = "Nox Hub  •  HWID " .. (HWID ~= "" and HWID:sub(1, 8) or "n/a"),
	TextColor3 = Color3.fromRGB(100, 96, 124),
	TextSize = 11,
	Position = UDim2.new(0, 0, 1, -26),
	Size = UDim2.new(1, 0, 0, 16),
	ZIndex = 3,
})

local btnClose = new("TextButton", {
	BackgroundTransparency = 1,
	Text = "✕",
	TextColor3 = C.Sub,
	Font = Enum.Font.GothamMedium,
	TextSize = 15,
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -14, 0, 10),
	Size = UDim2.new(0, 28, 0, 28),
	ZIndex = 6,
}, Card)

---------------------------------------------------------------- animations
local alive = true
local t0 = tick()
local loop
loop = RunService.RenderStepped:Connect(function()
	if not alive then
		loop:Disconnect()
		return
	end
	local t = tick() - t0
	RimGrad.Rotation = (t * 70) % 360
	LogoRing.Transparency = 0.45 + 0.3 * math.sin(t * 2.2)
	for _, g in ipairs(glows) do
		g.f.Position = UDim2.new(g.bx + 0.12 * math.sin(t * 0.6 + g.p), 0, g.by + 0.1 * math.cos(t * 0.5 + g.p), 0)
	end
end)

local function setStatus(txt, col)
	Status.Text = txt
	Status.TextColor3 = col or C.Sub
end

local function shake()
	local base = Root.Position
	for i = 1, 6 do
		local dx = (i % 2 == 0 and 1 or -1) * (14 - i * 2)
		tween(Root, TweenInfo.new(0.045), { Position = UDim2.new(base.X.Scale, base.X.Offset + dx, base.Y.Scale, base.Y.Offset) })
		task.wait(0.045)
	end
	tween(Root, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = base })
end

local function open()
	Root.Visible = true
	tween(Card, TweenInfo.new(0.3), { GroupTransparency = 0 })
	tween(Scale, TweenInfo.new(0.8, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { Scale = 1 })
end
local function closeGui(done)
	tween(Scale, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Scale = 0.05 })
	tween(Card, TweenInfo.new(0.35), { GroupTransparency = 1 })
	tween(Dim, TweenInfo.new(0.4), { BackgroundTransparency = 1 })
	task.delay(0.45, function()
		alive = false
		Gui:Destroy()
		if done then
			done()
		end
	end)
end

btnClose.MouseButton1Click:Connect(function()
	getgenv().NoxLoaderRunning = nil
	closeGui()
end)

-- drag
do
	local drag, start, startPos
	Card.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if not Input:IsFocused() then
				drag = true
				start = i.Position
				startPos = Root.Position
			end
		end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - start
			Root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			drag = false
		end
	end)
end

---------------------------------------------------------------- flow
local checking = false
local function attempt(key, silent)
	if checking then
		return
	end
	checking = true
	BtnVerify.Text = "Checking..."
	local dots = true
	task.spawn(function()
		local n = 0
		while dots do
			n = n % 3 + 1
			setStatus("Dang kiem tra key" .. string.rep(".", n), C.Sub)
			task.wait(0.3)
		end
	end)
	local ok, res = verifyKey(key)
	dots = false
	if not ok then
		BtnVerify.Text = "Verify Key"
		checking = false
		setStatus(tostring(res), C.Bad)
		tween(InputStroke, TweenInfo.new(0.2), { Color = C.Bad })
		task.spawn(shake)
		task.delay(1.2, function()
			tween(InputStroke, TweenInfo.new(0.3), { Color = C.Stroke })
		end)
		if silent then
			pcall(function()
				if isfile and isfile(CONFIG.SaveFile) then
					delfile(CONFIG.SaveFile)
				end
			end)
		end
		return
	end
	local lic = res
	if remember then
		saveKey(lic.Key)
	end
	local left = lic.Expires > 0 and math.max(0, lic.Expires - (os.time() + lic.Offset)) or nil
	local msg = left and string.format("Thanh cong - con %d ngay %d gio", math.floor(left / 86400), math.floor(left % 86400 / 3600))
		or "Thanh cong - key vinh vien"
	setStatus(msg, C.Good)
	BtnVerify.Text = "Loading..."
	tween(InputStroke, TweenInfo.new(0.3), { Color = C.Good })
	tween(LogoRing, TweenInfo.new(0.3), { Color = C.Good })
	task.wait(0.8)
	local okL, errL
	closeGui(function()
		okL, errL = launch(lic)
		if not okL then
			warn("[Nox] " .. tostring(errL))
			getgenv().NoxLoaderRunning = nil
			pcall(function()
				game:GetService("StarterGui"):SetCore("SendNotification", {
					Title = CONFIG.Name,
					Text = tostring(errL),
					Duration = 8,
				})
			end)
		else
			getgenv().NoxLoaderRunning = nil
		end
	end)
end

BtnVerify.MouseButton1Click:Connect(function()
	attempt(Input.Text, false)
end)
Input.FocusLost:Connect(function(enter)
	if enter then
		attempt(Input.Text, false)
	end
end)
BtnGet.MouseButton1Click:Connect(function()
	if setclipboard then
		setclipboard(CONFIG.GetKeyURL)
		setStatus("Da copy link lay key vao clipboard", C.Good)
	else
		setStatus(CONFIG.GetKeyURL, C.Sub)
	end
end)

open()

-- tu dong dung key da luu / getgenv().Key
task.spawn(function()
	task.wait(0.9)
	local pre = getgenv().Key
	if type(pre) ~= "string" or pre == "" or pre:match("^0+$") then
		pre = loadSavedKey()
	end
	if pre and pre ~= "" then
		Input.Text = pre
		attempt(pre, true)
	end
end)
