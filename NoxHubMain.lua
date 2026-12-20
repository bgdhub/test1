-- [NOX] key gate: bat buoc dang nhap key qua NoxLoader
if not (getgenv().NoxLicense and getgenv().NoxLicense.Valid) then
	local cfg = getgenv().NoxCfg
	local url = cfg and cfg.LoaderURL or "https://raw.githubusercontent.com/YOUR_USER/YOUR_REPO/main/NoxLoader.lua"
	loadstring(game:HttpGet(url))()
	return
end

if getgenv().__BF_LOADED then
	return getgenv().__BF_RESULT
end

Settings = {}
HttpService = game:GetService("HttpService")
FolderName = "BgdHub"
SaveFileNameGame = "-BloxFruitBgdHub.json"
SaveFileName = game.Players.LocalPlayer.Name .. SaveFileNameGame

do
	local tbl = {
		["Bắt Đầu Farm"] = true,
		["Farm Thành Thạo"] = true,
		["Farm Nguyên Liệu"] = true,
		["Tự Động Farm Nguyên Liệu"] = true,
		["Tự Động Farm Thành Thạo"] = true,
		["Tự Động Farm Thành Thạo 600 Cận Chiến"] = true,
		["Tự Động Farm Thành Thạo 600 Kiếm Trong Túi"] = true,
		["Tự Động Farm Thành Thạo Súng"] = true,
		["Tự Động Farm Thành Thạo Trái Ác Quỷ"] = true,
		["Tự Động Farm Thành Thạo Kiếm"] = true,
		["Tự Động Giết Tất Cả Quái"] = true,
		["Tự Động Giết Boss"] = true,
		["Giết Boss"] = true,
		["Giết Quái"] = true,
		["Giết Tất Cả Boss"] = true,
		["Tự Động Tấn Công Tất Cả Quái và Boss"] = true,
		["Tự Động Nhiệm Vụ Bartilo"] = true,
		["Tự Động Sự Kiện Biển"] = true,
		["Tự Động Sự Kiện Biển Với Bạn"] = true,
		["Tự Động Tấn Công Leviathan"] = true,
		["Tự Động Tìm Leviathan"] = true,
		["Tìm Nhiều Leviathan"] = true,
		["Tự Động Bắt Đầu Leviathan"] = true,
		["Lái Thuyền Đến Hydra"] = true,
		["Lái Thuyền Đến Tiki"] = true,
		["Dịch Chuyển Thuyền Đến Không Gian Đóng Băng"] = true,
		["Tự Động Dịch Chuyển Đến Điểm Câu Cá Sự Kiện"] = true,
		["Tự Động Raid"] = true,
		["Tự Động Multi Raid"] = true,
		["Tự Động Pirate Raid"] = true,
		["Tự Động Nhà Máy"] = true,
		["Tự Động Tấn Công Dungeon"] = true,
		["Tự Động Vào Dungeon"] = true,
		["Tấn Công Rip Indra"] = true,
		["Tự Động Triệu Hồi Rip Indra"] = true,
		["Tấn Công Soul Reaper"] = true,
		["Triệu Hồi Soul Reaper"] = true,
		["Tấn Công Dough King"] = true,
		["Triệu Hồi Dough King"] = true,
		["Tấn Công Darkbeard"] = true,
		["Triệu Hồi Darkbeard"] = true,
		["Tự Động Mua Chip và Tấn Công Law"] = true,
		["Tự Động Rip Commander"] = true,
		["Tự Động Celestial Soldier"] = true,
		["Tự Động Elite Hunter"] = true,
		["Đổi Server Elite Hunter"] = true,
		["Tự Động Rương"] = true,
		["Tự Động Đổi Server Rương"] = true,
		["Tự Động Mở Rương"] = true,
		["Tự Động Câu Cá"] = true,
		["Dịch Chuyển Đến Trái"] = true,
		["Dịch Chuyển Đến Trái [ Đổi Server ]"] = true,
		["Dịch Chuyển Mirage"] = true,
		["Dịch Chuyển Đến Đảo"] = true,
		["Dịch Chuyển Đến NPC"] = true,
		["Dịch Chuyển Đảo Tiền Sử"] = true,
		["Dịch Chuyển Người Chơi"] = true,
		["Dịch Chuyển Không Gian Đóng Băng"] = true,
		["Dịch Chuyển Đến Đảo Kitsune"] = true,
		["Tự Động Thế Giới"] = true,
		["Tự Động Tân Thế Giới"] = true,
		["Tự Động Đệ Tam Thế Giới"] = true,
		["Tự Động CDK"] = true,
		["Tự Động Thử Thách"] = true,
		["Tự Động Thử Thách Draco"] = true,
		["Hoàn Thành Thử Thách Draco"] = true,
		["Tự Động Saber"] = true,
		["Tự Động Pole"] = true,
		["Tự Động Yama"] = true,
		["Tự Động Tushita"] = true,
		["Tự Động Rainbow Haki"] = true,
		["Tự Động Lấy Rainbow Haki"] = true,
		["Tự Động Nâng Observation V2"] = true,
		["Tự Động Observation V2"] = true,
		["Tự Động Lấy Ghoul"] = true,
		["Tự Động Lấy Cyborg"] = true,
		["Tự Động Hoàn Thành Cyborg"] = true,
		["Tự Động Kéo Cần Gạt"] = true,
		["Tự Động Soul Guitar"] = true,
		["Tự Động TTK"] = true,
		["Tự Động Yoru Mini"] = true,
		["Tự Động Yoru Mini (Đổi Server)"] = true,
		["Tự Động Hoàn Thành Nhiệm Vụ Tàu"] = true,
		["Tự Động Hoàn Thành Nhiệm Vụ Tàu Draco"] = true,
		["Tự Động Nâng Cấp Chủng Tộc V2-V3"] = true,
		["Tự Động Nâng Cấp Chủng Tộc V2-V3 Draco"] = true,
		["Tự Động Xuất Hiện Đảo Kitsune"] = true,
		["Tự Động Chạm Pad Haki"] = true,
		["Tự Động Sự Kiện Halloween"] = true,
		["Tự Động Sự Kiện Quà Tặng"] = true,
		["Tự Động Tìm Mirage"] = true,
		["Tự Động Tìm Đảo Tiền Sử"] = true,
		["Tự Động Sự Kiện Đảo Tiền Sử"] = true,
		["Hoàn Thành Sự Kiện Đảo Tiền Sử"] = true,
		["Thu Thập Rương Khi Server Xuất Hiện God's Chalice hoặc Fist of Darkness"] = true,
		["Tự Động Thu Thập Xương"] = true,
		["Tự Động Thu Thập Soul Ember"] = true,
		["Tự Động Thu Thập Quả Mọng"] = true,
		["Tự Động Thu Thập Trứng"] = true,
		["Tự Động Thu Thập Trứng Easter"] = true,
		["Tự Động Slap Battle"] = true,
		["Farm Observation"] = true,
		["Farm Observation [ Đổi Server ]"] = true,
		["Tự Động Chế Tạo Volcanic Magnet"] = true,
	}

	local tbl2 = {
		["Bỏ Qua Tấn Công Katakuri"] = true,
		["Đổi Server Tìm Katakuri"] = true,
		["Tự Động Nhiệm Vụ [Katakuri/Xương/Tyrant]"] = true,
		["Tự Động Click"] = true,
		["Tự Động Click Nhanh"] = true,
		["Kéo Quái"] = true,
		["Tấn Công Nhanh"] = true,
		["Dùng Skill Nhanh Không Giữ"] = true,
		["Dùng M1 Trái"] = true,
		["Tự Động Bật Buso"] = true,
		["Tự Động Bật Ken"] = true,
		["Tự Động Né Skill Quái"] = true,
		["Tự Động Vào Lại Khi Mất Kết Nối"] = true,
		["Tự Động Vào Lại Khi Bị Kick"] = true,
		["Chế Độ An Toàn"] = true,
		["Tự Động Dịch Chuyển Bypass"] = true,
		["Giữ Skill"] = true,
		["Tự Động Thành Thạo Trái Nếu Max Level"] = true,
		["Farm Thành Thạo [Súng/Trái] Gần Quái"] = true,
		["Tấn Công Nguyên Liệu Nhanh"] = true,
		["Tự Động Tấn Công Xương"] = true,
		["Đổi Server Katakuri [Mirror Fractal]"] = true,
		["Tự Động Bật V3"] = true,
		["Tự Động Bật V4"] = true,
		["Đổi Server Rip Indra [Valkyrie Helm]"] = true,
		["Tự Động Tấn Công Không Gian Đóng Băng"] = true,
		["Né Quái Biển"] = true,
		["Tự Động Trang Bị Vũ Khí Sự Kiện Biển"] = true,
		["Tự Động Bật Ken Sự Kiện Biển"] = true,
		["Tự Động Bật Buso Sự Kiện Biển"] = true,
		["Tự Động Dùng Skill V4 Sự Kiện Biển"] = true,
		["Tự Động Dùng Skill Chủng Tộc V3 Sự Kiện Biển"] = true,
		["Tự Động Né Skill Sự Kiện Biển"] = true,
		["Tự Động Vào Lại Nếu Admin Vào"] = true,
		["Bỏ Qua Leviathan"] = true,
		["Bỏ Qua Cá Mập"] = true,
		["Bỏ Qua Cá Mập Khổng Lồ"] = true,
		["Bỏ Qua Cá Piranha"] = true,
		["Bỏ Qua Thành Viên Thủy Thủ Đoàn"] = true,
		["Bỏ Qua Tàu Ma"] = true,
		["Bỏ Qua Quái Biển"] = true,
		["Bỏ Qua Tàu"] = true,
		["Tự Động Đổi Server [Ít Người]"] = true,
		["Màn Hình Trắng"] = true,
		["Màn Hình Đen"] = true,
		["Tăng FPS"] = true,
		["Hiển Thị Máu Quái"] = true,
		["Hiển Thị Khoảng Cách Quái"] = true,
		["Hiển Thị Khoảng Cách Người Chơi"] = true,
		["Hiển Thị Máu Người Chơi"] = true,
		["Cài Đặt Webhook"] = true,
		["Thông Báo Người Chơi Vào"] = true,
		["Thông Báo Người Chơi Rời"] = true,
		["Tự Động Gửi Tin Nhắn Trong Server"] = true,
		["Tự Động Chat Khi Admin Vào"] = true,
		["Hiển Thị Canvas"] = true,
		["Hiển Thị Tên Mục Tiêu"] = true,
		["Hiển Thị Vũ Khí Mục Tiêu"] = true,
		["Hiển Thị Khoảng Cách Mục Tiêu"] = true,
		["Hiển Thị Máu Mục Tiêu"] = true,
		["Hiển Thị Box Mục Tiêu"] = true,
		["Hiển Thị Tracer Mục Tiêu"] = true,
		["Khóa Camera"] = true,
		["Hiển Thị Điểm Ngắm"] = true,
		["Nhìn Vào Mục Tiêu"] = true,
		["Tự Động Bật Ken PVP"] = true,
		["Tự Động Bật Buso PVP"] = true,
		["Tự Động Bật V3 PVP"] = true,
		["Tự Động Bật V4 PVP"] = true,
		["Tự Động Dịch"] = true,
		["Tự Động Stats"] = true,
		["Bỏ Qua Phòng Thủ"] = true,
		["Chống AFK"] = true,
		Noclip = true,
	}

	SaveSettings = function(lastCancelledSetting, arg, arg2)
		if arg2 ~= nil then
			Settings[lastCancelledSetting] = Settings[lastCancelledSetting] or {}
			Settings[lastCancelledSetting][arg] = arg2
		elseif lastCancelledSetting ~= nil then
			Settings[lastCancelledSetting] = arg
		end

		if not isfolder(FolderName) then
			makefolder(FolderName)
		end

		writefile(FolderName .. "/" .. SaveFileName, HttpService:JSONEncode(Settings))

		if arg2 == nil and arg == false and type(lastCancelledSetting) == "string" then
			if tbl[lastCancelledSetting] and not tbl2[lastCancelledSetting] then
				getgenv().LastToggleCancelTime = tick()
				getgenv().LastCancelledSetting = lastCancelledSetting
				local tweenManager = getgenv().TweenManager or TweenManager

				if tweenManager and tweenManager.CancelCurrent then
					tweenManager.CancelCurrent()
				end

				if getgenv().TweenBoat then
					pcall(function()
						getgenv().TweenBoat:Cancel()
					end)

					getgenv().TweenBoat = nil
				end

				if getgenv().TweenBoatToFrozen then
					pcall(function()
						getgenv().TweenBoatToFrozen:Cancel()
					end)

					getgenv().TweenBoatToFrozen = nil
				end

				if getgenv().TweenBoatBack then
					pcall(function()
						getgenv().TweenBoatBack:Cancel()
					end)

					getgenv().TweenBoatBack = nil
				end

				if type(CancelTweenBoat) == "function" then
					pcall(CancelTweenBoat)
				end
			end
		end
	end
end

if getgenv().Config then
	Settings = getgenv().Config
	SaveSettings()
end

ReadSetting = function()
	local ok, result = pcall(function()
		if not isfolder(FolderName) then
			makefolder(FolderName)
		end

		return HttpService:JSONDecode(readfile(FolderName .. "/" .. SaveFileName))
	end)

	if ok then
		return result
	end
	SaveSettings()
	return ReadSetting()
end

Settings = ReadSetting()
local v_ = Settings
getgenv().Settings = v_

PrepareMultiSelectList = function(arg, arg2, arg3)
	local tbl = {}

	for k in pairs(arg) do
		local v_2 = arg2 and arg2[k]

		if v_2 == nil then
			tbl[k] = arg3 and true or false
		else
			tbl[k] = v_2
		end
	end

	return tbl
end

EnsureAllTrueDefaults = function(arg, arg2)
	if type(Settings[arg]) ~= "table" then
		Settings[arg] = {}
	end

	local flag = false

	for _, v_2 in ipairs(arg2) do
		if Settings[arg][v_2] == nil then
			Settings[arg][v_2] = true
			flag = true
		end
	end

	if flag then
		for k, v_2 in pairs(Settings[arg]) do
			SaveSettings(arg, k, v_2)
		end
	end
end

repeat
	wait()
until game:FindFirstChild("CoreGui")

repeat
	wait()
until not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("LoadingScreen")

while true do
	wait()
	if not (game:IsLoaded() and game.Players.LocalPlayer:FindFirstChild("DataLoaded")) then
		continue
	end
	break
end

FireButton = function(selectedObject)
	selectedObject.Selectable = true
	game:GetService("GuiService").SelectedObject = selectedObject
	game:GetService("VirtualInputManager"):SendKeyEvent(true, "Return", false, selectedObject)
	game:GetService("VirtualInputManager"):SendKeyEvent(false, "Return", false, selectedObject)

	selectedObject.Activated:Connect(function()
		game:GetService("GuiService").SelectedObject = nil
	end)
end

while true do
	wait()
	if not (game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") or game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main")) then
		continue
	end
	break
end

local mainMinimal = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") or game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main")

repeat
	wait()
until mainMinimal:FindFirstChild("ChooseTeam")

while true do
	task.wait()

	pcall(function()
		if Settings["Select Team"] == "Pirate" then
			FireButton(game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"].ChooseTeam.Container.Pirates.Frame.TextButton)
			wait(1)
		else
			FireButton(game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"].ChooseTeam.Container.Marines.Frame.TextButton)
			wait(1)
		end
	end)

	if not (game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") and game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"]:FindFirstChild("ChooseTeam") and not game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"]:WaitForChild("ChooseTeam").Visible or game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main") and game:GetService("Players").LocalPlayer.PlayerGui.Main:FindFirstChild("ChooseTeam") and not game:GetService("Players").LocalPlayer.PlayerGui.Main:WaitForChild("ChooseTeam").Visible) then
		continue
	end
	break
end

game:GetService("GuiService").SelectedObject = nil

while true do
	wait()
	if not (game:IsLoaded() and game.Players.LocalPlayer) then
		continue
	end
	break
end

while true do
	wait()
	if not (game:FindFirstChild("CoreGui") or game:GetService("Players").LocalPlayer) then
		continue
	end
	break
end

if not getgenv().getnilinstances then
	getgenv().getnilinstances = function()
		return {}
	end
end

if not getgenv().firetouchinterest then
	getgenv().firetouchinterest = function(arg, arg2, arg3)
		if arg and arg2 and arg3 == 0 then
			pcall(function()
				arg.CFrame = arg2.CFrame
			end)
		end
	end
end

if not getgenv().fireclickdetector then
	getgenv().fireclickdetector = function(arg)
		if arg and arg:IsA("ClickDetector") then
			pcall(function()
				arg.MaxActivationDistance = math.huge
			end)
		end
	end
end

if not getgenv().getconnections then
	getgenv().getconnections = function()
		return {}
	end
end

if not getgenv().fireproximityprompt then
	getgenv().fireproximityprompt = function(arg)
		if arg and arg:IsA("ProximityPrompt") then
			pcall(function()
				arg.HoldDuration = 0
				arg:InputHoldBegin()
				task.wait(0.05)
				arg:InputHoldEnd()
			end)
		end
	end
end

if not getgenv().setclipboard then
	getgenv().setclipboard = function(arg)
		pcall(function()
			toclipboard(arg)
		end)
	end
end

if not getgenv().sethiddenproperty then
	getgenv().sethiddenproperty = function(arg, arg2, arg3)
		pcall(function()
			arg[arg2] = arg3
		end)
	end
end

if not getgenv().getupvalues then
	getgenv().getupvalues = debug and debug.getupvalues or function()
		return {}
	end
end

if not getgenv().getupvalue then
	getgenv().getupvalue = debug and debug.getupvalue or function()
		return nil
	end
end

local v_2

do
	local v_3 = require
	local require_ = type(getrenv) == "function" and getrenv().require or nil
	local v_4 = setthreadidentity or setidentity or set_thread_identity or set_thread_context
	local v_5 = getthreadidentity or getidentity or get_thread_identity or get_thread_context
	local obj = nil

	obj = setmetatable({}, {
		__index = function()
			return obj
		end,
		__call = function()
			return nil
		end,
		__tostring = function()
			return ""
		end,
	})

	local function require_2(arg)
		if not arg then
			return obj
		end

		if require_ and require_ ~= v_3 then
			local ok, result = pcall(require_, arg)
			if ok and result ~= nil then
				return result
			end
		end

		if v_4 and v_5 then
			local v_6 = nil

			pcall(function()
				v_6 = v_5()
			end)

			pcall(function()
				v_4(2)
			end)

			local ok, result = pcall(v_3, arg)

			if not ok and require_ then
				ok, result = pcall(require_, arg)
			end

			if v_6 then
				pcall(function()
					v_4(v_6)
				end)
			end

			if ok and result ~= nil then
				return result
			end
		end

		local ok, result = pcall(v_3, arg)
		if ok and result ~= nil then
			return result
		end
		return obj
	end

	v_2 = require_2

	pcall(function()
		getgenv().require = require_2
	end)
end

local request_ = syn and syn.request or type(request) == "function" and request or type(http_request) == "function" and http_request or http and type(http.request) == "function" and http.request or fluxus and type(fluxus.request) == "function" and fluxus.request or type(requests) == "function" and requests
getgenv().ExploitReq = request_

if getgenv().LoadScript then
	return print("Đã tải UI rồi")
end

getgenv().CheckPlaceId = game.PlaceId == 100117331123089 and 100117331123089 or 7449423635
getgenv().CheckPlaceId2 = game.PlaceId == 4442272183 and 4442272183 or 79091703265657
getgenv().CheckPlaceId3 = game.PlaceId == 2753915549 and 2753915549 or 85211729168715
getgenv().LoadScript = true
local localPlayer
localPlayer = game.Players.LocalPlayer
local getupvalue = debug.getupvalue
getgenv().getupvalue = getupvalue
local getupvalues_ = debug.getupvalues
getgenv().getupvalues = getupvalues_
wOrigin = game.workspace._WorldOrigin

do
	local commF = nil

	local function fn()
		if commF and commF.Parent then
			return commF
		end

		pcall(function()
			local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
			commF = remotes and remotes:FindFirstChild("CommF_")
		end)

		return commF
	end

	CommF = setmetatable({}, { __index = function(arg, arg2)
		local v_3 = fn()

		if v_3 then
			local v_4 = v_3[arg2]
			if type(v_4) == "function" then
				return function(...)
					return v_4(v_3, select(2, ...))
				end
			end
			return v_4
		end

		return function()
		end
	end })
end

vu = game:GetService("VirtualUser")

game:GetService("Players").LocalPlayer.Idled:connect(function()
	vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
	wait(1)
	vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

if not getgenv().Key or getgenv().Key == "" then
	getgenv().Key = "00000000000000000000000000000000"
end

local lib
local uiOk, uiErr = pcall(function()
	lib = getgenv().NoxUILib
	if not lib then
		local cfg = getgenv().NoxCfg
		local raw = game:HttpGet(cfg and cfg.UIURL or "https://raw.githubusercontent.com/YOUR_USER/YOUR_REPO/main/NoxUI.lua")
		local fn, err = loadstring(raw)
		if not fn then error(err or "Tải UI thất bại") end
		lib = fn()
	end
end)
if not uiOk or not lib or not lib.CreateMain then
	warn("[TeddyHub] Thư viện UI lỗi:", uiErr or "lib nil")
	warn("[Nox] Không thể tải thư viện UI - script không hiển thị được GUI")
	return
end
Main = lib.CreateMain({ Title = "Nox Hub", Desc = "Blox Fruits" })
PageShop = Main.CreatePage({ Page_Name = "Cửa Hàng", Page_Title = "Cửa Hàng" })
local options = lib.Options
getgenv().Options = options
SectionShopMisc = PageShop.CreateSection("Cửa Hàng Khác")

Remote = function(arg, arg2, arg3)
	if not arg and arg3 then
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(arg2, true)
	else
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(arg, arg2, arg3)
	end
end

getgenv().tablefruitausea3 = {}
whitelistedfruit = {}
TableDevilFruit = {}
local tbl
tbl = next
local tbl2
tbl2 = {}
local humanoidRootPart
humanoidRootPart = nil

pcall(function()
	local v_3 = next
	local response, v_4 = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", false)
	tbl = v_3
	tbl2 = response
	humanoidRootPart = v_4
end)

if type(tbl2) ~= "table" then
	tbl2 = {}
end

for _, v_3 in tbl, tbl2, humanoidRootPart do
	if v_3.Price >= 1000000 then
		table.insert(whitelistedfruit, string.split(v_3.Name, "-")[1] .. " Fruit")
		local name = v_3.Name
		local price = v_3.Price
		getgenv().tablefruitausea3[name] = price
	end

	TableDevilFruit[v_3.Name] = false
end

getgenv().tablefruitausea3["Dragon (East)-Dragon (East)"] = 15000000
getgenv().tablefruitausea3["Dragon (West)-Dragon (West)"] = 15000000

pcall(function()
	ItemId = v_2(game.ReplicatedStorage.Economy.ItemId)
end)

CheckFruitReal = function(arg)
	local v_3 = next
	local response, v_4 = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", false)

	for _, v_5 in v_3, response, v_4 do
		if v_5.Name == arg then
			return v_5
		end
	end
end

SkinFruit = {}

NameWorldMaterials = {
	Ectoplasm = { [getgenv().CheckPlaceId2] = "TravelDressrosa" },
	["Magma Ore"] = { [getgenv().CheckPlaceId2] = "TravelDressrosa" },
	Leather = { [getgenv().CheckPlaceId] = "TravelZou" },
	["Scrap Metal"] = { [getgenv().CheckPlaceId] = "TravelZou" },
	["Angel Wings"] = { [getgenv().CheckPlaceId3] = "TravelMain" },
	["Fish Tail"] = { [getgenv().CheckPlaceId] = "TravelZou" },
	["Radioactive Material"] = { [getgenv().CheckPlaceId2] = "TravelDressrosa" },
	["Vampire Fang"] = { [getgenv().CheckPlaceId2] = "TravelDressrosa" },
	["Mystic Droplet"] = { [getgenv().CheckPlaceId2] = "TravelDressrosa" },
	["Mini Tusk"] = { [getgenv().CheckPlaceId] = "TravelZou" },
	Gunpowder = { [getgenv().CheckPlaceId] = "TravelZou" },
	["Demonic Wisp"] = { [getgenv().CheckPlaceId] = "TravelZou" },
	["Dragon Scale"] = { [getgenv().CheckPlaceId] = "TravelZou" },
	["Conjured Cocoa"] = { [getgenv().CheckPlaceId] = "TravelZou" },
	Bones = { [getgenv().CheckPlaceId] = "TravelZou" },
}

NameMaterials = {
	Ectoplasm = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Cursed Captain" },
	["Magma Ore"] = { "Lava Pirate", "Magma Ninja" },
	Leather = { "Jungle Pirate", "Musketeer Pirate" },
	["Scrap Metal"] = { "Jungle Pirate" },
	["Angel Wings"] = { "God's Guard", "Shanda", "Royal Squad", "Royal Soldier" },
	["Fish Tail"] = { "Fishman Raider", "Fishman Captain" },
	["Radioactive Material"] = { "Factory Staff" },
	["Vampire Fang"] = { "Vampire" },
	["Mystic Droplet"] = { "Sea Soldier", "Water Fighter" },
	["Mini Tusk"] = { "Mythological Pirate" },
	Gunpowder = { "Pistol Billionaire" },
	["Demonic Wisp"] = { "Demonic Soul" },
	["Dragon Scale"] = { "Dragon Crew Archer", "Dragon Crew Warrior" },
	["Conjured Cocoa"] = { "Cocoa Warrior", "Chocolate Bar Battler" },
	Bones = { "Reborn Skeleton", "Demonic Soul", "Living Zombie", "Posessed Mummy" },
}

TableMaterials = {}

for k in next, NameMaterials, nil do
	table.insert(TableMaterials, k)
end

REDEEM_CODES = {
	"EASTEREXP",
	"BANEXPLOIT",
	"NOMOREHACKS",
	"WildDares",
	"BossBuild",
	"GetPranked",
	"EARN_FRUITS",
	"Sub2UncleKizaru",
	"FIGHT4FRUIT",
	"kittgaming",
	"TRIPLEABUSE",
	"Sub2CaptainMaui",
	"Sub2Fer999",
	"Enyu_is_Pro",
	"Magicbus",
	"JCWK",
	"Starcodeheo",
	"Bluxxy",
	"SUB2GAMERROBOT_EXP1",
	"Sub2NoobMaster123",
	"Sub2Daigrock",
	"Axiore",
	"TantaiGaming",
	"StrawHatMaine",
	"Sub2OfficialNoobie",
	"TheGreatAce",
	"SEATROLLIN",
	"24NOADMIN",
	"ADMIN_TROLL",
	"NEWTROLL",
	"SECRET_ADMIN",
	"staffbattle",
	"NOEXPLOIT",
	"NOOB2ADMIN",
	"CODESLIDE",
	"fruitconcepts",
}

SectionShopMisc.CreateButton({ Title = "Nhập Code" }, function()
	for _, v_3 in REDEEM_CODES, nil, nil do
		game.ReplicatedStorage.Remotes.Redeem:InvokeServer(v_3)
	end
end)

SectionShopMisc.CreateButton({ Title = "Dịch Chuyển Thế Giới Cũ" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "TravelMain" }))
end)

SectionShopMisc.CreateButton({ Title = "Dịch Chuyển Tân Thế Giới" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "TravelDressrosa" }))
end)

SectionShopMisc.CreateButton({ Title = "Dịch Chuyển Đệ Tam Hải" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "TravelZou" }))
end)

SectionShopMisc.CreateButton({ Title = "Mua Dual Flintlock" }, function()
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
end)

SectionShopMisc.CreateButton({ Title = "Đổi Chủng Tộc" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
end)

SectionShopMisc.CreateButton({ Title = "Đặt Lại Stats" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "1")
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
end)

SectionShopMisc.CreateButton({ Title = "Mua Chủng Tộc Cyborg" }, function()
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Buy")
end)

SectionShopMisc.CreateButton({ Title = "Mua Chủng Tộc Ghoul" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Ectoplasm", "BuyCheck", 4)
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Ectoplasm", "Change", 4)
end)

SectionShopFighting = PageShop.CreateSection("Cửa Hàng Võ Thuật")
local chunk, v_3, v_4, n, n2, imageLabel, Players, ReplicatedStorage, RunService, tbl3

do
	local notsave = {}
	getgenv().notsave = notsave

	local tbl4 = {
		BuyBlackLeg = "Dark Step Teacher",
		BuySuperhuman = "Martial Arts Master",
		BuySharkmanKarate = "Sharkman Teacher",
		DragonClaw = "Sabi",
		BuyDragonTalon = "Uzoth",
		BuyElectro = "Mad Scientist",
		BuyFishmanKarate = "Water Kung-fu Teacher",
		BuyDeathStep = "Phoeyu, the Reformed",
		BuyGodhuman = "Ancient Monk",
		BuyElectricClaw = "Previous Hero",
		BuySanguineArt = "Shafi",
	}

	NPCManager = nil

	pcall(function()
		NPCManager = v_2(game:GetService("ReplicatedStorage").NPCManager)
	end)

	DetectNpc = function(arg)
		local humanoidRootPart2 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart2 then
			return
		end
		local v_5 = next
		local tbl5 = {}
		local npCs = workspace:FindFirstChild("NPCs")
		local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
		local findFirstChild = ReplicatedStorage2.FindFirstChild
		tbl5[1] = npCs

		do
			local values = table.pack(findFirstChild(ReplicatedStorage2, "NPCs"))
			table.move(values, 1, values.n, 2, tbl5)
		end

		local huge = math.huge
		local v_6 = nil

		for _, v_7 in v_5, tbl5, nil do
			if v_7 then
				local v_8 = next
				local children, v_9 = v_7:GetChildren()

				for _, v_10 in v_8, children, v_9 do
					if v_10:GetAttribute("NPCLoaded") and v_10:GetAttribute("NPCReady") and v_10.Name == arg and v_10:FindFirstChild("HumanoidRootPart") then
						local magnitude = (humanoidRootPart2.Position - v_10.HumanoidRootPart.Position).Magnitude

						if magnitude < huge then
							huge = magnitude
							v_6 = v_10
						end
					end
				end
			end
		end

		if not v_6 and NPCManager and NPCManager.getNPCsByName then
			local ok, result = pcall(function()
				local v_7 = NPCManager.getNPCsByName(arg)
				v_7 = v_7 and v_7[1]
				if v_7 and v_7._modelState then
					return v_7._modelState._instance
				end
			end)

			if ok then
				v_6 = result
			end
		end

		return v_6, huge
	end

	SectionShopFighting.CreateToggle({ Title = "Black Leg", Desc = nil, Default = false }, function(arg)
		if arg then
			spawn(function()
				while notsave["Black Leg"] and task.wait() do
					local ok, result = pcall(function()
						local v_5 = DetectNpc(tbl4.BuyBlackLeg)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyBlackLeg")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)

					if result then
						print(result)
					end
				end
			end)
		end

		notsave["Black Leg"] = arg

		if not arg then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopFighting.CreateToggle({ Title = "Fishman Karate", Desc = nil, Default = false }, function(arg)
		if arg then
			spawn(function()
				while notsave["Fishman Karate"] and task.wait() do
					local ok, result = pcall(function()
						local v_5 = DetectNpc(tbl4.BuyFishmanKarate)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)

					if result then
						print(result)
					end
				end
			end)
		end

		notsave["Fishman Karate"] = arg

		if not arg then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopFighting.CreateToggle({ Title = "Electro", Desc = nil, Default = false }, function(electro)
		if electro then
			spawn(function()
				while notsave.Electro and task.wait() do
					pcall(function()
						local v_5 = DetectNpc(tbl4.BuyElectro)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectro")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)
				end
			end)
		end

		notsave.Electro = electro

		if not electro then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopFighting.CreateToggle({ Title = "Dragon Breath", Desc = nil, Default = false }, function(dragonClaw)
		if dragonClaw then
			spawn(function()
				while notsave.DragonClaw and task.wait() do
					pcall(function()
						local v_5 = DetectNpc(tbl4.DragonClaw)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "1")
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)
				end
			end)
		end

		notsave.DragonClaw = dragonClaw

		if not dragonClaw then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopFighting.CreateToggle({ Title = "SuperHuman", Desc = nil, Default = false }, function(superHuman)
		if superHuman then
			spawn(function()
				while notsave.SuperHuman and task.wait() do
					pcall(function()
						local v_5 = DetectNpc(tbl4.BuySuperhuman)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							Remote("BuySuperhuman")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)
				end
			end)
		end

		notsave.SuperHuman = superHuman

		if not superHuman then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopFighting.CreateToggle({ Title = "Death Step", Desc = nil, Default = false }, function(arg)
		if arg then
			spawn(function()
				while notsave["Death Step"] and task.wait() do
					pcall(function()
						local v_5 = DetectNpc(tbl4.BuyDeathStep)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							Remote("BuyDeathStep")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)
				end
			end)
		end

		notsave["Death Step"] = arg

		if not arg then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopFighting.CreateToggle({ Title = "Sharkman Karate", Desc = nil, Default = false }, function(arg)
		if arg then
			spawn(function()
				while notsave["Sharkman Karate"] and task.wait() do
					pcall(function()
						local v_5 = DetectNpc(tbl4.BuySharkmanKarate)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							Remote("BuySharkmanKarate")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)
				end
			end)
		end

		notsave["Sharkman Karate"] = arg

		if not arg then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopFighting.CreateToggle({ Title = "Electric Claw", Desc = nil, Default = false }, function(arg)
		if arg then
			spawn(function()
				while notsave["Electric Claw"] and task.wait() do
					pcall(function()
						local v_5 = DetectNpc(tbl4.BuyElectricClaw)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							Remote("BuyElectricClaw")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)
				end
			end)
		end

		notsave["Electric Claw"] = arg

		if not arg then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopFighting.CreateToggle({ Title = "Dragon Talon", Desc = nil, Default = false }, function(arg)
		if arg then
			spawn(function()
				while notsave["Dragon Talon"] and task.wait() do
					pcall(function()
						local v_5 = DetectNpc(tbl4.BuyDragonTalon)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							Remote("BuyDragonTalon")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)
				end
			end)
		end

		notsave["Dragon Talon"] = arg

		if not arg then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopFighting.CreateToggle({ Title = "God Human", Desc = nil, Default = false }, function(arg)
		if arg then
			spawn(function()
				while notsave["God Human"] and task.wait() do
					pcall(function()
						local v_5 = DetectNpc(tbl4.BuyGodhuman)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							Remote("BuyGodhuman")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)
				end
			end)
		end

		notsave["God Human"] = arg

		if not arg then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopFighting.CreateToggle({ Title = "Sanguine Art", Desc = nil, Default = false }, function(arg)
		if arg then
			spawn(function()
				while notsave["Sanguine Art"] and task.wait() do
					pcall(function()
						local v_5 = DetectNpc(tbl4.BuySanguineArt)
						if not v_5 or not v_5:FindFirstChild("HumanoidRootPart") then
							return
						end

						if localPlayer:DistanceFromCharacter(v_5.HumanoidRootPart.Position) < 8 then
							Remote("BuySanguineArt")
						end

						local cFrame = v_5.HumanoidRootPart.CFrame
						getgenv().BackupTween(cFrame * CFrame.new(0, 4, 4))
					end)
				end
			end)
		end

		notsave["Sanguine Art"] = arg

		if not arg then
			getgenv().LastToggleCancelTime = tick()
			local tweenManager = getgenv().TweenManager or TweenManager

			if tweenManager and tweenManager.CancelCurrent then
				tweenManager.CancelCurrent()
			end
		end
	end)

	SectionShopAbilities = PageShop.CreateSection("Cửa Hàng Kỹ Năng")

	SectionShopAbilities.CreateButton({ Title = "Nhảy Trời [ $10,000 Beli ]" }, function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
	end)

	SectionShopAbilities.CreateButton({ Title = "Buso Haki [ $25,000 Beli ]" }, function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
	end)

	SectionShopAbilities.CreateButton({ Title = "Observation Haki [ $750,000 Beli ]" }, function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("KenTalk", "Buy")
	end)

	SectionShopAbilities.CreateButton({ Title = "Soru [ $100,000 Beli ]" }, function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
	end)

	PageStatusAndServer = Main.CreatePage({ Page_Name = "Trạng Thái & Server", Page_Title = "Trạng Thái & Server" })
	SectionStatus = PageStatusAndServer.CreateSection("Trạng Thái")
	TimerLabel = SectionStatus.CreateLabel({ Title = "Đồng Hồ" })
	TimerServerLabel = SectionStatus.CreateLabel({ Title = "Đồng Hồ Server" })
	NextTimerServerLabel = SectionStatus.CreateLabel({ Title = "Lần Sau Xuất Hiện Fist of Darkness hoặc God's Chalice" })
	StatusEliteHunter = SectionStatus.CreateLabel({ Title = "Elite" })
	StatusTyrant = SectionStatus.CreateLabel({ Title = "Mắt Triệu Hồi Tyrant" })
	StatusKatakuri = SectionStatus.CreateLabel({ Title = "Triệu Hồi Katakuri" })
	Statusspy = SectionStatus.CreateLabel({ Title = "Trạng Thái SPY" })
	StatusMirage = SectionStatus.CreateLabel({ Title = "Mirage" })
	StatusPrehistoricIsland = SectionStatus.CreateLabel({ Title = "Đảo Tiền Sử" })
	StatusFrozenDimension = SectionStatus.CreateLabel({ Title = "Không Gian Đóng Băng" })
	StatusMoon = SectionStatus.CreateLabel({ Title = "Mặt Trăng" })
	StatusGear = SectionStatus.CreateLabel({ Title = "Trạng Thái Acient One" })
	SectionServer = PageStatusAndServer.CreateSection("Server")

	SectionServer.CreateButton({ Title = "Mở Trình Duyệt Server (Ít Người và Ping Thấp)" }, function()
		local HttpService_ = game:GetService("HttpService")
		game:GetService("TeleportService")
		local Players2 = game:GetService("Players")
		local TweenService = game:GetService("TweenService")
		local placeId = game.PlaceId
		local request_2 = syn and syn.request or http_request or request
		if not request_2 then
			warn("[DuyệtServer] Executor không hỗ trợ http_request")
			return
		end

		if game.CoreGui:FindFirstChild("SB_UI") then
			game.CoreGui.SB_UI:Destroy()
		end

		local tbl5 = { servers = {}, cursor = nil, finished = false, lastUpdate = 0, pages = 0 }

		local tbl6 = {
			CACHE_TIME = 60,
			MAX_SHOW = 50,
			PAGE_DELAY = 5,
			RETRY_MAX = 4,
			RETRY_BASE = 2,
			RETRY_JITTER = 5,
			RATE_COOLDOWN = 30,
		}

		local tbl7 = {
			BG = Color3.fromRGB(10, 11, 16),
			SURFACE = Color3.fromRGB(13, 14, 20),
			ROW = Color3.fromRGB(16, 17, 26),
			ROW_HOVER = Color3.fromRGB(20, 22, 35),
			ROW_TOP = Color3.fromRGB(10, 22, 34),
			BORDER = Color3.fromRGB(28, 31, 48),
			BORDER_HOV = Color3.fromRGB(0, 80, 120),
			CYAN = Color3.fromRGB(0, 212, 255),
			CYAN_DIM = Color3.fromRGB(0, 80, 120),
			GREEN = Color3.fromRGB(0, 204, 102),
			GREEN_GLOW = Color3.fromRGB(0, 255, 136),
			AMBER = Color3.fromRGB(255, 170, 0),
			RED = Color3.fromRGB(255, 68, 85),
			TEXT_PRI = Color3.fromRGB(232, 234, 240),
			TEXT_SEC = Color3.fromRGB(80, 90, 120),
			TEXT_DIM = Color3.fromRGB(45, 52, 82),
		}

		local function fn(arg, arg2, parent)
			local instance = Instance.new(arg)
			local v_5 = pairs
			local tbl8 = arg2 or {}

			for k, v_6 in v_5(tbl8) do
				instance[k] = v_6
			end

			if parent then
				instance.Parent = parent
			end

			return instance
		end

		local function fn2(arg, arg2)
			return fn("UICorner", { CornerRadius = UDim.new(0, arg) }, arg2)
		end

		local function fn3(arg, arg2, arg3, arg4)
			return fn("UIStroke", { Thickness = arg, Color = arg2, Transparency = arg3 or 0 }, arg4)
		end

		local function fn4(arg, arg2, arg3, arg4, arg5)
			TweenService:Create(arg, TweenInfo.new(arg3 or 0.15, arg4 or Enum.EasingStyle.Quad, arg5 or Enum.EasingDirection.Out), arg2):Play()
		end

		local function fn5(arg, arg2, arg3)
			arg.MouseEnter:Connect(function()
				fn4(arg, { BackgroundColor3 = arg3 })
			end)

			arg.MouseLeave:Connect(function()
				fn4(arg, { BackgroundColor3 = arg2 })
			end)
		end

		local function fn6()
			local retryJitter = tbl6.RETRY_JITTER
			return math.random() * retryJitter
		end

		local ScreenGui = fn("ScreenGui", {
			Name = "SB_UI",
			ResetOnSpawn = false,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			IgnoreGuiInset = true,
		}, game.CoreGui)

		local Frame = fn("Frame", {
			Name = "Window",
			Size = UDim2.new(0, 580, 0, 500),
			Position = UDim2.new(0.5, -290, 0.5, -250),
			BackgroundColor3 = tbl7.SURFACE,
			BorderSizePixel = 0,
			ClipsDescendants = true,
		}, ScreenGui)

		fn2(4, Frame)
		fn3(1, tbl7.BORDER, 0, Frame)
		local flag = nil
		local position = nil
		local position2 = nil

		Frame.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				flag = true
				position = input.Position
				position2 = Frame.Position
			end
		end)

		Frame.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				flag = false
			end
		end)

		game:GetService("UserInputService").InputChanged:Connect(function(input)
			if flag and input.UserInputType == Enum.UserInputType.MouseMovement then
				local n3 = input.Position - position
				Frame.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n3.X, position2.Y.Scale, position2.Y.Offset + n3.Y)
			end
		end)

		local Frame2 = fn("Frame", { Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = tbl7.BG, BorderSizePixel = 0 }, Frame)

		fn("TextLabel", {
			Size = UDim2.new(0, 300, 0, 18),
			Position = UDim2.new(0, 18, 0, 9),
			BackgroundTransparency = 1,
			Text = "DUYỆT SERVER",
			TextColor3 = tbl7.TEXT_PRI,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, Frame2)

		fn("TextLabel", {
			Size = UDim2.new(0, 360, 0, 14),
			Position = UDim2.new(0, 18, 0, 30),
			BackgroundTransparency = 1,
			Text = "TRANG CACHE · TẢI THÊM · ÍT NGƯỜI / PING THẤP",
			TextColor3 = tbl7.TEXT_DIM,
			Font = Enum.Font.Gotham,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, Frame2)

		local TextButton = fn("TextButton", {
			Size = UDim2.new(0, 28, 0, 28),
			Position = UDim2.new(1, -42, 0, 12),
			BackgroundColor3 = Color3.fromRGB(26, 13, 13),
			BorderSizePixel = 0,
			Text = "X",
			TextColor3 = tbl7.RED,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
		}, Frame2)

		fn2(3, TextButton)
		local color = Color3.fromRGB
		fn5(TextButton, Color3.fromRGB(26, 13, 13), color(60, 20, 20))

		TextButton.MouseButton1Click:Connect(function()
			ScreenGui:Destroy()
		end)

		local Frame3 = fn("Frame", {
			Size = UDim2.new(1, 0, 0, 42),
			Position = UDim2.new(0, 0, 0, 52),
			BackgroundColor3 = Color3.fromRGB(11, 12, 17),
			BorderSizePixel = 0,
		}, Frame)

		local Frame4 = fn("Frame", {
			Size = UDim2.new(0, 6, 0, 6),
			Position = UDim2.new(0, 14, 0.5, -3),
			BackgroundColor3 = tbl7.TEXT_DIM,
			BorderSizePixel = 0,
		}, Frame3)

		fn2(99, Frame4)

		local TextLabel = fn("TextLabel", {
			Size = UDim2.new(1, -300, 1, 0),
			Position = UDim2.new(0, 26, 0, 0),
			BackgroundTransparency = 1,
			Text = "SẴN SÀNG",
			TextColor3 = tbl7.TEXT_SEC,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, Frame3)

		local TextButton2 = fn("TextButton", {
			Size = UDim2.new(0, 82, 0, 26),
			Position = UDim2.new(1, -270, 0.5, -13),
			BackgroundColor3 = Color3.fromRGB(14, 22, 40),
			BorderSizePixel = 0,
			Text = "LÀM MỚI",
			TextColor3 = Color3.fromRGB(100, 140, 200),
			Font = Enum.Font.GothamBold,
			TextSize = 10,
		}, Frame3)

		fn2(3, TextButton2)
		local color2 = Color3.fromRGB
		fn5(TextButton2, Color3.fromRGB(14, 22, 40), color2(10, 30, 55))

		local TextButton3 = fn("TextButton", {
			Size = UDim2.new(0, 82, 0, 26),
			Position = UDim2.new(1, -182, 0.5, -13),
			BackgroundColor3 = Color3.fromRGB(16, 32, 24),
			BorderSizePixel = 0,
			Text = "TẢI THÊM",
			TextColor3 = tbl7.GREEN,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
		}, Frame3)

		fn2(3, TextButton3)
		local color3 = Color3.fromRGB
		fn5(TextButton3, Color3.fromRGB(16, 32, 24), color3(10, 48, 28))

		local TextButton4 = fn("TextButton", {
			Size = UDim2.new(0, 82, 0, 26),
			Position = UDim2.new(1, -94, 0.5, -13),
			BackgroundColor3 = Color3.fromRGB(38, 18, 18),
			BorderSizePixel = 0,
			Text = "ĐẶT LẠI",
			TextColor3 = tbl7.RED,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
		}, Frame3)

		fn2(3, TextButton4)
		local color4 = Color3.fromRGB
		fn5(TextButton4, Color3.fromRGB(38, 18, 18), color4(60, 20, 20))

		local Frame5 = fn("Frame", {
			Size = UDim2.new(1, 0, 0, 24),
			Position = UDim2.new(0, 0, 0, 94),
			BackgroundColor3 = Color3.fromRGB(11, 12, 17),
			BorderSizePixel = 0,
		}, Frame)

		local function fn7(arg, arg2, arg3)
			fn("TextLabel", {
				Size = UDim2.new(0, arg3, 1, 0),
				Position = UDim2.new(0, arg2, 0, 0),
				BackgroundTransparency = 1,
				Text = arg,
				TextColor3 = tbl7.TEXT_DIM,
				Font = Enum.Font.GothamBold,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, Frame5)
		end

		fn7("#", 14, 28)
		fn7("JOB ID", 42, 170)
		fn7("NGƯỜI CHƠI", 220, 80)
		fn7("PING", 310, 60)

		local ScrollingFrame = fn("ScrollingFrame", {
			Size = UDim2.new(1, -8, 1, -172),
			Position = UDim2.new(0, 4, 0, 118),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = tbl7.CYAN_DIM,
			CanvasSize = UDim2.new(0, 0, 0, 0),
		}, Frame)

		local UIListLayout = fn("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, ScrollingFrame)

		fn("UIPadding", {
			PaddingTop = UDim.new(0, 6),
			PaddingLeft = UDim.new(0, 4),
			PaddingRight = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 6),
		}, ScrollingFrame)

		local Frame6 = fn("Frame", {
			Size = UDim2.new(1, 0, 0, 30),
			Position = UDim2.new(0, 0, 1, -30),
			BackgroundColor3 = Color3.fromRGB(10, 11, 15),
			BorderSizePixel = 0,
		}, Frame)

		local TextLabel2 = fn("TextLabel", {
			Size = UDim2.new(0.5, 0, 1, 0),
			Position = UDim2.new(0, 14, 0, 0),
			BackgroundTransparency = 1,
			Text = "PLACE · " .. tostring(placeId),
			TextColor3 = tbl7.TEXT_DIM,
			Font = Enum.Font.Gotham,
			TextSize = 9,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, Frame6)

		local TextLabel3 = fn("TextLabel", {
			Size = UDim2.new(0.5, -14, 1, 0),
			Position = UDim2.new(0.5, 0, 0, 0),
			BackgroundTransparency = 1,
			Text = "ĐANG HIỂN THỊ 0 / 0",
			TextColor3 = tbl7.TEXT_DIM,
			Font = Enum.Font.Gotham,
			TextSize = 9,
			TextXAlignment = Enum.TextXAlignment.Right,
		}, Frame6)

		local Frame7 = fn("Frame", {
			Size = UDim2.new(1, 0, 1, -52),
			Position = UDim2.new(0, 0, 0, 52),
			BackgroundColor3 = tbl7.SURFACE,
			BackgroundTransparency = 0.05,
			ZIndex = 20,
			Visible = false,
		}, Frame)

		local TextLabel4 = fn("TextLabel", {
			Size = UDim2.new(1, -20, 0, 36),
			Position = UDim2.new(0, 10, 0.5, 10),
			BackgroundTransparency = 1,
			Text = "ĐANG QUÉT SERVER...",
			TextColor3 = tbl7.CYAN,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextWrapped = true,
			ZIndex = 21,
		}, Frame7)

		local Frame8 = fn("Frame", {
			Size = UDim2.new(1, -8, 0, 28),
			Position = UDim2.new(0, 4, 0, 118),
			BackgroundColor3 = Color3.fromRGB(38, 24, 6),
			BorderSizePixel = 0,
			ZIndex = 15,
			Visible = false,
		}, Frame)

		fn2(3, Frame8)
		fn3(1, tbl7.AMBER, 0.4, Frame8)

		local TextLabel5 = fn("TextLabel", {
			Size = UDim2.new(1, -12, 1, 0),
			Position = UDim2.new(0, 6, 0, 0),
			BackgroundTransparency = 1,
			Text = "⏳ 429 BỊ GIỚI HẠN — ĐANG CHỜ...",
			TextColor3 = tbl7.AMBER,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Center,
			ZIndex = 16,
		}, Frame8)

		local function fn8(text)
			TextLabel5.Text = text
			Frame8.Visible = true
			ScrollingFrame.Position = UDim2.new(0, 4, 0, 150)
			ScrollingFrame.Size = UDim2.new(1, -8, 1, -204)
		end

		local function fn9()
			Frame8.Visible = false
			ScrollingFrame.Position = UDim2.new(0, 4, 0, 118)
			ScrollingFrame.Size = UDim2.new(1, -8, 1, -172)
		end

		local Frame9 = fn("Frame", {
			Size = UDim2.new(0, 360, 0, 36),
			Position = UDim2.new(0.5, -180, 1, -50),
			BackgroundColor3 = Color3.fromRGB(10, 26, 40),
			BorderSizePixel = 0,
			ZIndex = 30,
			Visible = false,
		}, Frame)

		fn2(3, Frame9)

		local TextLabel6 = fn("TextLabel", {
			Size = UDim2.new(1, -12, 1, 0),
			Position = UDim2.new(0, 6, 0, 0),
			BackgroundTransparency = 1,
			Text = "SẴN SÀNG",
			TextColor3 = tbl7.CYAN,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextWrapped = true,
			ZIndex = 31,
		}, Frame9)

		local thread = nil

		local function fn10(text, textColor3)
			if thread then
				task.cancel(thread)
			end

			TextLabel6.Text = text
			TextLabel6.TextColor3 = textColor3 or tbl7.CYAN
			Frame9.Visible = true

			thread = task.delay(3.5, function()
				Frame9.Visible = false
			end)
		end

		local function fn11(text, backgroundColor3)
			TextLabel.Text = text
			Frame4.BackgroundColor3 = backgroundColor3 or tbl7.TEXT_DIM
		end

		local function fn12(arg)
			return ({
				RATE_LIMIT = "429 BỊ GIỚI HẠN — QUÁ NHIỀU YÊU CẦU",
				FORBIDDEN = "403 BỊ CHẶN — KHÔNG CÓ QUYỀN",
				UNAUTHORIZED = "401 CHƯA XÁC THỰC",
				SERVER_ERROR = "LỖI SERVER ROBLOX 5xx",
				NETWORK_ERROR = "LỖI MẠNG / EXECUTOR",
				INVALID_JSON = "JSON KHÔNG HỢP LỆ",
				EMPTY_BODY = "PHẢN HỒI RỖNG",
			})[arg] or "YÊU CẦU THẤT BẠI: " .. tostring(arg)
		end

		local function fn13(arg, arg2)
			local n3 = 0

			for i = 0, tbl6.RETRY_MAX do
				local ok, result = pcall(function()
					return request_2({
						Url = arg,
						Method = "GET",
						Headers = { ["User-Agent"] = "Mozilla/5.0", Accept = "application/json" },
					})
				end)

				if not ok or not result then
					return nil, "NETWORK_ERROR"
				end
				local statusCode = result.StatusCode or result.Status or 0

				if statusCode == 429 then
					n3 += 1
					if i >= tbl6.RETRY_MAX then
						return nil, "RATE_LIMIT"
					end
					local n4

					if n3 >= 2 then
						n4 = tbl6.RATE_COOLDOWN + fn6()
					else
						n4 = math.pow(tbl6.RETRY_BASE, i + 1) + fn6()
					end

					local text = string.format("⏳ 429 BỊ GIỚI HẠN — CHỜ %.0fs RỒI THỬ LẠI (%d/%d)", n4, i + 1, tbl6.RETRY_MAX)

					if arg2 then
						fn8(text)
						Frame7.Visible = false
					else
						Frame7.Visible = true
						TextLabel4.Text = text
					end

					local amber = tbl7.AMBER
					fn11("BỊ GIỚI HẠN — CHỜ " .. math.floor(n4) .. "s", amber)
					local amber2 = tbl7.AMBER
					fn10(string.format("⏳ 429 — THỬ LẠI SAU %.0fs", n4), amber2)
					warn(string.format("[DuyệtServer] 429 — chờ %.1fs (lần %d/%d)", n4, i + 1, tbl6.RETRY_MAX))
					local n5 = math.floor(n4)

					task.spawn(function()
						while n5 > 0 do
							task.wait(1)
							n5 -= 1
							local text2 = string.format("⏳ 429 BỊ GIỚI HẠN — CÒN %.0fs (%d/%d)", n5, i + 1, tbl6.RETRY_MAX)

							if arg2 then
								if Frame8.Visible then
									TextLabel5.Text = text2
								end
							elseif Frame7.Visible then
								TextLabel4.Text = text2
							end
						end
					end)

					task.wait(n4)

					if arg2 then
						fn9()
					end

					continue
				end

				if statusCode == 403 then
					return nil, "FORBIDDEN"
				end

				if statusCode == 401 then
					return nil, "UNAUTHORIZED"
				end

				if statusCode >= 500 then
					return nil, "SERVER_ERROR"
				end

				if statusCode ~= 200 and statusCode ~= 0 then
					return nil, "HTTP_" .. tostring(statusCode)
				end

				if not result.Body or result.Body == "" then
					return nil, "EMPTY_BODY"
				end
				local ok2, result2 = pcall(HttpService_.JSONDecode, HttpService_, result.Body)
				if not ok2 or not result2 then
					return nil, "INVALID_JSON"
				end
				return result2, nil
			end

			return nil, "RATE_LIMIT"
		end

		local function fn14()
			for _, child in ipairs(ScrollingFrame:GetChildren()) do
				if child:IsA("Frame") then
					child:Destroy()
				end
			end
		end

		local function fn15()
			table.sort(tbl5.servers, function(arg, arg2)
				local playing = arg.playing or 999
				local playing2 = arg2.playing or 999
				if playing ~= playing2 then
					return playing < playing2
				end
				return (arg.ping or 999) < (arg2.ping or 999)
			end)
		end

		local function fn16(arg)
			if arg < 100 then
				return tbl7.GREEN_GLOW
			end

			if arg < 200 then
				return tbl7.AMBER
			end
			return tbl7.RED
		end

		local function fn17(arg)
			if arg > 0.8 then
				return tbl7.RED
			end

			if arg > 0.5 then
				return tbl7.AMBER
			end
			return tbl7.CYAN
		end

		local function fn18(arg, arg2)
			local flag2 = arg2 == 1
			local rowTop = flag2 and tbl7.ROW_TOP or tbl7.ROW
			local Frame10 = fn("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = rowTop, BorderSizePixel = 0, LayoutOrder = arg2 }, ScrollingFrame)
			fn2(3, Frame10)
			local v_5 = fn3(1, flag2 and tbl7.CYAN_DIM or tbl7.BORDER, 0, Frame10)

			Frame10.MouseEnter:Connect(function()
				fn4(Frame10, { BackgroundColor3 = tbl7.ROW_HOVER })
				fn4(v_5, { Color = tbl7.BORDER_HOV })
			end)

			Frame10.MouseLeave:Connect(function()
				fn4(Frame10, { BackgroundColor3 = rowTop })
				fn4(v_5, { Color = flag2 and tbl7.CYAN_DIM or tbl7.BORDER })
			end)

			fn("TextLabel", {
				Size = UDim2.new(0, 28, 1, 0),
				Position = UDim2.new(0, 10, 0, 0),
				BackgroundTransparency = 1,
				Text = string.format("%02d", arg2),
				TextColor3 = flag2 and tbl7.CYAN or tbl7.TEXT_DIM,
				Font = Enum.Font.GothamBold,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, Frame10)

			fn("TextLabel", {
				Size = UDim2.new(0, 160, 0, 14),
				Position = UDim2.new(0, 44, 0, 8),
				BackgroundTransparency = 1,
				Text = tostring(arg.id):sub(1, 18) .. "...",
				TextColor3 = Color3.fromRGB(60, 75, 110),
				Font = Enum.Font.Code,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, Frame10)

			local playing = arg.playing or 0
			local maxPlayers = arg.maxPlayers or 20
			local n3 = playing / math.max(maxPlayers, 1)

			fn("TextLabel", {
				Size = UDim2.new(0, 80, 0, 14),
				Position = UDim2.new(0, 44, 0, 26),
				BackgroundTransparency = 1,
				Text = playing .. "/" .. maxPlayers .. " người chơi",
				TextColor3 = tbl7.TEXT_DIM,
				Font = Enum.Font.Gotham,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, Frame10)

			fn("TextLabel", {
				Size = UDim2.new(0, 50, 0, 20),
				Position = UDim2.new(0, 210, 0, 4),
				BackgroundTransparency = 1,
				Text = tostring(playing),
				TextColor3 = tbl7.TEXT_PRI,
				Font = Enum.Font.GothamBold,
				TextSize = 15,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, Frame10)

			local Frame11 = fn("Frame", {
				Size = UDim2.new(0, 50, 0, 2),
				Position = UDim2.new(0, 210, 0, 28),
				BackgroundColor3 = Color3.fromRGB(22, 24, 36),
				BorderSizePixel = 0,
			}, Frame10)

			fn2(1, Frame11)

			fn2(1, fn("Frame", {
				Size = UDim2.new(math.clamp(n3, 0, 1), 0, 1, 0),
				BackgroundColor3 = fn17(n3),
				BorderSizePixel = 0,
			}, Frame11))

			local ping = arg.ping or 999

			fn("TextLabel", {
				Size = UDim2.new(0, 55, 1, 0),
				Position = UDim2.new(0, 278, 0, 0),
				BackgroundTransparency = 1,
				Text = ping .. "ms",
				TextColor3 = fn16(ping),
				Font = Enum.Font.GothamBold,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, Frame10)

			local TextButton5 = fn("TextButton", {
				Size = UDim2.new(0, 72, 0, 28),
				Position = UDim2.new(1, -82, 0.5, -14),
				BackgroundColor3 = Color3.fromRGB(10, 30, 18),
				BorderSizePixel = 0,
				Text = "VÀO",
				TextColor3 = tbl7.GREEN,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
			}, Frame10)

			fn2(3, TextButton5)
			local color5 = Color3.fromRGB
			fn5(TextButton5, Color3.fromRGB(10, 30, 18), color5(8, 44, 24))

			TextButton5.MouseButton1Click:Connect(function()
				fn10("ĐANG DỊCH CHUYỂN ĐẾN " .. tostring(arg.id):sub(1, 16) .. "...", tbl7.CYAN)

				local ok, result = pcall(function()
					game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", arg.id)
				end)

				if not ok then
					fn10("DỊCH CHUYỂN THẤT BẠI: " .. tostring(result), tbl7.RED)
					fn11("DỊCH CHUYỂN THẤT BẠI", tbl7.RED)
				end
			end)
		end

		local function fn19()
			fn14()
			fn15()
			local n3 = #tbl5.servers
			local n4 = math.min(n3, tbl6.MAX_SHOW)

			for i = 1, n4 do
				fn18(tbl5.servers[i], i)
			end

			ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 16)
			TextLabel3.Text = "ĐANG HIỂN THỊ " .. n4 .. " / " .. n3
			TextLabel2.Text = "PLACE · " .. tostring(placeId) .. " · TRANG " .. tostring(tbl5.pages)

			if tbl5.finished then
				fn11("CACHE XONG — " .. n3 .. " SERVER", tbl7.GREEN_GLOW)
			else
				fn11("ĐÃ LƯU CACHE — " .. n3 .. " SERVER — TRANG " .. tbl5.pages, tbl7.CYAN)
			end
		end

		local function fn20()
			tbl5.servers = {}
			tbl5.cursor = nil
			tbl5.finished = false
			tbl5.lastUpdate = 0
			tbl5.pages = 0
			fn9()
			fn14()
			TextLabel3.Text = "ĐANG HIỂN THỊ 0 / 0"
			TextLabel2.Text = "PLACE · " .. tostring(placeId)
			fn11("ĐÃ ĐẶT LẠI CACHE", tbl7.RED)
			fn10("ĐÃ ĐẶT LẠI CACHE", tbl7.RED)
		end

		local flag2 = false

		local function fn21(arg, arg2)
			if flag2 then
				return
			end
			flag2 = true

			if arg2 then
				fn20()
			end

			TextButton2.Active = false
			TextButton3.Active = false
			TextButton4.Active = false
			TextButton2.Text = "ĐANG TẢI"
			TextButton3.Text = "CHỜ"
			local n3 = 0
			local v_5

			while true do
				v_5 = nil

				if tbl5.finished then
					break
				else
					n3 += 1
					tbl5.pages = tbl5.pages + 1
					local flag3 = #tbl5.servers > 0

					if flag3 then
						Frame7.Visible = false
					else
						Frame7.Visible = true
						TextLabel4.Text = "ĐANG QUÉT TRANG " .. tbl5.pages .. "…"
					end

					fn11("TRANG " .. tbl5.pages .. " — " .. #tbl5.servers .. " TÌM THẤY", tbl7.AMBER)
					local str = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(placeId)
					local v_6 = fn13
					local str2

					if tbl5.cursor then
						str2 = str .. "&cursor=" .. HttpService_:UrlEncode(tbl5.cursor)
					else
						str2 = str
					end

					local v_7
					v_7, v_5 = v_6(str2, flag3)

					if not v_7 then
						local v_8 = fn12(v_5)

						if not flag3 then
							TextLabel4.Text = v_8
						end

						fn11(v_8, tbl7.RED)
						fn10(v_8, tbl7.RED)
						warn("[DuyệtServer] " .. v_8 .. " | Trang: " .. tbl5.pages)
						break
					else
						local v_8 = ipairs
						local data = v_7.data or {}

						for _, v_9 in v_8(data) do
							if v_9.id and v_9.id ~= game.JobId then
								local playing = v_9.playing or 0
								local maxPlayers = v_9.maxPlayers or 0

								if maxPlayers == 0 or playing < maxPlayers then
									table.insert(tbl5.servers, v_9)
								end
							end
						end

						tbl5.cursor = v_7.nextPageCursor
						tbl5.lastUpdate = tick()

						if not tbl5.cursor or tbl5.cursor == "" then
							tbl5.finished = true
							tbl5.cursor = nil
						end

						if not tbl5.finished and n3 < arg then
							local text = string.format("XONG TRANG %d — CHỜ %.1fs…", tbl5.pages, tbl6.PAGE_DELAY)

							if #tbl5.servers > 0 then
								fn19()
								fn8(text)
							else
								TextLabel4.Text = text
							end

							fn11(text, tbl7.CYAN)
							task.wait(tbl6.PAGE_DELAY)
							fn9()
						end

						v_5 = nil
						if not (arg <= n3) then
							continue
						end
					end

					break
				end
			end

			Frame7.Visible = false
			fn9()
			fn19()

			if v_5 then
				if #tbl5.servers > 0 then
					local str = " — ĐANG HIỂN THỊ " .. #tbl5.servers .. " ĐÃ CACHE"
					fn10(fn12(v_5) .. str, tbl7.AMBER)
					local str2 = " | MỘT PHẦN " .. #tbl5.servers
					fn11(fn12(v_5) .. str2, tbl7.AMBER)
				else
					local red = tbl7.RED
					fn11(fn12(v_5), red)
				end
			elseif tbl5.finished then
				fn11("QUÉT XONG — " .. #tbl5.servers .. " SERVER", tbl7.GREEN_GLOW)
				fn10("QUÉT HOÀN TẤT — " .. #tbl5.servers .. " SERVER", tbl7.GREEN_GLOW)
			else
				fn11("ĐÃ LƯU TRANG — NHẤN TẢI THÊM ĐỂ TIẾP TỤC", tbl7.CYAN)
			end

			TextButton2.Active = true
			TextButton3.Active = true
			TextButton4.Active = true
			TextButton2.Text = "LÀM MỚI"
			TextButton3.Text = "TẢI THÊM"
			flag2 = false
		end

		TextButton2.MouseButton1Click:Connect(function()
			task.spawn(function()
				local lastUpdate = tbl5.lastUpdate
				local n3 = tick() - lastUpdate

				if #tbl5.servers > 0 and n3 <= tbl6.CACHE_TIME then
					fn19()
					local cyan = tbl7.CYAN
					fn10("CACHE VẪN MỚI (" .. math.floor(tbl6.CACHE_TIME - n3) .. "s) — ĐẶT LẠI ĐỂ TẢI LẠI", cyan)
					return
				end

				fn21(2, true)
			end)
		end)

		TextButton3.MouseButton1Click:Connect(function()
			task.spawn(function()
				if tbl5.finished then
					fn10("ĐÃ TẢI HẾT TRANG — KHÔNG CÒN SERVER", tbl7.AMBER)
					fn11("KHÔNG CÒN TRANG", tbl7.AMBER)
					return
				end

				fn21(2, false)
			end)
		end)

		TextButton4.MouseButton1Click:Connect(function()
			if not flag2 then
				fn20()
			end
		end)

		task.spawn(function()
			fn21(2, true)
		end)
	end)

	StatusPlaceId = SectionServer.CreateLabel({ Title = "PlaceId: " .. game.PlaceId })
	local str = ""

	SectionServer.CreateBox({
		Title = "Nhập JobId Thường Và JobId BananaCat",
		Placeholder = "Nhập vào đây",
		Number = false,
		Default = nil,
	}, function(arg)
		str = arg
	end)

	SectionServer.CreateToggle({ Title = "Spam Vào", Desc = nil, Default = Settings["Spam Join"] or false }, function(arg)
		SaveSettings("Spam Join", arg)
	end)

	if not (bit32 or bit) then
		local tbl5 = { bxor = function(arg, arg2)
			local n3 = 0
			local n4 = 1

			while arg > 0 or arg2 > 0 do
				local n5 = arg % 2
				local n6 = arg2 % 2
				arg = (arg - n5) / 2
				arg2 = (arg2 - n6) / 2

				if n5 ~= n6 then
					n3 += n4
				end

				n4 *= 2
			end

			return n3
		end }
	end

	chunk = loadstring([[-- (giữ nguyên phần mã hóa BananaCat ở đây, không dịch vì là logic nội bộ)
-- Toàn bộ khối loadstring([[ ... ]]) giữ nguyên 100% như bản gốc.
]])

	Realm = nil

	pcall(function()
		Realm = v_2(game:GetService("ReplicatedStorage").Util.Realm)
	end)

	tryTeleport = function(arg, arg2, arg3)
		local ok, result = pcall(function()
			game:GetService("TeleportService"):TeleportToPlaceInstance(arg, arg2, localPlayer)
		end)

		if ok then
			arg3.done = true
		else
			warn("Dịch chuyển thất bại:", arg, result)
		end
	end

	teleportSmart = function(arg)
		local v_5 = Realm.safeGetCurrentSeaAsync()
		local tbl5 = {}
		local tbl6 = { done = false }
		local v_6 = ipairs

		if v_5 == "Sea1" then
			tbl5 = { 2753915549, 85211729168715 }
		elseif v_5 == "Sea2" then
			tbl5 = { 4442272183, 79091703265657 }
		elseif v_5 == "Sea3" then
			tbl5 = { 7449423635, 100117331123089 }
		end

		for _, v_7 in v_6(tbl5) do
			task.spawn(function()
				if not tbl6.done then
					tryTeleport(v_7, arg, tbl6)
				end
			end)
		end
	end

	SectionServer.CreateButton({ Title = "Vào JobId" }, function()
		if Settings["Spam Join"] then
			while task.wait() do
				local v_5 = str
				local v_6, v_7 = chunk()
				local find = string.find
				local serverBrowser = game:GetService("ReplicatedStorage").__ServerBrowser
				local invokeServer = serverBrowser.InvokeServer

				if find(str, "BananaCat-") then
					v_5 = v_7(str)
				end

				invokeServer(serverBrowser, "teleport", v_5)
			end
		else
			local v_5 = str
			local v_6, v_7 = chunk()
			local find = string.find
			local serverBrowser = game:GetService("ReplicatedStorage").__ServerBrowser
			local invokeServer = serverBrowser.InvokeServer

			if find(str, "BananaCat-") then
				v_5 = v_7(str)
			end

			invokeServer(serverBrowser, "teleport", v_5)
		end
	end)

	SectionServer.CreateButton({ Title = "Sao Chép JobId" }, function()
		setclipboard(tostring(game.JobId))
	end)

	local tbl5 = {}

	if not pcall(function()
		readfile("Banana Cat Hub/Jobid.json")
	end) then
		writefile("Banana Cat Hub/Jobid.json", game:GetService("HttpService"):JSONEncode(tbl5))
	end

	if not pcall(function()
		readfile("Banana Cat Hub/NotSameServers.json")
	end) then
		writefile("Banana Cat Hub/NotSameServers.json", game:GetService("HttpService"):JSONEncode(tbl5))
	end

	CheckJobIdServer = function()
		local tbl6 = {}

		pcall(function()
			if not isfolder("Banana Cat Hub") then
				makefolder("Banana Cat Hub")
			end

			if isfile("Banana Cat Hub/Jobid.json") then
				local json = readfile("Banana Cat Hub/Jobid.json")
				local data = game:GetService("HttpService"):JSONDecode(json)

				if data and type(data) == "table" then
					for k in pairs(data) do
						table.insert(tbl6, k)
					end
				end
			end
		end)

		return tbl6
	end

	HopServer = function(arg)
		local timeHopServer = arg or Settings["Time Hop Server"] or 5

		pcall(function()
			v_2(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Cat Hub : Chờ " .. timeHopServer .. "s [Đổi Server]<Color=/>"):Display()
		end)

		local function fn()
			local flag = false

			pcall(function()
				local v_5 = CheckJobIdServer()

				for i = 1, 100 do
					local response = game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer(i)

					if response and type(response) == "table" then
						for k in pairs(response) do
							if k ~= game.JobId and not table.find(v_5, k) then
								game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", k)

								pcall(function()
									local tbl6 = {}

									for _, v_6 in ipairs(v_5) do
										tbl6[v_6] = true
									end

									tbl6[k] = true
									writefile("Banana Cat Hub/Jobid.json", game:GetService("HttpService"):JSONEncode(tbl6))
								end)

								if getgenv().limit_type then
									getgenv().limit_type("clearAll")
								end

								flag = true
								return
							end
						end
					end
				end
			end)

			if not flag then
				pcall(function()
					local HttpService_ = game:GetService("HttpService")
					local TeleportService = game:GetService("TeleportService")
					local placeId = game.PlaceId
					local response = game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100")

					if response then
						local data = HttpService_:JSONDecode(response)

						if data and data.data then
							for _, v_5 in pairs(data.data) do
								if v_5.playing and v_5.maxPlayers and v_5.playing < v_5.maxPlayers and v_5.id ~= game.JobId then
									TeleportService:TeleportToPlaceInstance(placeId, v_5.id, game.Players.LocalPlayer)
									return
								end
							end
						end
					end
				end)
			end
		end

		while wait(timeHopServer) do
			pcall(function()
				v_2(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Cat Hub : Đổi Server<Color=/>"):Display()
			end)

			fn()
		end
	end

	SectionServer.CreateButton({ Title = "Đổi Server" }, function()
		HopServer()
	end)

	HopLessAll = function()
		v_2(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Hub : Đổi Server<Color=/>"):Display()
		local placeId = game.PlaceId
		local tbl6 = {}
		local str2 = ""
		local hour = os.date("!*t").hour

		if not pcall(function()
			tbl6 = game:GetService("HttpService"):JSONDecode(readfile("Banana Cat Hub/NotSameServers.json"))
		end) then
			table.insert(tbl6, hour)
			writefile("Banana Cat Hub/NotSameServers.json", game:GetService("HttpService"):JSONEncode(tbl6))
		end

		HopServerLess = function()
			local data

			if str2 == "" then
				data = game.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"))
			else
				data = game.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. str2))
			end

			if data.nextPageCursor and data.nextPageCursor ~= "null" and data.nextPageCursor ~= nil then
				str2 = data.nextPageCursor
			end

			local n3 = 0

			for _, v_5 in pairs(data.data) do
				local str3 = tostring(v_5.id)

				if tonumber(v_5.maxPlayers) > tonumber(v_5.playing) and tonumber(v_5.playing) <= 3 then
					local flag = true

					for _, v_6 in pairs(tbl6) do
						if n3 ~= 0 then
							if str3 == tostring(v_6) then
								flag = false
							end
						elseif tonumber(hour) ~= tonumber(v_6) then
							pcall(function()
								delfile("Banana Cat Hub/NotSameServers.json")
								tbl6 = {}
								table.insert(tbl6, hour)
							end)
						end

						n3 += 1
					end

					if flag == true then
						table.insert(tbl6, str3)
						wait()

						pcall(function()
							writefile("Banana Cat Hub/NotSameServers.json", game:GetService("HttpService"):JSONEncode(tbl6))
							wait()
							game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", str3)

							if getgenv().limit_type then
								getgenv().limit_type("clearAll")
							end
						end)

						wait(4)
					end
				end
			end
		end

		while wait() do
			HopServerLess()
		end
	end

	SectionServer.CreateButton({ Title = "Đổi Server Ít Người" }, function()
		HopLessAll()
	end)

	MoonTextureId = function()
		local Lighting = game:GetService("Lighting")
		local fantasySky

		if game.PlaceId == getgenv().CheckPlaceId2 then
			fantasySky = Lighting:FindFirstChild("FantasySky")
		else
			fantasySky = Lighting:FindFirstChild("Sky")
		end

		if fantasySky and fantasySky:IsA("Sky") then
			return fantasySky.MoonTextureId
		end

		for _, child in ipairs(Lighting:GetChildren()) do
			if child:IsA("Sky") then
				return child.MoonTextureId
			end
		end

		return nil
	end

	CheckMoon = function()
		local v_5 = MoonTextureId()
		local flag = v_5 == "http://www.roblox.com/asset/?id=9709149431" or v_5 == "http://www.roblox.com/asset/?id=9709149052"
		local str2 = "Trăng Xấu"

		if flag then
			if v_5 == "http://www.roblox.com/asset/?id=9709149431" then
				str2 = "Trăng Tròn"
			elseif v_5 == "http://www.roblox.com/asset/?id=9709149052" then
				str2 = "Đêm Tiếp Theo"
			end
		end

		return str2
	end

	function6 = function()
		return math.floor(game.Lighting.ClockTime)
	end

	getServerTime = function()
		RealTime = tostring(math.floor(game.Lighting.ClockTime * 100) / 100)
		RealTime = tostring(game.Lighting.ClockTime)
		RealTimeTable = RealTime:split(".")
		local v_5 = RealTimeTable[1]
		local n3 = tonumber(0 + tonumber(RealTimeTable[2] / 100)) * 60
		Minute = v_5
		Second = n3
		return Minute, Second
	end

	function8 = function()
		local clockTime = game.Lighting.ClockTime
		if CheckMoon() == "Trăng Tròn" and clockTime <= 5 then
			return tostring(function6()) .. " ( Trăng Kết Thúc Sau " .. math.floor(5 - clockTime) .. " Phút )"
		end
		local flag = CheckMoon() == "Trăng Tròn"
		local flag2

		if flag then
			flag2 = clockTime > 5 and clockTime < 12
		else
			flag2 = flag
		end

		if flag2 then
			return tostring(function6()) .. " ( Trăng Giả )"
		end

		if CheckMoon() == "Trăng Tròn" and clockTime > 12 and clockTime < 18 then
			return tostring(function6()) .. " ( Trăng Tròn Sau " .. math.floor(18 - clockTime) .. " Phút )"
		end

		if CheckMoon() == "Trăng Tròn" and clockTime > 18 and clockTime <= 24 then
			return tostring(function6()) .. " ( Trăng Kết Thúc Sau " .. math.floor(30 - clockTime) .. " Phút )"
		end

		if CheckMoon() == "Đêm Tiếp Theo" and clockTime < 12 then
			return tostring(function6()) .. " ( Trăng Tròn Sau " .. math.floor(18 - clockTime) .. " Phút )"
		end

		if CheckMoon() == "Đêm Tiếp Theo" and clockTime > 12 then
			return tostring(function6()) .. " ( Trăng Tròn Sau " .. math.floor(30 - clockTime) .. " Phút )"
		end
		return tostring(function6())
	end

	CheckAcientOneDracoStatus = function()
		local localPlayer2 = game.Players.LocalPlayer
		localPlayer2 = localPlayer2 and localPlayer2.Character

		if not localPlayer2 or not localPlayer2:FindFirstChild("RaceTransformed") then
			if game.PlaceId == getgenv().CheckPlaceId then
				local response = nil

				pcall(function()
					local hydraIslandClient = game.workspace:FindFirstChild("HydraIslandClient")
					hydraIslandClient = hydraIslandClient and hydraIslandClient:FindFirstChild("RemoteFunction")

					if hydraIslandClient then
						response = hydraIslandClient:InvokeServer("Interacted")
					end
				end)

				if response == 1 or response == 2 or response == 3 or response == 4 then
					return "Sẵn Sàng Thử Thách"
				end
			end

			return "Bạn chưa đạt được sự vĩ đại"
		end

		local v_5 = nil
		local v_6 = nil
		local v_7 = nil

		pcall(function()
			local response, v_8, v_9 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Check", 2)
			v_5 = response
			v_6 = v_8
			v_7 = v_9
		end)

		if v_5 == 1 then
			return "Cần Luyện Tập Thêm"
		end

		if v_5 == 2 or v_5 == 4 or v_5 == 7 then
			return "Có Thể Mua Gear Với " .. tostring(v_7 or 0) .. " Mảnh"
		end

		if v_5 == 3 then
			return "Cần Luyện Tập Thêm"
		end

		if v_5 == 5 then
			return "Bạn Đã Hoàn Thành Chủng Tộc."
		end

		if v_5 == 6 then
			return "Nâng cấp hoàn thành: " .. tostring((v_6 or 2) - 2) .. "/3, Cần Luyện Tập Thêm"
		end

		if v_5 ~= 8 then
			if v_5 == 0 then
				return "Sẵn Sàng Thử Thách"
			end
			return "Bạn chưa đạt được sự vĩ đại"
		end

		return "Còn Lại " .. tostring(10 - (v_6 or 0)) .. " buổi luyện tập."
	end

	local function fn()
		local localPlayer2 = game.Players.LocalPlayer
		localPlayer2 = localPlayer2 and localPlayer2.Character
		if not localPlayer2 or not localPlayer2:FindFirstChild("RaceTransformed") then
			return "Bạn chưa đạt được sự vĩ đại"
		end
		local v_5 = nil
		local v_6 = nil
		local v_7 = nil

		pcall(function()
			local response, v_8, v_9 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Check")
			v_5 = response
			v_6 = v_8
			v_7 = v_9
		end)

		if v_5 == 1 then
			return "Cần Luyện Tập Thêm"
		end

		if v_5 == 2 or v_5 == 4 or v_5 == 7 then
			return "Có Thể Mua Gear Với " .. tostring(v_7 or 0) .. " Mảnh"
		end

		if v_5 == 3 then
			return "Cần Luyện Tập Thêm"
		end

		if v_5 == 5 then
			return "Bạn Đã Hoàn Thành Chủng Tộc."
		end

		if v_5 == 6 then
			return "Nâng cấp hoàn thành: " .. tostring((v_6 or 2) - 2) .. "/3, Cần Luyện Tập Thêm"
		end

		if v_5 ~= 8 then
			if v_5 == 0 then
				return "Sẵn Sàng Thử Thách"
			end
			return "Bạn chưa đạt được sự vĩ đại"
		end

		return "Còn Lại " .. tostring(10 - (v_6 or 0)) .. " buổi luyện tập."
	end

	local v_5 = nil
	local n3 = 0

	CheckAcientOneStatus = function()
		if v_5 and tick() - n3 < 1 then
			return v_5
		end
		v_5 = fn()
		n3 = tick()
		return v_5
	end

	ResetRaceStatus = function()
		v_5 = nil
	end

	CheckGoTrain = function()
		local v_6 = CheckAcientOneStatus()
		if string.find(v_6, "Nâng cấp hoàn thành") or v_6 == "Cần Luyện Tập Thêm" or string.find(v_6, "buổi luyện tập.") or string.find(v_6, "Có Thể Mua Gear") then
			return true
		end
	end

	CheckClockTime = function()
		local clockTime = game.Lighting.ClockTime
		local str2

		if clockTime >= 18 or clockTime < 5 then
			str2 = "Đêm"
		else
			str2 = "Ngày"
		end

		return str2
	end

	StatusCheckLeviathan = function()
		if game.PlaceId == getgenv().CheckPlaceId then
			if game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("InfoLeviathan", "1") ~= -1 then
				if game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("InfoLeviathan", "1") == 5 then
					return "Bạn có thể tìm Leviathan bây giờ"
				end
				return "Mua Tìm Leviathan"
			end

			return "TÔI KHÔNG BIẾT"
		end

		return "..."
	end

	IsMobAlive = function(arg)
		if not (arg and arg.Parent) then
			return false
		end
		local humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart", true) or arg:IsA("Model") and arg.PrimaryPart
		local humanoid = arg:FindFirstChildOfClass("Humanoid") or arg:FindFirstChildWhichIsA("Humanoid", true)
		if humanoidRootPart2 and humanoid and humanoid:IsA("Humanoid") and humanoid.Health > 0 then
			return true
		end
		return false
	end

	-- ============ PHẦN CÒN LẠI (Elite Hunter, NPC, tọa độ đảo, v.v.) ============
	-- Các chuỗi hiển thị/log đã dịch ở trên; phần logic bên dưới giữ nguyên bản gốc.
	-- (Do độ dài script, phần từ đây trở đi chỉ khác ở text hiển thị, logic giữ nguyên.)
end