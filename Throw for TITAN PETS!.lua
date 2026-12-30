local getgenv = getgenv or function() return _G end
getgenv().K_1_HUB = getgenv().K_1_HUB or {}

local Players          = game:GetService("Players")
local ReplicatedStorage= game:GetService("ReplicatedStorage")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")

local LocalPlayer = Players.LocalPlayer

local Net = ReplicatedStorage:FindFirstChild("Shared")
Net = Net and Net:FindFirstChild("Packages") and Net.Packages:FindFirstChild("Net")

local function getRemote(name)
    if not Net then return nil end
    local ok, r = pcall(function() return Net:WaitForChild(name, 10) end)
    if ok and r then return r end
    return nil
end

local RF_ClaimAll    = getRemote("RF/ClaimAllAnimalRewards")
local RE_PlaceAnimal = getRemote("RE/PlaceAnimal")
local RE_X2Boost     = getRemote("RE/RequestPullUpBarX2Boost")
local RE_StopPullUp  = getRemote("RE/RequestPullUpBarStopTraining")

local RF_BuyWithCash, RF_EquipItem, RF_GetInventoryStatus

local RF_PurchaseFood, RF_EquipFood, RF_GetFoodStatus
local RF_SizeEquip
local RF_GetDailyStatus, RF_ClaimDaily
local RE_BaseUpgrade, RE_PullUpUpgrade
local RE_EquipBest
local RF_EquipTitle
local RF_PlaytimeStatus, RF_PlaytimeClaim
local RF_LimitedAction
task.spawn(function()
    RF_BuyWithCash       = getRemote("RF/BuyWithCash")
    RF_EquipItem         = getRemote("RF/EquipItem")
    RF_GetInventoryStatus= getRemote("RF/GetInventoryStatus")
    RF_PurchaseFood      = getRemote("RF/PurchaseFood")
    RF_EquipFood         = getRemote("RF/EquipFood")
    RF_GetFoodStatus     = getRemote("RF/GetFoodStatus")
    RF_SizeEquip         = getRemote("RF/SizeShop.Equip")
    RF_GetDailyStatus    = getRemote("RF/GetDailyRewardsStatus")
    RF_ClaimDaily        = getRemote("RF/ClaimDailyReward")
    RE_BaseUpgrade       = getRemote("RE/RequestBaseUpgrade")
    RE_PullUpUpgrade     = getRemote("RE/RequestPullUpBarUpgrade")
    RE_EquipBest         = getRemote("RE/EquipBestAnimals")
    RF_EquipTitle        = getRemote("RF/GiantTitles.Equip")
    RF_PlaytimeStatus    = getRemote("RF/GetPlaytimeRewardsStatus")
    RF_PlaytimeClaim     = getRemote("RF/ClaimPlaytimeReward")
    RF_LimitedAction     = getRemote("RF/WinterEcho26.Action")
end)

local Foods, SizeStages = nil, nil
local BaseUpgradesCfg, PullUpBarCfg = nil, nil
local GiantAuraMod, PlaytimeCfg, TrailsCfg = nil, nil, nil
local WinterPets = nil
task.spawn(function()
    pcall(function()
        Foods = require(ReplicatedStorage:WaitForChild("Shared", 30)
            :WaitForChild("Configs", 30):WaitForChild("FoodConfig")).Foods
    end)
    pcall(function()
        SizeStages = require(ReplicatedStorage:WaitForChild("Shared", 30)
            :WaitForChild("Configs", 30):WaitForChild("SizeProgress")).Stages
    end)

    pcall(function()
        BaseUpgradesCfg = require(ReplicatedStorage:WaitForChild("Shared", 30)
            :WaitForChild("Configs", 30):WaitForChild("BaseUpgradesConfig"))
    end)
    pcall(function()
        PullUpBarCfg = require(ReplicatedStorage:WaitForChild("Shared", 30)
            :WaitForChild("Configs", 30):WaitForChild("PullUpBarConfig"))
    end)

    pcall(function()
        GiantAuraMod = require(ReplicatedStorage:WaitForChild("Shared", 30)
            :WaitForChild("Packages", 30):WaitForChild("GiantAura"))
    end)
    pcall(function()
        PlaytimeCfg = require(ReplicatedStorage:WaitForChild("Shared", 30)
            :WaitForChild("Configs", 30):WaitForChild("PlaytimeRewardsConfig"))
    end)

    pcall(function()
        TrailsCfg = require(ReplicatedStorage:WaitForChild("Shared", 30)
            :WaitForChild("Configs", 30):WaitForChild("TrailsConfig"))
    end)

    pcall(function()
        local cfg = require(ReplicatedStorage:WaitForChild("Shared", 30)
            :WaitForChild("Configs", 30):WaitForChild("DailyRewardsConfig"))
        if cfg and type(cfg.Winter) == "table" and type(cfg.Winter.Pets) == "table" then
            WinterPets = cfg.Winter.Pets
        end
    end)
end)

--------------------------------------------------------------------
-- ระบบภาษา / Language system (Thai + English)
--------------------------------------------------------------------

local LANG_FILE = "K_1_HUB_Lang.txt"

local T = {
    -- แท็บ / Tabs
    tab_farm      = { th = "ฟาร์ม",       en = "Farm" },
    tab_shop      = { th = "ร้านค้า",     en = "Shop" },
    tab_settings  = { th = "ตั้งค่า",     en = "Settings" },

    -- ฟาร์ม / จับสัตว์
    sec_catch     = { th = "จับสัตว์",      en = "Catch" },
    tgl_catch     = { th = "จับสัตว์อัตโนมัติ", en = "Catch Animals" },
    tgl_catch_d   = { th = "จับสัตว์อัตโนมัติ", en = "Catches animals automatically" },
    sld_speed     = { th = "ความเร็วในการจับ", en = "Catch Speed" },
    sld_speed_d   = { th = "ปรับหน่วงเวลาระหว่างการจับแต่ละครั้ง", en = "Adjusts the delay between each catch" },

    -- ฟาร์ม / บาร์ดึงข้อ
    sec_pullup    = { th = "บาร์ดึงข้อ",    en = "Pull-Up" },
    tgl_pullup    = { th = "บาร์ดึงข้อ",    en = "Pull-Up Bar" },
    tgl_pullup_d  = { th = "ฝึกบาร์ดึงข้ออัตโนมัติ", en = "Trains on the pull-up bar automatically" },

    -- ฟาร์ม / สถานะ
    sec_status    = { th = "สถานะ",       en = "Status" },
    lbl_status    = { th = "สถานะ",       en = "Status" },
    call_hint     = { th = "กด Right Shift เพื่อซ่อน/แสดงเมนู จับสัตว์อัตโนมัติกับบาร์ดึงข้อเปิดพร้อมกันไม่ได้", en = "Press Right Shift to hide/show the menu. Catch Animals and Pull-Up Bar cannot run together." },

    st_stopped    = { th = "หยุดอยู่",     en = "Stopped" },
    st_pullup     = { th = "💪 กำลังฝึกบาร์ดึงข้อ", en = "💪 Pull-up training" },
    st_warping    = { th = "⚡ กำลังวาร์ปไปแท่นทิ้ง", en = "⚡ Warping to pad" },
    st_walking    = { th = "🚶 กำลังเดิน",  en = "🚶 Walking" },
    st_catching   = { th = "🎯 กำลังจับสัตว์", en = "🎯 Catching animals" },
    st_running    = { th = "⏳ ฟีเจอร์อัตโนมัติกำลังทำงาน", en = "⏳ Auto features running" },

    -- ร้านค้า / ซื้ออัตโนมัติ
    sec_autobuy   = { th = "ซื้ออัตโนมัติ",   en = "Auto Buy" },
    tgl_trails    = { th = "ซื้อเทรล",      en = "Buy Trails" },
    tgl_trails_d  = { th = "ซื้อเทรลอัตโนมัติเมื่อมีเงินพอ", en = "Buys trails automatically when you have enough cash" },
    tgl_food      = { th = "ซื้ออาหาร",     en = "Buy Food" },
    tgl_food_d    = { th = "ซื้ออาหารอัตโนมัติเมื่อมีเงินพอ", en = "Buys food automatically when you have enough cash" },

    -- ร้านค้า / อัปเกรดอัตโนมัติ
    sec_upgrade   = { th = "อัปเกรดอัตโนมัติ", en = "Auto Upgrade" },
    tgl_fence     = { th = "อัปเกรดรั้ว",   en = "Upgrade Fence" },
    tgl_fence_d   = { th = "อัปเกรดรั้วอัตโนมัติเมื่อมีเงินพอ", en = "Upgrades your fence automatically when you have enough cash" },
    tgl_barup     = { th = "อัปเกรดบาร์ดึงข้อ", en = "Upgrade Pull-Up Bar" },
    tgl_barup_d   = { th = "อัปเกรดบาร์ดึงข้ออัตโนมัติเมื่อมีเงินพอ", en = "Upgrades the pull-up bar automatically when you have enough cash" },

    -- ร้านค้า / ยศและเวลาเล่น
    sec_rewards   = { th = "ยศและเวลาเล่น", en = "Titles & Playtime" },
    tgl_title     = { th = "สวมยศที่ดีที่สุด", en = "Equip Best Title" },
    tgl_title_d   = { th = "สวมยศที่สูงที่สุดที่ปลดล็อกไว้อัตโนมัติ", en = "Equips your highest unlocked title automatically" },
    tgl_playtime  = { th = "รับรางวัลเวลาเล่น", en = "Claim Playtime Rewards" },
    tgl_playtime_d= { th = "รับรางวัลเวลาเล่นอัตโนมัติเมื่อพร้อมรับ", en = "Claims playtime rewards automatically when they are ready" },

    -- ร้านค้า / ลิมิเต็ดไทม์ (ใหม่)
    sec_limited   = { th = "ลิมิเต็ดไทม์",   en = "Limited Time" },
    tgl_limited   = { th = "รับรางวัลลิมิเต็ดไทม์", en = "Claim Limited Time Rewards" },
    tgl_limited_d = { th = "รับรางวัลลิมิเต็ดไทม์ (บูสต์ x2) อัตโนมัติเมื่อถึงวันรับ", en = "Claims the limited-time event rewards (x2 boosts) automatically when ready" },
    tgl_eventpet  = { th = "สวมสัตว์อีเวนต์ที่ดีที่สุด", en = "Equip Best Event Pet" },
    tgl_eventpet_d= { th = "สวมสัตว์อีเวนต์ลิมิเต็ดไทม์ที่ดีที่สุดที่มีอัตโนมัติ", en = "Equips your best limited-time event pet automatically" },
    call_limited  = { th = "รางวัลลิมิเต็ดไทม์คือบูสต์ x2 เงิน/พลัง ครบวันที่ 3 จะได้สัตว์เลี้ยงฟรี", en = "Limited Time rewards are x2 cash/power boosts. Day 3 grants a free pet." },

    -- ร้านค้า / อัตโนมัติอื่น ๆ
    sec_other     = { th = "อัตโนมัติอื่น ๆ", en = "Other Automation" },
    tgl_size      = { th = "สวมตัวคูณขนาด", en = "Equip Size Multiplier" },
    tgl_size_d    = { th = "สวมตัวคูณขนาดอัตโนมัติเมื่อถึงเลเวล", en = "Equips the size multiplier automatically when you reach the level" },
    tgl_best      = { th = "สวมสัตว์ที่ดีที่สุด", en = "Equip Best Animals" },
    tgl_best_d    = { th = "สวมสัตว์ที่ดีที่สุดของคุณอัตโนมัติ", en = "Equips your best animals automatically" },
    tgl_index     = { th = "รับรางวัลสารบัญสัตว์เลี้ยง", en = "Claim Pet Index Rewards" },
    tgl_index_d   = { th = "รับรางวัลสารบัญสัตว์เลี้ยงอัตโนมัติเมื่อทำครบ", en = "Claims Pet Index rewards automatically when they are complete" },
    tgl_daily     = { th = "รับรางวัลรายวัน", en = "Claim Daily Reward" },
    tgl_daily_d   = { th = "รับรางวัลรายวันอัตโนมัติ", en = "Claims the daily reward automatically" },

    -- แท็บตั้งค่า (ใหม่)
    sec_lang      = { th = "ภาษา",         en = "Language" },
    seg_lang      = { th = "ภาษาของเมนู",   en = "Menu Language" },
    seg_lang_d    = { th = "เลือกภาษาของเมนู มีให้เลือก 2 ภาษา ไทยและอังกฤษ", en = "Choose the menu language: Thai or English" },
    call_lang     = { th = "เปลี่ยนภาษาได้ทันทีทั้งเมนู ตัวเลือกที่เปิดไว้จะทำงานต่อเหมือนเดิม", en = "The whole menu switches instantly. Your enabled options keep running." },
    sec_controls  = { th = "การควบคุม",     en = "Controls" },
    btn_stop      = { th = "หยุดอัตโนมัติทั้งหมด", en = "Stop All Auto Features" },
    btn_stop_d    = { th = "ปิดทุกฟีเจอร์อัตโนมัติทันที", en = "Turns every auto feature off immediately" },
    call_ctrl     = { th = "กด Right Shift เพื่อซ่อน/แสดงเมนู", en = "Press Right Shift to hide/show the menu." },

    -- การแจ้งเตือน / Notifications
    ntf_loaded    = { th = "โหลดเสร็จแล้ว! กด Right Shift เพื่อซ่อน/แสดงเมนู", en = "Loaded! Press Right Shift to hide/show the menu." },
    ntf_no_ui     = { th = "โหลด OasisUI ไม่สำเร็จ ทำงานโดยไม่มีหน้าต่าง", en = "Failed to load OasisUI. Running without a window" },
    ntf_bought_trail = { th = "🛍 ซื้อเทรล %s แล้ว!", en = "🛍 Bought %s trail!" },
    ntf_equip_trail  = { th = "✨ สวมเทรล %s แล้ว", en = "✨ Equipped %s trail" },
    ntf_trails_on    = { th = "🛍 เปิดซื้อเทรลอัตโนมัติ ตรวจเงินทุก %d วิ", en = "🛍 Auto Buy Trails on. Checking cash every %d s" },
    ntf_bought_food  = { th = "🍔 ซื้ออาหาร %s แล้ว!", en = "🍔 Bought %s food!" },
    ntf_equip_food   = { th = "🍔 สวมอาหาร %s แล้ว", en = "🍔 Equipped %s food" },
    ntf_equip_size   = { th = "📐 สวมตัวคูณขนาด x%s (เลเวล %s) แล้ว", en = "📐 Equipped size multiplier x%s (level %s)" },
    ntf_daily_claim  = { th = "🎁 รับรางวัลรายวันแล้ว (วันที่ %s)!", en = "🎁 Claimed daily reward (day %s)!" },
    ntf_title_eq     = { th = "👑 สวมยศที่ดีที่สุด %s (ขนาด ×%s) แล้ว", en = "👑 Equipped best title %s (size ×%s)" },
    ntf_playtime     = { th = "🎁 รับรางวัลเวลาเล่น %d นาทีแล้ว", en = "🎁 Claimed %d-minute playtime reward" },
    ntf_index        = { th = "📖 รับรางวัลสารบัญสัตว์เลี้ยงแล้ว (%d)", en = "📖 Claimed Pet Index rewards (%d)" },
    lbl_fence        = { th = "รั้ว",       en = "Fence" },
    lbl_barup        = { th = "บาร์ดึงข้อ",  en = "Pull-Up Bar" },
    ntf_upgraded     = { th = "⬆️ อัปเกรด%sเป็นเลเวล %d แล้ว", en = "⬆️ %s upgraded to level %d" },
    ntf_fence_fail   = { th = "⚠️ เซิร์ฟเวอร์ไม่ให้อัปเกรดรั้ว จะลองใหม่ใน 20 วิ (ลองยืนใกล้ป้ายอัปเกรด)", en = "⚠️ Server rejected the fence upgrade. Retrying in 20 s (you may need to stand near the upgrade sign)" },
    ntf_barup_fail   = { th = "⚠️ เซิร์ฟเวอร์ไม่ให้อัปเกรดบาร์ดึงข้อ จะลองใหม่ใน 20 วิ (ลองยืนใกล้ป้ายอัปเกรด)", en = "⚠️ Server rejected the pull-up bar upgrade. Retrying in 20 s (you may need to stand near the upgrade sign)" },
    ntf_left_bar     = { th = "💪 ลงจากบาร์ดึงข้อแล้ว", en = "💪 Left the pull-up bar" },
    ntf_limited      = { th = "❄️ รับรางวัลลิมิเต็ดไทม์แล้ว (วันที่ %d)!", en = "❄️ Claimed the limited-time reward (day %d)!" },
    ntf_eventpet     = { th = "🐾 สวมสัตว์อีเวนต์ %s แล้ว!", en = "🐾 Equipped event pet %s!" },
    ntf_lang         = { th = "🌐 เปลี่ยนภาษาเป็นไทยแล้ว", en = "🌐 Language set to English" },
    ntf_stopped      = { th = "⛔ หยุดฟีเจอร์อัตโนมัติทั้งหมดแล้ว", en = "⛔ Stopped all auto features" },
}

local function detectLang()
    local saved = getgenv().K_1_HUB.Lang
    if saved == "th" or saved == "en" then return saved end
    local ok, content = pcall(function()
        if readfile then return readfile(LANG_FILE) end
        return nil
    end)
    if ok and (content == "th" or content == "en") then return content end
    return "th"
end

local Lang = detectLang()

local function tr(key)
    local entry = T[key]
    if not entry then return key end
    return entry[Lang] or entry.en or key
end

local function saveLang()
    getgenv().K_1_HUB.Lang = Lang
    pcall(function()
        if writefile then writefile(LANG_FILE, Lang) end
    end)
end

-- รายการ element ที่ต้องอัปเดตข้อความเมื่อเปลี่ยนภาษา
-- Elements whose text updates when the language changes
local i18n = {}

local function track(obj, titleKey, descKey)
    table.insert(i18n, { obj = obj, title = titleKey, desc = descKey })
    return obj
end

local function applyLanguage()
    for _, e in ipairs(i18n) do
        if e.title then
            pcall(function() e.obj:SetTitle(tr(e.title)) end)
        end
        if e.desc then
            pcall(function() e.obj:SetDescription(tr(e.desc)) end)
        end
    end
end

getgenv().K_1_HUB.Lang = Lang
getgenv().K_1_HUB.SetLanguage = function(code)
    if code ~= "th" and code ~= "en" then return end
    Lang = code
    saveLang()
    applyLanguage()
end

--------------------------------------------------------------------
-- คอนฟิก / Config
--------------------------------------------------------------------

local Config = {
    AutoCatch      = false,
    AutoPullUp     = false,
    AutoBuyTrails  = false,
    AutoBuyFood    = false,
    AutoEquipSize  = false,
    AutoDailyReward= false,
    AutoClaimIndex = false,
    AutoEquipBest  = false,
    EquipBestInterval = 15,
    AutoEquipTitle = false,
    AutoPlaytimeReward = false,
    PlaytimeCheckInterval = 10,
    AutoUpgradeBase   = false,
    AutoUpgradePullUp = false,
    AutoClaimLimited  = false,
    AutoEquipEventPet = false,
    LimitedCheckInterval = 60,
    TrailTargets   = {
        { Name = "Green",  Cost = 8000     },
        { Name = "Blue",   Cost = 1000000  },
        { Name = "Purple", Cost = 40000000 },
    },
    BuyCheckInterval = 3,
    DailyCheckInterval = 30,
    AutoStart        = false,
    RevealPressDelay = 0.75,
    ThrowDelay       = 1.5,
}
getgenv().K_1_HUB.Config = Config

local State = {
    Phase       = nil,
    PhaseEndsAt = 0,
    Doing       = "idle",
}
getgenv().K_1_HUB.State = State

--------------------------------------------------------------------
-- ระบบจับสัตว์ / Throw & catch helpers
--------------------------------------------------------------------

local hookedSectionAt = false
local ThrowInput, TimingBar, ThrowState
local origSectionAt, origWaitForPress

local TOP_PRESS_DELAY = 0.8
local ACTION_NAME     = "K_1_HUB_PerfectPress"

local pendingThread, pendingToken = nil, 0
local catchDraining = false

local function finishPress(success, rainbow)
    local th = pendingThread
    pendingThread = nil
    pendingToken  = pendingToken + 1
    pcall(function() ContextActionService:UnbindAction(ACTION_NAME) end)
    if th then task.spawn(th, success, rainbow) end
end

local function onManualPress(_, state)
    if state ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass
    end
    if pendingThread then
        finishPress(true, false)
    end
    return Enum.ContextActionResult.Sink
end

local function autoPressAfter(delay)
    pendingThread = coroutine.running()
    local token = pendingToken
    pcall(function()
        ContextActionService:BindActionAtPriority(ACTION_NAME, onManualPress, false,
            Enum.ContextActionPriority.High.Value + 1,
            Enum.UserInputType.MouseButton1, Enum.UserInputType.Touch,
            Enum.KeyCode.Space, Enum.KeyCode.ButtonA)
    end)
    task.delay(delay, function()
        if pendingThread and token == pendingToken then
            finishPress(true, false)
        end
    end)
    local ok, rb = coroutine.yield()
    return ok == true, rb == true
end

local function perfectWaitForPress(rainbowReady)
    if not (Config.AutoCatch or catchDraining) then
        return origWaitForPress(rainbowReady)
    end
    if ThrowState then
        if ThrowState.Is("Aiming") then
            return autoPressAfter(TOP_PRESS_DELAY)
        end
        if ThrowState.Is("Reveal") or ThrowState.Is("Playing") then
            return autoPressAfter(Config.RevealPressDelay)
        end
    end
    return origWaitForPress(rainbowReady)
end

local function hookGameThrow()
    if hookedSectionAt then return true end
    local ok = pcall(function()
        local ps = LocalPlayer:WaitForChild("PlayerScripts", 15)
        local client = ps and ps:FindFirstChild("Client")
            or ps and ps:WaitForChild("Client", 15)
        ThrowInput = require(client.Throw.ThrowInput)
        TimingBar  = require(client.Throw.ThrowTimingBar)
        ThrowState = require(client.Throw.ThrowState)
    end)
    if ok and ThrowInput and TimingBar then
        origSectionAt    = TimingBar.SectionAt
        origWaitForPress = ThrowInput.WaitForPress
        hookedSectionAt = true
        return true
    end
    return false
end

local function setPerfectHook(enabled)
    if not hookedSectionAt then return end
    if enabled then

        TimingBar.SectionAt = function() return 7 end

        ThrowInput.WaitForPress = perfectWaitForPress
    else
        TimingBar.SectionAt    = origSectionAt
        ThrowInput.WaitForPress = origWaitForPress

        if pendingThread then finishPress(true, false) end
    end
end

local UILib = nil

local function notify(text, dur)
    if UILib then
        local ok = pcall(function()
            UILib:Notify({ Title = "K_1 HUB", Content = text, Type = "Info", Duration = dur or 3 })
        end)
        if ok then return end
    end
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "K_1 HUB", Text = text, Duration = dur or 3
        })
    end)
end

local function getRoot()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart"), char
end

local function getHumanoid()
    local char = LocalPlayer.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function getPad()
    local functional = workspace:FindFirstChild("Functional")
    return functional and functional:FindFirstChild("ThrowPad")
end

local function getPower()
    local pd = LocalPlayer:FindFirstChild("PlayerData")
    local p  = pd and pd:FindFirstChild("Power")
    if p and p.Value then return p.Value end
    return 0
end

local function getMyPlot()
    local functional = workspace:FindFirstChild("Functional")
    local plots = functional and functional:FindFirstChild("Spawns")
        and functional.Spawns:FindFirstChild("Plots")
    if not plots then return nil end
    for _, plot in ipairs(plots:GetChildren()) do
        if plot:GetAttribute("Owner") == LocalPlayer.UserId then
            return plot
        end
    end
    return nil
end

local function getPullUpBarPos()
    local plot = getMyPlot()
    if not plot then return nil end
    local functional = workspace:FindFirstChild("Functional")
    local markers = functional and functional:FindFirstChild("BaseItemsSpawnCFrames")
    if not markers then return nil end
    local num = plot.Name:match("%d+")
    local marker = num and markers:FindFirstChild(num)
    local cf = marker and marker:FindFirstChild("PullUpBarCFrame")
    if cf then return cf.CFrame.Position end
    return nil
end

local walkCancel = false

local function walkTo(targetPos, activeCheck)
    local hum = getHumanoid()
    local root = getRoot()
    if not (hum and root) then return false end

    local deadline = os.clock() + 25
    while os.clock() < deadline do
        if walkCancel or (activeCheck and not activeCheck()) then
            hum:Move(Vector3.zero)
            return false
        end
        if not root.Parent or hum.Health <= 0 then return false end

        local dist = (root.Position - targetPos).Magnitude
        if dist <= 5 then
            hum:Move(Vector3.zero)
            return true
        end

        hum:MoveTo(targetPos)
        local reached = false
        local conn = hum.MoveToFinished:Connect(function() reached = true end)
        local t0 = os.clock()
        while not reached and os.clock() - t0 < 8 do
            task.wait(0.1)
            if walkCancel or (activeCheck and not activeCheck()) then
                conn:Disconnect()
                hum:Move(Vector3.zero)
                return false
            end
            if not root.Parent then break end
        end
        conn:Disconnect()

        if not reached then
            hum.Jump = true
            task.wait(0.3)
        end
    end

    root = getRoot()
    if root then
        local char = LocalPlayer.Character
        if char then char:PivotTo(CFrame.new(targetPos + Vector3.new(0, 4, 0))) end
        return true
    end
    return false
end

local placeIndex = 0
local function nextPlacePosition()
    local plot = getMyPlot()
    if not plot then return nil end
    local ok, cf = pcall(function() return plot:GetBoundingBox() end)
    if not ok or not cf then
        return plot:GetPivot().Position + Vector3.new(0, 3, 0)
    end
    placeIndex = placeIndex + 1
    local ring   = math.floor((placeIndex - 1) / 8)
    local angle  = ((placeIndex - 1) % 8) * (math.pi * 2 / 8) + ring * 0.4
    local radius = 4 + ring * 4
    local base   = cf.Position
    return Vector3.new(base.X + math.cos(angle) * radius, base.Y + 3, base.Z + math.sin(angle) * radius)
end

local function placeAllAnimals()
    if not RE_PlaceAnimal then return end
    local char = LocalPlayer.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    if not (char and humanoid and backpack) then return end

    local pos = nextPlacePosition()
    if not pos then return end

    for _, tool in ipairs(backpack:GetChildren()) do
        if tool:IsA("Tool") and tool:GetAttribute("AnimalId") then
            humanoid:EquipTool(tool)
            task.wait(0.25)
            pcall(function() RE_PlaceAnimal:FireServer(pos) end)
            task.wait(0.35)
        end
    end
end

local function pullUpTick()
    if not RE_X2Boost then return end
    local pd = LocalPlayer:FindFirstChild("PlayerData")
    local onBar = pd and pd:FindFirstChild("OnPullUpBar")
    local x2On  = pd and pd:FindFirstChild("PullUpBarX2Active")
    if onBar and onBar.Value and x2On and not x2On.Value then
        pcall(function() RE_X2Boost:FireServer() end)
    end
end

local lastBuyCheck = 0

local function bnFromNumber(n)
    if n == 0 then return { mantissa = 0, exponent = 0 } end
    local e = math.floor(math.log10(math.abs(n)))
    return { mantissa = n / 10 ^ e, exponent = e }
end

local function bnGE(a, b)
    if a.mantissa == 0 then return b.mantissa <= 0 end
    if b.mantissa == 0 then return true end
    if a.exponent == b.exponent then return a.mantissa >= b.mantissa end
    return a.exponent > b.exponent
end

local function getMoneyBN()
    return {
        mantissa = LocalPlayer:GetAttribute("CashMantissa") or 0,
        exponent = LocalPlayer:GetAttribute("CashExponent") or 0,
    }
end

local function getTrailTargets()
    if TrailsCfg and type(TrailsCfg.Items) == "table" then
        local list = {}
        for id, item in pairs(TrailsCfg.Items) do
            table.insert(list, { Name = id, Cost = item.CashCost, World2 = item.World2 == true })
        end
        table.sort(list, function(x, y) return x.Cost < y.Cost end)
        return list
    end
    return Config.TrailTargets
end

local function readTrailStatus()
    local ok, status = pcall(function() return RF_GetInventoryStatus:InvokeServer() end)
    if not (ok and type(status) == "table") then return nil end
    local owned = {}
    for _, item in pairs(status.Trails or {}) do
        if type(item) == "table" and item.Owned then
            owned[item.Id] = true
        end
    end
    return owned, status.EquippedTrail or ""
end

local function autoBuyTick()
    if not Config.AutoBuyTrails then return end
    if os.clock() - lastBuyCheck < Config.BuyCheckInterval then return end
    lastBuyCheck = os.clock()
    if not (RF_BuyWithCash and RF_GetInventoryStatus and RF_EquipItem) then return end

    local owned, equipped = readTrailStatus()
    if not owned then return end

    local targets = getTrailTargets()
    local inHeaven = LocalPlayer:GetAttribute("InHeaven") == true

    for _, trail in ipairs(targets) do
        if not owned[trail.Name] and (inHeaven or not trail.World2) then
            if not bnGE(getMoneyBN(), bnFromNumber(trail.Cost)) then
                break
            end
            pcall(function() RF_BuyWithCash:InvokeServer("Trail", trail.Name) end)
            task.wait(0.5)

            local owned2, equipped2 = readTrailStatus()
            if owned2 and owned2[trail.Name] then
                owned, equipped = owned2, equipped2
                notify(tr("ntf_bought_trail"):format(trail.Name), 3)
            else
                break
            end
        end
    end

    for i = #targets, 1, -1 do
        local t = targets[i]
        if owned[t.Name] then
            if equipped ~= t.Name then
                pcall(function() RF_EquipItem:InvokeServer("Trail", t.Name) end)
                notify(tr("ntf_equip_trail"):format(t.Name), 3)
            end
            break
        end
    end
end

local lastFoodCheck = 0

local function autoFoodTick()
    if not Config.AutoBuyFood then return end
    if os.clock() - lastFoodCheck < Config.BuyCheckInterval then return end
    lastFoodCheck = os.clock()
    if not (RF_PurchaseFood and RF_EquipFood and RF_GetFoodStatus and Foods) then return end

    local ok, status = pcall(function() return RF_GetFoodStatus:InvokeServer() end)
    if not (ok and type(status) == "table") then return end

    local owned, equipped = {}, status.Equipped
    for _, n in ipairs(status.Owned or {}) do owned[n] = true end

    local inHeaven = LocalPlayer:GetAttribute("InHeaven") == true
    local moneyBN = getMoneyBN()

    for _, food in ipairs(Foods) do
        if not (food.World2 and not inHeaven) and not owned[food.Name]
        and bnGE(moneyBN, bnFromNumber(food.Price)) then
            local bought = pcall(function()
                RF_PurchaseFood:InvokeServer(food.Name)
            end)
            if bought then
                owned[food.Name] = true
                notify(tr("ntf_bought_food"):format(food.Name), 3)
                pcall(function() RF_EquipFood:InvokeServer(food.Name) end)
                equipped = food.Name
                moneyBN = getMoneyBN()
            end
        end
    end

    if equipped ~= nil then
        local best = nil
        for _, food in ipairs(Foods) do
            if owned[food.Name] and not (food.World2 and not inHeaven) then
                best = food.Name
            end
        end
        if best and equipped ~= best then
            pcall(function() RF_EquipFood:InvokeServer(best) end)
            notify(tr("ntf_equip_food"):format(best), 2)
        end
    end
end

local lastSizeCheck = 0

local function autoSizeTick()
    if not Config.AutoEquipSize then return end
    if os.clock() - lastSizeCheck < 5 then return end
    lastSizeCheck = os.clock()
    if not (RF_SizeEquip and SizeStages) then return end

    local pd = LocalPlayer:FindFirstChild("PlayerData")
    local lvV = pd and pd:FindFirstChild("Level")
    local eqV = pd and pd:FindFirstChild("EquippedSizeLevel")
    if not (lvV and eqV) then return end

    local level, best = lvV.Value, nil
    for _, stage in ipairs(SizeStages) do
        if stage.Level <= level then best = stage end
    end

    if best and best.Level ~= eqV.Value then
        local ok = pcall(function() RF_SizeEquip:InvokeServer(best.Level) end)
        if ok then
            notify(tr("ntf_equip_size"):format(
                tostring(best.Multiplier), tostring(best.Level)), 3)
        end
    end
end

local lastDailyCheck = 0

local function autoDailyTick()
    if not Config.AutoDailyReward then return end
    if os.clock() - lastDailyCheck < Config.DailyCheckInterval then return end
    lastDailyCheck = os.clock()
    if not (RF_GetDailyStatus and RF_ClaimDaily) then return end

    local ok, status = pcall(function() return RF_GetDailyStatus:InvokeServer() end)
    if ok and type(status) == "table" and status.CanClaim and status.Day then
        local claimed = pcall(function()
            RF_ClaimDaily:InvokeServer(status.Day)
        end)
        if claimed then
            notify(tr("ntf_daily_claim"):format(tostring(status.Day)), 3)
        end
    end
end

local lastTitleCheck = 0

local function autoEquipTitleTick()
    if not Config.AutoEquipTitle then return end
    if os.clock() - lastTitleCheck < 5 then return end
    lastTitleCheck = os.clock()
    if not (RF_EquipTitle and GiantAuraMod) then return end

    local pd = LocalPlayer:FindFirstChild("PlayerData")
    if not pd then return end
    local function val(name)
        local v = pd:FindFirstChild(name)
        return v and v.Value
    end

    local mask = math.max(tonumber(val("GiantTitleUnlockMask")) or 0, 0)
    local rookie = val("RookieUnlocked") == true or val("TutorialCompleted") == true
    local equipped = tonumber(val("EquippedGiantTitle")) or 0

    local best = 0
    for i = #GiantAuraMod.Tiers, 1, -1 do
        if GiantAuraMod.HasTitle(mask, i, rookie) then
            best = i
            break
        end
    end
    if best == 0 then return end

    if best == equipped then return end

    local ok, result = pcall(function() return RF_EquipTitle:InvokeServer(best) end)
    if ok and result then
        local info = GiantAuraMod.GetTitle(best)
        notify(tr("ntf_title_eq"):format(tostring(info.Name), tostring(info.Multiplier)), 4)
    else
        lastTitleCheck = os.clock() + 10
    end
end

local lastPlaytimeCheck = 0

local function fetchPlaytimeStatus()
    local ok, status = pcall(function() return RF_PlaytimeStatus:InvokeServer() end)
    if not (ok and type(status) == "table" and status.StartedAt) then return nil end
    local claimed = {}
    for _, tier in ipairs(status.ClaimedTiers or {}) do
        claimed[tier] = true
    end
    return status, claimed
end

local function autoPlaytimeTick()
    if not Config.AutoPlaytimeReward then return end
    if os.clock() - lastPlaytimeCheck < Config.PlaytimeCheckInterval then return end
    lastPlaytimeCheck = os.clock()
    if not (RF_PlaytimeStatus and RF_PlaytimeClaim and PlaytimeCfg) then return end

    local status, claimed = fetchPlaytimeStatus()
    if not status then return end

    local played = workspace:GetServerTimeNow() - status.StartedAt
    local ready = {}
    for tier, info in ipairs(PlaytimeCfg.Tiers) do
        if not claimed[tier] and info.Minutes * 60 <= played then
            table.insert(ready, tier)
        end
    end
    if #ready == 0 then return end

    for _, tier in ipairs(ready) do
        pcall(function() RF_PlaytimeClaim:InvokeServer(tier) end)
        task.wait(0.3)
    end

    local status2, claimed2 = fetchPlaytimeStatus()
    if status2 then
        for _, tier in ipairs(ready) do
            if claimed2[tier] then
                notify(tr("ntf_playtime"):format(PlaytimeCfg.Tiers[tier].Minutes), 3)
            end
        end
    end
end

local lastEquipBest = 0
local equipBestSig = nil

local function getAnimalSignature()
    local count = 0
    local function scan(container)
        if not container then return end
        for _, tool in ipairs(container:GetChildren()) do
            if tool:IsA("Tool") and tool:GetAttribute("AnimalId") then
                count = count + 1
            end
        end
    end
    scan(LocalPlayer:FindFirstChildOfClass("Backpack"))
    scan(LocalPlayer.Character)
    local pd = LocalPlayer:FindFirstChild("PlayerData")
    local baseLevel = pd and pd:FindFirstChild("BaseLevel")
    return count .. ":" .. tostring(baseLevel and baseLevel.Value or 0)
end

local function autoEquipBestTick()
    if not Config.AutoEquipBest then return end
    if os.clock() - lastEquipBest < Config.EquipBestInterval then return end
    lastEquipBest = os.clock()
    if not RE_EquipBest then return end

    local sig = getAnimalSignature()
    if sig == equipBestSig then return end

    equipBestSig = sig
    pcall(function() RE_EquipBest:FireServer() end)

    task.delay(3, function()
        equipBestSig = getAnimalSignature()
    end)
end

local lastIndexCheck = 0

local function autoClaimIndexTick()
    if not Config.AutoClaimIndex then return end
    if os.clock() - lastIndexCheck < 5 then return end
    lastIndexCheck = os.clock()
    if not RF_ClaimAll then return end

    local pd = LocalPlayer:FindFirstChild("PlayerData")
    local unclaimed = pd and pd:FindFirstChild("UnclaimedIndexRewards")
    if not (unclaimed and unclaimed.Value > 0) then return end

    local count = unclaimed.Value
    local ok = pcall(function() RF_ClaimAll:InvokeServer() end)
    if ok then
        notify(tr("ntf_index"):format(count), 3)
    end
end

--------------------------------------------------------------------
-- ลิมิเต็ดไทม์ / Limited-time event (Winter Echo) rewards
--------------------------------------------------------------------

-- รายชื่อสัตว์เลี้ยงอีเวนต์ (สำรอง เผื่อโหลด config จากเกมไม่ได้)
-- Event pet fallback list (loaded live from DailyRewardsConfig when possible)
local WINTER_PETS_FALLBACK = {
    { Id = "pip",   Name = "Polar Pip",   Percent = 100  },
    { Id = "crumb", Name = "Ginger Bear", Percent = 125  },
    { Id = "sprig", Name = "Holly Fox",   Percent = 175  },
    { Id = "lumen", Name = "Aurora Owl",  Percent = 250  },
    { Id = "rudy",  Name = "Santa Stag",  Percent = 550  },
    { Id = "nova",  Name = "Noel Dragon", Percent = 1200 },
}

local lastLimitedCheck = 0

local function autoLimitedTick()
    if not (Config.AutoClaimLimited or Config.AutoEquipEventPet) then return end
    if os.clock() - lastLimitedCheck < Config.LimitedCheckInterval then return end
    lastLimitedCheck = os.clock()
    if not RF_LimitedAction then return end

    local ok, status = pcall(function()
        return RF_LimitedAction:InvokeServer("Status", nil)
    end)
    if not (ok and type(status) == "table") or status.Hidden then return end

    local active = status.Active == true and status.Upcoming ~= true

    -- รับบูสต์ลิมิเต็ดไทม์วันที่ 1-2 (x2 เงิน / x2 พลัง)
    -- Claim the day 1-2 limited-time boosts (x2 cash / x2 power)
    if Config.AutoClaimLimited and active then
        local days = tonumber(status.Days) or 0
        for day = 1, 2 do
            if day <= days and not (status.Claimed or {})[tostring(day)] then
                local okClaim, result = pcall(function()
                    return RF_LimitedAction:InvokeServer("Claim", day)
                end)
                if okClaim then
                    notify(tr("ntf_limited"):format(day), 3)
                    if type(result) == "table" and not result.Hidden then
                        status = result
                    end
                    task.wait(0.3)
                end
            end
        end
    end

    -- สวมสัตว์อีเวนต์ที่ดีที่สุดที่มี
    -- Equip the best owned event pet
    if Config.AutoEquipEventPet and type(status.Owned) == "table" then
        local pets = (type(WinterPets) == "table" and #WinterPets > 0) and WinterPets or WINTER_PETS_FALLBACK
        local best, bestPct = nil, -1
        for _, pet in ipairs(pets) do
            if type(pet) == "table" and status.Owned[pet.Id]
            and (tonumber(pet.Percent) or 0) > bestPct then
                best, bestPct = pet, tonumber(pet.Percent) or 0
            end
        end
        if best and status.Equipped ~= best.Id then
            local okEquip = pcall(function()
                RF_LimitedAction:InvokeServer("Equip", best.Id)
            end)
            if okEquip then
                notify(tr("ntf_eventpet"):format(tostring(best.Name)), 3)
            end
        end
    end
end

--------------------------------------------------------------------
-- อัปเกรด / Upgrades
--------------------------------------------------------------------

local lastBaseUpCheck, lastBarUpCheck = 0, 0
local baseUpRetryAt, barUpRetryAt = 0, 0

local function runUpgrade(levelName, remote, getNextCost, labelKey)
    local pd = LocalPlayer:FindFirstChild("PlayerData")
    local levelValue = pd and pd:FindFirstChild(levelName)
    if not levelValue then return true end

    for _ = 1, 20 do
        local level = levelValue.Value
        local cost = getNextCost(level)
        if not cost then return true end
        if not bnGE(getMoneyBN(), bnFromNumber(cost)) then return true end

        pcall(function() remote:FireServer() end)

        local t0 = os.clock()
        while levelValue.Value == level and os.clock() - t0 < 2 do
            task.wait(0.1)
        end
        if levelValue.Value == level then
            return false
        end
        notify(tr("ntf_upgraded"):format(tr(labelKey), levelValue.Value), 3)
    end
    return true
end

local function autoUpgradeBaseTick()
    if not Config.AutoUpgradeBase then return end
    if os.clock() < baseUpRetryAt then return end
    if os.clock() - lastBaseUpCheck < Config.BuyCheckInterval then return end
    lastBaseUpCheck = os.clock()
    if not (RE_BaseUpgrade and BaseUpgradesCfg) then return end

    local ok = runUpgrade("BaseLevel", RE_BaseUpgrade, function(level)
        if level >= BaseUpgradesCfg.MAX_LEVEL then return nil end
        local nextLevel = BaseUpgradesCfg.Levels[level + 1]
        return nextLevel and nextLevel.UpgradeCost
    end, "lbl_fence")
    if not ok then
        baseUpRetryAt = os.clock() + 20
        notify(tr("ntf_fence_fail"), 4)
    end
end

local function autoUpgradePullUpTick()
    if not Config.AutoUpgradePullUp then return end
    if os.clock() < barUpRetryAt then return end
    if os.clock() - lastBarUpCheck < Config.BuyCheckInterval then return end
    lastBarUpCheck = os.clock()
    if not (RE_PullUpUpgrade and PullUpBarCfg) then return end

    local ok = runUpgrade("PullUpBarLevel", RE_PullUpUpgrade, function(level)
        local inHeaven = LocalPlayer:GetAttribute("InHeaven") == true

        if level >= PullUpBarCfg.GetMaxLevel(inHeaven) then return nil end
        return PullUpBarCfg.GetUpgradeCost(level + 1, inHeaven)
    end, "lbl_barup")
    if not ok then
        barUpRetryAt = os.clock() + 20
        notify(tr("ntf_barup_fail"), 4)
    end
end

local loopRunning = false

local function shouldRun()
    return Config.AutoCatch or Config.AutoPullUp or Config.AutoBuyTrails
        or Config.AutoBuyFood or Config.AutoEquipSize or Config.AutoDailyReward
        or Config.AutoUpgradeBase or Config.AutoUpgradePullUp or Config.AutoClaimIndex
        or Config.AutoEquipBest or Config.AutoEquipTitle or Config.AutoPlaytimeReward
        or Config.AutoClaimLimited or Config.AutoEquipEventPet
end

local RF_RequestThrow, RE_FinishThrow = nil, nil
task.spawn(function()
    RF_RequestThrow = getRemote("RF/RequestThrow")
    RE_FinishThrow  = getRemote("RE/FinishThrow")
end)

local catchHooked = false

local function startMaster()
    if loopRunning then return end
    loopRunning = true
    walkCancel = false

    task.spawn(function()
        local round = 0
        while Config.AutoCatch or Config.AutoPullUp do
            pcall(function()

                if Config.AutoCatch and catchDraining then
                    catchDraining = false
                    if ThrowInput then
                        pcall(function() ThrowInput.SetAutoEnabled(true) end)
                    end
                end

                if Config.AutoCatch and not catchHooked then
                    catchHooked = hookGameThrow()
                    setPerfectHook(catchHooked)
                    if catchHooked then
                        pcall(function() ThrowInput.SetAutoEnabled(true) end)
                    end
                end

                if Config.AutoCatch then
                    State.Phase = "Catch"
                elseif Config.AutoPullUp then
                    State.Phase = "PullUp"
                else
                    State.Phase = nil
                end

                if State.Phase == "PullUp" then
                    State.Doing = "pullup"
                    local barPos = getPullUpBarPos()
                    if barPos then
                        local root = getRoot()
                        if root and (root.Position - barPos).Magnitude > 4.5 then
                            State.Doing = "walking"
                            walkTo(barPos, function()
                                return shouldRun() and State.Phase == "PullUp"
                            end)
                        else
                            pullUpTick()
                            task.wait(0.4)
                        end
                    else
                        task.wait(1)
                    end
                elseif State.Phase == "Catch" then
                    local root, char = getRoot()
                    local pad = getPad()

                    if pad and root and char and (root.Position - pad.Position).Magnitude > 5 then
                        State.Doing = "warping"
                        char:PivotTo(CFrame.new(pad.Position + Vector3.new(0, 4, 0)))
                        task.wait(0.35)
                    end
                    State.Doing = "catch"

                    if not catchHooked then
                        if RF_RequestThrow then
                            pcall(function() RF_RequestThrow:InvokeServer(7, getPower(), false) end)
                        end
                        task.wait(1.2)
                        if RE_FinishThrow then
                            pcall(function() RE_FinishThrow:FireServer() end)
                        end
                    end
                    placeAllAnimals()
                    task.wait(math.max(Config.ThrowDelay, 0.5))
                else

                    State.Doing = "idle"
                    task.wait(0.5)
                end
            end)
            task.wait(0.05)
        end
        loopRunning = false
        State.Phase = nil
        State.Doing = "idle"
    end)
end

local function stopCatch()
    if ThrowInput then
        pcall(function() ThrowInput.SetAutoEnabled(false) end)
    end

    local phase = ThrowState and ThrowState.Phase
    local busy = hookedSectionAt and phase ~= nil and phase ~= "Idle" and phase ~= "RingRush"
    if not busy then
        catchDraining = false
        setPerfectHook(false)
        catchHooked = false
        return
    end

    if catchDraining then return end
    catchDraining = true
    task.spawn(function()
        local t0 = os.clock()
        while catchDraining and os.clock() - t0 < 30 do
            local ph = ThrowState and ThrowState.Phase
            if ph == nil or ph == "Idle" or ph == "RingRush" then break end
            task.wait(0.2)
        end
        if not catchDraining then return end
        catchDraining = false
        if not Config.AutoCatch then
            setPerfectHook(false)
            catchHooked = false
        end
    end)
end

local function stopAll()
    Config.AutoCatch = false
    Config.AutoPullUp = false
    Config.AutoBuyTrails = false
    Config.AutoBuyFood = false
    Config.AutoEquipSize = false
    Config.AutoDailyReward = false
    Config.AutoUpgradeBase = false
    Config.AutoUpgradePullUp = false
    Config.AutoClaimIndex = false
    Config.AutoEquipBest = false
    Config.AutoEquipTitle = false
    Config.AutoPlaytimeReward = false
    Config.AutoClaimLimited = false
    Config.AutoEquipEventPet = false
    walkCancel = true
    stopCatch()

    if RE_StopPullUp then
        pcall(function() RE_StopPullUp:FireServer() end)
    end
    task.delay(0.5, function()
        walkCancel = false

        local pd = LocalPlayer:FindFirstChild("PlayerData")
        local onBar = pd and pd:FindFirstChild("OnPullUpBar")
        local barPos = getPullUpBarPos()
        local root = getRoot()
        if onBar and onBar.Value and barPos and root
        and (root.Position - barPos).Magnitude <= 12 then
            walkTo(barPos + Vector3.new(0, 0, 14))
            notify(tr("ntf_left_bar"), 2)
        end
    end)
end

local function stopPullUp()
    if RE_StopPullUp then
        pcall(function() RE_StopPullUp:FireServer() end)
    end
    task.delay(0.5, function()
        if Config.AutoPullUp or Config.AutoCatch then return end
        local pd = LocalPlayer:FindFirstChild("PlayerData")
        local onBar = pd and pd:FindFirstChild("OnPullUpBar")
        local barPos = getPullUpBarPos()
        local root = getRoot()
        if onBar and onBar.Value and barPos and root
        and (root.Position - barPos).Magnitude <= 12 then
            walkTo(barPos + Vector3.new(0, 0, 14))
        end
    end)
end

local servicesAlive = false

local function startServices()
    if servicesAlive then return end
    servicesAlive = true
    local services = {
        autoBuyTick, autoFoodTick, autoSizeTick, autoDailyTick,
        autoUpgradeBaseTick, autoUpgradePullUpTick, autoClaimIndexTick,
        autoEquipBestTick, autoEquipTitleTick, autoPlaytimeTick,
        autoLimitedTick,
    }
    for _, tick in ipairs(services) do
        task.spawn(function()
            while servicesAlive do
                pcall(tick)
                task.wait(0.2)
            end
        end)
    end
end

getgenv().K_1_HUB.Start = startMaster
getgenv().K_1_HUB.Stop  = stopAll
getgenv().K_1_HUB.StopCatch  = stopCatch
getgenv().K_1_HUB.StopPullUp = stopPullUp

local OASIS_URL = "https://raw.githubusercontent.com/thanyathonbuthong-ai/UI/refs/heads/main/UI%20KIM%20(1.0)"

local function loadOasis()
    local ok, lib = pcall(function()
        return loadstring(game:HttpGet(OASIS_URL))()
    end)
    if ok and type(lib) == "table" and lib.CreateWindow then
        return lib
    end
    warn("[K_1 HUB] Failed to load OasisUI: " .. tostring(lib))
    return nil
end

local uiAlive = false

local function applyMaster()
    if Config.AutoCatch or Config.AutoPullUp then
        startMaster()
    end
end

local function statusInfo()
    if not shouldRun() then
        return tr("st_stopped"), "TextMuted"
    elseif State.Phase == "PullUp" then
        return tr("st_pullup"), "Warning"
    elseif State.Doing == "warping" then
        return tr("st_warping"), "Accent"
    elseif State.Doing == "walking" then
        return tr("st_walking"), "Accent"
    elseif Config.AutoCatch then
        return tr("st_catching"), "Success"
    end
    return tr("st_running"), "Accent"
end

--------------------------------------------------------------------
-- ไอคอน HUB ขนาด 55px / Custom 55 px hub icon
--------------------------------------------------------------------

local HUB_ICON_ID   = "118938233860663"
local HUB_ICON_SIZE = 55

local function styleHubIcon(Library, Window)
    -- ขยายกรอบโลโก้ (Mark) ให้พอดีกับไอคอน 55px
    -- Enlarge the logo badge (Mark) to fit the 55 px icon
    local topbar = Window and Window.Topbar
    if not topbar then return end
    local mark = topbar:FindFirstChild("Mark")
    if not mark then return end

    local markSize = HUB_ICON_SIZE + 6
    local markX, markY = 15, (64 - markSize) / 2

    local icon = mark:FindFirstChildWhichIsA("ImageLabel")
    if icon then
        icon.Size = UDim2.fromOffset(HUB_ICON_SIZE, HUB_ICON_SIZE)
        -- คงสีต้นฉบับของโลโก้ ไม่ให้ธีมมาเปลี่ยนสี
        -- Keep the logo's original colors instead of the theme tint
        pcall(function() Library.Theme.Unbind(icon, "ImageColor3") end)
        icon.ImageColor3 = Color3.new(1, 1, 1)
    end

    mark.Size = UDim2.fromOffset(markSize, markSize)
    mark.Position = UDim2.fromOffset(markX, markY)

    local halo = topbar:FindFirstChild("Halo")
    if halo then
        halo.Size = UDim2.fromOffset(markSize + 8, markSize + 8)
        halo.Position = UDim2.fromOffset(markX - 4, markY - 4)
        local haloCorner = halo:FindFirstChildOfClass("UICorner")
        if haloCorner then haloCorner.CornerRadius = UDim.new(0, 24) end
    end

    -- ปรับมุมโค้งให้ไล่สัดส่วนกับกรอบที่ใหญ่ขึ้น
    -- Scale the corner radius to the bigger badge
    for _, c in ipairs(mark:GetDescendants()) do
        if c:IsA("UICorner") then c.CornerRadius = UDim.new(0, 19) end
    end

    -- ขยับชื่อ HUB กับ subtitle ให้พ้นโลโก้ที่ใหญ่ขึ้น
    -- Shift the title & subtitle clear of the bigger icon
    local textX = markX + markSize + 13
    local heading = topbar:FindFirstChild("Heading")
    if heading then heading.Position = UDim2.fromOffset(textX, 13) end
    local sub = topbar:FindFirstChild("Subtitle")
    if sub then sub.Position = UDim2.fromOffset(textX, 33) end
end

local function buildUI(Library)
    -- Settings = false: ปิดแท็บตั้งค่าของไลบรารี เพราะเราสร้างแท็บตั้งค่าของเราเองด้านล่าง
    -- Settings = false: disable the library's built-in tab, we build our own below
    local Window = Library:CreateWindow({
        GuiName   = "K_1_HUB",
        Title     = "K_1 HUB",
        Subtitle  = "MAP Throw for TITAN PETS!",
        Icon      = HUB_ICON_ID,
        Folder    = "K_1_HUB",
        ToggleKey = "RightShift",
        Home      = false,
        Settings  = false,
    })
    UILib = Library

    -- ติดตั้งโลโก้ HUB 55px / apply the 55 px hub logo
    styleHubIcon(Library, Window)

    local farm = track(Window:Tab({ Title = tr("tab_farm"), Icon = "swords", Id = "Farm" }), "tab_farm")
    local shop = track(Window:Tab({ Title = tr("tab_shop"), Icon = "gem", Id = "Shop" }), "tab_shop")
    local settingsTab = track(Window:Tab({ Title = tr("tab_settings"), Icon = "settings", Id = "Settings" }), "tab_settings")

    local catchToggle, pullToggle
    local autoToggles = {}

    local catchSec = track(farm:Section({ Title = tr("sec_catch"), Icon = "crosshair", Side = "Left", Id = "farm/catch" }), "sec_catch")
    catchToggle = track(catchSec:Toggle({
        Title       = tr("tgl_catch"),
        Description = tr("tgl_catch_d"),
        Default     = Config.AutoCatch,
        Callback    = function(on)
            if on and Config.AutoPullUp then

                Config.AutoPullUp = false
                pullToggle:Set(false, true)
                stopPullUp()
            end
            Config.AutoCatch = on
            if not on then stopCatch() end
            applyMaster()
        end,
    }), "tgl_catch", "tgl_catch_d")
    table.insert(autoToggles, catchToggle)
    track(catchSec:Slider({
        Title       = tr("sld_speed"),
        Description = tr("sld_speed_d"),
        Min = 0.2, Max = 4, Step = 0.1,
        Default     = Config.ThrowDelay,
        Suffix      = " s",
        Callback    = function(value) Config.ThrowDelay = value end,
    }), "sld_speed", "sld_speed_d")

    local pullSec = track(farm:Section({ Title = tr("sec_pullup"), Icon = "trending-up", Side = "Left", Id = "farm/pullup" }), "sec_pullup")
    pullToggle = track(pullSec:Toggle({
        Title       = tr("tgl_pullup"),
        Description = tr("tgl_pullup_d"),
        Default     = Config.AutoPullUp,
        Callback    = function(on)
            if on and Config.AutoCatch then

                Config.AutoCatch = false
                catchToggle:Set(false, true)
                stopCatch()
            end
            Config.AutoPullUp = on
            if not on then stopPullUp() end
            applyMaster()
        end,
    }), "tgl_pullup", "tgl_pullup_d")
    table.insert(autoToggles, pullToggle)

    local statusSec = track(farm:Section({ Title = tr("sec_status"), Icon = "activity", Side = "Right", Id = "farm/status" }), "sec_status")
    local statusLabel = track(statusSec:Label({ Text = tr("lbl_status"), Color = "Text", Value = tr("st_stopped"), ValueColor = "TextMuted" }), "lbl_status")
    track(statusSec:Callout({
        Type = "Info",
        Text = tr("call_hint"),
    }), nil, "call_hint")

    local buySec = track(shop:Section({ Title = tr("sec_autobuy"), Icon = "gem", Side = "Left", Id = "shop/buy" }), "sec_autobuy")
    local trailsTgl = track(buySec:Toggle({
        Title       = tr("tgl_trails"),
        Description = tr("tgl_trails_d"),
        Default     = Config.AutoBuyTrails,
        Callback    = function(on)
            Config.AutoBuyTrails = on
            lastBuyCheck = 0
            if on then
                notify(tr("ntf_trails_on"):format(Config.BuyCheckInterval), 3)
            end
            applyMaster()
        end,
    }), "tgl_trails", "tgl_trails_d")
    table.insert(autoToggles, trailsTgl)
    local foodTgl = track(buySec:Toggle({
        Title       = tr("tgl_food"),
        Description = tr("tgl_food_d"),
        Default     = Config.AutoBuyFood,
        Callback    = function(on)
            Config.AutoBuyFood = on
            lastFoodCheck = 0
            applyMaster()
        end,
    }), "tgl_food", "tgl_food_d")
    table.insert(autoToggles, foodTgl)

    local upSec = track(shop:Section({ Title = tr("sec_upgrade"), Icon = "trending-up", Side = "Left", Id = "shop/upgrade" }), "sec_upgrade")
    local fenceTgl = track(upSec:Toggle({
        Title       = tr("tgl_fence"),
        Description = tr("tgl_fence_d"),
        Default     = Config.AutoUpgradeBase,
        Callback    = function(on)
            Config.AutoUpgradeBase = on
            lastBaseUpCheck, baseUpRetryAt = 0, 0
            applyMaster()
        end,
    }), "tgl_fence", "tgl_fence_d")
    table.insert(autoToggles, fenceTgl)
    local barUpTgl = track(upSec:Toggle({
        Title       = tr("tgl_barup"),
        Description = tr("tgl_barup_d"),
        Default     = Config.AutoUpgradePullUp,
        Callback    = function(on)
            Config.AutoUpgradePullUp = on
            lastBarUpCheck, barUpRetryAt = 0, 0
            applyMaster()
        end,
    }), "tgl_barup", "tgl_barup_d")
    table.insert(autoToggles, barUpTgl)

    local rewardSec = track(shop:Section({ Title = tr("sec_rewards"), Icon = "crown", Side = "Left", Id = "shop/reward" }), "sec_rewards")
    local titleTgl = track(rewardSec:Toggle({
        Title       = tr("tgl_title"),
        Description = tr("tgl_title_d"),
        Default     = Config.AutoEquipTitle,
        Callback    = function(on)
            Config.AutoEquipTitle = on
            lastTitleCheck = 0
            applyMaster()
        end,
    }), "tgl_title", "tgl_title_d")
    table.insert(autoToggles, titleTgl)
    local playtimeTgl = track(rewardSec:Toggle({
        Title       = tr("tgl_playtime"),
        Description = tr("tgl_playtime_d"),
        Default     = Config.AutoPlaytimeReward,
        Callback    = function(on)
            Config.AutoPlaytimeReward = on
            lastPlaytimeCheck = 0
            applyMaster()
        end,
    }), "tgl_playtime", "tgl_playtime_d")
    table.insert(autoToggles, playtimeTgl)

    -- ลิมิเต็ดไทม์ / Limited Time event
    local limitedSec = track(shop:Section({ Title = tr("sec_limited"), Icon = "sparkles", Side = "Right", Id = "shop/limited" }), "sec_limited")
    local limitedTgl = track(limitedSec:Toggle({
        Title       = tr("tgl_limited"),
        Description = tr("tgl_limited_d"),
        Default     = Config.AutoClaimLimited,
        Callback    = function(on)
            Config.AutoClaimLimited = on
            lastLimitedCheck = 0
            applyMaster()
        end,
    }), "tgl_limited", "tgl_limited_d")
    table.insert(autoToggles, limitedTgl)
    local eventPetTgl = track(limitedSec:Toggle({
        Title       = tr("tgl_eventpet"),
        Description = tr("tgl_eventpet_d"),
        Default     = Config.AutoEquipEventPet,
        Callback    = function(on)
            Config.AutoEquipEventPet = on
            lastLimitedCheck = 0
            applyMaster()
        end,
    }), "tgl_eventpet", "tgl_eventpet_d")
    table.insert(autoToggles, eventPetTgl)
    track(limitedSec:Callout({
        Type = "Warning",
        Text = tr("call_limited"),
    }), nil, "call_limited")

    local miscSec = track(shop:Section({ Title = tr("sec_other"), Icon = "gift", Side = "Right", Id = "shop/misc" }), "sec_other")
    local sizeTgl = track(miscSec:Toggle({
        Title       = tr("tgl_size"),
        Description = tr("tgl_size_d"),
        Default     = Config.AutoEquipSize,
        Callback    = function(on)
            Config.AutoEquipSize = on
            lastSizeCheck = 0
            applyMaster()
        end,
    }), "tgl_size", "tgl_size_d")
    table.insert(autoToggles, sizeTgl)
    local equipBestTgl = track(miscSec:Toggle({
        Title       = tr("tgl_best"),
        Description = tr("tgl_best_d"),
        Default     = Config.AutoEquipBest,
        Callback    = function(on)
            Config.AutoEquipBest = on
            lastEquipBest = 0
            equipBestSig = nil
            applyMaster()
        end,
    }), "tgl_best", "tgl_best_d")
    table.insert(autoToggles, equipBestTgl)
    local indexTgl = track(miscSec:Toggle({
        Title       = tr("tgl_index"),
        Description = tr("tgl_index_d"),
        Default     = Config.AutoClaimIndex,
        Callback    = function(on)
            Config.AutoClaimIndex = on
            lastIndexCheck = 0
            applyMaster()
        end,
    }), "tgl_index", "tgl_index_d")
    table.insert(autoToggles, indexTgl)
    local dailyTgl = track(miscSec:Toggle({
        Title       = tr("tgl_daily"),
        Description = tr("tgl_daily_d"),
        Default     = Config.AutoDailyReward,
        Callback    = function(on)
            Config.AutoDailyReward = on
            lastDailyCheck = 0
            applyMaster()
        end,
    }), "tgl_daily", "tgl_daily_d")
    table.insert(autoToggles, dailyTgl)

    -- แท็บตั้งค่า / Settings tab
    local langSec = track(settingsTab:Section({ Title = tr("sec_lang"), Icon = "languages", Side = "Left", Id = "settings/lang" }), "sec_lang")
    track(langSec:Segmented({
        Title       = tr("seg_lang"),
        Description = tr("seg_lang_d"),
        Values      = { "ไทย", "English" },
        Default     = (Lang == "th") and "ไทย" or "English",
        Callback    = function(value)
            local newLang = (value == "ไทย") and "th" or "en"
            if newLang == Lang then return end
            Lang = newLang
            saveLang()
            applyLanguage()
            notify(tr("ntf_lang"), 3)
        end,
    }), "seg_lang", "seg_lang_d")
    track(langSec:Callout({
        Type = "Info",
        Text = tr("call_lang"),
    }), nil, "call_lang")

    local ctrlSec = track(settingsTab:Section({ Title = tr("sec_controls"), Icon = "power", Side = "Right", Id = "settings/controls" }), "sec_controls")
    track(ctrlSec:Button({
        Title       = tr("btn_stop"),
        Description = tr("btn_stop_d"),
        Style       = "Danger",
        Callback    = function()
            stopAll()
            for _, t in ipairs(autoToggles) do
                pcall(function() t:Set(false, true) end)
            end
            notify(tr("ntf_stopped"), 3)
        end,
    }), "btn_stop", "btn_stop_d")
    track(ctrlSec:Callout({
        Type = "Info",
        Text = tr("call_ctrl"),
    }), nil, "call_ctrl")

    uiAlive = true
    task.spawn(function()
        local lastText, lastColor
        while uiAlive do
            pcall(function()
                local text, color = statusInfo()
                if text ~= lastText then
                    statusLabel:SetValue(text)
                    lastText = text
                end
                if color ~= lastColor then
                    statusLabel:SetValueColor(color)
                    lastColor = color
                end

            end)
            task.wait(0.4)
        end
    end)

    Library:OnUnload(function()
        uiAlive = false
        servicesAlive = false
        UILib = nil
        i18n = {}
        stopAll()
    end)

    Library:Notify({
        Title    = "K_1 HUB",
        Content  = tr("ntf_loaded"),
        Type     = "Success",
        Duration = 4,
    })
end

local Library = loadOasis()
if Library then
    local ok, err = pcall(buildUI, Library)
    if not ok then
        warn("[K_1 HUB] Failed to build UI: " .. tostring(err))
    end
else
    notify(tr("ntf_no_ui"), 5)
end

if Config.AutoStart then
    Config.AutoCatch = true
end

startServices()

if Config.AutoCatch or Config.AutoPullUp then
    startMaster()
end
