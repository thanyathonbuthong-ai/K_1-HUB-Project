--[[
    VALEN AUTO TOSS + AUTO GYM v4 — "Toss an Egg" (PlaceId 128516664027669)
    โยนไข่อัตโนมัติ + ออกกำลังกายอัตโนมัติ (bench) + กด x2 อัตโนมัติ
    v4: เปลี่ยน UI เป็น OasisUI (โหลดจาก GitHub) ทั้งหมด
        - Tab "Main": สวิตช์ Auto Toss / Auto Gym / Auto X2 / Auto Index + สถานะสด
        - Tab "Upgrade": สวิตช์อัปเกรด bench/egg + ปรับดีเลย์ได้
        - ระบบเดิมครบ: hook State/Toss, Act remote, watchdog ผ่านระบบของ OasisUI เอง
        - Auto Index: รับรางวัลสมุด Index อัตโนมัติตอนครบ (จากไฟล์ดัมพ์: Act "indexClaim")
        - รอ LocalPlayer ก่อนเสมอ + ทุกลูปใช้ ipairs กัน executor รุ่นเก่า
]]

local Players = game:GetService("Players")

-- รอ LocalPlayer ให้เป็น (กัน auto-exec ก่อนเกมโหลด)
local lp = Players.LocalPlayer
while not lp do
    task.wait(0.1)
    lp = Players.LocalPlayer
end

-- ============ CONFIG ============
local CONFIG = {
    AutoPerfect = true,  -- ล็อกมิเตอร์ใกล้เต็มอัตโนมัติ (ระบบซ่อนของเกม)
    MinDelay    = 0.25,  -- ดีเลย์ขั้นต่ำระหว่างรอบโยน (วินาที)
    MaxDelay    = 0.45,  -- ดีเลย์สูงสุด (สุ่มให้เป็นธรรมชาติ)
    BenchDist   = 7,     -- ระยะเข้าใกล้ bench ถึงจะสั่งนั่ง
    X2Delay     = 0.04,  -- ดีเลย์เล็กๆ ก่อนกด x2 (ให้ดูเป็นคน)
    UpgTick     = 1.0,   -- รอบเช็คอัปเกรด (วินาที)
    UpgGap      = 0.15,  -- เว้นระหว่างยิงอัปเกรดแต่ละชิ้น
    IndexTick   = 2.0,   -- รอบเช็ครางวัล Index (วินาที)
    AdventTick  = 30,    -- รอบเช็คปฏิทินแอดเวนต์ (วินาที)
}

-- ============ ENGINE SLOTS (ประกาศก่อน UI เพื่อให้ทุกฟังก์ชันมองเห็น) ============
local State, Toss, Act, Config, Fmt = nil, nil, nil, nil, nil
local hooked = false
local tryClaimIndex = nil -- forward: ประกาศจริงด้านล่าง (hook section ใช้ก่อน)
local tryClaimAdvent = nil -- forward: ประกาศจริงด้านล่าง (hook section ใช้ก่อน)
local standUp = nil       -- forward: ประกาศจริงด้านล่าง (สวิตช์ Auto Gym ใช้ก่อน)
local lastBubbleId = nil  -- forward: ประกาศจริงด้านล่าง (สวิตช์ Auto X2 ใช้ก่อน)

-- ============ OASIS UI ============
local UI_URL = "https://raw.githubusercontent.com/thanyathonbuthong-ai/UI/refs/heads/main/UI%20KIM%20(1.0)"

local Oasis = nil
do
    local ok, result = pcall(function()
        return loadstring(game:HttpGet(UI_URL))()
    end)
    if ok and type(result) == "table" then Oasis = result end
end
if not Oasis then
    warn("[VALEN] โหลด OasisUI ไม่สำเร็จ — เช็คอินเทอร์เน็ต/URL")
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "VALEN AUTO",
            Text = "โหลด OasisUI ไม่สำเร็จ",
            Duration = 5,
        })
    end)
    return
end

-- ============ STATE ============
local TOSS_ON, GYM_ON, X2_ON = false, false, false
local UPG_GYM_ON, UPG_EGG_ON, IDX_ON, ADV_ON = false, false, false, false
local tossCount, x2Count, upgCount, idxCount, advCount = 0, 0, 0, 0, 0
local gymNote = "IDLE"

-- label refs (สร้างจริงด้านล่าง แต่ helper ต้องใช้)
local statusLabel, statsLabel, hookLabel = nil, nil, nil

local function refreshCounter()
    pcall(function()
        if statsLabel then
            statsLabel:SetValue(("%d / %d / %d / %d / %d"):format(tossCount, x2Count, upgCount, idxCount, advCount))
        end
        if hookLabel then
            hookLabel:SetValue(hooked and "MODULE" or (Act and "REMOTE" or "NONE"))
        end
    end)
end

local function pulseStatus(text, color)
    pcall(function()
        if not statusLabel then return end
        statusLabel:Set(text)
        -- แปลงสีเดิมเป็น token ของ OasisUI
        local token = "Accent"
        if color == Color3.fromRGB(255, 90, 90) then
            token = "Error"
        elseif color == Color3.fromRGB(255, 200, 90) or color == Color3.fromRGB(255, 200, 60) then
            token = "Warning"
        elseif color == Color3.fromRGB(0, 230, 170) or color == Color3.fromRGB(0, 220, 120) then
            token = "Success"
        end
        statusLabel:SetValueColor(token)
    end)
end

-- ============ BUILD WINDOW ============
local Window = Oasis:CreateWindow({
    Title       = "K_1 HUD",
    Subtitle    = "MAP Toss an Egg",
    Icon        = "zap",
    Folder      = "K_1HUD",
    Size        = UDim2.fromOffset(560, 460), -- ไลบรารีตัวนี้รับ UDim2 (Vector2 จะ error)
    ToggleKey   = Enum.KeyCode.RightShift,
    Theme       = "Mystic",
    CloseAction = "Hide",
})

local mainTab = Window:Tab({ Title = "Main", Icon = "rocket", Id = "main" })
local upgTab  = Window:Tab({ Title = "Upgrade", Icon = "trending-up", Id = "upgrade" })
local statTab = Window:Tab({ Title = "สถิติ", Icon = 18979524646, Id = "stats" })

-- ---- Main: สวิตช์ทั้งหมด ----
local farmSec = mainTab:Section({ Title = "Auto Farm", Icon = "zap", Side = "Left" })

farmSec:Toggle({
    Title    = "Auto Toss",
    Description = "โยนไข่อัตโนมัติ",
    Flag     = "valen_auto_toss",
    Default  = false,
    Callback = function(v) TOSS_ON = v end,
})
farmSec:Toggle({
    Title    = "Auto Gym",
    Description = "เดินไป bench แล้วนั่นยกอัตโนมัติ",
    Flag     = "valen_auto_gym",
    Default  = false,
    Callback = function(v)
        GYM_ON = v
        if not v and lp:GetAttribute("Benching") then standUp() end
    end,
})
farmSec:Toggle({
    Title    = "Auto X2",
    Description = "กด x2 ทุกครั้งที่ bubble โผล่ตอนนั่ง bench",
    Flag     = "valen_auto_x2",
    Default  = false,
    Callback = function(v)
        X2_ON = v
        if v then lastBubbleId = nil end
    end,
})
farmSec:Toggle({
    Title    = "Auto Index",
    Description = "รับรางวัลสมุด Index อัตโนมัติตอนโซนครบ",
    Flag     = "valen_auto_index",
    Default  = false,
    Callback = function(v)
        IDX_ON = v
        if v then task.spawn(function() if tryClaimIndex then tryClaimIndex() end end) end
    end,
})
farmSec:Toggle({
    Title    = "Auto Advent",
    Description = "รับปฏิทินแอดเวนต์อัตโนมัติเมื่อครบเวลา",
    Flag     = "valen_auto_advent",
    Default  = false,
    Callback = function(v)
        ADV_ON = v
        if v then task.spawn(function() if tryClaimAdvent then tryClaimAdvent() end end) end
    end,
})

-- ---- Main: สถานะสด ----
local statSec = mainTab:Section({ Title = "Status", Icon = "activity", Side = "Right" })

statusLabel = statSec:Label({ Text = "STATUS", Value = "IDLE", ValueColor = "TextDim" })
hookLabel   = statSec:Label({ Text = "HOOK", Value = "..." })
statsLabel  = statSec:Label({ Text = "TOSS / X2 / UPG / IDX / ADV", Value = "0 / 0 / 0 / 0 / 0" })
statSec:Paragraph({
    Title   = "Auto Index + Advent",
    Content = "รับรางวัลหน้าสมุด Index อัตโนมัติทั้ง pet เดี่ยวและครบคอลเลกชันโซน + เปิดประตูปฏิทินแอดเวนต์ให้เองเมื่อครบเวลา",
})
statSec:Label({ Text = "กด Right Shift เพื่อซ่อน/แสดงเมนู", Color = "TextDim" })

-- ---- Upgrade tab ----
local upgSec = upgTab:Section({ Title = "Auto Upgrade", Icon = "trending-up", Side = "Left" })

upgSec:Toggle({
    Title    = "UPG Gym (Bench)",
    Description = "อัปเกรด bench อัตโนมัติเมื่อเงินพอ",
    Flag     = "valen_upg_gym",
    Default  = false,
    Callback = function(v) UPG_GYM_ON = v end,
})
upgSec:Toggle({
    Title    = "UPG Egg (Power/...)",
    Description = "อัปเกรดไข่ทุกสายอัตโนมัติเมื่อเงินพอ",
    Flag     = "valen_upg_egg",
    Default  = false,
    Callback = function(v) UPG_EGG_ON = v end,
})

local tuneSec = upgTab:Section({ Title = "Timing", Icon = "clock", Side = "Right" })

tuneSec:Slider({
    Title    = "Toss delay min",
    Min      = 0.05, Max = 2, Step = 0.05, Suffix = "s",
    Default  = CONFIG.MinDelay,
    Callback = function(v) CONFIG.MinDelay = v end,
})
tuneSec:Slider({
    Title    = "Toss delay max",
    Min      = 0.1, Max = 3, Step = 0.05, Suffix = "s",
    Default  = CONFIG.MaxDelay,
    Callback = function(v) CONFIG.MaxDelay = v end,
})
tuneSec:Slider({
    Title    = "Index check",
    Min      = 0.5, Max = 10, Step = 0.5, Suffix = "s",
    Default  = CONFIG.IndexTick,
    Callback = function(v) CONFIG.IndexTick = v end,
})

-- ---- สถิติ tab (อัปเดตจาก State.data ตรงกับหน้าสถิติของเกม) ----
-- หมายเหตุ: ไม่ใช้ Value ของ Label (โค้ดไลบรารีบีบความกว้างข้อความซ้ายด้วยความกว้าง Value
-- ทำให้ข้อความไทยยาวถูกตัดคนละตัวอักษร) — อัปเดตข้อความรวมบรรทัดเดียวแทน + ปิด RichText
local statSec2 = statTab:Section({ Title = "สถิติของคุณ", Icon = "bar-chart-3", Side = "Left" })
local statRows = {}
local STAT_KEYS = {
    { "Best",    "จุดสูงสุดที่ไปถึง" },
    { "Catch",   "การจับที่โชคดีที่สุด" },
    { "Hatched", "สัตว์เลี้ยงฟักออกมาแล้ว" },
    { "Index",   "ปลดล็อคสมุดแปลง" },
    { "Earned",  "เงินที่ได้รับ (All time)" },
    { "Strength","ความแข็งแรง" },
    { "Lucky",   "การโยนที่โชคดี" },
    { "Tosses",  "ไข่ที่โยน" },
    { "Trades",  "เทรดที่ทำไปแล้ว" },
}
for _, entry in ipairs(STAT_KEYS) do
    statRows[entry[1]] = {
        title = entry[2],
        label = statSec2:Label({ Text = entry[2] .. ": ...", RichText = false }),
    }
end
statSec2:Label({ Text = "ข้อมูลอัปเดตจากเซิร์ฟเวอร์ทุก 2 วินาที", Color = "TextDim", RichText = false })

local function setStat(key, text)
    local row = statRows[key]
    if row then pcall(function() row.label:Set(row.title .. ": " .. tostring(text)) end) end
end

local function updateStats()
    if not (State and State.data) then return end
    local ok = pcall(function()
        local d = State.data
        local function num(v) return tonumber(v) or 0 end
        local function nfmt(v)
            if Fmt and Fmt.n then return Fmt.n(num(v)) end
            return tostring(math.floor(num(v)))
        end
        local function whole(v)
            if Fmt and Fmt.whole then return Fmt.whole(num(v)) end
            return tostring(math.floor(num(v)))
        end
        local function mshort(v)
            if Fmt and Fmt.mShort then return Fmt.mShort(num(v)) end
            return nfmt(v)
        end

        -- จุดสูงสุด
        setStat("Best", mshort(math.max(num(d.Best), 0)))
        -- การจับที่โชคดีที่สุด
        local bc = num(d.BestCatch)
        setStat("Catch", bc > 0 and ("1 ใน " .. nfmt(bc)) or "ยังไม่มี")
        -- สัตว์เลี้ยงฟักออก
        setStat("Hatched", whole(math.max(num(d.Hatched), 0)))
        -- ปลดล็อคสมุดแปลง (นับเหมือนเกม: เฉพาะโซนที่เปิดแล้ว)
        local found, total = 0, 0
        if Config and Config.Collections then
            for zone in pairs(Config.Collections) do
                local isOpen = true
                if Config.zoneOpen then
                    local okOpen, res = pcall(Config.zoneOpen, zone)
                    isOpen = (okOpen and res) or not okOpen
                end
                if isOpen then
                    local c, t = Config.collectionState(d, zone)
                    found = found + (c or 0)
                    total = total + (t or 0)
                end
            end
        end
        local pct = total > 0 and math.floor(found / total * 100) or 0
        setStat("Index", ("%d/%d (%d%%)"):format(found, total, pct))
        -- เงินที่ได้รับ
        setStat("Earned", "$" .. nfmt(num(d.Earned)))
        -- ความแข็งแรง (สูตรเดียวกับหน้าสถิติของเกม)
        local strengthText = "..."
        if Config and Config.levelStrength and Config.levelOf then
            local okS, s = pcall(Config.levelStrength, Config.levelOf({ Strength = d.Strength }))
            if okS and s then strengthText = whole(s) end
        end
        setStat("Strength", strengthText)
        -- การโยนที่โชคดี / ไข่ที่โยน
        setStat("Lucky", whole(math.max(num(d.LuckyThrows), 0)))
        setStat("Tosses", whole(math.max(num(d.Tosses), 0)))
        -- เทรด
        local log = d.TradeLog
        setStat("Trades", tostring(type(log) == "table" and #log or 0))
    end)
    if not ok then
        setStat("Best", "—")
    end
end

refreshCounter()

-- ============ HOOK ENGINE (ทำหลัง UI ขึ้นแล้ว) ============
task.spawn(function()
    local ok = pcall(function()
        local ps = lp:WaitForChild("PlayerScripts", 20)
        local tc = ps and ps:WaitForChild("TossClient", 20)
        State = tc and require(tc:WaitForChild("State"))
        Toss  = tc and require(tc:WaitForChild("Toss"))
    end)
    local ok2 = pcall(function()
        local Net = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Net"))
        Act = Net.Act
    end)
    pcall(function()
        Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Config"))
    end)
    pcall(function()
        Fmt = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Fmt"))
    end)
    hooked = (State ~= nil and Toss ~= nil)
    if hooked and CONFIG.AutoPerfect then
        pcall(function() State.autoPerfect = true end)
    end
    if hooked then
        pcall(function()
            State.dataChanged:Connect(function()
                if IDX_ON then
                    task.spawn(tryClaimIndex)
                end
                if ADV_ON then
                    task.spawn(tryClaimAdvent)
                end
                task.spawn(updateStats)
            end)
        end)
    end
    refreshCounter()
    task.spawn(updateStats)
    if not (hooked or Act) then
        pulseStatus("NO HOOK", Color3.fromRGB(255, 90, 90))
    end
end)

-- ============ HELPERS ============
local function busyWithGame()
    if lp:GetAttribute("Tossing") then return true end
    if hooked and State then
        if State.tossing and State.tossing() then return true end
        if State.menuOpen or State.buying or State.hatching or State.lifting then return true end
    end
    return false
end

local function aimCFrame()
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local look = hrp.CFrame.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, -1) end
    flat = flat.Unit
    return CFrame.lookAt(hrp.Position, hrp.Position + flat)
end

standUp = function()
    if not Act then return end
    pcall(function()
        Act:FireServer("bench", { off = true, dir = Vector3.new(0, 0, -1) })
    end)
end

-- ============ AUTO TOSS ============
local function canToss()
    if not (hooked or Act) then return false end
    local char = lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    if lp:GetAttribute("Benching") then return false end
    if busyWithGame() then return false end
    return true
end

local function rawThrow()
    if not Act then return false end
    local cf = aimCFrame()
    if not cf then return false end
    Act:FireServer("start", cf)
    task.wait(1.15)
    Act:FireServer("throw", {
        t = 1.05,
        lucky = false,
        frame = 1 / 60,
        oc = false,
    })
    return true
end

local function attemptToss()
    if hooked then
        local okBegin = false
        local okCall = pcall(function()
            okBegin = Toss.begin(true) == true -- true = ข้ามถามกระเป๋าเต็ม
        end)
        if okCall and okBegin then
            tossCount = tossCount + 1
            refreshCounter()
            pulseStatus("THROWING", Color3.fromRGB(0, 230, 170))
            return true
        end
        return false
    end
    if rawThrow() then
        tossCount = tossCount + 1
        refreshCounter()
        pulseStatus("THROWING", Color3.fromRGB(0, 230, 170))
        return true
    end
    return false
end

-- ============ AUTO GYM ============
local function findOwnBench()
    local map = workspace:FindFirstChild("Map")
    local plots = map and map:FindFirstChild("Plots")
    if not plots then return nil end
    for _, plot in ipairs(plots:GetChildren()) do
        if plot:GetAttribute("Owner") == lp.UserId then
            local curl = plot:FindFirstChild("Curl", true)
            if curl and curl:IsA("Model") then
                return curl
            end
        end
    end
    return nil
end

local function gymTick()
    if not Act then return false end
    local char = lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not (hum and hrp) or hum.Health <= 0 then return false end

    if lp:GetAttribute("Benching") then
        gymNote = "LIFTING"
        return true -- นั่งอยู่แล้ว rep เดินเอง
    end

    local bench = findOwnBench()
    if not bench then
        gymNote = "NO BENCH"
        return false
    end

    local bp = bench:GetPivot().Position
    local flat = (hrp.Position - bp) * Vector3.new(1, 0, 1)
    if flat.Magnitude <= CONFIG.BenchDist and math.abs(hrp.Position.Y - bp.Y) < 9 then
        gymNote = "SITTING"
        pcall(function()
            Act:FireServer("bench", true)
        end)
        task.wait(0.5)
    else
        gymNote = "WALKING"
        hum:MoveTo(bp)
    end
    return true
end

-- ============ AUTO UPGRADE ============
local EGG_UPG_KEYS = { "Power", "Size", "Grip", "Boost", "Lamp", "Luck" }

local function getCash()
    if State and State.data and State.data.Cash then return tonumber(State.data.Cash) or 0 end
    return 0
end

local function tryUpgradeBench()
    if not (Act and Config and State and State.data) then return false end
    local ok = pcall(function()
        local d = State.data
        local lv = tonumber(d.Bench) or 0
        local upg = Config.Upgrades.Bench
        if lv >= upg.max then return end
        if Config.openBenches(d) - 1 <= lv then return end -- ล็อกด้วยจำนวน bench ที่เปิด
        local locked = Config.barLocked(d, lv + 1)         -- ล็อกด้วยโซน/เลเวล
        if locked then return end
        if getCash() >= upg.cost(lv) then
            Act:FireServer("upgrade", "Bench")
            upgCount = upgCount + 1
            refreshCounter()
            pulseStatus("UPG: BENCH", Color3.fromRGB(0, 180, 255))
        end
    end)
    return ok
end

local function tryUpgradeEgg()
    if not (Act and Config and State and State.data) then return false end
    local d = State.data
    for _, key in ipairs(EGG_UPG_KEYS) do
        local ok = pcall(function()
            local upg = Config.Upgrades[key]
            if not upg then return end
            local lv = tonumber(d[key]) or 0
            if lv >= upg.max then return end
            local cost = upg.cost(lv, d)
            if cost and getCash() >= cost then
                Act:FireServer("upgrade", key)
                upgCount = upgCount + 1
                refreshCounter()
                pulseStatus("UPG: " .. key, Color3.fromRGB(255, 140, 0))
            end
        end)
        if ok then
            task.wait(CONFIG.UpgGap)
        end
    end
    return true
end

-- ============ AUTO X2 ============
lastBubbleId = nil
lp:GetAttributeChangedSignal("CurlBubble"):Connect(function()
    if not X2_ON or not Act then return end
    if lp:GetAttribute("Benching") ~= true then return end
    local id = lp:GetAttribute("CurlBubble")
    if id == nil or id == 0 or id == lastBubbleId then return end
    lastBubbleId = id
    task.spawn(function()
        task.wait(CONFIG.X2Delay)
        pcall(function()
            Act:FireServer("curlBoost", id)
        end)
        x2Count = x2Count + 1
        refreshCounter()
        pulseStatus("X2 HIT", Color3.fromRGB(180, 90, 255))
    end)
end)

-- ============ AUTO INDEX (รับรางวัลสมุด Index อัตโนมัติ) ============
-- จากไฟล์ดัมพ์: Config.indexWaiting(data) > 0 = มีรางวัลรอรับ (pet เดี่ยว + คอลเลกชันโซน)
-- เกมใช้ Act:FireServer("indexClaim", "all") ตอนกดปุ่มรับทั้งหมด
local lastIndexFire = 0

tryClaimIndex = function()
    if not (Act and Config and State and State.data) then return false end
    local ok = pcall(function()
        if Config.indexWaiting(State.data) <= 0 then return end
        if os.clock() - lastIndexFire < 0.25 then return end -- เดดอ้วนเดียวกับปุ่มของเกม
        lastIndexFire = os.clock()
        Act:FireServer("indexClaim", "all")
        idxCount = idxCount + 1
        refreshCounter()
        pulseStatus("INDEX CLAIMED", Color3.fromRGB(0, 220, 120))
    end)
    return ok
end

-- ============ AUTO ADVENT (ปฏิทินแอดเวนต์ รับเองเมื่อครบเวลา) ============
-- จากไฟล์ดัมพ์ (Advent_17 / Advent_172):
--   เวลา = math.floor(workspace:GetServerTimeNow()), เขตเวลา = data.Advent.Tz (ปัดเป็นทวีคูณ 900)
--   วันนี้ = วันที่ของ เดือนธันวาคม ปี 2026 (max 25) — state(data, today, now, tz) == "ready"
--   ประตูที่เปิดแล้ว = บิตใน data.Advent.Opened (bit32)
--   เกมยิง Act:FireServer("advent") (ไม่มี args) + เดดอ้วน 2 วินาที
--   (ประตู missed ต้องจ่าย Robux — ระบบนี้ไม่ยุ่งกับมัน)
local ADVENT_YEAR = 2026
local lastAdventFire = 0

tryClaimAdvent = function()
    if not (Act and State and State.data) then return false end
    local ok = pcall(function()
        local d = State.data
        local t = math.floor(workspace:GetServerTimeNow())

        -- tzOf: ใช้ Advent.Tz ก่อน ปัดเป็นทวีคูณ 900 (เหมือนเกม)
        local tz = 0
        local adv = type(d.Advent) == "table" and d.Advent or nil
        if adv then
            local v = tonumber(adv.Tz)
            if v and v == v and v >= -43200 and v <= 50400 then
                tz = math.floor(v / 900 + 0.5) * 900
            end
        end

        -- today(): วันที่แบบ UTC เลื่อนตาม tz เฉพาะธันวาคมของปีอีเวนต์
        local dt = os.date("!*t", t + tz)
        local today = nil
        if dt.year == ADVENT_YEAR and dt.month == 12 then
            today = math.min(dt.day, 25)
        end
        if not today then return end -- นอกช่วงแอดเวนต์

        -- isOpened(): บิตของประตูวันนี้
        local opened = adv and (tonumber(adv.Opened) or 0) or 0
        local already = false
        pcall(function() already = bit32.btest(opened, 2 ^ (today - 1)) end)
        if already then return end

        if os.clock() - lastAdventFire < 2 then return end -- เดดอ้วนเดียวกับปุ่มของเกม
        lastAdventFire = os.clock()
        Act:FireServer("advent")
        advCount = advCount + 1
        refreshCounter()
        pulseStatus("ADVENT CLAIMED", Color3.fromRGB(0, 220, 120))
    end)
    return ok
end

-- ============ LOOPS ============
task.spawn(function()
    while true do
        if TOSS_ON then
            if lp:GetAttribute("Benching") then
                standUp()
                task.wait(0.6)
            elseif canToss() then
                if attemptToss() then
                    task.wait(CONFIG.MinDelay + math.random() * (CONFIG.MaxDelay - CONFIG.MinDelay))
                else
                    task.wait(1.5)
                end
            else
                pulseStatus("WAITING", Color3.fromRGB(255, 200, 90))
                task.wait(0.4)
            end
        else
            task.wait(0.4)
        end
    end
end)

task.spawn(function()
    while true do
        if GYM_ON then
            if TOSS_ON and (busyWithGame() or (State and State.recapDue)) then
                gymNote = "PAUSED"
            else
                gymTick()
            end
            pulseStatus("GYM: " .. gymNote, Color3.fromRGB(255, 200, 60))
        end
        task.wait(0.3)
    end
end)

-- ลูปอัปเกรด
task.spawn(function()
    task.wait(2) -- รอ hook กับ data โหลดก่อน
    while true do
        if (UPG_GYM_ON or UPG_EGG_ON) then
            if hooked then
                if UPG_GYM_ON then tryUpgradeBench() end
                if UPG_EGG_ON then tryUpgradeEgg() end
            else
                pulseStatus("UPG: NO HOOK", Color3.fromRGB(255, 90, 90))
            end
        end
        task.wait(CONFIG.UpgTick)
    end
end)

-- ============ AUTO INDEX LOOP (ตรวจซ้ำเผื่อ dataChanged ไม่ยิง) ============
task.spawn(function()
    task.wait(2) -- รอ hook + data โหลดก่อน
    while true do
        if IDX_ON then
            if not tryClaimIndex() then
                pulseStatus("INDEX: NO HOOK", Color3.fromRGB(255, 90, 90))
            end
        end
        task.wait(CONFIG.IndexTick)
    end
end)

-- ============ AUTO ADVENT LOOP (เช็คทุก AdventTick วินาที) ============
task.spawn(function()
    task.wait(2) -- รอ hook + data โหลดก่อน
    while true do
        if ADV_ON then
            if not tryClaimAdvent() then
                pulseStatus("ADVENT: NO HOOK", Color3.fromRGB(255, 90, 90))
            end
        end
        task.wait(CONFIG.AdventTick)
    end
end)

-- ============ STATS LOOP (รีเฟรชแท็บสถิติทุก 2 วินาที) ============
task.spawn(function()
    task.wait(3) -- รอ hook + data โหลดก่อน
    while true do
        updateStats()
        task.wait(2)
    end
end)

pcall(function()
    Oasis:Notify({
        Title    = "VALEN AUTO",
        Content  = "โหลดแล้ว — เปิดสวิตช์ในแท็บ Main (Right Shift = ซ่อนเมนู)",
        Type     = "Success",
        Duration = 4,
    })
end)
