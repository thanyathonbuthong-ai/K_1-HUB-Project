local UI_URL = "https://raw.githubusercontent.com/thanyathonbuthong-ai/UI/refs/heads/main/UI%20KIM%20(1.0)"
local Library = loadstring(game:HttpGet(UI_URL))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = Players.LocalPlayer

local cfg = {
    Ghost = false,
    Player = false,
    Exit = false,
    Door = false,
    DoorColor = Color3.fromRGB(255, 150, 60),
    OpenOnly = false,
    Fuse = false,
    FuseNeedOnly = false,
    AutoRepair = false,
    FuseColor = Color3.fromRGB(255, 210, 60),
    FuseDoneColor = Color3.fromRGB(0, 255, 200),
    GhostColor = Color3.fromRGB(255, 70, 70),
    PlayerColor = Color3.fromRGB(80, 170, 255),
    ExitColor = Color3.fromRGB(46, 213, 67),
    Fill = 60,
    MaxDistance = 2000,
}

for _, kind in ipairs({ "Ghost", "Player", "Exit", "Fuse", "Door" }) do
    cfg[kind .. "Highlight"] = true
    cfg[kind .. "Name"] = true
    cfg[kind .. "Distance"] = true
end

local holder = Instance.new("Folder")
holder.Name = "K_1_HUB"
do
    local ok, hui = pcall(function() return gethui() end)
    if not (ok and pcall(function() holder.Parent = hui end)) then
        if not pcall(function() holder.Parent = game:GetService("CoreGui") end) then
            holder.Parent = LocalPlayer:WaitForChild("PlayerGui")
        end
    end
end

local objects = {}

local function remove(model)
    local o = objects[model]
    if not o then return end
    o.hl:Destroy()
    o.gui:Destroy()
    objects[model] = nil
end

local function create(model)
    local hl = Instance.new("Highlight")
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Adornee = model
    hl.Enabled = false
    hl.Parent = holder

    local gui = Instance.new("BillboardGui")
    gui.AlwaysOnTop = true
    gui.Size = UDim2.fromOffset(200, 36)
    gui.StudsOffsetWorldSpace = Vector3.new(0, 4, 0)
    gui.Enabled = false
    gui.Parent = holder

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.fromScale(1, 1)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.TextStrokeTransparency = 0.3
    label.Parent = gui

    local o = { hl = hl, gui = gui, label = label }
    objects[model] = o
    return o
end

local function fuseFolder()
    local map = workspace:FindFirstChild("Map")
    local sabotages = map and map:FindFirstChild("Sabotages")
    return sabotages and sabotages:FindFirstChild("Electro")
end

local function rootOf(model)
    if model:IsA("BasePart") then return model end
    return model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
        or model:FindFirstChildWhichIsA("BasePart", true)
end

local function myPosition()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    return root and root.Position or workspace.CurrentCamera.CFrame.Position
end

local function collect()
    local targets = {}

    local monsters = workspace:FindFirstChild("Monster")
    if monsters then
        for _, model in ipairs(monsters:GetChildren()) do
            if model:IsA("Model") then
                targets[model] = { "Ghost", tostring(model:GetAttribute("MonsterKind") or model.Name) }
            end
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        local char = player.Character
        if player ~= LocalPlayer and char and char.Parent and not targets[char] then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.Health > 0 then
                targets[char] = { "Player", player.DisplayName }
            end
        end
    end

    for _, door in ipairs(CollectionService:GetTagged("EscapeDoor")) do
        if door:IsDescendantOf(workspace) then
            local open = door:GetAttribute("Open") and true or false
            if open or not cfg.OpenOnly then
                targets[door] = { "Exit", open and "ทางออก (เปิด)" or "ทางออก (ปิด)" }
            end
        end
    end

    local folder = fuseFolder()
    if folder then
        local powerOff = folder:GetAttribute("Power") == "off"
        for _, box in ipairs(folder:GetChildren()) do
            if box:IsA("Model") then
                local fixed = box:GetAttribute("Fixed")
                local need = powerOff and not fixed
                if need or not cfg.FuseNeedOnly then
                    local state = need and "ต้องซ่อม" or (fixed and "ซ่อมแล้ว" or "ปกติ")
                    targets[box] = { "Fuse", "กล่องฟิวส์ (" .. state .. ")", fixed and "FuseDoneColor" or nil }
                end
            end
        end
    end

    if cfg.Door then
        for _, doors in ipairs(CollectionService:GetTagged("MapDoors")) do
            if doors:IsDescendantOf(workspace) then
                for _, door in ipairs(doors:GetChildren()) do
                    if door:IsA("Model") and not door:GetAttribute("Disabled") then
                        targets[door] = { "Door", "ประตู" }
                    end
                end
            end
        end
    end

    if LocalPlayer.Character then targets[LocalPlayer.Character] = nil end
    return targets
end

local function update()
    local targets = collect()

    for inst in pairs(objects) do
        if not targets[inst] then remove(inst) end
    end

    local origin = myPosition()
    for inst, info in pairs(targets) do
        local kind, name = info[1], info[2]
        if not cfg[kind] then
            remove(inst)
            continue
        end

        local o = objects[inst] or create(inst)
        local root = rootOf(inst)
        local dist = root and (root.Position - origin).Magnitude
        local show = dist ~= nil and dist <= cfg.MaxDistance
        local color = cfg[info[3] or (kind .. "Color")]

        o.hl.Enabled = show and cfg[kind .. "Highlight"]
        o.hl.FillColor = color
        o.hl.OutlineColor = color
        o.hl.FillTransparency = cfg.Fill / 100

        o.gui.Enabled = show and (cfg[kind .. "Name"] or cfg[kind .. "Distance"])
        o.gui.Adornee = root
        o.label.TextColor3 = color

        if show then
            local lines = {}
            if cfg[kind .. "Name"] then table.insert(lines, name) end
            if cfg[kind .. "Distance"] then table.insert(lines, math.floor(dist) .. " studs") end
            o.label.Text = table.concat(lines, "\n")
        end
    end
end

local Window = Library:CreateWindow({
    Title = "K_1 HUB",
    Subtitle = "MAP Sobrevive [Navidad]",
    Folder = "K_1_HUB",
    MenuButton = true,
})

local Tab = Window:Tab({ Title = "ESP", Icon = "eye" })
local function espSection(title, icon, side, kind, flag)
    local section = Tab:Section({ Title = title, Icon = icon, Side = side })
    local function toggle(text, key, suffix)
        section:Toggle({ Title = text, Flag = flag .. suffix, Default = cfg[key],
            Callback = function(on) cfg[key] = on end })
    end
    local function picker(text, key, suffix)
        section:ColorPicker({ Title = text, Flag = flag .. suffix, Default = cfg[key],
            Callback = function(color) cfg[key] = color end })
    end

    toggle("เปิด " .. title, kind, "_on")
    toggle("เรืองแสงทะลุกำแพง", kind .. "Highlight", "_highlight")
    toggle("แสดงชื่อ", kind .. "Name", "_name")
    toggle("แสดงระยะ", kind .. "Distance", "_distance")
    picker("สี", kind .. "Color", "_color")
    return toggle, picker
end

espSection("ESP ผี", "ghost", "Left", "Ghost", "ghost")
espSection("ESP ผู้เล่น", "user", "Right", "Player", "player")
local exitToggle = espSection("ESP ทางออก", "log-out", "Left", "Exit", "exit")
exitToggle("เฉพาะทางออกที่เปิดแล้ว", "OpenOnly", "_open_only")
local fuseToggle, fusePicker = espSection("ESP กล่องฟิวส์", "zap", "Right", "Fuse", "fusebox")
fuseToggle("เฉพาะกล่องที่ต้องซ่อม", "FuseNeedOnly", "_need_only")
fusePicker("สีกล่องที่ซ่อมแล้ว", "FuseDoneColor", "_done_color")

espSection("ESP ประตู", "rbxassetid://130941991388974", "Left", "Door", "door")

local Style = Tab:Section({ Title = "ปรับแต่งรวม", Icon = "palette", Side = "Left" })
Style:Slider({
    Title = "ความโปร่งใสไฮไลต์",
    Flag = "esp_fill",
    Min = 0, Max = 100, Suffix = "%",
    Default = cfg.Fill,
    Callback = function(v) cfg.Fill = v end,
})
Style:Slider({
    Title = "ระยะมองเห็นสูงสุด",
    Flag = "esp_maxdist",
    Min = 100, Max = 5000, Step = 100, Suffix = " studs",
    Default = cfg.MaxDistance,
    Callback = function(v) cfg.MaxDistance = v end,
})

local FuseTab = Window:Tab({ Title = "อัตโนมัติ", Icon = "zap" })
local Respawn = FuseTab:Section({ Title = "เกิดใหม่", Icon = "rotate-ccw", Side = "Left" })
local Repair = FuseTab:Section({ Title = "ซ่อมอัตโนมัติ", Icon = "wrench", Side = "Left" })

local status = { Set = function() end }

local alive = true
local session = nil
local orders = {}
local lastTry, opened = {}, {}
local sessionConnection

local function network(kind, name)
    local node = game:GetService("ReplicatedStorage")
    for _, child in ipairs({ "Libraries", "Network", kind, name }) do
        node = node and node:WaitForChild(child, 10)
    end
    return node
end

task.spawn(function()
    local remote = network("Channel", "electro/session")
    if remote and alive then
        sessionConnection = remote.OnClientEvent:Connect(function(name)
            session = name or nil
        end)
    end
end)

local function openNearby(folder)
    local char = LocalPlayer.Character
    local me = char and char:FindFirstChild("HumanoidRootPart")
    if not me then return end

    for _, box in ipairs(folder:GetChildren()) do
        local prompt = box:FindFirstChild("RepairPrompt", true)
        local part = prompt and prompt.Parent
        if part and part:IsA("BasePart") then
            local dist = (part.Position - me.Position).Magnitude
            if dist > 10 then
                opened[box] = nil
            elseif dist <= 7 and prompt.Enabled and not box:GetAttribute("Fixed")
                and not opened[box] and os.clock() - (lastTry[box] or 0) > 2 then
                lastTry[box] = os.clock()
                if fireproximityprompt then
                    fireproximityprompt(prompt)
                else
                    prompt:InputHoldBegin()
                    task.wait(prompt.HoldDuration + 0.1)
                    prompt:InputHoldEnd()
                end
                return
            end
        end
    end
end

local function pullOnce(folder, remote)
    local box = folder:FindFirstChild(session)
    if not box or box:GetAttribute("Fixed") then
        session = nil
        return
    end
    opened[box] = true

    local levers = box:GetAttribute("Levers") or ""
    local memory = orders[box]
    if not memory then
        memory = { order = {}, tried = {} }
        orders[box] = memory
    end

    local onCount = 0
    for i = 1, 3 do
        if levers:sub(i, i) == "1" then onCount += 1 end
    end

    local step = onCount + 1
    local pick = 4
    if onCount < 3 then
        pick = memory.order[step]
        if not pick or levers:sub(pick, pick) == "1" then
            memory.tried[step] = memory.tried[step] or {}
            pick = nil
            for i = 1, 3 do
                if levers:sub(i, i) ~= "1" and not memory.tried[step][i] then
                    pick = i
                    break
                end
            end
            if not pick then
                orders[box] = nil
                return
            end
        end
    end

    local ok, _, result = pcall(remote.InvokeServer, remote, box.Name, pick)
    if not ok then
        session = nil
    elseif result == "ok" then
        if pick ~= 4 then memory.order[step] = pick end
        status:Set("กำลังซ่อม... " .. math.min(step, 4) .. "/4")
    elseif result == "wrong" then
        if memory.order[step] == pick then
            orders[box] = nil
        elseif pick ~= 4 then
            memory.tried[step][pick] = true
        end
        status:Set("สับผิด กำลังลองใหม่")
    elseif result ~= "locked" then
        session = nil
        status:Set("ซ่อมไม่ได้: " .. tostring(result))
    end
end

task.spawn(function()
    local remote = network("Request", "electro/pull")
    if not remote then
        status:Set("ไม่พบ remote ของกล่องฟิวส์")
        return
    end
    while alive do
        task.wait(0.35)
        local folder = fuseFolder()
        if not folder or folder:GetAttribute("Power") ~= "off" then
            session = nil
            table.clear(orders)
            table.clear(opened)
            table.clear(lastTry)
        elseif cfg.AutoRepair then
            local worked, err = pcall(function()
                if session then pullOnce(folder, remote) else openNearby(folder) end
            end)
            if not worked then warn("[K_1 HUB] auto repair: " .. tostring(err)) end
        end
    end
end)

local warp = { exit = false, fuse = false }
local Warp = FuseTab:Section({ Title = "วาป", Icon = "rbxassetid://75691580981267", Side = "Right" })

local stateController
local function isPlaying()
    local char = LocalPlayer.Character
    local monsters = workspace:FindFirstChild("Monster")
    if not char or (monsters and char.Parent == monsters) then return false end
    local ok, life = pcall(function()
        if not stateController then
            local env = getrenv and getrenv().shared or shared
            stateController = env.liar.controller("StateController")
        end
        return stateController.life:get()
    end)
    if ok then return life == "playing" end
    return true
end

local function teleport(position, lookAt, ignore)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return false end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { char, ignore }
    params.RespectCanCollide = true
    local hit = workspace:Raycast(position, Vector3.new(0, -20, 0), params)
    if hit then position = Vector3.new(position.X, hit.Position.Y + 3, position.Z) end

    local flat = lookAt and Vector3.new(lookAt.X, position.Y, lookAt.Z)
    root.AssemblyLinearVelocity = Vector3.zero
    if flat and (flat - position).Magnitude > 0.1 then
        char:PivotTo(CFrame.lookAt(position, flat))
    else
        char:PivotTo(CFrame.new(position))
    end
    return true
end

local function openExit()
    local me = myPosition()
    local best, bestDist
    for _, trigger in ipairs(CollectionService:GetTagged("EscapeTrigger")) do
        if trigger:IsA("BasePart") and trigger:IsDescendantOf(workspace) and trigger:GetAttribute("Open") then
            local dist = (trigger.Position - me).Magnitude
            if not bestDist or dist < bestDist then best, bestDist = trigger, dist end
        end
    end
    return best
end

local function warpToBox(box, instant)
    if not instant then
        pcall(function() LocalPlayer:RequestStreamAroundAsync(box:GetPivot().Position, 3) end)
    end
    local prompt = box:FindFirstChild("RepairPrompt", true)
    local part = prompt and prompt.Parent
    if not part or not part:IsA("BasePart") then
        return instant and teleport(box:GetPivot().Position + Vector3.new(3, 0, 0)) or false
    end

    local camera = box:FindFirstChild("Camera", true)
    local offset = camera and camera:IsA("PVInstance") and camera:GetPivot().Position - part.Position
        or part.CFrame.LookVector
    offset = Vector3.new(offset.X, 0, offset.Z)
    if offset.Magnitude < 0.1 then offset = Vector3.new(1, 0, 0) end
    return teleport(part.Position + offset.Unit * 3, part.Position, box)
end

local function monsterNear(position, range)
    local monsters = workspace:FindFirstChild("Monster")
    for _, model in ipairs(monsters and monsters:GetChildren() or {}) do
        local root = model:IsA("Model") and model:FindFirstChild("HumanoidRootPart")
        if root and (root.Position - position).Magnitude < range then return true end
    end
    return false
end

local function pickBox(folder, first, skip)
    local list = {}
    for _, box in ipairs(folder:GetChildren()) do
        if box:IsA("Model") and not box:GetAttribute("Fixed") and box ~= skip
            and not monsterNear(box:GetPivot().Position, 40) then
            table.insert(list, box)
        end
    end
    if #list == 0 then return nil end
    if first then return list[math.random(#list)] end
    local me = myPosition()
    table.sort(list, function(a, b)
        return (a:GetPivot().Position - me).Magnitude < (b:GetPivot().Position - me).Magnitude
    end)
    return list[1]
end

local target, warpedAt, fixedAt = nil, 0, nil
local first, exitDone = true, false

local function fuseStep()
    local folder = fuseFolder()
    if not folder or folder:GetAttribute("Power") ~= "off" then
        target, fixedAt, first = nil, nil, true
        return
    end

    local skip
    if target and target.Parent == folder then
        if target:GetAttribute("Fixed") then
            fixedAt = fixedAt or os.clock()
            if os.clock() - fixedAt < 1.8 then return end
        elseif monsterNear(target:GetPivot().Position, 40) then
            skip = target
        elseif session == target.Name then
            warpedAt = os.clock()
            return
        elseif cfg.AutoRepair and os.clock() - warpedAt > 8 then
            skip = target
        else
            return
        end
    end

    local box = pickBox(folder, first, skip)
    fixedAt = nil
    if box and warpToBox(box) then
        target, warpedAt, first = box, os.clock(), false
    end
end

Repair:Toggle({ Title = "ซ่อมกล่องฟิวส์อัตโนมัติ", Flag = "fuse_auto", Default = false,
    Callback = function(on)
        cfg.AutoRepair, warp.fuse = on, on
        target, fixedAt, first = nil, nil, true
    end })
Warp:Toggle({ Title = "วาปไปทางออกเมื่อเปิด", Flag = "warp_exit", Default = false,
    Callback = function(on)
        warp.exit = on
        exitDone = false
    end })
Warp:Button({ Title = "วาปไปทางออกตอนนี้", Icon = "log-out",
    Callback = function()
        local trigger = openExit()
        if not trigger or not isPlaying() then
            Library:Notify({ Title = "K_1 HUB", Content = "ยังวาปไปทางออกไม่ได้", Type = "Warning" })
            return
        end
        teleport(trigger.Position, nil, trigger)
    end })

task.spawn(function()
    while alive do
        task.wait(0.5)
        local ok, err = pcall(function()
            local trigger = openExit()
            if not trigger then exitDone = false end
            if not isPlaying() then
                target, fixedAt, first = nil, nil, true
                return
            end
            if trigger then
                if warp.exit and not exitDone then
                    exitDone = teleport(trigger.Position, nil, trigger)
                end
            elseif warp.fuse then
                fuseStep()
            end
        end)
        if not ok then warn("[K_1 HUB] warp: " .. tostring(err)) end
    end
end)

local fly = { on = false, speed = 40 }

local Quest = FuseTab:Section({ Title = "เควส", Icon = "star", Side = "Left" })
local auto = {}
local questStatus = { Set = function() end }
local questController, currentUid
local tries = {}
local running, runner, runnerAttachment, angle = false, nil, nil, 0
local waitUntil, armedAt = 0, nil
local escapeUntil = 0
local borrowedRepair = false

local QUESTS = {
    { "relics", "เก็บของลับ (Relics)" },
    { "plush", "หาตุ๊กตา (Plush)" },
    { "zone", "ยืนในโซน" },
    { "buddy", "อยู่ใกล้เพื่อน" },
    { "fuse", "ซ่อมกล่องฟิวส์" },
    { "survive", "เอาตัวรอด (หนีห่างผี)" },
    { "distance", "วิ่งให้ครบระยะ" },
    { "sprint", "สปรินท์ให้ครบเวลา" },
    { "useItem", "ดื่ม Bloxy Cola" },
    { "push", "ผลักผู้เล่น" },
    { "loseChase", "สลัดผีให้หลุด (เสี่ยง)" },
    { "closeCall", "เฉียดผีแล้วรอด (เสี่ยง)" },
    { "hide", "ซ่อนจากผี (เสี่ยง)" },
    { "hardrelics", "HARD: เก็บของลับ 6 ชิ้น" },
    { "hardzone", "HARD: ยืนในโซน" },
    { "hardsurvive", "HARD: เอาตัวรอด" },
    { "harddistance", "HARD: วิ่งห้ามหยุด" },
    { "hardcloseCall", "HARD: เฉียดผี (เสี่ยง)" },
    { "hardchase", "HARD: โดนผีไล่ให้รอด (เสี่ยง)" },
}

local function gameController(name)
    local ok, result = pcall(function()
        local env = getrenv and getrenv().shared or shared
        return env.liar.controller(name)
    end)
    return ok and result or nil
end

local function currentQuest()
    questController = questController or gameController("QuestController")
    return questController and questController.current
end

local function myRoot()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function nearestMonster(position)
    local folder = workspace:FindFirstChild("Monster")
    local best, bestDist = nil, math.huge
    for _, model in ipairs(folder and folder:GetChildren() or {}) do
        local root = model:IsA("Model") and model:FindFirstChild("HumanoidRootPart")
        if root then
            local dist = (root.Position - position).Magnitude
            if dist < bestDist then best, bestDist = model, dist end
        end
    end
    return best, bestDist
end

local function threat(position)
    local folder = workspace:FindFirstChild("Monster")
    local closest = math.huge
    for _, model in ipairs(folder and folder:GetChildren() or {}) do
        local root = model:IsA("Model") and model:FindFirstChild("HumanoidRootPart")
        if root and model ~= LocalPlayer.Character then
            local ahead = root.Position + root.AssemblyLinearVelocity * 0.8
            closest = math.min(closest, (root.Position - position).Magnitude, (ahead - position).Magnitude)
        end
    end
    return closest
end

local function safe(position)
    return threat(position) > 45
end

local function goTo(position, range)
    local root = myRoot()
    if not root or (root.Position - position).Magnitude <= range then return end
    if not safe(position) then
        questStatus:Set("ผีอยู่ใกล้เป้าหมาย รอก่อน")
        return
    end
    teleport(position + Vector3.new(0, 2, 0))
end

local lastFlee = 0
local crumbs, crumbMap, lastCrumb = {}, nil, 0
local guardRange = nil

local function dropCrumb()
    if os.clock() - lastCrumb < 1 then return end
    lastCrumb = os.clock()
    local map = workspace:FindFirstChild("Map")
    if map ~= crumbMap then
        crumbMap = map
        table.clear(crumbs)
    end
    local char = LocalPlayer.Character
    local root = myRoot()
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not humanoid or root.Anchored or humanoid.FloorMaterial == Enum.Material.Air then return end
    for _, position in ipairs(crumbs) do
        if (position - root.Position).Magnitude < 25 then return end
    end
    table.insert(crumbs, root.Position)
    if #crumbs > 150 then table.remove(crumbs, 1) end
end

local function flee()
    if os.clock() - lastFlee < 0.2 then return end
    lastFlee = os.clock()
    if session then
        pcall(function()
            game:GetService("ReplicatedStorage").Libraries.Network.Channel["electro/leave"]:FireServer()
        end)
        session = nil
    end

    local bestBox, bestPosition, bestDist = nil, nil, 0
    local folder = fuseFolder()
    for _, box in ipairs(folder and folder:GetChildren() or {}) do
        if box:IsA("Model") then
            local dist = threat(box:GetPivot().Position)
            if dist > bestDist then bestBox, bestPosition, bestDist = box, nil, dist end
        end
    end
    for _, position in ipairs(crumbs) do
        local dist = threat(position)
        if dist > bestDist then bestBox, bestPosition, bestDist = nil, position, dist end
    end

    if bestPosition then
        teleport(bestPosition)
    elseif bestBox then
        warpToBox(bestBox, true)
    end
end

local guardConnection = RunService.Heartbeat:Connect(function()
    local any = false
    for _, on in pairs(auto) do any = any or on end
    if not any or not isPlaying() then return end
    local root = myRoot()
    if not root then return end
    dropCrumb()
    if threat(root.Position) < (guardRange or 35) then
        if armedAt then
            armedAt, escapeUntil = nil, os.clock() + 6
        end
        flee()
    end
end)

local function characterFilter()
    local list = { workspace:FindFirstChild("Monster") }
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then table.insert(list, player.Character) end
    end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = list
    return params
end

local function blocked(monster, position)
    local head = monster:FindFirstChild("Head") or monster:FindFirstChild("HumanoidRootPart")
    return head ~= nil and workspace:Raycast(head.Position, position - head.Position, characterFilter()) ~= nil
end

local function warpNear(monster, radius, hidden)
    local center = monster.HumanoidRootPart.Position
    local params = characterFilter()
    params.RespectCanCollide = true
    for i = 0, 15 do
        local a = i / 16 * math.pi * 2
        local spot = center + Vector3.new(math.cos(a), 0, math.sin(a)) * radius
        local floor = workspace:Raycast(spot + Vector3.new(0, 3, 0), Vector3.new(0, -15, 0), params)
        if floor then
            local position = floor.Position + Vector3.new(0, 3, 0)
            if blocked(monster, position) == hidden then
                teleport(position)
                return true
            end
        end
    end
    return false
end

local driven, originalInput, originalDir

local function stopRunner()
    if not driven then return end
    rawset(driven, "_getInputVector", originalInput)
    rawset(driven, "_inputToWorldDir", originalDir)
    pcall(function() driven:StopSprint() end)
    driven = nil
end

local stuck = 0
local runnerConnection = RunService.Heartbeat:Connect(function(dt)
    local root = myRoot()
    if not running or not root then
        stopRunner()
        return
    end
    if not driven then
        local movement = gameController("MovementController")
        if not movement then
            questStatus:Set("หาระบบวิ่งของเกมไม่เจอ")
            return
        end
        driven = movement
        originalInput = rawget(movement, "_getInputVector")
        originalDir = rawget(movement, "_inputToWorldDir")
        rawset(movement, "_getInputVector", function() return Vector3.new(0, 0, 1) end)
        rawset(movement, "_inputToWorldDir", function()
            return Vector3.new(math.cos(angle), 0, math.sin(angle))
        end)
    end

    angle += dt * 3
    local velocity = root.AssemblyLinearVelocity
    stuck = Vector3.new(velocity.X, 0, velocity.Z).Magnitude < 10 and stuck + dt or 0
    if stuck > 0.6 then
        angle += math.pi
        stuck = 0
    end
    pcall(function() driven:StartSprint() end)
end)

local function releaseRepair()
    if borrowedRepair then
        borrowedRepair = false
        cfg.AutoRepair, warp.fuse = false, false
    end
end

local function enabled(key)
    return auto.all or auto[key]
end

local function questStep(quest)
    local root = myRoot()
    if not root then return end

    local key = quest.kind
    guardRange = ({ closeCall = 12, hide = 22, loseChase = 22, chase = 28 })[key]
    if key == "collect" then key = quest.room and "plush" or "relics" end
    if not enabled(quest.hard and "hard" .. key or key) then
        questStatus:Set("เควสตอนนี้ยังไม่ได้เปิดปุ่ม")
        return
    end

    if currentUid ~= quest.uid then
        currentUid, armedAt, waitUntil, escapeUntil = quest.uid, nil, 0, 0
        table.clear(tries)
    end

    local monster, dist = nearestMonster(root.Position)
    local targeted = monster and monster:GetAttribute("TargetUserId") == LocalPlayer.UserId

    if key == "fuse" then
        questStatus:Set("กำลังซ่อมกล่องฟิวส์")
        if not warp.fuse then
            borrowedRepair = true
            cfg.AutoRepair, warp.fuse = true, true
        end
    elseif (key == "relics" or key == "plush") and quest.points then
        questStatus:Set("กำลังเก็บของเควส")
        for index, point in pairs(quest.points) do
            local taken = quest.taken and quest.taken[tostring(index)]
            if not taken and (tries[index] or 0) < 30 and safe(point) then
                tries[index] = (tries[index] or 0) + 1
                goTo(point, 3)
                return
            end
        end
    elseif key == "zone" and quest.zone then
        local center = quest.zone.center
        local _, zoneDist = nearestMonster(center)
        if dist < 45 then
            questStatus:Set("ผีใกล้ กำลังหนีไปไกล")
            flee()
            waitUntil = os.clock() + 3
        elseif zoneDist < 55 or os.clock() < waitUntil then
            questStatus:Set("รอผีออกจากโซน")
        else
            questStatus:Set("กำลังยืนในโซน")
            goTo(center, quest.zone.radius - 3)
        end
    elseif key == "buddy" then
        questStatus:Set("กำลังอยู่ใกล้ผู้เล่นอื่น")
        for _, player in ipairs(Players:GetPlayers()) do
            local other = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if player ~= LocalPlayer and player:GetAttribute("RoundStatus") == "alive" and other then
                goTo(other.Position, 18)
                return
            end
        end
    elseif key == "survive" then
        questStatus:Set("กำลังหลบผี")
        if dist < 60 then flee() end
    elseif key == "distance" or key == "sprint" then
        if dist < 40 then
            questStatus:Set("ผีใกล้ กำลังหนี")
            flee()
        else
            questStatus:Set("กำลังวิ่ง")
            running = not fly.on
        end
    elseif key == "useItem" then
        local inventory = gameController("InventoryController")
        if inventory and os.clock() > waitUntil then
            waitUntil = os.clock() + 5
            questStatus:Set(inventory:use("Bloxy") and "ใช้ Bloxy Cola แล้ว" or "ไม่มี Bloxy Cola")
        end
    elseif key == "push" then
        local push = gameController("PushController")
        if not push or os.clock() < waitUntil then return end
        for _, player in ipairs(Players:GetPlayers()) do
            local other = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if player ~= LocalPlayer and player:GetAttribute("RoundStatus") == "alive" and other and safe(other.Position) then
                local position = other.Position - other.CFrame.LookVector * 3
                teleport(position, other.Position)
                task.wait(0.15)
                push:push()
                waitUntil = os.clock() + 4
                questStatus:Set("ผลัก " .. player.DisplayName)
                return
            end
        end
    elseif not monster then
        questStatus:Set("รอผีปรากฏ")
    elseif (key == "closeCall" or key == "loseChase") and os.clock() < escapeUntil then
        questStatus:Set("หนีแล้ว กำลังรอให้รอด")
        if dist < 35 then flee() end
    elseif key == "loseChase" then
        if targeted and dist <= (quest.armRadius or 45) then
            task.wait(0.1)
            flee()
            escapeUntil = os.clock() + 4
        elseif os.clock() > waitUntil then
            questStatus:Set("กำลังเข้าไปให้ผีเห็น")
            warpNear(monster, 38, false)
            waitUntil = os.clock() + 1
        end
    elseif key == "closeCall" then
        if armedAt then
            flee()
            escapeUntil, armedAt = os.clock() + (quest.escapeTime or 4) + 2, nil
        elseif os.clock() > waitUntil then
            questStatus:Set("กำลังเฉียดผี")
            if warpNear(monster, (quest.radius or 28) - 6, false) then armedAt = os.clock() end
        end
    elseif key == "hide" then
        questStatus:Set("กำลังซ่อนใกล้ผี")
        if dist < 25 or dist > (quest.radius or 60) - 5 or not blocked(monster, root.Position) then
            if not warpNear(monster, 40, true) then questStatus:Set("หาที่ซ่อนไม่เจอ รอก่อน") end
        end
    elseif key == "chase" then
        questStatus:Set("กำลังล่อให้ผีไล่")
        if dist < 25 or dist > (quest.chaseRadius or 80) - 10 then
            warpNear(monster, 50, false)
        end
    else
        questStatus:Set("ยังไม่รองรับเควสนี้")
    end
end

Quest:Toggle({ Title = "ทำทุกเควส", Flag = "quest_all", Default = false,
    Callback = function(on) auto.all = on end })
for _, info in ipairs(QUESTS) do
    local key = info[1]
    Quest:Toggle({ Title = info[2], Flag = "quest_" .. key, Default = false,
        Callback = function(on) auto[key] = on end })
end

task.spawn(function()
    while alive do
        task.wait(0.15)
        local ok, err = pcall(function()
            running = false
            local any = false
            for _, on in pairs(auto) do any = any or on end
            local quest = any and isPlaying() and currentQuest()

            if not quest or quest.kind ~= "fuse" or not enabled("fuse") then releaseRepair() end
            if not quest then
                guardRange = nil
                questStatus:Set(any and "รอเควสจากเกม" or "ยังไม่ได้เปิด")
                return
            end
            if warp.exit and openExit() then return end
            local folder = fuseFolder()
            if folder and folder:GetAttribute("Power") == "off" and warp.fuse and quest.kind ~= "fuse" then
                questStatus:Set("กำลังซ่อมกล่องฟิวส์ก่อน")
                return
            end
            questStep(quest)
        end)
        if not ok then warn("[K_1 HUB] quest: " .. tostring(err)) end
    end
end)

local PlayerTab = Window:Tab({ Title = "ผู้เล่น", Icon = "user" })
local Stamina = PlayerTab:Section({ Title = "สเตมิน่า", Icon = "battery", Side = "Left" })
local Moves = PlayerTab:Section({ Title = "สไลด์", Icon = "zap", Side = "Left" })

local movement
local addedBuff = false
local infinite = false

local function findMovement()
    local ok, result = pcall(function()
        local env = getrenv and getrenv().shared or shared
        return env.liar.controller("MovementController")
    end)
    if ok and type(result) == "table" then return result end
    if getgc then
        for _, t in ipairs(getgc(true)) do
            if type(t) == "table" and rawget(t, "AddBuff") and rawget(t, "RefillStamina") then
                return t
            end
        end
    end
    return nil
end

local function applyStamina()
    movement = movement or findMovement()
    if not movement then return false end
    return (pcall(function()
        if not movement:HasBuff("InfiniteStamina") then
            movement:AddBuff("InfiniteStamina", 1e9)
            movement:RefillStamina()
            addedBuff = true
        end
    end))
end

local function removeStamina()
    if movement and addedBuff then
        pcall(function() movement:RemoveBuff("InfiniteStamina") end)
        addedBuff = false
    end
end

Stamina:Toggle({ Title = "สเตมิน่าไม่จำกัด", Flag = "inf_stamina", Default = false,
    Callback = function(on)
        infinite = on
        if not on then
            removeStamina()
        elseif not applyStamina() then
            Library:Notify({ Title = "K_1 HUB", Content = "หาระบบสเตมิน่าของเกมไม่เจอ", Type = "Error" })
        end
    end })

task.spawn(function()
    while alive do
        task.wait(1)
        if infinite then applyStamina() end
    end
end)

local UserInputService = game:GetService("UserInputService")
local Flight = PlayerTab:Section({ Title = "บิน", Icon = "send", Side = "Left" })
local flyVelocity, flyAttachment

local function stopFly()
    if flyVelocity then flyVelocity:Destroy() end
    if flyAttachment then flyAttachment:Destroy() end
    flyVelocity, flyAttachment = nil, nil
end

local flyConnection = RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if not fly.on or not root or not humanoid or humanoid.Health <= 0 then
        stopFly()
        return
    end

    if not flyVelocity or flyAttachment.Parent ~= root then
        stopFly()
        flyAttachment = Instance.new("Attachment")
        flyAttachment.Parent = root
        flyVelocity = Instance.new("LinearVelocity")
        flyVelocity.Attachment0 = flyAttachment
        flyVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
        flyVelocity.MaxForce = math.huge
        flyVelocity.Parent = root
    end

    local camera = workspace.CurrentCamera.CFrame
    local move = humanoid.MoveDirection
    local forward = Vector3.new(camera.LookVector.X, 0, camera.LookVector.Z)
    local right = Vector3.new(camera.RightVector.X, 0, camera.RightVector.Z)
    local direction = Vector3.zero
    if forward.Magnitude > 0.01 and right.Magnitude > 0.01 then
        direction = camera.LookVector * move:Dot(forward.Unit)
            + camera.RightVector * move:Dot(right.Unit)
    end

    if not UserInputService:GetFocusedTextBox() then
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then direction += Vector3.yAxis end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then direction -= Vector3.yAxis end
    end

    if direction.Magnitude > 1 then direction = direction.Unit end
    flyVelocity.VectorVelocity = direction * fly.speed
end)

Flight:Toggle({ Title = "บิน", Flag = "fly", Default = false,
    Callback = function(on)
        fly.on = on
        if not on then stopFly() end
    end })
Flight:Slider({ Title = "ความเร็วบิน", Flag = "fly_speed", Min = 10, Max = 150, Step = 5, Default = fly.speed,
    Callback = function(v) fly.speed = v end })

local slide = { noCooldown = false, endless = false }
local originalConfig, patchedConfig
local run = { on = false, speed = 60 }

local function applyRun(config)
    config.maxSpeed = run.speed
    config.minSpeed = run.speed
    config.sprintMultiplier = 1
    config.backwardMultiplier = 1
    config.acceleration = 1000
    config.crouchMultiplier = originalConfig.crouchMultiplier * originalConfig.maxSpeed / run.speed
end

local function applySlide()
    local wanted = slide.noCooldown or slide.endless or run.on
    if wanted then movement = movement or findMovement() end
    if not movement or not movement.config then return not wanted end

    if patchedConfig and movement.config == patchedConfig then
        movement.config = originalConfig
    end
    if not wanted then return true end

    originalConfig = movement.config
    patchedConfig = table.clone(originalConfig)
    if slide.noCooldown then
        patchedConfig.slideCooldown = 0
        patchedConfig.slideStaminaCost = 0
    end
    if slide.endless then
        patchedConfig.slideMaxTime = math.huge
        patchedConfig.slideDecay = 0
        patchedConfig.slideEndMultiplier = 0
    end
    if run.on then
        applyRun(patchedConfig)
    end
    movement.config = patchedConfig
    return true
end

local function slideToggle(title, key, flag)
    Moves:Toggle({ Title = title, Flag = flag, Default = false,
        Callback = function(on)
            slide[key] = on
            local ok, applied = pcall(applySlide)
            if not (ok and applied) then
                Library:Notify({ Title = "K_1 HUB", Content = "หาระบบสไลด์ของเกมไม่เจอ", Type = "Error" })
            end
        end })
end

slideToggle("สไลด์ไม่มีคูลดาวน์", "noCooldown", "slide_nocd")
slideToggle("สไลด์ยาวไม่จำกัด", "endless", "slide_endless")

local Running = PlayerTab:Section({ Title = "วิ่ง", Icon = "zap", Side = "Right" })

Running:Toggle({ Title = "วิ่งเร็ว", Flag = "fast_run", Default = false,
    Callback = function(on)
        run.on = on
        local ok, applied = pcall(applySlide)
        if not (ok and applied) then
            Library:Notify({ Title = "K_1 HUB", Content = "หาระบบวิ่งของเกมไม่เจอ", Type = "Error" })
        end
    end })
Running:Slider({ Title = "ความเร็ววิ่ง", Flag = "run_speed", Min = 45, Max = 120, Step = 5, Default = run.speed,
    Callback = function(v)
        run.speed = v
        if run.on then pcall(applySlide) end
    end })

local Jump = PlayerTab:Section({ Title = "กระโดด", Icon = "arrow-up", Side = "Right" })
local jump = { on = false, power = 80 }
local jumpConnection, characterConnection

local function hookJump(char)
    if jumpConnection then jumpConnection:Disconnect() end
    local humanoid = char:WaitForChild("Humanoid", 10)
    local root = char:WaitForChild("HumanoidRootPart", 10)
    if not humanoid or not root then return end

    jumpConnection = humanoid.StateChanged:Connect(function(_, state)
        if not jump.on or state ~= Enum.HumanoidStateType.Jumping then return end
        task.defer(function()
            local velocity = root.AssemblyLinearVelocity
            root.AssemblyLinearVelocity = Vector3.new(velocity.X, jump.power, velocity.Z)
        end)
    end)
end

characterConnection = LocalPlayer.CharacterAdded:Connect(hookJump)
if LocalPlayer.Character then task.spawn(hookJump, LocalPlayer.Character) end

Jump:Toggle({ Title = "กระโดดสูง", Flag = "high_jump", Default = false,
    Callback = function(on) jump.on = on end })
Jump:Slider({ Title = "แรงกระโดด", Flag = "jump_power", Min = 50, Max = 150, Step = 5, Default = jump.power,
    Callback = function(v) jump.power = v end })

task.spawn(function()
    while alive do
        task.wait(0.5)
        if run.on or slide.noCooldown or slide.endless then
            pcall(function()
                movement = movement or findMovement()
                if not movement or not movement.config then return end
                if movement.config ~= patchedConfig then
                    applySlide()
                elseif run.on then
                    applyRun(patchedConfig)
                end
            end)
        end
    end
end)

local stopEmote
do
    local Section = PlayerTab:Section({ Title = "อีโมต", Icon = "rbxassetid://139030713188849", Side = "Right" })
    local enabled, running = false, true
    local controller, originalStop, lastEmote

    local function getController()
        controller = controller or gameController("EmoteController")
        return controller
    end

    local chosen
    local ids = {}

    local function ownedNames()
        local names = {}
        table.clear(ids)
        pcall(function()
            local emotes = getController()
            local config = emotes:getConfig()
            for _, id in ipairs(emotes:getOwned()) do
                local info = config.get(id)
                local name = info and info.name or id
                if ids[name] then name = name .. " (" .. id .. ")" end
                ids[name] = id
                table.insert(names, name)
            end
        end)
        return names
    end

    local function playById(id)
        for slot, equipped in pairs(controller:getSlots()) do
            if equipped == id then
                controller:play(slot)
                return
            end
        end
        if controller:equip(1, id) then
            controller:play(1)
        end
    end

    local initial = ownedNames()
    local shownList = table.concat(initial, "|")
    local dropdown = Section:Dropdown({ Title = "เลือกอีโมต", Values = initial, AllowNone = true,
        Placeholder = "ใช้อันล่าสุดจากวงล้อ", Flag = "emote_choice",
        Callback = function(name) chosen = name end })

    local function release()
        if controller and enabled then
            rawset(controller, "stop", originalStop)
        end
        enabled = false
    end

    Section:Toggle({ Title = "เล่นอีโมตต่อเนื่อง", Flag = "auto_emote", Default = false,
        Callback = function(on)
            if on then
                if not getController() then
                    Library:Notify({ Title = "K_1 HUB", Content = "หาระบบอีโมตของเกมไม่เจอ", Type = "Error" })
                    return
                end
                if not enabled then
                    originalStop = rawget(controller, "stop")
                    rawset(controller, "stop", function() end)
                    enabled = true
                    lastEmote = controller:getCurrent()
                end
                task.spawn(function()
                    pcall(function()
                        local id = chosen and ids[chosen]
                        if id and controller:getCurrent() ~= id then playById(id) end
                    end)
                end)
            elseif enabled then
                release()
                lastEmote = nil
                pcall(function() controller:stop() end)
            end
        end })

    task.spawn(function()
        local ticks = 0
        while running do
            task.wait(0.8)
            ticks += 1
            if ticks % 6 == 0 then
                local names = ownedNames()
                local joined = table.concat(names, "|")
                if joined ~= shownList and running then
                    shownList = joined
                    pcall(function() dropdown:Refresh(names, true) end)
                end
            end
            if enabled then
                pcall(function()
                    local current = controller:getCurrent()
                    local target = chosen and ids[chosen]
                    if not target then
                        if current then
                            lastEmote = current
                            return
                        end
                        target = lastEmote
                    end
                    if target and current ~= target then playById(target) end
                end)
            end
        end
    end)

    stopEmote = function()
        running = false
        release()
    end
end

local Lighting = game:GetService("Lighting")
local Vision = PlayerTab:Section({ Title = "การมองเห็น", Icon = "sun", Side = "Right" })
local bright = { on = false, level = 2 }
local saved = {}

local function override(inst, property, value)
    local data = saved[inst]
    if not data then
        data = { game = {}, mine = {} }
        saved[inst] = data
    end
    local current = inst[property]
    if data.game[property] == nil or current ~= data.mine[property] then
        data.game[property] = current
    end
    inst[property] = value
    data.mine[property] = inst[property]
end

local function restoreLight()
    for inst, data in pairs(saved) do
        for property, value in pairs(data.game) do
            pcall(function() inst[property] = value end)
        end
    end
    table.clear(saved)
end

local lightConnection = RunService.RenderStepped:Connect(function()
    if not bright.on then return end
    local white = Color3.fromRGB(200, 200, 200)
    override(Lighting, "GlobalShadows", false)
    override(Lighting, "Ambient", white)
    override(Lighting, "OutdoorAmbient", white)
    override(Lighting, "Brightness", bright.level)
    override(Lighting, "ExposureCompensation", 0)
    override(Lighting, "FogStart", 100000)
    override(Lighting, "FogEnd", 100000)
    local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
    if atmosphere then override(atmosphere, "Density", 0) end
end)

Vision:Toggle({ Title = "มองเห็นในที่มืด", Flag = "fullbright", Default = false,
    Callback = function(on)
        bright.on = on
        if not on then restoreLight() end
    end })
Vision:Slider({ Title = "ความสว่าง", Flag = "bright_level", Min = 1, Max = 5, Default = bright.level,
    Callback = function(v) bright.level = v end })

local noShake = false
local cameraController
local patchedViews = {}

local function restoreShake()
    for view, original in pairs(patchedViews) do
        rawset(view, "jump", original.jump)
        rawset(view, "land", original.land)
    end
    table.clear(patchedViews)
end

local function applyNoShake()
    return (pcall(function()
        if not cameraController then
            local env = getrenv and getrenv().shared or shared
            cameraController = env.liar.controller("CameraController")
        end
        local view = cameraController.views.first
        if view and not patchedViews[view] then
            patchedViews[view] = { jump = rawget(view, "jump"), land = rawget(view, "land") }
            rawset(view, "jump", function() end)
            rawset(view, "land", function() end)
        end
    end))
end

Vision:Toggle({ Title = "ปิดจอสั่นตอนกระโดด", Flag = "no_jump_shake", Default = false,
    Callback = function(on)
        noShake = on
        if not on then
            restoreShake()
        elseif not applyNoShake() then
            Library:Notify({ Title = "K_1 HUB", Content = "หาระบบกล้องของเกมไม่เจอ", Type = "Error" })
        end
    end })

task.spawn(function()
    while alive do
        task.wait(1)
        if noShake then applyNoShake() end
    end
end)

local autoRespawn = false
local gameplayController

Respawn:Toggle({ Title = "เกิดใหม่อัตโนมัติ", Flag = "auto_respawn", Default = false,
    Callback = function(on) autoRespawn = on end })

task.spawn(function()
    while alive do
        task.wait(1)
        if autoRespawn then
            local ok, err = pcall(function()
                if not gameplayController then
                    local env = getrenv and getrenv().shared or shared
                    gameplayController = env.liar.controller("GameplayController")
                end
                if gameplayController:getLife() == "dead" and gameplayController:respawnIn() <= 0 then
                    gameplayController:respawn()
                end
            end)
            if not ok then warn("[K_1 HUB] respawn: " .. tostring(err)) end
        end
    end
end)

local Timer = Tab:Section({ Title = "เวลารอบ", Icon = "clock", Side = "Right" })
local timerText = Timer:Label({ Text = "รอข้อมูลรอบ" })
local showTimer = false
local roundState

local timerGui = Instance.new("ScreenGui")
timerGui.Name = "RoundTimer"
timerGui.ResetOnSpawn = false
timerGui.Enabled = false
timerGui.Parent = holder

local timerLabel = Instance.new("TextLabel")
timerLabel.AnchorPoint = Vector2.new(0.5, 0)
timerLabel.Position = UDim2.new(0.5, 0, 0, 60)
timerLabel.Size = UDim2.fromOffset(280, 30)
timerLabel.BackgroundTransparency = 1
timerLabel.Font = Enum.Font.GothamBold
timerLabel.TextSize = 18
timerLabel.TextColor3 = Color3.new(1, 1, 1)
timerLabel.TextStrokeTransparency = 0.2
timerLabel.Parent = timerGui

local function roundText()
    if not roundState then
        local env = getrenv and getrenv().shared or shared
        roundState = env.liar.controller("StateController")
    end
    local round = roundState.round:get()
    if not round then return "รอข้อมูลรอบ" end

    local left
    if round.duration and round.duration > 0 then
        left = math.max(0, round.startedAt + round.duration - workspace:GetServerTimeNow())
    end
    local time = left and string.format("%d:%02d", math.floor(left / 60), math.floor(left % 60)) or "-"

    if round.phase == "battle" then
        return "ทางออกเปิดใน " .. time
    elseif round.phase == "escape" then
        return "ทางออกเปิดแล้ว! เหลือ " .. time
    elseif round.phase == "intermission" or round.phase == "starting" then
        return "รอบกำลังจะเริ่ม " .. time
    end
    return "จบรอบแล้ว"
end

Timer:Toggle({ Title = "แสดงเวลาบนจอ", Flag = "round_timer", Default = false,
    Callback = function(on)
        showTimer = on
        timerGui.Enabled = on
    end })

task.spawn(function()
    while alive do
        task.wait(0.5)
        local ok, text = pcall(roundText)
        text = ok and text or "อ่านเวลาของเกมไม่ได้"
        if alive then
            timerText:Set(text)
            timerLabel.Text = text
        end
    end
end)

local Phase = PlayerTab:Section({ Title = "ทะลุกำแพง", Icon = "ghost", Side = "Left" })
local noclip = false
local phased = {}

local function restoreClip()
    for part in pairs(phased) do
        if part.Parent then part.CanCollide = true end
    end
    table.clear(phased)
end

local clipConnection = RunService.Stepped:Connect(function()
    if not noclip then return end
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.CanCollide then
            phased[part] = true
            part.CanCollide = false
        end
    end
end)

Phase:Toggle({ Title = "เดินทะลุกำแพง", Flag = "noclip", Default = false,
    Callback = function(on)
        noclip = on
        if not on then restoreClip() end
    end })

local stopEvents
do
    local EventTab = Window:Tab({ Title = "กิจกรรม", Icon = "gift" })
    local GiftSection = EventTab:Section({ Title = "ของขวัญ", Icon = "gift", Side = "Left" })
    local Monster = EventTab:Section({ Title = "ผี Mortalis", Icon = "ghost", Side = "Right" })
    local Shop = EventTab:Section({ Title = "เกล็ดหิมะ", Icon = "rbxassetid://79706198189318", Side = "Right" })

    local on = { esp = false, collect = false, freeze = false }
    local status = { Set = function() end }
    local lockable = {}
    local LOCK_TEXT = "ใช้งานไม่ได้ รอด่านที่เก็บของขวัญได้"
    local eventMap = false
    local markers = {}
    local frozenRoot
    local tried = {}

    local markerFolder = Instance.new("Folder")
    markerFolder.Name = "EventMarkers"
    markerFolder.Parent = holder

    local function gifts()
        return gameController("GiftsController")
    end

    local function removeMarker(key)
        local m = markers[key]
        if not m then return end
        m.gui:Destroy()
        m.part:Destroy()
        markers[key] = nil
    end

    local function mark(key, position, text, color)
        local m = markers[key]
        if not m then
            local part = Instance.new("Part")
            part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch = true, false, false, false
            part.Transparency = 1
            part.Size = Vector3.one
            part.Parent = workspace.CurrentCamera
            local gui = Instance.new("BillboardGui")
            gui.AlwaysOnTop = true
            gui.Size = UDim2.fromOffset(160, 36)
            gui.Adornee = part
            gui.Parent = markerFolder
            local label = Instance.new("TextLabel")
            label.BackgroundTransparency = 1
            label.Size = UDim2.fromScale(1, 1)
            label.Font = Enum.Font.GothamBold
            label.TextSize = 14
            label.TextStrokeTransparency = 0.3
            label.Parent = gui
            m = { part = part, gui = gui, label = label }
            markers[key] = m
        end
        m.part.Position = position
        m.label.TextColor3 = color
        m.label.Text = text .. "\n" .. math.floor((position - myPosition()).Magnitude) .. " studs"
    end

    local function updateMarkers()
        local controller = on.esp and gifts()
        local seen = {}
        if controller then
            for id, gift in pairs(controller.gifts) do
                seen[id] = true
                mark(id, gift.cframe.Position, "ของขวัญ", Color3.fromRGB(255, 90, 160))
            end
            if controller.boothAt then
                seen.booth = true
                mark("booth", controller.boothAt, "บูธส่งของขวัญ", Color3.fromRGB(120, 230, 255))
            end
        end
        for key in pairs(markers) do
            if not seen[key] then removeMarker(key) end
        end
    end

    local function unfreeze()
        if frozenRoot then
            frozenRoot.Anchored = false
            frozenRoot = nil
        end
    end

    local function landed(position)
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = { LocalPlayer.Character, markerFolder }
        params.RespectCanCollide = true
        return workspace:Raycast(position + Vector3.new(0, 4, 0), Vector3.new(0, -18, 0), params) ~= nil
    end

    local askingSince = nil

    local function unstick(controller)
        if controller.asking then
            askingSince = askingSince or os.clock()
            if os.clock() - askingSince > 4 then
                controller.asking, controller.askAt, askingSince = false, 0, nil
            end
        else
            askingSince = nil
        end
        pcall(function() controller:_wake() end)
    end

    local function startPoint(center, size)
        local radius = math.max(size.X, size.Z) / 2 + 8
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        local ignore = { markerFolder, workspace:FindFirstChild("Monster") }
        for _, player in ipairs(Players:GetPlayers()) do
            if player.Character then table.insert(ignore, player.Character) end
        end
        params.FilterDescendantsInstances = ignore
        params.RespectCanCollide = true
        local fallback
        for k = 0, 7 do
            local a = k / 8 * math.pi * 2
            local spot = center + Vector3.new(math.cos(a), 0, math.sin(a)) * radius
            local floor = workspace:Raycast(spot + Vector3.new(0, 4, 0), Vector3.new(0, -20, 0), params)
            if floor then
                local start = floor.Position + Vector3.new(0, 3, 0)
                fallback = fallback or start
                local goal = Vector3.new(center.X, start.Y, center.Z)
                if not workspace:Raycast(start, goal - start, params) then return start end
            end
        end
        return fallback
    end

    local function walkInto(controller, center, going)
        local movement = gameController("MovementController")
        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local humanoid = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid then return end

        local function heading()
            local offset = Vector3.new(center.X - root.Position.X, 0, center.Z - root.Position.Z)
            return offset.Magnitude > 0.5 and offset.Unit or Vector3.zero, offset.Magnitude
        end

        local oldInput, oldDirection
        if movement then
            oldInput = rawget(movement, "_getInputVector")
            oldDirection = rawget(movement, "_inputToWorldDir")
            rawset(movement, "_getInputVector", function() return Vector3.new(0, 0, 1) end)
            rawset(movement, "_inputToWorldDir", function() return (heading()) end)
        end

        local started = os.clock()
        pcall(function()
            while on.collect and root.Parent and going() and os.clock() - started < 6 do
                local _, dist = heading()
                if dist < 1.5 then break end
                if not movement then humanoid:MoveTo(center) end
                unstick(controller)
                RunService.Heartbeat:Wait()
            end
        end)

        if movement then
            rawset(movement, "_getInputVector", oldInput)
            rawset(movement, "_inputToWorldDir", oldDirection)
        end
    end

    local function deliver(controller)
        local zone, size = controller.zone, controller.zoneSize
        local center = zone.Position
        if not safe(center) then
            status:Set("ผีอยู่ใกล้บูธ รอก่อน")
            return
        end
        local start = startPoint(center, size)
        if not start then
            status:Set("หาจุดเดินเข้าบูธไม่เจอ")
            return
        end
        status:Set("ไปส่งของขวัญ " .. controller.bag .. " ชิ้น")
        teleport(start, center)
        task.wait(1.5)
        walkInto(controller, center, function() return (controller.bag or 0) > 0 end)
        local waited = os.clock()
        while (controller.bag or 0) > 0 and os.clock() - waited < 2 do
            unstick(controller)
            task.wait(0.2)
        end
    end

    local function collectStep()
        local controller = gifts()
        if not controller then
            status:Set("หาระบบของขวัญไม่เจอ")
            return
        end
        if not isPlaying() then
            status:Set("รอเข้ารอบ")
            table.clear(tried)
            return
        end
        local folder = fuseFolder()
        if warp.fuse and folder and folder:GetAttribute("Power") == "off" then
            status:Set("ซ่อมกล่องฟิวส์ก่อน")
            return
        end
        unstick(controller)

        local bag, capacity = controller.bag or 0, controller:capacity() or 1
        local best, bestDist, bestId = nil, math.huge, nil
        if bag < capacity then
            local me = myPosition()
            for id, gift in pairs(controller.gifts) do
                local position = gift.cframe.Position
                local dist = (position - me).Magnitude
                local ready = not tried[id] or os.clock() > tried[id]
                if dist < bestDist and ready and safe(position) and landed(position) then
                    best, bestDist, bestId = position, dist, id
                end
            end
        end

        if best then
            status:Set("ไปเก็บของขวัญ (" .. bag .. "/" .. capacity .. ")")
            local function waiting() return controller.gifts[bestId] ~= nil end
            local start = startPoint(best, Vector3.new(8, 0, 8))
            if start then
                teleport(start, best)
                task.wait(1)
                walkInto(controller, best, waiting)
            else
                teleport(best)
            end
            local started = os.clock()
            while waiting() and os.clock() - started < 1.5 do
                unstick(controller)
                task.wait(0.2)
            end
            tried[bestId] = controller.gifts[bestId] and os.clock() + 8 or nil
        elseif bag > 0 and controller.zone then
            deliver(controller)
        else
            status:Set("รอของขวัญตก")
        end
    end

    lockable[#lockable + 1] = GiftSection:Toggle({ Title = "ESP ของขวัญและบูธ", Flag = "event_esp", Default = false,
        Callback = function(v) on.esp = v end })
    lockable[#lockable + 1] = GiftSection:Toggle({ Title = "เก็บและส่งของขวัญอัตโนมัติ", Flag = "event_collect", Default = false,
        Callback = function(v) on.collect = v end })

    lockable[#lockable + 1] = Monster:Toggle({ Title = "หยุดนิ่งตอน Peekaboo มอง", Flag = "event_freeze", Default = false,
        Callback = function(v)
            on.freeze = v
            if not v then unfreeze() end
        end })
    lockable[#lockable + 1] = Monster:Button({ Title = "รับเกล็ดหิมะจาก Santa (จะโดนจับ)", Icon = "gift",
        Callback = function()
            local controller = gifts()
            local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local folder = workspace:FindFirstChild("Monster")
            local santa = folder and folder:FindFirstChildWhichIsA("Model")
            local body = santa and santa:FindFirstChild("HumanoidRootPart")
            local problem
            if not root or not isPlaying() then
                problem = "ต้องอยู่ในรอบ"
            elseif not openExit() or not body or santa:GetAttribute("MonsterKind") ~= "Mortalis" then
                problem = "ใช้ได้ตอน Mortalis เป็น Santa (ทางออกเปิด)"
            elseif controller and (controller.bag or 0) > 0 then
                problem = "ส่งของขวัญที่ถืออยู่ก่อน"
            end
            if problem then
                Library:Notify({ Title = "K_1 HUB", Content = problem, Type = "Warning" })
                return
            end
            teleport(body.Position + body.CFrame.LookVector * 3, body.Position)
        end })

    lockable[#lockable + 1] = Shop:Button({ Title = "เปิดกล่องของขวัญ 1 กล่อง", Icon = "gift",
        Callback = function()
            task.spawn(function()
                local ok, success, _, message = pcall(function()
                    return gameController("WinterController"):open()
                end)
                local opened = ok and success
                Library:Notify({ Title = "K_1 HUB",
                    Content = opened and "เปิดกล่องแล้ว" or (ok and message or "เปิดกล่องไม่ได้"),
                    Type = opened and "Success" or "Warning" })
            end)
        end })

    local freezeConnection = RunService.Heartbeat:Connect(function()
        local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if eventMap and on.freeze and root and LocalPlayer:GetAttribute("PeekabooWatched") == true then
            if not frozenRoot then
                frozenRoot = root
                root.AssemblyLinearVelocity = Vector3.zero
                root.Anchored = true
            end
        else
            unfreeze()
        end
    end)

    local function isEventMap()
        local map = workspace:FindFirstChild("Map")
        if map and map:FindFirstChild("GiftsGive") then return true end
        local controller = gifts()
        return controller ~= nil and controller.boothAt ~= nil
    end

    local function setLocked(locked)
        for _, element in ipairs(lockable) do
            pcall(function() element:SetLocked(locked, LOCK_TEXT) end)
        end
        pcall(function()
            EventTab:SetTitle(locked and "กิจกรรม 🔒" or "กิจกรรม")
            if locked and Window.Selected == EventTab then Tab:Select() end
        end)
        if locked then status:Set(LOCK_TEXT) else status:Set("รอของขวัญตก") end
    end
    setLocked(true)

    local originalSelect = rawget(Window, "SelectTab")
    local selectTab = Window.SelectTab
    rawset(Window, "SelectTab", function(window, tab, ...)
        if not eventMap and (tab == EventTab or tab == EventTab.Id or tab == EventTab.Title) then
            Library:Notify({ Title = "K_1 HUB", Content = LOCK_TEXT, Type = "Warning", Duration = 3 })
            return
        end
        return selectTab(window, tab, ...)
    end)

    local running = true
    task.spawn(function()
        while running do
            task.wait(0.3)
            local ok, err = pcall(function()
                local now = isEventMap()
                if now ~= eventMap then
                    eventMap = now
                    setLocked(not now)
                end
                if not eventMap then
                    for key in pairs(markers) do removeMarker(key) end
                    return
                end
                updateMarkers()
                if on.collect and LocalPlayer:GetAttribute("PeekabooWatched") ~= true then
                    collectStep()
                end
            end)
            if not ok then warn("[K_1 HUB] event: " .. tostring(err)) end
        end
    end)

    local autoOpen = false
    lockable[#lockable + 1] = Shop:Toggle({ Title = "เปิดกล่องอัตโนมัติเมื่อหิมะพอ", Flag = "event_auto_open", Default = false,
        Callback = function(v) autoOpen = v end })
    pcall(function() lockable[#lockable]:SetLocked(not eventMap, LOCK_TEXT) end)

    task.spawn(function()
        while running do
            task.wait(2)
            if autoOpen and eventMap then
                local ok, err = pcall(function()
                    local winter = gameController("WinterController")
                    local env = getrenv and getrenv().shared or shared
                    local cost = env.liar.cfg("Winter").cost(winter:owned())
                    if not cost or winter:snow() < cost then return end
                    local opened, _, message = winter:open()
                    Library:Notify({ Title = "K_1 HUB",
                        Content = opened and "เปิดกล่องของขวัญแล้ว" or message,
                        Type = opened and "Success" or "Warning", Duration = 3 })
                    task.wait(opened and 4 or 30)
                end)
                if not ok then warn("[K_1 HUB] open gift: " .. tostring(err)) end
            end
        end
    end)

    stopEvents = function()
        rawset(Window, "SelectTab", originalSelect)
        running = false
        on.esp, on.collect, on.freeze = false, false, false
        freezeConnection:Disconnect()
        unfreeze()
        for key in pairs(markers) do removeMarker(key) end
    end
end

local elapsed = 0
local connection = RunService.Heartbeat:Connect(function(dt)
    elapsed += dt
    if elapsed < 0.1 then return end
    elapsed = 0
    update()
end)

Library:OnUnload(function()
    alive = false
    stopEmote()
    stopEvents()
    noclip = false
    clipConnection:Disconnect()
    restoreClip()
    autoRespawn = false
    noShake = false
    restoreShake()
    table.clear(auto)
    running = false
    runnerConnection:Disconnect()
    guardConnection:Disconnect()
    stopRunner()
    jump.on = false
    characterConnection:Disconnect()
    if jumpConnection then jumpConnection:Disconnect() end
    fly.on = false
    flyConnection:Disconnect()
    stopFly()
    warp.exit, warp.fuse = false, false
    infinite = false
    removeStamina()
    slide.noCooldown, slide.endless, run.on = false, false, false
    pcall(applySlide)
    bright.on = false
    lightConnection:Disconnect()
    restoreLight()
    connection:Disconnect()
    if sessionConnection then sessionConnection:Disconnect() end
    table.clear(objects)
    holder:Destroy()
end)

Library:Notify({ Title = "K_1 HUB", Content = "โหลดเสร็จแล้ว", Type = "Success", Duration = 4 })
