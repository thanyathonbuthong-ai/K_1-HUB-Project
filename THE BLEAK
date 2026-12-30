local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/thanyathonbuthong-ai/UI/refs/heads/main/UI%20KIM%20(1.0)"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local alive = true
local connections = {}
local categories = {}

local holder
local function getHolder()
    if holder and holder.Parent then return holder end
    holder = Instance.new("ScreenGui")
    holder.Name = "K1_GhostESP_Objects"
    holder.ResetOnSpawn = false
    if not pcall(function() holder.Parent = gethui() end) then
        if not pcall(function() holder.Parent = game:GetService("CoreGui") end) then
            holder.Parent = LocalPlayer:WaitForChild("PlayerGui")
        end
    end
    return holder
end

local ROUND_PHASES = { Reveal = true, Release = true, Hunt = true }
local function roundActive()
    return ROUND_PHASES[ReplicatedStorage:GetAttribute("Phase")] == true
end

local function rootOf(character)
    return character:FindFirstChild("HumanoidRootPart")
        or character.PrimaryPart
        or character:FindFirstChild("Head")
        or character:FindFirstChildWhichIsA("BasePart", true)
end

local function everyone()
    local list = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(list, { source = player, name = player.DisplayName, character = player.Character })
        end
    end
    local bots = ReplicatedStorage:FindFirstChild("Roster")
    if bots then
        for _, bot in ipairs(bots:GetChildren()) do
            if bot:IsA("Folder") then
                local ref = bot:FindFirstChild("Character")
                table.insert(list, {
                    source = bot,
                    name = bot:GetAttribute("DisplayName") or bot.Name,
                    character = ref and ref.Value,
                    isBot = true,
                })
            end
        end
    end
    return list
end

local function playerTargets(wantMonster)
    local list = {}
    for _, entry in ipairs(everyone()) do
        local player, character = entry.source, entry.character
        local root = character and character.Parent and rootOf(character)
        if not root then continue end
        if player:GetAttribute("Ghost") or character:GetAttribute("Ghost") then continue end
        if player:GetAttribute("Dead") and player:GetAttribute("InRound") then continue end

        local role = player:GetAttribute("Role")
        local body = character:FindFirstChild("MonsterBody")
        local isMonster = role == "Monster" or (role == nil and body ~= nil)
        if isMonster ~= wantMonster then continue end
        if not isMonster and not (player:GetAttribute("InRound") or role == "Survivor") then continue end

        list[player] = {
            name = entry.name,
            adornee = (isMonster and body) or character,
            anchor = root,
            position = root.Position,
            ammo = not isMonster and player:GetAttribute("TaserAmmo") or 0,
        }
    end
    return list
end

local function dumpPlayers()
    print("[K_1 HUB] Phase =", ReplicatedStorage:GetAttribute("Phase"))
    for _, entry in ipairs(everyone()) do
        local player, character = entry.source, entry.character
        local shell = character and character:FindFirstChild("SuitShell")
        print("[K_1 HUB]", entry.name, "bot=" .. tostring(entry.isBot == true),
            "Role=" .. tostring(player:GetAttribute("Role")),
            "InRound=" .. tostring(player:GetAttribute("InRound")),
            "Dead=" .. tostring(player:GetAttribute("Dead")),
            "Ghost=" .. tostring(player:GetAttribute("Ghost")),
            "char=" .. tostring(character ~= nil),
            "root=" .. tostring(character ~= nil and rootOf(character) ~= nil),
            "suit=" .. tostring(shell and #shell:GetChildren()),
            "monsterBody=" .. tostring(character ~= nil and character:FindFirstChild("MonsterBody") ~= nil))
    end
end

local function taserView(position)
    local camera = workspace.CurrentCamera
    local folder = camera and camera:FindFirstChild("TaserFx")
    if not folder then return nil end
    for _, child in ipairs(folder:GetChildren()) do
        if child.Name == "TaserPickupView" and (child:GetPivot().Position - position).Magnitude < 1.5 then
            return child
        end
    end
    return nil
end

local function taserTargets()
    local list = {}
    for _, model in ipairs(CollectionService:GetTagged("TaserPickup")) do
        if not model:IsA("Model") or not model:IsDescendantOf(workspace) or model:GetAttribute("Taken") then
            continue
        end
        local position = model:GetPivot().Position
        list[model] = {
            name = "ปืนช็อตไฟฟ้า",
            adornee = taserView(position) or model,
            anchor = model.PrimaryPart or model,
            position = position,
        }
    end
    return list
end

local function mapFolder(name)
    local map = workspace:FindFirstChild("Map")
    return map and map:FindFirstChild(name)
end

local function coinTargets()
    local list = {}
    local folder = mapFolder("Coins")
    if not folder or LocalPlayer:GetAttribute("Role") == "Monster" then return list end
    for _, coin in ipairs(folder:GetChildren()) do
        if coin:IsA("BasePart") and coin.Transparency < 1 then
            list[coin] = { name = "เหรียญ", adornee = coin, anchor = coin, position = coin.Position }
        end
    end
    return list
end

local function itemTargets()
    local list = taserTargets()
    local folder = mapFolder("Pickups")
    if not folder then return list end
    for _, item in ipairs(folder:GetChildren()) do
        if item:IsA("PVInstance") and not CollectionService:HasTag(item, "TaserPickup") and not item:GetAttribute("Taken") then
            list[item] = { name = item.Name, adornee = item, anchor = item, position = item:GetPivot().Position }
        end
    end
    return list
end

local function spiritTargets()
    local list = {}
    for _, entry in ipairs(everyone()) do
        local player, character = entry.source, entry.character
        local root = character and character.Parent and rootOf(character)
        if root and (player:GetAttribute("Ghost") or character:GetAttribute("Ghost")) then
            list[player] = { name = "วิญญาณ: " .. entry.name, adornee = character, anchor = root, position = root.Position }
        end
    end
    return list
end

local function corpseTargets()
    local list = {}
    local map = workspace:FindFirstChild("Map")
    if not map then return list end
    for _, body in ipairs(map:GetChildren()) do
        if body:IsA("Model") and string.sub(body.Name, 1, 5) == "Body_" then
            local root = body:FindFirstChild("UpperTorso") or rootOf(body)
            if root then
                list[body] = { name = "ศพ: " .. string.sub(body.Name, 6), adornee = body, anchor = root, position = root.Position }
            end
        end
    end
    return list
end

local function muteTasedGlow(adornee)
    local camera = workspace.CurrentCamera
    local folder = camera and camera:FindFirstChild("TaserFx")
    if not folder then return false end
    local found = false
    for _, child in ipairs(folder:GetChildren()) do
        local target = child.Name == "TasedGlow" and child:IsA("Highlight") and child.Adornee
        if target and (target == adornee or target:IsDescendantOf(adornee) or adornee:IsDescendantOf(target)) then
            child.Enabled = false
            found = true
        end
    end
    return found
end

local REVEAL = 0.99
local RENDER_KEY = "K1_GhostReveal"
local revealed = {}

local function forceReveal(part)
    if part.LocalTransparencyModifier ~= REVEAL then
        part.LocalTransparencyModifier = REVEAL
    end
end

local function reveal(character)
    local data = revealed[character]
    if not data then
        data = { parts = {} }
        revealed[character] = data
    end
    for _, part in ipairs(character:GetDescendants()) do
        if (part:IsA("BasePart") or part:IsA("Decal")) and part.Name ~= "HumanoidRootPart" and not data.parts[part] then
            data.parts[part] = part:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function()
                if revealed[character] == data then forceReveal(part) end
            end)
            forceReveal(part)
        end
    end
    local silhouette = character:FindFirstChild("GhostSil")
    if silhouette and silhouette:IsA("Highlight") and silhouette.Adornee then
        silhouette.Adornee = nil
        data.silhouette = silhouette
    end
end

local function unreveal(character)
    local data = revealed[character]
    if not data then return end
    revealed[character] = nil

    local value = 0
    if character:GetAttribute("Ghost") then
        local mine = LocalPlayer.Character
        value = (mine and mine:GetAttribute("Ghost")) and REVEAL or 1
    end
    for part, connection in pairs(data.parts) do
        connection:Disconnect()
        part.LocalTransparencyModifier = value
    end
    if data.silhouette and data.silhouette.Parent then
        data.silhouette.Adornee = character
    end
end

RunService:BindToRenderStep(RENDER_KEY, Enum.RenderPriority.Last.Value, function()
    for _, data in pairs(revealed) do
        for part in pairs(data.parts) do
            forceReveal(part)
        end
    end
end)

local TASER_ICON = "rbxassetid://114299176023428"

local function bagTargets()
    local list = playerTargets(false)
    for key, target in pairs(list) do
        if target.ammo <= 0 then list[key] = nil end
    end
    return list
end

local Window = Library:CreateWindow({
    Title = "K_1 HUB",
    Subtitle = "MAP THE BLEAK",
    Folder = "K_1_HUB_GhostESP",
    GuiName = "K1_GhostESP",
    MenuButton = true,
    Icon = "rbxassetid://118938233860663",
})

local HUB_ICON = "rbxassetid://118938233860663"
local HUB_GUI = "K1_GhostESP"

local function enlargeHubIcon(image)
    if image.Image ~= HUB_ICON then return end
    local width, height = image.Size.X, image.Size.Y
    if width.Scale ~= 0 or height.Scale ~= 0 or width.Offset <= 0 or width.Offset ~= height.Offset then return end
    local target = math.min(math.floor(width.Offset * 1.6 + 0.5), 50)
    if target <= width.Offset then return end
    image.Size = UDim2.fromOffset(target, target)
end

local function scanHubIcons(gui)
    for _, inst in ipairs(gui:GetDescendants()) do
        if inst:IsA("ImageLabel") then
            enlargeHubIcon(inst)
        end
    end
    table.insert(connections, gui.DescendantAdded:Connect(function(inst)
        if inst:IsA("ImageLabel") then
            task.defer(enlargeHubIcon, inst)
        end
    end))
end

local function scanHost(host)
    for _, gui in ipairs(host:GetChildren()) do
        if gui:IsA("ScreenGui") and string.sub(gui.Name, 1, #HUB_GUI) == HUB_GUI then
            scanHubIcons(gui)
        end
    end
end

task.spawn(function()
    if gethui then
        local ok, hui = pcall(gethui)
        if ok and hui then scanHost(hui) end
    end
    pcall(scanHost, game:GetService("CoreGui"))
    pcall(scanHost, LocalPlayer:FindFirstChild("PlayerGui"))
end)

local ENGLISH = {
    ["ตัวเรืองแสง"] = "Glow",
    ["ชื่อ"] = "Name",
    ["ระยะห่าง"] = "Distance",
    ["สี"] = "Color",
    ["ความโปร่งใสตัวเรืองแสง"] = "Glow transparency",
    ["พิมพ์ข้อมูลผู้เล่นลง F9"] = "Print player data to F9",
    ["ขนาดกรอบไอคอน"] = "Icon frame size",
    ["ESP ผี"] = "Monster ESP",
    ["ESP ผู้เล่น"] = "Player ESP",
    ["ESP วิญญาณ"] = "Spirit ESP",
    ["ESP ศพ"] = "Corpse ESP",
    ["ESP ของในกระเป๋า"] = "Inventory ESP",
    ["ESP เหรียญ"] = "Coin ESP",
    ["ESP ไอเท็ม"] = "Item ESP",
    ["ผู้เล่น"] = "Player",
    ["วิ่งเร็ว"] = "Speed",
    ["ความเร็ววิ่ง"] = "Run speed",
    ["กระโดดสูง"] = "High jump",
    ["ความสูงการกระโดด"] = "Jump height",
    ["พุ่งตัวไม่จำกัด"] = "Unlimited dive",
    ["แรงพุ่ง"] = "Dive power",
    ["ระยะการพุ่ง"] = "Dive distance",
    ["ควบคุมทิศการพุ่ง"] = "Dive steering",
    ["กระโดดไม่จำกัด"] = "Infinite jump",
    ["ทะลุกำแพง"] = "Noclip",
    ["มุมมองรอบตัว"] = "Third person view",
    ["ระยะกล้องไกลสุด"] = "Max camera distance",
    ["อัตโนมัติ"] = "Auto",
    ["รับรางวัลงานอัตโนมัติ"] = "Auto claim tasks",
    ["โหวตแมพอัตโนมัติ"] = "Auto map vote",
    ["เลือกแมพ (ได้หลายแมพ)"] = "Maps (multi select)",
    ["เก็บไอเท็มอัตโนมัติ"] = "Auto collect items",
    ["ช็อตไฟฟ้าผีอัตโนมัติ"] = "Auto taser monster",
    ["ดิ้นหนีผีอัตโนมัติ"] = "Auto struggle",
    ["จับและขว้างอัตโนมัติ (ผี)"] = "Auto grab and throw (monster)",
    ["กันโดนปืนช็อต (ผี)"] = "Anti taser (monster)",
    ["ตั้งค่า"] = "Settings",
    ["ภาษา"] = "Language",
    ["เปิดใช้งาน"] = "Enable",
    ["โหวตแมพ"] = "Map vote",
    ["โหลด ESP แล้ว"] = "ESP loaded",
}
local ENGLISH_PARTS = {
    { "กำลังโหวต ", "Voting " },
    { "แมพที่เลือกไม่อยู่ในรอบนี้: ", "Selected maps are not offered this round: " },
    { "ปืนช็อตไฟฟ้า", "Taser" },
    { "เหรียญ", "Coin" },
    { "วิญญาณ: ", "Spirit: " },
    { "ศพ: ", "Corpse: " },
}

local language = "th"
local titles = {}

local function translate(text)
    if language ~= "en" or type(text) ~= "string" then return text end
    if ENGLISH[text] then return ENGLISH[text] end
    for _, pair in ipairs(ENGLISH_PARTS) do
        local from, to = pair[1], pair[2]
        local first, last = string.find(text, from, 1, true)
        while first do
            text = string.sub(text, 1, first - 1) .. to .. string.sub(text, last + 1)
            first, last = string.find(text, from, first + #to, true)
        end
    end
    return text
end

local function localize(owner)
    for _, method in ipairs({ "Module", "Toggle", "Slider", "Dropdown", "ColorPicker", "Button" }) do
        local original = owner[method]
        if type(original) == "function" then
            owner[method] = function(self, def, ...)
                local row
                if method == "Module" and def.Toggle ~= false then
                    row = { Title = "เปิดใช้งาน", Flag = def.Flag, Default = def.Default, Callback = def.Callback }
                    def = { Title = def.Title, Side = def.Side, Opened = def.Opened, Toggle = false }
                end
                local element = original(self, def, ...)
                if element and def.Title then
                    titles[element] = def.Title
                    if method == "Module" then localize(element) end
                    if language ~= "th" then element:SetTitle(translate(def.Title)) end
                end
                if row then element:Toggle(row) end
                return element
            end
        end
    end
end

local function newTab(def)
    local tab = Window:Tab(def)
    titles[tab] = def.Title
    localize(tab)
    return tab
end

local function setLanguage(value)
    language = value
    for element, title in pairs(titles) do
        element:SetTitle(translate(title))
    end
end

local notify = Library.Notify
Library.Notify = function(self, options)
    options.Title, options.Content = translate(options.Title), translate(options.Content)
    return notify(self, options)
end

local EspTab = newTab({ Title = "ESP", Icon = "eye" })

local function addCategory(tab, def)
    local cfg = {
        enabled = false,
        highlight = def.highlight,
        name = not def.iconOnly,
        distance = not def.iconOnly,
        color = def.color,
        fill = 0.6,
        range = math.huge,
        iconSize = 46,
        bag = true,
    }
    local category = { cfg = cfg, find = def.find, bag = def.bag, reveal = def.reveal, offForMonster = def.offForMonster, entries = {} }
    local id = def.id

    local card = tab:Module({
        Title = def.title, Flag = "esp_" .. id, Default = false, Side = def.side, Opened = true,
        Callback = function(on) cfg.enabled = on end,
    })
    if def.highlight ~= nil then
        card:Toggle({ Title = "ตัวเรืองแสง", Flag = id .. "_highlight", Default = cfg.highlight,
            Callback = function(on) cfg.highlight = on end })
    end
    if not def.iconOnly then
        card:Toggle({ Title = "ชื่อ", Flag = id .. "_name", Default = cfg.name,
            Callback = function(on) cfg.name = on end })
        card:Toggle({ Title = "ระยะห่าง", Flag = id .. "_distance", Default = cfg.distance,
            Callback = function(on) cfg.distance = on end })
    end
    card:ColorPicker({ Title = "สี", Flag = id .. "_color", Default = cfg.color,
        Callback = function(color) cfg.color = color end })
    if def.highlight ~= nil then
        card:Slider({ Title = "ความโปร่งใสตัวเรืองแสง", Flag = id .. "_fill", Min = 0, Max = 100, Step = 5, Suffix = "%",
            Default = 60, Callback = function(v) cfg.fill = v / 100 end })
    end
    if def.debug then
        card:Button({ Title = "พิมพ์ข้อมูลผู้เล่นลง F9", Callback = dumpPlayers })
    end
    if def.bag then
        card:Slider({ Title = "ขนาดกรอบไอคอน", Flag = id .. "_size", Min = 24, Max = 100, Step = 2,
            Default = cfg.iconSize, Callback = function(v) cfg.iconSize = v end })
    end

    table.insert(categories, category)
end

addCategory(EspTab, { id = "monster", title = "ESP ผี", side = "Left", highlight = true,
    color = Color3.fromRGB(255, 70, 70), find = function() return playerTargets(true) end })
addCategory(EspTab, { id = "player", title = "ESP ผู้เล่น", side = "Right", highlight = true, debug = true,
    color = Color3.fromRGB(80, 255, 120), find = function() return playerTargets(false) end })
addCategory(EspTab, { id = "spirit", title = "ESP วิญญาณ", side = "Left", highlight = true, reveal = true,
    color = Color3.fromRGB(120, 200, 255), find = spiritTargets })
addCategory(EspTab, { id = "corpse", title = "ESP ศพ", side = "Right", highlight = true,
    color = Color3.fromRGB(200, 200, 200), find = corpseTargets })
addCategory(EspTab, { id = "bag", title = "ESP ของในกระเป๋า", side = "Left", iconOnly = true, bag = true,
    color = Color3.fromRGB(255, 220, 60), find = bagTargets })
addCategory(EspTab, { id = "coin", title = "ESP เหรียญ", side = "Right", offForMonster = true,
    color = Color3.fromRGB(255, 160, 40), find = coinTargets })
addCategory(EspTab, { id = "item", title = "ESP ไอเท็ม", side = "Left", highlight = true,
    color = Color3.fromRGB(255, 220, 60), find = itemTargets })

local function remove(category, key)
    local e = category.entries[key]
    if not e then return end
    if e.highlight then e.highlight:Destroy() end
    e.gui:Destroy()
    if e.bag then e.bag.gui:Destroy() end
    category.entries[key] = nil
end

local function create(category, key)
    local gui = Instance.new("BillboardGui")
    gui.AlwaysOnTop = true
    gui.Size = UDim2.fromOffset(200, 34)
    gui.StudsOffset = Vector3.new(0, 3, 0)
    gui.Parent = getHolder()

    local text = Instance.new("TextLabel")
    text.BackgroundTransparency = 1
    text.Size = UDim2.fromScale(1, 1)
    text.Font = Enum.Font.GothamBold
    text.TextSize = 13
    text.TextStrokeTransparency = 0.3
    text.Parent = gui

    local e = { gui = gui, text = text, born = os.clock() }

    category.entries[key] = e
    return e
end

local function createBag()
    local gui = Instance.new("BillboardGui")
    gui.AlwaysOnTop = true
    gui.StudsOffset = Vector3.new(0, -3, 0)
    gui.SizeOffset = Vector2.new(0, -0.5)

    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromScale(1, 1)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
    frame.BackgroundTransparency = 0.2
    frame.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 2
    stroke.Parent = frame

    local image = Instance.new("ImageLabel")
    image.BackgroundTransparency = 1
    image.Position = UDim2.fromOffset(4, 4)
    image.Size = UDim2.new(1, -8, 1, -8)
    image.ScaleType = Enum.ScaleType.Fit
    image.Image = TASER_ICON
    image.Parent = frame

    local count = Instance.new("TextLabel")
    count.BackgroundTransparency = 1
    count.AnchorPoint = Vector2.new(1, 1)
    count.Position = UDim2.new(1, -2, 1, -1)
    count.Size = UDim2.fromOffset(30, 14)
    count.Font = Enum.Font.GothamBold
    count.TextSize = 12
    count.TextColor3 = Color3.new(1, 1, 1)
    count.TextStrokeTransparency = 0.3
    count.TextXAlignment = Enum.TextXAlignment.Right
    count.Parent = frame

    gui.Parent = getHolder()
    return { gui = gui, stroke = stroke, count = count }
end

local REFRESH_SECONDS = 3
local function isStale(e, target, parts)
    return e.adornee ~= target.adornee
        or e.anchor ~= target.anchor
        or (e.parts ~= parts and os.clock() - e.born > 1)
        or (e.highlight ~= nil and e.highlight.Parent ~= holder)
        or os.clock() - e.born > REFRESH_SECONDS
end

local function updateCategory(category, origin, inRound)
    local cfg = category.cfg
    local targets = (cfg.enabled and inRound) and category.find() or {}
    for key in pairs(category.entries) do
        if not targets[key] then remove(category, key) end
    end

    if category.reveal then
        local wanted = {}
        if cfg.highlight then
            for _, target in pairs(targets) do
                if (target.position - origin).Magnitude <= cfg.range then
                    wanted[target.adornee] = true
                    reveal(target.adornee)
                end
            end
        end
        for character in pairs(revealed) do
            if not wanted[character] then unreveal(character) end
        end
    end

    for key, target in pairs(targets) do
        local distance = (target.position - origin).Magnitude
        if distance > cfg.range then
            remove(category, key)
            continue
        end
        local parts = #target.adornee:GetDescendants()
        local tased = cfg.highlight and muteTasedGlow(target.adornee) or false
        local e = category.entries[key]
        if e and e.gui.Parent ~= holder then
            remove(category, key)
            e = nil
        end
        local renew = not e
        if not e then
            e = create(category, key)
        elseif e.tased ~= tased or isStale(e, target, parts) then
            renew = true
            if e.highlight then
                e.highlight:Destroy()
                e.highlight = nil
            end
        end
        if renew then
            e.adornee, e.anchor, e.parts, e.tased = target.adornee, target.anchor, parts, tased
            e.born = os.clock()
        end

        if cfg.highlight then
            if not e.highlight then
                e.highlight = Instance.new("Highlight")
                e.highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                e.highlight.Adornee = target.adornee
                e.highlight.Parent = getHolder()
            end
            e.highlight.FillColor = cfg.color
            e.highlight.OutlineColor = cfg.color
            e.highlight.FillTransparency = cfg.fill
        elseif e.highlight then
            e.highlight:Destroy()
            e.highlight = nil
        end

        local lines = {}
        if cfg.name then table.insert(lines, target.name) end
        if cfg.distance then table.insert(lines, "[" .. math.floor(distance) .. " studs]") end
        e.gui.Adornee = target.anchor
        e.gui.Enabled = #lines > 0
        e.text.Text = translate(table.concat(lines, "\n"))
        e.text.TextColor3 = cfg.color

        if category.bag and cfg.bag and target.ammo > 0 then
            if e.bag and e.bag.gui.Parent ~= holder then
                e.bag.gui:Destroy()
                e.bag = nil
            end
            e.bag = e.bag or createBag()
            e.bag.gui.Adornee = target.anchor
            e.bag.gui.Size = UDim2.fromOffset(cfg.iconSize, cfg.iconSize)
            e.bag.count.Text = "x" .. target.ammo
            e.bag.stroke.Color = cfg.color
        elseif e.bag then
            e.bag.gui:Destroy()
            e.bag = nil
        end
    end

end

local elapsed = 0
table.insert(connections, RunService.Heartbeat:Connect(function(dt)
    elapsed += dt
    if elapsed < 0.1 or not alive then return end
    elapsed = 0

    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local camera = workspace.CurrentCamera
    local origin = root and root.Position or (camera and camera.CFrame.Position)
    if not origin then return end

    local inRound = roundActive()
    for _, category in ipairs(categories) do
        local ok, err = pcall(updateCategory, category, origin, inRound)
        if not ok then warn("[K_1 HUB] ESP: " .. tostring(err)) end
    end
end))

local speed = { enabled = false, value = 32 }
local noclip = { enabled = false, parts = {} }

local PlayerTab = newTab({ Title = "ผู้เล่น", Icon = "zap" })
local speedCard = PlayerTab:Module({
    Title = "วิ่งเร็ว", Flag = "speed_on", Default = false, Side = "Left", Opened = true,
    Callback = function(on) speed.enabled = on end,
})
speedCard:Slider({ Title = "ความเร็ววิ่ง", Flag = "speed_value", Min = 24, Max = 80, Step = 1,
    Default = speed.value, Callback = function(v) speed.value = v end })

local wallParams = RaycastParams.new()
wallParams.FilterType = Enum.RaycastFilterType.Exclude
wallParams.RespectCanCollide = true

table.insert(connections, RunService.Heartbeat:Connect(function(dt)
    if not speed.enabled or not alive then return end
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or root.Anchored or humanoid.Health <= 0 then return end
    if LocalPlayer:GetAttribute("Grabbed") or LocalPlayer:GetAttribute("Thrown")
        or LocalPlayer:GetAttribute("Downed") or character:GetAttribute("Ragdolled") or humanoid.Sit then
        return
    end

    local direction = humanoid.MoveDirection
    local extra = speed.value - humanoid.WalkSpeed
    if direction.Magnitude < 0.1 or extra <= 0 or humanoid.WalkSpeed <= 0 then return end

    local step = direction.Unit * extra * math.min(dt, 0.05)
    wallParams.FilterDescendantsInstances = { character }
    if not noclip.enabled and workspace:Raycast(root.Position, step + direction.Unit * 1.5, wallParams) then return end
    root.CFrame += step
end))

local jump = { enabled = false, height = 10 }

local jumpCard = PlayerTab:Module({
    Title = "กระโดดสูง", Flag = "jump_on", Default = false, Side = "Right", Opened = true,
    Callback = function(on) jump.enabled = on end,
})
jumpCard:Slider({ Title = "ความสูงการกระโดด", Flag = "jump_height", Min = 4, Max = 30, Step = 1, Suffix = " studs",
    Default = jump.height, Callback = function(v) jump.height = v end })

local jumpConnection
local function hookJump(character)
    if jumpConnection then jumpConnection:Disconnect() end
    local humanoid = character:WaitForChild("Humanoid", 10)
    if not humanoid or not alive or LocalPlayer.Character ~= character then return end
    jumpConnection = humanoid.StateChanged:Connect(function(_, state)
        if state ~= Enum.HumanoidStateType.Jumping or not jump.enabled then return end
        task.defer(function()
            local root = character:FindFirstChild("HumanoidRootPart")
            if not root or not jump.enabled or not alive then return end
            local velocity = root.AssemblyLinearVelocity
            local up = math.sqrt(2 * workspace.Gravity * jump.height)
            root.AssemblyLinearVelocity = Vector3.new(velocity.X, math.max(velocity.Y, up), velocity.Z)
        end)
    end)
end

table.insert(connections, LocalPlayer.CharacterAdded:Connect(hookJump))
if LocalPlayer.Character then task.spawn(hookJump, LocalPlayer.Character) end

local dive = { enabled = false, power = 56, distance = 30 }
local diveSeen, diveSince, lastPress = nil, 0, 0
local diveLast, diveMoved, powerConnection = nil, 0, nil
dive.steer = true
local steerLift = 0
local steerDirection = nil

local function readSteer()
    if not dive.steer then return nil, 0 end
    local look = workspace.CurrentCamera.CFrame.LookVector
    local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    local move = humanoid and humanoid.MoveDirection or Vector3.zero
    local lookFlat = Vector3.new(look.X, 0, look.Z)
    local moveFlat = Vector3.new(move.X, 0, move.Z)

    local direction = steerDirection
    local forward = true
    if moveFlat.Magnitude > 0.1 then
        direction = moveFlat.Unit
        forward = lookFlat.Magnitude < 0.1 or direction:Dot(lookFlat.Unit) > 0.5
    elseif lookFlat.Magnitude > 0.1 then
        direction = lookFlat.Unit
    end

    local lift = 0
    if forward and (look.Y > 0.2 or look.Y < -0.55) then
        lift = math.clamp(look.Y, -0.9, 0.9)
    end
    return direction, lift
end

local function applyPower(velocity)
    if not dive.enabled or not alive then return end
    local current = velocity.PlaneVelocity
    local wanted
    if steerDirection then
        local speed = dive.power * math.sqrt(1 - steerLift * steerLift)
        wanted = Vector2.new(steerDirection.X, steerDirection.Z) * speed
    elseif current.Magnitude > 1 then
        wanted = current.Unit * dive.power
    end
    if wanted and (current - wanted).Magnitude > 0.5 then
        velocity.PlaneVelocity = wanted
    end
end

local function currentDive()
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local velocity = root and root:FindFirstChild("DiveVelocity")
    if velocity ~= diveSeen then
        diveSeen, diveSince = velocity, os.clock()
        diveLast, diveMoved = velocity and root.Position, 0
        steerDirection, steerLift = nil, 0
        if powerConnection then powerConnection:Disconnect() end
        powerConnection = velocity and velocity:GetPropertyChangedSignal("PlaneVelocity"):Connect(function()
            applyPower(velocity)
        end)
    end
    return velocity, root
end

table.insert(connections, RunService.Heartbeat:Connect(function()
    local velocity, root = currentDive()
    if not dive.enabled or not velocity then return end
    steerDirection, steerLift = readSteer()
    applyPower(velocity)

    diveMoved = diveMoved + (root.Position - diveLast).Magnitude
    diveLast = root.Position
    local timeout = dive.distance / dive.power + 0.4
    if diveMoved >= dive.distance or os.clock() - diveSince > timeout then
        velocity:Destroy()
        return
    end

    if steerDirection then
        root.CFrame = CFrame.lookAt(root.Position, root.Position + steerDirection)
    end

    local v = root.AssemblyLinearVelocity
    if steerLift ~= 0 then
        root.AssemblyLinearVelocity = Vector3.new(v.X, steerLift * dive.power, v.Z)
    elseif v.Y < 0 then
        root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
    end
end))

table.insert(connections, game:GetService("UserInputService").JumpRequest:Connect(function()
    local now = os.clock()
    local fresh = now - lastPress > 0.07
    lastPress = now
    local velocity = currentDive()
    if dive.enabled and fresh and velocity and now - diveSince > 0.25 then
        velocity:Destroy()
    end
end))

local diveCard = PlayerTab:Module({
    Title = "พุ่งตัวไม่จำกัด", Flag = "dive_on", Default = false, Side = "Left", Opened = true,
    Callback = function(on) dive.enabled = on end,
})
diveCard:Slider({ Title = "แรงพุ่ง", Flag = "dive_power", Min = 30, Max = 120, Step = 2,
    Default = dive.power, Callback = function(v) dive.power = v end })
diveCard:Slider({ Title = "ระยะการพุ่ง", Flag = "dive_distance", Min = 10, Max = 120, Step = 5, Suffix = " studs",
    Default = dive.distance, Callback = function(v) dive.distance = v end })
diveCard:Toggle({ Title = "ควบคุมทิศการพุ่ง", Flag = "dive_steer", Default = dive.steer,
    Callback = function(on) dive.steer = on end })

local airJump = { enabled = false }

PlayerTab:Module({
    Title = "กระโดดไม่จำกัด", Flag = "airjump_on", Default = false, Side = "Right", Opened = true,
    Callback = function(on) airJump.enabled = on end,
})

table.insert(connections, game:GetService("UserInputService").JumpRequest:Connect(function()
    if not airJump.enabled or not alive then return end
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 or humanoid.FloorMaterial ~= Enum.Material.Air then return end
    if LocalPlayer:GetAttribute("Grabbed") or LocalPlayer:GetAttribute("Thrown")
        or LocalPlayer:GetAttribute("Downed") then
        return
    end
    task.defer(function()
        local dash = root:FindFirstChild("DiveVelocity")
        if dash then dash:Destroy() end
        local height = jump.enabled and jump.height or 6
        local velocity = root.AssemblyLinearVelocity
        root.AssemblyLinearVelocity = Vector3.new(velocity.X, math.sqrt(2 * workspace.Gravity * height), velocity.Z)
    end)
end))

local function restoreCollision()
    for part in pairs(noclip.parts) do
        if part.Parent then part.CanCollide = true end
    end
    table.clear(noclip.parts)
end

table.insert(connections, RunService.Stepped:Connect(function()
    if not noclip.enabled or not alive then return end
    local character = LocalPlayer.Character
    if not character then return end
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") and part.CanCollide then
            noclip.parts[part] = true
            part.CanCollide = false
        end
    end
end))

local noclipCard = PlayerTab:Module({
    Title = "ทะลุกำแพง", Flag = "noclip_on", Default = false, Side = "Right", Opened = true,
    Callback = function(on)
        noclip.enabled = on
        if not on then restoreCollision() end
    end,
})

local HttpService = game:GetService("HttpService")
local view = { enabled = false, distance = 20, saved = nil }
local VIEW_KEY = "K1_ThirdPerson"

local function stopView()
    RunService:UnbindFromRenderStep(VIEW_KEY)
    local saved = view.saved
    if saved then
        LocalPlayer.CameraMaxZoomDistance = math.max(saved.max, saved.min)
        LocalPlayer.CameraMinZoomDistance = saved.min
        LocalPlayer.CameraMode = saved.mode
        view.saved = nil
    end
end

local function startView()
    stopView()
    view.saved = {
        mode = LocalPlayer.CameraMode,
        min = LocalPlayer.CameraMinZoomDistance,
        max = LocalPlayer.CameraMaxZoomDistance,
    }
    local started = os.clock()
    RunService:BindToRenderStep(VIEW_KEY, Enum.RenderPriority.Last.Value, function()
        LocalPlayer.CameraMode = Enum.CameraMode.Classic
        LocalPlayer.CameraMaxZoomDistance = view.distance
        LocalPlayer.CameraMinZoomDistance = os.clock() - started < 0.3 and math.min(12, view.distance) or 0.5
        local camera = workspace.CurrentCamera
        local arms = camera and camera:FindFirstChild("ViewArms")
        if arms and (camera.CFrame.Position - camera.Focus.Position).Magnitude > 1.5 then
            for _, part in ipairs(arms:GetDescendants()) do
                if part:IsA("BasePart") or part:IsA("Decal") then
                    part.LocalTransparencyModifier = 1
                end
            end
        end
    end)
end

local viewCard = PlayerTab:Module({
    Title = "มุมมองรอบตัว", Flag = "view_on", Default = false, Side = "Left", Opened = true,
    Callback = function(on)
        view.enabled = on
        if on then startView() else stopView() end
    end,
})
viewCard:Slider({ Title = "ระยะกล้องไกลสุด", Flag = "view_distance", Min = 8, Max = 60, Step = 2,
    Default = view.distance, Callback = function(v) view.distance = v end })

local AutoTab = newTab({ Title = "อัตโนมัติ", Icon = "rbxassetid://77232797873154" })
local autoClaim = { enabled = false, sent = {} }

local function questRows()
    local ok, data = pcall(HttpService.JSONDecode, HttpService, LocalPlayer:GetAttribute("Quests") or "")
    local rows = ok and type(data) == "table" and type(data.d) == "table" and data.d.rows
    return type(rows) == "table" and rows or nil
end

local function claimQuests()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("Quests")
    local rows = questRows()
    if not remote or not rows then
        return
    end

    for index, row in ipairs(rows) do
        if row.w == true then
            if autoClaim.enabled and os.clock() - (autoClaim.sent[index] or -10) > 5 then
                autoClaim.sent[index] = os.clock()
                remote:FireServer("Claim", index)
                task.wait(0.6)
            end
        else
            autoClaim.sent[index] = nil
        end
    end
end

local claimCard = AutoTab:Module({
    Title = "รับรางวัลงานอัตโนมัติ", Flag = "auto_claim", Default = false, Side = "Left", Opened = true,
    Callback = function(on) autoClaim.enabled = on end,
})

task.spawn(function()
    while alive do
        if autoClaim.enabled then
            local ok, err = pcall(claimQuests)
            if not ok then warn("[K_1 HUB] auto claim:", err) end
        end
        task.wait(1)
    end
end)

local vote = { enabled = false, maps = { "Facility" }, sent = 0 }

local voteCard = AutoTab:Module({
    Title = "โหวตแมพอัตโนมัติ", Flag = "vote_on", Default = false, Side = "Left", Opened = true,
    Callback = function(on)
        vote.enabled = on
        vote.sent = 0
    end,
})
voteCard:Dropdown({
    Title = "เลือกแมพ (ได้หลายแมพ)", Flag = "vote_maps", Multi = true, Default = vote.maps,
    Values = {
        { Title = "Facility", Value = "Facility", Image = "rbxassetid://129432010045402" },
        { Title = "Reactor", Value = "Reactor", Image = "rbxassetid://130293522856030" },
        { Title = "Bunker", Value = "Bunker", Image = "rbxassetid://81854826900366" },
        { Title = "Asylum", Value = "Asylum", Image = "rbxassetid://124523452491146" },
        { Title = "Research Center", Value = "Research", Image = "rbxassetid://122121434829727" },
        { Title = "Isolation Ward", Value = "Ward", Image = "rbxassetid://71863529841651" },
    },
    Callback = function(list)
        vote.maps = list
        vote.sent = 0
    end,
})
local function voteButton(index)
    local gui = LocalPlayer.PlayerGui:FindFirstChild("MapVote")
    local panel = gui and gui:FindFirstChild("Vote", true)
    return panel and panel:FindFirstChild("Map" .. index)
end

local function tapButton(button)
    if firesignal then
        firesignal(button.Activated)
        return true
    end
    if getconnections then
        local connected = getconnections(button.Activated)
        for _, connection in ipairs(connected) do
            connection:Fire()
        end
        return #connected > 0
    end
    return false
end

local function wanted(id)
    return table.find(vote.maps, id) ~= nil or vote.maps[id] == true
end

local function voteMap()
    local raw = ReplicatedStorage:GetAttribute("MapVote")
    if not raw then return end
    local data = HttpService:JSONDecode(raw)

    local choice
    for index, id in ipairs(data.cards) do
        if wanted(id) then
            choice = index
            break
        end
    end

    if vote.told ~= data.id then
        vote.told = data.id
        Library:Notify({ Title = "โหวตแมพ", Duration = 6,
            Content = choice and ("กำลังโหวต " .. data.cards[choice])
                or ("แมพที่เลือกไม่อยู่ในรอบนี้: " .. table.concat(data.cards, ", ")) })
    end
    if not choice then return end
    local key = tostring(data.id) .. ":" .. choice
    if vote.sent == key then return end

    if vote.seen ~= data.id then
        vote.seen, vote.since = data.id, os.clock()
    end
    local card = voteButton(choice)
    if not (card and card.Visible) and os.clock() - vote.since < 3 then return end
    vote.sent = key

    if card and card.Visible and tapButton(card) then return end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("MapVote")
    if remote then remote:FireServer(data.id, choice) end
end

task.spawn(function()
    while alive do
        if vote.enabled then
            local ok, err = pcall(voteMap)
            if not ok then warn("[K_1 HUB] map vote:", err) end
        end
        task.wait(1)
    end
end)

local collect = { enabled = false, pressed = setmetatable({}, { __mode = "k" }), tried = setmetatable({}, { __mode = "k" }) }

AutoTab:Module({
    Title = "เก็บไอเท็มอัตโนมัติ", Flag = "collect_on", Default = false, Side = "Right", Opened = true,
    Callback = function(on) collect.enabled = on end,
})

local function collectorRoot()
    if not roundActive() then return nil end
    if LocalPlayer:GetAttribute("Role") == "Monster" or LocalPlayer:GetAttribute("Dead")
        or LocalPlayer:GetAttribute("Ghost") or LocalPlayer:GetAttribute("Grabbed")
        or LocalPlayer:GetAttribute("Thrown") or LocalPlayer:GetAttribute("Downed") then
        return nil
    end
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or humanoid.Health <= 0 or not root or root.Anchored or root:FindFirstChild("DiveVelocity") then
        return nil
    end
    return root
end

local function nearestPickup(origin)
    local best, bestDistance = nil, math.huge
    local hasTaser = (LocalPlayer:GetAttribute("TaserAmmo") or 0) > 0
    for item, target in pairs(itemTargets()) do
        local distance = (target.position - origin).Magnitude
        if distance <= bestDistance and os.clock() - (collect.tried[item] or -10) > 5
            and not (hasTaser and CollectionService:HasTag(item, "TaserPickup")) then
            best, bestDistance = item, distance
        end
    end
    return best
end

local OTHER_PROMPTS = { GatePrompt = true, RevivePrompt = true, VCPrompt = true }
local function findPrompt(item, position)
    local prompt = item:FindFirstChildWhichIsA("ProximityPrompt", true)
    if prompt then return prompt end

    local best, bestDistance = nil, 6
    local map = workspace:FindFirstChild("Map")
    if not map then return nil end
    for _, object in ipairs(map:GetDescendants()) do
        if object:IsA("ProximityPrompt") and not OTHER_PROMPTS[object.Name] then
            local holderPart = object.Parent
            local at
            if holderPart:IsA("Attachment") then
                at = holderPart.WorldPosition
            elseif holderPart:IsA("PVInstance") then
                at = holderPart:GetPivot().Position
            end
            if at and (at - position).Magnitude < bestDistance then
                best, bestDistance = object, (at - position).Magnitude
            end
        end
    end
    return best
end

local function pressPrompt(prompt, reach)
    local distance, sight = prompt.MaxActivationDistance, prompt.RequiresLineOfSight
    prompt.MaxActivationDistance = math.max(distance, reach or 10)
    prompt.RequiresLineOfSight = false
    if fireproximityprompt then
        fireproximityprompt(prompt)
    else
        task.wait(0.1)
        prompt:InputHoldBegin()
        task.wait(prompt.HoldDuration + 0.1)
        prompt:InputHoldEnd()
    end
    task.wait(0.1)
    prompt.MaxActivationDistance, prompt.RequiresLineOfSight = distance, sight
end

local PromptService = game:GetService("ProximityPromptService")
local shownPrompts = setmetatable({}, { __mode = "k" })

table.insert(connections, PromptService.PromptShown:Connect(function(prompt)
    shownPrompts[prompt] = true
    if collect.enabled and not OTHER_PROMPTS[prompt.Name] then
        print("[K_1 HUB] ปุ่มบนจอ:", prompt:GetFullName(), "|", prompt.ActionText, "|", prompt.ObjectText)
    end
end))
table.insert(connections, PromptService.PromptHidden:Connect(function(prompt)
    shownPrompts[prompt] = nil
end))

local function isPickupPrompt(prompt)
    if OTHER_PROMPTS[prompt.Name] then return false end
    local text = string.lower(prompt.Name .. " " .. prompt.ActionText .. " " .. prompt.ObjectText)
    if string.find(text, "taser") or string.find(text, "pick") then return true end
    local parent = prompt.Parent
    local at
    if parent and parent:IsA("Attachment") then
        at = parent.WorldPosition
    elseif parent and parent:IsA("PVInstance") then
        at = parent:GetPivot().Position
    end
    if not at then return false end
    for _, target in pairs(itemTargets()) do
        if (target.position - at).Magnitude < 12 then return true end
    end
    return false
end

local function shownPickup()
    for prompt in pairs(shownPrompts) do
        if prompt.Parent and prompt.Enabled and os.clock() - (collect.pressed[prompt] or -10) > 3
            and isPickupPrompt(prompt) then
            return prompt
        end
    end
end

local function press(prompt)
    collect.pressed[prompt] = os.clock()
    pressPrompt(prompt)
end

local SPOOF_KEY = "K1_CollectSpoof"
local spoofConnection, spoofRestore = nil, nil
local spoofBusy = false

local function stopSpoof()
    if spoofConnection then spoofConnection:Disconnect() end
    spoofConnection = nil
    RunService:UnbindFromRenderStep(SPOOF_KEY)
    if spoofRestore then spoofRestore() end
end

local function startSpoof(root, target, feature)
    stopSpoof()
    local home
    spoofRestore = function()
        if home and root.Parent then root.CFrame = home end
        home = nil
    end
    spoofConnection = RunService.Heartbeat:Connect(function()
        if not alive or not feature.enabled or (feature.valid or collectorRoot)() ~= root then return end
        home = home or root.CFrame
        root.CFrame = type(target) == "function" and target() or target
    end)
    RunService:BindToRenderStep(SPOOF_KEY, Enum.RenderPriority.First.Value, spoofRestore)
end

local function collectOnce()
    local root = collectorRoot()
    if not root then return end

    if spoofBusy then return end

    local shown = shownPickup()
    if shown then
        press(shown)
        return
    end

    local item = nearestPickup(root.Position)
    if not item then return end
    local position = item:GetPivot().Position
    local far = (position - root.Position).Magnitude > 7
    collect.tried[item] = os.clock()

    if far then
        startSpoof(root, CFrame.new(position + Vector3.new(0, 2, 0)), collect)
        task.wait(0.4)
    end

    local prompt = findPrompt(item, position)
    if prompt and prompt.Enabled and item.Parent and not item:GetAttribute("Taken")
        and collectorRoot() == root then
        collect.pressed[prompt] = os.clock()
        local ok, err = pcall(pressPrompt, prompt, far and 2000 or nil)
        if not ok then warn("[K_1 HUB] auto collect:", err) end
        if far then task.wait(0.35) end
    elseif not prompt then
        warn("[K_1 HUB] ไม่พบปุ่มเก็บของ: " .. item:GetFullName())
    end

    if far then stopSpoof() end
end

task.spawn(function()
    while alive do
        if collect.enabled then
            local ok, err = pcall(collectOnce)
            if not ok then warn("[K_1 HUB] auto collect:", err) end
        end
        task.wait(0.3)
    end
end)

local zap = { enabled = false, last = 0 }

AutoTab:Module({
    Title = "ช็อตไฟฟ้าผีอัตโนมัติ", Flag = "zap_on", Default = false, Side = "Left", Opened = true,
    Callback = function(on) zap.enabled = on end,
})

local function firingSpot(aim)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.RespectCanCollide = true
    local ignore = {}
    for _, entry in ipairs(everyone()) do
        if entry.character then table.insert(ignore, entry.character) end
    end
    if LocalPlayer.Character then table.insert(ignore, LocalPlayer.Character) end
    params.FilterDescendantsInstances = ignore

    for _, distance in ipairs({ 12, 8, 18 }) do
        for angle = 0, 315, 45 do
            local radians = math.rad(angle)
            local spot = aim + Vector3.new(math.cos(radians) * distance, 0, math.sin(radians) * distance)
            if not workspace:Raycast(aim, spot - aim, params)
                and workspace:Raycast(spot, Vector3.new(0, -8, 0), params) then
                return spot
            end
        end
    end
end

local function behindSpot(part)
    local look = part.CFrame.LookVector * Vector3.new(1, 0, 1)
    if look.Magnitude < 0.1 then return nil end
    local spot = part.Position - look.Unit * 9
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.RespectCanCollide = true
    params.FilterDescendantsInstances = { part.Parent, LocalPlayer.Character }
    if not workspace:Raycast(part.Position, spot - part.Position, params)
        and workspace:Raycast(spot, Vector3.new(0, -8, 0), params) then
        return spot
    end
end

local function zapOnce()
    if not zap.enabled or spoofBusy or spoofConnection or os.clock() - zap.last < 2 then return end
    local root = collectorRoot()
    if not root then return end
    local ammo = LocalPlayer:GetAttribute("TaserAmmo") or 0
    if ammo <= 0 then return end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("Taser")
    if not remote then return end

    for _, target in pairs(playerTargets(true)) do
        if muteTasedGlow(target.adornee) then continue end
        local part = target.anchor
        local fallback = firingSpot(part.Position)
        local spot = behindSpot(part) or fallback
        if not spot then continue end

        zap.last, spoofBusy = os.clock(), true
        startSpoof(root, function()
            spot = behindSpot(part) or spot
            return CFrame.lookAt(spot, Vector3.new(part.Position.X, spot.Y, part.Position.Z))
        end, zap)

        local ping = LocalPlayer:GetNetworkPing()
        task.wait(0.3 + ping * 2)

        local fired = false
        if zap.enabled and part.Parent and collectorRoot() == root then
            local aim = part.Position + part.AssemblyLinearVelocity * ping
            local origin = spot + Vector3.new(0, 1.5, 0)
            remote:FireServer("Shoot", (aim - origin).Unit, true, aim, origin)
            fired = true
            task.wait(0.3 + ping * 2)
        end
        stopSpoof()
        spoofBusy = false

        if fired then
            local hit = muteTasedGlow(target.adornee)
            local used = (LocalPlayer:GetAttribute("TaserAmmo") or 0) < ammo
            print("[K_1 HUB] ช็อตผี: " .. (hit and "โดน" or used and "ยิงออกแต่ไม่โดน" or "เซิร์ฟเวอร์ไม่รับการยิง"))
        end
        return
    end
end

task.spawn(function()
    while alive do
        local ok, err = pcall(zapOnce)
        if not ok then
            stopSpoof()
            spoofBusy = false
            warn("[K_1 HUB] auto taser:", err)
        end
        task.wait(0.3)
    end
end)

local struggle = { enabled = false }

AutoTab:Module({
    Title = "ดิ้นหนีผีอัตโนมัติ", Flag = "struggle_on", Default = false, Side = "Left", Opened = true,
    Callback = function(on) struggle.enabled = on end,
})

local STRUGGLES_PER_FRAME = 5

table.insert(connections, RunService.Heartbeat:Connect(function()
    if not struggle.enabled or not alive then return end
    if not LocalPlayer:GetAttribute("Grabbed") or LocalPlayer:GetAttribute("Dead") then return end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("Grab")
    if not remote then return end
    for _ = 1, STRUGGLES_PER_FRAME do
        remote:FireServer("Struggle")
    end
end))

local function monsterRoot()
    if not roundActive() or LocalPlayer:GetAttribute("Role") ~= "Monster" then return nil end
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or humanoid.Health <= 0 or not root then return nil end
    return root, humanoid
end

local function isStunned()
    return (LocalPlayer:GetAttribute("StunnedUntil") or 0) > workspace:GetServerTimeNow()
end

local grab = { enabled = false, last = 0 }

AutoTab:Module({
    Title = "จับและขว้างอัตโนมัติ (ผี)", Flag = "grab_on", Default = false, Side = "Right", Opened = true,
    Callback = function(on) grab.enabled = on end,
})

local function grabTarget(origin)
    local best, bestDistance = nil, 9
    for _, entry in ipairs(everyone()) do
        local player, character = entry.source, entry.character
        local root = character and character.Parent and rootOf(character)
        if player ~= LocalPlayer and root and player:GetAttribute("InRound") and not player:GetAttribute("Dead")
            and not player:GetAttribute("Grabbed")
            and not (player:GetAttribute("Thrown") and not player:GetAttribute("Downed"))
            and (character:GetAttribute("GraceUntil") or 0) < workspace:GetServerTimeNow() then
            local distance = (root.Position - origin).Magnitude
            if distance <= bestDistance then
                best, bestDistance = { name = player.Name, position = root.Position }, distance
            end
        end
    end
    return best
end

local function throwHeld(remote)
    task.wait(0.3)
    if not grab.enabled or not monsterRoot() or not LocalPlayer:GetAttribute("Holding") then return end
    remote:FireServer("Charge", true)
    task.wait(0.9)
    local root = monsterRoot()
    if not root or not LocalPlayer:GetAttribute("Holding") then return end
    local camera = workspace.CurrentCamera
    remote:FireServer("Grab", camera and camera.CFrame.LookVector or root.CFrame.LookVector, nil, 1)
    grab.last = os.clock()
end

local function grabOnce()
    local root = monsterRoot()
    if not grab.enabled or not root or isStunned() then return end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("Monster")
    if not remote then return end
    if LocalPlayer:GetAttribute("Holding") then
        throwHeld(remote)
        return
    end
    if os.clock() - grab.last < 1.4 then return end
    local target = grabTarget(root.Position)
    if not target then return end

    local flat = (target.position - root.Position) * Vector3.new(1, 0, 1)
    grab.last = os.clock()
    remote:FireServer("Grab", flat.Magnitude > 0.1 and flat.Unit or root.CFrame.LookVector, target.name)
end

local antiZap = { enabled = false, dodging = false, valid = monsterRoot }

AutoTab:Module({
    Title = "กันโดนปืนช็อต (ผี)", Flag = "antizap_on", Default = false, Side = "Right", Opened = true,
    Callback = function(on) antiZap.enabled = on end,
})

local function threatened(origin)
    for _, entry in ipairs(everyone()) do
        local player, character = entry.source, entry.character
        local root = character and character.Parent and rootOf(character)
        if player ~= LocalPlayer and root and not player:GetAttribute("Dead")
            and (player:GetAttribute("TaserAmmo") or 0) > 0 then
            local offset = origin - root.Position
            if offset.Magnitude > 0.1 and offset.Magnitude < 30 and root.CFrame.LookVector:Dot(offset.Unit) > 0.8 then
                return true
            end
        end
    end
    return false
end

table.insert(connections, RunService.Heartbeat:Connect(function()
    local root, humanoid = monsterRoot()
    local active = antiZap.enabled and alive and root ~= nil

    if active and isStunned() then
        root.Anchored = false
        humanoid.PlatformStand = false
        if humanoid.WalkSpeed < 16 then humanoid.WalkSpeed = 24 end
    end

    local dodge = active and not spoofBusy and not isStunned() and threatened(root.Position)
        and not (grab.enabled and grabTarget(root.Position))
    if dodge and not antiZap.dodging then
        antiZap.dodging = true
        startSpoof(root, function()
            local side = (os.clock() % 0.3 < 0.15) and 8 or -8
            return root.CFrame + root.CFrame.RightVector * side
        end, antiZap)
    elseif not dodge and antiZap.dodging then
        antiZap.dodging = false
        stopSpoof()
    end
end))

task.spawn(function()
    while alive do
        local ok, err = pcall(grabOnce)
        if not ok then warn("[K_1 HUB] auto grab:", err) end
        task.wait(0.1)
    end
end)

local SettingsTab = newTab({ Title = "ตั้งค่า", Icon = "settings" })
local languageCard = SettingsTab:Section({ Title = "ภาษา", Side = "Left", Opened = true })
languageCard:Dropdown({
    Title = "ภาษา", Flag = "language", Default = language,
    Values = {
        { Title = "ไทย", Value = "th" },
        { Title = "English", Value = "en" },
    },
    Callback = setLanguage,
})

Library:OnUnload(function()
    alive = false
    stopView()
    restoreCollision()
    if stopSpoof then stopSpoof() end
    for _, connection in ipairs(connections) do
        connection:Disconnect()
    end
    table.clear(categories)
    if powerConnection then powerConnection:Disconnect() end
    if jumpConnection then jumpConnection:Disconnect() end
    RunService:UnbindFromRenderStep(RENDER_KEY)
    for character in pairs(revealed) do
        unreveal(character)
    end
    if holder then holder:Destroy() end
end)

Library:Notify({ Title = "K_1 HUB", Content = "โหลด ESP แล้ว", Type = "Success", Duration = 4 })
