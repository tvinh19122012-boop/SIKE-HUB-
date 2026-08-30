--[[
    ThanhVinh Hub | BF Farm
    CheckLevel + Quest + Tween · H8 · Hitbox 900
    ไม่รวบมอน · M1 ไม่คลิกจอ · ตีเร็ว
    K = เปิด/ปิด UI
]]

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VU = game:GetService("VirtualUser")
local LP = Players.LocalPlayer
repeat task.wait() until LP

-------------------------------------------------
-- SETTINGS
-------------------------------------------------
local FLOAT_HEIGHT = 8
local HITBOX = 900
local FAST_DELAY = 0.02
local DETECT_RANGE = 25000
local TWEEN_SPEED = 160
local FLOAT_TWEEN_TIME = 0.22

_G.AutoLevel = false
_G.AutoNear = false
_G.AutoHaki = true
_G.AutoEquip = true

local ChooseWeapon = "Melee"
local SelectWeapon = "Combat"
local Ms, NameQuest, QuestLv, NameMon = "", "", 1, ""
local CFrameQ = CFrame.new()
local Pos = CFrame.new(0, FLOAT_HEIGHT, 0)
local AC = nil
local floatTween = nil
local moveTween = nil

-------------------------------------------------
-- KEY SYSTEM (ThanhVinh Hub)
-------------------------------------------------
local KEY = "eveujrmx"
local GET_KEY_LINK = "https://link4m.net/WlmsV47S"
local isUnlocked = false

-- UI Key System
local function CreateKeyUI()
    local gui = Instance.new("ScreenGui")
    gui.Name = "ThanhVinhKey"
    gui.ResetOnSpawn = false
    gui.Parent = LP:WaitForChild("PlayerGui")

    local bg = Instance.new("Frame")
    bg.Size = UDim2.fromScale(1, 1)
    bg.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
    bg.Parent = gui

    local card = Instance.new("Frame")
    card.Size = UDim2.fromOffset(380, 280)
    card.Position = UDim2.new(0.5, -190, 0.5, -140)
    card.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
    card.BorderSizePixel = 0
    card.Parent = bg

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = card

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 50)
    title.BackgroundTransparency = 1
    title.Text = "ThanhVinh Hub"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 20
    title.Parent = card

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, 0, 0, 25)
    sub.Position = UDim2.new(0, 0, 0, 50)
    sub.BackgroundTransparency = 1
    sub.Text = "Nhập Key để sử dụng script"
    sub.TextColor3 = Color3.fromRGB(150, 150, 170)
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 13
    sub.Parent = card

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -40, 0, 45)
    box.Position = UDim2.new(0, 20, 0, 95)
    box.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    box.Text = ""
    box.PlaceholderText = "Nhập Key tại đây..."
    box.PlaceholderColor3 = Color3.fromRGB(80, 80, 100)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.Font = Enum.Font.GothamMedium
    box.TextSize = 14
    box.Parent = card

    local boxCorner = Instance.new("UICorner")
    boxCorner.CornerRadius = UDim.new(0, 8)
    boxCorner.Parent = box

    local unlockBtn = Instance.new("TextButton")
    unlockBtn.Size = UDim2.new(1, -40, 0, 45)
    unlockBtn.Position = UDim2.new(0, 20, 0, 150)
    unlockBtn.BackgroundColor3 = Color3.fromRGB(105, 75, 220)
    unlockBtn.Text = "MỞ KHÓA"
    unlockBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    unlockBtn.Font = Enum.Font.GothamBold
    unlockBtn.TextSize = 15
    unlockBtn.Parent = card

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = unlockBtn

    local getKeyBtn = Instance.new("TextButton")
    getKeyBtn.Size = UDim2.new(1, -40, 0, 40)
    getKeyBtn.Position = UDim2.new(0, 20, 0, 205)
    getKeyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    getKeyBtn.Text = "GET KEY (Copy Link)"
    getKeyBtn.TextColor3 = Color3.fromRGB(180, 180, 200)
    getKeyBtn.Font = Enum.Font.GothamBold
    getKeyBtn.TextSize = 13
    getKeyBtn.Parent = card

    local btnCorner2 = Instance.new("UICorner")
    btnCorner2.CornerRadius = UDim.new(0, 8)
    btnCorner2.Parent = getKeyBtn

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(1, 0, 0, 30)
    status.Position = UDim2.new(0, 0, 0, 250)
    status.BackgroundTransparency = 1
    status.Text = ""
    status.TextColor3 = Color3.fromRGB(255, 80, 80)
    status.Font = Enum.Font.Gotham
    status.TextSize = 12
    status.Parent = card

    unlockBtn.MouseButton1Click:Connect(function()
        if box.Text == KEY then
            status.Text = "KEY CHÍNH XÁC! Đang tải..."
            status.TextColor3 = Color3.fromRGB(80, 255, 100)
            isUnlocked = true
            gui:Destroy()
            MainStart()
        else
            status.Text = "SAI KEY! Vui lòng kiểm tra lại."
            status.TextColor3 = Color3.fromRGB(255, 80, 80)
            task.wait(0.2)
            box.Text = ""
        end
    end)

    getKeyBtn.MouseButton1Click:Connect(function()
        pcall(function()
            setclipboard(GET_KEY_LINK)
        end)
        status.Text = "Đã copy link! Hãy mở trình duyệt."
        status.TextColor3 = Color3.fromRGB(100, 200, 255)
        task.wait(2)
        status.Text = ""
    end)
end

-------------------------------------------------
-- HELPERS
-------------------------------------------------
local function Char()
    return LP.Character
end

local function Hum()
    local c = Char()
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function HRP()
    local c = Char()
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function GetLevel()
    local n = 0
    pcall(function()
        n = LP.Data.Level.Value
    end)
    if n == 0 then
        pcall(function()
            n = LP.PlayerStats.lvl.Value
        end)
    end
    return n or 0
end

local function CancelTween(tw)
    pcall(function()
        if tw then
            tw:Cancel()
        end
    end)
end

local function AutoHaki()
    if not _G.AutoHaki then
        return
    end
    pcall(function()
        local c = Char()
        if c and not c:FindFirstChild("HasBuso") then
            RS.Remotes.CommF_:InvokeServer("Buso")
        end
    end)
end

local function EquipTool(name)
    if not name or name == "" then
        return
    end
    pcall(function()
        local c, h = Char(), Hum()
        if not c or not h then
            return
        end
        local held = c:FindFirstChildOfClass("Tool")
        if held and held.Name == name then
            return
        end
        h:UnequipTools()
        local bag = LP:FindFirstChild("Backpack")
        local t = (bag and bag:FindFirstChild(name)) or c:FindFirstChild(name)
        if t and t:IsA("Tool") then
            h:EquipTool(t)
        end
    end)
end

local function RefreshWeapon()
    pcall(function()
        local bag = LP:FindFirstChild("Backpack")
        local c = Char()
        local function scan(parent, tip)
            if not parent then
                return nil
            end
            for _, t in ipairs(parent:GetChildren()) do
                if t:IsA("Tool") then
                    local tt = ""
                    pcall(function()
                        tt = tostring(t.ToolTip or "")
                    end)
                    if tip == "Melee" and (tt == "Melee" or t.Name == "Combat") then
                        return t.Name
                    end
                    if tip == "Sword" and tt == "Sword" then
                        return t.Name
                    end
                    if (tip == "Blox Fruit" or tip == "Blox Fruits") and (tt == "Blox Fruit" or tt == "Fruit") then
                        return t.Name
                    end
                end
            end
            return nil
        end
        local n = scan(c, ChooseWeapon) or scan(bag, ChooseWeapon)
        if n then
            SelectWeapon = n
        elseif ChooseWeapon == "Melee" then
            SelectWeapon = "Combat"
        end
    end)
end

local function LoadCombat()
    pcall(function()
        local ps = LP:FindFirstChild("PlayerScripts")
        if ps and ps:FindFirstChild("CombatFramework") then
            AC = require(ps.CombatFramework)
            return
        end
    end)
    pcall(function()
        for _, v in pairs(getreg()) do
            if type(v) == "table" and rawget(v, "activeController") then
                AC = v
                break
            end
        end
    end)
end

local function StopAttackTrack(c)
    pcall(function()
        if c and c.currentAttackTrack then
            c.currentAttackTrack:Stop()
            c.currentAttackTrack = nil
        end
    end)
end

-- M1 เร็ว · ไม่คลิกจอ
local function AttackNoCoolDown()
    pcall(function()
        if not AC then
            LoadCombat()
        end
        local c = AC and AC.activeController
        if c then
            c.timeToNextAttack = 0
            c.attacking = false
            c.blocking = false
            c.hitboxMagnitude = HITBOX
            if type(c.increment) == "number" then
                c.increment = 99
            end
            if type(c.focusStart) == "number" then
                c.focusStart = 0
            end
            StopAttackTrack(c)
            if type(c.attack) == "function" then
                c:attack()
            end
        end
    end)
    pcall(function()
        local tool = Char() and Char():FindFirstChildOfClass("Tool")
        if tool then
            tool:Activate()
        end
    end)
end

local function NoShake()
    pcall(function()
        local cam = workspace.CurrentCamera
        if cam then
            cam.CameraSubject = Hum() or cam.CameraSubject
        end
    end)
end

local function TweenTo(cf)
    local h = HRP()
    if not h or not cf then
        return
    end
    CancelTween(moveTween)
    CancelTween(floatTween)
    pcall(function()
        local dist = (h.Position - cf.Position).Magnitude
        if dist < 4 then
            h.CFrame = cf
            return
        end
        local t = math.clamp(dist / TWEEN_SPEED, 0.12, 5)
        moveTween = TweenService:Create(
            h,
            TweenInfo.new(t, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
            { CFrame = cf }
        )
        moveTween:Play()
        moveTween.Completed:Wait()
    end)
    pcall(function()
        local h2 = HRP()
        if h2 then
            h2.AssemblyLinearVelocity = Vector3.zero
            h2.AssemblyAngularVelocity = Vector3.zero
        end
    end)
end

local function FloatOn(mob)
    local h = HRP()
    local eh = mob and mob:FindFirstChild("HumanoidRootPart")
    if not h or not eh then
        return
    end

    local goalPos = eh.Position + Vector3.new(0, FLOAT_HEIGHT, 0)
    local goalCF = CFrame.lookAt(goalPos, eh.Position + Vector3.new(0, 0.4, 0))
    local dist = (h.Position - goalPos).Magnitude

    local hu = Hum()
    if hu then
        hu.WalkSpeed = 0
        hu.JumpPower = 0
        hu.AutoRotate = false
    end

    if dist > 90 then
        TweenTo(goalCF)
        return
    end

    if dist < 1.2 then
        h.CFrame = goalCF
        pcall(function()
            h.AssemblyLinearVelocity = Vector3.zero
            h.AssemblyAngularVelocity = Vector3.zero
        end)
        return
    end

    CancelTween(floatTween)
    local t = math.clamp(dist / 80, 0.08, FLOAT_TWEEN_TIME)
    floatTween = TweenService:Create(
        h,
        TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { CFrame = goalCF }
    )
    floatTween:Play()
    pcall(function()
        h.AssemblyLinearVelocity = Vector3.zero
        h.AssemblyAngularVelocity = Vector3.zero
    end)
end

local function ExpandHitbox(mob)
    pcall(function()
        local r = mob:FindFirstChild("HumanoidRootPart")
        if r then
            r.Size = Vector3.new(60, 60, 60)
            r.Transparency = 1
            r.CanCollide = false
        end
        local hum = mob:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.JumpPower = 0
            hum.WalkSpeed = 0
        end
    end)
end

-------------------------------------------------
-- CheckLevel
-------------------------------------------------
function CheckLevel()
    local Lv = GetLevel()

    if Lv >= 0 and Lv < 10 then
        Ms = "Bandit"
        NameQuest = "BanditQuest1"
        QuestLv = 1
        NameMon = "Bandit"
        CFrameQ = CFrame.new(1059, 17, 1546)
    elseif Lv >= 10 and Lv < 15 then
        Ms = "Monkey"
        NameQuest = "JungleQuest"
        QuestLv = 1
        NameMon = "Monkey"
        CFrameQ = CFrame.new(-1601, 37, 152)
    elseif Lv >= 15 and Lv < 30 then
        Ms = "Gorilla"
        NameQuest = "JungleQuest"
        QuestLv = 2
        NameMon = "Gorilla"
        CFrameQ = CFrame.new(-1601, 37, 152)
    elseif Lv >= 30 and Lv < 40 then
        Ms = "Pirate"
        NameQuest = "BuggyQuest1"
        QuestLv = 1
        NameMon = "Pirate"
        CFrameQ = CFrame.new(-1140, 5, 3827)
    elseif Lv >= 40 and Lv < 60 then
        Ms = "Brute"
        NameQuest = "BuggyQuest1"
        QuestLv = 2
        NameMon = "Brute"
        CFrameQ = CFrame.new(-1140, 5, 3827)
    elseif Lv >= 60 and Lv < 75 then
        Ms = "Desert Bandit"
        NameQuest = "DesertQuest"
        QuestLv = 1
        NameMon = "Desert Bandit"
        CFrameQ = CFrame.new(897, 6, 4389)
    elseif Lv >= 75 and Lv < 90 then
        Ms = "Desert Officer"
        NameQuest = "DesertQuest"
        QuestLv = 2
        NameMon = "Desert Officer"
        CFrameQ = CFrame.new(897, 6, 4389)
    elseif Lv >= 90 and Lv < 100 then
        Ms = "Snow Bandit"
        NameQuest = "SnowQuest"
        QuestLv = 1
        NameMon = "Snow Bandit"
        CFrameQ = CFrame.new(1385, 87, -1298)
    elseif Lv >= 100 and Lv < 120 then
        Ms = "Snowman"
        NameQuest = "SnowQuest"
        QuestLv = 2
        NameMon = "Snowman"
        CFrameQ = CFrame.new(1385, 87, -1298)
    elseif Lv >= 120 and Lv < 150 then
        Ms = "Chief Petty Officer"
        NameQuest = "MarineQuest2"
        QuestLv = 1
        NameMon = "Chief Petty Officer"
        CFrameQ = CFrame.new(-5035, 29, 4325)
    elseif Lv >= 150 and Lv < 175 then
        Ms = "Sky Bandit"
        NameQuest = "SkyQuest"
        QuestLv = 1
        NameMon = "Sky Bandit"
        CFrameQ = CFrame.new(-4842, 718, -2623)
    elseif Lv >= 175 and Lv < 190 then
        Ms = "Dark Master"
        NameQuest = "SkyQuest"
        QuestLv = 2
        NameMon = "Dark Master"
        CFrameQ = CFrame.new(-4842, 718, -2623)
    elseif Lv >= 190 and Lv < 210 then
        Ms = "Prisoner"
        NameQuest = "PrisonerQuest"
        QuestLv = 1
        NameMon = "Prisoner"
        CFrameQ = CFrame.new(5309, 2, 475)
    elseif Lv >= 210 and Lv < 250 then
        Ms = "Dangerous Prisoner"
        NameQuest = "PrisonerQuest"
        QuestLv = 2
        NameMon = "Dangerous Prisoner"
        CFrameQ = CFrame.new(5309, 2, 475)
    elseif Lv >= 250 and Lv < 275 then
        Ms = "Toga Warrior"
        NameQuest = "ColosseumQuest"
        QuestLv = 1
        NameMon = "Toga Warrior"
        CFrameQ = CFrame.new(-1577, 8, -2986)
    elseif Lv >= 275 and Lv < 300 then
        Ms = "Gladiator"
        NameQuest = "ColosseumQuest"
        QuestLv = 2
        NameMon = "Gladiator"
        CFrameQ = CFrame.new(-1577, 8, -2986)
    elseif Lv >= 300 and Lv < 325 then
        Ms = "Military Soldier"
        NameQuest = "MagmaQuest"
        QuestLv = 1
        NameMon = "Military Soldier"
        CFrameQ = CFrame.new(-5314, 12, 8516)
    elseif Lv >= 325 and Lv < 375 then
        Ms = "Military Spy"
        NameQuest = "MagmaQuest"
        QuestLv = 2
        NameMon = "Military Spy"
        CFrameQ = CFrame.new(-5314, 12, 8516)
    elseif Lv >= 375 and Lv < 400 then
        Ms = "Fishman Warrior"
        NameQuest = "FishmanQuest"
        QuestLv = 1
        NameMon = "Fishman Warrior"
        CFrameQ = CFrame.new(61123, 18, 1569)
    elseif Lv >= 400 and Lv < 450 then
        Ms = "Fishman Commando"
        NameQuest = "FishmanQuest"
        QuestLv = 2
        NameMon = "Fishman Commando"
        CFrameQ = CFrame.new(61123, 18, 1569)
    elseif Lv >= 450 and Lv < 480 then
        Ms = "God's Guard"
        NameQuest = "SkyExp1Quest"
        QuestLv = 1
        NameMon = "God's Guard"
        CFrameQ = CFrame.new(-4722, 845, -1954)
    elseif Lv >= 480 and Lv < 525 then
        Ms = "Shanda"
        NameQuest = "SkyExp1Quest"
        QuestLv = 2
        NameMon = "Shanda"
        CFrameQ = CFrame.new(-7861, 5545, -381)
    elseif Lv >= 525 and Lv < 555 then
        Ms = "Royal Squad"
        NameQuest = "SkyExp2Quest"
        QuestLv = 1
        NameMon = "Royal Squad"
        CFrameQ = CFrame.new(-7903, 5636, -1412)
    elseif Lv >= 555 and Lv < 625 then
        Ms = "Royal Soldier"
        NameQuest = "SkyExp2Quest"
        QuestLv = 2
        NameMon = "Royal Soldier"
        CFrameQ = CFrame.new(-7903, 5636, -1412)
    elseif Lv >= 625 and Lv < 650 then
        Ms = "Galley Pirate"
        NameQuest = "FountainQuest"
        QuestLv = 1
        NameMon = "Galley Pirate"
        CFrameQ = CFrame.new(5256, 39, 4050)
    elseif Lv >= 650 and Lv < 700 then
        Ms = "Galley Captain"
        NameQuest = "FountainQuest"
        QuestLv = 2
        NameMon = "Galley Captain"
        CFrameQ = CFrame.new(5256, 39, 4050)
    elseif Lv >= 700 and Lv < 725 then
        Ms = "Raider"
        NameQuest = "Area1Quest"
        QuestLv = 1
        NameMon = "Raider"
        CFrameQ = CFrame.new(-425, 73, 1837)
    elseif Lv >= 725 and Lv < 775 then
        Ms = "Mercenary"
        NameQuest = "Area1Quest"
        QuestLv = 2
        NameMon = "Mercenary"
        CFrameQ = CFrame.new(-425, 73, 1837)
    elseif Lv >= 775 and Lv < 800 then
        Ms = "Swan Pirate"
        NameQuest = "Area2Quest"
        QuestLv = 1
        NameMon = "Swan Pirate"
        CFrameQ = CFrame.new(916, 126, 33043)
    elseif Lv >= 800 and Lv < 875 then
        Ms = "Factory Staff"
        NameQuest = "Area2Quest"
        QuestLv = 2
        NameMon = "Factory Staff"
        CFrameQ = CFrame.new(916, 126, 33043)
    elseif Lv >= 875 and Lv < 900 then
        Ms = "Marine Lieutenant"
        NameQuest = "MarineQuest3"
        QuestLv = 1
        NameMon = "Marine Lieutenant"
        CFrameQ = CFrame.new(-2441, 73, -3218)
    elseif Lv >= 900 and Lv < 950 then
        Ms = "Marine Captain"
        NameQuest = "MarineQuest3"
        QuestLv = 2
        NameMon = "Marine Captain"
        CFrameQ = CFrame.new(-2441, 73, -3218)
    elseif Lv >= 950 and Lv < 975 then
        Ms = "Zombie"
        NameQuest = "ZombieQuest"
        QuestLv = 1
        NameMon = "Zombie"
        CFrameQ = CFrame.new(-5493, 48, -795)
    elseif Lv >= 975 and Lv < 1000 then
        Ms = "Vampire"
        NameQuest = "ZombieQuest"
        QuestLv = 2
        NameMon = "Vampire"
        CFrameQ = CFrame.new(-5493, 48, -795)
    elseif Lv >= 1000 and Lv < 1050 then
        Ms = "Snow Trooper"
        NameQuest = "SnowMountainQuest"
        QuestLv = 1
        NameMon = "Snow Trooper"
        CFrameQ = CFrame.new(605, 401, -5371)
    elseif Lv >= 1050 and Lv < 1100 then
        Ms = "Winter Warrior"
        NameQuest = "SnowMountainQuest"
        QuestLv = 2
        NameMon = "Winter Warrior"
        CFrameQ = CFrame.new(605, 401, -5371)
    elseif Lv >= 1100 and Lv < 1125 then
        Ms = "Lab Subordinate"
        NameQuest = "IceSideQuest"
        QuestLv = 1
        NameMon = "Lab Subordinate"
        CFrameQ = CFrame.new(-6060, 16, -4905)
    elseif Lv >= 1125 and Lv < 1175 then
        Ms = "Horned Warrior"
        NameQuest = "IceSideQuest"
        QuestLv = 2
        NameMon = "Horned Warrior"
        CFrameQ = CFrame.new(-6060, 16, -4905)
    elseif Lv >= 1175 and Lv < 1200 then
        Ms = "Magma Ninja"
        NameQuest = "FireSideQuest"
        QuestLv = 1
        NameMon = "Magma Ninja"
        CFrameQ = CFrame.new(-5430, 42, -8506)
    elseif Lv >= 1200 and Lv < 1250 then
        Ms = "Lava Pirate"
        NameQuest = "FireSideQuest"
        QuestLv = 2
        NameMon = "Lava Pirate"
        CFrameQ = CFrame.new(-5430, 42, -8506)
    elseif Lv >= 1250 and Lv < 1275 then
        Ms = "Ship Deckhand"
        NameQuest = "ShipQuest1"
        QuestLv = 1
        NameMon = "Ship Deckhand"
        CFrameQ = CFrame.new(968, 125, 33253)
    elseif Lv >= 1275 and Lv < 1300 then
        Ms = "Ship Engineer"
        NameQuest = "ShipQuest1"
        QuestLv = 2
        NameMon = "Ship Engineer"
        CFrameQ = CFrame.new(968, 125, 33253)
    elseif Lv >= 1300 and Lv < 1325 then
        Ms = "Ship Steward"
        NameQuest = "ShipQuest2"
        QuestLv = 1
        NameMon = "Ship Steward"
        CFrameQ = CFrame.new(968, 125, 33253)
    elseif Lv >= 1325 and Lv < 1350 then
        Ms = "Ship Officer"
        NameQuest = "ShipQuest2"
        QuestLv = 2
        NameMon = "Ship Officer"
        CFrameQ = CFrame.new(968, 125, 33253)
    elseif Lv >= 1350 and Lv < 1375 then
        Ms = "Arctic Warrior"
        NameQuest = "FrostQuest"
        QuestLv = 1
        NameMon = "Arctic Warrior"
        CFrameQ = CFrame.new(5668, 28, -6485)
    elseif Lv >= 1375 and Lv < 1425 then
        Ms = "Snow Lurker"
        NameQuest = "FrostQuest"
        QuestLv = 2
        NameMon = "Snow Lurker"
        CFrameQ = CFrame.new(5668, 28, -6485)
    elseif Lv >= 1425 and Lv < 1450 then
        Ms = "Sea Soldier"
        NameQuest = "ForgottenQuest"
        QuestLv = 1
        NameMon = "Sea Soldier"
        CFrameQ = CFrame.new(-3054, 239, -10145)
    elseif Lv >= 1450 and Lv < 1500 then
        Ms = "Water Fighter"
        NameQuest = "ForgottenQuest"
        QuestLv = 2
        NameMon = "Water Fighter"
        CFrameQ = CFrame.new(-3054, 239, -10145)
    elseif Lv >= 1500 and Lv < 1525 then
        Ms = "Pirate Millionaire"
        NameQuest = "PiratePortQuest"
        QuestLv = 1
        NameMon = "Pirate Millionaire"
        CFrameQ = CFrame.new(-290, 29, 5581)
    elseif Lv >= 1525 and Lv < 1575 then
        Ms = "Pistol Billionaire"
        NameQuest = "PiratePortQuest"
        QuestLv = 2
        NameMon = "Pistol Billionaire"
        CFrameQ = CFrame.new(-290, 29, 5581)
    elseif Lv >= 1575 and Lv < 1600 then
        Ms = "Dragon Crew Warrior"
        NameQuest = "DragonCrewQuest"
        QuestLv = 1
        NameMon = "Dragon Crew Warrior"
        CFrameQ = CFrame.new(5851, 1208, 390)
    elseif Lv >= 1600 and Lv < 1625 then
        Ms = "Dragon Crew Archer"
        NameQuest = "DragonCrewQuest"
        QuestLv = 2
        NameMon = "Dragon Crew Archer"
        CFrameQ = CFrame.new(5851, 1208, 390)
    elseif Lv >= 1625 and Lv < 1650 then
        Ms = "Hydra Cultist"
        NameQuest = "HydraQuest"
        QuestLv = 1
        NameMon = "Hydra Cultist"
        CFrameQ = CFrame.new(5222, 604, 345)
    elseif Lv >= 1650 and Lv < 1700 then
        Ms = "Hydra Leader"
        NameQuest = "HydraQuest"
        QuestLv = 2
        NameMon = "Hydra Leader"
        CFrameQ = CFrame.new(5222, 604, 345)
    elseif Lv >= 1700 and Lv < 1725 then
        Ms = "Marine Commodore"
        NameQuest = "MarineTreeIsland"
        QuestLv = 1
        NameMon = "Marine Commodore"
        CFrameQ = CFrame.new(2660, 76, -7170)
    elseif Lv >= 1725 and Lv < 1775 then
        Ms = "Marine Rear Admiral"
        NameQuest = "MarineTreeIsland"
        QuestLv = 2
        NameMon = "Marine Rear Admiral"
        CFrameQ = CFrame.new(2660, 76, -7170)
    elseif Lv >= 1775 and Lv < 1800 then
        Ms = "Fishman Raider"
        NameQuest = "DeepForestIsland"
        QuestLv = 1
        NameMon = "Fishman Raider"
        CFrameQ = CFrame.new(-9809, 332, -5930)
    elseif Lv >= 1800 and Lv < 1825 then
        Ms = "Fishman Captain"
        NameQuest = "DeepForestIsland"
        QuestLv = 2
        NameMon = "Fishman Captain"
        CFrameQ = CFrame.new(-9809, 332, -5930)
    elseif Lv >= 1825 and Lv < 1850 then
        Ms = "Forest Pirate"
        NameQuest = "DeepForestIsland2"
        QuestLv = 1
        NameMon = "Forest Pirate"
        CFrameQ = CFrame.new(-13295, 332, -7630)
    elseif Lv >= 1850 and Lv < 1900 then
        Ms = "Mythological Pirate"
        NameQuest = "DeepForestIsland2"
        QuestLv = 2
        NameMon = "Mythological Pirate"
        CFrameQ = CFrame.new(-13295, 332, -7630)
    elseif Lv >= 1900 and Lv < 1925 then
        Ms = "Jungle Pirate"
        NameQuest = "DeepForestIsland3"
        QuestLv = 1
        NameMon = "Jungle Pirate"
        CFrameQ = CFrame.new(-11936, 332, -10551)
    elseif Lv >= 1925 and Lv < 1975 then
        Ms = "Musketeer Pirate"
        NameQuest = "DeepForestIsland3"
        QuestLv = 2
        NameMon = "Musketeer Pirate"
        CFrameQ = CFrame.new(-11936, 332, -10551)
    elseif Lv >= 1975 and Lv < 2000 then
        Ms = "Reborn Skeleton"
        NameQuest = "HauntedQuest1"
        QuestLv = 1
        NameMon = "Reborn Skeleton"
        CFrameQ = CFrame.new(-9481, 142, 5566)
    elseif Lv >= 2000 and Lv < 2025 then
        Ms = "Living Zombie"
        NameQuest = "HauntedQuest1"
        QuestLv = 2
        NameMon = "Living Zombie"
        CFrameQ = CFrame.new(-9481, 142, 5566)
    elseif Lv >= 2025 and Lv < 2050 then
        Ms = "Demonic Soul"
        NameQuest = "HauntedQuest2"
        QuestLv = 1
        NameMon = "Demonic Soul"
        CFrameQ = CFrame.new(-9515, 172, 6079)
    elseif Lv >= 2050 and Lv < 2100 then
        Ms = "Possessed Mummy"
        NameQuest = "HauntedQuest2"
        QuestLv = 2
        NameMon = "Possessed Mummy"
        CFrameQ = CFrame.new(-9515, 172, 6079)
    elseif Lv >= 2100 and Lv < 2125 then
        Ms = "Peanut Scout"
        NameQuest = "PeanutQuest1"
        QuestLv = 1
        NameMon = "Peanut Scout"
        CFrameQ = CFrame.new(-2105, 38, -10194)
    elseif Lv >= 2125 and Lv < 2150 then
        Ms = "Peanut President"
        NameQuest = "PeanutQuest2"
        QuestLv = 1
        NameMon = "Peanut President"
        CFrameQ = CFrame.new(-2105, 38, -10194)
    elseif Lv >= 2150 and Lv < 2200 then
        Ms = "Ice Cream Chef"
        NameQuest = "IceCreamQuest1"
        QuestLv = 1
        NameMon = "Ice Cream Chef"
        CFrameQ = CFrame.new(-820, 66, -10965)
    elseif Lv >= 2200 and Lv < 2250 then
        Ms = "Cookie Crafter"
        NameQuest = "CakeQuest1"
        QuestLv = 1
        NameMon = "Cookie Crafter"
        CFrameQ = CFrame.new(-2021, 38, -12028)
    elseif Lv >= 2250 and Lv < 2300 then
        Ms = "Baking Staff"
        NameQuest = "CakeQuest2"
        QuestLv = 1
        NameMon = "Baking Staff"
        CFrameQ = CFrame.new(-2021, 38, -12028)
    elseif Lv >= 2300 and Lv < 2350 then
        Ms = "Cocoa Warrior"
        NameQuest = "ChocQuest1"
        QuestLv = 1
        NameMon = "Cocoa Warrior"
        CFrameQ = CFrame.new(231, 30, -12613)
    elseif Lv >= 2350 and Lv < 2400 then
        Ms = "Sweet Thief"
        NameQuest = "ChocQuest2"
        QuestLv = 1
        NameMon = "Sweet Thief"
        CFrameQ = CFrame.new(231, 30, -12613)
    elseif Lv >= 2400 and Lv < 2450 then
        Ms = "Candy Pirate"
        NameQuest = "CandyQuest1"
        QuestLv = 1
        NameMon = "Candy Pirate"
        CFrameQ = CFrame.new(-1148, 16, -14446)
    elseif Lv >= 2450 and Lv < 2500 then
        Ms = "Isle Outlaw"
        NameQuest = "TikiQuest1"
        QuestLv = 1
        NameMon = "Isle Outlaw"
        CFrameQ = CFrame.new(-16509, 105, 162)
    elseif Lv >= 2500 and Lv < 2550 then
        Ms = "Sun-kissed Warrior"
        NameQuest = "TikiQuest2"
        QuestLv = 1
        NameMon = "Sun-kissed Warrior"
        CFrameQ = CFrame.new(-16509, 105, 162)
    elseif Lv >= 2550 and Lv < 2600 then
        Ms = "Serpent Hunter"
        NameQuest = "TikiQuest3"
        QuestLv = 1
        NameMon = "Serpent Hunter"
        CFrameQ = CFrame.new(-16662, 114, 1578)
    elseif Lv >= 2600 and Lv < 2650 then
        Ms = "Reef Bandit"
        NameQuest = "SubmergedQuest1"
        QuestLv = 1
        NameMon = "Reef Bandit"
        CFrameQ = CFrame.new(10782, -2088, 9259)
    elseif Lv >= 2650 and Lv < 2700 then
        Ms = "Sea Chanter"
        NameQuest = "SubmergedQuest2"
        QuestLv = 1
        NameMon = "Sea Chanter"
        CFrameQ = CFrame.new(10888, -2086, 10033)
    else
        Ms = "Grand Devotee"
        NameQuest = "SubmergedQuest3"
        QuestLv = 2
        NameMon = "Grand Devotee"
        CFrameQ = CFrame.new(9635, -1992, 9616)
    end

    Pos = CFrame.new(0, FLOAT_HEIGHT, 0)
end

local function TakeQuest()
    pcall(function()
        RS.Remotes.CommF_:InvokeServer("StartQuest", NameQuest, QuestLv)
    end)
end

local function AbandonQuest()
    pcall(function()
        RS.Remotes.CommF_:InvokeServer("AbandonQuest")
    end)
end

local function QuestReady()
    local ready = false
    pcall(function()
        local q = LP.PlayerGui.Main.Quest
        if q.Visible then
            if NameMon and string.len(NameMon) > 0 then
                local t = q.Container.QuestTitle.Title.Text
                if string.find(t, NameMon) then
                    ready = true
                end
            end
        end
    end)
    return ready
end

-------------------------------------------------
-- UI Main
-------------------------------------------------
local TabMain, TabInfo
local Window

local function MainStart()
    -- Destroy Key UI nếu còn tồn tại
    local oldKeyUI = LP:WaitForChild("PlayerGui"):FindFirstChild("ThanhVinhKey")
    if oldKeyUI then oldKeyUI:Destroy() end

    -- Tạo GUI mới
    local gui = Instance.new("ScreenGui")
    gui.Name = "ThanhVinhHub"
    gui.ResetOnSpawn = false
    gui.Parent = LP:WaitForChild("PlayerGui")

    local bg = Instance.new("Frame")
    bg.Size = UDim2.fromScale(1, 1)
    bg.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
    bg.Parent = gui

    local card = Instance.new("Frame")
    card.Size = UDim2.fromOffset(500, 380)
    card.Position = UDim2.new(0.5, -250, 0.5, -190)
    card.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
    card.BorderSizePixel = 0
    card.Parent = bg

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = card

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 50)
    title.BackgroundTransparency = 1
    title.Text = "ThanhVinh Hub"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 22
    title.Parent = card

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, 0, 0, 25)
    sub.Position = UDim2.new(0, 0, 0, 50)
    sub.BackgroundTransparency = 1
    sub.Text = "Auto Farm Blox Fruits"
    sub.TextColor3 = Color3.fromRGB(150, 150, 170)
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 13
    sub.Parent = card

    -- Toggle Auto Farm
    local farmToggle = Instance.new("TextButton")
    farmToggle.Size = UDim2.new(1, -40, 0, 50)
    farmToggle.Position = UDim2.new(0, 20, 0, 90)
    farmToggle.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    farmToggle.Text = "AUTO FARM LEVEL: OFF"
    farmToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    farmToggle.Font = Enum.Font.GothamBold
    farmToggle.TextSize = 14
    farmToggle.Parent = card

    local tCorner = Instance.new("UICorner")
    tCorner.CornerRadius = UDim.new(0, 8)
    tCorner.Parent = farmToggle

    local farmState = false
    farmToggle.MouseButton1Click:Connect(function()
        farmState = not farmState
        _G.AutoLevel = farmState
        farmToggle.Text = "AUTO FARM LEVEL: " .. (farmState and "ON" or "OFF")
        farmToggle.BackgroundColor3 = farmState and Color3.fromRGB(105, 75, 220) or Color3.fromRGB(25, 25, 40)
    end)

    -- Toggle Auto Nearest
    local nearToggle = Instance.new("TextButton")
    nearToggle.Size = UDim2.new(1, -40, 0, 50)
    nearToggle.Position = UDim2.new(0, 20, 0, 150)
    nearToggle.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    nearToggle.Text = "AUTO FARM NEAREST: OFF"
    nearToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    nearToggle.Font = Enum.Font.GothamBold
    nearToggle.TextSize = 14
    nearToggle.Parent = card

    local nCorner = Instance.new("UICorner")
    nCorner.CornerRadius = UDim.new(0, 8)
    nCorner.Parent = nearToggle

    local nearState = false
    nearToggle.MouseButton1Click:Connect(function()
        nearState = not nearState
        _G.AutoNear = nearState
        nearToggle.Text = "AUTO FARM NEAREST: " .. (nearState and "ON" or "OFF")
        nearToggle.BackgroundColor3 = nearState and Color3.fromRGB(105, 75, 220) or Color3.fromRGB(25, 25, 40)
    end)

    -- Auto Equip
    local equipToggle = Instance.new("TextButton")
    equipToggle.Size = UDim2.new(1, -40, 0, 50)
    equipToggle.Position = UDim2.new(0, 20, 0, 210)
    equipToggle.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    equipToggle.Text = "AUTO EQUIP: ON"
    equipToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    equipToggle.Font = Enum.Font.GothamBold
    equipToggle.TextSize = 14
    equipToggle.Parent = card

    local eCorner = Instance.new("UICorner")
    eCorner.CornerRadius = UDim.new(0, 8)
    eCorner.Parent = equipToggle

    local equipState = true
    equipToggle.MouseButton1Click:Connect(function()
        equipState = not equipState
        _G.AutoEquip = equipState
        equipToggle.Text = "AUTO EQUIP: " .. (equipState and "ON" or "OFF")
        equipToggle.BackgroundColor3 = equipState and Color3.fromRGB(105, 75, 220) or Color3.fromRGB(25, 25, 40)
    end)

    -- Auto Haki
    local hakiToggle = Instance.new("TextButton")
    hakiToggle.Size = UDim2.new(1, -40, 0, 50)
    hakiToggle.Position = UDim2.new(0, 20, 0, 270)
    hakiToggle.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    hakiToggle.Text = "AUTO HAKI: ON"
    hakiToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    hakiToggle.Font = Enum.Font.GothamBold
    hakiToggle.TextSize = 14
    hakiToggle.Parent = card

    local hCorner = Instance.new("UICorner")
    hCorner.CornerRadius = UDim.new(0, 8)
    hCorner.Parent = hakiToggle

    local hakiState = true
    hakiToggle.MouseButton1Click:Connect(function()
        hakiState = not hakiState
        _G.AutoHaki = hakiState
        hakiToggle.Text = "AUTO HAKI: " .. (hakiState and "ON" or "OFF")
        hakiToggle.BackgroundColor3 = hakiState and Color3.fromRGB(105, 75, 220) or Color3.fromRGB(25, 25, 40)
    end)
end

-------------------------------------------------
-- LOOPS
-------------------------------------------------
RunService.Stepped:Connect(function()
    if not (_G.AutoLevel or _G.AutoNear) then
        return
    end
    pcall(function()
        local c = Char()
        if not c then
            return
        end
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then
                p.CanCollide = false
            end
        end
        local h = HRP()
        if h then
            h.AssemblyLinearVelocity = Vector3.zero
            h.AssemblyAngularVelocity = Vector3.zero
        end
    end)
end)

RunService.RenderStepped:Connect(function()
    if not (_G.AutoLevel or _G.AutoNear) then
        return
    end
    NoShake()
    pcall(function()
        if not AC then
            LoadCombat()
        end
        local c = AC and AC.activeController
        if c then
            c.timeToNextAttack = 0
            c.hitboxMagnitude = HITBOX
            c.attacking = false
            StopAttackTrack(c)
        end
    end)
end)

task.spawn(function()
    while true do
        if not _G.AutoLevel then
            task.wait(0.15)
        else
            local okErr, err = pcall(function()
                CheckLevel()
                RefreshWeapon()
                AutoHaki()
                if _G.AutoEquip then
                    EquipTool(SelectWeapon)
                end

                if not QuestReady() then
                    AbandonQuest()
                    task.wait(0.15)
                    local h = HRP()
                    if h and CFrameQ then
                        if (h.Position - CFrameQ.Position).Magnitude > 10 then
                            TweenTo(CFrameQ * CFrame.new(0, 4, 0))
                        end
                        local h2 = HRP()
                        if h2 and (h2.Position - CFrameQ.Position).Magnitude <= 14 then
                            TakeQuest()
                            task.wait(0.4)
                        end
                    end
                    return
                end

                local target = nil
                for _, e in ipairs(workspace.Enemies:GetChildren()) do
                    if e.Name == Ms
                        and e:FindFirstChild("Humanoid")
                        and e:FindFirstChild("HumanoidRootPart")
                        and e.Humanoid.Health > 0
                    then
                        target = e
                        break
                    end
                end

                if target then
                    ExpandHitbox(target)
                    FloatOn(target)
                    AttackNoCoolDown()
                else
                    pcall(function()
                        local spawns = workspace:FindFirstChild("_WorldOrigin")
                        spawns = spawns and spawns:FindFirstChild("EnemySpawns")
                        if not spawns then
                            return
                        end
                        if NameMon == nil or NameMon == "" then
                            return
                        end
                        for _, s in ipairs(spawns:GetChildren()) do
                            if string.find(s.Name, NameMon) then
                                local p = s:FindFirstChild("HumanoidRootPart") or s.PrimaryPart
                                if p then
                                    TweenTo(p.CFrame * Pos)
                                elseif s:IsA("BasePart") then
                                    TweenTo(s.CFrame * Pos)
                                end
                                break
                            end
                        end
                    end)
                end
            end)
            if not okErr then
                warn("[ThanhVinh Hub] farm:", err)
            end
            task.wait(FAST_DELAY)
        end
    end
end)

task.spawn(function()
    while true do
        if not _G.AutoNear then
            task.wait(0.15)
        else
            pcall(function()
                RefreshWeapon()
                AutoHaki()
                if _G.AutoEquip then
                    EquipTool(SelectWeapon)
                end
                local h = HRP()
                if not h then
                    return
                end
                local best, bestD = nil, DETECT_RANGE
                for _, e in ipairs(workspace.Enemies:GetChildren()) do
                    if e:FindFirstChild("Humanoid")
                        and e:FindFirstChild("HumanoidRootPart")
                        and e.Humanoid.Health > 0
                    then
                        local d = (e.HumanoidRootPart.Position - h.Position).Magnitude
                        if d < bestD then
                            bestD = d
                            best = e
                        end
                    end
                end
                if best then
                    ExpandHitbox(best)
                    FloatOn(best)
                    AttackNoCoolDown()
                end
            end)
            task.wait(FAST_DELAY)
        end
    end
end)

task.spawn(function()
    local function hook(c)
        if not c then
            return
        end
        local st = c:FindFirstChild("Stun")
        if st then
            st.Changed:Connect(function()
                pcall(function()
                    if c:FindFirstChild("Stun") then
                        c.Stun.Value = 0
                    end
                end)
            end)
        end
    end
    if LP.Character then
        hook(LP.Character)
    end
    LP.CharacterAdded:Connect(function(c)
        task.wait(0.5)
        hook(c)
        AC = nil
        CancelTween(floatTween)
        CancelTween(moveTween)
    end)
end)

task.spawn(function()
    while true do
        task.wait(0.4)
        if _G.AutoLevel or _G.AutoNear then
            RefreshWeapon()
            if _G.AutoEquip then
                EquipTool(SelectWeapon)
            end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(60)
        pcall(function()
            VU:CaptureController()
            VU:ClickButton2(Vector2.new())
        end)
    end
end)

-- Chạy key UI trước
CreateKeyUI()

LoadCombat()
RefreshWeapon()