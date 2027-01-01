local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/thanyathonbuthong-ai/UI/refs/heads/main/UI%20KIM%20(1.0)"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local WILD_TAG = "RaceABaddieWild"
local language = "English"
local function L(th, en)
    return language == "English" and en or th
end
local auto = { on = false, phase = nil, interval = 60 }

local lockOn, lockDistance = false, 10
local rival, startZ

local function findRival()
    if (LocalPlayer:GetAttribute("RacingBaddie") or "") == "" then return nil end
    for _, model in game:GetService("CollectionService"):GetTagged(WILD_TAG) do
        if model:GetAttribute("RacerUserId") == LocalPlayer.UserId then
            return model
        end
    end
    return nil
end

local function lockStep()
    if not (lockOn or auto.on) then return end
    local target = findRival()
    local targetRoot = target and (target:FindFirstChild("HumanoidRootPart") or target.PrimaryPart)
    if not targetRoot then
        rival, startZ = nil, nil
        return
    end
    if rival ~= target then
        rival, startZ = target, targetRoot.Position.Z
    end
    if targetRoot.Position.Z - startZ < 1 then return end

    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then return end

    local goal = Vector3.new(targetRoot.Position.X, root.Position.Y, targetRoot.Position.Z + lockDistance)
    root.CFrame = CFrame.new(goal) * root.CFrame.Rotation
    root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
end

local connection = RunService.Heartbeat:Connect(lockStep)

local Window = Library:CreateWindow({
    Title = "K_1 HUB",
    Subtitle = "MAP RACE A BADDIE",
    Icon = "rbxthumb://type=Asset&id=14969425348&w=150&h=150",
    Folder = "K_1 HUB",
    GuiName = "K1Hub",
})

local RaceTab = Window:Tab({ Title = "ฟาร์ม", Icon = "flag" })
local LockSection = RaceTab:Section({ Title = "วิ่งแข่ง" })

LockSection:Toggle({
    Title = "วิ่งแข่ง(ล็อกข้างหน้า)",
    Flag = "LockEnabled",
    Default = false,
    Keybind = { Key = Enum.KeyCode.V },
    Callback = function(on) lockOn = on end,
})

LockSection:Slider({
    Title = "ระยะห่างด้านหน้า (studs)",
    Flag = "LockDistance",
    Min = 1,
    Max = 200,
    Default = lockDistance,
    Step = 1,
    Input = true,
    Callback = function(value) lockDistance = value end,
})

local CollectionService = game:GetService("CollectionService")
local RED = Color3.fromRGB(255, 60, 60)

local GREEN = Color3.fromRGB(60, 255, 100)

local showLose, showWin, espDistance = false, false, 5000
local espItems = {}

local espFolder = Instance.new("Folder")
espFolder.Name = "K1HubESP"
espFolder.Parent = (gethui and gethui()) or LocalPlayer:WaitForChild("PlayerGui")

local function compact(n)
    local units = { "", "K", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No", "Dc" }
    local i = 1
    while n >= 1000 and i < #units do
        n, i = n / 1000, i + 1
    end
    return (string.format("%.1f", n):gsub("%.0$", "")) .. units[i]
end

local function removeEsp(model)
    local item = espItems[model]
    if not item then return end
    item.gui:Destroy()
    item.highlight:Destroy()
    espItems[model] = nil
end

local function clearEsp()
    for model in espItems do removeEsp(model) end
end

local function createEsp(model, part)
    local gui = Instance.new("BillboardGui")
    gui.Size = UDim2.fromOffset(220, 48)
    gui.StudsOffsetWorldSpace = Vector3.new(0, 6, 0)
    gui.AlwaysOnTop = true
    gui.ResetOnSpawn = false
    gui.Adornee = part
    gui.Parent = espFolder

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.TextColor3 = RED
    label.TextStrokeTransparency = 0
    label.Parent = gui

    local highlight = Instance.new("Highlight")
    highlight.FillColor = RED
    highlight.FillTransparency = 0.6
    highlight.OutlineColor = RED
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Adornee = model
    highlight.Enabled = false
    highlight.Parent = espFolder

    local item = { gui = gui, label = label, highlight = highlight }
    espItems[model] = item
    return item
end

local function updateEsp()
    local mySpeed = LocalPlayer:GetAttribute("Speed") or 0
    local origin = workspace.CurrentCamera.CFrame.Position
    local seen, list = {}, {}

    for _, model in CollectionService:GetTagged(WILD_TAG) do
        local theirSpeed = model:GetAttribute("Speed")
        local part = model:IsA("Model") and model:IsDescendantOf(workspace)
            and (model:FindFirstChild("Head") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true))
        local canWin = theirSpeed and mySpeed > theirSpeed
        local wanted
        if canWin then wanted = showWin else wanted = showLose end
        if part and theirSpeed and wanted then
            local distance = (part.Position - origin).Magnitude
            if distance <= espDistance then
                seen[model] = true
                local item = espItems[model]
                if item and item.gui.Adornee ~= part then item.gui.Adornee = part end
                item = item or createEsp(model, part)
                local name = model:GetAttribute("DisplayName") or model.Name
                local color = canWin and GREEN or RED
                item.label.TextColor3 = color
                item.highlight.FillColor = color
                item.highlight.OutlineColor = color
                item.label.Text = string.format("%s: %s\nSpeed %s / " .. L("เรามี", "you") .. " %s  [%d studs]",
                    canWin and L("✔ สู้ได้", "✔ Can beat") or L("⚠ สู้ไม่ได้", "⚠ Too strong"), name, compact(theirSpeed), compact(mySpeed), distance)
                table.insert(list, { item = item, distance = distance })
            end
        end
    end

    for model in espItems do
        if not seen[model] then removeEsp(model) end
    end

    table.sort(list, function(a, b) return a.distance < b.distance end)
    for index, entry in list do
        entry.item.highlight.Enabled = index <= 25
    end
end

local espThread = task.spawn(function()
    while true do
        if showLose or showWin then
            local ok, err = pcall(updateEsp)
            if not ok then warn("[K_1 HUB ESP]", err) end
        end
        task.wait(0.25)
    end
end)

local EspTab = Window:Tab({ Title = "ESP", Icon = "eye" })
local EspSection = EspTab:Section({ Title = "ESP Baddie" })

EspSection:Toggle({
    Title = "ESP Baddie ที่สู้ไม่ได้",
    Flag = "EspEnabled",
    Default = false,
    Callback = function(on)
        showLose = on
        clearEsp()
    end,
})

EspSection:Toggle({
    Title = "ESP Baddie ที่สู้ได้",
    Flag = "EspWinEnabled",
    Default = false,
    Callback = function(on)
        showWin = on
        clearEsp()
    end,
})

EspSection:Slider({
    Title = "ระยะมองเห็น (studs)",
    Flag = "EspDistance",
    Min = 100,
    Max = 20000,
    Default = espDistance,
    Step = 100,
    Input = true,
    Callback = function(value) espDistance = value end,
})

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local function getRemote(name)
    local root = ReplicatedStorage:FindFirstChild("RaceABaddie")
    local remotes = root and root:FindFirstChild("Remotes")
    return remotes and remotes:FindFirstChild(name)
end

local function send(name, ...)
    local remote = getRemote(name)
    if not remote then return warn("[Rewards] ไม่พบ remote: " .. name) end
    if remote:IsA("RemoteFunction") then
        remote:InvokeServer(...)
    else
        remote:FireServer(...)
    end
end

local function attr(name)
    return LocalPlayer:GetAttribute(name)
end

local function toSet(text)
    local set = {}
    for key in string.gmatch(text or "", "[^,]+") do set[key] = true end
    return set
end

local milestones
local function getMilestones()
    if milestones then return milestones end
    local root = ReplicatedStorage:FindFirstChild("RaceABaddie")
    local module = root and root:FindFirstChild("IndexMilestones")
    if module then milestones = require(module) end
    return milestones
end

local PLAY_MINUTES = { 1, 3, 6, 10, 15, 20, 30, 45, 60 }

local rewards = {
    {
        section = "รางวัล INDEX", title = "รับรางวัล INDEX อัตโนมัติ", flag = "AutoIndex",
        run = function()
            local claimed = toSet(attr("IndexClaimed"))
            for key in toSet(attr("IndexFound")) do
                if not claimed[key] then
                    send("IndexClaim", "All")
                    return
                end
            end
        end,
    },
    {
        section = "รางวัล COLLECTION REWARDS", title = "รับรางวัล COLLECTION REWARDS อัตโนมัติ", flag = "AutoCollection",
        run = function()
            local module = getMilestones()
            if not module then return end
            local count = module.collected(attr("IndexFound"))
            local claimed = toSet(attr("IndexRewards"))
            for _, reward in module.collection() do
                if reward.at <= count and not claimed[reward.id] then
                    send("IndexReward", reward.id)
                    task.wait(0.5)
                end
            end
        end,
    },
    {
        section = "รางวัล DAILY LOGIN", title = "รับรางวัล DAILY LOGIN อัตโนมัติ", flag = "AutoDaily",
        run = function()
            local today = os.date("!%Y-%m-%d", math.floor(workspace:GetServerTimeNow()))
            if attr("DailyLast") ~= today then
                send("DailyLogin", "Claim")
            end
        end,
    },
    {
        section = "รางวัล PLAYTIME", title = "รับรางวัล PLAYTIME อัตโนมัติ", flag = "AutoPlaytime",
        run = function()
            local start = attr("PlayStart")
            if type(start) ~= "number" then return end
            local elapsed = workspace:GetServerTimeNow() - start
            local claimed = attr("PlayClaimed") or 0
            for index, minutes in PLAY_MINUTES do
                if elapsed >= minutes * 60 and bit32.band(claimed, 2 ^ (index - 1)) == 0 then
                    send("Playtime", "Claim", index)
                    task.wait(0.5)
                end
            end
        end,
    },
    {
        section = "รางวัล INVITE", title = "รับรางวัล INVITE อัตโนมัติ", flag = "AutoInvite",
        run = function()
            if (tonumber(attr("ReferralReady")) or 0) > 0 then
                send("Referral", "Claim")
            end
        end,
    },
}

local RewardTab = Window:Tab({ Title = "รางวัล", Icon = "gift" })
for _, reward in rewards do
    RewardTab:Section({ Title = reward.section }):Toggle({
        Title = reward.title,
        Flag = reward.flag,
        Default = false,
        Callback = function(on) reward.on = on end,
    })
end

local claimThread = task.spawn(function()
    while true do
        if attr("SaveStatus") == "Ok" then
            for _, reward in rewards do
                if reward.on or auto.on then
                    local ok, err = pcall(reward.run)
                    if not ok then warn("[Rewards]", reward.title, err) end
                end
            end
        end
        task.wait(5)
    end
end)

local farm = { plot = false, mill = false, run = false, trail = false, equip = false }

local PLOT_PRICES = { 0, 1200, 125000, 15000000, 2000000000 }
local MILL_PRICES = { 0, 1000, 4000, 15000, 100000, 2000000, 30000000, 500000000, 12000000000,
    250000000000, 1250000000000, 15000000000000, 500000000000000, 6250000000000000,
    1.25e17, 7e17, 3.5e18, 1.6e19 }
local TRAILS = {
    { "Grey", 1e5 }, { "Green", 1.2e6 }, { "Blue", 1.5e7 }, { "Purple", 2e8 },
    { "Red", 3e9 }, { "Galaxy", 4e10 }, { "Divine", 8e11 }, { "Eternal", 1.2e13 },
    { "Inferno", 5e14 }, { "Emerald", 6e16 }, { "Shadow", 1.8e18 }, { "Eclipse", 4e19 },
}

local function cash()
    return tonumber(attr("Cash")) or 0
end

local function upgrade(remote, levelName, startLevel, prices)
    local level = attr(levelName) or startLevel
    local price = prices[level + 1]
    if price and cash() >= price then
        send(remote)
    end
end

local function upgradeTrail()
    local owned = toSet(attr("TrailsOwned"))
    local best = 0
    for index, trail in TRAILS do
        if owned[trail[1]] then best = index end
    end
    for index = #TRAILS, best + 1, -1 do
        local id, price = TRAILS[index][1], TRAILS[index][2]
        if cash() >= price then
            send("ShopAction", "TrailBuy", id)
            task.wait(0.5)
            if toSet(attr("TrailsOwned"))[id] then
                send("ShopAction", "TrailEquip", id)
            end
            return
        end
    end
end

local function findMyTreadmill()
    for _, mill in game:GetService("CollectionService"):GetTagged("RaceABaddieTreadmill") do
        local node = mill
        while node and node ~= workspace do
            if node:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
                return mill
            end
            node = node.Parent
        end
    end
    return nil
end

local function mountTreadmill()
    if (attr("RacingBaddie") or "") ~= "" or attr("InWinterWorld") == true then return end
    local mill = findMyTreadmill()
    if not mill or mill:GetAttribute("RunnerUserId") == LocalPlayer.UserId then return end
    local belt = mill:FindFirstChild("Belt")
    local point = belt and belt:FindFirstChild("RunPoint")
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not point or not root then return end
    root.AssemblyLinearVelocity = Vector3.zero
    root.CFrame = CFrame.new(point.WorldPosition + Vector3.new(0, 3, 0)) * point.WorldCFrame.Rotation
end

local function leaveTreadmill()
    local mill = findMyTreadmill()
    if not mill or mill:GetAttribute("RunnerUserId") ~= LocalPlayer.UserId then return true end
    RunService:UnbindFromRenderStep("RaceABaddieTreadmillHold")
    send("TreadmillLeave")

    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if humanoid and root then
        humanoid.AutoRotate = true
        humanoid:Move(Vector3.zero)
        humanoid.Jump = true
        root.CFrame = root.CFrame + root.CFrame.RightVector * 10 + Vector3.new(0, 3, 0)
    end
    local deadline = os.clock() + 3
    while mill:GetAttribute("RunnerUserId") == LocalPlayer.UserId and os.clock() < deadline do
        RunService:UnbindFromRenderStep("RaceABaddieTreadmillHold")
        task.wait(0.1)
    end
    return mill:GetAttribute("RunnerUserId") ~= LocalPlayer.UserId
end

local function farmToggle(section, title, flag, key, onOff)
    section:Toggle({
        Title = title,
        Flag = flag,
        Default = false,
        Callback = function(on)
            local was = farm[key]
            farm[key] = on
            if was and not on and onOff then task.spawn(onOff) end
        end,
    })
end

farmToggle(RaceTab:Section({ Title = "Plot" }), "Upgrade Plot อัตโนมัติ", "AutoPlot", "plot")

local MillSection = RaceTab:Section({ Title = "Treadmill" })
farmToggle(MillSection, "Upgrade ลู่วิ่ง อัตโนมัติ", "AutoMillUpgrade", "mill")
farmToggle(MillSection, "วิ่งลู่วิ่ง อัตโนมัติ", "AutoMillRun", "run", leaveTreadmill)

farmToggle(RaceTab:Section({ Title = "TRAIL" }), "Upgrade TRAIL อัตโนมัติ", "AutoTrail", "trail")

local farmThread = task.spawn(function()
    local jobs = {
        { "plot", function() upgrade("PlotBuy", "PlotLevel", 1, PLOT_PRICES) end },
        { "mill", function() upgrade("TreadmillBuy", "TreadmillLevel", 0, MILL_PRICES) end },
        { "trail", upgradeTrail },
        { "run", mountTreadmill },
    }
    while true do
        if attr("SaveStatus") == "Ok" then
            for _, job in jobs do
                local enabled = farm[job[1]] or auto.on
                if job[1] == "run" then
                    if auto.on then enabled = auto.phase == "mill" else enabled = farm.run end
                end
                if enabled then
                    local ok, err = pcall(job[2])
                    if not ok then warn("[Farm]", job[1], err) end
                end
            end
        end
        task.wait(2)
    end
end)

local CharSection = RaceTab:Section({ Title = "ตัวละคร" })
farmToggle(CharSection, "Equip Best อัตโนมัติ", "AutoEquipBest", "equip")

local equipThread = task.spawn(function()
    while true do
        if (farm.equip or auto.on) and attr("SaveStatus") == "Ok" and (attr("RacingBaddie") or "") == "" then
            local ok, err = pcall(send, "BaddieEquip", "EquipBest")
            if not ok then warn("[Equip Best]", err) end
        end
        task.wait(10)
    end
end)

local BOOSTS = {
    Both = { name = "x2 Money + Speed", order = 1, attribute = "StarterBoost", icon = "rbxassetid://137184369161412" },
    Speed = { name = "x2 Speed", order = 2, attribute = "SpeedBoost", icon = "rbxassetid://81592752299650" },
}
local selectedBoost, useBoost = nil, false

local function ownedBoosts()
    local list = {}
    for kind, seconds, count in string.gmatch(attr("BoostStock") or "", "(%a+):(%d+)=(%d+)") do
        local info = BOOSTS[kind]
        if info and tonumber(count) > 0 then
            table.insert(list, {
                Value = kind .. ":" .. seconds,
                Title = string.format(L("%s (%d นาที) x%s", "%s (%d min) x%s"), info.name, tonumber(seconds) // 60, count),
                Image = info.icon,
                order = info.order * 1e7 + tonumber(seconds),
            })
        end
    end
    table.sort(list, function(a, b) return a.order < b.order end)
    return list
end

local BoostSection = RaceTab:Section({ Title = "BOOSTS" })

local boostDropdown = BoostSection:Dropdown({
    Title = "เลือก BOOSTS",
    Flag = "BoostChoice",
    Values = ownedBoosts(),
    AllowNone = true,
    Callback = function(value) selectedBoost = value end,
})

BoostSection:Toggle({
    Title = "ใช้ BOOSTS อัตโนมัติ",
    Flag = "AutoBoost",
    Default = false,
    Callback = function(on) useBoost = on end,
})

local boostConnection = LocalPlayer:GetAttributeChangedSignal("BoostStock"):Connect(function()
    boostDropdown:Refresh(ownedBoosts())
end)

local boostThread = task.spawn(function()
    while true do
        if useBoost and selectedBoost and attr("SaveStatus") == "Ok" then
            local kind = string.match(selectedBoost, "^(%a+):")
            local info = kind and BOOSTS[kind]
            local stock = false
            for _, item in ownedBoosts() do
                if item.Value == selectedBoost then stock = true end
            end
            if info and stock and (tonumber(attr(info.attribute)) or 0) <= 0 then
                local ok, err = pcall(send, "Boosts", "Use", selectedBoost)
                if not ok then warn("[BOOSTS]", err) end
            end
        end
        task.wait(5)
    end
end)

local RARITY_RANK = {}
for rank, name in { "Common", "Rare", "Epic", "Legendary", "Mythic", "Secret", "Divine", "World Boss", "Exclusive" } do
    RARITY_RANK[name] = rank
end

local skipped = setmetatable({}, { __mode = "k" })

local function racing()
    return (attr("RacingBaddie") or "") ~= ""
end

local function bestTarget()
    local mySpeed = attr("Speed") or 0
    local best, bestIncome, bestRank = nil, -1, -1
    for _, model in game:GetService("CollectionService"):GetTagged(WILD_TAG) do
        local speed = model:GetAttribute("Speed")
        if speed and speed < mySpeed and model:IsDescendantOf(workspace)
            and model:GetAttribute("State") ~= "Race"
            and (model:GetAttribute("RacerUserId") or 0) == 0
            and (skipped[model] or 0) < os.clock()
        then
            local rank = RARITY_RANK[model:GetAttribute("Rarity")] or 0
            local income = tonumber(model:GetAttribute("Income")) or 0
            if income > bestIncome or (income == bestIncome and rank > bestRank) then
                best, bestIncome, bestRank = model, income, rank
            end
        end
    end
    return best
end

local function raceOnce()
    local target = bestTarget()
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not target or not root then return end
    if not leaveTreadmill() then return warn("[Auto] ยังลงจากลู่วิ่งไม่ได้") end
    if not fireproximityprompt then return warn("[Auto] ตัวรันนี้ไม่มี fireproximityprompt") end

    root.AssemblyLinearVelocity = Vector3.zero
    root.CFrame = target:GetPivot() + Vector3.new(0, 3, 4)
    task.wait(0.5)
    local prompt = target:FindFirstChild("RacePrompt", true)
    if not prompt then
        skipped[target] = os.clock() + 60
        return
    end
    fireproximityprompt(prompt)
    for _ = 1, 30 do
        task.wait(0.1)
        if racing() then return end
    end
    skipped[target] = os.clock() + 60
end

local function useAllBoosts()
    for _, item in ownedBoosts() do
        local kind, seconds = string.match(item.Value, "^(%a+):(%d+)$")
        local pattern = kind .. ":" .. seconds .. "=(%d+)"
        local count = tonumber(string.match(attr("BoostStock") or "", pattern)) or 0
        for _ = 1, count do
            if not auto.on then return end
            local before = attr("BoostStock")
            send("Boosts", "Use", item.Value)
            local deadline = os.clock() + 3
            repeat task.wait(0.2) until attr("BoostStock") ~= before or os.clock() > deadline
            if attr("BoostStock") == before then break end
            task.wait(0.3)
        end
    end
end

local autoBoostThread = task.spawn(function()
    while true do
        if auto.on and attr("SaveStatus") == "Ok" then
            local ok, err = pcall(useAllBoosts)
            if not ok then warn("[Auto boost]", err) end
        end
        task.wait(5)
    end
end)

local autoThread = task.spawn(function()
    local switchAt = 0
    while true do
        if auto.on and attr("SaveStatus") == "Ok" then
            if not racing() and os.clock() >= switchAt then
                auto.phase = auto.phase == "mill" and "race" or "mill"
                switchAt = os.clock() + auto.interval
                if auto.phase == "race" then
                    pcall(leaveTreadmill)
                    task.wait(1.5)
                end
            end
            if auto.phase == "race" and auto.on and not racing() then
                local ok, err = pcall(raceOnce)
                if not ok then warn("[Auto race]", err) end
            end
        else
            auto.phase, switchAt = nil, 0
        end
        task.wait(1)
    end
end)

local AutoAllSection = RaceTab:Section({ Title = "ฟาร์มอัตโนมัติ" })

AutoAllSection:Toggle({
    Title = "ฟาร์ม อัตโนมัติ ทั้งหมด",
    Flag = "AutoAll",
    Default = false,
    Callback = function(on)
        local was = auto.on
        auto.on = on
        if was and not on then
            auto.phase = nil
            if not farm.run then task.spawn(leaveTreadmill) end
        end
    end,
})

AutoAllSection:Slider({
    Title = "เวลาสลับฟังก์ชัน (วินาที)",
    Flag = "AutoAllInterval",
    Min = 10,
    Max = 600,
    Default = auto.interval,
    Step = 5,
    Input = true,
    Callback = function(value) auto.interval = value end,
})

local ENGLISH = {
    ["ฟาร์ม"] = "Farm",
    ["วิ่งแข่ง"] = "Race",
    ["วิ่งแข่ง(ล็อกข้างหน้า)"] = "Race (lock ahead)",
    ["ระยะห่างด้านหน้า (studs)"] = "Distance ahead (studs)",
    ["ESP Baddie ที่สู้ไม่ได้"] = "ESP unbeatable Baddies",
    ["ESP Baddie ที่สู้ได้"] = "ESP beatable Baddies",
    ["ระยะมองเห็น (studs)"] = "View distance (studs)",
    ["รางวัล"] = "Rewards",
    ["Upgrade Plot อัตโนมัติ"] = "Auto Upgrade Plot",
    ["Upgrade ลู่วิ่ง อัตโนมัติ"] = "Auto Upgrade Treadmill",
    ["วิ่งลู่วิ่ง อัตโนมัติ"] = "Auto Run Treadmill",
    ["Upgrade TRAIL อัตโนมัติ"] = "Auto Upgrade TRAIL",
    ["ตัวละคร"] = "Characters",
    ["Equip Best อัตโนมัติ"] = "Auto Equip Best",
    ["เลือก BOOSTS"] = "Select BOOSTS",
    ["ใช้ BOOSTS อัตโนมัติ"] = "Auto Use BOOSTS",
    ["ฟาร์มอัตโนมัติ"] = "Auto Farm",
    ["ฟาร์ม อัตโนมัติ ทั้งหมด"] = "Auto Farm Everything",
    ["เวลาสลับฟังก์ชัน (วินาที)"] = "Switch interval (seconds)",
    ["ตั้งค่า"] = "Settings",
    ["ภาษา"] = "Language",
    ["รางวัล INDEX"] = "INDEX Rewards",
    ["รับรางวัล INDEX อัตโนมัติ"] = "Auto Claim INDEX",
    ["รางวัล COLLECTION REWARDS"] = "COLLECTION REWARDS",
    ["รับรางวัล COLLECTION REWARDS อัตโนมัติ"] = "Auto Claim COLLECTION REWARDS",
    ["รางวัล DAILY LOGIN"] = "DAILY LOGIN Rewards",
    ["รับรางวัล DAILY LOGIN อัตโนมัติ"] = "Auto Claim DAILY LOGIN",
    ["รางวัล PLAYTIME"] = "PLAYTIME Rewards",
    ["รับรางวัล PLAYTIME อัตโนมัติ"] = "Auto Claim PLAYTIME",
    ["รางวัล INVITE"] = "INVITE Rewards",
    ["รับรางวัล INVITE อัตโนมัติ"] = "Auto Claim INVITE",
}

local originals = setmetatable({}, { __mode = "k" })

local function translate(object)
    if type(object.SetTitle) ~= "function" or type(object.Title) ~= "string" then return end
    originals[object] = originals[object] or object.Title
    local thai = originals[object]
    object:SetTitle(L(thai, ENGLISH[thai] or thai))
end

local function applyLanguage()
    for _, tab in Window.Tabs or {} do
        translate(tab)
        for _, section in tab.Modules or {} do
            translate(section)
            for _, element in section.Children or {} do
                translate(element)
            end
        end
    end
    boostDropdown:Refresh(ownedBoosts())
end

local SettingsTab = Window:Tab({ Title = "ตั้งค่า", Icon = "settings" })

SettingsTab:Section({ Title = "ภาษา" }):Dropdown({
    Title = "ภาษา",
    Flag = "Language",
    Values = { "ไทย", "English" },
    Default = language,
    Callback = function(value)
        if not value then return end
        language = value
        local ok, err = pcall(applyLanguage)
        if not ok then warn("[K_1 HUB language]", err) end
    end,
})

applyLanguage()

Library:OnUnload(function()
    auto.on = false
    task.cancel(autoThread)
    task.cancel(autoBoostThread)
    task.cancel(boostThread)
    boostConnection:Disconnect()
    task.cancel(equipThread)
    task.cancel(farmThread)
    task.cancel(claimThread)
    task.cancel(espThread)
    showLose, showWin = false, false
    clearEsp()
    espFolder:Destroy()
    connection:Disconnect()
    lockOn = false
end)

Library:Notify({ Title = "K_1 HUB", Content = L("โหลดเสร็จแล้ว กด V เพื่อเปิด/ปิดล็อก", "Loaded. Press V to toggle the lock"), Duration = 5 })
