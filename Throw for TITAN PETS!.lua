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
end)

local Foods, SizeStages = nil, nil
local BaseUpgradesCfg, PullUpBarCfg = nil, nil
local GiantAuraMod, PlaytimeCfg, TrailsCfg = nil, nil, nil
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
end)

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
                notify(("🛍 Bought %s trail!"):format(trail.Name), 3)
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
                notify(("✨ Equipped %s trail"):format(t.Name), 3)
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
                notify(("🍔 Bought %s food!"):format(food.Name), 3)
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
            notify(("🍔 Equipped %s food"):format(best), 2)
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
            notify(("📐 Equipped size multiplier x%s (level %s)"):format(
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
            notify(("🎁 Claimed daily reward (day %s)!"):format(tostring(status.Day)), 3)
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
        notify(("👑 Equipped best title %s (size ×%s)"):format(tostring(info.Name), tostring(info.Multiplier)), 4)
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
                notify(("🎁 Claimed %d-minute playtime reward"):format(PlaytimeCfg.Tiers[tier].Minutes), 3)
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
        notify(("📖 Claimed Pet Index rewards (%d)"):format(count), 3)
    end
end

local lastBaseUpCheck, lastBarUpCheck = 0, 0
local baseUpRetryAt, barUpRetryAt = 0, 0

local function runUpgrade(levelName, remote, getNextCost, label)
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
        notify(("⬆️ %s upgraded to level %d"):format(label, levelValue.Value), 3)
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
    end, "Fence")
    if not ok then
        baseUpRetryAt = os.clock() + 20
        notify("⚠️ Server rejected the fence upgrade. Retrying in 20 s (you may need to stand near the upgrade sign)", 4)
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
    end, "Pull-Up Bar")
    if not ok then
        barUpRetryAt = os.clock() + 20
        notify("⚠️ Server rejected the pull-up bar upgrade. Retrying in 20 s (you may need to stand near the upgrade sign)", 4)
    end
end

local loopRunning = false

local function shouldRun()
    return Config.AutoCatch or Config.AutoPullUp or Config.AutoBuyTrails
        or Config.AutoBuyFood or Config.AutoEquipSize or Config.AutoDailyReward
        or Config.AutoUpgradeBase or Config.AutoUpgradePullUp or Config.AutoClaimIndex
        or Config.AutoEquipBest or Config.AutoEquipTitle or Config.AutoPlaytimeReward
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
            notify("💪 Left the pull-up bar", 2)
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
        return "Stopped", "TextMuted"
    elseif State.Phase == "PullUp" then
        return "💪 Pull-up training", "Warning"
    elseif State.Doing == "warping" then
        return "⚡ Warping to pad", "Accent"
    elseif State.Doing == "walking" then
        return "🚶 Walking", "Accent"
    elseif Config.AutoCatch then
        return "🎯 Catching animals", "Success"
    end
    return "⏳ Auto features running", "Accent"
end

local function buildUI(Library)
    local Window = Library:CreateWindow({
        GuiName   = "K_1_HUB",
        Title     = "K_1 HUB",
        Subtitle  = "MAP Throw for TITAN PETS!",
        Icon      = "crown",
        Folder    = "K_1_HUB",
        ToggleKey = "RightShift",
        Home      = false,
    })
    UILib = Library

    local farm = Window:Tab({ Title = "Farm", Icon = "swords", Id = "Farm" })

    local catchToggle, pullToggle

    local catchSec = farm:Section({ Title = "Catch", Icon = "crosshair", Side = "Left", Id = "farm/catch" })
    catchToggle = catchSec:Toggle({
        Title       = "Catch Animals",
        Description = "Catches animals automatically",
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
    })
    catchSec:Slider({
        Title       = "Catch Speed",
        Description = "Adjusts the delay between each catch",
        Min = 0.2, Max = 4, Step = 0.1,
        Default     = Config.ThrowDelay,
        Suffix      = " s",
        Callback    = function(value) Config.ThrowDelay = value end,
    })

    local pullSec = farm:Section({ Title = "Pull-Up", Icon = "trending-up", Side = "Left", Id = "farm/pullup" })
    pullToggle = pullSec:Toggle({
        Title       = "Pull-Up Bar",
        Description = "Trains on the pull-up bar automatically",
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
    })

    local statusSec = farm:Section({ Title = "Status", Icon = "activity", Side = "Right", Id = "farm/status" })
    local statusLabel = statusSec:Label({ Text = "Status", Color = "Text", Value = "Stopped", ValueColor = "TextMuted" })
    statusSec:Callout({
        Type = "Info",
        Text = "Press Right Shift to hide/show the menu. Catch Animals and Pull-Up Bar cannot run together.",
    })

    local shop = Window:Tab({ Title = "Shop", Icon = "gem", Id = "Shop" })

    local buySec = shop:Section({ Title = "Auto Buy", Icon = "gem", Side = "Left", Id = "shop/buy" })
    buySec:Toggle({
        Title       = "Buy Trails",
        Description = "Buys trails automatically when you have enough cash",
        Default     = Config.AutoBuyTrails,
        Callback    = function(on)
            Config.AutoBuyTrails = on
            lastBuyCheck = 0
            if on then
                notify("🛍 Auto Buy Trails on. Checking cash every " .. Config.BuyCheckInterval .. " s", 3)
            end
            applyMaster()
        end,
    })
    buySec:Toggle({
        Title       = "Buy Food",
        Description = "Buys food automatically when you have enough cash",
        Default     = Config.AutoBuyFood,
        Callback    = function(on)
            Config.AutoBuyFood = on
            lastFoodCheck = 0
            applyMaster()
        end,
    })

    local upSec = shop:Section({ Title = "Auto Upgrade", Icon = "trending-up", Side = "Left", Id = "shop/upgrade" })
    upSec:Toggle({
        Title       = "Upgrade Fence",
        Description = "Upgrades your fence automatically when you have enough cash",
        Default     = Config.AutoUpgradeBase,
        Callback    = function(on)
            Config.AutoUpgradeBase = on
            lastBaseUpCheck, baseUpRetryAt = 0, 0
            applyMaster()
        end,
    })
    upSec:Toggle({
        Title       = "Upgrade Pull-Up Bar",
        Description = "Upgrades the pull-up bar automatically when you have enough cash",
        Default     = Config.AutoUpgradePullUp,
        Callback    = function(on)
            Config.AutoUpgradePullUp = on
            lastBarUpCheck, barUpRetryAt = 0, 0
            applyMaster()
        end,
    })

    local rewardSec = shop:Section({ Title = "Titles & Playtime", Icon = "crown", Side = "Left", Id = "shop/reward" })
    rewardSec:Toggle({
        Title       = "Equip Best Title",
        Description = "Equips your highest unlocked title automatically",
        Default     = Config.AutoEquipTitle,
        Callback    = function(on)
            Config.AutoEquipTitle = on
            lastTitleCheck = 0
            applyMaster()
        end,
    })
    rewardSec:Toggle({
        Title       = "Claim Playtime Rewards",
        Description = "Claims playtime rewards automatically when they are ready",
        Default     = Config.AutoPlaytimeReward,
        Callback    = function(on)
            Config.AutoPlaytimeReward = on
            lastPlaytimeCheck = 0
            applyMaster()
        end,
    })

    local miscSec = shop:Section({ Title = "Other Automation", Icon = "gift", Side = "Right", Id = "shop/misc" })
    miscSec:Toggle({
        Title       = "Equip Size Multiplier",
        Description = "Equips the size multiplier automatically when you reach the level",
        Default     = Config.AutoEquipSize,
        Callback    = function(on)
            Config.AutoEquipSize = on
            lastSizeCheck = 0
            applyMaster()
        end,
    })
    miscSec:Toggle({
        Title       = "Equip Best Animals",
        Description = "Equips your best animals automatically",
        Default     = Config.AutoEquipBest,
        Callback    = function(on)
            Config.AutoEquipBest = on
            lastEquipBest = 0
            equipBestSig = nil
            applyMaster()
        end,
    })
    miscSec:Toggle({
        Title       = "Claim Pet Index Rewards",
        Description = "Claims Pet Index rewards automatically when they are complete",
        Default     = Config.AutoClaimIndex,
        Callback    = function(on)
            Config.AutoClaimIndex = on
            lastIndexCheck = 0
            applyMaster()
        end,
    })
    miscSec:Toggle({
        Title       = "Claim Daily Reward",
        Description = "Claims the daily reward automatically",
        Default     = Config.AutoDailyReward,
        Callback    = function(on)
            Config.AutoDailyReward = on
            lastDailyCheck = 0
            applyMaster()
        end,
    })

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
        stopAll()
    end)

    Library:Notify({
        Title    = "K_1 HUB",
        Content  = "Loaded! Press Right Shift to hide/show the menu.",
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
    notify("Failed to load OasisUI. Running without a window", 5)
end

if Config.AutoStart then
    Config.AutoCatch = true
end

startServices()

if Config.AutoCatch or Config.AutoPullUp then
    startMaster()
end
