local OASIS_URL = "https://raw.githubusercontent.com/thanyathonbuthong-ai/UI/refs/heads/main/UI%20KIM%20(1.0)"
local DASH_WINDOW = 1.5
local SLIDE_WINDOW = 1.5
local HUB_ICON = "rbxassetid://118938233860663"

local genv = (type(getgenv) == "function") and getgenv() or _G
if genv.K_1_HUB_Unload then
    pcall(genv.K_1_HUB_Unload)
end

-- ================= ระบบภาษา / Language system =================
local Settings = {
    Language        = "TH",
    UnlimitedDash   = false,
    UnlimitedSlide  = false,
    SlideSpeedMult  = 3.0,
    AutoSlide       = false,
    AutoQuest       = false,
    AutoDaily       = false,
    AutoPlaytime    = false,
    AutoLevel       = false,
    AutoBattlePass  = false,
    AutoSpin        = false,
    AutoGold        = false,
    AutoCrate       = false,
    AutoVote        = false,
    VoteMode        = "Classic",
    AutoCodes       = true,
    FastRun         = false,
    RunSpeedMult    = 5.3,
    UnlimitedJump   = false,
    JumpHeightMult  = 3.0,
    InstantRecharge = true,
    DashSpeedMult   = 3.0,
    AirDashSpeedMult= 1.9,
    DashTimeMult    = 1.75,
}

local LANGUAGES = { "ไทย", "English" }

local TR = {
    -- ===== Window / ระบบ =====
    win_title     = { TH = "K_1 HUB", EN = "K_1 HUB" },
    win_sub       = { TH = "MAP DON'T GET TAGGED!", EN = "MAP DON'T GET TAGGED!" },
    n_uiload_fail = { TH = "โหลด Oasis UI ไม่สำเร็จ: ", EN = "Failed to load Oasis UI: " },
    n_no_flux     = { TH = "ไม่พบระบบ Fluxline — สคริปต์นี้ทำงานเฉพาะเกม Fluxline", EN = "Fluxline system not found — this script only works in the Fluxline game" },
    n_loaded      = { TH = "โหลดสำเร็จ — กด RightShift เพื่อเปิดเมนู", EN = "Loaded — press RightShift to open the menu" },

    -- ===== แท็บ =====
    tab_move     = { TH = "การเคลื่อนที่", EN = "Movement" },
    tab_rewards  = { TH = "รางวัล", EN = "Rewards" },
    tab_misc     = { TH = "อื่น ๆ", EN = "Misc" },
    tab_settings = { TH = "ตั้งค่า", EN = "Settings" },

    -- ===== แดช / Dash =====
    sec_dash      = { TH = "แดช", EN = "Dash" },
    t_dash_unlim  = { TH = "แดชไม่จำกัด", EN = "Unlimited Dash" },
    n_dash_on     = { TH = "เปิดแดชไม่จำกัดแล้ว", EN = "Unlimited Dash enabled" },
    n_dash_off    = { TH = "ปิดแดชไม่จำกัดแล้ว", EN = "Unlimited Dash disabled" },
    t_dash_speed  = { TH = "ความเร็วแดชบนพื้น", EN = "Ground Dash Speed" },
    t_air_speed   = { TH = "ความเร็วแดชกลางอากาศ", EN = "Air Dash Speed" },
    t_dash_time   = { TH = "ระยะเวลาแดช", EN = "Dash Duration" },
    t_recharge    = { TH = "คงแถบแดชเต็มใน HUD", EN = "Keep Dash Bar Full in HUD" },
    b_dash_now    = { TH = "แดชทันที", EN = "Instant Dash" },
    n_dash_sent   = { TH = "ส่งคำสั่งแดชแล้ว", EN = "Dash command sent" },
    n_dash_deny   = { TH = "แดชไม่ได้ตอนนี้", EN = "Cannot dash right now" },
    b_reset_speed = { TH = "รีเซ็ตค่าความเร็วเป็นของเกม", EN = "Reset Speed to Game Defaults" },
    n_reset_done  = { TH = "รีเซ็ตแล้ว", EN = "Reset" },
    n_reset_info  = { TH = "ค่าแดชกลับเป็นค่าเริ่มต้นแล้ว", EN = "Dash values restored to defaults" },

    -- ===== สไลด์ / Slide =====
    sec_slide     = { TH = "สไลด์", EN = "Slide" },
    t_slide_unlim = { TH = "สไลด์ไม่จำกัด", EN = "Unlimited Slide" },
    t_slide_tip   = {
        TH = "สไลด์ต่อเนื่องไม่หยุดเอง ความเร็วไม่ลดลง และไม่มีอะไรหยุดสไลได้ — ชนกำแพง/สิ่งกีดขวางจะถูกดึงกลับเข้าสไลด์ทันที (หลุดได้เฉพาะเมื่อคุณกระโดด/แดชเอง หรือโดนสตั้น/แข็ง/ตาย)",
        EN = "Slide forever without auto-stopping, no speed loss, and nothing can interrupt it — hitting walls/obstacles snaps you straight back into the slide (you only escape by jumping/dashing yourself, or by getting stunned/frozen/killed)",
    },
    n_slide_on    = { TH = "เปิดสไลด์ไม่จำกัดแล้ว", EN = "Unlimited Slide enabled" },
    n_slide_off   = { TH = "ปิดสไลด์ไม่จำกัดแล้ว", EN = "Unlimited Slide disabled" },
    n_slide_mech  = { TH = "เปิดแล้ว แต่ไม่พบกลไกสไลด์", EN = "Enabled, but no slide mechanism found" },
    t_slide_speed = { TH = "ความเร็วสไลด์", EN = "Slide Speed" },
    t_auto_slide  = { TH = "สไลอัตโนมัติ", EN = "Auto Slide" },
    t_autoslide_tip = {
        TH = "กดค้างให้สไลเองเรื่อย ๆ ไม่หยุด — เมื่อไม่ได้สไลอยู่ สคริปต์จะเริ่มสไลด์ใหม่ให้อัตโนมัติทุก 0.4 วินาที (แนะนำเปิดคู่กับสไลด์ไม่จำกัด)",
        EN = "Keeps sliding non-stop — whenever you're not sliding, the script restarts the slide automatically every 0.4 seconds (best used together with Unlimited Slide)",
    },
    n_autoslide_on  = { TH = "เปิดสไลอัตโนมัติแล้ว", EN = "Auto Slide enabled" },
    n_autoslide_off = { TH = "ปิดสไลอัตโนมัติแล้ว", EN = "Auto Slide disabled" },

    -- ===== วิ่ง / Run =====
    sec_run       = { TH = "วิ่ง", EN = "Run" },
    t_fast_run    = { TH = "วิ่งเร็ว", EN = "Fast Run" },
    t_fastrun_tip = {
        TH = "เพิ่มความเร็ววิ่งปกติ — คุมค่า WalkSpeed ทุกเฟรม (วัดความเร็ววิ่งปกติของเกมตอนเปิดสวิตช์ แล้วคูณตามสไลด์เดอร์ด้านล่าง ปรับได้ถึง 530%)",
        EN = "Boosts your normal run speed — controls WalkSpeed every frame (measures the game's default run speed when you toggle it on, then multiplies it by the slider below, up to 530%)",
    },
    n_fastrun_on  = { TH = "เปิดวิ่งเร็วแล้ว", EN = "Fast Run enabled" },
    n_fastrun_off = { TH = "ปิดวิ่งเร็วแล้ว", EN = "Fast Run disabled" },
    t_run_speed   = { TH = "ความเร็ววิ่ง", EN = "Run Speed" },

    -- ===== กระโดด / Jump =====
    sec_jump      = { TH = "กระโดด", EN = "Jump" },
    t_jump_unlim  = { TH = "กระโดดไม่จำกัด", EN = "Unlimited Jump" },
    t_jump_tip    = {
        TH = "กดกระโดดซ้ำได้ไม่อั้นทั้งบนพื้นและกลางอากาศ (กดค้าง = กระโดดต่อเนื่อง) — ใช้ทางเดินของเกมก่อนถ้าทำได้ และล้างคูลดาวน์แอร์จัมป์ให้ทุกเฟรม ถ้าเกมปฏิเสธจะบังคับกระโดดเอง",
        EN = "Jump as many times as you want, on the ground and in mid-air (hold = continuous jumping) — uses the game's own pathway first when possible and clears the air-jump cooldown every frame; if the game refuses, it force-jumps for you",
    },
    n_jump_on     = { TH = "เปิดกระโดดไม่จำกัดแล้ว", EN = "Unlimited Jump enabled" },
    n_jump_off    = { TH = "ปิดกระโดดไม่จำกัดแล้ว", EN = "Unlimited Jump disabled" },
    t_jump_height = { TH = "ความสูงกระโดด", EN = "Jump Height" },

    -- ===== รางวัล / Rewards =====
    sec_quest       = { TH = "เควส", EN = "Quests" },
    t_auto_quest    = { TH = "รับรางวัลเควสอัตโนมัติ", EN = "Auto Claim Quest Rewards" },
    t_autoquest_tip = {
        TH = "ตรวจเควสทุกแท็บของเกม (Starter/Daily/Weekly/Friends) ทุก 5 วินาที — เควสไหนทำครบเงื่อนไขแล้วกดรับให้เองทันที รวมโบนัสหีบ DAILY/WEEKLY CHEST ที่เปิดได้ด้วย ไม่ต้องเปิดหน้าเควสเลย",
        EN = "Checks every quest tab of the game (Starter/Daily/Weekly/Friends) every 5 seconds — any quest whose condition is already met gets claimed instantly, including the DAILY/WEEKLY CHEST bonus chests. No need to open the quest page at all",
    },
    sec_daily       = { TH = "Daily Rewards", EN = "Daily Rewards" },
    t_auto_daily    = { TH = "รับ Daily Rewards อัตโนมัติ", EN = "Auto Claim Daily Rewards" },
    t_autodaily_tip = {
        TH = "เมื่อเกมแจ้งว่ารางวัลวันนี้รับได้แล้ว สคริปต์จะกดรับให้เองทันที (ตรวจทุก 5 วินาที) ไม่ต้องเข้าหน้า Daily",
        EN = "When the game says today's reward is ready to claim, the script claims it instantly (checked every 5 seconds). No need to open the Daily page",
    },
    sec_playtime    = { TH = "Ploytime Rewards", EN = "Ploytime Rewards" },
    t_auto_playtime = { TH = "รับ Ploytime Rewards อัตโนมัติ", EN = "Auto Claim Ploytime Rewards" },
    t_autoplay_tip  = {
        TH = "ตรวจเวลาเล่นสะสมทุก 5 วินาที — ช่วงเวลาไหนถึงขั้นรับรางวัลแล้ว (เกมเรียก Playtime Rewards) จะกดรับช่องนั้นให้เอง ทำงานแม้ไม่ได้เปิดหน้ารางวัล",
        EN = "Checks your total playtime every 5 seconds — whenever a milestone is reached (the game's Playtime Rewards), that slot is claimed for you automatically. Works even with the rewards page closed",
    },
    sec_level       = { TH = "Level Rewards", EN = "Level Rewards" },
    t_auto_level    = { TH = "รับ Level Rewards อัตโนมัติ", EN = "Auto Claim Level Rewards" },
    t_autolevel_tip = {
        TH = "ถ้าเลเวลถึงขั้นรับรางวัลถัดไป (ทุก 5 เลเวลตาม LEVEL_STEP ของเกม) สคริปต์จะกดรับให้เองทันที (ตรวจทุก 5 วินาที)",
        EN = "If your level reaches the next reward tier (every 5 levels per the game's LEVEL_STEP), the script claims it for you instantly (checked every 5 seconds)",
    },
    sec_bp          = { TH = "Battle Poss (25 DAYS LEFT)", EN = "Battle Poss (25 DAYS LEFT)" },
    t_auto_bp       = { TH = "รับ Battle Poss อัตโนมัติ", EN = "Auto Claim Battle Poss" },
    t_autobp_tip    = {
        TH = "ถ้ามีรางวัล Battle Pass ในเทียร์ที่ผ่านแล้วรอรับอยู่ สคริปต์จะกดรับทั้งหมดให้เอง — ช่องฟรีรับได้ทันที ส่วนช่องพรีเมียมจะรับเมื่อมี Pass (ตรวจทุก 5 วินาที)",
        EN = "If Battle Pass rewards from tiers you've passed are waiting to be claimed, the script claims them all — free tiers instantly, premium tiers once you own the Pass (checked every 5 seconds)",
    },
    sec_shop        = { TH = "สปิน & กล่อง", EN = "Spin & Crates" },
    t_auto_spin     = { TH = "หมุนสปินอัตโนมัติ", EN = "Auto Spin" },
    t_autospin_tip  = {
        TH = "เมื่อมีสปินค้างอยู่หรือถึงรอบสปินฟรี จะหมุนวงลงวัตถุด้วยคำสั่งเดียวกับปุ่มหมุนของเกมให้เองต่อเนื่อง เว้นจังหวะ 3 วินาที/ครั้ง นับจำนวนสปินจากข้อมูลจริงของเซิร์ฟเวอร์ ถ้าไม่มีสปินจะรอเงียบ ๆ (ไม่ซื้อสปินเพิ่มเอง)",
        EN = "Whenever spins are pending or the free spin round is up, it spins the wheel with the exact same command as the game's own spin button, 3 seconds apart. Spin count comes from real server data — if none are left it just waits quietly (never buys extra spins)",
    },
    n_autospin_on   = { TH = "เปิดหมุนสปินอัตโนมัติแล้ว", EN = "Auto Spin enabled" },
    n_autospin_off  = { TH = "ปิดหมุนสปินอัตโนมัติแล้ว", EN = "Auto Spin disabled" },
    t_auto_gold     = { TH = "เปิดกล้องอวกาศอัตโนมัติ", EN = "Auto Open Lunar Chests" },
    t_autogold_tip  = {
        TH = "กล้องอวกาศ = Lunar Chest ของเกม — เมื่อมีในคลังจะเปิดให้เองทีละชิ้นด้วยคำสั่งเดียวกับปุ่มเปิดของเกม เว้น 3 วินาที/ชิ้น ใช้เฉพาะที่มีอยู่จริง ไม่จ่ายเหรียญซื้อเพิ่ม (ตรวจจำนวนจากข้อมูลเซิร์ฟเวอร์)",
        EN = "Space camera = the game's Lunar Chest — when you have them in stock they get opened one by one with the same command as the game's own open button, 3 seconds apart. Only uses the ones you actually have, never spends coins to buy more (count checked from server data)",
    },
    n_autogold_on   = { TH = "เปิดกล้องอวกาศอัตโนมัติแล้ว", EN = "Auto Open Lunar Chests enabled" },
    n_autogold_off  = { TH = "ปิดกล้องอวกาศอัตโนมัติแล้ว", EN = "Auto Open Lunar Chests disabled" },
    t_auto_crate    = { TH = "เปิดกล่องปกติอัตโนมัติ", EN = "Auto Open Normal Crates" },
    t_autocrate_tip = {
        TH = "เมื่อมีกล่องปกติในคลังจะเปิดให้เองทีละกล่องด้วยคำสั่งเดียวกับปุ่มเปิดของเกม เว้น 3 วินาที/กล่อง ใช้เฉพาะกล่องที่มีอยู่จริง ไม่จ่ายเหรียญแทนถ้ากล่องหมด (ตรวจจำนวนจากข้อมูลเซิร์ฟเวอร์)",
        EN = "When you have normal crates in stock they get opened one by one with the same command as the game's own open button, 3 seconds apart. Only uses crates you actually have — never spends coins to replace them when they run out (count checked from server data)",
    },
    n_autocrate_on  = { TH = "เปิดกล่องปกติอัตโนมัติแล้ว", EN = "Auto Open Normal Crates enabled" },
    n_autocrate_off = { TH = "ปิดกล่องปกติอัตโนมัติแล้ว", EN = "Auto Open Normal Crates disabled" },

    -- แจ้งเตือนรางวัลกลาง / generic reward notify
    n_reward_on      = { TH = "เปิดรับรางวัลอัตโนมัติแล้ว", EN = "Auto claim enabled" },
    n_reward_off     = { TH = "ปิดรับรางวัลอัตโนมัติแล้ว", EN = "Auto claim disabled" },
    n_reward_nosystem= { TH = "เปิดแล้ว แต่ไม่พบระบบรางวัล", EN = "Enabled, but the reward system was not found" },

    -- ===== โหวต / Vote =====
    sec_vote       = { TH = "โหวตโหมด", EN = "Mode Vote" },
    t_vote_mode    = { TH = "โหมดที่จะโหวต", EN = "Mode to Vote" },
    t_auto_vote    = { TH = "โหวตโหมดอัตโนมัติ", EN = "Auto Vote Mode" },
    t_autovote_tip = {
        TH = "เมื่อเกมเปิดหน้าต่างโหวตโหมด สคริปต์จะโหวตโหมดที่เลือกไว้ในดรอปดาวน์ให้ทันที และย้ำโหวตต่อเนื่องทุก ~1.2 วินาทีขณะหน้าต่างเปิดอยู่ (ปิดหน้าต่าง = หยุด) ถ้าโหมดที่เลือกไม่อยู่ในตัวเลือกที่เกมเปิดให้โหวตรอบนั้น จะโหวตตัวเลือกแรกที่เปิดให้แทนให้โหวตไม่หลุด ถ้าเปลี่ยนโหมดระหว่างหน้าต่างเปิดอยู่ โหวตรอบถัดไป (ไม่เกิน 1.2 วินาที) จะเป็นโหมดใหม่ทันที",
        EN = "When the game opens the mode vote window, the script instantly votes the mode chosen in the dropdown and keeps re-voting every ~1.2 seconds while the window is open (window closed = stops). If your chosen mode isn't among that round's options, it votes the first available option instead so the vote never misses. Changing the mode mid-window applies on the next vote (within 1.2 seconds)",
    },
    n_autovote_on  = { TH = "เปิดโหวตอัตโนมัติแล้ว", EN = "Auto Vote enabled" },
    n_autovote_off = { TH = "ปิดโหวตอัตโนมัติแล้ว", EN = "Auto Vote disabled" },
    n_vote_prefix  = { TH = "เปลี่ยนโหวตเป็น ", EN = "Vote changed to " },
    n_vote_suffix  = { TH = " แล้ว", EN = "" },

    -- ===== โค้ด / Codes =====
    sec_codes      = { TH = "โค้ด", EN = "Codes" },
    t_auto_codes   = { TH = "ใส่โค้ดอัตโนมัติ", EN = "Auto Redeem Codes" },
    t_autocodes_tip = {
        TH = "สคริปต์จำโค้ดของเกมมาให้แล้ว 16 ตัว — เปิดสคริปต์ปุ๊บจะยิงโค้ดทุกตัวให้เกมเองอัตโนมัติเลย (เว้น 1.3 วินาที/โค้ด ตามจังหวะที่เกมยอม) ไม่ต้องพิมพ์/กดอะไรเลย พอยิงครบจะแจ้งเตือนครั้งเดียวว่า ใส่โค้ดแล้ว (ไม่มีแจ้งเตือนผลทีละโค้ด — โค้ดที่เคยใช้แล้วเกมจะปฏิเสธเงียบ ๆ) โค้ดที่ยิงแล้วจะไม่ยิงซ้ำในรอบสคริปต์เดียวกัน (หรือกดปุ่มใส่โค้ดทั้งหมดด้านล่างครั้งเดียวก็ได้ — ปุ่มทำงานแม้ปิดโหมดอัตโนมัติ)",
        EN = "The script ships with the game's 16 codes memorized — the moment the script loads it fires every code automatically (1.3 seconds apart, matching the pace the game accepts). Nothing to type or press; once done, a single notification confirms it (no per-code popups — already-used codes are silently rejected). Fired codes are never re-fired in the same script session (or just press the Redeem All button below once — it works even with auto mode off)",
    },
    n_codes_done   = { TH = "ใส่โค้ดแล้ว", EN = "Codes redeemed" },
    n_codes_auto_off = { TH = "ปิดโหมดอัตโนมัติแล้ว", EN = "Auto mode disabled" },
    b_redeem_all   = { TH = "ใส่โค้ดทั้งหมด (กดครั้งเดียว)", EN = "Redeem All Codes (One Click)" },

    -- ===== ตั้งค่า / Settings =====
    sec_lang      = { TH = "ภาษา", EN = "Language" },
    t_lang        = { TH = "ภาษา", EN = "Language" },
    lang_desc     = {
        TH = "สลับภาษาของเมนูทั้งหมด (ไทย / English) — ชื่อแท็บ หัวข้อ ปุ่ม สวิตช์ ทูลทิป และแจ้งเตือน เปลี่ยนทันที",
        EN = "Switch the entire menu language (ไทย / English) — tab names, sections, buttons, toggles, tooltips and notifications update instantly",
    },
    n_lang_changed = { TH = "เปลี่ยนภาษาเป็น", EN = "Language switched to" },
}

local function L(key)
    local e = TR[key]
    if not e then return key end
    if Settings.Language == "EN" then
        return e.EN or e.TH
    end
    return e.TH or e.EN
end

-- ทะเบียนข้อความทั้งหมด เพื่อเปลี่ยนภาษาแบบสด ๆ โดยไม่ต้องสร้าง UI ใหม่
local TextReg = {}
local function reg(el, titleKey, tipKey)
    TextReg[#TextReg + 1] = { el = el, t = titleKey, p = tipKey }
    return el
end

local Window
local function applyLanguage()
    pcall(function()
        Window:SetTitle(L("win_title"))
        Window:SetSubtitle(L("win_sub"))
    end)
    for _, e in ipairs(TextReg) do
        pcall(function()
            if e.t then
                e.el:SetTitle(L(e.t))
            end
            if e.p and e.el.Tooltip ~= nil then
                e.el.Tooltip = L(e.p)
            end
        end)
    end
end

local Library
do
    local ok, result = pcall(function()
        return loadstring(game:HttpGet(OASIS_URL))()
    end)
    if ok and type(result) == "table" then
        Library = result
    else
        warn("[K_1 HUB] " .. L("n_uiload_fail") .. tostring(result))
        return
    end
end
local Notify = function(title, content, kind, duration)
    pcall(function()
        Library:Notify({
            Title = title,
            Content = content,
            Type = kind or "Info",
            Duration = duration or 4,
        })
    end)
end

local PRESET_CODES = { "5klikes", "RANKED", "3KLIKES", "1000LIKES", "CHRISTMAS", "BATTLEPASS", "300LIKES", "100LIKES", "SNIPER", "BIGUPDATE1", "TAGIT", "100KVISITS", "LUNAR", "MOBILE", "RELEASE", "PASSIVE" }

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local Core = { State = nil, Movement = nil, Config = nil }

local function findModule(name, timeout)

    local ps = LocalPlayer:FindFirstChild("PlayerScripts") or LocalPlayer:WaitForChild("PlayerScripts", 15)
    local fc = ps and (ps:FindFirstChild("FluxlineClient") or ps:WaitForChild("FluxlineClient", timeout or 15))
    if fc then
        local direct = fc:FindFirstChild(name) or fc:WaitForChild(name, 5)
        if direct and direct:IsA("ModuleScript") then
            return direct
        end

        for _, d in ipairs(ps:GetDescendants()) do
            if d:IsA("ModuleScript") and d.Name == name then
                return d
            end
        end
    end
    return nil
end

local function connectCore()
    local ok, err = pcall(function()
        local fluxRoot = ReplicatedStorage:WaitForChild("Fluxline", 20)
        Core.Config = require(fluxRoot:WaitForChild("Config", 10))
        Core.State = require(findModule("State", 20))
        Core.Movement = require(findModule("Movement", 20))
    end)
    if not ok or type(Core.State) ~= "table" or type(Core.Movement) ~= "table" then
        return false, err
    end

    if type(Core.State.now) ~= "function" or type(Core.Movement.tryDash) ~= "function" then
        return false, "module signature mismatch"
    end
    return true
end

local connected, connectErr = connectCore()
if not connected then
        Notify("K_1 HUB", L("n_no_flux"), "Error", 5)
    return
end

local State = Core.State
local Config = Core.Config
local Movement = Core.Movement

local BASE = {
    DASH_SPEED    = Config.DASH_SPEED,
    AIR_DASH_SPEED= Config.AIR_DASH_SPEED,
    DASH_TIME     = Config.DASH_TIME,
    AIR_DASH_TIME  = Config.AIR_DASH_TIME,
}

local JUMP_BASE = {
    JUMP_POWER      = Config.JUMP_POWER,
    DOUBLE_JUMP_VEL = Config.DOUBLE_JUMP_VEL,
    SLIDE_JUMP_UP   = Config.SLIDE_JUMP_UP,
    WALLJUMP_UP     = Config.WALLJUMP_UP,
}

local SLIDE_COOLDOWN_BASE = {}
local SLIDE_SPEED_BASE = {}
local SLIDE_FRICTION_BASE = {}
local slideUntilFields = {}
local slideCooldownFields = {}
local slideBoolFields = {}
local slideStartFns = {}
local slideStopOrig = {}
local slideMeasuredSpeed = 0
local slideWasSliding = false
local slideWasAuth = false

local function scanSlide()
    for k, v in pairs(State) do
        local kl = string.lower(tostring(k))
        if type(v) == "number" and kl:find("slide") then
            if kl:find("until") or kl:find("expire") then
                slideUntilFields[#slideUntilFields + 1] = k
            elseif kl:find("cooldown") or kl:find("ready") then
                slideCooldownFields[#slideCooldownFields + 1] = k
            end
        end
        if type(v) == "boolean" and kl:find("slid") then
            slideBoolFields[#slideBoolFields + 1] = k
        end
    end
    for k, v in pairs(Config) do
        local kl = string.lower(tostring(k))
        if type(v) == "number" and kl:find("slide") then
            if kl:find("cooldown") or kl:find("delay") then
                SLIDE_COOLDOWN_BASE[k] = v
            elseif kl:find("friction") or kl:find("decel") or kl:find("damp")
                or kl:find("drag") or kl:find("decay") or kl:find("slow") then
                SLIDE_FRICTION_BASE[k] = v
            elseif kl:find("speed") or kl:find("velocity")
                or kl:find("force") or kl:find("power") then
                SLIDE_SPEED_BASE[k] = v
            end
        end
    end
    for k, v in pairs(Movement) do
        local kl = string.lower(tostring(k))
        if type(v) == "function" and kl:find("slide") then
            if kl:find("stop") or kl:find("end") or kl:find("cancel")
                or kl:find("exit") or kl:find("break") or kl:find("abort")
                or kl:find("interrupt") or kl:find("halt") or kl:find("terminate") then
                slideStopOrig[k] = v
            elseif kl:find("try") or kl:find("start") or kl:find("begin") then
                slideStartFns[#slideStartFns + 1] = { name = k, fn = v }
            end
        end
    end
end
scanSlide()

local function applySlideSpeed()
    for name, base in pairs(SLIDE_SPEED_BASE) do
        Config[name] = base * Settings.SlideSpeedMult
    end
end

local function blockSlideStop(block)
    for name, orig in pairs(slideStopOrig) do
        if block then
            Movement[name] = function() end
        else
            Movement[name] = orig
        end
    end
end

local function startSlide()
    for _, s in ipairs(slideStartFns) do
        pcall(s.fn)
    end
end

local function isSliding(t)
    local m = State.mode
    if m == "slide" or m == "sliding" then return true end
    for _, name in ipairs(slideBoolFields) do
        if State[name] then return true end
    end
    t = t or State.now()
    for _, name in ipairs(slideUntilFields) do
        if State[name] and State[name] > t then return true end
    end
    return false
end

local function isSlideAuth()
    local m = State.mode
    if m == "slide" or m == "sliding" then return true end
    for _, name in ipairs(slideBoolFields) do
        if State[name] then return true end
    end
    return false
end

local function canForceSlide()
    local hum, hrp = State.hum, State.hrp
    if not (hum and hrp and hum.Health > 0) then return false end
    if State.stunned or State.frozen or State.spectating then return false end
    local m = State.mode
    if m == "air" or m == "jump" or m == "dash" or m == "phantom" or m == "mantle" then
        return false
    end
    return true
end

local function slideSpeedTarget()
    for _, base in pairs(SLIDE_SPEED_BASE) do
        return base * Settings.SlideSpeedMult
    end
    return 0
end

local AUTO_SLIDE_INTERVAL = 0.4
local autoSlideAcc = 0
local lastForcedJump = 0

local RUN_SPEED_BASE = {}
local runBaseSpeed = 16
local runMeasured = false
for k, v in pairs(Config) do
    local kl = string.lower(tostring(k))
    if type(v) == "number" and kl:find("speed")
        and (kl:find("walk") or kl:find("move") or kl:find("run")) then
        RUN_SPEED_BASE[k] = v
    end
end

local function applyRunSpeed()
    for name, base in pairs(RUN_SPEED_BASE) do
        Config[name] = base * Settings.RunSpeedMult
    end
end

local function applyJumpHeight()
    if JUMP_BASE.JUMP_POWER then
        Config.JUMP_POWER = JUMP_BASE.JUMP_POWER * Settings.JumpHeightMult
    end
    if JUMP_BASE.DOUBLE_JUMP_VEL then
        Config.DOUBLE_JUMP_VEL = JUMP_BASE.DOUBLE_JUMP_VEL * Settings.JumpHeightMult
    end
    if JUMP_BASE.SLIDE_JUMP_UP then
        Config.SLIDE_JUMP_UP = JUMP_BASE.SLIDE_JUMP_UP * Settings.JumpHeightMult
    end
    if JUMP_BASE.WALLJUMP_UP then
        Config.WALLJUMP_UP = JUMP_BASE.WALLJUMP_UP * Settings.JumpHeightMult
    end
end

local function applySpeed()
    Config.DASH_SPEED     = BASE.DASH_SPEED     * Settings.DashSpeedMult
    Config.AIR_DASH_SPEED = BASE.AIR_DASH_SPEED * Settings.AirDashSpeedMult
    Config.DASH_TIME      = BASE.DASH_TIME      * Settings.DashTimeMult
    Config.AIR_DASH_TIME  = BASE.AIR_DASH_TIME  * Settings.DashTimeMult
end

local function canDash()
    if not (State.hum and State.hrp and State.hum.Health > 0) then return false end
    if State.spectating or State.stunned then return false end
    local m = State.mode
    if m == "dash" or m == "phantom" or m == "mantle" then return false end
    return true
end

local function dashOnce()
    if canDash() then
        pcall(function() Movement.tryDash() end)
        return true
    end
    return false
end

local RewardNet = nil
local HUDMod = nil
local RewardConn = nil
local rewardQuestData = nil
local spinInfo = { spins = 0, freeAt = 0 }
local rewardAcc = 0
local REWARD_INTERVAL = 5
local rewardLastClaim = {}

pcall(function()
    local remotes = ReplicatedStorage:WaitForChild("Fluxline", 15):WaitForChild("Remotes", 10)
    RewardNet = remotes:WaitForChild("Net", 10)
end)
if RewardNet and RewardNet:IsA("RemoteEvent") then
    pcall(function()
        local m = findModule("HUD", 10)
        if m then
            HUDMod = require(m)
        end
    end)
    pcall(function()
        RewardConn = RewardNet.OnClientEvent:Connect(function(kind, a, b, c)
            if kind == "quests" and typeof(a) == "table" and typeof(a.tabs) == "table" then
                rewardQuestData = a
            elseif kind == "data" and typeof(a) == "table" then
                State.profile = a
                if typeof(a.spin) == "table" then
                    spinInfo = a.spin
                end
            elseif kind == "spun" and typeof(c) == "table" then
                spinInfo = c
            elseif kind == "ev" and (a == "spinEarned" or a == "spinBought") then
                if typeof(b) == "number" then
                    spinInfo.spins = b
                elseif typeof(b) == "table" then
                    spinInfo = b
                end
            end
        end)
        RewardNet:FireServer("quests")
        RewardNet:FireServer("profile")
    end)
end

local function claimRewards()
    if not (RewardNet and RewardNet:IsA("RemoteEvent")) then return end
    if Settings.AutoQuest then
        pcall(function() RewardNet:FireServer("quests") end)
    end
    local t = os.clock()
    local function fire(key, ...)
        if rewardLastClaim[key] and t - rewardLastClaim[key] < 3 then return end
        rewardLastClaim[key] = t
        RewardNet:FireServer(...)
    end
    if Settings.AutoQuest and rewardQuestData then
        pcall(function()
            for _, tab in ipairs(rewardQuestData.tabs or {}) do
                for _, q in ipairs(tab.list or {}) do
                    local def = Config.QUESTS and Config.QUESTS[q.id] or nil
                    if def and not q.c and (q.n or 0) >= (def.goal or 0) then
                        fire("quest|" .. tostring(q.id), "quest", q.id)
                    end
                end
                if tab.bonusReady and not tab.bonusTaken then
                    local bid = "bonus_" .. tostring(tab.name)
                    fire("quest|" .. bid, "quest", bid)
                end
            end
        end)
    end
    local prof = State.profile
    if prof then
        if Settings.AutoDaily and prof.daily and prof.daily.available then
            fire("daily", "daily")
        end
        if Settings.AutoLevel then
            local step = Config.LEVEL_STEP or 5
            local cap = Config.LEVEL_REWARD_MAX or math.huge
            local ready = math.floor(math.min(prof.level or 1, cap) / step)
                - math.floor((prof.levelClaimed or 0) / step)
            if ready > 0 then
                fire("levelClaim", "levelClaim")
            end
        end
        if Settings.AutoBattlePass and prof.bp and (prof.bp.ready or 0) > 0 then
            fire("bpClaim", "bpClaim", "all")
        end
    end
    if Settings.AutoPlaytime then
        pcall(function()
            local lp = LocalPlayer
            local mask = lp:GetAttribute("PlaytimeClaimed") or ""
            local now = workspace:GetServerTimeNow()
            local live = 0
            if lp:GetAttribute("PlaytimeOn") == true then
                live = math.max(0, now - (lp:GetAttribute("PlaytimeAt") or now))
            end
            local total = (lp:GetAttribute("PlaytimeSecs") or 0) + live
            local list = {}
            if HUDMod and type(HUDMod.playtimeRewards) == "function" then
                list = HUDMod.playtimeRewards() or {}
            elseif lp:GetAttribute("PlaytimeFirst") == true and Config.PLAYTIME_FIRST then
                list = Config.PLAYTIME_FIRST
            else
                list = Config.PLAYTIME_REWARDS or {}
            end
            for i, rw in ipairs(list) do
                if mask:sub(i, i) ~= "1" and (rw.min or 0) * 60 <= total then
                    fire("playtime|" .. i, "playtime", i)
                end
            end
        end)
    end
end

local ModesMod = nil
pcall(function()
    local root = ReplicatedStorage:FindFirstChild("Fluxline")
    if root then
        local m = root:FindFirstChild("Modes")
        if m then
            ModesMod = require(m)
        end
    end
end)

local GameStateObj = nil
local function getGameState()
    if GameStateObj and GameStateObj.Parent then return GameStateObj end
    pcall(function()
        local root = ReplicatedStorage:FindFirstChild("Fluxline")
        if root then
            GameStateObj = root:FindFirstChild("GameState")
        end
    end)
    return GameStateObj
end
local function pickOption(opts, want)
    if type(opts) ~= "string" or opts == "" then
        return want
    end
    local first = nil
    local found = false
    for part in string.gmatch(opts, "[^,]+") do
        local v = part:gsub("^%s+", ""):gsub("%s+$", "")
        if v ~= "" then
            first = first or v
            if v == want then
                found = true
            end
        end
    end
    if not found and first then
        return first
    end
    return want
end
local lastVoteAt = 0
local function voteTick()
    local gs = getGameState()
    local open = (gs ~= nil and gs:GetAttribute("VoteOpen") == true) or workspace:GetAttribute("VoteOpen") == true
    if not open then
        lastVoteAt = 0
        return
    end
    if not (RewardNet and RewardNet:IsA("RemoteEvent")) then
        return
    end
    if Settings.AutoVote and type(Settings.VoteMode) == "string" and Settings.VoteMode ~= "" then
        local t = os.clock()
        if t - lastVoteAt >= 1.2 then
            lastVoteAt = t
            local id = pickOption(gs ~= nil and gs:GetAttribute("VoteOptions") or nil, Settings.VoteMode)
            if type(id) == "string" and id ~= "" then
                pcall(function() RewardNet:FireServer("vote", id) end)
            end
        end
    end
end

local codeQueue = {}
local codeFired = {}
local codeLastAt = 0
local function enqueueCodes()
    local function push(c)
        if not codeFired[c] then
            codeQueue[#codeQueue + 1] = c
            codeFired[c] = true
        end
    end
    for _, c in ipairs(PRESET_CODES) do
        push(c)
    end
end
local function codeTick()
    if #codeQueue > 0 and RewardNet and RewardNet:IsA("RemoteEvent") then
        local t = os.clock()
        if t - codeLastAt >= 1.3 then
            codeLastAt = t
            local c = table.remove(codeQueue, 1)
            pcall(function() RewardNet:FireServer("code", c) end)
            if #codeQueue == 0 then
                Notify(L("sec_codes"), L("n_codes_done"), "Success", 4)
            end
        end
    end
end

local lastSpinAt = 0
local lastRollAt = 0
local lastGoldAt = 0
local function shopTick()
    if not (RewardNet and RewardNet:IsA("RemoteEvent")) then return end
    local now = os.clock()
    if Settings.AutoSpin and now - lastSpinAt >= 3 then
        local sp = spinInfo
        if typeof(State.profile) == "table" and typeof(State.profile.spin) == "table" then
            sp = State.profile.spin
        end
        local ready = ((sp.freeAt or 0) <= workspace:GetServerTimeNow() and 1 or 0) + (sp.spins or 0)
        if ready > 0 then
            lastSpinAt = now
            pcall(function() RewardNet:FireServer("spin") end)
        end
    end
    local prof = State.profile
    if Settings.AutoCrate and prof and (prof.crates or 0) > 0 and now - lastRollAt >= 3 then
        lastRollAt = now
        pcall(function() RewardNet:FireServer("roll", true) end)
    end
    if Settings.AutoGold and prof and (prof.goldCrates or 0) > 0 and now - lastGoldAt >= 3 then
        lastGoldAt = now
        pcall(function() RewardNet:FireServer("rollGold") end)
    end
end

local HeartConn = RunService.Heartbeat:Connect(function(dt)

    local sliding = Settings.UnlimitedSlide
        and isSliding(State.now()) or false
    local gameNotSliding = not isSliding(State.now())
    applySpeed()
    applyJumpHeight()
    if Settings.UnlimitedDash then
        pcall(function()

            State.infiniteDashUntil = State.now() + DASH_WINDOW
            if Settings.InstantRecharge then
                State.dashCharges = Config.DASH_CHARGES
            end
        end)
    end
    if Settings.UnlimitedSlide then
        pcall(function()

            local t = State.now()
            for _, name in ipairs(slideUntilFields) do
                State[name] = t + SLIDE_WINDOW
            end
            for _, name in ipairs(slideCooldownFields) do
                State[name] = 0
            end
            for name in pairs(SLIDE_COOLDOWN_BASE) do
                Config[name] = 0
            end
            for name in pairs(SLIDE_FRICTION_BASE) do
                Config[name] = 0
            end
            applySlideSpeed()

            if sliding then
                if not slideWasSliding then
                    slideMeasuredSpeed = 0
                end
                local hrp = State.hrp
                local hum = State.hum
                if hrp and hum and hum.Health > 0 then
                    local v = hrp.AssemblyLinearVelocity
                    local hs = math.sqrt(v.X * v.X + v.Z * v.Z)
                    slideMeasuredSpeed = math.max(slideMeasuredSpeed, hs)
                    local target = slideSpeedTarget()
                    if target <= 0 then
                        target = slideMeasuredSpeed
                    end
                    if target > 0 and hs > 0.5 and hs < target then
                        local k = target / hs
                        hrp.AssemblyLinearVelocity = Vector3.new(v.X * k, v.Y, v.Z * k)
                    end
                end
            end
            slideWasSliding = sliding
            local auth = isSlideAuth()
            if slideWasAuth and not auth and canForceSlide() then
                State.mode = "slide"
                startSlide()
            end
            slideWasAuth = auth
        end)
    end

    if Settings.FastRun then
        pcall(function()
            local hum = State.hum
            if not (hum and hum.Health > 0) then return end
            if State.stunned or State.frozen or State.spectating then return end
            if not runMeasured and hum.WalkSpeed > 0 then
                runBaseSpeed = hum.WalkSpeed
                runMeasured = true
            end
            applyRunSpeed()
            hum.WalkSpeed = runBaseSpeed * Settings.RunSpeedMult
        end)
    end

    if Settings.UnlimitedJump then
        pcall(function()
            local run = Movement.run
            if run then
                run.djAt = -1e9
            end
        end)
    end

    if Settings.AutoSlide then
        autoSlideAcc = autoSlideAcc + dt
        if autoSlideAcc >= AUTO_SLIDE_INTERVAL then
            autoSlideAcc = 0
            if gameNotSliding then
                startSlide()
            end
        end
    else
        autoSlideAcc = 0
    end

    if Settings.AutoQuest or Settings.AutoDaily or Settings.AutoPlaytime
        or Settings.AutoLevel or Settings.AutoBattlePass then
        rewardAcc = rewardAcc + dt
        if rewardAcc >= REWARD_INTERVAL then
            rewardAcc = 0
            pcall(claimRewards)
        end
    else
        rewardAcc = 0
    end

    voteTick()
    codeTick()
    shopTick()
end)

local JumpConn = UserInputService.JumpRequest:Connect(function()
    if not Settings.UnlimitedJump then return end
    pcall(function()
        local t = os.clock()
        if t - lastForcedJump < 0.2 then return end
        local hum, hrp = State.hum, State.hrp
        if not (hum and hrp and hum.Health > 0) then return end
        if State.stunned or State.frozen or State.spectating then return end
        local m = State.mode
        if m ~= "ground" and m ~= "air" and m ~= "slide" then return end
        lastForcedJump = t
        local ok = false
        local run = Movement.run
        if run and type(run.airJump) == "function" then
            ok = run.airJump(t) == true
        end
        if not ok then
            local v = hrp.AssemblyLinearVelocity
            local up = (State.grounded and Config.JUMP_POWER or Config.DOUBLE_JUMP_VEL)
                or JUMP_BASE.JUMP_POWER or 54
            hrp.AssemblyLinearVelocity = Vector3.new(v.X, up, v.Z)
        end
    end)
end)

Window = Library:CreateWindow({
    Title    = L("win_title"),
    Subtitle = L("win_sub"),
    Icon     = HUB_ICON,
    Folder   = "K_1_HUB",
    ToggleKey = "RightShift",
    Size = UDim2.fromOffset(700, 460),
    Search = true,
})

-- ============ ไอคอน HUB หลักขนาด 55px ============
-- ขยายกล่องโลโก้ (Mark) เป็น 55x55 ให้ไอคอนเต็มพอดี, ขยับวงเรืองแสง (Halo)
-- และชื่อเมนู/ซับไตเติล (Heading/Subtitle) ให้พ้นโลโก้ที่ใหญ่ขึ้น
pcall(function()
    local topbar = Window.Root and Window.Root:FindFirstChild("Topbar")
    if not topbar then return end
    local TOPBAR_H = topbar.AbsoluteSize.Y > 0 and topbar.AbsoluteSize.Y or 64

    local mark = topbar:FindFirstChild("Mark")
    if not mark then return end
    do
        local mY = (TOPBAR_H - 55) / 2
        mark.Size = UDim2.fromOffset(55, 55)
        mark.Position = UDim2.fromOffset(15, mY)
        local mc = mark:FindFirstChildOfClass("UICorner")
        if mc then mc.CornerRadius = UDim.new(0, 17) end
        local gloss = mark:FindFirstChildOfClass("Frame")
        if gloss then
            local gc = gloss:FindFirstChildOfClass("UICorner")
            if gc then gc.CornerRadius = UDim.new(0, 17) end
        end
    end

    local halo = topbar:FindFirstChild("Halo")
    if halo then
        halo.Size = UDim2.fromOffset(63, 63)
        halo.Position = UDim2.fromOffset(11, (TOPBAR_H - 63) / 2)
        local hc = halo:FindFirstChildOfClass("UICorner")
        if hc then hc.CornerRadius = UDim.new(0, 22) end
    end

    local heading = topbar:FindFirstChild("Heading")
    if heading then heading.Position = UDim2.fromOffset(80, 13) end
    local sub = topbar:FindFirstChild("Subtitle")
    if sub then sub.Position = UDim2.fromOffset(80, 33) end

    -- ไอคอนรูปภาพ: 55px เต็มกล่อง + สีเดิมของภาพ + มุมโค้งตามกล่อง
    for _, d in ipairs(mark:GetDescendants()) do
        if d:IsA("ImageLabel") and d.Image == HUB_ICON then
            d.Size = UDim2.fromOffset(55, 55)
            d.ImageColor3 = Color3.new(1, 1, 1)
            if not d:FindFirstChildOfClass("UICorner") then
                local c = Instance.new("UICorner")
                c.CornerRadius = UDim.new(0, 17)
                c.Parent = d
            end
            -- กันธีมเปลี่ยนแล้วมาระบายสีทับภาพ
            d:GetPropertyChangedSignal("ImageColor3"):Connect(function()
                if d.ImageColor3 ~= Color3.new(1, 1, 1) then
                    d.ImageColor3 = Color3.new(1, 1, 1)
                end
            end)
        end
    end
end)

local MainTab = Window:Tab({ Title = L("tab_move"), Icon = "zap", Id = "dash" })
reg(MainTab, "tab_move")

local secDash = MainTab:Section({
    Title  = L("sec_dash"),
    Icon   = "zap",
    Side   = "Left",
    Opened = true,
})
reg(secDash, "sec_dash")

reg(secDash:Toggle({
    Title    = L("t_dash_unlim"),
    Default  = false,
    Flag     = "UnlimitedDash",
    Callback = function(on)
        Settings.UnlimitedDash = on
        if not on then
            pcall(function() State.infiniteDashUntil = State.now() end)
        end
        Notify(L("t_dash_unlim"), on and L("n_dash_on") or L("n_dash_off"), on and "Success" or "Info", 3)
    end,
}), "t_dash_unlim")

reg(secDash:Slider({
    Title    = L("t_dash_speed"),
    Min      = 80, Max = 300, Step = 5, Suffix = "%",
    Default  = 300,
    Buttons  = true,
    Flag     = "DashSpeed",
    Callback = function(v)
        Settings.DashSpeedMult = v / 100
        applySpeed()
    end,
}), "t_dash_speed")

reg(secDash:Slider({
    Title    = L("t_air_speed"),
    Min      = 80, Max = 190, Step = 5, Suffix = "%",
    Default  = 190,
    Buttons  = true,
    Flag     = "AirDashSpeed",
    Callback = function(v)
        Settings.AirDashSpeedMult = v / 100
        applySpeed()
    end,
}), "t_air_speed")

reg(secDash:Slider({
    Title    = L("t_dash_time"),
    Min      = 50, Max = 175, Step = 5, Suffix = "%",
    Default  = 175,
    Buttons  = true,
    Flag     = "DashTime",
    Callback = function(v)
        Settings.DashTimeMult = v / 100
        applySpeed()
    end,
}), "t_dash_time")

reg(secDash:Toggle({
    Title    = L("t_recharge"),
    Default  = true,
    Flag     = "InstantRecharge",
    Callback = function(on) Settings.InstantRecharge = on end,
}), "t_recharge")

reg(secDash:Button({
    Title    = L("b_dash_now"),
    Icon     = "play",
    Variant  = "Soft",
    Callback = function()
        if dashOnce() then
            Notify(L("b_dash_now"), L("n_dash_sent"), "Success", 2)
        else
            Notify(L("b_dash_now"), L("n_dash_deny"), "Warning", 3)
        end
    end,
}), "b_dash_now")

reg(secDash:Button({
    Title    = L("b_reset_speed"),
    Icon     = "rotate-ccw",
    Variant  = "Destructive",
    Callback = function()
        Settings.DashSpeedMult = 1
        Settings.AirDashSpeedMult = 1
        Settings.DashTimeMult = 1
        applySpeed()
        Notify(L("n_reset_done"), L("n_reset_info"), "Success", 3)
    end,
}), "b_reset_speed")

local secSlide = MainTab:Section({
    Title  = L("sec_slide"),
    Icon   = "wind",
    Side   = "Left",
    Opened = true,
})
reg(secSlide, "sec_slide")

reg(secSlide:Toggle({
    Title    = L("t_slide_unlim"),
    Tooltip  = L("t_slide_tip"),
    Default  = false,
    Flag     = "UnlimitedSlide",
    Callback = function(on)
        Settings.UnlimitedSlide = on
        blockSlideStop(on)
        if on then
            slideMeasuredSpeed = 0
            slideWasSliding = false
            slideWasAuth = isSlideAuth()
            pcall(function()
                applySlideSpeed()
                startSlide()
            end)
        else
            pcall(function()
                local t = State.now()
                for _, name in ipairs(slideUntilFields) do
                    State[name] = t
                end
                for name, v in pairs(SLIDE_COOLDOWN_BASE) do
                    Config[name] = v
                end
                for name, v in pairs(SLIDE_SPEED_BASE) do
                    Config[name] = v
                end
                for name, v in pairs(SLIDE_FRICTION_BASE) do
                    Config[name] = v
                end
            end)
            slideMeasuredSpeed = 0
            slideWasSliding = false
            slideWasAuth = false
        end
        local found = #slideUntilFields + #slideCooldownFields + #slideStartFns + #slideBoolFields
            + (next(SLIDE_COOLDOWN_BASE) and 1 or 0)
            + (next(SLIDE_SPEED_BASE) and 1 or 0)
            + (next(SLIDE_FRICTION_BASE) and 1 or 0)
            + (next(slideStopOrig) and 1 or 0)
        if on and found == 0 then
            Notify(L("t_slide_unlim"), L("n_slide_mech"), "Warning", 4)
        else
            Notify(L("t_slide_unlim"), on and L("n_slide_on") or L("n_slide_off"), on and "Success" or "Info", 3)
        end
    end,
}), "t_slide_unlim", "t_slide_tip")

reg(secSlide:Slider({
    Title    = L("t_slide_speed"),
    Min      = 80, Max = 300, Step = 5, Suffix = "%",
    Default  = 300,
    Buttons  = true,
    Flag     = "SlideSpeed",
    Callback = function(v)
        Settings.SlideSpeedMult = v / 100
        applySlideSpeed()
    end,
}), "t_slide_speed")

reg(secSlide:Toggle({
    Title    = L("t_auto_slide"),
    Tooltip  = L("t_autoslide_tip"),
    Default  = false,
    Flag     = "AutoSlide",
    Callback = function(on)
        Settings.AutoSlide = on
        autoSlideAcc = 0
        if on then
            pcall(function()
                if not isSliding(State.now()) then
                    startSlide()
                end
            end)
            Notify(L("t_auto_slide"), L("n_autoslide_on"), "Success", 3)
        else
            Notify(L("t_auto_slide"), L("n_autoslide_off"), "Info", 3)
        end
    end,
}), "t_auto_slide", "t_autoslide_tip")

local secRun = MainTab:Section({
    Title  = L("sec_run"),
    Icon   = "rbxassetid://114263816895921",
    Side   = "Right",
    Opened = true,
})
reg(secRun, "sec_run")

pcall(function()
    for _, d in ipairs(secRun.Frame:GetDescendants()) do
        if d:IsA("ImageLabel") and d.Image == "rbxassetid://114263816895921" then
            d.ImageColor3 = Color3.new(1, 1, 1)
        end
    end
end)

reg(secRun:Toggle({
    Title    = L("t_fast_run"),
    Tooltip  = L("t_fastrun_tip"),
    Default  = false,
    Flag     = "FastRun",
    Callback = function(on)
        Settings.FastRun = on
        if on then
            runMeasured = false
            pcall(function()
                local hum = State.hum
                if hum and hum.WalkSpeed > 0 and not State.stunned and not State.frozen then
                    runBaseSpeed = hum.WalkSpeed
                    runMeasured = true
                end
            end)
            Notify(L("t_fast_run"), on and L("n_fastrun_on") or L("n_fastrun_off"), on and "Success" or "Info", 3)
        else
            pcall(function()
                for name, base in pairs(RUN_SPEED_BASE) do
                    Config[name] = base
                end
                local hum = State.hum
                if hum then
                    hum.WalkSpeed = runBaseSpeed
                end
            end)
            runMeasured = false
            Notify(L("t_fast_run"), L("n_fastrun_off"), "Info", 3)
        end
    end,
}), "t_fast_run", "t_fastrun_tip")

reg(secRun:Slider({
    Title    = L("t_run_speed"),
    Min      = 80, Max = 530, Step = 5, Suffix = "%",
    Default  = 530,
    Buttons  = true,
    Flag     = "RunSpeed",
    Callback = function(v)
        Settings.RunSpeedMult = v / 100
        applyRunSpeed()
    end,
}), "t_run_speed")

local secJump = MainTab:Section({
    Title  = L("sec_jump"),
    Icon   = "rbxassetid://104058105461543",
    Side   = "Right",
    Opened = true,
})
reg(secJump, "sec_jump")

pcall(function()
    for _, d in ipairs(secJump.Frame:GetDescendants()) do
        if d:IsA("ImageLabel") and d.Image == "rbxassetid://104058105461543" then
            d.ImageColor3 = Color3.new(1, 1, 1)
        end
    end
end)

reg(secJump:Toggle({
    Title    = L("t_jump_unlim"),
    Tooltip  = L("t_jump_tip"),
    Default  = false,
    Flag     = "UnlimitedJump",
    Callback = function(on)
        Settings.UnlimitedJump = on
        if on then
            lastForcedJump = 0
            Notify(L("t_jump_unlim"), on and L("n_jump_on") or L("n_jump_off"), on and "Success" or "Info", 3)
        else
            Notify(L("t_jump_unlim"), L("n_jump_off"), "Info", 3)
        end
    end,
}), "t_jump_unlim", "t_jump_tip")

reg(secJump:Slider({
    Title    = L("t_jump_height"),
    Min      = 80, Max = 300, Step = 5, Suffix = "%",
    Default  = 300,
    Buttons  = true,
    Flag     = "JumpHeight",
    Callback = function(v)
        Settings.JumpHeightMult = v / 100
        applyJumpHeight()
    end,
}), "t_jump_height")

local function rewardNotify(title, on)
    if on and not (RewardNet and RewardNet:IsA("RemoteEvent")) then
        Notify(title, L("n_reward_nosystem"), "Warning", 4)
        return
    end
    Notify(title, on and L("n_reward_on") or L("n_reward_off"), on and "Success" or "Info", 3)
end

local RewardsTab = Window:Tab({
    Title    = L("tab_rewards"),
    Icon     = "gift",
    Id       = "rewards",
})
reg(RewardsTab, "tab_rewards")

local secQuest = RewardsTab:Section({
    Title  = L("sec_quest"),
    Icon   = "target",
    Side   = "Left",
    Opened = true,
})
reg(secQuest, "sec_quest")

reg(secQuest:Toggle({
    Title    = L("t_auto_quest"),
    Tooltip  = L("t_autoquest_tip"),
    Default  = false,
    Flag     = "AutoQuest",
    Callback = function(on)
        Settings.AutoQuest = on
        if on then
            pcall(function()
                if RewardNet and RewardNet:IsA("RemoteEvent") then
                    RewardNet:FireServer("quests")
                end
            end)
            pcall(claimRewards)
        end
        rewardNotify(L("sec_quest"), on)
    end,
}), "t_auto_quest", "t_autoquest_tip")

local secDaily = RewardsTab:Section({
    Title  = L("sec_daily"),
    Icon   = "calendar",
    Side   = "Left",
    Opened = true,
})
reg(secDaily, "sec_daily")

reg(secDaily:Toggle({
    Title    = L("t_auto_daily"),
    Tooltip  = L("t_autodaily_tip"),
    Default  = false,
    Flag     = "AutoDaily",
    Callback = function(on)
        Settings.AutoDaily = on
        if on then
            pcall(claimRewards)
        end
        rewardNotify(L("sec_daily"), on)
    end,
}), "t_auto_daily", "t_autodaily_tip")

local secPlaytime = RewardsTab:Section({
    Title  = L("sec_playtime"),
    Icon   = "clock",
    Side   = "Left",
    Opened = true,
})
reg(secPlaytime, "sec_playtime")

reg(secPlaytime:Toggle({
    Title    = L("t_auto_playtime"),
    Tooltip  = L("t_autoplay_tip"),
    Default  = false,
    Flag     = "AutoPlaytime",
    Callback = function(on)
        Settings.AutoPlaytime = on
        if on then
            pcall(claimRewards)
        end
        rewardNotify(L("sec_playtime"), on)
    end,
}), "t_auto_playtime", "t_autoplay_tip")

local secLevel = RewardsTab:Section({
    Title  = L("sec_level"),
    Icon   = "trending-up",
    Side   = "Right",
    Opened = true,
})
reg(secLevel, "sec_level")

reg(secLevel:Toggle({
    Title    = L("t_auto_level"),
    Tooltip  = L("t_autolevel_tip"),
    Default  = false,
    Flag     = "AutoLevel",
    Callback = function(on)
        Settings.AutoLevel = on
        if on then
            pcall(claimRewards)
        end
        rewardNotify(L("sec_level"), on)
    end,
}), "t_auto_level", "t_autolevel_tip")

local secBattlePass = RewardsTab:Section({
    Title  = L("sec_bp"),
    Icon   = "crown",
    Side   = "Right",
    Opened = true,
})
reg(secBattlePass, "sec_bp")

reg(secBattlePass:Toggle({
    Title    = L("t_auto_bp"),
    Tooltip  = L("t_autobp_tip"),
    Default  = false,
    Flag     = "AutoBattlePass",
    Callback = function(on)
        Settings.AutoBattlePass = on
        if on then
            pcall(claimRewards)
        end
        rewardNotify(L("sec_bp"), on)
    end,
}), "t_auto_bp", "t_autobp_tip")

local secShop = RewardsTab:Section({
    Title  = L("sec_shop"),
    Icon   = "gift",
    Side   = "Right",
    Opened = true,
})
reg(secShop, "sec_shop")

reg(secShop:Toggle({
    Title    = L("t_auto_spin"),
    Tooltip  = L("t_autospin_tip"),
    Default  = false,
    Flag     = "AutoSpin",
    Callback = function(on)
        Settings.AutoSpin = on
        if on then
            lastSpinAt = 0
        end
        Notify(L("t_auto_spin"), on and L("n_autospin_on") or L("n_autospin_off"), on and "Success" or "Info", 3)
    end,
}), "t_auto_spin", "t_autospin_tip")

reg(secShop:Toggle({
    Title    = L("t_auto_gold"),
    Tooltip  = L("t_autogold_tip"),
    Default  = false,
    Flag     = "AutoGold",
    Callback = function(on)
        Settings.AutoGold = on
        if on then
            lastGoldAt = 0
        end
        Notify(L("t_auto_gold"), on and L("n_autogold_on") or L("n_autogold_off"), on and "Success" or "Info", 3)
    end,
}), "t_auto_gold", "t_autogold_tip")

reg(secShop:Toggle({
    Title    = L("t_auto_crate"),
    Tooltip  = L("t_autocrate_tip"),
    Default  = false,
    Flag     = "AutoCrate",
    Callback = function(on)
        Settings.AutoCrate = on
        if on then
            lastRollAt = 0
        end
        Notify(L("t_auto_crate"), on and L("n_autocrate_on") or L("n_autocrate_off"), on and "Success" or "Info", 3)
    end,
}), "t_auto_crate", "t_autocrate_tip")

local MiscTab = Window:Tab({
    Title    = L("tab_misc"),
    Icon     = "gamepad-2",
    Id       = "misc",
})
reg(MiscTab, "tab_misc")

local secVote = MiscTab:Section({
    Title  = L("sec_vote"),
    Icon   = "rbxassetid://11874376205",
    Side   = "Left",
    Opened = true,
})
reg(secVote, "sec_vote")

pcall(function()
    for _, d in ipairs(secVote.Frame:GetDescendants()) do
        if d:IsA("ImageLabel") and d.Image == "rbxassetid://11874376205" then
            d.ImageColor3 = Color3.new(1, 1, 1)
        end
    end
end)

local voteModes = {}
do
    local order = (ModesMod and ModesMod.ORDER) or { "Classic", "Infected", "FFA", "LMS", "RunSeek" }
    local info = (ModesMod and ModesMod.INFO) or {}
    for _, id in ipairs(order) do
        local d = info[id]
        if not (d and d.Off) then
            voteModes[#voteModes + 1] = id
        end
    end
    if #voteModes == 0 then
        voteModes = { "Classic", "Infected", "FFA", "LMS", "RunSeek" }
    end
end

reg(secVote:Dropdown({
    Title    = L("t_vote_mode"),
    Values   = voteModes,
    Default  = "Classic",
    Flag     = "VoteMode",
    Callback = function(val)
        Settings.VoteMode = val
        local gs = getGameState()
        local open = (gs ~= nil and gs:GetAttribute("VoteOpen") == true) or workspace:GetAttribute("VoteOpen") == true
        if Settings.AutoVote and open and RewardNet and RewardNet:IsA("RemoteEvent") then
            pcall(function() RewardNet:FireServer("vote", pickOption(gs ~= nil and gs:GetAttribute("VoteOptions") or nil, val)) end)
            Notify(L("sec_vote"), L("n_vote_prefix") .. tostring(val) .. L("n_vote_suffix"), "Success", 3)
        end
    end,
}), "t_vote_mode")

reg(secVote:Toggle({
    Title    = L("t_auto_vote"),
    Tooltip  = L("t_autovote_tip"),
    Default  = false,
    Flag     = "AutoVote",
    Callback = function(on)
        Settings.AutoVote = on
        if on then
            lastVoteAt = 0
            Notify(L("t_auto_vote"), L("n_autovote_on"), "Success", 3)
        else
            Notify(L("t_auto_vote"), L("n_autovote_off"), "Info", 3)
        end
    end,
}), "t_auto_vote", "t_autovote_tip")

local secCodes = MiscTab:Section({
    Title  = L("sec_codes"),
    Icon   = "rbxassetid://79048882437181",
    Side   = "Right",
    Opened = true,
})
reg(secCodes, "sec_codes")

pcall(function()
    for _, d in ipairs(secCodes.Frame:GetDescendants()) do
        if d:IsA("ImageLabel") and d.Image == "rbxassetid://79048882437181" then
            d.ImageColor3 = Color3.new(1, 1, 1)
        end
    end
end)

reg(secCodes:Toggle({
    Title    = L("t_auto_codes"),
    Tooltip  = L("t_autocodes_tip"),
    Default  = true,
    Flag     = "AutoCodes",
    Callback = function(on)
        Settings.AutoCodes = on
        if on then
            enqueueCodes()
            if #codeQueue == 0 then
                Notify(L("sec_codes"), L("n_codes_done"), "Info", 3)
            end
        else
            codeQueue = {}
            Notify(L("sec_codes"), L("n_codes_auto_off"), "Info", 3)
        end
    end,
}), "t_auto_codes", "t_autocodes_tip")

reg(secCodes:Button({
    Title    = L("b_redeem_all"),
    Icon     = "ticket",
    Variant  = "Soft",
    Callback = function()
        codeFired = {}
        enqueueCodes()
        if #codeQueue == 0 then
            Notify(L("sec_codes"), L("n_codes_done"), "Info", 3)
        end
    end,
}), "b_redeem_all")

-- ============ แท็บตั้งค่า / Settings tab ============
local SettingsTab = Window:Tab({
    Title    = L("tab_settings"),
    Icon     = "settings",
    Id       = "k1settings",
})
reg(SettingsTab, "tab_settings")

local secLang = SettingsTab:Section({
    Title  = L("sec_lang"),
    Icon   = "languages",
    Side   = "Left",
    Opened = true,
})
reg(secLang, "sec_lang")

reg(secLang:Label({ Text = L("lang_desc") }), "lang_desc")

local langSeg = secLang:Segmented({
    Title    = L("t_lang"),
    Values   = LANGUAGES,
    Default  = LANGUAGES[1],
    NoSave   = true,
    Callback = function(val)
        local newLang = (val == "English") and "EN" or "TH"
        local changed = newLang ~= Settings.Language
        Settings.Language = newLang
        if changed then
            applyLanguage()
        end
        Notify(L("sec_lang"), L("n_lang_changed") .. " " .. tostring(val), "Success", 3)
    end,
})
reg(langSeg, "t_lang")

task.delay(10, function()
    if Settings.AutoCodes then
        enqueueCodes()
    end
end)

local function unload()
    Settings.UnlimitedDash = false
    Settings.UnlimitedSlide = false
    Settings.AutoSlide = false
    Settings.AutoQuest = false
    Settings.AutoDaily = false
    Settings.AutoPlaytime = false
    Settings.AutoLevel = false
    Settings.AutoBattlePass = false
    Settings.AutoVote = false
    Settings.AutoCodes = false
    Settings.FastRun = false
    Settings.UnlimitedJump = false
    pcall(function() HeartConn:Disconnect() end)
    pcall(function() JumpConn:Disconnect() end)
    pcall(function()
        State.infiniteDashUntil = State.now()
        local t = State.now()
        for _, name in ipairs(slideUntilFields) do
            State[name] = t
        end
        for name, v in pairs(SLIDE_COOLDOWN_BASE) do
            Config[name] = v
        end
        for name, v in pairs(SLIDE_SPEED_BASE) do
            Config[name] = v
        end
        for name, v in pairs(SLIDE_FRICTION_BASE) do
            Config[name] = v
        end
        for name, v in pairs(RUN_SPEED_BASE) do
            Config[name] = v
        end
        for name, v in pairs(JUMP_BASE) do
            if v then
                Config[name] = v
            end
        end
        local hum = State.hum
        if hum then
            hum.WalkSpeed = runBaseSpeed
        end
        blockSlideStop(false)
        slideMeasuredSpeed = 0
        slideWasSliding = false
        slideWasAuth = false
        rewardQuestData = nil
        pcall(function()
            if RewardConn then
                RewardConn:Disconnect()
            end
        end)
        RewardConn = nil
        codeQueue = {}
        Config.DASH_SPEED     = BASE.DASH_SPEED
        Config.AIR_DASH_SPEED = BASE.AIR_DASH_SPEED
        Config.DASH_TIME      = BASE.DASH_TIME
        Config.AIR_DASH_TIME  = BASE.AIR_DASH_TIME
    end)
    genv.K_1_HUB_Unload = nil
end
genv.K_1_HUB_Unload = function()
    unload()
    pcall(function() Library:Unload() end)
end
Library:OnUnload(function()
    unload()
end)

Notify("K_1 HUB", L("n_loaded"), "Success", 5)
