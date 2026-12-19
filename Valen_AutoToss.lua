--[[
    VALEN AUTO TOSS + AUTO GYM — "Toss an Egg" (PlaceId 128516664027669)
    โยนไข่อัตโนมัติ + ออกกำลังกายอัตโนมัติ (bench) + กด x2 อัตโนมัติ
    UI สวิตช์เปิดปิดแบบเท่ๆ ลากย้ายได้
    ใช้ engine ของเกมเอง (State.autoPerfect / Toss.begin / bench / curlBoost)
    รองรับ executor ทั่วไป (Delta / KRNL / Synapse / Wave ...)
]]

local Players       = game:GetService("Players")
local TweenService  = game:GetService("TweenService")
local RunService    = game:GetService("RunService")
local UserInput     = game:GetService("UserInputService")
local CoreGui       = (RunService:IsStudio() and game:GetService("CoreGui")) or nil

local lp = Players.LocalPlayer

-- ============ CONFIG ============
local CONFIG = {
    AutoPerfect   = true,   -- ล็อกมิเตอร์ใกล้เต็มอัตโนมัติ (ยืมระบบซ่อนของเกม)
    MinDelay      = 0.25,   -- ดีเลย์ขั้นต่ำระหว่างรอบโยน (วินาที)
    MaxDelay      = 0.45,   -- ดีเลย์สูงสุด (สุ่มให้เป็นธรรมชาติ)
    BenchDist     = 7,      -- ระยะเข้าใกล้ bench ถึงจะสั่งนั่ง
    X2Delay       = 0.04,   -- ดีเลย์เล็กๆ ก่อนกด x2 (ให้ดูเป็นคน)
}

-- ============ HOOK ENGINE ============
local State, Toss, Act, hooked = nil, nil, nil, false
pcall(function()
    local ps = lp:WaitForChild("PlayerScripts", 15)
    local tc = ps and ps:WaitForChild("TossClient", 15)
    State = tc and require(tc:WaitForChild("State"))
    Toss  = tc and require(tc:WaitForChild("Toss"))
end)
pcall(function()
    local Net = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Net"))
    Act = Net.Act
end)
hooked = (State ~= nil and Toss ~= nil)
if hooked and CONFIG.AutoPerfect then
    State.autoPerfect = true -- มิเตอร์หยุดเองที่ ~0.985 = near frame perfect
end

-- ============ UI ============
local parent = CoreGui or lp:WaitForChild("PlayerGui")
local old = parent:FindFirstChild("ValenAutoTossUI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ValenAutoTossUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 9999
gui.Parent = parent
pcall(function() gui.Parent = CoreGui end)

local PANEL_W, PANEL_H = 280, 246

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(PANEL_W, PANEL_H)
frame.Position = UDim2.new(0.5, -PANEL_W / 2, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(16, 14, 26)
frame.BackgroundTransparency = 0.08
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = gui

local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke", frame)
stroke.Thickness = 2
stroke.Transparency = 0.15
local strokeGrad = Instance.new("UIGradient", stroke)
strokeGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 70, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(90, 90, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 230, 200)),
})
task.spawn(function()
    while stroke.Parent do
        strokeGrad.Rotation = (os.clock() % 4 / 4) * 360
        RunService.Heartbeat:Wait()
    end
end)

local glow = Instance.new("ImageLabel", frame)
glow.Name = "Glow"
glow.BackgroundTransparency = 1
glow.Image = "rbxassetid://5028857084"
glow.ImageColor3 = Color3.fromRGB(140, 60, 255)
glow.ImageTransparency = 0.55
glow.ScaleType = Enum.ScaleType.Slice
glow.SliceCenter = Rect.new(24, 24, 488, 488)
glow.Size = UDim2.fromScale(1.18, 1.45)
glow.Position = UDim2.fromScale(0.5, 0.5)
glow.AnchorPoint = Vector2.new(0.5, 0.5)
glow.ZIndex = 0

-- แถบหัว (ลากได้)
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 34)
header.BackgroundColor3 = Color3.fromRGB(28, 22, 48)
header.BackgroundTransparency = 0.2
header.BorderSizePixel = 0
header.Active = true
header.Parent = frame
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Size = UDim2.new(1, -70, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.Text = "VALEN  HUB  —  AUTO"
title.TextColor3 = Color3.fromRGB(235, 225, 255)
title.Font = Enum.Font.GothamBlack
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(24, 24)
minimize.Position = UDim2.new(1, -32, 0.5, -12)
minimize.BackgroundColor3 = Color3.fromRGB(60, 45, 100)
minimize.Text = "—"
minimize.TextColor3 = Color3.fromRGB(235, 225, 255)
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 14
minimize.AutoButtonColor = false
minimize.Parent = header
Instance.new("UICorner", minimize).CornerRadius = UDim.new(1, 0)

-- ตัวสร้างสวิตช์แบบเดียวกันทั้งสามอัน
local function makeSwitch(yPos, onColor, offColor, labelText)
    local bg = Instance.new("TextButton")
    bg.Size = UDim2.new(1, -28, 0, 40)
    bg.Position = UDim2.new(0, 14, 0, yPos)
    bg.BackgroundColor3 = offColor
    bg.Text = ""
    bg.AutoButtonColor = false
    bg.Parent = frame
    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 10)
    local st = Instance.new("UIStroke", bg)
    st.Thickness = 1.6
    st.Color = offColor
    st.Transparency = 0.25

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, -60, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.Text = labelText
    label.TextColor3 = Color3.fromRGB(225, 215, 250)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = bg

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(28, 28)
    knob.Position = UDim2.new(1, -36, 0.5, -14)
    knob.BackgroundColor3 = offColor
    knob.Parent = bg
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    local kg = Instance.new("UIGradient", knob)
    kg.Rotation = 90
    kg.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, offColor),
    })

    local onTween = TweenService:Create(knob, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        BackgroundColor3 = onColor,
    })
    local offTween = TweenService:Create(knob, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundColor3 = offColor,
    })
    local stOn = TweenService:Create(st, TweenInfo.new(0.3), { Color = onColor })
    local stOff = TweenService:Create(st, TweenInfo.new(0.3), { Color = offColor })
    local bgOn = TweenService:Create(bg, TweenInfo.new(0.3), { BackgroundColor3 = Color3.fromRGB(10, 52, 44) })
    local bgOff = TweenService:Create(bg, TweenInfo.new(0.3), { BackgroundColor3 = Color3.fromRGB(34, 20, 30) })

    return bg, onTween, offTween, stOn, stOff, bgOn, bgOff
end

local tossBtn, tossOnT, tossOffT, tossStOn, tossStOff, tossBgOn, tossBgOff =
    makeSwitch(44, Color3.fromRGB(0, 230, 170), Color3.fromRGB(255, 70, 90), "AUTO TOSS")
local gymBtn, gymOnT, gymOffT, gymStOn, gymStOff, gymBgOn, gymBgOff =
    makeSwitch(92, Color3.fromRGB(255, 200, 60), Color3.fromRGB(120, 120, 150), "AUTO GYM")
local x2Btn, x2OnT, x2OffT, x2StOn, x2StOff, x2BgOn, x2BgOff =
    makeSwitch(140, Color3.fromRGB(180, 90, 255), Color3.fromRGB(120, 120, 150), "AUTO  X2")

-- สถานะ + ตัวนับ
local statusPill = Instance.new("TextLabel")
statusPill.Size = UDim2.new(1, -28, 0, 22)
statusPill.Position = UDim2.new(0, 14, 0, 192)
statusPill.BackgroundColor3 = Color3.fromRGB(30, 26, 46)
statusPill.Text = "  STATUS: IDLE"
statusPill.TextColor3 = Color3.fromRGB(160, 150, 190)
statusPill.Font = Enum.Font.Gotham
statusPill.TextSize = 12
statusPill.TextXAlignment = Enum.TextXAlignment.Left
statusPill.Parent = frame
Instance.new("UICorner", statusPill).CornerRadius = UDim.new(0, 8)

local counter = Instance.new("TextLabel")
counter.BackgroundTransparency = 1
counter.Size = UDim2.new(1, -28, 0, 18)
counter.Position = UDim2.new(0, 14, 0, 218)
counter.Text = "  TOSS: 0   X2: 0   HOOK: ..."
counter.TextColor3 = Color3.fromRGB(160, 150, 190)
counter.Font = Enum.Font.Gotham
counter.TextSize = 12
counter.TextXAlignment = Enum.TextXAlignment.Left
counter.Parent = frame

-- ============ STATE ============
local TOSS_ON, GYM_ON, X2_ON = false, false, false
local tossCount, x2Count = 0, 0
local gymNote = "IDLE"

local function refreshCounter()
    counter.Text = ("  TOSS: %d   X2: %d   HOOK: %s"):format(
        tossCount, x2Count, hooked and "MODULE" or (Act and "REMOTE" or "NONE"))
end
refreshCounter()

local function pulseStatus(text, color)
    statusPill.Text = "  STATUS: " .. text
    statusPill.TextColor3 = color
end

-- ============ DRAG ============
local dragging, dragStart, startPos = false, nil, nil
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInput.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ============ MINIMIZE ============
local bodyObjects = { tossBtn, gymBtn, x2Btn, statusPill, counter }
local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    local target = minimized and 34 or PANEL_H
    TweenService:Create(frame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), { Size = UDim2.fromOffset(PANEL_W, target) }):Play()
    for _, obj in bodyObjects do
        obj.Visible = not minimized
    end
    minimize.Text = minimized and "+" or "—"
end)

-- ============ HELPERS ============
local function busyWithGame()
    if lp:GetAttribute("Tossing") then return true end
    if hooked then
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

local function standUp()
    -- ลุกจาก bench แบบเดินออก (payload {off=true, dir=...} ตามเกม)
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
    for _, plot in plots:GetChildren() do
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
        hum:MoveTo(bp + Vector3.new(0, 0, 0))
    end
    return true
end

-- ============ AUTO X2 ============
local lastBubbleId = nil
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

-- ============ SWITCH WIRING ============
local function wire(btn, getFlag, setFlag, onTs, offTs, stOn, stOff, bgOn, bgOff, onChange)
    btn.MouseButton1Click:Connect(function()
        local nowOn = not getFlag()
        setFlag(nowOn)
        if nowOn then
            onTs:Play(); stOn:Play(); bgOn:Play()
        else
            offTs:Play(); stOff:Play(); bgOff:Play()
        end
        if onChange then onChange(nowOn) end
    end)
end

wire(tossBtn,
    function() return TOSS_ON end,
    function(v) TOSS_ON = v end,
    tossOnT, tossOffT, tossStOn, tossStOff, tossBgOn, tossBgOff)
wire(gymBtn,
    function() return GYM_ON end,
    function(v) GYM_ON = v end,
    gymOnT, gymOffT, gymStOn, gymStOff, gymBgOn, gymBgOff,
    function(on)
        if not on and lp:GetAttribute("Benching") then standUp() end
    end)
wire(x2Btn,
    function() return X2_ON end,
    function(v) X2_ON = v end,
    x2OnT, x2OffT, x2StOn, x2StOff, x2BgOn, x2BgOff,
    function(on)
        if on then lastBubbleId = nil end
    end)

-- ============ LOOPS ============
-- ลูปโยนไข่
task.spawn(function()
    while gui.Parent do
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

-- ลูปฟิตเนส
task.spawn(function()
    while gui.Parent do
        if GYM_ON then
            if TOSS_ON and (busyWithGame() or State and State.recapDue) then
                gymNote = "PAUSED"
                task.wait(0.5)
            else
                gymTick()
                task.wait(0.3)
            end
        else
            task.wait(0.4)
        end
        if GYM_ON then
            pulseStatus("GYM: " .. gymNote, Color3.fromRGB(255, 200, 60))
        end
    end
end)
