--[[
    Tһіѕ Fіlе Wаѕ Dеоbfuѕcаtеԁ Ву LеаkD
    https://leakd.fr
]]

local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local statsService = game:GetService("Stats")
local tweenService = game:GetService("TweenService")
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local lighting = game:GetService("Lighting")
local teleportService = game:GetService("TeleportService")
local marketplaceService = game:GetService("MarketplaceService")
local virtualUser = game:GetService("VirtualUser")
local guiService = game:GetService("GuiService")
local httpService = game:GetService("HttpService")
local coreGui = game:GetService("CoreGui")
local linkingService = game:GetService("LinkingService")

if not game:IsLoaded() then
  game.Loaded:Wait()
end

local localPlayer = players.LocalPlayer or players.PlayerAdded:Wait()

local environment = type(getgenv) == "function" and getgenv() or _G
environment.__WHUB_SESSION = (environment.__WHUB_SESSION or 0) + 1

local whubSESSION = environment.__WHUB_SESSION

local function f1()
  return environment.__WHUB_SESSION == whubSESSION
end

local function getChildren()
  if type(environment.__WHUB_FORCE_UNLOAD) == "function" then
    pcall(environment.__WHUB_FORCE_UNLOAD)
  end

  local list = {
    "Whub_Loading", "Whub_Loader", "Whub_KeySystem", "Whub_Launcher", "Whub_MainUI",
    "Whub_BlackScreen",
  }

  local function getChildren2(instance)
    if not instance then
      return
    end

    for _, value in ipairs(list) do
      for _, value2 in ipairs(instance:GetChildren()) do
        if value2.Name == value then
          pcall(function() value2:Destroy() end)
        end
      end
    end
  end

  pcall(function() getChildren2(type(gethui) == "function" and gethui() or nil) end)
  pcall(function() getChildren2(coreGui) end)
  pcall(function() getChildren2(localPlayer:FindFirstChildOfClass("PlayerGui")) end)

  for _, value3 in ipairs(lighting:GetChildren()) do
    if value3.Name == "Whub_UIBlur" then
      pcall(function() value3:Destroy() end)
    end
  end
end

getChildren()

local v1 = {
  Service = "Ware",
  Identifier = "1193521",
  Provider = "Ware 24h",
  Folder = "Whub",
  LogoFile = "Whub/logo.png",
  UniversalFile = "Whub/universal.png",
  AutoFile = "Whub/whub_auto.lua",
  TeleportFlag = "Whub/teleport_target.txt",
  Telegram = "https://t.me/WhubRoblox",
  TotalTimeFile = "Whub/total_time.txt",
  ThemeFile = "Whub/theme.txt",
  AutoExecFlag = "Whub/autoexec.txt",
  FastLaunchFlag = "Whub/fastlaunch.txt",
  UserRegFile = "Whub/u_reg.txt",
  ConfigsFolder = "Whub/configs",
}

local function f2()
  local v2 = false
  pcall(function()
    local v3 = type(isfile) == "function" and type(readfile) == "function"
      and isfile(v1.FastLaunchFlag)

    if v3 then
      local lower = (readfile(v1.FastLaunchFlag) or ""):gsub("%s+", ""):lower()
      v2 = lower == "1" or lower == "true"
    end
  end)
  return v2
end

local function f3(p1)
  pcall(function()
    if type(makefolder) == "function" then
      makefolder(v1.Folder)
    end

    if type(writefile) == "function" then
      writefile(v1.FastLaunchFlag, p1 and "true" or "false")
    end
  end)
end

environment.__WHUB_UNLOADED = nil
task.spawn(function()
  local v4 = tostring(localPlayer.UserId or 0)
  pcall(function()
    game:HttpGet("https://abacus.jasoncameron.dev/hit/dertonware-whub-live/executions")
  end)
  local flag = false
  pcall(function()
    local v5 = type(isfile) == "function" and type(readfile) == "function"
      and isfile(v1.UserRegFile)

    if v5 then
      if (readfile(v1.UserRegFile) or ""):find("|" .. v4 .. "|", 1, true) then
        flag = true
      end
    end
  end)

  if not flag then
    pcall(function()
      if type(makefolder) == "function" then
        makefolder(v1.Folder)
      end

      local text = type(isfile) == "function" and type(readfile) == "function"
          and isfile(v1.UserRegFile) and readfile(v1.UserRegFile)
        or "|"

      if not text:find("|" .. v4 .. "|", 1, true) then
        text = text .. v4 .. "|"
      end

      if type(writefile) == "function" then
        writefile(v1.UserRegFile, text)
      end

      game:HttpGet("https://abacus.jasoncameron.dev/hit/dertonware-whub-live/users")
    end)
  end

  while f1() and not environment.__WHUB_UNLOADED do
    local rounded = math.floor(os.time() / 90)

    if environment.__WHUB_LAST_B ~= rounded then
      environment.__WHUB_LAST_B = rounded
      pcall(function()
        game:HttpGet("https://abacus.jasoncameron.dev/hit/" .. "dertonware-whub-live"
          .. "/online_" .. tostring(rounded))
      end)
    end

    task.wait(15)
  end
end)
local v6 = {
  Dark = {
    Bg = Color3.fromRGB(7, 7, 7),
    Sidebar = Color3.fromRGB(10, 10, 10),
    Card = Color3.fromRGB(14, 14, 14),
    Elem = Color3.fromRGB(20, 20, 20),
    Hover = Color3.fromRGB(28, 28, 28),
    Line = Color3.fromRGB(32, 32, 32),
    Border = Color3.fromRGB(44, 44, 44),
    Text = Color3.fromRGB(245, 245, 245),
    SubText = Color3.fromRGB(140, 140, 140),
    Muted = Color3.fromRGB(88, 88, 88),
    Chrome = Color3.fromRGB(240, 240, 240),
    Black = Color3.fromRGB(7, 7, 7),
    Ok = Color3.fromRGB(120, 235, 165),
    Err = Color3.fromRGB(242, 95, 108),
    Glass = false,
  },
  Light = {
    Bg = Color3.fromRGB(244, 244, 246),
    Sidebar = Color3.fromRGB(236, 236, 240),
    Card = Color3.fromRGB(255, 255, 255),
    Elem = Color3.fromRGB(232, 232, 236),
    Hover = Color3.fromRGB(220, 220, 226),
    Line = Color3.fromRGB(214, 214, 220),
    Border = Color3.fromRGB(194, 194, 204),
    Text = Color3.fromRGB(16, 16, 20),
    SubText = Color3.fromRGB(96, 96, 108),
    Muted = Color3.fromRGB(134, 134, 146),
    Chrome = Color3.fromRGB(18, 18, 22),
    Black = Color3.fromRGB(250, 250, 252),
    Ok = Color3.fromRGB(26, 148, 76),
    Err = Color3.fromRGB(205, 52, 68),
    Glass = false,
  },
  ["Liquid Glass"] = {
    Bg = Color3.fromRGB(18, 22, 32),
    Sidebar = Color3.fromRGB(22, 26, 38),
    Card = Color3.fromRGB(30, 36, 52),
    Elem = Color3.fromRGB(44, 52, 72),
    Hover = Color3.fromRGB(58, 68, 92),
    Line = Color3.fromRGB(92, 108, 138),
    Border = Color3.fromRGB(188, 208, 240),
    Text = Color3.fromRGB(250, 252, 255),
    SubText = Color3.fromRGB(192, 204, 224),
    Muted = Color3.fromRGB(142, 156, 180),
    Chrome = Color3.fromRGB(235, 244, 255),
    Black = Color3.fromRGB(12, 16, 24),
    Ok = Color3.fromRGB(125, 242, 178),
    Err = Color3.fromRGB(255, 112, 128),
    Glass = true,
  },
  ["New Year"] = {
    Bg = Color3.fromRGB(11, 18, 30),
    Sidebar = Color3.fromRGB(13, 21, 36),
    Card = Color3.fromRGB(19, 30, 50),
    Elem = Color3.fromRGB(26, 40, 66),
    Hover = Color3.fromRGB(36, 54, 86),
    Line = Color3.fromRGB(42, 62, 96),
    Border = Color3.fromRGB(110, 148, 198),
    Text = Color3.fromRGB(240, 246, 255),
    SubText = Color3.fromRGB(148, 172, 206),
    Muted = Color3.fromRGB(96, 120, 156),
    Chrome = Color3.fromRGB(218, 236, 255),
    Black = Color3.fromRGB(10, 16, 28),
    Ok = Color3.fromRGB(120, 235, 180),
    Err = Color3.fromRGB(245, 100, 115),
    Glass = false,
  },
  Custom = {
    Bg = Color3.fromRGB(13, 11, 20),
    Sidebar = Color3.fromRGB(16, 14, 24),
    Card = Color3.fromRGB(22, 19, 34),
    Elem = Color3.fromRGB(32, 27, 48),
    Hover = Color3.fromRGB(44, 37, 64),
    Line = Color3.fromRGB(48, 40, 72),
    Border = Color3.fromRGB(78, 62, 114),
    Text = Color3.fromRGB(244, 242, 250),
    SubText = Color3.fromRGB(150, 142, 174),
    Muted = Color3.fromRGB(102, 94, 124),
    Chrome = Color3.fromRGB(162, 124, 255),
    Black = Color3.fromRGB(12, 10, 18),
    Ok = Color3.fromRGB(120, 235, 165),
    Err = Color3.fromRGB(242, 95, 108),
    Glass = false,
  },
}
local list2 = { "Dark", "Light", "Liquid Glass", "New Year", "Custom" }
local kind = "Dark"

pcall(function()
  if type(isfile) == "function" and type(readfile) == "function" and isfile(v1.ThemeFile) then
    local gsub = readfile(v1.ThemeFile):gsub("^%s+", ""):gsub("%s+$", "")

    if v6[gsub] then
      kind = gsub
    end
  end
end)
local textLabel = {}

for key, value4 in pairs(v6[kind]) do
  textLabel[key] = value4
end

local function f4(key2)
  local map = v6[key2]

  if not map then
    return
  end

  kind = key2

  for key3, value5 in pairs(map) do
    textLabel[key3] = value5
  end

  pcall(function()
    if type(makefolder) == "function" then
      makefolder(v1.Folder)
    end

    if type(writefile) == "function" then
      writefile(v1.ThemeFile, key2)
    end
  end)
end

local function f5(p2)
  local v7 = p2 or textLabel

  local function f6(chrome)
    return 0.2126 * chrome.R + 0.7152 * chrome.G + 0.0722 * chrome.B
  end

  local bg = v7.Bg
  local card = v7.Card
  local chrome2 = kind == "Custom" and v7.Chrome or v7.Hover

  return bg, card, chrome2, v7.Text,
    f6(chrome2) > 0.55 and Color3.fromRGB(16, 16, 20) or Color3.fromRGB(244, 244, 246),
    (kind == "Dark" or kind == "Light") and v7.Border or v7.Chrome
end

local function f7(p3)
  local whubIYSETTHEME = environment.__WHUB_IY_SET_THEME

  if type(whubIYSETTHEME) == "function" then
    local bg2, card2, chrome3, text2, color, border = f5(p3)
    pcall(whubIYSETTHEME, bg2, card2, chrome3, text2, color, border)
  end
end

local function f8(textLabel2, p4, textSize)
  textLabel2.TextSize = textSize or 13
  textLabel2.TextStrokeTransparency = 1
  textLabel2.Font = Enum.Font.GothamBold

  local bold = Enum.FontWeight.Bold

  if p4 == Enum.FontWeight.Bold or p4 == Enum.FontWeight.ExtraBold
    or p4 == Enum.FontWeight.Heavy then
    bold = Enum.FontWeight.ExtraBold
  elseif p4 == Enum.FontWeight.SemiBold or p4 == Enum.FontWeight.Medium then
    bold = Enum.FontWeight.Bold
  end

  pcall(function()
    textLabel2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", bold)
  end)
end

local function f9(textLabel3, medium, textSize2)
  textLabel3.TextSize = textSize2 or 12
  textLabel3.TextStrokeTransparency = 1
  textLabel3.Font = Enum.Font.GothamBold

  local extraBold = (medium == Enum.FontWeight.Bold or medium == Enum.FontWeight.ExtraBold)
      and Enum.FontWeight.ExtraBold
    or Enum.FontWeight.Bold
  pcall(function()
    textLabel3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", extraBold)
  end)
end

local function f10(input)
  return input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch
end

local function f11(input2)
  return input2.UserInputType == Enum.UserInputType.MouseMovement
    or input2.UserInputType == Enum.UserInputType.Touch
end

local function f12()
  local currentCamera = workspace.CurrentCamera

  if currentCamera and currentCamera.ViewportSize.X >= 320
    and currentCamera.ViewportSize.Y >= 240 then
    return currentCamera.ViewportSize
  end

  return Vector2.new(1280, 720)
end

local function getTouchEnabled()
  local v8 = f12()
  return userInputService.TouchEnabled or v8.X < 740
end

local function f13()
  if getTouchEnabled() then
    return 1
  end

  local v9 = f12()
  local lowest = math.min(v9.X / 1920, v9.Y / 1080)

  if lowest >= 1.06 then
    return math.clamp(1 + (lowest - 1) * 1.12, 1, 1.65)
  end

  if lowest <= 0.92 then
    return math.clamp(lowest, 0.78, 1)
  end

  return 1
end

local function waitForChild()
  if type(gethui) == "function" then
    local ok, hui = pcall(gethui)

    if ok and hui then
      return hui
    end
  end

  local ok2 = pcall(function() return coreGui.Name end)

  if ok2 then
    return coreGui
  end

  return localPlayer:WaitForChild("PlayerGui")
end

local function f14()
  if type(identifyexecutor) == "function" then
    local ok3, v10, v11 = pcall(identifyexecutor)

    if ok3 and v10 then
      return v11 and tostring(v10) .. " " .. tostring(v11) or tostring(v10)
    end
  end

  if type(getexecutorname) == "function" then
    local ok4, executorname = pcall(getexecutorname)

    if ok4 and executorname then
      return tostring(executorname)
    end
  end

  return "Unknown"
end

local v12 = require

local function f15(p5)
  local setclipboard = setclipboard or toclipboard or Clipboard and Clipboard.set

  if type(setclipboard) == "function" then
    return pcall(setclipboard, tostring(p5))
  end

  return false
end

local function f16(telegram)
  local v13 = tostring(telegram or "")

  if v13 == "" then
    return false
  end

  f15(v13)
  local openurl = openurl or browse or type(syn) == "table" and syn.open_url

  if type(openurl) == "function" then
    if pcall(openurl, v13) then
      return true
    end
  end

  if pcall(function() linkingService:OpenUrl(v13) end) then
    return true
  end

  return (pcall(function() guiService:OpenBrowserWindow(v13) end))
end

local function f17(p6, text3)
  pcall(function()
    local v14 = type(isfile) == "function" and isfile(p6) and type(readfile) == "function"

    if v14 then
      local ok5, v15 = pcall(readfile, p6)

      if ok5 and type(v15) == "string" and #v15 > 64 then
        return
      end
    end

    local base64decode = crypt and crypt.base64decode or base64 and base64.decode

    if type(makefolder) == "function" then
      makefolder(v1.Folder)
      makefolder(v1.Folder .. "/icons")
    end

    local hasWritefile = type(writefile) == "function"
    local v16 = hasWritefile

    if hasWritefile then
      local v17 = type(base64decode) == "function" and text3 ~= "" and text3:sub(1, 2) ~= "__"
      v16 = v17
    end

    if v16 then
      local v18 = base64decode(text3)

      if type(v18) == "string" and #v18 > 64 then
        writefile(p6, v18)
      end
    end
  end)

  if type(getcustomasset) == "function" and type(isfile) == "function" and isfile(p6) then
    local ok6, customasset = pcall(getcustomasset, p6)

    if ok6 and customasset and customasset ~= "" then
      return customasset
    end
  end

  return ""
end

local v19 = f17(
  v1.LogoFile,
  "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"
)
local v20 = f17(
  v1.UniversalFile,
  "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"
)
local v21 = {
  Home = f17(
    "Whub/icons/home.png",
    "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAQCSURBVHhe7ZpNiFZVGMdNDSwSm4KBEkJNx8nCKTfZhxUmCH4txC+cFhEtJhErbVVMiwiDAilqoYEiqTt1IbjwC0EcZ6dg9AHlQnARRmRo4gf6iweeF65/7sd7z71z3xk7P7iLGf7/53nOmTnnnnPuGTcuEolEIpFIJBJpFKAbeAF4GZgLPK6a+w5gCrAJOAVc4V7+Ao4D7wKT1DvmAdYDF6XRWfwCLNUYYxbga21hm3yqscYUQBdwWFtVkr1jckgAzwI/a2ucX4GPgPlAL/AqMJgzRIaBpzTHqAVYDvytrXC+AR5SjwE8CvygBueSdZR6Rh3AZq3cuQMMqD4N4GM1O7eAt1U/KgDGAzu0YucysEg9eQCrgGsayPlC9R3FFzUntErnLDBTPe0AzAN+14DOAeAR9TROQZH7qxZZ0LnngFnqaQxgdc6/6VbVh+LDa7smcEoPr1oAPtFKnBGbqIAPNZljE+x7qh8xgG+1AmfEX1XAspxX7KDqawd4X7M6jS1WfJH1kxbgrFV9bVgDgRuasRPL1Zxl9p+2oFJ9LQBfaTb7neqaBNitBdlcobrKABOB3yTRadU1DTDB9xZJhlRXGWCGz7ZJ1qiuEwAfSF02SdY7DHznpjyjuk4AvC512R/qadVVwresSe52dBWWwM8VtbbZqqsE8EpKkh7VdYJGamskSSCN1FZ3Ehs+wBKbSIHFwDTVtEvdtaVSVxI/HR4Cbks8W2DZrm+Feoqoq7ZcqiYBJgMHJUYWu2zdoTGyqFpbW1RJYmeAwBnxF3EIeEBjpVGltrapkgTYKd4WFiNrZ2d8prHSqFJb24QmAV4UX8u71RZS9k0Q6AO+U5HPE4ULmtDaShGaBNgnPiN1CQ1sVCHwpeqU0NpKEZIEeBj4Q3x7VJcEOCb6H4vmgpDaShOSBJgjHuNN1SUB3hK9nTl2qy5JSG2lCUmS4jHKeixP7p4jw5ObpzQhSTI8RY1J29iE5Mn1lCZkNxhSWKAnrdNq3w2+JEmMXtUlCWxMiOc18dh5QNDXqEzsfZxyIrRSdUkCGxPi0denLa66VFcJPxO8IIlOqi5JYGNCPPaqTDKsmloAtkki43PVtQCeF207jUnrgCdV1wL4XvTGFtXVAjAduKnZgKNAP7DAG2CPTUwDKiyanDxGEuuAdYm49tiYf8e31YrdNntM49aGX20JxTrvCY2ZBHhOTSXp15i1k/Fv1w65c4YBPJhzt6iIzOFYO/51OO0zWRa2pO3TOGkAC1PeOHn8A2zQOCOOr/Xt0pNdbPzXi7Yx23rs56vAEbtIof48gDf8Rul1idmKax163q7LVDlPrAXbrQFT/aCzR57cMV+Ex9WYlqdS3EgkEolEIpH/Pf8BzocFc/pCmGcAAAAASUVORK5CYII="
  ),
  Combat = f17(
    "Whub/icons/combat.png",
    "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAO3SURBVHhe7ZohjBQxFIZPIpEnkUgk8iQSiTyJRJ48h0QiTyJPIk8RBIKgyCkEIYQgCIIgSF7JH/5uev+8dmZ2p925pV+yZuft9PW1r+9vu0dHnU6nswdCCMchhHN+7uvzgyaEcM/MfgRiZr/N7KHaHSxm9iJ2PgnCpdodLGZ25QTgSu0Olh6AHoD/NAAsfSdm9t4JwAc8Q4XQ391qWPKemdlb7XQOBgj64IG+79bAjr/Szs2F6XKi718tmOZend8V6ITVK0Yze5QqvBognbTdVQDH1NlamNnLEMId9WFvmNmFOqlQ72Man2aqwDs+u4StPlfM7PUqghBCOFPnUpgSsNk4O6YDYGtmT8zsk9qlYJHdOLIPkPPqVAqn6l3nd4MZgxFVOzAWYDzX3zSBq7274HG6P9XfRCh4lFO1i1A8uW2R9mWSozuA+TvqEKf4FT/ZYEWoK75qewBritpXBQpNnUjIjuSu4NAkt0A2LY9czQdAAKnt0iDA2i7g7KhfFaDGtHHQzIF/AzAoo2BKKu0MNykDWk5BpIK2D3KVZFG86HOFbjL6kYyWwPpQzw+sxNoo2Icgyc3EEMJjtV2MnPBBSVPbEhgldCApg889wVSiUIl2F0bx0iJxMH4+amsAhx2ckqOXHJS5XhphET1W+xTHrz/Oez6r31P82qCXFnMZu+QonRWUUqm2XxtKDk6ldMnhjX4EHVT7SG2/NngblbmUylFph4dRUvtIbb82ZDYqc8nK4dI5IfJV7SO1/bqBbFTSz7W+EZjZm8SmqMaYy66eH9tEOX4N3mNmXxy/R/2aBGqsNghQHtW2BFZkOJX8HlVk7jtQETzO1XYxcrUX+am2tSlsimZpktl4ixhquNrVprCW1L1Zyh2EjOXvkvA0ysv/+gcjBTlcv3FSGIR6+R+hlM1J4rr5V1iHSJu7xEI1wLScprm3ABsmbw0CLU6jbpCTtHRwdGe3zb/E0tKZwsAXN1KLU1JmTJFsp3RjM7ZR4ci7nQctT6NuUNqgoIM5ceP9LrdRoWhypz2YpO9rwju6LN61tjea+C614agPApUyNd2qUlqYUuLFKGu4GwC+C3r/Ymzvz+fZNGvKWI4qZvbL+e6nfpeDAV9H5yPUBzmBshhxpmj7q4F3/O4d3i6w1O1+4NmC5NR3oNe3gadBbev8ElDsnOVEUwloCVaBNvK2NgwGqgBmxjenw9/5DP81WtcCtzRexVAdcND0APQA9AAMLjn2vqlpSWYrPe3S4lCY+y+xTqfTqcFf8LTyeRp6gRQAAAAASUVORK5CYII="
  ),
  Movement = f17(
    "Whub/icons/movement.png",
    "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAALgSURBVHhe7ZohcBRBEEUjIyMjkUgkMhKJREYikZFxSCQSiUQikchIJBKJjPtNfao3Nfk33bu57O7VTM2rWnPTM3t9O9Pdv/fOzgaDwWAwOClmdg7gg5ndmtkLHe8aOgzglzkA/prZK7XrEn/yPyfnix/hs9p2CYAv6jwB8ENtu8PMrtXxCQDf1b4rzOwlgHt1fII7Q+d0g5ldAPitTgu3Oq8bAHxTbxUA73VeF3iuX8Jbnds8ZnaVnfsSAK91ftOY2SWAP+poQl/VIPO6epih85sGwEd1cKKWDbhTdI1mYTBTBycAfKplBAB3uk6TuMihsDnA6/9IB7RfBUbOEQ+G/4NccATarwIjkeNcTXY64LRdBWYip3SOqVEHSdNVYCZy9Gyz6aE2TptVYCZy/POL0h7AG7UjzVaBtZRGuCNqTkVHhcGThdNTLjO74e7Te+xGJnI4pvbEG6Cr4Udv/15iJnKylMa+n9o/FwBf9T6bkokc7/Se65wJVoI657looN2cSOT4jkjPZJIFjmbXFJqJnKWpjJlAA9rMVd1thOO6/mbMiBxGff3i1csD4aLARbsk1hyk2c3wc18VOcfgTj2UxzVmaozZ47YqnnNXJQteLqyqscZZdNxWY+bsH0V2frNswe+i9pvDqi46i8fCKlLvQ6JqkURzdoHbjttWg9qCK+oRHDzJ7If2GmOfoLcmSe6/FruswGIA3i/orQmAd+oQKcVS1k0irB0er9oQSQZ52M4zGuHm8YqNQbGiHnFLF+OZqjxd0FuL2tbmZxybUZV3mbBqhloF6Q1UttCzoNf+q7KoCUo94E84Ii2Tm4GRXj0j0ZMnUTepSajV1cGMrJvUJE/RENOrM12jaaKusVK+OuuK8t+gEVELvQuiHF+ya09vTyhe1Fml67/HRq/BJrzj01fQK5mp8dnru9Q5XREpvK6DXkkkg9kfUNsuqbW32OxUu64p3wJpC2wwGAwGg9PwDwtRSLbzUZDiAAAAAElFTkSuQmCC"
  ),
  Visuals = f17(
    "Whub/icons/visuals.png",
    "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAONSURBVHhe7ZkvbBVBEMYrkZV1VCIxJJVIZGVlJRJZQ/IcilRCMMXVkLQOCQRBUEgkEolE9RvyvXzbXOd29u5e7/onzC955jK7t7M7+83Mva2tJEmSJEmSJEmSJEmSmTGzbQDPzGwF4COAPxYA4C+ATwBemdm+me34+e4FZrYL4Dkd9k5OBcAPMzsys0f+PXcOOX7inZgLAGdm9ti/99ZhqC7puEcbcTciwswOW/d6KaQX1IoHfk03Ak8AwDe/sBbcKIrcxcXFOwAfzOwzfwDOAbyVAE7aTAA/Aez59S0K7+HYhUr5KYgPeWKtcTrVNwCeaMwZn3k7j2wO/ToXgSltaFFy5LikMZ4QT8rbRQD4zfdwLEMcwAs+83YVjvx6Z2Wk8xTDy/zNk/E2E1h15ikbEUaQuBwzK0PO64SfujF73m4qvArdOZVxhuqLeSNBd77lPE/9ihrrxH5526novbvduTX/yts65tEE7XgYdhQ2P4ZIA6owe6g83mGpzMgBcOrtChRDPz9RCq4ejJ5ficiNYGryk3eohppOP1rYsbcvqP6PqBY+raupCNy8TuD985N2CMWGV8YbE568t/WouKkRhjSAA29c4PX09qNQXR/tbHPSxsYNhqSuRI9W5JDGOzl2nVInEZ2E1L4ZVixm/Dix7W1r1MSTV9HbedQj9KC+eNtBIifGTFZrjBhN3i5CLbAfP7gBapt7jBnbg+HqJ+qw7+27RAsZ08pGAjq08a1U7WuJ0dROkgylGKW4GqFwFqJMwCrQ2xakV71rQ9SwNa9sSKuYUW1QPdFIyEirc9Pns6jmr264xkRr5EFV0+doWldB7W3VoYYgcVG9+kH5vOo8n3t7opPv6UWhFTWTaNzptUPMw5UxYRotqP/nb8iul8Z056sbRoZS9WSitFiofZ1p5eax1BzRt4Jw09QsbXbvW0SiWOj28Z0xQ51biML7snYY8xVKY+Z3vjC0CUT9w1q0JKTN6Kmh96ydH/u1WZs9qti6Fi1N6KKuj9eAHSW/CoWCVShRpI07aHWJXWot+aJocWGb7NFmHAN4aWbvAXyVAH4B8F3PXusfpEFhLEiE51H7qYz8OrMY0oPr5fk5aOXwJVDk9WqJW2Xi19uNkOP8FLa80G0KN0KfqqqV4CZIEyimd9fxGuoJuBmnQ/m7i/7tOSkZxM97r6Foqb+IfjeXypIkSZIkSZIkSZLk/+QfyNaP7WuL40oAAAAASUVORK5CYII="
  ),
  Configs = f17(
    "Whub/icons/configs.png",
    "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAALQSURBVHhe7ZshcxRBEIUjI5GRSCQSGYlERp5EIiPjkPyESCQyEolEIpFIJO411VW9VXdvZ7M9me5eM1/Vur57b3dmuvuynauryWQymUxCEJFrEfkgIg8ZF4A7Eblh3cMRkbcAvgL4JwUA+K4Pmn2UoysO4DMbrALAk4i8Yl8lAHgH4BebqgbAHwDv2V8qdvMl292L5gf2mYJte9fKa5ye19GLv7eFLchr9hvOc2cewF8AnzIytT34O93yrLugD4s/F4pmexZdsIQUfuOMJj0Aj6y/oAvAnwkDwDcWVPTmOTabrZ1oO+Sa44exJ79KfLrtK1aesSPxk/0oKVVBRE4spKRuuR20GrEfBcAXjh3G2tEWxzQiBoDfbEiPKscN00o8Ks5x1VjyZV/x1UB7/RKhTjYWJt5XmVAnZb68QloR7KfrqqMbuSwHvWE9r69hPELailpZTEHLsGb+c02PrxA8Qlp+OCYazvAeXyF4hFox0XDX2dJkXyF4hETklmMSOJ1renyF4BWyX2yrJBZ0fWzouXwNUybUSZmvMqFOynyVCXVS5qtMqJMyX16h2QnOTjCX2QnOTnB2gqzn8jVMmVAnZb7KhDop81Um1EmZrzKhTsp8eYVe2gludXp7eH0N4xEa7QRbnd4eHl8heIQiOkHu9Pbw+ArBI9SK6YU7vT1amuwrhA2hi1djQZ3gRae3h+WPC1IeQOvlqJ5ZjhvsBFed3h6tV+S9u8iFjb60uOXYKqzirNDdyrHDaIliIcVWIH4iw0HrWBpdx8jNM9NhDxybjY3NbpEzLbZ1DKx+l02K6JjsVr/RW0a7AfCDRReyJ8UcE2L6UHJWf8G6vdWw1DmaF6w8rSa+X3LpTdv37ZFz9hktV6x8NDrBwj5TEZF7NnEUNr9YX4mOnhi3M1+z7bc46n8GLCfkJrwerCs76XZstLhR15OV4u6/G0wmk8lksuY/2kQ38LRMgooAAAAASUVORK5CYII="
  ),
  Themes = f17(
    "Whub/icons/themes.png",
    "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAPkSURBVHhe7dpb6BVVFMdx80ZqZJjpgxqYkCWpYSgE4oMPhmCmiJJiQl4SFUTxkiYqgaigRoYPFuWT4IUI0RRfRQ28UWQqpZKaYmiG4kNJ5TcWrAPjjzlz5rTn+J+J/Xn68z9r1tr7zJl9mZl27aIoiqIoiqKo5YBOwIvAGOBdYDHwPrAImAGMBvoDT+ixlQU8C0wHdgGXgX/I9gC4AHwBTASe0pyVAAwEPgFuaQ+b9AuwAXhea5QS8AywBfhDexLoLrAWeFJrlgbwhv/MW+l74HWt3eaAFdrSDPeAA8Bu4JJ+mMNfwHvahjYDbNUWZjicvJ7tJw2s0aCc1jzakjYAfKytymBnO/Ua9lH/v1iluR4bYKm2poEPNEcNMDjHFFnPdM3XcsAobUUOb2ueGuC5gJnjT2CQ5mwZoBvws7Yih3WaqwYYATzUAxLsy7HBr55TQHvN2xLARq2e069AL81ngH0a7I4B44F+wAAb/YHrGuQWaN7C2QjuP7k0Nq0tBNYD1/RD952d7US+PsDnGuT2p51Vb8NVDfZV59MaX6g6o779NCdKnF3TpzUw4VvgG18TpLH/907mTAIm6QFuscYWBugO3NGKwGcaa4DhASP7Ic2X5OPQb3oQ8CPQQeMLAUzVam6SxhprSMb12shOzZfkua/oQW6kxhcC2KOV3ByNNbaVBX7X4JzOar4kv29gW+c0mzQ+GNA5Y2A7pfHGB8QQUzRnDfCpBiec0PhgwMsN5ukvbZryWLs+52acobzuAxOkHR1z7B1sAO2RPC4Y8KZWSWGLlR8Crvt6jgCbgW3AOf2wjmHahyDAPK1QcuO0D0GAlVqh5N7RPgQBVmuFkputfQgCLNcKCQd9ZfYWsFc/bCPjtQ9B7BvVCm5vSux2DQpk6/6vbH73G6MfAV/75iqN3Zcs9na6P8xQNi0OSYm1nVvoFGiO2jQIdNUaxu9A2wOVM4ljjtuUrbHBgBeAvxOFjK3z+6bE2p7B5vAQSzRvFjsRwCv6/8L42vsnbSUwPyV2igY1abLmLAVgh7bUz/RkX6G1B8YCtzWoCcu0bmk0WA1e9K1oiNQ9RWkAXYAb2uoCPbLuLyXgQ211QW7We2ZQKn6rq95trBD7tFZp+UsNRdusdUrL3/Q4qz0ItFbrlBrwaoMHFc2qzi+gBpipvQhwQPNXQoHbZHuokbrmL70Cv4RpmrsygFkZj8zysoG1s+auDOA14KT2qklDNW+l+K5xScbNikYGa85KAnr6gsleeszLnvF31FyV5ttkewXW3h084e/7pTkPvKTH/+/4XsLGinF269oHT/u7i8ZGURRFURRFLfQvvN2qnWvToLkAAAAASUVORK5CYII="
  ),
  Settings = f17(
    "Whub/icons/settings.png",
    "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAATaSURBVHhe7ZotjBxHEIUNAw0DDQMDAw8GGhoeNAw8eMwwMNDQMDDQMDAwMDDQ8Fi19VavVz2vq2p6/lZ3p/mklSVP90xPd/28qrk3b05OTk5OTm5OKeWtmf1WSnnk730p5c7MftGxr45Syk9m9l8J4LX3Ou/VYGZf9aUVM/tWSvlR5754zOyjvmzCo85/lpRS3pnZJzP7gy/4VscAnKiZPelbRpjZ/3qPZwcDF8y1XfgTNgO+3o41s7/acYM831jAKJ5Cf3+M/J4W8bOZ/arXgJn9qc99FvCENwPXae75j14nd3UM3A1WQZf7yt+nUsoP18UdzcJAFmJm/7YLzyzKzP5GTND/r+D6zTaBD9uMih68wJIgqcAq2/sdBk/O44GmGZ4UQNCEz+t9Ac15NbBOvefumNkX58Hf6nWcZCnlvvVpZgbMu58TOCuzxYUaVPWeu5L46m4P5gamlhRxeOaA7+pDyb2O3QItCW5Voz0sA4XTHcQW/+1ALaH32hUurMPMftexCudi4bUKvPyoA1LXUJINONYCgBcIcUo6rkIZ3MUOBaes2SECL6rzybHqEb6uTwTRztOfJ3J5jjlxE9UVh5p/U/S4walVdRyPpseWiA4re9fesxKlSwRoHbsZ+Gdibhe4KZMqMNL/S2BzpLOEwAVhEW4lugp2broHeejO7yWXgafwvI4SrE3HbcJ7iAcFz/WU6Cqdf1ZovtdSmQUO0l04py2IgCfHOb+zllUkuX4CF6Km77oLNjSL8LS47sUANlnGIn12cP6kD7GKqD4HlLWfvZehQHHxxiuM7m6QbZUmXlIvVri+NIvMQs3eQRkcBhoz+6BzgGaIjOQek0InspYK4tfIprtEJja3q8k8N515RFakwZCxJtUXq4ujqOMzt6vevDXNTS/7eEozixsVKFCdN0skNCqRjyE2OGMXqzOvPeZtQIVZxLWGbF4ITnkmLV2sQQuYxAXCuKFEnaG5k4wC6Gp9gGAU7WpFdzcRQMOlcpSCVWwpyQZ81rHD8KZzer7t2rrpiQsbKncTn56IoQqtNas0t39hyio6TXGe/wIKpC5utKCnoPMAnz2Zy/Z4FywVTZ+rYXXXyWMsoh03I6Kw4O4k+XEkOnnwIONdnRKwXRlWvDQHnHFdNlCaVlcX8FqwMe29o16Ah2qHzUQ6X8fRWrqAtBS+qH5jzPz9Asd0lrYJVm0dWqhUaNZu3BiBmn7y/SDqRgG658NosF1MEqDC9DSYRTqiqo4v2DHSkN0ExUl3ml509hjt89PkJwGvJYpBI2vYRPQxZMnOty1xxBLt9zN7pIoxWodnLbuSBJ5rC5rVGUpZyGGY6vIqbIbkW8AHHbsr0Qawy4NT7NwDMGvsthFJqTxsiauIdn6UkQUydaL++NK4B3x+0kvwlKZqhUOYK5EHcIMbA6ybYSr8YnT5fBao0Se97yFEQmgERvguR89I4GH0vofA05otQCJUM0R5fSmRGDsEFTfI77SM66frKF21hRPbWUOaPoMB+Ng0uIbEXS4aPTN9nGiUWVoYEIcbrjclKouZOrtIDmgRlxeiu32MXI6p+VgFuJVo8QlRpsBfpCI94g+ssIH7NDmOJooFHjfJ5bdmtHmx+gPGS2CwfeWa/quhfgJ3KkH8XoY/n5ycnJy8Mr4DEuFf4zsUUK8AAAAASUVORK5CYII="
  ),
  Players = f17(
    "Whub/icons/players.png",
    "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"
  ),
  Houses = f17(
    "Whub/icons/houses.png",
    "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"
  ),
  Vehicles = f17(
    "Whub/icons/vehicles.png",
    "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAFXUlEQVR4nOWayasdRRSHv6rbL9E4xgFFcaWCA2oIBoKoqCC+hQsFBUXRJCvBhSKIG9E/Qd24c1roSoMKCoIzuIii2TihEUVBhUAGjcbEe29J6Tlw7Nd9+3Z3dd/30j8oKulbr86p02eudiEEhgzPwOEZODwDh2fg8AwcnoHDM3B4Bg7PwJEl3MuJQIP8O47UmMq+cU6Swro1nApHQYTVoAFO5hHwCHAD8APwE2lxMnAF8B3wGPBrCiG4BBrghZEXgLvoB18B1wD75P9hUQLwYo+bgU+BcSrVLIETGuuBB4GnRIvjs4WYgBcBXG6cXzQFOhCCM/tGmptS0MlaMhUZibitwOunjgJWwHFeBk4Cfm+jda6FCSjRs4FvhBllMuIwcMQw34bGSJygFXzUvpuBN+T3Sd8aMBLb0zcxkWeR4b+B60Qwmhu0QbT5D4EL5fAqgNtFAI2RJVD/yIRChbAb+Ji0eBV4WOiqn7mprRn4hsxoNhbV/2qzlzLwiqxZMllh05HJvNO8eUv/2jZn8Q0FoG9gWWxzYhzUUeA1EcZE5jZDQ9xnwB4TeYo0sDcBTAuIqxB25xhNARXs64Z+3gyUficCcELQG1UvU/+dxnO3VX9bVDmzd5EZqLmMzEgiAG/UWVUviOTz6h/D3ssmErRVf2sGcd4FfF1iBkpzYoZWqI2jgBciZwKXAT8De+XZHWadOqcvgAPAaYkzwWBS3veAiwvM4FzgL+BSeX4I+MRozLRuIuTlj24EngfOEQZiyIk4pUC6UQP+7KAesLYdI8sJBWsOGr4UbwOPiuYUCsGVCEBV+nTgc+AMOXzKBkpX0EOq/4h83ymmuSJj9BVZ3ubc4a1dliH0MGbRVUftDN9Py8vUjtJMAXj5w/uBZ0x2R87BjEvGpIcxi64tjdVvRB/2gBFQqQmMZJOoMi9xbGAih45+4CoTPv9F3qZVGvfJook4HSQRedI4OUzxo5uuULEOYMtiS1tNYAPwkDmbmsP54iAPWCedlRAZm/ivIe4X6fmtBSxLk8a+EK1LmMcJugKt2CNSP042Ox54HPgAeBY4T/ZbEsF2MZYqaG8QHmPlSC7sFTrPrIZUvbGnOD9nmqAxFd0qqfH+WQRbQl9YGe3fTAFWa8M6iOnmlcKApp5HJDvbbuqA1BjJG51Fe9xXNXhibg81mVMb7rcw2r7hm9gl9bk6lnXAH8CL+TCTEOqMZ9GufR5fY62GniVpeMZO8FsSVmIRdItUatrBGSUeXuZZtNebtXMhqyEAW2pGfC/hJp9fx3VdoYr24dycRABO5phOXm+qKm8SpKxNa7oBymjrfFGO91YC8DLHm5h3WVvQbLG2AELJs7Vyl170fUKtRGhdgSfv6qOHPqAdpcpU2Mn8rSmLx3N8kTFd0KjiaSx+wkktYwu5/w6cK4f1x7OAd4BLODYQ22W3Sj/xf87aFbTEtFSMpeMOybDeB+4BtuXuAJ30CO9ue0tbE3qIbcJXnqdD0rS9ANgoSZJq9bTKBwTZJErtCfN8q/mdXNx/s81HCi1QxtNRSZTsxWlhUzSbo+mQySFjCVoEJ1qyv0cN0FZXFU/a/NA7jcKNymDv5SYVGZ69iOhDAG5Onio/2fE1iMbLjiIsMjdozZOfY42qzpbcFyB2j77zg2Q8+TnW6EY/GtWzV98Hi+Jrx0jHUwihavgQQgyXm0II+8JK3CvrRnPslWok44kaBOO8JYTwUQhhbwjhyxDCjtzvfY4kPLkaX4nZOLpR1EzL4i46QL3w5Gp+Jqd3BfpHffYAOuHJNfxO0H61uVrQiKesIbHVdPBWPHkGDs/A4Rk4PAOHXzQDi8Y/yVypFfjmfjoAAAAASUVORK5CYII="
  ),
  Tools = f17(
    "Whub/icons/tools.png",
    "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAEa0lEQVR4nOWau6seRRjGfzvfnlN5ISppxELxQpDgJUcLbYRgRKwsFBsbNQgWYiX4H4h/gEpSiI0YCwtF5TQBRY+CYBSN0WAlihfUIEgg52T3lcXnlXH4bvtd3NsDw+7O7s7O895m5t3JzIwhIzBwBAaOwMARGDhyuqOoTOclYEMQQBZZaJHcCxLE8h+xdg6Do4T01cCNqvsY2JOArG8xIFMpJIR7gVeBr4GTwPvAKeAWkQ99soAQmfVjwDPAweh+KcFsAB8Ah1VX9kEAmTRaxaQXgaOqNxH0IGgSQuUC1wC/L+sKOe0JdpcDbwF3i+BI9XE8KGUBO8CfqwiGOc0jiODLEfmKJJFmR9HxNPA0cHEVMSCnWbh2K59/KCHvpo8i/yvAWeAT4IIsZ+mhMGswBvjE5krgO+CyqN7JVz7+KPDeuuYBOc1qvzLjB+X/PvQ5+S+Ah6X1dCY4i/zcgTFr0AKCShXQtkTKBVB16h7gQ2AT2K3Rpqn4nKJs40QoU8f2ATdFI4EHthMiv1GDvLdpateHULecVgkg6HgAuGRMR3dqju+u+duAbbnNtq6nzhhzmkWeBDTv6OnIlGfBBXUp8AZwveqPANcBtwLnJwk00CwmLW3rRHjX/kGR39P1nq63pllBoHkLyMYQPxQFsVnw5w5ERLNo8uTzCtokgDIy9Z8i83TCj9RwAX/uyeh9b+sv4Jvkm60QgOnbFfmvVBcPg1taChcaBidhU88ckdV4G4UE8Dbwg+qsbS4Q1MmTY0y9un5Js8RdPZuLyEjnPkReC7yWuIzHheMze2FmTZVMZb+ZnbV/UOhY6vitmd0/pY3DZnYqebdQOWNmub4xsR85zaLS1K/Al8ANkZn6pKZKg72rxdCbwGe6V0X827VOSBdOnjR5XhOrNL32X1hz2h/p/HiiwRhFZA3jUCbv7ep4zMyCytS+ZA2sBXzaW2nlmLI/vhD6Vy/J2F0k1x7R3YJ92jvScvmupK2JCDRP3s2UZAjztUERBcGQBMRSz/i4/zrwQBQQZ2vXmjH7ykQr7I0x+Qp/mNmPY+7FJcYvZvZE8q25+kVLyR8ysyvM7Fkz2zazn8f4/zkz+8jMjmokQT4/N3n7n2LAJLOPRyCP4ueA+4BPkzb2AzdH7lHoX8Fv0TPTo/2kztl6BbAo+TwKjJ4Kn9S+E1+ISLZGASxD/uKEtmKs5CdptiYBrJL8WhGGTH4dAugU+VULoHPkVymATpJflQA6S34VAug0+WUF0HnyywigF+QXFUBvyFfIF0xk9oJ8XQHEv7B6Qb6OC8R/c0/0hfy8FuDppauAd4A7+kJ+Xgvw3NtzIn+hL+TnFYD7/Z0Kfr0hP68A/HfT90n2xbM057tKfl4BeB7uBWl6M0pFVe8/JfIbXSNfxwUqwp9L0ztKRp4BHtdm5lwbEjqHrEZKLJ4H7NNW1XKVe/aaQFYzJxhvQ1s4Fd0mZAsmReOdGJ1GvuB7nSfelk1SjSMwcAQGjsDAERg4QtMdaBp/A/fuyACm5M96AAAAAElFTkSuQmCC"
  ),
  Teleports = f17(
    "Whub/icons/teleports.png",
    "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"
  ),
}

local function makeLabel(parent, udim, udim2, p7)
  local imageLabel = Instance.new("ImageLabel")
  imageLabel.Position = udim
  imageLabel.Size = udim2
  imageLabel.BackgroundColor3 = textLabel.Elem
  imageLabel.Image = v19
  imageLabel.ScaleType = Enum.ScaleType.Fit
  imageLabel.BorderSizePixel = 0
  imageLabel.Parent = parent

  if p7 and p7 > 0 then
    Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(0, p7)
  end

  if v19 == "" then
    local textLabel4 = Instance.new("TextLabel")
    textLabel4.Size = UDim2.fromScale(1, 1)
    textLabel4.BackgroundTransparency = 1
    textLabel4.Text = "W"
    textLabel4.TextColor3 = textLabel.Chrome

    f8(textLabel4, Enum.FontWeight.ExtraBold, 18)
    textLabel4.Parent = imageLabel
  end

  return imageLabel
end

local function getUiCorner(parent2, p8, color2, transparency)
  local uiCorner = Instance.new("UICorner")
  uiCorner.CornerRadius = UDim.new(0, p8 or 8)
  uiCorner.Parent = parent2

  local uiStroke = Instance.new("UIStroke")
  uiStroke.Color = color2 or textLabel.Border
  uiStroke.Transparency = transparency or 0.35
  uiStroke.Thickness = 1
  uiStroke.Parent = parent2

  return uiCorner, uiStroke
end

local function makeTextLabel(
  parent3, text4, udim3, udim4, p9, p10, textColor3, textXAlignment, p11
)
  local textLabel5 = Instance.new("TextLabel")
  textLabel5.BackgroundTransparency = 1
  textLabel5.Position = udim3
  textLabel5.Size = udim4
  textLabel5.Text = text4 or ""
  textLabel5.TextColor3 = textColor3 or textLabel.Text
  textLabel5.TextXAlignment = textXAlignment or Enum.TextXAlignment.Left

  if p11 then
    f9(textLabel5, p9 or Enum.FontWeight.Medium, p10 or 12)
  else
    f8(textLabel5, p9 or Enum.FontWeight.Medium, p10 or 13)
  end

  textLabel5.Parent = parent3
  return textLabel5
end

local function makeTextButton(frame, udim5, p12)
  local textButton = Instance.new("TextButton")
  textButton.AnchorPoint = Vector2.new(1, 0.5)
  textButton.Position = udim5
  textButton.Size = UDim2.fromOffset(26, 26)
  textButton.BackgroundColor3 = textLabel.Card
  textButton.Text = ""
  textButton.AutoButtonColor = false
  textButton.Parent = frame

  local _, uiStroke2 = getUiCorner(textButton, 7, textLabel.Line, 0.25)

  local frame2 = Instance.new("Frame")
  frame2.AnchorPoint = Vector2.new(0.5, 0.5)
  frame2.Position = UDim2.fromScale(0.5, 0.5)
  frame2.Size = UDim2.fromOffset(12, 1.5)
  frame2.Rotation = 45
  frame2.BackgroundColor3 = textLabel.SubText
  frame2.BorderSizePixel = 0
  frame2.Parent = textButton

  local frame3 = Instance.new("Frame")
  frame3.AnchorPoint = Vector2.new(0.5, 0.5)
  frame3.Position = UDim2.fromScale(0.5, 0.5)
  frame3.Size = UDim2.fromOffset(12, 1.5)
  frame3.Rotation = -45
  frame3.BackgroundColor3 = textLabel.SubText
  frame3.BorderSizePixel = 0
  frame3.Parent = textButton

  textButton.MouseEnter:Connect(function()
    tweenService:Create(textButton, TweenInfo.new(0.15), {
      BackgroundColor3 = textLabel.Hover,
    }):Play()
    tweenService:Create(uiStroke2, TweenInfo.new(0.15), { Color = textLabel.Border }):Play()
    tweenService:Create(frame2, TweenInfo.new(0.15), {
      BackgroundColor3 = textLabel.Text,
    }):Play()
    tweenService:Create(frame3, TweenInfo.new(0.15), {
      BackgroundColor3 = textLabel.Text,
    }):Play()
  end)
  textButton.MouseLeave:Connect(function()
    tweenService:Create(textButton, TweenInfo.new(0.15), {
      BackgroundColor3 = textLabel.Card,
    }):Play()
    tweenService:Create(uiStroke2, TweenInfo.new(0.15), { Color = textLabel.Line }):Play()
    tweenService:Create(frame2, TweenInfo.new(0.15), {
      BackgroundColor3 = textLabel.SubText,
    }):Play()
    tweenService:Create(frame3, TweenInfo.new(0.15), {
      BackgroundColor3 = textLabel.SubText,
    }):Play()
  end)
  textButton.MouseButton1Click:Connect(function()
    if p12 then
      p12()
    end
  end)

  return textButton
end

local function makeTextButton2(frame4, udim6, p13)
  local textButton2 = Instance.new("TextButton")
  textButton2.AnchorPoint = Vector2.new(1, 0.5)
  textButton2.Position = udim6
  textButton2.Size = UDim2.fromOffset(26, 26)
  textButton2.BackgroundColor3 = textLabel.Card
  textButton2.Text = ""
  textButton2.AutoButtonColor = false
  textButton2.Parent = frame4

  local _, uiStroke3 = getUiCorner(textButton2, 7, textLabel.Line, 0.25)

  local frame5 = Instance.new("Frame")
  frame5.AnchorPoint = Vector2.new(0.5, 0.5)
  frame5.Position = UDim2.fromScale(0.5, 0.5)
  frame5.Size = UDim2.fromOffset(10, 1.5)
  frame5.BackgroundColor3 = textLabel.SubText
  frame5.BorderSizePixel = 0
  frame5.Parent = textButton2

  textButton2.MouseEnter:Connect(function()
    tweenService:Create(textButton2, TweenInfo.new(0.15), {
      BackgroundColor3 = textLabel.Hover,
    }):Play()
    tweenService:Create(uiStroke3, TweenInfo.new(0.15), { Color = textLabel.Border }):Play()
    tweenService:Create(frame5, TweenInfo.new(0.15), {
      BackgroundColor3 = textLabel.Text,
    }):Play()
  end)
  textButton2.MouseLeave:Connect(function()
    tweenService:Create(textButton2, TweenInfo.new(0.15), {
      BackgroundColor3 = textLabel.Card,
    }):Play()
    tweenService:Create(uiStroke3, TweenInfo.new(0.15), { Color = textLabel.Line }):Play()
    tweenService:Create(frame5, TweenInfo.new(0.15), {
      BackgroundColor3 = textLabel.SubText,
    }):Play()
  end)
  textButton2.MouseButton1Click:Connect(function()
    if p13 then
      p13()
    end
  end)

  return textButton2
end

local v22

do
  local v23 = 0
  v22 = v23
end

local list3 = {}
local create

local function makeBlurEffect(visible, uiBlurPct)
  v22 = v22 + 1
  local v24 = v22

  if create then
    local v25 = pcall
    v25(function() create:Cancel() end)
    create = nil
  end

  for _, value6 in ipairs(list3) do
    pcall(function() value6:Cancel() end)
  end

  table.clear(list3)
  local whubUIBlur = lighting:FindFirstChild("Whub_UIBlur")
  local v26 = not whubUIBlur or not whubUIBlur:IsA("BlurEffect")

  if v26 then
    if visible then
      whubUIBlur = Instance.new("BlurEffect")
      whubUIBlur.Name = "Whub_UIBlur"
      whubUIBlur.Size = 0
      whubUIBlur.Parent = lighting
    end
  end

  local blurEffect = whubUIBlur and whubUIBlur:IsA("BlurEffect")

  if blurEffect then
    local rounded2 = visible and math.floor((uiBlurPct or 40) * 0.56 + 0.5) or 0

    if visible then
      whubUIBlur.Enabled = true
    end

    create = tweenService:Create(whubUIBlur, TweenInfo.new(
      0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
    ), { Size = rounded2 })
    create:Play()

    if not visible then
      task.delay(0.24, function()
        if v22 ~= v24 then
          return
        end

        if whubUIBlur and whubUIBlur.Parent and whubUIBlur.Size < 0.5 then
          whubUIBlur.Enabled = false
        end
      end)
    end
  end

  local clamped = visible and math.clamp(1 - (uiBlurPct or 40) / 100 * 0.58, 0.3, 0.98) or 1

  local function findFirstChild(coreGui2)
    if not coreGui2 then
      return
    end

    for _, value7 in ipairs({ "Whub_MainUI", "Whub_Launcher", "Whub_KeySystem" }) do
      local findFirstChild2 = coreGui2:FindFirstChild(value7)
      local whubInputBlocker = findFirstChild2
        and findFirstChild2:FindFirstChild("WhubInputBlocker")

      if whubInputBlocker and whubInputBlocker:IsA("GuiObject") then
        whubInputBlocker.BackgroundColor3 = Color3.fromRGB(6, 8, 12)
        local create2 = tweenService:Create(whubInputBlocker, TweenInfo.new(
          0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
        ), { BackgroundTransparency = clamped })
        table.insert(list3, create2)
        create2:Play()
      end
    end
  end

  pcall(function() findFirstChild(typeof(gethui) == "function" and gethui() or nil) end)
  pcall(function() findFirstChild(coreGui) end)
end

local function makeTextButton3(parent4)
  local whubInputBlocker2 = Instance.new("TextButton")
  whubInputBlocker2.Name = "WhubInputBlocker"
  whubInputBlocker2.Size = UDim2.fromScale(1, 1)
  whubInputBlocker2.BackgroundColor3 = Color3.fromRGB(6, 8, 12)
  whubInputBlocker2.BackgroundTransparency = 1
  whubInputBlocker2.Text = ""
  whubInputBlocker2.AutoButtonColor = false
  whubInputBlocker2.Modal = true
  whubInputBlocker2.ZIndex = 0
  whubInputBlocker2.Parent = parent4

  return whubInputBlocker2
end

local function makeScale(frame6, p14)
  local scale = p14 or f13()

  local uiScale = Instance.new("UIScale")
  uiScale.Scale = scale * 0.92
  uiScale.Parent = frame6

  frame6.BackgroundTransparency = 0
  tweenService:Create(
    uiScale, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    { Scale = scale }
  ):Play()
  return uiScale
end

local function create3(_, uiScale2, p15, clamped2)
  local v27 = clamped2 or f13()

  if uiScale2 then
    tweenService:Create(uiScale2, TweenInfo.new(
      0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.In
    ), { Scale = v27 * 0.92 }):Play()
  end

  task.delay(0.15, function()
    if p15 then
      p15()
    end
  end)
end

local function makeTextButton4(frame7, p16, p17, text5, p18)
  local whubConfirmOverlay = frame7:FindFirstChild("WhubConfirmOverlay")

  if whubConfirmOverlay then
    whubConfirmOverlay:Destroy()
  end

  local whubConfirmOverlay2 = Instance.new("TextButton")
  whubConfirmOverlay2.Name = "WhubConfirmOverlay"
  whubConfirmOverlay2.Size = UDim2.fromScale(1, 1)
  whubConfirmOverlay2.BackgroundColor3 = Color3.new(0, 0, 0)
  whubConfirmOverlay2.BackgroundTransparency = 1
  whubConfirmOverlay2.Text = ""
  whubConfirmOverlay2.AutoButtonColor = false
  whubConfirmOverlay2.ZIndex = 50
  whubConfirmOverlay2.Parent = frame7

  Instance.new("UICorner", whubConfirmOverlay2).CornerRadius = UDim.new(0, 12)

  local frame8 = Instance.new("Frame")
  frame8.AnchorPoint = Vector2.new(0.5, 0.5)
  frame8.Position = UDim2.fromScale(0.5, 0.5)
  frame8.Size = UDim2.fromOffset(310, 144)
  frame8.BackgroundColor3 = textLabel.Sidebar
  frame8.BorderSizePixel = 0
  frame8.ZIndex = 51
  frame8.Parent = whubConfirmOverlay2

  getUiCorner(frame8, 10, textLabel.Border, 0.2)

  local instance2 = Instance.new("UIScale", frame8)
  instance2.Scale = 0.92

  tweenService:Create(whubConfirmOverlay2, TweenInfo.new(0.18), {
    BackgroundTransparency = 0.45,
  }):Play()
  tweenService:Create(
    instance2, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    { Scale = 1 }
  ):Play()

  local textLabel6 = makeTextLabel(
    frame8, p16, UDim2.fromOffset(18, 16), UDim2.new(1, -36, 0, 20), Enum.FontWeight.Bold, 15,
    textLabel.Text
  )
  textLabel6.ZIndex = 52

  local textLabel7 = makeTextLabel(
    frame8, p17, UDim2.fromOffset(18, 40), UDim2.new(1, -36, 0, 34), Enum.FontWeight.Medium, 12,
    textLabel.SubText
  )
  textLabel7.TextWrapped = true
  textLabel7.ZIndex = 52

  local textButton3 = Instance.new("TextButton")
  textButton3.AnchorPoint = Vector2.new(0, 1)
  textButton3.Position = UDim2.new(0, 18, 1, -16)
  textButton3.Size = UDim2.new(0.5, -23, 0, 34)
  textButton3.BackgroundColor3 = textLabel.Elem
  textButton3.Text = "Cancel"
  textButton3.TextColor3 = textLabel.Text
  textButton3.AutoButtonColor = false
  textButton3.ZIndex = 52

  f8(textButton3, Enum.FontWeight.SemiBold, 12)
  textButton3.Parent = frame8
  getUiCorner(textButton3, 7, textLabel.Border, 0.3)

  local textButton4 = Instance.new("TextButton")
  textButton4.AnchorPoint = Vector2.new(1, 1)
  textButton4.Position = UDim2.new(1, -18, 1, -16)
  textButton4.Size = UDim2.new(0.5, -23, 0, 34)
  textButton4.BackgroundColor3 = textLabel.Chrome
  textButton4.Text = text5 or "Confirm"
  textButton4.TextColor3 = textLabel.Black
  textButton4.AutoButtonColor = false
  textButton4.ZIndex = 52

  f8(textButton4, Enum.FontWeight.Bold, 12)
  textButton4.Parent = frame8
  Instance.new("UICorner", textButton4).CornerRadius = UDim.new(0, 7)

  local function create4()
    tweenService:Create(whubConfirmOverlay2, TweenInfo.new(0.14), {
      BackgroundTransparency = 1,
    }):Play()
    tweenService:Create(instance2, TweenInfo.new(0.14), { Scale = 0.92 }):Play()
    task.delay(0.15, function()
      if whubConfirmOverlay2.Parent then
        whubConfirmOverlay2:Destroy()
      end
    end)
  end

  textButton3.MouseButton1Click:Connect(create4)
  whubConfirmOverlay2.MouseButton1Click:Connect(create4)
  textButton4.MouseButton1Click:Connect(function()
    create4()

    if p18 then
      p18()
    end
  end)
end

local function connect(p19, p20)
  local v28 = p20 or p19
  local inputBegan = v28.InputBegan
  local v29, position, position2
  inputBegan:Connect(function(p21)
    if f10(p21) then
      v29 = true
      position = p21.Position
      position2 = p19.Position
    end
  end)

  userInputService.InputChanged:Connect(function(input3)
    if v29 and f11(input3) then
      local v30 = input3.Position - position
      p19.Position = UDim2.new(
        position2.X.Scale, position2.X.Offset + v30.X, position2.Y.Scale,
        position2.Y.Offset + v30.Y
      )
    end
  end)
  userInputService.InputEnded:Connect(function(input4)
    if f10(input4) then
      v29 = false
    end
  end)
end

local function makeTextButton5(frame9, p22, p23, p24, p25)
  local whubResizeGrip = Instance.new("TextButton")
  whubResizeGrip.Name = "WhubResizeGrip"
  whubResizeGrip.AnchorPoint = Vector2.new(1, 1)
  whubResizeGrip.Position = UDim2.new(1, -2, 1, -2)
  whubResizeGrip.Size = UDim2.fromOffset(20, 20)
  whubResizeGrip.BackgroundTransparency = 1
  whubResizeGrip.ClipsDescendants = true
  whubResizeGrip.Text = ""
  whubResizeGrip.ZIndex = 20
  whubResizeGrip.Parent = frame9

  local frame10 = Instance.new("Frame")
  frame10.AnchorPoint = Vector2.new(1, 1)
  frame10.Position = UDim2.new(1, -2, 1, -2)
  frame10.Size = UDim2.fromOffset(28, 28)
  frame10.BackgroundTransparency = 1
  frame10.ZIndex = 21
  frame10.Parent = whubResizeGrip

  Instance.new("UICorner", frame10).CornerRadius = UDim.new(0, 14)

  local uiStroke4 = Instance.new("UIStroke")
  uiStroke4.Color = textLabel.Muted
  uiStroke4.Transparency = 0.15
  uiStroke4.Thickness = 2.5
  uiStroke4.Parent = frame10

  local flag2 = false
  local scale2 = 1

  whubResizeGrip.MouseEnter:Connect(function()
    tweenService:Create(uiStroke4, TweenInfo.new(0.12), {
      Color = textLabel.Chrome,
      Transparency = 0,
    }):Play()
  end)
  whubResizeGrip.MouseLeave:Connect(function()
    if not flag2 then
      tweenService:Create(uiStroke4, TweenInfo.new(0.12), {
        Color = textLabel.Muted,
        Transparency = 0.15,
      }):Play()
    end
  end)

  local inputBegan2 = whubResizeGrip.InputBegan
  local position3, vector
  inputBegan2:Connect(function(p26)
    if f10(p26) then
      flag2 = true
      position3 = p26.Position
      local uiScale3 = frame9:FindFirstChildOfClass("UIScale")
      scale2 = uiScale3 and uiScale3.Scale > 0.05 and uiScale3.Scale or 1
      vector = Vector2.new(frame9.AbsoluteSize.X / scale2, frame9.AbsoluteSize.Y / scale2)
    end
  end)
  local connect2 = userInputService.InputChanged:Connect(function(input5)
    if flag2 and f11(input5) then
      local v31 = (input5.Position - position3) / math.max(0.05, scale2)
      local clamped3 = math.clamp(math.floor(vector.X + v31.X * 1.5), p22, p24)
      local clamped4 = math.clamp(math.floor(vector.Y + v31.Y * 1.5), p23, p25)

      frame9.Size = UDim2.fromOffset(clamped3, clamped4)
    end
  end)
  local connect3 = userInputService.InputEnded:Connect(function(input6)
    if f10(input6) and flag2 then
      flag2 = false
      tweenService:Create(uiStroke4, TweenInfo.new(0.12), {
        Color = textLabel.Muted,
        Transparency = 0.15,
      }):Play()
    end
  end)

  frame9.Destroying:Connect(function()
    connect2:Disconnect()
    connect3:Disconnect()
  end)
end

local v32 = {
  Enabled = false,
  Alias = "WhubUser",
  RealName = localPlayer.Name,
  RealDisplay = localPlayer.DisplayName,
  OrigText = setmetatable({}, { __mode = "k" }),
  OrigImage = setmetatable({}, { __mode = "k" }),
  TextConns = setmetatable({}, { __mode = "k" }),
  Conns = {},
  Listeners = {},
}

local function gsub4(text6)
  if type(text6) ~= "string" or text6 == "" then
    return text6
  end

  local gsub5 = text6

  if v32.RealDisplay ~= "" then
    gsub5 = gsub5:gsub(v32.RealDisplay:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"), v32.Alias)
  end

  if v32.RealName ~= "" then
    gsub5 = gsub5:gsub(v32.RealName:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"), v32.Alias)
  end

  return gsub5
end

local function f20(text7)
  if type(text7) ~= "string" or text7 == "" then
    return false
  end

  if v32.RealName ~= "" and text7:find(v32.RealName, 1, true) then
    return true
  end

  if v32.RealDisplay ~= "" and text7:find(v32.RealDisplay, 1, true) then
    return true
  end

  return false
end

local function connect4(key4)
  if not v32.Enabled then
    return
  end

  local ok8, result2 = pcall(function()
    return key4:IsA("TextLabel") or key4:IsA("TextBox") or key4:IsA("TextButton")
  end)

  if ok8 and result2 then
    local text8 = key4.Text

    if f20(text8) then
      if not v32.OrigText[key4] then
        v32.OrigText[key4] = text8
      end

      key4.Text = gsub4(text8)

      if not v32.TextConns[key4] then
        v32.TextConns[key4] = key4:GetPropertyChangedSignal("Text"):Connect(function()
          if v32.Enabled and f20(key4.Text) then
            v32.OrigText[key4] = key4.Text
            key4.Text = gsub4(key4.Text)
          end
        end)
      end
    end

    return
  end

  local ok9, result3 = pcall(function()
    return key4:IsA("ImageLabel") or key4:IsA("ImageButton")
  end)

  if ok9 and result3 then
    local image = key4.Image

    if type(image) == "string" and image:find(tostring(localPlayer.UserId), 1, true) then
      if not v32.OrigImage[key4] then
        v32.OrigImage[key4] = image
      end

      key4.Image = ""
    end
  end
end

local function f21(instance3)
  if not instance3 then
    return
  end

  task.spawn(function()
    local ok10, result4 = pcall(function() return instance3:GetDescendants() end)

    if not ok10 or type(result4) ~= "table" then
      return
    end

    for i = 1, #result4 do
      if not v32.Enabled then
        return
      end

      connect4(result4[i])

      if i % 160 == 0 then
        task.wait()
      end
    end
  end)
end

function v32.Set(p27)
  v32.Enabled = p27 == true

  for _, value8 in ipairs(v32.Conns) do
    pcall(function() value8:Disconnect() end)
  end

  table.clear(v32.Conns)

  if v32.Enabled then
    local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
    f21(coreGui)

    if playerGui then
      f21(playerGui)
    end

    if type(gethui) == "function" then
      local ok11, hui2 = pcall(gethui)

      if ok11 and hui2 and hui2 ~= coreGui then
        f21(hui2)
      end
    end

    table.insert(v32.Conns, coreGui.DescendantAdded:Connect(function(descendant)
      if v32.Enabled then
        task.defer(connect4, descendant)
      end
    end))

    if playerGui then
      table.insert(v32.Conns, playerGui.DescendantAdded:Connect(function(descendant2)
        if v32.Enabled then
          task.defer(connect4, descendant2)
        end
      end))
    end

    table.insert(v32.Conns, guiService.MenuOpened:Connect(function()
      if v32.Enabled then
        local robloxGui = coreGui:FindFirstChild("RobloxGui")

        if robloxGui then
          f21(robloxGui)
        end
      end
    end))
  else
    for key5, value9 in pairs(v32.OrigText) do
      if key5 and key5.Parent then
        pcall(function() key5.Text = value9 end)
      end
    end

    for key6, value10 in pairs(v32.OrigImage) do
      if key6 and key6.Parent then
        pcall(function() key6.Image = value10 end)
      end
    end

    for _, value11 in pairs(v32.TextConns) do
      pcall(function() value11:Disconnect() end)
    end

    table.clear(v32.OrigText)
    table.clear(v32.OrigImage)
    table.clear(v32.TextConns)
  end

  for _, value12 in ipairs(v32.Listeners) do
    pcall(value12, v32.Enabled)
  end
end

local function makeScreenGui(p28, p29)
  local parent6 = waitForChild()
  local whubLoader = parent6:FindFirstChild("Whub_Loader")

  if whubLoader then
    whubLoader:Destroy()
  end

  local whubLoader2 = Instance.new("ScreenGui")
  whubLoader2.Name = "Whub_Loader"
  whubLoader2.IgnoreGuiInset = true
  whubLoader2.ResetOnSpawn = false
  whubLoader2.DisplayOrder = 1001

  pcall(function()
    if syn and syn.protect_gui then
      syn.protect_gui(whubLoader2)
    end
  end)
  whubLoader2.Parent = parent6
  local v39 = f12()
  local lowest2 = math.min(348, math.floor(v39.X * 0.9))

  local frame16 = Instance.new("Frame")
  frame16.AnchorPoint = Vector2.new(0.5, 0.5)
  frame16.Position = UDim2.new(0.5, 0, 0.5, 0)
  frame16.Size = UDim2.fromOffset(lowest2, 128)
  frame16.BackgroundColor3 = textLabel.Bg
  frame16.ClipsDescendants = true
  frame16.BorderSizePixel = 0
  frame16.Parent = whubLoader2

  getUiCorner(frame16, 12, textLabel.Border, 0.25)
  local scale4 = makeScale(frame16)
  makeLabel(frame16, UDim2.fromOffset(20, 20), UDim2.fromOffset(42, 42), 9)
  makeTextLabel(
    frame16, "Whub", UDim2.fromOffset(72, 20), UDim2.fromOffset(200, 20), Enum.FontWeight.Bold,
    17, textLabel.Text
  )
  local textLabel9 = makeTextLabel(
    frame16, p28 or "INITIALIZING", UDim2.fromOffset(72, 42), UDim2.fromOffset(240, 14),
    Enum.FontWeight.Medium, 10, textLabel.SubText, nil, true
  )

  local frame17 = Instance.new("Frame")
  frame17.Position = UDim2.fromOffset(20, 84)
  frame17.Size = UDim2.new(1, -40, 0, 3)
  frame17.BackgroundColor3 = textLabel.Elem
  frame17.BorderSizePixel = 0
  frame17.Parent = frame16

  Instance.new("UICorner", frame17).CornerRadius = UDim.new(1, 0)

  local frame18 = Instance.new("Frame")
  frame18.Size = UDim2.new(0, 0, 1, 0)
  frame18.BackgroundColor3 = textLabel.Chrome
  frame18.BorderSizePixel = 0
  frame18.Parent = frame17

  Instance.new("UICorner", frame18).CornerRadius = UDim.new(1, 0)
  local textLabel10 = makeTextLabel(
    frame16, "0%", UDim2.fromOffset(20, 96), UDim2.new(1, -40, 0, 14), Enum.FontWeight.Medium,
    10, textLabel.Muted, nil, true
  )
  local list4 = {
    { 0.35, p29 or p28 or "INITIALIZING", "35%" },
    { 0.72, "PLACEID: " .. tostring(game.PlaceId), "72%" }, { 1, "READY", "100%" },
  }

  for _, value13 in ipairs(list4) do
    textLabel9.Text = value13[2]
    textLabel10.Text = value13[3]
    tweenService:Create(frame18, TweenInfo.new(
      0.08, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
    ), { Size = UDim2.new(value13[1], 0, 1, 0) }):Play()
    task.wait(0.07)
  end

  create3(frame16, scale4, function() whubLoader2:Destroy() end)
  task.wait(0.08)
end

makeScreenGui("INITIALIZING WHUB")

if not f1() then
  return
end

makeBlurEffect(true, 40)
if not f1() then
  makeBlurEffect(false, 0)

  return
end

local function f23()
  local ok15, result9 = pcall(function()
    return marketplaceService:GetProductInfo(game.PlaceId)
  end)

  if ok15 and type(result9) == "table" and result9.Name then
    return result9.Name
  end

  return "Place #" .. tostring(game.PlaceId)
end

local findFirstChild3

local function makeTextButton7(kind2)
  local v42, v43, v44, object

  do
    if type(environment.__WHUB_FORCE_UNLOAD) == "function" then
      pcall(environment.__WHUB_FORCE_UNLOAD)
    end

    environment.__WHUB_UNLOADED = false
    v42 = kind2 == "phonk_chess"
    v43 = kind2 == "brookhaven"
    v44 = kind2 == "block_mayhem"
    environment.__WHUB_HUB_ACTIVE = true
    object = waitForChild()
    local whubMainUI = object:FindFirstChild("Whub_MainUI")

    if whubMainUI then
      whubMainUI:Destroy()
    end

    local whubBlackScreen = object:FindFirstChild("Whub_BlackScreen")

    if whubBlackScreen then
      whubBlackScreen:Destroy()
    end
  end

  local whubMainUI2 = Instance.new("ScreenGui")
  whubMainUI2.Name = "Whub_MainUI"
  whubMainUI2.IgnoreGuiInset = true
  whubMainUI2.ResetOnSpawn = false
  whubMainUI2.DisplayOrder = 998

  pcall(function()
    if syn and syn.protect_gui then
      syn.protect_gui(whubMainUI2)
    end
  end)
  whubMainUI2.Parent = object
  local textButton9 = makeTextButton3(whubMainUI2)
  local list5 = {}

  local function getConnect(connect5)
    table.insert(list5, connect5)
    return connect5
  end

  local v45

  do
    local clamped5 = math.clamp(math.round(f13() * 100), 40, 300)
    v45 = {
      menuKey = Enum.KeyCode.RightControl,
      listeningKey = false,
      hideUsername = v32.Enabled,
      aimbot = false,
      aimAlways = false,
      aimPart = "Head",
      aimSmooth = 0.25,
      aimFov = 140,
      aimShowFov = true,
      aimTeamCheck = true,
      aimWallCheck = false,
      triggerbot = false,
      walkSpeedOn = false,
      walkSpeed = 24,
      jumpPowerOn = false,
      jumpPower = 60,
      infJump = false,
      fly = false,
      flySpeed = 65,
      noclip = false,
      clickTp = false,
      antiAfk = true,
      uiBlur = true,
      uiBlurPct = 40,
      uiScale = clamped5,
      menuBtnSize = 100,
      fpsBoost = false,
      hideVfx = false,
      blackScreen = false,
      autoReconnect = false,
      fastAutoLaunch = f2(),
      bhSpectate = false,
      bhOrbit = false,
      bhHeadsit = false,
      bhTouchFling = false,
      bhRainbowBody = false,
      bhRainbowName = false,
      bhNameSpam = false,
      bhAntiBan = false,
      bhDoorNoclip = false,
      bhSafeEsp = false,
      bhVehEsp = false,
      bhRainbowHouse = false,
      bhCarSpeedOn = false,
      bhCarSpeed = 140,
      bhNoCarBypass = false,
      bhRainbowCar = false,
      bhAutoBomb = false,
      bhLockTime = false,
      bhWorldTime = 14,
    }
  end

  local frame19

  local function f24()
    makeBlurEffect(v45.uiBlur and frame19 and frame19.Visible, v45.uiBlurPct)
  end

  local v46 = {
    Brightness = lighting.Brightness,
    GlobalShadows = lighting.GlobalShadows,
    FogEnd = lighting.FogEnd,
    Ambient = lighting.Ambient,
  }
  local live = {}
  local live2 = {}
  local now = os.clock()

  local function getCharacter()
    local character = localPlayer.Character

    if not character then
      return nil, nil, nil
    end

    return character, character:FindFirstChildOfClass("Humanoid"),
      character:FindFirstChild("HumanoidRootPart")
  end

  local frame20, v47, visible2, v48

  do
    frame20 = Instance.new("Frame")
    frame20.AnchorPoint = Vector2.new(0.5, 0.5)
    frame20.BackgroundTransparency = 1
    frame20.Visible = false
    frame20.Parent = whubMainUI2

    local _, uiStroke6 = getUiCorner(frame20, 9999, textLabel.Chrome, 0.35)
    uiStroke6.Thickness = 1.2
    v47 = f12()
    visible2 = getTouchEnabled()
    local lowest3 = math.min(700, math.floor(v47.X * 0.94))
    local lowest4 = math.min(476, math.floor(v47.Y * 0.88))

    v48 = visible2 and 138 or 168

    frame19 = Instance.new("Frame")
    frame19.AnchorPoint = Vector2.new(0.5, 0.5)
    frame19.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame19.Size = UDim2.fromOffset(lowest3, lowest4)
  end

  frame19.BackgroundColor3 = textLabel.Bg
  frame19.ClipsDescendants = false
  frame19.BorderSizePixel = 0
  frame19.Parent = whubMainUI2

  local _, uiStroke7 = getUiCorner(frame19, 12, textLabel.Border, 0.25)
  local whubGlassSheen

  do
    whubGlassSheen = Instance.new("Frame")
    whubGlassSheen.Name = "WhubGlassSheen"
    whubGlassSheen.Size = UDim2.fromScale(1, 1)
    whubGlassSheen.BackgroundColor3 = Color3.fromRGB(220, 236, 255)
    whubGlassSheen.BackgroundTransparency = 0.88
    whubGlassSheen.BorderSizePixel = 0
    whubGlassSheen.ZIndex = 0
    whubGlassSheen.Visible = false
    whubGlassSheen.Parent = frame19

    Instance.new("UICorner", whubGlassSheen).CornerRadius = UDim.new(0, 12)

    local instance4 = Instance.new("UIGradient", whubGlassSheen)
    instance4.Rotation = 135
    instance4.Transparency = NumberSequence.new({
      NumberSequenceKeypoint.new(0, 0.65), NumberSequenceKeypoint.new(0.32, 0.94),
      NumberSequenceKeypoint.new(0.68, 0.98), NumberSequenceKeypoint.new(1, 0.8),
    })
  end

  local uiGradient = Instance.new("UIGradient")
  uiGradient.Rotation = 135
  uiGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.45, Color3.fromRGB(165, 200, 255)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(115, 130, 165)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(235, 245, 255)),
  })
  uiGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.08), NumberSequenceKeypoint.new(0.4, 0.62),
    NumberSequenceKeypoint.new(0.65, 0.72), NumberSequenceKeypoint.new(1, 0.2),
  })
  uiGradient.Enabled = false
  uiGradient.Parent = uiStroke7

  local uiScale4 = Instance.new("UIScale")
  uiScale4.Scale = 0.92
  uiScale4.Parent = frame19

  frame19.BackgroundTransparency = 0
  local create5 = tweenService:Create(uiScale4, TweenInfo.new(
    0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
  ), { Scale = math.clamp((v45.uiScale or 100) / 100, 0.4, 3) })
  local frame21

  do
    create5:Play()
    makeTextButton5(frame19, 580, 400, 980, 720)

    frame21 = Instance.new("Frame")
    frame21.Size = UDim2.new(1, 0, 0, 52)
    frame21.BackgroundTransparency = 1
    frame21.Parent = frame19

    connect(frame19, frame21)

    local frame22 = Instance.new("Frame")
    frame22.Position = UDim2.new(0, 0, 1, -1)
    frame22.Size = UDim2.new(1, 0, 0, 1)
    frame22.BackgroundColor3 = textLabel.Line
    frame22.BorderSizePixel = 0
    frame22.Parent = frame21
  end

  makeLabel(frame21, UDim2.fromOffset(14, 10), UDim2.fromOffset(32, 32), 7)

  makeTextLabel(
    frame21, "Whub", UDim2.fromOffset(54, 9), UDim2.fromOffset(90, 18), Enum.FontWeight.Bold,
    16, textLabel.Text
  )
  makeTextLabel(
    frame21,
    v42 and "PHONK CHESS" or v43 and "BROOKHAVEN RP" or v44 and "BLOCK MAYHEM" or "UNIVERSAL",
    UDim2.fromOffset(54, 28), UDim2.fromOffset(140, 12), Enum.FontWeight.Medium, 10,
    textLabel.SubText, nil, true
  )

  local textLabel11 = makeTextLabel(
    frame21, "[RightControl]", UDim2.new(1, -204, 0, 16), UDim2.fromOffset(120, 20),
    Enum.FontWeight.Medium, 11, textLabel.Muted, Enum.TextXAlignment.Right, true
  )

  local whubMobileToggle = Instance.new("TextButton")
  whubMobileToggle.Name = "WhubMobileToggle"
  whubMobileToggle.Position = UDim2.fromOffset(14, math.floor(v47.Y * 0.35))
  whubMobileToggle.Size = UDim2.fromOffset(42, 42)
  whubMobileToggle.BackgroundColor3 = textLabel.Bg
  whubMobileToggle.Text = ""
  whubMobileToggle.AutoButtonColor = false
  whubMobileToggle.Visible = visible2
  whubMobileToggle.ZIndex = 30
  whubMobileToggle.Parent = whubMainUI2

  getUiCorner(whubMobileToggle, 11, textLabel.Border, 0.2)

  local label = makeLabel(whubMobileToggle, UDim2.fromOffset(5, 5), UDim2.fromOffset(32, 32), 8)
  label.BackgroundTransparency = 1
  label.ZIndex = 31

  connect(whubMobileToggle, whubMobileToggle)

  local function f25(p30)
    local clamped6 = math.clamp(math.round(42 * (tonumber(p30) or 100) / 100), 22, 96)
    local highest = math.max(3, math.round(clamped6 * 0.12))

    whubMobileToggle.Size = UDim2.fromOffset(clamped6, clamped6)

    label.Position = UDim2.fromOffset(highest, highest)
    label.Size = UDim2.fromOffset(clamped6 - highest * 2, clamped6 - highest * 2)
  end

  local v49 = false

  whubMainUI2.Destroying:Connect(function()
    v49 = true

    for _, value14 in ipairs(list5) do
      pcall(function() value14:Disconnect() end)
    end

    table.clear(list5)
  end)
  local count = 0

  local function create6(p31)
    count = count + 1
    local count2 = count
    local clamped7 = math.clamp((v45.uiScale or 100) / 100, 0.4, 3)

    if create5 then
      pcall(function() create5:Cancel() end)
      create5 = nil
    end

    if p31 then
      textButton9.Visible = true
      frame19.Visible = true
      whubMobileToggle.Visible = visible2
      f24()
      uiScale4.Scale = clamped7 * 0.92
      frame19.BackgroundTransparency = 0

      create5 = tweenService:Create(uiScale4, TweenInfo.new(
        0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
      ), { Scale = clamped7 })
      create5:Play()
    else
      textButton9.Visible = false
      whubMobileToggle.Visible = true
      create3(frame19, uiScale4, function()
        if count ~= count2 or v49 then
          return
        end

        frame19.Visible = false
        f24()
      end, clamped7)
    end
  end

  local instance5, instance6, frame23

  do
    whubMobileToggle.MouseButton1Click:Connect(function() create6(not frame19.Visible) end)
    makeTextButton2(frame21, UDim2.new(1, -46, 0.5, 0), function() create6(false) end)

    local function findFirstChild4()
      if v49 then
        return
      end

      v49 = true

      environment.__WHUB_UNLOADED = true
      environment.__WHUB_HUB_ACTIVE = nil

      if environment.__WHUB_FORCE_UNLOAD == findFirstChild4 then
        environment.__WHUB_FORCE_UNLOAD = nil
      end

      pcall(function() runService:Set3dRenderingEnabled(true) end)
      local whubBlackScreen2 = object:FindFirstChild("Whub_BlackScreen")

      if whubBlackScreen2 then
        pcall(function() whubBlackScreen2:Destroy() end)
      end

      for _, value15 in ipairs(list5) do
        pcall(function() value15:Disconnect() end)
      end

      table.clear(list5)

      for _, value16 in pairs(live) do
        if value16.hl then
          pcall(function() value16.hl:Destroy() end)
        end

        if value16.bb then
          pcall(function() value16.bb:Destroy() end)
        end
      end

      table.clear(live)

      for _, value17 in pairs(live2) do
        if value17.hl then
          pcall(function() value17.hl:Destroy() end)
        end

        if value17.bb then
          pcall(function() value17.bb:Destroy() end)
        end
      end

      table.clear(live2)
      pcall(function()
        local _, cameraSubject = getCharacter()

        if cameraSubject and workspace.CurrentCamera then
          workspace.CurrentCamera.CameraSubject = cameraSubject
        end
      end)

      if instance5 then
        pcall(function() instance5:Destroy() end)
      end

      if instance6 then
        pcall(function() instance6:Destroy() end)
      end

      pcall(makeBlurEffect, false, 0)

      for _, value18 in ipairs(lighting:GetChildren()) do
        if value18.Name == "Whub_UIBlur" then
          pcall(function() value18:Destroy() end)
        end
      end

      create3(frame19, uiScale4, function()
        for _, value19 in ipairs(lighting:GetChildren()) do
          if value19.Name == "Whub_UIBlur" then
            pcall(function() value19:Destroy() end)
          end
        end

        pcall(function() whubMainUI2:Destroy() end)
      end)
    end

    environment.__WHUB_FORCE_UNLOAD = findFirstChild4
    makeTextButton(frame21, UDim2.new(1, -14, 0.5, 0), function()
      makeTextButton4(
        frame19, "Unload Whub?", "Close Whub Universal and disable active features.", "Unload",
        findFirstChild4
      )
    end)

    frame23 = Instance.new("Frame")
    frame23.Position = UDim2.fromOffset(0, 52)
    frame23.Size = UDim2.new(0, v48, 1, -52)
    frame23.BackgroundTransparency = 1
    frame23.BorderSizePixel = 0
    frame23.Parent = frame19
  end

  local scrollingFrame

  do
    local frame24 = Instance.new("Frame")
    frame24.Position = UDim2.new(1, -1, 0, 0)
    frame24.Size = UDim2.new(0, 1, 1, 0)
    frame24.BackgroundColor3 = textLabel.Line
    frame24.BorderSizePixel = 0
    frame24.Parent = frame23

    scrollingFrame = Instance.new("ScrollingFrame")
    scrollingFrame.Position = UDim2.fromOffset(10, 12)
    scrollingFrame.Size = UDim2.new(1, -20, 1, -208)
    scrollingFrame.BackgroundTransparency = 1
    scrollingFrame.BorderSizePixel = 0
    scrollingFrame.ScrollBarThickness = 2
  end

  do
    scrollingFrame.ScrollBarImageColor3 = textLabel.Border
    scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scrollingFrame.CanvasSize = UDim2.fromOffset(0, 0)
    scrollingFrame.ClipsDescendants = true
    scrollingFrame.Parent = frame23

    local instance7 = Instance.new("UIListLayout", scrollingFrame)
    instance7.Padding = UDim.new(0, 4)
    instance7.SortOrder = Enum.SortOrder.LayoutOrder

    local frame25 = Instance.new("Frame")
    frame25.AnchorPoint = Vector2.new(0, 1)
    frame25.Position = UDim2.new(0, 10, 1, -186)
    frame25.Size = UDim2.new(1, -20, 0, 1)
    frame25.BackgroundColor3 = textLabel.Line
    frame25.BorderSizePixel = 0
    frame25.Parent = frame23
  end

  local frame26, frame27

  do
    frame26 = Instance.new("Frame")
    frame26.AnchorPoint = Vector2.new(0, 1)
    frame26.Position = UDim2.new(0, 10, 1, -68)
    frame26.Size = UDim2.new(1, -20, 0, 112)
    frame26.BackgroundTransparency = 1
    frame26.Parent = frame23

    local instance8 = Instance.new("UIListLayout", frame26)
    instance8.Padding = UDim.new(0, 4)
    instance8.SortOrder = Enum.SortOrder.LayoutOrder

    frame27 = Instance.new("Frame")
    frame27.AnchorPoint = Vector2.new(0, 1)
    frame27.Position = UDim2.new(0, 10, 1, -10)
  end

  frame27.Size = UDim2.new(1, -20, 0, 50)
  frame27.BackgroundColor3 = textLabel.Card
  frame27.BorderSizePixel = 0
  frame27.Parent = frame23

  getUiCorner(frame27, 8, textLabel.Line, 0.25)

  local imageLabel2 = Instance.new("ImageLabel")
  imageLabel2.Position = UDim2.fromOffset(8, 8)
  imageLabel2.Size = UDim2.fromOffset(34, 34)
  imageLabel2.BackgroundColor3 = textLabel.Elem
  imageLabel2.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(localPlayer.UserId)
    .. "&w=150&h=150"
  imageLabel2.Parent = frame27

  Instance.new("UICorner", imageLabel2).CornerRadius = UDim.new(1, 0)
  local textLabel12, textLabel13

  do
    textLabel12 = makeTextLabel(
      frame27, localPlayer.DisplayName, UDim2.fromOffset(48, 9), UDim2.new(1, -54, 0, 15),
      Enum.FontWeight.Bold, 12, textLabel.Text
    )
    textLabel12.TextTruncate = Enum.TextTruncate.AtEnd

    local name = localPlayer.Name
    local udim7 = UDim2.fromOffset(48, 25)
    local udim8 = UDim2.new(1, -54, 0, 13)
    local fontWeight = Enum.FontWeight
    local textLabel14 = textLabel

    textLabel13 = makeTextLabel(
      frame27, "@" .. name, udim7, udim8, fontWeight.Medium, 10, textLabel14.Muted, nil, true
    )
  end

  textLabel13.TextTruncate = Enum.TextTruncate.AtEnd

  local frame28 = Instance.new("Frame")
  frame28.Position = UDim2.fromOffset(v48, 52)
  frame28.Size = UDim2.new(1, -v48, 1, -52)
  frame28.BackgroundTransparency = 1
  frame28.ClipsDescendants = true
  frame28.Parent = frame19

  local function makeFrame(text10)
    pcall(function()
      if not whubMainUI2 or not whubMainUI2.Parent then
        return
      end

      local frame29 = Instance.new("Frame")
      frame29.AnchorPoint = Vector2.new(1, 1)
      frame29.Position = UDim2.new(1, -18, 1, 20)
      frame29.Size = UDim2.fromOffset(260, 38)
      frame29.BackgroundColor3 = textLabel.Card
      frame29.BorderSizePixel = 0
      frame29.Parent = whubMainUI2

      getUiCorner(frame29, 8, textLabel.Border, 0.2)
      makeTextLabel(
        frame29, text10, UDim2.fromOffset(12, 0), UDim2.new(1, -24, 1, 0),
        Enum.FontWeight.SemiBold, 12, textLabel.Text
      )
      tweenService:Create(frame29, TweenInfo.new(
        0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
      ), { Position = UDim2.new(1, -18, 1, -18) }):Play()
      task.delay(2.4, function()
        if frame29 and frame29.Parent then
          tweenService:Create(frame29, TweenInfo.new(0.18), {
            Position = UDim2.new(1, -18, 1, 20),
            BackgroundTransparency = 1,
          }):Play()
          task.wait(0.2)

          if frame29 and frame29.Parent then
            frame29:Destroy()
          end
        end
      end)
    end)
  end

  local whubTabIndicator = Instance.new("Frame")
  whubTabIndicator.Name = "WhubTabIndicator"
  whubTabIndicator.Position = UDim2.fromOffset(10, 70)
  whubTabIndicator.Size = UDim2.fromOffset(3, 18)
  whubTabIndicator.BackgroundColor3 = textLabel.Chrome
  whubTabIndicator.BorderSizePixel = 0
  whubTabIndicator.ZIndex = 6
  whubTabIndicator.Parent = frame23

  Instance.new("UICorner", whubTabIndicator).CornerRadius = UDim.new(1, 0)
  local list6 = {}

  local function create7(p32, p33)
    if not p32 or not p32.Btn then
      return
    end

    local max = math.max
    local v50 = max(0.05, uiScale4 and uiScale4.Scale or 1)
    local v51 = p32.Btn.AbsolutePosition.Y + p32.Btn.AbsoluteSize.Y * 0.5
    local v52 = p32.Btn.Parent == scrollingFrame

    if v52
      and (v51 < scrollingFrame.AbsolutePosition.Y + 4
        or v51 > scrollingFrame.AbsolutePosition.Y + scrollingFrame.AbsoluteSize.Y - 4) then
      whubTabIndicator.Visible = false
      return
    end

    whubTabIndicator.Visible = true
    local v53 = (p32.Btn.AbsolutePosition.Y - frame23.AbsolutePosition.Y
        + (p32.Btn.AbsoluteSize.Y - 18 * v50) * 0.5)
      / v50

    if p33 then
      whubTabIndicator.Position = UDim2.fromOffset(10, v53)
    else
      tweenService:Create(whubTabIndicator, TweenInfo.new(
        0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
      ), { Position = UDim2.fromOffset(10, v53) }):Play()
    end
  end

  local canvasPosition = scrollingFrame:GetPropertyChangedSignal("CanvasPosition")
  local v54
  canvasPosition:Connect(function()
    if v54 then
      create7(v54, true)
    end
  end)

  local function create8(p34)
    if v54 == p34 then
      return
    end

    local v55 = v54 == nil
    v54 = p34

    for _, value20 in ipairs(list6) do
      local v56 = value20 == p34

      if v56 then
        value20.Page.Position = UDim2.fromOffset(14, 22)
        value20.Page.Visible = true
        tweenService:Create(value20.Page, TweenInfo.new(
          0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
        ), { Position = UDim2.fromOffset(14, 10) }):Play()
      else
        value20.Page.Visible = false
      end

      tweenService:Create(value20.Btn, TweenInfo.new(
        0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
      ), {
        BackgroundColor3 = v56 and textLabel.Elem or textLabel.Sidebar,
        BackgroundTransparency = v56 and 0 or 1,
      }):Play()
      tweenService:Create(value20.Label, TweenInfo.new(0.18), {
        TextColor3 = v56 and textLabel.Text or textLabel.SubText,
      }):Play()

      if value20.Icon then
        tweenService:Create(value20.Icon, TweenInfo.new(0.18), {
          ImageColor3 = v56 and textLabel.Text or textLabel.SubText,
        }):Play()
      end

      value20.Bar.Visible = false
    end

    if v55 then
      task.defer(function() create7(p34, true) end)
    else
      create7(p34, false)
    end
  end

  local function makeTextButton8(name2, p35, p36)
    local layoutOrder = #list6 + 1

    local textButton10 = Instance.new("TextButton")
    textButton10.Size = UDim2.new(1, 0, 0, 34)
    textButton10.BackgroundColor3 = textLabel.Sidebar
    textButton10.BackgroundTransparency = 1
    textButton10.Text = ""
    textButton10.AutoButtonColor = false
    textButton10.LayoutOrder = layoutOrder
    textButton10.Parent = p36 and frame26 or scrollingFrame

    Instance.new("UICorner", textButton10).CornerRadius = UDim.new(0, 7)

    local frame30 = Instance.new("Frame")
    frame30.AnchorPoint = Vector2.new(0, 0.5)
    frame30.Position = UDim2.new(0, 0, 0.5, 0)
    frame30.Size = UDim2.fromOffset(2.5, 16)
    frame30.BackgroundColor3 = textLabel.Chrome
    frame30.BorderSizePixel = 0
    frame30.Visible = false
    frame30.Parent = textButton10

    Instance.new("UICorner", frame30).CornerRadius = UDim.new(1, 0)
    local imageLabel3

    if p35 and p35 ~= "" then
      imageLabel3 = Instance.new("ImageLabel")
      imageLabel3.AnchorPoint = Vector2.new(0, 0.5)
      imageLabel3.Position = UDim2.new(0, 12, 0.5, 0)
      imageLabel3.Size = UDim2.fromOffset(16, 16)
      imageLabel3.BackgroundTransparency = 1
      imageLabel3.Image = p35
      imageLabel3.ImageColor3 = textLabel.SubText
      imageLabel3.ScaleType = Enum.ScaleType.Fit
      imageLabel3.Parent = textButton10
    end

    local textLabel15 = makeTextLabel(
      textButton10, name2, UDim2.fromOffset(imageLabel3 and 36 or 14, 0),
      UDim2.new(1, imageLabel3 and -42 or -20, 1, 0), Enum.FontWeight.SemiBold, 13,
      textLabel.SubText
    )

    local scrollingFrame2 = Instance.new("ScrollingFrame")
    scrollingFrame2.Position = UDim2.fromOffset(14, 10)
    scrollingFrame2.Size = UDim2.new(1, -24, 1, -20)
    scrollingFrame2.BackgroundTransparency = 1
    scrollingFrame2.ScrollBarThickness = 2
    scrollingFrame2.ScrollBarImageColor3 = textLabel.Border
    scrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scrollingFrame2.CanvasSize = UDim2.fromOffset(0, 0)
    scrollingFrame2.BorderSizePixel = 0
    scrollingFrame2.Visible = false
    scrollingFrame2.Parent = frame28

    local instance9 = Instance.new("UIPadding", scrollingFrame2)
    instance9.PaddingLeft = UDim.new(0, 2)
    instance9.PaddingRight = UDim.new(0, 6)
    instance9.PaddingTop = UDim.new(0, 2)
    instance9.PaddingBottom = UDim.new(0, 4)

    local instance10 = Instance.new("UIListLayout", scrollingFrame2)
    instance10.Padding = UDim.new(0, 6)
    instance10.SortOrder = Enum.SortOrder.LayoutOrder

    local v57 = {
      Name = name2,
      Btn = textButton10,
      Label = textLabel15,
      Icon = imageLabel3,
      Bar = frame30,
      Page = scrollingFrame2,
      Order = 0,
    }
    list6[layoutOrder] = v57

    textButton10.MouseEnter:Connect(function()
      if v54 ~= v57 then
        tweenService:Create(textButton10, TweenInfo.new(0.14), {
          BackgroundColor3 = textLabel.Card,
          BackgroundTransparency = 0.2,
        }):Play()
        tweenService:Create(textLabel15, TweenInfo.new(0.14), {
          TextColor3 = textLabel.Text,
        }):Play()

        if imageLabel3 then
          tweenService:Create(imageLabel3, TweenInfo.new(0.14), {
            ImageColor3 = textLabel.Text,
          }):Play()
        end
      end
    end)
    textButton10.MouseLeave:Connect(function()
      if v54 ~= v57 then
        tweenService:Create(textButton10, TweenInfo.new(0.16), {
          BackgroundColor3 = textLabel.Sidebar,
          BackgroundTransparency = 1,
        }):Play()
        tweenService:Create(textLabel15, TweenInfo.new(0.16), {
          TextColor3 = textLabel.SubText,
        }):Play()

        if imageLabel3 then
          tweenService:Create(imageLabel3, TweenInfo.new(0.16), {
            ImageColor3 = textLabel.SubText,
          }):Play()
        end
      end
    end)
    textButton10.MouseButton1Click:Connect(function() create8(v57) end)

    return v57
  end

  local function f26(p37, p38)
    p37.Order = p37.Order + 1
    local textLabel16 = makeTextLabel(
      p37.Page, string.upper(p38), UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 20),
      Enum.FontWeight.Bold, 10, textLabel.Muted, nil, true
    )
    textLabel16.LayoutOrder = p37.Order
  end

  local map2 = {}

  local function f27(key7, get, set)
    if key7 and key7 ~= "" then
      map2[key7] = { get = get, set = set }
    end
  end

  local function getLerp()
    return textLabel.Chrome.R * 0.299 + textLabel.Chrome.G * 0.587 + textLabel.Chrome.B * 0.114
          > 0.5
        and textLabel.Chrome:Lerp(Color3.new(0, 0, 0), 0.12)
      or textLabel.Chrome:Lerp(Color3.new(1, 1, 1), 0.16)
  end

  local function makeTextButton9(p39, p40, p41, p42)
    p39.Order = p39.Order + 1
    local v58 = p41 == true

    local textButton11 = Instance.new("TextButton")
    textButton11.Size = UDim2.new(1, 0, 0, 38)
    textButton11.BackgroundColor3 = textLabel.Card
    textButton11.Text = ""
    textButton11.AutoButtonColor = false
    textButton11.LayoutOrder = p39.Order
    textButton11.Parent = p39.Page

    local _, uiStroke8 = getUiCorner(textButton11, 8, textLabel.Line, 0.25)

    textButton11.MouseEnter:Connect(function()
      tweenService:Create(textButton11, TweenInfo.new(0.14), {
        BackgroundColor3 = textLabel.Hover,
      }):Play()
      tweenService:Create(uiStroke8, TweenInfo.new(0.14), { Transparency = 0.05 }):Play()
    end)
    textButton11.MouseLeave:Connect(function()
      tweenService:Create(textButton11, TweenInfo.new(0.16), {
        BackgroundColor3 = textLabel.Card,
      }):Play()
      tweenService:Create(uiStroke8, TweenInfo.new(0.16), { Transparency = 0.25 }):Play()
    end)

    makeTextLabel(
      textButton11, p40, UDim2.fromOffset(12, 0), UDim2.new(1, -68, 1, 0),
      Enum.FontWeight.SemiBold, 13, textLabel.Text
    )

    local frame31 = Instance.new("Frame")
    frame31.AnchorPoint = Vector2.new(1, 0.5)
    frame31.Position = UDim2.new(1, -12, 0.5, 0)
    frame31.Size = UDim2.fromOffset(34, 18)
    frame31.BackgroundColor3 = v58 and textLabel.Chrome or textLabel.Elem
    frame31.BorderSizePixel = 0
    frame31.Parent = textButton11

    getUiCorner(frame31, 9, textLabel.Border, 0.35)

    local frame32 = Instance.new("Frame")
    frame32.AnchorPoint = Vector2.new(0, 0.5)
    frame32.Position = UDim2.new(0, v58 and 18 or 3, 0.5, 0)
    frame32.Size = UDim2.fromOffset(12, 12)
    frame32.BackgroundColor3 = v58 and textLabel.Black or textLabel.SubText
    frame32.BorderSizePixel = 0
    frame32.Parent = frame31

    Instance.new("UICorner", frame32).CornerRadius = UDim.new(1, 0)

    local function create9(p43)
      v58 = p43 == true

      tweenService:Create(frame31, TweenInfo.new(0.16), {
        BackgroundColor3 = v58 and textLabel.Chrome or textLabel.Elem,
      }):Play()
      tweenService:Create(frame32, TweenInfo.new(
        0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
      ), {
        Position = UDim2.new(0, v58 and 18 or 3, 0.5, 0),
        BackgroundColor3 = v58 and textLabel.Black or textLabel.SubText,
      }):Play()

      if p42 then
        p42(v58)
      end
    end

    textButton11.MouseEnter:Connect(function()
      tweenService:Create(textButton11, TweenInfo.new(0.12), {
        BackgroundColor3 = textLabel.Elem,
      }):Play()
    end)
    textButton11.MouseLeave:Connect(function()
      tweenService:Create(textButton11, TweenInfo.new(0.12), {
        BackgroundColor3 = textLabel.Card,
      }):Play()
    end)
    textButton11.MouseButton1Click:Connect(function() create9(not v58) end)

    f27((p39.Name or "UI") .. "::" .. p40, function() return v58 end, create9)
    return { Set = create9 }
  end

  local function makeTextButton10(p44, p45, p46, p47, uiScale5, p48)
    p44.Order = p44.Order + 1
    local clamped8 = math.clamp(uiScale5 or p46, p46, p47)

    local frame33 = Instance.new("Frame")
    frame33.Size = UDim2.new(1, 0, 0, 50)
    frame33.BackgroundColor3 = textLabel.Card
    frame33.BorderSizePixel = 0
    frame33.LayoutOrder = p44.Order
    frame33.Parent = p44.Page

    local _, uiStroke9 = getUiCorner(frame33, 8, textLabel.Line, 0.25)

    frame33.MouseEnter:Connect(function()
      tweenService:Create(frame33, TweenInfo.new(0.14), {
        BackgroundColor3 = textLabel.Hover,
      }):Play()
      tweenService:Create(uiStroke9, TweenInfo.new(0.14), { Transparency = 0.05 }):Play()
    end)
    frame33.MouseLeave:Connect(function()
      tweenService:Create(frame33, TweenInfo.new(0.16), {
        BackgroundColor3 = textLabel.Card,
      }):Play()
      tweenService:Create(uiStroke9, TweenInfo.new(0.16), { Transparency = 0.25 }):Play()
    end)

    makeTextLabel(
      frame33, p45, UDim2.fromOffset(12, 7), UDim2.new(1, -76, 0, 16), Enum.FontWeight.SemiBold,
      12, textLabel.Text
    )
    local textLabel17 = makeTextLabel(
      frame33, tostring(clamped8), UDim2.new(1, -68, 0, 7), UDim2.fromOffset(56, 16),
      Enum.FontWeight.Bold, 11, textLabel.Chrome, Enum.TextXAlignment.Right, true
    )

    local frame34 = Instance.new("Frame")
    frame34.Position = UDim2.fromOffset(12, 32)
    frame34.Size = UDim2.new(1, -24, 0, 4)
    frame34.BackgroundColor3 = textLabel.Elem
    frame34.BorderSizePixel = 0
    frame34.Parent = frame33

    Instance.new("UICorner", frame34).CornerRadius = UDim.new(1, 0)

    local frame35 = Instance.new("Frame")
    frame35.Size = UDim2.new((clamped8 - p46) / math.max(1, p47 - p46), 0, 1, 0)
    frame35.BackgroundColor3 = textLabel.Chrome
    frame35.BorderSizePixel = 0
    frame35.Parent = frame34

    Instance.new("UICorner", frame35).CornerRadius = UDim.new(1, 0)

    local textButton12 = Instance.new("TextButton")
    textButton12.Position = UDim2.fromOffset(8, 22)
    textButton12.Size = UDim2.new(1, -16, 0, 22)
    textButton12.BackgroundTransparency = 1
    textButton12.Text = ""
    textButton12.Parent = frame33

    local flag5 = false

    local function create10(p49)
      local v59 = tonumber(p49)

      if not v59 then
        return
      end

      clamped8 = math.clamp(math.floor(v59 + 0.5), p46, p47)
      local v60 = (clamped8 - p46) / math.max(1, p47 - p46)
      textLabel17.Text = tostring(clamped8)
      tweenService:Create(frame35, TweenInfo.new(0.08), {
        Size = UDim2.new(v60, 0, 1, 0),
      }):Play()

      if p48 then
        p48(clamped8)
      end
    end

    local function f28(x)
      local x2 = frame34.AbsolutePosition.X
      local highest2 = math.max(1, frame34.AbsoluteSize.X)
      local clamped9 = math.clamp((x - x2) / highest2, 0, 1)

      create10(p46 + (p47 - p46) * clamped9)
    end

    textButton12.InputBegan:Connect(function(input7)
      if f10(input7) then
        flag5 = true
        f28(input7.Position.X)
      end
    end)

    getConnect(userInputService.InputChanged:Connect(function(input8)
      if flag5 and f11(input8) then
        f28(input8.Position.X)
      end
    end))
    getConnect(userInputService.InputEnded:Connect(function(input9)
      if f10(input9) then
        flag5 = false
      end
    end))

    f27((p44.Name or "UI") .. "::" .. p45, function() return clamped8 end, create10)
    return { Set = create10 }
  end

  local function makeTextButton11(p50, p51, p52, position4, p53)
    p50.Order = p50.Order + 1
    local v61 = position4 or p52[1]
    local v62 = false

    local frame36 = Instance.new("Frame")
    frame36.Size = UDim2.new(1, 0, 0, 38)
    frame36.BackgroundColor3 = textLabel.Card
    frame36.ClipsDescendants = true
    frame36.BorderSizePixel = 0
    frame36.LayoutOrder = p50.Order
    frame36.Parent = p50.Page

    local _, uiStroke10 = getUiCorner(frame36, 8, textLabel.Line, 0.25)

    local textButton13 = Instance.new("TextButton")
    textButton13.Size = UDim2.new(1, 0, 0, 38)
    textButton13.BackgroundTransparency = 1
    textButton13.Text = ""
    textButton13.AutoButtonColor = false
    textButton13.Parent = frame36
    textButton13.MouseEnter:Connect(function()
      tweenService:Create(frame36, TweenInfo.new(0.14), {
        BackgroundColor3 = textLabel.Hover,
      }):Play()
      tweenService:Create(uiStroke10, TweenInfo.new(0.14), { Transparency = 0.05 }):Play()
    end)
    textButton13.MouseLeave:Connect(function()
      tweenService:Create(frame36, TweenInfo.new(0.16), {
        BackgroundColor3 = textLabel.Card,
      }):Play()
      tweenService:Create(uiStroke10, TweenInfo.new(0.16), { Transparency = 0.25 }):Play()
    end)

    makeTextLabel(
      textButton13, p51, UDim2.fromOffset(12, 0), UDim2.new(0.5, 0, 1, 0),
      Enum.FontWeight.SemiBold, 13, textLabel.Text
    )
    local textLabel18 = makeTextLabel(
      textButton13, tostring(v61), UDim2.new(0.5, 0, 0, 0), UDim2.new(0.5, -34, 1, 0),
      Enum.FontWeight.Bold, 11, textLabel.Chrome, Enum.TextXAlignment.Right, true
    )
    local textLabel19 = makeTextLabel(
      textButton13, "v", UDim2.new(1, -24, 0, 0), UDim2.fromOffset(16, 38),
      Enum.FontWeight.Bold, 11, textLabel.SubText, Enum.TextXAlignment.Center, true
    )
    local list7 = p52 or {}

    local function getHighest()
      local lowest5 = math.min(#list7, 6)
      return math.max(36, lowest5 * 30 + 6)
    end

    local scrollingFrame3 = Instance.new("ScrollingFrame")
    scrollingFrame3.Position = UDim2.fromOffset(8, 40)
    scrollingFrame3.Size = UDim2.new(1, -16, 0, getHighest())
    scrollingFrame3.BackgroundColor3 = textLabel.Sidebar
    scrollingFrame3.BorderSizePixel = 0
    scrollingFrame3.ScrollBarThickness = 2
    scrollingFrame3.ScrollBarImageColor3 = textLabel.Border
    scrollingFrame3.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scrollingFrame3.CanvasSize = UDim2.fromOffset(0, 0)
    scrollingFrame3.Parent = frame36

    getUiCorner(scrollingFrame3, 7, textLabel.Line, 0.35)

    local instance11 = Instance.new("UIListLayout", scrollingFrame3)
    instance11.Padding = UDim.new(0, 2)
    instance11.SortOrder = Enum.SortOrder.LayoutOrder

    local instance12 = Instance.new("UIPadding", scrollingFrame3)
    instance12.PaddingTop = UDim.new(0, 3)
    instance12.PaddingBottom = UDim.new(0, 3)
    instance12.PaddingLeft = UDim.new(0, 4)
    instance12.PaddingRight = UDim.new(0, 4)

    local map3 = {}

    local function f29()
      for key8, value21 in pairs(map3) do
        local v63 = key8 == v61

        value21.Btn.BackgroundColor3 = v63 and textLabel.Elem or textLabel.Sidebar
        value21.Btn.BackgroundTransparency = v63 and 0 or 1
        value21.Lbl.TextColor3 = v63 and textLabel.Text or textLabel.SubText
        value21.Dot.Visible = v63
      end
    end

    local function create11(p54)
      v62 = p54
      local v64 = v62 and 46 + getHighest() + 8 or 38

      tweenService:Create(frame36, TweenInfo.new(
        0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
      ), { Size = UDim2.new(1, 0, 0, v64) }):Play()
      tweenService:Create(textLabel19, TweenInfo.new(0.18), {
        Rotation = v62 and 180 or 0,
      }):Play()
    end

    local function makeTextButton12(p55, p56)
      list7 = p55 or {}

      for _, value22 in ipairs(scrollingFrame3:GetChildren()) do
        if value22:IsA("GuiObject") then
          value22:Destroy()
        end
      end

      table.clear(map3)

      if p56 ~= nil then
        v61 = p56
      elseif not table.find(list7, v61) then
        v61 = list7[1] or "-"
      end

      local textLabel20 = textLabel18
      textLabel20.Text = tostring(v61 or "-")

      scrollingFrame3.Size = UDim2.new(1, -16, 0, getHighest())

      for index, value23 in ipairs(list7) do
        local textButton14 = Instance.new("TextButton")
        textButton14.Size = UDim2.new(1, 0, 0, 28)
        textButton14.BackgroundColor3 = textLabel.Elem
        textButton14.BackgroundTransparency = 1
        textButton14.Text = ""
        textButton14.AutoButtonColor = false
        textButton14.LayoutOrder = index
        textButton14.Parent = scrollingFrame3

        Instance.new("UICorner", textButton14).CornerRadius = UDim.new(0, 6)

        local frame37 = Instance.new("Frame")
        frame37.AnchorPoint = Vector2.new(0, 0.5)
        frame37.Position = UDim2.new(0, 8, 0.5, 0)
        frame37.Size = UDim2.fromOffset(4, 4)
        frame37.BackgroundColor3 = textLabel.Chrome
        frame37.BorderSizePixel = 0
        frame37.Visible = false
        frame37.Parent = textButton14

        Instance.new("UICorner", frame37).CornerRadius = UDim.new(1, 0)

        local lbl = makeTextLabel(
          textButton14, tostring(value23), UDim2.fromOffset(18, 0), UDim2.new(1, -24, 1, 0),
          Enum.FontWeight.Medium, 12, textLabel.SubText
        )
        lbl.TextTruncate = Enum.TextTruncate.AtEnd

        map3[value23] = { Btn = textButton14, Lbl = lbl, Dot = frame37 }
        textButton14.MouseButton1Click:Connect(function()
          v61 = value23
          textLabel18.Text = tostring(value23)
          f29()
          create11(false)

          if p53 then
            p53(value23)
          end
        end)
      end

      f29()

      if v62 then
        frame36.Size = UDim2.new(1, 0, 0, 46 + getHighest() + 8)
      end
    end

    makeTextButton12(list7, v61)

    textButton13.MouseButton1Click:Connect(function() create11(not v62) end)

    local function f30(key9)
      if not map3[key9] then
        return
      end

      v61 = key9
      textLabel18.Text = tostring(key9)
      f29()

      if p53 then
        p53(key9)
      end
    end

    f27((p50.Name or "UI") .. "::" .. p51, function() return v61 end, f30)
    return { Set = f30, SetOptions = makeTextButton12, Get = function() return v61 end }
  end

  local function makeTextButton13(p57, text11, p58, p59)
    p57.Order = p57.Order + 1

    local textButton15 = Instance.new("TextButton")
    textButton15.Size = UDim2.new(1, 0, 0, 36)
    textButton15.BackgroundColor3 = p58 and textLabel.Chrome or textLabel.Elem
    textButton15.Text = text11
    textButton15.TextColor3 = p58 and textLabel.Black or textLabel.Text
    textButton15.AutoButtonColor = false
    textButton15.LayoutOrder = p57.Order

    f8(textButton15, Enum.FontWeight.Bold, 12)
    textButton15.Parent = p57.Page

    if p58 then
      Instance.new("UICorner", textButton15).CornerRadius = UDim.new(0, 8)
      textButton15.MouseEnter:Connect(function()
        tweenService:Create(textButton15, TweenInfo.new(0.12), {
          BackgroundColor3 = getLerp(),
        }):Play()
      end)
      textButton15.MouseLeave:Connect(function()
        tweenService:Create(textButton15, TweenInfo.new(0.14), {
          BackgroundColor3 = textLabel.Chrome,
        }):Play()
      end)
    else
      Instance.new("UICorner", textButton15).CornerRadius = UDim.new(0, 8)
      textButton15.MouseEnter:Connect(function()
        tweenService:Create(textButton15, TweenInfo.new(0.12), {
          BackgroundColor3 = textLabel.Hover,
        }):Play()
      end)
      textButton15.MouseLeave:Connect(function()
        tweenService:Create(textButton15, TweenInfo.new(0.14), {
          BackgroundColor3 = textLabel.Elem,
        }):Play()
      end)
    end

    textButton15.MouseButton1Click:Connect(function()
      if p59 then
        p59()
      end
    end)
    return textButton15
  end

  local function makeTextButton14(p60, p61, placeholderText, text12, text13, p62)
    p60.Order = p60.Order + 1

    local frame38 = Instance.new("Frame")
    frame38.Size = UDim2.new(1, 0, 0, 42)
    frame38.BackgroundColor3 = textLabel.Card
    frame38.BorderSizePixel = 0
    frame38.LayoutOrder = p60.Order
    frame38.Parent = p60.Page

    getUiCorner(frame38, 8, textLabel.Line, 0.25)
    makeTextLabel(
      frame38, p61, UDim2.fromOffset(12, 0), UDim2.new(0.32, 0, 1, 0), Enum.FontWeight.SemiBold,
      12, textLabel.Text
    )

    local textBox2 = Instance.new("TextBox")
    textBox2.Position = UDim2.new(0.34, 4, 0.5, -13)
    textBox2.Size = UDim2.new(0.66, -98, 0, 26)
    textBox2.BackgroundColor3 = textLabel.Elem
    textBox2.Text = text12 or ""
    textBox2.PlaceholderText = placeholderText or ""
    textBox2.PlaceholderColor3 = textLabel.Muted
    textBox2.TextColor3 = textLabel.Text
    textBox2.TextXAlignment = Enum.TextXAlignment.Left
    textBox2.ClearTextOnFocus = false

    f8(textBox2, Enum.FontWeight.Medium, 11)
    textBox2.Parent = frame38
    getUiCorner(textBox2, 6, textLabel.Line, 0.35)

    local instance13 = Instance.new("UIPadding", textBox2)
    instance13.PaddingLeft = UDim.new(0, 8)
    instance13.PaddingRight = UDim.new(0, 8)

    local textButton16 = Instance.new("TextButton")
    textButton16.AnchorPoint = Vector2.new(1, 0.5)
    textButton16.Position = UDim2.new(1, -8, 0.5, 0)
    textButton16.Size = UDim2.fromOffset(80, 26)
    textButton16.BackgroundColor3 = textLabel.Chrome
    textButton16.Text = text13 or "Apply"
    textButton16.TextColor3 = textLabel.Black
    textButton16.AutoButtonColor = false

    f8(textButton16, Enum.FontWeight.Bold, 11)
    textButton16.Parent = frame38
    Instance.new("UICorner", textButton16).CornerRadius = UDim.new(0, 6)

    textButton16.MouseEnter:Connect(function()
      tweenService:Create(textButton16, TweenInfo.new(0.12), {
        BackgroundColor3 = getLerp(),
      }):Play()
    end)
    textButton16.MouseLeave:Connect(function()
      tweenService:Create(textButton16, TweenInfo.new(0.14), {
        BackgroundColor3 = textLabel.Chrome,
      }):Play()
    end)
    textButton16.MouseButton1Click:Connect(function()
      if p62 then
        p62(textBox2.Text)
      end
    end)

    textBox2.FocusLost:Connect(function(p63)
      if p63 and p62 then
        p62(textBox2.Text)
      end
    end)
    return { Box = textBox2, Set = function(text14) textBox2.Text = tostring(text14 or "") end }
  end

  local v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, frame39

  do
    local v78 = v21
    local home = v78.Home

    v65 = makeTextButton8("Home", home)

    if v42 then
      v70 = makeTextButton8("Main", v21.Combat)
    elseif v43 then
      v72 = makeTextButton8("Players", v21.Players)
      v69 = makeTextButton8("Houses", v21.Houses)
      v74 = makeTextButton8("Vehicles", v21.Vehicles)
      v68 = makeTextButton8("Tools", v21.Tools)
      v71 = makeTextButton8("Teleports", v21.Teleports)
      v66 = makeTextButton8("Movement", v21.Movement)
    elseif v44 then
      v67 = makeTextButton8("Main", v21.Combat)
      v66 = makeTextButton8("Movement", v21.Movement)
    else
      v73 = makeTextButton8("Combat", v21.Combat)
      v66 = makeTextButton8("Movement", v21.Movement)
    end

    v75 = makeTextButton8("Configs", v21.Configs, true)
    v76 = makeTextButton8("Themes", v21.Themes, true)
    v77 = makeTextButton8("Settings", v21.Settings, true)
    v65.Order = v65.Order + 1

    frame39 = Instance.new("Frame")
    frame39.Size = UDim2.new(1, 0, 0, 76)
  end

  frame39.BackgroundColor3 = textLabel.Card
  frame39.BorderSizePixel = 0
  frame39.LayoutOrder = v65.Order
  frame39.Parent = v65.Page

  getUiCorner(frame39, 10, textLabel.Line, 0.2)

  local imageLabel4 = Instance.new("ImageLabel")
  imageLabel4.Position = UDim2.fromOffset(12, 12)
  imageLabel4.Size = UDim2.fromOffset(52, 52)
  imageLabel4.BackgroundColor3 = textLabel.Elem
  imageLabel4.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(localPlayer.UserId)
    .. "&w=150&h=150"
  imageLabel4.Parent = frame39

  Instance.new("UICorner", imageLabel4).CornerRadius = UDim.new(1, 0)
  local textLabel21, textLabel22

  do
    textLabel21 = makeTextLabel(
      frame39, localPlayer.DisplayName, UDim2.fromOffset(76, 14), UDim2.new(1, -260, 0, 20),
      Enum.FontWeight.Bold, 16, textLabel.Text
    )
    textLabel21.TextTruncate = Enum.TextTruncate.AtEnd

    textLabel22 = makeTextLabel(
      frame39,
      "@" .. localPlayer.Name .. "  " .. "•" .. "  ID " .. tostring(localPlayer.UserId),
      UDim2.fromOffset(76, 35), UDim2.new(1, -260, 0, 14), Enum.FontWeight.Medium, 11,
      textLabel.SubText, nil, true
    )
    textLabel22.TextTruncate = Enum.TextTruncate.AtEnd

    local v79 = "KEYLESS"
    makeTextLabel(
      frame39, "ACCESS: " .. string.upper(v79), UDim2.fromOffset(76, 51),
      UDim2.new(1, -260, 0, 12), Enum.FontWeight.Bold, 10, textLabel.Ok, nil, true
    )

    local frame40 = Instance.new("Frame")
    frame40.AnchorPoint = Vector2.new(1, 0.5)
    frame40.Position = UDim2.new(1, -182, 0.5, 0)
    frame40.Size = UDim2.fromOffset(1, 48)
    frame40.BackgroundColor3 = textLabel.Line
    frame40.BorderSizePixel = 0
    frame40.Parent = frame39
  end

  do
    local udim9 = UDim2.new(1, -168, 0, 16)
    local udim10 = UDim2.fromOffset(74, 12)
    local fontWeight2 = Enum.FontWeight
    local textLabel23 = textLabel

    makeTextLabel(
      frame39, "SESSION", udim9, udim10, fontWeight2.Bold, 9, textLabel23.Muted, nil, true
    )
  end

  local v80

  do
    local udim11 = UDim2.new(1, -168, 0, 32)
    local udim12 = UDim2.fromOffset(78, 22)
    local fontWeight3 = Enum.FontWeight
    local textLabel24 = textLabel

    v80 = makeTextLabel(
      frame39, "00:00:00", udim11, udim12, fontWeight3.Bold, 13, textLabel24.Text, nil, true
    )
  end

  do
    local udim13 = UDim2.new(1, -84, 0, 16)
    local udim14 = UDim2.fromOffset(74, 12)
    local fontWeight4 = Enum.FontWeight
    local textLabel25 = textLabel

    makeTextLabel(
      frame39, "TOTAL", udim13, udim14, fontWeight4.Bold, 9, textLabel25.Muted, nil, true
    )
  end

  local v81

  do
    local udim15 = UDim2.new(1, -84, 0, 32)
    local udim16 = UDim2.fromOffset(78, 22)
    local fontWeight5 = Enum.FontWeight
    local textLabel26 = textLabel

    v81 = makeTextLabel(
      frame39, "00:00:00", udim15, udim16, fontWeight5.Bold, 13, textLabel26.Chrome, nil, true
    )
  end

  local v82 = 0
  pcall(function()
    if type(isfile) == "function" and type(readfile) == "function" and isfile(v1.TotalTimeFile) then
      v82 = tonumber(readfile(v1.TotalTimeFile)) or 0
    end
  end)
  local now2 = os.clock()

  local function getText(p64)
    local highest3 = math.max(0, math.floor(p64))
    local rounded3 = math.floor(highest3 / 3600)
    local rounded4 = math.floor(highest3 % 3600 / 60)

    return string.format("%02d:%02d:%02d", rounded3, rounded4, highest3 % 60)
  end

  local function f31()
    pcall(function()
      if type(makefolder) == "function" then
        makefolder(v1.Folder)
        makefolder(v1.Folder .. "/icons")
      end

      if type(writefile) == "function" then
        writefile(v1.TotalTimeFile, tostring(math.floor(v82 + (os.clock() - now))))
      end
    end)
  end

  local function f32()
    local hideUsername = v45.hideUsername

    if hideUsername then
      imageLabel4.Image = ""
      imageLabel2.Image = ""
      textLabel21.Text = "Whub User"
      textLabel22.Text = "@hidden  •  Privacy Mode"
      textLabel12.Text = "Whub User"
      textLabel13.Text = "@hidden"
    else
      local image2 = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(localPlayer.UserId)
        .. "&w=150&h=150"
      imageLabel4.Image = image2
      imageLabel2.Image = image2
      textLabel21.Text = localPlayer.DisplayName
      textLabel22.Text = "@" .. localPlayer.Name .. "  " .. "•" .. "  ID "
        .. tostring(localPlayer.UserId)
      textLabel12.Text = localPlayer.DisplayName
      textLabel13.Text = "@" .. localPlayer.Name
    end
  end

  local v83, v84

  do
    f32()
    v65.Order = v65.Order + 1

    local frame41 = Instance.new("Frame")
    frame41.Size = UDim2.new(1, 0, 0, 124)
    frame41.BackgroundTransparency = 1
    frame41.LayoutOrder = v65.Order
    frame41.Parent = v65.Page

    local instance14 = Instance.new("UIGridLayout", frame41)
    instance14.CellSize = UDim2.new(0.5, -4, 0, 58)
    instance14.CellPadding = UDim2.fromOffset(8, 8)
    instance14.SortOrder = Enum.SortOrder.LayoutOrder

    local function makeImageLabel(layoutOrder2, p65, p66, p67)
      local frame42 = Instance.new("Frame")
      frame42.BackgroundColor3 = textLabel.Card
      frame42.BorderSizePixel = 0
      frame42.LayoutOrder = layoutOrder2
      frame42.Parent = frame41

      getUiCorner(frame42, 8, textLabel.Line, 0.25)
      local v85 = p67 and -64 or -24
      makeTextLabel(
        frame42, string.upper(p65), UDim2.fromOffset(12, 9), UDim2.new(1, v85, 0, 12),
        Enum.FontWeight.Bold, 10, textLabel.Muted, nil, true
      )

      local textLabel27 = makeTextLabel(
        frame42, p66, UDim2.fromOffset(12, 25), UDim2.new(1, v85, 0, 20), Enum.FontWeight.Bold,
        14, textLabel.Text, nil, true
      )
      textLabel27.TextTruncate = Enum.TextTruncate.AtEnd

      if p67 then
        local imageLabel5 = Instance.new("ImageLabel")
        imageLabel5.AnchorPoint = Vector2.new(1, 0.5)
        imageLabel5.Position = UDim2.new(1, -10, 0.5, 0)
        imageLabel5.Size = UDim2.fromOffset(38, 38)
        imageLabel5.BackgroundColor3 = textLabel.Elem
        imageLabel5.Image = p67
        imageLabel5.ScaleType = Enum.ScaleType.Crop
        imageLabel5.BorderSizePixel = 0
        imageLabel5.Parent = frame42

        Instance.new("UICorner", imageLabel5).CornerRadius = UDim.new(0, 7)
      end

      return textLabel27
    end

    makeImageLabel(1, "Executor", f14())

    v83 = makeImageLabel(2, "Ping", "0 ms")
    v84 = makeImageLabel(3, "FPS", "60")
    local imageLabel6 = makeImageLabel(
      4, "Game", f23(),
      "rbxthumb://type=GameIcon&id=" .. tostring(game.GameId) .. "&w=150&h=150"
    )
    task.spawn(function() imageLabel6.Text = f23() end)
  end

  do
    f26(v65, "Links & Quick Actions")
    v65.Order = v65.Order + 1

    local frame43 = Instance.new("Frame")
    frame43.Size = UDim2.new(1, 0, 0, 212)
    frame43.BackgroundTransparency = 1
    frame43.LayoutOrder = v65.Order
    frame43.Parent = v65.Page

    local instance15 = Instance.new("UIListLayout", frame43)
    instance15.Padding = UDim.new(0, 8)
    instance15.SortOrder = Enum.SortOrder.LayoutOrder

    local function makeTextButton15(frame44, layoutOrder3, udim17, udim18, text15, p68, p69)
      local textButton17 = Instance.new("TextButton")
      textButton17.Size = udim17
      textButton17.Position = udim18 or UDim2.new(0, 0, 0, 0)
      textButton17.BackgroundColor3 = p68 and textLabel.Chrome or textLabel.Card
      textButton17.Text = text15
      textButton17.TextColor3 = p68 and textLabel.Black or textLabel.Text
      textButton17.AutoButtonColor = false
      textButton17.LayoutOrder = layoutOrder3

      f8(textButton17, Enum.FontWeight.Bold, 12)
      textButton17.Parent = frame44

      if p68 then
        Instance.new("UICorner", textButton17).CornerRadius = UDim.new(0, 8)
      else
        getUiCorner(textButton17, 8, textLabel.Line, 0.25)
      end

      textButton17.MouseEnter:Connect(function()
        tweenService:Create(textButton17, TweenInfo.new(0.12), {
          BackgroundColor3 = p68 and getLerp() or textLabel.Hover,
        }):Play()
      end)
      textButton17.MouseLeave:Connect(function()
        tweenService:Create(textButton17, TweenInfo.new(0.12), {
          BackgroundColor3 = p68 and textLabel.Chrome or textLabel.Card,
        }):Play()
      end)
      textButton17.MouseButton1Click:Connect(function()
        if p69 then
          p69(textButton17)
        end
      end)

      return textButton17
    end

    local function makeFrame2(layoutOrder4)
      local frame45 = Instance.new("Frame")
      frame45.Size = UDim2.new(1, 0, 0, 36)
      frame45.BackgroundTransparency = 1
      frame45.LayoutOrder = layoutOrder4
      frame45.Parent = frame43

      return frame45
    end

    local new = UDim2.new
    makeTextButton15(frame43, 1, new(1, 0, 0, 36), nil, "Open Telegram", true, function()
      local v86 = f16(v1.Telegram)
      makeFrame(v86 and "Opened & copied: t.me/WhubRoblox" or "Copied: t.me/WhubRoblox")
    end)
    local new2 = UDim2.new
    makeTextButton15(frame43, 2, new2(1, 0, 0, 36), nil, "Site", false, function()
      local httpsDertonwareGithubIoWhub = f16("https://dertonware.github.io/Whub/")
      makeFrame(httpsDertonwareGithubIoWhub and "Opened & copied: dertonware.github.io/Whub"
        or "Copied: dertonware.github.io/Whub")
    end)
    local frame46 = makeFrame2(3)

    makeTextButton15(
      frame46, 1, UDim2.new(0.5, -4, 1, 0), UDim2.new(0, 0, 0, 0), "Unlock FPS", false,
      function()
        local setfpscap = setfpscap or set_fps_cap or syn and syn.set_fps_cap

        if type(setfpscap) == "function" then
          pcall(setfpscap, 999)
          makeFrame("FPS unlocked (999)")
        else
          makeFrame("setfpscap not supported", true)
        end
      end
    )
    makeTextButton15(
      frame46, 2, UDim2.new(0.5, -4, 1, 0), UDim2.new(0.5, 4, 0, 0), "Copy JobId", false,
      function() makeFrame("JobId copied") end
    )

    local frame47 = makeFrame2(4)

    makeTextButton15(
      frame47, 1, UDim2.new(0.5, -4, 1, 0), UDim2.new(0, 0, 0, 0), "Rejoin Server", false,
      function()
        teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
      end
    )
    makeTextButton15(
      frame47, 2, UDim2.new(0.5, -4, 1, 0), UDim2.new(0.5, 4, 0, 0), "Inject Infinite Yield",
      false,
      function()
        makeFrame("Loading Infinite Yield...")
        task.spawn(function()
          local ok16, result10 = pcall(function()
            environment.IY_LOADED = nil
            environment.__WHUB_IY_SET_THEME = nil

            if typeof(environment.PARENT) == "Instance" then
              pcall(function() environment.PARENT:Destroy() end)
              environment.PARENT = nil
            end

            pcall(function()
              local list8 = { coreGui }

              if type(gethui) == "function" then
                local ok17, hui3 = pcall(gethui)

                if ok17 and hui3 then
                  table.insert(list8, hui3)
                end
              end

              for _, value24 in ipairs(list8) do
                for _, value25 in ipairs(value24:GetChildren()) do
                  if value25:IsA("ScreenGui") and value25.Name ~= "Whub_MainUI"
                    and value25.Name ~= "Whub_Launcher" then
                    for _, value26 in ipairs(value25:GetDescendants()) do
                      if value26:IsA("TextLabel") and value26.Name == "Title"
                        and value26.Text:find("Infinite Yield") then
                        value25:Destroy()
                        break
                      end
                    end
                  end
                end
              end
            end)
            pcall(function()
              if type(makefolder) == "function" then
                makefolder("infiniteyield")
                makefolder("infiniteyield/assets")
              end
            end)

            local kind3 = f17(
              "infiniteyield/assets/logo.png",
              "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"
            )

            if kind3 == "" then
              kind3 = v19
            end

            local httpsRawGithubusercontentComEdgeIYInfiniteyieldMasterSource = game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source")
            local bg3, card3, chrome4, text16, color3, border2 = f5(textLabel)

            local function getText2(p70)
              return string.format("Color3.new(%.4f,%.4f,%.4f)", p70.R, p70.G, p70.B)
            end

            local gsub7 = httpsRawGithubusercontentComEdgeIYInfiniteyieldMasterSource:gsub(
              "addcmd%('discord', %{'support', 'help'%}.-\r?\nend%)",
              function()
                return [[
addcmd('telegram', {'tg', 'support', 'help'}, function(args, speaker)
	if everyClipboard then
		toClipboard('https://t.me/WhubRoblox')
		notify('Whub Telegram', 'Copied to clipboard!\nt.me/WhubRoblox')
	else
		notify('Whub Telegram', 'https://t.me/WhubRoblox')
	end
	pcall(function()
		game:GetService('LinkingService'):OpenUrl('https://t.me/WhubRoblox')
	end)
end)]]
              end
            ):gsub(
              "discord / support / help",
              "telegram / tg / support / help"
            ):gsub(
              "Invite to the Infinite Yield Discord server%.",
              "Join Whub Telegram: https://t.me/WhubRoblox"
            ):gsub(
              "You can join the Discord server to get support with IY,  and read up on more documentation such as the Plugin API%.",
              "Join Whub Telegram for support, keys, and updates: https://t.me/WhubRoblox"
            ):gsub(
              "Download plugins from the IY Discord %(discord%.gg/78ZuWSq%)",
              "Whub Telegram: t.me/WhubRoblox"
            ):gsub(
              "Copy Discord Invite Link %(https://discord%.gg/78ZuWSq%)",
              "Copy Telegram Link (t.me/WhubRoblox)"
            ):gsub("https://discord%.com/invite/78ZuWSq", "https://t.me/WhubRoblox"):gsub(
              "https://discord%.gg/78ZuWSq", "https://t.me/WhubRoblox"
            ):gsub("discord%.gg/78ZuWSq", "t.me/WhubRoblox")
            local text17

            if kind3 ~= "" then
              text17 = string.format("%q", kind3)
              gsub7 = gsub7:gsub(
                'Logo%.Image = getcustomasset%("infiniteyield/assets/logo%.png"%)',
                function() return "Logo.Image = " .. text17 end
              )
            end

            local gsub8 = gsub7:gsub(
              'Title%.Text = "Infinite Yield FE v" %.%. currentVersion',
              function()
                return [[
Title.Text = "   Whub // Infinite Yield"
local whubIYIcon = Instance.new("ImageLabel")
whubIYIcon.Name = "WhubLogo"
whubIYIcon.Parent = Title
whubIYIcon.BackgroundTransparency = 1
whubIYIcon.Position = UDim2.new(0, 4, 0, 2)
whubIYIcon.Size = UDim2.new(0, 16, 0, 16)
whubIYIcon.ScaleType = Enum.ScaleType.Fit
whubIYIcon.Image = ]] .. (kind3 ~= "" and string.format("%q", kind3) or 'getcustomasset("infiniteyield/assets/logo.png")') .. '\nwhubIYIcon.ZIndex = 11\nInstance.new("UICorner", whubIYIcon).CornerRadius = UDim.new(0, 4)'
              end
            ):gsub(
              "MAX_DISPLAY_ORDER = 1%.7976931348623157e308",
              "MAX_DISPLAY_ORDER = 2147483647"
            ):gsub(
              'Credits%.Text = "Edge // Zwolf // Moon // Toon // Peyton // ATP"',
              'Credits.Text = "Whub x Infinite Yield"'
            ):gsub(
              "IntroBackground%.BackgroundColor3 = Color3%.fromRGB%(36, 36, 37%)",
              "IntroBackground.BackgroundColor3 = " .. getText2(bg3)
            ):gsub(
              "Cmdbar%.TextColor3 = Color3%.new%(1, 1, 1%)",
              "Cmdbar.TextColor3 = " .. getText2(text16) .. "\ntable.insert(text1, Cmdbar)"
            )
            local text18 = string.format(
              [[
if PARENT and PARENT:IsA("ScreenGui") then PARENT.DisplayOrder = 2147483647 end
local function __whubApplyTheme(ns1, ns2, ns3, nt1, nt2, nsc)
	updateColors(ns1, shade1)
	updateColors(ns2, shade2)
	updateColors(ns3, shade3)
	updateColors(nt1, text1)
	updateColors(nt2, text2)
	updateColors(nsc, scroll)
	if Cmdbar then
		Cmdbar.TextColor3 = nt1
		Cmdbar.PlaceholderColor3 = nt1
	end
	if Dark then Dark.BackgroundColor3 = ns1 end
	if IntroBackground and IntroBackground.Parent then IntroBackground.BackgroundColor3 = ns1 end
end
local __whubEnv = (type(getgenv) == "function" and getgenv()) or _G
__whubEnv.__WHUB_IY_SET_THEME = function(ns1, ns2, ns3, nt1, nt2, nsc)
	if not Holder or not Holder.Parent then return end
	__whubApplyTheme(ns1, ns2, ns3, nt1, nt2, nsc)
	if updatesaves then pcall(updatesaves) end
end
__whubApplyTheme(%s, %s, %s, %s, %s, %s)
]],
              getText2(bg3), getText2(card3), getText2(chrome4), getText2(text16),
              getText2(color3), getText2(border2)
            )
            local v87 = [[
updateColors%(currentShade1,shade1%)%s*
updateColors%(currentShade2,shade2%)%s*
updateColors%(currentShade3,shade3%)%s*
updateColors%(currentText1,text1%)%s*
updateColors%(currentText2,text2%)%s*
updateColors%(currentScroll,scroll%)]]
            local gsub9 = gsub8:gsub(v87, function() return text18 end)

            loadstring(gsub9)()
          end)

          if not ok16 then
            makeFrame("Infinite Yield failed: " .. tostring(result10), true)
          end
        end)
      end
    )
    makeTextButton15(frame43, 5, UDim2.new(1, 0, 0, 36), nil, "Open Launcher", true, function()
      if findFirstChild3 then
        findFirstChild3(true)
      end
    end)
  end

  do
    v65.Order = v65.Order + 1

    local frame48 = Instance.new("Frame")
    frame48.Size = UDim2.new(1, 0, 0, 50)
    frame48.BackgroundColor3 = textLabel.Card
    frame48.BorderSizePixel = 0
    frame48.LayoutOrder = v65.Order
    frame48.Parent = v65.Page

    getUiCorner(frame48, 8, textLabel.Line, 0.25)

    makeTextLabel(
      frame48, "CREDITS", UDim2.fromOffset(12, 8), UDim2.new(1, -24, 0, 12),
      Enum.FontWeight.Bold, 10, textLabel.Muted, nil, true
    )
    makeTextLabel(
      frame48, "Whub Team  " .. "•" .. "  " .. v1.Telegram, UDim2.fromOffset(12, 23),
      UDim2.new(1, -24, 0, 18), Enum.FontWeight.SemiBold, 12, textLabel.Text
    )

    local v88 = {
      enabled = true,
      showSecond = false,
      showLine = true,
      skipIntro = false,
      autoFarm = false,
      farmMode = "Bot Hard",
      onlyMyTurn = true,
      showFrom = true,
      glowPct = 100,
      depth = 12,
      thinkDelayMs = 0,
    }
    local list9 = {}

    local function f33()
      for _, value27 in ipairs(list9) do
        pcall(function() value27:Destroy() end)
      end

      table.clear(list9)
    end

    local re, v89, v90, f34, v91, owns, f35, list10, v92, connect6, f36, f37, f38, v93, list11,
          frame49, v94, v95, v96, f39, f40, now3, v97, v98, v99, v100, v101, v102, v103,
          findFirstChild5, f41, f42, getPlayers, v104, v105, v106, getPlayers2, v107, f43,
          cframe, v108, findFirstChild6, findFirstChild7, v109, v110, v111, v112, v113, v114,
          v115, position5, frame50, textLabel28, textLabel29

    if v42 then
      f26(v70, "Phonk Chess Assistant (Stockfish)")

      makeTextButton9(v70, "Best Move Highlight (Green)", true, function(enabled)
        v88.enabled = enabled

        if not enabled then
          f33()
        end
      end)
      makeTextButton9(v70, "Best Move Red Line", true, function(showLine)
        v88.showLine = showLine
      end)

      frame50 = nil
      textLabel28 = nil
      textLabel29 = nil
      makeTextButton9(v70, "Show 2nd Best Move (Yellow)", false, function(p71)
        v88.showSecond = p71

        if textLabel29 then
          textLabel29.Visible = p71
        end

        if frame50 then
          frame50.Size = UDim2.new(1, 0, 0, p71 and 58 or 36)
        end

        if not p71 then
          for j = #list9, 1, -1 do
            local instance16 = list9[j]

            if instance16 and instance16.Name == "WhubChessGlow2" then
              pcall(function() instance16:Destroy() end)
              table.remove(list9, j)
            end
          end
        end
      end)
      makeTextButton10(v70, "Solver Think Time (ms)", 0, 2500, 0, function(thinkDelayMs)
        v88.thinkDelayMs = thinkDelayMs
      end)

      makeTextButton9(v70, "Skip Intro / End Animation", false, function(skipIntro)
        v88.skipIntro = skipIntro
      end)
      makeTextButton9(v70, "Auto Farm", false, function(autoFarm) v88.autoFarm = autoFarm end)

      makeTextButton11(v70, "Auto Farm Mode", {
        "Bot Hard", "Bot Medium", "Bot Easy", "Rated Any", "Rated Quick", "Rated Classic",
      }, "Bot Hard", function(farmMode) v88.farmMode = farmMode end)
      f26(v70, "Best Moves Live")
      v70.Order = v70.Order + 1

      frame50 = Instance.new("Frame")
      frame50.Size = UDim2.new(1, 0, 0, v88.showSecond and 58 or 36)
      frame50.BackgroundColor3 = textLabel.Card
      frame50.BorderSizePixel = 0
      frame50.LayoutOrder = v70.Order
      frame50.Parent = v70.Page

      getUiCorner(frame50, 8, textLabel.Line, 0.25)

      textLabel28 = makeTextLabel(
        frame50, "#1 Best: waiting for match...", UDim2.fromOffset(12, 8),
        UDim2.new(1, -24, 0, 18), Enum.FontWeight.Bold, 12, Color3.fromRGB(70, 245, 130)
      )
      textLabel28:SetAttribute("WhubKeepColor", true)

      textLabel29 = makeTextLabel(
        frame50, "#2 Second: -", UDim2.fromOffset(12, 30), UDim2.new(1, -24, 0, 18),
        Enum.FontWeight.SemiBold, 11, Color3.fromRGB(255, 215, 65)
      )
      textLabel29:SetAttribute("WhubKeepColor", true)
      textLabel29.Visible = v88.showSecond

      task.spawn(function()
        local knightFork = replicatedStorage:FindFirstChild("KnightFork")

        if not knightFork then
          return
        end

        local ok18, rules = pcall(require, knightFork:FindFirstChild("Rules"))
        local ok19, matchRules = pcall(require, knightFork:FindFirstChild("MatchRules"))
        local v116 = not ok18 or not ok19 or type(rules) ~= "table"
          or type(matchRules) ~= "table"

        if v116 then
          return
        end

        local request = request or http_request or http and http.request
          or type(syn) == "table" and syn.request
        local v117 = {}
        local v118 = 0
        local getupvalue = getupvalue or debug and debug.getupvalue
        local getupvalues = getupvalues or debug and debug.getupvalues

        local function f44(p72)
          local list12 = {}

          for k = 8, 1, -1 do
            local count3 = 0
            local text19 = ""

            for m = 1, 8 do
              local v119 = string.char(96 + m) .. tostring(k)
              local text20 = p72.pos[v119]

              if type(text20) == "string" and #text20 >= 2 then
                if count3 > 0 then
                  text19 = text19 .. tostring(count3)
                  count3 = 0
                end

                local sub = text20:sub(1, 1)
                local sub2 = text20:sub(2, 2)

                text19 = text19 .. (sub == "w" and string.upper(sub2) or string.lower(sub2))
              else
                count3 = count3 + 1
              end
            end

            if count3 > 0 then
              text19 = text19 .. tostring(count3)
            end

            table.insert(list12, text19)
          end

          local v120 = p72.side == "b" and "b" or "w"
          local rights = type(p72.rights) == "string" and p72.rights ~= "" and p72.rights or "-"
          local ep = type(p72.ep) == "string" and p72.ep ~= "" and p72.ep or "-"
          local v121 = tostring(tonumber(rawget(p72, "half")) or 0)
          local v122 = tostring(math.floor((tonumber(rawget(p72, "ply")) or 0) / 2) + 1)

          return table.concat(list12, "/") .. " " .. v120 .. " " .. rights .. " " .. ep .. " "
            .. v121 .. " " .. v122
        end

        local flag6 = false
        local v123 = 0
        local v124 = 0
        local flag7 = false
        local flag8 = false
        local count4 = 0

        local function retain(pos)
          if type(pos) ~= "table" then
            return 32
          end

          local count5 = 0

          for _ in pairs(pos) do
            count5 = count5 + 1
          end

          return count5
        end

        local function f45(forkStudy, p73, color4)
          if type(p73) == "table" then
            local v125 = rawget(p73, "clocks")

            local v126 = v125
            v126 = v125 or rawget(p73, "timers") or rawget(p73, "time")

            if type(v126) == "table" then
              local v127 = tonumber(v126[color4])
              local v128 = v127

              if not v127 then
                local v129 = tonumber
                v128 = v129(v126[color4 == "w" and "white" or "black"])
              end

              if v128 and v128 > 0 then
                return v128
              end
            end

            local v130 = tonumber
            local v131 = v130(rawget(p73, color4 == "w" and "whiteTime" or "blackTime"))

            if v131 and v131 > 0 then
              return v131
            end
          end

          if forkStudy then
            local huge = math.huge
            local v132 = -huge
            local v133

            for _, value28 in ipairs(forkStudy:GetDescendants()) do
              if value28:IsA("TextLabel") and value28.Visible then
                local v134 = tostring
                local v135, v136 = v134(value28.Text or ""):match("^%s*(%d+):(%d%d)%s*$")

                if v135 and v136 then
                  local y = value28.AbsolutePosition.Y

                  if y > v132 then
                    v132 = y
                    v133 = tonumber(v135) * 60 + tonumber(v136)
                  end
                end
              end
            end

            if v133 then
              return v133
            end
          end

          return 120
        end

        local function f46(p74, text21)
          if not p74 or type(text21) ~= "string" or #text21 < 4 then
            return nil
          end

          local sub3 = text21:sub(1, 2)
          local sub4 = text21:sub(3, 4)
          local ok20, moves = pcall(matchRules.moves, p74, sub3)

          if not ok20 or type(moves) ~= "table" then
            return nil
          end

          if moves[sub4] ~= nil then
            return moves[sub4]
          end

          local pos2 = p74.pos and p74.pos[sub3]

          if pos2 == "wk" and sub3 == "e1" then
            if sub4 == "h1" and moves.g1 ~= nil then
              return moves.g1
            end

            if sub4 == "a1" and moves.c1 ~= nil then
              return moves.c1
            end
          elseif pos2 == "bk" and sub3 == "e8" then
            if sub4 == "h8" and moves.g8 ~= nil then
              return moves.g8
            end

            if sub4 == "a8" and moves.c8 ~= nil then
              return moves.c8
            end
          end

          return nil
        end

        local function f47(p75, p76, p77, text22, p78)
          if not p75 or type(p76) ~= "string" or type(p77) ~= "string"
            or type(text22) ~= "string" then
            return
          end

          if #text22 < 4 then
            return
          end

          local v137 = f46(p75, p76)

          if not v137 then
            return
          end

          local v138 = f46(v137, p77)

          if not v138 then
            return
          end

          local ok21, result11 = pcall(f44, v138)

          if ok21 and type(result11) == "string" and not v117[result11] then
            local sub5 = text22:sub(1, 2)
            local sub6 = text22:sub(3, 4)
            local sub7 = #text22 == 5 and text22:sub(5, 5) or nil
            local eval = "Ponder"

            v117[result11] = {
              a = sub5,
              b = sub6,
              promo = sub7,
              eval = eval,
              src = (p78 or "SF") .. " (0ms)",
            }
          end
        end

        local function f48(key10, p79, p80, p81, p82)
          if v117[key10] then
            return v117[key10]
          end

          if type(request) ~= "function" then
            return nil
          end

          local clamped10 = math.clamp(tonumber(p79) or 12, 8, 15)
          local clamped11 = math.clamp(clamped10 - 2, 7, 10)
          local clamped12 = math.clamp(tonumber(p81) or 50, 15, 100)
          local v139 = (tonumber(p82) or 120) < 30 and 0.7 or 1.2
          local v140, v141

          if p80 and retain(p80.pos) <= 7 then
            v140 = nil
            v141 = false
            task.spawn(function()
              local ok22, result12 = pcall(request, {
                Url = "https://tablebase.lichess.ovh/standard?fen="
                  .. httpService:UrlEncode(key10),
                Method = "GET",
              })
              local v142 = ok22 and type(result12) == "table" and result12.StatusCode == 200
                and type(result12.Body) == "string"

              if v142 then
                local ok23, result13 = pcall(function()
                  return httpService:JSONDecode(result12.Body)
                end)
                local v143 = ok23 and type(result13) == "table"
                  and type(result13.moves) == "table" and result13.moves[1]

                if v143 then
                  local v144 = tostring
                  local aH18AH18A = v144(result13.moves[1].uci or "")
                    :match("^([a-h][1-8][a-h][1-8]%a?)")

                  if aH18AH18A then
                    local v145 = tostring(result13.category or "TB")
                    v140 = {
                      a = aH18AH18A:sub(1, 2),
                      b = aH18AH18A:sub(3, 4),
                      promo = #aH18AH18A == 5 and aH18AH18A:sub(5, 5) or nil,
                      eval = "Syzygy (" .. v145 .. ")",
                      src = "Syzygy TB",
                    }
                  end
                end
              end

              v141 = true
            end)
            local now4 = os.clock()

            while not v141 and os.clock() - now4 < 0.5 do
              task.wait(0.02)
            end

            if v140 then
              v117[key10] = v140
              return v140
            end
          end

          local v146, v147

          if not flag7 and not flag8 then
            v146 = nil
            v147 = false
            task.spawn(function()
              local ok24, result14 = pcall(request, {
                Url = "https://lichess.org/api/cloud-eval?fen=" .. httpService:UrlEncode(key10)
                  .. "&multiPv=2",
                Method = "GET",
              })

              if ok24 and type(result14) == "table" then
                if result14.StatusCode == 429 then
                  flag7 = true
                elseif result14.StatusCode == 404 then
                  count4 = count4 + 1

                  if count4 >= 2 then
                    flag8 = true
                  end
                elseif result14.StatusCode == 200 and type(result14.Body) == "string" then
                  count4 = 0
                  local ok25, result15 = pcall(function()
                    return httpService:JSONDecode(result14.Body)
                  end)
                  local v148 = ok25 and type(result15) == "table"
                    and type(result15.pvs) == "table" and result15.pvs[1]

                  if v148 then
                    local v149 = result15.pvs[1]
                    local list13 = {}
                    local v150 = tostring

                    for match in v150(v149.moves or ""):gmatch("([a-h][1-8][a-h][1-8]%a?)") do
                      table.insert(list13, match)
                    end

                    local text23 = list13[1]

                    if text23 then
                      local v151 = result15.pvs[2]
                      local aH18AH18A2 = v151 and tostring(v151.moves or "")
                        :match("^([a-h][1-8][a-h][1-8]%a?)")
                      local text24 = aH18AH18A2 or nil
                      local mate = v149.mate and "Mate #" .. tostring(v149.mate)
                        or v149.cp and string.format("%+.2f", (tonumber(v149.cp) or 0) / 100)
                        or "d" .. tostring(result15.depth or 30)
                      local src = "Cloud d" .. tostring(result15.depth or "?")
                      local sub8 = text23:sub(1, 2)
                      local sub9 = text23:sub(3, 4)
                      local sub10 = #text23 == 5 and text23:sub(5, 5) or nil
                      local v152 = "second"

                      v146 = {
                        a = sub8,
                        b = sub9,
                        promo = sub10,
                        eval = mate,
                        src = src,
                        [v152] = text24 and {
                          a = text24:sub(1, 2),
                          b = text24:sub(3, 4),
                          promo = #text24 == 5 and text24:sub(5, 5) or nil,
                        } or nil,
                      }

                      if p80 and #list13 >= 3 then
                        f47(p80, list13[1], list13[2], list13[3], src)
                      end
                    end
                  end
                end
              end

              v147 = true
            end)
            local now5 = os.clock()

            while not v147 and os.clock() - now5 < 0.45 do
              task.wait(0.02)
            end

            if v146 then
              v117[key10] = v146
              return v146
            end
          end

          local v153 = not flag6
          local v154 = os.clock() >= v123
          local v155 = os.clock() >= v124
          local v156 = (v153 and 1 or 0) + (v154 and 1 or 0) + (v155 and 1 or 0)

          if v156 == 0 then
            return nil
          end

          local v157

          if v153 then
            task.spawn(function()
              local ok26, result16 = pcall(request, {
                Url = "https://chess-api.com/v1",
                Method = "POST",
                Headers = { ["Content-Type"] = "application/json" },
                Body = httpService:JSONEncode({
                  fen = key10,
                  depth = clamped10,
                  variants = 1,
                  maxThinkingTime = clamped12,
                }),
              })
              local v158 = ok26 and type(result16) == "table" and result16.StatusCode == 200
                and type(result16.Body) == "string"

              if v158 then
                local ok27, result17 = pcall(function()
                  return httpService:JSONDecode(result16.Body)
                end)

                if ok27 and type(result17) == "table" and result17.error == "HIGH_USAGE" then
                  flag6 = true
                else
                  local v159 = ok27

                  if ok27 then
                    local v160 = type(result17) == "table"
                    local v161 = v160

                    if v160 then
                      local v162 = type(result17.from) == "string"
                        and type(result17.to) == "string" and #result17.from == 2
                        and #result17.to == 2
                      v161 = v162
                    end

                    v159 = v161
                  end

                  if v159 then
                    local promotion = type(result17.promotion) == "string"
                        and #result17.promotion == 1 and result17.promotion
                      or nil
                    local from = result17.from
                    local to = result17.to
                    local v163 = from .. to .. (promotion or "")
                    local mate2 = result17.mate and "Mate #" .. tostring(result17.mate)
                      or result17.eval and string.format("%+.2f", tonumber(result17.eval) or 0)
                      or "CA"
                    local v164 = "SF19 d"
                    local v165 = tostring
                    local src2 = v164 .. v165(result17.depth or clamped10)
                    local v166 = {
                      a = result17.from,
                      b = result17.to,
                      promo = promotion,
                      eval = mate2,
                      src = src2,
                    }

                    if not v157 then
                      v157 = v166
                    end

                    if p80 and type(result17.continuationArr) == "table" then
                      local continuationArr = result17.continuationArr
                      local v167 = tostring(continuationArr[1] or "")
                      local v168 = tostring(continuationArr[2] or "")

                      if v167 == v163 then
                        v167 = tostring(continuationArr[2] or "")
                        v168 = tostring(continuationArr[3] or "")
                      end

                      f47(p80, v163, v167, v168, src2)
                    end
                  end
                end
              else
                flag6 = true
              end

              v156 = v156 - 1
            end)
          end

          if v154 then
            task.spawn(function()
              local ok28, result18 = pcall(request, {
                Url = "https://stockfish.online/api/s/v2.php?fen="
                  .. httpService:UrlEncode(key10) .. "&depth=" .. tostring(clamped11),
                Method = "GET",
              })

              if ok28 and type(result18) == "table" then
                local v169 = result18.StatusCode == 429
                local v170 = v169

                if not v169 then
                  local v171 = result18.StatusCode == 403
                  local v172 = v171

                  if not v171 then
                    local find = type(result18.Body) == "string" and result18.Body:find("1015")
                    v172 = find
                  end

                  v170 = v172
                end

                if v170 then
                  v123 = os.clock() + 45
                elseif result18.StatusCode == 200 and type(result18.Body) == "string" then
                  local ok29, result19 = pcall(function()
                    return httpService:JSONDecode(result18.Body)
                  end)

                  if ok29 and type(result19) == "table" and result19.success then
                    local v173 = tostring
                    local text25 = v173(result19.bestmove or "")
                    local bestmoveSAH18AH18A = text25:match("bestmove%s+([a-h][1-8][a-h][1-8]%a?)")

                    if bestmoveSAH18AH18A then
                      local sub11 = bestmoveSAH18AH18A:sub(1, 2)
                      local sub12 = bestmoveSAH18AH18A:sub(3, 4)
                      local sub13 = #bestmoveSAH18AH18A == 5 and bestmoveSAH18AH18A:sub(5, 5)
                        or nil
                      local mate3 = result19.mate and "Mate #" .. tostring(result19.mate)
                        or result19.evaluation
                          and string.format("%+.2f", tonumber(result19.evaluation) or 0)
                        or "SF"
                      local v174 = {
                        a = sub11,
                        b = sub12,
                        promo = sub13,
                        eval = mate3,
                        src = "SF d" .. tostring(clamped11),
                      }

                      if not v157 then
                        v157 = v174
                      end
                    end
                  end
                end
              else
                v123 = os.clock() + 20
              end

              v156 = v156 - 1
            end)
          end

          if v155 then
            task.spawn(function()
              local ok30, result20 = pcall(request, {
                Url = "https://www.chessdb.cn/cdb.php?action=querypv&board="
                  .. httpService:UrlEncode(key10),
                Method = "GET",
              })
              local v175 = ok30 and type(result20) == "table" and result20.StatusCode == 200
                and type(result20.Body) == "string"

              if v175 then
                local body = result20.Body
                local pvW = body:match("pv:([%w|]+)")

                if pvW then
                  local list14 = {}

                  for match2 in pvW:gmatch("([a-h][1-8][a-h][1-8]%a?)") do
                    table.insert(list14, match2)
                  end

                  local text26 = list14[1]

                  if text26 then
                    local depthD = body:match("depth:(%d+)") or "?"
                    local v176 = tonumber(body:match("score:([%-]?%d+)"))
                    local src3 = "ChessDB d" .. depthD
                    local v177 = {
                      a = text26:sub(1, 2),
                      b = text26:sub(3, 4),
                      promo = #text26 == 5 and text26:sub(5, 5) or nil,
                      eval = v176 and string.format("%+.2f", v176 / 100) or "DB",
                      src = src3,
                    }

                    if not v157 then
                      v157 = v177
                    end

                    if p80 and #list14 >= 3 then
                      f47(p80, list14[1], list14[2], list14[3], src3)
                    end
                  end
                end
              elseif not ok30
                or type(result20) == "table" and result20.StatusCode >= 500 then
                v124 = os.clock() + 30
              end

              v156 = v156 - 1
            end)
          end

          local now6 = os.clock()

          while not v157 and v156 > 0 and os.clock() - now6 < v139 do
            task.wait(0.02)
          end

          if v157 then
            v117[key10] = v157
            return v157
          end

          return nil
        end

        local function f49(pos3, side)
          local v178 = 0

          for key11, value29 in pairs(pos3) do
            local sub14 = value29:sub(1, 1)
            local sub15 = value29:sub(2)
            local value30 = rules.value and rules.value[sub15] or 0
            local v179 = key11:byte() - 96
            local v180 = tonumber(key11:sub(2)) or 4
            local v181 = (3.5 - math.abs(v179 - 4.5) - math.abs(v180 - 4.5)) * 0.04
            local v182 = 0

            if sub15 == "p" then
              v182 = (sub14 == "w" and v180 - 2 or 7 - v180) * 0.05
            end

            local v183 = value30 + v181 + v182

            if sub14 == side then
              v178 = v178 + v183
            else
              v178 = v178 - v183
            end
          end

          return v178
        end

        local function f50(p83)
          local list15 = {}

          for key12, value31 in pairs(p83.pos) do
            if type(value31) == "string" and value31:sub(1, 1) == p83.side then
              local ok31, moves2 = pcall(matchRules.moves, p83, key12)

              if ok31 and type(moves2) == "table" then
                for key13, value32 in pairs(moves2) do
                  local text27 = p83.pos[key13]
                  local ord = text27
                      and (rules.value[text27:sub(2)] or 1) * 10
                        - (rules.value[value31:sub(2)] or 1)
                    or 0

                  if rules.checked(value32.pos, rules.other(p83.side)) then
                    ord = ord + 4
                  end

                  table.insert(list15, {
                    a = key12,
                    b = key13,
                    nxt = value32,
                    ord = ord,
                  })
                end
              end
            end
          end

          table.sort(list15, function(p84, p85) return p84.ord > p85.ord end)
          return list15
        end

        local function f51(p86, p87, p88)
          local now7 = os.clock()
          local count6 = 0
          local flag9 = false

          local function f52(nxt, p89, p90, p91)
            local v184 = p90
            count6 = count6 + 1

            if count6 % 250 == 0 then
              task.wait()

              if os.clock() - now7 > p88 then
                flag9 = true
                return f49(nxt.pos, nxt.side)
              end
            end

            if p89 <= 0 then
              return f49(nxt.pos, nxt.side)
            end

            local v185 = f50(nxt)

            if #v185 == 0 then
              return rules.checked(nxt.pos, nxt.side) and -9000 - p89 or 0
            end

            local v186 = -100000

            for n = 1, #v185 do
              local v187 = -f52(v185[n].nxt, p89 - 1, -p91, -v184)

              if flag9 then
                return v186 > -90000 and v186 or v187
              end

              if v187 > v186 then
                v186 = v187
              end

              if v186 > v184 then
                v184 = v186
              end

              if v184 >= p91 then
                break
              end
            end

            return v186
          end

          local v188 = f50(p86)
          local list16 = {}

          for i6 = 1, #v188 do
            local v189 = v188[i6]
            local score = -f52(v189.nxt, p87 - 1, -100000, 100000)

            table.insert(list16, { a = v189.a, b = v189.b, score = score })

            if os.clock() - now7 > p88 then
              break
            end
          end

          table.sort(list16, function(p92, p93) return p92.score > p93.score end)
          return list16
        end

        local function f53(p94, _, key14, p95)
          local side2 = p94.side
          local v190 = rules.other(side2)
          local v191 = 0

          if p94.pos[key14] then
            v191 = v191 + (rules.value[p94.pos[key14]:sub(2)] or 1) * 1.15
          end

          if rules.checked(p95.pos, v190) then
            v191 = v191 + 0.45
          end

          if #rules.fork(p95.pos, key14, side2) > 1 then
            v191 = v191 + 1.25
          end

          local count7 = 0
          local v192 = -9999

          for key15, value33 in pairs(p95.pos) do
            if value33:sub(1, 1) == v190 then
              local ok32, moves3 = pcall(matchRules.moves, p95, key15)

              if ok32 and type(moves3) == "table" then
                for key16, _ in pairs(moves3) do
                  count7 = count7 + 1
                  local v193 = p95.pos[key16] and (rules.value[p95.pos[key16]:sub(2)] or 1) or 0

                  if v193 > v192 then
                    v192 = v193
                  end

                  if count7 > 30 then
                    break
                  end
                end
              end
            end

            if count7 > 30 then
              break
            end
          end

          if count7 == 0 then
            return rules.checked(p95.pos, v190) and 9999 or 0
          end

          if v192 > 0 then
            v191 = v191 - v192 * 0.85
          end

          local v194 = key14:byte() - 96
          local v195 = tonumber(key14:sub(2))

          return v191 + (4 - math.abs(v194 - 4.5) - math.abs((v195 or 4) - 4.5)) * 0.06
            + f49(p95.pos, side2) * 0.01
        end

        local function f54(p96)
          if type(p96) ~= "table" then
            return false
          end

          local v196 = rawget(p96, "pos")
          local v197 = type(v196) == "table"
          local v198 = v197

          if v197 then
            local next = next
            v198 = next(v196) ~= nil and rawget(p96, "side") ~= nil
              and rawget(p96, "rights") ~= nil
          end

          return v198
        end

        local list17

        local function getBoard()
          local playerGui2 = localPlayer:FindFirstChildOfClass("PlayerGui")
          local forkStudy2 = playerGui2 and playerGui2:FindFirstChild("ForkStudy")
          local backdrop = forkStudy2 and forkStudy2:FindFirstChild("Backdrop")
          local board = backdrop and backdrop:FindFirstChild("Stage")
            and backdrop.Stage:FindFirstChild("Board")

          if not board or not board.Visible then
            local v199 = nil
            list17 = v199
            return nil, nil, nil
          end

          local a1 = board:FindFirstChild("a1")
          local a8 = board:FindFirstChild("a8")
          local v200 = a1 and a8 and a1.AbsolutePosition.Y > a8.AbsolutePosition.Y and "w"
            or "b"
          local ply = forkStudy2 and forkStudy2:GetAttribute("Ply")
          local v201 = type(ply) == "number" and ply or nil

          if list17 and #list17 > 0 then
            local v202 = -1
            local v203
            local v204

            for i7 = 1, #list17 do
              local v205 = list17
              local v206 = v205[i7]
              local v207

              if getupvalue then
                local ok33, result21 = pcall(getupvalue, v206.fn, v206.idx)

                if ok33 then
                  v207 = result21
                end
              elseif getupvalues then
                local ok34, result22 = pcall(getupvalues, v206.fn)

                if ok34 and type(result22) == "table" then
                  v207 = result22[v206.idx]
                end
              end

              if f54(v207) then
                local v208 = rawget
                local v209 = tonumber(v208(v207, "ply")) or 0

                if v201 ~= nil and v209 == v201 then
                  v204 = v207
                  break
                elseif v209 >= v202 then
                  v202 = v209
                  v203 = v207
                end
              end
            end

            if v204 then
              return board, v204, v200
            end

            if v203 and v201 == nil then
              return board, v203, v200
            end

            list17 = nil
          end

          local now8 = os.clock()

          if now8 - v118 < 0.8 then
            return board, nil, v200
          end

          v118 = now8
          local v210 = -1
          local list18 = {}
          local value34
          local value35

          if type(getgc) == "function" and getupvalues then
            local v211 = getgc(false)

            for i8 = 1, #v211 do
              local v212 = v211[i8]

              if type(v212) == "function" and (not iscclosure or not iscclosure(v212)) then
                local ok35, result23 = pcall(getupvalues, v212)

                if ok35 and type(result23) == "table" then
                  for key17, value36 in pairs(result23) do
                    if f54(value36) then
                      local v213 = tonumber(rawget(value36, "ply")) or 0
                      table.insert(list18, {
                        fn = v212,
                        idx = key17,
                        ply = v213,
                        st = value36,
                      })

                      if v201 ~= nil and v213 == v201 and not value35 then
                        value35 = value36
                      end

                      if v213 >= v210 then
                        v210 = v213
                        value34 = value36
                      end
                    end
                  end
                end
              end
            end
          end

          local v214 = value35 or value34
          local v215 = value35 and v201 or v210

          if v214 then
            list17 = {}

            for i9 = 1, #list18 do
              if list18[i9].ply == v215 then
                table.insert(list17, { fn = list18[i9].fn, idx = list18[i9].idx })

                if #list17 >= 12 then
                  break
                end
              end
            end
          end

          return board, v214, v200
        end

        local function makeTextLabel2(findFirstChild8, color5, text28, p97, name3)
          if not findFirstChild8 then
            return
          end

          local frame51 = Instance.new("Frame")
          frame51.Name = name3 or "WhubChessGlow"
          frame51.Size = UDim2.fromScale(1, 1)
          frame51.BackgroundColor3 = color5
          frame51.BackgroundTransparency = math.clamp(1 - p97 * 0.44, 0.22, 0.85)
          frame51.BorderSizePixel = 0
          frame51.ZIndex = 25
          frame51.Parent = findFirstChild8

          Instance.new("UICorner", frame51).CornerRadius = UDim.new(0, 6)

          local instance17 = Instance.new("UIStroke", frame51)
          instance17.Color = color5
          instance17.Thickness = 2.6
          instance17.Transparency = math.clamp(1 - p97, 0.05, 0.7)

          if text28 then
            local instance18 = Instance.new("TextLabel", frame51)
            instance18.AnchorPoint = Vector2.new(1, 0)
            instance18.Position = UDim2.new(1, -2, 0, 2)
            instance18.Size = UDim2.fromOffset(18, 14)
            instance18.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
            instance18.BackgroundTransparency = 0.2
            instance18.Text = text28
            instance18.TextColor3 = color5
            instance18.ZIndex = 26

            f8(instance18, Enum.FontWeight.ExtraBold, 9)
            Instance.new("UICorner", instance18).CornerRadius = UDim.new(0, 4)
          end

          table.insert(list9, frame51)
        end

        local function makeFrame3(parent7, findFirstChild9, findFirstChild10)
          local v216 = not parent7 or not findFirstChild9 or not findFirstChild10

          if v216 then
            return
          end

          local absolutePosition = parent7.AbsolutePosition
          local v217 = findFirstChild9.AbsolutePosition - absolutePosition
            + findFirstChild9.AbsoluteSize * 0.5
          local v218 = findFirstChild10.AbsolutePosition - absolutePosition
            + findFirstChild10.AbsoluteSize * 0.5
          local v219 = v218.X - v217.X
          local v220 = v218.Y - v217.Y
          local root = math.sqrt(v219 * v219 + v220 * v220)

          if root < 4 then
            return
          end

          local v221 = (v217 + v218) * 0.5
          local degrees = math.deg(math.atan2(v220, v219))
          local color6 = Color3.fromRGB(255, 45, 55)

          local whubChessLine = Instance.new("Frame")
          whubChessLine.Name = "WhubChessLine"
          whubChessLine.AnchorPoint = Vector2.new(0.5, 0.5)
          whubChessLine.Position = UDim2.fromOffset(v221.X, v221.Y)
          whubChessLine.Size = UDim2.fromOffset(root, 4)
          whubChessLine.Rotation = degrees
          whubChessLine.BackgroundColor3 = color6
          whubChessLine.BackgroundTransparency = 0.08
          whubChessLine.BorderSizePixel = 0
          whubChessLine.ZIndex = 28
          whubChessLine.Parent = parent7

          Instance.new("UICorner", whubChessLine).CornerRadius = UDim.new(1, 0)
          table.insert(list9, whubChessLine)

          local whubChessLineStart = Instance.new("Frame")
          whubChessLineStart.Name = "WhubChessLineStart"
          whubChessLineStart.AnchorPoint = Vector2.new(0.5, 0.5)
          whubChessLineStart.Position = UDim2.fromOffset(v217.X, v217.Y)
          whubChessLineStart.Size = UDim2.fromOffset(8, 8)
          whubChessLineStart.BackgroundColor3 = color6
          whubChessLineStart.BorderSizePixel = 0
          whubChessLineStart.ZIndex = 29
          whubChessLineStart.Parent = parent7

          Instance.new("UICorner", whubChessLineStart).CornerRadius = UDim.new(1, 0)
          table.insert(list9, whubChessLineStart)

          local whubChessLineEnd = Instance.new("Frame")
          whubChessLineEnd.Name = "WhubChessLineEnd"
          whubChessLineEnd.AnchorPoint = Vector2.new(0.5, 0.5)
          whubChessLineEnd.Position = UDim2.fromOffset(v218.X, v218.Y)
          whubChessLineEnd.Size = UDim2.fromOffset(13, 13)
          whubChessLineEnd.BackgroundColor3 = color6
          whubChessLineEnd.BorderSizePixel = 0
          whubChessLineEnd.ZIndex = 29
          whubChessLineEnd.Parent = parent7

          Instance.new("UICorner", whubChessLineEnd).CornerRadius = UDim.new(1, 0)

          local instance19 = Instance.new("UIStroke", whubChessLineEnd)
          instance19.Color = Color3.fromRGB(255, 255, 255)
          instance19.Thickness = 1.5

          table.insert(list9, whubChessLineEnd)
        end

        local chessBattle = replicatedStorage:FindFirstChild("ChessBattle")
        local ok36, transferCard = pcall(require, knightFork:FindFirstChild("TransferCard"))
        local show = ok36 and type(transferCard) == "table"
            and type(transferCard.show) == "function" and transferCard.show
          or nil
        local flag10 = false

        local function f55()
          if not ok36 or type(transferCard) ~= "table" then
            return
          end

          if v88.skipIntro and not flag10 then
            flag10 = true

            function transferCard.show()
              pcall(transferCard.hide)
            end

            pcall(transferCard.hide)
          elseif not v88.skipIntro and flag10 and show then
            flag10 = false
            transferCard.show = show
          end
        end

        local list19 = {}
        local v222 = 0
        local value37

        local function f56()
          if value37 and type(value37.submit) == "function" then
            return value37
          end

          local now9 = os.clock()

          if now9 - v222 < 2 then
            return nil
          end

          v222 = now9

          if type(getgc) == "function" and getupvalues then
            local v223 = getgc(false)
            local seen = {}

            for i10 = 1, #v223 do
              local v224 = v223[i10]

              if type(v224) == "function" and (not iscclosure or not iscclosure(v224)) then
                local ok37, result24 = pcall(getupvalues, v224)

                if ok37 and type(result24) == "table" then
                  for _, value38 in pairs(result24) do
                    if type(value38) == "table" then
                      if type(rawget(value38, "submit")) == "function"
                        and type(rawget(value38, "botMenu")) == "function" then
                        value37 = value38
                      elseif type(rawget(value38, "begin")) == "function"
                        and type(rawget(value38, "clear")) == "function"
                        and type(rawget(value38, "busy")) == "function" and not seen[value38] then
                        seen[value38] = true
                        table.insert(list19, value38)
                      end
                    end
                  end
                end
              end
            end
          end

          return value37
        end

        local ok38, musicDuel = pcall(require, knightFork:FindFirstChild("MusicDuel"))

        local function f57()
          if ok38 and type(musicDuel) == "table" and type(musicDuel.tracks) == "function" then
            local ok39, tracks = pcall(musicDuel.tracks)

            if ok39 and type(tracks) == "table" then
              return tracks.w or 1, tracks.b or 2
            end
          end

          return 1, 2
        end

        local function findFirstChild11()
          if not chessBattle then
            chessBattle = replicatedStorage:FindFirstChild("ChessBattle")
          end

          if not chessBattle then
            return
          end

          local playerGui3 = localPlayer:FindFirstChildOfClass("PlayerGui")
          local forkStudy3 = playerGui3 and playerGui3:FindFirstChild("ForkStudy")

          if forkStudy3 then
            local winRewards = forkStudy3:FindFirstChild("WinRewards")

            if winRewards and winRewards.Visible then
              winRewards.Visible = false
              forkStudy3:SetAttribute("WinOpen", nil)
            end
          end

          if ok36 and type(transferCard) == "table" then
            pcall(transferCard.hide)
          end

          local v225, v226 = f57()
          local v227 = tostring
          local text29 = v227(v88.farmMode or "Bot Hard")

          if text29:sub(1, 4) == "Bot " then
            local sub16 = text29:sub(5)

            if sub16 ~= "Easy" and sub16 ~= "Medium" and sub16 ~= "Hard" then
              sub16 = "Hard"
            end

            chessBattle:FireServer("bot", "w", sub16, v225, v226)
          else
            local sub17 = text29:sub(7)

            if sub17 ~= "Classic" and sub17 ~= "Quick" and sub17 ~= "Any" then
              sub17 = "Any"
            end

            chessBattle:FireServer("quick", v225, v226, sub17)
          end
        end

        local v228 = ""
        local v229 = ""
        local now10 = 0
        local count8 = 0
        local now11 = 0
        local v230 = -1
        local now12, id

        do
          local v231 = 0
          now12 = v231
          id = nil
        end

        local autoFarm2 = false
        local now13 = 0
        local v232

        while not v49 and f1() do
          task.wait(0.28)

          if not f1() then
            local flag11 = true
            v49 = flag11
            break
          end

-- https://leakd.fr
          pcall(function()
            f55()

            if v88.autoFarm and not autoFarm2 then
              now11 = 0
              v230 = -1
              now12 = 0
            end

            autoFarm2 = v88.autoFarm
            local playerGui4 = localPlayer:FindFirstChildOfClass("PlayerGui")
            local forkStudy4 = playerGui4 and playerGui4:FindFirstChild("ForkStudy")
            local matchIntro

            if v88.skipIntro then
              local matchIntro2 = forkStudy4 and forkStudy4:GetAttribute("MatchIntro")

              if matchIntro2 then
                for _, _ in ipairs(list19) do
                end

                matchIntro = forkStudy4:FindFirstChild("MatchIntro")

                if matchIntro then
                  pcall(function() matchIntro:Destroy() end)
                end
              end

              if ok36 and type(transferCard) == "table" then
                pcall(transferCard.hide)
              end

              if forkStudy4 then
                local winRewards2 = forkStudy4:FindFirstChild("WinRewards")

                if winRewards2 and winRewards2.Visible and v88.autoFarm then
                  winRewards2.Visible = false
                  forkStudy4:SetAttribute("WinOpen", nil)
                end
              end
            end

            if not v88.enabled and not v88.autoFarm then
              if #list9 > 0 then
                f33()
              end

              v228 = ""
              v229 = ""

              do
                local v233 = -1
                v230 = v233
              end

              v232 = nil
              return
            end

            local v234 = f56()
            local home2 = forkStudy4 and forkStudy4:FindFirstChild("Home")
            local winRewards3 = forkStudy4 and forkStudy4:FindFirstChild("WinRewards")
            local battleMenu = forkStudy4 and forkStudy4:FindFirstChild("BattleMenu")
            local v235 = v234 and rawget(v234, "match") or nil
            local id2 = v235 and v235.id or nil

            if id2 ~= id then
              id = id2
              list17 = nil
              v118 = 0
              v228 = ""
              v229 = ""
              v230 = -1

              do
                local v236 = 0
                now12 = v236
              end

              v232 = nil
              flag8 = false
              count4 = 0
              now13 = 0
              f33()
            end

            local v237 = (home2 and home2.Visible) == true
            local v238 = v235 ~= nil and not rawget(v234, "ended")
            local instance20, v239, color7 = getBoard()

            if v235 and v235.color then
              color7 = v235.color
            end

            local v240 = instance20

            if instance20 then
              local postMatch = instance20.Parent
                and instance20.Parent:FindFirstChild("PostMatch")
              v240 = postMatch
            end

            local v241 = v237

            if not v237 then
              local v242 = v234 ~= nil and not v238
              local v243 = v242

              if not v242 then
                local visible3 = v239 and rawget(v239, "result") ~= nil
                  or winRewards3 and winRewards3.Visible or v240 and v240.Visible
                v243 = visible3
              end

              v241 = v243
            end

            if not instance20 or not v239 or v241 then
              if #list9 > 0 then
                f33()
              end

              local textLabel30 = textLabel28
              textLabel30.Text = (winRewards3 and winRewards3.Visible or v240 and v240.Visible
                    or v239 and rawget(v239, "result") ~= nil)
                  and "#1 Best: match finished"
                or "#1 Best: open a match..."

              textLabel29.Text = "#2 Second: -"
              v228 = ""
              v229 = ""

              do
                local v244 = -1
                v230 = v244
              end

              v232 = nil

              if v88.autoFarm then
                local v245 = tostring
                local v246 = v245(v88.farmMode or ""):sub(1, 4) == "Bot "
                local visible4 = not v246 and battleMenu and battleMenu.Visible

                if visible4 then
                  if now13 == 0 then
                    now13 = os.clock()
                  elseif os.clock() - now13 >= 12 then
                    now13 = os.clock()
                    now11 = os.clock()

                    pcall(function()
                      if not chessBattle then
                        chessBattle = replicatedStorage:FindFirstChild("ChessBattle")
                      end

                      if chessBattle then
                        chessBattle:FireServer("cancel")
                      end
                    end)
                    pcall(function() battleMenu.Visible = false end)

                    task.delay(0.35, findFirstChild11)
                  end
                else
                  local v247 = v246 and 1 or 2

                  if os.clock() - now11 >= v247 then
                    now11 = os.clock()
                    now13 = v246 and 0 or os.clock()
                    list17 = nil
                    v118 = 0
                    findFirstChild11()
                  end
                end
              else
                now13 = 0
              end

              return
            end

            if v88.onlyMyTurn and v239.side ~= color7 then
              if #list9 > 0 then
                f33()
              end

              textLabel28.Text = "#1 Best: opponent turn (" .. tostring(v239.side) .. ")"
              textLabel29.Text = "#2 Second: -"
              v228 = ""
              local v248 = ""
              v229 = v248
              v232 = nil
              return
            end

            local v249 = f44(v239)
            local autoFarm3 = v88.autoFarm and v232 and v232.fen == v249
              and rawget(v239, "result") == nil

            if autoFarm3 then
              local v250 = tonumber(rawget(v239, "ply")) or 0
              local v251 = v235 and tonumber(rawget(v235, "introUntil")) or 0

              if (v251 <= 0 or workspace:GetServerTimeNow() >= v251 + 0.15) and v234
                and type(v234.submit) == "function" and v234.match and not v234.waiting then
                if v250 ~= v230 or os.clock() - now12 >= 1.8 then
                  v230 = v250
                  now12 = os.clock()
                  pcall(v234.submit, v250, v232.m1.a, v232.m1.b, v232.m1.promo)
                end
              end
            end

            if v249 == v228 then
              return
            end

            if v229 == v249 and os.clock() - now10 < 2.5 then
              return
            end

            v229 = v249
            now10 = os.clock()
            count8 = count8 + 1
            local count9 = count8

            if v88.enabled then
              f33()
            end

            textLabel28.Text = "Thinking (Stockfish)..."
            textLabel29.Visible = v88.showSecond

            if v88.showSecond then
              textLabel29.Text = "#2 Second: calculating..."
            end

            local v252 = f45(forkStudy4, v235, color7)
            local v253 = v252 > 90 and 12 or v252 >= 30 and 10 or 8
            local v254 = v252 > 90 and 50 or v252 >= 30 and 30 or 20

            task.spawn(function()
              local now14 = os.clock()
              local ok40 = pcall(function()
                local v255 = f48(v249, v253, v239, v254, v252)
                local showSecond = not v255 or v88.showSecond and not v255.second
                local v256

                if showSecond then
                  if v252 < 30 then
                    v256 = f51(v239, 2, 0.22)
                  else
                    v256 = f51(v239, 3, 0.45)
                  end
                end

                local clamped13 = math.clamp((v88.thinkDelayMs or 0) / 1000, 0, 2.5)
                local v257 = os.clock() - now14

                if v257 < clamped13 then
                  task.wait(clamped13 - v257)
                end

                if count9 ~= count8 then
                  return
                end

                local object2, v258 = getBoard()
                local v259 = not v88.enabled and not v88.autoFarm or not object2 or not v258
                  or f44(v258) ~= v249

                if v259 then
                  v229 = ""
                  return
                end

                v228 = v249
                v229 = ""
                local v260 = 1

                local function getSecond(p98, second)
                  if not second or not second.a or not second.b then
                    return nil
                  end

                  local ok41, moves4 = pcall(matchRules.moves, p98, second.a)

                  if not ok41 or type(moves4) ~= "table" then
                    return nil
                  end

                  local b = second.b

                  if moves4[b] ~= nil then
                    return second
                  end

                  local pos4 = p98.pos and p98.pos[second.a]

                  if pos4 == "wk" and second.a == "e1" then
                    if second.b == "h1" and moves4.g1 ~= nil then
                      second.b = "g1"
                      return second
                    end

                    if second.b == "a1" and moves4.c1 ~= nil then
                      second.b = "c1"
                      return second
                    end
                  elseif pos4 == "bk" and second.a == "e8" then
                    if second.b == "h8" and moves4.g8 ~= nil then
                      second.b = "g8"
                      return second
                    end

                    if second.b == "a8" and moves4.c8 ~= nil then
                      second.b = "c8"
                      return second
                    end
                  end

                  return nil
                end

                local second2 = getSecond(v258, v255)

                if not second2 then
                  if not v256 then
                    v256 = f51(v258, 3, 1.8)
                  end

                  second2 = v256 and v256[1]
                end

                local second3

                if v88.showSecond then
                  second3 = v255 and v255.second and getSecond(v258, v255.second) or nil

                  if not second3 then
                    if not v256 then
                      v256 = f51(v258, 3, 1.8)
                    end

                    local v261 = ipairs

                    for _, v262 in v261(v256 or {}) do
                      if not second2 or v262.a ~= second2.a or v262.b ~= second2.b then
                        second3 = v262
                        break
                      end
                    end
                  end
                end

                f33()

                if second2 then
                  local eval2 = second2.eval and tostring(second2.eval)

                  local text30 = eval2
                  text30 = eval2 or string.format("%.2f", second2.score or 0)

                  local src4 = v255 and v255.src or "AlphaBeta d3"
                  textLabel28.Text = string.format(
                    "#1 Best (%s): %s -> %s (%s)", src4, second2.a, second2.b, text30
                  )

                  if v88.enabled then
                    local findFirstChild12 = object2:FindFirstChild(second2.a)
                    local findFirstChild13 = object2:FindFirstChild(second2.b)

                    makeTextLabel2(
                      findFirstChild12, Color3.fromRGB(45, 255, 115), nil, v260 * 0.75
                    )
                    makeTextLabel2(findFirstChild13, Color3.fromRGB(45, 255, 115), "#1", 1)

                    if v88.showLine then
                      makeFrame3(object2, findFirstChild12, findFirstChild13)
                    end
                  end

                  local v263 = rawget

                  if v263(v258, "result") == nil then
                    v232 = { fen = v249, m1 = second2 }
                  end
                else
                  textLabel28.Text = "#1 Best: no legal moves"
                end

                textLabel29.Visible = v88.showSecond

                if second3 and v88.enabled and v88.showSecond then
                  local text31 = second3.score and string.format("%.2f", second3.score) or "PV2"
                  textLabel29.Text = string.format(
                    "#2 Second: %s -> %s (%s)", second3.a, second3.b, text31
                  )
                  local findFirstChild14 = object2:FindFirstChild(second3.a)
                  local fromRGB = Color3.fromRGB

                  makeTextLabel2(
                    findFirstChild14, fromRGB(255, 215, 45), nil, v260 * 0.65, "WhubChessGlow2"
                  )
                  makeTextLabel2(
                    object2:FindFirstChild(second3.b), Color3.fromRGB(255, 215, 45), "#2",
                    v260 * 0.9, "WhubChessGlow2"
                  )
                elseif v88.showSecond then
                  textLabel29.Text = "#2 Second: -"
                end
              end)

              if not ok40 then
                v229 = ""
              end
            end)
          end)

          if not okTick then
            v229 = ""
          end
        end

        local v264 = flag10 and show and ok36 and type(transferCard) == "table"

        if v264 then
          transferCard.show = show
        end

        f33()
      end)
    elseif v43 then
      re = replicatedStorage:FindFirstChild("RE")
      v97 = nil

      local v265 = pcall
      v265(function()
        local packages = replicatedStorage:FindFirstChild("Packages")

        if packages and packages:FindFirstChild("Remotes") then
          v97 = v12(packages.Remotes)
        end
      end)

      v98 = nil
      v99 = nil
      v100 = nil
      v101 = nil
      v102 = nil
      v103 = nil

      pcall(function() v98 = v12(replicatedStorage.Modules.Shared.Item.ItemRegistry) end)
      pcall(function()
        v99 = v12(replicatedStorage.Modules.Shared.Game.Vehicles.VehicleRequests)
      end)
      pcall(
        function() v100 = v12(replicatedStorage.Modules.Shared.Game.AvatarEditorRequests) end
      )
      pcall(function() v101 = v12(replicatedStorage.Modules.Shared.DB.Emotes.EmotesConfig) end)
      pcall(function() v102 = v12(replicatedStorage.Modules.Client.Emotes.EmotesController) end)
      pcall(function()
        v103 = v12(replicatedStorage.Modules.Client.Vehicles.VehicleController)
      end)

      function findFirstChild5(p99)
        return re and re:FindFirstChild(p99)
      end

      function f41(p100)
        local _, v266, v267 = getCharacter()

        if not v267 or not p100 then
          return false
        end

        if v266 and v266.SeatPart then
          v266.Sit = false
          task.wait(0.05)
        end

        v267.AssemblyLinearVelocity = Vector3.zero
        v267.AssemblyAngularVelocity = Vector3.zero
        v267.CFrame = typeof(p100) == "CFrame" and p100 or CFrame.new(p100)

        return true
      end

      function f42(object3)
        if not object3 then
          return nil
        end

        if object3:IsA("BasePart") then
          return object3
        end

        if object3:IsA("Model") and object3.PrimaryPart then
          return object3.PrimaryPart
        end

        return object3:FindFirstChildWhichIsA("BasePart", true)
      end

      function getPlayers()
        local list20 = {}
        local v268 = {}

        for _, value39 in ipairs(players:GetPlayers()) do
          if value39 ~= localPlayer then
            local name4 = value39.DisplayName ~= value39.Name
                and value39.DisplayName .. " (@" .. value39.Name .. ")"
              or value39.Name
            table.insert(list20, name4)
            v268[name4] = value39
          end
        end

        table.sort(list20)

        if #list20 == 0 then
          list20 = { "No other players" }
        end

        return list20, v268
      end

      local v269

      v104, v269 = getPlayers()
      v105 = v269
      v106 = v104[1]

      function getPlayers2()
        local instance21 = v105[v106]

        if instance21 and instance21.Parent == players then
          return instance21
        end

        for _, value40 in ipairs(players:GetPlayers()) do
          if value40 ~= localPlayer then
            return value40
          end
        end

        return nil
      end

      f26(v72, "Target Player")
      v107 = makeTextButton11(v72, "Select Target", v104, v106, function(p101) v106 = p101 end)

      function f43()
        local v270
        v270, v105 = getPlayers()

        v104 = v270

        if not v105[v106] then
          v106 = v104[1]
        end

        v107.SetOptions(v104, v106)
      end

      makeTextButton13(v72, "Refresh Player List", false, function()
        f43()
        makeFrame("Player list updated")
      end)

      getConnect(players.PlayerAdded:Connect(function() task.delay(0.3, f43) end))
      getConnect(players.PlayerRemoving:Connect(function() task.delay(0.1, f43) end))

      makeTextButton13(v72, "Teleport to Player", true, function()
        local v271 = getPlayers2()
        local humanoidRootPart = v271 and v271.Character
          and v271.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart then
          f41(humanoidRootPart.CFrame * CFrame.new(0, 3, 2))
          makeFrame("Teleported to " .. v271.Name)
        else
          makeFrame("Target character not found")
        end
      end)

      makeTextButton9(v72, "Spectate Target", false, function(bhSpectate)
        v45.bhSpectate = bhSpectate

        if not bhSpectate then
          local _, cameraSubject2 = getCharacter()

          if cameraSubject2 and workspace.CurrentCamera then
            workspace.CurrentCamera.CameraSubject = cameraSubject2
          end
        end
      end)
      makeTextButton9(v72, "Orbit Target", false, function(bhOrbit) v45.bhOrbit = bhOrbit end)
      makeTextButton9(v72, "Headsit Target", false, function(bhHeadsit)
        v45.bhHeadsit = bhHeadsit

        if not bhHeadsit then
          local _, v272 = getCharacter()

          if v272 then
            v272.Sit = false
          end
        end
      end)

      makeTextButton13(v72, "Couch Fling Target", true, function()
        local v273 = getPlayers2()
        local humanoidRootPart2 = v273 and v273.Character
          and v273.Character:FindFirstChild("HumanoidRootPart")
        local instance22, v274, instance23 = getCharacter()

        if not humanoidRootPart2 or not instance22 or not v274 or not instance23 then
          makeFrame("Target not ready")
          return
        end

        local cframe2 = instance23.CFrame
        local v275 = findFirstChild5("1Too1l")

        if v275 then
          pcall(function() v275:InvokeServer("PickingTools", "Couch") end)
        end

        task.wait(0.15)
        local couch = localPlayer.Backpack:FindFirstChild("Couch")
          or instance22:FindFirstChild("Couch")

        if couch and couch.Parent == localPlayer.Backpack then
          v274:EquipTool(couch)
        end

        makeFrame("Couch flinging " .. v273.Name .. "...")
        task.spawn(function()
          local now15 = os.clock()

          while os.clock() - now15 < 1.8 and not v49 and humanoidRootPart2.Parent
            and instance23.Parent do
            instance23.CFrame = humanoidRootPart2.CFrame * CFrame.new(0, -1, 0) * CFrame.Angles(
              math.random() * 6, math.random() * 6, math.random() * 6
            )
            instance23.AssemblyLinearVelocity = Vector3.new(
              math.random(-280, 280), 420, math.random(-280, 280)
            )
            instance23.AssemblyAngularVelocity = Vector3.new(250, 250, 250)

            runService.Heartbeat:Wait()
          end

          if instance23.Parent then
            instance23.AssemblyLinearVelocity = Vector3.zero
            instance23.AssemblyAngularVelocity = Vector3.zero
            f41(cframe2)
          end
        end)
      end)
      cframe = nil
      makeTextButton9(v72, "Touch Fling Target (Loop)", false, function(bhTouchFling)
        v45.bhTouchFling = bhTouchFling
        local _, _, v276 = getCharacter()

        if bhTouchFling then
          cframe = v276 and v276.CFrame
        else
          if v276 then
            v276.AssemblyLinearVelocity = Vector3.zero
            v276.AssemblyAngularVelocity = Vector3.zero

            if cframe then
              f41(cframe)
            end
          end

          cframe = nil
        end
      end)
      f26(v72, "Avatar & Skin Stealer")

      makeTextButton13(v72, "Copy Target Skin (Full)", true, function()
        local v277 = getPlayers2()
        local humanoid = v277 and v277.Character
          and v277.Character:FindFirstChildOfClass("Humanoid")

        if not humanoid or not v97 or not v100 then
          makeFrame("Skin copy unavailable")
          return
        end

        local ok42, result25 = pcall(function() return humanoid:GetAppliedDescription() end)

        if not ok42 or not result25 then
          makeFrame("Failed reading target skin")
          return
        end

        makeFrame("Copying skin from " .. v277.Name .. "...")
        task.spawn(function()
          pcall(function() v97.fireServer(v100.REMOVE_ALL_ASSETS) end)
          task.wait(0.15)
          pcall(function() v97.fireServer(v100.CHANGE_BODY_COLOR, result25.HeadColor) end)

          if result25.Shirt and result25.Shirt > 0 then
            pcall(function() v97.invokeServer(v100.WEAR_SHIRT, result25.Shirt) end)
          end

          if result25.Pants and result25.Pants > 0 then
            pcall(function() v97.invokeServer(v100.WEAR_PANTS, result25.Pants) end)
          end

          local getAccessories = result25:GetAccessories(true)

          for _, value41 in ipairs(getAccessories) do
            if v49 then
              break
            end

            if value41.AssetId and value41.AssetId > 0 then
              pcall(function() v97.invokeServer(v100.WEAR_ASSET, value41.AssetId) end)
              task.wait(0.08)
            end
          end

          makeFrame("Copied " .. v277.Name .. "'s avatar!")
        end)
      end)
      makeTextButton13(v72, "Reset Original Skin", false, function()
        if v97 and v100 then
          pcall(function() v97.fireServer(v100.RESET_CHARACTER_APPEARANCE) end)
          makeFrame("Original avatar restored")
        end
      end)
      makeTextButton13(v72, "Remove All Accessories", false, function()
        if v97 and v100 then
          pcall(function() v97.fireServer(v100.REMOVE_ALL_ASSETS) end)
          makeFrame("Accessories removed")
        end
      end)

      makeTextButton9(v72, "Rainbow Body Color", false, function(bhRainbowBody)
        v45.bhRainbowBody = bhRainbowBody
      end)
      f26(v72, "RP Name, Bio & Jobs")

      makeTextButton14(v72, "RP Name", "Enter RP Name...", "Whub User", "Set", function(p102)
        local v278 = findFirstChild5("1RPNam1eTex1t")

        if v278 and p102 ~= "" then
          v278:FireServer("RolePlayName", p102)
          makeFrame("RP Name updated")
        end
      end)
      makeTextButton14(
        v72, "RP Bio", "Enter RP Bio...", "t.me/WhubRoblox", "Set",
        function(p103)
          local v279 = findFirstChild5("1RPNam1eTex1t")

          if v279 and p103 ~= "" then
            v279:FireServer("RolePlayBio", p103)
            makeFrame("RP Bio updated")
          end
        end
      )

      makeTextButton9(v72, "Rainbow RP Name Color", false, function(bhRainbowName)
        v45.bhRainbowName = bhRainbowName
      end)
      makeTextButton9(v72, "RP Name Glitch / Flex", false, function(bhNameSpam)
        v45.bhNameSpam = bhNameSpam
      end)

      local v280 = {
        "Police", "S.W.A.T.", "Criminal", "Bank", "Hospital", "Agency", "Military", "Mayor",
        "Detective", "Spy", "Club Brooks", "Party DJ", "Pilot", "Fire House", "Teacher",
        "Driver", "Dancer",
      }
      v108 = v280[1]
      makeTextButton11(v72, "Select Job", v280, v108, function(p104) v108 = p104 end)

      makeTextButton13(v72, "Apply Job", true, function()
        if v97 then
          pcall(function() v97.fireServer("GiveJobUIMenu", v108) end)
          makeFrame("Job applied: " .. v108)
        end
      end)
      makeTextButton13(v72, "Quit Current Job", false, function()
        if v97 then
          pcall(function() v97.fireServer("QuitJob", v108) end)
          makeFrame("Job cleared")
        end
      end)

      function findFirstChild6()
        local bannedLots = replicatedStorage:FindFirstChild("BannedLots")

        if bannedLots then
          for _, value42 in ipairs(bannedLots:GetDescendants()) do
            if value42:IsA("BasePart") then
              value42.CanCollide = false
              value42.CanTouch = false
              value42.CanQuery = false
              value42.Transparency = 1
            end
          end
        end

        for _, value43 in ipairs(workspace:GetDescendants()) do
          if value43:IsA("BasePart")
            and (value43.Name:find("BannedBlock")
              or value43.Parent and value43.Parent.Name == "BannedLots") then
            value43.CanCollide = false
            value43.CanTouch = false
            value43.CanQuery = false
            value43.Transparency = 1
          end
        end
      end

      function findFirstChild7()
        local v281 = {}
        local v282 = workspace
        local list21 = {}
        local findFirstChild15 = v282:FindFirstChild("001_Lots")

        if findFirstChild15 then
          for _, value44 in ipairs(findFirstChild15:GetChildren()) do
            if value44.Name ~= "For Sale" then
              local owner = value44:FindFirstChild("Owner")
              local value45 = owner and owner.Value ~= "" and owner.Value ~= "Net"
                  and owner.Value
                or nil

              if value45 then
                local v283 = value45 .. " (" .. value44.Name .. ")"
                table.insert(list21, v283)
                v281[v283] = value44
              end
            end
          end
        end

        table.sort(list21)

        if #list21 == 0 then
          list21 = { "No owned houses" }
        end

        return list21, v281
      end

      local v284

      v109, v284 = findFirstChild7()
      v110 = v284
      v111 = v109[1]
      f26(v69, "House Bypasses")

      makeTextButton9(v69, "Anti-House Ban (Walk Inside)", false, function(bhAntiBan)
        v45.bhAntiBan = bhAntiBan

        if bhAntiBan then
          findFirstChild6()
          makeFrame("House ban blocks bypassed")
        end
      end)
      makeTextButton9(v69, "Noclip All House Doors", false, function(bhDoorNoclip)
        v45.bhDoorNoclip = bhDoorNoclip
        local findFirstChild16 = workspace:FindFirstChild("001_Lots")

        if findFirstChild16 then
          for _, value46 in ipairs(findFirstChild16:GetChildren()) do
            for _, value47 in ipairs(value46:GetDescendants()) do
              if value47:IsA("BasePart") and value47.Name:lower():find("door") then
                value47.CanCollide = not bhDoorNoclip
              end
            end
          end
        end
      end)

      f26(v69, "House Explorer & Safes")
      v112 = makeTextButton11(v69, "Select House", v109, v111, function(p105) v111 = p105 end)

      makeTextButton13(v69, "Refresh Houses List", false, function()
        local v285
        v285, v110 = findFirstChild7()

        v109 = v285

        if not v110[v111] then
          v111 = v109[1]
        end

        v112.SetOptions(v109, v111)
        makeFrame("Houses refreshed")
      end)
      makeTextButton13(v69, "TP to Selected House", true, function()
        local instance24 = v110[v111]

        if not instance24 then
          makeFrame("No owned house selected")
          return
        end

        local houseSpawnPosition = instance24:FindFirstChild("HouseSpawnPosition")
          or instance24:FindFirstChild("Spawn") or f42(instance24)

        if houseSpawnPosition then
          f41(houseSpawnPosition.CFrame * CFrame.new(0, 4, 0))
          makeFrame("Teleported to house")
        end
      end)
      makeTextButton13(v69, "TP to House Safe (001_Safe)", true, function()
        local instance25 = v110[v111]

        if not instance25 then
          makeFrame("No owned house selected")
          return
        end

        local value48

        for _, value49 in ipairs(instance25:GetDescendants()) do
          if value49.Name == "001_Safe" then
            value48 = value49
            break
          end
        end

        local v286 = f42(value48)

        if v286 then
          f41(v286.CFrame * CFrame.new(0, 3, -3))
          makeFrame("Teleported to House Safe!")
        else
          makeFrame("Safe not spawned yet (walk near house first)")
        end
      end)

      makeTextButton9(v69, "Safe & Vault ESP", false, function(bhSafeEsp)
        v45.bhSafeEsp = bhSafeEsp

        if not bhSafeEsp then
          for _, value50 in pairs(live) do
            if value50.hl then
              pcall(function() value50.hl:Destroy() end)
            end

            if value50.bb then
              pcall(function() value50.bb:Destroy() end)
            end
          end

          table.clear(live)
        end
      end)
      f26(v69, "Bank Heist")

      makeTextButton13(v69, "Auto Rob Bank & Vault", true, function()
        local _, _, v287 = getCharacter()

        if not v287 then
          return
        end

        local cframe3 = v287.CFrame
        local bank = workspace:FindFirstChild("Bank")

        if not bank then
          makeFrame("Bank not found")
          return
        end

        makeFrame("Running Bank Heist...")
        task.spawn(function()
          local function f58(object4)
            if not object4 then
              return
            end

            local parent8 = object4.Parent:IsA("BasePart") and object4.Parent
              or f42(object4.Parent)

            if parent8 then
              f41(parent8.CFrame * CFrame.new(0, 3, 2))
              task.wait(0.22)
            end

            if type(fireclickdetector) == "function" then
              pcall(fireclickdetector, object4)
            end
          end

          local findFirstChild17 = bank:FindFirstChild("BankKeyCard", true)
          local clickDetector = findFirstChild17
            and findFirstChild17:FindFirstChildWhichIsA("ClickDetector")

          if clickDetector then
            f58(findFirstChild17:FindFirstChildWhichIsA("ClickDetector"))
          end

          local findFirstChild18 = bank:FindFirstChild("VaultDoorExtra", true)

          if findFirstChild18 then
            local findFirstChildWhichIsA = findFirstChild18:FindFirstChildWhichIsA(
              "ClickDetector", true
            )
            f58(findFirstChildWhichIsA)
          end

          local list22 = {
            "GiantDiamond", "DiamondSmall", "GoldStack1", "GoldStack2", "GoldStack3",
            "GoldStack4", "DuffleBagMoney",
          }

          for _, value51 in ipairs(list22) do
            if v49 then
              break
            end

            for _, value52 in ipairs(bank:GetDescendants()) do
              if value52.Name == value51 then
                local findFirstChildWhichIsA2 = value52:FindFirstChildWhichIsA(
                  "ClickDetector", true
                )

                if findFirstChildWhichIsA2 then
                  f58(findFirstChildWhichIsA2)
                end
              end
            end
          end

          task.wait(0.25)
          f41(cframe3)
          makeFrame("Bank heist cycle finished!")
        end)
      end)
      makeTextButton13(v69, "TP to Diamond Vault", false, function()
        local diamondVault = workspace:FindFirstChild("Bank")
          and workspace.Bank:FindFirstChild("DiamondVault")
        local v288 = f42(diamondVault)

        local cframe4 = v288
        cframe4 = v288 or CFrame.new(-49.7, -48, 207.3)

        f41(type(cframe4) == "userdata" and typeof(cframe4) == "Instance"
            and cframe4.CFrame * CFrame.new(0, 3, 0)
          or cframe4)
        makeFrame("Teleported to Diamond Vault")
      end)

      f26(v69, "My House Controls")

      makeTextButton13(v69, "Lock / Unlock My Doors", false, function()
        local v289 = findFirstChild5("1Player1sHous1e")

        if v289 then
          v289:FireServer("LockDoors")
          makeFrame("Toggled House Doors")
        end
      end)
      makeTextButton13(v69, "Toggle Garage Door", false, function()
        local v290 = findFirstChild5("1Player1sHous1e")

        if v290 then
          v290:FireServer("GarageDoor")
          makeFrame("Toggled Garage")
        end
      end)
      makeTextButton13(v69, "Toggle Pool", false, function()
        local v291 = findFirstChild5("1Player1sHous1e")

        if v291 then
          v291:FireServer("PoolOnOff", true)
          makeFrame("Toggled Pool")
        end
      end)
      makeTextButton13(v69, "Toggle Curtains", false, function()
        local v292 = findFirstChild5("1Player1sHous1e")

        if v292 then
          v292:FireServer("Curtains")
          makeFrame("Toggled Curtains")
        end
      end)

      makeTextButton9(v69, "Rainbow House Color", false, function(bhRainbowHouse)
        v45.bhRainbowHouse = bhRainbowHouse
      end)
      local list23 = {
        "CityCar", "CityHatchback", "2DoorCoupe", "Beetle", "Challenger", "FordGT", "CopLambo",
        "CopChallenger", "CopSUV", "Ambulance", "FireTruck", "Buggy", "Bus", "GolfCart",
        "GoKart", "Bulldozer", "FoodTruck", "FarmTruck",
      }
      local list24 = {}
      local seen2 = {}

      for _, value53 in ipairs(list23) do
        table.insert(list24, value53)
        seen2[value53] = true
      end

      if v98 and v98.GetRegistry and v98.VEHICLES_REGISTRY then
        local ok43, registry = pcall(v98.GetRegistry, v98.VEHICLES_REGISTRY)

        if ok43 and type(registry) == "table" then
          local list25 = {}

          for _, value54 in pairs(registry) do
            local v293 = type(value54) == "table"
            local v294 = v293

            if v293 then
              local vehicleImpl = value54.VehicleImpl
              local v295 = vehicleImpl

              if vehicleImpl then
                local v296 = value54.VehicleImpl.Type == "car"
                local v297 = v296

                if v296 then
                  local v298 = not value54.unlockable and not value54.Gamepass
                    and not value54.gamepassId and not value54.DevProduct
                    and not value54.devProductId
                  v297 = v298
                end

                v295 = v297
              end

              v294 = v295
            end

            if v294 then
              local v299 = tostring
              local v300 = v299(value54.id or "")

              if v300 ~= "" and not seen2[v300] then
                seen2[v300] = true
                table.insert(list25, v300)
              end
            end
          end

          table.sort(list25)

          for _, value55 in ipairs(list25) do
            table.insert(list24, value55)
          end
        end
      end

      v113 = list24[1] or "CityCar"
      f26(v74, "Vehicle Spawner")
      makeTextButton11(
        v74, "Free Cars (" .. tostring(#list24) .. ")", list24, v113,
        function(p106) v113 = p106 end
      )

      makeTextButton13(v74, "Spawn Selected Car", true, function()
        local v301 = findFirstChild5("1Ca1r")

        if v301 then
          if v45.bhNoCarBypass then
            local noCarsRegions = replicatedStorage:FindFirstChild("NoCarsRegions")

            if noCarsRegions then
              for _, value56 in ipairs(noCarsRegions:GetDescendants()) do
                if value56:IsA("BasePart") then
                  value56:Destroy()
                end
              end
            end
          end

          v301:FireServer("PickingCar", v113, "All")
          makeFrame("Spawned " .. v113)
        end
      end)
      makeTextButton13(v74, "Sit In My Car", false, function()
        local vehicles = workspace:FindFirstChild("Vehicles")
        local findFirstChild19 = vehicles and vehicles:FindFirstChild(localPlayer.Name .. "Car")
        local findFirstChildWhichIsA3 = findFirstChild19
          and findFirstChild19:FindFirstChildWhichIsA("VehicleSeat", true)
        local _, v302 = getCharacter()

        if findFirstChildWhichIsA3 and v302 then
          findFirstChildWhichIsA3:Sit(v302)
          makeFrame("Seated in car")
        else
          makeFrame("Spawn your car first")
        end
      end)
      makeTextButton13(v74, "Lock / Unlock My Car", false, function()
        local v303 = findFirstChild5("1Ke1yFa1b")

        if v303 then
          pcall(function() v303:InvokeServer("LockUnlockVehicles") end)
          makeFrame("Toggled Car Lock")
        end
      end)
      makeTextButton13(v74, "Despawn My Car", false, function()
        local v304 = findFirstChild5("1Ca1r")

        if v304 then
          v304:FireServer("DeleteAllVehicles")
          makeFrame("Car despawned")
        end
      end)

      f26(v74, "Steal & World Vehicles")
      makeTextButton13(v74, "Steal Nearest Unlocked Car", true, function()
        local _, v305, v306 = getCharacter()
        local vehicles2 = workspace:FindFirstChild("Vehicles")
        local v307 = not v306 or not v305 or not vehicles2

        if v307 then
          return
        end

        local huge2 = math.huge
        local value57

        for _, value58 in ipairs(vehicles2:GetDescendants()) do
          if value58:IsA("VehicleSeat") and not value58.Occupant then
            local magnitude = (value58.Position - v306.Position).Magnitude

            if magnitude < huge2 then
              huge2 = magnitude
              value57 = value58
            end
          end
        end

        if value57 then
          f41(value57.CFrame * CFrame.new(0, 3, 0))
          task.wait(0.1)
          value57:Sit(v305)
          makeFrame("Stole nearest car!")
        else
          makeFrame("No unlocked vehicle found")
        end
      end)
      makeTextButton9(v74, "Vehicle ESP", false, function(bhVehEsp)
        v45.bhVehEsp = bhVehEsp

        if not bhVehEsp then
          for _, value59 in pairs(live2) do
            if value59.hl then
              pcall(function() value59.hl:Destroy() end)
            end

            if value59.bb then
              pcall(function() value59.bb:Destroy() end)
            end
          end

          table.clear(live2)
        end
      end)
      f26(v74, "Speed & Physics Mods")
      makeTextButton9(v74, "Car Speed Boost (Bypass Cap)", false, function(bhCarSpeedOn)
        v45.bhCarSpeedOn = bhCarSpeedOn
      end)
      makeTextButton10(v74, "Boost Speed", 60, 400, 140, function(bhCarSpeed)
        v45.bhCarSpeed = bhCarSpeed
      end)
      makeTextButton9(v74, "Bypass No-Car Zones", false, function(bhNoCarBypass)
        v45.bhNoCarBypass = bhNoCarBypass

        if bhNoCarBypass then
          local noCarsRegions2 = replicatedStorage:FindFirstChild("NoCarsRegions")

          if noCarsRegions2 then
            for _, value60 in ipairs(noCarsRegions2:GetDescendants()) do
              if value60:IsA("BasePart") then
                value60:Destroy()
              end
            end
          end

          makeFrame("No-Car zones removed locally")
        end
      end)
      makeTextButton13(v74, "Flip / Reposition Car", false, function()
        if v97 and v99 then
          pcall(function() v97.invokeServer(v99.REPOSITION_VEHICLE) end)
        end

        local _, v308 = getCharacter()
        local seatPart = v308 and v308.SeatPart
        local vehicleSeat = seatPart and seatPart:IsA("VehicleSeat")

        if vehicleSeat then
          local assemblyRootPart = seatPart.AssemblyRootPart or seatPart
          assemblyRootPart.CFrame = CFrame.new(assemblyRootPart.Position + Vector3.new(0, 5, 0))
        end
      end)
      f26(v74, "Lights, Siren & Color")
      makeTextButton9(v74, "Rainbow Car Color (While Driving)", false, function(bhRainbowCar)
        v45.bhRainbowCar = bhRainbowCar
      end)

      makeTextButton13(v74, "Toggle Headlights", false, function()
        if v97 and v99 then
          pcall(function() v97.invokeServer(v99.TOGGLE_HEAD_LIGHTS) end)
        end
      end)
      makeTextButton13(v74, "Toggle Hazard Lights", false, function()
        if v97 and v99 then
          pcall(function() v97.invokeServer(v99.TOGGLE_HAZARD_LIGHTS) end)
        end
      end)
      makeTextButton13(v74, "Toggle Emergency Lights", false, function()
        if v97 and v99 then
          pcall(function() v97.invokeServer(v99.TOGGLE_EMERGENCY_LIGHTS) end)
        end
      end)
      makeTextButton13(v74, "Toggle Police Siren", false, function()
        if v97 and v99 then
          pcall(function() v97.invokeServer(v99.TOGGLE_EMERGENCY_SIREN) end)
        end
      end)
      makeTextButton13(v74, "Horn Honk", false, function()
        if v97 and v99 then
          task.spawn(function()
            pcall(function() v97.invokeServer(v99.PLAY_HORN) end)
            task.wait(0.35)
            pcall(function() v97.invokeServer(v99.STOP_HORN) end)
          end)
        end
      end)

      local v309 = {
        "Assault", "GoldenUZI", "AK", "SPAS", "Sniper", "Shotgun", "Glock", "GlockBrown",
        "De50", "Uzi", "Vector", "FAMAS", "Luger", "AA-12", "AUG", "Bomb", "Couch", "Stretcher",
        "Taser", "Cuffs", "Boombox", "CatWand", "Fireworks", "FireX", "Katana", "Ladder",
        "SleepingBag", "Balloon", "Guitar", "ElectricGuitar", "SprayCan", "SwordWood",
      }
      v114 = v309[1]
      f26(v68, "Weapons & Tools Giver")
      makeTextButton11(v68, "Verified Free Tools", v309, v114, function(p107) v114 = p107 end)
      makeTextButton13(v68, "Give Selected Tool", true, function()
        local v310 = findFirstChild5("1Too1l")

        if v310 then
          local ok44, result26 = pcall(function()
            return v310:InvokeServer("PickingTools", v114)
          end)
          makeFrame(ok44 and result26 and "Equipped: " .. v114 or "Unavailable: " .. v114)
        end
      end)
      makeTextButton14(
        v68, "Any Tool Name", "e.g. Flashlight, Guitar...", "", "Give",
        function(p108)
          local v311 = findFirstChild5("1Too1l")

          if v311 and p108 ~= "" then
            local ok45, result27 = pcall(function()
              return v311:InvokeServer("PickingTools", p108)
            end)
            makeFrame(ok45 and result27 and "Given: " .. p108 or "Not unlocked: " .. p108)
          end
        end
      )

      makeTextButton13(v68, "Give All Guns Pack", true, function()
        local v312 = findFirstChild5("1Too1l")

        if not v312 then
          return
        end

        makeFrame("Giving Guns Pack...")
        task.spawn(function()
          for _, value61 in ipairs({
            "Assault", "GoldenUZI", "AK", "SPAS", "Sniper", "Shotgun", "De50", "Glock",
            "Vector",
          }) do
            pcall(function() v312:InvokeServer("PickingTools", value61) end)
            task.wait(0.05)
          end

          makeFrame("Guns Pack equipped!")
        end)
      end)
      makeTextButton13(v68, "Give Troll & RP Pack", false, function()
        local v313 = findFirstChild5("1Too1l")

        if not v313 then
          return
        end

        makeFrame("Giving Troll Pack...")
        task.spawn(function()
          for _, value62 in ipairs({
            "Bomb", "Couch", "Stretcher", "Taser", "Cuffs", "Boombox", "Fireworks", "FireX",
          }) do
            pcall(function() v313:InvokeServer("PickingTools", value62) end)
            task.wait(0.05)
          end

          makeFrame("Troll Pack equipped!")
        end)
      end)
      makeTextButton13(v68, "Detonate Planted Bomb", false, function()
        local v314 = findFirstChild5("1Blo1wBomb1sServe1r")

        if v314 then
          v314:FireServer("Bomb" .. localPlayer.Name)
          makeFrame("Detonated Bomb!")
        end
      end)

      makeTextButton9(v68, "Auto-Detonate Bombs", false, function(bhAutoBomb)
        v45.bhAutoBomb = bhAutoBomb
      end)
      makeTextButton13(v68, "Clear All Tools", false, function()
        local v315 = findFirstChild5("1Clea1rTool1s")

        if v315 then
          v315:FireServer("ClearAllTools")
          makeFrame("Cleared tools")
        end
      end)
      f26(v68, "Emotes (Server-Sided)")
      v115 = {
        "Moonwalk", "The Worm", "Tree Dance", "Fist Pump", "Backflip", "Dance 1", "Dance 2",
        "Dance 3", "Dance 4", "Dance 5", "Cartwheel", "Headspin", "Hands Up", "Lay Down",
      }
      pcall(function()
        if v101 and v101.GetConfig then
          local map4 = v101.GetConfig()
          local list26 = {}

          for _, value63 in pairs(map4) do
            if type(value63) == "table" and value63.Name then
              table.insert(list26, tostring(value63.Name))
            end
          end

          if #list26 > 0 then
            table.sort(list26)
            v115 = list26
          end
        end
      end)
      position5 = table.find(v115, "Moonwalk") and "Moonwalk" or v115[1]
      makeTextButton11(
        v68, "Emote (" .. tostring(#v115) .. ")", v115, position5,
        function(position6) position5 = position6 end
      )

      makeTextButton13(v68, "Play Emote", true, function()
        if v102 and v101 and v101.GetFromName and v102.PlayEmote then
          local v316 = v101.GetFromName(position5)

          if v316 then
            pcall(v102.PlayEmote, v316, false)
            makeFrame("Playing: " .. position5)
          end
        end
      end)
      makeTextButton13(v68, "Stop Emote", false, function()
        if v102 and v102.StopEmote then
          pcall(v102.StopEmote)
        end
      end)

      f26(v68, "World Time & Weather (Client)")
      makeTextButton10(v68, "Time of Day (Hour)", 0, 24, 14, function(p109)
        v45.bhWorldTime = p109
        lighting.ClockTime = p109
      end)
      makeTextButton9(v68, "Lock World Time", false, function(bhLockTime)
        v45.bhLockTime = bhLockTime
      end)
      makeTextButton11(
        v68, "Client Weather", { "Clear", "Rain", "Snow" }, "Clear",
        function(kind4)
          local playerScripts = localPlayer:FindFirstChild("PlayerScripts")
          local weatherScript = playerScripts and playerScripts:FindFirstChild("WeatherScript")
          local rain = weatherScript and weatherScript:FindFirstChild("Rain")
          local v317

          if rain then
            local v318
            v318, v317 = pcall(require, rain)

            if v318 and v317 then
              if kind4 == "Clear" then
                pcall(function() v317:Disable() end)
              elseif kind4 == "Rain" then
                pcall(function()
                  v317:Disable()
                  v317:Enable()
                end)
              elseif kind4 == "Snow" then
                pcall(function()
                  v317:Disable()
                  v317:EnableSnow()
                end)
              end
            end
          end
        end
      )
      f26(v71, "City Locations")
      local list27 = {
        {
          "Spawn / Fountain", Vector3.new(-26.5, 9, 14.5),
          function()
            return workspace:FindFirstChild("Model")
              and workspace.Model:FindFirstChild("001_Fountain")
          end,
        },
        {
          "Bank Lobby", Vector3.new(-19.6, 17, 275),
          function()
            return workspace:FindFirstChild("Bank")
              and workspace.Bank:FindFirstChild("001_Bank")
          end,
        },
        {
          "Bank Vault (Underground)", Vector3.new(0.5, -49, 223.8),
          function()
            return workspace:FindFirstChild("Bank")
              and workspace.Bank:FindFirstChild("001_ElevatorBank")
          end,
        },
        {
          "Diamond Vault", Vector3.new(-49.7, -49, 207.3),
          function()
            return workspace:FindFirstChild("Bank")
              and workspace.Bank:FindFirstChild("DiamondVault")
          end,
        },
        {
          "Police Station", Vector3.new(-113.3, 6, 30),
          function()
            return workspace:FindFirstChild("JobGivers")
              and workspace.JobGivers:FindFirstChild("Police")
          end,
        },
        {
          "S.W.A.T. Base", Vector3.new(-156.9, 5, 27.5),
          function()
            return workspace:FindFirstChild("JobGivers")
              and workspace.JobGivers:FindFirstChild("S.W.A.T.")
          end,
        },
        {
          "Hospital", Vector3.new(-321.8, 3, -7.2),
          function() return workspace:FindFirstChild("POI_Hospital") end,
        },
        {
          "Agency Secret Base", Vector3.new(-383.7, 42, 86.7),
          function()
            return workspace:FindFirstChild("POI_Hospital")
              and workspace.POI_Hospital:FindFirstChild("Secrets")
              and workspace.POI_Hospital.Secrets:FindFirstChild("Secret_Floor")
          end,
        },
        {
          "Club Brooks", Vector3.new(-71.3, 36, -108.8),
          function() return workspace:FindFirstChild("POI_ClubBrooks") end,
        },
        {
          "Daycare", Vector3.new(-176.2, 7, 128.5),
          function()
            return workspace:FindFirstChild("JobGivers")
              and workspace.JobGivers:FindFirstChild("Day Care")
          end,
        },
        {
          "School Bus Stop", Vector3.new(-223.2, 11, 329.2),
          function()
            return workspace:FindFirstChild("AdTimeSpent")
              and workspace.AdTimeSpent:FindFirstChild("SchoolBusStopFront")
          end,
        },
        {
          "Grocery Store", Vector3.new(-27.9, 4, -191.4),
          function()
            return workspace:FindFirstChild("JobGivers")
              and workspace.JobGivers:FindFirstChild("Grocery Store")
          end,
        },
        {
          "Fire Station", Vector3.new(-447.5, 4, -108.9),
          function()
            return workspace:FindFirstChild("JobGivers")
              and workspace.JobGivers:FindFirstChild("Fire House")
          end,
        },
        {
          "Church", Vector3.new(-45.8, 39, -184.8),
          function()
            return workspace:FindFirstChild("JobGivers")
              and workspace.JobGivers:FindFirstChild("Church")
          end,
        },
        {
          "Cemetery", Vector3.new(-472, 4, 80.9),
          function()
            return workspace:FindFirstChild("Model")
              and workspace.Model:FindFirstChild("Cemetery")
          end,
        },
        {
          "Yacht", Vector3.new(69.2, 4, -1622.1),
          function()
            return workspace:FindFirstChild("VehicleContextualUpsellSpawners")
              and workspace.VehicleContextualUpsellSpawners
                :FindFirstChild("Yacht_UpsellSpawner")
          end,
        },
        { "Airport / Plane", Vector3.new(499.9, -26, 284.4), nil },
        { "Hospital Helipad", Vector3.new(-310.3, 105, 58.5), nil },
        {
          "Winter 2026 Festival", Vector3.new(255.2, 22, -97.2),
          function()
            return workspace:FindFirstChild("Winter2026")
              and workspace.Winter2026:FindFirstChild("POI")
          end,
        },
        {
          "New Year 2027", Vector3.new(369.8, 15, -311.4),
          function() return workspace:FindFirstChild("NewYear2027") end,
        },
      }

      for _, value64 in ipairs(list27) do
        makeTextButton13(v71, "TP: " .. value64[1], false, function()
          local v319 = value64[2]

          if value64[3] then
            local ok46, result28 = pcall(value64[3])
            local v320 = ok46 and f42(result28)

            if v320 and v320.Position.Magnitude > 1 then
              v319 = v320.Position + Vector3.new(0, 4, 0)
            end
          end

          f41(v319)
          makeFrame("Teleported: " .. value64[1])
        end)
      end

      task.spawn(function()
        local v321 = 0
        local v322 = 1
        local v323 = { "[WHUB]", "SYSTEM", "ADMIN", "WHUB V2" }
        local total = 0
        local v324 = 0
        local v325 = 0
        local v326 = 0

        while not v49 and f1() do
          local now16 = os.clock()
          local _, v327, v328 = getCharacter()
          local v329 = getPlayers2()
          local v330 = v329

          if v329 then
            local humanoidRootPart3 = v329.Character
              and v329.Character:FindFirstChild("HumanoidRootPart")
            v330 = humanoidRootPart3
          end

          local cameraSubject3 = v329

          if v329 then
            local humanoid2 = v329.Character
              and v329.Character:FindFirstChildOfClass("Humanoid")
            cameraSubject3 = humanoid2
          end

          if v45.bhSpectate and cameraSubject3 and workspace.CurrentCamera then
            workspace.CurrentCamera.CameraSubject = cameraSubject3
          end

          if v45.bhOrbit and v328 and v330 then
            total = total + 0.08
            v328.CFrame = CFrame.new(v330.Position
              + Vector3.new(math.cos(total) * 6, 1.5, math.sin(total) * 6), v330.Position)
          end

          local bhHeadsit2 = v45.bhHeadsit and v328 and v327 and v330

          if bhHeadsit2 then
            v327.Sit = true
            v328.AssemblyLinearVelocity = Vector3.zero
            v328.CFrame = v330.CFrame * CFrame.new(0, 2.8, 0.2)
          end

          if v45.bhTouchFling and v328 and v330 then
            v328.CFrame = v330.CFrame
            v328.AssemblyLinearVelocity = Vector3.new(
              math.random(-260, 260), 380, math.random(-260, 260)
            )
            v328.AssemblyAngularVelocity = Vector3.new(250, 250, 250)
          end

          local bhCarSpeedOn2 = v45.bhCarSpeedOn
          local v331 = bhCarSpeedOn2

          if bhCarSpeedOn2 then
            local v332 = v327

            if v327 then
              local vehicleSeat2 = v327.SeatPart and v327.SeatPart:IsA("VehicleSeat")
              v332 = vehicleSeat2
            end

            v331 = v332
          end

          if v331 then
            local seatPart2 = v327.SeatPart
            local assemblyRootPart2 = seatPart2.AssemblyRootPart or seatPart2
            local throttleFloat = seatPart2.ThrottleFloat

            if math.abs(throttleFloat) > 0.05 then
              local v333 = assemblyRootPart2.CFrame.LookVector * (throttleFloat > 0 and 1 or -1)
              local assemblyLinearVelocity = assemblyRootPart2.AssemblyLinearVelocity
              local bhCarSpeed2 = v45.bhCarSpeed

              assemblyRootPart2.AssemblyLinearVelocity = Vector3.new(
                v333.X * bhCarSpeed2, assemblyLinearVelocity.Y, v333.Z * bhCarSpeed2
              )
            end
          end

          if v45.bhLockTime then
            lighting.ClockTime = v45.bhWorldTime
          end

          if now16 - v324 >= 1.2 then
            v324 = now16

            if v45.bhAntiBan then
              pcall(findFirstChild6)
            end

            if v45.bhAutoBomb then
              local v334 = findFirstChild5("1Blo1wBomb1sServe1r")

              if v334 then
                pcall(function() v334:FireServer("Bomb" .. localPlayer.Name) end)
              end
            end
          end

          if now16 - v325 >= 0.35 then
            v325 = now16
            v321 = (v321 + 0.07) % 1
            local color8 = Color3.fromHSV(v321, 0.9, 1)

            if v45.bhRainbowName then
              local v335 = findFirstChild5("1RPNam1eColo1r")

              if v335 then
                pcall(function() v335:FireServer("PickingRPNameColor", color8) end)
              end
            end

            if v45.bhNameSpam then
              local v336 = findFirstChild5("1RPNam1eTex1t")
              v322 = v322 % #v323 + 1

              if v336 then
                pcall(function() v336:FireServer("RolePlayName", v323[v322]) end)
              end
            end

            if v45.bhRainbowBody and v97 and v100 then
              pcall(function() v97.fireServer(v100.CHANGE_BODY_COLOR, color8) end)
            end

            if v45.bhRainbowHouse then
              local v337 = findFirstChild5("1Player1sHous1e")

              if v337 then
                pcall(function() v337:FireServer("ColorPickHouse", color8) end)
              end
            end

            local bhRainbowCar2 = v45.bhRainbowCar
            local v338 = bhRainbowCar2

            if bhRainbowCar2 then
              local getCurrentDrivingVehicleUuid = v97 and v99 and v103
                and v103.GetCurrentDrivingVehicleUuid
              v338 = getCurrentDrivingVehicleUuid
            end

            if v338 then
              local ok47, currentDrivingVehicleUuid = pcall(v103.GetCurrentDrivingVehicleUuid)

              if ok47 and currentDrivingVehicleUuid then
                pcall(function()
                  v97.invokeServer(v99.SET_COLOR, currentDrivingVehicleUuid, color8)
                end)
              end
            end
          end

          if now16 - v326 >= 0.8 then
            v326 = now16

            if v45.bhSafeEsp then
              local findFirstChild20 = workspace:FindFirstChild("001_Lots")

              if findFirstChild20 then
                for _, value65 in ipairs(findFirstChild20:GetChildren()) do
                  if value65.Name ~= "For Sale" then
                    local owner2 = value65:FindFirstChild("Owner")
                    local findFirstChild21 = value65:FindFirstChild("001_Safe", true)

                    if findFirstChild21 and not live[findFirstChild21] then
                      local parent9 = f42(findFirstChild21)

                      if parent9 then
                        local highlight = Instance.new("Highlight")
                        highlight.FillColor = Color3.fromRGB(65, 255, 130)
                        highlight.OutlineColor = Color3.fromRGB(65, 255, 130)
                        highlight.FillTransparency = 0.55
                        highlight.Parent = findFirstChild21

                        local billboardGui = Instance.new("BillboardGui")
                        billboardGui.Size = UDim2.fromOffset(160, 28)
                        billboardGui.StudsOffset = Vector3.new(0, 3, 0)
                        billboardGui.AlwaysOnTop = true
                        billboardGui.Parent = parent9

                        local textLabel31 = makeTextLabel(
                          billboardGui, (owner2 and owner2.Value or "House") .. " Safe",
                          UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1), Enum.FontWeight.Bold,
                          11, Color3.fromRGB(65, 255, 130), Enum.TextXAlignment.Center, true
                        )
                        textLabel31:SetAttribute("WhubKeepColor", true)

                        live[findFirstChild21] = { hl = highlight, bb = billboardGui }
                      end
                    end
                  end
                end
              end

              for key18, value66 in pairs(live) do
                if not key18 or not key18.Parent then
                  if value66.hl then
                    pcall(function() value66.hl:Destroy() end)
                  end

                  if value66.bb then
                    pcall(function() value66.bb:Destroy() end)
                  end

                  live[key18] = nil
                end
              end
            end

            if v45.bhVehEsp then
              local vehicles3 = workspace:FindFirstChild("Vehicles")

              if vehicles3 then
                for _, value67 in ipairs(vehicles3:GetChildren()) do
                  if value67:IsA("Model") and not live2[value67] then
                    local parent10 = f42(value67)

                    if parent10 then
                      local highlight2 = Instance.new("Highlight")
                      highlight2.FillColor = Color3.fromRGB(115, 200, 255)
                      highlight2.OutlineColor = Color3.fromRGB(115, 200, 255)
                      highlight2.FillTransparency = 0.72
                      highlight2.Parent = value67

                      local billboardGui2 = Instance.new("BillboardGui")
                      billboardGui2.Size = UDim2.fromOffset(150, 24)
                      billboardGui2.StudsOffset = Vector3.new(0, 4, 0)
                      billboardGui2.AlwaysOnTop = true
                      billboardGui2.Parent = parent10

                      local gsub10 = tostring(value67.Name):gsub("%-.*", "")

                      local textLabel32 = makeTextLabel(
                        billboardGui2, gsub10, UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1),
                        Enum.FontWeight.Bold, 10, Color3.fromRGB(150, 220, 255),
                        Enum.TextXAlignment.Center, true
                      )
                      textLabel32:SetAttribute("WhubKeepColor", true)

                      live2[value67] = { hl = highlight2, bb = billboardGui2 }
                    end
                  end
                end
              end

              for key19, value68 in pairs(live2) do
                if not key19 or not key19.Parent then
                  if value68.hl then
                    pcall(function() value68.hl:Destroy() end)
                  end

                  if value68.bb then
                    pcall(function() value68.bb:Destroy() end)
                  end

                  live2[key19] = nil
                end
              end
            end
          end

          task.wait(0.05)
        end
      end)
    elseif v44 then
      v89 = {
        autoFarm = false,
        instantPacket = true,
        ownBlocksOnly = true,
        farmDelayMs = 60,
        autoCollect = false,
        autoUpgrade = false,
        autoWake = false,
        autoQuests = false,
        autoPowers = false,
        autoCrates = false,
        autoEquipBest = false,
        crateTargets = {
          common = true,
          uncommon = true,
          rare = true,
          epic = true,
          legendary = true,
          mythical = true,
          pandora = true,
        },
        instantPrompts = false,
      }
      v90 = { loaded = false }

      function f34()
        if v90.loaded then
          return true
        end

        return pcall(function()
          local waitForChild2 = replicatedStorage:WaitForChild("Source", 5)

          if not waitForChild2 then
            return
          end

          local blockSpawningClient = waitForChild2.client.gameplay.handlers.blockSpawningClient

          v90.BlockMapClient = v12(blockSpawningClient.blockMapClient)
          v90.BlockNetworkerClient = v12(blockSpawningClient.blockNetworkerClient)
          v90.BlockCoinsClient = v12(blockSpawningClient.blockPickUpAnimations.blockCoinsClient)
          v90.Charm = v12(waitForChild2.shared.utils.core.Charm)
          v90.UpgradeConfig = v12(waitForChild2.shared.configs.upgradeConfig)
          v90.UpgradeConstants = v12(
            waitForChild2.shared.configs.upgradeConfig.upgradeConstants
          )
          v90.UpgradeRequirements = v12(waitForChild2
            .shared.configs.upgradeConfig.upgradeRequirements)
          v90.UpgradeTreeStore = v12(waitForChild2
            .client.ui.menus.Upgrade.upgradeTree.upgradeTreeStore)
          v90.UpgradeTreeNetworker = v12(waitForChild2
            .client.ui.menus.Upgrade.upgradeTreeNetworker)
          v90.TransactionHelper = v12(waitForChild2.shared.helpers.core.transactionHelper)
          v90.CurrencyClient = v12(waitForChild2.client.handlers.currencyClient)
          v90.StatisticsClient = v12(waitForChild2.client.handlers.core.statisticsClient)
          v90.PassHelper = v12(waitForChild2.shared.helpers.passHelper)

          local workerHandlerClient = waitForChild2.client.gameplay.handlers
            :FindFirstChild("workerHandlerClient")

          if workerHandlerClient and workerHandlerClient:FindFirstChild("workerSleepClient") then
            v90.WorkerSleepClient = v12(workerHandlerClient.workerSleepClient)
            v90.WorkerSleepNet = v12(workerHandlerClient
              .workerSleepClient.workerSleepNetworkerClient)
          end

          if workerHandlerClient and workerHandlerClient:FindFirstChild("workerNetworkerClient") then
            v90.WorkerNetworkerClient = v12(workerHandlerClient.workerNetworkerClient)
          end

          v90.QuestClient = v12(waitForChild2.client.handlers.questClient)
          v90.QuestConfigs = v12(waitForChild2.shared.configs.questConfigs)
          v90.PowerClient = v12(waitForChild2.client.handlers.powerClient)

          local crateHandlerClient = waitForChild2.client.gameplay.handlers
            :FindFirstChild("crateHandlerClient")

          if crateHandlerClient then
            v90.CrateHandlerClient = v12(crateHandlerClient)
          end

          v90.loaded = true
        end) and v90.loaded
      end

      v91 = false
      owns = nil

      function f35(p110)
        if not f34() then
          return
        end

        pcall(function()
          if p110 and not v91 and type(v90.PassHelper) == "table"
            and type(v90.PassHelper.owns) == "function" then
            owns = v90.PassHelper.owns

            function v90.PassHelper.owns(p111, p112, ...)
              if v89.autoCollect and p112 == "magnet" and (p111 == nil or p111 == localPlayer) then
                return true
              end

              return owns(p111, p112, ...)
            end

            v91 = true
          end

          if v90.StatisticsClient and type(v90.StatisticsClient.getStatistics) == "function" then
            local statistics = v90.StatisticsClient.getStatistics()

            if statistics and statistics.pickupRadius then
              statistics.pickupRadius.value = p110 and 999999
                or statistics.pickupRadius._origVal or 1

              if p110 and not statistics.pickupRadius._origVal then
                statistics.pickupRadius._origVal = 1
              end
            end
          end
        end)
      end

      list10 = {}
      v92 = false

      function connect6()
        if v92 or not f34() then
          return
        end

        if v90.BlockNetworkerClient and v90.BlockNetworkerClient.dropSignal then
          v92 = true
          getConnect(v90.BlockNetworkerClient.dropSignal:Connect(function(p113)
            if not v89.autoCollect or v49 then
              return
            end

            if p113 and p113.drops then
              for _, value69 in ipairs(p113.drops) do
                if value69 and value69.uid then
                  table.insert(list10, value69.uid)
                end
              end
            end
          end))
        end
      end

      function f36(p114)
        local total2 = 0
        local total3 = 0

        if p114 and p114.payment then
          if p114.payment.currency then
            for _, value70 in ipairs(p114.payment.currency) do
              total2 = total2 + (tonumber(value70.amount) or 0)
            end
          end

          if p114.payment.block then
            for _, value71 in ipairs(p114.payment.block) do
              total3 = total3 + (tonumber(value71.amount) or 0) * 0.001
            end
          end
        end

        return total2, total3
      end

      function f37()
        if not f34() then
          return {}, nil
        end

        local v339 = v90.Charm.peek(v90.UpgradeTreeStore.getUnlocked) or {}
        local list28 = {}

        for key20, value72 in pairs(v90.UpgradeConfig) do
          if key20 ~= "flat" and type(value72) == "table" then
            local v340 = v90.UpgradeConstants.treeOpeners[key20]

            if not v340 or v339[v340.node_id] then
              for key21, value73 in pairs(value72) do
                if not v339[key21] and v90.UpgradeRequirements.canPurchase(value73, v339) then
                  local ok48, result29 = pcall(function()
                    return not value73.payment
                      or v90.TransactionHelper.hasEnough(value73.payment)
                  end)

                  if ok48 and result29 then
                    local cost, v341 = f36(value73)
                    table.insert(list28, {
                      id = key21,
                      name = value73.name or key21,
                      cost = cost,
                      weight = cost + v341,
                    })
                  end
                end
              end
            end
          end
        end

        table.sort(list28, function(p115, p116)
          if p115.weight ~= p116.weight then
            return p115.weight < p116.weight
          end

          return p115.id < p116.id
        end)
        return list28, v339
      end

      function f38()
        local v342 = f37()

        if #v342 == 0 then
          return false, nil
        end

        local v343 = v342[1]
        pcall(function() v90.UpgradeTreeNetworker.networker:fire("purchaseNode", v343.id) end)
        return true, v343
      end

      f26(v67, "Block Farm & Money Magnet")
      v67.Order = v67.Order + 1

      local frame52 = Instance.new("Frame")
      frame52.Size = UDim2.new(1, 0, 0, 52)
      frame52.BackgroundColor3 = textLabel.Card
      frame52.BorderSizePixel = 0
      frame52.LayoutOrder = v67.Order
      frame52.Parent = v67.Page

      getUiCorner(frame52, 8, textLabel.Line, 0.25)
      local udim19 = UDim2.fromOffset(12, 8)
      local udim20 = UDim2.new(1, -24, 0, 12)
      local fontWeight6 = Enum.FontWeight
      local textLabel33 = textLabel

      makeTextLabel(
        frame52, "BLOCK MAYHEM STATUS", udim19, udim20, fontWeight6.Bold, 10, textLabel33.Muted,
        nil, true
      )
      v93 = makeTextLabel(
        frame52, "Ready • Click toggles below to farm", UDim2.fromOffset(12, 24),
        UDim2.new(1, -24, 0, 18), Enum.FontWeight.SemiBold, 12, textLabel.Ok
      )

      makeTextButton9(v67, "Auto Farm Blocks", false, function(autoFarm4)
        v89.autoFarm = autoFarm4
      end)
      makeTextButton9(v67, "Fast Packet Farm (No Lag)", true, function(instantPacket)
        v89.instantPacket = instantPacket
      end)

      makeTextButton10(v67, "Farm Delay (ms)", 20, 400, 60, function(farmDelayMs)
        v89.farmDelayMs = farmDelayMs
      end)
      makeTextButton9(v67, "Auto Collect Money (Infinite Range)", false, function(autoCollect)
        v89.autoCollect = autoCollect

        if autoCollect then
          connect6()
          f35(true)
        else
          f35(false)
        end
      end)
      f26(v67, "Auto Upgrade (Cheapest First)")
      makeTextButton9(v67, "Auto Buy Cheapest Upgrade", false, function(autoUpgrade)
        v89.autoUpgrade = autoUpgrade
      end)
      makeTextButton13(v67, "Buy Cheapest Upgrade Now", true, function()
        local v344, v345 = f38()

        if v344 and v345 then
          makeFrame(string.format("Bought: %s (%s)", v345.name, tostring(v345.cost)))
        else
          makeFrame("No affordable upgrades available", true)
        end
      end)
      f26(v67, "Extra Automation")

      makeTextButton9(v67, "Auto Wake Sleeping Workers", false, function(autoWake)
        v89.autoWake = autoWake
      end)
      makeTextButton9(v67, "Auto Equip Best Workers", false, function(autoEquipBest)
        v89.autoEquipBest = autoEquipBest
      end)

      makeTextButton13(v67, "Equip Best Workers Now", false, function()
        if not f34() or not v90.WorkerNetworkerClient then
          makeFrame("Workers module not ready", true)
          return
        end

        pcall(function() v90.WorkerNetworkerClient.networker:fire("equipBest") end)
        makeFrame("Equipped best workers")
      end)

      makeTextButton9(v67, "Quest Auto Claim", false, function(autoQuests)
        v89.autoQuests = autoQuests
      end)
      makeTextButton9(v67, "Powers Auto Summon", false, function(autoPowers)
        v89.autoPowers = autoPowers
      end)

      makeTextButton13(v67, "Summon Ready Powers Now", false, function()
        if not f34() or not v90.PowerClient then
          makeFrame("Powers module not ready", true)
          return
        end

        local count10 = 0
        pcall(function()
          local map5 = v90.Charm.peek(v90.PowerClient.getOwned)

          if type(map5) == "table" then
            for key22, value74 in pairs(map5) do
              if value74 and v90.PowerClient.getState(key22) == "ready" then
                local v346 = v90.PowerClient.use(key22)

                if v346 ~= false then
                  count10 = count10 + 1
                end
              end
            end
          end
        end)
        makeFrame(count10 > 0 and "Summoned " .. tostring(count10) .. " ready power(s)"
          or "No ready powers to summon")
      end)
      makeTextButton9(v67, "Auto Buy & Claim Crates", false, function(autoCrates)
        v89.autoCrates = autoCrates
      end)
      list11 = {
        { id = "common", label = "Common" }, { id = "uncommon", label = "Uncommon" },
        { id = "rare", label = "Rare" }, { id = "epic", label = "Epic" },
        { id = "legendary", label = "Legendary" }, { id = "mythical", label = "Mythical" },
        { id = "pandora", label = "Pandora" },
      }
      v67.Order = v67.Order + 1

      frame49 = Instance.new("Frame")
      frame49.Size = UDim2.new(1, 0, 0, 38)
      frame49.BackgroundColor3 = textLabel.Card
      frame49.ClipsDescendants = true
      frame49.BorderSizePixel = 0
      frame49.LayoutOrder = v67.Order
      frame49.Parent = v67.Page

      getUiCorner(frame49, 8, textLabel.Line, 0.25)
      v94 = false

      local textButton18 = Instance.new("TextButton")
      textButton18.Size = UDim2.new(1, 0, 0, 38)
      textButton18.BackgroundTransparency = 1
      textButton18.Text = ""
      textButton18.AutoButtonColor = false
      textButton18.Parent = frame49

      makeTextLabel(
        textButton18, "Target Crates", UDim2.fromOffset(12, 0), UDim2.new(0.5, 0, 1, 0),
        Enum.FontWeight.SemiBold, 13, textLabel.Text
      )
      v95 = makeTextLabel(
        textButton18, "7 / 7 selected  v", UDim2.new(0.5, 0, 0, 0), UDim2.new(0.5, -12, 1, 0),
        Enum.FontWeight.Medium, 11, textLabel.SubText, Enum.TextXAlignment.Right
      )

      local frame53 = Instance.new("Frame")
      frame53.Position = UDim2.fromOffset(10, 42)
      frame53.Size = UDim2.new(1, -20, 0, 118)
      frame53.BackgroundTransparency = 1
      frame53.Parent = frame49

      local instance26 = Instance.new("UIGridLayout", frame53)
      instance26.CellSize = UDim2.new(0.5, -4, 0, 26)
      instance26.CellPadding = UDim2.fromOffset(8, 6)
      instance26.SortOrder = Enum.SortOrder.LayoutOrder

      v96 = {}

      function f39()
        local count11 = 0

        for _, value75 in ipairs(list11) do
          local v347 = v89.crateTargets[value75.id] == true

          if v347 then
            count11 = count11 + 1
          end

          local textLabel34 = v96[value75.id]

          if textLabel34 then
            textLabel34.BackgroundColor3 = v347 and textLabel.Chrome or textLabel.Elem
            textLabel34.TextColor3 = v347 and textLabel.Black or textLabel.SubText
            textLabel34.Text = (v347 and "✓ " or "") .. value75.label
          end
        end

        local v348 = v95
        local format = string.format
        local count12 = #list11
        v348.Text = format("%d / %d selected  %s", count11, count12, v94 and "^" or "v")
      end

      for index2, value76 in ipairs(list11) do
        local textButton19 = Instance.new("TextButton")
        textButton19.BackgroundColor3 = textLabel.Chrome
        textButton19.Text = "✓ " .. value76.label
        textButton19.TextColor3 = textLabel.Black
        textButton19.AutoButtonColor = false
        textButton19.LayoutOrder = index2

        f8(textButton19, Enum.FontWeight.SemiBold, 11)
        textButton19.Parent = frame53
        Instance.new("UICorner", textButton19).CornerRadius = UDim.new(0, 6)
        v96[value76.id] = textButton19

        local function f59(p117)
          v89.crateTargets[value76.id] = p117 == true
          f39()
        end

        textButton19.MouseButton1Click:Connect(function()
          f59(not v89.crateTargets[value76.id])
        end)
        f27(
          "Main::Crate_" .. value76.id,
          function() return v89.crateTargets[value76.id] == true end, f59
        )
      end

      local textButton20 = Instance.new("TextButton")
      textButton20.BackgroundColor3 = textLabel.Elem
      textButton20.Text = "Toggle All / None"
      textButton20.TextColor3 = textLabel.Text
      textButton20.AutoButtonColor = false
      textButton20.LayoutOrder = #list11 + 1

      f8(textButton20, Enum.FontWeight.Bold, 10)
      textButton20.Parent = frame53
      Instance.new("UICorner", textButton20).CornerRadius = UDim.new(0, 6)
      textButton20.MouseButton1Click:Connect(function()
        local flag12 = false

        for _, value77 in ipairs(list11) do
          if v89.crateTargets[value77.id] then
            flag12 = true
            break
          end
        end

        local v349 = not flag12

        for _, value78 in ipairs(list11) do
          v89.crateTargets[value78.id] = v349
        end

        f39()
      end)
      textButton18.MouseButton1Click:Connect(function()
        v94 = not v94
        f39()
        tweenService:Create(frame49, TweenInfo.new(
          0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
        ), { Size = UDim2.new(1, 0, 0, v94 and 168 or 38) }):Play()
      end)
      f39()
      makeTextButton9(v67, "Instant ProximityPrompts (No Hold)", false, function(instantPrompts)
        v89.instantPrompts = instantPrompts

        if instantPrompts then
          for _, value79 in ipairs(workspace:GetDescendants()) do
            if value79:IsA("ProximityPrompt") then
              pcall(function() value79.HoldDuration = 0 end)
            end
          end
        end
      end)
      f26(v67, "Map Teleports")

      function f40(instance27)
        local _, _, v350 = getCharacter()

        if not v350 or not instance27 then
          return false
        end

        local cframe5 = instance27:IsA("BasePart") and instance27.CFrame
          or instance27:IsA("Model") and instance27:GetPivot()

        if cframe5 then
          v350.AssemblyLinearVelocity = Vector3.zero
          v350.CFrame = cframe5 + Vector3.new(0, 4, 0)
          return true
        end

        return false
      end

      makeTextButton13(v67, "Teleport: Spawn", false, function()
        local playerSpawn = workspace:FindFirstChild("Spawns")
          and workspace.Spawns:FindFirstChild("PlayerSpawn")

        if not f40(playerSpawn) then
          makeFrame("Spawn not found", true)
        end
      end)
      makeTextButton13(v67, "Teleport: Shopkeeper & Crates", false, function()
        local default = workspace:FindFirstChild("Map")
          and workspace.Map:FindFirstChild("Default")
        local shopkeeper = default
          and (default:FindFirstChild("Shopkeeper") or default:FindFirstChild("MainIsland"))

        if not f40(shopkeeper) then
          makeFrame("Shopkeeper not found", true)
        end
      end)
      makeTextButton13(v67, "Teleport: King NPC", false, function()
        local king = workspace:FindFirstChild("King")

        if not f40(king) then
          makeFrame("King not found", true)
        end
      end)
      makeTextButton13(v67, "Teleport: Countryside / Windmill", false, function()
        local default2 = workspace:FindFirstChild("Map")
          and workspace.Map:FindFirstChild("Default")
        local countryside = default2 and default2:FindFirstChild("Countryside")
        local windmillFarm = countryside
          and (countryside:FindFirstChild("Windmill Farm") or countryside)

        if not f40(windmillFarm) then
          makeFrame("Countryside not found", true)
        end
      end)

      task.spawn(function()
        while not v49 do
          if v89.autoFarm and f34() then
            local _, _, v351 = getCharacter()
            local blockMapClient = v90.BlockMapClient
            local blockNetworkerClient = v90.BlockNetworkerClient

            if blockMapClient and blockMapClient.active_blocks then
              for key23, value80 in pairs(blockMapClient.active_blocks) do
                if not v89.autoFarm or v49 then
                  break
                end

                if value80 and value80.shown and not value80.pickedUp and not value80.dead
                  and not value80.locked then
                  if not v89.ownBlocksOnly or not value80.user
                    or value80.user == localPlayer.UserId then
                    if v89.instantPacket and blockNetworkerClient
                      and blockNetworkerClient.networker then
                      pcall(function()
                        blockNetworkerClient.networker:fire(
                          "playerBlockPickedUp", value80.uid or key23
                        )
                        value80:Destroy(false)
                      end)
                    elseif v351 then
                      pcall(function() value80:requestBlockPickUp(v351) end)
                    end
                  end
                end
              end
            end
          end

          task.wait(math.max(0.02, (v89.farmDelayMs or 60) / 1000))
        end
      end)
      task.spawn(function()
        while not v49 do
          if v89.autoCollect and f34() then
            connect6()
            f35(true)

            if #list10 > 0 and v90.BlockNetworkerClient then
              local v352 = {}

              for i11 = 1, math.min(#list10, 450) do
                v352[i11] = table.remove(list10, 1)
              end

              pcall(function() v90.BlockNetworkerClient.networker:fire("collectDrops", v352) end)
            end
          end

          task.wait(0.12)
        end
      end)

      now3 = 0
      task.spawn(function()
        while not v49 do
          if f34() then
            local workerNetworkerClient = v89.autoEquipBest and v90.WorkerNetworkerClient
              and os.clock() - now3 >= 2

            if workerNetworkerClient then
              now3 = os.clock()
              pcall(function() v90.WorkerNetworkerClient.networker:fire("equipBest") end)
            end

            local v353 = f37()
            local v354 = 0

            pcall(function()
              if v90.CurrencyClient and v90.CurrencyClient.atoms
                and v90.CurrencyClient.atoms.money then
                v354 = tonumber(v90.Charm.peek(v90.CurrencyClient.atoms.money)) or 0
              end
            end)
            local text32 = #v353 > 0
                and string.format("%s ($%s)", v353[1].name, tostring(v353[1].cost))
              or "None affordable"
            v93.Text = string.format(
              "$%s • Avail: %d • Next: %s", tostring(math.floor(v354)), #v353, text32
            )

            if v89.autoUpgrade and #v353 > 0 then
              f38()
            end

            if v89.autoWake and v90.WorkerSleepClient and v90.WorkerSleepNet then
              pcall(function()
                local map6 = v90.Charm.peek(v90.WorkerSleepClient.getNaps)

                if type(map6) == "table" then
                  for key24, value81 in pairs(map6) do
                    if value81 then
                      v90.WorkerSleepNet.networker:fire("wake", key24)
                    end
                  end
                end
              end)
            end

            if v89.autoQuests and v90.QuestClient then
              pcall(function()
                local map7 = v90.Charm.peek(v90.QuestClient.getQuests)

                if type(map7) == "table" then
                  for key25 in pairs(map7) do
                    if v90.QuestClient.getState(key25) == "claimable" then
                      v90.QuestClient.claim(key25)
                    end
                  end
                end
              end)
            end

            if v89.autoPowers and v90.PowerClient then
              pcall(function()
                local map8 = v90.Charm.peek(v90.PowerClient.getOwned)

                if type(map8) == "table" then
                  for key26, value82 in pairs(map8) do
                    if value82 and v90.PowerClient.getState(key26) == "ready" then
                      v90.PowerClient.use(key26)
                    end
                  end
                end
              end)
            end

            if v89.autoCrates and v90.CrateHandlerClient then
              pcall(function()
                local list29 = v90.Charm.peek(v90.CrateHandlerClient.getSlots)

                if type(list29) == "table" then
                  for index3, value83 in ipairs(list29) do
                    if type(value83) == "table" then
                      if value83.state == "ready" then
                        v90.CrateHandlerClient.claim(index3)
                      elseif value83.state == "available" and value83.id
                        and v89.crateTargets[value83.id] then
                        v90.CrateHandlerClient.buy(index3)
                      end
                    end
                  end
                end
              end)
            end
          end

          task.wait(0.45)
        end
      end)

      getConnect(workspace.DescendantAdded:Connect(function(descendant3)
        if v89.instantPrompts and descendant3:IsA("ProximityPrompt") then
          pcall(function() descendant3.HoldDuration = 0 end)
        end
      end))
      getConnect(whubMainUI2.Destroying:Connect(function()
        if v91 and owns and v90.PassHelper then
          v90.PassHelper.owns = owns
        end
      end))
    end
  end

  local v355

  do
    if not v42 then
      if not v43 and not v44 then
        f26(v73, "Aimbot")

        makeTextButton9(v73, "Enable Aimbot (Hold RMB)", false, function(aimbot)
          v45.aimbot = aimbot
        end)
        makeTextButton9(v73, "Always Aim", false, function(aimAlways)
          v45.aimAlways = aimAlways
        end)

        makeTextButton11(
          v73, "Target Part", { "Head", "HumanoidRootPart", "UpperTorso", "Torso" }, "Head",
          function(aimPart) v45.aimPart = aimPart end
        )
        makeTextButton10(v73, "Smoothness (%)", 1, 100, 25, function(p118)
          v45.aimSmooth = math.clamp(p118 / 100, 0.02, 1)
        end)
        makeTextButton9(v73, "Draw FOV Circle", true, function(aimShowFov)
          v45.aimShowFov = aimShowFov
        end)
        makeTextButton10(v73, "FOV Radius", 40, 400, 140, function(aimFov)
          v45.aimFov = aimFov
        end)

        makeTextButton9(v73, "Team Check", true, function(aimTeamCheck)
          v45.aimTeamCheck = aimTeamCheck
        end)
        makeTextButton9(v73, "Wall Check", false, function(aimWallCheck)
          v45.aimWallCheck = aimWallCheck
        end)

        f26(v73, "Trigger")
        makeTextButton9(v73, "Triggerbot", false, function(triggerbot)
          v45.triggerbot = triggerbot
        end)
      end

      f26(v66, "Character")
      makeTextButton9(v66, "Custom WalkSpeed", false, function(walkSpeedOn)
        v45.walkSpeedOn = walkSpeedOn
        local _, v356 = getCharacter()

        if v356 and not walkSpeedOn then
          v356.WalkSpeed = 16
        end
      end)
      makeTextButton10(v66, "WalkSpeed", 16, 250, 24, function(walkSpeed)
        v45.walkSpeed = walkSpeed
      end)
      makeTextButton9(v66, "Custom JumpPower", false, function(jumpPowerOn)
        v45.jumpPowerOn = jumpPowerOn
        local _, v357 = getCharacter()

        if v357 and not jumpPowerOn then
          v357.JumpPower = 50
        end
      end)
      makeTextButton10(v66, "JumpPower", 50, 250, 60, function(jumpPower)
        v45.jumpPower = jumpPower
      end)
      makeTextButton9(v66, "Infinite Jump", false, function(infJump) v45.infJump = infJump end)
      f26(v66, "Flight & World")
      makeTextButton9(v66, "Fly", false, function(fly) v45.fly = fly end)
      makeTextButton10(v66, "Fly Speed", 20, 300, 65, function(flySpeed)
        v45.flySpeed = flySpeed
      end)

      makeTextButton9(v66, "Noclip", false, function(noclip) v45.noclip = noclip end)
      makeTextButton9(v66, "Click TP (Ctrl + LMB)", false, function(clickTp)
        v45.clickTp = clickTp
      end)
    end

    local configsFolder = v1.ConfigsFolder
    v355 = configsFolder
      .. (v42 and "/phonk_chess" or v43 and "/brookhaven" or v44 and "/block_mayhem"
        or "/universal")
  end

  local v358 = v355 .. "/_autoload.txt"

  local function f60()
    pcall(function()
      if type(makefolder) == "function" then
        makefolder(v1.Folder)
        makefolder(v1.ConfigsFolder)
        makefolder(v355)
      end
    end)
  end

  f60()

  local function getGsub()
    local ok49, result30 = pcall(function()
      if type(isfile) == "function" and type(readfile) == "function" and isfile(v358) then
        return readfile(v358)
      end

      return ""
    end)
    return ok49 and type(result30) == "string" and result30:gsub("^%s+", ""):gsub("%s+$", "")
      or ""
  end

  local function f61(p119)
    f60()
    pcall(function()
      if p119 == "" or not p119 then
        if type(delfile) == "function" and type(isfile) == "function" and isfile(v358) then
          delfile(v358)
        end
      elseif type(writefile) == "function" then
        writefile(v358, p119)
      end
    end)
  end

  local function gsub11(text33)
    local gsub12 = (text33 or ""):gsub("[^%w%_%- ]", ""):gsub("^%s+", ""):gsub("%s+$", "")

    if gsub12 == "" then
      return false, "Enter config name"
    end

    f60()
    local v359 = {}

    for key27, value84 in pairs(map2) do
      v359[key27] = value84.get()
    end

    local ok50, result31 = pcall(function() return httpService:JSONEncode(v359) end)

    if not ok50 then
      return false, "Encode failed"
    end

    return pcall(function()
      if type(writefile) == "function" then
        writefile(v355 .. "/" .. gsub12 .. ".json", result31)
      end
    end), gsub12
  end

  local function f62(p120)
    local v360 = v355 .. "/" .. p120 .. ".json"
    local v361 = type(isfile) ~= "function" or type(readfile) ~= "function" or not isfile(v360)

    if v361 then
      return false
    end

    local ok51, result32 = pcall(function() return httpService:JSONDecode(readfile(v360)) end)

    if not ok51 or type(result32) ~= "table" then
      return false
    end

    for key28, value85 in pairs(result32) do
      local v362 = map2[key28]

      if v362 and v362.set then
        pcall(v362.set, value85)
      end
    end

    return true
  end

  local function f63()
    f60()
    local list30 = {}

    if type(listfiles) == "function" then
      local ok52, v363 = pcall(listfiles, v355)

      if ok52 and type(v363) == "table" then
        for _, value86 in ipairs(v363) do
          local json = tostring(value86):match("([^/\\]+)%.json$")

          if json then
            table.insert(list30, json)
          end
        end
      end
    end

    table.sort(list30)
    return list30
  end

  f26(v75, "Create Config")
  v75.Order = v75.Order + 1

  local frame54 = Instance.new("Frame")
  frame54.Size = UDim2.new(1, 0, 0, 42)
  frame54.BackgroundColor3 = textLabel.Card
  frame54.BorderSizePixel = 0
  frame54.LayoutOrder = v75.Order
  frame54.Parent = v75.Page

  getUiCorner(frame54, 8, textLabel.Line, 0.25)

  local textBox3 = Instance.new("TextBox")
  textBox3.Position = UDim2.fromOffset(12, 0)
  textBox3.Size = UDim2.new(1, -104, 1, 0)
  textBox3.BackgroundTransparency = 1
  textBox3.Text = ""
  textBox3.PlaceholderText = "Config name..."
  textBox3.PlaceholderColor3 = textLabel.Muted
  textBox3.TextColor3 = textLabel.Text
  textBox3.TextXAlignment = Enum.TextXAlignment.Left
  textBox3.ClearTextOnFocus = false

  f8(textBox3, Enum.FontWeight.Medium, 12)
  textBox3.Parent = frame54

  local textButton21 = Instance.new("TextButton")
  textButton21.AnchorPoint = Vector2.new(1, 0.5)
  textButton21.Position = UDim2.new(1, -8, 0.5, 0)
  textButton21.Size = UDim2.fromOffset(80, 28)
  textButton21.BackgroundColor3 = textLabel.Chrome
  textButton21.Text = "Create"
  textButton21.TextColor3 = textLabel.Black
  textButton21.AutoButtonColor = false

  f8(textButton21, Enum.FontWeight.Bold, 11)
  textButton21.Parent = frame54
  Instance.new("UICorner", textButton21).CornerRadius = UDim.new(0, 6)

  textButton21.MouseEnter:Connect(function()
    tweenService:Create(textButton21, TweenInfo.new(0.12), {
      BackgroundColor3 = getLerp(),
    }):Play()
  end)
  textButton21.MouseLeave:Connect(function()
    tweenService:Create(textButton21, TweenInfo.new(0.14), {
      BackgroundColor3 = textLabel.Chrome,
    }):Play()
  end)

  f26(v75, "Saved Configs")
  v75.Order = v75.Order + 1

  do
    local frame55 = Instance.new("Frame")
    frame55.Size = UDim2.new(1, 0, 0, 0)
    frame55.AutomaticSize = Enum.AutomaticSize.Y
    frame55.BackgroundTransparency = 1
    frame55.LayoutOrder = v75.Order
    frame55.Parent = v75.Page

    local instance28 = Instance.new("UIListLayout", frame55)
    instance28.Padding = UDim.new(0, 6)
    instance28.SortOrder = Enum.SortOrder.LayoutOrder

    local function makeTextButton16()
      for _, value87 in ipairs(frame55:GetChildren()) do
        if value87:IsA("GuiObject") then
          value87:Destroy()
        end
      end

      local list31 = f63()
      local gsub13 = getGsub()

      if #list31 == 0 then
        local frame56 = Instance.new("Frame")
        frame56.Size = UDim2.new(1, 0, 0, 42)
        frame56.BackgroundColor3 = textLabel.Card
        frame56.BorderSizePixel = 0
        frame56.Parent = frame55

        getUiCorner(frame56, 8, textLabel.Line, 0.25)
        makeTextLabel(
          frame56, "No saved configs yet", UDim2.fromOffset(12, 0), UDim2.new(1, -24, 1, 0),
          Enum.FontWeight.Medium, 12, textLabel.Muted, Enum.TextXAlignment.Center
        )
        return
      end

      for index4, value88 in ipairs(list31) do
        local v364 = value88 == gsub13

        local frame57 = Instance.new("Frame")
        frame57.Size = UDim2.new(1, 0, 0, 44)
        frame57.BackgroundColor3 = textLabel.Card
        frame57.BorderSizePixel = 0
        frame57.LayoutOrder = index4
        frame57.Parent = frame55

        local frame58 = frame57
        getUiCorner(
          frame58, 8, v364 and textLabel.Chrome or textLabel.Line, v364 and 0.2 or 0.25
        )
        local v365 = v364 and -246 or -204

        local textLabel35 = makeTextLabel(
          frame57, value88, UDim2.fromOffset(12, 0), UDim2.new(1, v365, 1, 0),
          Enum.FontWeight.SemiBold, 12, textLabel.Text
        )
        textLabel35.TextTruncate = Enum.TextTruncate.AtEnd

        if v364 then
          local frame59 = Instance.new("Frame")
          frame59.AnchorPoint = Vector2.new(1, 0.5)
          frame59.Position = UDim2.new(1, -196, 0.5, 0)
          frame59.Size = UDim2.fromOffset(38, 18)
          frame59.BackgroundColor3 = textLabel.Elem
          frame59.BorderSizePixel = 0
          frame59.Parent = frame57

          Instance.new("UICorner", frame59).CornerRadius = UDim.new(0, 5)
          makeTextLabel(
            frame59, "AUTO", UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1),
            Enum.FontWeight.Bold, 9, textLabel.Ok, Enum.TextXAlignment.Center
          )
        end

        local function makeTextButton17(text34, p121, p122, p123)
          local textButton22 = Instance.new("TextButton")
          textButton22.AnchorPoint = Vector2.new(1, 0.5)
          textButton22.Position = UDim2.new(1, p121, 0.5, 0)
          textButton22.Size = UDim2.fromOffset(42, 26)
          textButton22.BackgroundColor3 = p122 and textLabel.Chrome or textLabel.Elem
          textButton22.Text = text34
          textButton22.TextColor3 = p122 and textLabel.Black or textLabel.Text
          textButton22.AutoButtonColor = false

          f8(textButton22, Enum.FontWeight.Bold, 10)
          textButton22.Parent = frame57
          Instance.new("UICorner", textButton22).CornerRadius = UDim.new(0, 6)

          textButton22.MouseEnter:Connect(function()
            tweenService:Create(textButton22, TweenInfo.new(0.12), {
              BackgroundColor3 = p122 and getLerp() or textLabel.Hover,
            }):Play()
          end)
          textButton22.MouseLeave:Connect(function()
            tweenService:Create(textButton22, TweenInfo.new(0.14), {
              BackgroundColor3 = p122 and textLabel.Chrome or textLabel.Elem,
            }):Play()
          end)
          textButton22.MouseButton1Click:Connect(p123)

          return textButton22
        end

        makeTextButton17("Load", -148, true, function()
          if f62(value88) then
            makeFrame("Loaded: " .. value88)
          end
        end)
        makeTextButton17("Save", -102, false, function()
          local v366 = gsub11(value88)

          if v366 then
            makeFrame("Saved: " .. value88)
          end
        end)
        makeTextButton17("Auto", -56, false, function()
          if v364 then
            f61("")
            makeFrame("Auto Load cleared")
          else
            f61(value88)
            makeFrame("Auto Load: " .. value88)
          end

          makeTextButton16()
        end)
        makeTextButton17("Del", -10, false, function()
          local v367 = v355 .. "/" .. value88 .. ".json"
          pcall(function()
            if type(delfile) == "function" and type(isfile) == "function" and isfile(v367) then
              delfile(v367)
            end
          end)

          if v364 then
            f61("")
          end

          makeFrame("Deleted: " .. value88)
          makeTextButton16()
        end)
      end
    end

    textButton21.MouseButton1Click:Connect(function()
      local v368, v369 = gsub11(textBox3.Text)

      if v368 then
        textBox3.Text = ""
        makeFrame("Created: " .. tostring(v369))
        makeTextButton16()
      else
        makeFrame(tostring(v369))
      end
    end)
    makeTextButton16()
  end

  local v370 = v65

  do
    local create12 = create8

    function create8(p124)
      v370 = p124
      create12(p124)
    end
  end

  local function f64(p125, p126)
    return typeof(p125) == "Color3" and typeof(p126) == "Color3"
      and math.abs(p125.R - p126.R) < 0.015 and math.abs(p125.G - p126.G) < 0.015
      and math.abs(p125.B - p126.B) < 0.015
  end

  local map9 = {}

  local function create13()
    local v371 = (v6[kind] and v6[kind].Glass) == true
    whubGlassSheen.Visible = v371
    uiGradient.Enabled = v371

    uiStroke7.Thickness = v371 and 1.4 or 1
    uiStroke7.Transparency = v371 and 0 or 0.25

    tweenService:Create(frame19, TweenInfo.new(0.22), {
      BackgroundTransparency = v371 and 0.28 or 0,
    }):Play()

    if v371 and v45.uiBlur and v45.uiBlurPct < 35 then
      v45.uiBlurPct = 45
      f24()
    end
  end

  local function create14()
    for key29, value89 in pairs(map9) do
      local v372 = key29 == kind
      value89.Check.Visible = v372
      tweenService:Create(value89.Stroke, TweenInfo.new(0.16), {
        Color = v372 and textLabel.Chrome or textLabel.Line,
        Thickness = v372 and 2 or 1,
        Transparency = v372 and 0 or 0.35,
      }):Play()
    end
  end

  local function f65(key30)
    local map10 = {}

    for key31, value90 in pairs(textLabel) do
      map10[key31] = value90
    end

    local v373 = v6[key30]

    if not v373 or kind == key30 then
      return
    end

    f4(key30)
    local v374 = v373.Glass == true

    for _, value91 in ipairs(whubMainUI2:GetDescendants()) do
      if not value91:GetAttribute("WhubKeepColor") then
        if value91:IsA("GuiObject") and value91 ~= whubGlassSheen and value91 ~= frame20 then
          for key32, value92 in pairs(map10) do
            if typeof(value92) == "Color3" and f64(value91.BackgroundColor3, value92) then
              value91.BackgroundColor3 = v373[key32]

              if value91 ~= frame19 and (key32 == "Card" or key32 == "Elem")
                and value91.BackgroundTransparency < 0.9 then
                value91.BackgroundTransparency = v374 and (key32 == "Card" and 0.56 or 0.48)
                  or 0
              end

              break
            end
          end

          local textLabel36 = value91:IsA("TextLabel") or value91:IsA("TextButton")
            or value91:IsA("TextBox")

          if textLabel36 then
            for key33, value93 in pairs(map10) do
              if typeof(value93) == "Color3" and f64(value91.TextColor3, value93) then
                value91.TextColor3 = v373[key33]
                break
              end
            end
          end
        elseif value91:IsA("UIStroke") and value91 ~= uiStroke7 then
          for key34, value94 in pairs(map10) do
            if typeof(value94) == "Color3" and f64(value91.Color, value94) then
              value91.Color = v373[key34]
              break
            end
          end
        end
      end
    end

    create13()
    create8(v370)
    create14()
    f7(textLabel)
  end

  do
    v76.Order = v76.Order + 1

    local frame60 = Instance.new("Frame")
    frame60.Size = UDim2.new(1, 0, 0, 40)
    frame60.BackgroundTransparency = 1
    frame60.LayoutOrder = v76.Order
    frame60.Parent = v76.Page

    makeTextLabel(
      frame60, "Themes", UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 20), Enum.FontWeight.Bold,
      17, textLabel.Text
    )
    makeTextLabel(
      frame60, "Colors and UI style", UDim2.fromOffset(0, 21), UDim2.new(1, 0, 0, 14),
      Enum.FontWeight.Medium, 11, textLabel.SubText
    )

    v76.Order = v76.Order + 1

    local frame61 = Instance.new("Frame")
    frame61.Size = UDim2.new(1, 0, 0, 100)
    frame61.BackgroundTransparency = 1
    frame61.LayoutOrder = v76.Order
    frame61.Parent = v76.Page

    local instance29 = Instance.new("UIGridLayout", frame61)
    instance29.CellSize = UDim2.new(0.2, -6, 0, 96)
    instance29.CellPadding = UDim2.fromOffset(7, 0)
    instance29.SortOrder = Enum.SortOrder.LayoutOrder

    local v375 = {
      Dark = {
        Bg = Color3.fromRGB(10, 10, 12),
        Accent = Color3.fromRGB(242, 242, 246),
        Line1 = Color3.fromRGB(210, 210, 216),
        Line2 = Color3.fromRGB(96, 96, 104),
        Knob = Color3.fromRGB(10, 10, 12),
        LabelCol = Color3.fromRGB(240, 240, 245),
      },
      Light = {
        Bg = Color3.fromRGB(242, 242, 246),
        Accent = Color3.fromRGB(22, 22, 26),
        Line1 = Color3.fromRGB(48, 48, 56),
        Line2 = Color3.fromRGB(150, 150, 162),
        Knob = Color3.fromRGB(250, 250, 252),
        LabelCol = Color3.fromRGB(20, 20, 26),
      },
      ["Liquid Glass"] = {
        Bg = Color3.fromRGB(36, 42, 92),
        Accent = Color3.fromRGB(248, 250, 255),
        Line1 = Color3.fromRGB(240, 245, 255),
        Line2 = Color3.fromRGB(185, 200, 232),
        Knob = Color3.fromRGB(20, 24, 48),
        LabelCol = Color3.fromRGB(255, 255, 255),
        Glass = true,
      },
      ["New Year"] = {
        Bg = Color3.fromRGB(18, 28, 48),
        Accent = Color3.fromRGB(224, 240, 255),
        Line1 = Color3.fromRGB(220, 234, 255),
        Line2 = Color3.fromRGB(104, 130, 170),
        Knob = Color3.fromRGB(14, 22, 38),
        LabelCol = Color3.fromRGB(240, 246, 255),
        Snow = true,
      },
      Custom = {
        Bg = Color3.fromRGB(24, 19, 38),
        Accent = Color3.fromRGB(162, 124, 255),
        Line1 = Color3.fromRGB(228, 224, 242),
        Line2 = Color3.fromRGB(116, 106, 146),
        Knob = Color3.fromRGB(16, 12, 26),
        LabelCol = Color3.fromRGB(242, 240, 250),
      },
    }

    for index5, value95 in ipairs(list2) do
      local v376 = v375[value95]

      local textButton23 = Instance.new("TextButton")
      textButton23.BackgroundColor3 = v376.Bg
      textButton23.Text = ""
      textButton23.AutoButtonColor = false
      textButton23.ClipsDescendants = true
      textButton23.LayoutOrder = index5
      textButton23.Parent = frame61
      textButton23:SetAttribute("WhubKeepColor", true)

      local _, stroke = getUiCorner(textButton23, 10, textLabel.Line, 0.3)

      if v376.Glass then
        local instance30 = Instance.new("UIGradient", textButton23)
        instance30.Rotation = 135
        instance30.Color = ColorSequence.new({
          ColorSequenceKeypoint.new(0, Color3.fromRGB(72, 108, 220)),
          ColorSequenceKeypoint.new(0.5, Color3.fromRGB(92, 62, 198)),
          ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 72, 168)),
        })

        local instance31 = Instance.new("Frame", textButton23)
        instance31.Position = UDim2.fromOffset(-12, 30)
        instance31.Size = UDim2.fromOffset(44, 44)
        instance31.BackgroundColor3 = Color3.fromRGB(255, 196, 86)
        instance31.BackgroundTransparency = 0.25
        instance31.BorderSizePixel = 0
        instance31:SetAttribute("WhubKeepColor", true)

        Instance.new("UICorner", instance31).CornerRadius = UDim.new(1, 0)

        local instance32 = Instance.new("Frame", textButton23)
        instance32.Position = UDim2.new(1, -26, 0, 14)
        instance32.Size = UDim2.fromOffset(42, 42)
        instance32.BackgroundTransparency = 1
        instance32:SetAttribute("WhubKeepColor", true)

        local _, uiStroke11 = getUiCorner(instance32, 99, Color3.fromRGB(170, 220, 255), 0.2)
        uiStroke11.Thickness = 2

        local instance33 = Instance.new("Frame", textButton23)
        instance33.Position = UDim2.fromOffset(4, 4)
        instance33.Size = UDim2.new(1, -8, 1, -8)
        instance33.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        instance33.BackgroundTransparency = 0.86
        instance33.BorderSizePixel = 0
        instance33:SetAttribute("WhubKeepColor", true)

        getUiCorner(instance33, 7, Color3.fromRGB(255, 255, 255), 0.55)
      end

      if v376.Snow then
        for _, value96 in ipairs({
          { 12, 14 }, { 34, 8 }, { 64, 18 }, { 24, 38 }, { 76, 44 }, { 52, 60 },
        }) do
          local instance34 = Instance.new("Frame", textButton23)
          instance34.Position = UDim2.fromOffset(value96[1], value96[2])
          instance34.Size = UDim2.fromOffset(2, 2)
          instance34.BackgroundColor3 = Color3.fromRGB(235, 246, 255)
          instance34.BackgroundTransparency = 0.35
          instance34.BorderSizePixel = 0
          instance34:SetAttribute("WhubKeepColor", true)

          Instance.new("UICorner", instance34).CornerRadius = UDim.new(1, 0)
        end
      end

      local instance35 = Instance.new("Frame", textButton23)
      instance35.Position = UDim2.fromOffset(8, 12)
      instance35.Size = UDim2.fromOffset(38, 4)
      instance35.BackgroundColor3 = v376.Line1
      instance35.BorderSizePixel = 0
      instance35:SetAttribute("WhubKeepColor", true)

      Instance.new("UICorner", instance35).CornerRadius = UDim.new(1, 0)

      local instance36 = Instance.new("Frame", textButton23)
      instance36.Position = UDim2.fromOffset(8, 20)
      instance36.Size = UDim2.fromOffset(52, 3)
      instance36.BackgroundColor3 = v376.Line2
      instance36.BorderSizePixel = 0
      instance36:SetAttribute("WhubKeepColor", true)

      Instance.new("UICorner", instance36).CornerRadius = UDim.new(1, 0)

      local instance37 = Instance.new("Frame", textButton23)
      instance37.Position = UDim2.fromOffset(8, 32)
      instance37.Size = UDim2.fromOffset(22, 11)
      instance37.BackgroundColor3 = v376.Accent
      instance37.BorderSizePixel = 0
      instance37:SetAttribute("WhubKeepColor", true)

      Instance.new("UICorner", instance37).CornerRadius = UDim.new(1, 0)

      local instance38 = Instance.new("Frame", instance37)
      instance38.AnchorPoint = Vector2.new(1, 0.5)
      instance38.Position = UDim2.new(1, -2, 0.5, 0)
      instance38.Size = UDim2.fromOffset(7, 7)
      instance38.BackgroundColor3 = v376.Knob
      instance38.BorderSizePixel = 0
      instance38:SetAttribute("WhubKeepColor", true)

      Instance.new("UICorner", instance38).CornerRadius = UDim.new(1, 0)

      local instance39 = Instance.new("Frame", textButton23)
      instance39.Position = UDim2.fromOffset(8, 54)
      instance39.Size = UDim2.new(1, -16, 0, 3)
      instance39.BackgroundColor3 = v376.Line2
      instance39.BorderSizePixel = 0
      instance39:SetAttribute("WhubKeepColor", true)

      Instance.new("UICorner", instance39).CornerRadius = UDim.new(1, 0)

      local instance40 = Instance.new("Frame", instance39)
      instance40.Size = UDim2.new(0.65, 0, 1, 0)
      instance40.BackgroundColor3 = v376.Accent
      instance40.BorderSizePixel = 0
      instance40:SetAttribute("WhubKeepColor", true)

      Instance.new("UICorner", instance40).CornerRadius = UDim.new(1, 0)

      local instance41 = Instance.new("Frame", instance39)
      instance41.AnchorPoint = Vector2.new(0.5, 0.5)
      instance41.Position = UDim2.new(0.65, 0, 0.5, 0)
      instance41.Size = UDim2.fromOffset(7, 7)
      instance41.BackgroundColor3 = v376.Accent
      instance41.BorderSizePixel = 0
      instance41:SetAttribute("WhubKeepColor", true)

      Instance.new("UICorner", instance41).CornerRadius = UDim.new(1, 0)

      local textLabel37 = makeTextLabel(
        textButton23, value95, UDim2.fromOffset(8, 72), UDim2.new(1, -30, 0, 16),
        Enum.FontWeight.Bold, 10, v376.LabelCol
      )
      textLabel37.TextTruncate = Enum.TextTruncate.AtEnd
      textLabel37:SetAttribute("WhubKeepColor", true)

      local instance42 = Instance.new("Frame", textButton23)
      instance42.AnchorPoint = Vector2.new(1, 1)
      instance42.Position = UDim2.new(1, -6, 1, -6)
      instance42.Size = UDim2.fromOffset(15, 15)
      instance42.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
      instance42.BorderSizePixel = 0
      instance42.Visible = value95 == kind
      instance42:SetAttribute("WhubKeepColor", true)

      Instance.new("UICorner", instance42).CornerRadius = UDim.new(1, 0)

      local textLabel38 = makeTextLabel(
        instance42, "✓", UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1),
        Enum.FontWeight.ExtraBold, 9, Color3.fromRGB(16, 16, 20), Enum.TextXAlignment.Center
      )
      textLabel38:SetAttribute("WhubKeepColor", true)

      map9[value95] = { Btn = textButton23, Stroke = stroke, Check = instance42 }
      textButton23.MouseButton1Click:Connect(function() f65(value95) end)
    end
  end

  do
    f26(v76, "Custom Accent")
    v76.Order = v76.Order + 1

    local frame62 = Instance.new("Frame")
    frame62.Size = UDim2.new(1, 0, 0, 34)
    frame62.BackgroundColor3 = textLabel.Card
    frame62.BorderSizePixel = 0
    frame62.LayoutOrder = v76.Order
    frame62.Parent = v76.Page

    getUiCorner(frame62, 8, textLabel.Line, 0.25)
    makeTextLabel(
      frame62, "Accent Preset", UDim2.fromOffset(12, 0), UDim2.fromOffset(140, 34),
      Enum.FontWeight.SemiBold, 12, textLabel.Text
    )
    local list32 = {
      Color3.fromRGB(162, 124, 255), Color3.fromRGB(88, 166, 255),
      Color3.fromRGB(245, 100, 128), Color3.fromRGB(88, 224, 162), Color3.fromRGB(255, 188, 92),
      Color3.fromRGB(240, 240, 244),
    }

    for index6, value97 in ipairs(list32) do
      local textButton24 = Instance.new("TextButton")
      textButton24.AnchorPoint = Vector2.new(1, 0.5)
      textButton24.Position = UDim2.new(1, -12 - (#list32 - index6) * 26, 0.5, 0)
      textButton24.Size = UDim2.fromOffset(18, 18)
      textButton24.BackgroundColor3 = value97
      textButton24.Text = ""
      textButton24.AutoButtonColor = false
      textButton24:SetAttribute("WhubKeepColor", true)
      textButton24.Parent = frame62

      Instance.new("UICorner", textButton24).CornerRadius = UDim.new(1, 0)
      textButton24.MouseButton1Click:Connect(function()
        v6.Custom.Chrome = value97

        if kind == "Custom" then
          f65("Dark")
          f65("Custom")
        else
          f65("Custom")
        end
      end)
    end
  end

  do
    f26(v76, "Background Blur")
    makeTextButton9(v76, "UI Blur", true, function(uiBlur)
      v45.uiBlur = uiBlur
      f24()
    end)

    makeTextButton10(v76, "Blur Intensity (%)", 0, 100, 40, function(uiBlurPct2)
      v45.uiBlurPct = uiBlurPct2
      f24()
    end)
    makeTextButton10(v76, "UI Scale (%)", 40, 300, v45.uiScale, function(uiScale6)
      v45.uiScale = uiScale6

      if create5 then
        pcall(function() create5:Cancel() end)
        create5 = nil
      end

      if uiScale4 then
        uiScale4.Scale = math.clamp(uiScale6 / 100, 0.4, 3)
      end
    end)
    makeTextButton10(v76, "Menu Button Size (%)", 40, 200, 100, function(menuBtnSize)
      v45.menuBtnSize = menuBtnSize
      f25(menuBtnSize)
    end)

    create13()
    create14()
    f24()
    f26(v77, "Privacy & Interface")

    makeTextButton9(v77, "Hide Username", v45.hideUsername, function(p127)
      v45.hideUsername = p127
      v32.Set(p127)
      f32()
      makeFrame(p127 and "Username hidden globally" or "Username visible")
    end)
    makeTextButton9(v77, "Anti-AFK", true, function(antiAfk) v45.antiAfk = antiAfk end)

    local function getFormat()
      return ([[
if not game:IsLoaded() then game.Loaded:Wait() end
local pl = game:GetService("Players")
local _lp = pl.LocalPlayer or pl.PlayerAdded:Wait()
task.wait(1.0)
local e = (type(getgenv)=="function" and getgenv()) or _G
if e.__WHUB_AE then return end
e.__WHUB_AE = true
if isfile and isfile(%q) and readfile(%q) == "1" then
	loadstring(game:HttpGet("https://raw.githubusercontent.com/dertonware/Whub/main/whub.lua"))()
end]]):format(v1.AutoExecFlag, v1.AutoExecFlag)
    end

    local function f66(p128)
      pcall(function()
        if type(makefolder) == "function" then
          makefolder(v1.Folder)
        end

        if type(writefile) == "function" then
          writefile(v1.AutoExecFlag, p128 and "1" or "0")
        end
      end)
      local list33 = { "autoexec", "AutoExec", "../AutoExec", "../autoexec" }
      local list34 = {
        "autoexec/Whub.lua", "autoexec/whub.lua", "AutoExec/Whub.lua", "AutoExec/whub.lua",
        "../AutoExec/Whub.lua", "../autoexec/Whub.lua",
      }

      pcall(function()
        if p128 then
          if type(writefile) == "function" then
            pcall(
              writefile, v1.AutoFile,
              'loadstring(game:HttpGet("https://raw.githubusercontent.com/dertonware/Whub/main/whub.lua"))()'
            )

            for _, _ in ipairs(list33) do
            end
          end
        elseif type(delfile) == "function" then
          for _, value98 in ipairs(list34) do
            pcall(function()
              if type(isfile) == "function" and isfile(value98) then
                delfile(value98)
              end
            end)
          end

          if type(listfiles) == "function" and type(readfile) == "function" then
            for _, value99 in ipairs(list33) do
              local ok53, v377 = pcall(listfiles, value99)

              if ok53 and type(v377) == "table" then
                for _, value100 in ipairs(v377) do
                  local text35 = tostring(value100)
                  local lower2 = text35:lower()
                  local v378 = lower2:find("whub", 1, true) ~= nil
                  local flag13 = false

                  if not v378 then
                    local ok54, v379 = pcall(readfile, text35)

                    if ok54
                      and type(v379) == "string"
                      and (v379:find("dertonware/Whub", 1, true)
                        or v379:find("__WHUB_AE", 1, true)
                        or v379:find("Whub/autoexec", 1, true)) then
                      flag13 = true
                    end
                  end

                  if v378 or flag13 then
                    pcall(delfile, text35)
                  end
                end
              end
            end
          end
        end
      end)
    end

    local v380 = false

    pcall(function()
      v380 = type(isfile) == "function" and isfile(v1.AutoExecFlag)
        and readfile(v1.AutoExecFlag) == "1"
    end)
    makeTextButton9(v77, "Auto Execute", v380, function(p129)
      v45.autoExec = p129
      f66(p129)
      makeFrame(p129 and "Auto Execute enabled" or "Auto Execute disabled & removed")
    end)
    v45.autoExec = v380

    if v380 then
      pcall(f66, true)
    end
  end

  local v381

  do
    getConnect(localPlayer.OnTeleport:Connect(function() end))
    v381 = makeTextButton13(v77, "Menu Keybind: RightControl", false, function()
      v45.listeningKey = true
      v381.Text = "Press any key..."
    end)
    f26(v77, "Performance & Farm")
    local qualityLevel
    pcall(function() qualityLevel = settings().Rendering.QualityLevel end)
    makeTextButton9(v77, "FPS Boost", false, function(fpsBoost)
      v45.fpsBoost = fpsBoost
      pcall(function()
        if fpsBoost then
          lighting.GlobalShadows = false
          settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

          for _, value101 in ipairs(lighting:GetChildren()) do
            if (value101:IsA("BloomEffect") or value101:IsA("SunRaysEffect")
                or value101:IsA("DepthOfFieldEffect") or value101:IsA("BlurEffect"))
              and value101.Name ~= "Whub_UIBlur" then
              value101:SetAttribute("WhubPrevEn", value101.Enabled)
              value101.Enabled = false
            end
          end
        else
          lighting.GlobalShadows = v46.GlobalShadows

          if qualityLevel then
            settings().Rendering.QualityLevel = qualityLevel
          end

          for _, value102 in ipairs(lighting:GetChildren()) do
            local whubPrevEn = value102:GetAttribute("WhubPrevEn")

            if whubPrevEn ~= nil then
              value102.Enabled = whubPrevEn
            end
          end
        end
      end)
    end)
    local v382 = {}

    local function f67(key35, p130)
      if key35:IsA("ParticleEmitter") or key35:IsA("Trail") or key35:IsA("Beam")
        or key35:IsA("Smoke") or key35:IsA("Fire") or key35:IsA("Sparkles") then
        if p130 then
          local v383 = v382

          if v383[key35] == nil then
            v382[key35] = key35.Enabled
          end

          key35.Enabled = false
        else
          local v384 = v382

          if v384[key35] ~= nil then
            key35.Enabled = v382[key35]
          end
        end
      end
    end

    makeTextButton9(v77, "Hide VFX", false, function(p131)
      v45.hideVfx = p131

      for _, value103 in ipairs(workspace:GetDescendants()) do
        pcall(f67, value103, p131)
      end

      if not p131 then
        table.clear(v382)
      end
    end)
    getConnect(workspace.DescendantAdded:Connect(function(descendant4)
      if v45.hideVfx then
        pcall(f67, descendant4, true)
      end
    end))
    local whubBlackScreen3

    local function makeTextButton18(blackScreen)
      v45.blackScreen = blackScreen
      local textButton25

      if blackScreen then
        pcall(function() runService:Set3dRenderingEnabled(false) end)
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        pcall(function() lighting.GlobalShadows = false end)
        pcall(makeBlurEffect, false, 0)

        if whubMainUI2 then
          whubMainUI2.Enabled = false
        end

        if not whubBlackScreen3 or not whubBlackScreen3.Parent then
          whubBlackScreen3 = Instance.new("ScreenGui")
          whubBlackScreen3.Name = "Whub_BlackScreen"
          whubBlackScreen3.IgnoreGuiInset = true
          whubBlackScreen3.ResetOnSpawn = false
          whubBlackScreen3.DisplayOrder = 1005
          whubBlackScreen3.Parent = object

          local frame63 = Instance.new("Frame")
          frame63.Size = UDim2.fromScale(1, 1)
          frame63.BackgroundColor3 = Color3.new(0, 0, 0)
          frame63.BorderSizePixel = 0
          frame63.Active = true
          frame63.Parent = whubBlackScreen3

          textButton25 = Instance.new("TextButton")
          textButton25.AnchorPoint = Vector2.new(0.5, 0.5)
          textButton25.Position = UDim2.fromScale(0.5, 0.5)
          textButton25.Size = UDim2.fromOffset(196, 38)
          textButton25.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
          textButton25.Text = "Disable Black Screen"
          textButton25.TextColor3 = Color3.fromRGB(165, 165, 174)
          textButton25.AutoButtonColor = false

          f8(textButton25, Enum.FontWeight.SemiBold, 12)
          textButton25.Parent = frame63
          getUiCorner(textButton25, 9, Color3.fromRGB(48, 48, 56), 0.15)

          textButton25.MouseEnter:Connect(function()
            tweenService:Create(textButton25, TweenInfo.new(0.14), {
              BackgroundColor3 = Color3.fromRGB(34, 34, 40),
              TextColor3 = Color3.fromRGB(220, 220, 228),
            }):Play()
          end)
          textButton25.MouseLeave:Connect(function()
            tweenService:Create(textButton25, TweenInfo.new(0.14), {
              BackgroundColor3 = Color3.fromRGB(24, 24, 28),
              TextColor3 = Color3.fromRGB(165, 165, 174),
            }):Play()
          end)
          textButton25.MouseButton1Click:Connect(function() makeTextButton18(false) end)
        end

        whubBlackScreen3.Enabled = true
      else
        pcall(function() runService:Set3dRenderingEnabled(true) end)
        pcall(function()
          if qualityLevel and not v45.fpsBoost then
            settings().Rendering.QualityLevel = qualityLevel
          end

          if not v45.fpsBoost then
            lighting.GlobalShadows = v46.GlobalShadows
          end
        end)

        if whubMainUI2 then
          whubMainUI2.Enabled = true
        end

        f24()

        if whubBlackScreen3 then
          pcall(function() whubBlackScreen3:Destroy() end)
          whubBlackScreen3 = nil
        end
      end
    end

    makeTextButton13(v77, "Open Black Screen", false, function() makeTextButton18(true) end)
  end

  do
    local flag14 = false
    local count13 = 0

    local function f68(p132)
      local v385 = false

      if p132 and game.JobId ~= "" then
        v385 = pcall(function()
          teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
        end)
      end

      if not v385 then
        pcall(function() teleportService:Teleport(game.PlaceId, localPlayer) end)
      end
    end

    local function f69()
      if flag14 or not v45.autoReconnect or v49 then
        return
      end

      flag14 = true
      count13 = count13 + 1
      local count14 = count13
      task.spawn(function()
        for i12 = 1, 4 do
          if not v45.autoReconnect or v49 or count13 ~= count14 then
            flag14 = false
            return
          end

          makeFrame(string.format("Disconnect detected — Reconnecting (%d/4)...", i12), true)
          task.wait(i12 == 1 and 1.5 or 5)

          if not v45.autoReconnect or v49 or count13 ~= count14 then
            flag14 = false
            return
          end

          f68(i12 == 1)
          local now17 = os.clock()

          while os.clock() - now17 < 6 do
            if not v45.autoReconnect or v49 or count13 ~= count14 then
              flag14 = false
              return
            end

            task.wait(0.25)
          end
        end

        flag14 = false
        makeFrame("Auto Reconnect timed out (4/4) — stopped", true)
      end)
    end

    pcall(function()
      getConnect(teleportService.TeleportInitFailed:Connect(function()
        if flag14 and v45.autoReconnect and not v49 then
          task.delay(2, function()
            if flag14 and v45.autoReconnect and not v49 then
              f68(false)
            end
          end)
        end
      end))
      local guiService2 = guiService
      getConnect(guiService2.ErrorMessageChanged:Connect(function(p133)
        if p133 and p133 ~= "" and v45.autoReconnect then
          f69()
        end
      end))
      local robloxPromptGui = coreGui:FindFirstChild("RobloxPromptGui")
      local findFirstChild22 = robloxPromptGui
        and robloxPromptGui:FindFirstChild("promptOverlay", true)

      if findFirstChild22 then
        getConnect(findFirstChild22.ChildAdded:Connect(function(child)
          if v45.autoReconnect and child.Name == "ErrorPrompt" then
            f69()
          end
        end))
      end
    end)

    makeTextButton9(v77, "Auto Reconnect", false, function(autoReconnect)
      v45.autoReconnect = autoReconnect
      makeFrame(autoReconnect and "Auto Reconnect enabled" or "Auto Reconnect disabled")
    end)
    makeTextButton9(v77, "Fast Auto Launch", v45.fastAutoLaunch, function(p134)
      v45.fastAutoLaunch = p134
      f3(p134)
      makeFrame(p134 and "Fast Auto Launch saved (instant)"
        or "Fast Auto Launch disabled (10s timer)")
    end)

    task.spawn(function()
      if v49 or not whubMainUI2 or not whubMainUI2.Parent then
        return
      end

      local whubTelegramBanner = Instance.new("Frame")
      whubTelegramBanner.Name = "WhubTelegramBanner"
      whubTelegramBanner.AnchorPoint = Vector2.new(1, 1)
      whubTelegramBanner.Position = UDim2.new(1, 360, 1, -18)
      whubTelegramBanner.Size = UDim2.fromOffset(332, 118)
      whubTelegramBanner.BackgroundColor3 = textLabel.Bg
      whubTelegramBanner.BorderSizePixel = 0
      whubTelegramBanner.ZIndex = 60
      whubTelegramBanner.Parent = whubMainUI2

      Instance.new("UIScale", whubTelegramBanner).Scale = f13()
      getUiCorner(whubTelegramBanner, 12, textLabel.Border, 0.1)

      local label2 = makeLabel(
        whubTelegramBanner, UDim2.fromOffset(12, 12), UDim2.fromOffset(28, 28), 7
      )
      label2.ZIndex = 61

      local textLabel39 = makeTextLabel(
        whubTelegramBanner, "JOIN WHUB TELEGRAM", UDim2.fromOffset(48, 12),
        UDim2.new(1, -110, 0, 16), Enum.FontWeight.ExtraBold, 12, textLabel.Chrome
      )
      textLabel39.Font = Enum.Font.GothamBold
      textLabel39.ZIndex = 61

      local textLabel40 = makeTextLabel(
        whubTelegramBanner, "Updates • Community Chat • Free Keys",
        UDim2.fromOffset(48, 27), UDim2.new(1, -110, 0, 12), Enum.FontWeight.Medium, 10,
        textLabel.Muted
      )
      textLabel40.ZIndex = 61

      local textLabel41 = Instance.new("TextLabel")
      textLabel41.Position = UDim2.fromOffset(12, 46)
      textLabel41.Size = UDim2.new(1, -24, 0, 32)
      textLabel41.BackgroundTransparency = 1
      textLabel41.Font = Enum.Font.GothamMedium
      textLabel41.TextSize = 11
      textLabel41.TextWrapped = true
      textLabel41.TextXAlignment = Enum.TextXAlignment.Left
      textLabel41.TextYAlignment = Enum.TextYAlignment.Top
      textLabel41.TextColor3 = textLabel.Text
      textLabel41.Text = "Please subscribe to our Telegram channel to stay up to date on new updates, chat, and catch free key giveaways!"
      textLabel41.ZIndex = 61
      textLabel41.Parent = whubTelegramBanner

      local textButton26 = Instance.new("TextButton")
      textButton26.Position = UDim2.fromOffset(12, 82)
      textButton26.Size = UDim2.fromOffset(176, 26)
      textButton26.BackgroundColor3 = textLabel.Chrome
      textButton26.TextColor3 = textLabel.Black
      textButton26.Text = "Open Telegram (t.me/WhubRoblox)"
      textButton26.AutoButtonColor = false
      textButton26.Font = Enum.Font.GothamBold
      textButton26.TextSize = 10
      textButton26.ZIndex = 61
      textButton26.Parent = whubTelegramBanner

      Instance.new("UICorner", textButton26).CornerRadius = UDim.new(0, 7)
      textButton26.MouseButton1Click:Connect(function()
        local v386 = f16(v1.Telegram)
        textButton26.Text = v386 and "Opened & Copied!" or "Copied!"
        makeFrame(v386 and "Opened & copied: t.me/WhubRoblox" or "Copied: " .. v1.Telegram)
      end)

      local textButton27 = Instance.new("TextButton")
      textButton27.AnchorPoint = Vector2.new(1, 0)
      textButton27.Position = UDim2.new(1, -12, 0, 82)
      textButton27.Size = UDim2.fromOffset(124, 26)
      textButton27.BackgroundColor3 = textLabel.Elem
      textButton27.TextColor3 = textLabel.SubText
      textButton27.Text = "Wait 5s..."
      textButton27.AutoButtonColor = false
      textButton27.Font = Enum.Font.GothamBold
      textButton27.TextSize = 10
      textButton27.ZIndex = 61
      textButton27.Parent = whubTelegramBanner

      Instance.new("UICorner", textButton27).CornerRadius = UDim.new(0, 7)
      tweenService:Create(whubTelegramBanner, TweenInfo.new(
        0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out
      ), { Position = UDim2.new(1, -18, 1, -18) }):Play()
      local flag15 = false
      local flag16 = false

      textButton27.MouseButton1Click:Connect(function()
        if not flag15 or flag16 then
          return
        end

        flag16 = true

        local create15 = tweenService:Create(whubTelegramBanner, TweenInfo.new(
          0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.In
        ), { Position = UDim2.new(1, 360, 1, -18) })
        create15:Play()
        create15.Completed:Connect(function()
          if whubTelegramBanner and whubTelegramBanner.Parent then
            whubTelegramBanner:Destroy()
          end
        end)
      end)

      for i13 = 5, 1, -1 do
        if v49 or not whubTelegramBanner or not whubTelegramBanner.Parent then
          return
        end

        textButton27.Text = "Close (" .. tostring(i13) .. "s)"
        task.wait(1)
      end

      if v49 or not whubTelegramBanner or not whubTelegramBanner.Parent then
        return
      end

      flag15 = true

      textButton27.Text = "Close"
      textButton27.TextColor3 = textLabel.Text

      tweenService:Create(textButton27, TweenInfo.new(0.2), {
        BackgroundColor3 = textLabel.Hover,
      }):Play()
    end)
    create8(v65)
    task.defer(function()
      local gsub14 = getGsub()

      if gsub14 ~= "" then
        f62(gsub14)
      end
    end)

    local function f70(getPlayerFromCharacter)
      if getPlayerFromCharacter == localPlayer then
        return false
      end

      if v45.aimTeamCheck and localPlayer.Team and getPlayerFromCharacter.Team
        and getPlayerFromCharacter.Team == localPlayer.Team then
        return false
      end

      return true
    end

    local function f71(p135, findFirstChild23)
      if not v45.aimWallCheck then
        return true
      end

      local raycastParams = RaycastParams.new()
      raycastParams.FilterType = Enum.RaycastFilterType.Exclude
      raycastParams.FilterDescendantsInstances = { localPlayer.Character }

      local raycast = workspace:Raycast(
        p135.CFrame.Position, findFirstChild23.Position - p135.CFrame.Position, raycastParams
      )
      return not raycast or raycast.Instance:IsDescendantOf(findFirstChild23.Parent)
    end

    local function getPlayers3(currentCamera2)
      local getMouseLocation = userInputService:GetMouseLocation()
      local aimFov2 = v45.aimFov
      local findFirstChild24

      for _, value104 in ipairs(players:GetPlayers()) do
        if f70(value104) and value104.Character then
          local humanoid3 = value104.Character:FindFirstChildOfClass("Humanoid")
          local findFirstChild25 = value104.Character:FindFirstChild(v45.aimPart)
            or value104.Character:FindFirstChild("HumanoidRootPart")

          if humanoid3 and humanoid3.Health > 0 and findFirstChild25 then
            local screenPoint, onScreen = currentCamera2:WorldToViewportPoint(findFirstChild25
              .Position)

            if onScreen and screenPoint.Z > 0 then
              local magnitude2 = (Vector2.new(screenPoint.X, screenPoint.Y)
                - getMouseLocation).Magnitude

              if magnitude2 < aimFov2 and f71(currentCamera2, findFirstChild25) then
                aimFov2 = magnitude2
                findFirstChild24 = findFirstChild25
              end
            end
          end
        end
      end

      return findFirstChild24
    end

    getConnect(userInputService.InputBegan:Connect(function(input10, p136)
      if v45.listeningKey and input10.UserInputType == Enum.UserInputType.Keyboard then
        v45.listeningKey = false
        v45.menuKey = input10.KeyCode

        v381.Text = "Menu Keybind: " .. input10.KeyCode.Name
        textLabel11.Text = "[" .. input10.KeyCode.Name .. "]"
        return
      end

      if not p136 and input10.UserInputType == Enum.UserInputType.Keyboard
        and input10.KeyCode == v45.menuKey then
        create6(not frame19.Visible)
        return
      end

      local v387 = not p136
      local v388 = v387

      if v387 then
        local clickTp2 = v45.clickTp
        local v389 = clickTp2

        if clickTp2 then
          local isKeyDown = input10.UserInputType == Enum.UserInputType.MouseButton1
            and userInputService:IsKeyDown(Enum.KeyCode.LeftControl)
          v389 = isKeyDown
        end

        v388 = v389
      end

      if v388 then
        local _, _, v390 = getCharacter()
        local getMouse = localPlayer:GetMouse()

        if v390 and getMouse and getMouse.Hit then
          v390.CFrame = CFrame.new(getMouse.Hit.Position + Vector3.new(0, 3.5, 0))
        end
      end
    end))
    getConnect(userInputService.JumpRequest:Connect(function()
      if v45.infJump then
        local _, v391 = getCharacter()

        if v391 then
          v391:ChangeState(Enum.HumanoidStateType.Jumping)
        end
      end
    end))
    getConnect(localPlayer.Idled:Connect(function()
      if v45.antiAfk then
        pcall(function()
          virtualUser:CaptureController()
          virtualUser:ClickButton2(Vector2.new())
        end)
      end
    end))

    local now18 = os.clock()
    local v392 = 0
    local v393 = now18
    local count15 = 0
    local v394 = {}
    local v395 = {}

    local function getRounded(list35, p137, p138)
      table.insert(list35, p137)

      if #list35 > p138 then
        table.remove(list35, 1)
      end

      local total4 = 0

      for i14 = 1, #list35 do
        total4 = total4 + list35[i14]
      end

      return math.floor(total4 / #list35 + 0.5)
    end

    getConnect(runService.RenderStepped:Connect(function(delta)
      local v396 = v49 or not f1() or not whubMainUI2 or not whubMainUI2.Parent

      if v396 then
        return
      end

      count15 = count15 + 1
      local now19 = os.clock()
      local v397 = now19 - v393

      if v397 >= 0.5 then
        local clamped14 = math.clamp(math.floor(count15 / v397 + 0.5), 1, 999)
        count15 = 0
        v393 = now19
        local v398 = now19 - now
        local v399 = v398 >= 1.5 and getRounded(v394, clamped14, 10) or clamped14

        v84.Text = string.format("%d FPS (AVG: %d)", clamped14, v399)
        v80.Text = getText(v398)
        v81.Text = getText(v82 + v398)

        if now19 - now2 > 5 then
          now2 = now19
          f31()
        end

        local ok55, result33 = pcall(function()
          return statsService.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)

        if ok55 and type(result33) == "number" then
          local highest4 = math.max(0, math.floor(result33 + 0.5))
          local v400 = v398 >= 1.5 and getRounded(v395, highest4, 10) or highest4

          v83.Text = string.format("%d ms (AVG: %d)", highest4, v400)
        else
          v83.Text = "n/a"
        end
      end

      local currentCamera3 = workspace.CurrentCamera
      local instance43, humanoid4, v401 = getCharacter()

      if v45.aimbot and v45.aimShowFov then
        local getMouseLocation2 = userInputService:GetMouseLocation()

        frame20.Position = UDim2.fromOffset(getMouseLocation2.X, getMouseLocation2.Y)
        frame20.Size = UDim2.fromOffset(v45.aimFov * 2, v45.aimFov * 2)
        frame20.Visible = true
      else
        frame20.Visible = false
      end

      if v45.aimbot and currentCamera3 then
        local aimAlways2 = v45.aimAlways or userInputService:IsMouseButtonPressed(
          Enum.UserInputType.MouseButton2
        )

        if aimAlways2 then
          local v402 = getPlayers3(currentCamera3)

          if v402 then
            local position7 = currentCamera3.CFrame.Position
            local unit = (v402.Position - position7).Unit
            local getMouseLocation3 = userInputService:GetMouseLocation()
            local direction = currentCamera3:ViewportPointToRay(
              getMouseLocation3.X, getMouseLocation3.Y
            ).Direction
            local vectorToObjectSpace = currentCamera3.CFrame:VectorToObjectSpace(direction)
            local cframe6 = CFrame.lookAt(Vector3.zero, vectorToObjectSpace)
            local cframe7 = CFrame.lookAt(Vector3.zero, unit)
            local v403 = cframe7 * cframe6:Inverse()
            local v404 = CFrame.new(position7) * v403

            currentCamera3.CFrame = currentCamera3.CFrame:Lerp(
              v404, math.clamp(v45.aimSmooth, 0.02, 1)
            )
          end
        end
      end

      if v45.triggerbot and currentCamera3 and now19 - v392 > 0.09 then
        local getMouseLocation4 = userInputService:GetMouseLocation()
        local viewportPointToRay = currentCamera3:ViewportPointToRay(
          getMouseLocation4.X, getMouseLocation4.Y
        )

        local raycastParams2 = RaycastParams.new()
        raycastParams2.FilterType = Enum.RaycastFilterType.Exclude
        raycastParams2.FilterDescendantsInstances = { instance43 }

        local raycast2 = workspace:Raycast(
          viewportPointToRay.Origin, viewportPointToRay.Direction * 500, raycastParams2
        )

        if raycast2 and raycast2.Instance then
          local model = raycast2.Instance:FindFirstAncestorOfClass("Model")
          local getPlayerFromCharacter2 = model and players:GetPlayerFromCharacter(model)

          if getPlayerFromCharacter2 and f70(getPlayerFromCharacter2) then
            local humanoid5 = model:FindFirstChildOfClass("Humanoid")

            if humanoid5 and humanoid5.Health > 0 then
              v392 = now19
              pcall(function()
                if type(mouse1click) == "function" then
                  mouse1click()
                end
              end)
            end
          end
        end
      end

      if humanoid4 then
        if v45.walkSpeedOn then
          humanoid4.WalkSpeed = v45.walkSpeed
        end

        if v45.jumpPowerOn then
          humanoid4.JumpPower = v45.jumpPower
        end
      end

      if v45.noclip and instance43 then
        for _, value105 in ipairs(instance43:GetDescendants()) do
          if value105:IsA("BasePart") then
            value105.CanCollide = false
          end
        end
      end

      if v45.fly and v401 and currentCamera3 then
        if not instance5 or instance5.Parent ~= v401 then
          if instance5 then
            instance5:Destroy()
          end

          if instance6 then
            instance6:Destroy()
          end

          instance5 = Instance.new("BodyVelocity", v401)
          instance5.MaxForce = Vector3.new(900000, 900000, 900000)

          instance6 = Instance.new("BodyGyro", v401)
          instance6.MaxTorque = Vector3.new(900000, 900000, 900000)
          instance6.P = 90000
        end

        local zero = Vector3.zero

        if userInputService:IsKeyDown(Enum.KeyCode.W) then
          zero = zero + currentCamera3.CFrame.LookVector
        end

        if userInputService:IsKeyDown(Enum.KeyCode.S) then
          zero = zero - currentCamera3.CFrame.LookVector
        end

        if userInputService:IsKeyDown(Enum.KeyCode.A) then
          zero = zero - currentCamera3.CFrame.RightVector
        end

        if userInputService:IsKeyDown(Enum.KeyCode.D) then
          zero = zero + currentCamera3.CFrame.RightVector
        end

        if userInputService:IsKeyDown(Enum.KeyCode.Space) then
          zero = zero + Vector3.new(0, 1, 0)
        end

        if userInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
          zero = zero - Vector3.new(0, 1, 0)
        end

        local instance44 = instance5
        instance44.Velocity = zero.Magnitude > 0 and zero.Unit * v45.flySpeed or Vector3.zero

        instance6.CFrame = currentCamera3.CFrame
      else
        if instance5 then
          local instance45 = instance5
          instance45:Destroy()
          instance5 = nil
        end

        if instance6 then
          local instance46 = instance6
          instance46:Destroy()
          instance6 = nil
        end
      end

      local uiBlur2 = frame19.Visible and v45.uiBlur
        and (not create or create.PlaybackState ~= Enum.PlaybackState.Playing)

      if uiBlur2 then
        local whubUIBlur2 = lighting:FindFirstChild("Whub_UIBlur")
        local rounded5 = math.floor((v45.uiBlurPct or 40) * 0.56 + 0.5)

        if rounded5 > 0 then
          local v405 = not whubUIBlur2 or not whubUIBlur2:IsA("BlurEffect")

          if v405 then
            local whubUIBlur3 = Instance.new("BlurEffect")
            whubUIBlur3.Name = "Whub_UIBlur"
            whubUIBlur3.Size = rounded5
            whubUIBlur3.Enabled = true
            whubUIBlur3.Parent = lighting
          elseif not whubUIBlur2.Enabled or math.abs(whubUIBlur2.Size - rounded5) > 1 then
            whubUIBlur2.Enabled = true
            whubUIBlur2.Size = rounded5
          end
        end
      end
    end))
  end
end

local list36 = {
  {
    Id = "universal",
    Name = "Universal",
    Subtitle = "Any Place • Aimbot, Triggerbot, Speed, Fly, Noclip",
    PlaceIds = {},
    Tag = "UNIVERSAL",
    Featured = true,
    Image = v20 ~= "" and v20 or v19,
    Launch = function()
      makeTextButton7()
      return true
    end,
  },
  {
    Id = "brookhaven",
    Name = "Brookhaven RP",
    Subtitle = "PlaceId: 4924922222 • Skin Stealer, Houses, Cars, Bank Auto-Rob",
    PlaceIds = { 4924922222 },
    Tag = "DEDICATED",
    Image = "rbxthumb://type=GameIcon&id=1686885941&w=512&h=512",
    Launch = function()
      makeTextButton7("brookhaven")
      return true
    end,
  },
  {
    Id = "block_mayhem",
    Name = "Block Mayhem",
    Subtitle = "PlaceId: 116748614576884 • Auto Farm, Infinite Money, Auto Upgrade",
    PlaceIds = { 116748614576884, 13532560830, 75270037454060 },
    Tag = "DEDICATED",
    Image = "rbxthumb://type=GameIcon&id=10789188892&w=512&h=512",
    Launch = function()
      makeTextButton7("block_mayhem")
      return true
    end,
  },
  {
    Id = "phonk_chess",
    Name = "Phonk Chess",
    Subtitle = "PlaceId: 98440368952605 • Best Move #1 (Green) & #2 (Yellow) Glow",
    PlaceIds = { 98440368952605 },
    Tag = "DEDICATED",
    Image = "rbxthumb://type=GameIcon&id=10786884968&w=512&h=512",
    Launch = function()
      makeTextButton7("phonk_chess")
      return true
    end,
  },
}

local function f72()
  local placeId = game.PlaceId

  for _, value106 in ipairs(list36) do
    for _, value107 in ipairs(value106.PlaceIds) do
      if value107 == placeId then
        return value106
      end
    end
  end

  return nil
end

function findFirstChild3(p139)
  local instance47 = waitForChild()
  local v406 = p139 == true
  local v407 = v406

  if not v406 then
    local v408 = environment.__WHUB_HUB_ACTIVE == true
    local v409 = v408

    if v408 then
      local instance48 = instance47
      v409 = instance48:FindFirstChild("Whub_MainUI") ~= nil
    end

    v407 = v409
  end

  local whubLauncher = instance47:FindFirstChild("Whub_Launcher")

  if whubLauncher then
    whubLauncher:Destroy()
  end

  local whubLauncher2 = Instance.new("ScreenGui")
  whubLauncher2.Name = "Whub_Launcher"
  whubLauncher2.IgnoreGuiInset = true
  whubLauncher2.ResetOnSpawn = false
  whubLauncher2.DisplayOrder = 999

  pcall(function()
    if syn and syn.protect_gui then
      syn.protect_gui(whubLauncher2)
    end
  end)
  whubLauncher2.Parent = instance47
  makeTextButton3(whubLauncher2)
  makeBlurEffect(true, 40)
  local v410 = f12()
  local lowest6 = math.min(640, math.floor(v410.X * 0.94))
  local lowest7 = math.min(464, math.floor(v410.Y * 0.88))

  local frame64 = Instance.new("Frame")
  frame64.AnchorPoint = Vector2.new(0.5, 0.5)
  frame64.Position = UDim2.new(0.5, 0, 0.5, 0)
  frame64.Size = UDim2.fromOffset(lowest6, lowest7)
  frame64.BackgroundColor3 = textLabel.Bg
  frame64.ClipsDescendants = false
  frame64.BorderSizePixel = 0
  frame64.Parent = whubLauncher2

  getUiCorner(frame64, 12, textLabel.Border, 0.25)
  local scale5 = makeScale(frame64)
  makeTextButton5(frame64, 540, 390, 920, 680)

  local frame65 = Instance.new("Frame")
  frame65.Size = UDim2.new(1, 0, 0, 54)
  frame65.BackgroundTransparency = 1
  frame65.Parent = frame64

  connect(frame64, frame65)

  local frame66 = Instance.new("Frame")
  frame66.Position = UDim2.new(0, 0, 1, -1)
  frame66.Size = UDim2.new(1, 0, 0, 1)
  frame66.BackgroundColor3 = textLabel.Line
  frame66.BorderSizePixel = 0
  frame66.Parent = frame65

  makeLabel(frame65, UDim2.fromOffset(16, 10), UDim2.fromOffset(34, 34), 8)

  makeTextLabel(
    frame65, "Whub", UDim2.fromOffset(58, 10), UDim2.fromOffset(160, 18), Enum.FontWeight.Bold,
    16, textLabel.Text
  )
  makeTextLabel(
    frame65, "GAME SELECTOR  " .. "•" .. "  " .. f14(), UDim2.fromOffset(58, 29),
    UDim2.fromOffset(260, 12), Enum.FontWeight.Medium, 10, textLabel.SubText, nil, true
  )

  local flag17 = false
  local flag18 = false

  makeTextButton(frame65, UDim2.new(1, -16, 0.5, 0), function()
    makeTextButton4(
      frame64, "Close Launcher?", "Are you sure you want to close Whub Launcher?", "Close",
      function()
        flag17 = true
        flag18 = true
        local whubMainUI3 = instance47:FindFirstChild("Whub_MainUI")
        local whubInputBlocker3 = whubMainUI3 and whubMainUI3:FindFirstChild("WhubInputBlocker")

        if not (whubInputBlocker3 and whubInputBlocker3.Visible == true) then
          makeBlurEffect(false, 0)
        end

        create3(frame64, scale5, function() whubLauncher2:Destroy() end)
      end
    )
  end)

  local frame67 = Instance.new("Frame")
  frame67.AnchorPoint = Vector2.new(0, 1)
  frame67.Position = UDim2.new(0, 0, 1, 0)
  frame67.Size = UDim2.new(1, 0, 0, 34)
  frame67.BackgroundTransparency = 1
  frame67.BorderSizePixel = 0
  frame67.Parent = frame64

  local frame68 = Instance.new("Frame")
  frame68.Size = UDim2.new(1, 0, 0, 1)
  frame68.BackgroundColor3 = textLabel.Line
  frame68.BorderSizePixel = 0
  frame68.Parent = frame67

  local textLabel42 = makeTextLabel(
    frame67, "Credits: Whub Team  •  t.me/WhubRoblox", UDim2.fromOffset(16, 0),
    UDim2.new(1, -48, 1, 0), Enum.FontWeight.Medium, 10, textLabel.Muted, nil, true
  )

  local function f73(text36, textColor33)
    textLabel42.Text = text36
    textLabel42.TextColor3 = textColor33 or textLabel.Chrome
  end

  local tab = f72()
  local name5 = tab and tab.Name or "Place #" .. tostring(game.PlaceId)

  local frame69 = Instance.new("Frame")
  frame69.Position = UDim2.fromOffset(16, 68)
  frame69.Size = UDim2.new(1, -32, 0, 90)
  frame69.BackgroundColor3 = textLabel.Card
  frame69.BorderSizePixel = 0
  frame69.Parent = frame64

  getUiCorner(frame69, 10, textLabel.Border, 0.3)

  local imageLabel7 = Instance.new("ImageLabel")
  imageLabel7.Position = UDim2.fromOffset(10, 10)
  imageLabel7.Size = UDim2.fromOffset(70, 70)
  imageLabel7.BackgroundColor3 = textLabel.Elem
  imageLabel7.Image = "rbxthumb://type=GameIcon&id=" .. tostring(game.GameId) .. "&w=512&h=512"
  imageLabel7.ScaleType = Enum.ScaleType.Crop
  imageLabel7.Parent = frame69

  Instance.new("UICorner", imageLabel7).CornerRadius = UDim.new(0, 8)
  local v411 = tab and "DETECTED PLACE" or "CURRENT PLACE"
  local udim21 = UDim2.fromOffset(92, 12)
  local udim22 = UDim2.fromOffset(140, 13)
  local fontWeight7 = Enum.FontWeight
  local textLabel43 = textLabel

  makeTextLabel(
    frame69, v411, udim21, udim22, fontWeight7.Bold, 10, textLabel43.SubText, nil, true
  )

  local frame70 = Instance.new("Frame")
  frame70.Position = UDim2.fromOffset(220, 10)
  frame70.Size = UDim2.fromOffset(tab and 72 or 94, 18)
  frame70.BackgroundColor3 = tab and Color3.fromRGB(20, 42, 28) or Color3.fromRGB(46, 18, 22)
  frame70.BorderSizePixel = 0
  frame70.Parent = frame69

  getUiCorner(frame70, 5, tab and textLabel.Ok or textLabel.Err, 0.45)
  local v412 = tab and "Support" or "Not Support"
  local udim23 = UDim2.fromOffset(0, 0)
  local udim24 = UDim2.fromScale(1, 1)

  makeTextLabel(
    frame70, v412, udim23, udim24, Enum.FontWeight.Bold, 10,
    tab and textLabel.Ok or textLabel.Err, Enum.TextXAlignment.Center
  )

  local textLabel44 = makeTextLabel(
    frame69, tab and tab.Name or name5, UDim2.fromOffset(92, 31), UDim2.new(1, -264, 0, 20),
    Enum.FontWeight.Bold, 16, textLabel.Text
  )
  textLabel44.TextTruncate = Enum.TextTruncate.AtEnd

  if not tab then
    task.spawn(function()
      local text37 = f23()

      if textLabel44 and textLabel44.Parent then
        textLabel44.Text = text37
      end
    end)
  end

  makeTextLabel(
    frame69, "PlaceId: " .. tostring(game.PlaceId), UDim2.fromOffset(92, 54),
    UDim2.new(1, -264, 0, 20), Enum.FontWeight.Medium, 11, textLabel.SubText, nil, true
  )

  local textButton28 = Instance.new("TextButton")
  textButton28.AnchorPoint = Vector2.new(1, 0.5)
  textButton28.Position = UDim2.new(1, -12, 0.5, tab and -16 or 0)
  textButton28.Size = UDim2.fromOffset(152, 32)
  textButton28.BackgroundColor3 = textLabel.Chrome
  textButton28.Text = tab and "Launch" or "Launch Universal"
  textButton28.TextColor3 = textLabel.Black
  textButton28.AutoButtonColor = false

  f8(textButton28, Enum.FontWeight.Bold, 12)
  textButton28.Parent = frame69
  Instance.new("UICorner", textButton28).CornerRadius = UDim.new(0, 7)

  local function f74()
    if flag18 or not tab or not f1() then
      return
    end

    flag18 = true
    flag17 = true
    create3(frame64, scale5, function()
      whubLauncher2:Destroy()

      if not f1() then
        return
      end

      makeScreenGui("LOADING " .. string.upper(tab.Name), "MOUNTING MODULES")

      if not f1() then
        return
      end

      tab.Launch(f73)
    end)
  end

  local function f75()
    if flag18 or not f1() then
      return
    end

    flag18 = true
    flag17 = true
    create3(frame64, scale5, function()
      whubLauncher2:Destroy()

      if not f1() then
        return
      end

      makeScreenGui("LOADING UNIVERSAL", "MOUNTING MODULES")

      if not f1() then
        return
      end

      makeTextButton7()
    end)
  end

  textButton28.MouseButton1Click:Connect(function()
    if tab then
      f74()
    else
      f75()
    end
  end)

  if tab then
    local textButton29 = Instance.new("TextButton")
    textButton29.AnchorPoint = Vector2.new(1, 0.5)
    textButton29.Position = UDim2.new(1, -12, 0.5, 18)
    textButton29.Size = UDim2.fromOffset(152, 26)
    textButton29.BackgroundColor3 = textLabel.Elem
    textButton29.Text = "Open Universal"
    textButton29.TextColor3 = textLabel.SubText
    textButton29.AutoButtonColor = false

    f8(textButton29, Enum.FontWeight.SemiBold, 11)
    textButton29.Parent = frame69
    Instance.new("UICorner", textButton29).CornerRadius = UDim.new(0, 7)
    textButton29.MouseButton1Click:Connect(f75)

    if not v407 then
      if f2() then
        textButton28.Text = "Fast Launching..."
        task.defer(function()
          if not flag17 and not flag18 and f1() then
            f74()
          end
        end)
      else
        task.spawn(function()
          for i15 = 10, 1, -1 do
            if flag17 or flag18 or not whubLauncher2 or not whubLauncher2.Parent or not f1() then
              return
            end

            textButton28.Text = "Auto Launch (" .. tostring(i15) .. "s)"
            f73("Auto-launching " .. tab.Name .. " in " .. tostring(i15)
              .. "s (click Launch now or Open Universal)", textLabel.Ok)
            task.wait(1)
          end

          local v413 = not flag17
          local v414 = v413

          if v413 then
            local parent11 = not flag18 and whubLauncher2 and whubLauncher2.Parent and f1()
            v414 = parent11
          end

          if v414 then
            f74()
          end
        end)
      end
    end
  end

  makeTextLabel(
    frame64, "SUPPORTED PLACES", UDim2.fromOffset(16, 170), UDim2.fromOffset(240, 16),
    Enum.FontWeight.Bold, 11, textLabel.Text
  )

  local scrollingFrame4 = Instance.new("ScrollingFrame")
  scrollingFrame4.Position = UDim2.fromOffset(14, 188)
  scrollingFrame4.Size = UDim2.new(1, -28, 1, -230)
  scrollingFrame4.BackgroundTransparency = 1
  scrollingFrame4.ScrollBarThickness = 2
  scrollingFrame4.ScrollBarImageColor3 = textLabel.Border
  scrollingFrame4.AutomaticCanvasSize = Enum.AutomaticSize.Y
  scrollingFrame4.CanvasSize = UDim2.fromOffset(0, 0)
  scrollingFrame4.BorderSizePixel = 0
  scrollingFrame4.Parent = frame64

  local instance49 = Instance.new("UIPadding", scrollingFrame4)
  instance49.PaddingLeft = UDim.new(0, 2)
  instance49.PaddingRight = UDim.new(0, 2)
  instance49.PaddingTop = UDim.new(0, 2)
  instance49.PaddingBottom = UDim.new(0, 4)

  local instance50 = Instance.new("UIGridLayout", scrollingFrame4)
  instance50.CellSize = UDim2.new(0.5, -5, 0, 116)
  instance50.CellPadding = UDim2.fromOffset(10, 10)
  instance50.SortOrder = Enum.SortOrder.LayoutOrder

  local flag19 = false
  local connect7

  whubLauncher2.Destroying:Connect(function()
    if connect7 then
      pcall(function() connect7:Disconnect() end)
      connect7 = nil
    end
  end)

  local function f76()
    return 'if not getgenv().__WHUB_RAN then loadstring(game:HttpGet("https://raw.githubusercontent.com/dertonware/Whub/main/whub.lua"))() end'
  end

  local function f77()
  end

  local teleportInitFailed = teleportService.TeleportInitFailed
  local v415, name6
  local textButton30

  connect7 = teleportInitFailed:Connect(function(p140, p141, p142)
    if p140 ~= localPlayer or not v415 then
      return
    end

    if not flag19 then
      flag19 = true
      local ok56 = pcall(function() teleportService:TeleportAsync(v415, { localPlayer }) end)

      if ok56 then
        return
      end
    end

    local instance51 = textButton30
    local v416 = name6 or "place"
    local v417 = "https://www.roblox.com/games/"
    local v418 = v417 .. tostring(v415)

    v415 = nil
    textButton30 = nil
    name6 = nil
    flag19 = false

    if instance51 and instance51.Parent then
      instance51.Text = "Teleport"
    end

    f73(
      "Teleport blocked by Roblox (" .. tostring(p141.Name) .. ") — link copied for " .. v416,
      textLabel.Err
    )
  end)

  for index7, value108 in ipairs(list36) do
    local v419 = value108.Featured == true

    local frame71 = Instance.new("Frame")
    frame71.BackgroundColor3 = textLabel.Card
    frame71.BorderSizePixel = 0
    frame71.LayoutOrder = index7
    frame71.Parent = scrollingFrame4

    getUiCorner(frame71, 10, v419 and textLabel.Chrome or textLabel.Line, v419 and 0.78 or 0.25)

    local imageLabel8 = Instance.new("ImageLabel")
    imageLabel8.Position = UDim2.fromOffset(10, 10)
    imageLabel8.Size = UDim2.fromOffset(54, 54)
    imageLabel8.BackgroundColor3 = textLabel.Elem
    imageLabel8.Image = value108.Image
    imageLabel8.ScaleType = Enum.ScaleType.Crop
    imageLabel8.Parent = frame71

    Instance.new("UICorner", imageLabel8).CornerRadius = UDim.new(0, 8)
    local tag = value108.Tag
    makeTextLabel(
      frame71, tag, UDim2.fromOffset(74, 10), UDim2.new(1, -84, 0, 12), Enum.FontWeight.Bold, 9,
      v419 and textLabel.SubText or textLabel.Muted, nil, true
    )

    local textLabel45 = makeTextLabel(
      frame71, value108.Name, UDim2.fromOffset(74, 23), UDim2.new(1, -84, 0, 18),
      Enum.FontWeight.Bold, 14, textLabel.Text
    )
    textLabel45.TextTruncate = Enum.TextTruncate.AtEnd

    local textLabel46 = makeTextLabel(
      frame71, value108.Subtitle, UDim2.fromOffset(74, 41), UDim2.new(1, -84, 0, 26),
      Enum.FontWeight.Medium, 10, textLabel.SubText
    )
    textLabel46.TextWrapped = true

    local v420 = #value108.PlaceIds == 0

    for _, value109 in ipairs(value108.PlaceIds) do
      if value109 == game.PlaceId then
        v420 = true
        break
      end
    end

    local textButton31 = Instance.new("TextButton")
    textButton31.AnchorPoint = Vector2.new(0, 1)
    textButton31.Position = UDim2.new(0, 10, 1, -10)
    textButton31.Size = UDim2.new(1, -20, 0, 28)
    textButton31.BackgroundColor3 = textLabel.Elem
    textButton31.Text = v420 and "Launch" or "Teleport"
    textButton31.TextColor3 = textLabel.Text
    textButton31.AutoButtonColor = false

    f8(textButton31, Enum.FontWeight.SemiBold, 12)
    textButton31.Parent = frame71
    Instance.new("UICorner", textButton31).CornerRadius = UDim.new(0, 7)

    textButton31.MouseEnter:Connect(function()
      tweenService:Create(textButton31, TweenInfo.new(0.12), {
        BackgroundColor3 = textLabel.Hover,
      }):Play()
    end)
    textButton31.MouseLeave:Connect(function()
      tweenService:Create(textButton31, TweenInfo.new(0.12), {
        BackgroundColor3 = textLabel.Elem,
      }):Play()
    end)
    textButton31.MouseButton1Click:Connect(function()
      if flag18 then
        return
      end

      local v421

      if not v420 and value108.PlaceIds[1] then
        flag17 = true
        v421 = value108.PlaceIds[1]
        textButton30 = textButton31
        v415 = v421
        name6 = value108.Name
        flag19 = false
        textButton31.Text = "Teleporting..."
        f73(
          "Teleporting to " .. value108.Name .. " (" .. tostring(v421) .. ")...", textLabel.Ok
        )
        task.spawn(function()
          local ok57, result34 = pcall(
            function() teleportService:Teleport(v421, localPlayer) end
          )

          if not ok57 then
            local ok58 = pcall(function()
              teleportService:TeleportAsync(v421, { localPlayer })
            end)

            if not ok58 then
              local v422 = nil
              v415 = v422
              textButton30 = nil

              if textButton31 and textButton31.Parent then
                textButton31.Text = "Teleport"
              end

              f15("https://www.roblox.com/games/" .. tostring(v421))
              f73(
                "Teleport failed (" .. tostring(result34) .. ") — link copied", textLabel.Err
              )
            end
          end
        end)
        return
      end

      flag17 = true
      flag18 = true
      create3(frame64, scale5, function()
        whubLauncher2:Destroy()
        makeScreenGui("LOADING " .. string.upper(value108.Name), "MOUNTING MODULES")
        value108.Launch(f73)
      end)
    end)
  end
end

findFirstChild3()

-- https://leakd.fr
