local OASIS_URL = "https://raw.githubusercontent.com/thanyathonbuthong-ai/UI/refs/heads/main/UI%20KIM%20(1.0)"
local DASH_WINDOW = 1.5
local SLIDE_WINDOW = 1.5

local genv = (type(getgenv) == "function") and getgenv() or _G
if genv.K_1_HUB_Unload then
    pcall(genv.K_1_HUB_Unload)
end

local Library
do
    local ok, result = pcall(function()
        return loadstring(game:HttpGet(OASIS_URL))()
    end)
    if ok and type(result) == "table" then
        Library = result
    else
        warn("[K_1 HUB] โหลด Oasis UI ไม่สำเร็จ: " .. tostring(result))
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

local Settings = {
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
        Notify("K_1 HUB", "ไม่พบระบบ Fluxline — สคริปต์นี้ทำงานเฉพาะเกม Fluxline", "Error", 5)
    return
end

local State = Core.State
local Config = Core.Config
local Movement = Core.Movement

local BASE = {
    DASH_SPEED    = Config.DASH_SPEED,
    AIR_DASH_SPEED= Config.AIR_DASH_SPEED,
    DASH_TIME     = Config.DASH_TIME,
    AIR_DASH_TIME = Config.AIR_DASH_TIME,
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
                Notify("โค้ด", "ใส่โค้ดแล้ว", "Success", 4)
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

local Window = Library:CreateWindow({
    Title    = "K_1 HUB",
    Subtitle = "Fluxline • Unlimited Dash",
    Icon     = "zap",
    Folder   = "K_1_HUB",
    ToggleKey = "RightShift",
    Size = UDim2.fromOffset(700, 460),
    Search = true,
})

local MainTab = Window:Tab({ Title = "การเคลื่อนที่", Icon = "zap", Id = "dash" })

local secDash = MainTab:Section({
    Title  = "แดช",
    Icon   = "zap",
    Side   = "Left",
    Opened = true,
})

secDash:Toggle({
    Title    = "แดชไม่จำกัด",
    Default  = false,
    Flag     = "UnlimitedDash",
    Callback = function(on)
        Settings.UnlimitedDash = on
        if not on then
            pcall(function() State.infiniteDashUntil = State.now() end)
        end
        Notify("แดชไม่จำกัด", on and "เปิดแดชไม่จำกัดแล้ว" or "ปิดแดชไม่จำกัดแล้ว", on and "Success" or "Info", 3)
    end,
})

secDash:Slider({
    Title    = "ความเร็วแดชบนพื้น",
    Min      = 80, Max = 300, Step = 5, Suffix = "%",
    Default  = 300,
    Buttons  = true,
    Flag     = "DashSpeed",
    Callback = function(v)
        Settings.DashSpeedMult = v / 100
        applySpeed()
    end,
})

secDash:Slider({
    Title    = "ความเร็วแดชกลางอากาศ",
    Min      = 80, Max = 190, Step = 5, Suffix = "%",
    Default  = 190,
    Buttons  = true,
    Flag     = "AirDashSpeed",
    Callback = function(v)
        Settings.AirDashSpeedMult = v / 100
        applySpeed()
    end,
})

secDash:Slider({
    Title    = "ระยะเวลาแดช",
    Min      = 50, Max = 175, Step = 5, Suffix = "%",
    Default  = 175,
    Buttons  = true,
    Flag     = "DashTime",
    Callback = function(v)
        Settings.DashTimeMult = v / 100
        applySpeed()
    end,
})

secDash:Toggle({
    Title    = "คงแถบแดชเต็มใน HUD",
    Default  = true,
    Flag     = "InstantRecharge",
    Callback = function(on) Settings.InstantRecharge = on end,
})

secDash:Button({
    Title    = "แดชทันที",
    Icon     = "play",
    Variant  = "Soft",
    Callback = function()
        if dashOnce() then
            Notify("แดชทันที", "ส่งคำสั่งแดชแล้ว", "Success", 2)
        else
            Notify("แดชทันที", "แดชไม่ได้ตอนนี้", "Warning", 3)
        end
    end,
})

secDash:Button({
    Title    = "รีเซ็ตค่าความเร็วเป็นของเกม",
    Icon     = "rotate-ccw",
    Variant  = "Destructive",
    Callback = function()
        Settings.DashSpeedMult = 1
        Settings.AirDashSpeedMult = 1
        Settings.DashTimeMult = 1
        applySpeed()
        Notify("รีเซ็ตแล้ว", "ค่าแดชกลับเป็นค่าเริ่มต้นแล้ว", "Success", 3)
    end,
})

local secSlide = MainTab:Section({
    Title  = "สไลด์",
    Icon   = "wind",
    Side   = "Left",
    Opened = true,
})

secSlide:Toggle({
    Title    = "สไลด์ไม่จำกัด",
    Tooltip  = "สไลด์ต่อเนื่องไม่หยุดเอง ความเร็วไม่ลดลง และไม่มีอะไรหยุดสไลได้ — ชนกำแพง/สิ่งกีดขวางจะถูกดึงกลับเข้าสไลด์ทันที (หลุดได้เฉพาะเมื่อคุณกระโดด/แดชเอง หรือโดนสตั้น/แข็ง/ตาย)",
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
            Notify("สไลด์ไม่จำกัด", "เปิดแล้ว แต่ไม่พบกลไกสไลด์", "Warning", 4)
        else
            Notify("สไลด์ไม่จำกัด", on and "เปิดสไลด์ไม่จำกัดแล้ว" or "ปิดสไลด์ไม่จำกัดแล้ว", on and "Success" or "Info", 3)
        end
    end,
})

secSlide:Slider({
    Title    = "ความเร็วสไลด์",
    Min      = 80, Max = 300, Step = 5, Suffix = "%",
    Default  = 300,
    Buttons  = true,
    Flag     = "SlideSpeed",
    Callback = function(v)
        Settings.SlideSpeedMult = v / 100
        applySlideSpeed()
    end,
})

secSlide:Toggle({
    Title    = "สไลอัตโนมัติ",
    Tooltip  = "กดค้างให้สไลเองเรื่อย ๆ ไม่หยุด — เมื่อไม่ได้สไลอยู่ สคริปต์จะเริ่มสไลด์ใหม่ให้อัตโนมัติทุก 0.4 วินาที (แนะนำเปิดคู่กับสไลด์ไม่จำกัด)",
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
            Notify("สไลอัตโนมัติ", "เปิดสไลอัตโนมัติแล้ว", "Success", 3)
        else
            Notify("สไลอัตโนมัติ", "ปิดสไลอัตโนมัติแล้ว", "Info", 3)
        end
    end,
})

local secRun = MainTab:Section({
    Title  = "วิ่ง",
    Icon   = "rbxassetid://114263816895921",
    Side   = "Right",
    Opened = true,
})

pcall(function()
    for _, d in ipairs(secRun.Frame:GetDescendants()) do
        if d:IsA("ImageLabel") and d.Image == "rbxassetid://114263816895921" then
            d.ImageColor3 = Color3.new(1, 1, 1)
        end
    end
end)

secRun:Toggle({
    Title    = "วิ่งเร็ว",
    Tooltip  = "เพิ่มความเร็ววิ่งปกติ — คุมค่า WalkSpeed ทุกเฟรม (วัดความเร็ววิ่งปกติของเกมตอนเปิดสวิตช์ แล้วคูณตามสไลด์เดอร์ด้านล่าง ปรับได้ถึง 530%)",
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
            Notify("วิ่งเร็ว", on and "เปิดวิ่งเร็วแล้ว" or "ปิดวิ่งเร็วแล้ว", on and "Success" or "Info", 3)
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
            Notify("วิ่งเร็ว", "ปิดวิ่งเร็วแล้ว", "Info", 3)
        end
    end,
})

secRun:Slider({
    Title    = "ความเร็ววิ่ง",
    Min      = 80, Max = 530, Step = 5, Suffix = "%",
    Default  = 530,
    Buttons  = true,
    Flag     = "RunSpeed",
    Callback = function(v)
        Settings.RunSpeedMult = v / 100
        applyRunSpeed()
    end,
})

local secJump = MainTab:Section({
    Title  = "กระโดด",
    Icon   = "rbxassetid://104058105461543",
    Side   = "Right",
    Opened = true,
})

pcall(function()
    for _, d in ipairs(secJump.Frame:GetDescendants()) do
        if d:IsA("ImageLabel") and d.Image == "rbxassetid://104058105461543" then
            d.ImageColor3 = Color3.new(1, 1, 1)
        end
    end
end)

secJump:Toggle({
    Title    = "กระโดดไม่จำกัด",
    Tooltip  = "กดกระโดดซ้ำได้ไม่อั้นทั้งบนพื้นและกลางอากาศ (กดค้าง = กระโดดต่อเนื่อง) — ใช้ทางเดินของเกมก่อนถ้าทำได้ และล้างคูลดาวน์แอร์จัมป์ให้ทุกเฟรม ถ้าเกมปฏิเสธจะบังคับกระโดดเอง",
    Default  = false,
    Flag     = "UnlimitedJump",
    Callback = function(on)
        Settings.UnlimitedJump = on
        if on then
            lastForcedJump = 0
            Notify("กระโดดไม่จำกัด", on and "เปิดกระโดดไม่จำกัดแล้ว" or "ปิดกระโดดไม่จำกัดแล้ว", on and "Success" or "Info", 3)
        else
            Notify("กระโดดไม่จำกัด", "ปิดกระโดดไม่จำกัดแล้ว", "Info", 3)
        end
    end,
})

secJump:Slider({
    Title    = "ความสูงกระโดด",
    Min      = 80, Max = 300, Step = 5, Suffix = "%",
    Default  = 300,
    Buttons  = true,
    Flag     = "JumpHeight",
    Callback = function(v)
        Settings.JumpHeightMult = v / 100
        applyJumpHeight()
    end,
})

local function rewardNotify(title, on)
    if on and not (RewardNet and RewardNet:IsA("RemoteEvent")) then
        Notify(title, "เปิดแล้ว แต่ไม่พบระบบรางวัล", "Warning", 4)
        return
    end
    Notify(title, on and "เปิดรับรางวัลอัตโนมัติแล้ว" or "ปิดรับรางวัลอัตโนมัติแล้ว", on and "Success" or "Info", 3)
end

local RewardsTab = Window:Tab({
    Title    = "รางวัล",
    Icon     = "gift",
    Id       = "rewards",
})

local secQuest = RewardsTab:Section({
    Title  = "เควส",
    Icon   = "target",
    Side   = "Left",
    Opened = true,
})

secQuest:Toggle({
    Title    = "รับรางวัลเควสอัตโนมัติ",
    Tooltip  = "ตรวจเควสทุกแท็บของเกม (Starter/Daily/Weekly/Friends) ทุก 5 วินาที — เควสไหนทำครบเงื่อนไขแล้วกดรับให้เองทันที รวมโบนัสหีบ DAILY/WEEKLY CHEST ที่เปิดได้ด้วย ไม่ต้องเปิดหน้าเควสเลย",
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
        rewardNotify("เควส", on)
    end,
})

local secDaily = RewardsTab:Section({
    Title  = "Daily Rewards",
    Icon   = "calendar",
    Side   = "Left",
    Opened = true,
})

secDaily:Toggle({
    Title    = "รับ Daily Rewards อัตโนมัติ",
    Tooltip  = "เมื่อเกมแจ้งว่ารางวัลวันนี้รับได้แล้ว สคริปต์จะกดรับให้เองทันที (ตรวจทุก 5 วินาที) ไม่ต้องเข้าหน้า Daily",
    Default  = false,
    Flag     = "AutoDaily",
    Callback = function(on)
        Settings.AutoDaily = on
        if on then
            pcall(claimRewards)
        end
        rewardNotify("Daily Rewards", on)
    end,
})

local secPlaytime = RewardsTab:Section({
    Title  = "Ploytime Rewards",
    Icon   = "clock",
    Side   = "Left",
    Opened = true,
})

secPlaytime:Toggle({
    Title    = "รับ Ploytime Rewards อัตโนมัติ",
    Tooltip  = "ตรวจเวลาเล่นสะสมทุก 5 วินาที — ช่วงเวลาไหนถึงขั้นรับรางวัลแล้ว (เกมเรียก Playtime Rewards) จะกดรับช่องนั้นให้เอง ทำงานแม้ไม่ได้เปิดหน้ารางวัล",
    Default  = false,
    Flag     = "AutoPlaytime",
    Callback = function(on)
        Settings.AutoPlaytime = on
        if on then
            pcall(claimRewards)
        end
        rewardNotify("Ploytime Rewards", on)
    end,
})

local secLevel = RewardsTab:Section({
    Title  = "Level Rewards",
    Icon   = "trending-up",
    Side   = "Right",
    Opened = true,
})

secLevel:Toggle({
    Title    = "รับ Level Rewards อัตโนมัติ",
    Tooltip  = "ถ้าเลเวลถึงขั้นรับรางวัลถัดไป (ทุก 5 เลเวลตาม LEVEL_STEP ของเกม) สคริปต์จะกดรับให้เองทันที (ตรวจทุก 5 วินาที)",
    Default  = false,
    Flag     = "AutoLevel",
    Callback = function(on)
        Settings.AutoLevel = on
        if on then
            pcall(claimRewards)
        end
        rewardNotify("Level Rewards", on)
    end,
})

local secBattlePass = RewardsTab:Section({
    Title  = "Battle Poss (25 DAYS LEFT)",
    Icon   = "crown",
    Side   = "Right",
    Opened = true,
})

secBattlePass:Toggle({
    Title    = "รับ Battle Poss อัตโนมัติ",
    Tooltip  = "ถ้ามีรางวัล Battle Pass ในเทียร์ที่ผ่านแล้วรอรับอยู่ สคริปต์จะกดรับทั้งหมดให้เอง — ช่องฟรีรับได้ทันที ส่วนช่องพรีเมียมจะรับเมื่อมี Pass (ตรวจทุก 5 วินาที)",
    Default  = false,
    Flag     = "AutoBattlePass",
    Callback = function(on)
        Settings.AutoBattlePass = on
        if on then
            pcall(claimRewards)
        end
        rewardNotify("Battle Poss", on)
    end,
})

local secShop = RewardsTab:Section({
    Title  = "สปิน & กล่อง",
    Icon   = "gift",
    Side   = "Right",
    Opened = true,
})

secShop:Toggle({
    Title    = "หมุนสปินอัตโนมัติ",
    Tooltip  = "เมื่อมีสปินค้างอยู่หรือถึงรอบสปินฟรี จะหมุนวงลงวัตถุด้วยคำสั่งเดียวกับปุ่มหมุนของเกมให้เองต่อเนื่อง เว้นจังหวะ 3 วินาที/ครั้ง นับจำนวนสปินจากข้อมูลจริงของเซิร์ฟเวอร์ ถ้าไม่มีสปินจะรอเงียบ ๆ (ไม่ซื้อสปินเพิ่มเอง)",
    Default  = false,
    Flag     = "AutoSpin",
    Callback = function(on)
        Settings.AutoSpin = on
        if on then
            lastSpinAt = 0
        end
        Notify("หมุนสปิน", on and "เปิดหมุนสปินอัตโนมัติแล้ว" or "ปิดหมุนสปินอัตโนมัติแล้ว", on and "Success" or "Info", 3)
    end,
})

secShop:Toggle({
    Title    = "เปิดกล้องอวกาศอัตโนมัติ",
    Tooltip  = "กล้องอวกาศ = Lunar Chest ของเกม — เมื่อมีในคลังจะเปิดให้เองทีละชิ้นด้วยคำสั่งเดียวกับปุ่มเปิดของเกม เว้น 3 วินาที/ชิ้น ใช้เฉพาะที่มีอยู่จริง ไม่จ่ายเหรียญซื้อเพิ่ม (ตรวจจำนวนจากข้อมูลเซิร์ฟเวอร์)",
    Default  = false,
    Flag     = "AutoGold",
    Callback = function(on)
        Settings.AutoGold = on
        if on then
            lastGoldAt = 0
        end
        Notify("กล้องอวกาศ", on and "เปิดกล้องอวกาศอัตโนมัติแล้ว" or "ปิดกล้องอวกาศอัตโนมัติแล้ว", on and "Success" or "Info", 3)
    end,
})

secShop:Toggle({
    Title    = "เปิดกล่องปกติอัตโนมัติ",
    Tooltip  = "เมื่อมีกล่องปกติในคลังจะเปิดให้เองทีละกล่องด้วยคำสั่งเดียวกับปุ่มเปิดของเกม เว้น 3 วินาที/กล่อง ใช้เฉพาะกล่องที่มีอยู่จริง ไม่จ่ายเหรียญแทนถ้ากล่องหมด (ตรวจจำนวนจากข้อมูลเซิร์ฟเวอร์)",
    Default  = false,
    Flag     = "AutoCrate",
    Callback = function(on)
        Settings.AutoCrate = on
        if on then
            lastRollAt = 0
        end
        Notify("กล่องปกติ", on and "เปิดกล่องปกติอัตโนมัติแล้ว" or "ปิดกล่องปกติอัตโนมัติแล้ว", on and "Success" or "Info", 3)
    end,
})

local MiscTab = Window:Tab({
    Title    = "อื่น ๆ",
    Icon     = "gamepad-2",
    Id       = "misc",
})

local secVote = MiscTab:Section({
    Title  = "โหวตโหมด",
    Icon   = "rbxassetid://11874376205",
    Side   = "Left",
    Opened = true,
})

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

secVote:Dropdown({
    Title    = "โหมดที่จะโหวต",
    Values   = voteModes,
    Default  = "Classic",
    Flag     = "VoteMode",
    Callback = function(val)
        Settings.VoteMode = val
        local gs = getGameState()
        local open = (gs ~= nil and gs:GetAttribute("VoteOpen") == true) or workspace:GetAttribute("VoteOpen") == true
        if Settings.AutoVote and open and RewardNet and RewardNet:IsA("RemoteEvent") then
            pcall(function() RewardNet:FireServer("vote", pickOption(gs ~= nil and gs:GetAttribute("VoteOptions") or nil, val)) end)
            Notify("โหวตโหมด", "เปลี่ยนโหวตเป็น " .. tostring(val) .. " แล้ว", "Success", 3)
        end
    end,
})

secVote:Toggle({
    Title    = "โหวตโหมดอัตโนมัติ",
    Tooltip  = "เมื่อเกมเปิดหน้าต่างโหวตโหมด สคริปต์จะโหวตโหมดที่เลือกไว้ในดรอปดาวน์ให้ทันที และย้ำโหวตต่อเนื่องทุก ~1.2 วินาทีขณะหน้าต่างเปิดอยู่ (ปิดหน้าต่าง = หยุด) ถ้าโหมดที่เลือกไม่อยู่ในตัวเลือกที่เกมเปิดให้โหวตรอบนั้น จะโหวตตัวเลือกแรกที่เปิดให้แทนให้โหวตไม่หลุด ถ้าเปลี่ยนโหมดระหว่างหน้าต่างเปิดอยู่ โหวตรอบถัดไป (ไม่เกิน 1.2 วินาที) จะเป็นโหมดใหม่ทันที",
    Default  = false,
    Flag     = "AutoVote",
    Callback = function(on)
        Settings.AutoVote = on
        if on then
            lastVoteAt = 0
            Notify("โหวตโหมดอัตโนมัติ", "เปิดโหวตอัตโนมัติแล้ว", "Success", 3)
        else
            Notify("โหวตโหมดอัตโนมัติ", "ปิดโหวตอัตโนมัติแล้ว", "Info", 3)
        end
    end,
})

local secCodes = MiscTab:Section({
    Title  = "โค้ด",
    Icon   = "rbxassetid://79048882437181",
    Side   = "Right",
    Opened = true,
})

pcall(function()
    for _, d in ipairs(secCodes.Frame:GetDescendants()) do
        if d:IsA("ImageLabel") and d.Image == "rbxassetid://79048882437181" then
            d.ImageColor3 = Color3.new(1, 1, 1)
        end
    end
end)

secCodes:Toggle({
    Title    = "ใส่โค้ดอัตโนมัติ",
    Tooltip  = "สคริปต์จำโค้ดของเกมมาให้แล้ว 16 ตัว — เปิดสคริปต์ปุ๊บจะยิงโค้ดทุกตัวให้เกมเองอัตโนมัติเลย (เว้น 1.3 วินาที/โค้ด ตามจังหวะที่เกมยอม) ไม่ต้องพิมพ์/กดอะไรเลย พอยิงครบจะแจ้งเตือนครั้งเดียวว่า ใส่โค้ดแล้ว (ไม่มีแจ้งเตือนผลทีละโค้ด — โค้ดที่เคยใช้แล้วเกมจะปฏิเสธเงียบ ๆ) โค้ดที่ยิงแล้วจะไม่ยิงซ้ำในรอบสคริปต์เดียวกัน (หรือกดปุ่มใส่โค้ดทั้งหมดด้านล่างครั้งเดียวก็ได้ — ปุ่มทำงานแม้ปิดโหมดอัตโนมัติ)",
    Default  = true,
    Flag     = "AutoCodes",
    Callback = function(on)
        Settings.AutoCodes = on
        if on then
            enqueueCodes()
            if #codeQueue == 0 then
                Notify("โค้ด", "ใส่โค้ดแล้ว", "Info", 3)
            end
        else
            codeQueue = {}
            Notify("โค้ด", "ปิดโหมดอัตโนมัติแล้ว", "Info", 3)
        end
    end,
})

secCodes:Button({
    Title    = "ใส่โค้ดทั้งหมด (กดครั้งเดียว)",
    Icon     = "ticket",
    Variant  = "Soft",
    Callback = function()
        codeFired = {}
        enqueueCodes()
        if #codeQueue == 0 then
            Notify("โค้ด", "ใส่โค้ดแล้ว", "Info", 3)
        end
    end,
})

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

Notify("K_1 HUB", "โหลดสำเร็จ — กด RightShift เพื่อเปิดเมนู", "Success", 5)
