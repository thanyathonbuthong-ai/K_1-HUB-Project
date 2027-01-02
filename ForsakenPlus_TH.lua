-- Forsaken Plus Made by Naiko Scripts --
-- Copies of this script must contain the original credits and be open source --
-- Thai menu translation: only display text was localised, credits above are unchanged --

if workspace.DistributedGameTime < 4 then
	task.wait(4 - workspace.DistributedGameTime)
end

if game.CoreGui:FindFirstChild("Plus") then
    return warn("Script already running")
elseif game.GameId == 6331902150 or game.GameId == 7464167604 or workspace:GetAttribute("ServerType") then
	Instance.new("BoolValue", game.CoreGui).Name = "Plus"
else
	return warn("Incorrect game")
end

game:GetService("Players").LocalPlayer.Idled:Connect(function()
	game:GetService("VirtualUser"):ClickButton2(Vector2.new())
end)

-- General Variables --

Version = "2.24"
Players = game:GetService("Players")
LocalPlayer = Players.LocalPlayer
LocalCharacter = LocalPlayer.Character
LocalHumanoid = LocalCharacter and (LocalCharacter:FindFirstChildOfClass("Humanoid") or LocalCharacter:WaitForChild("Humanoid",2)) or nil
LocalHead = LocalCharacter and (LocalCharacter:FindFirstChild("Head") or LocalCharacter:WaitForChild("Head",2)) or nil
LocalRoot = LocalCharacter and ((LocalHumanoid and LocalHumanoid.RootPart) or LocalCharacter:FindFirstChild("HumanoidRootPart") or LocalCharacter:WaitForChild("HumanoidRootPart",2)) or nil
LocalAnimator = LocalHumanoid and (LocalHumanoid:FindFirstChildOfClass("Animator") or LocalHumanoid:WaitForChild("Animator",2)) or nil
SpeedMultipliers = LocalCharacter and (LocalCharacter:FindFirstChild("SpeedMultipliers")) or nil
ResistanceMultipliers = LocalCharacter and (LocalCharacter:FindFirstChild("ResistanceMultipliers")) or nil
FOVMultipliers = LocalCharacter and (LocalCharacter:FindFirstChild("FOVMultipliers")) or nil
MarketplaceService = game:GetService("MarketplaceService")
ReplicatedStorage = game:GetService("ReplicatedStorage")
UserInputService = game:GetService("UserInputService")
TextChatService = game:GetService("TextChatService")
PhysicsService = game:GetService("PhysicsService")
TweenService = game:GetService("TweenService")
GroupService = game:GetService("GroupService")
HttpService = game:GetService("HttpService")
LogService = game:GetService("LogService")
RunService = game:GetService("RunService")
StarterGui = game:GetService("StarterGui")
GuiService = game:GetService("GuiService")
Lighting = game:GetService("Lighting")
CoreGui = game:GetService("CoreGui")
Debris = game:GetService("Debris")
PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui",20)
MainUI = assert(PlayerGui:FindFirstChild("MainUI") or PlayerGui:WaitForChild("MainUI",120),"Could Not Find The MainUI")
PlayerData = LocalPlayer:FindFirstChild("PlayerData") or LocalPlayer:WaitForChild("PlayerData",20)
PlusFolderSettings = Instance.new("Folder")
SideBar = assert(MainUI:FindFirstChild("Sidebar") or MainUI:WaitForChild("Sidebar",20),"Failed To Get Sidebar")
Buttons = assert(SideBar:FindFirstChild("Buttons") or SideBar:FindFirstChild("Middle") or SideBar:FindFirstChild("Stats",true) and SideBar:FindFirstChild("Stats",true).Parent or SideBar:WaitForChild("Buttons",4) or SideBar:WaitForChild("Middle",4),"Failed To Get Buttons")
MainButton = assert(Buttons:FindFirstChild("Settings") or Buttons:FindFirstChild("Stats") or Buttons:WaitForChild("Settings",4) or Buttons:FindFirstChild("Stats") or Buttons:WaitForChild("Stats",4),"Failed To Get Main Button")
SidePlusButton = MainButton and MainButton:Clone()
PlusButton = assert(SidePlusButton and SidePlusButton:FindFirstChild("Button"),"Failed To Get Plus Button")
PulloutFramePlus = SidePlusButton and SidePlusButton:FindFirstChild("PulloutHolder") and SidePlusButton.PulloutHolder:FindFirstChild("PulloutFrame")
SettingsMenu = MainUI:FindFirstChild("SettingsScreen") or MainUI:WaitForChild("SettingsScreen", 20)
NewUIVersion = not PulloutFramePlus
NewSettingsVersion = ReplicatedStorage:FindFirstChild("CategoryButton",true) and true or (SettingsMenu and not SettingsMenu:FindFirstChild("SettingsContainer",true))
TempUI = PlayerGui:FindFirstChild("TemporaryUI") or PlayerGui:WaitForChild("TemporaryUI",5)
PlusMenu = nil
PlayersFolder = workspace:FindFirstChild("Players")
KillersFolder = PlayersFolder and PlayersFolder:FindFirstChild("Killers")
SurvivorsFolder = PlayersFolder and PlayersFolder:FindFirstChild("Survivors")
RagdollsFolder = workspace:FindFirstChild("Ragdolls")
Hitboxes = workspace:FindFirstChild("Hitboxes")
AbilityContainer = MainUI:FindFirstChild("AbilityContainer")
AssetsFolder = ReplicatedStorage:FindFirstChild("Assets") or ReplicatedStorage:WaitForChild("Assets",3)
SkinsAssets = AssetsFolder and AssetsFolder:FindFirstChild("Skins")
SurvivorAssets = AssetsFolder and AssetsFolder:FindFirstChild("Survivors")
KillerAssets = AssetsFolder and AssetsFolder:FindFirstChild("Killers")
MinigamesFolder = ReplicatedStorage:FindFirstChild("Minigames",true)
FlowGame = MinigamesFolder and (MinigamesFolder:FindFirstChild("FlowGame",true) or MinigamesFolder:FindFirstChild("FlowBoard"))
LockBoard = MinigamesFolder and MinigamesFolder:FindFirstChild("LockBoard")
ConnectBoard = MinigamesFolder and MinigamesFolder:FindFirstChild("ConnectBoard")
StatusEffects = ReplicatedStorage:FindFirstChild("StatusEffects",true)
Network = ReplicatedStorage:FindFirstChild("Modules") and (ReplicatedStorage:FindFirstChild("Modules"):FindFirstChild("Network",true) and ReplicatedStorage:FindFirstChild("Modules"):FindFirstChild("Network",true):FindFirstChild("Network")) or ReplicatedStorage:FindFirstChild("Modules"):FindFirstChild("Network",true) or nil
NetworkEvent = Network and Network:FindFirstChildWhichIsA("RemoteEvent",true)
NetworkFunction = Network and Network:FindFirstChildWhichIsA("RemoteFunction",true)
NetworkUnreliable = Network and Network:FindFirstChildWhichIsA("UnreliableRemoteEvent",true)
InGame = workspace:FindFirstChild("Map") and workspace:FindFirstChild("Map"):FindFirstChild("Ingame")
GameMap = InGame and InGame:FindFirstChild("Map") or nil
RoundEvent = Instance.new("BindableEvent")
local BindableShouldStop = Instance.new("BindableEvent")
local UIScale = Instance.new("UIScale")
IsUnderground,IsFixingGenerator,WarnedAboutFilesCompatability = false,false,false
AllSounds,OverriddenAnimations,AllAnimations,Values = {},{},{["Default Roblox"] = {["Idle"] = "http://www.roblox.com/asset/?id=180435571",["Walk"] = "http://www.roblox.com/asset/?id=180426354",["Run"] = "http://www.roblox.com/asset/?id=180426354"}},{}
local ModulesOptions,SoundCache,LastTrack,NoliConfig,LastButtonState,GetAnimationType,LastAnimOriginalUsed,UpdateAnim,CanPlayOverrideAnim,CurrentQTEAzure,TeleportSound,GetFunction
ColorPresets = {["White"] = Color3.fromRGB(255,255,255),["Teal"] = Color3.fromRGB(3,252,157),["Green"] = Color3.fromRGB(0,255,0),["Light Green"] = Color3.fromRGB(191, 255, 191),["Purple"] = Color3.fromRGB(158, 0, 179),["Red"] = Color3.fromRGB(255,0,0),["Candy"] = Color3.fromRGB(255, 64, 77),["Blue"] = Color3.fromRGB(0,0,255),["Cyan"] = Color3.fromRGB(0,255,255),["Gold"] = Color3.fromRGB(255,215,0),["Orange"] = Color3.fromRGB(255,135,15)}
IgnoreKeybinds = {"W", "A", "S", "D"}
GameVersionForScript = "2026-12-31"
-- Thai labels for dropdown options (display only; stored values are unchanged) --
ThaiOptionLabels = {
    ["Automatic"] = "อัตโนมัติ",
    ["Animation"] = "แอนิเมชัน",
    ["Sound"] = "เสียง",
    ["Original"] = "ปกติ",
    ["Realistic"] = "สมจริง",
    ["Semi-Realistic"] = "กึ่งสมจริง",
    ["Infinite"] = "ไม่จำกัด",
    ["Default Roblox"] = "ค่าเริ่มต้นของ Roblox",
    ["Character Name"] = "ชื่อตัวละคร",
    ["Display/Username"] = "ชื่อที่แสดง/ยูเซอร์เนม",
    ["Username Only"] = "ยูเซอร์เนมเท่านั้น",
    ["Red"] = "แดง",
    ["Orange"] = "ส้ม",
    ["Purple"] = "ม่วง",
    ["Gold"] = "ทอง",
    ["Green"] = "เขียว",
    ["Cyan"] = "ฟ้า",
    ["Blue"] = "น้ำเงิน",
    ["White"] = "ขาว",
    ["PC"] = "PC",
    ["Mobile"] = "มือถือ",
    ["Console"] = "คอนโซล",
    ["Nothing"] = "ไม่แสดง",
    ["None"] = "ไม่มี",
}

local FeatureLoadout; FeatureLoadout = {
    ["EnviromentFunctions"] = {
          ["TabAttributes"] = {
            ["DisplayTitle"] = "Script Made by Naiko Scripts | " .. tostring(Version),
            ["LayoutOrder"] = 666
        },
        ["hookmetamethod"] = {
            ["DisplayDescription"] = " ",
            ["DisplayTitle"] = "hookmetamethod",
            ["LayoutOrder"] = 666,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = true,
            ["Requirement"] = true
        },
        ["getgc"] = {
            ["DisplayDescription"] = " ",
            ["DisplayTitle"] = "getgc",
            ["LayoutOrder"] = 666,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = true,
            ["Requirement"] = true
        },
        ["require"] = {
            ["DisplayDescription"] = " ",
            ["DisplayTitle"] = "require",
            ["LayoutOrder"] = 666,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = true,
            ["Requirement"] = true
        },
        ["files"] = {
            ["DisplayDescription"] = " ",
            ["DisplayTitle"] = "files",
            ["LayoutOrder"] = 666,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = true,
            ["Requirement"] = true
        },
        ["OfficialGame"] = {
            ["DisplayDescription"] = " ",
            ["DisplayTitle"] = "เกมหลัก",
            ["LayoutOrder"] = 666,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = game.GameId == 6331902150 or game.GameId == 7464167604 or game.GameId == 7919224306,
            ["Requirement"] = true
        },
        ["PrivateServer"] = {
            ["DisplayDescription"] = " ",
            ["DisplayTitle"] = "เซิร์ฟเวอร์ส่วนตัว",
            ["LayoutOrder"] = 666,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = workspace:GetAttribute("ServerType") == "VIP",
            ["Requirement"] = true
        },
        ["PrivateServerOwner"] = {
            ["DisplayDescription"] = " ",
            ["DisplayTitle"] = "เซิร์ฟเวอร์ส่วนตัว",
            ["LayoutOrder"] = 666,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = workspace:GetAttribute("ServerOwnerID") == LocalPlayer.UserId,
            ["Requirement"] = true
        },
        ["NServer"] = {
            ["DisplayDescription"] = " ",
            ["DisplayTitle"] = "N Server",
            ["LayoutOrder"] = 666,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = (game.PlaceId == 83645629621104),
            ["Requirement"] = true
        },
        ["Computer"] = {
            ["DisplayDescription"] = " ",
            ["DisplayTitle"] = "คอมพิวเตอร์",
            ["LayoutOrder"] = 666,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = UserInputService.KeyboardEnabled,
            ["Requirement"] = true,
            ["OnLoop"] = function(self)
                self.Instance.Value = UserInputService.KeyboardEnabled
            end
        },
        ["AbilitiesUsedSupport"] = {
            ["DisplayDescription"] = " ",
            ["DisplayTitle"] = "AbilitiesUsedSupport",
            ["LayoutOrder"] = 666,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = game.GameId == 6331902150 or game.GameId == 7464167604 or game.GameId == 7919224306 or false,
            ["Requirement"] = true,
            ["CustomSetup"] = function(self)
                if not KillersFolder or GetValue("AbilitiesUsedSupport") then return end
                for i,Killer in KillersFolder:GetChildren() do
                    if Killer:GetAttribute("AbilitiesUsed") then
                        self.Value = true
                    end
                end
                KillersFolder.ChildAdded:Connect(function(Killer)
                    if Killer:GetAttribute("AbilitiesUsed") then
                        self.Value = true
                    end
                end)
            end
        },
    },

    ["Automation"] = {
        ["TabAttributes"] = {
            ["DisplayTitle"] = "อัตโนมัติ",
            ["LayoutOrder"] = 1,
            ["SidebarShown"] = true,
            ["Icon"] = "rbxassetid://99884888254676",
            ["Banner"] = "rbxassetid://3026934832"
        },
        ["AutoGeneratorPuzzle"] = {
            ["DisplayDescription"] = "แก้ปริศนา Generator อัตโนมัติ",
            ["DisplayTitle"] = "แก้ Generator(s) อัตโนมัติ",
            ["LayoutOrder"] = 1,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["ExtraData"] = {
                ["NodeDelay"] = 0.135,
                ["DelayedFinish"] = false
            },
            ["GenCheck"] = function(self)
                return not self.Solving or not LocalCharacter or not (GetValue("AutoGeneratorPuzzle"))
            end,
            ["GetEffectiveCooldown"] = function(self)
                local Cooldown = tonumber(GetValue("GeneratorCooldown")) or 4
                local CooldownInstance = GetValue("GeneratorCooldown",true)
                local IsNear = self:IsPlayersNear(32)
                local SpeedValue = CooldownInstance and tonumber(CooldownInstance:GetAttribute("SpeedValue")) or 1.5
                local GenCD = Cooldown
                if not IsNear and GetValue("SpeedUpCooldown") then
                    GenCD = math.min(SpeedValue,Cooldown)
                end
                return math.max(tonumber(GenCD) or Cooldown,0.1)
            end,
            ["GetDelay"] = function(self)
                local RNG = self.RNG
                if not RNG then
                    RNG = Random.new()
                    self.RNG = RNG
                end
                local GenCD = self:GetEffectiveCooldown()
                return RNG:NextNumber(GenCD - 0.1 * GenCD,GenCD + 0.1 * GenCD)
            end,
            ["GetStepDelay"] = function(self)
                local CooldownInstance = GetValue("GeneratorCooldown",true)
                local Nodes = CooldownInstance and tonumber(CooldownInstance:GetAttribute("CurrentNodes"))
                if Nodes and Nodes > 0 then
                    return math.max(self:GetEffectiveCooldown() / Nodes,0.005)
                end
                local Step = CooldownInstance and tonumber(CooldownInstance:GetAttribute("CurrentSpeed"))
                return math.max(Step or 0.05,0.01)
            end,
            ["IsPlayersNear"] = function(self,Distance)
                if LocalCharacter and LocalRoot then
                    for i,v in Players:GetPlayers() do
                        if v:GetAttribute("SpectateTargetUserId") == LocalPlayer.UserId or (v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") and (v.Character:FindFirstChild("HumanoidRootPart").Position-LocalRoot.Position).Magnitude < Distance) then
                            return true
                        end
                    end
                end
                return false
            end,
            ["IsAlive"] = function(self,Key)
                return self.Sessions ~= nil and self.Sessions[Key] ~= nil
            end,
            ["BlockInputs"] = function(self)
                self.InputBlockCount = (self.InputBlockCount or 0) + 1
                if self.InputBlocked then
                    return
                end
                self.InputBlocked = true
                local ContextActionService = self.ContextActionService
                if not ContextActionService then
                    ContextActionService = game:GetService("ContextActionService")
                    self.ContextActionService = ContextActionService
                end
                ContextActionService:BindActionAtPriority("GeneratorBlock",function()
                    return Enum.ContextActionResult.Sink
                end,false,10000,Enum.UserInputType.MouseButton1)
            end,
            ["UnblockInputs"] = function(self,Force)
                self.InputBlockCount = Force and 0 or math.max((self.InputBlockCount or 1) - 1,0)
                if self.InputBlockCount > 0 or not self.InputBlocked then
                    return
                end
                self.InputBlocked = false
                local ContextActionService = self.ContextActionService
                if not ContextActionService then
                    return
                end
                ContextActionService:UnbindAction("GeneratorBlock")
            end,
            ["BlockInputObject"] = function(self,Input)
                if not Input or Input.__Blocked then
                    return
                end
                Input.__Blocked = true
                if typeof(Input.__disableConsole) == "function" then
                    Input:__disableConsole()
                end
                local Connections = Input.__connections
                if typeof(Connections) == "table" then
                    for i,Connection in Connections do
                        if typeof(Connection) == "RBXScriptConnection" then
                            Connection:Disconnect()
                        end
                    end
                    table.clear(Connections)
                end
            end,
            ["GetGearsCount"] = function(self)
                if not self.GearsHandler then
                    local Module = ReplicatedStorage:FindFirstChild("GearsClientHandler", true)
                    if not Module then
                        return nil
                    end
                    self.GearsHandler = require(Module)
                end
                return self.GearsHandler:Get()
            end,
            ["SetLoadState"] = function(self,State)
                local PuzzleUI = PlayerGui:FindFirstChild("PuzzleUI")
                local Container = PuzzleUI and PuzzleUI:FindFirstChild("Container")
                local Holder = Container and Container:FindFirstChild("GridHolder")
                local Overlay = Holder and Holder:FindFirstChild("load")
                if not Overlay then
                    return
                end
                local Label = Overlay:FindFirstChild("TextButton")
                local Folder = Overlay:FindFirstChild("Folder")
                if State == "NeedsGears" then
                    if Label then
                        Label.Text = "ต้องใช้ Gears เพิ่ม"
                        Label.Position = UDim2.new(0.5,0,0.5,0)
                    end
                    for i,v in Folder:GetChildren() do
                        v.Visible = false
                    end
                else
                    if Label then
                        Label.Text = "กำลังแก้"
                        Label.Position = UDim2.new(0.5,0,0.6,0)
                    end
                    for i,v in Folder:GetChildren() do
                        v.Visible = true
                    end
                end
            end,
            ["LegacyLoop"] = function(self)
                if self.Solving or not GameMap then
                    return
                end
                for i,Object in GameMap:QueryDescendants("Model#Generator:has(#Main)") do
                    local Main = Object:FindFirstChild("Main")
                    if Main and (Main.Position - LocalRoot.Position).Magnitude < 6.7 then
                        local Remotes = Object:FindFirstChild("Remotes")
                        local Progress = Remotes and Object:FindFirstChild("Progress")
                        local RemoteEvent = Progress and Remotes:FindFirstChildOfClass("RemoteEvent")
                        if RemoteEvent and PlayerGui:FindFirstChild("PuzzleUI") then
                            task.spawn(function()
                                self.Solving = true
                                self:BlockInputs()
                                while PlayerGui:FindFirstChild("PuzzleUI") and not self:GenCheck() do
                                    local IsNear = self:IsPlayersNear(32)
                                    local GenCD = (not IsNear and GetValue("SpeedUpCooldown") and GetValue("GeneratorCooldown") > 2 and (GetValue("GeneratorCooldown",true):GetAttribute("MinValue"))) or GetValue("GeneratorCooldown")
                                    task.wait(self.RNG:NextNumber(GenCD - 0.1 * GenCD,GenCD + 0.1 * GenCD))
                                    if self:GenCheck() or not PlayerGui:FindFirstChild("PuzzleUI") then
                                        break
                                    end
                                    RemoteEvent:FireServer()
                                    PlaySound("puzzleDone",{["Parent"] = Object:FindFirstChild("Main")})
                                end
                                self.Solving = false
                                self:UnblockInputs()
                            end)
                        end
                        break
                    end
                end
            end,
            ["FindSession"] = function(self,Name,SessionId)
                local Module = self.Controller:GetMinigame(Name)
                if not Module then
                    return nil
                end
                return Module:FromSessionId(SessionId)
            end,
            ["WaitSession"] = function(self,Name,SessionId,Timeout)
                local WaitUntil = os.clock() + (Timeout or 2)
                local Session = self:FindSession(Name,SessionId)
                while (not Session or not Session.__input) and os.clock() < WaitUntil do
                    task.wait(0.05)
                    Session = self:FindSession(Name,SessionId)
                end
                return Session
            end,
            ["BuildFlowSolution"] = function(self,Size,Pairs)
                if #Pairs == 0 then
                    return nil
                end
                local Count = Size * Size
                local Neighbors,Dots = {},{}
                for Cell = 1,Count do
                    local Row = (Cell - 1) // Size + 1
                    local Column = (Cell - 1) % Size + 1
                    local List = {}
                    if Row > 1 then table.insert(List,Cell - Size) end
                    if Row < Size then table.insert(List,Cell + Size) end
                    if Column > 1 then table.insert(List,Cell - 1) end
                    if Column < Size then table.insert(List,Cell + 1) end
                    Neighbors[Cell] = List
                end
                for Index,Pair in Pairs do
                    local A,B = Pair[1],Pair[2]
                    if typeof(A) ~= "number" or typeof(B) ~= "number" or A == B or A < 1 or B < 1 or A > Count or B > Count or Dots[A] or Dots[B] then
                        return nil
                    end
                    Dots[A] = Index
                    Dots[B] = Index
                end
                local RNG = self.RNG
                if not RNG then
                    RNG = Random.new()
                    self.RNG = RNG
                end
                local function FindPath(A,B,Index,Used)
                    local Parent = {[A] = false}
                    local Queue = {A}
                    local Head = 1
                    while Head <= #Queue do
                        local Cell = Queue[Head]
                        Head += 1
                        if Cell == B then
                            local Path = {}
                            local Current = B
                            repeat
                                table.insert(Path,1,Current)
                                Current = Parent[Current]
                            until not Current
                            return Path
                        end
                        local List = Neighbors[Cell]
                        for i = #List,2,-1 do
                            local Swap = RNG:NextInteger(1,i)
                            List[i],List[Swap] = List[Swap],List[i]
                        end
                        for i,Next in List do
                            if Parent[Next] == nil and not Used[Next] and (Dots[Next] == nil or Dots[Next] == Index) then
                                Parent[Next] = Cell
                                table.insert(Queue,Next)
                            end
                        end
                    end
                    return nil
                end
                local Order = {}
                local LowerBound = 0
                for Index,Pair in Pairs do
                    local A,B = Pair[1],Pair[2]
                    LowerBound = LowerBound + math.abs((A - 1) // Size - (B - 1) // Size) + math.abs((A - 1) % Size - (B - 1) % Size) + 1
                end
                local Best,BestCells,BestLongest = nil,math.huge,math.huge
                local GreedyDeadline = os.clock() + 0.3
                for Attempt = 1,200 do
                    local Used,Paths = {},{}
                    for i = 1,#Pairs do
                        Order[i] = i
                    end
                    for i = #Order,2,-1 do
                        local Swap = RNG:NextInteger(1,i)
                        Order[i],Order[Swap] = Order[Swap],Order[i]
                    end
                    local Solved = true
                    for i,Index in Order do
                        local Path = FindPath(Pairs[Index][1],Pairs[Index][2],Index,Used)
                        if not Path then
                            Solved = false
                            break
                        end
                        Paths[Index] = Path
                        for i2,Cell in Path do
                            Used[Cell] = true
                        end
                    end
                    if Solved then
                        local Cells,Longest = 0,0
                        for i = 1,#Pairs do
                            local Length = #Paths[i]
                            Cells = Cells + Length
                            if Length > Longest then
                                Longest = Length
                            end
                        end
                        if Cells < BestCells or (Cells == BestCells and Longest < BestLongest) then
                            Best,BestCells,BestLongest = Paths,Cells,Longest
                        end
                        if BestCells <= LowerBound then
                            break
                        end
                    end
                    if os.clock() > GreedyDeadline then
                        break
                    end
                end
                if Best then
                    return Best
                end
                local function SolveChains(Randomize)
                    local Owner,Done,Chains = {},{},{}
                    for Index,Pair in Pairs do
                        Owner[Pair[1]] = Index
                        Owner[Pair[2]] = Index
                        Chains[Index] = {{Pair[1]},{Pair[2]}}
                        Done[Index] = false
                    end
                    local Nodes = 0
                    local Deadline = os.clock() + 1.2
                    local function Tip(Index,Side)
                        local Chain = Chains[Index][Side]
                        return Chain[#Chain]
                    end
                    local function Moves(Index,Side)
                        local Head = Tip(Index,Side)
                        local Other = Tip(Index,3 - Side)
                        local List = {}
                        for i,Cell in Neighbors[Head] do
                            if Cell == Other then
                                table.insert(List,{Cell,true})
                            elseif Owner[Cell] == nil then
                                table.insert(List,{Cell,false})
                            end
                        end
                        return List
                    end
                    local function Reachable(Index)
                        local Start,Target = Tip(Index,1),Tip(Index,2)
                        local Seen = {[Start] = true}
                        local Queue = {Start}
                        local Head = 1
                        while Head <= #Queue do
                            local Cell = Queue[Head]
                            Head += 1
                            for i,Next in Neighbors[Cell] do
                                if not Seen[Next] and (Owner[Next] == nil or Next == Target) then
                                    if Next == Target then
                                        return true
                                    end
                                    Seen[Next] = true
                                    table.insert(Queue,Next)
                                end
                            end
                        end
                        return false
                    end
                    local Solution
                    local function Search()
                        Nodes += 1
                        if Nodes > 250000 then
                            return false
                        end
                        if Nodes % 64 == 1 and os.clock() > Deadline then
                            return false
                        end
                        local BestIndex,BestSide,BestMoves
                        local Remaining = 0
                        for Index = 1,#Pairs do
                            if not Done[Index] then
                                Remaining += 1
                                local Moves1,Moves2 = Moves(Index,1),Moves(Index,2)
                                if #Moves1 == 0 and #Moves2 == 0 then
                                    return false
                                end
                                if not Reachable(Index) then
                                    return false
                                end
                                if #Moves1 > 0 and (not BestMoves or #Moves1 < #BestMoves) then
                                    BestIndex,BestSide,BestMoves = Index,1,Moves1
                                end
                                if #Moves2 > 0 and (not BestMoves or #Moves2 < #BestMoves) then
                                    BestIndex,BestSide,BestMoves = Index,2,Moves2
                                end
                            end
                        end
                        if Remaining == 0 then
                            local Paths = {}
                            for Index = 1,#Pairs do
                                local Path = table.clone(Chains[Index][1])
                                local Second = Chains[Index][2]
                                for i = #Second,1,-1 do
                                    table.insert(Path,Second[i])
                                end
                                Paths[Index] = Path
                            end
                            Solution = Paths
                            return true
                        end
                        local Index,Side = BestIndex,BestSide
                        local StartAt = 1
                        if Randomize then
                            StartAt = RNG:NextInteger(1,#BestMoves)
                        end
                        for Try = 1,#BestMoves do
                            local Move
                            if Randomize then
                                Move = BestMoves[(StartAt + Try - 2) % #BestMoves + 1]
                            else
                                Move = BestMoves[Try]
                            end
                            local Cell,Completes = Move[1],Move[2]
                            if Completes then
                                Done[Index] = true
                                local Found = Search()
                                Done[Index] = false
                                if Found then
                                    return true
                                end
                            else
                                Owner[Cell] = Index
                                table.insert(Chains[Index][Side],Cell)
                                local Found = Search()
                                table.remove(Chains[Index][Side])
                                Owner[Cell] = nil
                                if Found then
                                    return true
                                end
                            end
                        end
                        return false
                    end
                    Search()
                    return Solution
                end
                local Solution = SolveChains(false)
                if not Solution then
                    Solution = SolveChains(true)
                end
                return Solution
            end,
            ["BuildConnectSolution"] = function(self,Blobs)
                local Groups = {}
                for Blob,Color in Blobs do
                    if typeof(Blob) ~= "number" or typeof(Color) ~= "number" then
                        return nil
                    end
                    Groups[Color] = Groups[Color] or {}
                    table.insert(Groups[Color],Blob)
                end
                local Solution = {}
                local Total = 0
                for i,Group in Groups do
                    if #Group % 2 ~= 0 then
                        return nil
                    end
                    for i2 = 1,#Group,2 do
                        table.insert(Solution,{math.min(Group[i2],Group[i2 + 1]),math.max(Group[i2],Group[i2 + 1])})
                        Total = Total + 2
                    end
                end
                return Total > 0 and Solution or nil
            end,
            ["DrawFlow"] = function(self,Key,Input,Solution)
                local Board = Input.Board
                local Renderer = Input.Renderer
                local Sounds = self.SoundsModule
                if not Board or typeof(Board.Paths) ~= "table" then
                    return false
                end
                local Feature = GetValue("AutoGeneratorPuzzle",true)
                local Order = {}
                for i = 1,#Solution do
                    Order[i] = i
                end
                for i = #Order,2,-1 do
                    local Swap = self.RNG:NextInteger(1,i)
                    Order[i],Order[Swap] = Order[Swap],Order[i]
                end
                for i,Index in Order do
                    local Path = Solution[Index]
                    if Path and not Input.Ended then
                        Board.Paths[Index] = {}
                        if Sounds then
                            Sounds:Play("dragBegin")
                        end
                        for i2,Cell in Path do
                            if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                                return false
                            end
                            table.insert(Board.Paths[Index],Cell)
                            if typeof(Board.__rebuild) == "function" then
                                Board:__rebuild()
                            end
                            if Renderer and typeof(Renderer.Render) == "function" then
                                Renderer.Render(Renderer)
                            end
                            if Sounds then
                                if i2 >= #Path then
                                    Sounds:Play("lineConnect")
                                else
                                    Sounds:Play("lineDraw")
                                end
                            end
                            task.wait(self:GetStepDelay())
                        end
                        if Sounds then
                            Sounds:Play("dragEnd")
                        end
                        local NodeDelay = math.max(tonumber(Feature and Feature:GetAttribute("NodeDelay")) or 0.15,0)
                        local DelayedFinish = not Feature or Feature:GetAttribute("DelayedFinish") ~= false
                        if NodeDelay > 0 and (i < #Order or DelayedFinish) then
                            task.wait(NodeDelay)
                        end
                    end
                end
                return true
            end,
            ["DrawConnect"] = function(self,Key,Input,Solution)
                local Board = Input.Board
                local Renderer = Input.Renderer
                local Sounds = self.SoundsModule
                if not Board or typeof(Board.Connect) ~= "function" then
                    return false
                end
                for i,Pair in Solution do
                    if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                        return false
                    end
                    local GenCD = self:GetEffectiveCooldown()
                    local PairDelay = math.max(GenCD / math.max(#Solution,1),0.01)
                    task.wait(PairDelay * 0.8)
                    if typeof(Board.GetLink) ~= "function" or not Board:GetLink(Pair[1]) then
                        if Sounds then
                            Sounds:Play("lineConnect")
                        end
                        Board:Connect(Pair[1],Pair[2])
                    end
                    if Renderer and typeof(Renderer.Render) == "function" then
                        Renderer.Render(Renderer)
                    end
                    task.wait(PairDelay * 0.2)
                end
                return true
            end,
            ["SolveFlow"] = function(self,Key,Index,SessionId,Properties)
                local StartedAt = os.clock()
                local Size = Properties:Get("GridSize")
                local Pairs = Properties:Get("Pairs")
                if typeof(Size) ~= "number" or typeof(Pairs) ~= "table" then
                    return
                end
                local Solution = self:BuildFlowSolution(Size,Pairs)
                if not Solution then
                    self.Controller:FireServer(Index,SessionId,"Leave")
                    return
                end
                local Cells = 0
                for _,Path in Solution do
                    Cells = Cells + #Path
                end
                local CooldownInstance = GetValue("GeneratorCooldown",true)
                if CooldownInstance then
                    CooldownInstance:SetAttribute("CurrentGrid",Size)
                    CooldownInstance:SetAttribute("CurrentNodes",math.max(Cells,1))
                end
                local MinTime = math.max(0.9,0.026 * Cells)
                for Attempt = 1,5 do
                    if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                        return
                    end
                    local Session = self:WaitSession("FlowClientMinigame",SessionId,4)
                    if not Session then
                        return
                    end
                    local Input = Session.__input
                    self:BlockInputObject(Input)
                    local Board = Input and Input.Board
                    local Export
                    if Input and Board and Board.Size == Size and not Input.Ended and typeof(Board.Paths) == "table" then
                        self:DrawFlow(Key,Input,Solution)
                        local Feature = GetValue("AutoGeneratorPuzzle",true)
                        if not Feature or Feature:GetAttribute("DelayedFinish") ~= false then
                            task.wait(0.2)
                        end
                        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                            return
                        end
                        Session = self:FindSession("FlowClientMinigame",SessionId)
                        Input = Session and Session.__input
                        Board = Input and Input.Board
                        if Board and typeof(Board.IsSolved) == "function" and Board:IsSolved() and typeof(Board.Export) == "function" then
                            Export = Board:Export()
                        end
                    end
                    local Remaining = MinTime - (os.clock() - StartedAt)
                    if Remaining > 0 then
                        task.wait(Remaining)
                    end
                    self.Controller:FireServer(Index,SessionId,"Submit",Export or Solution)
                    task.wait(0.4)
                end
            end,
            ["SolveConnect"] = function(self,Key,Index,SessionId,Properties)
                local Blobs = Properties:Get("Blobs")
                if typeof(Blobs) ~= "table" then
                    return
                end
                local Solution = self:BuildConnectSolution(Blobs)
                if not Solution then
                    return
                end
                for Attempt = 1,10 do
                    if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                        return
                    end
                    local Session = self:WaitSession("ConnectClientMinigame",SessionId,2)
                    local Input = Session and Session.__input
                    self:BlockInputObject(Input)
                    local Board = Input and Input.Board
                    if Input and Board and not Input.Ended and typeof(Board.Connect) == "function" then
                        self:DrawConnect(Key,Input,Solution)
                    end
                    if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                        return
                    end
                    Session = self:FindSession("ConnectClientMinigame",SessionId)
                    Input = Session and Session.__input
                    Board = Input and Input.Board
                    local Solved = Board and typeof(Board.IsSolved) == "function" and Board:IsSolved()
                    local Export
                    if Board and Solved and typeof(Board.Export) == "function" then
                        Export = Board:Export()
                    end
                    self.Controller:FireServer(Index,SessionId,"Submit",Export or Solution)
                    task.wait(0.4)
                end
            end,
            ["SolveLock"] = function(self,Key,Index,SessionId,Properties)
                local LockBoardModule = self.LockBoardModule
                if not LockBoardModule then
                    return
                end
                local Config = Properties:Get("Config")
                if typeof(Config) ~= "table" or typeof(Config.Seed) ~= "number" or typeof(Config.Speed) ~= "number" or typeof(Config.TargetSize) ~= "number" or typeof(Config.Hits) ~= "number" or typeof(Config.StartTime) ~= "number" then
                    return
                end
                local Session = self:WaitSession("LockClientMinigame",SessionId,2)
                local Input = Session and Session.__input
                self:BlockInputObject(Input)
                local OnPress
                local Callbacks = Input and Input.Callbacks
                if typeof(Callbacks) == "table" and typeof(Callbacks.OnPress) == "function" then
                    OnPress = Callbacks.OnPress
                end
                local Board = LockBoardModule.new(Config)
                local function ApplyState(State)
                    if typeof(State) == "table" and typeof(State.Presses) == "number" and State.Presses >= Board.State.Presses then
                        Board:Apply(State)
                    end
                end
                local Connection
                if typeof(Properties.Connect) == "function" then
                    Connection = Properties:Connect("State", ApplyState)
                end
                ApplyState(Properties:Get("State"))
                local PressedTarget
                local Attempts = 0
                local MaxAttempts = math.max(Config.Hits * 8,16)
                while self:IsAlive(Key) and Attempts < MaxAttempts do
                    ApplyState(Properties:Get("State"))
                    if GetValue("AutoGeneratorPuzzle") and not Board:IsBroken() then
                        local Now = workspace:GetServerTimeNow()
                        local Angle = Board:AngleAt(Now)
                        local State = Board.State
                        local Target = State.Target
                        local OnTarget = Board:IsOnTarget(Angle)
                        if not OnTarget then
                            PressedTarget = nil
                        elseif PressedTarget ~= Target then
                            PressedTarget = Target
                            Attempts += 1
                            local Diff = (Angle - Target) % 360
                            if Diff > 180 then
                                Diff = Diff - 360
                            end
                            local Tau = 0
                            if State.Direction ~= 0 and Config.Speed > 0 then
                                Tau = -Diff / (State.Direction * Config.Speed)
                            end
                            local HalfTol = 0
                            if Config.Speed > 0 then
                                HalfTol = (Config.TargetSize / 2) / Config.Speed
                            end
                            local PressAfter = Tau + self.RNG:NextNumber(-0.95,0.3) * HalfTol
                            if PressAfter < 0 or PressAfter > 1.4 then
                                PressAfter = 0
                            end
                            local PressesBefore = Board.State.Presses
                            if typeof(OnPress) == "function" then
                                if PressAfter > 0 and PressAfter < 1.5 then
                                    task.wait(PressAfter)
                                end
                                OnPress()
                            else
                                local PressTime = Now + PressAfter
                                if PressAfter > 0 and PressAfter < 1.5 then
                                    task.wait(PressAfter)
                                end
                                if Board:IsOnTarget(Board:AngleAt(PressTime)) then
                                    if Board:Press(PressTime) then
                                        self.Controller:FireServer(Index,SessionId,"Press",PressTime)
                                    end
                                end
                            end
                            local Timeout = os.clock() + 1
                            while os.clock() < Timeout and self:IsAlive(Key) do
                                local ServerState = Properties:Get("State")
                                if typeof(ServerState) == "table" and typeof(ServerState.Presses) == "number" and ServerState.Presses > PressesBefore then
                                    break
                                end
                                task.wait()
                            end
                            local ServerState = Properties:Get("State")
                            if typeof(ServerState) == "table" and typeof(ServerState.Presses) == "number" then
                                Board:Apply(ServerState)
                            end
                        end
                    end
                    task.wait()
                end
                if Connection and typeof(Connection.Disconnect) == "function" then
                    Connection:Disconnect()
                end
            end,
            ["SolveGear"] = function(self,Key,Index,SessionId,Properties)
                local Session = self:WaitSession("GearClientMinigame",SessionId,2)
                local Renderer = Session and Session.__renderer
                if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                    return
                end
                local Count = self:GetGearsCount()
                if Count and Count < 1 then
                    self:SetLoadState("NeedsGears")
                    return
                end
                local WaitUntil = os.clock() + 2
                while Renderer and os.clock() < WaitUntil do
                    if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                        return
                    end
                    if Renderer.__flying and not Renderer.__flight then
                        break
                    end
                    task.wait(0.05)
                end
                if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                    return
                end
                self:SetLoadState("Completing")
                self:BlockInputObject(Session and Session.__input)
                local Sounds = self.SoundsModule
                local Turns = math.max(tonumber(Properties:Get("Turns")) or 1,1) * 360
                if Renderer and typeof(Renderer.SetProgress) == "function" then
                    local Duration = math.clamp(Turns / 1080,1.2,3)
                    local ProgressValue = Instance.new("NumberValue")
                    if Renderer.UI then
                        ProgressValue.Parent = Renderer.UI
                    end
                    local LastProgress = 0
                    local Spun = 0
                    local LastTick = 0
                    local Connection = ProgressValue:GetPropertyChangedSignal("Value"):Connect(function()
                        local Current = ProgressValue.Value
                        local DeltaProgress = Current - LastProgress
                        LastProgress = Current
                        Renderer.SetProgress(Renderer,Current,DeltaProgress * Turns)
                        Spun = Spun + DeltaProgress * Turns
                        if Sounds and math.floor(Spun / 45) > math.floor(LastTick / 45) then
                            LastTick = Spun
                            Sounds:Play("tick")
                        end
                    end)
                    local Tween = TweenService:Create(ProgressValue,TweenInfo.new(Duration,Enum.EasingStyle.Linear),{Value = 1})
                    Tween:Play()
                    while Tween.PlaybackState == Enum.PlaybackState.Playing do
                        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                            Tween:Cancel()
                            break
                        end
                        task.wait()
                    end
                    Connection:Disconnect()
                    ProgressValue:Destroy()
                    if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                        return
                    end
                    if typeof(Renderer.Spin) == "function" then
                        Renderer.Spin(Renderer)
                    end
                    if Sounds then
                        Sounds:Play("lineConnect")
                    end
                    self.Controller:FireServer(Index,SessionId,"Screwed")
                else
                    task.wait(self:GetDelay())
                    if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                        return
                    end
                    self.Controller:FireServer(Index,SessionId,"Screwed")
                end
            end,
            ["HandleSession"] = function(self,Index,SessionId,Properties)
                if typeof(Properties) ~= "table" then
                    return
                end
                if Properties:Get("FixerUserId") ~= LocalPlayer.UserId then
                    return
                end
                if self.Sessions == nil then
                    return
                end
                local Key = tostring(Index) .. "-" .. tostring(SessionId)
                if self.Sessions[Key] ~= nil then
                    return
                end
                self.Sessions[Key] = os.clock()
                task.spawn(function()
                    while self:IsAlive(Key) and not GetValue("AutoGeneratorPuzzle") do
                        task.wait(0.1)
                    end
                    if not self:IsAlive(Key) then
                        return
                    end
                    local Solver
                    local WaitUntil = os.clock() + 5
                    while not Solver and os.clock() < WaitUntil do
                        local Name
                        if typeof(self.Controller.GetMinigameIndex) == "function" then
                            for i,Value in {"FlowClientMinigame","ConnectClientMinigame","LockClientMinigame","GearClientMinigame"} do
                                if self.Controller:GetMinigameIndex(Value) == Index then
                                    Name = Value
                                    break
                                end
                            end
                        end
                        if Name == "FlowClientMinigame" then
                            Solver = self.SolveFlow
                        elseif Name == "ConnectClientMinigame" then
                            Solver = self.SolveConnect
                        elseif Name == "LockClientMinigame" then
                            Solver = self.SolveLock
                        elseif Name == "GearClientMinigame" then
                            Solver = self.SolveGear
                        end
                        if not Solver then
                            local Pairs = Properties:Get("Pairs")
                            local Blobs = Properties:Get("Blobs")
                            local Config = Properties:Get("Config")
                            local MaxGears = Properties:Get("MaxGears")
                            if typeof(Config) == "table" and typeof(Config.Seed) == "number" then
                                Solver = self.SolveLock
                            elseif typeof(Pairs) == "table" and #Pairs > 0 then
                                Solver = self.SolveFlow
                            elseif typeof(Blobs) == "table" and #Blobs > 0 then
                                Solver = self.SolveConnect
                            elseif typeof(MaxGears) == "number" and MaxGears > 0 then
                                Solver = self.SolveGear
                            end
                        end
                        if not Solver then
                            task.wait(0.05)
                        end
                    end
                    if not Solver or not self:IsAlive(Key) then
                        return
                    end
                    self.Solving = true
                    self:BlockInputs()
                    task.wait(0.35)
                    if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                        self.Solving = false
                        self:UnblockInputs()
                        return
                    end
                    Solver(self,Key,Index,SessionId,Properties)
                    self.Solving = false
                    self:UnblockInputs()
                end)
            end,
            ["Install"] = function(self)
                if self.Controller or self.Installing then
                    return false
                end
                if not GetValue("require") then
                    return false
                end
                self.Installing = true
                local ControllerInstance = ReplicatedStorage:FindFirstChild("MinigameController", true)
                if typeof(ControllerInstance) == "Instance" then
                    local Controller = require(ControllerInstance)
                    if typeof(Controller) == "table" and typeof(Controller.RegisterProperties) == "function" and typeof(Controller.UnregisterProperties) == "function" then
                        local LockBoardInstance = ReplicatedStorage:FindFirstChild("LockBoard", true)
                        self.LockBoardModule = LockBoardInstance and require(LockBoardInstance)
                        local SoundsInstance = ReplicatedStorage:FindFirstChild("Rendering", true)
                        SoundsInstance = SoundsInstance and SoundsInstance:FindFirstChild("Sounds")
                        if not (typeof(SoundsInstance) == "Instance" and SoundsInstance:IsA("ModuleScript")) then
                            SoundsInstance = ReplicatedStorage:FindFirstChild("Sounds", true)
                        end
                        if typeof(SoundsInstance) == "Instance" and SoundsInstance:IsA("ModuleScript") then
                            self.SoundsModule = require(SoundsInstance)
                        end
                        self.Sessions = {}
                        local OriginalRegister = Controller.RegisterProperties
                        Controller.RegisterProperties = function(ControllerSelf,Index,SessionId,Properties)
                            OriginalRegister(ControllerSelf,Index,SessionId,Properties)
                            self:HandleSession(Index,SessionId,Properties)
                        end
                        local OriginalUnregister = Controller.UnregisterProperties
                        Controller.UnregisterProperties = function(ControllerSelf,Index,SessionId)
                            if self.Sessions then
                                self.Sessions[tostring(Index) .. "-" .. tostring(SessionId)] = nil
                            end
                            return OriginalUnregister(ControllerSelf,Index,SessionId)
                        end
                        self.Controller = Controller
                        task.spawn(function()
                            task.wait(2)
                            for i,Name in {"FlowClientMinigame","ConnectClientMinigame","LockClientMinigame","GearClientMinigame"} do
                                if typeof(self.Controller.GetMinigame) == "function" then
                                    local Module = self.Controller:GetMinigame(Name)
                                    if Module and typeof(Module.FromSessionId) == "function" then
                                        for SessionId = 1,500 do
                                            if Module:FromSessionId(SessionId) then
                                                local Index
                                                if typeof(self.Controller.GetMinigameIndex) == "function" then
                                                    Index = self.Controller:GetMinigameIndex(Name)
                                                end
                                                if typeof(Index) ~= "number" and typeof(self.Controller.GetSession) == "function" then
                                                    for CheckIndex = 0,40 do
                                                        if self.Controller:GetSession(CheckIndex,SessionId) == Module then
                                                            Index = CheckIndex
                                                            break
                                                        end
                                                    end
                                                end
                                                if typeof(Index) == "number" then
                                                    local Session = Module:FromSessionId(SessionId)
                                                    local Network = Session and Session.Network
                                                    local Properties = Network and Network.Properties
                                                    if Properties then
                                                        self:HandleSession(Index,SessionId,Properties)
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end)
                    end
                end
                self.Installing = false
                return self.Controller ~= nil
            end,
            ["ScriptFunction"] = function(self,Value)
                if Value then
                    task.spawn(function()
                        self:Install()
                    end)
                else
                    self:UnblockInputs(true)
                end
            end,
            ["IsPlayersNear"] = function(self,Distance)
                if LocalCharacter and LocalRoot then
                    for i,v in Players:GetPlayers() do
                        if v:GetAttribute("SpectateTargetUserId") == LocalPlayer.UserId or (v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") and (v.Character:FindFirstChild("HumanoidRootPart").Position-LocalRoot.Position).Magnitude < Distance) then
                            return true
                        end
                    end
                end
                return false
            end,
            ["RNG"] = Random.new(),
            ["OnLoop"] = function(self)
                if not GetValue("AutoGeneratorPuzzle") then
                    return
                end
                if self.UsesNewSystem == nil then
                    self.UsesNewSystem = ReplicatedStorage:FindFirstChild("MinigameController",true) ~= nil
                end
                if not self.UsesNewSystem and GetValue("EnableOverride",true):GetAttribute("Requirement") == true then
                    self:LegacyLoop()
                    return
                end
                if self.Controller then
                    local Now = os.clock()
                    if self.Sessions then
                        for Key,At in self.Sessions do
                            if typeof(At) == "number" and Now - At > 600 then
                                self.Sessions[Key] = nil
                            end
                        end
                    end
                    local Active = self.Solving or (self.Sessions ~= nil and next(self.Sessions) ~= nil)
                    if not Active and self.InputBlocked then
                        self:UnblockInputs(true)
                    end
                    if Active then
                        self.OrphanPuzzleAt = nil
                        if Now - (self.ExtraUiAt or 0) > 2 then
                            self.ExtraUiAt = Now
                            local LastPuzzle
                            for i,Ui in PlayerGui:GetChildren() do
                                if Ui.Name == "PuzzleUI" then
                                    LastPuzzle = Ui
                                end
                            end
                            if LastPuzzle then
                                for i,Ui in PlayerGui:GetChildren() do
                                    if Ui.Name == "PuzzleUI" and Ui ~= LastPuzzle then
                                        Ui:Destroy()
                                    end
                                end
                            end
                        end
                    elseif PlayerGui:FindFirstChild("PuzzleUI") then
                        self.OrphanPuzzleAt = self.OrphanPuzzleAt or os.clock()
                        if os.clock() - self.OrphanPuzzleAt > 4 then
                            local AnyLive = true
                            if typeof(self.Controller.GetSession) == "function" then
                                AnyLive = false
                                for CheckIndex = 0,40 do
                                    for CheckId = 1,80 do
                                        if self.Controller:GetSession(CheckIndex,CheckId) then
                                            AnyLive = true
                                            break
                                        end
                                    end
                                    if AnyLive then
                                        break
                                    end
                                end
                            end
                            if AnyLive then
                                self.OrphanPuzzleAt = os.clock()
                            else
                                self.OrphanPuzzleAt = nil
                                for i,Orphan in PlayerGui:GetChildren() do
                                    if Orphan.Name == "PuzzleUI" then
                                        Orphan:Destroy()
                                    end
                                end
                            end
                        end
                    else
                        self.OrphanPuzzleAt = nil
                    end
                    return
                end
                if not self.Installing and os.clock() - (self.InstallAt or 0) >= 3 then
                    self.InstallAt = os.clock()
                    task.spawn(function()
                        self:Install()
                    end)
                end
            end,
            ["CustomSetup"] = function(self)
                if GetValue("OfficialGame") then
                    self.Requirement = "require"
                    if not GetValue("require") then
                        self.Savable = false
                        self.Instance.Value = false
                    end
                end
                task.spawn(function()
                    self:Install()
                end)
                local LoadUI = Instance.new("TextButton")
                local Folder = Instance.new("Folder")
                local Dot1 = Instance.new("TextLabel")
                local TextButton = Instance.new("TextLabel")

                LoadUI.Name = "load"
                LoadUI.BackgroundColor3 = Color3.new(0, 0, 0)
                LoadUI.BackgroundTransparency = 0.4
                LoadUI.BorderSizePixel = 0
                LoadUI.Active = true
                LoadUI.Interactable = true
                LoadUI.AutoButtonColor = false
                LoadUI.Size = UDim2.new(1, 0, 1, 0)
                LoadUI.ZIndex = 25
                LoadUI.Text = ""

                Folder.Parent = LoadUI

                Dot1.Name = "1"
                Dot1.Parent = Folder
                Dot1.AnchorPoint = Vector2.new(0.5, 0)
                Dot1.BackgroundColor3 = Color3.new(1, 1, 1)
                Dot1.BackgroundTransparency = 1
                Dot1.BorderSizePixel = 0
                Dot1.Position = UDim2.new(0.5, 0, -0.05, 0)
                Dot1.Size = UDim2.new(0.1, 0, 1, 0)
                Dot1.ZIndex = 4
                Dot1.Font = Enum.Font.Cartoon
                Dot1.Text = "."
                Dot1.TextColor3 = Color3.new(1, 1, 1)
                Dot1.TextSize = 50
                Dot1.TextScaled = true
                Dot1.TextStrokeTransparency = 0.9

                local Dot2 = Dot1:Clone()
                Dot2.Name = "2"
                Dot2.Parent = Folder

                local Dot3 = Dot1:Clone()
                Dot3.Name = "3"
                Dot3.Parent = Folder

                TextButton.Name = "TextButton"
                TextButton.Parent = LoadUI
                TextButton.BackgroundColor3 = Color3.new(1, 1, 1)
                TextButton.BackgroundTransparency = 1
                TextButton.BorderSizePixel = 0
                TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
                TextButton.Position = UDim2.new(0.5, 0, 0.6, 0)
                TextButton.Selectable = false
                TextButton.Size = UDim2.new(0.4, 0, 0.4, 0)
                TextButton.ZIndex = 7
                TextButton.Font = Enum.Font.SciFi
                TextButton.Text = "กำลังแก้"
                TextButton.TextColor3 = Color3.new(1, 1, 1)
                TextButton.TextSize = 20
                TextButton.TextScaled = true
                TextButton.TextStrokeTransparency = 0.9

                PlayerGui.ChildAdded:Connect(function(Child)
                    if Child.Name == "PuzzleUI" then
                        local ClonedLoadUI = LoadUI:Clone()
                        ClonedLoadUI.Parent = Child.Container.GridHolder
                        local InstanceAuto = GetValue("AutoGeneratorPuzzle",true)
                        ClonedLoadUI.Visible = InstanceAuto.Value
                        local ValueConnection = InstanceAuto:GetPropertyChangedSignal("Value"):Connect(function()
                            ClonedLoadUI.Visible = InstanceAuto.Value
                        end)
                        task.spawn(function()
                            while task.wait() and ClonedLoadUI.Parent and Child.Parent do
                                if ClonedLoadUI.Visible then
                                    for i = 1, 3 do
                                        ClonedLoadUI.Folder[i].Rotation = math.cos(tick() + i * 10) * 360
                                    end
                                else
                                    wait(0.1)
                                end
                            end
                            ValueConnection:Disconnect()
                        end)
                    end
                end)
            end
        },
        ["GeneratorCooldown"] = {
            ["DisplayDescription"] = "เวลาคูลดาวน์เป็นวินาที ก่อนแก้ Generator เสร็จ",
            ["DisplayTitle"] = "คูลดาวน์ระหว่างการแก้อัตโนมัติ",
            ["LayoutOrder"] = 2,
            ["Savable"] = true,
            ["InstanceType"] = "NumberValue",
            ["DefaultInstanceValue"] = 4,
            ["Requirement"] = "AutoGeneratorPuzzle",
            ["ExtraData"] = {
                ["MaxValue"] = 8,
                ["MinValue"] = 1.5,
                ["Step"] = 0.25,
                ["CurrentSpeed"] = 0.05,
                ["CurrentGrid"] = 6,
                ["CurrentNodes"] = 36,
            },
            ["IsPlayersNear"] = function(self,Distance)
                if LocalCharacter and LocalRoot then
                    for i,v in Players:GetPlayers() do
                        if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") and (v.Character:FindFirstChild("HumanoidRootPart").Position-LocalRoot.Position).Magnitude < Distance  then
                            return true
                        end
                    end
                end
                return false
            end,
            ["OnLoop"] = function(self)
                local IsNear = self:IsPlayersNear(32)
                local CurrentGrid = self.Instance:GetAttribute("CurrentGrid") or 6
                local Cooldown = tonumber(GetValue("GeneratorCooldown")) or 4
                local GenCD = Cooldown
                if not IsNear and GetValue("SpeedUpCooldown") then
                    GenCD = math.min(self.Instance:GetAttribute("MinValue"),Cooldown)
                end
                self.Instance:SetAttribute("CurrentSpeed",math.max(GenCD / math.max(CurrentGrid,1) ^ 2,0.005))
            end
        },
        ["SpeedUpCooldown"] = {
            ["DisplayDescription"] = "ใช้คูลดาวน์ที่สั้นที่สุดของ Generator เมื่อไม่มีใครอยู่ใกล้",
            ["DisplayTitle"] = "เร่งความเร็วเมื่อไม่มีใครอยู่ใกล้",
            ["LayoutOrder"] = 3,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "AutoGeneratorPuzzle"
        },
        ["AutoPickup"] = {
            ["DisplayDescription"] = "เก็บ <b>Items</b> ใกล้ๆ คุณโดยอัตโนมัติ",
            ["DisplayTitle"] = "เก็บของอัตโนมัติ",
            ["LayoutOrder"] = 4,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["CustomSetup"] = function(self)
                if ReplicatedStorage:FindFirstChild("GearClientMinigame",true) then
                    self.DisplayDescription = "เก็บ <b>Items</b> และ <b>Gears</b> ใกล้ๆ คุณโดยอัตโนมัติ"
                end
                if InGame then
                    InGame.ChildAdded:Connect(function(Child)
                         if Child:IsA("Tool") then
                            Child:SetAttribute("JustDropped", true)
                            task.delay(1.5, function()
                                if Child then
                                    Child:SetAttribute("JustDropped", nil)
                                end
                            end)
                        end
                    end)
                end
            end
        },
        ["CandyPickup"] = {
            ["DisplayDescription"] = "เก็บ <b>Candy</b> ด้วย",
            ["DisplayTitle"] = "เก็บ Candy",
            ["LayoutOrder"] = 4,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = ReplicatedStorage:FindFirstChild("C00lCandyClientBinder",true) and "AutoPickup|PrivateServer~true",
            ["CustomSetup"] = function(self)
                self.DisplayDescription = self.DisplayDescription:gsub("Candy",RichTextGradientColor("Candy",{Color3.fromRGB(251, 43, 43), Color3.fromRGB(255, 64, 78)}))
                if not ReplicatedStorage:FindFirstChild("C00lCandyClientBinder",true) then
                    self.Savable = false
                    self.Requirement = true
                    self.Instance.Value = false
                end
            end
        },
        ["PresentPickup"] = {
            ["DisplayDescription"] = "เก็บ <b>Gifts</b> ด้วย",
            ["DisplayTitle"] = "เก็บของขวัญ",
            ["LayoutOrder"] = 4,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = ReplicatedStorage:FindFirstChild("GiftClientBinder",true) and "AutoPickup|PrivateServer~true",
            ["CustomSetup"] = function(self)
                self.DisplayDescription = self.DisplayDescription:gsub("Gifts",RichTextGradientColor("Gifts",{Color3.fromRGB(158, 0, 179), Color3.fromRGB(232, 59, 255)}))
                if not ReplicatedStorage:FindFirstChild("GiftClientBinder",true) then
                    self.Savable = false
                    self.Requirement = true
                    self.Instance.Value = false
                end
            end
        },
        ["AutoEscape"] = {
            ["DisplayDescription"] = "หลุดจากตะขอของ <b>Nosferatu</b> อัตโนมัติ",
            ["DisplayTitle"] = "หลุดตะขออัตโนมัติ",
            ["LayoutOrder"] = 5,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Killer:Nosferatu"
        },
        ["EscapeCooldown"] = {
            ["DisplayDescription"] = "เวลาคูลดาวน์เป็นวินาที ก่อนกดปุ่ม",
            ["DisplayTitle"] = "คูลดาวน์ระหว่างการกดหลุดตะขออัตโนมัติ",
            ["LayoutOrder"] = 6,
            ["Savable"] = true,
            ["InstanceType"] = "NumberValue",
            ["DefaultInstanceValue"] = 0.5,
            ["Requirement"] = "Killer:Nosferatu|AutoEscape",
            ["ExtraData"] = {
                ["MaxValue"] = 1.2,
                ["MinValue"] = 0.2,
                ["Step"] = 0.1,
            },
            ["ScriptFunction"] = function(self, Value)
                if Value <= 0.3 then
                    GetValue("EscapeCooldown",true):SetAttribute("DisplayDescription",self["DisplayDescription"] .. " " .. RichTextGradientColor("(TOO FAST)",{Color3.fromRGB(251, 107, 43),Color3.fromRGB(251, 165, 43),Color3.fromRGB(251, 107, 43)}))
                else
                    GetValue("EscapeCooldown",true):SetAttribute("DisplayDescription",self["DisplayDescription"])
                end
            end,
            ["CustomSetup"] = function(self)
                TempUI.ChildAdded:Connect(function(UIElement)
                    if UIElement.Name:upper() == "QTE" and UIElement:FindFirstChildOfClass("UIAspectRatioConstraint") then
                        while UIElement and UIElement.Visible do
                            local Cooldown = GetValue("EscapeCooldown")
                            task.wait(Random.new():NextNumber(Cooldown - 0.2 * Cooldown,Cooldown + 0.2 * Cooldown))
                            if GetValue("AutoEscape") then
                                for i,v in KillersFolder:GetChildren() do
                                    if v.Name:lower() == "nosferatu" then
                                        local Player = Players:GetPlayerFromCharacter(v)
                                        if Player and NetworkEvent then
                                            NetworkEvent:FireServer(Player.Name.."NosHookQTE",{true})
                                        end
                                    end
                                end
                            end
                        end
                    end
                end)
            end
        },
        ["AutoDisarm"] = {
            ["DisplayDescription"] = "ปลดกับดักของ <b>Azure</b> ทันทีโดยอัตโนมัติ",
            ["DisplayTitle"] = "ปลดกับดักอัตโนมัติ",
            ["LayoutOrder"] = 7,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Killer:Azure|require",
            ["HookInstalled"] = false,
            ["ScriptFunction"] = function(self, Value)
                if not Value then
                    return
                end
                if typeof(CurrentQTEAzure) == "table" and typeof(CurrentQTEAzure.AddProgress) == "function" then
                    CurrentQTEAzure:AddProgress(100)
                end
                CurrentQTEAzure = nil
            end,
            ["CustomSetup"] = function(self)
                if typeof(hookfunction) ~= "function" or not GetValue("require") then
                    return
                end
                local Deadline = workspace.DistributedGameTime + 5
                while not self.HookInstalled and workspace.DistributedGameTime < Deadline do
                    local Azure = KillerAssets and (KillerAssets:FindFirstChild("Azure") or KillerAssets:FindFirstChild("!Azure"))
                    local AzureQTE = Azure and Azure:FindFirstChild("cl_ConstructQTE", true)
                    if AzureQTE then
                        local Got, RequiredModule = pcall(require, AzureQTE)
                        if Got and typeof(RequiredModule) == "table" and typeof(RequiredModule.new) == "function" then
                            local OriginalNew
                            OriginalNew = hookfunction(RequiredModule.new, function(selfArg, ...)
                                local QTEAzure = OriginalNew(selfArg, ...)
                                task.delay(0.05, function()
                                    if typeof(QTEAzure) == "table" and typeof(QTEAzure.AddProgress) == "function" then
                                        if GetValue("AutoDisarm") then
                                            QTEAzure:AddProgress(100)
                                        else
                                            CurrentQTEAzure = QTEAzure
                                        end
                                    end
                                end)
                                return QTEAzure
                            end)
                            if typeof(OriginalNew) == "function" then
                                self.HookInstalled = true
                            end
                        end
                    end
                    if not self.HookInstalled then
                        task.wait(0.5)
                    end
                end
            end
        },
        ["AutoBlock"] = {
            ["DisplayDescription"] = "ใช้ทักษะบล็อกอัตโนมัติเมื่อกำลังจะถูกโจมตี (ต้องใช้ Ping ที่ดี)",
            ["DisplayTitle"] = '<stroke thickness="0.7">Guest1337</stroke> บล็อกอัตโนมัติ',
            ["LayoutOrder"] = 17,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Survivor:Guest1337|require",
            ["ScriptFunction"] = function(self, Value)
                if not GetValue("require") then return end
                local BlockAbilityUI = MainUI and AbilityContainer and AbilityContainer:FindFirstChild("Block")
                local AutoImage = BlockAbilityUI and BlockAbilityUI:FindFirstChild("AutoImage")
                if Value and AutoImage then
                    AutoImage.Visible = true
                elseif AutoImage then
                    AutoImage.Visible = false
                end
            end,
            ["HandleHitbox"] = function(self,Killer,Type)
                if not (KillersFolder and SurvivorsFolder and Killer and Killer:IsDescendantOf(KillersFolder) and LocalCharacter and LocalCharacter:IsDescendantOf(SurvivorsFolder) and AbilityContainer and AbilityContainer:FindFirstChild("Block")) then return end
                local BlockableAttacks = {"slash","enragedslash","stab","attack","punch","swing","golemslash","chomp","slashground"}
                local CustomHitboxes = {
                    ["golemslash"] = {
                        Size = Vector3.new(6, 2, 7),
                        Offset = CFrame.new(0,0,-5.5)
                    },
                }
                local CustomHitbox = CustomHitboxes[Type:lower()] or CustomHitboxes[Killer.Name:lower()]
                local SelfParams = OverlapParams.new()
                SelfParams.MaxParts = 1
                SelfParams.BruteForceAllSlow = true
                local ShowHitboxesSetting = PlayerData and PlayerData:FindFirstChild("Settings") and PlayerData.Settings:FindFirstChild("ShowHitboxes",true)
                local KillerQueryHitbox = Killer:FindFirstChild("QueryHitbox") or Killer:WaitForChild("QueryHitbox")
                for i = 1,12 do
                    SelfParams.IncludeInstances = {LocalCharacter:FindFirstChild("QueryHitbox")}
                    local Part = Instance.new("Part")
                    Part.Name = "KillerDetectHitbox"
                    Part.Color = BrickColor.new("Really black").Color
                    Part.Size =  (CustomHitbox and CustomHitbox["Size"] or Vector3.new(5.2, 6, 5.65)) * 2.2
                    Part.CFrame = KillerQueryHitbox.CFrame * (CustomHitbox and CustomHitbox["Offset"] or CFrame.new(0,0,-3.5))
                    Part.CanCollide = false
                    Part.Anchored = true
                    Part.CastShadow = false
                    Part.Material = Enum.Material.ForceField
                    Part.Transparency = ShowHitboxesSetting.Value and 0.1 or 1
                    Part.Parent = Hitboxes
                    Debris:AddItem(Part,0.4)
                    local Hitbox = workspace:GetPartBoundsInBox(Part.CFrame,Part.Size,SelfParams)
                    if #Hitbox > 0 then
                        if FireSignal and AbilityContainer and AbilityContainer:FindFirstChild("Block") then
                            FireSignal(AbilityContainer.Block.MouseButton1Down)
                            FireSignal(AbilityContainer.Block.MouseButton1Click)
                            break
                        end
                        if GetValue("OfficialGame") and NetworkEvent then
                            NetworkEvent:FireServer("UseActorAbility",{"Block"})
                        elseif NetworkEvent then
                            NetworkEvent:FireServer("UseActorAbility","Block")
                            NetworkEvent:FireServer("UseActorAbility",{"Block"})
                        end
                        break
                    end
                    task.wait(0.02)
                end
            end,
            ["CheckDetection"] = function(self)
                local DetectionType = GetValue("AutoBlockDetection")
                if DetectionType == "Automatic" and not GetValue("OfficialGame") then
                    if math.floor(self.AnimationsCount * 0.9) > self.SoundsCount then
                        DetectionType = "Animation"
                    else
                        DetectionType = "Sound"
                    end
                elseif DetectionType == "Automatic" then
                    DetectionType = "Sound"
                end
                return DetectionType
            end,
            ["HandleKiller"] = function(self,Killer)
                local BlockableAttacks = {"slash","enragedslash","stab","attack","punch","swing","golemslash","chomp","slashground"}
                local CustomHitboxes = {
                    ["golemslash"] = {
                        Size = Vector3.new(6, 2, 7),
                        Offset = CFrame.new(0,0,-5.5)
                    },
                }
                local FireSignal = GetFunction(firesignal,FireSignal)
                local KillerHumanoid = Killer:FindFirstChildOfClass("Humanoid") or Killer:WaitForChild("Humanoid")
                local KillerAnimator = KillerHumanoid:FindFirstChildOfClass("Animator")
                local KillerRoot = Killer:FindFirstChild("HumanoidRootPart") or Killer:WaitForChild("HumanoidRootPart")
                local AnimationsCount = 0
                for i,v in AllAnimations do
                    AnimationsCount+=1
                end
                local SoundsCount = 0
                for i,v in AllSounds do
                    SoundsCount+=1
                end
                self.AnimationsCount = AnimationsCount
                self.SoundsCount = SoundsCount
                if KillerAnimator then
                    KillerAnimator.AnimationPlayed:Connect(function(Track)
                        if GetValue("AutoBlock") and self:CheckDetection() == "Animation" and Players:GetPlayerFromCharacter(Killer) then
                            local AnimType,KillerName = GetAnimationType(Track.Animation.AnimationId)
                            if AnimType and type(AnimType) == type("") and GetSourceType(KillerName) ~= "Survivor" and table.find(BlockableAttacks,AnimType:lower()) and LocalCharacter and LocalCharacter:FindFirstChild("QueryHitbox") and LocalCharacter.Parent == SurvivorsFolder then
                                self:HandleHitbox(Killer,AnimType)
                            end
                        end
                    end)
                end
                if KillerRoot then
                    KillerRoot.ChildAdded:Connect(function(Child)
                        if GetValue("AutoBlock") and self:CheckDetection() == "Sound" and Child:IsA("Sound") then
                            local Matching,SoundType,KillerName = SoundMatchingType(Child,BlockableAttacks)
                            if Matching and type(SoundType) == type("") and GetSourceType(KillerName) ~= "Survivor" and LocalCharacter and LocalCharacter:FindFirstChild("QueryHitbox") and LocalCharacter.Parent == SurvivorsFolder then
                                self:HandleHitbox(Killer,SoundType)
                            end
                        end
                    end)
                end
            end,
            ["SetupUI"] = function(self,AbilityContainer)
                if AbilityContainer.Name == "AbilityContainer" then
                    if AbilityContainer:FindFirstChild("Block") and not AbilityContainer:FindFirstChild("Block"):FindFirstChild("AutoImage") then
                        local AutoImage = Instance.new("ImageLabel")
                        AutoImage.Name = "AutoImage"
                        AutoImage.Interactable = false
                        AutoImage.Parent = AbilityContainer:FindFirstChild("Block")
                        AutoImage.Image = "rbxassetid://114159864966636"
                        AutoImage.BackgroundTransparency = 1
                        AutoImage.Size = UDim2.fromScale(0.8,0.8)
                        AutoImage.Position = UDim2.fromScale(0.5,0)
                        AutoImage.AnchorPoint = Vector2.new(0.5,0.4)
                        AutoImage.Visible = GetValue("AutoBlock") and LocalCharacter.Parent.Name:find("Survi")
                    end
                end
            end,
            ["CustomSetup"] = function(self)
                self.DisplayTitle = self.DisplayTitle:gsub("Guest1337",RichTextGradientColor("Guest1337",{Color3.fromRGB(16, 47, 185), Color3.fromRGB(146, 202, 93)}))
                if not GetValue("require") then return end
                if AbilityContainer then
                    self:SetupUI(AbilityContainer)
                end
                MainUI.ChildAdded:Connect(function(Child)
                    self:SetupUI(Child)
                end)
                if KillersFolder then
                    KillersFolder.ChildAdded:Connect(function(Killer)
                        task.wait(0.01)
                        self:HandleKiller(Killer)
                    end)
                    for i,Killer in KillersFolder:GetChildren() do self:HandleKiller(Killer) end
                end
            end
        },
        ["AutoBlockDetection"] = {
            ["DisplayDescription"] = "วิธีที่บล็อกอัตโนมัติใช้ตรวจจับว่า Killer กำลังโจมตี",
            ["DisplayTitle"] = "วิธีตรวจจับของบล็อกอัตโนมัติ",
            ["LayoutOrder"] = 18,
            ["Savable"] = true,
            ["InstanceType"] = "StringValue",
            ["DefaultInstanceValue"] = "Automatic",
            ["Requirement"] = "AutoBlock|Survivor:Guest1337|require",
            ["ExtraData"] = {
                ["Options"] = "Automatic|Animation|Sound",
            }
        },
        ["AutoPunch"] = {
            ["DisplayDescription"] = "ใช้ทักษะต่อยเมื่อคุณบล็อกสำเร็จ",
            ["DisplayTitle"] = '<stroke thickness="0.7">Guest1337</stroke> ต่อยอัตโนมัติ',
            ["LayoutOrder"] = 19,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Survivor:Guest1337",
            ["ExtraData"] = {
                ["Accuracy"] = 90
            },
            ["ScriptFunction"] = function(self, Value)
                local BlockAbilityUI = MainUI and MainUI:FindFirstChild("AbilityContainer") and MainUI:FindFirstChild("AbilityContainer"):FindFirstChild("Punch")
                local AutoImage = BlockAbilityUI and BlockAbilityUI:FindFirstChild("AutoImage")
                if Value and AutoImage and LocalCharacter.Name:lower():find("guest") then
                    AutoImage.Visible = true
                elseif AutoImage then
                    AutoImage.Visible = false
                end
            end,
            ["SetupUI"] = function(self,AbilityContainer)
                if AbilityContainer.Name == "AbilityContainer" then
                    if AbilityContainer:FindFirstChild("Punch") and not AbilityContainer:FindFirstChild("Punch"):FindFirstChild("AutoImage") then
                        local AutoImage = Instance.new("ImageLabel")
                        AutoImage.Name = "AutoImage"
                        AutoImage.Interactable = false
                        AutoImage.Parent = AbilityContainer:FindFirstChild("Punch")
                        AutoImage.Image = "rbxassetid://114159864966636"
                        AutoImage.BackgroundTransparency = 1
                        AutoImage.Size = UDim2.fromScale(0.8,0.8)
                        AutoImage.Position = UDim2.fromScale(0.5,0)
                        AutoImage.AnchorPoint = Vector2.new(0.5,0.4)
                        AutoImage.Visible = GetValue("AutoPunch") and LocalCharacter.Parent.Name:find("Survi") and LocalCharacter.Name:lower():find("guest")
                    end
                end
            end,
            ["GetClosestKiller"] = function(self,Distance)
                Distance = Distance or 55
                local SelectedKiller
                for i,v in KillersFolder:GetChildren() do
                    if Players:GetPlayerFromCharacter(v) and LocalRoot and v:FindFirstChild("HumanoidRootPart") and v:FindFirstChildOfClass("Humanoid") and v:FindFirstChildOfClass("Humanoid").Health > 0 and (v:FindFirstChild("HumanoidRootPart").Position - LocalRoot.Position).Magnitude < Distance then
                        Distance = (v:FindFirstChild("HumanoidRootPart").Position - LocalRoot.Position).Magnitude
                        SelectedKiller = v
                    end
                end
                return SelectedKiller,Distance
            end,
            ["HandlePunch"] = function(self)
                local FireSignal = GetFunction(firesignal,FireSignal)
                if GetValue("AutoPunch") and LocalHumanoid:GetAttribute("Overheal") ~= nil and not LocalCharacter:GetAttribute("DisableShiftLockMovement") and LocalHumanoid:GetAttribute("Overheal") >= 10 and (self:GetClosestKiller()) and AbilityContainer and AbilityContainer:FindFirstChild("Punch") then
                    task.wait(0.1)
                    LocalCharacter:SetAttribute("DisableShiftLockMovement",true)
                    if FireSignal and AbilityContainer:FindFirstChild("Punch") then
                        FireSignal(AbilityContainer.Punch.MouseButton1Down)
                        FireSignal(AbilityContainer.Punch.MouseButton1Click)
                    else
                        if GetValue("OfficialGame") and NetworkEvent then
                            NetworkEvent:FireServer("UseActorAbility",{[1] = "Punch"})
                        elseif NetworkEvent then
                            NetworkEvent:FireServer("UseActorAbility",{[1] = "Punch"})
                            NetworkEvent:FireServer("UseActorAbility","Punch")
                            --UseActorAbility:FireServer({"UseActorAbility",{[1] = "Punch"}})
                        end
                    end
                    local Timeout = workspace.DistributedGameTime + 1.25
                    local CameraTarget 
                    local SelectedVelocity
                    CameraTarget = RunService.RenderStepped:Connect(function()
                        local ClosestKiller,Dis = self:GetClosestKiller()
                        if not ClosestKiller or not ClosestKiller:FindFirstChild("HumanoidRootPart") then return end
                        local KillerRootPos = ClosestKiller:FindFirstChild("HumanoidRootPart").Position
                        local SelectedPosition = Vector3.new(KillerRootPos.X,LocalRoot.Position.Y,KillerRootPos.Z)
                        local TargetCFrame = CFrame.new(LocalRoot.Position, SelectedPosition)
                        LocalCharacter:SetPrimaryPartCFrame(TargetCFrame)
                        if not SelectedVelocity then
                            LocalRoot.Velocity = TargetCFrame.LookVector * 45
                            SelectedVelocity = LocalRoot.Velocity
                        else
                            SelectedVelocity = LocalRoot.Velocity:Lerp(SelectedVelocity or LocalRoot.Velocity,GetValue("AutoPunch",true):GetAttribute("Accuracy")/100)
                            LocalRoot.Velocity = SelectedVelocity
                        end
                    end)
                    repeat
                        task.wait(0.1)
                    until FOVMultipliers:FindFirstChild("HitRegistered") or not SpeedMultipliers:FindFirstChild("PunchAbility") or workspace.DistributedGameTime > Timeout
                    CameraTarget:Disconnect()
                    task.wait(0.2)
                    LocalCharacter:SetAttribute("DisableShiftLockMovement",false)
                end
            end,
            ["CharacterAdded"] = function(self)
                if NetworkEvent then
                    NetworkEvent.OnClientEvent:Connect(function(...)
                        local Args = {...}
                        if not (Args[1] == LocalPlayer.Name .. "1337ParryIcon" and Args[2] and Args[2][1] == true) then return end
                        if not LocalHumanoid then return warn("no humanoid found") end
                        self:HandlePunch()
                    end)
                end
                if not GetValue("OfficialGame") then
                    LocalCharacter:GetAttributeChangedSignal("TimesHit"):Connect(function()
                        if SpeedMultipliers:FindFirstChild("GuestBlocking") then
                            self:HandlePunch()
                        end
                    end)
                end
            end,
            ["CustomSetup"] = function(self)
                self.DisplayTitle = self.DisplayTitle:gsub("Guest1337",RichTextGradientColor("Guest1337",{Color3.fromRGB(16, 47, 185), Color3.fromRGB(146, 202, 93)}))
                if AbilityContainer then
                    self:SetupUI(AbilityContainer)
                end
                MainUI.ChildAdded:Connect(function(Child)
                    self:SetupUI(Child)
                end)
            end
        },
        ["AutoHatchet"] = {
            ["DisplayDescription"] = "ใช้ทักษะขวานเมื่อ Killer อยู่ใกล้คุณ",
            ["DisplayTitle"] = '<stroke thickness="0.7">Jane Doe</stroke> ขวานอัตโนมัติ',
            ["LayoutOrder"] = 22,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Survivor:JaneDoe",
            ["Levels"] = ReplicatedStorage:FindFirstChild("Resonance",true) and ReplicatedStorage:FindFirstChild("Resonance",true):FindFirstChild("ParticleHolder",true),
            ["AbilityNames"] = {"Hatchet","Axe"},
            ["ExtraData"] = {
                ["Accuracy"] = 80,
                ["Range"] = 13
            },
            ["ScriptFunction"] = function(self, Value)
                local BlockAbilityUI = AbilityContainer
                if not BlockAbilityUI then return end
                for i,v in BlockAbilityUI:GetChildren() do
                    if table.find(self.AbilityNames,v.Name) then
                       BlockAbilityUI = v
                    end
                end
                local AutoImage = BlockAbilityUI and BlockAbilityUI:FindFirstChild("AutoImage")
                if Value and AutoImage and LocalCharacter.Name:lower():find("jane") then
                    AutoImage.Visible = true
                elseif AutoImage then
                    AutoImage.Visible = false
                end
            end,
            ["SetupUI"] = function(self,AbilityContainer)
                if AbilityContainer.Name == "AbilityContainer" then
                    local Found
                    for i,v in AbilityContainer:GetChildren() do
                        if table.find(self.AbilityNames,v.Name) then
                            Found = v
                        end
                    end
                    if Found and not Found:FindFirstChild("AutoImage") then
                        local AutoImage = Instance.new("ImageLabel")
                        AutoImage.Name = "AutoImage"
                        AutoImage.Interactable = false
                        AutoImage.Parent = Found
                        AutoImage.Image = "rbxassetid://114159864966636"
                        AutoImage.BackgroundTransparency = 1
                        AutoImage.Size = UDim2.fromScale(0.8,0.8)
                        AutoImage.Position = UDim2.fromScale(0.5,0)
                        AutoImage.AnchorPoint = Vector2.new(0.5,0.4)
                        AutoImage.Visible = GetValue("AutoHatchet") and LocalCharacter.Parent.Name:find("Survi") and LocalCharacter.Name:lower():find("jane")
                    end
                end
            end,
            ["GetCharacterLevel"] = function(self, Character)
                if not Character then return 0 end
                local Humanoid = Character:FindFirstChildOfClass("Humanoid")
                local RootPart = Character:FindFirstChild("HumanoidRootPart") or Humanoid and Humanoid.RootPart
                if not RootPart or not self.Levels then return 0 end
                local Level = 0
                for i, Attachment in self.Levels:GetChildren() do
                    if Attachment:IsA("Attachment") then
                        local Number = tonumber(Attachment.Name:match("%d+"))
                        if Number and Number > Level then
                            local Matches = true
                            for i2, Effect in Attachment:GetChildren() do
                                if not RootPart:FindFirstChild(Effect.Name) then
                                    Matches = false
                                    break
                                end
                            end
                            if Matches then
                                Level = Number
                            end
                        end
                    end
                end
                return Level
            end,
            ["GetClosestKiller"] = function(self,Distance)
                Distance = Distance or 55
                local SelectedKiller
                for i,v in KillersFolder:GetChildren() do
                    if Players:GetPlayerFromCharacter(v) and LocalRoot and v:FindFirstChild("HumanoidRootPart") and v:FindFirstChildOfClass("Humanoid") and v:FindFirstChildOfClass("Humanoid").Health > 0 and (v:FindFirstChild("HumanoidRootPart").Position - LocalRoot.Position).Magnitude < Distance then
                        Distance = (v:FindFirstChild("HumanoidRootPart").Position - LocalRoot.Position).Magnitude
                        SelectedKiller = v
                    end
                end
                return SelectedKiller,Distance
            end,
            ["OnLoop"] = function(self)
                if not GetValue("AutoHatchet") then return end
                local FireSignal = GetFunction(firesignal,FireSignal)
                local Ability
                if not AbilityContainer then return end
                for i,v in AbilityContainer:GetChildren() do
                    if table.find(self.AbilityNames,v.Name) then
                        Ability = v
                    end
                end
                if not LocalHumanoid or not LocalCharacter or LocalCharacter:GetAttribute("DisableShiftLockMovement") or LocalCharacter:GetAttribute("DoingActionPower") or not Ability or not Ability:FindFirstChild("Clipping") or Ability:FindFirstChild("Clipping").Visible == false or Ability:FindFirstChild("Clipping").Size.Y.Scale ~= 1 then return end
                if (self:GetClosestKiller(GetValue("AutoHatchet",true):GetAttribute("Range"))) and self:GetCharacterLevel(self:GetClosestKiller()) >= GetValue("AutoHatchetLevel") and self:GetClosestKiller():FindFirstChild("HumanoidRootPart") and not self:GetClosestKiller():FindFirstChild("HumanoidRootPart"):FindFirstChild("InvincibleFX") then
                    LocalCharacter:SetAttribute("DoingActionPower",true)
                    if FireSignal and Ability then
                        FireSignal(Ability.MouseButton1Down)
                        FireSignal(Ability.MouseButton1Click)
                    elseif NetworkEvent then
                        if GetValue("OfficialGame") then
                            for i,v in self.AbilityNames do
                                NetworkEvent:FireServer("UseActorAbility",{[1] = v})
                            end
                        else
                            for i,v in self.AbilityNames do
                                NetworkEvent:FireServer("UseActorAbility",{[1] = v})
                                NetworkEvent:FireServer("UseActorAbility",v)
                            end
                        end
                    end
                    local CameraTarget 
                    local SelectedVelocity
                    CameraTarget = RunService.RenderStepped:Connect(function()
                        local ClosestKiller,Dis = self:GetClosestKiller()
                        if not ClosestKiller or not ClosestKiller:FindFirstChild("HumanoidRootPart") then return end
                        local KillerRootPos = ClosestKiller:FindFirstChild("HumanoidRootPart").Position
                        local SelectedPosition = Vector3.new(KillerRootPos.X,LocalRoot.Position.Y,KillerRootPos.Z)
                        local TargetCFrame = CFrame.new(LocalRoot.Position, SelectedPosition)
                        LocalCharacter:SetPrimaryPartCFrame(TargetCFrame)
                        if not SelectedVelocity and LocalCharacter:GetAttribute("DisableShiftLockMovement") then
                            LocalRoot.Velocity = TargetCFrame.LookVector * 45
                            SelectedVelocity = LocalRoot.Velocity
                        elseif LocalCharacter:GetAttribute("DisableShiftLockMovement") then
                            SelectedVelocity = LocalRoot.Velocity:Lerp(SelectedVelocity or LocalRoot.Velocity,GetValue("AutoHatchet",true):GetAttribute("Accuracy")/100)
                            LocalRoot.Velocity = SelectedVelocity
                        end
                    end)
                    local Timeout = workspace.DistributedGameTime + 1
                    task.wait(0.6)
                    LocalCharacter:SetAttribute("DisableShiftLockMovement",true)
                    repeat
                        task.wait(0.05)
                    until FOVMultipliers:FindFirstChild("HitRegistered") or workspace.DistributedGameTime > Timeout
                    LocalRoot.Velocity = LocalRoot.Velocity * 0.15
                    CameraTarget:Disconnect()
                    task.wait(0.1)
                    LocalCharacter:SetAttribute("DisableShiftLockMovement",false)
                    task.wait(1.6)
                    LocalCharacter:SetAttribute("DoingActionPower",nil)
                end
            end,
            ["CustomSetup"] = function(self)
                self.DisplayTitle = self.DisplayTitle:gsub("Jane Doe",RichTextGradientColor("Jane Doe",{Color3.fromRGB(196, 171, 126),Color3.fromRGB(156, 107, 46),Color3.fromRGB(185, 96, 214)}))
                if AbilityContainer then
                    self:SetupUI(AbilityContainer)
                end
                MainUI.ChildAdded:Connect(function(Child)
                    self:SetupUI(Child)
                end)
            end
        },
        ["AutoHatchetLevel"] = {
            ["DisplayDescription"] = "ค่าเลเวลที่จะเริ่มใช้ขวานอัตโนมัติ",
            ["DisplayTitle"] = "เลเวลขั้นต่ำของขวานอัตโนมัติ",
            ["LayoutOrder"] = 23,
            ["Savable"] = true,
            ["InstanceType"] = "NumberValue",
            ["DefaultInstanceValue"] = 2,
            ["Requirement"] = "Survivor:JaneDoe|AutoHatchet",
            ["ExtraData"] = {
                ["MaxValue"] = 3,
                ["MinValue"] = 0,
                ["Step"] = 1,
            },
            ["Levels"] = ReplicatedStorage:FindFirstChild("Resonance",true) and ReplicatedStorage:FindFirstChild("Resonance",true):FindFirstChild("ParticleHolder",true),
            ["CustomSetup"] = function(self)
                if self.Levels then
                    local AmountOfLevels = #self.Levels:QueryDescendants("Attachment")
                    self.Instance:SetAttribute("MaxValue",AmountOfLevels)
                    self.DefaultInstanceValue = AmountOfLevels - 1
                    self.Instance.Value = math.clamp(self.Instance.Value,0,AmountOfLevels)
                end
            end
        },
        ["AutoTrick"] = {
            ["DisplayDescription"] = "ทำทริคกระโดดของ Sk8 โดยอัตโนมัติ",
            ["DisplayTitle"] = '<stroke thickness="0.7">Veeronica</stroke> ทริคอัตโนมัติ',
            ["LayoutOrder"] = 24,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Survivor:Veeronica|require",
            ["CustomSetup"] = function(self)
                self.DisplayTitle = self.DisplayTitle:gsub("Veeronica",RichTextGradientColor("Veeronica",{Color3.fromRGB(255, 146, 255), Color3.fromRGB(255, 68, 102)}))
                if not GetValue("require") or not SurvivorAssets:FindFirstChild("Veeronica") then return end
                self.Sprinting = require(ReplicatedStorage.Systems.Character.Game.Sprinting)
                self.Behavior = ReplicatedStorage.Assets.Survivors.Veeronica.Behavior
                self.Network = require(Network)
                self:Patch()
                self.Behavior.ChildAdded:Connect(function(Child)
                    self:Watch(Child)
                end)
                for i,v in self.Behavior:GetChildren() do
                    self:Watch(v)
                end
            end,
            ["Patch"] = function(self)
                local Connection = self.Network:RemoveConnection("UseActorAbility", "REMOTE_EVENT")
                if not Connection then return end

                local Original = Connection.Callback
                self.Network:SetConnection("UseActorAbility", "REMOTE_EVENT", function(Ability, ...)
                    if not (self.Instance.Value and Ability == "Sk8") then
                        return Original(Ability, ...)
                    end
                    local Device = LocalPlayer:GetAttribute("Device")
                    local Button = self.Sprinting.MobileButton
                    self.TrickInput = nil
                    self.Sprinting.MobileButton = {
                        MouseButton1Down = {Connect = function(i, Function)
                            self.TrickInput = Function
                            return {Disconnect = function() end}
                        end,},
                        MouseButton1Up = {Connect = function()
                            return {Disconnect = function() end}
                        end,},
                    }
                    LocalPlayer:SetAttribute("Device","Mobile")
                    local Result = Original(Ability,...)
                    self.Sprinting.MobileButton = Button
                    LocalPlayer:SetAttribute("Device",Device)
                    return Result
                end)
            end,
            ["Watch"] = function(self,Child)
                if not Child:IsA("Highlight") then return end
                local function Ready()
                    if Child.Adornee == LocalPlayer.Character and self.Instance.Value and self.TrickInput then
                        self.TrickInput("TrickInput", Enum.UserInputState.Begin)
                    end
                end
                local Changed = Child:GetPropertyChangedSignal("Adornee"):Connect(Ready)
                Child.Destroying:Connect(function()
                    Changed:Disconnect()
                end)
                Ready()
            end,
            ["CharacterAdded"] = function(self)
                self.TrickInput = nil
            end
        },
        ["AutoTelekinesis"] = {
            ["DisplayDescription"] = "ใช้ทักษะพลังจิต (Telekinesis) เมื่อ Survivor อยู่ใกล้คุณ",
            ["DisplayTitle"] = '<stroke thickness="0.7">Stalker</stroke> ใช้ Telekinesis อัตโนมัติ',
            ["LayoutOrder"] = 30,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Killer:Stalker",
            ["ExtraData"] = {
                ["Range"] = 25,
                ["SpawnOffset"] = 7,
                ["WallDistance"] = 11,
                ["ShowPositionChoice"] = false
            },
            ["ScriptFunction"] = function(self, Value)
                local BlockAbilityUI = MainUI and AbilityContainer and AbilityContainer:FindFirstChild("Telekinesis")
                local AutoImage = BlockAbilityUI and BlockAbilityUI:FindFirstChild("AutoImage")
                if Value and AutoImage then
                    AutoImage.Visible = true
                elseif AutoImage then
                    AutoImage.Visible = false
                end
            end,
            ["SetupUI"] = function(self,AbilityContainer)
                if AbilityContainer:FindFirstChild("Telekinesis") and not AbilityContainer:FindFirstChild("Telekinesis"):FindFirstChild("AutoImage") then
                    local AutoImage = Instance.new("ImageLabel")
                    AutoImage.Name = "AutoImage"
                    AutoImage.Interactable = false
                    AutoImage.Parent = AbilityContainer:FindFirstChild("Telekinesis")
                    AutoImage.Image = "rbxassetid://114159864966636"
                    AutoImage.BackgroundTransparency = 1
                    AutoImage.Size = UDim2.fromScale(0.8,0.8)
                    AutoImage.Position = UDim2.fromScale(0.5,0)
                    AutoImage.AnchorPoint = Vector2.new(0.5,0.4)
                    AutoImage.Visible = GetValue("AutoTelekinesis") and LocalCharacter.Parent.Name:find("Killer")
                end
            end,
            ["GetClosestSurvivor"] = function(self)
                local Distance = GetValue("AutoTelekinesis","Range") or 25
                local Selected
                self.Params.IncludeInstances = {GameMap,workspace:FindFirstChild("Lobby",true)}
                for i,v in SurvivorsFolder:GetChildren() do
                    local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart")
                    local WallCheckCast = LocalRoot and HumanoidRootPart and workspace:Raycast(LocalRoot.Position,HumanoidRootPart.Position - LocalRoot.Position,self.Params)
                    if Players:GetPlayerFromCharacter(v) and LocalRoot and HumanoidRootPart and v:FindFirstChildOfClass("Humanoid") and v:FindFirstChildOfClass("Humanoid").Health > 0 and (HumanoidRootPart.Position - LocalRoot.Position).Magnitude < Distance and not WallCheckCast then
                        Distance = (HumanoidRootPart.Position - LocalRoot.Position).Magnitude
                        Selected = v
                    end
                end
                return Selected,Distance
            end,
            ["GroundAt"] = function(self,Position)
                local Params = self.Params
                Params.IncludeInstances = {GameMap,workspace:FindFirstChild("Lobby",true)}
                local Result = workspace:Raycast(Position,Vector3.new(0,-60,0),Params)
                return Result and Result.Position or Position - Vector3.new(0,3,0),Result and Result.Normal
            end,
            ["FireTelekinesis"] = function(self,Position,Normal)
                if not NetworkEvent then return end
                if Normal then
                    NetworkEvent:FireServer("UseActorAbility",{[1] = "Telekinesis",[2] = {Normal = Normal,Position =Position}})
                else
                    NetworkEvent:FireServer("UseActorAbility",{[1] = "Telekinesis",[2] = Position})
                end
                if GetValue("AutoTelekinesis","ShowPositionChoice") then
                    local ChoicePos = Instance.new("Part")
                    ChoicePos.Anchored = true
                    ChoicePos.Transparency = 0.5
                    ChoicePos.CastShadow = false
                    ChoicePos.Color = Color3.new(0.25,0.25,0.7)
                    ChoicePos.Size = Vector3.new(2,2,2)
                    ChoicePos.Position = Position
                    ChoicePos.Shape = Enum.PartType.Ball
                    ChoicePos.CanCollide = false
                    ChoicePos.Parent = workspace
                    Debris:AddItem(ChoicePos,5)
                end
                if not GetValue("OfficialGame") then
                    NetworkEvent:FireServer("UseActorAbility","Telekinesis",Position)
                end
            end,
            ["OnLoop"] = function(self)
                if not GetValue("AutoTelekinesis") then return end
                local Ability = AbilityContainer and AbilityContainer:FindFirstChild("Telekinesis")
                if not AbilityContainer or not LocalHumanoid or not LocalCharacter or LocalCharacter:GetAttribute("DoingActionPower") or not Ability or not Ability:FindFirstChild("Clipping") or Ability:FindFirstChild("Clipping").Visible == false or Ability:FindFirstChild("Clipping").Size.Y.Scale ~= 1 then return end
                local ClosestSurvivor = self:GetClosestSurvivor()
                local HumanoidRootPart = ClosestSurvivor and ClosestSurvivor:FindFirstChild("HumanoidRootPart")
                if not NetworkEvent or not HumanoidRootPart or workspace:FindFirstChild("Boulder") then return end
                local Params = self.Params
                Params.IncludeInstances = {GameMap,workspace:FindFirstChild("Lobby",true)}
                local WallCheck = Instance.new("Part")
                WallCheck.Name = "WallCheck"
                WallCheck.Anchored = true
                WallCheck.Transparency = GetValue("AutoTelekinesis","ShowPositionChoice") and 0.5 or 1
                WallCheck.CastShadow = false
                WallCheck.Color = Color3.new(0.25,0.25,0.7)
                WallCheck.Size = Vector3.new(GetValue("AutoTelekinesis","WallDistance"),0.5,GetValue("AutoTelekinesis","WallDistance"))
                WallCheck.CFrame = HumanoidRootPart.CFrame
                WallCheck.Position += Vector3.new(0,1.25,0)
                WallCheck.CanCollide = false
                WallCheck.Parent = workspace
                local GetPartsParams = OverlapParams.new()
                GetPartsParams.IncludeInstances = Params.IncludeInstances
                GetPartsParams.CollisionGroup = "Default"
                GetPartsParams.MaxParts = 1
                local TouchingWalls = workspace:GetPartsInPart(WallCheck,GetPartsParams)
                for i,v in TouchingWalls do
                    if v.Transparency == 1 then
                        table.remove(TouchingWalls,i)
                    end
                end
                local HasTouchingWalls = #(TouchingWalls) > 0
                Debris:AddItem(WallCheck,GetValue("AutoTelekinesis","ShowPositionChoice") and (HasTouchingWall and 5 or 2) or 0)
                if HasTouchingWall then
                    return 
                end
                LocalCharacter:SetAttribute("DoingActionPower",true)
                local SummonPosition,Normal = self:GroundAt((HumanoidRootPart.CFrame * CFrame.new(0,0,-(GetValue("AutoTelekinesis","SpawnOffset") or 4) * math.clamp(HumanoidRootPart.Velocity.Magnitude / 6,1,1.65))).Position)
                self:FireTelekinesis(SummonPosition,Normal)
                WallCheck.Color = Color3.new(0.25,0.7,0.325)
                task.wait(0.9)
                local BoulderRoot = workspace:FindFirstChild("Boulder") and workspace:FindFirstChild("Boulder"):FindFirstChild("Root")
                if ClosestSurvivor.Parent and HumanoidRootPart.Parent and BoulderRoot then
                    for i = 1,150 do
                        BoulderRoot = workspace:FindFirstChild("Boulder") and workspace:FindFirstChild("Boulder"):FindFirstChild("Root")
                        if (self:GetClosestSurvivor()) then
                            ClosestSurvivor = self:GetClosestSurvivor()
                            HumanoidRootPart = ClosestSurvivor and ClosestSurvivor:FindFirstChild("HumanoidRootPart")
                        end
                        if not BoulderRoot or not BoulderRoot.Parent or not HumanoidRootPart then print("STOPPED") break end
                        local AimPosition = HumanoidRootPart.Position + Vector3.new(0,math.clamp(math.sqrt(math.max(HumanoidRootPart.Velocity.Magnitude - 3,0) / 8),0,2),0)
                        local Result = workspace:Raycast(BoulderRoot.Position,(AimPosition - BoulderRoot.Position).Unit * 1300,Params)
                        if Result and Result.Position then
                            if GetValue("AutoTelekinesis","ShowPositionChoice") then
                                print(Result)
                            end
                            self:FireTelekinesis(Result.Position + Vector3.new(0,0.05,0))
                        end
                        task.wait(0.05)
                    end
                end
                task.wait(0.2)
                LocalCharacter:SetAttribute("DoingActionPower",false)
            end,
            ["CustomSetup"] = function(self)
                self.DisplayTitle = self.DisplayTitle:gsub("Stalker",RichTextGradientColor("Stalker",{Color3.fromRGB(255, 54, 54),Color3.fromRGB(103, 91, 91),Color3.fromRGB(255, 54, 54),Color3.fromRGB(103, 91, 91),Color3.fromRGB(255, 54, 54)}))
                local Params = RaycastParams.new()
                Params.CollisionGroup = "Default"
                Params.IgnoreWater = true
                self.Params = Params
                if AbilityContainer then
                    self:SetupUI(AbilityContainer)
                end
                MainUI.ChildAdded:Connect(function(Child)
                    self:SetupUI(Child)
                end)
            end
        },
    },

    ["Features"] = {
        ["TabAttributes"] = {
            ["DisplayTitle"] = "ฟังก์ชั่น",
            ["LayoutOrder"] = 3,
            ["SidebarShown"] = true,
            ["Icon"] = "rbxassetid://122677365660623",
            ["Banner"] = "rbxassetid://3026934832"
        },
        ["DisableKillerWalls"] = {
            ["DisplayDescription"] = "ปิดกำแพงบางๆ ของ Killer",
            ["DisplayTitle"] = "ปิดกำแพงของ Killer",
            ["LayoutOrder"] = 2,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["GetNearbyWalls"] = function(self, Selected)
                if not Selected or not GameMap then return {} end
                local Params = OverlapParams.new()
                Params.BruteForceAllSlow = true
                Params.IncludeInstances = {GameMap}
                local BoxSize = Selected.Size
                local Result = workspace:GetPartBoundsInBox(Selected.CFrame,Selected.Size,Params)
                local Walls = {}
                for i, v in Result do
                    if not(v == Selected or v.Parent.Name:find("Decoration") or v.CollisionGroup ~= "Killers" or v.Name:lower() == "inviisble") then
                        Walls[#Walls + 1] = v
                    end
                end
                return Walls
            end,
            ["GetNearbyDecoration"] = function(self, Selected)
                if not Selected or not GameMap or Selected.Name:lower() == "inviisble" then return {} end
                local Params = OverlapParams.new()
                Params.BruteForceAllSlow = true
                Params.IncludeInstances = GameMap:QueryDescendants("#KillerWallDetail,#KillerFrame")
                local Result = workspace:GetPartBoundsInBox(Selected.CFrame,Selected.Size,Params)
                local Decorations = {}
                for i, v in Result do
                    local MainDecoration = v:FindFirstAncestor("KillerWallDetail") or v:FindFirstAncestor("KillerFrame")
                    if MainDecoration and not table.find(Decorations, MainDecoration) then
                        table.insert(Decorations, MainDecoration)
                    end
                end
                return Decorations
            end,
            ["DefaultProperty"] = function(self,Object,Property)
                if not Object then return end
                if not Object:GetAttribute(Property) then
                    Object:SetAttribute(Property,Object[Property])
                end
            end,
            ["HandleDisableKillerWalls"] = function(self,MainValue,Tween)
                local function ColorBrightness(Color,Brightness)
                    local H, S, V = Color:ToHSV()
                    return Color3.fromHSV(H, S, math.clamp(V * Brightness, 0, 1))
                end
                if GameMap then
                    for i,v in GameMap:QueryDescendants("BasePart[CollisionGroup=Killers]") do
                        if math.min(v.Size.X,v.Size.Z) > 5 or (v.Size.Magnitude > 95 and #self:GetNearbyWalls(v) == 0) or v.Parent.Name:upper() == "GENERATOR" then continue end
                        self:DefaultProperty(v,"CanCollide")
                        self:DefaultProperty(v,"Color")
                        if not v:GetAttribute("WalkedThrough") then
                            v.CanTouch = true
                        end
                        local Value = not v:GetAttribute("WalkedThrough") and MainValue or false
                        local Color = Value and Color3.new(0,1,0) or v:GetAttribute("Color") or Color3.new(1,0,0)
                        local Mesh = v:FindFirstChildOfClass("SpecialMesh")
                        local NearbyDecorations = self:GetNearbyDecoration(v)
                        self:DefaultProperty(Mesh,"VertexColor")
                        local VertexColor = Value and Vector3.new(0,Mesh and Mesh.VertexColor.Magnitude or 255,0) or Mesh and Mesh:GetAttribute("VertexColor") or Vector3.new(255,0,0)
                        v.CanCollide = v:GetAttribute("CanCollide") ~= false and not Value or false
                        v.Color = Color
                        if Mesh then
                            Mesh.VertexColor = VertexColor
                        end
                        for i,SelectionBox:SelectionBox in v:QueryDescendants("> SelectionBox") do
                            self:DefaultProperty(SelectionBox,"Color3")
                            self:DefaultProperty(SelectionBox,"SurfaceColor3")
                            SelectionBox.Color3 = Value and Color or SelectionBox:GetAttribute("Color3")
                            SelectionBox.SurfaceColor3 = Value and Color or SelectionBox:GetAttribute("SurfaceColor3")
                        end
                        for i,v in NearbyDecorations do
                            for i,v2 in v:QueryDescendants("Texture") do
                                self:DefaultProperty(v2,"Color3")
                                v2.Color3 = Value and Color3.new(0,0,0) or v2:GetAttribute("Color3")
                            end
                            for i,v2 in v:QueryDescendants("ParticleEmitter") do
                                self:DefaultProperty(v2,"Color")
                                local H,S,V = v2.Color.Keypoints[1].Value:ToHSV()
                                v2.Color = (Value and ColorSequence.new(Color3.fromHSV(0.33, 1, V))) or v2:GetAttribute("Color")
                            end
                            if v:FindFirstChildOfClass("MeshPart") then
                                self:DefaultProperty(v:FindFirstChildOfClass("MeshPart"),"Color")
                                v:FindFirstChildOfClass("MeshPart").Color = Value and Color or v:FindFirstChildOfClass("MeshPart"):GetAttribute("Color")
                            end
                        end
                    end
                end
            end,
            ["ScriptFunction"] = function(self, Value, Starting)
                if Starting then
                    if GetValue("PrivateServer") then
                        self.Instance:SetAttribute("DisplayDescription",self.Instance:GetAttribute("DisplayDescription"):gsub("%s?<b>.-</b>", ""))
                    end
                end
                self:HandleDisableKillerWalls(Value)
            end,
            ["CharacterAdded"] = function(self)
                LocalRoot.CanTouch = true
                LocalRoot.Touched:Connect(function(Hit)
                    if Hit and Hit.Parent and Hit.CollisionGroup == "Killers" and Hit:IsDescendantOf(GameMap) and Hit.Name:lower() ~= "inviisble" and Hit:GetAttribute("WalkedThrough") == nil and Hit.CanQuery and Hit.Parent.Name:upper() ~= "GENERATOR" and GetValue("DisableKillerWalls") then
                        Hit:SetAttribute("WalkedThrough","Ignore")
                        local NearbyWalls = self:GetNearbyWalls(Hit)
                        for i,v in NearbyWalls do
                            v:SetAttribute("WalkedThrough","Ignore")
                        end
                        task.delay(0.3,function()
                            if Hit and Hit.Parent then
                                Hit:SetAttribute("WalkedThrough",true)
                                for i,v in NearbyWalls do
                                    v:SetAttribute("WalkedThrough",true)
                                end
                                task.wait()
                                self:HandleDisableKillerWalls(GetValue("DisableKillerWalls"),true)
                            end
                        end)
                        task.delay(4.5,function()
                            if Hit and Hit.Parent then
                                Hit:SetAttribute("WalkedThrough",nil)
                                for i,v in NearbyWalls do
                                    v:SetAttribute("WalkedThrough",nil)
                                end
                                task.wait()
                                self:HandleDisableKillerWalls(GetValue("DisableKillerWalls"),true)
                            end
                        end)
                    end
                end)
            end,
            ["CustomSetup"] = function(self)
                InGame.ChildAdded:Connect(function(Child)
                    if Child.Name == "Map" then
                        task.delay(2,self.HandleDisableKillerWalls,self,GetValue("DisableKillerWalls"))
                    end
                end)
            end
        },
        ["DisableToxicTrails"] = {
            ["DisplayDescription"] = "ปิดร่องรอยที่สร้างความเสียหายของ John Doe",
            ["DisplayTitle"] = "ปิดร่องรอยของ <b>John Doe</b>",
            ["LayoutOrder"] = 3,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Killer:JohnDoe",
            ["ScriptFunction"] = function(self, Value)
                for i,v in InGame:GetChildren() do
                    if v:IsA("Folder") and (v.Name):find("JohnDoeTrail") then
                        for i,v2 in v:GetChildren() do
                            if v2:IsA("BasePart") then
                                v2.CanTouch = not Value
                            end
                        end
                    end
                end
            end,
            ["CustomSetup"] = function(self)
                if InGame then
                    InGame.ChildAdded:Connect(function(Child)
                        if Child:IsA("Folder") and (Child.Name):find("JohnDoeTrail") then
                            task.wait()
                            for i,v in Child:GetChildren() do
                                if v:IsA("BasePart") then
                                    v.CanTouch = not GetValue("DisableToxicTrails")
                                end
                            end
                            if not Child:GetAttribute("Checked") then
                                Child:SetAttribute("Checked", true)
                                Child.ChildAdded:Connect(function(v)
                                    if v:IsA("BasePart") then
                                        v.CanTouch = not GetValue("DisableToxicTrails")
                                    end
                                end)
                            end
                        end
                    end)
                end
            end
        },
        ["DisableFootprints"] = {
            ["DisplayDescription"] = "ปิดรอยเท้าที่ John Doe สร้าง",
            ["DisplayTitle"] = "ปิดรอยเท้าของ <b>John Doe</b>",
            ["LayoutOrder"] = 4,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Killer:JohnDoe",
            ["ScriptFunction"] = function(self, Value)
                for i,v in InGame:GetChildren() do
                    if v:IsA("Folder") and (v.Name):find("Shadows") then
                        for i,v2 in v:GetChildren() do
                            if v2:IsA("BasePart") then
                                v2.CanTouch = not Value
                            end
                        end
                        if not v:GetAttribute("Checked") then
                            v:SetAttribute("Checked", true)
                            v.ChildAdded:Connect(function(GrandChild)
                                if GrandChild:IsA("BasePart") then
                                    GrandChild.CanTouch = not GetValue("DisableFootprints")
                                end
                            end)
                        end
                    end
                end
            end,
            ["CustomSetup"] = function(self)
                if InGame then
                    InGame.ChildAdded:Connect(function(Child)
                        if Child:IsA("Folder") and (Child.Name):find("Shadows") then
                            task.wait()
                            for i,v in Child:GetChildren() do
                                if v:IsA("BasePart") then
                                    v.CanTouch = not GetValue("DisableFootprints")
                                end
                            end
                            if not Child:GetAttribute("Checked") then
                                Child:SetAttribute("Checked", true)
                                Child.ChildAdded:Connect(function(v)
                                    if v:IsA("BasePart") then
                                        v.CanTouch = not GetValue("DisableFootprints")
                                    end
                                end)
                            end
                        end
                    end)
                end
            end
        },
        ["SmallerSpikeCollisions"] = {
            ["DisplayDescription"] = "ลดขนาด Hitbox ของหนามจากทักษะของ John Doe",
            ["DisplayTitle"] = "ลดขนาด Hitbox ของหนาม",
            ["LayoutOrder"] = 5,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Killer:JohnDoe",
            ["ScriptFunction"] = function(self, Value)
                for i,v in InGame:GetChildren() do
                    if v.Name == "SpikeCollision" then
                        v.Size = Value and Vector3.new(11,3.5,3.5) or Vector3.new(11, 5, 5)
                        v.Shape = Value and Enum.PartType.Cylinder or Enum.PartType.Block
                    end
                end
            end,
            ["CustomSetup"] = function(self)
                if InGame then
                    InGame.ChildAdded:Connect(function(Child)
                        if Child.Name == "SpikeCollision" then
                            task.delay(3.5,function()
                                Child.Size = GetValue("SmallerSpikeCollisions") and Vector3.new(11,3.5,3.5) or Vector3.new(11, 5, 5)
                                Child.Shape = GetValue("SmallerSpikeCollisions") and Enum.PartType.Cylinder or Enum.PartType.Block
                            end)
                        end
                    end)
                end
            end
        },
        ["EnableJumping"] = {
            ["DisplayDescription"] = "เปิดการกระโดดในจังหวะที่ปกติจะกระโดดไม่ได้",
            ["DisplayTitle"] = "เปิดการกระโดด",
            ["LayoutOrder"] = 7,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["HandleAllowJumping"] = function(self,Value)
                if LocalHumanoid and not LocalHumanoid:GetAttribute("JumpingConnection") then
                    if Value then
                        if not LocalHumanoid:GetAttribute("JumpingConnection") then
                            LocalHumanoid:SetAttribute("JumpingConnection",LocalHumanoid.JumpPower)
                        else
                            return
                        end
                        local Connection;Connection = LocalHumanoid.StateChanged:Connect(function(old,new)
                            if LocalHumanoid.FloorMaterial == Enum.Material.Air then 
                                return
                            end
                            if not LocalCharacter.Parent.Name:lower():find("spectat") and new == Enum.HumanoidStateType.Jumping or new == Enum.HumanoidStateType.Freefall and LocalHumanoid.JumpPower > 0 and (GetValue("EnableJumping") or false) and not LocalHumanoid:GetAttribute("CDJump") then
                                if not(GetValue("EnableJumping")) then
                                    Connection:Disconnect()
                                    LocalHumanoid.JumpPower = LocalHumanoid:GetAttribute("JumpingConnection") or 0
                                    LocalHumanoid:SetAttribute("JumpingConnection",nil)
                                    return
                                end
                                LocalHumanoid:GetPropertyChangedSignal("FloorMaterial"):Wait()
                                if LocalHumanoid.FloorMaterial == Enum.Material.Air then
                                    LocalHumanoid.JumpPower = 0
                                else
                                    return
                                end
                                LocalHumanoid:SetAttribute("CDJump",true)
                                task.wait(1.25)
                                if GetValue("EnableJumping") then
                                    LocalHumanoid.JumpPower = 47
                                else
                                    Connection:Disconnect()
                                    LocalHumanoid.JumpPower = LocalHumanoid:GetAttribute("JumpingConnection") or 0
                                    LocalHumanoid:SetAttribute("JumpingConnection",nil)
                                end
                                LocalHumanoid:SetAttribute("CDJump",nil)
                            end
                        end)
                    end
                    LocalHumanoid.JumpPower = Value and 47 or 0
                end
            end,
            ["ScriptFunction"] = function(self, Value)
                self:HandleAllowJumping(Value)
            end,
            ["CharacterAdded"] = function(self)
                task.delay(0.25,self.HandleAllowJumping,self,GetValue("EnableJumping"))
            end
        },
        ["StaminaPreset"] = {
            ["DisplayDescription"] = "เลือกค่าพรีเซ็ตของ Stamina",
            ["DisplayTitle"] = "พรีเซ็ต Stamina",
            ["LayoutOrder"] = 8,
            ["Savable"] = true,
            ["InstanceType"] = "StringValue",
            ["DefaultInstanceValue"] = "Original",
            ["Requirement"] = "require",
            ["ExtraData"] = {
                ["Options"] = "Original|Realistic|Semi-Realistic|Infinite"
            },
            ["OnLoop"] = function()
                local StaminaPreset = GetValue("StaminaPreset")
                if StaminaPreset ~= "Original" and MainModule and MainModule.MaxStamina then
                    if StaminaPreset == "Infinite" then
                        rawset(MainModule, "Stamina", MainModule.MaxStamina)
                    else
                        local MaxStamina = MainModule.MaxStamina
                        if MainModule.Stamina < MaxStamina * 0.8 then
                            rawset(MainModule, "Stamina", math.min(MainModule.Stamina + MaxStamina * (StaminaPreset == "Semi-Realistic" and 0.005 or 0.0025), MaxStamina))
                        end
                    end
                end
            end,
            ["CharacterAdded"] = function(self)
                if TempUI then
                    task.spawn(function()
                        local AmountUI = (TempUI:FindFirstChild("PlayerInfo") or TempUI:WaitForChild("PlayerInfo")) and TempUI.PlayerInfo:FindFirstChild("Bars") and TempUI.PlayerInfo.Bars:FindFirstChild("Stamina") and TempUI.PlayerInfo.Bars.Stamina:FindFirstChild("Amount")
                        if AmountUI and MainModule then
                            local OriginalAmountUI = AmountUI
                            local InfiniteStaminaElement = OriginalAmountUI:Clone()
                            local CenterStaminaCounter = TempUI:FindFirstChild("CenterStaminaCounter")
                            local CenterDrainBar = TempUI:FindFirstChild("Drain")
                            if CenterStaminaCounter then
                                CenterStaminaCounter:SetAttribute("WasVisible", CenterStaminaCounter.Visible)
                                CenterStaminaCounter.Visible = GetValue("StaminaPreset") ~= "Infinite" and CenterStaminaCounter:GetAttribute("WasVisible")
                            end
                            if CenterDrainBar then
                                CenterDrainBar:SetAttribute("WasVisible", CenterDrainBar.Visible)
                                CenterDrainBar.Visible = GetValue("StaminaPreset") ~= "Infinite" and CenterDrainBar:GetAttribute("WasVisible")
                            end
                            InfiniteStaminaElement.Name = "InfiniteAmount"
                            InfiniteStaminaElement.Text = "∞"
                            InfiniteStaminaElement.Parent = OriginalAmountUI.Parent
                            InfiniteStaminaElement.Visible = GetValue("StaminaPreset") == "Infinite"
                            InfiniteStaminaElement.Size = UDim2.new(0.225,0,0.7,14)
                            OriginalAmountUI.Visible = GetValue("StaminaPreset") ~= "Infinite"
                            if not GetValue("StaminaPreset",true) then return end
                            local InfViewConnection;InfViewConnection = GetValue("StaminaPreset",true):GetPropertyChangedSignal("Value"):Connect(function()
                                if InfiniteStaminaElement and OriginalAmountUI then
                                    InfiniteStaminaElement.Visible = GetValue("StaminaPreset") == "Infinite"
                                    OriginalAmountUI.Visible = GetValue("StaminaPreset") ~= "Infinite"
                                    if CenterStaminaCounter then
                                        CenterStaminaCounter.Visible = GetValue("StaminaPreset") ~= "Infinite" and CenterStaminaCounter:GetAttribute("WasVisible")
                                    end
                                    if CenterDrainBar then
                                        CenterDrainBar.Visible = GetValue("StaminaPreset") ~= "Infinite" and CenterDrainBar:GetAttribute("WasVisible")
                                    end
                                else
                                    InfViewConnection:Disconnect()
                                end
                            end)
                            TempUI.Destroying:Once(function()
                                InfViewConnection:Disconnect()
                            end)
                        end
                    end)
                    for i,v in TempUI:QueryDescendants("#redFlash,#injuredVignette") do
                        v.Visible = not GetValue("HideInjury")
                    end
                end
            end
        },
        ["AutoStopSprint"] = {
            ["DisplayDescription"] = "หยุดวิ่งอัตโนมัติเมื่อ Stamina เหลือ 1",
            ["DisplayTitle"] = "หยุดวิ่งอัตโนมัติ",
            ["LayoutOrder"] = 9,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "StaminaPreset~Infinite|require",
            ["CharacterAdded"] = function(self)
                if MainModule and GetValue("require") then
                    local StaminaConnection;StaminaConnection = MainModule.StaminaChanged:Connect(function()
                        if GetValue("AutoStopSprint") and rawget(MainModule,"Stamina") <= 1 and rawget(MainModule,"IsSprinting") then
                            if Network then
                                require(Network):FireConnection("DisableSprinting","",true)
                            elseif MainModule and rawget(MainModule,"Toggle") then
                                MainModule:Toggle()
                            else
                                self.Savable = false
                                self.Instance.Value = false
                                self.Requirement = true
                            end
                            MainModule.CanSprint = false
                            task.delay(0.65,function()
                                if Network then
                                    require(Network):FireConnection("DisableSprinting","",false)
                                else
                                    MainModule.CanSprint = true
                                end
                            end)
                        end
                    end)
                end
            end
        },
        ["AntiSlowness"] = {
            ["DisplayDescription"] = "ลบเอฟเฟกต์เชื่องช้าทุกประเภท",
            ["DisplayTitle"] = "ต้านสถานะเชื่องช้า",
            ["LayoutOrder"] = 10,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Check"] = function(self,ValueInstance)
                if GetValue("AntiSlowness") then
                    if ValueInstance and ValueInstance.Name ~= "Sprinting" and ValueInstance.Name:lower() ~= "emoting" then
                        if ValueInstance.Name == "DirectionalMovement" or ValueInstance.Name == "FixingGenerator" or ValueInstance.Name:upper() == "ENRAGED" then
                            if ValueInstance.Value < 1 then
                                ValueInstance.Value = 1
                            end
                            ValueInstance:GetPropertyChangedSignal("Value"):Connect(function()
                                if ValueInstance.Value < 1 then
                                    ValueInstance.Value = 1
                                end
                            end)
                        elseif ValueInstance.Value > 0.03 and ValueInstance.Value < 1 then
                            ValueInstance:Destroy()
                        else
                            ValueInstance:GetPropertyChangedSignal("Value"):Connect(function()
                                if ValueInstance.Value > 0.03 and ValueInstance.Value < 1 then
                                    ValueInstance:Destroy()
                                end
                            end)
                        end
                    end
                end
            end,
            ["ScriptFunction"] = function(self,Value)
                if not Value or not SpeedMultipliers then
                    return
                end
                for i,Child in SpeedMultipliers:GetChildren() do
                    self:Check(Child)
                end
            end,
            ["CharacterAdded"] = function(self)
                if SpeedMultipliers ~= nil and SpeedMultipliers.Parent ~= nil and typeof(SpeedMultipliers) == "Instance" then
                    SpeedMultipliers.ChildAdded:Connect(function(Child)
                        if not Child:IsA("NumberValue") or Child.Name == "Sprinting" or Child.Name:lower() == "emoting" then
                            return
                        end
                        self:Check(Child)
                    end)
                end
            end
        },
        ["AnimationChanger"] = {
            ["DisplayDescription"] = "เลือกตัวละคร/สกิน เพื่อใช้แอนิเมชันแทน",
            ["DisplayTitle"] = "เปลี่ยนแอนิเมชัน",
            ["LayoutOrder"] = 12,
            ["Savable"] = false,
            ["InstanceType"] = "StringValue",
            ["DefaultInstanceValue"] = "Original",
            ["Requirement"] = "require",
            ["ExtraData"] = {
                ["StopOverride"] = false,
                ["Options"] = "Original|Jason|Jason IV|Slasher|Slasher IV|c00lkidd|c00lkidd IV|c0llabk1dd|John Doe|JohnDoe IV|Noli|Noli IV|1x1x1x1|1x1x1x1 IV|Nosferatu|Azure|Dusekkar|Civilian|Artful|Harken|Erlking|Herobrine|Medic|Sukuna|Retro|Gluttony|Gatito|Lovecore|Treachstone|Screamer|PH0NK1DD|Mafioso|Krystal|Pest|The Admin|Deceiver|VIP|Monster|Friend|The Pestilence|Celebration|P4rtyPwny|Content Creator|Narrator|Devesto|Alfred Drevis|Killer Kyle|Pursuer|TV TIME|c00lskeleton95|dragondudes3|Heaven Executioner|Timeless|Eye of The Abyss|White Pumpkin|Nerfed Demoman|Voidbound test|Sniper|Little Guy|Crouch|NPC Zombie|Default Roblox"
            },
            ["ScriptFunction"] = function(self, Value, Starting)
                if Starting then return end
                if Value == "Original" or self.Instance:GetAttribute("StopOverride") then
                    GetValue("ChangeInLobby",true).Value = Value ~= "Original"
                    if LocalAnimator then
                        local AllTracks = LocalAnimator:GetPlayingAnimationTracks()
                        for i,v in AllTracks do
                            v:Stop(0)
                        end
                    end
                    if LastAnimOriginalUsed then
                        LastAnimOriginalUsed:Play(0)
                    end
                else
                    if LocalAnimator and CanPlayOverrideAnim(LocalCharacter) then
                        local AllTracks = LocalAnimator:GetPlayingAnimationTracks()
                        for i,v in AllTracks do
                            v:Stop(0)
                        end
                        UpdateAnim(LocalHumanoid)
                    end
                end
            end,
            ["CharacterAdded"] = function(self)
                local SupportedOverrides = {"idle","walk","run"}
                OverriddenAnimations = {}
                if not LocalAnimator or not SpeedMultipliers then return end
                LastAnimOriginalUsed = LocalAnimator:GetPlayingAnimationTracks()[1]
                SpeedMultipliers.ChildAdded:Connect(function(Speed)
                    if Speed.Name == "Emoting" and CanPlayOverrideAnim(LocalCharacter) then
                        self.Instance:SetAttribute("StopOverride",true)
                        self:ScriptFunction(self.Instance.Value)
                    end
                end)
                SpeedMultipliers.ChildRemoved:Connect(function(Speed)
                    if Speed.Name == "Emoting" and self.Instance.Value ~= "Original" then
                        self.Instance:SetAttribute("StopOverride",false)
                        self:ScriptFunction(self.Instance.Value)
                    end
                end)
                LocalAnimator.AnimationPlayed:Connect(function(Track)
                    if CanPlayOverrideAnim(LocalCharacter) and MainModule then
                        local Override = Track.Animation:GetAttribute("Overriden")
                        LastAnimOriginalUsed = not Override and Track or LastAnimOriginalUsed
                        local AnimType,CharName = GetAnimationType(tonumber(Track.Animation.AnimationId:match("%d+")))
                        if not Override then
                            for i,v in SupportedOverrides do
                                if AnimType and AnimType:lower():find(v:lower()) then
                                    Track:Stop(0)
                                elseif not AnimType and Track.Looped then
                                    Track:Stop(0)
                                end
                            end
                        end
                        local FoundAction = false
                        for i,v in LocalAnimator:GetPlayingAnimationTracks() do
                            task.spawn(function()
                                local AnimType,Char,Name = GetAnimationType(v.Animation.AnimationId)
                                local IsSupported = false
                                for i,v in SupportedOverrides do
                                    if AnimType and AnimType:lower():find(v:lower()) then
                                        IsSupported = true
                                    end
                                end
                                if v.IsPlaying and not IsSupported and not v:GetAttribute("Ignored") then
                                    FoundAction = v
                                end
                            end)
                        end
                        if FoundAction and Override then
                            Track:Stop(0.2)
                            task.wait(not FoundAction.Looped and FoundAction.Length * 0.95 or 0)
                            if FoundAction.Looped then
                                FoundAction.Stopped:Wait()
                            end
                            FoundAction:SetAttribute("Ignored",true)
                            task.delay(0.2,function()
                                FoundAction:SetAttribute("Ignored",nil)
                            end)
                            UpdateAnim(LocalHumanoid)
                        end
                    end
                end)
                local MoreThanZero = 0
                LocalHumanoid:GetPropertyChangedSignal("MoveDirection"):Connect(function()
                    if GetValue("AnimationChanger") ~= "Original" and MoreThanZero ~= (LocalHumanoid.MoveDirection.Magnitude == 0) then
                        MoreThanZero = (LocalHumanoid.MoveDirection.Magnitude == 0)
                        UpdateAnim(LocalHumanoid)
                    end
                end)
                task.delay(0.05,UpdateAnim,LocalHumanoid)
            end,
            ["CustomSetup"] = function(self)
                local function StartSprintDetection()
                    repeat task.wait(0.1) until MainModule["__sprintedEvent"]
                    MainModule["__sprintedEvent"].Event:Connect(function()
                        if GetValue("AnimationChanger") ~= "Original" then
                            UpdateAnim(LocalHumanoid)
                        end
                    end)
                    MainModule["__sprintedEvent"].Destroying:Once(function()
                        StartSprintDetection()
                    end)
                end
                if MainModule then
                    task.spawn(StartSprintDetection)
                end
            end
        },
        ["ChangeInLobby"] = {
            ["DisplayDescription"] = "เปลี่ยนแอนิเมชันในล็อบบี้ด้วยหรือไม่",
            ["DisplayTitle"] = "เปลี่ยนในล็อบบี้ด้วย",
            ["LayoutOrder"] = 14,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "AnimationChanger~Original",
            ["ScriptFunction"] = function(self, Value, Starting)
                if Starting then return end
                local CanPlay = CanPlayOverrideAnim(LocalCharacter)
                if Value == true then
                    UpdateAnim(LocalHumanoid)
                else
                    if LocalAnimator then
                        local AllTracks = LocalAnimator:GetPlayingAnimationTracks()
                        for i,v in AllTracks do
                            v:Stop(0)
                        end
                        if LastAnimOriginalUsed then
                            LastAnimOriginalUsed:Play(0)
                        end
                        UpdateAnim(LocalHumanoid)
                    end
                end
            end
        },
        ["NoliControl"] = {
            ["DisplayDescription"] = "ให้ควบคุมทักษะ Void Rush ได้ดีขึ้น",
            ["DisplayTitle"] = "Void Rush ที่ควบคุมง่ายขึ้น",
            ["LayoutOrder"] = 15,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Killer:Noli|require",
            ["ScriptFunction"] = function(self, Value, Starting)
                if not Value and Starting then return end
                if NoliConfig then
                    for i, Entry in {
                        {Name = "InitialTurnDuration", Value = 0.005, Default = 1.5},
                        {Name = "TurnSpeed", Value = 10000, Default = 1},
                        {Name = "InitialTurnMult", Value = 1000, Default = 6.6},
                    } do
                        local CurrentValue, Key, Parent = TableValueFind(NoliConfig, function(i, v) return type(i) == "string" and i:find(Entry.Name) and not i:find(Entry.Name .. "OG") end)
                        if Key and Parent then
                            if Value then
                                if not Parent[Key .. "OG"] then
                                    Parent[Key .. "OG"] = Parent[Key]
                                end
                                Parent[Key] = Entry.Value
                            else
                                Parent[Key] = Parent[Key .. "OG"] or Entry.Default
                            end
                        end
                    end
                    if LocalCharacter and LocalCharacter.Parent and LocalCharacter.Parent.Name == "Killers" and not workspace:GetAttribute("NotifCD") then
                        StarterGui:SetCore("SendNotification", {
                            Title = "Information",
                            Text = "Changes only apply the time you become the killer",
                            Duration = 5
                        })
                        workspace:SetAttribute("NotifCD", true)
                        task.delay(10, function()
                            workspace:SetAttribute("NotifCD", nil)
                        end)
                    end
                elseif not NoliConfig and not Starting then
                    self.Instance:SetAttribute("Requirement",true)
                    StarterGui:SetCore("SendNotification", {
                        Title = "Information",
                        Text = `Failed to find Noli's Config Module{GetValue("OfficialGame") and ". Please Report This issue!" or ""}`,
                        Duration = GetValue("OfficialGame") and 12 or 7
                    })
                end
            end
        },
        ["ControllableDash"] = {
            ["DisplayDescription"] = "ให้เลือกทิศทางการ Dash ได้ เหมือนทักษะ Void Rush",
            ["DisplayTitle"] = "ให้ Dash ของ Coolkidd ควบคุมทิศทางได้",
            ["LayoutOrder"] = 16,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["Requirement"] = "Killer:c00lkidd",
            ["DefaultInstanceValue"] = false,
            ["ExtraData"] = {
                ["Responsiveness"] = 100,
            },
            ["CharacterAdded"] = function(self)
                LocalRoot.ChildAdded:Connect(function(Child:LinearVelocity?)
                    if Child:IsA("LinearVelocity") and LocalHumanoid and LocalCharacter.Parent.Name:lower():find("killer") and LocalCharacter.Name:lower():find("lkid") then
                        local OriginalVelocity = Child.LineDirection
                        local OriginalVelocityMag = Child.LineDirection.Magnitude
                        for i,v in SpeedMultipliers:GetChildren() do
                            if v.Name == "HinderedMovement" and GetValue("ControllableDash") and v.Value == 0 then
                                v.Value = 0.005
                            end
                        end
                        local function UpdateVelocity(Start)
                            if GetValue("ControllableDash") and (LocalCharacter.Name:gsub("0","O"):lower():find("coolkid")) and LocalHumanoid.MoveDirection ~= Vector3.zero then
                                Child.LineDirection = Child.LineDirection:Lerp(LocalHumanoid.MoveDirection * OriginalVelocityMag,self.Instance:GetAttribute("Responsiveness")/1000)
                            elseif GetValue("ControllableDash") and (LocalCharacter.Name:gsub("0","O"):lower():find("coolkid")) and workspace.CurrentCamera then
                                local CameraDirection = Vector3.new(workspace.CurrentCamera.CFrame.LookVector.X, 0, workspace.CurrentCamera.CFrame.LookVector.Z)
                                Child.LineDirection = Child.LineDirection:Lerp(CameraDirection.Unit * OriginalVelocityMag,self.Instance:GetAttribute("Responsiveness")/1000)
                                if Child.LineVelocity > 0 or Start then
                                    LocalRoot.CFrame = LocalRoot.CFrame:Lerp(CFrame.lookAt(LocalRoot.Position, LocalRoot.Position + CameraDirection),Start and 1 or 0.05)
                                end
                            else
                                Child.LineDirection = OriginalVelocity
                            end
                        end
                        UpdateVelocity()
                        local Connection1;Connection1 = LocalHumanoid:GetPropertyChangedSignal("MoveDirection"):Connect(UpdateVelocity)
                        local Connection2;Connection2 = workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(UpdateVelocity)
                        Child.Destroying:Once(function()
                            if Connection1 then
                                Connection1:Disconnect()
                                Connection1 = nil
                            end
                            if Connection2 then
                                Connection2:Disconnect()
                                Connection2 = nil
                            end
                        end)
                    end
                end)
            end
        },
        ["EnableOverride"] = {
            ["DisplayDescription"] = "เปลี่ยนขนาดกริดของปริศนา Generator",
            ["DisplayTitle"] = "กำหนดขนาดกริดของ Generator(s) เอง",
            ["LayoutOrder"] = 20,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "require",
            ["CustomSetup"] = function(self)
                if not (GetValue("require") and FlowGame and FlowGame.Name == "FlowGame") then
                    self.Requirement = true
                end
            end
        },
        ["GridSize"] = {
            ["DisplayDescription"] = "ขนาดที่จะใช้แทนสำหรับปริศนาของ Generator",
            ["DisplayTitle"] = "ขนาดกริดของ Generator(s)",
            ["LayoutOrder"] = 21,
            ["Savable"] = true,
            ["InstanceType"] = "NumberValue",
            ["DefaultInstanceValue"] = 6,
            ["Requirement"] = "require|EnableOverride",
            ["ExtraData"] = {
                ["MaxValue"] = 12,
                ["MinValue"] = 4,
                ["Step"] = 1,
            },
            ["HandlePuzzle"] = function(Data)
                PuzzleData = {}
                local function GetDirection(Row1,Col1,Row2,Col2)
                    if Row2 < Row1 then
                        return "up"
                    end
                    if Row2 > Row1 then
                        return "down"
                    end
                    if Col2 < Col1 then
                        return "left"
                    end
                    if Col2 > Col1 then
                        return "right"
                    end
                end
                local function GetPuzzleConnections(Last, New, Next)
                    local Connections = {}
                    if Last and New then
                        local Direction = GetDirection(New.row, New.col, Last.row, Last.col)
                        if Direction == "up" then
                            Direction = "down"
                        elseif Direction == "down" then
                            Direction = "up"
                        elseif Direction == "left" then
                            Direction = "right"
                        elseif Direction == "right" then
                            Direction = "left"
                        end
                        if Direction ~= "" and Direction then
                            Connections[Direction] = true
                        end
                    end
                    if Next and New then
                        local Direction = GetDirection(New.row, New.col, Next.row, Next.col)
                        if Direction ~= "" and Direction then
                            Connections[Direction] = true
                        end
                    end
                    return Connections
                end
                local function NearbyDirection(Row1, Col1, Row2, Col2)
                    if Row2 == Row1 - 1 and Col2 == Col1 then
                        return "up"
                    end
                    if Row2 == Row1 + 1 and Col2 == Col1 then
                        return "down"
                    end
                    if Row2 == Row1 and Col2 == Col1 - 1 then
                        return "left"
                    end
                    if Row2 == Row1 and Col2 == Col1 + 1 then
                        return "right"
                    end
                    return false
                end
                local function GetPlaceKey(Point)
                    return `{Point.row}-{Point.col}`
                end
                local function PathEndpoints(Path, endpoints)
                    if not Path or #Path == 0 then
                        return Path
                    end
                    local UniquePoint
                    for i, Point in endpoints or {} do
                        for i, v in Path do
                            if v.row == Point.row and v.col == Point.col then
                                UniquePoint = {row = Point.row,col = Point.col}
                                break
                            end
                        end
                        if UniquePoint then
                            break
                        end
                    end
                    if not UniquePoint then
                        local PointsInPath = {}
                        for i, Point in Path do
                            local TableKey = GetPlaceKey(Point)
                            PointsInPath[TableKey] = Point
                        end
                        for i, Point in Path do
                            local Nearby = 0
                            local Directions = {{Point.row - 1,Point.col}, {Point.row + 1,Point.col},{Point.row,Point.col - 1}, {Point.row,Point.col + 1}}
                            for i, Data in Directions do
                                local Row = Data[1]
                                local Col = Data[2]
                                local TableKey = `{Row}-{Col}`
                                if PointsInPath[TableKey] ~= nil then
                                    Nearby += 1
                                end
                            end
                            if Nearby == 1 then
                                UniquePoint = {row = Point.row,col = Point.col}
                                break
                            end
                        end
                    end
                    if not UniquePoint then
                        UniquePoint = {row = Path[1].row,col = Path[1].col}
                    end
                    local Remaining = {}
                    for i,Point in Path do
                        local TableKey = GetPlaceKey(Point)
                        local CurrentTableKey = {row = Point.row,col = Point.col}
                        Remaining[TableKey] = CurrentTableKey
                    end
                    local Ordered = {}
                    local CurrentTableKey = {row = UniquePoint.row,col = UniquePoint.col}
                    local ClonedTable = table.clone(CurrentTableKey)
                    setmetatable(ClonedTable, nil)
                    table.insert(Ordered, ClonedTable)
                    local TableKey = GetPlaceKey(CurrentTableKey)
                    Remaining[TableKey] = nil
                    while true do
                        local Size = 0
                        for i in Remaining do
                            Size += 1
                        end
                        if not (Size > 0) then
                            break
                        end
                        local foundNext = false
                        for key, Point in Remaining do
                            local Direction = NearbyDirection(CurrentTableKey.row,CurrentTableKey.col,Point.row,Point.col)
                            if Direction ~= "" and Direction then
                                local ClonedPoint = table.clone(Point)
                                setmetatable(ClonedPoint, nil)
                                table.insert(Ordered, ClonedPoint)
                                Remaining[key] = nil
                                CurrentTableKey = Point
                                foundNext = true
                                break
                            end
                        end
                        if not foundNext then
                            return Path
                        end
                    end
                    return Ordered
                end
                local function ActivatePuzzlePathfind(self, Puzzle, UI)
                    if not Puzzle or not Puzzle.Solution then
                        return nil
                    end
                    local TotalPaths = #Puzzle.Solution
                    local PuzzlePoints = {}
                    local CanIncrease = false
                    for i = 1,TotalPaths do
                        table.insert(PuzzlePoints, i)
                    end
                    for i = #PuzzlePoints-1, 2, -1 do
                        local RandomChoice = math.random(1,i)
                        local Temp = PuzzlePoints[i+1]
                        PuzzlePoints[i+1] = PuzzlePoints[RandomChoice+1]
                        PuzzlePoints[RandomChoice+1] = Temp
                    end
                    local IsActiveConnection
                    local function Restart()
                        if not GetValue("AutoGeneratorPuzzle") then return end
                        for i, Color in PuzzlePoints do
                            local Path = Puzzle.Solution[Color]
                            local endpoints = Puzzle.targetPairs[Color]
                            local CompletePath = PathEndpoints(Path, endpoints)
                            Puzzle.paths[Color] = {}
                            for i = 0, #CompletePath - 1 do
                                local Point = CompletePath[i + 1]
                                local ColorData = Puzzle.paths[Color]
                                local TableKey = {row = Point.row,col = Point.col}
                                table.insert(ColorData,TableKey)
                                local Last = CompletePath[i]
                                local Next = CompletePath[i + 2]
                                local PuzzleConnections = GetPuzzleConnections(Last, Point, Next)
                                Puzzle.gridConnections = Puzzle.gridConnections or {}
                                Puzzle.gridConnections[`{Point.row}-{Point.col}`] = PuzzleConnections
                                 if not GetValue("AutoGeneratorPuzzle") then
                                    break
                                elseif not UI or not UI.Parent then
                                    IsActiveConnection:Disconnect()
                                    break
                                end
                                Puzzle:updateGui()
                                task.wait(GetValue("GeneratorCooldown",true):GetAttribute("CurrentSpeed"))
                                if not GetValue("AutoGeneratorPuzzle") then
                                    break
                                elseif not UI or not UI.Parent then
                                    IsActiveConnection:Disconnect()
                                    break
                                end
                            end
                            if not GetValue("AutoGeneratorPuzzle") then
                                break
                            elseif not UI or not UI.Parent then
                                IsActiveConnection:Disconnect()
                                break
                            end
                            Puzzle:checkForWin()
                        end
                    end
                    IsActiveConnection = GetValue("AutoGeneratorPuzzle",true):GetPropertyChangedSignal("Value"):Connect(Restart)
                    Restart()
                end
                ActivatePuzzlePathfind(PuzzleData,Data[1],Data[2])
            end,
            ["CustomSetup"] = function(self)
                if GetValue("require") and FlowGame and FlowGame.Name == "FlowGame" then
                    if FlowGame:FindFirstChild("Settings") then
                        local SettingsModule = require(FlowGame:FindFirstChild("Settings"))
                        self.DefaultInstanceValue = SettingsModule and SettingsModule.DefaultGridSize or self.DefaultInstanceValue
                    end
                    local FlowGameFunctions = require(FlowGame)
                    local Original = FlowGameFunctions.new
                    function FlowGameFunctions.new(...)
                        local Args = {...}
                        if type(Args[2]) == type(0) or not Args[2] then
                            Args[2] = GetValue("EnableOverride") and GetValue("GridSize") or Args[2]
                            GetValue("GeneratorCooldown",true):SetAttribute("CurrentGrid",Args[2])
                            local Result = {Original(table.unpack(Args))}
                            task.delay(0.35,self.HandlePuzzle,{Result[1],Args[1]})
                            return Result[1]
                        else
                            self.Requirement = true
                            return Original(table.unpack(Args))
                        end
                    end
                else
                    self.Requirement = true
                end
            end
        },
        ["NoCollisionDamage"] = {
            ["DisplayDescription"] = "เมื่อชนกำแพงคุณจะไม่ได้รับความเสียหาย",
            ["DisplayTitle"] = 'No <stroke thickness="0.7">Veeronica</stroke> ไม่เสียหายเมื่อชน',
            ["LayoutOrder"] = 25,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Survivor:Veeronica|require",
            ["CustomSetup"] = function(self)
                self.DisplayTitle = self.DisplayTitle:gsub("Veeronica",RichTextGradientColor("Veeronica",{Color3.fromRGB(255, 146, 255), Color3.fromRGB(255, 68, 102)}))
                if not GetValue("require") or not SurvivorAssets:FindFirstChild("Veeronica") then return end
                local Module = require(Network)
                local Original = Module.FireServerConnection
                Module.FireServerConnection = function(NetworkSelf, Name, ConnectionType, ...)
                    if type(Name) == "string" and Name:find("StopSkate") and self.Instance.Value then
                        return Original(NetworkSelf, Name, ConnectionType, "Manual")
                    end
                    return Original(NetworkSelf, Name, ConnectionType, ...)
                end
            end
        },
        ["VeeControl"] = {
            ["DisplayDescription"] = "ให้ควบคุมทักษะ Sk8 ได้ดีขึ้น",
            ["DisplayTitle"] = '<stroke thickness="0.7">Sk8</stroke> ที่ควบคุมง่ายขึ้น',
            ["LayoutOrder"] = 26,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Survivor:Veeronica|require",
            ["ScriptFunction"] = function(self, Value, Starting)
                self.DisplayTitle = self.DisplayTitle:gsub("Sk8",RichTextGradientColor("Sk8",{Color3.fromRGB(255, 146, 255), Color3.fromRGB(255, 68, 102)}))
                if not GetValue("require") or not SurvivorAssets:FindFirstChild("Veeronica") then return end
                if not Value and Starting then return end
                if self.Config then
                    for i, Entry in {
                        {Name = "Sk8TonyTurnDuration", Value = 0.35, Default = 2},
                        {Name = "Sk8TrickTurnControl", Value = 100, Default = 50},
                        {Name = "Sk8TurnControl", Value = 50, Default = 0.65},
                    } do
                        local CurrentValue, Key, Parent = TableValueFind(self.Config, function(i, v) return type(i) == "string" and i:find(Entry.Name) and not i:find(Entry.Name .. "OG") end)
                        if Key and Parent then
                            if Value then
                                if not Parent[Key .. "OG"] then
                                    Parent[Key .. "OG"] = Parent[Key]
                                end
                                Parent[Key] = Entry.Value
                            else
                                Parent[Key] = Parent[Key .. "OG"] or Entry.Default
                            end
                        end
                    end
                    if LocalCharacter and LocalCharacter.Parent and LocalCharacter.Parent == SurvivorsFolder and not workspace:GetAttribute("NotifCD") then
                        StarterGui:SetCore("SendNotification", {
                            Title = "Information",
                            Text = "Changes only apply the time you become a survivor",
                            Duration = 5
                        })
                        workspace:SetAttribute("NotifCD", true)
                        task.delay(10, function()
                            workspace:SetAttribute("NotifCD", nil)
                        end)
                    end
                elseif not self.Config and not Starting then
                    self.Instance:SetAttribute("Requirement",true)
                    StarterGui:SetCore("SendNotification", {
                        Title = "Information",
                        Text = `Failed to find Veeronica's Config Module{GetValue("OfficialGame") and ". Please Report This issue!" or ""}`,
                        Duration = GetValue("OfficialGame") and 12 or 7
                    })
                end
            end,
            ["CustomSetup"] = function(self)
                if GetValue("require") and SurvivorAssets and SurvivorAssets:FindFirstChild("Veeronica",true) and SurvivorAssets:FindFirstChild("Veeronica",true):FindFirstChild("Config") then
                    self.Config = require(SurvivorAssets:FindFirstChild("Veeronica",true):FindFirstChild("Config"))
                end
            end
        },
        ["FasterWallGrab"] = {
            ["DisplayDescription"] = "ทำให้การพุ่งหลังจับกำแพงเกือบทันที",
            ["DisplayTitle"] = '<stroke thickness="0.7">Stalker</stroke> จับกำแพงเร็วขึ้น',
            ["LayoutOrder"] = 27,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Killer:Stalker|require",
            ["ScriptFunction"] = function(self, Value, Starting)
                self.DisplayTitle = self.DisplayTitle:gsub("Stalker",RichTextGradientColor("Stalker",{Color3.fromRGB(255, 54, 54),Color3.fromRGB(103, 91, 91),Color3.fromRGB(255, 54, 54),Color3.fromRGB(103, 91, 91),Color3.fromRGB(255, 54, 54)}))
                if not GetValue("require") or not KillerAssets:FindFirstChild("Stalker") then return end
                if not Value and Starting then return end
                if self.Config then
                    for i, Entry in {
                        {Name = "FlightSpeed", Value = math.huge, Default = 150},
                    } do
                        local CurrentValue, Key, Parent = TableValueFind(self.Config, function(i, v) return type(i) == "string" and i:find(Entry.Name) and not i:find(Entry.Name .. "OG") end)
                        if Key and Parent then
                            if Value then
                                if not Parent[Key .. "OG"] then
                                    Parent[Key .. "OG"] = Parent[Key]
                                end
                                Parent[Key] = Entry.Value
                            else
                                Parent[Key] = Parent[Key .. "OG"] or Entry.Default
                            end
                        end
                    end
                    if LocalCharacter and LocalCharacter.Parent and LocalCharacter.Parent == SurvivorsFolder and not workspace:GetAttribute("NotifCD") then
                        StarterGui:SetCore("SendNotification", {
                            Title = "Information",
                            Text = "Changes only apply the time you become a killer",
                            Duration = 5
                        })
                        workspace:SetAttribute("NotifCD", true)
                        task.delay(10, function()
                            workspace:SetAttribute("NotifCD", nil)
                        end)
                    end
                elseif not self.Config and not Starting then
                    self.Instance:SetAttribute("Requirement",true)
                    StarterGui:SetCore("SendNotification", {
                        Title = "Information",
                        Text = `Failed to find Stalker's Config Module{GetValue("OfficialGame") and ". Please Report This issue!" or ""}`,
                        Duration = GetValue("OfficialGame") and 12 or 7
                    })
                end
            end,
            ["CustomSetup"] = function(self)
                if GetValue("require") and KillerAssets and KillerAssets:FindFirstChild("Stalker",true) and KillerAssets:FindFirstChild("Stalker",true):FindFirstChild("Config") then
                    self.Config = require(KillerAssets:FindFirstChild("Stalker",true):FindFirstChild("Config"))
                end
            end
        },
        ["AutoDisableM1"] = {
            ["DisplayDescription"] = "เมื่อ <b>Guest1337</b> บล็อกใกล้คุณ จะปิด M1",
            ["DisplayTitle"] = "ปิด M1 เมื่อมีการบล็อก",
            ["LayoutOrder"] = 28,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Survivor:Guest1337",
            ["Params"] = OverlapParams.new(),
            ["ExtraData"] = {
                ["Range"] = 16.5
           },
            ["HandleSurvivor"] = function(self,Survivor)
                if not Survivor then return end
                local SpeedMulti = Survivor:FindFirstChild("SpeedMultipliers")
                if not SpeedMulti then return end
                SpeedMulti.ChildAdded:Connect(function(Child)
                    if Child.Name == "GuestBlocking" then
                        Survivor:SetAttribute("BLOCKING",true)
                        self:OnLoop()
                    end
                end)
                SpeedMulti.ChildRemoved:Connect(function(Child)
                    if Child.Name == "GuestBlocking" then
                        Survivor:SetAttribute("BLOCKING",nil)
                        self:OnLoop()
                    end
                end)
            end,
            ["HandleM1"] = function(self,Enabled)
                if self.SettingMain then
                    if not Enabled and self.SettingMain.Value ~= "" then
                        self.SettingMain:SetAttribute("Original",self.SettingMain.Value)
                    end
                    self.SettingMain.Value = Enabled and (self.SettingMain:GetAttribute("Original") or self.SettingMain.Value) or ""
                end
                if self.SettingConsole then
                    if not Enabled and self.SettingConsole.Value ~= "" then
                        self.SettingConsole:SetAttribute("Original",self.SettingConsole.Value)
                    end
                    self.SettingConsole.Value = Enabled and (self.SettingConsole:GetAttribute("Original") or self.SettingConsole.Value) or ""
                end
                if AbilityContainer then
                    for i,v in AbilityContainer:GetChildren() do
                        if v:IsA("GuiObject") and v.LayoutOrder <= 1 then
                            v.Interactable = Enabled
                            if v:FindFirstChild("Clipping") then
                                v:FindFirstChild("Clipping").Visible = Enabled
                            end
                            break
                        end
                    end
                end
            end,
            ["OnLoop"] = function(self)
                if LocalCharacter.Parent ~= KillersFolder or not LocalRoot then return end
                local HitboxCheck = workspace:GetPartBoundsInRadius(LocalRoot.Position,GetValue("AutoDisableM1","Range") + math.max(LocalRoot.Velocity.Magnitude/5,5),self.Params)
                local Found = false
                for i,v in HitboxCheck do
                    if v.Name == "HumanoidRootPart" and v:FindFirstAncestorOfClass("Model"):GetAttribute("BLOCKING") then
                        Found = true
                    end
                end
                if Found then
                    self:HandleM1(false)
                else
                    self:HandleM1(true)
                end
            end,
            ["CustomSetup"] = function(self)
                self.DisplayDescription = self.DisplayDescription:gsub("Guest1337",RichTextGradientColor("Guest1337",{Color3.fromRGB(16, 47, 185), Color3.fromRGB(146, 202, 93)}))
                local SettingMain = PlayerData and PlayerData:FindFirstChild("Settings") and PlayerData:FindFirstChild("Settings"):FindFirstChild("MainAbility",true)
                local SettingConsole = PlayerData and PlayerData:FindFirstChild("Settings") and PlayerData:FindFirstChild("Settings"):FindFirstChild("MainAbility~Console",true)
                if not SettingMain then
                    self.Requirement = true
                end
                self.SettingMain = SettingMain
                self.SettingConsole = SettingConsole
                self.Params.IncludeInstances = {SurvivorsFolder}
                SurvivorsFolder.ChildAdded:Connect(function(Survivor)
                    self:HandleSurvivor(Survivor)
                end)
                for i,Survivor in SurvivorsFolder:GetChildren() do
                    self:HandleSurvivor(Survivor)
                end
            end
        },
    },
    ["Visuals"] = {
        ["TabAttributes"] = {
            ["DisplayTitle"] = "การมองเห็น",
            ["LayoutOrder"] = 6,
            ["SidebarShown"] = true,
            ["Icon"] = "rbxassetid://87651527601878",
            ["Banner"] = "rbxassetid://3026934832"
        },
        ["DisableNoliNPC"] = {
            ["DisplayDescription"] = "ปิด NPC กวนของ Noli",
            ["DisplayTitle"] = "ปิด NPC ของ Noli",
            ["LayoutOrder"] = 1,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Killer:Noli",
            ["HandleNoliNPC"] = function(self,Value)
                if Value then
                    for i,v in KillersFolder:GetChildren() do
                        if v.Name:lower() == "noli" and not Players:GetPlayerFromCharacter(v) then
                            v.Parent = Lighting
                            v:PivotTo(v:GetPivot() * CFrame.new(0,-100,0))
                        end
                    end
                    if workspace:FindFirstChild("Themes") then
                        for i,v in pairs(workspace.Themes:GetChildren()) do
                            if v.Name:find("FakeLayer") and v:IsA("Sound") then
                                v:Destroy()
                            end
                        end
                    end
                else
                    for i,v in Lighting:GetChildren() do
                        if v.Name:lower() == "noli" then
                            v.Parent = InGame
                            v:PivotTo(v:GetPivot() * CFrame.new(0,100,0))
                        end
                    end
                end
            end,
            ["ScriptFunction"] = function(self, Value)
                self:HandleNoliNPC(Value)
            end,
            ["CustomSetup"] = function(self)
                if KillersFolder then
                    KillersFolder.ChildAdded:Connect(function(Child)
                        task.wait(0.5)
                        self:HandleNoliNPC(GetValue("DisableNoliNPC"))
                    end)
                end
            end
        },
        ["Disable007n7NPC"] = {
            ["DisplayDescription"] = "ปิด NPC กวนของ 007n7",
            ["DisplayTitle"] = "ปิด NPC ของ 007n7",
            ["LayoutOrder"] = 2,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Survivor:007n7",
            ["Handle007n7NPC"] = function(self,Value)
                if Value then
                    for i,v in InGame:GetChildren() do
                        if v.Name:lower() == "007n7" and not Players:GetPlayerFromCharacter(v) and v:GetAttribute("Username") ~= LocalPlayer.Name then
                            v.Parent = Lighting
                            if v:FindFirstChild("HumanoidRootPart") then
                                v:FindFirstChild("HumanoidRootPart").ChildAdded:Connect(function(Child)
                                    if Child:IsA("Sound") and GetValue("Disable007n7NPC") then
                                        Child:Destroy()
                                    end
                                end)
                            end
                        end
                    end
                else
                    for i,v in Lighting:GetChildren() do
                        if v.Name:lower() == "007n7" then
                            v.Parent = InGame
                        end
                    end
                end
            end,
            ["ScriptFunction"] = function(self, Value)
                self:Handle007n7NPC(Value)
            end,
            ["CustomSetup"] = function(self)
                if InGame then
                    InGame.ChildAdded:Connect(function(Child)
                        task.wait(0.02)
                        self:Handle007n7NPC(GetValue("Disable007n7NPC"))
                    end)
                end
            end
        },
        ["DisableNightfall"] = {
            ["DisplayDescription"] = "ปิดเอฟเฟกต์กลางคืนที่มืดของ Stalker",
            ["DisplayTitle"] = "ปิด Nightfall ของ <stroke thickness='0.7'>Stalker's</stroke>",
            ["LayoutOrder"] = 3,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["ScriptFunction"] = function(self, Value)
                for i,v in PlayerGui:GetChildren() do
                    if v.Name == "StalkerNightfallBlackout" then
                        v.Enabled = not Value
                    end
                end
                if workspace.CurrentCamera then
                    for i,v in workspace.CurrentCamera:QueryDescendants("BasePart#StalkerNightfall") do
                        v.Transparency = GetValue("DisableNightfall") and 1 or 0
                    end
                    if workspace.CurrentCamera:FindFirstChild("StalkerNightfall") and workspace.CurrentCamera:FindFirstChild("StalkerNightfall"):IsA("ColorCorrectionEffect") then
                        workspace.CurrentCamera:FindFirstChild("StalkerNightfall").Enabled = not Value
                    end
                end
            end,
            ["CustomSetup"] = function(self)
                self.DisplayTitle = self.DisplayTitle:gsub("Stalker's",RichTextGradientColor("Stalker's",{Color3.fromRGB(255, 54, 54),Color3.fromRGB(103, 91, 91),Color3.fromRGB(255, 54, 54),Color3.fromRGB(103, 91, 91),Color3.fromRGB(255, 54, 54)}))
                PlayerGui.ChildAdded:Connect(function(Child)
                    if Child.Name == "StalkerNightfallBlackout" then
                        Child.Enabled = not GetValue("DisableNightfall")
                    end
                end)
                workspace.CurrentCamera.DescendantAdded:Connect(function(Child)
                    if Child.Name == "StalkerNightfall" and Child:IsA("ColorCorrectionEffect") then
                        Child.Enabled = not GetValue("DisableNightfall")
                    elseif Child.Name == "StalkerNightfall" and Child:IsA("BasePart") then
                        Child.Transparency = GetValue("DisableNightfall") and 1 or 0
                    end
                end)
            end
        },
        ["DisplayCorrectTime"] = {
            ["DisplayDescription"] = "ป้องกันตัวจับเวลาปลอมของ Noli และแสดงตัวจับเวลาเสมอ",
            ["DisplayTitle"] = "แสดงเวลาที่ถูกต้องเสมอ",
            ["LayoutOrder"] = 6,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["ScriptFunction"] = function(self,Value)
                self:ApplyTimer(Value)
            end,
            ["FormatSeconds"] = function(self,Number)
                return string.format("%i:%02i", Number / 60, Number % 60)
            end,
            ["GameText"] = function(self)
                if workspace:GetAttribute("BloodHuntActive") then
                    return workspace:GetAttribute("BloodHuntTimerTime") or "HI:DE"
                end
                return self:FormatSeconds(self.TimerValue:GetAttribute("TimeLeft") or 0)
            end,
            ["ApplyTimer"] = function(self,Enabled)
                if not (self.TimerUI and self.TimerUI.Parent) then return end
                self.TimerUI.Text = Enabled and self:FormatSeconds(self.TimerValue:GetAttribute("TimeLeft") or 0) or self:GameText()
                local Fakes = false
                for i,v in self.TimerUI.Parent:GetChildren() do
                    if v ~= self.TimerUI and v:IsA("TextLabel") and v.Name == "Time" then
                        Fakes = true
                        v.Visible = not Enabled
                    end
                end
                self.TimerUI.Visible = Enabled or not Fakes
            end,
            ["CustomSetup"] = function(self)
                local TimerValue = ReplicatedStorage:FindFirstChild("RoundTimer")
                local TimerUI = PlayerGui:FindFirstChild("RoundTimer") and PlayerGui:FindFirstChild("RoundTimer"):FindFirstChild("Time",true)
                if not (TimerValue and TimerUI) then
                    self.Requirement = true
                    return
                end
                self.TimerUI = TimerUI
                self.TimerValue = TimerValue
                local function Update()
                    if TimerUI.Parent then
                        self:ApplyTimer(GetValue("DisplayCorrectTime"))
                    end
                end
                TimerValue:GetAttributeChangedSignal("TimeLeft"):Connect(Update)
                workspace:GetAttributeChangedSignal("BloodHuntActive"):Connect(Update)
                workspace:GetAttributeChangedSignal("BloodHuntTimerTime"):Connect(Update)
                TimerUI:GetPropertyChangedSignal("Text"):Connect(function()
                    if GetValue("DisplayCorrectTime") and TimerUI.Text ~= self:FormatSeconds(self.TimerValue:GetAttribute("TimeLeft") or 0) then
                        self:ApplyTimer(true)
                    end
                end)
                TimerUI.Parent.ChildAdded:Connect(function(Child)
                    if Child:IsA("TextLabel") and Child.Name == "Time" then
                        task.defer(Update)
                    end
                end)
                TimerUI.Parent.ChildRemoved:Connect(function(Child)
                    if Child.Name == "Time" then
                        task.defer(Update)
                    end
                end)
                Update()
            end
        },
        ["ESP"] = {
            ["DisplayDescription"] = "ติดตามสิ่งต่างๆ ในเกมผ่านกำแพง",
            ["DisplayTitle"] = "ESP (มองเห็นผ่านกำแพง)",
            ["LayoutOrder"] = 10,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["CheckHighlightDistance"] = function(self,Highlight,TargetRoot,Settings)
                local Camera = TargetRoot and workspace.CurrentCamera
                if not Camera or (Highlight:GetAttribute("Frozen") and not Settings.Instant) then return end
                local Distance = (Camera.CFrame.Position - TargetRoot.Position).Magnitude
                local MinDistance = Settings.MinDistance
                local ShouldHide = Distance < MinDistance or Distance > 1200
                if ShouldHide and Highlight.OutlineTransparency ~= 1 then
                    local Tween = TweenService:Create(Highlight,TweenInfo.new(Settings.Instant and 0 or 0.1),{
                        FillTransparency = 1,
                        OutlineTransparency = 1
                    })
                    Tween.Parent = Highlight
                    Tween:Play()
                    Debris:AddItem(Tween,0.2)
                    return
                end
                local TransparencyAmount = math.clamp(1 - math.clamp((Distance - MinDistance) / math.max(Settings.MaxDistance - MinDistance, 0.001),0,1),0.45,1)
                if not ShouldHide and Distance >= MinDistance and Distance < 1200 and TransparencyAmount ~= Highlight.FillTransparency + 0.05 then
                    if math.abs(Highlight.FillTransparency - TransparencyAmount) > 0 then
                        if PlayerData:FindFirstChild("LowDetailMode") and PlayerData:FindFirstChild("LowDetailMode").Value then
                            Highlight.FillTransparency = math.clamp(TransparencyAmount + 0.05,0,1)
                            Highlight.OutlineTransparency = TransparencyAmount <= 0.95 and TransparencyAmount - 0.05 or TransparencyAmount
                        else
                            local Tween = TweenService:Create(Highlight,TweenInfo.new(Settings.Instant and 0 or 0.1),{
                                FillTransparency = math.clamp(TransparencyAmount + 0.05,0,1),
                                OutlineTransparency = TransparencyAmount <= 0.95 and TransparencyAmount - 0.05 or TransparencyAmount
                            })
                            Tween.Parent = Highlight
                            Tween:Play()
                            Debris:AddItem(Tween,0.2)
                        end
                    end
                end
            end,
            ["CheckTextDistance"] = function(self,Text,Image,TargetRoot,Settings)
                local Camera = TargetRoot and workspace.CurrentCamera
                if not Camera or (Text:GetAttribute("Frozen") and not Settings.Instant) then return end
                local Distance = (Camera.CFrame.Position - TargetRoot.Position).Magnitude
                local MinDistance = Settings.MinDistance
                if Distance > MinDistance and Distance < 1200 and Text.TextTransparency ~= 0 then
                    local Tween = Text.Parent:FindFirstChild("TweenShowText") or TweenService:Create(Text,TweenInfo.new(Settings.Instant and 0 or 0.1),{TextTransparency = 0,TextStrokeTransparency = 0})
                    local Tween2 = Text.Parent:FindFirstChild("TweenShowImage") or TweenService:Create(Image,TweenInfo.new(Settings.Instant and 0 or 0.1),{ImageTransparency = 0})
                    Tween.Parent = Text.Parent
                    Tween.Name = "TweenShowText"
                    Tween2.Parent = Text.Parent
                    Tween2.Name = "TweenShowImage"
                    Tween:Play()
                    Tween2:Play()
                    --Debris:AddItem(Tween,0.2)
                    --Debris:AddItem(Tween2,0.2)
                elseif Distance <= MinDistance or Distance >= 1200 and Text.TextTransparency ~= 1 then
                    local Tween = Text.Parent:FindFirstChild("TweenHideText") or TweenService:Create(Text,TweenInfo.new(Settings.Instant and 0 or 0.1),{TextTransparency = 1,TextStrokeTransparency = 1})
                    local Tween2 = Text.Parent:FindFirstChild("TweenHideImage") or TweenService:Create(Image,TweenInfo.new(Settings.Instant and 0 or 0.1),{ImageTransparency = 1})
                    Tween.Parent = Text.Parent
                    Tween.Name = "TweenHideText"
                    Tween2.Parent = Text.Parent
                    Tween2.Name = "TweenHideImage"
                    Tween:Play()
                    Tween2:Play()
                    --Debris:AddItem(Tween,0.2)
                    --Debris:AddItem(Tween2,0.2)
                end
            end,
            ["CreateDynamicHighlight"] = function(self,Enabled,ItemInstance,TargetRoot,Settings)
                Settings = type(Settings) == "table" and Settings or {["MaxDistance"] = 100,["MinDistance"] = 10,["Color"] = Color3.new(1,1,1)}
                local Highlight:Highlight? = ItemInstance:QueryDescendants("Highlight[$Dynamic]")
                local ExistingHighlights = ItemInstance:QueryDescendants("Highlight:not([$Dynamic])")
                if Enabled and GetValue("ESP") then
                    if not Highlight[1] then
                        Highlight = Instance.new("Highlight")
                        Highlight.Name = HttpService:GenerateGUID(false):sub(1,7)
                        Highlight.Archivable = false
                        local H, S, V = Settings.Color:ToHSV()
                        Highlight.FillColor = Color3.fromHSV(H, S, V * 0.8)
                        Highlight.OutlineColor = Color3.fromHSV(H, S, V * 1.1)
                        Highlight:SetAttribute("Dynamic",true)
                        Highlight.Parent = ItemInstance
                        Highlight.Adornee = ItemInstance
                        Highlight.FillTransparency = 1
                        Highlight.OutlineTransparency = 1
                        self:CheckHighlightDistance(Highlight, TargetRoot, Settings)
                        local Connection;Connection = workspace.CurrentCamera:GetPropertyChangedSignal("CameraSubject"):Connect(function()
                            if Highlight and Highlight.Parent then
                                for i,v in Highlight:GetChildren() do v:Cancel() end
                                Highlight.FillTransparency = 0.95
                                Highlight.OutlineTransparency = 0.95
                            else
                                Connection:Disconnect()
                            end
                        end)
                        Highlight.Destroying:Once(function()
                            if Connection then
                                Connection:Disconnect()
                            end
                        end)
                        if not Highlight.Parent then
                            Highlight:Destroy()
                            return
                        end
                        Highlight:GetPropertyChangedSignal("Enabled"):Connect(function() Highlight.Enabled = true end)
                        Highlight.Parent:GetPropertyChangedSignal("Parent"):Once(function()
                            Highlight:Destroy()
                        end)
                    else
                        Highlight = Highlight[1]
                        local H, S, V = Settings.Color:ToHSV()
                        Highlight.FillColor = Color3.fromHSV(H, S, V * 0.8)
                        Highlight.OutlineColor = Color3.fromHSV(H, S, V * 1.1)
                        self:CheckHighlightDistance(Highlight, TargetRoot, Settings)
                    end
                    for i,v in ExistingHighlights do
                        v.Enabled = false
                    end
                elseif Highlight[1] then
                    for i,v in ExistingHighlights do
                        v.Enabled = true
                    end
                    Highlight[1]:Destroy()
                end
            end,
            ["CreateText"] = function(self,Enabled,ItemInstance,TargetRoot,Settings)
                Settings = type(Settings) == "table" and Settings or {["MinDistance"] = 10,["Color"] = Color3.new(1,1,1)}
                local BillboardGui = ItemInstance:QueryDescendants("BillboardGui[$Dynamic]")
                if Enabled and GetValue("ShowText") and GetValue("ESP") then
                    if not BillboardGui[1] then
                        BillboardGui = Instance.new("BillboardGui")
                        local TextLabel = Instance.new("TextLabel")
                        local ImageLabel = Instance.new("ImageLabel")
                        local AspectRatio = Instance.new("UIAspectRatioConstraint")
                        BillboardGui.Name = HttpService:GenerateGUID(false):sub(1,7)
                        BillboardGui.Archivable = false
                        BillboardGui.Size = ItemInstance:IsA("Tool") and UDim2.new(1.5, 30, 0.75, 30) or UDim2.new(1.5,60,0.75,25)
                        BillboardGui["StudsOffset"] = Settings.Size or ItemInstance:IsA("Tool") and Vector3.new(0,3,0) or Vector3.new(0,4,0)
                        BillboardGui.AlwaysOnTop = true
                        BillboardGui.ResetOnSpawn = true
                        BillboardGui.Adornee = TargetRoot
                        BillboardGui:SetAttribute("Dynamic",true)
                        TextLabel.Text = Settings.Text or "Unknown"
                        local H, S, V = Settings.Color:ToHSV()
                        TextLabel.TextColor3 = Color3.fromHSV(H, S, V * 1.1)
                        TextLabel.AnchorPoint = Vector2.new(0.5,0.5)
                        TextLabel.Position = UDim2.fromScale(0.5,0.5)
                        TextLabel.Size = UDim2.fromScale(1,1)
                        TextLabel.TextScaled = true
                        TextLabel.BackgroundTransparency = 1
                        TextLabel.TextStrokeTransparency = 0
                        TextLabel.TextSize = 8
                        TextLabel.Parent = BillboardGui
                        ImageLabel.BackgroundTransparency = 1
                        ImageLabel.ImageColor3 = Settings.Color
                        ImageLabel.Position = UDim2.fromScale(0.5,0)
                        ImageLabel.Size = UDim2.fromScale(1,1)
                        ImageLabel.AnchorPoint = Vector2.new(0.5,0.65)
                        ImageLabel.Image = type(Settings.Image) == type(0) and "rbxassetid://" .. Settings.Image or Settings.Image or ""
                        ImageLabel.Parent = BillboardGui
                        AspectRatio.Parent = ImageLabel
                        BillboardGui:GetPropertyChangedSignal("Size"):Connect(function()
                            BillboardGui.Size = ItemInstance:IsA("Tool") and UDim2.new(1.5, 30, 0.75, 30) or UDim2.new(1.5,60,0.75,25)
                        end)
                        BillboardGui:GetPropertyChangedSignal("StudsOffset"):Connect(function()
                            BillboardGui["StudsOffset"] = Settings.Size or ItemInstance:IsA("Tool") and Vector3.new(0,3,0) or Vector3.new(0,4,0)
                        end)
                        BillboardGui.Parent = TargetRoot
                        self:CheckTextDistance(TextLabel,ImageLabel,TargetRoot,Settings)
                        local Connection;Connection = workspace.CurrentCamera:GetPropertyChangedSignal("CameraSubject"):Connect(function()
                            if BillboardGui and BillboardGui.Parent then
                                for i,v in TextLabel:GetChildren() do v:Cancel() end
                                TextLabel.TextTransparency = 0.95
                                TextLabel.TextStrokeTransparency = 0.95
                            else
                                Connection:Disconnect()
                            end
                        end)
                        BillboardGui.Destroying:Once(function()
                            if Connection then
                                Connection:Disconnect()
                            end
                        end)
                        if not BillboardGui.Parent then
                            BillboardGui:Destroy()
                            return
                        end
                        BillboardGui:GetPropertyChangedSignal("Enabled"):Connect(function() BillboardGui.Enabled = true end)
                        BillboardGui.Parent:GetPropertyChangedSignal("Parent"):Once(function()
                            BillboardGui:Destroy()
                        end)
                    else
                        BillboardGui = BillboardGui[1]
                        local H, S, V = Settings.Color:ToHSV()
                        local TextLabel = BillboardGui:FindFirstChild("TextLabel")
                        local Image = BillboardGui:FindFirstChild("ImageLabel")
                        TextLabel.TextColor3 = Color3.fromHSV(H, S, V * 1.1)
                        TextLabel.Text = Settings.Text or "Unknown"
                        Image.ImageColor3 = Settings.Color
                        Image.Image = type(Settings.Image) == type(0) and "rbxassetid://" .. Settings.Image or Settings.Image or ""
                        self:CheckTextDistance(TextLabel,Image,TargetRoot,Settings)
                    end
                elseif BillboardGui[1] then
                    BillboardGui[1]:Destroy()
                end
            end,
            ["PickupObject"] = function(self,Object,Prompt)
                local fireprompt = fireproximityprompt or function(ProximityPrompt)
                    if ProximityPrompt then
                        ProximityPrompt:InputHoldBegin();ProximityPrompt:InputHoldEnd()
                    end
                end
                local Param = OverlapParams.new()
                Param.BruteForceAllSlow = true
                Param.IncludeInstances = {Object}
                local Result = workspace:GetPartBoundsInRadius(LocalRoot.Position, 4.5, Param)
                if LocalRoot and #Result > 0 and Prompt then
                    fireprompt(Prompt)
                end
            end,
            ["ModelData"] = {
                ["VineModel"] = {"Vine",ColorPresets["Purple"]},
                ["GroundBulbModel"] = {"Bulb",ColorPresets["Purple"]},
                ["SubspaceTripmine"] = {"Mine",ColorPresets["Orange"]},
                ["PizzaDeliveryRig"] = {" NPC ",ColorPresets["Orange"]},
                ["TaphTripwire"] = {"Wire",ColorPresets["Light Green"]},
                ["BuildermanDispenser"] = {"Dispenser",ColorPresets["Light Green"]},
                ["BuildermanSentry"] = {"Sentry",ColorPresets["Red"]},
                ["Document"] = {"Contract",ColorPresets["Red"]},
                ["Gear"] = {"   Gear   ",ColorPresets["White"]},
                ["C00lCandy"] = {"   Candy   ",ColorPresets["Candy"]},
                ["Pumpkin"] = {"  Pumpkin  ",ColorPresets["Orange"]},
                ["Gift"] = {"Present",ColorPresets["Purple"]}
            },
            ["GeneratorImages"] = {
                ["ConnectServerMinigame"] = 99080479259815,
                ["GearServerMinigame"] = 81454811776080,
                ["FlowServerMinigame"] = 110241164394153,
                ["LockServerMinigame"] = 108612249774904
            },
            ["OnLoop"] = function(self,Skip)
                if not Skip and not GetValue("ESP") then return end
                self.ModelData.C00lCandy[3] = GetValue("CandyESP")
                self.ModelData.Pumpkin[3] = GetValue("PumpkinESP") and LocalCharacter.Parent and LocalCharacter.Parent.Name:lower():find("kill") or false
                self.ModelData.Gift[3] = GetValue("PresentESP")
                local Sur = SurvivorsFolder:GetChildren()
                local Kil = KillersFolder:GetChildren()
                for i,v in table.move(Sur, 1, #Sur, #Kil + 1, Kil) do
                    task.spawn(function()
                        local Player = v ~= LocalPlayer.Character and Players:GetPlayerFromCharacter(v)
                        if Player and v:FindFirstChildOfClass("Humanoid") and v:FindFirstChildOfClass("Humanoid").Health > 0 and MainUI.Enabled == true then
                            local FolderName = v.Parent.Name
                            local NameOption = GetValue("PlayerText",true) and table.find(string.split(GetValue("PlayerText",true):GetAttribute("Options"),"|"),GetValue("PlayerText"))
                            local FeatureValue, ColorValue, TargetRoot = GetValue(FolderName.."ESP"), ColorPresets[GetValue(FolderName.."Color")], v:FindFirstChild("HumanoidRootPart")
                            self:CreateDynamicHighlight(FeatureValue, v, TargetRoot, {MaxDistance = 100,MinDistance = 10,Color = ColorValue })
                            self:CreateText(FeatureValue, v, TargetRoot, {MinDistance = 25,Text = (NameOption == 1 and v.Name) or (NameOption == 2 and (Player.DisplayName or Player.Name)) or (NameOption == 3 and Player.Name) or "Unknown",Color = ColorValue})
                        else
                            self:CreateDynamicHighlight(false, v)
                            self:CreateText(false, v)
                        end
                    end)
                end
                if InGame and GameMap then
                    task.spawn(function()
                        local Tools = InGame:QueryDescendants("Tool:not(Flag)")
                        for i,v in Tools do
                            if v.Parent:IsA("Model") and v.Parent:FindFirstChildOfClass("Humanoid") then continue end
                            local FeatureValue, ColorValue, TargetRoot = GetValue("ItemsESP"), ColorPresets[GetValue("ItemsColor")], v:FindFirstChildWhichIsA("BasePart")
                            self:CreateDynamicHighlight(FeatureValue, v, TargetRoot, {MaxDistance = 100,MinDistance = 12,Color = ColorValue})
                            self:CreateText(FeatureValue, v, TargetRoot, {MinDistance = 25,Text = v:FindFirstChildWhichIsA("ProximityPrompt",true) and v:FindFirstChildWhichIsA("ProximityPrompt",true).ActionText or v.Name, Color = ColorValue})
                            if (not LocalCharacter:FindFirstChildOfClass("Tool") or LocalCharacter:FindFirstChildOfClass("Tool").Name ~= v.Name) and not (LocalPlayer:FindFirstChildOfClass("Backpack") and LocalPlayer:FindFirstChildOfClass("Backpack"):FindFirstChild(v.Name)) and not v:GetAttribute("JustDropped") and GetValue("AutoPickup") then
                                self:PickupObject(v,v:FindFirstChildWhichIsA("ProximityPrompt",true))
                            end
                        end
                    end)
                    task.spawn(function()
                        for i,v in InGame:QueryDescendants("Model#C00lCandy > MeshPart,MeshPart#Gift,#Pumpkin > Model#Details,#VineModel,Model#Gear:has(Highlight),#GroundBulbModel,#SubspaceTripmine,#BuildermanDispenser,#PizzaDeliveryRig:has(Humanoid),#BuildermanSentry,#Ingame>Model:has(BasePart#Wire)") do
                            task.spawn(function()
                                local FoundMatch
                                local vRoot
                                if v.Parent.Name == "C00lCandy" or v.Name == "Gift" then
                                    vRoot = v
                                    v = self.ModelData[v.Parent.Name] and v.Parent or vRoot
                                    if vRoot == v then
                                        vRoot = v
                                    end
                                    if GetValue("CandyPickup") or GetValue("PresentPickup") then
                                        self:PickupObject(v,v:FindFirstChildWhichIsA("ProximityPrompt",true))
                                    end
                                end
                                for i2,v2 in self.ModelData do
                                    if v.Name:lower():find(i2:lower()) or v.Parent.Name:lower():find(i2:lower()) then
                                        FoundMatch = v2
                                        break
                                    end
                                end
                                local FeatureValue, ColorValue, TargetRoot = GetValue("OtherESP") and (FoundMatch and FoundMatch[3] or FoundMatch[3] == nil), FoundMatch and FoundMatch[2] or ColorPresets["White"], vRoot or v:IsA("Model") and v.PrimaryPart or v:FindFirstChild("RootPart") or v:FindFirstChildWhichIsA("BasePart") 
                                self:CreateDynamicHighlight(FeatureValue and (not v or not v:IsA("BasePart") or v.Transparency ~= 1), vRoot and TargetRoot or v, TargetRoot, {MaxDistance = 100,MinDistance = 12,Color = ColorValue})
                                self:CreateText(FeatureValue and (not v or not v:IsA("BasePart") or v.Transparency ~= 1), vRoot and TargetRoot or v, TargetRoot, {MinDistance = 25,Text = FoundMatch and FoundMatch[1] or v.Name, Color = FoundMatch and FoundMatch[2] or ColorValue})
                            end)
                        end
                    end)
                    for i,v in workspace:QueryDescendants("> MeshPart:has(#Moving Outward Burst)") do
                        local FeatureValue, ColorValue, TargetRoot = GetValue("OtherESP"), self.ModelData["Document"] and self.ModelData["Document"][2] or ColorPresets["White"], v
                        self:CreateDynamicHighlight(FeatureValue and not v:GetAttribute("Team") or v:GetAttribute("Team") ~= LocalCharacter.Parent.Name, v, TargetRoot, {MaxDistance = 100,MinDistance = 12,Color = ColorValue})
                        self:CreateText(FeatureValue, v, TargetRoot, {MinDistance = 25,Text = self.ModelData["Document"] and self.ModelData["Document"][1] or v.Name, Color = ColorValue})
                    end
                    for i,v in GameMap:QueryDescendants("Model#Gear:has(#Root)") do
                        if GetValue("AutoPickup") and LocalPlayer:GetAttribute("Gears") ~= 5 then
                            self:PickupObject(v,v:FindFirstChildWhichIsA("ProximityPrompt",true))
                        end
                    end
                    for i,v in GameMap:QueryDescendants("Model#Generator:has(#Main)") do
                        local ProgressValue = v:FindFirstChild("BarUI",true) and v:FindFirstChild("BarUI",true):FindFirstChild("Bar") and v:FindFirstChild("BarUI",true):FindFirstChild("Bar").Size.X.Scale or (v:FindFirstChild("Progress") and v:FindFirstChild("Progress").Value / 100)
                        task.spawn(function()
                            if (GetValue("GeneratorsCheck")) == true and ProgressValue and ProgressValue >= 1 then
                                self:CreateDynamicHighlight(false, v)
                                self:CreateText(false, v)
                            elseif ProgressValue then
                                local FeatureValue, ColorValue, TargetRoot = GetValue("GeneratorsESP"), ColorPresets[GetValue("GeneratorsColor")], v:FindFirstChild("Main") or v:WaitForChild("Main")
                                self:CreateDynamicHighlight(FeatureValue, v, TargetRoot, { MaxDistance = 100,MinDistance = 12,Color = ColorValue})
                                self:CreateText(FeatureValue, v, TargetRoot, { MinDistance = 25,Text = v.Name,Color = ColorValue,Image = v:GetAttribute("Puzzle") and GetValue("GeneratorPuzzleIcon") and self.GeneratorImages[v:GetAttribute("Puzzle")] or nil})
                            end
                        end)
                    end
                end
            end,
            ["ScriptFunction"] = function(self,Value,Starting)
                if not Starting and not Value then
                    self:OnLoop(true)
                end
            end
        },
        ["ShowText"] = {
            ["DisplayDescription"] = "แสดงข้อความเหนือวัตถุที่ไฮไลต์",
            ["DisplayTitle"] = "แสดงข้อความ",
            ["LayoutOrder"] = 11,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = true,
            ["Requirement"] = "ESP",
            ["ScriptFunction"] = function(self,Value,Starting)
                if not Value and GetValue("GeneratorPuzzleIcon",true) and not Starting then
                    GetValue("GeneratorPuzzleIcon",true).Value = false
                end
            end
        },
        ["PlayerText"] = {
            ["DisplayDescription"] = "ข้อความที่จะแสดงเหนือผู้เล่น",
            ["DisplayTitle"] = "ข้อความเหนือผู้เล่น",
            ["LayoutOrder"] = 12,
            ["Savable"] = true,
            ["InstanceType"] = "StringValue",
            ["DefaultInstanceValue"] = "Display/Username",
            ["Requirement"] = "ESP|ShowText",
            ["ExtraData"] = {
                ["Options"] = "Character Name|Display/Username|Username Only",
            },
        },
        ["KillersESP"] = {
            ["DisplayDescription"] = "เปิด ESP สำหรับ Killer",
            ["DisplayTitle"] = "ESP ของ Killer(s)",
            ["LayoutOrder"] = 15,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "ESP",
        },
        ["KillersColor"] = {
            ["DisplayDescription"] = "เลือกสีของ Killer(s) (ESP)",
            ["DisplayTitle"] = "สีของ Killer(s)",
            ["LayoutOrder"] = 16,
            ["Savable"] = true,
            ["InstanceType"] = "StringValue",
            ["DefaultInstanceValue"] = "Red",
            ["Requirement"] = "ESP|KillersESP",
            ["ExtraData"] = {
                ["Options"] = "Red|Orange|Purple|Gold",
            },
            ["ScriptFunction"] = function(self, Value, Starting)
                if Starting then task.wait() end
                local Name = "Killer(s)"
                local H, S, V = ColorPresets[Value]:ToHSV()
                local Color = ColorPresets[Value]
                local DarkerColor = Color3.fromHSV(H, S, V * 0.7)
                for i,v in FeatureLoadout["Visuals"] do
                    if v["DisplayTitle"]:find(Name,1,true) then
                        local ColoredName = RichTextGradientColor(Name,{Color,DarkerColor})
                        local FormattedName = Name:gsub("([%(%)])", "%%%1")
                        local ColoredText = v["DisplayTitle"]:gsub(FormattedName, ColoredName, 1)
                        if v["Instance"] then
                            v["Instance"]:SetAttribute("DisplayTitle",ColoredText)
                        else
                            v["DisplayTitle"] = ColoredText
                        end
                    end
                end
            end
        },
        ["SurvivorsESP"] = {
            ["DisplayDescription"] = "เปิด ESP สำหรับ Survivor",
            ["DisplayTitle"] = "ESP ของ Survivor(s)",
            ["LayoutOrder"] = 17,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "ESP",
            ["ScriptFunction"] = function(self, Value) end
        },
        ["SurvivorsColor"] = {
            ["DisplayDescription"] = "เลือกสีของ Survivor(s) (ESP)",
            ["DisplayTitle"] = "สีของ Survivor(s)",
            ["LayoutOrder"] = 18,
            ["Savable"] = true,
            ["InstanceType"] = "StringValue",
            ["DefaultInstanceValue"] = "Green",
            ["Requirement"] = "ESP|SurvivorsESP",
            ["ExtraData"] = {
                ["Options"] = "Green|Orange|Purple|Gold",
            },
            ["ScriptFunction"] = function(self, Value, Starting)
                if Starting then task.wait() end
                local Name = "Survivor(s)"
                local H, S, V = ColorPresets[Value]:ToHSV()
                local Color = ColorPresets[Value]
                local DarkerColor = Color3.fromHSV(H, S, V * 0.7)
                for i,v in FeatureLoadout["Visuals"] do
                    if v["DisplayTitle"]:find(Name,1,true) then
                        local ColoredName = RichTextGradientColor(Name,{Color,DarkerColor})
                        local FormattedName = Name:gsub("([%(%)])", "%%%1")
                        local ColoredText = v["DisplayTitle"]:gsub(FormattedName, ColoredName, 1)
                        if v["Instance"] then
                            v["Instance"]:SetAttribute("DisplayTitle",ColoredText)
                        else
                            v["DisplayTitle"] = ColoredText
                        end
                    end
                end
            end
        },
        ["GeneratorsESP"] = {
            ["DisplayDescription"] = "เปิด ESP สำหรับ Generator(s)",
            ["DisplayTitle"] = "ESP ของ Generator(s)",
            ["LayoutOrder"] = 19,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "ESP",
            ["ScriptFunction"] = function(self, Value) end
        },
        ["GeneratorsColor"] = {
            ["DisplayDescription"] = "เลือกสีของ Generator(s) (ESP)",
            ["DisplayTitle"] = "สีของ Generator(s)",
            ["LayoutOrder"] = 20,
            ["Savable"] = true,
            ["InstanceType"] = "StringValue",
            ["DefaultInstanceValue"] = "Cyan",
            ["Requirement"] = "ESP|GeneratorsESP",
            ["ExtraData"] = {
                ["Options"] = "Cyan|Blue|Green|Orange|Purple|Gold",
            },
            ["ScriptFunction"] = function(self, Value, Starting)
                if Starting then task.wait() end
                local Name = "Generator(s)"
                local H, S, V = ColorPresets[Value]:ToHSV()
                local Color = ColorPresets[Value]
                local DarkerColor = Color3.fromHSV(H, S, V * 0.7)
                local ExtraSelected = {GetValue("GridSize",true),GetValue("AutoGeneratorPuzzle",true),GetValue("EnableOverride",true)}
                for i,v in FeatureLoadout["Visuals"] do
                    if v["DisplayTitle"]:find(Name,1,true) then
                        local ColoredName = RichTextGradientColor(Name,{Color,DarkerColor})
                        local FormattedName = Name:gsub("([%(%)])", "%%%1")
                        local ColoredText = v["DisplayTitle"]:gsub(FormattedName, ColoredName, 1)
                        if v["Instance"] then
                            v["Instance"]:SetAttribute("DisplayTitle",ColoredText)
                        else
                            v["DisplayTitle"] = ColoredText
                        end
                    end
                end
                for i,v in ExtraSelected do
                    local ColoredName = RichTextGradientColor(Name,{Color,DarkerColor})
                    local FormattedName = Name:gsub("([%(%)])", "%%%1")
                    local CleanTitle = v:GetAttribute("DisplayTitle"):gsub("<[^>]->", "")
                    local ColoredText = CleanTitle:gsub(FormattedName, ColoredName, 1)
                    v:SetAttribute("DisplayTitle",ColoredText)
                end
            end
        },
        ["GeneratorsCheck"] = {
            ["DisplayDescription"] = "ซ่อน Generator(s) ที่แก้เสร็จแล้ว (ESP)",
            ["DisplayTitle"] = "ซ่อน Generator(s) ที่แก้เสร็จแล้ว",
            ["LayoutOrder"] = 22,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = true,
            ["Requirement"] = "ESP|GeneratorsESP",
        },
        ["GeneratorPuzzleIcon"] = {
            ["DisplayDescription"] = "แสดงไอคอนตามปริศนาของ Generator (ESP)",
            ["DisplayTitle"] = "ไอคอนปริศนาเหนือ Generator(s)",
            ["LayoutOrder"] = 24,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = true,
            ["Requirement"] = ConnectBoard and "ESP|GeneratorsESP" or true,
            ["ScriptFunction"] = function(self, Value, Starting)
                 if Value and ConnectBoard and GetValue("ShowText",true) and not Starting then
                    GetValue("ShowText",true).Value = true
                end
            end
        },
        ["ItemsESP"] = {
            ["DisplayDescription"] = "เปิด ESP สำหรับ Item(s)",
            ["DisplayTitle"] = "ESP ของ Item(s)",
            ["LayoutOrder"] = 26,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "ESP",
            ["ScriptFunction"] = function(self, Value) end
        },
        ["ItemsColor"] = {
            ["DisplayDescription"] = "เลือกสีของ Item(s) (ESP)",
            ["DisplayTitle"] = "สีของ Item(s)",
            ["LayoutOrder"] = 27,
            ["Savable"] = true,
            ["InstanceType"] = "StringValue",
            ["DefaultInstanceValue"] = "Gold",
            ["Requirement"] = "ESP|ItemsESP",
            ["ExtraData"] = {
                ["Options"] = "Gold|Cyan|Purple|White",
            },
            ["ScriptFunction"] = function(self, Value,Starting)
                if Starting then task.wait() end
                local Name = "Item(s)"
                local H, S, V = ColorPresets[Value]:ToHSV()
                local Color = ColorPresets[Value]
                local DarkerColor = Color3.fromHSV(H, S, V * 0.7)
                for i,v in FeatureLoadout["Visuals"] do
                    if v["DisplayTitle"]:find(Name,1,true) then
                        local ColoredName = RichTextGradientColor(Name,{Color,DarkerColor})
                        local FormattedName = Name:gsub("([%(%)])", "%%%1")
                        local ColoredText = v["DisplayTitle"]:gsub(FormattedName, ColoredName, 1)
                        if v["Instance"] then
                            v["Instance"]:SetAttribute("DisplayTitle",ColoredText)
                        else
                            v["DisplayTitle"] = ColoredText
                        end
                    end
                end
                if ReplicatedStorage:FindFirstChild("GearClientMinigame",true) then
                    GetValue("AutoPickup",true):SetAttribute("DisplayDescription",string.format("เก็บ <b>%s</b> และ <b>Gears</b> ใกล้ๆ คุณโดยอัตโนมัติ",RichTextGradientColor("Items",{Color,DarkerColor})))
                else
                    GetValue("AutoPickup",true):SetAttribute("DisplayDescription",string.format("เก็บ <b>%s</b> ใกล้ๆ คุณโดยอัตโนมัติ",RichTextGradientColor("Items",{Color,DarkerColor})))
                end
            end
        },
        ["OtherESP"] = {
            ["DisplayDescription"] = "เปิด ESP สำหรับวัตถุอื่นๆ",
            ["DisplayTitle"] = "ESP อื่นๆ",
            ["LayoutOrder"] = 30,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "ESP",
        },
        ["PresentESP"] = {
            ["DisplayDescription"] = "เปิด ESP สำหรับของขวัญ",
            ["DisplayTitle"] = "ESP ของ Present (ของขวัญ)",
            ["LayoutOrder"] = 31,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "ESP|OtherESP|PrivateServer~true",
            ["CustomSetup"] = function(self)
                self.DisplayTitle = self.DisplayTitle:gsub("Present",RichTextGradientColor("Present",{Color3.fromRGB(158, 0, 179), Color3.fromRGB(232, 59, 255)}))
                if not ReplicatedStorage:FindFirstChild("GiftClientBinder",true) then
                    self.Savable = false
                    self.Requirement = true
                    self.Instance.Value = false
                end
            end
        },
        ["CandyESP"] = {
            ["DisplayDescription"] = "เปิด ESP สำหรับ Candy",
            ["DisplayTitle"] = "ESP ของ Candy",
            ["LayoutOrder"] = 31,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "ESP|OtherESP|PrivateServer~true",
            ["CustomSetup"] = function(self)
                self.DisplayTitle = self.DisplayTitle:gsub("Candy",RichTextGradientColor("Candy",{Color3.fromRGB(251, 43, 43), Color3.fromRGB(255, 64, 78)}))
                if not ReplicatedStorage:FindFirstChild("C00lCandyClientBinder",true) then
                    self.Savable = false
                    self.Requirement = true
                    self.Instance.Value = false
                end
            end
        },
        ["PumpkinESP"] = {
            ["DisplayDescription"] = "เปิด ESP สำหรับฟักทอง (Pumpkin) เมื่อเป็น Killer",
            ["DisplayTitle"] = "ESP ของ Pumpkin (ฟักทอง)",
            ["LayoutOrder"] = 31,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "ESP|OtherESP|PrivateServer~true",
            ["CustomSetup"] = function(self)
                self.DisplayTitle = self.DisplayTitle:gsub("Pumpkin",RichTextGradientColor("Pumpkin",{Color3.fromRGB(251, 118, 43), Color3.fromRGB(251, 145, 43)}))
                if not ReplicatedStorage:FindFirstChild("ExplodingPumpkinClientBinder",true) then
                    self.Savable = false
                    self.Requirement = true
                    self.Instance.Value = false
                end
            end
        },
    },
    ["Miscellaneous"] = {
        ["TabAttributes"] = {
            ["DisplayTitle"] = "อื่นๆ",
            ["LayoutOrder"] = 10,
            ["SidebarShown"] = true,
            ["Icon"] = "rbxassetid://135524013551180",
            ["Banner"] = "rbxassetid://3026934832"
        },
        ["ExtendedFOV"] = {
            ["DisplayDescription"] = "ขยายค่า FOV ให้มากกว่าที่มีในหน้าตั้งค่าปกติของเกม",
            ["DisplayTitle"] = "ขยาย FOV",
            ["LayoutOrder"] = 1,
            ["Savable"] = true,
            ["InstanceType"] = "NumberValue",
            ["FovSetting"] = PlayerData:FindFirstChild("FieldOfView",true) or PlayerData:FindFirstChild("FOV",true),
            ["DefaultInstanceValue"] = PlayerData:FindFirstChild("FieldOfView",true) and PlayerData:FindFirstChild("FieldOfView",true).Value or 70,
            ["ExtraData"] = {
                ["MaxValue"] = 120,
                ["MinValue"] = 10,
                ["Step"] = 5,
            },
            ["ScriptFunction"] = function(self, Value)
                if self.FovSetting then
                    self.FovSetting.Value = Value
                end
            end,
            ["CustomSetup"] = function(self)
                if self.FovSetting and self.FovSetting:IsA("NumberValue") then
                    self.FovSetting:GetPropertyChangedSignal("Value"):Connect(function()
                        self.Instance.Value = self.FovSetting.Value
                    end)
                end
            end
        },
        ["ExtendedZoom"] = {
            ["DisplayDescription"] = "ขยายระยะซูมสูงสุดของกล้อง",
            ["DisplayTitle"] = "ขยายระยะซูมกล้อง",
            ["LayoutOrder"] = 2,
            ["Savable"] = true,
            ["InstanceType"] = "NumberValue",
            ["DefaultInstanceValue"] = 10,
            ["ExtraData"] = {
                ["MaxValue"] = 100,
                ["MinValue"] = 0,
                ["Step"] = 5,
            },
            ["ScriptFunction"] = function(self, Value)
                LocalPlayer.CameraMaxZoomDistance = game:GetService("StarterPlayer").CameraMaxZoomDistance + (Value * 0.25)
            end
        },
        ["ShowChat"] = {
            ["DisplayDescription"] = "แสดงแชทแบบเต็มระหว่างเล่น",
            ["DisplayTitle"] = "แสดงแชท",
            ["LayoutOrder"] = 3,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = not game:GetService("Chat"):CanUserChatAsync(LocalPlayer.UserId) and true or nil,
            ["ScriptFunction"] = function(self, Value)
                if not SideBar:GetAttribute("WasVisible") and TextChatService:FindFirstChildOfClass("ChatWindowConfiguration") then
                    TextChatService:FindFirstChildOfClass("ChatWindowConfiguration").Enabled = Value
                end
            end,
            ["CustomSetup"] = function(self)
                if TextChatService:FindFirstChildOfClass("ChatWindowConfiguration") then
                    TextChatService:FindFirstChildOfClass("ChatWindowConfiguration"):GetPropertyChangedSignal("Enabled"):Connect(function()
                        if GetValue("ShowChat") then
                            TextChatService:FindFirstChildOfClass("ChatWindowConfiguration").Enabled = true
                        end
                    end)
                end
            end
        },
        ["SpoofDevice"] = {
            ["DisplayDescription"] = "ปลอมข้อมูลอุปกรณ์ที่แสดงในโปรไฟล์",
            ["DisplayTitle"] = "ปลอมอุปกรณ์",
            ["LayoutOrder"] = 4,
            ["Savable"] = true,
            ["InstanceType"] = "StringValue",
            ["ExtraData"] = {
                ["Options"] = "Original|PC|Mobile|Console|Nothing",
            },
            ["DefaultInstanceValue"] = "Original",
            ["ScriptFunction"] = function(self,Value,Starting)
                local InputDevices = {Keyboard = "PC", MouseButton1 = "PC", MouseButton2 = "PC", MouseMovement = "PC", Touch = "Mobile", Gamepad1 = "Console"}
                if Value == "Original" then
                    Value = InputDevices[UserInputService:GetLastInputType().Name] or "PC"
                elseif Value == "Nothing" and Starting then
                    return 
                elseif Value == "Nothing" then
                    Value = nil
                end
                if GetValue("OfficialGame") and NetworkEvent then
                    NetworkEvent:FireServer("SetDevice",{Value})
                elseif NetworkEvent then
                    NetworkEvent:FireServer("SetDevice",{Value})
                    NetworkEvent:FireServer("SetDevice",Value)
                end
            end,
            ["CustomSetup"] = function(self)
                LocalPlayer:GetAttributeChangedSignal("Device"):Connect(function()
                    if GetValue("SpoofDevice") ~= "Original" and GetValue("SpoofDevice") ~= "Nothing" and LocalPlayer:GetAttribute("Device") ~= GetValue("SpoofDevice") then
                        self:ScriptFunction(GetValue("SpoofDevice"))
                    end
                end)
            end
        },
        ["ShowPrivacy"] = {
            ["DisplayDescription"] = "แสดงข้อมูลความเป็นส่วนตัวของทุกคน",
            ["DisplayTitle"] = "แสดงข้อมูลความเป็นส่วนตัว",
            ["LayoutOrder"] = 5,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["HandlePrivacySettings"] = function(self,Player)
                if Player then
                    local Data = Player:FindFirstChild("PlayerData")
                    if Data then
                    local PrivacySettings = Data:FindFirstChild("Privacy",true)
                        if PrivacySettings then
                            for i,v in PrivacySettings:GetChildren() do
                                if not v:GetAttribute("OriginalValue") and v:IsA("BoolValue") then
                                    v:SetAttribute("OriginalValue", v.Value)
                                    v:GetPropertyChangedSignal("Value"):Connect(function()
                                        local ShowPrivacy = FeatureLoadout["Miscellaneous"]["ShowPrivacy"]["Instance"]
                                        if ShowPrivacy and ShowPrivacy.Value then
                                            v.Value = false
                                        else
                                            v.Value = v:GetAttribute("OriginalValue")
                                        end
                                    end)
                                    local ShowPrivacy = FeatureLoadout["Miscellaneous"]["ShowPrivacy"]["Instance"]
                                    if ShowPrivacy and ShowPrivacy.Value then
                                        v.Value = false
                                    else
                                        v.Value = v:GetAttribute("OriginalValue")
                                    end
                                elseif v:IsA("BoolValue") then
                                    local ShowPrivacy = FeatureLoadout["Miscellaneous"]["ShowPrivacy"]["Instance"]
                                    if ShowPrivacy and ShowPrivacy.Value then
                                        v.Value = false
                                    else
                                        v.Value = v:GetAttribute("OriginalValue")
                                    end
                                end
                            end
                        end
                    end
                end
            end,
            ["HandleCheckForMod"] = function(self,Player)
                if not Player or not Player.Parent then return end
                if game.CreatorType ~= Enum.CreatorType.Group then return end
                local Rank = Player:GetRoleInGroupAsync(game.CreatorId)
                if Rank and (Rank:lower():find("mod") or Rank:lower():find("admin")) and not workspace:GetAttribute("ModFound") then
                    workspace:SetAttribute("ModFound",true)
                    StarterGui:SetCore("SendNotification",{
                        Title = "WARNING", Text = "A Moderator is in your server all features are now disabled",
                        Icon = "rbxasset://textures/DevConsole/Warning.png", Duration = 10
                    })
                    FeatureLoadout["EnviromentFunctions"]["files"]["DefaultInstanceValue"] = true
                    for i,v in FeatureLoadout do
                        if i ~= "EnviromentFunctions" then
                            if i ~= "TabAttributes" then
                                for i2,v2 in v do
                                    if v2["Instance"] and i2 ~= "DisableAllFeatures" then
                                        v2["Instance"].Value = v2["DefaultInstanceValue"]
                                    end
                                end
                            end
                        end
                    end
                end
            end,
            ["ScriptFunction"] = function(self, Value)
                for i,v in Players:GetPlayers() do
                    if v ~= LocalPlayer then
                        self:HandlePrivacySettings(v)
                    end
                end
            end,
            ["CustomSetup"] = function(self)
                task.spawn(function()
                    for i,v in Players:GetPlayers() do
                        if v ~= LocalPlayer then
                            self:HandlePrivacySettings(v)
                            self:HandleCheckForMod(v)
                        end
                    end
                end)
                Players.PlayerAdded:Connect(function(Player)
                    self:HandleCheckForMod(Player)
                    task.delay(2,self.HandlePrivacySettings,self,Player)
                end)
            end
        },
        ["HideInjury"] = {
            ["DisplayDescription"] = "ซ่อนหน้าจอและเอฟเฟกต์ตอนบาดเจ็บที่แสดงเมื่อคุณมีพลังชีวิตต่ำ",
            ["DisplayTitle"] = "ซ่อน UI/เอฟเฟกต์ตอนบาดเจ็บ",
            ["LayoutOrder"] = 6,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = true,
            ["ScriptFunction"] = function(self, Value)
                for i,v in TempUI and TempUI:QueryDescendants("#redFlash,#injuredVignette") or {} do
                    v.Visible = not Value
                end
                if Lighting:FindFirstChild("HealthDesaturation") then
                    Lighting:FindFirstChild("HealthDesaturation").Enabled = not Value
                end
            end,
            ["CustomSetup"] = function(self)
                Lighting.ChildAdded:Connect(function(Child)
                    if Child.Name == "HealthDesaturation" then
                        Child.Enabled = not GetValue("HideInjury")
                    end
                end)
                if Lighting:FindFirstChild("HealthDesaturation") then
                    Lighting.HealthDesaturation.Enabled = not GetValue("HideInjury")
                end
            end
        },
        ["DisableBlindness"] = {
            ["DisplayDescription"] = "ปิดเอฟเฟกต์ตาบอด",
            ["DisplayTitle"] = "ปิดตาบอด",
            ["LayoutOrder"] = 7,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = true,
            ["ScriptFunction"] = function(self, Value)
                for i,v in Lighting:QueryDescendants("#BlindnessBlur BlurEffect") do
                    v.Enabled = not Value
                end
            end,
            ["CustomSetup"] = function(self)
                Lighting.ChildAdded:Connect(function(Child)
                    if Child.Name == "BlindnessBlur" and Child:IsA("BlurEffect") then
                        Child.Enabled = not GetValue("DisableBlindness")
                    end
                end)
                if Lighting:FindFirstChild("BlindnessBlur") then
                    Lighting:FindFirstChild("BlindnessBlur").Enabled = not GetValue("DisableBlindness")
                end
            end
        },
        ["DisableJumpscares"] = {
            ["DisplayDescription"] = "ปิด Jumpscare จาก Candy",
            ["DisplayTitle"] = "ปิด Jumpscare",
            ["LayoutOrder"] = 8,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = true,
            ["Requirement"] = not ReplicatedStorage:FindFirstChild("C00lCandyClientBinder",true),
            ["CustomSetup"] = function(self)
                if ReplicatedStorage:FindFirstChild("C00lCandyClientBinder",true) and ReplicatedStorage:FindFirstChild("C00lCandyClientBinder",true):FindFirstChild("Jumpscares") then
                    PlayerGui.ChildAdded:Connect(function(Child)
                        if Child.Name == "C00lCandyJumpscare" and GetValue("DisableJumpscares") then
                            Child:Destroy()
                        end
                    end)
                else
                    self.Requirement = true
                end
            end
        },
        ["DisableDeathUI"] = {
            ["DisplayDescription"] = "ปิดหน้าจอสีดำเมื่อคุณตาย",
            ["DisplayTitle"] = "ปิดหน้าจอตอนตาย",
            ["LayoutOrder"] = 9,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = not ReplicatedStorage:FindFirstChild("DeathUI",true),
            ["CustomSetup"] = function(self)
                if ReplicatedStorage:FindFirstChild("DeathUI",true) then
                    PlayerGui.ChildAdded:Connect(function(Child)
                        if Child.Name == "DeathUI" and GetValue("DisableDeathUI") then
                            Child.Parent = nil
                            Debris:AddItem(Child,Players.RespawnTime + 1)
                        end
                    end)
                end
            end
        },
        ["DeleteRagdolls"] = {
            ["DisplayDescription"] = "ลบ Ragdoll ทั้งหมดไม่ว่าประเภทไหน เพื่อให้เกมลื่นขึ้น",
            ["DisplayTitle"] = "ลบ Ragdoll ทั้งหมด",
            ["LayoutOrder"] = 10,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "PrivateServer",
            ["ScriptFunction"] = function(self, Value)
                if Value and RagdollsFolder then
                    RagdollsFolder:ClearAllChildren()
                elseif not RagdollsFolder then
                    self.Value = false
                    self.Instance:SetAttribute("Requirement",true)
                end
            end,
            ["CustomSetup"] = function(self)
                if RagdollsFolder then
                    RagdollsFolder.ChildAdded:Connect(function(Ragdoll)
                        if GetValue("DeleteRagdolls") and GetValue("PrivateServer") then
                            RagdollsFolder:ClearAllChildren()
                        else
                            for i,v in Ragdoll:QueryDescendants("Highlight[$Dynamic],BillboardGui[$Dynamic]") do
                                v:Destroy()
                            end
                        end
                    end)
                end
            end
        },
        ["PlayerSelectCrash"] = {
            ["DisplayDescription"] = "เลือกผู้เล่นที่จะ Crash",
            ["DisplayTitle"] = "ผู้เล่นที่จะ Crash",
            ["LayoutOrder"] = 11,
            ["Savable"] = false,
            ["InstanceType"] = "StringValue",
            ["DefaultInstanceValue"] = "None",
            ["Requirement"] = "Effect:Nausea|PrivateServerOwner|OfficialGame=false",
            ["UpdatePlayerCrashDrop"] = function(self)
                local OriginString = self.DefaultInstanceValue
                local CurrentPlayers = Players:GetPlayers()
                for i,v in CurrentPlayers do
                    if v ~= LocalPlayer then
                        OriginString ..= "|" .. v.Name
                    end
                end
                local PlayerCount = #CurrentPlayers
                if PlayerCount == 3 then
                    OriginString ..= "|Both"
                elseif PlayerCount > 3 then
                    OriginString ..= "|Everyone"
                end
                if GetValue("PlayerSelectCrash",true) then
                    GetValue("PlayerSelectCrash",true):SetAttribute("Options", OriginString)
                end
                if GetValue("PlayerSelectCrash") ~= self.DefaultInstanceValue and not Players:FindFirstChild(GetValue("PlayerSelectCrash")) then
                    self.Instance.Value = self.DefaultInstanceValue
                end
            end,
            ["ExtraData"] = {
                ["Options"] = "None",
            },
            ["CustomSetup"] = function(self)
                local function Upd()
                    self:UpdatePlayerCrashDrop()
                end
                Players.PlayerAdded:Connect(Upd)
                Players.PlayerRemoving:Connect(Upd)
                task.delay(0.5,Upd)
            end
        },
        ["CrashTheTarget"] = {
            ["DisplayDescription"] = "Crash เป้าหมายที่เลือก (เฉพาะ Host)",
            ["DisplayTitle"] = "Crash เป้าหมาย",
            ["LayoutOrder"] = 12,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Effect:Nausea|PlayerSelectCrash~None|PrivateServerOwner|OfficialGame=false",
            ["ScriptFunction"] = function(self, Value)
                if Value then
                    self.Instance.Value = false
                    local PlayerName = GetValue("PlayerSelectCrash")
                    if PlayerName == "Everyone" or PlayerName == "Both" then
                        for i,Player in Players:GetPlayers() do
                            if Player ~= LocalPlayer then
                                local Name = Player.Name
                                task.spawn(function()
                                    repeat
                                        if GetValue("OfficialGame") then
                                            Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus", Name, "Nausea", math.huge, 1})
                                        else
                                            Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus", Name, "Nausea", math.huge, 1})
                                            Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand","GiveStatus", Name, "Nausea", math.huge, 1)
                                        end
                                        task.wait(1.5)
                                    until not Players:FindFirstChild(Name)
                                end)
                            end
                        end
                    else
                        task.spawn(function()
                            repeat
                                if GetValue("OfficialGame") then
                                    Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus", PlayerName, "Nausea", math.huge, 1})
                                else
                                    Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus", PlayerName, "Nausea", math.huge, 1})
                                    Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand","GiveStatus", PlayerName, "Nausea", math.huge, 1)
                                end
                                task.wait(1.5)
                            until not Players:FindFirstChild(PlayerName)
                        end)
                    end
                end
            end
        },
        ["SkyGlitch"] = {
            ["DisplayDescription"] = "สร้างเอฟเฟกต์ Sky Glitch ให้ทุกคน (เฉพาะ Host)",
            ["DisplayTitle"] = "Sky Glitch",
            ["LayoutOrder"] = 14,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Effect:Nausea|PrivateServerOwner|OfficialGame=false",
            ["ScriptFunction"] = function(self, Value)
                if Value and not workspace:GetAttribute("EffectActive") then
                    workspace:SetAttribute("EffectActive",true)
                    self.Instance.Value = false
                    if PlayerData:FindFirstChild("EpilepsyMode",true) and PlayerData:FindFirstChild("EpilepsyMode",true).Value then
                        StarterGui:SetCore("SendNotification", {
                            Title = "Warning",
                            Text = "Disabled your Epilepsy Mode Temporarily for the effect to work",
                            Duration = 5
                        })
                        PlayerData:FindFirstChild("EpilepsyMode",true).Value = false
                        task.delay(10, function()
                            PlayerData:FindFirstChild("EpilepsyMode",true).Value = true
                        end)
                    end
                    if GetValue("OfficialGame") then
                        Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus","All","Nausea",-1e11,10})
                    else
                        Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus","All","Nausea",-1e11,10})
                        Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand","GiveStatus","All","Nausea",-1e11,10)
                    end
                    task.delay(10, function()
                        workspace:SetAttribute("EffectActive",nil)
                        self.Instance.Value = false
                    end)
                elseif workspace:GetAttribute("EffectActive") then
                    self.Instance.Value = true
                end
            end
        },
        ["InstaKill"] = {
            ["DisplayDescription"] = "ฆ่าใครก็ได้ทันที (เฉพาะ Host)",
            ["DisplayTitle"] = "ฆ่าทันที",
            ["LayoutOrder"] = 15,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Effect:Weakness|PrivateServerOwner|OfficialGame=false",
            ["ScriptFunction"] = function(self, Value)
                if workspace:GetAttribute("InstaKill") == nil then
                    workspace:SetAttribute("InstaKill", Value)
                    self.Instance.Value = Value
                    task.delay(1.5, function()
                        workspace:SetAttribute("InstaKill",nil)
                    end)
                    if Value then
                        repeat
                            if GetValue("OfficialGame") then
                                Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus",LocalPlayer.Name,"Weakness",-1e11,2})
                            else
                                Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus",LocalPlayer.Name,"Weakness",-1e11,2})
                                Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand","GiveStatus",LocalPlayer.Name,"Weakness",-1e11,2)
                            end
                            task.wait(1.25)
                        until not self.Instance.Value
                    end
                else
                    self.Instance.Value = workspace:GetAttribute("InstaKill")
                end
            end
        },
        ["DisableDamage"] = {
            ["DisplayDescription"] = "ปิดการสร้างความเสียหายให้ทุกคน (เฉพาะ Host)",
            ["DisplayTitle"] = "ปิดความเสียหาย",
            ["LayoutOrder"] = 16,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Effect:Strength|PrivateServerOwner|OfficialGame=false",
            ["ScriptFunction"] = function(self, Value)
                if workspace:GetAttribute("DisableDamage") == nil then
                    workspace:SetAttribute("DisableDamage", Value)
                    self.Instance.Value = Value
                    task.delay(2.25, function()
                        workspace:SetAttribute("DisableDamage",nil)
                    end)
                    if Value then
                        repeat
                            for i,v in Players:GetPlayers() do
                                if v.UserId == LocalPlayer.UserId and GetValue("InstaKill") then continue end
                                if GetValue("OfficialGame") then
                                    Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus",v.Name,"Strength",-1e11,2})
                                else
                                    Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus",v.Name,"Strength",-1e11,2})
                                    Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand","GiveStatus",v.Name,"Strength",-1e11,2)
                                end
                            end
                            task.wait(1.25)
                        until not self.Instance.Value
                    end
                else
                    self.Instance.Value = workspace:GetAttribute("DisableDamage")
                end
            end
        },
        ["DisableAbilityCooldown"] = {
            ["DisplayDescription"] = "ปิดคูลดาวน์ทักษะเฉพาะคุณ (เฉพาะ Host)",
            ["DisplayTitle"] = "ปิดคูลดาวน์ทักษะ",
            ["LayoutOrder"] = 17,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "Effect:Fatigue|PrivateServerOwner|OfficialGame=false",
            ["ScriptFunction"] = function(self, Value)
                if workspace:GetAttribute("DisableAbilityCooldownSelf") == nil then
                    workspace:SetAttribute("DisableAbilityCooldownSelf", Value)
                    self.Instance.Value = Value
                    task.delay(1.5, function()
                        workspace:SetAttribute("DisableAbilityCooldownSelf",nil)
                    end)
                    if Value then
                        repeat
                            if GetValue("OfficialGame") then
                                Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus",LocalPlayer.Name,"Fatigue",-1e8,2})
                            else
                                Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand",{"GiveStatus",LocalPlayer.Name,"Fatigue",-1e8,2})
                                Network:WaitForChild("RemoteEvent"):FireServer("ExecuteCommand","GiveStatus",LocalPlayer.Name,"Fatigue",-1e8,2)
                            end
                            task.wait(1.25)
                        until not self.Instance.Value
                    end
                else
                    self.Instance.Value = workspace:GetAttribute("DisableAbilityCooldownSelf")
                end
            end
        },
        ["DisableAllFeatures"] = {
            ["DisplayDescription"] = "ปิดฟังก์ชั่นทั้งหมดเมื่อสคริปต์ล้าสมัย/ยังไม่ได้ทดสอบ",
            ["DisplayTitle"] = "ปิดฟังก์ชั่นเมื่อสคริปต์ล้าสมัย",
            ["LayoutOrder"] = 30,
            ["Savable"] = true,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "OfficialGame",
            ["ScriptFunction"] = function(self, Value) end
        },
        ["OfficialJoin"] = {
            ["DisplayDescription"] = "พาคุณเข้าเกม Forsaken เวอร์ชันหลัก",
            ["DisplayTitle"] = "เข้าเวอร์ชันหลักของเกม",
            ["LayoutOrder"] = 32,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["Requirement"] = "OfficialGame~true",
            ["ScriptFunction"] = function(self, Value)
                if Value and not workspace:GetAttribute("LoadingTeleport") then
                    workspace:SetAttribute("LoadingTeleport",true)
                    local A = workspace:FindFirstChild("Sounds") and workspace.Sounds:ClearAllChildren()
                    local B = workspace:FindFirstChild("Themes") and workspace.Themes:ClearAllChildren()
                    TeleportSound.TimePosition = 0.4
                    TeleportSound.Volume = 4
                    TeleportSound.Playing = true
                    local OtherInstance = GetValue("Rejoin",true)
                    OtherInstance:SetAttribute("Requirement",true)
                    task.wait(0.5)
                    local FrequencyData = HttpService:JSONDecode(ReturnData("AccountType.txt", true))
                    local PlaceId = 83645629621104
                    if FrequencyData["New"] and FrequencyData["New"] < FrequencyData["Normal"] then
                        PlaceId = 18687417158
                    end
                    game:GetService("ExperienceService"):LaunchExperience({placeId = PlaceId})
                elseif workspace:GetAttribute("LoadingTeleport") then
                    self.Instance.Value = true
                end
            end,
            ["CustomSetup"] = function(self)
                if GetValue("OfficialGame") and LocalPlayer.AccountAge >= 7 then
                    self.Requirement = "PrivateServer"
                    self.DisplayTitle = "เข้าเซิร์ฟเวอร์สาธารณะ"
                    self.DisplayDescription = "พาคุณเข้าเซิร์ฟเวอร์สาธารณะ"
                end
            end
        },
        ["Rejoin"] = {
            ["DisplayDescription"] = "ออกจากเกมแล้วเข้าเซิร์ฟเวอร์เดิม",
            ["DisplayTitle"] = "เข้าเซิร์ฟเวอร์ใหม่",
            ["LayoutOrder"] = 35,
            ["Savable"] = false,
            ["InstanceType"] = "BoolValue",
            ["DefaultInstanceValue"] = false,
            ["PrivateServerCheck"] = function(self)
                local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
                local ServerType = RobloxReplicatedStorage and RobloxReplicatedStorage:FindFirstChild("GetServerType")
                if ServerType and ServerType:IsA("RemoteFunction") then
                    local Success, Result = pcall(function()
                        return ServerType:InvokeServer()
                    end)
                    if Success and Result:upper():find("VIP") or Result:lower():find("private") then
                        return true
                    end
                    return false
                else
                    return nil
                end
            end,
            ["ScriptFunction"] = function(self, Value)
                if Value and not workspace:GetAttribute("LoadingTeleport") then
                    workspace:SetAttribute("LoadingTeleport",true)
                    local A = workspace:FindFirstChild("Sounds") and workspace.Sounds:ClearAllChildren()
                    local B = workspace:FindFirstChild("Themes") and workspace.Themes:ClearAllChildren()
                    TeleportSound.TimePosition = 0.4
                    TeleportSound.Volume = 4
                    TeleportSound.Playing = true
                    local OtherInstance = GetValue("OfficialJoin",true)
                    OtherInstance:SetAttribute("Requirement",true)
                    task.wait(0.25)
                    game:GetService("TeleportService").TeleportInitFailed:Once(function()
                        workspace:SetAttribute("LoadingTeleport",nil)
                        TeleportSound.Playing = false
                        warn("Failed to teleport, please try again. (Rejoin manually if it repeats)")
                        self.Instance.Value = false
                    end)
                    if workspace:GetAttribute("ServerType") == "VIP" or self:PrivateServerCheck() then
                        game:GetService("TeleportService"):Teleport(game.PlaceId)
                    else
                        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId)
                    end
                elseif workspace:GetAttribute("LoadingTeleport") then
                    self.Instance.Value = true
                end
            end
        },
    }
}

-- UI Creation --


PlusMenu = Instance.new("Frame")
local SettingsContainer = Instance.new("ImageLabel")
local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
local Contents = Instance.new("ScrollingFrame")
local UIPadding = Instance.new("UIPadding")
local UIListLayout = Instance.new("UIListLayout")

PlusMenu.Name = "PlusScreen"
PlusMenu.AnchorPoint = Vector2.new(0.5, 0.5)
PlusMenu.Visible = false
PlusMenu.Size = UDim2.new(1,-20,0,0)
PlusMenu.BorderColor3 = Color3.fromRGB(0, 0, 0)
PlusMenu.BackgroundTransparency = 1
PlusMenu.Position = UDim2.new(0.5, 0, 0.5, 0)
PlusMenu.BorderSizePixel = 0
PlusMenu.ZIndex += 45
PlusMenu.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
PlusMenu.Parent = MainUI
PlusMenu:GetPropertyChangedSignal("Visible"):Connect(function()
    PlusMenu.Visible = PlusMenu:GetAttribute("Visible") and true or false
end)

SettingsContainer.Name = "SettingsContainer"
SettingsContainer.LayoutOrder = 1
SettingsContainer.AnchorPoint = Vector2.new(0.5, 0.5)
SettingsContainer.BorderColor3 = Color3.fromRGB(0, 0, 0)
SettingsContainer.BackgroundTransparency = 1
SettingsContainer.Size = UDim2.fromScale(0.7,0.75)
SettingsContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
SettingsContainer.BorderSizePixel = 0
SettingsContainer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SettingsContainer.Image = "rbxassetid://123911976725450"
SettingsContainer.ImageColor3 = Color3.fromRGB(0, 170, 127)
SettingsContainer.BackgroundTransparency = 1
SettingsContainer.Parent = PlusMenu

UIAspectRatioConstraint.Name = "UIAspectRatioConstraint"
UIAspectRatioConstraint.AspectRatio = 1.54
UIAspectRatioConstraint.Parent = SettingsContainer

Contents.Name = "Contents"
Contents.Active = true
Contents.AnchorPoint = Vector2.new(0.5, 0)
Contents.Size = UDim2.fromScale(0.95,0.935)
Contents.BorderColor3 = Color3.fromRGB(0, 0, 0)
Contents.BackgroundTransparency = 1
Contents.Position = UDim2.fromScale(0.5,0.035)
Contents.BorderSizePixel = 0
Contents.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Contents.AutomaticCanvasSize = Enum.AutomaticSize.Y
Contents.ScrollingDirection = Enum.ScrollingDirection.Y
Contents.CanvasSize = UDim2.new(0, 0, 1.5, 0)
Contents.MidImage = "rbxassetid://18912597717"
Contents.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left
Contents.VerticalScrollBarInset = Enum.ScrollBarInset.Always
Contents.TopImage = "rbxassetid://18912599863"
Contents.BottomImage = "rbxassetid://18912598903"
Contents.ScrollBarThickness = 23
Contents.ScrollBarImageColor3 = Color3.fromRGB(0, 170, 127)
Contents.Parent = SettingsContainer

UIPadding.Name = "UIPadding"
UIPadding.PaddingLeft = UDim.new(0.03, 0)
UIPadding.Parent = Contents

UIListLayout.Name = "UIListLayout"
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.Parent = Contents
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

if NewSettingsVersion then
    local SettingsTemplate = ReplicatedStorage.Systems.Player.UI.Menus.Settings.SettingsScreen
    PlusMenu:Destroy()
    PlusMenu = SettingsTemplate:Clone()
    PlusMenu.Name = "PlusScreen"
    PlusMenu.AnchorPoint = Vector2.new(0.5, 0.5)
    PlusMenu.Visible = false
    PlusMenu.Size = UDim2.new(1, -20, 0, 0)
    PlusMenu.Position = UDim2.new(0.5, 0, 0.5, 0)
    PlusMenu:FindFirstChildOfClass("Frame").Name = PlusMenu:FindFirstChildOfClass("Frame").Name:gsub("Settings","Plus")
    PlusMenu.ZIndex += 45
    PlusMenu.Parent = MainUI
    PlusMenu:GetPropertyChangedSignal("Visible"):Connect(function()
        PlusMenu.Visible = PlusMenu:GetAttribute("Visible") and true or false
    end)
end

MainUI.DisplayOrder = 5

PlusFolderSettings.Name = "Plus"
PlusFolderSettings.Parent = PlayerData

SidePlusButton.Name = "Plus"
SidePlusButton.Parent = Buttons
SidePlusButton.LayoutOrder = MainButton.Name == "Settings" and MainButton.LayoutOrder - 1 or MainButton.LayoutOrder + 1
if NewUIVersion and PlusButton:FindFirstChild("Icon") then
    PlusButton:FindFirstChild("Icon").ImageColor3 = Color3.fromRGB(0, 170, 127)
    PlusButton:FindFirstChild("Icon").Image = "rbxassetid://118860705115878"
    PlusButton:FindFirstChild("Text"):FindFirstChild("Name").Text = "Plus"
    PlusButton:FindFirstChild("Line").ImageColor3 = Color3.fromRGB(0, 170, 127)
    PlusButton:FindFirstChild("Highlight").ImageColor3 = Color3.fromRGB(0, 170, 127)
    PlusButton:FindFirstChild("Text"):FindFirstChild("Name").TextColor3 = Color3.fromRGB(0, 170, 127)
    PlusButton:FindFirstChild("Texture").ImageColor3 = Color3.fromRGB(0, 170, 127)
    for i,v in PlusButton:FindFirstChild("Text"):GetChildren() do if v:IsA("ImageLabel") then v.ImageColor3 = Color3.fromRGB(0, 17, 13) end end
    PlusButton:FindFirstChild("BG").ImageColor3 = Color3.fromRGB(0, 17, 13)
    PlusButton:FindFirstChild("Grunge").ImageColor3 = Color3.fromRGB(0, 37, 24)
    PlusButton:FindFirstChild("Grunge").ImageTransparency = 0.2
    PlusButton:FindFirstChild("GrungeMain").ImageTransparency = 1
    UIScale.Parent = PlusButton
else
    SidePlusButton.Button.ImageColor3 = Color3.fromRGB(0, 170, 127)
    SidePlusButton.Icon.ImageColor3 = Color3.fromRGB(0, 170, 127)
    SidePlusButton.Icon.Image = "rbxassetid://118860705115878"
    if SidePlusButton:FindFirstChild("Title") then
        SidePlusButton.Title.Text = "Plus"
        SidePlusButton.Title.TextColor3 = Color3.fromRGB(0, 170, 127)
    end
    if SidePlusButton:FindFirstChild("Inverted") then
        SidePlusButton.Inverted.ImageColor3 = Color3.fromRGB(105, 255, 212)
        SidePlusButton.Inverted.ImageTransparency = 1
    end
    if SidePlusButton:FindFirstChild("InvertedIcon") then
        SidePlusButton.InvertedIcon.ImageColor3 = Color3.fromRGB(105, 255, 212)
        SidePlusButton.InvertedIcon.Image = "rbxassetid://85001556314176"
        SidePlusButton.InvertedIcon.ImageTransparency = 1
    end
    if PulloutFramePlus then
        PulloutFramePlus.Title.TextColor3 = Color3.fromRGB(0, 170, 127)
        PulloutFramePlus.Position = UDim2.fromScale(0,0.5)
        PulloutFramePlus.ArtAsset.ImageColor3 = Color3.fromRGB(0, 170, 127)
        PulloutFramePlus.ArtAsset.ImageTransparency = 0
        if PulloutFramePlus:FindFirstChild("Inverted") then
            PulloutFramePlus.Inverted.ImageColor3 = Color3.fromRGB(105, 255, 212)
            PulloutFramePlus.Inverted.ImageTransparency = 1
        end
    end
end

local Arrow = ReplicatedStorage:FindFirstChild("DropdownArrow",true):Clone()
Arrow.ImageColor3 = Color3.fromRGB(0, 170, 127)
Arrow.Parent = SidePlusButton
Arrow.Position = UDim2.fromScale(1.6,0.5)
Arrow.AnchorPoint = Vector2.new(0.5,0.5)
Arrow.Rotation = 90
Arrow.Size = UDim2.fromScale(0.67,0.67)
Arrow.Visible = false
Arrow.Active = false


-- Functions --

function ColoredPrint(Text, Icon, Color)
    task.spawn(function()
        task.spawn(function()
            if not _G.Initialized and not _G.Initizalling then
                _G.Initizalling = true
                _G.PrintedData = {}
                local CoreGuiConnection 
                local function Handle(child)
                    if child.Name == "DevConsoleMaster" then
                        CoreGuiConnection:Disconnect()
                        local DevConsoleMaster = child
                        local DevConsoleUI = DevConsoleMaster:FindFirstChild("DevConsoleUI",true) or DevConsoleMaster:WaitForChild("DevConsoleWindow",999999):WaitForChild("DevConsoleUI",999999)
                        local IconData = {
                            ["error"] = {"rbxasset://textures/DevConsole/Error.png","rbxassetid://97467062933153",Color3.fromRGB(215,90,74)},
                            ["information"] = {"rbxasset://textures/DevConsole/Info.png","rbxassetid://98895588220731",Color3.fromRGB(0,162,255)},
                            ["warning"] = {"rbxasset://textures/DevConsole/Warning.png","rbxassetid://129253285072281",Color3.fromRGB(255,218,68)},
                            ["plus"] = {"rbxassetid://127360009371476","rbxassetid://127360009371476",Color3.fromRGB(255,255,255)},
                            ["success"] = {"rbxassetid://75097763556603","rbxassetid://87889653826033",Color3.fromRGB(105,215,74)},
                        }
                        local function GetIcon(Icon)
                            if type(Icon) == "string" then
                                local iconLower = Icon:lower()
                                for i,v in pairs(IconData) do
                                    if string.lower(string.sub(i, 1, #iconLower)) == iconLower then
                                        return v
                                    end
                                end
                            end
                            return IconData["information"]
                        end
                        local function RunChecks(ins)
                            local Log = ins:FindFirstChild("ClientLog")
                            local function RunChecks2(ins2,Log)
                                local TextLabel = ins2:FindFirstChildWhichIsA("TextLabel")
                                local Image = ins2:FindFirstChildWhichIsA("ImageLabel")
                                if TextLabel then
                                    local function Update()
                                        local ID = string.sub(TextLabel.Text, -7, -1)
                                        if _G.PrintedData[ID] then
                                            local Data = _G.PrintedData[ID]
                                            local Icon = Data[1] or nil
                                            local Color = Data[2] or nil
                                            local ImageColored = false
                                            TextLabel.RichText = true
                                            if type(Icon) ~= type("") and typeof(Color) ~= typeof(Color3.new()) then
                                                Icon = GetIcon("info")[1]
                                                ImageColored = false
                                                Color = Color3.new(1,1,1)
                                            elseif type(Icon) == type("") and typeof(Color) ~= typeof(Color3.new()) then
                                                Color = GetIcon(Icon)[3]
                                                ImageColored = false
                                                Icon = GetIcon(Icon)[1]
                                            elseif type(Icon) ~= type("") and typeof(Color) == typeof(Color3.new()) then
                                                Icon = ""
                                                ImageColored = false
                                            elseif type(Icon) == type("") and typeof(Color) == typeof(Color3.new()) then
                                                ImageColored = true
                                                Icon = GetIcon(Icon)[2]
                                            end
                                            local OriginalText = TextLabel.Text
                                            local function Update2()
                                                TextLabel.Text = string.format("<font color='#%s' size='15'>%s</font>",Color:ToHex(),string.gsub(OriginalText,ID,""))
                                                if Image then
                                                    Image.Image = Icon
                                                    if ImageColored then
                                                        Image.ImageColor3 = Color
                                                    end
                                                end
                                            end
                                            Update2()
                                        else
                                            Image.ImageColor3 = Color3.new(1,1,1)
                                            Image.Image = TextLabel.TextColor3 == Color3.fromRGB(255,218,68) and GetIcon("warning")[1] or TextLabel.TextColor3 == Color3.fromRGB(215,90,74) and GetIcon("error")[1] or TextLabel.TextColor3 == Color3.fromRGB(0,162,255) and GetIcon("info")[1]  or ""
                                        end
                                        TextLabel:GetPropertyChangedSignal("Text"):Once(Update)
                                    end
                                    Update()
                                end
                            end
                            if Log then
                                for i,ins2 in pairs(Log:GetChildren()) do
                                    RunChecks2(ins2, Log)
                                end
                                Log.ChildAdded:Connect(function(ins2)
                                    RunChecks2(ins2, Log)
                                end)
                            end
                            ins.ChildAdded:Connect(function(Log)
                                if Log.Name == "ClientLog" then
                                    for i,ins2 in pairs(Log:GetChildren()) do
                                        RunChecks2(ins2, Log)
                                    end
                                    Log.ChildAdded:Connect(function(ins2)
                                        RunChecks2(ins2, Log)
                                    end)
                                end
                            end)
                        end
                        if DevConsoleUI:FindFirstChild("MainView") then
                            RunChecks(DevConsoleUI:FindFirstChild("MainView"))
                        end
                        DevConsoleUI.ChildAdded:Connect(function(ins)
                            if ins.Name == "MainView" then
                                RunChecks(ins)
                            end
                        end)
                        _G.Initialized = true
                        _G.Initizalling = nil
                    end
                end
                CoreGuiConnection = game:GetService("CoreGui").ChildAdded:Connect(Handle)
                if game:GetService("CoreGui"):FindFirstChild("DevConsoleMaster") then
                    Handle(game:GetService("CoreGui"):FindFirstChild("DevConsoleMaster"))
                end
            end
        end)
        local UniqueID = string.sub(game:GetService("HttpService"):GenerateGUID(false), 1, 7)
        
        game:GetService("LogService"):Output((type(Text) == "string" and Text or "") .. UniqueID)
        _G.PrintedData[UniqueID] = {Icon,Color}
    end)
end

function PlaySound(SoundName,Settings,KeepPlaying)
    local Sound
    if typeof(SoundName) == "string" then
        if not SoundCache then
            SoundCache = {}
        end
        Sound = SoundCache[SoundName]
        if not Sound then
            Sound = AssetsFolder.Sounds:FindFirstChild(SoundName,true)
            if Sound then
                SoundCache[SoundName] = Sound
            end
        end
    elseif typeof(SoundName) == "Instance" then
        Sound = SoundName
    end
    if Sound then
        task.spawn(function()
            Sound = Sound:Clone()
            Sound.Parent = workspace:FindFirstChild("Sounds") or workspace
            if type(Settings) == "table" then
                for i,v in Settings do
                    Sound[i] = v
                end
            end
            if KeepPlaying then
                Sound.Playing = true
            else
                Sound:Play()
            end
            Debris:AddItem(Sound, Sound.TimeLength + 1)
            return Sound
        end)
    else
        warn("Failed to play sound: ".. tostring(SoundName))
    end
end

local function SetButtonState(Active)
    if LastButtonState == Active then
        return
    end
    LastButtonState = Active
    task.spawn(function()
        local ButtonStateData = {
            BG = {
                ["Active"] = {["ImageColor3"] = Color3.fromRGB(0, 170, 127)},
                ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(0, 17, 13)}
            },
            GrungeMain = {
                ["Active"] = {["ImageColor3"] = Color3.fromRGB(0, 37, 24)},
                ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(80, 80, 80)}
            },
            Grunge = {
                ["Active"] = {["ImageTransparency"] = 0, ["ImageColor3"] = Color3.fromRGB(0, 229, 171)},
                ["Inactive"] = {["ImageTransparency"] = 0.2, ["ImageColor3"] = Color3.fromRGB(0, 37, 24)}
            },
            Highlight = {
                ["Active"] = {["ImageColor3"] = Color3.fromRGB(0, 37, 24)},
                ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(0, 170, 127)}
            },
            Icon = {
                ["Active"] = {["ImageColor3"] = Color3.fromRGB(0, 37, 24)},
                ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(0, 170, 127)}
            },
            Line = {
                ["Active"] = {["ImageColor3"] = Color3.fromRGB(0, 37, 24)},
                ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(0, 170, 127)}
            },
        }
        local TextLabelUI = PlusButton:FindFirstChild("Text")
        for i, Child in TextLabelUI and TextLabelUI:GetChildren() or {} do
            if Child:IsA("TextLabel") then
                TweenService:Create(Child, TweenInfo.new(0.25), {
                    ["TextColor3"] = Active and Color3.fromRGB(0, 37, 24) or Color3.fromRGB(0, 170, 127)
                }):Play()
            elseif Child:IsA("ImageLabel") then
                TweenService:Create(Child, TweenInfo.new(0.25), {
                    ["ImageColor3"] = Active and Color3.fromRGB(0, 170, 127) or Color3.fromRGB(0, 17, 13)
                }):Play()
            end
        end
        local StateKey = Active and "Active" or "Inactive"
        for ChildName, Data in ButtonStateData do
            local Child = PlusButton:FindFirstChild(ChildName)
            if Child then
                TweenService:Create(Child, TweenInfo.new(0.25), Data[StateKey]):Play()
            end
        end
    end)
end

function GetValue(FeatureName,Data)
    local FeatureInstance = Values[FeatureName]
    if not FeatureInstance then
        FeatureInstance = PlusFolderSettings:FindFirstChild(FeatureName,true)
        Values[FeatureName] = FeatureInstance
    end
    if Data == true then
        return FeatureInstance
    elseif type(Data) == type("") then
        return FeatureInstance:GetAttribute(Data)
    else
        return FeatureInstance and FeatureInstance.Value
    end
end

function GetFunction(Function1, Function2)
    return typeof(Function1) == "function" and Function1 or (typeof(Function2) == "function" and Function2) or nil
end

function RichTextGradientColor(Text:string,Colors)
	local Count = 0
    for Char in Text:gmatch(utf8.charpattern) do
        if Char ~= " " then
			Count += 1
		end
	end
	if Count == 0 then return Text end
	local MaxIndex = math.max(1,Count-1)
	local Segments = #Colors-1
	local Result,Used = "",0
    for Char in Text:gmatch(utf8.charpattern) do
		if Char == " " then
			Result..=Char
		elseif Char:byte() >= 128 then
		else
			local T = Used/MaxIndex
			Used += 1
			local Segment= math.min(math.floor(T*Segments),Segments-1)
			Result..=('<font color="#%s">%s</font>'):format(Colors[Segment+1]:Lerp(Colors[Segment+2],T*Segments-Segment):ToHex(),Char)
		end
	end
	return Result
end

local function collidewith(gui1,gui2)
	local gui1_topLeft,gui1_bottomRight = gui1.AbsolutePosition, gui1.AbsolutePosition + gui1.AbsoluteSize
	local gui2_topLeft,gui2_bottomRight = gui2.AbsolutePosition, gui2.AbsolutePosition + gui2.AbsoluteSize
	return ((gui1_topLeft.x < gui2_bottomRight.x and gui1_bottomRight.x > gui2_topLeft.x) and (gui1_topLeft.y < gui2_bottomRight.y and gui1_bottomRight.y > gui2_topLeft.y))
end

function TableValueFind(Table, MatchFn, Seen)
    if type(Table) ~= "table" or type(MatchFn) ~= "function" then
        return nil
    end
    Seen = Seen or {}
    if Seen[Table] then
        return nil
    end
    Seen[Table] = true

    for Key, Value in Table do
        if MatchFn(Key, Value) then
            return Value, Key, Table
        elseif type(Value) == "table" then
            local FoundValue, FoundKey, FoundParent = TableValueFind(Value, MatchFn, Seen)
            if FoundKey ~= nil then
                return FoundValue, FoundKey, FoundParent
            end
        end
    end
    return nil
end

function CanPlayOverrideAnim(Character)
    return Character and Character.Parent and GetValue("AnimationChanger") ~= "Original" and not GetValue("AnimationChanger",true):GetAttribute("StopOverride") and ((GetValue("ChangeInLobby") and Character.Parent.Name == "Spectating") or Character.Parent.Name ~= "Spectating")
end

function GetSourceType(Name)
    local Data = Name and (AllSounds[Name] or AllAnimations[Name])
    local Character = Data and Data.OriginalCharacter
    if not Character then return nil end
    return Character:IsDescendantOf(SurvivorAssets) and "Survivor" or "Killer"
end

function GetAnimationType(ID)
    for i,v in AllAnimations do
        for animtype,animId in v do
            if type(animId) == "table" then
                for i2,v2 in animId do
                    if type(v2) == "string" and v2:find(tostring(ID)) then
                        return animtype,i,i2
                    end
                end
            else
                if type(animId) == "string" and animId:find(tostring(ID)) then
                    return animtype,i
                end
            end
        end
    end
end

function SoundMatchingType(Sound,Types)
    local RawID = Sound.SoundId
    local ID = RawID:match("(%d+)") or RawID
    local LastType,LastI,LastI2
    if not GetValue("OfficialGame") then
        for i,v in Types do
            if Sound.Name:lower():find(v) then
                return true,v
            end
        end
    end
    local Sources = GetValue("OfficialGame") and {AllSounds} or {AllSounds,AllAnimations}
    for i3,Source in Sources do
        for i,v in Source do
            if type(v) ~= "table" then
                continue
            end
            for soundtype,soundId in v do
                if type(soundId) == "table" then
                    for i2,v2 in soundId do
                        local Match = type(v2) == "string" and (v2:find(RawID,1,true) or v2:match("(%d+)") == ID)
                        local Key = type(i2) == "string" and i2 or soundtype
                        if Match and type(Key) == "string" and table.find(Types, Key:lower()) then
                            return true,soundtype,i,type(i2) == "string" and i2 or nil
                        elseif Match then
                            LastType,LastI,LastI2 = soundtype,i,type(i2) == "string" and i2 or nil
                        end
                    end
                else
                    local Match = type(soundId) == "string" and (soundId:find(RawID,1,true) or soundId:match("(%d+)") == ID)
                    if Match and soundtype and type(soundtype) == "string" and table.find(Types, soundtype:lower()) then
                        return true,soundtype,i
                    elseif Match then
                        LastType,LastI,LastI2 = soundtype,i,nil
                    end
                end
            end
        end
    end
    return false,LastType,LastI,LastI2
end

local function AddOverridenAnimation(ID)
    if LocalCharacter and ID then
        if OverriddenAnimations[ID] then
            return table.unpack(OverriddenAnimations[ID])
        end
        local OverrideFolder = LocalCharacter:FindFirstChild("OverrideAnimation") or Instance.new("Folder", LocalCharacter)
        OverrideFolder.Name = "OverrideAnimation"
        local AnimType,CharName = GetAnimationType(ID) or "Unknown"
        local Animation = Instance.new("Animation")
        Animation.Name = AnimType .. tostring(ID)
        Animation.AnimationId = tostring(ID):find("id") and tostring(ID) or "http://www.roblox.com/asset/?id=" .. tostring(ID)
        Animation.Parent = OverrideFolder
        Animation:SetAttribute("Overriden",true)
        if LocalAnimator then
            local Track = LocalAnimator:LoadAnimation(Animation)
            OverriddenAnimations[ID] = {Track,Animation}
            return Track,Animation
        end
    else
        return
    end
end

local SupportedOverrides = {"idle","walk","run"}
function UpdateAnim(Humanoid)
    local AnimSelected = GetValue("AnimationChanger")
    if not CanPlayOverrideAnim(LocalCharacter) then return end
    local AnimString
    local Type
    if MainModule["IsSprinting"] and Humanoid.MoveDirection ~= Vector3.zero then
        AnimString = AllAnimations[AnimSelected] and AllAnimations[AnimSelected]["Run"]
        Type = "Run"
    elseif Humanoid.MoveDirection ~= Vector3.zero then
        AnimString = AllAnimations[AnimSelected] and AllAnimations[AnimSelected]["Walk"]
        Type = "Walk"
    else
        AnimString = AllAnimations[AnimSelected] and AllAnimations[AnimSelected]["Idle"]
        Type = "Idle"
    end
    if AnimString then
        local FoundAction = false
        for i,v in Humanoid:GetPlayingAnimationTracks() do
            if v.Animation and v.Animation:GetAttribute("Overriden") then
                v:Stop(0.2)
                continue
            end
            if not v.IsPlaying then
                continue
            end
            local AnimType,Char,Name = GetAnimationType(v.Animation.AnimationId)
            local IsSupported = false
            for i,v in SupportedOverrides do
                if AnimType and AnimType:lower():find(v:lower()) then
                    IsSupported = true
                end
            end
            if not IsSupported then
                FoundAction = v
            end
        end
        local OverrideTrack,Animation = AddOverridenAnimation(AnimString)
        if OverrideTrack and CanPlayOverrideAnim(LocalCharacter) then
            OverrideTrack:Play(not FoundAction and 0.1 or 0.3)
        end
    end
end

function DefaultData(Path, Option)
	if isfile("NaikoScript/ForsakenPlus/" .. Path) and readfile("NaikoScript/ForsakenPlus/" .. Path) ~= "" then
		ColoredPrint("Option already exists", "info", Color3.fromRGB(252, 210, 150))
	else
		writefile("NaikoScript/ForsakenPlus/" .. Path, Option)
		ColoredPrint("Set default data", "success", Color3.fromRGB(125, 230, 75))
	end
    return
end

function ChangeData(Path, Option, WithFolder)
	if WithFolder == false then
		if isfile(Path) then
			writefile(Path,Option)
		end
	else
		if isfile("NaikoScript/ForsakenPlus/" .. Path) then
			writefile("NaikoScript/ForsakenPlus/" .. Path, Option)
		end
	end
end

function ReturnData(Path, WithFolder)
	if WithFolder == false then
		if isfile(Path) then
			return readfile(Path)
		end
	else
		if isfile("NaikoScript/ForsakenPlus/" .. Path) then
			return readfile("NaikoScript/ForsakenPlus/" .. Path)
		end
		return nil
	end
end

-- General Scripting --


repeat task.wait() until LocalPlayer:GetAttribute("Loaded") == true or (PlayerGui:FindFirstChild("LoadingGui") and PlayerGui:FindFirstChild("LoadingGui"):FindFirstChild("LoadingScreen") and PlayerGui:FindFirstChild("LoadingGui"):FindFirstChild("LoadingScreen"):FindFirstChild("Main") and PlayerGui:FindFirstChild("LoadingGui"):FindFirstChild("LoadingScreen"):FindFirstChild("Main").BackgroundTransparency >= 0.1) or not PlayerGui:FindFirstChild("LoadingGui")


if not (game.GameId == 6331902150 or game.GameId == 7464167604) then
    FeatureLoadout["Unofficial"] = {
          ["TabAttributes"] = {
            ["DisplayTitle"] = '<font color="rgb(255,166,0)">⚠</font>' .. '<font color="rgb(243, 227, 0)"> บางฟังก์ชั่นอาจใช้ไม่ได้ที่นี่ </font>' .. '<font color="rgb(243, 227, 0)">⚠</font>',
            ["LayoutOrder"] = -1,
            ["SidebarShown"] = false
        }
    }
    ColoredPrint("This is not the official game which means some of the features may not work as expected.", "warning", Color3.fromRGB(255, 166, 0))
end

FeatureLoadout["EnviromentFunctions"]["TabAttributes"]["DisplayTitle"] = string.format(
    "Script Made by %s | %s    ",
    RichTextGradientColor("N‎aiko Sc‎ripts",{Color3.fromRGB(0, 255, 128),Color3.fromRGB(0, 102, 255)}),
    RichTextGradientColor("V"..Version,{Color3.fromRGB(87, 160, 255),Color3.fromRGB(0, 132, 255)})
) -- Tryna edit something here?? i can see that... you ain taking that you know..

FeatureLoadout["Visuals"]["DisableNoliNPC"]["DisplayTitle"] = string.format("ปิด NPC ของ %s", RichTextGradientColor("Noli's",{Color3.fromRGB(130, 72, 255), Color3.fromRGB(77, 0, 185)}))
FeatureLoadout["Visuals"]["Disable007n7NPC"]["DisplayTitle"] = string.format("ปิด NPC ของ %s", RichTextGradientColor("007n7's",{Color3.fromRGB(117, 161, 255), Color3.fromRGB(13, 70, 175)}))
FeatureLoadout["Features"]["NoliControl"]["DisplayTitle"] = string.format("%s ที่ควบคุมง่ายขึ้น", RichTextGradientColor("Void Rush",{Color3.fromRGB(240, 90, 253), Color3.fromRGB(141, 0, 197)}))
FeatureLoadout["Features"]["ControllableDash"]["DisplayTitle"] = string.format("ให้ Dash ของ %s ควบคุมทิศทางได้", RichTextGradientColor("Coolkidd's",{Color3.fromRGB(255, 22, 22), Color3.fromRGB(175, 13, 13)}))
FeatureLoadout["Automation"]["AutoEscape"]["DisplayDescription"] = string.format("หลุดจากตะขอของ <b>%s</b> อัตโนมัติ",RichTextGradientColor("Nosferatu's",{Color3.fromRGB(192, 15, 24), Color3.fromRGB(108, 20, 9)}))
FeatureLoadout["Automation"]["AutoDisarm"]["DisplayDescription"] = string.format("ปลดกับดักของ <b>%s</b> อัตโนมัติ",RichTextGradientColor("Azure's",{Color3.fromRGB(130, 72, 255), Color3.fromRGB(49, 0, 228)}))

if NewSettingsVersion then
    FeatureLoadout["Miscellaneous"]["HideBanner"] = {
        ["DisplayTitle"] = "ซ่อนแบนเนอร์หมวด",
        ["DisplayDescription"] = "ซ่อนแบนเนอร์หมวดที่ด้านบนของเมนู เพื่อให้มีพื้นที่มากขึ้น",
        ["LayoutOrder"] = 31,
        ["Savable"] = true,
        ["InstanceType"] = "BoolValue",
        ["DefaultInstanceValue"] = true,
        ["ScriptFunction"] = function(self,Value)
            if ApplyHeaderMode then
                ApplyHeaderMode(Value)
            end
        end
    }
    FeatureLoadout["Miscellaneous"]["HideResetButton"] = {
        ["DisplayTitle"] = "ซ่อนปุ่มรีเซ็ตทั้งหมด",
        ["DisplayDescription"] = "ซ่อนปุ่มรีเซ็ตทั้งหมด เพื่อให้หมวดมีพื้นที่มากขึ้น",
        ["LayoutOrder"] = 32,
        ["Savable"] = true,
        ["InstanceType"] = "BoolValue",
        ["DefaultInstanceValue"] = false,
        ["ScriptFunction"] = function(self,Value)
            if ApplyResetButtonMode then
                ApplyResetButtonMode(Value)
            end
        end
    }
end

local ThreadBindable = Instance.new("BindableEvent")
local CharacterAddedBindable = Instance.new("BindableEvent")
task.spawn(function()
    while task.wait(0.1) do
        ThreadBindable:Fire()
    end
end)

InGame.ChildAdded:Connect(function(Child)
    if Child.Name == "Map" then
        GameMap = Child
    end
end)

if MainUI:FindFirstChild("ClassicSidebar") then
    MainUI:FindFirstChild("ClassicSidebar"):Destroy()
end

local InputDeviceType = {Keyboard = "PC", MouseButton1 = "PC", MouseButton2 = "PC", MouseMovement = "PC", Touch = "Mobile", Gamepad1 = "Console"}
local Device = InputDeviceType[UserInputService:GetLastInputType().Name]
local getgc = GetFunction(getgc, get_gc)
local IsRequireSupported = false

task.spawn(function()
    local suc,err
    local LARPDETECTED = identifyexecutor and (identifyexecutor()):lower():find("solara") and true or false
    if getthreadidentity and getthreadidentity() and type(getthreadidentity()) == type(1) and getthreadidentity() > 3 and not LARPDETECTED then 
        suc,err = pcall(function()
            game.LogService:Info("",require(game.Players.LocalPlayer:FindFirstChildOfClass("PlayerScripts"):FindFirstChild("VehicleController",true)))
        end)
    end
    local Success,Result
    if suc then
        if Device == "PC" then
            Success, Result = pcall(function()
                local Module = require(ReplicatedStorage:WaitForChild("Systems",12):WaitForChild("Character",12):WaitForChild("Game",12):WaitForChild("Sprinting",8))
                if Module and type(Module) == "table" and Module["StaminaChanged"] then
                    IsRequireSupported = true
                    return Module
                end
            end)
        else
            Success, Result = pcall(function()
                for i,Object in getgc(true) do
                    if type(Object) == "table" then
                        if rawget(Object, "Stamina") and rawget(Object, "StaminaChanged") then
                            return Object
                        end
                    end
                end
            end)
        end
    end
    if not (Success and type(Result) == "table") then
        FeatureLoadout["EnviromentFunctions"]["require"]["DefaultInstanceValue"] = false
    else
        IsRequireSupported = true
        MainModule = Result
    end
    local AnimationPreset = FeatureLoadout["Features"]["AnimationChanger"]
    if IsRequireSupported and KillerAssets and SurvivorAssets and SkinsAssets then
        local AllAssets = {}
        for i,v in KillerAssets:QueryDescendants("ModuleScript#Config") do
            table.insert(AllAssets,v)
        end
        for i,v in SurvivorAssets:QueryDescendants("ModuleScript#Config") do
            table.insert(AllAssets,v)
        end
        for i,v in SkinsAssets:QueryDescendants("ModuleScript#Config") do
            table.insert(AllAssets,v)
        end
        for i,ConfigModule in AllAssets do
            if ConfigModule.Parent:IsA("Model") then continue end
            local ConfigData = require(ConfigModule)
            local AnimationData = ConfigData and ConfigData.Animations
            local SoundData = ConfigData and ConfigData.Sounds or {}
            local VoicelineData = ConfigData and ConfigData.Voicelines or {}
            for i,v in VoicelineData do
                SoundData[i] = v
            end
            if ConfigModule.Parent.Name == "Noli" and ConfigData and TableValueFind(ConfigData, function(Key, Value) return type(Key) == "string" and Key:find("InitialTurnMult") end) then
                NoliConfig = ConfigData
            end
            if ConfigModule.Parent.Name == "TwoTime" and AnimationData and TableValueFind(AnimationData, function(Key, Value) return type(Key) == "string" and Key:find("CrouchIdle") end) then
                AllAnimations["Crouch"] = {["Idle"] = AnimationData["CrouchIdle"],["Walk"] = AnimationData["CrouchWalk"],["Run"] = AnimationData["CrouchRun"]}
            end
            if ConfigModule.Parent.Name == "1x1x1x1" and AnimationData and TableValueFind(ConfigData, function(Key, Value) return type(Key) == "string" and Key:find("ZombieAnimations") end) then
                AllAnimations["NPC Zombie"] = TableValueFind(ConfigData, function(Key, Value) return type(Key) == "string" and Key:find("ZombieAnimations") end)
            end
            if not AnimationData or not ConfigData.DisplayName then continue end
            local ChosenName = ConfigData.DisplayName:find("Milestone") and string.format("%s %s",ConfigModule.Parent.Parent.Name,ConfigData.DisplayName:gsub("Milestone ","")) or ConfigData.DisplayName
            AnimationData["OriginalCharacter"] = ConfigModule.Parent
            AllAnimations[ChosenName] = AnimationData
            SoundData["OriginalCharacter"] = ConfigModule.Parent
            AllSounds[ChosenName] = SoundData
        end
        for i,v in string.split(AnimationPreset["ExtraData"]["Options"], "|") do
            if v ~= "Original" then
                if not AllAnimations[v] or not AllAnimations[v]["Idle"] then
                    AnimationPreset["ExtraData"]["Options"] = AnimationPreset["ExtraData"]["Options"]:gsub("|" .. v, "",1)
                end
            end
        end
        if AnimationPreset["ExtraData"]["Options"]:gsub("|Default Roblox","") == "Original" then
            AnimationPreset["Requirement"] = true
        end
    else
        AnimationPreset["Requirement"] = true
    end
    if not NoliConfig then
        FeatureLoadout["Features"]["NoliControl"]["Requirement"] = true
    end
end)





local function ActionOnCharacter(Character)
    LocalCharacter = Character
    LocalHumanoid = LocalCharacter and (LocalCharacter:FindFirstChildOfClass("Humanoid") or LocalCharacter:WaitForChild("Humanoid",2)) or nil
    LocalHead = LocalCharacter and (LocalCharacter:FindFirstChild("Head") or LocalCharacter:WaitForChild("Head",2)) or nil
    LocalRoot = LocalCharacter and ((LocalHumanoid and LocalHumanoid.RootPart) or LocalCharacter:FindFirstChild("HumanoidRootPart") or LocalCharacter:WaitForChild("HumanoidRootPart",2)) or nil
    LocalAnimator = LocalHumanoid and (LocalHumanoid:FindFirstChildOfClass("Animator") or LocalHumanoid:WaitForChild("Animator",2)) or nil
    SpeedMultipliers = LocalCharacter and (Character:FindFirstChild("SpeedMultipliers") or Character:WaitForChild("SpeedMultipliers",5)) or nil
    ResistanceMultipliers = LocalCharacter and (Character:FindFirstChild("ResistanceMultipliers") or Character:WaitForChild("ResistanceMultipliers",5)) or nil
    FOVMultipliers = LocalCharacter and (Character:FindFirstChild("FOVMultipliers") or Character:WaitForChild("FOVMultipliers",5)) or nil
    CharacterAddedBindable:Fire()
end



if not MainModule then
    ColoredPrint("Failed to load required modules, some features may be hidden.\n use a different executor that supports 'require' and 'getgc'", "warn", Color3.new(1,0.25,0))
    FeatureLoadout["EnviromentFunctions"]["require"]["DefaultInstanceValue"] = false
    FeatureLoadout["EnviromentFunctions"]["getgc"]["DefaultInstanceValue"] = false
end

if FeatureLoadout["EnviromentFunctions"]["getgc"]["DefaultInstanceValue"] then
    task.spawn(function()
        if game.GameId ~= 6331902150 then
            task.wait(0.5)
            if IsRequireSupported then
                for i,v in getgc(true) do
                    if type(v) == type({}) then
                        if not rawget(v,"Idle") or not rawget(v,"Run") then if i%250 == 0 then task.wait() end continue end
                        local num = 0
                        for i,v in v do
                            num += 1
                        end
                        if num > 3 then
                            AllAnimations[HttpService:GenerateGUID(false):sub(1,5)] = v
                        end
                    end
                end
            end
        end
    end)
end

local UserType = 1
if not (readfile and writefile and isfolder and isfile) then
    FeatureLoadout["EnviromentFunctions"]["files"]["DefaultInstanceValue"] = false
else
    if not isfolder("NaikoScript") and not isfolder("NaikoScript/ForsakenPlus") then
        makefolder("NaikoScript")
        makefolder("NaikoScript/ForsakenPlus")
        UserType = 1
    elseif isfolder("NaikoScript") and not isfolder("NaikoScript/ForsakenPlus") then
        UserType = 2
        makefolder("NaikoScript/ForsakenPlus")
    elseif isfolder("NaikoScript") and isfolder("NaikoScript/ForsakenPlus") then
        UserType = 3
    end
    DefaultData("Data.txt", "{}")
    DefaultData("AccountType.txt","{}")
    makefolder("NaikoScript/ForsakenPlus/Plugins")
end

if UserType < 3 then
    task.spawn(function()
        Arrow.Visible = true
        local MovingTween = TweenService:Create(Arrow, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Position = UDim2.fromScale(1.4, 0.5)})
        MovingTween:Play()
        SidePlusButton.Button.MouseEnter:Wait()
        local DisappearTween = TweenService:Create(Arrow, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.fromScale(1.6, 0.5),Size = UDim2.fromScale(0.2, 0.2),ImageTransparency = 1})
        MovingTween:Pause()
        MovingTween:Cancel()
        DisappearTween:Play()
        DisappearTween.Completed:Wait()
        Arrow.Visible = false
    end)
end

if not hookmetamethod or not (getrawmetatable and setreadonly) or not getnamecallmethod or not IsRequireSupported then
    FeatureLoadout["EnviromentFunctions"]["hookmetamethod"]["DefaultInstanceValue"] = false
end

if GetValue("OfficialGame") and GetValue("files") then
    task.spawn(function()
        local FrequencyData = HttpService:JSONDecode(ReturnData("AccountType.txt", true))
        FrequencyData["Normal"] = FrequencyData["Normal"] or 0
        FrequencyData["New"] = FrequencyData["New"] or 0
        ChangeData("AccountType.txt",HttpService:JSONEncode(FrequencyData),true)
        if GetValue("PrivateServer") then return end
        for i,v in Players:GetPlayers() do if v:IsFriendsWithAsync(LocalPlayer.UserId) then return end end
        if UserType < 3 then
            task.wait(26)
            if PlayerGui:FindFirstChild("LoadingGui") then return end
            if game.PlaceId ~= 83645629621104 then
                FrequencyData["Normal"] = 3
            else
                FrequencyData["New"] = 5
            end
        else
            task.wait(18)
            if PlayerGui:FindFirstChild("LoadingGui") then return end
            if game.PlaceId ~= 83645629621104 then
                FrequencyData["Normal"] += 2
                FrequencyData["New"] -= 1
            else
                FrequencyData["New"] += 2
                FrequencyData["Normal"] -= 1
            end
        end
        ChangeData("AccountType.txt",HttpService:JSONEncode(FrequencyData),true)
    end)
end

LocalPlayer.CharacterAdded:Connect(ActionOnCharacter)

TeleportSound = Instance.new("Sound")
TeleportSound.Name = "TeleportSound"
TeleportSound.SoundId = "rbxassetid://130359426691991"
TeleportSound.Parent = CoreGui
TeleportSound.Volume = 0.001
TeleportSound:Play()

RoundEvent.Event:Connect(function(Data)
    IsUnderground = false
end)

local Graf2 = workspace:FindFirstChild("Graf2",true)
if Graf2 and Graf2:FindFirstChildWhichIsA("ImageLabel",true) then
    Graf2.CFrame *= CFrame.new(1,-0.5,0) * CFrame.Angles(0,0,math.rad(-22))
    Graf2.Size = Vector3.new(4.25, 1.5, 0.13)
    Graf2:FindFirstChildWhichIsA("ImageLabel",true).Image = "rbxassetid://86461599034861"
    Graf2:FindFirstChildWhichIsA("ImageLabel",true).ImageTransparency = 0.2
end

local BaseTweenInfo = TweenInfo.new(0.25)
local MenuData
if NewUIVersion then
    local suc,err
    if IsRequireSupported then
        suc,err = pcall(function()
            MenuData = require(ReplicatedStorage.Systems.Player:FindFirstChild("SidebarHandler",true))
        end)
    end
    if not suc or not MenuData then
        IsRequireSupported = false
        FeatureLoadout["EnviromentFunctions"]["require"]["DefaultInstanceValue"] = false
    end
    local UseFallbackUI = NewUIVersion
    if UseFallbackUI then
    	local FallbackSignal = {}
    	FallbackSignal.__index = FallbackSignal
    	function FallbackSignal.new()
    		local self = setmetatable({}, FallbackSignal)
    		local Bindable = Instance.new("BindableEvent")
    		self._bindable = Bindable
    		self.Event = Bindable.Event
    		function self:Fire(...)
    			self._bindable:Fire(...)
    		end
    		function self:Connect(...)
    			return self._bindable.Event:Connect(...)
    		end
    		return self
    	end
    	local FallbackTween = TweenInfo.new(0.25)
    	local FallbackSizes = {
    		["Middle"] = {
    			["Enter"] = UDim2.fromScale(0.985, 0.25),
    			["Exit"] = UDim2.fromScale(0.95, 0.22)
    		},
    		["Bottom"] = {
    			["Enter"] = UDim2.fromScale(0.645, 0.18),
    			["Exit"] = UDim2.fromScale(0.606, 0.149)
    		}
    	}
    	local FallbackLook = {
    		["BG"] = {["Active"] = {["ImageColor3"] = Color3.fromRGB(198, 198, 198)}, ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(8, 8, 8)}},
    		["GrungeMain"] = {["Active"] = {["ImageColor3"] = Color3.fromRGB(0, 0, 0)}, ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(80, 80, 80)}},
    		["Grunge"] = {["Active"] = {["ImageColor3"] = Color3.fromRGB(255, 255, 255)}, ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(0, 0, 0)}},
    		["Highlight"] = {["Active"] = {["ImageColor3"] = Color3.fromRGB(0, 0, 0)}, ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(255, 255, 255)}},
    		["Icon"] = {["Active"] = {["ImageColor3"] = Color3.fromRGB(0, 0, 0)}, ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(255, 255, 255)}},
    		["Line"] = {["Active"] = {["ImageColor3"] = Color3.fromRGB(0, 0, 0)}, ["Inactive"] = {["ImageColor3"] = Color3.fromRGB(255, 255, 255)}}
    	}
    	local FallbackButton = {}
    	FallbackButton.__index = FallbackButton
    	function FallbackButton.new(ButtonFrame, Section)
    		local self = setmetatable({}, FallbackButton)
    		self.Instance = ButtonFrame
    		self.onClick = FallbackSignal.new()
    		ButtonFrame.MouseEnter:Connect(function()
    			local Sizes = FallbackSizes[Section]
    			if Sizes then
    				TweenService:Create(ButtonFrame, FallbackTween, {["Size"] = Sizes.Enter}):Play()
    			end
    			PlaySound("hover")
    		end)
    		ButtonFrame.MouseLeave:Connect(function()
    			local Sizes = FallbackSizes[Section]
    			if Sizes then
    				TweenService:Create(ButtonFrame, FallbackTween, {["Size"] = Sizes.Exit}):Play()
    			end
    			PlaySound("hoverEnd")
    		end)
    		return self
    	end
    	function FallbackButton.LoadMenu(self, MenuTable)
    		self.Menu = MenuTable
    		self.Instance.Button.MouseButton1Click:Connect(function()
    			self.onClick:Fire()
    			self.Menu:ToggleMenu()
    		end)
    	end
    	function FallbackButton.SetAppearanceState(self, State)
    		local Text = self.Instance.Button:FindFirstChild("Text")
    		for i, v in Text and Text:GetChildren() or {} do
    			if v:IsA("TextLabel") then
    				TweenService:Create(v, FallbackTween, {["TextColor3"] = State and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)}):Play()
    			elseif v:IsA("ImageLabel") then
    				TweenService:Create(v, FallbackTween, {["ImageColor3"] = State and Color3.fromRGB(224, 224, 224) or Color3.fromRGB(0, 0, 0)}):Play()
    			end
    		end
    		local Key = State and "Active" or "Inactive"
    		for i, v in FallbackLook do
    			local Target = self.Instance.Button:FindFirstChild(i)
    			if Target then
    				TweenService:Create(Target, FallbackTween, v[Key]):Play()
    			end
    		end
    	end
    	MenuData = {
    		["SidebarMenus"] = {},
    		["SidebarButtons"] = {},
    		["PendingSidebarMenus"] = {},
    		["TogglingMenus"] = nil,
    		["MenusHidden"] = false,
    		["onTransitionState"] = FallbackSignal.new(),
    		["onMenuSwitched"] = FallbackSignal.new(),
    		["CashDisplay"] = MainUI:FindFirstChild("CashDisplay", true),
    		["Sidebar"] = SideBar
    	}
    	MenuData.__index = MenuData
    	local function LoadFallbackButton(Name, MenuTable)
    		local Stored = MenuData.SidebarButtons[Name]
    		if not Stored then
    			MenuData.PendingSidebarMenus[Name] = MenuTable
    			return false
    		end
    		Stored.onClick:Connect(function()
    			MenuData.onMenuSwitched:Fire(Name)
    		end)
    		local suc, err = pcall(function()
    			Stored:LoadMenu(MenuTable)
    		end)
    		if not suc then
    			warn(`Failed to load Sidebar Menu '{Name}' | Button: {err}`)
    			return false
    		end
    		MenuTable.Button = Stored
    		MenuData.PendingSidebarMenus[Name] = nil
    		return true
    	end
    	local function CloseFallbackMenu(MenuEntry)
    		MenuEntry.Toggled:Fire(false)
    		local Blur = Lighting:FindFirstChild("ShopBlur")
    		if Blur then
    			TweenService:Create(Blur, FallbackTween, {["Size"] = 0}):Play()
    			Debris:AddItem(Blur, 0.25)
    		end
    		local Zoom = FOVMultipliers:FindFirstChild("ShopZoom")
    		if Zoom and Zoom:IsA("ValueBase") then
    			TweenService:Create(Zoom, FallbackTween, {["Value"] = 1}):Play()
    			Debris:AddItem(Zoom, 0.25)
    		end
    		if MenuEntry.MenuName == "Shop" or MenuEntry.MenuName == "UpdateLog" then
    			MenuEntry.Menu.Visible = false
    			MenuEntry.Menu:SetAttribute("Visible", false)
    		else
    		TweenService:Create(MenuEntry.Menu, FallbackTween, {["Size"] = UDim2.new(1, -20, 0, 0)}):Play()
    		task.delay(0.25, function()
    			MenuEntry.Menu.Visible = false
                MenuEntry.Menu:SetAttribute("Visible", false)
    		end)
    		end
    		if MenuEntry.Button and MenuEntry.MenuName ~= "Plus" then
    			MenuEntry.Button:SetAppearanceState(false)
    		end
    	end
    	local function OpenFallbackMenu(MenuEntry)
    		MenuEntry.Toggled:Fire(true)
    		MenuEntry.Menu.Visible = true
            MenuEntry.Menu:SetAttribute("Visible", true)
    		TweenService:Create(MenuEntry.Menu, FallbackTween, {["Size"] = UDim2.new(1, -20, 1, -20)}):Play()
    		if MenuEntry.Button and MenuEntry.MenuName ~= "Plus" then
    			MenuEntry.Button:SetAppearanceState(true)
    		end
    	end
    	function MenuData.ToggleMenu(selfdata, OnlyOpen)
    		local DataSideBar = selfdata._sidebar
    		if DataSideBar.TogglingMenus then
    			return
    		elseif DataSideBar.MenusHidden and selfdata.SidebarButton then
    			return
    		elseif OnlyOpen and selfdata.Menu.Visible then
    			return
    		end
    		DataSideBar.TogglingMenus = true
    		SidePlusButton.Parent.Interactable = false
            task.delay(0.35, function()
                SidePlusButton.Parent.Interactable = true
            end)
    		local VisibleUI = selfdata.Menu.Visible
    		PlaySound("select")
    		local SideBarMenu
    		for i, v in DataSideBar.SidebarMenus do
    			if v.Menu ~= selfdata.Menu or VisibleUI then
    				if v.Menu ~= selfdata.Menu and v.Menu.Visible then
    					SideBarMenu = v
    				end
    				if v.Menu.Visible then
    					CloseFallbackMenu(v)
    					SetButtonState(false)
    				end
    			end
    		end
    		task.delay(0.3 + (SideBarMenu and 0.125 or 0), function()
    			DataSideBar.TogglingMenus = nil
    		end)
    		if SideBarMenu then
    			task.wait(0.125)
    			if DataSideBar.MenusHidden then
    				DataSideBar.TogglingMenus = nil
    				return
    			end
    		end
    		if not VisibleUI then
    			OpenFallbackMenu(selfdata)
    			SetButtonState(true)
    		else
    			SetButtonState(false)
    		end
    	end
    	function MenuData.ToggleButtons(self, State)
    		MenuData.onTransitionState:Fire(State)
    		SetButtonState(false)
    		for i, v in MenuData.SidebarMenus do
    			CloseFallbackMenu(v)
    			if v.Button then
    				v.Button:SetAppearanceState(false)
    			end
    			task.delay(0.25, function()
    				v.Menu.Visible = false
                    v.Menu:SetAttribute("Visible", false)
    			end)
    		end
    	end
    	function MenuData.ToggleSidebarButtons(self, State)
    		MenuData.MenusHidden = not State
    		MenuData.Sidebar.Visible = State
    		if State then
    			return
    		end
    		self:ToggleButtons(State)
    	end
    	function MenuData.CreateSidebarMenu(self, MenuName, MenuScreen)
    		local Metaverse = setmetatable({}, MenuData)
    		Metaverse.Menu = MenuScreen:Clone()
    		Metaverse.Toggled = FallbackSignal.new()
    		Metaverse.Button = nil
    		Metaverse.MenuName = MenuName
    		Metaverse.Menu.Visible = false
    		Metaverse.Menu.Size = UDim2.fromScale()
    		Metaverse.Menu.Parent = MainUI
    		for i, v in Metaverse.Menu:QueryDescendants("ScrollingFrame") do
    			v:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    				v.ScrollBarThickness = v.AbsoluteSize.X / 44
    			end)
    		end
    		Metaverse._sidebar = self
    		Metaverse.SidebarButton = SideBar:FindFirstChild(MenuName, true)
    		MenuData.SidebarMenus[MenuName] = Metaverse
    		LoadFallbackButton(MenuName, Metaverse)
    		return Metaverse
    	end
    	for i, v in SideBar:GetChildren() do
    		for i, v2 in v:GetChildren() do
    			if v2:IsA("Frame") then
    				MenuData.SidebarButtons[v2.Name] = FallbackButton.new(v2, v.Name)
    				local Waiting = MenuData.PendingSidebarMenus[v2.Name]
    				if Waiting then
    					LoadFallbackButton(v2.Name, Waiting)
    				end
    			end
    		end
    	end
    end
    else
    MenuData = {
        ["SidebarMenus"] = {},
        ["Sidebars"] = {
            ["Sidebar"] = MainUI.Sidebar,
            ["Bottombar"] = MainUI.Sidebar:FindFirstChild("Bottombar") or nil
        }
    }
    MenuData.__index = MenuData
    function MenuData.CreateSidebarMenu(self, ButtonName, Menu, Bottom)
        local Data = setmetatable({}, MenuData)
        Data.Menu = Menu
        Data.Menu.Visible = false
        Data.Menu.Size = UDim2.fromScale()
        Data.Menu.Parent = MainUI
        Data.SidebarButton = Buttons:FindFirstChild(ButtonName)
        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Parent = Data.Menu
        Data.Toggled = BindableEvent.Event
        Data.__toggleEvent = BindableEvent
        for i,v in pairs(Data.Menu:QueryDescendants("ScrollingFrame")) do
            v:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                v.ScrollBarThickness = v.AbsoluteSize.X / 44
            end)
        end
        self.SidebarMenus[ButtonName] = Data
        return Data
    end
    function MenuData.ToggleMenu(UIData, p24)
        if MenuData.TogglingMenus then
            return
        elseif MenuData.MenusHidden and UIData.SidebarButton then
            return
        elseif not (p24 and UIData.Menu.Visible) then
            MenuData.TogglingMenus = true
            PlaySound("select")
            local Visible = UIData.Menu.Visible
            SidePlusButton.Parent.Interactable = false
            task.delay(0.35, function()
                SidePlusButton.Parent.Interactable = true
            end)
            for i,Menu in pairs(MenuData.SidebarMenus) do
                if Menu.Menu ~= UIData.Menu or Visible then
                    if Menu.Menu.Visible then
                        Menu.__toggleEvent:Fire(false)
                        
                        TweenService:Create(Menu.Menu, BaseTweenInfo, {["Size"] = UDim2.new(1, -20, 0, 0)}):Play()
                        if Menu.SidebarButton then
                            if Menu.SidebarButton:FindFirstChild("Inverted") then
                                TweenService:Create(Menu.SidebarButton.Inverted, BaseTweenInfo, {["ImageTransparency"] = 1}):Play()
                            end
                            if Menu.SidebarButton:FindFirstChild("InvertedIcon") then
                                TweenService:Create(Menu.SidebarButton.InvertedIcon, BaseTweenInfo, {["ImageTransparency"] = 1}):Play()
                            end
                            if Menu.SidebarButton.PulloutHolder.PulloutFrame:FindFirstChild("Inverted") then
                                TweenService:Create(Menu.SidebarButton.PulloutHolder.PulloutFrame.Inverted, BaseTweenInfo, {["ImageTransparency"] = 1}):Play()
                            end
                            if Menu.SidebarButton.PulloutHolder.PulloutFrame:FindFirstChild("Title") then
                                TweenService:Create(Menu.SidebarButton.PulloutHolder.PulloutFrame.Title, BaseTweenInfo, {
                                    ["TextColor3"] = Menu.Menu.Name == "PlusScreen" and Color3.fromRGB(0, 170, 127) or Color3.new(1,1,1)
                                }):Play()
                            end
                        end
                        task.delay(0.25, function()
                            Menu.Menu:SetAttribute("Visible", false)
                            Menu.Menu.Visible = false
                        end)
                    end
                end
            end
            task.delay(0.3, function()
                MenuData.TogglingMenus = nil
            end)
            if MenuData.MenusHidden then
                return
            end
            if not Visible then
                UIData.__toggleEvent:Fire(true)
                UIData.Menu:SetAttribute("Visible", true)
                UIData.Menu.Visible = true
                TweenService:Create(UIData.Menu, BaseTweenInfo, {["Size"] = UDim2.new(1, -20, 1, -20)}):Play()
                if UIData.SidebarButton then
                    if UIData.SidebarButton:FindFirstChild("Inverted") then
                        TweenService:Create(UIData.SidebarButton.Inverted, BaseTweenInfo, {["ImageTransparency"] = 0}):Play()
                    end
                    if UIData.SidebarButton:FindFirstChild("InvertedIcon") then
                        TweenService:Create(UIData.SidebarButton.InvertedIcon, BaseTweenInfo, {["ImageTransparency"] = 0}):Play()
                    end
                    if UIData.SidebarButton.PulloutHolder.PulloutFrame:FindFirstChild("Inverted") then
                        TweenService:Create(UIData.SidebarButton.PulloutHolder.PulloutFrame.Inverted, BaseTweenInfo, {["ImageTransparency"] = 0}):Play()
                    end
                    if UIData.SidebarButton.PulloutHolder.PulloutFrame:FindFirstChild("Title") then
                        TweenService:Create(UIData.SidebarButton.PulloutHolder.PulloutFrame.Title, BaseTweenInfo, {["TextColor3"] = Color3.new()}):Play()
                    end
                end
            end
        end
    end
end
ModulesOptions = {
    ["Textbox"] = [=[
        local u1 = {}
        u1.__index = u1
        local PlaySound = ({...})[1]
        function u1.CreateSettingUI(_, u2, p3, u4)
            if not u2 then
                u2 = Instance.new("StringValue")
                u2.Name = "SettingValue"
            end
            local v6 = u1
            local u7 = setmetatable({
                ["SettingValue"] = u2
            }, v6)
            u7.Value = u2.Value
            u7.Instance = p3 or game:GetService("ReplicatedStorage").Systems.Player.UI.Menus.Settings.Templates.Textbox.Textbox:Clone()
            u7.Instance.TextboxBackground.Textbox.Focused:Connect(function()
                PlaySound("click")
            end)
            u7.Instance.TextboxBackground.Textbox.FocusLost:Connect(function()
                if u2.Name == "SettingValue" or u2.Name == "Value" then
                    u7.Value = u7.Instance.TextboxBackground.Textbox.Text
                    u7:OnUpdate()
                    if u4 then
                        u4(u7.Value)
                    end
                else
                    u2.Value = u7.Instance.TextboxBackground.Textbox.Text
                end
                PlaySound("click")
            end)
            return u7
        end
        function u1.OnUpdate(p8)
            p8.Instance.TextboxBackground.Textbox.Text = p8.Value or ""
        end
        return u1
    ]=],
    ["String"] = [=[
        local u1 = {}
        u1.__index = u1
        local u2 = 200
        local PlaySound = ({...})[1]
        function u1.CreateSettingUI(_, u3, p4, u5)
            if not u3 then
                u3 = Instance.new("StringValue")
                u3.Name = "SettingValue"
            end
            local v7 = u1
            local u8 = setmetatable({
                ["SettingValue"] = u3
            }, v7)
            u8.Value = u3.Value
            u8.Instance = p4 or game:GetService("ReplicatedStorage").Systems.Player.UI.Menus.Settings.Templates.String.Dropdown:Clone()
            u8.DropdownVisible = false
            local UIListLayout = u8.Instance.DropdownFrame.Options:FindFirstChildOfClass("UIListLayout") or Instance.new("UIListLayout")
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            UIListLayout.Parent = u8.Instance.DropdownFrame.Options
            u8.Instance.DropdownFrame.MouseButton1Click:Connect(function()
                PlaySound("click")
                local MainZIndex = u8.Instance.LayoutOrder
                u8.DropdownVisible = not u8.DropdownVisible
                u8.Instance.DropdownFrame.DropdownArrow.Rotation = u8.DropdownVisible and 180 or 0
                u8.Instance.DropdownFrame.Options.Visible = u8.DropdownVisible
                u8.Instance.ZIndex = 50000 - (MainZIndex * 2) 
                for i, v9 in pairs(u8.Instance.DropdownFrame.Options:GetChildren()) do
                    if v9:IsA("GuiObject") then
                        v9:Destroy()
                    end
                end
                local function Update()
                    local v10 = u3:GetAttribute("Options")
                    if v10 then
                        v10 = string.split(u3:GetAttribute("Options"), "|")
                    end
                    for i, v9 in pairs(u8.Instance.DropdownFrame.Options:GetChildren()) do
                        if v9:IsA("GuiObject") then
                            v9:Destroy()
                        end
                    end
                    for v11, u12 in pairs(v10 or {}) do
                        local v13 = game:GetService("ReplicatedStorage").Systems.Player.UI.Menus.Settings.Templates.String.DropdownOption:Clone()
                        v13.Name = u12
                        v13.LayoutOrder = v11
                        v13.Title.Text = (ThaiOptionLabels or {})[v13.Name] or v13.Name
                        v13.Parent = u8.Instance.DropdownFrame.Options
                        v13.MouseButton1Click:Connect(function()
                            if u3.Name == "SettingValue" or u3.Name == "Value" then
                                u8.Value = u12
                                u8:OnUpdate()
                                if u5 then
                                    u5(u8.Value)
                                end
                            else
                                u3.Value = u12
                            end
                            PlaySound("switch0".. tostring(math.random(1,4)))
                        end)
                    end
                end
                Update()
                u3:GetAttributeChangedSignal("Options"):Connect(Update)
            end)
            return u8
        end
        function u1.OnUpdate(p14)
            p14.Instance.DropdownFrame.ChosenValue.Title.Text = (ThaiOptionLabels or {})[p14.Value] or p14.Value
            p14.Instance.DropdownFrame.Options.Visible = false
            p14.Instance.DropdownFrame.DropdownArrow.Rotation = 0
            p14.DropdownVisible = false
        end
        return u1
    ]=],
    ["Number"] = [=[
        local u1 = {}
        u1.__index = u1
        local PlaySound = ({...})[1]
        function u1.CreateSettingUI(_, u2, p3, u4)
            if not u2 then
                u2 = Instance.new("NumberValue")
                u2.Name = "SettingValue"
            end
            local v6 = u1
            local u7 = setmetatable({
                ["SettingValue"] = u2
            }, v6)
            u7.Instance = p3 or game:GetService("ReplicatedStorage").Systems.Player.UI.Menus.Settings.Templates.Number.Slider:Clone()
            u7.Value = u2.Value
            local u8 = u7.Instance.DragBar
            local u9 = u8.Dragger
            local u10 = game.Players.LocalPlayer:GetMouse()
            local u11 = u2:GetAttribute("MinValue")
            u2:GetAttributeChangedSignal("MinValue"):Connect(function()
                u11 = u2:GetAttribute("MinValue")
            end)
            local u12 = u2:GetAttribute("MaxValue")
            u2:GetAttributeChangedSignal("MaxValue"):Connect(function()
                u12 = u2:GetAttribute("MaxValue")
            end)
            local u13 = u2:GetAttribute("Step")
            u2:GetAttributeChangedSignal("Step"):Connect(function()
                u13 = u2:GetAttribute("Step")
            end)
            u7.__displayValue = Instance.new("NumberValue")
            u7.__displayValue.Name = "__displayValue"
            u7.__displayValue.Value = u2.Value
            u7.__displayValue.Parent = u7.Instance
            u7.__displayValue:GetPropertyChangedSignal("Value"):Connect(function()
                local v14 = u9.Title
                local v15 = u7.__displayValue.Value
                local v16 = tonumber(string.format("%.10g", math.floor((v15/u13) + 0.5) * u13))
                v14.Text = v16
            end)
            local v17 = u9.Title
            local v18 = u7.__displayValue.Value
            local v19 = tonumber(string.format("%.10g", math.floor((v18/u13) + 0.5) * u13))
            v17.Text = tostring(v19)
            u9.MouseButton1Down:Connect(function()
                u7.Dragging = true
                PlaySound("switch0" .. tostring(math.random(1, 4)))
                while task.wait() and u7.Dragging do
                    local v20 = u10.X
                    local v21 = u8.AbsoluteSize.X
                    local v22 = (v20 - u8.AbsolutePosition.X) / v21
                    local v23 = u11
                    local v24 = u12
                    local v25 = v23 + (v24 - v23) * v22
                    local v26 = math.clamp(v25, v23, v24)
                    local RoundedNumber = tonumber(string.format("%.10g", math.floor((v26/u13) + 0.5) * u13))
                    local v27 = u13
                    if v27 ~= 0 or not v26 then
                        local v28 = (v26 + v27 / 2) / v27
                        v26 = math.floor(v28) * v27
                    end
                    if u7.Value ~= RoundedNumber then
                        PlaySound("tick0"..tostring(math.random(1,3)), {
                            ["Volume"] = 0.025
                        })
                        u7.Value = RoundedNumber
                        u7:OnUpdate()
                    end
                end
            end)
            game.UserInputService.InputEnded:Connect(function(p29)
                if u7.Dragging then
                    if p29.UserInputType == Enum.UserInputType.MouseButton1 or (p29.UserInputType == Enum.UserInputType.Touch or p29.UserInputType == Enum.UserInputType.Gamepad1 and p29.KeyCode == Enum.KeyCode.ButtonR2) then
                        u7.Dragging = false
                        PlaySound("switch0".. tostring(math.random(1,4)))
                        if u2.Name ~= "SettingValue" and u2.Name ~= "Value" then
                            u2.Value = u7.Value
                        end
                        u7:OnUpdate()
                        if u4 then
                            u4(u7.Value)
                        end
                    end
                end
            end)
            return u7
        end
        function u1.OnUpdate(p30)
            local v31 = p30.SettingValue:GetAttribute("MinValue")
            local v32 = p30.SettingValue:GetAttribute("MaxValue")
            local v33 = (p30.Value - v31) / (v32 - v31)
            local v34 = math.clamp(v33, 0, 1)
            local v35 = p30.Instance.DragBar.Dragger
            local v36 = math.clamp(v34, 0, 1)
            game.TweenService:Create(v35, TweenInfo.new(0.1), {
                ["Position"] = UDim2.fromScale(v36, 0.5)
            }):Play()
            game.TweenService:Create(p30.__displayValue, TweenInfo.new(0.1), {
                ["Value"] = p30.Value
            }):Play()
        end
        return u1
    ]=],
    ["Keybind"] = [=[
        local u1 = {}
        u1.__index = u1
        local PlaySound = ({...})[1]
        function u1.CreateSettingUI(_, u2, p3)
            if not u2 then
                u2 = Instance.new("StringValue")
                u2.Name = "SettingValue"
            end
            local v6 = u1
            local u7 = setmetatable({
                ["SettingValue"] = u2
            }, v6)
            u7.Instance = p3 or game:GetService("ReplicatedStorage").Systems.Player.UI.Menus.Settings.Templates.Keybind.KeybindFrame:Clone()
            u7.IsKeybind = true
            local u8 = {
                "None",
                "Unknown",
                "MouseMovement",
                "Focus",
                "Accelerometer",
                "TextInput"
            }
            u7.Instance.KeybindButton.MouseButton1Click:Connect(function()
                PlaySound("click")
                if u1.__currentConnection then
                    return
                elseif not u7.__debounce then
                    u7.__debounce = true
                    task.delay(0.25, function()
                        u7.__debounce = nil
                    end)
                    task.wait(0.05)
                    u7.Instance.KeybindButton.CurrentBind.Title.Text = "..."
                    u1.__currentConnection = game.UserInputService.InputEnded:Connect(function(p9)
                        if u1.__currentConnection then
                            local v10 = p9.KeyCode == Enum.KeyCode.Unknown and p9.UserInputType.Name or p9.KeyCode.Name
                            if table.find(u8, v10) or p9.KeyCode == Enum.KeyCode.Unknown and u2:GetAttribute("KeycodeOnly") then
                                PlaySound("error")
                                return
                            end
                            local v11 = require(game.ReplicatedStorage.Initializer)
                            for v12, v13 in pairs(v11.PlayerSettings) do
                                if v13.IsKeybind and (v13.Value == v10 and v12 ~= u2.Name) then
                                    PlaySound("error")
                                    return
                                end
                            end
                            u2.Value = v10
                            PlaySound("switch0".. tostring(math.random(1,4)))
                            if u1.__currentConnection then
                                u1.__currentConnection:Disconnect()
                                u1.__currentConnection = nil
                            end
                            u7.Instance.KeybindButton.CurrentBind.Title.Text = v10
                        end
                    end)
                end
            end)
            local function v15()
                local v14 = "PC"
                if v14 == "Console" and u2.Name:find("~Console") then
                    u7.Instance.Visible = true
                    return
                elseif v14 == "PC" and not u2.Name:find("~Console") then
                    u7.Instance.Visible = true
                else
                    u7.Instance.Visible = false
                end
            end
            v15()
            return u7
        end
        function u1.OnUpdate(p16)
            p16.Instance.KeybindButton.CurrentBind.Title.Text = p16.Value
        end
        return u1
    ]=],
    ["Bool"] = [=[
        local u1 = {}
        u1.__index = u1
        local PlaySound = ({...})[1]
        function u1.CreateSettingUI(_, u2, p3)
            if not u2 then
                u2 = Instance.new("BoolValue")
                u2.Name = "SettingValue"
            end
            local v4 = u1
            local u5 = setmetatable({
                ["SettingValue"] = u2
            }, v4)
            u5.isDebounce = false
            u5.Instance = p3 or game:GetService("ReplicatedStorage").Systems.Player.UI.Menus.Settings.Templates.Bool.Checkbox:Clone()
            u5.Instance.CheckboxButton.MouseButton1Click:Connect(function()
                if not u5.isDebounce then
                    u5.isDebounce = true
                    task.delay(0.25, function()
                        u5.isDebounce = false
                    end)
                    PlaySound("switch0".. tostring(math.random(1,4)))
                    u2.Value = not u2.Value
                end
            end)
            return u5
        end
        function u1.OnUpdate(p6)
            p6.Value = p6.SettingValue.Value
            p6.Instance.CheckboxButton.Checked.Visible = p6.Value
        end
        return u1
    ]=]
}

local SettingsData
local Contents
local Templates
local CategoryList
local CategoryTemplate
local SidebarFrame
local MenuRoot
local RowsFolder
local RowEntries = {}
local SectionEntries = {}
local RaisedRow = nil
local HoverHooked = setmetatable({}, {__mode = "k"})
local Sections = {}
local SearchQuery = ""
local CurrentTab
local ScrollTween
local SavedCanvasPosition = Vector2.zero
local TopCategoryQueued = false

local TabTweenInfo = TweenInfo.new(0.2)
local SlideTweenInfoIn = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local SlideTweenInfoOut = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local FadeProps = {
    Frame = {"BackgroundTransparency"},
    TextLabel = {"BackgroundTransparency", "TextTransparency", "TextStrokeTransparency"},
    TextButton = {"BackgroundTransparency", "TextTransparency", "TextStrokeTransparency"},
    TextBox = {"BackgroundTransparency", "TextTransparency", "TextStrokeTransparency"},
    ImageLabel = {"BackgroundTransparency", "ImageTransparency"},
    ImageButton = {"BackgroundTransparency", "ImageTransparency"},
    ScrollingFrame = {"BackgroundTransparency", "ScrollBarImageTransparency"},
    UIStroke = {"Transparency"},
    UIShadow = {"Transparency"},
}

local function PaintTab(Button, Enabled, Force)
    if not Force and Button:GetAttribute("PaintedOn") == Enabled then
        return
    end
    Button:SetAttribute("PaintedOn", Enabled)
    TweenService:Create(Button, TabTweenInfo, {
        BackgroundColor3 = Enabled and Color3.fromRGB(55, 255, 176) or Color3.new(0, 0, 0),
        BackgroundTransparency = Enabled and 0 or 0.4
    }):Play()
    Button.Size = UDim2.new(Enabled and 0.9635 or 0.914, 0, Button.Size.Y.Scale, Button.Size.Y.Offset)
    local Label = Button:FindFirstChild("Label")
    if Label then
        TweenService:Create(Label, TabTweenInfo, {TextColor3 = Enabled and Color3.new(0, 0, 0) or Color3.fromRGB(172, 255, 227)}):Play()
        local Stroke = Label:FindFirstChildOfClass("UIStroke")
        if Stroke then
            Stroke.Enabled = Enabled
        end
    end
    for i,Name in {"Icon", "Texture"} do
        local Image = Button:FindFirstChild(Name)
        if Image then
            TweenService:Create(Image, TabTweenInfo, {ImageColor3 = Enabled and Color3.new(0, 0, 0) or Color3.fromRGB(172, 255, 227)}):Play()
        end
    end
    local Background = Button:FindFirstChild("Background")
    if Background then
        local HasBanner = Button:GetAttribute("HasBanner") == true
        local Transparency = Enabled and 1 or 0
        TweenService:Create(Background, TabTweenInfo, {ImageTransparency = Transparency}):Play()
    end
    local Outline = Button:FindFirstChild("Outline")
    if Outline then
        Outline.Image = Enabled and "rbxassetid://121122384817797" or "rbxassetid://70431925290903"
        Outline.SliceCenter = Enabled and Rect.new(16, 16, 384, 64) or Rect.new(17, 17, 383, 67)
        Outline.SliceScale = Enabled and 0.733 or 0.698
    end
end

local function RepaintCategories(Force)
    if not (NewSettingsVersion and CategoryList and CurrentTab) then
        return
    end
    for i,v in CategoryList:GetChildren() do
        if v:IsA("TextButton") and v:GetAttribute("Tab") ~= nil then
            PaintTab(v, v:GetAttribute("Tab") == CurrentTab, Force)
        end
    end
end

local function SetMenuButtonState(Button, State)
    if typeof(Button) ~= "table" then
        return
    end
    local Instance = rawget(Button, "Instance")
    if Instance and Instance:FindFirstChild("Button") then
        pcall(function()
            Button:SetAppearanceState(State)
        end)
    end
end

local function CollectFades(RootInstance)
    local Fades = {}
    local function FindClip(Instance)
        local Parent = Instance
        while Parent and Parent ~= RootInstance do
            if Parent:IsA("GuiObject") and Parent.ClipsDescendants then
                return Parent
            end
            Parent = Parent.Parent
        end
        return nil
    end
    local function Collect(Instance)
        if Instance:IsA("GuiObject") and not Instance.Visible then
            return
        end
        local Properties = FadeProps[Instance.ClassName]
        if Properties then
            local Clip = FindClip(Instance)
            local Row = nil
            if Clip then
                local Ancestor = Instance
                while Ancestor and Ancestor.Parent ~= Clip do
                    Ancestor = Ancestor.Parent
                end
                Row = Ancestor
            end
            for i,Property in Properties do
                local Base = Instance[Property]
                if type(Base) == "number" and Base < 1 then
                    table.insert(Fades, {Instance = Instance, Property = Property, Base = Base, Clip = Clip, Row = Row})
                end
            end
        end
        for i,Child in Instance:GetChildren() do
            Collect(Child)
        end
    end
    Collect(RootInstance)
    return Fades
end

local function SlideMenu(Screen, Visible)
    local Frame = Screen and Screen:FindFirstChild("SettingsFrame", true) or Screen:FindFirstChild("PlusFrame")
    if not Frame or (not Visible and not Screen.Visible) then
        if Screen then
            Screen:SetAttribute("Visible", Visible)
            Screen.Visible = Visible
        end
        return
    end
    Screen.Size = UDim2.new(1, -20, 1, -20)
    Screen:SetAttribute("Visible", true)
    Screen.Visible = true
    task.defer(RepaintCategories, true)
    if not Visible then
        local function OnScreen(Fade)
            local Clip = Fade.Clip
            if not Clip then
                return true
            end
            local Row = Fade.Row
            if not Row or not Row.Visible or Row.AbsoluteSize.Y <= 0 then
                return false
            end
            local Top = Clip.AbsolutePosition
            local Bottom = Top + Clip.AbsoluteSize
            local RowTop = Row.AbsolutePosition
            return RowTop.Y + Row.AbsoluteSize.Y >= Top.Y and RowTop.Y <= Bottom.Y
        end
        local Active = {}
        for i,v in CollectFades(Frame) do
            if OnScreen(v) then
                Active[#Active + 1] = v
            end
        end
        local function Apply(Alpha)
            for i,v in Active do
                v.Instance[v.Property] = 1 - (1 - v.Base) * Alpha
            end
        end
        local Proxy = Instance.new("NumberValue")
        Proxy.Value = 1
        local Connection = Proxy:GetPropertyChangedSignal("Value"):Connect(function()
            Apply(Proxy.Value)
        end)
        local Tween = TweenService:Create(Proxy, SlideTweenInfoOut, {Value = 0.001})
        Tween.Completed:Connect(function()
            Connection:Disconnect()
            Proxy:Destroy()
            for i,v in Active do
                v.Instance[v.Property] = v.Base
            end
            task.defer(RepaintCategories, true)
            Screen:SetAttribute("Visible", false)
            Screen.Visible = false
            Screen.Position = UDim2.fromScale(0.5, 0.8)
        end)
        Tween:Play()
    end
    Screen.Position = UDim2.fromScale(0.5, Visible and 0.8 or 0.5)
    TweenService:Create(Screen, Visible and SlideTweenInfoIn or SlideTweenInfoOut, {Position = UDim2.fromScale(0.5, Visible and 0.5 or 0.8)}):Play()
end

local function ToggleMenuVisual(Menu, Visible)
    if not Menu then
        return
    end
    if Menu:FindFirstChild("SettingsFrame",true) or Menu:FindFirstChild("PlusFrame",true) then
        SlideMenu(Menu, Visible)
        return
    end
    if Visible then
        Menu:SetAttribute("Visible", true)
        Menu.Visible = true
        TweenService:Create(Menu, BaseTweenInfo, {Size = UDim2.new(1, -20, 1, -20)}):Play()
    else
        TweenService:Create(Menu, BaseTweenInfo, {Size = UDim2.new(1, -20, 0, 0)}):Play()
        task.delay(0.25, function()
            if Menu then
                Menu:SetAttribute("Visible", false)
                Menu.Visible = false
            end
        end)
    end
end

local function ClosePlusMenuVisual()
    if not PlusMenu then
        return
    end
    if NewSettingsVersion then
        ToggleMenuVisual(PlusMenu, false)
        return
    end
    TweenService:Create(PlusMenu, BaseTweenInfo, {["Size"] = UDim2.new(1, -20, 0, 0)}):Play()
    task.delay(0.25, function()
        if PlusMenu then
            PlusMenu.Visible = false
            PlusMenu:SetAttribute("Visible", false)
        end
    end)
end

local function FitTabs(Sidebar, List, Items, Minimum)
    if not (Sidebar and List) then
        return
    end
    local Height = Sidebar.AbsoluteSize.Y
    if Height <= 0 then
        return
    end
    local Count = 0
    for i,v in Items do
        if v.Visible then
            Count += 1
        end
    end
    local Scale = math.clamp(List.AbsoluteWindowSize.Y / math.max(Count * (Height * 0.0972), 1), Minimum or 0.7, 1)
    for i,v in Items do
        v.Size = UDim2.new(v.Size.X.Scale, 0, 0, math.floor(Height * 0.0815 * Scale))
    end
    local Layout = List:FindFirstChildOfClass("UIListLayout")
    if Layout then
        Layout.Padding = UDim.new(0, math.floor(Height * 0.0157 * Scale))
    end
end

local function UIScaleOf(GuiObject)
    local Scale = 1
    while GuiObject and not GuiObject:IsA("LayerCollector") do
        local UIScaleInstance = GuiObject:FindFirstChildOfClass("UIScale")
        if UIScaleInstance and UIScaleInstance.Name ~= "HoverScale" then
            Scale *= UIScaleInstance.Scale
        end
        GuiObject = GuiObject.Parent
    end
    return Scale > 0 and Scale or 1
end

local HoverTween = TweenInfo.new(0.25)

local function HoverSounds(GuiObject)
    if not GuiObject or not GuiObject:IsA("GuiObject") or HoverHooked[GuiObject] then
        return
    end
    HoverHooked[GuiObject] = true
    local HoverScale = Instance.new("UIScale")
    HoverScale.Name = "HoverScale"
    HoverScale.Parent = GuiObject
    local function Grow()
        TweenService:Create(HoverScale, HoverTween, {Scale = tonumber(GuiObject:GetAttribute("HoverGrow")) or 1.05}):Play()
        PlaySound("hover")
    end
    local function Shrink()
        TweenService:Create(HoverScale, HoverTween, {Scale = 1}):Play()
        PlaySound("hoverEnd")
    end
    GuiObject.MouseEnter:Connect(Grow)
    GuiObject.MouseLeave:Connect(Shrink)
    pcall(function()
        GuiObject.SelectionGained:Connect(Grow)
        GuiObject.SelectionLost:Connect(Shrink)
    end)
end

local function SwitchSound()
    PlaySound("switch0".. tostring(math.random(1, 4)))
end

local function TickSound()
    PlaySound("tick0".. tostring(math.random(1, 3)), {Volume = 0.025})
end

local function BaseHeight(Width)
    return math.floor(Width / 11.506)
end

local function PlaceChanged(Setting)
    local Parts = Setting.Parts
    local Holder = Parts.Holder
    local Changed = Parts.Changed
    local Offset = math.floor(Holder.Size.Y.Offset * 0.18)
    local HeaderWidth = math.floor(Parts.Header.TextBounds.X / UIScaleOf(Parts.Header))
    local IsChanged = Setting.DefaultValue ~= nil and Setting.Value ~= Setting.DefaultValue
    Changed.Position = UDim2.new(0, HeaderWidth + Offset, Changed.Position.Y.Scale, Changed.Position.Y.Offset)
    Changed.Visible = IsChanged
    Parts.Reset.Visible = IsChanged or Setting.DefaultValue == nil
end

local function FitRow(Setting, Width)
    local Base = BaseHeight(Width)
    if Base <= 0 then
        return
    end
    local Row = Setting.Instance
    local Parts = Setting.Parts
    Row.Size = UDim2.new(1, 0, 0, Base)
    Row.AutomaticSize = Enum.AutomaticSize.Y
    Parts.Holder.Size = UDim2.new(1, 0, 0, Base)
    Parts.Holder.AutomaticSize = Enum.AutomaticSize.Y
    local Padding = Parts.Holder:FindFirstChildOfClass("UIPadding")
    if Padding then
        Padding.PaddingBottom = UDim.new(0, math.floor(Base * 0.3))
    end
    for GuiObject, Scale in Setting.Scales do
        GuiObject.Position = UDim2.new(GuiObject.Position.X.Scale, GuiObject.Position.X.Offset, 0, math.floor(Base * Scale.Pos))
        GuiObject.Size = UDim2.new(GuiObject.Size.X.Scale, GuiObject.Size.X.Offset, 0, math.floor(Base * Scale.Size))
    end
    local Description = Parts.Description
    Description.Position = UDim2.new(Description.Position.X.Scale, Description.Position.X.Offset, 0, math.floor(Base * 0.665))
    Description.Size = UDim2.new(Description.Size.X.Scale, Description.Size.X.Offset, 0, 0)
    Description.TextSize = math.max(10, math.floor(Base * 0.3))
    PlaceChanged(Setting)
end

local function ContentWidth()
    if not Contents then
        return 0
    end
    local Width = Contents.AbsoluteWindowSize.X / UIScaleOf(Contents)
    local Padding = Contents:FindFirstChildOfClass("UIPadding")
    if Padding then
        Width = Width * (1 - Padding.PaddingLeft.Scale - Padding.PaddingRight.Scale) - Padding.PaddingLeft.Offset - Padding.PaddingRight.Offset
    end
    return Width
end

local LastFitWidth = 0

local function FitAllRows()
    if not (NewSettingsVersion and Contents) then
        return
    end
    local Width = ContentWidth()
    if Width <= 0 then
        return
    end
    if math.abs(Width - LastFitWidth) < 0.5 then
        return
    end
    LastFitWidth = Width
    for i,Setting in RowEntries do
        if Setting.Instance and Setting.Instance.Parent then
            FitRow(Setting, Width)
        end
    end
    for i,Section in SectionEntries do
        if Section.Row and Section.Row.Parent then
            Section.Row.Size = UDim2.new(1, 0, 0, math.floor(BaseHeight(Width) * (Section.Height or 1.3)))
        end
    end
end

local FitToken = 0

local function QueueFit()
    FitToken += 1
    local Token = FitToken
    task.delay(0.08, function()
        if Token == FitToken then
            FitAllRows()
        end
    end)
end

local function NewRowBase(Row, SettingValue, DefaultValue)
    local Holder = Row.HolderFrame
    local Parts = {
        Holder = Holder,
        Header = Holder.HeaderLabel,
        Description = Holder.DescriptionLabel,
        Changed = Holder.ChangedFrame,
        Reset = Holder.ControlsFrame.ResetButton,
        Controls = Holder.ControlsFrame,
    }
    local Scales = {}
    for i,GuiObject in Holder:GetChildren() do
        if GuiObject:IsA("GuiObject") and GuiObject ~= Parts.Description then
            Scales[GuiObject] = {Pos = GuiObject.Position.Y.Scale, Size = GuiObject.Size.Y.Scale}
        end
    end
    local Updated = Instance.new("BindableEvent")
    local Setting = {
        SettingValue = SettingValue,
        Value = SettingValue.Value,
        Instance = Row,
        Parts = Parts,
        Scales = Scales,
        DefaultValue = DefaultValue,
        Updated = Updated.Event,
        OnUpdate = function() end,
    }
    Parts.Header.RichText = true
    Parts.Header.Text = SettingValue:GetAttribute("DisplayTitle") or SettingValue.Name
    local HeaderStroke = Parts.Header:FindFirstChildOfClass("UIStroke")
    if HeaderStroke then
        HeaderStroke.Enabled = false
        HeaderStroke.Transparency = 1
    end
    Parts.Header.TextStrokeTransparency = 1
    Parts.Description.RichText = true
    Parts.Description.Text = SettingValue:GetAttribute("DisplayDescription") or ""
    Parts.Header:GetPropertyChangedSignal("TextBounds"):Connect(function()
        PlaceChanged(Setting)
    end)
    SettingValue:GetPropertyChangedSignal("Value"):Connect(function()
        Setting.Value = SettingValue.Value
        PlaceChanged(Setting)
    end)
    table.insert(RowEntries, Setting)
    return Setting
end

local function CreateBoolRow(SettingValue, DefaultValue)
    local Row = RowsFolder.Bool.Row:Clone()
    local Toggle = Row.HolderFrame.ControlsFrame.ToggleButton
    local Setting = NewRowBase(Row, SettingValue, DefaultValue)
    local Flag = false
    Toggle.MouseButton1Click:Connect(function()
        if Flag then
            return
        end
        Flag = true
        task.delay(0.25, function()
            Flag = false
        end)
        SwitchSound()
        SettingValue.Value = not SettingValue.Value
    end)
    HoverSounds(Toggle)
    function Setting.OnUpdate()
        local Enabled = Setting.Value == true
        Toggle.EnabledIcon.Visible = Enabled
        Toggle.BackgroundColor3 = Enabled and Color3.fromRGB(0,255,191) or Color3.new(0, 0, 0)
        Toggle.BackgroundTransparency = Enabled and 0 or 0.4
        Toggle.Outline.Image = Enabled and "" or "rbxassetid://120267660258813"
        Toggle.Texture.ImageColor3 = Enabled and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(48, 48, 48)
    end
    return Setting
end

local function CreateNumberRow(SettingValue, DefaultValue)
    local Row = RowsFolder.Number.Row:Clone()
    local Holder = Row.HolderFrame
    local SliderFrame = Holder.ControlsFrame.SliderFrame
    local SliderButton = SliderFrame.SliderButton
    local Gradient = SliderFrame.SliderFill:FindFirstChildOfClass("UIGradient")
    local TextBox = Holder.ControlsFrame.InputFrame.TextBox
    local Setting = NewRowBase(Row, SettingValue, DefaultValue)
    local Min = tonumber(SettingValue:GetAttribute("MinValue")) or 0
    local Max = tonumber(SettingValue:GetAttribute("MaxValue")) or 100
    local Step = tonumber(SettingValue:GetAttribute("Step")) or 0
    local Post = tostring(SettingValue:GetAttribute("PostDisplayTitle") or "")
    local Scale = SliderButton.Size.X.Scale
    local Dragging = false
    local TouchScrolling = nil
    local function Snap(Value)
        if Step <= 0 then
            return Value
        end
        local Snapped = math.round(Value / Step) * Step
        return tonumber(string.format("%.4f", Snapped)) or Snapped
    end
    local function Paint(Value)
        local Progress = (Min < Max and math.clamp((Value - Min) / (Max - Min), 0, 1) or 0) * (1 - Scale)
        SliderButton.Position = UDim2.new(Progress, 0, SliderButton.Position.Y.Scale, SliderButton.Position.Y.Offset)
        if Gradient then
            Gradient.Offset = Vector2.new(Progress + Scale / 2 - 0.5, 0)
        end
        if not TextBox:IsFocused() then
            TextBox.Text = string.format("%g", Value) .. Post
        end
    end
    local Pending
    local function Preview(Value, Commit)
        local Clamped = Snap(math.clamp(Value, Min, Max))
        if Commit then
            Pending = nil
            if Clamped ~= Setting.Value then
                SettingValue.Value = Clamped
                Paint(Clamped)
                TickSound()
            end
            return
        end
        if Clamped == (Pending or Setting.Value) then
            return
        end
        Pending = Clamped
        Paint(Clamped)
        TickSound()
    end
    local function FromScreen(X)
        local Width = math.max(1, SliderFrame.AbsoluteSize.X - SliderButton.AbsoluteSize.X)
        local Progress = (X - SliderFrame.AbsolutePosition.X - SliderButton.AbsoluteSize.X / 2) / Width
        return Min + (Max - Min) * math.clamp(Progress, 0, 1)
    end
    local function StopDrag()
        if not Dragging then
            return
        end
        Dragging = false
        if TouchScrolling then
            TouchScrolling.ScrollingEnabled = true
            TouchScrolling = nil
        end
        if Pending ~= nil then
            local Value = Pending
            Pending = nil
            if Value ~= Setting.Value then
                SettingValue.Value = Value
                Paint(Value)
            end
        end
        SwitchSound()
    end
    local function StartDrag(Input)
        if Dragging or (Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch) then
            return
        end
        Dragging = true
        if Input.UserInputType == Enum.UserInputType.Touch then
            TouchScrolling = Row:FindFirstAncestorOfClass("ScrollingFrame")
            if TouchScrolling then
                TouchScrolling.ScrollingEnabled = false
            end
        end
        SwitchSound()
        Preview(FromScreen(Input.Position.X))
        local ChangedConnection
        ChangedConnection = Input.Changed:Connect(function(Property)
            if not Dragging then
                ChangedConnection:Disconnect()
            elseif Input.UserInputState == Enum.UserInputState.End or Input.UserInputState == Enum.UserInputState.Cancel then
                ChangedConnection:Disconnect()
                StopDrag()
            elseif Property == "Position" then
                Preview(FromScreen(Input.Position.X))
            end
        end)
    end
    SliderFrame.InputBegan:Connect(StartDrag)
    SliderButton.InputBegan:Connect(StartDrag)
    UserInputService.InputChanged:Connect(function(Input)
        if not Dragging or (Input.UserInputType ~= Enum.UserInputType.MouseMovement and Input.UserInputType ~= Enum.UserInputType.Touch) then
            return
        end
        Preview(FromScreen(Input.Position.X))
    end)
    UserInputService.InputEnded:Connect(function(Input)
        if not Dragging or (Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch and Input.KeyCode ~= Enum.KeyCode.ButtonA) then
            return
        end
        StopDrag()
    end)
    TextBox.Focused:Connect(function()
        PlaySound("click")
        TextBox.Text = string.format("%g", Setting.Value)
    end)
    TextBox.FocusLost:Connect(function()
        local Value = tonumber((string.gsub(TextBox.Text, "[^%d%.%-]", "")))
        if Value then
            Preview(Value, true)
        else
            PlaySound("error")
        end
        Paint(Setting.Value)
    end)
    function Setting.OnUpdate()
        if not Dragging then
            Pending = nil
            Paint(Setting.Value)
        end
    end
    HoverSounds(Holder.ControlsFrame.ResetButton)
    return Setting
end

local OpenDropdown = nil
local RaisedRowZ = 1

local function CreateStringRow(SettingValue, DefaultValue)
    local Row = RowsFolder.String.Row:Clone()
    local Holder = Row.HolderFrame
    local DropdownHolder = Holder.ControlsFrame.DropdownHolderFrame
    local DropdownButton = DropdownHolder.DropdownButton
    local DropdownFrame = DropdownHolder.DropdownFrame
    local ScrollingFrame = DropdownFrame.ScrollingFrame
    local ListLayout = ScrollingFrame.UIListLayout
    ListLayout.HorizontalFlex = Enum.UIFlexAlignment.Fill
    local Setting = NewRowBase(Row, SettingValue, DefaultValue)
    local Options = {}
    local Count = 0
    local Close, Open

    local function PaintOptions()
        for Value, Option in Options do
            local Enabled = Value == Setting.Value
            Option.HolderFrame.BackgroundColor3 = Enabled and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
            Option.HolderFrame.BackgroundTransparency = Enabled and 0 or 1
            Option.HolderFrame.Label.TextColor3 = Enabled and Color3.new(0, 0, 0) or Color3.new(1, 1, 1)
            Option.HolderFrame.Label.UIStroke.Enabled = Enabled
        end
    end

    local function BuildOptions()
        for i,Option in Options do
            Option:Destroy()
        end
        table.clear(Options)
        Count = 0
        for Index, Value in string.split(tostring(SettingValue:GetAttribute("Options") or ""), "|") do
            if Value == "" or Options[Value] then
                continue
            end
            local Option = RowsFolder.String.Option:Clone()
            Option.Name = Value
            Option.LayoutOrder = Index
            Option.HolderFrame.Label.Text = (ThaiOptionLabels or {})[Value] or Value
            Option.Parent = ScrollingFrame
            Options[Value] = Option
            Count += 1
            Option.MouseButton1Click:Connect(function()
                Close()
                SwitchSound()
                if Value ~= Setting.Value then
                    Setting.Value = Value
                    SettingValue.Value = Value
                    Setting.OnUpdate()
                end
            end)
            HoverSounds(Option)
        end
        PaintOptions()
    end

    local function HoldHeight(Flag)
        for i,GuiObject in {Row, Holder} do
            if Flag then
                GuiObject.Size = UDim2.new(1, 0, 0, math.floor(GuiObject.AbsoluteSize.Y / UIScaleOf(GuiObject) + 0.5))
                GuiObject.AutomaticSize = Enum.AutomaticSize.None
            else
                GuiObject.AutomaticSize = Enum.AutomaticSize.Y
            end
        end
    end

    function Close()
        DropdownFrame.Visible = false
        HoldHeight(false)
        DropdownButton.DropdownIcon.Image = "rbxassetid://140024717669066"
        if RaisedRow == Row then
            Row.ZIndex = 1
            RaisedRowZ = 1
            RaisedRow = nil
        end
        if OpenDropdown == Close then
            OpenDropdown = nil
        end
        task.defer(FitAllRows)
    end

    function Open()
        BuildOptions()
        if Count == 0 then
            return
        end
        if OpenDropdown and OpenDropdown ~= Close then
            pcall(OpenDropdown)
        end
        OpenDropdown = Close
        local Scale = UIScaleOf(DropdownButton)
        local Height = math.floor(DropdownHolder.AbsoluteSize.Y / Scale)
        for i,Option in Options do
            Option.Size = UDim2.new(1, 0, 0, Height)
        end
        local Shown = math.min(Count, 4)
        local Padding = ScrollingFrame.UIListLayout.Padding
        local Extra = math.ceil((Shown * Height + (Shown - 1) * Padding.Offset) / (1 - (Shown - 1) * Padding.Scale) / ScrollingFrame.Size.Y.Scale) + 3
        Extra = math.min(Extra, 210)
        RaisedRowZ += 1
        RaisedRow = Row
        Row.ZIndex = RaisedRowZ
        HoldHeight(true)
        DropdownFrame.Size = UDim2.new(1, 0, 0, Extra)
        local List = Row:FindFirstAncestorOfClass("ScrollingFrame")
        local Up = (not List and math.huge or List.AbsolutePosition.Y + List.AbsoluteSize.Y - DropdownButton.AbsolutePosition.Y - DropdownButton.AbsoluteSize.Y) < (Extra + Height * 0.107) * Scale
        DropdownFrame.AnchorPoint = Vector2.new(0, Up and 1 or 0)
        DropdownFrame.Position = UDim2.new(0, 0, Up and -0.107 or 1.107, 0)
        DropdownFrame.Visible = true
        DropdownButton.DropdownIcon.Image = "rbxassetid://126212747425650"
        PaintOptions()
    end

    BuildOptions()

    DropdownButton.MouseButton1Click:Connect(function()
        PlaySound("click")
        if DropdownFrame.Visible then
            Close()
        else
            Open()
        end
    end)
    HoverSounds(DropdownButton)
    SettingValue:GetAttributeChangedSignal("Options"):Connect(function()
        if DropdownFrame.Visible then
            Open()
            if Count == 0 then
                Close()
            end
        else
            BuildOptions()
        end
    end)
    function Setting.OnUpdate()
        DropdownButton.Label.Text = (ThaiOptionLabels or {})[tostring(Setting.Value)] or tostring(Setting.Value)
        PaintOptions()
    end
    return Setting
end

local function CreateNewRow(SettingValue, DefaultValue)
    if not RowsFolder then
        return nil
    end
    if SettingValue.ClassName == "BoolValue" then
        return CreateBoolRow(SettingValue, DefaultValue)
    elseif SettingValue.ClassName == "NumberValue" then
        return CreateNumberRow(SettingValue, DefaultValue)
    elseif SettingValue.ClassName == "StringValue" then
        return CreateStringRow(SettingValue, DefaultValue)
    end
    return nil
end

local function UpdateSettingVisibility(SettingInstance)
    if not NewSettingsVersion or not SettingInstance:IsA("GuiObject") then
        return
    end
    if SettingInstance.Name == "EmptyState" then
        return
    end
    if SettingInstance:GetAttribute("Tab") == nil then
        SettingInstance.Visible = SearchQuery == ""
        return
    end
    local Match = true
    if SearchQuery ~= "" then
        local NameLabel = SettingInstance:FindFirstChild("SettingName", true) or SettingInstance:FindFirstChild("HeaderLabel", true)
        local DescLabel = SettingInstance:FindFirstChild("SettingDesc", true) or SettingInstance:FindFirstChild("DescriptionLabel", true)
        local Text = string.lower((NameLabel and NameLabel.Text or ""):gsub("<[^>]+>", "") .. " " .. (DescLabel and DescLabel.Text or ""):gsub("<[^>]+>", ""))
        Match = Text:find(SearchQuery, 1, true) ~= nil
    end
    SettingInstance.Visible = Match and SettingInstance:GetAttribute("RequirementMet") ~= false
end

local function RefreshVisibility()
    if not (NewSettingsVersion and Contents) then
        return
    end
    local AnyVisible = false
    for i,v in Contents:GetChildren() do
        if v:IsA("GuiObject") then
            UpdateSettingVisibility(v)
            if not AnyVisible and v:GetAttribute("Tab") ~= nil and v.Visible then
                AnyVisible = true
            end
        end
    end
    local EmptyState = Contents:FindFirstChild("EmptyState")
    if EmptyState then
        EmptyState.Visible = SearchQuery ~= "" and not AnyVisible
    end
end

local function SetHeader(Title, Icon, Description, Banner)
    if not NewSettingsVersion then
        return
    end
    local ContentFrame = MenuRoot and MenuRoot:FindFirstChild("ContentFrame", true)
    local Header = ContentFrame and ContentFrame:FindFirstChild("HeaderFrame")
    if not Header then
        return
    end
    local TextFrame = Header:FindFirstChild("TextFrame")
    local HeaderLabel = TextFrame and TextFrame:FindFirstChild("HeaderLabel")
    local DescriptionLabel = TextFrame and TextFrame:FindFirstChild("DescriptionLabel")
    local HeaderIcon = Header:FindFirstChild("Icon")
    local BannerImage = Header:FindFirstChild("BannerImage")
    local ArrowIcon = Header:FindFirstChild("ArrowIcon")
    if HeaderLabel then
        HeaderLabel.Text = Title
    end
    if DescriptionLabel then
        DescriptionLabel.Text = Description or ""
    end
    if ArrowIcon then
        ArrowIcon.Visible = type(Description) == "string" and Description ~= ""
    end
    if HeaderIcon then
        if type(Icon) == "string" and Icon ~= "" then
            HeaderIcon.Image = Icon
            HeaderIcon.Visible = true
        else
            HeaderIcon.Visible = false
        end
    end
    if BannerImage and type(Banner) == "string" and Banner ~= "" then
        BannerImage.Image = Banner
    end
end

local UpdateTopCategory

local function FocusCategory(TabName, SkipScroll)
    if not (NewSettingsVersion and Contents) then
        return
    end
    CurrentTab = TabName
    local Section = Sections[TabName]
    if Section and Section.Parent and not SkipScroll and Contents:IsA("ScrollingFrame") then
        local Target = Section.AbsolutePosition.Y - Contents.AbsolutePosition.Y + Contents.CanvasPosition.Y
        local Tween = TweenService:Create(Contents, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {["CanvasPosition"] = Vector2.new(0, math.max(Target, 0))})
        ScrollTween = Tween
        Tween.Completed:Connect(function()
            if ScrollTween == Tween then
                ScrollTween = nil
                task.defer(UpdateTopCategory)
            end
        end)
        Tween:Play()
    end
    local Folder = PlusFolderSettings and PlusFolderSettings:FindFirstChild(TabName)
    local Title = Folder and Folder:GetAttribute("DisplayTitle") or TabName
    local Description = Folder and Folder:GetAttribute("DisplayDescription")
    local Icon = Folder and Folder:GetAttribute("Icon")
    local Banner = Folder and Folder:GetAttribute("Banner")
    SetHeader((Title:gsub("<[^>]*>", "")), Icon, type(Description) == "string" and (Description:gsub("<[^>]*>", "")) or nil, Banner)
    if CategoryList then
        for i,v in CategoryList:GetChildren() do
            if v:IsA("TextButton") and v:GetAttribute("Tab") ~= nil then
                PaintTab(v, v:GetAttribute("Tab") == TabName)
            end
        end
    end
end

function UpdateTopCategory()
    if ScrollTween or not (NewSettingsVersion and Contents and CategoryList) or not (MenuRoot and MenuRoot.Visible) then
        return
    end
    local Top = Contents.AbsolutePosition.Y + 8
    local BestName, BestOrder
    local NearestName, NearestDistance
    for Name, Section in Sections do
        local Category = CategoryList:FindFirstChild(Name)
        if Category and Section.Parent and Section.Visible then
            local Offset = Section.AbsolutePosition.Y - Top
            if Offset <= 0 then
                local Order = Category.LayoutOrder
                if not BestName or Order > BestOrder then
                    BestName = Name
                    BestOrder = Order
                end
            elseif not NearestName or Offset < NearestDistance then
                NearestName = Name
                NearestDistance = Offset
            end
        end
    end
    if not BestName then
        BestName = NearestName
    end
    if BestName and BestName ~= CurrentTab then
        FocusCategory(BestName, true)
    end
end

local AutoSelectStopped = false

local function RefreshCategories()
    if not (NewSettingsVersion and SidebarFrame and CategoryList) then
        return
    end
    local Categories = {}
    for i,v in CategoryList:GetChildren() do
        if v:IsA("TextButton") and v:GetAttribute("Tab") ~= nil then
            table.insert(Categories, v)
        end
    end
    FitTabs(SidebarFrame, CategoryList, Categories, 1)
end

local function AutoSelectCategory()
    if AutoSelectStopped or SearchQuery ~= "" or not (CategoryList and Contents) then
        return
    end
    local Best
    for i,v in CategoryList:GetChildren() do
        if v:IsA("TextButton") and v:GetAttribute("Tab") ~= nil and (not Best or v.LayoutOrder < Best.LayoutOrder) then
            Best = v
        end
    end
    if Best then
        FocusCategory(Best:GetAttribute("Tab"), true)
    end
end

local function SetupSettingUI(SettingInstance, TabSectionFolder,TableFeature)
        local LayoutOrder = SettingInstance:GetAttribute("LayoutOrder")
        local DisplayTitle = SettingInstance:GetAttribute("DisplayTitle")
        if LayoutOrder and DisplayTitle then
            if SettingInstance:IsA("Folder") then
                local Seperator
                local IsNewSection = NewSettingsVersion and RowsFolder and RowsFolder:FindFirstChild("Section") ~= nil
                if IsNewSection then
                    Seperator = RowsFolder.Section:Clone()
                    local Header = Seperator.HolderFrame.HeaderLabel
                    local Divider = Seperator.HolderFrame.Divider
                    Header.RichText = true
                    Header.Text = DisplayTitle
                    Header.TextColor3 = Color3.new(1, 1, 1)
                    local function FitUnderline()
                        local Width = Seperator.HolderFrame.AbsoluteSize.X
                        if Width <= 0 then
                            return
                        end
                        local Scale = math.min(1, Header.TextBounds.X * 1.15 / Width)
                        Divider.Size = UDim2.new(Scale, 0, Divider.Size.Y.Scale, Divider.Size.Y.Offset)
                    end
                    Header:GetPropertyChangedSignal("TextBounds"):Connect(FitUnderline)
                    Seperator.HolderFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(FitUnderline)
                    task.defer(FitUnderline)
                    table.insert(SectionEntries, {Row = Seperator, Height = 1.3})
                else
                    Seperator = Templates.Seperator:Clone()
                    Seperator.Title.Text = DisplayTitle
                end
                Seperator.Name = SettingInstance.Name
                Seperator:SetAttribute("Section", true)
                Seperator.LayoutOrder = LayoutOrder * 100 + (TabSectionFolder and TabSectionFolder:GetAttribute("LayoutOrder") * 100 or 0)
                SettingInstance:GetAttributeChangedSignal("LayoutOrder"):Connect(function()
                    if SettingInstance.Name ~= "EnviromentFunctions" then
                        Seperator.LayoutOrder = SettingInstance:GetAttribute("LayoutOrder") * 100 + (TabSectionFolder and TabSectionFolder:GetAttribute("LayoutOrder") * 100 or 0)
                    end
                end)
                SettingInstance:GetAttributeChangedSignal("DisplayTitle"):Connect(function()
                    if SettingInstance.Name ~= "EnviromentFunctions" then
                        local Title = SettingInstance:GetAttribute("DisplayTitle")
                        if IsNewSection then
                            Seperator.HolderFrame.HeaderLabel.Text = Title
                        else
                            Seperator.Title.Text = Title
                        end
                    end
                end)
                Seperator.Parent = Contents
                Seperator.Visible = SearchQuery == ""
                Sections[SettingInstance.Name] = Seperator
                if NewSettingsVersion and SettingInstance:GetAttribute("SidebarShown") == true and CategoryTemplate and CategoryList then
                    local Category = CategoryTemplate:Clone()
                    local IconId = SettingInstance:GetAttribute("Icon")
                    Category.Name = SettingInstance.Name
                    Category:SetAttribute("Tab", SettingInstance.Name)
                    Category.LayoutOrder = LayoutOrder
                    Category.Label.Text = (DisplayTitle:gsub("<[^>]*>", ""))
                    Category.Outline.ImageColor3 = Color3.fromRGB(172, 255, 227)
                    local CategoryBackground = Category:FindFirstChild("Background")
                    local DefaultBackground = CategoryTemplate:FindFirstChild("Background")
                    local function ApplyBanner()
                        if not CategoryBackground then
                            return
                        end
                        local BannerId = SettingInstance:GetAttribute("Banner")
                        local HasBanner = type(BannerId) == "string" and BannerId ~= ""
                        Category:SetAttribute("HasBanner", HasBanner)
                        if HasBanner then
                            CategoryBackground.Image = BannerId
                            CategoryBackground.ScaleType = Enum.ScaleType.Crop
                        elseif DefaultBackground then
                            CategoryBackground.Image = DefaultBackground.Image
                            CategoryBackground.ScaleType = DefaultBackground.ScaleType
                        end
                        PaintTab(Category, CurrentTab == SettingInstance.Name)
                    end
                    ApplyBanner()
                    SettingInstance:GetAttributeChangedSignal("Banner"):Connect(ApplyBanner)
                    if type(IconId) == "string" and IconId ~= "" then
                        Category.Icon.Image = IconId
                        Category.Icon.Visible = true
                        Category.Label.Position = UDim2.new(0.21,0,0.2,0)
                    else
                        Category.Icon.Visible = false
                        Category.Label.Position = UDim2.new(0.05,0,0.2,0)
                    end
                    Category.Parent = CategoryList
                    PaintTab(Category, false)
                    Category.MouseButton1Click:Connect(function()
                        SwitchSound()
                        AutoSelectStopped = true
                        FocusCategory(SettingInstance.Name)
                    end)
                    HoverSounds(Category)
                    RefreshCategories()
                    task.defer(AutoSelectCategory)
                end
            elseif SettingInstance:IsA("ValueBase") then
                local SettingType
                local NewSettingUI = NewSettingsVersion and RowsFolder and CreateNewRow(SettingInstance, TableFeature and TableFeature.DefaultInstanceValue)
                if NewSettingUI then
                    SettingType = {CreateSettingUI = function()
                        return NewSettingUI
                    end}
                else
                    SettingType = Templates:FindFirstChild(SettingInstance:GetAttribute("TemplateType") or string.gsub(SettingInstance.ClassName, "Value", ""))
                    for i,Child in pairs(Templates:GetChildren()) do
                        if SettingInstance.Parent.Name:find(Child.Name) then
                            SettingType = Child
                        end
                    end
                    if SettingType then
                        local ModuleType = ModulesOptions[tostring(SettingType.Name)]
                        pcall(function()
                            SettingType = loadstring(tostring(ModuleType))(PlaySound)
                        end)
                    end
                end
                if SettingType and SettingType.CreateSettingUI then
                    local SettingUI = SettingType:CreateSettingUI(SettingInstance)
                    SettingUI.Instance.Name = SettingInstance.Name
                    TabSectionFolder = SettingInstance.Parent
                    if NewSettingsVersion then
                        SettingUI.Instance:SetAttribute("Tab", TabSectionFolder and TabSectionFolder.Name)
                        SettingUI.Instance:SetAttribute("RequirementMet", true)
                        UpdateSettingVisibility(SettingUI.Instance)
                    end
                    SettingUI.Instance.LayoutOrder = LayoutOrder + (TabSectionFolder and TabSectionFolder:GetAttribute("LayoutOrder") * 100 or 0)
                    TabSectionFolder:GetAttributeChangedSignal("LayoutOrder"):Connect(function()
                        SettingUI.Instance.LayoutOrder = SettingInstance:GetAttribute("LayoutOrder") + (TabSectionFolder and TabSectionFolder:GetAttribute("LayoutOrder") * 100 or 0)
                    end)
                    SettingUI.Instance.Parent = Contents
                    local Requirement = SettingInstance:GetAttribute("Requirement")
                    local BindableCallCheckRequirement = Instance.new("BindableEvent")
                    local Requirements = {}
                    local RequirementConnections = {}
                    local function DisconnectRequirements()
                        for i,Connection in RequirementConnections do
                            Connection:Disconnect()
                        end
                        table.clear(RequirementConnections)
                    end
                    BindableCallCheckRequirement.Event:Connect(function()
                        local AllTrue = true
                        for i,v in pairs(Requirements) do
                            if not v then
                                AllTrue = false
                                break
                            end
                        end
                        if AllTrue then
                            if NewSettingsVersion then
                                SettingUI.Instance:SetAttribute("RequirementMet", true)
                                UpdateSettingVisibility(SettingUI.Instance)
                            else
                                SettingUI.Instance.Visible = true
                            end
                        else
                            if NewSettingsVersion then
                                SettingUI.Instance:SetAttribute("RequirementMet", false)
                                UpdateSettingVisibility(SettingUI.Instance)
                            else
                                SettingUI.Instance.Visible = false
                            end
                        end
                    end)
                    local function RefreshRequirements()
                        DisconnectRequirements()
                        Requirements = {}
                        if type(Requirement) == "string" and Requirement:find("|") then
                            for i,v in (string.split(Requirement, "|")) do
                                Requirements[v] = false
                            end
                        else
                            Requirements = Requirement and {[Requirement] = false} or {}
                        end
                        for Requirement,v in pairs(Requirements) do
                            Requirements[Requirement] = false
                            local InstanceValue = type(Requirement) == "string" and PlusFolderSettings:FindFirstChild(Requirement, true) or nil
                            if InstanceValue and Requirement ~= true then
                                Requirements[Requirement] = InstanceValue.Value
                                table.insert(RequirementConnections,InstanceValue:GetPropertyChangedSignal("Value"):Connect(function()
                                    Requirements[Requirement] = InstanceValue.Value
                                    BindableCallCheckRequirement:Fire()
                                end))
                            elseif Requirement == true then
                                Requirements[Requirement] = false
                                BindableCallCheckRequirement:Fire()
                            elseif Requirement:find("=") then
                                local SplitData = string.split(Requirement, "=")
                                local Value = SplitData[2]
                                local function BindChecker(CheckerInstance)
                                    local function Update()
                                        if tostring(CheckerInstance.Value) == Value or tostring(CheckerInstance.Value):lower() == "both" or tostring(CheckerInstance.Value):lower() == "all" then
                                            Requirements[Requirement] = true
                                        else
                                            Requirements[Requirement] = false
                                        end
                                        BindableCallCheckRequirement:Fire()
                                    end
                                    Update()
                                    table.insert(RequirementConnections,CheckerInstance:GetPropertyChangedSignal("Value"):Connect(Update))
                                end
                                local CheckerInstance = PlusFolderSettings:FindFirstChild(SplitData[1], true)
                                if CheckerInstance then
                                    BindChecker(CheckerInstance)
                                else
                                    table.insert(RequirementConnections,PlusFolderSettings.DescendantAdded:Connect(function(Child)
                                        if Child.Name == SplitData[1] and Child:IsA("ValueBase") then
                                            BindChecker(Child)
                                        end
                                    end))
                                end
                            elseif Requirement:find("~") then
                                local SplitData = string.split(Requirement, "~")
                                local Value = SplitData[2]
                                local function BindChecker(CheckerInstance)
                                    local function Update()
                                        if tostring(CheckerInstance.Value) ~= Value then
                                            Requirements[Requirement] = true
                                        else
                                            Requirements[Requirement] = false
                                        end
                                        BindableCallCheckRequirement:Fire()
                                    end
                                    Update()
                                    table.insert(RequirementConnections,CheckerInstance:GetPropertyChangedSignal("Value"):Connect(Update))
                                end
                                local CheckerInstance = PlusFolderSettings:FindFirstChild(SplitData[1], true)
                                if CheckerInstance then
                                    BindChecker(CheckerInstance)
                                else
                                    table.insert(RequirementConnections,PlusFolderSettings.DescendantAdded:Connect(function(Child)
                                        if Child.Name == SplitData[1] and Child:IsA("ValueBase") then
                                            BindChecker(Child)
                                        end
                                    end))
                                end
                            elseif Requirement:find(":") then
                                local SplitData = string.split(Requirement, ":")
                                local Value = SplitData[2]
                                local ToCheck = SplitData[1]
                                if ToCheck:lower():find("killer") then
                                    Requirements[Requirement] = KillerAssets and (KillerAssets:FindFirstChild(Value) or KillerAssets:FindFirstChild("!"..Value)) and true or false
                                elseif ToCheck:lower():find("survivor") then
                                    Requirements[Requirement] = SurvivorAssets and (SurvivorAssets:FindFirstChild(Value) or SurvivorAssets:FindFirstChild("!"..Value)) and true or false
                                elseif ToCheck:lower():find("gameid") then
                                    Requirements[Requirement] = Value:gsub("[^%d]","") ~= "" and game.GameId == tonumber(Value:gsub("[^%d]",""))
                                elseif ToCheck:lower():find("placeid") then
                                    Requirements[Requirement] = Value:gsub("[^%d]","") ~= "" and game.PlaceId == tonumber(Value:gsub("[^%d]",""))
                                elseif ToCheck:lower():find("status") or ToCheck:lower():find("effect") then
                                    Requirements[Requirement] = StatusEffects and StatusEffects:FindFirstChild(Value,true) and true or false
                                end
                                BindableCallCheckRequirement:Fire()
                            end
                        end
                        table.insert(RequirementConnections,PlusFolderSettings.DescendantAdded:Connect(function(Child)
                            if not Child:IsA("ValueBase") then
                                return
                            end
                            for Requirement,v in pairs(Requirements) do
                                if type(Requirement) == "string" and not Requirement:find("=") and not Requirement:find("~") and not Requirement:find(":") and Requirement == Child.Name then
                                    Requirements[Requirement] = Child.Value
                                    table.insert(RequirementConnections,Child:GetPropertyChangedSignal("Value"):Connect(function()
                                        Requirements[Requirement] = Child.Value
                                        BindableCallCheckRequirement:Fire()
                                    end))
                                    BindableCallCheckRequirement:Fire()
                                end
                            end
                        end))
                        BindableCallCheckRequirement:Fire()
                    end
                    RefreshRequirements()
                    SettingInstance:GetAttributeChangedSignal("Requirement"):Connect(function()
                        Requirement = SettingInstance:GetAttribute("Requirement")
                        RefreshRequirements()
                    end)
                    local SettingFeature = TableFeature
                    local IsNewRow = SettingUI.Parts ~= nil
                    local ResetButton
                    if IsNewRow then
                        ResetButton = SettingUI.Parts.Reset
                    else
                        ResetButton = Templates.Reset:Clone()
                        ResetButton.Parent = SettingUI.Instance
                    end
                    ResetButton.MouseButton1Click:Connect(function()
                        SettingInstance.Value = SettingFeature["DefaultInstanceValue"]
                        if IsNewRow then
                            SettingUI.Value = SettingInstance.Value
                            SettingUI.OnUpdate()
                            PlaceChanged(SettingUI)
                        end
                        SwitchSound()
                    end)
                    ResetButton.MouseEnter:Connect(function()
                        PlaySound("hover")
                    end)
                    ResetButton.MouseLeave:Connect(function()
                        PlaySound("hoverEnd")
                    end)
                    if IsNewRow then
                        SettingUI.Parts.Header.Text = (DisplayTitle or "")
                        SettingInstance:GetAttributeChangedSignal("DisplayTitle"):Connect(function()
                            SettingUI.Parts.Header.Text = (SettingInstance:GetAttribute("DisplayTitle") or "")
                            task.defer(PlaceChanged, SettingUI)
                        end)
                        SettingUI.Parts.Description.Text = (SettingInstance:GetAttribute("DisplayDescription") or "")
                        SettingInstance:GetAttributeChangedSignal("DisplayDescription"):Connect(function()
                            SettingUI.Parts.Description.Text = (SettingInstance:GetAttribute("DisplayDescription") or "")
                        end)
                    else
                        SettingUI.Instance:FindFirstChild("SettingName", true).Text = (DisplayTitle or "")
                        SettingInstance:GetAttributeChangedSignal("DisplayTitle"):Connect(function()
                            SettingUI.Instance:FindFirstChild("SettingName", true).Text = (SettingInstance:GetAttribute("DisplayTitle") or "")
                        end)
                        SettingUI.Instance:FindFirstChild("SettingDesc", true).Text = (SettingInstance:GetAttribute("DisplayDescription") or "")
                        SettingInstance:GetAttributeChangedSignal("DisplayDescription"):Connect(function()
                            SettingUI.Instance:FindFirstChild("SettingDesc", true).Text = (SettingInstance:GetAttribute("DisplayDescription") or "")
                        end)
                    end
                    SettingUI.__updatedEvent = Instance.new("BindableEvent", SettingUI.Instance)
                    SettingUI.Updated = SettingUI.__updatedEvent.Event
                    if SettingFeature then
                        if SettingFeature.CustomSetup then
                            task.spawn(SettingFeature.CustomSetup,SettingFeature)
                        end
                        SettingUI.Updated:Connect(function(Starting)
                            if SettingFeature.ScriptFunction and SettingUI.Value ~= nil then
                                SettingFeature:ScriptFunction(SettingUI.Value,Starting or false)
                            end
                        end)
                        CharacterAddedBindable.Event:Connect(function()
                            if SettingFeature.CharacterAdded then
                                task.spawn(SettingFeature.CharacterAdded,SettingFeature)
                            end
                        end)
                        if SettingFeature.OnLoop then
                            ThreadBindable.Event:Connect(function()
                                SettingFeature:OnLoop(SettingFeature)
                            end)
                        end
                    end
                    SettingUI.Value = SettingInstance.Value
                    if SettingUI.OnUpdate then
                        SettingUI:OnUpdate()
                    end
                    SettingUI.__updatedEvent:Fire(true)
                    SettingInstance:GetPropertyChangedSignal("Value"):Connect(function()
                        SettingUI.Value = SettingInstance.Value
                        if SettingUI.OnUpdate then
                            SettingUI:OnUpdate()
                        end
                        SettingUI.__updatedEvent:Fire()
                    end)
                    SettingsData.PlayerSettings[SettingInstance.Name] = SettingUI
                    task.wait()
                end
            end
        else
            return
        end
    end

function HandleUIFeatures(TabName,TabContents)
    local Folder = Instance.new("Folder")
    Folder.Name = TabName
    Folder.Parent = PlusFolderSettings
    if not TabContents["TabAttributes"] then
        Folder:Destroy()
        warn(`Failed to create section : {TabName}\nERROR: There is no TabAttributes attached to the section`)
        return
    end
    for Attribute, Value in TabContents["TabAttributes"] do
        Folder:SetAttribute(Attribute, Value)
    end
    for SettingName, SettingData in TabContents do
        task.spawn(function()
            if SettingName == "TabAttributes" then
                return
            end
            local NewInstance = Instance.new(SettingData.InstanceType)
            local TableEvent = table.clone(SettingData)
            table.clear(SettingData)
            setmetatable(SettingData,{
                __index = TableEvent,
                __newindex = function(Table,i,v)
                    TableEvent[i] = v
                    if i == "DisplayDescription" or i == "DisplayTitle" or i == "LayoutOrder" then
                        NewInstance:SetAttribute("DisplayDescription",type(TableEvent["DisplayDescription"]) == type("") and TableEvent["DisplayDescription"] or "")
                        NewInstance:SetAttribute("DisplayTitle",type(TableEvent["DisplayTitle"]) == type("") and TableEvent["DisplayTitle"] or "ฟังก์ชั่นไม่มีชื่อ")
                        NewInstance:SetAttribute("LayoutOrder",type(TableEvent["LayoutOrder"]) == type(1) and TableEvent["LayoutOrder"] or #NewInstance:GetAttribute("DisplayTitle"))
                    end
                    if i == "Requirement" then
                        NewInstance:SetAttribute("Requirement", TableEvent.Requirement)
                    end
                end
            })
            NewInstance.Name = SettingName
            Values[SettingName] = NewInstance
            NewInstance.Value = SettingData.DefaultInstanceValue
            if SettingData["Savable"] and FeatureLoadout["EnviromentFunctions"]["files"]["DefaultInstanceValue"] then
                local SavedData = ReturnData("Data.txt",true) or "{}"
                local TableData = HttpService:JSONDecode(SavedData)
                if TableData[SettingName] ~= nil and NewInstance:GetAttribute("Requirement") ~= true then
                    NewInstance.Value = TableData[SettingName]
                end
                NewInstance:GetPropertyChangedSignal("Value"):Connect(function()
                    if NewInstance:GetAttribute("Requirement") == true or not SettingData["Savable"] then
                        return
                    end
                    local SavedData = ReturnData("Data.txt",true) or "{}"
                    local TableData2 = HttpService:JSONDecode(SavedData)
                    TableData2[SettingName] = SettingData.DefaultInstanceValue == NewInstance.Value and nil or NewInstance.Value
                    if FeatureLoadout["EnviromentFunctions"]["files"]["DefaultInstanceValue"] then
                        ChangeData("Data.txt",HttpService:JSONEncode(TableData2),true)
                    end
                end)
            elseif not FeatureLoadout["EnviromentFunctions"]["files"]["DefaultInstanceValue"] and SettingData["Savable"] and not WarnedAboutFilesCompatability then
                WarnedAboutFilesCompatability = true
                ColoredPrint("Failed to load a savable feature.\nIf this bothers you then you should use a different executor that supports 'writefile' and 'readfile'", "info", Color3.new(1,0.25,0))
            end
            if SettingData["DisplayDescription"] then
                SettingData.DisplayDescription = SettingData.DisplayDescription:gsub("%(NO FUNCTIONALITY%)", RichTextGradientColor("(NO FUNCTIONALITY)",{Color3.fromRGB(255, 83, 53), Color3.fromRGB(255, 123, 0),Color3.fromRGB(255, 83, 53)}))
            end
            SettingData["Instance"] = NewInstance
            NewInstance:SetAttribute("DisplayDescription",SettingData["DisplayDescription"] or "")
            NewInstance:SetAttribute("DisplayTitle",SettingData["DisplayTitle"] or "ฟังก์ชั่นไม่มีชื่อ")
            NewInstance:SetAttribute("LayoutOrder",SettingData["LayoutOrder"] or #NewInstance:GetAttribute("DisplayTitle"))
            NewInstance:SetAttribute("Requirement",SettingData["Requirement"])
            if SettingData["ExtraData"] then
                for ExtraDataIndex, ExtraDataValue in SettingData.ExtraData do
                    NewInstance:SetAttribute(ExtraDataIndex, ExtraDataValue)
                end
            end
            NewInstance.Parent = Folder
            SetupSettingUI(NewInstance,Folder,SettingData)
        end)
    end
    SetupSettingUI(Folder)
    return Folder
end


local WheelTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local WheelTween
local WheelTarget
UserInputService.InputChanged:Connect(function(Input)
    if Input.UserInputType ~= Enum.UserInputType.MouseWheel or not Contents or not UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
        return
    end
    local Inset = GuiService:GetGuiInset()
    local OnList
    for i, Object in PlayerGui:GetGuiObjectsAtPosition(Input.Position.X + Inset.X, Input.Position.Y + Inset.Y) do
        if Object == Contents or Object:IsDescendantOf(Contents) then
            OnList = true
            break
        end
    end
    local Steps = math.sign(Input.Position.Z)
    local MaxY = Contents.AbsoluteCanvasSize.Y - Contents.AbsoluteWindowSize.Y
    if not OnList or Steps == 0 or MaxY <= 0 then
        return
    end
    local Playing = WheelTween ~= nil and WheelTween.PlaybackState == Enum.PlaybackState.Playing
    local Target = math.clamp((Playing and WheelTarget or Contents.CanvasPosition.Y) - Steps * 100, 0, MaxY)
    if Playing then WheelTween:Cancel() end
    if ScrollTween then ScrollTween:Cancel() ScrollTween = nil end
    WheelTarget = Target
    WheelTween = TweenService:Create(Contents, WheelTweenInfo, {CanvasPosition = Vector2.new(0, Target)})
    WheelTween:Play()
end)

local Initializer = {}
function Initializer.Start()
    SettingsData = {}
    SettingsData.PlayerSettings = {}
    Initializer.SettingsMenu = MenuData:CreateSidebarMenu("Plus", PlusMenu)
    if NewUIVersion then
        PlusMenu:Destroy()
        PlusMenu = Initializer.SettingsMenu.Menu
    end
    if NewSettingsVersion then
        MenuRoot = Initializer.SettingsMenu.Menu
        Contents = MenuRoot:FindFirstChild("SettingsList",true) or MenuRoot:FindFirstChild("Contents",true)
        CategoryList = MenuRoot:FindFirstChild("CategoryList",true)
        BackgroundUI = MenuRoot:FindFirstChild("Background",true)
        CategoryTemplate = ReplicatedStorage.Systems.Player.UI.Menus.Settings:FindFirstChild("CategoryButton")
        RowsFolder = ReplicatedStorage.Systems.Player.UI.Menus.Settings:FindFirstChild("Rows")
        SidebarFrame = MenuRoot:FindFirstChild("SidebarFrame",true)
        local TitleFrame = SidebarFrame and SidebarFrame:FindFirstChild("TitleFrame")
        local EmptyState = Contents and Contents:FindFirstChild("EmptyState")
        local ContentFrame = MenuRoot:FindFirstChild("ContentFrame", true)
        local HeaderFrame = ContentFrame and ContentFrame:FindFirstChild("HeaderFrame")
        local SearchFrame = ContentFrame and ContentFrame:FindFirstChild("SearchFrame", true)
        local SearchBox = SearchFrame and SearchFrame:FindFirstChild("SearchBox", true)
        local CloseButton = ContentFrame and ContentFrame:FindFirstChild("CloseButton")
        local ResetAllButton = SidebarFrame and SidebarFrame:FindFirstChild("ResetAllButton")
        if EmptyState then
            EmptyState.Visible = false
        end
        if ContentFrame then
            ContentFrame:FindFirstChild("Frame").Visible = false
        end
        if Contents then
            Contents:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(QueueFit)
            Contents:GetPropertyChangedSignal("AbsoluteSize"):Connect(QueueFit)
            Contents:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
                if TopCategoryQueued then
                    return
                end
                TopCategoryQueued = true
                task.defer(function()
                    TopCategoryQueued = false
                    UpdateTopCategory()
                end)
            end)
        end
        function ApplyHeaderMode(Enabled)
            local ContentFrame = MenuRoot and MenuRoot:FindFirstChild("ContentFrame", true)
            local Header = ContentFrame and ContentFrame:FindFirstChild("HeaderFrame")
            if not (Header and Contents) then
                return
            end
            Header.Visible = not Enabled
            if Enabled then
                Contents.Position = UDim2.new(0,0,0.1,0)
                Contents.Size = UDim2.new(1,14,0.9,0)
            else
                Contents.Position = UDim2.new(0,0,0.25,0)
                Contents.Size = UDim2.new(1,14,0.75,0)
            end
            QueueFit()
        end
        local ResetListBaseSize = CategoryList and CategoryList.Size
        local ResetListBasePosition = CategoryList and CategoryList.Position
        function ApplyResetButtonMode(Hidden)
            if not (ResetAllButton and CategoryList) then
                return
            end
            ResetAllButton.Visible = not Hidden
            if Hidden then
                local BasePosition = ResetListBasePosition or CategoryList.Position
                local EndY = ResetAllButton.Position.Y.Scale + ResetAllButton.Size.Y.Scale
                local Height = math.max(EndY - BasePosition.Y.Scale, 0.1)
                CategoryList.Position = BasePosition
                CategoryList.Size = UDim2.new(CategoryList.Size.X.Scale, CategoryList.Size.X.Offset, Height, 0)
            elseif ResetListBaseSize and ResetListBasePosition then
                CategoryList.Size = ResetListBaseSize
                CategoryList.Position = ResetListBasePosition
            end
            task.defer(RefreshCategories)
        end
        task.delay(0.5, function()
            local ResetFeature = GetValue("HideResetAllButton", true)
            if ResetFeature then
                ApplyResetButtonMode(ResetFeature.Value ~= false)
            end
        end)
        task.delay(1.5, function()
            local ResetFeature = GetValue("HideResetAllButton", true)
            if ResetFeature then
                ApplyResetButtonMode(ResetFeature.Value ~= false)
            end
            local HeaderFeature = GetValue("HideCategoryBanner", true)
            if HeaderFeature then
                ApplyHeaderMode(HeaderFeature.Value ~= false)
            end
        end)
        if SidebarFrame then
            SidebarFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                task.defer(RefreshCategories)
            end)
            SidebarFrame:FindFirstChild("Divider").ImageColor3 = Color3.fromRGB(0, 170, 127)
        end

        if TitleFrame then
            if TitleFrame:FindFirstChild("TitleLabel") then
                TitleFrame.TitleLabel.Text = "Forsaken Plus"
                TitleFrame.TitleLabel.TextColor3 = Color3.fromRGB(0, 255, 191)
                TitleFrame.TitleLabel:FindFirstChildOfClass("UIStroke").Color = Color3.fromRGB(0, 255, 191)
            end
            if TitleFrame:FindFirstChild("SubtextLabel") then
                TitleFrame.SubtextLabel.Text = "V" .. tostring(Version) .. " | discord.gg/Fs47aNrdGF"
                TitleFrame.SubtextLabel.TextColor3 = Color3.fromRGB(170, 170, 170)
            end
            if TitleFrame:FindFirstChild("TitleIcon") then
                TitleFrame.TitleIcon.Image = "rbxassetid://118860705115878"
                TitleFrame.TitleIcon.ImageColor3 = Color3.fromRGB(0, 255, 191)
            end
        end
        if BackgroundUI then
            BackgroundUI.Texture.ImageColor3 = Color3.fromRGB(0, 75, 49)
        end
        if MenuRoot:FindFirstChild("Outline",true) then
            MenuRoot:FindFirstChild("Outline",true).ImageColor3 = Color3.fromRGB(0, 170, 127)
        end
        if MenuRoot:FindFirstChild("VerticalDivider",true) then
            MenuRoot:FindFirstChild("VerticalDivider",true).ImageColor3 = Color3.fromRGB(0, 170, 127)
        end
        if SearchFrame then
            if SearchBox then
                SearchBox.PlaceholderColor3 = Color3.fromRGB(26, 78, 65)
                SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
                    SearchQuery = string.lower(SearchBox.Text)
                    RefreshVisibility()
                    if CategoryList then
                        CategoryList.Visible = SearchQuery == ""
                        if SearchQuery == "" then
                            task.defer(UpdateTopCategory)
                        end
                    end
                end)
            end
            SearchFrame.Outline.ImageColor3 = Color3.fromRGB(0, 170, 127)
            SearchFrame.SearchIcon.ImageColor3 = Color3.fromRGB(0, 255, 191)
            SearchFrame.Texture.ImageColor3 = Color3.fromRGB(0, 255, 191)
        end
        if CloseButton then
            CloseButton.MouseButton1Click:Connect(function()
                if Initializer.SettingsMenu.Menu.Visible then
                    Initializer.SettingsMenu:ToggleMenu()
                end
            end)
        end
        if HeaderFrame then
            HeaderFrame.Icon.ImageColor3 = Color3.fromRGB(0, 255, 191)
            HeaderFrame.Divider.ImageColor3 = Color3.fromRGB(0, 170, 127)
            HeaderFrame.ArrowIcon.ImageColor3 = Color3.fromRGB(0, 255, 191)
            HeaderFrame.TextFrame:FindFirstChild("HeaderLabel").TextColor3 = Color3.fromRGB(0, 255, 191)
            HeaderFrame.TextFrame:FindFirstChild("HeaderLabel"):FindFirstChildOfClass("UIStroke").Color = Color3.fromRGB(0, 255, 191)
            HeaderFrame.TextFrame:FindFirstChild("HeaderLabel"):FindFirstChildOfClass("UIShadow").Color = Color3.fromRGB(0, 255, 191)
            HeaderFrame.TextFrame:FindFirstChild("DescriptionLabel").TextColor3 = Color3.fromRGB(85, 182, 157)
            HeaderFrame.Icon:FindFirstChildOfClass("UIShadow").Color = Color3.fromRGB(0, 255, 191)
        end
        if ResetAllButton then
            local ResetConfirm = false
            local ResetToken = 0
            local function SetResetText(Text, Duration)
                ResetAllButton.Label.Text = Text
                ResetToken += 1
                local Token = ResetToken
                if Duration then
                    task.delay(Duration, function()
                        if Token == ResetToken then
                            ResetConfirm = false
                            ResetAllButton.Label.Text = "รีเซ็ตทั้งหมด"
                        end
                    end)
                end
            end
            local function ResetEverything()
                for TabName, TabContents in FeatureLoadout do
                    if type(TabName) == "string" and type(TabContents) == "table" then
                        for FeatureName, FeatureData in TabContents do
                            if FeatureName ~= "TabAttributes" and type(FeatureData) == "table" and FeatureData.Instance and FeatureData.DefaultInstanceValue ~= nil then
                                FeatureData.Instance.Value = FeatureData.DefaultInstanceValue
                            end
                        end
                    end
                end
                for i,Setting in RowEntries do
                    if Setting.SettingValue and Setting.DefaultValue ~= nil then
                        Setting.SettingValue.Value = Setting.DefaultValue
                    end
                end
            end
            ResetAllButton.MouseButton1Click:Connect(function()
                if ResetConfirm then
                    ResetConfirm = false
                    SetResetText("รีเซ็ตทั้งหมด")
                    PlaySound("switch0".. tostring(math.random(1, 4)))
                    ResetEverything()
                else
                    ResetConfirm = true
                    PlaySound("click")
                    SetResetText("คลิกอีกครั้งเพื่อยืนยัน", 3)
                end
            end)
        end
    else
        local OldContainer = Initializer.SettingsMenu.Menu:FindFirstChild("SettingsContainer", true)
        Contents = OldContainer and OldContainer:FindFirstChild("Contents") or nil
    end
    local PlusMenuFrame = Initializer.SettingsMenu.Menu
    local function RestoreCanvas()
        if not (Contents and Contents:IsA("ScrollingFrame")) then
            return
        end
        local Max = math.max(Contents.AbsoluteCanvasSize.Y - Contents.AbsoluteWindowSize.Y, 0)
        Contents.CanvasPosition = Vector2.new(0, math.clamp(SavedCanvasPosition.Y, 0, Max))
    end
    if NewSettingsVersion then
        local function FireToggled(Entry, Value)
            if Entry.__toggleEvent then
                Entry.__toggleEvent:Fire(Value)
            elseif Entry.Toggled then
                Entry.Toggled:Fire(Value)
            end
        end
        Initializer.SettingsMenu.ToggleMenu = function(self, OnlyOpen, SkipSound)
            local SideBarData = self._sidebar or MenuData
            if SideBarData.TogglingMenus or (SideBarData.MenusHidden and self.SidebarButton) or (OnlyOpen and self.Menu.Visible) then
                return
            end
            SideBarData.TogglingMenus = true
            if not SkipSound then
                PlaySound("select")
            end
            SidePlusButton.Parent.Interactable = false
            task.delay(0.35, function()
                SidePlusButton.Parent.Interactable = true
            end)
            local Visible = self.Menu.Visible
            for i,Other in SideBarData.SidebarMenus do
                if Other ~= self and Other.Menu and Other.Menu ~= self.Menu and Other.Menu.Visible then
                    FireToggled(Other, false)
                    if Other.Menu:FindFirstChild("SettingsFrame",true) or Other.Menu:FindFirstChild("PlusFrame",true) then
                        SlideMenu(Other.Menu, false)
                    else
                        pcall(function()
                            TweenService:Create(Other.Menu, TweenInfo.new(0.25), {Size = UDim2.new(1, -20, 0, 0)}):Play()
                        end)
                        task.delay(0.25, function()
                            if Other.Menu then
                                Other.Menu:SetAttribute("Visible", false)
                                Other.Menu.Visible = false
                            end
                        end)
                    end
                    if Other.MenuName ~= "Plus" then
                        SetMenuButtonState(Other.Button, false)
                    end
                end
            end
            if Visible then
                if Contents and Contents:IsA("ScrollingFrame") then
                    SavedCanvasPosition = Contents.CanvasPosition
                end
                FireToggled(self, false)
                ToggleMenuVisual(self.Menu, false)
                SetButtonState(false)
            else
                RestoreCanvas()
                FireToggled(self, true)
                ToggleMenuVisual(self.Menu, true)
                SetButtonState(true)
                task.delay(0.05, RestoreCanvas)
                task.delay(0.3, RestoreCanvas)
                task.delay(0.1, FitAllRows)
                task.delay(0.35, FitAllRows)
                task.delay(0.1, RefreshCategories)
                task.delay(0.35, RefreshCategories)
            end
            task.delay(0.3, function()
                SideBarData.TogglingMenus = nil
            end)
        end
    else
        local RestoringCanvas = false
        if Contents and Contents:IsA("ScrollingFrame") then
            Contents:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
                if PlusMenuFrame.Visible and not RestoringCanvas then
                    SavedCanvasPosition = Contents.CanvasPosition
                end
            end)
        end
        PlusMenuFrame:GetPropertyChangedSignal("Visible"):Connect(function()
            if not (Contents and Contents:IsA("ScrollingFrame")) then
                return
            end
            if not PlusMenuFrame.Visible then
                return
            end
            local EndTime = os.clock() + 0.35
            local Connection
            RestoringCanvas = true
            Connection = RunService.RenderStepped:Connect(function()
                RestoreCanvas()
                if os.clock() < EndTime then
                    return
                end
                Connection:Disconnect()
                RestoringCanvas = false
            end)
        end)
    end
    Templates = ReplicatedStorage.Systems.Player.UI.Menus.Settings.Templates
    local PluginsFolderDir = "NaikoScript/ForsakenPlus/Plugins"
    local FilterDir = PluginsFolderDir:gsub("/","\\") .. "\\"
    local PluginDefaultSettings = {
        PluginVersion = "1.0",
        PluginName = "Plugin",
        PluginCredits = "Someone",
        HidePluginInfoTab = false
    }
    if FeatureLoadout["EnviromentFunctions"]["files"]["DefaultInstanceValue"] then
        local PluginFiles = isfolder(PluginsFolderDir) and listfiles(PluginsFolderDir) or nil
        if PluginFiles then
            local StartTime = workspace.DistributedGameTime
            for i,v in PluginFiles do
                local PluginFileData = ReturnData(v,false)
                local FeatureErrors = 0
                if PluginFileData and string.gsub(PluginFileData,"[\n ]",""):sub(1,7) == "return{" then
                    local Plugin,err = loadstring(PluginFileData)
                    local Success,Features,PluginSettings
                    if Plugin == nil then
                        task.spawn(error,`Failed to load Plugin : {v:gsub(FilterDir,"")}\n{err}`,5)
                        continue
                    end
                    local suc,err = pcall(function()
                        setfenv(Plugin, getfenv())
                        Features,PluginSettings = Plugin()
                    end)
                    if not suc then 
                        task.spawn(error,`Failed to load Plugin : {v:gsub(FilterDir,"")}\n{err}`,5)
                        continue
                    end
                    if typeof(Features) == typeof({}) then
                        for TabName, TabContents in Features do
                            if type(TabName) == type("") and typeof(TabContents) == typeof({}) then
                                FeatureLoadout[TabName] = FeatureLoadout[TabName] or {}
                                for FeatureName,FeatureData in TabContents do
                                    if FeatureName == "TabAttributes" and TabName == "EnviromentFunctions" then continue end
                                    if (FeatureLoadout[TabName][FeatureName] and FeatureData.InstanceType == FeatureLoadout[TabName][FeatureName].InstanceType) or not FeatureLoadout[TabName][FeatureName] then
                                        FeatureLoadout[TabName][FeatureName] = FeatureData
                                    else
                                        FeatureErrors += 1
                                        warn(`Failed to load {TabName} from {v:gsub(FilterDir,"")}\nERROR: to override the InstanceType must be the same as the original feature`)
                                    end
                                end
                            else
                                FeatureErrors += 1
                                warn(`Failed to load {TabName} from {v:gsub(FilterDir,"")}\nERROR: Tab Name is not a string or Tab Contents is not a table`)
                            end
                        end
                        if PluginSettings and type(PluginSettings) == type({}) then
                            for i,v in PluginDefaultSettings do
                                PluginSettings[i] = PluginSettings[i] or v
                            end
                            if not PluginSettings["HidePluginInfoTab"] then
                                FeatureLoadout[PluginSettings["PluginName"] .. HttpService:GenerateGUID(false):sub(1,7)] = {
                                    ["TabAttributes"] = {
                                        ["DisplayTitle"] = string.format(
                                            "%s Made by %s | %s",
                                            PluginSettings["PluginName"],
                                            PluginSettings["PluginCredits"],
                                            RichTextGradientColor("V"..PluginSettings["PluginVersion"],{Color3.fromRGB(87, 160, 255),Color3.fromRGB(0, 132, 255)})
                                        ),
                                        ["LayoutOrder"] = 1000
                                    }
                                }
                            end
                        end
                    else
                        warn(`Failed to load Plugin : {v:gsub(FilterDir,"")}\nERROR: The features returned is not a table value`)
                        continue
                    end
                else
                    warn(`Failed to load Plugin : {v:gsub(FilterDir,"")} | This is for security. If you made this plugin please read the documentation.\nERROR: Return is not at the start of the first line without anything behind it and make sure it is infact correct`)
                    continue
                end
                local LoadDelay = workspace.DistributedGameTime - StartTime
                if FeatureErrors > 0 then
                    ColoredPrint(`Loaded Plugin : <b>{v:gsub(FilterDir,"")}</b> with {FeatureErrors} Feature Error(s)`,"info",Color3.fromRGB(251, 109, 43))
                else
                    ColoredPrint(`Loaded Plugin : <b>{v:gsub(FilterDir,"")}</b> successfully`,"suc",Color3.fromRGB(193,251,43))
                end
            end
        end
    end
    for TabName, TabContents in FeatureLoadout do
        task.spawn(HandleUIFeatures,TabName,TabContents)
    end

    task.spawn(function()
        if game.GameId == 6331902150 then
            local JsonVersionData
            task.delay(5,function()
                if not JsonVersionData then
                    ColoredPrint("Getting game version info is taking longer than usual.\nRovalra API has not responded in expected time.","warn")
                end
                task.wait(12)
                if not JsonVersionData then
                    ColoredPrint(`Since it still has not gotten a response API still (after 17 seconds)\nYou can Manually check if the game has updated before the script has!\n(Last Script Update/Test : {GameVersionForScript})`,"info")
                end
            end)
            JsonVersionData = (game:HttpGet("https://apis.rovalra.com/v1/games/history?place_id=18687417158"))
            if not JsonVersionData then
                ColoredPrint(`Failed to get game version info.\n Automatic update check failed.\n `)
                return
            end
            local Success,TableVersionData = pcall(function() return HttpService:JSONDecode(tostring(JsonVersionData)) end)
            local CurrentGameVersion = (Success and TableVersionData and type(TableVersionData) == "table" and TableVersionData["history"] and TableVersionData["history"][1] and TableVersionData["history"][1]["first_seen"]) or GameVersionForScript
            CurrentGameVersion = CurrentGameVersion:sub(1,10)
            local y,m,d = GameVersionForScript:match("(%d+)-(%d+)-(%d+)")
            local ThenTime = os.time{year=y, month=m, day=d}
            y,m,d = CurrentGameVersion:match("(%d+)-(%d+)-(%d+)")
            local CurrentTime = os.time{year=y, month=m, day=d}
            local DaysSinceScriptUpdate = math.floor(math.abs(ThenTime - os.time()) / 86400)
            local DaysSinceGameUpdate = math.floor(math.abs(CurrentTime - os.time()) / 86400)
            if ThenTime < CurrentTime and DaysSinceScriptUpdate > 1 then
                ColoredPrint("Days since last script update: " .. DaysSinceScriptUpdate,"info", Color3.fromRGB(236, 48, 120))
                ColoredPrint("Days since game update: " .. DaysSinceGameUpdate,"info", Color3.fromRGB(236, 48, 120))
                FeatureLoadout["Outdated"] = {
                    ["TabAttributes"] = {
                        ["DisplayTitle"] = '<font color="rgb(255,166,0)">⚠</font>' .. '<font color="rgb(255, 166, 0)"> สคริปต์ยังไม่ได้ทดสอบกับเวอร์ชันนี้ของเกม </font>' .. '<font color="rgb(243, 227, 0)">⚠</font>',
                        ["LayoutOrder"] = -10
                    }
                }
                local Folder = HandleUIFeatures("Outdated",FeatureLoadout["Outdated"])
                ColoredPrint(`The game has updated and it has been detected that the script has not been tested/updated for this version.\n{GetValue("DisableAllFeatures") and "All features have been disabled by default to prevent from you possibly getting detected.\n" or ""}Use the features with caution or wait for a update from the script.`, "warning", Color3.fromRGB(255, 166, 0))
                if GetValue("DisableAllFeatures") then
                    print("Disabling all features")
                    for i,v in FeatureLoadout do
                        for i2,v2 in v do
                            if i2 == "DisableAllFeatures" then continue end
                            v2["Savable"] = false
                            if type(v2["DefaultInstanceValue"]) == "boolean" and v2["Instance"] and i ~= "Outdated" and i ~= "EnviromentFunctions" then
                                v2["DefaultInstanceValue"] = false
                                v2["Instance"].Value = false
                            elseif type(v2["DefaultInstanceValue"]) ~= "boolean" and v2["Instance"] and i ~= "Outdated" and i ~= "EnviromentFunctions" then
                                v2["Instance"].Value = v2["DefaultInstanceValue"]
                            end
                        end
                    end
                end
            end
        end
    end)
end

Initializer.Start()

if SidePlusButton:IsA("Frame") then
    task.spawn(function()
        local Menu = MenuData.SidebarMenus[SidePlusButton.Name]
        local PlusCooldown = 0
        local function PlusClickReady()
            local Now = os.clock()
            if Now < PlusCooldown then
                return false
            end
            PlusCooldown = Now + 0.35
            return true
        end
        if NewUIVersion then
            for i, v in MainUI:GetChildren() do
                if v ~= PlusMenu and (v.Name):find("Screen") or v.Name == "Shop" or v.Name == "SwitchServer" then
                    local ButtonName = v.Name:gsub("Screen", "")
                    if ButtonName == "Update" then ButtonName = "UpdateLog" end
                    if ButtonName == "SwitchServer" then ButtonName = "ServerList" end
                    if MenuData.SidebarMenus[ButtonName] == nil then
                        local ToggleEvent = Instance.new("BindableEvent")
                        MenuData.SidebarMenus[ButtonName] = {
                            ["Menu"] = v,
                            ["MenuName"] = ButtonName,
                            ["SidebarButton"] = SideBar:FindFirstChild(ButtonName, true),
                            ["Button"] = MenuData.SidebarButtons[ButtonName],
                            ["Toggled"] = ToggleEvent,
                            ["_sidebar"] = MenuData
                        }
                    end
                end
            end
        end
        if NewUIVersion then
            local CountingMod = false
            if Menu then
                SidePlusButton.Button.MouseButton1Click:Connect(function()
                    if not PlusClickReady() then
                        return
                    end
                    MenuData.SidebarMenus["Plus"]["_sidebar"]["MenusHidden"] = false
                    if not PlusMenu.Visible then
                        for i,v in MainUI:GetChildren() do
                        if v ~= PlusMenu and (v.Name):find("Screen") or v.Name == "Shop" or v.Name == "SwitchServer" then
                            local ButtonName = v.Name:gsub("Screen","")
                            if ButtonName == "Update" then ButtonName = "UpdateLog" end
                            if ButtonName == "SwitchServer" then ButtonName = "ServerList" end
                                local Button = SideBar:FindFirstChild(ButtonName,true)
                                if not Button and ButtonName ~= "Mod" then continue end
                                if (MenuData.SidebarMenus[ButtonName] and not MenuData.SidebarMenus[ButtonName]["Checked"]) or (ButtonName == "Mod" and not CountingMod) then
                                    if ButtonName == "Mod" then
                                        CountingMod = true
                                    else
                                        MenuData.SidebarMenus[ButtonName]["Checked"] = true
                                    end
                                    if Button then
                                        Button.Button.MouseButton1Click:Connect(function()
                                            if PlusMenu.Visible and MenuData.TogglingMenus == nil then
                                                MenuData.TogglingMenus = true
                                                local PlusEntry = MenuData.SidebarMenus["Plus"]
                                                if PlusEntry then
                                                    PlusEntry.Toggled:Fire(false)
                                                    ClosePlusMenuVisual()
                                                    SetMenuButtonState(PlusEntry.Button, false)
                                                end
                                                SetButtonState(false)
                                                task.delay(0.3, function()
                                                    MenuData.TogglingMenus = nil
                                                end)
                                            end
                                        end)
                                    elseif ButtonName == "Mod" and PlayerGui.TopbarStandard.Holders.Left:FindFirstChild("Widget") then
                                        local TopMod
                                        for i,v in PlayerGui.TopbarStandard.Holders.Left:GetChildren() do
                                            if v:FindFirstChildWhichIsA("TextLabel",true) and v:FindFirstChildWhichIsA("TextLabel",true).Text == "Command Panel" then
                                                TopMod = v
                                                break
                                            end
                                        end
                                        if TopMod then
                                            TopMod.IconButton.Menu.IconSpot.ClickRegion.MouseButton1Click:Connect(function()
                                                if PlusMenu.Visible and MenuData.TogglingMenus == nil then
                                                    MenuData.TogglingMenus = true
                                                    local PlusEntry = MenuData.SidebarMenus["Plus"]
                                                    if PlusEntry then
                                                        PlusEntry.Toggled:Fire(false)
                                                        ClosePlusMenuVisual()
                                                        SetMenuButtonState(PlusEntry.Button, false)
                                                    end
                                                    SetButtonState(false)
                                                    task.delay(0.3, function()
                                                        MenuData.TogglingMenus = nil
                                                    end)
                                                end
                                            end)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end)
            end
        else
            if Menu then
            SidePlusButton.Button.MouseButton1Click:Connect(function()
                if not PlusClickReady() then
                    return
                end
                if not PlusMenu.Visible then
                    for i,v in MainUI:GetChildren() do
                        if v ~= PlusMenu and (v.Name):find("Screen") then
                            local ButtonName = v.Name:gsub("Screen","")
                            local Button = Buttons:FindFirstChild(ButtonName) or (SideBar:FindFirstChild("Bottombar") and SideBar.Bottombar.Buttons:FindFirstChild(ButtonName)) or nil
                            if not Button and ButtonName ~= "Mod" then continue end
                            local Event = v:FindFirstChildOfClass("BindableEvent")
                            if MenuData.SidebarMenus[ButtonName] == nil then
                                if Button then
                                    Button.Button.MouseButton1Click:Connect(function()
                                        if PlusMenu.Visible and MenuData.TogglingMenus == nil then
                                            Menu:ToggleMenu()
                                        end
                                    end)
                                elseif v.Name == "ModScreen" and PlayerGui.TopbarStandard.Holders.Left:FindFirstChild("Widget") then
                                    PlayerGui.TopbarStandard.Holders.Left.Widget.IconButton.Menu.IconSpot.ClickRegion.MouseButton1Click:Connect(function()
                                        if PlusMenu.Visible and MenuData.TogglingMenus == nil then
                                            Menu:ToggleMenu()
                                        end
                                    end)
                                end
                                MenuData.SidebarMenus[ButtonName] = {
                                    ["Toggled"] = Event and Event.Event or nil,
                                    ["SidebarButton"] = Buttons:FindFirstChild(ButtonName) or nil,
                                    ["Menu"] = MainUI:FindFirstChild(v.Name),
                                    ["__toggleEvent"] = Event or nil
                                }
                            end
                        end
                    end
                end
                if MenuData.TogglingMenus == nil then
                    Menu:ToggleMenu()
                end
            end)
        end
        end
    end)
    if NewUIVersion then
        local OriginalSize = SidePlusButton.Size
        SidePlusButton.MouseEnter:Connect(function()
            TweenService:Create(SidePlusButton, BaseTweenInfo, {
                ["Size"] = UDim2.fromScale(OriginalSize.X.Scale * 1.1, OriginalSize.Y.Scale * 1.13)
            }):Play()
            PlaySound("hover")
        end)
        SidePlusButton.MouseLeave:Connect(function()
            TweenService:Create(SidePlusButton, BaseTweenInfo, {
                ["Size"] = OriginalSize
            }):Play()
            PlaySound("hoverEnd")
        end)
    else
        local IsBottomBar = SidePlusButton.Parent.Parent.Name == "Bottombar"
        local PulloutHolder = SidePlusButton.PulloutHolder
        PulloutHolder.Parent = IsBottomBar and (MenuData.Sidebars.Bottombar.Pullouts or SidePlusButton) or SidePlusButton
        local PulloutFrame = PulloutHolder.PulloutFrame
        PulloutFrame.Title.Text = SidePlusButton.Name
        SidePlusButton.MouseEnter:Connect(function()
            if SidePlusButton.Button.ImageTransparency <= 0.1 then
                TweenService:Create(SidePlusButton, BaseTweenInfo, {
                    ["Size"] = UDim2.fromScale(1.05, IsBottomBar and 1.15 or 0.25)
                }):Play()
                if IsBottomBar then
                    TweenService:Create(PulloutHolder, BaseTweenInfo, {["Position"] = UDim2.fromScale(0.65, 0.85),["Size"] = UDim2.fromScale(0.35, 0.75)}):Play()
                    TweenService:Create(PulloutFrame.Display, BaseTweenInfo, {["ImageTransparency"] = 0}):Play()
                    TweenService:Create(PulloutFrame.Title, BaseTweenInfo, {["TextTransparency"] = 0}):Play()
                else
                    TweenService:Create(PulloutFrame, BaseTweenInfo, {["Position"] = UDim2.new(0.225, PulloutFrame.Title.AbsoluteSize.X ^ 1.03, 0.5, 0)}):Play()
                end
                PlaySound("hover")
            end
        end)
        SidePlusButton.MouseLeave:Connect(function()
            TweenService:Create(SidePlusButton, BaseTweenInfo, {["Size"] = UDim2.fromScale(1, IsBottomBar and 1 or 0.2)}):Play()
            if IsBottomBar then
                TweenService:Create(PulloutHolder, BaseTweenInfo, {["Position"] = UDim2.fromScale(0.65, 1),["Size"] = UDim2.fromScale(0.15, 0.45)}):Play()
                TweenService:Create(PulloutFrame.Display, BaseTweenInfo, {["ImageTransparency"] = 1}):Play()
                TweenService:Create(PulloutFrame.Title, BaseTweenInfo, {["TextTransparency"] = 1}):Play()
            else
                TweenService:Create(PulloutFrame, BaseTweenInfo, {["Position"] = UDim2.fromScale(0, 0.5)}):Play()
            end
            if SidePlusButton.Button.ImageTransparency <= 0.1 then
                PlaySound("hoverEnd")
            end
        end)
    end
end

local function UICheck()
    local Status = SideBar:GetAttribute("WasVisible")
    SetButtonState(false)
    local LayoutInstance = Buttons and Buttons:FindFirstChildOfClass("UIListLayout") or Buttons and Buttons:FindFirstChildOfClass("UIGridLayout")
    if not LayoutInstance:GetAttribute("VerticalAlignment") then
        LayoutInstance:SetAttribute("VerticalAlignment", LayoutInstance.VerticalAlignment)
    end
    if Status then
        if LayoutInstance then
            LayoutInstance.VerticalAlignment = LayoutInstance:GetAttribute("VerticalAlignment")
        end
        if NewUIVersion then
            if SideBar:FindFirstChildOfClass("UIPadding") then
                SideBar:FindFirstChildOfClass("UIPadding").PaddingRight = UDim.new(0.2,0)
                SideBar:FindFirstChildOfClass("UIPadding").PaddingLeft = UDim.new(0,0)
            end
            UIScale.Scale = 1
        end
        if not NewSettingsVersion then
            PlusMenu.SettingsContainer.ImageTransparency = 0
            PlusMenu.SettingsContainer.Contents.ScrollBarImageTransparency = 0
        else
            BackgroundUI.BackgroundTransparency = 0.03
        end
        if SideBar:IsA("ImageLabel") then
            SideBar.ImageTransparency = 0
        end
        if not NewSettingsVersion then
            for i,v in PlusMenu.SettingsContainer.Contents:GetChildren() do
                if v:IsA("ImageLabel") then
                    v.ImageTransparency = 0
                elseif v:IsA("Frame") then
                    for i,v in v:GetChildren() do
                        if v:IsA("ImageLabel") or v:IsA("ImageButton") then
                            v.ImageTransparency = 0
                        end
                    end
                end
            end
        end
    else
        if NewUIVersion then
            MenuData.SidebarMenus["Plus"]["_sidebar"]["MenusHidden"] = false
            task.delay(0.5,function()
                MenuData.SidebarMenus["Plus"]["_sidebar"]["MenusHidden"] = false
            end)
            if SideBar:FindFirstChildOfClass("UIPadding") then
                SideBar:FindFirstChildOfClass("UIPadding").PaddingRight = UDim.new(0,0)
                SideBar:FindFirstChildOfClass("UIPadding").PaddingLeft = UDim.new(0.2,0)
            end
            UIScale.Scale = 1.3
        end
        if LayoutInstance then
            LayoutInstance.VerticalAlignment = Enum.VerticalAlignment.Center
        end
        if not NewSettingsVersion then
            PlusMenu.SettingsContainer.ImageTransparency = 0.3
            PlusMenu.SettingsContainer.Contents.ScrollBarImageTransparency = 0.45
        else
            BackgroundUI.BackgroundTransparency = 0.15
        end
        if SideBar:IsA("ImageLabel") then
            SideBar.ImageTransparency = 1
        end
        if not NewSettingsVersion then
            for i,v in PlusMenu.SettingsContainer.Contents:GetChildren() do
                if v:IsA("ImageLabel") then
                    v.ImageTransparency = 0.4
                elseif v:IsA("Frame") then
                    for i,v in v:GetChildren() do
                        if v:IsA("ImageLabel") or v:IsA("ImageButton") then
                            v.ImageTransparency = 0.3
                        end
                    end
                end
            end
        end
    end
    for i,v in SideBar:QueryDescendants(`#Bottom > Frame, > ImageLabel , #Bottombar , #{Buttons.Name} > Frame {((not NewUIVersion) and false and ":not(#Credits)" or "")} :not(#TesterUi)`) do
        if not v:GetAttribute("Visibility") and (not v.Name:lower():find("credit") or v.Parent ~= SidePlusButton.Parent) then
            v:SetAttribute("Visibility",v.Visible)
            if v ~= SidePlusButton then
                v:GetPropertyChangedSignal("Visible"):Connect(function()
                    v.Visible = (SideBar:GetAttribute("WasVisible") and v:GetAttribute("Visibility")) or false
                end)
            end
        end
        v.Visible = (Status and v:GetAttribute("Visibility")) or false
    end
    SidePlusButton.Visible = true
        if NewUIVersion then
            local PlusEntry = MenuData.SidebarMenus["Plus"]
            if PlusEntry and PlusMenu.Visible then
                PlusEntry.Toggled:Fire(false)
                ClosePlusMenuVisual()
            end
        end
    if not Status then
        RoundEvent:Fire("Start")
    else
        RoundEvent:Fire("End")
    end
end

MainUI.ChildAdded:Connect(function(Child)
    if Child.Name == "AbilityContainer" then
        AbilityContainer = Child
        SideBar:SetAttribute("WasVisible", false)
        UICheck()
    end
end)
MainUI.ChildRemoved:Connect(function(Child)
    if Child.Name == "AbilityContainer" then
        AbilityContainer = nil
        SideBar:SetAttribute("WasVisible", true)
        UICheck()
    end
end)
SideBar:GetPropertyChangedSignal("Visible"):Connect(function()
    SideBar.Visible = true
end)
SideBar:SetAttribute("WasVisible",(AbilityContainer == nil))
UICheck()
SideBar.Visible = true
task.spawn(ActionOnCharacter,LocalCharacter or LocalPlayer.Character)

ColoredPrint(`Forsaken Plus V{Version} has loaded successfully`,"success",Color3.fromRGB(0, 200, 125))
