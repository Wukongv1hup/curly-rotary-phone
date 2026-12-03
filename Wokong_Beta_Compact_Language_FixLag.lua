-- Wokong Beta — Blox Fruits Update 30 | Arceus X
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")
local player = Players.LocalPlayer

-- ==========================================
-- 1. CONFIG & TABS DATA
-- ==========================================
getgenv().Config = getgenv().Config or {
    ["Level Farm"]=false, ["Attack"]=false, ["Attack Only When Near"]=true, ["Auto Boss Quest"]=false, ["Farm Mastery"]=false, ["Kill Mob"]=false,
    ["Aura Farm"]=false, ["Bring Mob"]=true, ["Bring Mob Count"]=2,
    ["Double Attack"]=false, ["Allow Attack M1 Fruits"]=true,
    ["Allow Dragonstorm Attack"]=false,
    ["Auto Turn On Race V3"]=false, ["Auto Turn On Race V4"]=true,
    ["Auto Attack All Mob and Boss"]=false, ["Auto Stats"]=false,
    ["Farm Distance"]=300, ["Distance Farm Aura"]=300,
    ["Farm Weapon Mode"]="Rotate", ["Farm Attack Mode"]="All",
    ["Farm Tween Speed"]=250, ["Farm Offset Y"]=15,
    ["Farm Health Percent"]=25, ["Health %"]=40, ["% Health Player"]=40,
    ["Auto Click"]=true, ["Attack No Animation "]=true,
    ["Change WalkSpeed"]=false, ["Input WalkSpeed"]=200,
    ["Change JumpPower"]=false, ["Input JumpPower"]=200,
    ["Fly Height"]=100, ["Noclip"]=false,
    ["ESP Player"]=false, ["ESP NPC"]=false, ["ESP Boat"]=false, ["ESP Sword"]=false,
    ["ESP Fruit"]=false, ["ESP Island"]=false, ["ESP Berry"]=false,
    ["Auto Aimbot"]=false, ["Auto Aimbot Gun"]=false,
    ["Kill Aura Only Raid And Volcano"]=false, ["Kill Aura With DragonStorm"]=false,
    ["Double Damage (Blox Fruit)"]=false,
    ["Auto Turn On Buso"]=true, ["Auto Turn On Observation"]=false,
    ["Auto Turn On V3"]=false, ["Auto Turn On V4"]=false,
    ["Auto Store Fruit"]=true, ["Drop Fruit When Inv Full"]=false,
    ["Teleport To Fruit"]=false, ["Teleport To Fruit Natural Only"]=false,
    ["Auto Awake Fruit"]=false, ["Instant Collect Fruit (RISK)"]=false,
    ["Auto Sea Event"]=false, ["Auto Fishing"]=false, ["Auto Chest"]=false,
    ["Auto Raid"]=false, ["Auto Multi Raid"]=false,
    ["Auto Start Leviathan"]=false, ["Auto Find Leviathan"]=false,
    ["Auto Attack Leviathan"]=false,
    ["Fly Boat"]=false, ["Value Speed Fly Boat"]=250,
    ["Speed Boat Auto Drive"]=300, ["Value Speed Boat"]=200,
    ["Protect Boat"]=false, ["Protect Height"]=200,
    ["Hop Server Region"]="Any", ["Time Hop Server"]=10,
    ["Webhook Find Leviathan"]=false, ["Webhook Store Fruit"]=false,
    ["Webhook Find Mirage"]=false, ["Webhook Find Prehistoric Island"]=false,
    ["Boost Fps"]=false, ["White Screen"]=false, ["Black Screen"]=false,
    ["UI Scale Percent"]=100,
    ["Auto Trial"]=false, ["Auto CDK"]=false, ["Auto Yama"]=false,
    ["Auto Tushita"]=false, ["Auto Saber"]=false, ["Auto Secret Quest"]=false,
    ["Auto Quest Dojo Trainer"]=false, ["Auto Pull Lever"]=false,
    ["Auto Finish Train Quest"]=false, ["Auto Finish Train Draco Quest"]=false,
    ["Auto Trial Draco"]=false, ["Fully Trial Draco"]=false,
    ["Auto Dark Blade V3"]=false, ["Auto Yoru Mini"]=false,
    ["Auto Yoru Mini (Hop Server)"]=false,
    ["Auto Buy Gear"]=false, ["Auto Buy Gear Draco"]=false,
    ["Auto Upgrade Race V2-V3"]=false, ["Auto Upgrade Race V2-V3 Draco"]=false,
    ["Auto Join Dungeon"]=false, ["Auto Pick Card Dungeon"]=false,
    ["Auto Attack Dungeon"]=false, ["Min Player Join Dungeon"]=2,
    ["Select Skills Gun"]={["Z"]=true,["X"]=true},
    ["Select Skills Sword"]={["Z"]=true,["X"]=true},
    ["Select Skills Melee"]={["X"]=true,["C"]=true,["Z"]=true},
    ["Select Skills Blox Fruit"]={["X"]=true,["C"]=true,["Z"]=true,["V"]=true,["F"]=true},
    ["Select Gear V4"]="Omega", ["Select Fishing Rod to Craft"]="Gold Rod",
}
-- Keep new farm settings available when an older Config table already exists.
getgenv().Config["Farm Weapon Mode"] = getgenv().Config["Farm Weapon Mode"] or "Rotate"
getgenv().Config["Farm Attack Mode"] = getgenv().Config["Farm Attack Mode"] or "All"
getgenv().Config["Farm Tween Speed"] = getgenv().Config["Farm Tween Speed"] or 250
getgenv().Config["Farm Offset Y"] = getgenv().Config["Farm Offset Y"] or 15
getgenv().Config["Auto Boss Quest"] = getgenv().Config["Auto Boss Quest"] or false
getgenv().Config["Farm Distance"] = tonumber(getgenv().Config["Farm Distance"]) or 300
getgenv().Config["Distance Farm Aura"] = tonumber(getgenv().Config["Distance Farm Aura"]) or 300
getgenv().Config["Bring Mob Count"] = tonumber(getgenv().Config["Bring Mob Count"]) or 2
getgenv().Config["Language"] = getgenv().Config["Language"] or "Tiếng Việt"

-- ==========================================
-- MARU HUB CORE CONFIG BRIDGE
-- Chỉ ánh xạ những thiết lập đã có logic tương ứng trong WOKONG.
-- Các tuỳ chọn Maru nâng cao chưa có module sẽ không giả vờ hoạt động.
-- ==========================================
local MARU_DEFAULTS = {
    AutoFarmLevel=true, BringMob=true, AttackM1Fruits=true,
    AutoUseBuso=true, AutoUseKen=true, AutoTurnOnRaceV4=true,
    DoubleAttack=false, AttackM1Fruits=true, AllowDragonstormAttack=false,
    AutoTurnOnRaceV3=false,
    AutoFarmBoss=false, AutoFarmChest=false, AutoFarmSeaEvent=false,
    AutoFarmMasteryFruit=false, AutoStats=false, AutoStoreFruit=true,
    AutoFindFruit=false, AutoCDK=false, AutoYama=false, AutoTushita=false,
    AutoSaber=false, AutoRaceV3=false, AutoRaceV4=true, FPSBoost=true,
    SelectWeapon="Rotate", SelectAttackMode="All",
    Distance_X=0, Distance_Y=15, Distance_Z=0, TweenSpeedV3=140
}
local hadMaruConfig = type(getgenv().MaruConfig) == "table"
getgenv().MaruConfig = getgenv().MaruConfig or {}
for key, defaultValue in pairs(MARU_DEFAULTS) do
    if getgenv().MaruConfig[key] == nil then getgenv().MaruConfig[key] = defaultValue end
end
local MARU_TO_WOKONG = {
    AutoFarmLevel="Level Farm", BringMob="Bring Mob",
    DoubleAttack="Double Attack", AttackM1Fruits="Allow Attack M1 Fruits",
    AllowDragonstormAttack="Allow Dragonstorm Attack",
    AutoTurnOnRaceV3="Auto Turn On Race V3", AutoTurnOnRaceV4="Auto Turn On Race V4",
    AutoUseBuso="Auto Turn On Buso",
    AutoUseKen="Auto Turn On Observation", AutoFarmBoss="Auto Boss Quest",
    AutoFarmChest="Auto Chest", AutoFarmSeaEvent="Auto Sea Event",
    AutoFarmMasteryFruit="Farm Mastery", AutoStats="Auto Stats",
    AutoStoreFruit="Auto Store Fruit", AutoFindFruit="Teleport To Fruit",
    AutoCDK="Auto CDK", AutoYama="Auto Yama", AutoTushita="Auto Tushita",
    AutoSaber="Auto Saber", AutoRaceV3="Auto Turn On V3",
    AutoRaceV4="Auto Turn On V4", FPSBoost="Boost Fps"
}
for maruKey, wokongKey in pairs(MARU_TO_WOKONG) do
    if not hadMaruConfig then
        -- Seed the bridge from Wokong's existing defaults on first launch.
        getgenv().MaruConfig[maruKey] = getgenv().Config[wokongKey]
    elseif getgenv().MaruConfig[maruKey] ~= nil then
        getgenv().Config[wokongKey] = getgenv().MaruConfig[maruKey]
    end
end
-- Compatibility aliases used by older WOKONG modules.
getgenv().Config["Auto Turn On V3"] = getgenv().Config["Auto Turn On Race V3"]
getgenv().Config["Auto Turn On V4"] = getgenv().Config["Auto Turn On Race V4"]
getgenv().Config["Farm Weapon Mode"] = getgenv().MaruConfig.SelectWeapon or "Rotate"
getgenv().Config["Farm Attack Mode"] = getgenv().MaruConfig.SelectAttackMode or "All"
getgenv().Config["Farm Tween Speed"] = tonumber(getgenv().MaruConfig.TweenSpeedV3) or 140
getgenv().Config["Farm Offset Y"] = tonumber(getgenv().MaruConfig.Distance_Y) or 15

getgenv().WokongSys = getgenv().WokongSys or {
    WebhookURL="", PastebinURL="", GistURL="",
    AutoSaveInterval=60, CurrentSlot=1, MaxSlot=10,
    RainbowMode=true, FixLagMode=false, LogicEnabled=true
}

local TABS = {
    {name="Trang Chủ", icon="⌂", keys={"Level Farm","Attack","Attack Only When Near","Bring Mob","Double Attack","Allow Attack M1 Fruits","Allow Dragonstorm Attack"}},
    {name="Cài Đặt Farm", icon="⚙", keys={"Farm Weapon Mode","Farm Attack Mode","Farm Distance","Distance Farm Aura","Bring Mob Count","Farm Tween Speed","Farm Offset Y"}},
    {name="Farm", icon="⚔", keys={"Aura Farm"}},
    {name="Boss & Sự Kiện", icon="☠", keys={"Auto Boss Quest","Auto Sea Event","Auto Chest"}},
    {name="Tộc", icon="♜", keys={"Auto Turn On Buso","Auto Turn On Race V3","Auto Turn On Race V4"}},
    {name="Vật Phẩm", icon="◆", keys={"Auto Store Fruit","Teleport To Fruit","Teleport To Fruit Natural Only"}},
    {name="PvP", icon="✦", keys={"Auto Aimbot","Kill Aura Only Raid And Volcano"}},
    {name="Thuyền", icon="⌁", keys={"Fly Boat","Fly Height","Speed Boat Auto Drive","ESP Boat"}},
    {name="ESP", icon="◎", keys={"ESP Player","ESP NPC","ESP Sword"}},
    {name="Người Chơi", icon="♟", keys={"Change WalkSpeed","Input WalkSpeed","Change JumpPower","Input JumpPower","Noclip"}},
    {name="Cài Đặt", icon="⚙", keys={"UI Scale Percent"}},
    {name="Thông Tin", icon="ⓘ", keys={}}
}

-- ==========================================
-- 2. FIX LAG & RAINBOW
-- ==========================================
local FixLag = { active = false, saved = {}, oldQuality = nil, addedConnection = nil }
local function rememberAndReduce(obj)
    if FixLag.saved[obj] then return end
    local state = {}
    pcall(function()
        if obj:IsA("BasePart") then
            state.CastShadow = obj.CastShadow
            obj.CastShadow = false
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
            state.Enabled = obj.Enabled
            obj.Enabled = false
        elseif obj:IsA("PostEffect") then
            state.Enabled = obj.Enabled
            obj.Enabled = false
        end
    end)
    if next(state) then FixLag.saved[obj] = state end
end
function FixLag.enable()
    if FixLag.active then return end
    FixLag.active = true
    getgenv().WokongSys.FixLagMode = true
    pcall(function()
        FixLag.oldQuality = settings().Rendering.QualityLevel
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    end)
    pcall(function()
        FixLag.oldShadows = Lighting.GlobalShadows
        FixLag.oldFog = Lighting.FogEnd
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
    end)
    for _, obj in ipairs(Workspace:GetDescendants()) do rememberAndReduce(obj) end
    for _, obj in ipairs(Lighting:GetDescendants()) do rememberAndReduce(obj) end
    FixLag.addedConnection = Workspace.DescendantAdded:Connect(function(obj)
        if FixLag.active then task.defer(function() if FixLag.active and obj.Parent then rememberAndReduce(obj) end end) end
    end)
end
function FixLag.disable()
    if not FixLag.active then return end
    FixLag.active = false
    getgenv().WokongSys.FixLagMode = false
    if FixLag.addedConnection then FixLag.addedConnection:Disconnect(); FixLag.addedConnection = nil end
    for obj, state in pairs(FixLag.saved) do
        if obj and obj.Parent then
            pcall(function()
                for property, value in pairs(state) do obj[property] = value end
            end)
        end
        FixLag.saved[obj] = nil
    end
    pcall(function()
        if FixLag.oldQuality then settings().Rendering.QualityLevel = FixLag.oldQuality end
        if FixLag.oldShadows ~= nil then Lighting.GlobalShadows = FixLag.oldShadows end
        if FixLag.oldFog ~= nil then Lighting.FogEnd = FixLag.oldFog end
    end)
end

local Rainbow = { objs = {} }
function Rainbow.register(obj, prop) table.insert(Rainbow.objs, {obj=obj, prop=prop or "TextColor3"}) end
task.spawn(function()
    local hue = 0
    while true do
        task.wait(0.08)
        if getgenv().WokongSys.RainbowMode then
            hue = (hue + 0.01) % 1
            local color = Color3.fromHSV(hue, 0.8, 1)
            for _, entry in ipairs(Rainbow.objs) do
                pcall(function()
                    if entry.obj and entry.obj.Parent then entry.obj[entry.prop] = color end
                end)
            end
        end
    end
end)

-- ==========================================
-- 3. LOGIC MODULES
-- ==========================================
local function getChar() return player.Character or player.CharacterAdded:Wait() end
local function getHRP() local c = getChar(); return c:FindFirstChild("HumanoidRootPart") end
local function getHum() local c = getChar(); return c:FindFirstChildOfClass("Humanoid") end
local function getLevel() local ok, l = pcall(function() return player.Data.Level.Value end); return ok and l or 1 end
local function getRemotes()
    local rs = ReplicatedStorage
    local direct = rs:FindFirstChild("CommF_")
    if direct and direct:IsA("RemoteFunction") then return direct end
    local folder = rs:FindFirstChild("Remotes")
    local nested = folder and folder:FindFirstChild("CommF_")
    if nested and nested:IsA("RemoteFunction") then return nested end
    return nil
end
local function teleportTo(pos) local hrp = getHRP(); if hrp then hrp.CFrame = CFrame.new(pos + Vector3.new(0, 5, 0)) end end

local function getMobsInRadius(radius)
    local hrp = getHRP(); if not hrp then return {} end
    local list = {}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and obj ~= getChar() then
            local ok, pos = pcall(function() return obj:GetPivot().Position end)
            if ok and pos and (pos - hrp.Position).Magnitude <= radius then
                if not Players:GetPlayerFromCharacter(obj) then table.insert(list, obj) end
            end
        end
    end
    return list
end
local function attackMob(mob)
    local hrp = getHRP(); if not hrp or not mob then return end
    local ok, pos = pcall(function() return mob:GetPivot().Position end)
    if not ok then return end
    hrp.CFrame = CFrame.new(pos + Vector3.new(0, 5, 0))
    local tool = getChar():FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
    pcall(function()
        VirtualUser:Button1Down(Vector2.new(0.5, 0.5))
        task.wait(0.1)
        VirtualUser:Button1Up(Vector2.new(0.5, 0.5))
    end)
end

-- ==========================================
-- AUTO FARM LEVEL - THREE SEAS
-- Tween movement + rotating Melee/Sword/Gun + M1/skills
-- Quest progression data: regular leveling quests.
-- ==========================================

local Farm = {
    Running = false,
    CurrentTween = nil,
    LastQuestRequest = 0,
    LastSkillUse = 0,
    WeaponIndex = 0,
    CurrentTarget = nil,
    ActiveQuestKey = nil,
    Status = "Idle"
}

-- Quest rows use the game's StartQuest quest-id and stage.
-- Boss quests are intentionally skipped in this leveling route.
local QUEST_GUIDE = {
    -- SEA 1
    {0,    "First",  "BanditQuest1",       1, "Bandit"},
    {0,    "First",  "MarineQuest",        1, "Trainee"},
    {10,   "First",  "JungleQuest",        1, "Monkey"},
    {15,   "First",  "JungleQuest",        2, "Gorilla"},
    {30,   "First",  "BuggyQuest1",        1, "Pirate"},
    {40,   "First",  "BuggyQuest1",        2, "Brute"},
    {60,   "First",  "DesertQuest",        1, "Desert Bandit"},
    {75,   "First",  "DesertQuest",        2, "Desert Officer"},
    {90,   "First",  "SnowQuest",          1, "Snow Bandit"},
    {100,  "First",  "SnowQuest",          2, "Snowman"},
    {120,  "First",  "MarineQuest2",       1, "Chief Petty Officer"},
    {150,  "First",  "SkyQuest",           1, "Sky Bandit"},
    {175,  "First",  "SkyQuest",           2, "Dark Master"},
    {190,  "First",  "PrisonerQuest",      1, "Prisoner"},
    {210,  "First",  "PrisonerQuest",      2, "Dangerous Prisoner"},
    {250,  "First",  "ColosseumQuest",     1, "Toga Warrior"},
    {275,  "First",  "ColosseumQuest",     2, "Gladiator"},
    {300,  "First",  "MagmaQuest",         1, "Military Soldier"},
    {325,  "First",  "MagmaQuest",         2, "Military Spy"},
    {375,  "First",  "FishmanQuest",       1, "Fishman Warrior"},
    {400,  "First",  "FishmanQuest",       2, "Fishman Commando"},
    {450,  "First",  "SkyExp1Quest",       1, "God's Guard"},
    {475,  "First",  "SkyExp1Quest",       2, "Shanda"},
    {525,  "First",  "SkyExp2Quest",       1, "Royal Squad"},
    {550,  "First",  "SkyExp2Quest",       2, "Royal Soldier"},
    {625,  "First",  "FountainQuest",      1, "Galley Pirate"},
    {650,  "First",  "FountainQuest",      2, "Galley Captain"},

    -- SEA 2
    {700,  "Second", "Area1Quest",         1, "Raider"},
    {725,  "Second", "Area1Quest",         2, "Mercenary"},
    {775,  "Second", "Area2Quest",         1, "Swan Pirate"},
    {800,  "Second", "Area2Quest",         2, "Factory Staff"},
    {875,  "Second", "MarineQuest3",       1, "Marine Lieutenant"},
    {900,  "Second", "MarineQuest3",       2, "Marine Captain"},
    {950,  "Second", "ZombieQuest",        1, "Zombie"},
    {975,  "Second", "ZombieQuest",        2, "Vampire"},
    {1000, "Second", "SnowMountainQuest",  1, "Snow Trooper"},
    {1050, "Second", "SnowMountainQuest",  2, "Winter Warrior"},
    {1100, "Second", "IceSideQuest",       1, "Lab Subordinate"},
    {1125, "Second", "IceSideQuest",       2, "Horned Warrior"},
    {1175, "Second", "FireSideQuest",      1, "Magma Ninja"},
    {1200, "Second", "FireSideQuest",      2, "Lava Pirate"},
    {1250, "Second", "ShipQuest1",         1, "Ship Deckhand"},
    {1275, "Second", "ShipQuest1",         2, "Ship Engineer"},
    {1300, "Second", "ShipQuest2",         1, "Ship Steward"},
    {1325, "Second", "ShipQuest2",         2, "Ship Officer"},
    {1350, "Second", "FrostQuest",         1, "Arctic Warrior"},
    {1375, "Second", "FrostQuest",         2, "Snow Lurker"},
    {1425, "Second", "ForgottenQuest",     1, "Sea Soldier"},
    {1450, "Second", "ForgottenQuest",     2, "Water Fighter"},

    -- SEA 3
    {1500, "Third",  "PiratePortQuest",    1, "Pirate Millionaire"},
    {1525, "Third",  "PiratePortQuest",    2, "Pistol Billionaire"},
    {1575, "Third",  "DragonCrewQuest",    1, "Dragon Crew Warrior"},
    {1600, "Third",  "DragonCrewQuest",    2, "Dragon Crew Archer"},
    {1625, "Third",  "VenomCrewQuest",     1, "Hydra Enforcer"},
    {1650, "Third",  "VenomCrewQuest",     2, "Venomous Assailant"},
    {1700, "Third",  "MarineTreeIsland",   1, "Marine Commodore"},
    {1725, "Third",  "MarineTreeIsland",   2, "Marine Rear Admiral"},
    {1775, "Third",  "DeepForestIsland3",  1, "Fishman Raider"},
    {1800, "Third",  "DeepForestIsland3",  2, "Fishman Captain"},
    {1825, "Third",  "DeepForestIsland",   1, "Forest Pirate"},
    {1850, "Third",  "DeepForestIsland",   2, "Mythological Pirate"},
    {1900, "Third",  "DeepForestIsland2",  1, "Jungle Pirate"},
    {1925, "Third",  "DeepForestIsland2",  2, "Musketeer Pirate"},
    {1975, "Third",  "HauntedQuest1",      1, "Reborn Skeleton"},
    {2000, "Third",  "HauntedQuest1",      2, "Living Zombie"},
    {2025, "Third",  "HauntedQuest2",      1, "Demonic Soul"},
    {2050, "Third",  "HauntedQuest2",      2, "Possessed Mummy"},
    {2075, "Third",  "NutsIslandQuest",    1, "Peanut Scout"},
    {2100, "Third",  "NutsIslandQuest",    2, "Peanut President"},
    {2125, "Third",  "IceCreamIslandQuest",1, "Ice Cream Chef"},
    {2150, "Third",  "IceCreamIslandQuest",2, "Ice Cream Commander"},
    {2200, "Third",  "CakeQuest1",         1, "Cookie Crafter"},
    {2225, "Third",  "CakeQuest1",         2, "Cake Guard"},
    {2250, "Third",  "CakeQuest2",         1, "Baking Staff"},
    {2275, "Third",  "CakeQuest2",         2, "Head Baker"},
    {2300, "Third",  "ChocQuest1",         1, "Cocoa Warrior"},
    {2325, "Third",  "ChocQuest1",         2, "Chocolate Bar Battler"},
    {2350, "Third",  "ChocQuest2",         1, "Sweet Thief"},
    {2375, "Third",  "ChocQuest2",         2, "Candy Rebel"},
    {2400, "Third",  "CandyQuest1",        1, "Candy Pirate"},
    {2425, "Third",  "CandyQuest1",        2, "Snow Demon"},
    {2450, "Third",  "TikiQuest1",          1, "Isle Outlaw"},
    {2475, "Third",  "TikiQuest1",          2, "Island Boy"},
    {2500, "Third",  "TikiQuest2",          1, "Sun-kissed Warrior"},
    {2525, "Third",  "TikiQuest2",          2, "Isle Champion"},
    {2550, "Third",  "TikiQuest3",          1, "Serpent Hunter"},
    {2575, "Third",  "TikiQuest3",          2, "Skull Slayer"}
}

local function getSeaName()
    local place = game.PlaceId
    if place == 2753915549 then return "First" end
    if place == 4442272183 then return "Second" end
    if place == 7449423635 then return "Third" end

    local level = getLevel()
    if level >= 1500 then return "Third" end
    if level >= 700 then return "Second" end
    return "First"
end

local function getQuestForLevel()
    local sea = getSeaName()
    local level = getLevel()

    if sea == "First" and level < 10 then
        local teamName = player.Team and player.Team.Name or ""
        local starterTarget = string.find(string.lower(teamName), "marine", 1, true) and "Trainee" or "Bandit"
        for _, row in ipairs(QUEST_GUIDE) do
            if row[2] == "First" and row[5] == starterTarget then return row end
        end
    end

    if sea == "Third" and level > 2800 then
        return nil -- Hidden levels 2800+ require Island Secrets, not ordinary quest farming.
    end

    local selected = nil
    for _, row in ipairs(QUEST_GUIDE) do
        if row[2] == sea and level >= row[1] then
            selected = row
        end
    end

    -- Submerged Island is an optional late-game route requiring a separate unlock.
    -- Until the player has entered it, the Tiki Outpost Skull Slayer quest remains
    -- a valid fallback for levels 2600-2799.
    return selected
end

local function getQuestRemote()
    return getRemotes()
end

local function isQuestVisible()
    local pg = player:FindFirstChild("PlayerGui")
    local main = pg and pg:FindFirstChild("Main")
    local quest = main and main:FindFirstChild("Quest")
    return quest and quest.Visible == true
end

local function questTextContains(target)
    local pg = player:FindFirstChild("PlayerGui")
    local main = pg and pg:FindFirstChild("Main")
    local quest = main and main:FindFirstChild("Quest")
    if not quest then return false end

    for _, obj in ipairs(quest:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            if string.find(string.lower(obj.Text), string.lower(target), 1, true) then
                return true
            end
        end
    end
    return false
end

local function findQuestMob(targetName)
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end

    local hrp = getHRP()
    local best, bestDistance = nil, math.huge

    for _, mob in ipairs(enemies:GetChildren()) do
        if mob:IsA("Model") and string.find(string.lower(mob.Name), string.lower(targetName), 1, true) then
            local hum = mob:FindFirstChildOfClass("Humanoid")
            local root = mob:FindFirstChild("HumanoidRootPart")
            if hum and root and hum.Health > 0 then
                local distance = hrp and (root.Position - hrp.Position).Magnitude or 0
                if distance < bestDistance then
                    best, bestDistance = mob, distance
                end
            end
        end
    end

    return best
end


-- World-boss rotation: these are boss targets, not StartQuest missions.
-- The script hunts a boss only when it is currently spawned and its level gate is met.
local BOSS_GUIDE = {
    {200,  "First",  "Saber Expert"},
    {220,  "First",  "Warden"},
    {230,  "First",  "Chief Warden"},
    {240,  "First",  "Swan"},
    {350,  "First",  "Magma Admiral"},
    {425,  "First",  "Fishman Lord"},
    {500,  "First",  "Wysper"},
    {575,  "First",  "Thunder God"},
    {675,  "First",  "Cyborg"},
    {700,  "Second", "Diamond"},
    {750,  "Second", "Jeremy"},
    {850,  "Second", "Fajita"},
    {1000, "Second", "Don Swan"},
    {1150, "Second", "Smoke Admiral"},
    {1400, "Second", "Awakened Ice Admiral"},
    {1475, "Second", "Tide Keeper"},
    {1550, "Third",  "Stone"},
    {1675, "Third",  "Island Empress"},
    {1750, "Third",  "Kilo Admiral"},
    {1875, "Third",  "Captain Elephant"},
    {1950, "Third",  "Beautiful Pirate"},
    {2175, "Third",  "Cake Queen"}
}

local function findEligibleBoss()
    local sea, level = getSeaName(), getLevel()
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end

    -- Prefer the highest-level boss the player currently qualifies for.
    local eligible = {}
    for _, row in ipairs(BOSS_GUIDE) do
        if row[2] == sea and level >= row[1] then
            table.insert(eligible, row[3])
        end
    end

    local hrp = getHRP()
    local best, bestDistance = nil, math.huge
    for _, bossName in ipairs(eligible) do
        for _, mob in ipairs(enemies:GetChildren()) do
            if mob:IsA("Model") and mob.Name == bossName then
                local hum = mob:FindFirstChildOfClass("Humanoid")
                local root = mob:FindFirstChild("HumanoidRootPart")
                if hum and root and hum.Health > 0 then
                    local distance = hrp and (root.Position - hrp.Position).Magnitude or 0
                    if distance < bestDistance then
                        best, bestDistance = mob, distance
                    end
                end
            end
        end
    end
    return best
end

local function tweenTo(targetCFrame)
    local root = getHRP()
    if not root then return false end

    if Farm.CurrentTween then
        pcall(function() Farm.CurrentTween:Cancel() end)
        Farm.CurrentTween = nil
    end

    local distance = (root.Position - targetCFrame.Position).Magnitude
    if distance < 8 then return true end

    local speed = math.max(50, tonumber(getgenv().Config["Farm Tween Speed"]) or 250)
    local duration = math.clamp(distance / speed, 0.15, 12)

    local tween = TweenService:Create(
        root,
        TweenInfo.new(duration, Enum.EasingStyle.Linear),
        {CFrame = targetCFrame}
    )

    Farm.CurrentTween = tween
    tween:Play()
    local started = os.clock()

    while tween.PlaybackState == Enum.PlaybackState.Playing
        and (getgenv().Config["Level Farm"] or getgenv().Config["Attack"])
        and getgenv().WokongSys.LogicEnabled
        and os.clock() - started < duration + 1 do
        task.wait(0.05)
    end

    return true
end

local function requestQuest(quest)
    if not quest then return false end
    if os.clock() - Farm.LastQuestRequest < 3 then return false end

    local remote = getQuestRemote()
    if not remote then
        Farm.Status = "CommF_ remote not found"
        return false
    end

    Farm.LastQuestRequest = os.clock()
    Farm.Status = "Changing quest: " .. quest[5]

    -- Replace any previous mission before requesting the level-appropriate one.
    -- Do not inspect quest objective text here because it may be localized.
    if isQuestVisible() then
        local abandonOK = pcall(function()
            remote:InvokeServer("AbandonQuest")
        end)
        if not abandonOK then
            Farm.Status = "Could not abandon previous quest"
            return false
        end
        task.wait(0.35)
    end

    local ok, result = pcall(function()
        return remote:InvokeServer("StartQuest", quest[3], quest[4])
    end)

    if not ok or result == false then
        Farm.Status = "StartQuest failed: " .. quest[5]
        return false
    end

    -- Wait for PlayerGui to replicate before reporting a successful accept.
    local deadline = os.clock() + 2.5
    repeat
        if isQuestVisible() then
            Farm.Status = "Quest accepted: " .. quest[5]
            return true
        end
        task.wait(0.15)
    until os.clock() >= deadline

    Farm.Status = "Quest request sent; waiting for quest UI"
    return false
end

local function getWeaponTools()
    local character = getChar()
    local backpack = player:FindFirstChild("Backpack")
    local found = {}

    for _, category in ipairs({"Melee", "Sword", "Gun", "Blox Fruit"}) do
        local toolFound, dragonstormFound = nil, nil
        for _, container in ipairs({character, backpack}) do
            if container then
                for _, tool in ipairs(container:GetChildren()) do
                    if tool:IsA("Tool") and tool.ToolTip == category then
                        local isDragonstorm = string.find(string.lower(tool.Name), "dragonstorm", 1, true) ~= nil
                        if category == "Gun" and isDragonstorm then
                            if getgenv().Config["Allow Dragonstorm Attack"] then dragonstormFound = tool end
                        elseif not toolFound then
                            toolFound = tool
                        end
                    end
                end
            end
        end
        if category == "Gun" and dragonstormFound then toolFound = dragonstormFound end
        if toolFound then found[category] = toolFound end
    end

    return found
end

local function equipFarmWeapon(category)
    local tools = getWeaponTools()
    local tool = tools[category]
    local humanoid = getHum()

    if not tool or not humanoid then return nil end

    if tool.Parent ~= getChar() then
        pcall(function() humanoid:EquipTool(tool) end)
        task.wait(0.15)
    end

    if tool.Parent == getChar() then return tool end
    return nil
end

local function useFarmSkills(category)
    if getgenv().Config["Farm Attack Mode"] ~= "All" then return end
    if category == "Blox Fruit" and not getgenv().Config["Allow Attack M1 Fruits"] then return end
    if os.clock() - Farm.LastSkillUse < 1.2 then return end

    local selected = getgenv().Config["Select Skills " .. category]
    if type(selected) ~= "table" then return end

    Farm.LastSkillUse = os.clock()

    for _, key in ipairs({"Z", "X", "C", "V", "F"}) do
        if selected[key] then
            local keyCode = Enum.KeyCode[key]
            if keyCode then
                pcall(function()
                    VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
                    task.wait(0.08)
                    VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
                end)
                task.wait(0.12)
            end
        end
    end
end

local ensureHakiForAttack -- forward declaration; implemented below
local function attackWithCategory(mob, category)
    local mobRoot = mob and mob:FindFirstChild("HumanoidRootPart")
    local mobHum = mob and mob:FindFirstChildOfClass("Humanoid")
    if not mobRoot or not mobHum or mobHum.Health <= 0 then return end

    local offsetY = tonumber(getgenv().Config["Farm Offset Y"]) or 15
    local root = getHRP()
    if not root then return end

    local goal = mobRoot.CFrame * CFrame.new(0, offsetY, 0)
    if (root.Position - goal.Position).Magnitude > 12 then
        tweenTo(goal)
    end

    local tool = equipFarmWeapon(category)
    if not tool then
        Farm.Status = "No " .. category .. " weapon equipped"
        return
    end

    -- One shared Haki guard covers Level Farm and standalone Attack.
    ensureHakiForAttack()

    -- Aim the camera toward the selected NPC before M1/shot activation.
    pcall(function()
        local camera = Workspace.CurrentCamera
        if camera then
            camera.CFrame = CFrame.lookAt(camera.CFrame.Position, mobRoot.Position)
        end
    end)

    local attackMode = getgenv().Config["Farm Attack Mode"]
    local canUseM1 = attackMode == "All" or attackMode == "M1"
    if category == "Blox Fruit" and not getgenv().Config["Allow Attack M1 Fruits"] then
        canUseM1 = false
    end
    if category == "Gun" and string.find(string.lower(tool.Name), "dragonstorm", 1, true)
        and not getgenv().Config["Allow Dragonstorm Attack"] then
        canUseM1 = false
    end

    if canUseM1 then
        pcall(function() tool:Activate() end)
        if getgenv().Config["Double Attack"] then
            task.wait(0.09)
            -- Recheck target/tool state before the second activation.
            if tool.Parent == getChar() and mobHum.Health > 0 then
                pcall(function() tool:Activate() end)
            end
        end
    end

    useFarmSkills(category)
end

-- Bring nearby NPCs belonging to the current quest close to the selected target.
-- This is a client-side convenience only; the game server may reject NPC movement.
local function bringQuestMobs(target)
    if not getgenv().Config["Bring Mob"] or not target then return 0 end
    local enemies = Workspace:FindFirstChild("Enemies")
    local anchorRoot = target:FindFirstChild("HumanoidRootPart")
    local playerRoot = getHRP()
    if not enemies or not anchorRoot or not playerRoot then return 0 end

    local maxBring = math.clamp(tonumber(getgenv().Config["Bring Mob Count"]) or 2, 1, 12)
    local radius = math.clamp(tonumber(getgenv().Config["Farm Distance"]) or 300, 50, 1200)
    local brought = 0

    for _, npc in ipairs(enemies:GetChildren()) do
        if brought >= maxBring then break end
        if npc ~= target and npc:IsA("Model")
            and string.find(string.lower(npc.Name), string.lower(target.Name), 1, true) then
            local hum = npc:FindFirstChildOfClass("Humanoid")
            local root = npc:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and root
                and (root.Position - playerRoot.Position).Magnitude <= radius then
                brought = brought + 1
                local slot = brought - 1
                local offset = CFrame.new((slot % 3) * 4, 0, math.floor(slot / 3) * 4)
                pcall(function()
                    root.CFrame = anchorRoot.CFrame * offset
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.AssemblyAngularVelocity = Vector3.zero
                end)
            end
        end
    end
    return brought
end

-- Auto Haki shared guard: Buso is a toggle remote, so request it only once
-- per character and only when the game has not replicated HasBuso yet.
local busoCharacter = nil
local busoRequestedForCharacter = false

local function hasBuso(character)
    if not character then return false end
    return character:FindFirstChild("HasBuso") ~= nil
        or character:FindFirstChild("HasBuso", true) ~= nil
end

ensureHakiForAttack = function()
    if not getgenv().Config["Auto Turn On Buso"] then return end

    local character = getChar()
    if not character then return end

    if busoCharacter ~= character then
        busoCharacter = character
        busoRequestedForCharacter = false
    end

    if hasBuso(character) then
        busoRequestedForCharacter = true
        return
    end

    if busoRequestedForCharacter then return end
    -- Set the guard before invoking to prevent duplicate calls from Farm/Heartbeat.
    busoRequestedForCharacter = true

    task.spawn(function()
        local remote = getRemotes()
        if not remote then
            if busoCharacter == character then
                busoRequestedForCharacter = false
            end
            return
        end

        local ok = pcall(function()
            remote:InvokeServer("Buso")
        end)

        if not ok and busoCharacter == character then
            -- A single delayed retry only if the first remote call failed.
            task.wait(2)
            if busoCharacter == character and not hasBuso(character) then
                local retryRemote = getRemotes()
                if retryRemote then
                    pcall(function() retryRemote:InvokeServer("Buso") end)
                end
            end
        end
    end)
end

local function attackTarget(mob)
    if getgenv().Config["Bring Mob"] then
        bringQuestMobs(mob)
    end
    local mode = getgenv().Config["Farm Weapon Mode"] or "Rotate"
    local categories = {"Melee", "Sword", "Gun"}
    if getgenv().Config["Allow Attack M1 Fruits"] then
        table.insert(categories, "Blox Fruit")
    end
    if mode ~= "Rotate" then
        categories = {mode}
    end

    for _, category in ipairs(categories) do
        if not getgenv().Config["Level Farm"] then break end

        local hum = mob and mob:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then break end

        attackWithCategory(mob, category)
        task.wait(0.18)
    end
end

function Farm.start()
    if Farm.Running then return end
    Farm.Running = true
    Farm.ActiveQuestKey = nil
    Farm.Status = "Starting"

    task.spawn(function()
        while Farm.Running do
            if not getgenv().Config["Level Farm"] or not getgenv().WokongSys.LogicEnabled then
                Farm.Status = "Paused"
                if Farm.CurrentTween then
                    pcall(function() Farm.CurrentTween:Cancel() end)
                    Farm.CurrentTween = nil
                end
                task.wait(0.5)
            else
                -- Boss hunt is interleaved with the normal quest route.
                -- Every four normal target defeats, try one currently spawned eligible boss.
                if getgenv().Config["Auto Boss Quest"] and Farm.BossDue then
                    local boss = findEligibleBoss()
                    if boss then
                        Farm.CurrentTarget = boss
                        Farm.LastBossName = boss.Name
                        Farm.Status = "Boss rotation: " .. boss.Name
                        attackTarget(boss)
                        local bossHum = boss:FindFirstChildOfClass("Humanoid")
                        if not bossHum or bossHum.Health <= 0 then
                            Farm.BossDue = false
                        else
                            task.wait(0.5)
                        end
                    else
                        Farm.Status = "Boss rotation: waiting for eligible boss"
                        -- Do not block leveling when no eligible boss is spawned.
                        Farm.BossDue = false
                        task.wait(0.25)
                    end
                else
                    local quest = getQuestForLevel()

                    if not quest then
                        Farm.ActiveQuestKey = nil
                        Farm.Status = "No quest data for this Sea/Level"
                        task.wait(1)
                    else
                        -- Do not use English quest-GUI text to decide whether to farm.
                        -- Roblox may localize the objective text, which previously caused
                        -- the script to abandon/reaccept the same quest and never attack.
                        local questKey = table.concat({quest[2], quest[3], tostring(quest[4]), quest[5]}, ":")
                        local questVisible = isQuestVisible()

                        if not questVisible then
                            Farm.ActiveQuestKey = nil
                        end

                        if Farm.ActiveQuestKey ~= questKey then
                            Farm.Status = "Accepting quest: " .. quest[5]
                            if requestQuest(quest) then
                                Farm.ActiveQuestKey = questKey
                                Farm.CurrentTarget = nil
                                Farm.Status = "Quest accepted - finding " .. quest[5]
                            end
                            task.wait(0.6)
                        elseif not questVisible then
                            Farm.Status = "Quest UI not visible - retrying"
                            task.wait(0.5)
                        else
                            -- Count the previous quest target after it dies.
                            local previousTarget = Farm.CurrentTarget
                            if previousTarget and previousTarget.Name
                                and string.find(string.lower(previousTarget.Name), string.lower(quest[5]), 1, true) then
                                local previousHum = previousTarget:FindFirstChildOfClass("Humanoid")
                                if previousHum and previousHum.Health <= 0 then
                                    Farm.NormalKills = (Farm.NormalKills or 0) + 1
                                    Farm.CurrentTarget = nil
                                    if getgenv().Config["Auto Boss Quest"] and Farm.NormalKills >= 4 then
                                        Farm.NormalKills = 0
                                        Farm.BossDue = true
                                    end
                                end
                            end

                            local mob = findQuestMob(quest[5])
                            if mob then
                                Farm.CurrentTarget = mob
                                Farm.Status = "Farming: " .. quest[5]
                                attackTarget(mob)
                            else
                                Farm.Status = "Quest active - waiting for " .. quest[5]
                                task.wait(0.7)
                            end
                        end
                    end
                end
            end
        end
    end)
end

function Farm.stop()
    Farm.Running = false
    Farm.Status = "Stopped"
    if Farm.CurrentTween then
        pcall(function() Farm.CurrentTween:Cancel() end)
        Farm.CurrentTween = nil
    end
end

function Farm.startAura()
    RunService.Heartbeat:Connect(function()
        if not getgenv().Config["Aura Farm"] then return end
        for _, mob in ipairs(getMobsInRadius(getgenv().Config["Distance Farm Aura"] or 300)) do
            attackMob(mob)
        end
    end)
end

getgenv().WokongAutoFarm = Farm

-- Standalone Attack toggle: attacks the nearest living NPC with Melee, Sword and Gun.
-- It runs independently from Level Farm and never selects player characters.
local AttackController = { Running = true, Target = nil, WeaponIndex = 0 }
local function findNearestAttackMob()
    local enemies = Workspace:FindFirstChild("Enemies")
    local root = getHRP()
    if not enemies or not root then return nil end
    local nearest, nearestDistance = nil, math.huge
    for _, mob in ipairs(enemies:GetChildren()) do
        if mob:IsA("Model") then
            local hum = mob:FindFirstChildOfClass("Humanoid")
            local mobRoot = mob:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and mobRoot then
                local distance = (mobRoot.Position - root.Position).Magnitude
                if distance < nearestDistance then
                    nearest, nearestDistance = mob, distance
                end
            end
        end
    end
    return nearest
end

task.spawn(function()
    local categories = {"Melee", "Sword", "Gun"}
    while AttackController.Running do
        if getgenv().Config["Allow Attack M1 Fruits"] then
            categories[4] = "Blox Fruit"
        else
            categories[4] = nil
        end
        if getgenv().Config["Attack"] and getgenv().WokongSys.LogicEnabled
            and not getgenv().Config["Level Farm"] then
            AttackController.WeaponIndex = AttackController.WeaponIndex % #categories
            local target = findNearestAttackMob()
            AttackController.Target = target
            if target then
                local hum = target:FindFirstChildOfClass("Humanoid")
                local mobRoot = target:FindFirstChild("HumanoidRootPart")
                local playerRoot = getHRP()
                if hum and hum.Health > 0 and mobRoot and playerRoot then
                    local offsetY = tonumber(getgenv().Config["Farm Offset Y"]) or 15
                    local attackPosition = (mobRoot.CFrame * CFrame.new(0, offsetY, 0)).Position
                    local distanceToAttackPosition = (playerRoot.Position - attackPosition).Magnitude
                    if getgenv().Config["Attack Only When Near"] and distanceToAttackPosition > 18 then
                        -- Approach first; do not activate weapons until within attack range.
                        tweenTo(CFrame.new(attackPosition))
                        task.wait(0.25)
                    else
                        local category = categories[AttackController.WeaponIndex + 1]
                        attackWithCategory(target, category)
                        AttackController.WeaponIndex = (AttackController.WeaponIndex + 1) % #categories
                        task.wait(0.2)
                    end
                else
                    task.wait(0.25)
                end
            else
                task.wait(0.4)
            end
        else
            task.wait(0.25)
        end
    end
end)

-- Race activation controller: uses the game's normal keyboard abilities, never a guessed remote.
-- V3 is T and V4 transformation is Y. Cooldowns prevent repeated key spam.
local RaceController = { LastV3 = 0, LastV4 = 0, Running = true }
local function pressRaceKey(keyName)
    local keyCode = Enum.KeyCode[keyName]
    if not keyCode then return false end
    local ok = pcall(function()
        VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
        task.wait(0.08)
        VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
    end)
    return ok
end
local function getCombatTargetForRace()
    local target = Farm.CurrentTarget or AttackController.Target
    if target and target.Parent then
        local hum = target:FindFirstChildOfClass("Humanoid")
        local root = target:FindFirstChild("HumanoidRootPart")
        local playerRoot = getHRP()
        if hum and hum.Health > 0 and root and playerRoot
            and (root.Position - playerRoot.Position).Magnitude <= 100 then
            return target
        end
    end
    return nil
end

task.spawn(function()
    while RaceController.Running do
        task.wait(0.5)
        local active = getgenv().WokongSys.LogicEnabled
            and (getgenv().Config["Level Farm"] or getgenv().Config["Attack"])
        local target = active and getCombatTargetForRace() or nil
        if target then
            local now = os.clock()
            -- V4 gets priority; V3 runs when V4 automation is disabled or not enabled.
            if getgenv().Config["Auto Turn On Race V4"] and now - RaceController.LastV4 >= 30 then
                RaceController.LastV4 = now
                pressRaceKey("Y")
            elseif getgenv().Config["Auto Turn On Race V3"] and now - RaceController.LastV3 >= 12 then
                RaceController.LastV3 = now
                pressRaceKey("T")
            end
        end
    end
end)

local Combat = { Target = nil, FOV = 300, Smoothness = 0.15, Part = "Head", Predict = true }
local function isValidTarget(plr)
    if not plr or plr == player then return false end
    local char = plr.Character; if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    if not char:FindFirstChild("HumanoidRootPart") then return false end
    if player.Team and plr.Team == player.Team then return false end
    return true
end
function Combat.startAimbot()
    RunService.RenderStepped:Connect(function()
        if not getgenv().Config["Auto Aimbot"] then Combat.Target = nil; return end
        local cam = Workspace.CurrentCamera; local center = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
        local best, bestDist = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if isValidTarget(plr) then
                local char = plr.Character
                local part = char:FindFirstChild(Combat.Part) or char:FindFirstChild("HumanoidRootPart")
                if part then
                    local sp, onScreen = cam:WorldToViewportPoint(part.Position)
                    if onScreen then
                        local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                        if d < bestDist and d <= Combat.FOV then best, bestDist = plr, d end
                    end
                end
            end
        end
        Combat.Target = best
        if Combat.Target then
            local part = Combat.Target.Character:FindFirstChild(Combat.Part) or Combat.Target.Character:FindFirstChild("HumanoidRootPart")
            if part then
                local vel = part.AssemblyLinearVelocity or Vector3.new()
                local travel = (part.Position - getHRP().Position).Magnitude / 1000
                local goal = CFrame.new(cam.CFrame.Position, part.Position + (vel * travel))
                cam.CFrame = cam.CFrame:Lerp(goal, 1 - Combat.Smoothness)
                local tool = getChar():FindFirstChildOfClass("Tool")
                if tool then pcall(function() tool:Activate() end) end
            end
        end
    end)
end
function Combat.startKillAura()
    RunService.Heartbeat:Connect(function()
        if not getgenv().Config["Kill Aura Only Raid And Volcano"] then return end
        for _, mob in ipairs(getMobsInRadius(150)) do attackMob(mob) end
    end)
end

local PlayerMod = {}
function PlayerMod.start()
    player.CharacterAdded:Connect(function(character)
        busoCharacter = character
        busoRequestedForCharacter = false
    end)
    RunService.Heartbeat:Connect(function()
        local character = getChar()
        local hum = getHum(); if not hum then return end
        if getgenv().Config["Change WalkSpeed"] then hum.WalkSpeed = getgenv().Config["Input WalkSpeed"] or 200 end
        if getgenv().Config["Change JumpPower"] then hum.JumpPower = getgenv().Config["Input JumpPower"] or 200 end
        if getgenv().Config["Noclip"] then
            for _, part in ipairs(character:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end
        end
    end)
end

local ESPMod = { boxes = {}, labels = {} }
local function removeESPLabel(obj)
    local gui = ESPMod.labels[obj]
    if gui then pcall(function() gui:Destroy() end); ESPMod.labels[obj] = nil end
end
local function addESPLabel(obj, adornee, title, color)
    if not obj or not adornee or ESPMod.labels[obj] then return end
    local gui = Instance.new("BillboardGui")
    gui.Name = "WokongESP"; gui.Adornee = adornee
    gui.Size = UDim2.fromOffset(150, 30); gui.StudsOffset = Vector3.new(0, 3, 0)
    gui.AlwaysOnTop = true; gui.MaxDistance = 2500
    local text = Instance.new("TextLabel")
    text.BackgroundTransparency = 1; text.Size = UDim2.fromScale(1, 1)
    text.Font = Enum.Font.GothamBold; text.TextSize = 12; text.TextStrokeTransparency = 0.25
    text.TextColor3 = color; text.Text = title; text.Parent = gui
    gui.Parent = adornee; ESPMod.labels[obj] = gui
end
local function isSwordTool(tool)
    if not tool:IsA("Tool") then return false end
    local n = string.lower(tool.Name)
    return n:find("sword",1,true) or n:find("katana",1,true) or n:find("blade",1,true)
        or n:find("saber",1,true) or n:find("yama",1,true) or n:find("tushita",1,true)
        or n:find("shisui",1,true) or n:find("canvander",1,true)
end
function ESPMod.start()
    RunService.Heartbeat:Connect(function()
        if getgenv().Config["ESP Player"] then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if hrp and not ESPMod.boxes[p.Name] then
                        local box = Instance.new("BoxHandleAdornment")
                        box.Size = Vector3.new(4,6,4); box.Adornee = hrp; box.AlwaysOnTop = true; box.ZIndex = 5
                        box.Transparency = 0.5; box.Color3 = Color3.fromRGB(255,60,60); box.Parent = hrp
                        ESPMod.boxes[p.Name] = box
                    end
                end
            end
        else
            for name, box in pairs(ESPMod.boxes) do
                if box then box:Destroy() end
                ESPMod.boxes[name] = nil
            end
        end
    end)
    task.spawn(function()
        while getgenv().WokongSys.LogicEnabled do
            local wanted = {}
            if getgenv().Config["ESP NPC"] then
                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if obj:IsA("Model") and obj ~= getChar() and not Players:GetPlayerFromCharacter(obj) then
                        local hum = obj:FindFirstChildOfClass("Humanoid")
                        local root = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChildWhichIsA("BasePart")
                        if hum and root and hum.Health > 0 then
                            wanted[obj] = true
                            addESPLabel(obj, root, "NPC • "..obj.Name, Color3.fromRGB(255,190,80))
                        end
                    end
                end
            end
            if getgenv().Config["ESP Boat"] then
                local boats = Workspace:FindFirstChild("Boats")
                if boats then
                    for _, obj in ipairs(boats:GetChildren()) do
                        if obj:IsA("Model") then
                            local part = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
                            if part then
                                wanted[obj] = true
                                addESPLabel(obj, part, "BOAT • "..obj.Name, Color3.fromRGB(80,210,255))
                            end
                        end
                    end
                end
            end
            if getgenv().Config["ESP Sword"] then
                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if isSwordTool(obj) then
                        local part = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart")
                        if part then
                            wanted[obj] = true
                            addESPLabel(obj, part, "SWORD • "..obj.Name, Color3.fromRGB(170,120,255))
                        end
                    end
                end
            end
            for obj in pairs(ESPMod.labels) do
                if not wanted[obj] or not obj.Parent then removeESPLabel(obj) end
            end
            task.wait(1.25)
        end
        for obj in pairs(ESPMod.labels) do removeESPLabel(obj) end
    end)
end

-- Chạy logic ngầm
Farm.start(); Farm.startAura(); Combat.startAimbot(); Combat.startKillAura(); PlayerMod.start(); ESPMod.start()
-- ==========================================
-- 4. LOGIC EVENT / BOAT / FRUIT
-- ==========================================
local Event = {}
function Event.startSea()
    if Event.SeaLoopRunning then return end
    Event.SeaLoopRunning = true
    task.spawn(function()
        while getgenv().WokongSys.LogicEnabled do
            if not getgenv().Config["Auto Sea Event"] then task.wait(0.5); continue end
            local hrp = getHRP(); if not hrp then task.wait(1); continue end
            local best, bestDist = nil, math.huge
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Model") and (obj.Name:find("Sea Beast") or obj.Name:find("Terrorshark") or obj.Name:find("Leviathan")) then
                    local ok, pos = pcall(function() return obj:GetPivot().Position end)
                    if ok then local d = (pos - hrp.Position).Magnitude; if d < bestDist then best, bestDist = obj, d end end
                end
            end
            if best then attackMob(best) else task.wait(1) end
            task.wait(0.2)
        end
        Event.SeaLoopRunning = false
    end)
end
function Event.startChest()
    if Event.ChestLoopRunning then return end
    Event.ChestLoopRunning = true
    task.spawn(function()
        while getgenv().WokongSys.LogicEnabled do
            if not getgenv().Config["Auto Chest"] then task.wait(0.5); continue end
            local hrp = getHRP(); if not hrp then task.wait(1); continue end
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Model") and obj.Name:find("Chest") then
                    local ok, pos = pcall(function() return obj:GetPivot().Position end)
                    if ok and (pos - hrp.Position).Magnitude < 500 then
                        teleportTo(pos); task.wait(0.3)
                        local prompt = obj:FindFirstChildOfClass("ProximityPrompt", true)
                        if prompt then prompt:InputHoldBegin(); task.wait(0.2); prompt:InputHoldEnd() end
                    end
                end
            end
            task.wait(1)
        end
        Event.ChestLoopRunning = false
    end)
end

local Boat = {}
local function getCurrentBoat()
    local hum = getHum(); if not hum then return nil end
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("VehicleSeat") and obj.Occupant == hum then return obj.Parent end
    end
    return nil
end
function Boat.startFly()
    RunService.Heartbeat:Connect(function()
        if not getgenv().Config["Fly Boat"] then return end
        local boat = getCurrentBoat(); if not boat then return end
        local primary = boat.PrimaryPart or boat:FindFirstChildWhichIsA("BasePart"); if not primary then return end
        primary.CFrame = CFrame.new(primary.Position.X, getgenv().Config["Fly Height"] or 100, primary.Position.Z)
        primary.Velocity = Vector3.new(0,0,0)
    end)
end
function Boat.startSpeed()
    RunService.Heartbeat:Connect(function()
        local boat = getCurrentBoat(); if not boat then return end
        local primary = boat.PrimaryPart or boat:FindFirstChildWhichIsA("BasePart"); if not primary then return end
        if getgenv().Config["Speed Boat Auto Drive"] then
            local hum = getHum()
            if hum and hum.SeatPart then
                local bv = primary:FindFirstChild("BodyVelocity") or Instance.new("BodyVelocity", primary)
                bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bv.Velocity = hum.SeatPart.CFrame.LookVector * (getgenv().Config["Speed Boat Auto Drive"] or 300)
            end
        end
    end)
end

local Fruit = {}
local NATURAL_FRUITS = {"Rocket","Spin","Chop","Spring","Bomb","Smoke","Spike","Flame","Falcon","Ice","Sand","Dark","Diamond","Light","Rubber","Barrier","Magma","Door","Quake","Buddha","Love","Spider","Sound","Phoenix","Portal","Rumble","Pain","Blizzard","Gravity","Mammoth","T-Rex","Dough","Shadow","Venom","Control","Spirit","Dragon","Leopard","Kitsune","Yeti","Gas","Snow"}
local function getAllFruits()
    local list = {}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if (obj:IsA("Tool") and obj:FindFirstChild("Handle")) or obj:IsA("Model") then
            if obj.Name:find("Fruit") or obj.Name:find("fruit") then table.insert(list, obj) end
        end
    end
    return list
end
function Fruit.startTeleport()
    if Fruit.TeleportLoopRunning then return end
    Fruit.TeleportLoopRunning = true
    task.spawn(function()
        while getgenv().WokongSys.LogicEnabled do
            if not (getgenv().Config["Teleport To Fruit"] or getgenv().Config["Teleport To Fruit Natural Only"]) then task.wait(0.5); continue end
            local hrp = getHRP(); if not hrp then task.wait(1); continue end
            local best, bestDist = nil, math.huge
            for _, f in ipairs(getAllFruits()) do
                local pos = nil
                if f:IsA("Tool") and f:FindFirstChild("Handle") then pos = f.Handle.Position
                elseif f:IsA("Model") then local ok, p = pcall(function() return f:GetPivot().Position end); if ok then pos = p end end
                if pos then
                    local d = (pos - hrp.Position).Magnitude
                    if d < bestDist then best, bestDist = f, d end
                end
            end
            if best then
                local pos = (best:IsA("Tool") and best.Handle.Position) or (best:IsA("Model") and best:GetPivot().Position)
                if pos then teleportTo(pos); task.wait(0.5) end
                local prompt = best:FindFirstChildOfClass("ProximityPrompt", true)
                if prompt then prompt:InputHoldBegin(); task.wait(0.2); prompt:InputHoldEnd() end
            end
            task.wait(1)
        end
        Fruit.TeleportLoopRunning = false
    end)
end
function Fruit.startStore()
    if Fruit.StoreLoopRunning then return end
    Fruit.StoreLoopRunning = true
    task.spawn(function()
        while getgenv().WokongSys.LogicEnabled do
            if not getgenv().Config["Auto Store Fruit"] then task.wait(0.5); continue end
            local rs = getRemotes()
            if rs then
                local has = false
                for _, t in ipairs(getChar():GetChildren()) do if t:IsA("Tool") and t.Name:find("Fruit") then has = true; break end end
                if has then pcall(function() rs:InvokeServer("StoreFruit", "Inventory") end) end
            end
            task.wait(5)
        end
        Fruit.StoreLoopRunning = false
    end)
end

-- Chạy logic ngầm 2
Event.startSea(); Event.startChest(); Boat.startFly(); Boat.startSpeed(); Fruit.startTeleport(); Fruit.startStore()
-- ==========================================
-- 5. WOKONG BETA RED/BLACK UI (PC + ANDROID)
-- ==========================================
local playerGui = player:WaitForChild("PlayerGui")
local oldGui = playerGui:FindFirstChild("WokongBeta")
if oldGui then oldGui:Destroy() end

local WokongGUI = Instance.new("ScreenGui")
WokongGUI.Name = "WokongBeta"
WokongGUI.ResetOnSpawn = false
WokongGUI.IgnoreGuiInset = true
WokongGUI.DisplayOrder = 100
WokongGUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
WokongGUI.Parent = playerGui

local C = {
    bg=Color3.fromRGB(10,8,12), panel=Color3.fromRGB(19,15,20), card=Color3.fromRGB(28,22,28),
    card2=Color3.fromRGB(36,27,33), red=Color3.fromRGB(235,28,43), red2=Color3.fromRGB(135,12,25),
    white=Color3.fromRGB(248,242,244), muted=Color3.fromRGB(173,158,165), green=Color3.fromRGB(55,205,135)
}
local UI_LANGUAGE = getgenv().Config["Language"] or "Tiếng Việt"
local TRANSLATIONS = {
    ["Trang Chủ"]="Home",["Cài Đặt Farm"]="Farm Settings",["Farm"]="Farm",
    ["Boss & Sự Kiện"]="Boss & Events",["Tộc"]="Race",["Vật Phẩm"]="Items",
    ["PvP"]="PvP",["Thuyền"]="Boat",["ESP"]="ESP",["Người Chơi"]="Player",
    ["Cài Đặt"]="Settings",["Thông Tin"]="Info",
    ["Level Farm"]="Farm Level",["Attack"]="Attack",["Attack Only When Near"]="Attack Only Nearby",
    ["Bring Mob"]="Bring Enemies",["Double Attack"]="Double Attack",
    ["Allow Attack M1 Fruits"]="Allow Fruit M1",["Allow Dragonstorm Attack"]="Dragonstorm Attack",
    ["Farm Weapon Mode"]="Weapon Mode",["Farm Attack Mode"]="Attack Mode",
    ["Farm Distance"]="Farm Distance",["Distance Farm Aura"]="Aura Distance",
    ["Bring Mob Count"]="Enemy Count",["Farm Tween Speed"]="Farm Speed",["Farm Offset Y"]="Farm Height",
    ["Aura Farm"]="Aura Farm",["Auto Boss Quest"]="Auto Boss Quest",["Auto Sea Event"]="Sea Events",
    ["Auto Chest"]="Auto Chest",["Auto Turn On Buso"]="Auto Buso",
    ["Auto Turn On Race V3"]="Race V3",["Auto Turn On Race V4"]="Race V4",
    ["Auto Store Fruit"]="Store Fruits",["Teleport To Fruit"]="Teleport to Fruit",
    ["Teleport To Fruit Natural Only"]="Natural Fruits Only",["Auto Aimbot"]="Auto Aim",
    ["Kill Aura Only Raid And Volcano"]="Raid/Volcano Aura",["Fly Boat"]="Fly Boat",
    ["Fly Height"]="Fly Height",["Speed Boat Auto Drive"]="Boat Auto Speed",
    ["ESP Boat"]="Boat ESP",["ESP Player"]="Player ESP",["ESP NPC"]="NPC ESP",
    ["ESP Sword"]="Sword ESP",["Change WalkSpeed"]="Change Walk Speed",
    ["Input WalkSpeed"]="Walk Speed",["Change JumpPower"]="Change Jump Power",
    ["Input JumpPower"]="Jump Power",["Noclip"]="Noclip",["UI Scale Percent"]="Menu Scale",
    ["Tìm cài đặt..."]="Search settings...",["Đang khởi tạo..."]="Initializing...",
    ["Đã tải cấu hình"]="Config loaded",["Không tìm thấy file cấu hình"]="Config file not found",
    ["WOKONG BETA"]="WOKONG BETA",["Tìm kiếm"]="Search"
}
local function tr(value)
    if UI_LANGUAGE == "English" then return TRANSLATIONS[value] or value end
    return value
end
local function corner(obj, radius)
    local u=Instance.new("UICorner"); u.CornerRadius=UDim.new(0,radius or 8); u.Parent=obj; return u
end
local function stroke(obj, color, thickness, transparency)
    local u=Instance.new("UIStroke"); u.Color=color or C.red; u.Thickness=thickness or 1; u.Transparency=transparency or 0; u.Parent=obj; return u
end
local function label(parent, text, size, pos, fontSize, color, bold)
    local l=Instance.new("TextLabel"); l.BackgroundTransparency=1; l.Text=text; l.Size=size; l.Position=pos
    l.Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham; l.TextSize=fontSize or 12
    l.TextColor3=color or C.white; l.TextXAlignment=Enum.TextXAlignment.Left; l.TextYAlignment=Enum.TextYAlignment.Center
    l.Parent=parent; return l
end

local Main=Instance.new("Frame")
Main.Name="MainPanel"; Main.AnchorPoint=Vector2.new(.5,.5); Main.Position=UDim2.fromScale(.5,.5)
Main.Size=UDim2.new(.76,0,.70,0); Main.BackgroundColor3=C.bg; Main.BorderSizePixel=0; Main.Active=true; Main.Draggable=true; Main.Parent=WokongGUI
corner(Main,15); stroke(Main,C.red,2,0.03)
local sizeLimit=Instance.new("UISizeConstraint"); sizeLimit.MinSize=Vector2.new(280,300); sizeLimit.MaxSize=Vector2.new(760,560); sizeLimit.Parent=Main
local camera = Workspace.CurrentCamera
local function applyScreenSize()
    local viewport = camera and camera.ViewportSize or Vector2.new(900,600)
    if viewport.X < 700 then
        Main.Size = UDim2.new(.88,0,.70,0)
    else
        Main.Size = UDim2.new(.76,0,.70,0)
    end
end
applyScreenSize()
local mainScale = Instance.new("UIScale")
mainScale.Scale = math.clamp((tonumber(getgenv().Config["UI Scale Percent"]) or 82) / 100, 0.65, 0.92)
mainScale.Parent = Main
if camera then camera:GetPropertyChangedSignal("ViewportSize"):Connect(applyScreenSize) end

local Header=Instance.new("Frame"); Header.Size=UDim2.new(1,-16,0,66); Header.Position=UDim2.new(0,8,0,8); Header.BackgroundColor3=C.panel; Header.BorderSizePixel=0; Header.Parent=Main
corner(Header,13); stroke(Header,C.red,1.5,0.12)
local headerGlow=Instance.new("UIGradient"); headerGlow.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(65,7,15)),ColorSequenceKeypoint.new(.48,Color3.fromRGB(20,12,17)),ColorSequenceKeypoint.new(1,Color3.fromRGB(8,8,12))}); headerGlow.Rotation=0; headerGlow.Parent=Header
local Logo=Instance.new("ImageButton"); Logo.Size=UDim2.fromOffset(50,50); Logo.Position=UDim2.fromOffset(8,8); Logo.BackgroundColor3=C.red2
Logo.Image="rbxassetid://130179761525736"; Logo.ScaleType=Enum.ScaleType.Crop; Logo.Parent=Header; corner(Logo,36); stroke(Logo,C.red,2)
label(Header,"WOKONG",UDim2.new(.52,0,0,34),UDim2.new(0,68,0,4),23,C.white,true)
local sub=label(Header,"BETA  •  AUTO FARM  •  BRING MOB  •  ATTACK  •  MORE",UDim2.new(.65,0,0,18),UDim2.new(0,70,0,39),9,C.red,true)
local Search=Instance.new("TextBox"); Search.Size=UDim2.new(0,138,0,29); Search.Position=UDim2.new(1,-252,0,18); Search.BackgroundColor3=C.card2
Header:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() Search.Visible = Header.AbsoluteSize.X >= 560 end)
Search.PlaceholderText="⌕  "..tr("Tìm cài đặt..."); Search.Text=""; Search.ClearTextOnFocus=false; Search.TextColor3=C.white; Search.PlaceholderColor3=C.muted
Search.Font=Enum.Font.Gotham; Search.TextSize=11; Search.Parent=Header; corner(Search,7)
local MinBtn=Instance.new("TextButton"); MinBtn.Size=UDim2.fromOffset(28,28); MinBtn.Position=UDim2.new(1,-64,0,18); MinBtn.Text="—"
MinBtn.Font=Enum.Font.GothamBold; MinBtn.TextSize=18; MinBtn.TextColor3=C.white; MinBtn.BackgroundColor3=C.red2; MinBtn.Parent=Header; corner(MinBtn,7)
local LangBtn=Instance.new("TextButton"); LangBtn.Size=UDim2.fromOffset(34,28); LangBtn.Position=UDim2.new(1,-102,0,18)
LangBtn.Text=UI_LANGUAGE=="English" and "EN" or "VI"; LangBtn.Font=Enum.Font.GothamBold; LangBtn.TextSize=10
LangBtn.TextColor3=C.white; LangBtn.BackgroundColor3=C.card2; LangBtn.Parent=Header; corner(LangBtn,7)
local CloseBtn=Instance.new("TextButton"); CloseBtn.Size=UDim2.fromOffset(28,28); CloseBtn.Position=UDim2.new(1,-32,0,18); CloseBtn.Text="×"
CloseBtn.Font=Enum.Font.GothamBold; CloseBtn.TextSize=20; CloseBtn.TextColor3=C.white; CloseBtn.BackgroundColor3=C.card2; CloseBtn.Parent=Header; corner(CloseBtn,7)

local Body=Instance.new("Frame"); Body.BackgroundTransparency=1; Body.Position=UDim2.new(0,8,0,82); Body.Size=UDim2.new(1,-16,1,-118); Body.Parent=Main
local Nav=Instance.new("ScrollingFrame"); Nav.Size=UDim2.new(1,0,0,34); Nav.BackgroundColor3=C.panel; Nav.BorderSizePixel=0; Nav.ScrollBarThickness=2; Nav.ScrollingDirection=Enum.ScrollingDirection.X; Nav.CanvasSize=UDim2.new(); Nav.Parent=Body
corner(Nav,9)
local navLayout=Instance.new("UIListLayout"); navLayout.FillDirection=Enum.FillDirection.Horizontal; navLayout.Padding=UDim.new(0,5); navLayout.SortOrder=Enum.SortOrder.LayoutOrder; navLayout.Parent=Nav
local navPad=Instance.new("UIPadding"); navPad.PaddingLeft=UDim.new(0,5); navPad.PaddingRight=UDim.new(0,5); navPad.Parent=Nav
local Content=Instance.new("ScrollingFrame"); Content.Position=UDim2.new(0,0,0,42); Content.Size=UDim2.new(1,0,1,-42)
Content.BackgroundTransparency=1; Content.BorderSizePixel=0; Content.ScrollBarThickness=3; Content.ScrollBarImageColor3=C.red; Content.CanvasSize=UDim2.new(); Content.Parent=Body
local grid=Instance.new("UIGridLayout"); grid.CellPadding=UDim2.fromOffset(5,5); grid.CellSize=UDim2.new(.5,-5,0,42); grid.SortOrder=Enum.SortOrder.LayoutOrder; grid.Parent=Content
local contentPad=Instance.new("UIPadding"); contentPad.PaddingTop=UDim.new(0,2); contentPad.PaddingLeft=UDim.new(0,2); contentPad.PaddingRight=UDim.new(0,4); contentPad.Parent=Content

local Footer=Instance.new("Frame"); Footer.Size=UDim2.new(1,-16,0,25); Footer.Position=UDim2.new(0,8,1,-33); Footer.BackgroundColor3=C.panel; Footer.Parent=Main; corner(Footer,8); stroke(Footer,C.red2,1,.5)
local Status=label(Footer,"●  Đang khởi tạo...",UDim2.new(1,-150,1,0),UDim2.new(0,8,0,0),10,C.green,false)

local LogoButton=Instance.new("TextButton"); LogoButton.Name="WokongOpenButton"; LogoButton.AnchorPoint=Vector2.new(0,0.5)
LogoButton.Size=UDim2.fromOffset(56,56); LogoButton.Position=UDim2.new(0,14,.62,0); LogoButton.BackgroundColor3=C.red2
LogoButton.Text="W"; LogoButton.TextColor3=C.white; LogoButton.Font=Enum.Font.GothamBlack
LogoButton.TextSize=30; LogoButton.Visible=false; LogoButton.Active=true; LogoButton.AutoButtonColor=true; LogoButton.Parent=WokongGUI
corner(LogoButton,28); stroke(LogoButton,C.red,3)

local currentTab="Main"; local searchText=""; local tabButtons={}; local updateStatus
local function refreshCanvas()
    Content.CanvasSize=UDim2.new(0,0,0,grid.AbsoluteContentSize.Y+12)
    Nav.CanvasSize=UDim2.new(0,navLayout.AbsoluteContentSize.X+14,0,0)
end
local function clearContent()
    for _,obj in ipairs(Content:GetChildren()) do if obj:IsA("GuiObject") and obj~=grid and obj~=contentPad then obj:Destroy() end end
end
local function setToggleVisual(btn, value)
    -- Maru Hub style: pill track with a white sliding knob (no ON/OFF text).
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.BackgroundColor3 = value and Color3.fromRGB(238, 163, 91) or Color3.fromRGB(78, 72, 70)
    btn.BackgroundTransparency = 0
    local knob = btn:FindFirstChild("ToggleKnob")
    if knob then
        knob.Position = value and UDim2.new(1, -23, 0.5, 0) or UDim2.new(0, 4, 0.5, 0)
    end
end
local function createToggle(key, value)
    local card=Instance.new("Frame"); card.BackgroundColor3=C.card; card.BorderSizePixel=0; card.Parent=Content; corner(card,10); stroke(card,C.red2,1.2,.35)
    local accent=Instance.new("Frame"); accent.Size=UDim2.new(0,3,1,-12); accent.Position=UDim2.new(0,0,0,6); accent.BackgroundColor3=C.red; accent.BorderSizePixel=0; accent.Parent=card; corner(accent,3)
    local name=label(card,tr(key),UDim2.new(1,-88,1,0),UDim2.new(0,12,0,0),11,C.white,true); name.TextTruncate=Enum.TextTruncate.AtEnd
    local btn=Instance.new("TextButton"); btn.Size=UDim2.fromOffset(48,26); btn.AnchorPoint=Vector2.new(1,.5); btn.Position=UDim2.new(1,-10,.5,0)
    btn.Text=""; btn.TextTransparency=1; btn.Parent=card; corner(btn,15)
    local knob=Instance.new("Frame"); knob.Name="ToggleKnob"; knob.Size=UDim2.fromOffset(20,20)
    knob.AnchorPoint=Vector2.new(0,0.5); knob.Position=UDim2.new(0,4,0.5,0)
    knob.BackgroundColor3=Color3.fromRGB(255,255,255); knob.BorderSizePixel=0; knob.Parent=btn
    corner(knob,11)
    setToggleVisual(btn,value)
    btn.Activated:Connect(function()
        getgenv().Config[key]=not getgenv().Config[key]
        local newValue=getgenv().Config[key]; setToggleVisual(btn,newValue)
        local reverse={ ["Level Farm"]="AutoFarmLevel",["Bring Mob"]="BringMob",["Allow Attack M1 Fruits"]="AttackM1Fruits",["Double Attack"]="DoubleAttack",["Allow Dragonstorm Attack"]="AllowDragonstormAttack",["Auto Turn On Race V4"]="AutoTurnOnRaceV4",["Auto Turn On Race V3"]="AutoTurnOnRaceV3",["Auto Turn On Buso"]="AutoUseBuso",["Auto Turn On Observation"]="AutoUseKen",["Auto Turn On V4"]="AutoTurnOnRaceV4",["Auto Turn On V3"]="AutoTurnOnRaceV3",["Auto Boss Quest"]="AutoFarmBoss",["Auto Store Fruit"]="AutoStoreFruit",["Auto Chest"]="AutoFarmChest",["Auto Sea Event"]="AutoFarmSeaEvent",["Farm Mastery"]="AutoFarmMasteryFruit",["Auto Stats"]="AutoStats",["Boost Fps"]="FPSBoost" }
        local mk=reverse[key]; if mk then getgenv().MaruConfig[mk]=newValue end
        if key=="Auto Turn On Race V3" then getgenv().Config["Auto Turn On V3"]=newValue end
        if key=="Auto Turn On Race V4" then getgenv().Config["Auto Turn On V4"]=newValue end
        if key=="Double Attack" then getgenv().MaruConfig.DoubleAttack=newValue end
        if key=="Allow Attack M1 Fruits" then getgenv().MaruConfig.AttackM1Fruits=newValue end
        if key=="Allow Dragonstorm Attack" then getgenv().MaruConfig.AllowDragonstormAttack=newValue end
        if key=="Level Farm" then if newValue then Farm.start() else Farm.stop() end end
        if key=="Auto Sea Event" and newValue then Event.startSea() end
        if key=="Auto Chest" and newValue then Event.startChest() end
        if (key=="Teleport To Fruit" or key=="Teleport To Fruit Natural Only") and newValue then Fruit.startTeleport() end
        if key=="Auto Store Fruit" and newValue then Fruit.startStore() end
        if updateStatus then updateStatus() end
    end)
end
local function createChoice(key, value, options)
    local card=Instance.new("Frame"); card.BackgroundColor3=C.card; card.BorderSizePixel=0; card.Parent=Content; corner(card,10); stroke(card,C.red2,1.2,.35)
    local name=label(card,tr(key),UDim2.new(.52,0,1,0),UDim2.new(0,13,0,0),11,C.white,true); name.TextTruncate=Enum.TextTruncate.AtEnd
    local btn=Instance.new("TextButton"); btn.Size=UDim2.new(.43,-8,0,29); btn.Position=UDim2.new(.57,0,.5,-14); btn.BackgroundColor3=C.card2; btn.TextColor3=C.white
    btn.Font=Enum.Font.Gotham; btn.TextSize=10; btn.Text=value or "Select"; btn.Parent=card; corner(btn,6)
    btn.Activated:Connect(function()
        local idx=1; for i,v in ipairs(options) do if v==getgenv().Config[key] then idx=i break end end
        idx=idx%#options+1; getgenv().Config[key]=options[idx]; btn.Text=options[idx]
        if key=="Farm Weapon Mode" then getgenv().MaruConfig.SelectWeapon=options[idx] end
        if key=="Farm Attack Mode" then getgenv().MaruConfig.SelectAttackMode=options[idx] end
    end)
end
local function createNumber(key, value)
    local card=Instance.new("Frame"); card.BackgroundColor3=C.card; card.BorderSizePixel=0; card.Parent=Content; corner(card,10); stroke(card,C.red2,1.2,.35)
    local name=label(card,tr(key),UDim2.new(.55,0,1,0),UDim2.new(0,13,0,0),11,C.white,true); name.TextTruncate=Enum.TextTruncate.AtEnd
    local box=Instance.new("TextBox"); box.Size=UDim2.new(.39,-8,0,28); box.Position=UDim2.new(.61,0,.5,-14); box.BackgroundColor3=C.card2
    box.Text=tostring(value); box.TextColor3=C.white; box.Font=Enum.Font.Gotham; box.TextSize=11; box.ClearTextOnFocus=false; box.Parent=card; corner(box,6)
    box.FocusLost:Connect(function()
        local n=tonumber(box.Text); if not n then box.Text=tostring(getgenv().Config[key]); return end
        n=math.clamp(n, key=="Farm Tween Speed" and 50 or (key=="UI Scale Percent" and 65 or 0), key=="Farm Tween Speed" and 500 or (key=="UI Scale Percent" and 92 or 5000))
        getgenv().Config[key]=n; box.Text=tostring(n)
        if key=="UI Scale Percent" and mainScale then mainScale.Scale=math.clamp(n/100,0.65,0.92) end
        if key=="Farm Tween Speed" then getgenv().MaruConfig.TweenSpeedV3=n end
        if key=="Farm Offset Y" then getgenv().MaruConfig.Distance_Y=n end
    end)
end
local function createInfoCard()
    local card=Instance.new("Frame"); card.Size=UDim2.new(1,-8,0,128); card.BackgroundColor3=C.card; card.BorderSizePixel=0; card.Parent=Content; corner(card,9); stroke(card,C.red,1,.4)
    grid.CellSize=UDim2.new(1,-8,0,128)
    label(card,"WOKONG BETA",UDim2.new(1,-20,0,27),UDim2.new(0,12,0,6),16,C.red,true)
    label(card,"Maru-style tabs  •  Compact cards  •  Mobile + PC",UDim2.new(1,-20,0,22),UDim2.new(0,12,0,34),11,C.white,true)
    label(card,"Menu được sắp xếp theo nhóm gần với Maru Hub. Các nút chỉ hiển thị khi script có logic tương ứng; Raid, Dungeon và các mục chưa có API ổn định chưa được bật giả.",UDim2.new(1,-20,0,50),UDim2.new(0,12,0,60),10,C.muted,false).TextWrapped=true
end
local function renderTab(tabName)
    grid.CellSize=Content.AbsoluteSize.X<420 and UDim2.new(1,-8,0,42) or UDim2.new(.5,-6,0,42)
    clearContent()
    if tabName=="Info" and searchText=="" then createInfoCard(); refreshCanvas(); return end
    local keys={}
    if searchText~="" then
        local visible = {}
        for _, tab in ipairs(TABS) do
            for _, key in ipairs(tab.keys) do visible[key] = true end
        end
        for key in pairs(visible) do
            if getgenv().Config[key] ~= nil and string.find(string.lower(tostring(key)),string.lower(searchText),1,true) then
                table.insert(keys,key)
            end
        end
        table.sort(keys)
    else
        for _,tab in ipairs(TABS) do if tab.name==tabName then keys=tab.keys; break end end
    end
    for _,key in ipairs(keys) do
        local val=getgenv().Config[key]
        if type(val)=="boolean" then createToggle(key,val)
        elseif key=="Farm Weapon Mode" then createChoice(key,val,{"Rotate","Melee","Sword","Gun"})
        elseif key=="Farm Attack Mode" then createChoice(key,val,{"All","M1","Skills"})
        elseif key=="Hop Server Region" then createChoice(key,val,{"Any","Singapore","Japan","United States","Germany","India"})
        elseif key=="Select Gear V4" then createChoice(key,val,{"Omega","Alpha","Beta","Gamma"})
        elseif key=="Select Fishing Rod to Craft" then createChoice(key,val,{"Gold Rod","Basic Rod"})
        elseif type(val)=="number" then createNumber(key,val) end
    end
    refreshCanvas()
end

for _,tab in ipairs(TABS) do
    local tb=Instance.new("TextButton"); tb.Size=UDim2.fromOffset(82,29); tb.BackgroundColor3=C.card; tb.Text=tab.icon.." "..tr(tab.name)
    tb.TextColor3=C.white; tb.Font=Enum.Font.GothamBold; tb.TextSize=10; tb.Parent=Nav; corner(tb,7)
    tb.Activated:Connect(function()
        currentTab=tab.name; searchText=""; Search.Text=""
        for _,b in ipairs(tabButtons) do b.BackgroundColor3=C.card end
        tb.BackgroundColor3=C.red2; renderTab(currentTab)
    end)
    table.insert(tabButtons,tb)
end
tabButtons[1].BackgroundColor3=C.red2
Search:GetPropertyChangedSignal("Text"):Connect(function() searchText=Search.Text; renderTab(currentTab) end)
LangBtn.Activated:Connect(function()
    UI_LANGUAGE = UI_LANGUAGE=="English" and "Tiếng Việt" or "English"
    getgenv().Config["Language"] = UI_LANGUAGE
    LangBtn.Text = UI_LANGUAGE=="English" and "EN" or "VI"
    Search.PlaceholderText = "⌕  "..tr("Tìm cài đặt...")
    for _, b in ipairs(tabButtons) do
        for _, tab in ipairs(TABS) do
            if b.Text == tab.icon.." "..(UI_LANGUAGE=="English" and TRANSLATIONS[tab.name] or tab.name) or b.Text == tab.icon.." "..tab.name then
                b.Text = tab.icon.." "..tr(tab.name)
                break
            end
        end
    end
    renderTab(currentTab)
end)

-- responsive grid: 1 column on narrow mobile screens, 2 columns on wider screens
local function updateGridColumns()
    local width=Content.AbsoluteSize.X
    if currentTab=="Info" and searchText=="" then grid.CellSize=UDim2.new(1,-8,0,128)
    elseif width<420 then grid.CellSize=UDim2.new(1,-8,0,42) else grid.CellSize=UDim2.new(.5,-6,0,42) end
end
Content:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateGridColumns)
local function updateLayoutForScreen()
    local narrow = Body.AbsoluteSize.X < 520
    Nav.Size = UDim2.new(1,0,0,34)
    Content.Position = UDim2.new(0,0,0,42)
    Content.Size = UDim2.new(1,0,1,-42)
    for _,button in ipairs(tabButtons) do
        button.Size = UDim2.fromOffset(narrow and 76 or 88,29)
        button.TextSize = narrow and 9 or 10
    end
    Nav.CanvasSize = UDim2.new(0,navLayout.AbsoluteContentSize.X+14,0,0)
    updateGridColumns()
end
Body:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateLayoutForScreen)
Content:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateGridColumns)
updateLayoutForScreen()

local function saveConfig()
    local ok=false
    if type(writefile)=="function" then
        ok=pcall(function() writefile("WokongBeta_MaruConfig.json",HttpService:JSONEncode({Config=getgenv().Config,MaruConfig=getgenv().MaruConfig})) end)
    end
    Status.Text=ok and "●  Đã lưu cấu hình" or "●  Executor không hỗ trợ writefile"
end
local function loadConfig()
    local ok=false
    if type(readfile)=="function" and type(isfile)=="function" then
        ok=pcall(function()
            if not isfile("WokongBeta_MaruConfig.json") then error("missing") end
            local data=HttpService:JSONDecode(readfile("WokongBeta_MaruConfig.json"))
            if type(data.Config)=="table" then for k,v in pairs(data.Config) do getgenv().Config[k]=v end end
            if type(data.MaruConfig)=="table" then for k,v in pairs(data.MaruConfig) do getgenv().MaruConfig[k]=v end end
        end)
    end
    renderTab(currentTab); Status.Text=ok and "●  Đã tải cấu hình" or "●  Không tìm thấy file cấu hình"
end
local SaveBtn=Instance.new("TextButton"); SaveBtn.Size=UDim2.fromOffset(42,26); SaveBtn.Position=UDim2.new(1,-116,1,-31); SaveBtn.Text="SAVE"; SaveBtn.TextSize=9
SaveBtn.Font=Enum.Font.GothamBold; SaveBtn.TextColor3=C.white; SaveBtn.BackgroundColor3=C.red2; SaveBtn.Parent=Footer; corner(SaveBtn,5); SaveBtn.Activated:Connect(saveConfig)
local LoadBtn=Instance.new("TextButton"); LoadBtn.Size=UDim2.fromOffset(42,26); LoadBtn.Position=UDim2.new(1,-70,1,-31); LoadBtn.Text="LOAD"; LoadBtn.TextSize=9
LoadBtn.Font=Enum.Font.GothamBold; LoadBtn.TextColor3=C.white; LoadBtn.BackgroundColor3=C.card2; LoadBtn.Parent=Footer; corner(LoadBtn,5); LoadBtn.Activated:Connect(loadConfig)
local FixLagBtn=Instance.new("TextButton"); FixLagBtn.Size=UDim2.fromOffset(26,26); FixLagBtn.Position=UDim2.new(1,-26,1,-31); FixLagBtn.Text="⚡"; FixLagBtn.TextColor3=C.white; FixLagBtn.BackgroundColor3=C.card2; FixLagBtn.Parent=Footer; corner(FixLagBtn,5)
FixLagBtn.Activated:Connect(function()
    if getgenv().WokongSys.FixLagMode then FixLag.disable() else FixLag.enable() end
    Status.Text="●  Fix Lag: "..(getgenv().WokongSys.FixLagMode and "ON" or "OFF")
end)

updateStatus=function()
    local level=getLevel()
    Status.Text=string.format("●  Lv.%d  |  Farm: %s  |  %s",level,Farm.Status or "Idle",getgenv().Config["Level Farm"] and "AUTO FARM ON" or "STANDBY")
end
task.spawn(function() while WokongGUI.Parent do task.wait(2); if updateStatus then updateStatus() end end end)

local menuOpen = true
local function setMenuVisible(visible)
    menuOpen = visible
    Main.Visible = visible
    LogoButton.Visible = not visible
end
-- Minimize and close both hide the panel; the floating W button always restores it.
MinBtn.Activated:Connect(function() setMenuVisible(false) end)
CloseBtn.Activated:Connect(function() setMenuVisible(false) end)
Logo.Activated:Connect(function() setMenuVisible(not menuOpen) end)
LogoButton.Activated:Connect(function() setMenuVisible(true) end)

-- Allow the floating open button to be repositioned on touch or mouse.
do
    local dragging, dragInput, dragStart, startPosition
    LogoButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = LogoButton.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    LogoButton.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            LogoButton.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
        end
    end)
end

-- Run/stop Level Farm immediately when its setting is loaded or changed.
if getgenv().Config["Level Farm"] then Farm.start() end
renderTab(currentTab); updateStatus()
print("[WOKONG BETA] WOKONG BETA compact red/black UI + floating logo toggle ready. Logo: 130179761525736")
