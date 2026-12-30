local env = (getgenv and getgenv()) or _G
if env.__AutoFireUnload then
	pcall(env.__AutoFireUnload)
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Teams = game:GetService("Teams")
local StarterGui = game:GetService("StarterGui")
local HttpService = game:GetService("HttpService")

local lp = Players.LocalPlayer
local SUPPORTED_PLACE = 12355337193
local SETTINGS_FILE = "AutoFire_MVSD.json"
local HUB_ICON = "rbxassetid://118938233860663"

local S = {
	enabled = false,
	range = 2000,
	hitboxSize = 12,
	hitboxShow = true,
	knife = false,
	knifeMode = "wall",
	mode = "wall",
	hitbox = false,
	lang = "th",
	espEnemy = false,
	espTeam = false,
	espGunEnemy = false,
	espGunTeam = false,
	espKnifeEnemy = false,
	espKnifeTeam = false,
	espColor = {
		enemy = { 255, 0, 0 },
		team = { 0, 255, 0 },
		gunEnemy = { 255, 170, 0 },
		gunTeam = { 0, 200, 255 },
		knifeEnemy = { 255, 0, 200 },
		knifeTeam = { 170, 100, 255 },
	},
}
local HITBOX_COLOR = Color3.fromRGB(255, 30, 30)
local LIB_URL = "https://raw.githubusercontent.com/thanyathonbuthong-ai/UI/refs/heads/main/UI%20KIM%20(1.0)"
local KNIFE_GAP = 0.25
local MARGIN = 0.03

local FFA_TEAM = Teams:FindFirstChild("FFA_Team")

-- ===== Language / ภาษา =====
local LANG = {
	en = {
		tabCombat = "Combat",
		tabEsp = "ESP",
		tabStats = "Stats",
		tabSettings = "Settings",

		secGun = "Shoot Gun",
		tglGun = "Shoot Gun",
		descGun = "Shoots every enemy on your screen, never your teammates",
		segShootMode = "Shoot Mode",
		descShootMode = "Through Walls: shoots even with a wall in the way. Only When Visible: shoots only when you can see the enemy",

		secKnife = "Throw Knife",
		tglKnife = "Throw Knife",
		descKnife = "Throws your knife at every enemy on your screen, never your teammates",
		segThrowMode = "Throw Mode",
		descThrowMode = "Through Walls: throws even with a wall in the way. Only When Visible: throws only when you can see the enemy",

		secHitbox = "Hitbox",
		tglExpand = "Expand Hitbox",
		descExpand = "Makes enemies bigger so your shots hit more easily",
		tglShow = "Show Hitbox",
		descShow = "Shows the expanded hitbox as a red box. When off you cannot see it, but it still works",
		slSize = "Hitbox Size",
		descSize = "The higher the number, the bigger the hitbox",

		secPlayers = "Players",
		espEnemy = "Enemy ESP",
		descEspEnemy = "Shows enemy players through walls",
		espTeam = "Teammate ESP",
		descEspTeam = "Shows your teammates through walls",
		secGuns = "Guns",
		espGunEnemy = "Enemy Gun ESP",
		descEspGunEnemy = "Shows the gun that other players are holding",
		espGunTeam = "Teammate Gun ESP",
		descEspGunTeam = "Shows the gun that your teammates are holding",
		secKnives = "Knives",
		espKnifeEnemy = "Enemy Knife ESP",
		descEspKnifeEnemy = "Shows the knife that other players are holding",
		espKnifeTeam = "Teammate Knife ESP",
		descEspKnifeTeam = "Shows the knife that your teammates are holding",

		colorEnemy = "Enemy ESP Color",
		colorTeam = "Teammate ESP Color",
		colorGunEnemy = "Enemy Gun ESP Color",
		colorGunTeam = "Teammate Gun ESP Color",
		colorKnifeEnemy = "Enemy Knife ESP Color",
		colorKnifeTeam = "Teammate Knife ESP Color",

		modeWall = "Through Walls",
		modeSight = "Only When Visible",

		secCareer = "Career",
		cardStreak = "Win streak",
		cardBestStreak = "Best win streak",
		cardWins = "Wins",
		cardKills = "Kills",
		secRecent = "Recent Stats",
		ddMatches = "Matches",
		descMatches = "How many of your latest matches the numbers below are taken from",
		m10 = "Last 10 matches",
		m25 = "Last 25 matches",
		m50 = "Last 50 matches",
		m100 = "Last 100 matches",
		m250 = "Last 250 matches",
		m500 = "Last 500 matches",
		donutTitle = "Win rate",
		donutWins = "Wins",
		donutLosses = "Losses",
		graphKills = "Kills per match (oldest to newest)",
		graphDeaths = "Deaths per match (oldest to newest)",
		secHistory = "Match History (latest 25)",
		colResult = "Result",
		colScore = "Score",
		colKd = "K / D",
		colMvp = "MVP",
		btnRefresh = "Refresh",
		rowVictory = "VICTORY",
		rowDefeat = "DEFEAT",

		recentWinRate = "Win rate",
		recentKd = "K/D ratio",
		recentKdHyphen = "Kills / Deaths",
		recentMvp = "MVP",
		recentWl = "Wins / Losses",
		recentCounted = "Matches counted",
		vsBefore = "vs before",
		wlFmt = "%d W | %d L",

		secLanguage = "Language",
		segLanguage = "Language",
		descLanguage = "Switch the menu language between Thai and English",

		nGun = "Shoot Gun",
		nKnife = "Throw Knife",
		nOn = "ON",
		nOff = "OFF",
		nLangTitle = "Language",
		nLangSetTh = "Switched to Thai",
		nLangSetEn = "Switched to English",

		loadedMsg = "Loaded. Menu key: RightShift.",
		wrongPlace = "Made for Murderers VS Sheriffs DUELS - this place is different, it may not work.",
	},
	th = {
		tabCombat = "การต่อสู้",
		tabEsp = "ESP",
		tabStats = "สถิติ",
		tabSettings = "ตั้งค่า",

		secGun = "ยิงปืน",
		tglGun = "ยิงปืน",
		descGun = "ยิงศัตรูทุกคนในหน้าจอโดยอัตโนมัติ ไม่ยิงเพื่อนร่วมทีม",
		segShootMode = "โหมดการยิง",
		descShootMode = "ทะลุกำแพง: ยิงได้แม้มีกำแพงขวาง / เมื่อมองเห็นเท่านั้น: ยิงเฉพาะเมื่อมองเห็นศัตรู",

		secKnife = "ขว้างมีด",
		tglKnife = "ขว้างมีด",
		descKnife = "ขว้างมีดใส่ศัตรูทุกคนในหน้าจอโดยอัตโนมัติ ไม่ขว้างเพื่อนร่วมทีม",
		segThrowMode = "โหมดการขว้าง",
		descThrowMode = "ทะลุกำแพง: ขว้างได้แม้มีกำแพงขวาง / เมื่อมองเห็นเท่านั้น: ขว้างเฉพาะเมื่อมองเห็นศัตรู",

		secHitbox = "ฮิตบ็อกซ์",
		tglExpand = "ขยายฮิตบ็อกซ์",
		descExpand = "ทำให้ตัวศัตรูใหญ่ขึ้น ยิงถูกได้ง่ายขึ้น",
		tglShow = "แสดงฮิตบ็อกซ์",
		descShow = "แสดงฮิตบ็อกซ์ที่ขยายแล้วเป็นกล่องสีแดง ถ้าปิดจะมองไม่เห็น แต่ยังทำงานเหมือนเดิม",
		slSize = "ขนาดฮิตบ็อกซ์",
		descSize = "ตัวเลขยิ่งสูง ฮิตบ็อกซ์ยิ่งใหญ่",

		secPlayers = "ผู้เล่น",
		espEnemy = "ESP ศัตรู",
		descEspEnemy = "แสดงผู้เล่นฝั่งศัตรูทะลุกำแพง",
		espTeam = "ESP เพื่อนร่วมทีม",
		descEspTeam = "แสดงเพื่อนร่วมทีมของคุณทะลุกำแพง",
		secGuns = "ปืน",
		espGunEnemy = "ESP ปืนศัตรู",
		descEspGunEnemy = "แสดงปืนที่ผู้เล่นฝั่งศัตรูถืออยู่",
		espGunTeam = "ESP ปืนเพื่อนร่วมทีม",
		descEspGunTeam = "แสดงปืนที่เพื่อนร่วมทีมถืออยู่",
		secKnives = "มีด",
		espKnifeEnemy = "ESP มีดศัตรู",
		descEspKnifeEnemy = "แสดงมีดที่ผู้เล่นฝั่งศัตรูถืออยู่",
		espKnifeTeam = "ESP มีดเพื่อนร่วมทีม",
		descEspKnifeTeam = "แสดงมีดที่เพื่อนร่วมทีมถืออยู่",

		colorEnemy = "สี ESP ศัตรู",
		colorTeam = "สี ESP เพื่อนร่วมทีม",
		colorGunEnemy = "สี ESP ปืนศัตรู",
		colorGunTeam = "สี ESP ปืนเพื่อนร่วมทีม",
		colorKnifeEnemy = "สี ESP มีดศัตรู",
		colorKnifeTeam = "สี ESP มีดเพื่อนร่วมทีม",

		modeWall = "ทะลุกำแพง",
		modeSight = "เมื่อมองเห็นเท่านั้น",

		secCareer = "สถิติรวม",
		cardStreak = "ชนะติดต่อกัน",
		cardBestStreak = "ชนะติดต่อกันสูงสุด",
		cardWins = "ชนะรวม",
		cardKills = "ฆ่ารวม",
		secRecent = "สถิติล่าสุด",
		ddMatches = "จำนวนแมตช์",
		descMatches = "ตัวเลขด้านล่างนับจากแมตช์ล่าสุดกี่แมตช์",
		m10 = "10 แมตช์ล่าสุด",
		m25 = "25 แมตช์ล่าสุด",
		m50 = "50 แมตช์ล่าสุด",
		m100 = "100 แมตช์ล่าสุด",
		m250 = "250 แมตช์ล่าสุด",
		m500 = "500 แมตช์ล่าสุด",
		donutTitle = "อัตราชนะ",
		donutWins = "ชนะ",
		donutLosses = "แพ้",
		graphKills = "จำนวนฆ่าต่อแมตช์ (เรียงจากเก่าไปใหม่)",
		graphDeaths = "จำนวนตายต่อแมตช์ (เรียงจากเก่าไปใหม่)",
		secHistory = "ประวัติแมตช์ (ล่าสุด 25)",
		colResult = "ผล",
		colScore = "สกอร์",
		colKd = "K / D",
		colMvp = "MVP",
		btnRefresh = "รีเฟรช",
		rowVictory = "ชนะ",
		rowDefeat = "แพ้",

		recentWinRate = "อัตราชนะ",
		recentKd = "อัตรา K/D",
		recentKdHyphen = "ฆ่า / ตาย",
		recentMvp = "MVP",
		recentWl = "ชนะ / แพ้",
		recentCounted = "แมตช์ที่นับ",
		vsBefore = "เทียบชุดก่อน",
		wlFmt = "ชนะ %d | แพ้ %d",

		secLanguage = "ภาษา",
		segLanguage = "ภาษา",
		descLanguage = "เปลี่ยนภาษาของเมนู ระหว่างภาษาไทยกับภาษาอังกฤษ",

		nGun = "ยิงปืน",
		nKnife = "ขว้างมีด",
		nOn = "เปิด",
		nOff = "ปิด",
		nLangTitle = "ภาษา",
		nLangSetTh = "เปลี่ยนเป็นภาษาไทยแล้ว",
		nLangSetEn = "เปลี่ยนเป็นภาษาอังกฤษแล้ว",

		loadedMsg = "โหลดสำเร็จ กด RightShift เพื่อเปิด/ปิดเมนู",
		wrongPlace = "สคริปต์นี้ทำมาสำหรับ Murderers VS Sheriffs DUELS - แมพนี้ไม่ใช่แมพนั้น อาจใช้งานไม่ได้",
	},
}

local function T(key)
	local dict = LANG[S.lang] or LANG.en
	return dict[key] or LANG.en[key] or key
end

pcall(function()
	if isfile and readfile and isfile(SETTINGS_FILE) then
		local d = HttpService:JSONDecode(readfile(SETTINGS_FILE))
		if type(d) == "table" then
			if d.mode == "wall" or d.mode == "sight" then
				S.mode = d.mode
			end
			S.hitbox = d.hitbox == true
			if d.knifeMode == "wall" or d.knifeMode == "sight" then
				S.knifeMode = d.knifeMode
			end
			if d.lang == "th" or d.lang == "en" then
				S.lang = d.lang
			end
			if d.hitboxShow ~= nil then
				S.hitboxShow = d.hitboxShow == true
			end
			if type(d.hitboxSize) == "number" then
				S.hitboxSize = math.clamp(d.hitboxSize, 4, 30)
			end
			if type(d.espColor) == "table" then
				for k, c in pairs(d.espColor) do
					if S.espColor[k] and type(c) == "table" and tonumber(c[1]) and tonumber(c[2]) and tonumber(c[3]) then
						S.espColor[k] = { math.clamp(c[1], 0, 255), math.clamp(c[2], 0, 255), math.clamp(c[3], 0, 255) }
					end
				end
			end
		end
	end
end)

local function saveSettings()
	pcall(function()
		if writefile then
			writefile(SETTINGS_FILE, HttpService:JSONEncode({ mode = S.mode, knifeMode = S.knifeMode, hitbox = S.hitbox, hitboxSize = S.hitboxSize, hitboxShow = S.hitboxShow, espColor = S.espColor, lang = S.lang }))
		end
	end)
end

local conns = {}
local Library
local alive = true

local function connect(signal, fn)
	local c = signal:Connect(fn)
	conns[#conns + 1] = c
	return c
end

local hbRestoreAllRef
local espClearRef
local function unload()
	if not alive then
		return
	end
	alive = false
	S.enabled = false
	S.knife = false
	S.espEnemy = false
	S.espTeam = false
	S.espGunEnemy = false
	S.espGunTeam = false
	S.espKnifeEnemy = false
	S.espKnifeTeam = false
	if hbRestoreAllRef then
		pcall(hbRestoreAllRef)
	end
	if espClearRef then
		pcall(espClearRef)
	end
	for _, c in ipairs(conns) do
		pcall(function()
			c:Disconnect()
		end)
	end
	conns = {}
	if Library then
		pcall(function()
			Library:Unload()
		end)
	end
	env.__AutoFireUnload = nil
	env.__AutoFire = nil
end
env.__AutoFireUnload = unload

local BulletRenderer
pcall(function()
	BulletRenderer = require(ReplicatedStorage.Modules.BulletRenderer)
end)

local function getCam()
	return workspace.CurrentCamera
end

local function getShootRemote()
	local r = ReplicatedStorage:FindFirstChild("Remotes")
	return r and r:FindFirstChild("ShootGun")
end

local function humanoidOf(char)
	return char and char:FindFirstChildOfClass("Humanoid")
end

local function isAlive(char)
	local h = humanoidOf(char)
	return h ~= nil and h.Health > 0
end

local function isInvulnerable(char)
	return CollectionService:HasTag(char, "Invulnerable")
end

local function isEnemy(p)
	if p == lp or not p then
		return false
	end
	local myMatch = lp:GetAttribute("Match")
	if myMatch ~= nil and p:GetAttribute("Match") ~= myMatch then
		return false
	end
	local mine, theirs = lp.Team, p.Team
	if not mine or not theirs then
		return false
	end
	if mine == FFA_TEAM or theirs == FFA_TEAM then
		return true
	end
	return mine ~= theirs
end

local function rayOrigin(char)
	local head = char and char:FindFirstChild("Head")
	if head then
		return (head.CFrame * CFrame.new(0, head.Size.Y / 2, head.Size.Z / 2)).Position
	end
	return nil
end

local function findTool(isWanted)
	local char = lp.Character
	if not char then
		return nil, false
	end
	for _, t in ipairs(char:GetChildren()) do
		if t:IsA("Tool") and isWanted(t) then
			return t, true
		end
	end
	local bp = lp:FindFirstChildOfClass("Backpack")
	if bp then
		for _, t in ipairs(bp:GetChildren()) do
			if t:IsA("Tool") and isWanted(t) then
				return t, false
			end
		end
	end
	return nil, false
end

local function getGun()
	return findTool(function(t)
		if CollectionService:HasTag(t, "GunTool") then
			return true
		end
		return t:FindFirstChild("Muzzle", true) ~= nil and t:GetAttribute("Cooldown") ~= nil
	end)
end

local function getKnife()
	return findTool(function(t)
		return CollectionService:HasTag(t, "KnifeTool")
	end)
end

local notify
local Core = { target = nil, shots = 0, throws = 0, lastThrow = 0, lastShot = 0, lastEquip = 0, stats = { foes = 0, onScreen = 0 } }
local statusText = ""

local function setVisual(_, text)
	statusText = text
end

local function isVisible(part, char)
	local origin = rayOrigin(lp.Character)
	if not origin then
		return false
	end
	local hit
	local ok = pcall(function()
		local WR = require(ReplicatedStorage.Modules.WeaponRaycast)
		hit = WR(origin, part.Position)
	end)
	if not ok then

		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { lp.Character }
		hit = workspace:Raycast(origin, part.Position - origin, params)
	end
	return hit == nil or hit.Instance:IsDescendantOf(char)
end

local hbOriginal = {}
local function hbRestore(part)
	local o = hbOriginal[part]
	hbOriginal[part] = nil
	if o then
		pcall(function()
			part.Size = o.Size
			part.Transparency = o.Transparency
			part.CanCollide = o.CanCollide
			part.Color = o.Color
			part.Material = o.Material
		end)
	end
end

local function hbRestoreAll()
	for part in pairs(hbOriginal) do
		hbRestore(part)
	end
end
hbRestoreAllRef = hbRestoreAll

local function hbUpdate()
	local want = {}
	if S.hitbox then
		for _, p in ipairs(Players:GetPlayers()) do
			local char = p.Character
			if char and isEnemy(p) and isAlive(char) then
				for _, name in ipairs({ "Head", "HumanoidRootPart" }) do
					local part = char:FindFirstChild(name)
					if part then
						want[part] = true
					end
				end
			end
		end
	end
	for part in pairs(hbOriginal) do
		if not want[part] or not part.Parent then
			hbRestore(part)
		end
	end
	local big = Vector3.new(S.hitboxSize, S.hitboxSize, S.hitboxSize)
	for part in pairs(want) do
		pcall(function()
			if not hbOriginal[part] then
				hbOriginal[part] = {
					Size = part.Size, Transparency = part.Transparency, CanCollide = part.CanCollide,
					Color = part.Color, Material = part.Material,
				}
			end
			local o = hbOriginal[part]
			if part.Size ~= big then
				part.Size = big
			end
			part.CanCollide = false
			if S.hitboxShow then

				part.Color = HITBOX_COLOR
				part.Material = Enum.Material.Neon
				part.Transparency = 0.55
			else

				part.Color = o.Color
				part.Material = o.Material
				part.Transparency = o.Transparency
			end
		end)
	end
end

local ESP_KEYS = { "enemy", "team", "gunEnemy", "gunTeam" }

local function isTeammate(p)
	if p == lp or not p then
		return false
	end
	local myMatch = lp:GetAttribute("Match")
	if myMatch ~= nil and p:GetAttribute("Match") ~= myMatch then
		return false
	end
	local mine, theirs = lp.Team, p.Team
	if not mine or not theirs then
		return false
	end
	if mine == FFA_TEAM or theirs == FFA_TEAM then
		return false
	end
	return mine == theirs
end

local esp = { folder = nil, players = {}, guns = {} }

local function espFolder()
	if esp.folder and esp.folder.Parent then
		return esp.folder
	end
	local folder = Instance.new("Folder")
	folder.Name = "K1_ESP"
	local parent
	pcall(function()
		if gethui then
			parent = gethui()
		end
	end)
	if not parent then
		pcall(function()
			parent = game:GetService("CoreGui")
		end)
	end
	local ok = pcall(function()
		folder.Parent = parent
	end)
	if not ok or not folder.Parent then
		pcall(function()
			folder.Parent = getCam()
		end)
	end
	esp.folder = folder
	return folder
end

local function espColor(key)
	local c = S.espColor[key]
	return Color3.fromRGB(c[1], c[2], c[3])
end

local function espRemove(map, key)
	local item = map[key]
	if item then
		pcall(function()
			item:Destroy()
		end)
		map[key] = nil
	end
end

local function espClear()
	for key in pairs(esp.players) do
		espRemove(esp.players, key)
	end
	for key in pairs(esp.guns) do
		espRemove(esp.guns, key)
	end
	if esp.folder then
		pcall(function()
			esp.folder:Destroy()
		end)
		esp.folder = nil
	end
end
espClearRef = espClear

local function heldTool(char, kind)
	for _, t in ipairs(char:GetChildren()) do
		if t:IsA("Tool") then
			if kind == "knife" then
				if CollectionService:HasTag(t, "KnifeTool") then
					return t
				end
			elseif CollectionService:HasTag(t, "GunTool") or (t:FindFirstChild("Muzzle", true) ~= nil and t:GetAttribute("Cooldown") ~= nil) then
				return t
			end
		end
	end
	return nil
end

local function gunPart(tool)
	local h = tool:FindFirstChild("Handle")
	if h and h:IsA("BasePart") then
		return h
	end
	for _, d in ipairs(tool:GetDescendants()) do
		if d:IsA("BasePart") then
			return d
		end
	end
	return nil
end

local function espUpdate()
	if not (S.espEnemy or S.espTeam or S.espGunEnemy or S.espGunTeam or S.espKnifeEnemy or S.espKnifeTeam) then
		if esp.folder or next(esp.players) or next(esp.guns) then
			espClear()
		end
		return
	end
	local wantPlayers, wantGuns = {}, {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= lp then
			local char = p.Character
			if char and char.Parent and isAlive(char) then
				local key, gkey, kkey
				if isEnemy(p) then
					key = S.espEnemy and "enemy" or nil
					gkey = S.espGunEnemy and "gunEnemy" or nil
					kkey = S.espKnifeEnemy and "knifeEnemy" or nil
				elseif isTeammate(p) then
					key = S.espTeam and "team" or nil
					gkey = S.espGunTeam and "gunTeam" or nil
					kkey = S.espKnifeTeam and "knifeTeam" or nil
				end
				if key then
					wantPlayers[char] = key
				end
				if gkey then
					local tool = heldTool(char, "gun")
					local part = tool and gunPart(tool)
					if part then
						wantGuns[part] = gkey
					end
				end
				if kkey then
					local tool = heldTool(char, "knife")
					local part = tool and gunPart(tool)
					if part then
						wantGuns[part] = kkey
					end
				end
			end
		end
	end
	for char in pairs(esp.players) do
		if not wantPlayers[char] then
			espRemove(esp.players, char)
		end
	end
	for part in pairs(esp.guns) do
		if not wantGuns[part] or not part.Parent then
			espRemove(esp.guns, part)
		end
	end
	for char, key in pairs(wantPlayers) do
		pcall(function()
			local hl = esp.players[char]
			if not hl then
				hl = Instance.new("Highlight")
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.FillTransparency = 0.6
				hl.OutlineTransparency = 0
				hl.Adornee = char
				hl.Parent = espFolder()
				esp.players[char] = hl
			end
			local color = espColor(key)
			hl.FillColor = color
			hl.OutlineColor = color
		end)
	end
	for part, key in pairs(wantGuns) do
		pcall(function()
			local box = esp.guns[part]
			if not box then
				box = Instance.new("BoxHandleAdornment")
				box.AlwaysOnTop = true
				box.ZIndex = 5
				box.Transparency = 0.3
				box.Adornee = part
				box.Parent = espFolder()
				esp.guns[part] = box
			end
			box.Size = part.Size + Vector3.new(0.3, 0.3, 0.3)
			box.Color3 = espColor(key)
		end)
	end
end

local function scan(mode, range)
	mode = mode or S.mode
	range = range or S.range
	local cam = getCam()
	local myChar = lp.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local stats = { foes = 0, onScreen = 0 }
	Core.stats = stats
	if not (cam and myRoot) then
		return nil
	end

	local vp = cam.ViewportSize
	local cx, cy = vp.X / 2, vp.Y / 2
	local best

	for _, p in ipairs(Players:GetPlayers()) do
		if isEnemy(p) then
			local char = p.Character
			if char and isAlive(char) and not isInvulnerable(char) then
				stats.foes = stats.foes + 1
				local head = char:FindFirstChild("Head")
				local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
				local parts = { head, torso }
				for k = 1, 2 do
					local part = parts[k]
					if part then
						local v, onScreen = cam:WorldToViewportPoint(part.Position)
						if onScreen and v.Z > 0 and (part.Position - myRoot.Position).Magnitude <= range
							and (mode == "wall" or isVisible(part, char)) then
							stats.onScreen = stats.onScreen + 1
							local dx, dy = v.X - cx, v.Y - cy
							local score = dx * dx + dy * dy
							if not best or score < best.score then
								best = { player = p, char = char, part = part, score = score }
							end
							break
						end
					end
				end
			end
		end
	end
	return best
end

local function fire(gun, cand)
	local remote = getShootRemote()
	local origin = rayOrigin(lp.Character)
	local cam = getCam()
	if not (remote and origin and cam) then
		return false
	end

	local pos = cand.part.Position
	local dir = pos - cam.CFrame.Position
	if dir.Magnitude < 0.01 then
		return false
	end
	local aim = pos + dir.Unit * 10

	local muzzle = gun:FindFirstChild("Muzzle", true)
	local sound = gun:FindFirstChild("Fire")
	if sound and sound:IsA("Sound") then
		pcall(function()
			sound:Play()
		end)
	end
	if BulletRenderer and muzzle then
		pcall(function()
			BulletRenderer(muzzle.WorldPosition, pos, gun:GetAttribute("BulletType"))
		end)
	end
	pcall(function()
		gun:Activate()
	end)

	Core.lastArgs = string.format("origin=(%.1f, %.1f, %.1f)  aim=(%.1f, %.1f, %.1f)  hit=%s",
		origin.X, origin.Y, origin.Z, aim.X, aim.Y, aim.Z, cand.part:GetFullName())
	remote:FireServer(origin, aim, cand.part, pos)
	return true
end

local ui = {}
S.statsN = 10
Core.logsOwn = {}
Core.statsSig = nil
Core.lastStats = 0

local function normEntry(e)
	local win = e.DidWin
	if win == nil then
		win = e["1"]
	end
	local pts = e.PointsList or e["2"] or {}
	local mvp = e.IsMvp
	if mvp == nil then
		mvp = e["3"]
	end
	return { K = tonumber(e.K) or 0, D = tonumber(e.D) or 0, Win = win == true, Mvp = mvp == true, A = pts[1] or 0, B = pts[2] or 0 }
end

pcall(function()
	local career = ReplicatedStorage:FindFirstChild("Career")
	local sendRemote = career and career:FindFirstChild("SendMatchLogs")
	local logRemote = career and career:FindFirstChild("LogMatch")
	if sendRemote then
		connect(sendRemote.OnClientEvent, function(list)
			Core.logsOwn = {}
			for _, e in ipairs(list or {}) do
				Core.logsOwn[#Core.logsOwn + 1] = normEntry(e)
			end
		end)
	end
	if logRemote then
		connect(logRemote.OnClientEvent, function(e)
			table.insert(Core.logsOwn, 1, normEntry(e))
		end)
	end
end)

local function findGameLogs()
	if Core.logsTable then
		return Core.logsTable
	end
	if tick() - (Core.lastLogsSearch or 0) < 5 then
		return nil
	end
	Core.lastLogsSearch = tick()
	pcall(function()
		local remote = ReplicatedStorage.Career.SendMatchLogs
		for _, c in ipairs(getconnections(remote.OnClientEvent)) do
			local f = c.Function
			if type(f) == "function" then
				for _, up in pairs(debug.getupvalues(f)) do
					if type(up) == "table" and type(up[1]) == "table" and up[1].K ~= nil then
						Core.logsTable = up
						return
					end
				end
			end
		end
	end)
	return Core.logsTable
end

local function matchList()
	local t = findGameLogs()
	if t and #t >= #Core.logsOwn then
		local list = {}
		for i = 1, math.min(#t, 500) do
			list[i] = normEntry(t[i])
		end
		return list
	end
	return Core.logsOwn
end

local function sumMatches(list, from, to)
	local r = { w = 0, l = 0, k = 0, d = 0, mvp = 0, n = 0 }
	for i = from, math.min(to, #list) do
		local e = list[i]
		r.n = r.n + 1
		r.k = r.k + e.K
		r.d = r.d + e.D
		if e.Win then
			r.w = r.w + 1
		else
			r.l = r.l + 1
		end
		if e.Mvp then
			r.mvp = r.mvp + 1
		end
	end
	return r
end

local function kdOf(r)
	return r.k / math.max(r.d, 1)
end

local function signed(v, fmt)
	return (v >= 0 and "+" or "-") .. string.format(fmt, math.abs(v))
end

local function updateStats(force)
	if not ui.cards then
		return
	end
	local list = matchList()
	local n = S.statsN
	local a = {}
	for _, name in ipairs({ "WinStreak", "BestWinStreak", "Wins", "CareerKills" }) do
		a[#a + 1] = tonumber(lp:GetAttribute(name)) or 0
	end
	local first = list[1]
	local sig = table.concat(a, ",") .. "|" .. n .. "|" .. #list .. "|"
		.. (first and (first.K .. first.D .. first.A .. first.B) or "")
	if not force and sig == Core.statsSig then
		return
	end
	Core.statsSig = sig

	ui.cards:Set({
		{ Title = T("cardStreak"), Value = a[1] },
		{ Title = T("cardBestStreak"), Value = a[2] },
		{ Title = T("cardWins"), Value = a[3] },
		{ Title = T("cardKills"), Value = a[4] },
	})

	local cur = sumMatches(list, 1, n)
	local prev = sumMatches(list, n + 1, n * 2)
	local rate = (cur.n > 0) and (cur.w / cur.n) or 0
	local kd = kdOf(cur)
	local rateTitle, kdTitle, mvpTitle = T("recentWinRate"), T("recentKd"), T("recentMvp")
	local rateColor, kdColor
	if prev.n > 0 and cur.n > 0 then
		local dRate = (rate - prev.w / prev.n) * 100
		local dKd = kd - kdOf(prev)
		local vs = T("vsBefore")
		rateTitle = T("recentWinRate") .. " (" .. signed(dRate, "%.0f") .. "% " .. vs .. ")"
		kdTitle = T("recentKd") .. " (" .. signed(dKd, "%.2f") .. " " .. vs .. ")"
		mvpTitle = T("recentMvp") .. " (" .. signed(cur.mvp - prev.mvp, "%d") .. " " .. vs .. ")"
		rateColor = dRate >= 0 and "Success" or "Danger"
		kdColor = dKd >= 0 and "Success" or "Danger"
	end
	ui.recent:Set({
		{ Title = rateTitle, Value = math.floor(rate * 100), Suffix = "%", Color = rateColor },
		{ Title = kdTitle, Value = cur.k > 0 and string.format("%.2f", kd) or "-", Color = kdColor },
		{ Title = T("recentKdHyphen"), Value = cur.k .. " / " .. cur.d },
		{ Title = mvpTitle, Value = cur.mvp },
		{ Title = T("recentWl"), Value = string.format(T("wlFmt"), cur.w, cur.l), Color = "Success" },
		{ Title = T("recentCounted"), Value = cur.n },
	})
	ui.donut:Set({
		{ Title = T("donutWins"), Value = cur.w, Color = "#1ed69e" },
		{ Title = T("donutLosses"), Value = cur.l, Color = "#d6251f" },
	})

	local kills, deaths = {}, {}
	for i = math.min(cur.n, 100), 1, -1 do
		kills[#kills + 1] = list[i].K
		deaths[#deaths + 1] = list[i].D
	end
	ui.killsGraph:SetData(kills)
	ui.deathsGraph:SetData(deaths)

	local rows = {}
	for i = 1, math.min(cur.n, 25) do
		local e = list[i]
		rows[#rows + 1] = { e.Win and T("rowVictory") or T("rowDefeat"), e.A .. " - " .. e.B, e.K .. " / " .. e.D, e.Mvp and "MVP" or "" }
	end
	ui.history:SetRows(rows)
end

local function statsStep()
	if not ui.cards then
		return
	end
	local t = tick()
	if t - Core.lastStats < 2 then
		return
	end
	Core.lastStats = t
	updateStats(false)
end

local function combatBlocked()
	local char = lp.Character
	local blocked = char ~= nil and CollectionService:HasTag(char, "CombatDisabled")
	if Core.wasBlocked and not blocked then
		Core.lastEquip = 0
		Core.lastShot = 0
		Core.lastThrow = 0
	end
	Core.wasBlocked = blocked
	return blocked
end

local function onRoundStart()
	Core.lastShot = 0
	Core.lastThrow = 0
	Core.lastEquip = 0
	Core.roundStartedAt = tick()
end

pcall(function()
	local function hook(remote)
		if remote and remote:IsA("RemoteEvent") then
			connect(remote.OnClientEvent, onRoundStart)
		end
	end
	local ffa = ReplicatedStorage:FindFirstChild("FFA")
	hook(ffa and ffa:FindFirstChild("Remotes") and ffa.Remotes:FindFirstChild("RoundStarted"))
	local match = ReplicatedStorage:FindFirstChild("Match")
	hook(match and match:FindFirstChild("OnMatchStarted"))
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	hook(remotes and remotes:FindFirstChild("StartRoundCountdown"))
end)

local function equipTool(hum, tool)
	if tick() - Core.lastEquip > 0.25 then
		Core.lastEquip = tick()
		pcall(function()
			hum:EquipTool(tool)
		end)
		if tool.Parent ~= lp.Character then
			pcall(function()
				tool.Parent = lp.Character
			end)
		end
	end
	return tool.Parent == lp.Character
end

local function throwKnife(knife, cand)
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local startRemote = remotes and remotes:FindFirstChild("ThrowStart")
	local hitRemote = remotes and remotes:FindFirstChild("ThrowHit")
	local origin = rayOrigin(lp.Character)
	if not (startRemote and hitRemote and origin) then
		return false
	end

	local speed = tonumber(knife:GetAttribute("ThrowSpeed")) or 100
	local part = cand.part
	local pos = part.Position
	local dist = (pos - origin).Magnitude
	if dist < 0.01 then
		return false
	end

	local aimPos = pos
	local okv, vel = pcall(function()
		return part.AssemblyLinearVelocity
	end)
	if okv and typeof(vel) == "Vector3" then
		aimPos = pos + vel * math.min(dist / speed, 1.5)
	end
	local dir = (aimPos - origin).Unit

	Core.lastThrowArgs = string.format("origin=(%.1f, %.1f, %.1f)  dir=(%.2f, %.2f, %.2f)  speed=%s",
		origin.X, origin.Y, origin.Z, dir.X, dir.Y, dir.Z, tostring(speed))
	startRemote:FireServer(origin, dir)
	task.delay(dist / speed, function()
		if alive and part.Parent then
			hitRemote:FireServer(part, part.Position)
		end
	end)
	return true
end

local function stepKnife()
	if not S.knife then
		Core.knifeTarget = nil
		return
	end

	local hum = humanoidOf(lp.Character)
	if not hum or hum.Health <= 0 then
		Core.knifeTarget = nil
		Core.knifeStatus = "ON - waiting"
		return
	end

	if combatBlocked() then
		Core.knifeTarget = nil
		Core.knifeStatus = "ON - round starting"
		return
	end

	local knife, equipped = getKnife()
	if not knife then
		Core.knifeTarget = nil
		Core.knifeStatus = "ON - no knife"
		return
	end

	local cand = scan(S.knifeMode, 1000)
	if not cand then
		Core.knifeTarget = nil
		Core.knifeStatus = (Core.stats.foes == 0) and "ON - no enemy" or "ON - none on screen"
		return
	end

	Core.knifeTarget = cand
	Core.knifeStatus = "THROWING - " .. cand.player.DisplayName .. " (" .. Core.throws .. ")"

	if not equipped and not equipTool(hum, knife) then
		return
	end

	local gap = math.max(KNIFE_GAP, (tonumber(knife:GetAttribute("Cooldown")) or 0) + MARGIN)
	local t = tick()
	if knife.Enabled and t - Core.lastThrow >= gap then
		if throwKnife(knife, cand) then
			Core.lastThrow = t
			Core.throws = Core.throws + 1
		end
	end
end

local function step()
	if not S.enabled then
		Core.target = nil
		return
	end

	local char = lp.Character
	local hum = humanoidOf(char)
	if not hum or hum.Health <= 0 then
		Core.target = nil
		setVisual("on", "ON - waiting")
		return
	end

	if combatBlocked() then
		Core.target = nil
		setVisual("on", "ON - round starting")
		return
	end

	local gun, equipped = getGun()
	if not gun then
		Core.target = nil
		setVisual("on", "ON - no gun")
		return
	end

	local cand = scan()
	if not cand then
		Core.target = nil
		local st = Core.stats
		if st.foes == 0 then
			setVisual("on", "ON - no enemy")
		else
			setVisual("on", "ON - none on screen")
		end
		return
	end

	Core.target = cand
	setVisual("lock", "FIRING - " .. cand.player.DisplayName .. " (" .. Core.shots .. ")")

	if not equipped and not equipTool(hum, gun) then
		return
	end

	local cd = tonumber(gun:GetAttribute("Cooldown")) or 0
	local t = tick()
	if gun.Enabled and t - Core.lastShot >= cd + MARGIN then
		if fire(gun, cand) then
			Core.lastShot = t
			Core.shots = Core.shots + 1
		end
	end
end

local menuOk = false
local currentWindow = nil
local swMain, swMode, swHb, swShow, swKnife, swKnifeMode
local swEsp = {}

notify = function(name, text)
	if Library then
		pcall(function()
			Library:Notify({ Title = name, Content = text, Type = "Info", Duration = 1.5 })
		end)
	end
end

local function refreshUI()
	pcall(function()
		if swMain then
			swMain:Set(S.enabled, true)
		end
		if swMode then
			swMode:Set(S.mode == "sight" and T("modeSight") or T("modeWall"), true)
		end
		if swKnife then
			swKnife:Set(S.knife, true)
		end
		if swKnifeMode then
			swKnifeMode:Set(S.knifeMode == "sight" and T("modeSight") or T("modeWall"), true)
		end
		if swHb then
			swHb:Set(S.hitbox, true)
		end
		if swShow then
			swShow:Set(S.hitboxShow, true)
		end
		for key, sw in pairs(swEsp) do
			sw:Set(S[key], true)
		end
	end)
end

local function setEnabled(v)
	v = v and true or false
	if S.enabled == v then
		return
	end
	S.enabled = v
	Core.target = nil
	setVisual("", v and "ON - scanning" or "OFF")
	refreshUI()
	notify(T("nGun"), v and T("nOn") or T("nOff"))
end

local function setKnife(v)
	v = v and true or false
	if S.knife == v then
		return
	end
	S.knife = v
	Core.knifeTarget = nil
	Core.knifeStatus = v and "ON - scanning" or "OFF"
	refreshUI()
	notify(T("nKnife"), v and T("nOn") or T("nOff"))
end

local function setKnifeMode(v)
	S.knifeMode = (v == "sight") and "sight" or "wall"
	saveSettings()
	refreshUI()
end

local function setHitbox(v)
	S.hitbox = v and true or false
	if not S.hitbox then
		hbRestoreAll()
	end
	saveSettings()
	refreshUI()
end

local function setHitboxShow(v)
	S.hitboxShow = v and true or false
	saveSettings()
	refreshUI()
end

local function setEsp(key, v)
	S[key] = v and true or false
	pcall(espUpdate)
	refreshUI()
end

local function setEspColor(key, color)
	S.espColor[key] = { math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5) }
	saveSettings()
	pcall(espUpdate)
end

local function setMode(v)
	S.mode = (v == "sight") and "sight" or "wall"
	saveSettings()
	refreshUI()
end

local setLang

local MATCH_KEYS = { { 10, "m10" }, { 25, "m25" }, { 50, "m50" }, { 100, "m100" }, { 250, "m250" }, { 500, "m500" } }
local function matchesLabel(count)
	for _, entry in ipairs(MATCH_KEYS) do
		if entry[1] == count then
			return T(entry[2])
		end
	end
	return T("m10")
end

local function buildUI()
	local window
	local ok, err = pcall(function()
		window = Library:CreateWindow({
			Title = "K_1 HUB",
			Subtitle = "MAP Murderers VS Sheriffs Duels",
			Icon = HUB_ICON,
			Folder = "AutoFire_MVSD",
			GuiName = "AutoFireMVSD",
			Intro = false,
			ToggleKey = "RightShift",
		})

		local tab = window:Tab({ Title = T("tabCombat"), Icon = "crosshair" })
		local sec = tab:Section({ Title = T("secGun"), Icon = "crosshair" })

		swMain = sec:Toggle({
			Title = T("tglGun"),
			Description = T("descGun"),
			Default = S.enabled,
			Callback = function(v)
				setEnabled(v)
			end,
		})
		swMode = sec:Segmented({
			Title = T("segShootMode"),
			Description = T("descShootMode"),
			Values = { T("modeWall"), T("modeSight") },
			Default = (S.mode == "sight") and T("modeSight") or T("modeWall"),
			Callback = function(v)
				setMode(v == T("modeSight") and "sight" or "wall")
			end,
		})

		local knifeSec = tab:Section({ Title = T("secKnife"), Icon = "crosshair" })
		swKnife = knifeSec:Toggle({
			Title = T("tglKnife"),
			Description = T("descKnife"),
			Default = S.knife,
			Callback = function(v)
				setKnife(v)
			end,
		})
		swKnifeMode = knifeSec:Segmented({
			Title = T("segThrowMode"),
			Description = T("descThrowMode"),
			Values = { T("modeWall"), T("modeSight") },
			Default = (S.knifeMode == "sight") and T("modeSight") or T("modeWall"),
			Callback = function(v)
				setKnifeMode(v == T("modeSight") and "sight" or "wall")
			end,
		})

		local hbSec = tab:Section({ Title = T("secHitbox"), Icon = "crosshair" })
		swHb = hbSec:Toggle({
			Title = T("tglExpand"),
			Description = T("descExpand"),
			Default = S.hitbox,
			Callback = function(v)
				setHitbox(v)
			end,
		})
		swShow = hbSec:Toggle({
			Title = T("tglShow"),
			Description = T("descShow"),
			Default = S.hitboxShow,
			Callback = function(v)
				setHitboxShow(v)
			end,
		})
		hbSec:Slider({
			Title = T("slSize"),
			Description = T("descSize"),
			Min = 4,
			Max = 30,
			Step = 1,
			Default = S.hitboxSize,
			Suffix = "studs",
			Callback = function(v)
				S.hitboxSize = math.clamp(tonumber(v) or 12, 4, 30)
				saveSettings()
			end,
		})

		local espTab = window:Tab({ Title = T("tabEsp"), Icon = "eye" })
		local function espRow(rowSec, field, key, titleKey, descKey, colorKey)
			swEsp[field] = rowSec:Toggle({
				Title = T(titleKey),
				Description = T(descKey),
				Default = S[field],
				Callback = function(v)
					setEsp(field, v)
				end,
			})
			rowSec:ColorPicker({
				Title = T(colorKey),
				Default = espColor(key),
				Callback = function(color)
					setEspColor(key, color)
				end,
			})
		end
		local playerSec = espTab:Section({ Title = T("secPlayers"), Icon = "users" })
		espRow(playerSec, "espEnemy", "enemy", "espEnemy", "descEspEnemy", "colorEnemy")
		espRow(playerSec, "espTeam", "team", "espTeam", "descEspTeam", "colorTeam")
		local gunSec = espTab:Section({ Title = T("secGuns"), Icon = "crosshair" })
		espRow(gunSec, "espGunEnemy", "gunEnemy", "espGunEnemy", "descEspGunEnemy", "colorGunEnemy")
		espRow(gunSec, "espGunTeam", "gunTeam", "espGunTeam", "descEspGunTeam", "colorGunTeam")
		local knifeEspSec = espTab:Section({ Title = T("secKnives"), Icon = "crosshair" })
		espRow(knifeEspSec, "espKnifeEnemy", "knifeEnemy", "espKnifeEnemy", "descEspKnifeEnemy", "colorKnifeEnemy")
		espRow(knifeEspSec, "espKnifeTeam", "knifeTeam", "espKnifeTeam", "descEspKnifeTeam", "colorKnifeTeam")

		local statsTab = window:Tab({ Title = T("tabStats"), Icon = "chart-bar" })
		local careerSec = statsTab:Section({ Title = T("secCareer"), Icon = "chart-bar" })
		ui.cards = careerSec:Stats({
			Columns = 2,
			Items = { { Title = T("cardStreak"), Value = 0 }, { Title = T("cardBestStreak"), Value = 0 }, { Title = T("cardWins"), Value = 0 }, { Title = T("cardKills"), Value = 0 } },
		})
		local recentSec = statsTab:Section({ Title = T("secRecent"), Icon = "chart-bar" })
		recentSec:Dropdown({
			Title = T("ddMatches"),
			Description = T("descMatches"),
			Values = { T("m10"), T("m25"), T("m50"), T("m100"), T("m250"), T("m500") },
			Default = matchesLabel(S.statsN),
			Callback = function(v)
				S.statsN = tonumber(tostring(v):match("%d+")) or 10
				updateStats(true)
			end,
		})
		ui.recent = recentSec:Stats({ Columns = 2, Items = {} })
		ui.donut = recentSec:Donut({
			Title = T("donutTitle"),
			Items = { { Title = T("donutWins"), Value = 0, Color = "#1ed69e" }, { Title = T("donutLosses"), Value = 0, Color = "#d6251f" } },
		})
		ui.killsGraph = recentSec:Graph({ Title = T("graphKills"), Points = 100, Step = 0, Color = "Success" })
		ui.deathsGraph = recentSec:Graph({ Title = T("graphDeaths"), Points = 100, Step = 0, Color = "Danger" })
		local histSec = statsTab:Section({ Title = T("secHistory"), Icon = "chart-bar" })
		ui.history = histSec:Table({ Columns = { T("colResult"), T("colScore"), T("colKd"), T("colMvp") }, Rows = {} })
		histSec:Button({
			Title = T("btnRefresh"),
			Callback = function()
				Core.logsTable = nil
				Core.lastLogsSearch = 0
				updateStats(true)
			end,
		})

		local settingsTab = window:Tab({ Title = T("tabSettings"), Icon = "settings" })
		local langSec = settingsTab:Section({ Title = T("secLanguage"), Icon = "languages" })
		langSec:Segmented({
			Title = T("segLanguage"),
			Description = T("descLanguage"),
			Values = { "ไทย", "English" },
			Default = (S.lang == "th") and "ไทย" or "English",
			Callback = function(v)
				setLang(v == "ไทย" and "th" or "en")
			end,
		})

		pcall(updateStats, true)
		currentWindow = window
		menuOk = true
		refreshUI()
	end)
	if not ok then
		warn("[K_1 HUB] menu error: " .. tostring(err))
		if window and window ~= currentWindow then
			pcall(function()
				window:Destroy()
			end)
		end
	end
	return ok
end

local function rebuildUI()
	if not alive or not Library then
		return
	end
	local old = currentWindow
	local ok = buildUI()
	if ok and old and old ~= currentWindow then
		pcall(function()
			old:Destroy()
		end)
	end
end

setLang = function(v)
	v = (v == "th") and "th" or "en"
	if S.lang == v then
		return
	end
	S.lang = v
	saveSettings()
	task.defer(function()
		pcall(rebuildUI)
	end)
	notify(T("nLangTitle"), v == "th" and T("nLangSetTh") or T("nLangSetEn"))
end

do
	local ok, lib = pcall(function()
		return loadstring(game:HttpGet(LIB_URL))()
	end)
	if ok and type(lib) == "table" then
		Library = lib
	else
		warn("[K_1 HUB] could not load the UI (" .. tostring(lib) .. ") - use getgenv().__AutoFire.setEnabled(true)")
	end
end

if Library then
	buildUI()
	pcall(function()
		Library:OnUnload(function()
			unload()
		end)
	end)
end

connect(RunService.Heartbeat, function()
	if not alive then
		return
	end
	local ok, err = pcall(step)
	if not ok then
		Core.lastError = tostring(err)
		setVisual("", "ERROR: " .. tostring(err):sub(1, 40))
	end
	local ok2, err2 = pcall(stepKnife)
	if not ok2 then
		Core.lastError = tostring(err2)
	end
	local ok3, err3 = pcall(statsStep)
	if not ok3 then
		Core.lastError = tostring(err3)
	end
end)

local hbClock = 0
connect(RunService.RenderStepped, function(dt)
	if not alive then
		return
	end
	hbClock = hbClock + dt
	if hbClock >= 0.2 then
		hbClock = 0
		pcall(hbUpdate)
		pcall(espUpdate)
	end
end)

local function diag()
	local L = {}
	local function add(t)
		L[#L + 1] = t
	end
	add("===== K_1 HUB DEBUG REPORT =====")
	add("PlaceId: " .. game.PlaceId .. (game.PlaceId == SUPPORTED_PLACE and " (supported)" or " (NOT the supported place)"))
	add("lang=" .. S.lang .. "  mode=" .. S.mode .. "  hitbox=" .. tostring(S.hitbox) .. " show=" .. tostring(S.hitboxShow) .. " (" .. S.hitboxSize .. ")  menu=" .. tostring(menuOk))
	add("esp: enemy=" .. tostring(S.espEnemy) .. " team=" .. tostring(S.espTeam) .. " gunEnemy=" .. tostring(S.espGunEnemy) .. " gunTeam=" .. tostring(S.espGunTeam) .. " knifeEnemy=" .. tostring(S.espKnifeEnemy) .. " knifeTeam=" .. tostring(S.espKnifeTeam))
	add("enabled=" .. tostring(S.enabled) .. "  status=" .. tostring(statusText))
	local char = lp.Character
	local hum = humanoidOf(char)
	add("Me: health=" .. tostring(hum and hum.Health) .. " Team=" .. tostring(lp.Team and lp.Team.Name)
		.. " Match=" .. tostring(lp:GetAttribute("Match")))
	local gun, equipped = getGun()
	add("Gun: " .. (gun and (gun.Name .. " | " .. (equipped and "equipped" or "in backpack") .. " | Muzzle="
		.. tostring(gun:FindFirstChild("Muzzle", true) ~= nil)) or "NONE"))
	local remote = getShootRemote()
	add("Remote ShootGun: " .. (remote and remote.ClassName or "NOT FOUND"))
	local cam = getCam()
	local myRoot = char and char:FindFirstChild("HumanoidRootPart")
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= lp then
			local line = p.Name .. " | Team=" .. tostring(p.Team and p.Team.Name) .. " Match=" .. tostring(p:GetAttribute("Match"))
				.. " | enemy=" .. tostring(isEnemy(p))
			local pc = p.Character
			if pc then
				line = line .. " alive=" .. tostring(isAlive(pc)) .. " invulnerable=" .. tostring(isInvulnerable(pc))
				local head = pc:FindFirstChild("Head")
				if head and cam and myRoot then
					local v, on = cam:WorldToViewportPoint(head.Position)
					line = line .. " dist=" .. math.floor((head.Position - myRoot.Position).Magnitude) .. " onScreen=" .. tostring(on and v.Z > 0)
				end
			else
				line = line .. " no character"
			end
			add(line)
		end
	end
	add("knife: on=" .. tostring(S.knife) .. " mode=" .. S.knifeMode .. " status=" .. tostring(Core.knifeStatus) .. " throws=" .. Core.throws)
	local knife, kEq = getKnife()
	add("Knife: " .. (knife and (knife.Name .. " | " .. (kEq and "equipped" or "in backpack") .. " | Enabled=" .. tostring(knife.Enabled)
		.. " ThrowSpeed=" .. tostring(knife:GetAttribute("ThrowSpeed"))) or "NONE"))
	add("combat blocked (round starting): " .. tostring(lp.Character ~= nil and CollectionService:HasTag(lp.Character, "CombatDisabled")) .. "   round started " .. (Core.roundStartedAt and string.format("%.0fs ago", tick() - Core.roundStartedAt) or "never seen"))
	add("last throw: " .. tostring(Core.lastThrowArgs))
	add("shots: " .. Core.shots .. "   last args: " .. tostring(Core.lastArgs))
	add("last error: " .. tostring(Core.lastError))
	add("==================================")
	local text = table.concat(L, "\n")
	print(text)
	if setclipboard then
		pcall(setclipboard, text)
	end
	return text
end

env.__AutoFire = { S = S, Core = Core, isEnemy = isEnemy, scan = scan, step = step, fire = fire, setEnabled = setEnabled, setKnife = setKnife, setLang = setLang, updateStats = updateStats, statsStep = statsStep, matchList = matchList, stepKnife = stepKnife, diag = diag, hbUpdate = hbUpdate, espUpdate = espUpdate, esp = esp, isTeammate = isTeammate, setEsp = setEsp, isVisible = isVisible }

pcall(function()
	StarterGui:SetCore("SendNotification", {
		Title = "K_1 HUB",
		Text = (game.PlaceId == SUPPORTED_PLACE) and T("loadedMsg") or T("wrongPlace"),
		Duration = 3,
	})
end)
