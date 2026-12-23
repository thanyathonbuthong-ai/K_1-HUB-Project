local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local UI_URL = "https://raw.githubusercontent.com/thanyathonbuthong-ai/UI/refs/heads/main/UI%20KIM%20(1.0)"

local okLib, Library = pcall(function()
    return loadstring(game:HttpGet(UI_URL))()
end)
if not okLib or type(Library) ~= "table" then
    warn("[K_1 HUB] Could not load the UI: " .. tostring(Library))
    return
end

local alive = true
local enabled = false
local fast = true
local liftOn = false
local upgradeBar = false
local buyEgg = false
local equipBest = false
local autoX2 = false
local autoIndex = false
local autoAdvent = false
local autoTrail = false
local autoPet = false
local autoRebirth = false
local language = "th"
local lastPetCount = -1
local antiAfk = true
local dropDelay = 0

local lastPress = 0
local lastEnd = 0
local lastTeleport = 0
local carryStart = 0
local wasBusy = false
local wasCarrying = false
local ownDrop = false
local counted = false
local stopRequested = false
local failStreak = 0
local stubCalls = 0
local stubAtPress = 0

local Game = nil
local cachedState = nil
local nextTry = { bar = 0, egg = 0, trail = 0, equip = 0, index = 0, advent = 0, pet = 0, rebirth = 0 }
local nextZone = {}
local nextDoor = {}
local lastBubbleTry = 0

local localized = {}

local function tr(en, th)
    if language == "th" then
        return th
    end
    return en
end

local function paintText(entry)
    pcall(function()
        entry.object:SetTitle(tr(entry.en, entry.th))
        if entry.enDesc then
            entry.object:SetDescription(tr(entry.enDesc, entry.thDesc))
        end
    end)
end

local function localize(object, en, th, enDesc, thDesc)
    if object then
        local entry = { object = object, en = en, th = th, enDesc = enDesc, thDesc = thDesc }
        localized[#localized + 1] = entry
        paintText(entry)
    end
    return object
end

local function setLanguage(value)
    language = value == "English" and "en" or "th"
    for _, entry in ipairs(localized) do
        paintText(entry)
    end
end

local window = Library:CreateWindow({
    Title = "K_1 HUB",
    Subtitle = "MAP Drop An Egg To The Core",
    Icon = "sparkles",
    Folder = "K1HubDropEgg",
    GuiName = "K1HubDropEgg",
})

local farmTab = window:Tab({ Title = "Auto Farm", Icon = "zap", Id = "AutoFarm" })
local shopTab = window:Tab({ Title = "Auto Shop", Icon = "layout-grid", Id = "AutoShop" })
local rewardTab = window:Tab({ Title = "Rewards", Icon = "trophy", Id = "Rewards" })
local adventTab = window:Tab({ Title = "Advent", Icon = "gift", Id = "Advent" })
local settingsTab = window:Tab({ Title = "Script Settings", Icon = "settings", Id = "K1Settings" })

localize(farmTab, "Auto Farm", "ฟาร์มอัตโนมัติ")
localize(shopTab, "Auto Shop", "ร้านค้าอัตโนมัติ")
localize(rewardTab, "Rewards", "รางวัล")
localize(adventTab, "Advent", "แอดเวนต์")
localize(settingsTab, "Script Settings", "ตั้งค่า")

local function section(tab, en, th, icon, side, id)
    return localize(tab:Section({ Title = en, Icon = icon, Side = side, Id = id }), en, th)
end

local dropSection = section(farmTab, "Auto Drop Egg", "ทิ้งไข่อัตโนมัติ", "play", "Left", "farm/drop")
local liftSection = section(farmTab, "Auto Lift", "ออกกำลังกายอัตโนมัติ", "activity", "Left", "farm/lift")
local petSection = section(farmTab, "Pets", "สัตว์เลี้ยง", "star", "Right", "farm/pets")

local rebirthSection = section(farmTab, "Rebirth", "การเกิดใหม่", "sparkles", "Right", "farm/rebirth")

local barSection = section(shopTab, "Bar", "บาร์", "zap", "Left", "shop/bar")
local eggSection = section(shopTab, "Eggs", "ไข่", "play", "Left", "shop/egg")
local trailSection = section(shopTab, "Trail", "เส้นทาง", "star", "Right", "shop/trail")

local indexSection = section(rewardTab, "Index", "ดัชนี", "trophy", "Left", "reward/index")
local adventSection = section(adventTab, "Advent Calendar", "ปฏิทินแอดเวนต์", "gift", "Left", "advent/calendar")

local languageSection = section(settingsTab, "Language", "ภาษา", "info", "Left", "k1settings/language")
local miscSection = section(settingsTab, "Anti AFK", "ป้องกัน AFK", "shield", "Right", "k1settings/antiafk")

local autoToggle

local function holdAuto(on)
    if not Game then
        return
    end
    pcall(function()
        Game.Panels.autoOn = on
    end)
end

local function refreshGameAuto()
    if not Game then
        return
    end
    pcall(function()
        local hud = Game.Panels.hud
        if hud and hud.refreshAuto then
            hud.refreshAuto()
        end
    end)
end

local hooks = { active = false }

local function meterStub()
    return 0.97 + math.random() * 0.03
end

local function playStub()
    stubCalls = stubCalls + 1
end

local function applyHooks()
    local want = Game ~= nil and enabled and fast
    if want == hooks.active then
        return
    end
    if want then
        local ok = pcall(function()
            hooks.meter = Game.Panels.meter
            hooks.play = Game.Cutscene.play
            Game.Panels.meter = meterStub
            Game.Cutscene.play = playStub
        end)
        hooks.active = ok
        if not ok then
            Library:Notify({
                Title = "Auto Drop Egg",
                Content = tr("No Delay Mode could not be enabled. Using the normal animation instead.", "เปิดโหมดไม่มีดีเลย์ไม่ได้ จะใช้แอนิเมชันปกติแทน"),
                Type = "Warning",
                Duration = 5,
            })
        end
    else
        pcall(function()
            if Game.Panels.meter == meterStub then
                Game.Panels.meter = hooks.meter
            end
            if Game.Cutscene.play == playStub then
                Game.Cutscene.play = hooks.play
            end
        end)
        hooks.active = false
    end
end

local function setEnabled(on)
    on = on and true or false
    if on == enabled then
        return
    end
    enabled = on
    if on then
        lastEnd = 0
        lastPress = 0
        failStreak = 0
        holdAuto(true)
        applyHooks()
        Library:Notify({ Title = tr("Auto Drop Egg", "ทิ้งไข่อัตโนมัติ"), Content = tr("ON", "เปิด"), Type = "Success", Duration = 2 })
    else
        applyHooks()
        holdAuto(false)
        refreshGameAuto()
        Library:Notify({ Title = tr("Auto Drop Egg", "ทิ้งไข่อัตโนมัติ"), Content = tr("OFF", "ปิด"), Type = "Info", Duration = 2 })
    end
end

autoToggle = dropSection:Toggle({
    Title = "Auto Drop Egg",
    Description = "Throws your egg again and again with a PERFECT meter.",
    Flag = "K1_AutoDropEgg",
    Default = false,
    Callback = function(value)
        setEnabled(value)
    end,
})
localize(autoToggle, "Auto Drop Egg", "ทิ้งไข่อัตโนมัติ",
    "Throws your egg again and again with a PERFECT meter.",
    "ทิ้งไข่ซ้ำเรื่อย ๆ โดยได้เกจ PERFECT")

localize(dropSection:Toggle({
    Title = "No Delay Mode",
    Description = "Skips the meter and the animation so drops run back to back.",
    Flag = "K1_NoDelay",
    Default = true,
    Callback = function(value)
        fast = value and true or false
        applyHooks()
    end,
}), "No Delay Mode", "โหมดไม่มีดีเลย์",
    "Skips the meter and the animation so drops run back to back.",
    "ข้ามเกจและแอนิเมชัน ทิ้งต่อเนื่องได้ทันที")

localize(dropSection:Slider({
    Title = "Delay Between Drops",
    Flag = "K1_DropDelay",
    Min = 0,
    Max = 10,
    Step = 0.5,
    Suffix = " s",
    Default = 0,
    Callback = function(value)
        dropDelay = tonumber(value) or 0
    end,
}), "Delay Between Drops", "ดีเลย์ระหว่างการทิ้ง")

localize(liftSection:Toggle({
    Title = "Auto Lift",
    Description = "Stands on your lift mat so the game lifts for you. With Auto Drop on, the delay above is the lifting time.",
    Flag = "K1_AutoLift",
    Default = false,
    Callback = function(value)
        liftOn = value and true or false
        Library:Notify({
            Title = tr("Auto Lift", "ออกกำลังกายอัตโนมัติ"),
            Content = liftOn and tr("ON", "เปิด") or tr("OFF", "ปิด"),
            Type = liftOn and "Success" or "Info",
            Duration = 2,
        })
    end,
}), "Auto Lift", "ออกกำลังกายอัตโนมัติ",
    "Stands on your lift mat so the game lifts for you. With Auto Drop on, the delay above is the lifting time.",
    "ยืนบนแผ่นยกให้เกมยกเอง ถ้าเปิดทิ้งไข่ด้วย ค่าดีเลย์คือเวลาที่ใช้ยก")

localize(liftSection:Toggle({
    Title = "Auto x2 Boost",
    Description = "Taps the x2 bubble that pops up while you lift.",
    Flag = "K1_AutoX2",
    Default = false,
    Callback = function(value)
        autoX2 = value and true or false
    end,
}), "Auto x2 Boost", "กด x2 อัตโนมัติ",
    "Taps the x2 bubble that pops up while you lift.",
    "กดฟอง x2 ที่เด้งขึ้นมาตอนยก")

localize(indexSection:Toggle({
    Title = "Auto Claim Index Rewards",
    Description = "Claims the gift of every zone whose index is complete.",
    Flag = "K1_AutoClaimIndex",
    Default = false,
    Callback = function(value)
        autoIndex = value and true or false
        nextTry.index = 0
        nextZone = {}
    end,
}), "Auto Claim Index Rewards", "รับรางวัลดัชนีอัตโนมัติ",
    "Claims the gift of every zone whose index is complete.",
    "รับของขวัญของทุกโซนที่เก็บดัชนีครบแล้ว")


localize(miscSection:Toggle({
    Title = "Anti AFK",
    Description = "Stops the game from kicking you for being idle.",
    Flag = "K1_AntiAfk",
    Default = true,
    Callback = function(value)
        antiAfk = value and true or false
    end,
}), "Anti AFK", "ป้องกัน AFK",
    "Stops the game from kicking you for being idle.",
    "กันไม่ให้เกมเตะออกตอนไม่ได้ขยับ")

localize(barSection:Toggle({
    Title = "Auto Upgrade Bar",
    Description = "Buys the next lifting bar as soon as you can afford it.",
    Flag = "K1_AutoUpgradeBar",
    Default = false,
    Callback = function(value)
        upgradeBar = value and true or false
        nextTry.bar = 0
    end,
}), "Auto Upgrade Bar", "อัปเกรดบาร์อัตโนมัติ",
    "Buys the next lifting bar as soon as you can afford it.",
    "ซื้อบาร์อันถัดไปทันทีที่เงินพอ")

localize(eggSection:Toggle({
    Title = "Auto Buy Egg",
    Description = "Buys the next egg as soon as you can afford it.",
    Flag = "K1_AutoBuyEgg",
    Default = false,
    Callback = function(value)
        buyEgg = value and true or false
        nextTry.egg = 0
    end,
}), "Auto Buy Egg", "ซื้อไข่อัตโนมัติ",
    "Buys the next egg as soon as you can afford it.",
    "ซื้อไข่ใบถัดไปทันทีที่เงินพอ")

localize(eggSection:Toggle({
    Title = "Equip Best Egg",
    Description = "Equips your best limited egg when it is better than your current egg.",
    Flag = "K1_EquipBestEgg",
    Default = false,
    Callback = function(value)
        equipBest = value and true or false
        nextTry.equip = 0
    end,
}), "Equip Best Egg", "สวมไข่ที่ดีที่สุด",
    "Equips your best limited egg when it is better than your current egg.",
    "สวมไข่ลิมิเต็ดที่ดีที่สุดเมื่อดีกว่าไข่ปัจจุบัน")

localize(adventSection:Toggle({
    Title = "Auto Claim Advent",
    Description = "Opens today's door. With the Golden Advent pass it opens every golden door too.",
    Flag = "K1_AutoClaimAdvent",
    Default = false,
    Callback = function(value)
        autoAdvent = value and true or false
        nextTry.advent = 0
        nextDoor = {}
    end,
}), "Auto Claim Advent", "รับรางวัลแอดเวนต์อัตโนมัติ",
    "Opens today's door. With the Golden Advent pass it opens every golden door too.",
    "เปิดช่องของวันนี้ ถ้ามีพาส Golden Advent จะเปิดช่องทองทั้งหมดด้วย")


localize(trailSection:Toggle({
    Title = "Auto Buy Trail",
    Description = "Buys the next trail as soon as you can afford it. The new trail is put on right away.",
    Flag = "K1_AutoTrail",
    Default = false,
    Callback = function(value)
        autoTrail = value and true or false
        nextTry.trail = 0
    end,
}), "Auto Buy Trail", "ซื้อเส้นทางอัตโนมัติ",
    "Buys the next trail as soon as you can afford it. The new trail is put on right away.",
    "ซื้อเส้นทางขั้นถัดไปเมื่อเงินพอ และสวมให้ทันที")


localize(petSection:Toggle({
    Title = "Auto Equip Best Pets",
    Description = "Uses the game's Equip Best button for your pets.",
    Flag = "K1_AutoEquipPet",
    Default = false,
    Callback = function(value)
        autoPet = value and true or false
        nextTry.pet = 0
        lastPetCount = -1
    end,
}), "Auto Equip Best Pets", "สวมสัตว์ที่ดีที่สุดอัตโนมัติ",
    "Uses the game's Equip Best button for your pets.",
    "กด Equip Best ของเกมให้สัตว์เลี้ยงอัตโนมัติ")

localize(rebirthSection:Toggle({
    Title = "Auto Rebirth",
    Description = "Rebirths as soon as you have enough cash. Resets cash, power and bar.",
    Flag = "K1_AutoRebirth",
    Default = false,
    Callback = function(value)
        autoRebirth = value and true or false
        nextTry.rebirth = 0
    end,
}), "Auto Rebirth", "เกิดใหม่อัตโนมัติ",
    "Rebirths as soon as you have enough cash. Resets cash, power and bar.",
    "เกิดใหม่ทันทีที่เงินพอ (รีเซ็ตเงินสด พลัง และแท่งยกน้ำหนัก)")

localize(languageSection:Dropdown({
    Title = "Language",
    Values = { "ไทย", "English" },
    Default = "ไทย",
    Flag = "K1_Language",
    Callback = function(value)
        setLanguage(value)
    end,
}), "Language", "ภาษา")

local idleConnection = LocalPlayer.Idled:Connect(function()
    if antiAfk then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end)

local heartbeatConnection = RunService.Heartbeat:Connect(function()
    if enabled and Game then
        Game.Panels.autoOn = true
    end
end)

local function loadGame()
    local scripts = LocalPlayer:WaitForChild("PlayerScripts", 30)
    local client = scripts and scripts:WaitForChild("Client", 60)
    if not client then
        return nil
    end
    local ok, modules = pcall(function()
        return {
            Panels = require(client:WaitForChild("Panels", 30)),
            Cutscene = require(client:WaitForChild("Cutscene", 30)),
            World = require(client:WaitForChild("World", 30)),
        }
    end)
    if not ok or type(modules) ~= "table" then
        return nil
    end
    pcall(function()
        local remotes = ReplicatedStorage:WaitForChild("Remotes", 20)
        modules.Action = remotes and remotes:WaitForChild("Action", 20)
        local shared = ReplicatedStorage:WaitForChild("Shared", 20)
        local configModule = shared and shared:WaitForChild("Config", 20)
        modules.Config = configModule and require(configModule)
    end)
    local waited = 0
    while alive and waited < 90 do
        local hud = modules.Panels.hud
        if hud and hud.drop and hud.drop.press and hud.gui then
            return modules
        end
        task.wait(0.5)
        waited = waited + 0.5
    end
    return nil
end

local function findState()
    if cachedState then
        return cachedState
    end
    if not Game then
        return nil
    end
    local init = Game.Panels.init
    local candidates = {}
    if debug and debug.getupvalues then
        local ok, ups = pcall(debug.getupvalues, init)
        if ok and type(ups) == "table" then
            for _, value in pairs(ups) do
                candidates[#candidates + 1] = value
            end
        end
    end
    if debug and debug.getupvalue then
        for index = 1, 3 do
            local ok, first, second = pcall(debug.getupvalue, init, index)
            if ok then
                candidates[#candidates + 1] = first
                candidates[#candidates + 1] = second
            end
        end
    end
    for _, value in ipairs(candidates) do
        if type(value) == "table" and (rawget(value, "cash") ~= nil or rawget(value, "bar") ~= nil) then
            cachedState = value
            return value
        end
    end
    return nil
end

local function isBusy()
    if Game.Cutscene.playing then
        return true
    end
    local hud = Game.Panels.hud
    if hud and hud.gui and not hud.gui.Enabled then
        return true
    end
    return false
end

local function characterReady()
    local character = LocalPlayer.Character
    if not character then
        return false
    end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then
        return false
    end
    if humanoid.FloorMaterial == Enum.Material.Air then
        return false
    end
    return true
end

local function getMat()
    local plotName = LocalPlayer:GetAttribute("Plot")
    local plots = workspace:FindFirstChild("Plots")
    local plot = plotName and plots and plots:FindFirstChild(plotName)
    local station = plot and plot:FindFirstChild("BarStation")
    return station and station:FindFirstChild("Mat")
end

local function onMat(mat, root)
    local rel = mat.CFrame:PointToObjectSpace(root.Position)
    return math.abs(rel.X) < mat.Size.X / 2 + 0.3
        and math.abs(rel.Z) < mat.Size.Z / 2 + 0.3
        and math.abs(rel.Y) < 8
end

local function ensureOnMat(now)
    local mat = getMat()
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not mat or not root then
        return false
    end
    if onMat(mat, root) then
        return true
    end
    if now - lastTeleport < 0.75 then
        return false
    end
    lastTeleport = now
    character:PivotTo(CFrame.new(mat.Position + Vector3.new(0, mat.Size.Y / 2 + 3, 0)) * root.CFrame.Rotation)
    root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    return false
end

local function step()
    local now = os.clock()
    local busy = isBusy()
    local carrying = Game.World.carrying()

    if busy and not wasBusy then
        ownDrop = now - lastPress < 8
        counted = false
        if ownDrop and not hooks.active then
            local original = Game.Cutscene.onStopAuto
            if type(original) == "function" then
                Game.Cutscene.onStopAuto = function(...)
                    stopRequested = true
                    return original(...)
                end
            end
        end
    elseif wasBusy and not busy then
        lastEnd = now
        if ownDrop then
            if counted or stubCalls > stubAtPress then
                failStreak = 0
            else
                failStreak = failStreak + 1
            end
        end
        ownDrop = false
    end
    wasBusy = busy

    if carrying and not wasCarrying then
        carryStart = now
    end
    wasCarrying = carrying

    if busy and ownDrop and not counted and not hooks.active and Game.Cutscene.playing then
        counted = true
    end

    if stopRequested then
        stopRequested = false
        if enabled then
            autoToggle:Set(false)
        end
        return
    end

    if not enabled and not liftOn then
        return
    end

    if busy then
        return
    end

    if not characterReady() then
        return
    end

    if carrying then
        if hooks.active and now - carryStart >= 0.4 then
            pcall(Game.World.place)
        end
        return
    end

    if Game.Panels.anyWindowOpen() then
        return
    end

    if enabled then
        local gap = math.max(dropDelay, math.min(failStreak * 0.15, 2))
        if now - lastEnd >= gap and now - lastPress >= 0.2 then
            lastPress = now
            stubAtPress = stubCalls
            Game.Panels.autoOn = true
            Game.Panels.hud.drop.press()
            return
        end
    end

    if liftOn then
        ensureOnMat(now)
        return
    end

end

local function invoke(...)
    local args = { ... }
    local ok, result, message = pcall(function()
        return Game.Action:InvokeServer(table.unpack(args))
    end)
    if not ok then
        return false, tostring(result)
    end
    return result ~= nil and result ~= false, message
end

local function costOf(list, index)
    local item = list and list[index]
    return item and item.cost or nil
end

local shopKinds = {
    bar = { action = "buyBar", list = "Bars", field = "bar", base = 1, name = "Bar" },
    egg = { action = "buyEgg", list = "Eggs", field = "egg", base = 1, name = "Egg" },
    trail = { action = "buyTrail", list = "Trails", field = "trail", base = 0, name = "Trail" },
}
local shopOrder = { "bar", "egg", "trail" }

local function buyOne(kind, state, now)
    local info = shopKinds[kind]
    local ok = invoke(info.action)
    if ok then
        nextTry[kind] = now + 0.3
    else
        nextTry[kind] = now + (state and 3 or 2)
    end
end

local function equipBestEgg(state, now)
    local config = Game.Config
    if not (config and config.LIMITED and config.Eggs) then
        return
    end
    local limited = state.limited or {}
    local equipped = (state.equip or {}).egg
    local normal = config.Eggs[state.egg or 1]
    local normalLuck = normal and normal.luck or 1
    local bestKey = nil
    local bestLuck = 0
    for key, info in pairs(config.LIMITED) do
        local have = tonumber(limited[key]) or 0
        if have > 0 and info.luck > bestLuck then
            bestKey = key
            bestLuck = info.luck
        end
    end
    local want = nil
    if bestKey and bestLuck > normalLuck then
        want = bestKey
    end
    if want then
        if equipped ~= want then
            invoke("equip", { slot = "egg", key = want })
            nextTry.equip = now + 2
        end
    elseif equipped and config.LIMITED[equipped] and config.LIMITED[equipped].luck < normalLuck then
        invoke("equip", { slot = "egg", key = equipped })
        nextTry.equip = now + 2
    end
end

local function claimIndexRewards(state, now)
    local config = Game.Config
    local byZone = config and config.SpeciesByZone
    if not byZone then
        return
    end
    local zones = config.Zones and #config.Zones or 0
    local found = state.index or {}
    local claimed = state.indexClaimed or {}
    for zone = 1, zones do
        local species = byZone[zone]
        if species and #species > 0 and not claimed[tostring(zone)] and now >= (nextZone[zone] or 0) then
            local complete = true
            for _, entry in ipairs(species) do
                if not found[entry.name] then
                    complete = false
                    break
                end
            end
            if complete then
                local ok = invoke("claimIndex", zone)
                nextZone[zone] = now + (ok and 5 or 15)
            end
        end
    end
end

local function readAdvent()
    local ok, _, info = pcall(function()
        return Game.Action:InvokeServer("adventInfo")
    end)
    if ok and type(info) == "table" and type(info.opened) == "table" then
        return info
    end
    return nil
end

local function nextAdventDoor(info, now)
    local day = tonumber(info.day) or 0
    if day <= 0 then
        return nil
    end
    if not table.find(info.opened, day) and now >= (nextDoor["advent" .. day] or 0) then
        return "advent", day
    end
    if info.golden then
        local gold = info.gold or {}
        for door = 1, math.min(day, 25) do
            if not table.find(gold, door) and now >= (nextDoor["adventGold" .. door] or 0) then
                return "adventGold", door
            end
        end
    end
    return nil
end

local function adventStep(now)
    local info = readAdvent()
    if not info then
        nextTry.advent = now + 10
        return
    end
    local action, door = nextAdventDoor(info, now)
    if not action then
        nextTry.advent = now + 30
        local day = tonumber(info.day) or 0
        return
    end
    local ok = invoke(action, door)
    if ok then
        nextTry.advent = now + 3
    else
        nextDoor[action .. door] = now + 30
        nextTry.advent = now + 3
    end
end

local function petStep(state, now)
    local count = state and state.pets and #state.pets or nil
    if count == 0 then
        lastPetCount = 0
        return
    end
    if now < nextTry.pet and count == lastPetCount then
        return
    end
    lastPetCount = count
    nextTry.pet = now + 10
    invoke("equipBest")
end

local function rebirthStep(state, now)
    local config = Game.Config
    if not (config and config.rebirthCost) then
        return false
    end
    local done = state.rebirths or 0
    if (tonumber(state.cash) or 0) < config.rebirthCost(done) then
        return false
    end
    if not invoke("rebirth") then
        nextTry.rebirth = now + 5
        return false
    end
    nextTry.rebirth = now + 5
    nextTry.bar = now + 1
    nextTry.egg = now + 1
    nextTry.trail = now + 1
    Library:Notify({
        Title = tr("Auto Rebirth", "เกิดใหม่อัตโนมัติ"),
        Content = tr("Rebirth #", "เกิดใหม่ครั้งที่ ") .. (done + 1),
        Type = "Success",
        Duration = 4,
    })
    return true
end

local function shopStep()
    local now = os.clock()
    local state = findState()
    local config = Game.Config

    if not Game.Action then
        return
    end

    if autoRebirth and state and now >= nextTry.rebirth and rebirthStep(state, now) then
        return
    end

    local want = {
        bar = upgradeBar and now >= nextTry.bar,
        egg = buyEgg and now >= nextTry.egg,
        trail = autoTrail and now >= nextTry.trail,
    }

    if state and config then
        local cash = tonumber(state.cash) or 0
        local enabledKinds = { bar = upgradeBar, egg = buyEgg, trail = autoTrail }
        local cheapest, cheapestCost = nil, nil
        for _, kind in ipairs(shopOrder) do
            if enabledKinds[kind] then
                local info = shopKinds[kind]
                local cost = costOf(config[info.list], (state[info.field] or info.base) + 1)
                if cost and (not cheapestCost or cost < cheapestCost) then
                    cheapest, cheapestCost = kind, cost
                end
            end
        end
        for _, kind in ipairs(shopOrder) do
            want[kind] = want[kind] and kind == cheapest and cash >= cheapestCost
        end
    end

    for _, kind in ipairs(shopOrder) do
        if want[kind] then
            buyOne(kind, state, now)
        end
    end

    if equipBest and state and now >= nextTry.equip then
        equipBestEgg(state, now)
    end

    if autoIndex and state and now >= nextTry.index then
        nextTry.index = now + 2
        claimIndexRewards(state, now)
    end

    if autoPet then
        petStep(state, now)
    end

    if autoAdvent and now >= nextTry.advent then
        adventStep(now)
    end
end

local function clickButton(face)
    if firesignal then
        local ok = pcall(firesignal, face.Activated)
        if ok then
            return true
        end
    end
    if getconnections then
        local ok = pcall(function()
            for _, connection in ipairs(getconnections(face.Activated)) do
                connection:Fire()
            end
        end)
        if ok then
            return true
        end
    end
    return false
end

local function bubbleStep()
    local now = os.clock()
    local hud = Game.Panels.hud
    local gui = hud and hud.gui
    local bubble = gui and gui:FindFirstChild("LiftBubble")
    if not bubble or bubble:GetAttribute("Popped") then
        return
    end
    if now - lastBubbleTry < 0.5 then
        return
    end
    lastBubbleTry = now
    local face = bubble:FindFirstChild("Face")
    if face and clickButton(face) then
        return
    end
    if Game.Action then
        invoke("liftBubble")
    end
end

task.spawn(function()
    Game = loadGame()
    if not Game then
        Library:Notify({
            Title = "Auto Drop Egg",
            Content = tr("Could not find the game's client scripts. Rejoin and run the script again.", "หาสคริปต์ของเกมไม่เจอ ให้เข้าเกมใหม่แล้วรันสคริปต์อีกครั้ง"),
            Type = "Error",
            Duration = 6,
        })
        return
    end
    if enabled then
        holdAuto(true)
    end
    applyHooks()

    task.spawn(function()
        while alive do
            local ok, err = pcall(shopStep)
            if not ok then
                warn("[K_1 HUB] shop: " .. tostring(err))
                task.wait(2)
            end
            task.wait(0.4)
        end
    end)

    task.spawn(function()
        while alive do
            if autoX2 then
                local ok, err = pcall(bubbleStep)
                if not ok then
                    warn("[K_1 HUB] x2: " .. tostring(err))
                    task.wait(2)
                end
            end
            task.wait(0.2)
        end
    end)

    while alive do
        local ok, err = pcall(step)
        if not ok then
            warn("[K_1 HUB] " .. tostring(err))
            task.wait(1)
        end
        task.wait()
    end
end)

Library:OnUnload(function()
    alive = false
    enabled = false
    liftOn = false
    upgradeBar = false
    buyEgg = false
    equipBest = false
    autoX2 = false
    autoIndex = false
    autoAdvent = false
    autoTrail = false
    autoPet = false
    autoRebirth = false
    applyHooks()
    idleConnection:Disconnect()
    heartbeatConnection:Disconnect()
    holdAuto(false)
    refreshGameAuto()
end)

Library:Notify({
    Title = "K_1 HUB",
    Content = tr("Drop Egg loaded. Press RightShift to open or close the menu.", "โหลดสคริปต์แล้ว กด RightShift หรือปุ่มเมนูเพื่อเปิด/ปิด"),
    Type = "Success",
    Duration = 4,
})
