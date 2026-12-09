-- KittyWare | Rob Rush
-- Custom menu — zero external libraries
-- Place ID: 134478737307892

-- ============== SERVICES ==============
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- ============== SKYBOX DATA ==============
local Skyboxes = {
    ["Default"] = nil,
    ["Afternoon"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://162001926", SkyboxDn = "rbxassetid://161998893",
        SkyboxFt = "rbxassetid://162001897", SkyboxBk = "rbxassetid://162001887",
        SkyboxLf = "rbxassetid://162001904", SkyboxRt = "rbxassetid://162001919",
    },
    ["Blue Space"] = {
        StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://367149078", SkyboxDn = "rbxassetid://367147970",
        SkyboxFt = "rbxassetid://366731193", SkyboxBk = "rbxassetid://366731024",
        SkyboxLf = "rbxassetid://366731613", SkyboxRt = "rbxassetid://366731514",
    },
    ["Classic Roblox"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://11138465883", SkyboxDn = "rbxassetid://11138453351",
        SkyboxFt = "rbxassetid://11138458027", SkyboxBk = "rbxassetid://11138450201",
        SkyboxLf = "rbxassetid://11138460736", SkyboxRt = "rbxassetid://11138463127",
        SunTextureId = "rbxassetid://11138537872",
    },
    ["Cloudy"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://246480504", SkyboxDn = "rbxassetid://246480523",
        SkyboxFt = "rbxassetid://246480105", SkyboxBk = "rbxassetid://246480323",
        SkyboxLf = "rbxassetid://246480549", SkyboxRt = "rbxassetid://246480565",
    },
    ["Dusk"] = {
        StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://9778106496", SkyboxDn = "rbxassetid://9778110864",
        SkyboxFt = "rbxassetid://9778101192", SkyboxBk = "rbxassetid://9778108979",
        SkyboxLf = "rbxassetid://9778103329", SkyboxRt = "rbxassetid://9778104889",
    },
    ["Dawn"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://323478865", SkyboxDn = "rbxassetid://323481190",
        SkyboxFt = "rbxassetid://323480314", SkyboxBk = "rbxassetid://323479840",
        SkyboxLf = "rbxassetid://323480786", SkyboxRt = "rbxassetid://323480131",
    },
    ["Dark Skies"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://149397702", SkyboxDn = "rbxassetid://149397686",
        SkyboxFt = "rbxassetid://149397697", SkyboxBk = "rbxassetid://149397692",
        SkyboxLf = "rbxassetid://149397684", SkyboxRt = "rbxassetid://149397688",
    },
    ["Earth"] = {
        StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://15753304473", SkyboxDn = "rbxassetid://15753362674",
        SkyboxFt = "rbxassetid://15753305823", SkyboxBk = "rbxassetid://15753305495",
        SkyboxLf = "rbxassetid://15753310707", SkyboxRt = "rbxassetid://15753304774",
    },
    ["Ethereal"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://16823395515", SkyboxDn = "rbxassetid://16823388586",
        SkyboxFt = "rbxassetid://16823390254", SkyboxBk = "rbxassetid://16823386986",
        SkyboxLf = "rbxassetid://16823392344", SkyboxRt = "rbxassetid://16823394120",
    },
    ["Galaxy"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://2049518578", SkyboxDn = "rbxassetid://2049519279",
        SkyboxFt = "rbxassetid://2049519882", SkyboxBk = "rbxassetid://2049520382",
        SkyboxLf = "rbxassetid://2049522478", SkyboxRt = "rbxassetid://2049521207",
    },
    ["Heaven"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://7951703855", SkyboxDn = "rbxassetid://7951706908",
        SkyboxFt = "rbxassetid://7951694757", SkyboxBk = "rbxassetid://7951826533",
        SkyboxLf = "rbxassetid://7951697216", SkyboxRt = "rbxassetid://7951700251",
    },
    ["Milky Way"] = {
        StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://714276621", SkyboxDn = "rbxassetid://714276541",
        SkyboxFt = "rbxassetid://714276657", SkyboxBk = "rbxassetid://714276643",
        SkyboxLf = "rbxassetid://714276648", SkyboxRt = "rbxassetid://714276638",
    },
    ["Jungle"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://525546479", SkyboxDn = "rbxassetid://525544628",
        SkyboxFt = "rbxassetid://525548536", SkyboxBk = "rbxassetid://525546178",
        SkyboxLf = "rbxassetid://525550171", SkyboxRt = "rbxassetid://525545319",
    },
    ["Mountains"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://48015387", SkyboxDn = "rbxassetid://48015300",
        SkyboxFt = "rbxassetid://368388290", SkyboxBk = "rbxassetid://368385273",
        SkyboxLf = "rbxassetid://368390615", SkyboxRt = "rbxassetid://368385190",
    },
    ["Nebula"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://171448889", SkyboxDn = "rbxassetid://171448902",
        SkyboxFt = "rbxassetid://171448848", SkyboxBk = "rbxassetid://171448875",
        SkyboxLf = "rbxassetid://171448933", SkyboxRt = "rbxassetid://171448925",
    },
    ["Night"] = {
        StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://12064131", SkyboxDn = "rbxassetid://12064152",
        SkyboxFt = "rbxassetid://12064121", SkyboxBk = "rbxassetid://12064107",
        SkyboxLf = "rbxassetid://12063984", SkyboxRt = "rbxassetid://12064115",
    },
    ["Night Light"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://171447068", SkyboxDn = "rbxassetid://171447094",
        SkyboxFt = "rbxassetid://171447041", SkyboxBk = "rbxassetid://171447054",
        SkyboxLf = "rbxassetid://171447128", SkyboxRt = "rbxassetid://171447111",
    },
    ["Ocean Sky"] = {
        StarCount = 3000, SunAngularSize = 1, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://11854708161", SkyboxDn = "rbxassetid://11854687121",
        SkyboxFt = "rbxassetid://11854693863", SkyboxBk = "rbxassetid://11854686548",
        SkyboxLf = "rbxassetid://11854696162", SkyboxRt = "rbxassetid://11854698541",
        SunTextureId = "rbxassetid://4774583925", MoonTextureId = "rbxassetid://4774580371",
    },
    ["Pink Clouds"] = {
        StarCount = 1334, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://271077958", SkyboxDn = "rbxassetid://271077243",
        SkyboxFt = "rbxassetid://271042556", SkyboxBk = "rbxassetid://271042516",
        SkyboxLf = "rbxassetid://271042310", SkyboxRt = "rbxassetid://271042467",
    },
    ["Red Dusk"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://136208328681929", SkyboxDn = "rbxassetid://123407860042117",
        SkyboxFt = "rbxassetid://132624761762466", SkyboxBk = "rbxassetid://85146619291315",
        SkyboxLf = "rbxassetid://102069641249982", SkyboxRt = "rbxassetid://136526747107728",
    },
    ["Redshift"] = {
        StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://401664936", SkyboxDn = "rbxassetid://401664862",
        SkyboxFt = "rbxassetid://401664960", SkyboxBk = "rbxassetid://401664839",
        SkyboxLf = "rbxassetid://401664881", SkyboxRt = "rbxassetid://401664901",
    },
    ["Saturn"] = {
        StarCount = 3000, SunAngularSize = 10, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://1898736761", SkyboxDn = "rbxassetid://1898727189",
        SkyboxFt = "rbxassetid://1898722814", SkyboxBk = "rbxassetid://1898724755",
        SkyboxLf = "rbxassetid://1898729298", SkyboxRt = "rbxassetid://1898741025",
        MoonTextureId = "rbxassetid://0",
    },
    ["SFOTH"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://1014449", SkyboxDn = "rbxassetid://1012891",
        SkyboxFt = "rbxassetid://1012887", SkyboxBk = "rbxassetid://1012890",
        SkyboxLf = "rbxassetid://1012889", SkyboxRt = "rbxassetid://1012888",
    },
    ["Smoke"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://171410742", SkyboxDn = "rbxassetid://171410748",
        SkyboxFt = "rbxassetid://171410730", SkyboxBk = "rbxassetid://171410736",
        SkyboxLf = "rbxassetid://171410766", SkyboxRt = "rbxassetid://171410755",
    },
    ["Solid Black"] = {
        StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://2013298", SkyboxDn = "rbxassetid://2013298",
        SkyboxFt = "rbxassetid://2013298", SkyboxBk = "rbxassetid://2013298",
        SkyboxLf = "rbxassetid://2013298", SkyboxRt = "rbxassetid://2013298",
    },
    ["Space"] = {
        StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://155441905", SkyboxDn = "rbxassetid://155441905",
        SkyboxFt = "rbxassetid://155441905", SkyboxBk = "rbxassetid://155441905",
        SkyboxLf = "rbxassetid://155441905", SkyboxRt = "rbxassetid://155441905",
    },
    ["Storm"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://171410789", SkyboxDn = "rbxassetid://171410792",
        SkyboxFt = "rbxassetid://171410775", SkyboxBk = "rbxassetid://171410784",
        SkyboxLf = "rbxassetid://171410807", SkyboxRt = "rbxassetid://171410798",
    },
    ["Sunset"] = {
        StarCount = 5000, SunAngularSize = 18, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://264907379", SkyboxDn = "rbxassetid://264907909",
        SkyboxFt = "rbxassetid://264909420", SkyboxBk = "rbxassetid://264908339",
        SkyboxLf = "rbxassetid://264909758", SkyboxRt = "rbxassetid://264908886",
    },
    ["Underworld"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://171561009", SkyboxDn = "rbxassetid://171561019",
        SkyboxFt = "rbxassetid://171560968", SkyboxBk = "rbxassetid://171560994",
        SkyboxLf = "rbxassetid://171561065", SkyboxRt = "rbxassetid://171561026",
    },
    ["Vertical Milky Way"] = {
        StarCount = 3000, SunAngularSize = 1.44, MoonAngularSize = 0.57,
        SkyboxUp = "rbxassetid://5559302033", SkyboxDn = "rbxassetid://5559290893",
        SkyboxFt = "rbxassetid://5559300879", SkyboxBk = "rbxassetid://5559289158",
        SkyboxLf = "rbxassetid://5559292825", SkyboxRt = "rbxassetid://5559302989",
    },
    ["White"] = {
        StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://321136141", SkyboxDn = "rbxassetid://321136141",
        SkyboxFt = "rbxassetid://321136141", SkyboxBk = "rbxassetid://321136141",
        SkyboxLf = "rbxassetid://321136141", SkyboxRt = "rbxassetid://321136141",
    },
}

local SkyboxNames = {"Default","Afternoon","Blue Space","Classic Roblox","Cloudy","Dark Skies","Dawn","Dusk","Earth","Ethereal","Galaxy","Heaven","Jungle","Milky Way","Mountains","Nebula","Night","Night Light","Ocean Sky","Pink Clouds","Red Dusk","Redshift","Saturn","SFOTH","Smoke","Solid Black","Space","Storm","Sunset","Underworld","Vertical Milky Way","White"}

-- ============== SETTINGS STATE ==============
local Settings = {
    -- Aim
    AimbotEnabled = false,
    AimKey = "C",
    AimMode = "Hold", -- "Hold" or "Toggle"
    TeamCheck = false,
    AimPart = "Head",
    Smoothness = 5,
    FOVRadius = 150,
    ShowFOV = false,
    SilentAim = false,

    -- ESP
    ESPEnabled = false,
    BoxESP = true,
    NameESP = true,
    HealthBar = true,
    DistanceESP = false,
    SkeletonESP = false,
    Tracers = false,
    TracerOrigin = "Bottom",
    UseTeamColors = true,

    -- Gun Mods
    NoRecoil = false,
    NoSpread = false,
    RapidFire = false,
    InstaReload = false,

    -- Visuals
    Fullbright = false,
    NoFog = false,
    CustomFOV = 70,
    NoCameraShake = false,
    Chams = false,
    ChamsFillTransparency = 0.5,
    ToolChams = false,
    Skybox = "Default",
    Ambient = false,
    AmbientR = 128,
    AmbientG = 128,
    AmbientB = 128,
    ClockTime = 14,
    Brightness = 1,
    NoShadows = false,
    ForceTime = false,

    -- Misc
    Speed = false,
    SpeedValue = 24,
    InfiniteJump = false,
    Fly = false,
    FlySpeed = 60,
    CarFly = false,
    CarFlySpeed = 80,
    Noclip = false,
    Spinbot = false,
    SpinSpeed = 20,
    AntiAFK = true,
}

-- ============== THEME ==============
local rgb = Color3.fromRGB
local COLORS = {
    bg = rgb(18, 18, 22),
    sidebar = rgb(14, 14, 18),
    card = rgb(25, 25, 32),
    cardHover = rgb(32, 32, 42),
    accent = rgb(255, 255, 255),
    text = rgb(230, 230, 230),
    dim = rgb(140, 140, 150),
    dark = rgb(10, 10, 14),
    toggle_on = rgb(255, 255, 255),
    toggle_off = rgb(50, 50, 60),
    slider_bg = rgb(40, 40, 50),
    divider = rgb(35, 35, 45),
    green = rgb(80, 255, 120),
    -- Team ESP colors
    civilian = rgb(255, 255, 100),
    cop = rgb(100, 150, 255),
    criminal = rgb(255, 80, 80),
    -- Glass
    glass = rgb(30, 30, 40),
}

local FONT = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local FONT_BOLD = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local FONT_SEMI = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold)

-- ============== UTILITY ==============
local function tweenProp(obj, props, dur)
    local t = TweenService:Create(obj, TweenInfo.new(dur or 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local function roundify(frame, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 6)
    c.Parent = frame
    return c
end

local function addStroke(frame, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or rgb(40, 40, 50)
    s.Thickness = thickness or 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = frame
    return s
end

-- ============== TEAM COLOR CACHE (no lag) ==============
local teamColorCache = {}
local lastTeamUpdate = 0

local function classifyPlayer(plr)
    if not plr.Team then return "civilian" end
    local tn = string.lower(plr.Team.Name)
    if string.find(tn, "cop") or string.find(tn, "police") or string.find(tn, "officer") or string.find(tn, "guard") or string.find(tn, "law") then
        return "cop"
    end
    if string.find(tn, "criminal") or string.find(tn, "crim") or string.find(tn, "robber") or string.find(tn, "thief") or string.find(tn, "prisoner") or string.find(tn, "inmate") then
        return "criminal"
    end
    return "civilian"
end

local function refreshTeamColors()
    local now = tick()
    if now - lastTeamUpdate < 1 then return end -- Only update once per second
    lastTeamUpdate = now
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player then
            teamColorCache[plr] = classifyPlayer(plr)
        end
    end
end

local function getPlayerColor(plr)
    if not Settings.UseTeamColors then return COLORS.accent end
    local role = teamColorCache[plr] or "civilian"
    return COLORS[role] or COLORS.civilian
end

-- ============== GUI ==============
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KittyWare_RobRush"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true

pcall(function()
    if syn and syn.protect_gui then
        syn.protect_gui(ScreenGui)
        ScreenGui.Parent = game:GetService("CoreGui")
        return
    end
end)
if not ScreenGui.Parent then
    pcall(function()
        if gethui then
            ScreenGui.Parent = gethui()
            return
        end
    end)
end
if not ScreenGui.Parent then
    ScreenGui.Parent = player:WaitForChild("PlayerGui")
end

-- ============== BLUR EFFECT (Liquid Glass) ==============
local blurEffect = Instance.new("BlurEffect")
blurEffect.Name = "KW_Blur"
blurEffect.Size = 0
blurEffect.Parent = Lighting

-- Main Frame with glass transparency
local MainFrame = Instance.new("Frame")
MainFrame.Name = "Main"
MainFrame.Size = UDim2.new(0, 560, 0, 420)
MainFrame.Position = UDim2.new(0.5, -280, 0.5, -210)
MainFrame.BackgroundColor3 = COLORS.bg
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Active = true
MainFrame.Parent = ScreenGui
roundify(MainFrame, 10)
addStroke(MainFrame, rgb(60, 60, 80), 1)

-- Shadow
local Shadow = Instance.new("ImageLabel")
Shadow.Size = UDim2.new(1, 30, 1, 30)
Shadow.Position = UDim2.new(0, -15, 0, -15)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261993"
Shadow.ImageColor3 = rgb(0, 0, 0)
Shadow.ImageTransparency = 0.4
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
Shadow.ZIndex = 0
Shadow.Parent = MainFrame

-- ============== SNOWFALL SYSTEM ==============
local snowContainer = Instance.new("Frame")
snowContainer.Name = "Snow"
snowContainer.Size = UDim2.new(1, 0, 1, 0)
snowContainer.BackgroundTransparency = 1
snowContainer.ClipsDescendants = true
snowContainer.ZIndex = 0
snowContainer.Parent = MainFrame

local snowflakes = {}
local SNOWFLAKE_COUNT = 25

local function spawnSnowflake()
    local s = Instance.new("Frame")
    s.Size = UDim2.new(0, math.random(2, 4), 0, math.random(2, 4))
    local startX = math.random(0, 560)
    s.Position = UDim2.new(0, startX, 0, -6)
    s.BackgroundColor3 = rgb(255, 255, 255)
    s.BackgroundTransparency = math.random(40, 75) / 100
    s.BorderSizePixel = 0
    s.ZIndex = 0
    s.Parent = snowContainer
    roundify(s, 3)

    local duration = math.random(30, 70) / 10
    local drift = math.random(-40, 40)
    local tw = TweenService:Create(s, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
        Position = UDim2.new(0, startX + drift, 0, 430)
    })
    tw:Play()
    tw.Completed:Connect(function()
        s:Destroy()
    end)
    return s
end

-- Snowfall loop
task.spawn(function()
    while true do
        if MainFrame.Visible then
            spawnSnowflake()
        end
        task.wait(math.random(10, 30) / 100)
    end
end)

-- ============== DRAG ==============
do
    local dragging = false
    local dragStart, startPos

    MainFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            local absY = input.Position.Y - MainFrame.AbsolutePosition.Y
            if absY <= 36 then
                dragging = true
                dragStart = input.Position
                startPos = MainFrame.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        dragging = false
                    end
                end)
            end
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- Title bar
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 36)
TitleBar.BackgroundTransparency = 1
TitleBar.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -20, 1, 0)
TitleLabel.Position = UDim2.new(0, 14, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "KittyWare"
TitleLabel.FontFace = FONT_BOLD
TitleLabel.TextSize = 14
TitleLabel.TextColor3 = COLORS.accent
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(0, 100, 1, 0)
SubTitle.Position = UDim2.new(0, 92, 0, 0)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "| Rob Rush"
SubTitle.FontFace = FONT
SubTitle.TextSize = 12
SubTitle.TextColor3 = COLORS.dim
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Parent = TitleBar

-- Close button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -34, 0, 4)
CloseBtn.BackgroundColor3 = rgb(60, 30, 30)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "X"
CloseBtn.FontFace = FONT_BOLD
CloseBtn.TextSize = 12
CloseBtn.TextColor3 = rgb(255, 100, 100)
CloseBtn.AutoButtonColor = false
CloseBtn.Parent = TitleBar
roundify(CloseBtn, 6)

local menuOpen = true
local activeDropFrame = nil  -- tracks the currently open dropdown

local function setMenuVisible(vis)
    menuOpen = vis
    MainFrame.Visible = vis
    tweenProp(blurEffect, {Size = vis and 12 or 0}, 0.3)
    -- Close any open dropdown when menu hides
    if not vis and activeDropFrame then
        activeDropFrame.Visible = false
        activeDropFrame = nil
    end
end

CloseBtn.MouseButton1Click:Connect(function()
    setMenuVisible(false)
end)
CloseBtn.MouseEnter:Connect(function() tweenProp(CloseBtn, {BackgroundColor3 = rgb(80, 35, 35)}, 0.15) end)
CloseBtn.MouseLeave:Connect(function() tweenProp(CloseBtn, {BackgroundColor3 = rgb(60, 30, 30)}, 0.15) end)

-- Initial blur in
tweenProp(blurEffect, {Size = 12}, 0.4)

-- Divider
local TopDiv = Instance.new("Frame")
TopDiv.Size = UDim2.new(1, 0, 0, 1)
TopDiv.Position = UDim2.new(0, 0, 0, 36)
TopDiv.BackgroundColor3 = COLORS.divider
TopDiv.BorderSizePixel = 0
TopDiv.Parent = MainFrame

-- ============== SIDEBAR (Glass) ==============
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 115, 1, -37)
Sidebar.Position = UDim2.new(0, 0, 0, 37)
Sidebar.BackgroundColor3 = COLORS.sidebar
Sidebar.BackgroundTransparency = 0.3
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SideLayout = Instance.new("UIListLayout")
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Padding = UDim.new(0, 2)
SideLayout.Parent = Sidebar

local SidePad = Instance.new("UIPadding")
SidePad.PaddingTop = UDim.new(0, 8)
SidePad.PaddingLeft = UDim.new(0, 6)
SidePad.PaddingRight = UDim.new(0, 6)
SidePad.Parent = Sidebar

local SideDiv = Instance.new("Frame")
SideDiv.Size = UDim2.new(0, 1, 1, -37)
SideDiv.Position = UDim2.new(0, 115, 0, 37)
SideDiv.BackgroundColor3 = COLORS.divider
SideDiv.BorderSizePixel = 0
SideDiv.Parent = MainFrame

-- Content
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -117, 1, -42)
ContentArea.Position = UDim2.new(0, 117, 0, 40)
ContentArea.BackgroundTransparency = 1
ContentArea.ClipsDescendants = true
ContentArea.Parent = MainFrame

-- ============== TAB SYSTEM ==============
local currentTab = nil
local tabButtons = {}
local pageFrames = {}

local function selectTab(name)
    if currentTab == name then return end
    if currentTab and tabButtons[currentTab] then
        local old = tabButtons[currentTab]
        tweenProp(old.btn, {BackgroundTransparency = 1}, 0.15)
        tweenProp(old.icon, {TextColor3 = COLORS.dim}, 0.15)
        tweenProp(old.label, {TextColor3 = COLORS.dim}, 0.15)
        if pageFrames[currentTab] then pageFrames[currentTab].Visible = false end
    end
    currentTab = name
    local cur = tabButtons[name]
    tweenProp(cur.btn, {BackgroundTransparency = 0, BackgroundColor3 = COLORS.card}, 0.15)
    tweenProp(cur.icon, {TextColor3 = COLORS.accent}, 0.15)
    tweenProp(cur.label, {TextColor3 = COLORS.text}, 0.15)
    if pageFrames[name] then pageFrames[name].Visible = true end
end

local function createTab(name, icon, order)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = COLORS.sidebar
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.LayoutOrder = order
    btn.AutoButtonColor = false
    btn.Parent = Sidebar
    roundify(btn, 6)

    local iconLbl = Instance.new("TextLabel")
    iconLbl.Size = UDim2.new(0, 20, 1, 0)
    iconLbl.Position = UDim2.new(0, 6, 0, 0)
    iconLbl.BackgroundTransparency = 1
    iconLbl.Text = icon
    iconLbl.FontFace = FONT
    iconLbl.TextSize = 13
    iconLbl.TextColor3 = COLORS.dim
    iconLbl.Parent = btn

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Size = UDim2.new(1, -30, 1, 0)
    nameLbl.Position = UDim2.new(0, 28, 0, 0)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Text = name
    nameLbl.FontFace = FONT_SEMI
    nameLbl.TextSize = 11
    nameLbl.TextColor3 = COLORS.dim
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.Parent = btn

    local page = Instance.new("ScrollingFrame")
    page.Name = name .. "Page"
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = COLORS.dim
    page.BorderSizePixel = 0
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = ContentArea

    local pLayout = Instance.new("UIListLayout")
    pLayout.SortOrder = Enum.SortOrder.LayoutOrder
    pLayout.Padding = UDim.new(0, 5)
    pLayout.Parent = page

    local pPad = Instance.new("UIPadding")
    pPad.PaddingTop = UDim.new(0, 2)
    pPad.PaddingBottom = UDim.new(0, 10)
    pPad.PaddingLeft = UDim.new(0, 4)
    pPad.PaddingRight = UDim.new(0, 4)
    pPad.Parent = page

    tabButtons[name] = {btn = btn, icon = iconLbl, label = nameLbl}
    pageFrames[name] = page

    btn.MouseEnter:Connect(function()
        if currentTab ~= name then tweenProp(btn, {BackgroundTransparency = 0.5, BackgroundColor3 = COLORS.cardHover}, 0.12) end
    end)
    btn.MouseLeave:Connect(function()
        if currentTab ~= name then tweenProp(btn, {BackgroundTransparency = 1}, 0.12) end
    end)
    btn.MouseButton1Click:Connect(function() selectTab(name) end)

    return page
end

-- ============== CONTROL BUILDERS ==============
local function createSection(parent, title, ord)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 22)
    f.BackgroundTransparency = 1
    f.LayoutOrder = ord or 0
    f.Parent = parent

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -4, 1, 0)
    l.Position = UDim2.new(0, 2, 0, 0)
    l.BackgroundTransparency = 1
    l.Text = string.upper(title)
    l.FontFace = FONT_BOLD
    l.TextSize = 10
    l.TextColor3 = COLORS.dim
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = f
end

local function createToggle(parent, text, key, ord, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 32)
    holder.BackgroundColor3 = COLORS.card
    holder.BackgroundTransparency = 0.2
    holder.BorderSizePixel = 0
    holder.LayoutOrder = ord or 0
    holder.Parent = parent
    roundify(holder, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -58, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.FontFace = FONT
    lbl.TextSize = 11
    lbl.TextColor3 = COLORS.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder

    local tBg = Instance.new("Frame")
    tBg.Size = UDim2.new(0, 34, 0, 16)
    tBg.Position = UDim2.new(1, -44, 0.5, -8)
    tBg.BackgroundColor3 = Settings[key] and COLORS.toggle_on or COLORS.toggle_off
    tBg.BorderSizePixel = 0
    tBg.Parent = holder
    roundify(tBg, 8)

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 12, 0, 12)
    dot.Position = Settings[key] and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
    dot.BackgroundColor3 = Settings[key] and COLORS.bg or COLORS.dim
    dot.BorderSizePixel = 0
    dot.Parent = tBg
    roundify(dot, 6)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = holder

    local function refresh()
        if Settings[key] then
            tweenProp(tBg, {BackgroundColor3 = COLORS.toggle_on}, 0.18)
            tweenProp(dot, {Position = UDim2.new(1, -14, 0.5, -6), BackgroundColor3 = COLORS.bg}, 0.18)
        else
            tweenProp(tBg, {BackgroundColor3 = COLORS.toggle_off}, 0.18)
            tweenProp(dot, {Position = UDim2.new(0, 2, 0.5, -6), BackgroundColor3 = COLORS.dim}, 0.18)
        end
    end

    btn.MouseButton1Click:Connect(function()
        Settings[key] = not Settings[key]
        refresh()
        if callback then pcall(callback, Settings[key]) end
    end)
    btn.MouseEnter:Connect(function() tweenProp(holder, {BackgroundColor3 = COLORS.cardHover}, 0.12) end)
    btn.MouseLeave:Connect(function() tweenProp(holder, {BackgroundColor3 = COLORS.card}, 0.12) end)
end

local function createSlider(parent, text, key, min, max, step, ord, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 48)
    holder.BackgroundColor3 = COLORS.card
    holder.BackgroundTransparency = 0.2
    holder.BorderSizePixel = 0
    holder.LayoutOrder = ord or 0
    holder.Parent = parent
    roundify(holder, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 0, 18)
    lbl.Position = UDim2.new(0, 10, 0, 4)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.FontFace = FONT
    lbl.TextSize = 11
    lbl.TextColor3 = COLORS.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0, 46, 0, 18)
    valLbl.Position = UDim2.new(1, -54, 0, 4)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(Settings[key])
    valLbl.FontFace = FONT_SEMI
    valLbl.TextSize = 11
    valLbl.TextColor3 = COLORS.accent
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.Parent = holder

    local sBg = Instance.new("Frame")
    sBg.Size = UDim2.new(1, -20, 0, 5)
    sBg.Position = UDim2.new(0, 10, 0, 30)
    sBg.BackgroundColor3 = COLORS.slider_bg
    sBg.BorderSizePixel = 0
    sBg.Parent = holder
    roundify(sBg, 3)

    local pct = math.clamp((Settings[key] - min) / (max - min), 0, 1)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(pct, 0, 1, 0)
    fill.BackgroundColor3 = COLORS.accent
    fill.BorderSizePixel = 0
    fill.Parent = sBg
    roundify(fill, 3)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 10, 0, 10)
    knob.Position = UDim2.new(pct, -5, 0.5, -5)
    knob.BackgroundColor3 = COLORS.accent
    knob.BorderSizePixel = 0
    knob.ZIndex = 2
    knob.Parent = sBg
    roundify(knob, 5)

    local sliding = false

    local function update(x)
        local rel = math.clamp((x - sBg.AbsolutePosition.X) / sBg.AbsoluteSize.X, 0, 1)
        local raw = min + (max - min) * rel
        local v = math.floor(raw / step + 0.5) * step
        v = math.clamp(v, min, max)
        if step >= 1 then v = math.floor(v + 0.5) end
        Settings[key] = v
        local p = math.clamp((v - min) / (max - min), 0, 1)
        fill.Size = UDim2.new(p, 0, 1, 0)
        knob.Position = UDim2.new(p, -5, 0.5, -5)
        valLbl.Text = tostring(v)
        if callback then pcall(callback, v) end
    end

    sBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            sliding = true
            update(input.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            sliding = false
        end
    end)
end

local function createDropdown(parent, text, key, options, ord, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 32)
    holder.BackgroundColor3 = COLORS.card
    holder.BackgroundTransparency = 0.2
    holder.BorderSizePixel = 0
    holder.LayoutOrder = ord or 0
    holder.Parent = parent
    roundify(holder, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.48, 0, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.FontFace = FONT
    lbl.TextSize = 11
    lbl.TextColor3 = COLORS.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder

    local selBtn = Instance.new("TextButton")
    selBtn.Size = UDim2.new(0.48, 0, 0, 22)
    selBtn.Position = UDim2.new(0.50, 0, 0.5, -11)
    selBtn.BackgroundColor3 = COLORS.slider_bg
    selBtn.BorderSizePixel = 0
    selBtn.Text = " " .. tostring(Settings[key]) .. " v"
    selBtn.FontFace = FONT
    selBtn.TextSize = 10
    selBtn.TextColor3 = COLORS.text
    selBtn.AutoButtonColor = false
    selBtn.Parent = holder
    roundify(selBtn, 4)

    -- Parent dropdown to ScreenGui so it floats above everything (not clipped by ScrollingFrame)
    local maxVisible = math.min(#options, 6)
    local dropFrame = Instance.new("Frame")
    dropFrame.Size = UDim2.new(0, 140, 0, maxVisible * 24)
    dropFrame.BackgroundColor3 = COLORS.card
    dropFrame.BorderSizePixel = 0
    dropFrame.Visible = false
    dropFrame.ZIndex = 100
    dropFrame.Parent = ScreenGui
    roundify(dropFrame, 4)
    addStroke(dropFrame, COLORS.divider, 1)

    local dLayout = Instance.new("UIListLayout")
    dLayout.SortOrder = Enum.SortOrder.LayoutOrder
    dLayout.Parent = dropFrame

    for i, opt in ipairs(options) do
        local ob = Instance.new("TextButton")
        ob.Size = UDim2.new(1, 0, 0, 24)
        ob.BackgroundColor3 = COLORS.card
        ob.BackgroundTransparency = 0
        ob.BorderSizePixel = 0
        ob.Text = "  " .. opt
        ob.FontFace = FONT
        ob.TextSize = 11
        ob.TextColor3 = COLORS.text
        ob.TextXAlignment = Enum.TextXAlignment.Left
        ob.AutoButtonColor = false
        ob.LayoutOrder = i
        ob.ZIndex = 101
        ob.Parent = dropFrame

        ob.MouseEnter:Connect(function() ob.BackgroundColor3 = COLORS.cardHover end)
        ob.MouseLeave:Connect(function() ob.BackgroundColor3 = COLORS.card end)
        ob.MouseButton1Click:Connect(function()
            Settings[key] = opt
            selBtn.Text = " " .. opt .. " v"
            dropFrame.Visible = false
            activeDropFrame = nil
            if callback then pcall(callback, opt) end
        end)
    end

    selBtn.MouseButton1Click:Connect(function()
        -- Close any other open dropdown
        if activeDropFrame and activeDropFrame ~= dropFrame then
            activeDropFrame.Visible = false
        end

        local isOpen = dropFrame.Visible
        if isOpen then
            dropFrame.Visible = false
            activeDropFrame = nil
        else
            -- Position dropdown below the button on screen
            local absPos = selBtn.AbsolutePosition
            local absSize = selBtn.AbsoluteSize
            dropFrame.Position = UDim2.new(0, absPos.X, 0, absPos.Y + absSize.Y + 2)
            dropFrame.Size = UDim2.new(0, absSize.X, 0, maxVisible * 24)
            dropFrame.Visible = true
            activeDropFrame = dropFrame
        end
    end)
end

-- Keybind picker: click it, press any key to bind
local function createKeybind(parent, text, key, ord, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 30)
    holder.BackgroundColor3 = COLORS.card
    holder.BorderSizePixel = 0
    holder.LayoutOrder = ord or 0
    holder.Parent = parent
    roundify(holder, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.55, 0, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.FontFace = FONT
    lbl.TextSize = 11
    lbl.TextColor3 = COLORS.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder

    local bindBtn = Instance.new("TextButton")
    bindBtn.Size = UDim2.new(0.38, 0, 0, 22)
    bindBtn.Position = UDim2.new(0.58, 0, 0.5, -11)
    bindBtn.BackgroundColor3 = COLORS.slider_bg
    bindBtn.BorderSizePixel = 0
    bindBtn.Text = "[ " .. tostring(Settings[key]) .. " ]"
    bindBtn.FontFace = FONT_SEMI
    bindBtn.TextSize = 10
    bindBtn.TextColor3 = COLORS.accent
    bindBtn.AutoButtonColor = false
    bindBtn.Parent = holder
    roundify(bindBtn, 4)

    local listening = false
    local conn = nil

    bindBtn.MouseButton1Click:Connect(function()
        if listening then return end
        listening = true
        bindBtn.Text = "[ ... ]"
        bindBtn.TextColor3 = rgb(255, 200, 80)

        conn = UserInputService.InputBegan:Connect(function(input, gpe)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local name = input.KeyCode.Name
                Settings[key] = name
                bindBtn.Text = "[ " .. name .. " ]"
                bindBtn.TextColor3 = COLORS.accent
                listening = false
                if conn then conn:Disconnect(); conn = nil end
                if callback then pcall(callback, name) end
            elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
                Settings[key] = "Mouse2"
                bindBtn.Text = "[ Mouse2 ]"
                bindBtn.TextColor3 = COLORS.accent
                listening = false
                if conn then conn:Disconnect(); conn = nil end
                if callback then pcall(callback, "Mouse2") end
            end
        end)
    end)
end

local function createButton(parent, text, ord, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = COLORS.card
    btn.BackgroundTransparency = 0.2
    btn.BorderSizePixel = 0
    btn.LayoutOrder = ord or 0
    btn.Text = text
    btn.FontFace = FONT_SEMI
    btn.TextSize = 11
    btn.TextColor3 = COLORS.text
    btn.AutoButtonColor = false
    btn.Parent = parent
    roundify(btn, 6)

    btn.MouseEnter:Connect(function() tweenProp(btn, {BackgroundColor3 = COLORS.cardHover}, 0.12) end)
    btn.MouseLeave:Connect(function() tweenProp(btn, {BackgroundColor3 = COLORS.card}, 0.12) end)
    btn.MouseButton1Click:Connect(function()
        tweenProp(btn, {BackgroundColor3 = COLORS.accent, TextColor3 = COLORS.bg}, 0.06)
        task.delay(0.12, function()
            tweenProp(btn, {BackgroundColor3 = COLORS.card, TextColor3 = COLORS.text}, 0.15)
        end)
        if callback then pcall(callback) end
    end)
end

-- ============== NOTIFICATION ==============
local function notify(msg, dur)
    local n = Instance.new("Frame")
    n.Size = UDim2.new(0, 250, 0, 32)
    n.Position = UDim2.new(1, 10, 1, -46)
    n.AnchorPoint = Vector2.new(1, 1)
    n.BackgroundColor3 = COLORS.card
    n.BackgroundTransparency = 0.1
    n.BorderSizePixel = 0
    n.Parent = ScreenGui
    roundify(n, 6)
    addStroke(n, COLORS.divider, 1)

    local nl = Instance.new("TextLabel")
    nl.Size = UDim2.new(1, -14, 1, 0)
    nl.Position = UDim2.new(0, 7, 0, 0)
    nl.BackgroundTransparency = 1
    nl.Text = msg
    nl.FontFace = FONT
    nl.TextSize = 10
    nl.TextColor3 = COLORS.text
    nl.TextXAlignment = Enum.TextXAlignment.Left
    nl.TextTruncate = Enum.TextTruncate.AtEnd
    nl.Parent = n

    tweenProp(n, {Position = UDim2.new(1, -12, 1, -46)}, 0.25)
    task.delay(dur or 3, function()
        tweenProp(n, {Position = UDim2.new(1, 10, 1, -46)}, 0.25)
        task.delay(0.3, function() n:Destroy() end)
    end)
end

-- ============== SKYBOX FUNCTION ==============
local originalSky = nil
local customSky = nil

local function applySkybox(name)
    if name == "Default" then
        if customSky then customSky:Destroy(); customSky = nil end
        if originalSky then originalSky.Parent = Lighting end
        return
    end
    local data = Skyboxes[name]
    if not data then return end
    if not originalSky then
        originalSky = Lighting:FindFirstChildOfClass("Sky")
        if originalSky then originalSky.Parent = nil end
    end
    if customSky then customSky:Destroy() end
    customSky = Instance.new("Sky")
    customSky.Name = "KW_Sky"
    customSky.StarCount = data.StarCount or 3000
    customSky.SunAngularSize = data.SunAngularSize or 21
    customSky.MoonAngularSize = data.MoonAngularSize or 11
    customSky.SkyboxUp = data.SkyboxUp
    customSky.SkyboxDn = data.SkyboxDn
    customSky.SkyboxFt = data.SkyboxFt
    customSky.SkyboxBk = data.SkyboxBk
    customSky.SkyboxLf = data.SkyboxLf
    customSky.SkyboxRt = data.SkyboxRt
    if data.SunTextureId then customSky.SunTextureId = data.SunTextureId end
    if data.MoonTextureId then customSky.MoonTextureId = data.MoonTextureId end
    customSky.Parent = Lighting
end

-- ============== BUILD TABS ==============
local aimPage = createTab("Aim", ">", 1)
local espPage = createTab("ESP", "#", 2)
local gunPage = createTab("Gun", "!", 3)
local visPage = createTab("Visuals", "*", 4)
local miscPage = createTab("Misc", "~", 5)

-- ============ AIM TAB ============
createSection(aimPage, "Aimbot", 1)
createToggle(aimPage, "Aimbot", "AimbotEnabled", 2)
createKeybind(aimPage, "Aim Key", "AimKey", 3)
createDropdown(aimPage, "Aim Mode", "AimMode", {"Hold", "Toggle"}, 4)
createToggle(aimPage, "Silent Aim", "SilentAim", 5)
createToggle(aimPage, "Team Check", "TeamCheck", 6)
createSlider(aimPage, "Smoothness", "Smoothness", 1, 20, 1, 7)
createDropdown(aimPage, "Aim Part", "AimPart", {"Head", "HumanoidRootPart", "UpperTorso", "LowerTorso"}, 8)
createSection(aimPage, "FOV Circle", 9)
createToggle(aimPage, "Show FOV", "ShowFOV", 10)
createSlider(aimPage, "FOV Radius", "FOVRadius", 30, 500, 10, 11)

-- ============ ESP TAB ============
createSection(espPage, "Master", 1)
createToggle(espPage, "ESP Enabled", "ESPEnabled", 2)
createSection(espPage, "Components", 3)
createToggle(espPage, "Box ESP", "BoxESP", 4)
createToggle(espPage, "Name ESP", "NameESP", 5)
createToggle(espPage, "Health Bar", "HealthBar", 6)
createToggle(espPage, "Distance", "DistanceESP", 7)
createToggle(espPage, "Skeleton ESP", "SkeletonESP", 8)
createToggle(espPage, "Tracers", "Tracers", 9)
createDropdown(espPage, "Tracer Origin", "TracerOrigin", {"Bottom", "Center", "Top"}, 10)
createSection(espPage, "Team Colors", 11)
createToggle(espPage, "Use Team Colors", "UseTeamColors", 12)
createButton(espPage, "Civilian: Yellow | Cop: Blue | Criminal: Red", 13, function()
    notify("Yellow=Civilian  Blue=Cop  Red=Criminal")
end)

-- ============ GUN TAB ============
createSection(gunPage, "Gun Modifications", 1)
createToggle(gunPage, "No Recoil", "NoRecoil", 2)
createToggle(gunPage, "No Spread", "NoSpread", 3)
createToggle(gunPage, "Rapid Fire", "RapidFire", 4)
createToggle(gunPage, "Instant Reload", "InstaReload", 5)

-- ============ VISUALS TAB ============
createSection(visPage, "Lighting", 1)
createToggle(visPage, "Fullbright", "Fullbright", 2, function(v)
    if v then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
        Lighting.Ambient = rgb(180, 180, 180)
    else
        Lighting.Brightness = 1
        Lighting.GlobalShadows = true
        Lighting.Ambient = rgb(0, 0, 0)
    end
end)
createToggle(visPage, "No Fog", "NoFog", 3, function(v)
    Lighting.FogEnd = v and 100000 or 1000
    Lighting.FogStart = v and 100000 or 0
end)
createToggle(visPage, "No Shadows", "NoShadows", 4, function(v)
    Lighting.GlobalShadows = not v
end)
createToggle(visPage, "Force Time", "ForceTime", 5)
createSlider(visPage, "Clock Time", "ClockTime", 0, 24, 1, 6, function(v)
    if Settings.ForceTime then Lighting.ClockTime = v end
end)
createSlider(visPage, "Brightness", "Brightness", 0, 5, 1, 7, function(v)
    Lighting.Brightness = v
end)

createSection(visPage, "Ambiance", 8)
createToggle(visPage, "Custom Ambient", "Ambient", 9)
createSlider(visPage, "Red", "AmbientR", 0, 255, 5, 10, function()
    if Settings.Ambient then
        Lighting.Ambient = rgb(Settings.AmbientR, Settings.AmbientG, Settings.AmbientB)
    end
end)
createSlider(visPage, "Green", "AmbientG", 0, 255, 5, 11, function()
    if Settings.Ambient then
        Lighting.Ambient = rgb(Settings.AmbientR, Settings.AmbientG, Settings.AmbientB)
    end
end)
createSlider(visPage, "Blue", "AmbientB", 0, 255, 5, 12, function()
    if Settings.Ambient then
        Lighting.Ambient = rgb(Settings.AmbientR, Settings.AmbientG, Settings.AmbientB)
    end
end)

createSection(visPage, "Sky", 13)
createDropdown(visPage, "Skybox", "Skybox", SkyboxNames, 14, function(v)
    applySkybox(v)
end)

createSection(visPage, "Camera", 15)
createSlider(visPage, "Field of View", "CustomFOV", 30, 120, 1, 16)
createToggle(visPage, "No Camera Shake", "NoCameraShake", 17)

createSection(visPage, "Players", 18)
createToggle(visPage, "Chams (Highlight)", "Chams", 19)
createSlider(visPage, "Chams Fill", "ChamsFillTransparency", 0, 1, 0.1, 20)
createToggle(visPage, "Tool Chams", "ToolChams", 21)

-- ============ MISC TAB ============
createSection(miscPage, "Movement", 1)
createToggle(miscPage, "Speed", "Speed", 2)
createSlider(miscPage, "Speed Value", "SpeedValue", 16, 150, 1, 3)
createToggle(miscPage, "Infinite Jump", "InfiniteJump", 4)
createToggle(miscPage, "Fly", "Fly", 5)
createSlider(miscPage, "Fly Speed", "FlySpeed", 10, 200, 5, 6)
createToggle(miscPage, "Noclip", "Noclip", 7)

createSection(miscPage, "Vehicle", 8)
createToggle(miscPage, "Car Fly", "CarFly", 9)
createSlider(miscPage, "Car Fly Speed", "CarFlySpeed", 20, 300, 10, 10)

createSection(miscPage, "Combat", 11)
createToggle(miscPage, "Spinbot", "Spinbot", 12)
createSlider(miscPage, "Spin Speed", "SpinSpeed", 5, 100, 5, 13)

createSection(miscPage, "Utility", 14)
createToggle(miscPage, "Anti-AFK", "AntiAFK", 15)
createSection(miscPage, "Actions", 16)
createButton(miscPage, "Rejoin Server", 17, function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, player)
end)
createButton(miscPage, "Copy Place ID", 18, function()
    if setclipboard then
        setclipboard(tostring(game.PlaceId))
        notify("Copied: " .. game.PlaceId)
    end
end)
createButton(miscPage, "Discord: .gg/Kc9Ecy7uyR", 19, function()
    if setclipboard then
        setclipboard("https://discord.gg/Kc9Ecy7uyR")
        notify("Discord invite copied!")
    end
end)

-- Select first tab
selectTab("Aim")

-- ============== FOV CIRCLE ==============
local fovCircle = nil
pcall(function()
    if Drawing then
        fovCircle = Drawing.new("Circle")
        fovCircle.Thickness = 1
        fovCircle.NumSides = 64
        fovCircle.Filled = false
        fovCircle.Transparency = 0.7
        fovCircle.Color = COLORS.accent
        fovCircle.Visible = false
    end
end)

-- ============== HELPERS ==============
local function isAlive(plr)
    local c = plr and plr.Character
    if not c then return false end
    local h = c:FindFirstChildOfClass("Humanoid")
    if not h or h.Health <= 0 then return false end
    return c:FindFirstChild("HumanoidRootPart") ~= nil
end

local function getClosestPlayer()
    local best, bestDist = nil, Settings.FOVRadius
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player and isAlive(plr) then
            if Settings.TeamCheck and plr.Team and player.Team and plr.Team == player.Team then
                continue
            end
            local c = plr.Character
            local part = c:FindFirstChild(Settings.AimPart) or c:FindFirstChild("HumanoidRootPart")
            if part then
                local sp, vis = Camera:WorldToViewportPoint(part.Position)
                if vis then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d < bestDist then
                        bestDist = d
                        best = plr
                    end
                end
            end
        end
    end
    return best
end

-- ============== ESP ==============
local espCache = {}

-- Skeleton bone connections (R15)
local BONES = {
    {"Head", "UpperTorso"},
    {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"},
}

local BONES_R6 = {
    {"Head", "Torso"},
    {"Torso", "Left Arm"},
    {"Torso", "Right Arm"},
    {"Torso", "Left Leg"},
    {"Torso", "Right Leg"},
}

local function makeESP(plr)
    if espCache[plr] or not Drawing then return end
    local d = {}

    -- Black outline behind box (slim, 1px bigger on each side)
    d.boxOutline = Drawing.new("Square")
    d.boxOutline.Thickness = 3; d.boxOutline.Filled = false; d.boxOutline.Color = rgb(0, 0, 0); d.boxOutline.Visible = false

    d.box = Drawing.new("Square")
    d.box.Thickness = 1; d.box.Filled = false; d.box.Color = COLORS.accent; d.box.Visible = false

    d.name = Drawing.new("Text")
    d.name.Size = 13; d.name.Center = true; d.name.Outline = true; d.name.Color = COLORS.accent; d.name.Visible = false

    d.hpBg = Drawing.new("Line")
    d.hpBg.Thickness = 3; d.hpBg.Color = rgb(40, 40, 40); d.hpBg.Visible = false

    d.hp = Drawing.new("Line")
    d.hp.Thickness = 2; d.hp.Color = COLORS.green; d.hp.Visible = false

    d.dist = Drawing.new("Text")
    d.dist.Size = 11; d.dist.Center = true; d.dist.Outline = true; d.dist.Color = COLORS.dim; d.dist.Visible = false

    d.tracer = Drawing.new("Line")
    d.tracer.Thickness = 1; d.tracer.Color = COLORS.accent; d.tracer.Visible = false

    d.bones = {}
    for i = 1, 14 do
        local line = Drawing.new("Line")
        line.Thickness = 1
        line.Color = COLORS.accent
        line.Visible = false
        d.bones[i] = line
    end

    espCache[plr] = d
end

local function killESP(plr)
    local d = espCache[plr]
    if d then
        for _, v in pairs(d) do
            if type(v) == "table" then
                for _, line in pairs(v) do pcall(function() line:Remove() end) end
            else
                pcall(function() v:Remove() end)
            end
        end
        espCache[plr] = nil
    end
end

local function hideAll(d)
    for k, v in pairs(d) do
        if type(v) == "table" then
            for _, line in pairs(v) do pcall(function() line.Visible = false end) end
        else
            pcall(function() v.Visible = false end)
        end
    end
end

local function updateESP()
    if not Drawing then return end
    for plr, d in pairs(espCache) do
        if not Settings.ESPEnabled or not isAlive(plr) then
            hideAll(d)
            continue
        end
        local c = plr.Character
        local root = c:FindFirstChild("HumanoidRootPart")
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not root or not hum then hideAll(d); continue end

        local rp, onScreen = Camera:WorldToViewportPoint(root.Position)
        if not onScreen then hideAll(d); continue end

        local tp = Camera:WorldToViewportPoint((root.CFrame * CFrame.new(0, 3, 0)).Position)
        local bp = Camera:WorldToViewportPoint((root.CFrame * CFrame.new(0, -3, 0)).Position)
        local h = math.abs(tp.Y - bp.Y)
        local w = h * 0.55
        local cx, cy = rp.X, rp.Y

        -- Cached team color (updated once per second, not per frame)
        local espColor = getPlayerColor(plr)

        -- Box with slim black outline
        if Settings.BoxESP then
            -- Black outline (drawn first, behind — 1px bigger on each side)
            d.boxOutline.Size = Vector2.new(w + 2, h + 2)
            d.boxOutline.Position = Vector2.new(cx - w/2 - 1, cy - h/2 - 1)
            d.boxOutline.Color = rgb(0, 0, 0)
            d.boxOutline.Visible = true

            d.box.Size = Vector2.new(w, h)
            d.box.Position = Vector2.new(cx - w/2, cy - h/2)
            d.box.Color = espColor
            d.box.Visible = true
        else d.box.Visible = false; d.boxOutline.Visible = false end

        -- Name
        if Settings.NameESP then
            d.name.Text = plr.DisplayName
            d.name.Position = Vector2.new(cx, cy - h/2 - 16)
            d.name.Color = espColor
            d.name.Visible = true
        else d.name.Visible = false end

        -- Health Bar
        if Settings.HealthBar then
            local pct = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
            local bx = cx - w/2 - 5
            local bt, bb = cy - h/2, cy + h/2
            d.hpBg.From = Vector2.new(bx, bt); d.hpBg.To = Vector2.new(bx, bb); d.hpBg.Visible = true
            d.hp.From = Vector2.new(bx, bb); d.hp.To = Vector2.new(bx, bb - (bb-bt)*pct)
            d.hp.Color = Color3.fromRGB(255*(1-pct), 255*pct, 0)
            d.hp.Visible = true
        else d.hpBg.Visible = false; d.hp.Visible = false end

        -- Distance
        if Settings.DistanceESP then
            local mr = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if mr then
                d.dist.Text = math.floor((mr.Position - root.Position).Magnitude) .. "m"
                d.dist.Position = Vector2.new(cx, cy + h/2 + 4)
                d.dist.Visible = true
            end
        else d.dist.Visible = false end

        -- Tracers
        if Settings.Tracers then
            local orig
            if Settings.TracerOrigin == "Bottom" then
                orig = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
            elseif Settings.TracerOrigin == "Top" then
                orig = Vector2.new(Camera.ViewportSize.X/2, 0)
            else
                orig = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
            end
            d.tracer.From = orig; d.tracer.To = Vector2.new(cx, cy + h/2)
            d.tracer.Color = espColor
            d.tracer.Visible = true
        else d.tracer.Visible = false end

        -- Skeleton ESP
        if Settings.SkeletonESP then
            local boneList = c:FindFirstChild("UpperTorso") and BONES or BONES_R6
            for i, bonePair in ipairs(boneList) do
                local line = d.bones[i]
                if line then
                    local partA = c:FindFirstChild(bonePair[1])
                    local partB = c:FindFirstChild(bonePair[2])
                    if partA and partB then
                        local spA, visA = Camera:WorldToViewportPoint(partA.Position)
                        local spB, visB = Camera:WorldToViewportPoint(partB.Position)
                        if visA and visB then
                            line.From = Vector2.new(spA.X, spA.Y)
                            line.To = Vector2.new(spB.X, spB.Y)
                            line.Color = espColor
                            line.Visible = true
                        else
                            line.Visible = false
                        end
                    else
                        line.Visible = false
                    end
                end
            end
            for i = #boneList + 1, 14 do
                if d.bones[i] then d.bones[i].Visible = false end
            end
        else
            for i = 1, 14 do
                if d.bones[i] then d.bones[i].Visible = false end
            end
        end
    end
end

for _, p in ipairs(Players:GetPlayers()) do
    if p ~= player then makeESP(p) end
end
Players.PlayerAdded:Connect(function(p) makeESP(p) end)
Players.PlayerRemoving:Connect(function(p) killESP(p) end)

-- ============== CHAMS ==============
local chamsFolder = Instance.new("Folder")
chamsFolder.Name = "KW_Chams"
chamsFolder.Parent = Camera

local function updateChams()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player and isAlive(p) then
            local existing = chamsFolder:FindFirstChild(p.Name)
            if Settings.Chams then
                local chamColor = getPlayerColor(p)
                if not existing then
                    local hl = Instance.new("Highlight")
                    hl.Name = p.Name
                    hl.Adornee = p.Character
                    hl.FillColor = chamColor
                    hl.OutlineColor = chamColor
                    hl.FillTransparency = Settings.ChamsFillTransparency
                    hl.OutlineTransparency = 0
                    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    hl.Parent = chamsFolder
                else
                    existing.FillColor = chamColor
                    existing.OutlineColor = chamColor
                    existing.FillTransparency = Settings.ChamsFillTransparency
                end
            else
                if existing then existing:Destroy() end
            end
        end
    end
    for _, h in ipairs(chamsFolder:GetChildren()) do
        local p = Players:FindFirstChild(h.Name)
        if not p or not isAlive(p) then h:Destroy() end
    end
end

-- ============== TOOL CHAMS ==============
local toolChamsFolder = Instance.new("Folder")
toolChamsFolder.Name = "KW_ToolChams"
toolChamsFolder.Parent = Camera

local function updateToolChams()
    if not Settings.ToolChams then
        for _, h in ipairs(toolChamsFolder:GetChildren()) do h:Destroy() end
        return
    end
    -- Highlight tools held by other players
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player and isAlive(p) then
            local c = p.Character
            for _, child in ipairs(c:GetChildren()) do
                if child:IsA("Tool") then
                    local handle = child:FindFirstChild("Handle")
                    if handle then
                        local hlName = p.Name .. "_tool"
                        local existing = toolChamsFolder:FindFirstChild(hlName)
                        if not existing then
                            local hl = Instance.new("Highlight")
                            hl.Name = hlName
                            hl.Adornee = child
                            hl.FillColor = rgb(255, 170, 0)
                            hl.OutlineColor = rgb(255, 200, 50)
                            hl.FillTransparency = 0.3
                            hl.OutlineTransparency = 0
                            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            hl.Parent = toolChamsFolder
                        end
                    end
                end
            end
        end
    end
    -- Clean up stale tool chams
    for _, h in ipairs(toolChamsFolder:GetChildren()) do
        local pName = string.match(h.Name, "^(.+)_tool$")
        if pName then
            local p = Players:FindFirstChild(pName)
            if not p or not isAlive(p) then
                h:Destroy()
            else
                local c = p.Character
                local hasToolEquipped = false
                for _, child in ipairs(c:GetChildren()) do
                    if child:IsA("Tool") and child:FindFirstChild("Handle") then
                        hasToolEquipped = true
                        break
                    end
                end
                if not hasToolEquipped then h:Destroy() end
            end
        end
    end
end

-- ============== GUN MODS ==============
local function applyGunMods()
    local c = player.Character
    if not c then return end
    for _, tool in ipairs(c:GetChildren()) do
        if tool:IsA("Tool") then
            for _, desc in ipairs(tool:GetDescendants()) do
                -- No Recoil: zero out recoil values
                if Settings.NoRecoil then
                    if desc.Name == "Recoil" or desc.Name == "RecoilForce" or desc.Name == "RecoilAmount" or desc.Name == "CameraRecoil" or desc.Name == "KickBack" then
                        if desc:IsA("NumberValue") or desc:IsA("IntValue") then
                            desc.Value = 0
                        end
                    end
                end
                -- No Spread: zero out spread
                if Settings.NoSpread then
                    if desc.Name == "Spread" or desc.Name == "SpreadAngle" or desc.Name == "BulletSpread" or desc.Name == "HipSpread" or desc.Name == "AimSpread" then
                        if desc:IsA("NumberValue") or desc:IsA("IntValue") then
                            desc.Value = 0
                        end
                    end
                end
                -- Rapid Fire: set fire rate very high
                if Settings.RapidFire then
                    if desc.Name == "FireRate" or desc.Name == "RateOfFire" or desc.Name == "RPM" then
                        if desc:IsA("NumberValue") or desc:IsA("IntValue") then
                            desc.Value = 1500
                        end
                    end
                    if desc.Name == "FireDelay" or desc.Name == "Cooldown" or desc.Name == "CooldownTime" then
                        if desc:IsA("NumberValue") or desc:IsA("IntValue") then
                            desc.Value = 0
                        end
                    end
                end
                -- Instant Reload
                if Settings.InstaReload then
                    if desc.Name == "ReloadTime" or desc.Name == "ReloadSpeed" or desc.Name == "ReloadDuration" then
                        if desc:IsA("NumberValue") or desc:IsA("IntValue") then
                            desc.Value = 0
                        end
                    end
                    if desc.Name == "Ammo" or desc.Name == "CurrentAmmo" then
                        if desc:IsA("NumberValue") or desc:IsA("IntValue") then
                            local maxAmmo = tool:FindFirstChild("MaxAmmo") or tool:FindFirstChild("MagSize")
                            if maxAmmo and (maxAmmo:IsA("NumberValue") or maxAmmo:IsA("IntValue")) then
                                desc.Value = maxAmmo.Value
                            end
                        end
                    end
                end
            end
        end
    end
end

-- ============== FLY ==============
local flyBV, flyBG

local function startFly()
    local c = player.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    flyBV = Instance.new("BodyVelocity")
    flyBV.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    flyBV.Velocity = Vector3.zero
    flyBV.Parent = root
    flyBG = Instance.new("BodyGyro")
    flyBG.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
    flyBG.P = 9e4
    flyBG.Parent = root
end

local function stopFly()
    if flyBV then flyBV:Destroy(); flyBV = nil end
    if flyBG then flyBG:Destroy(); flyBG = nil end
end

-- ============== CAR FLY ==============
local carFlyBV, carFlyBG

local function getSeatedVehicle()
    local c = player.Character
    if not c then return nil end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not hum or not hum.Sit then return nil end
    local seat = hum.SeatPart
    if not seat then return nil end
    local model = seat.Parent
    while model and not model:IsA("Model") do
        model = model.Parent
    end
    if model and model:FindFirstChildOfClass("VehicleSeat") then
        return model, seat
    end
    return seat.Parent, seat
end

local function startCarFly(vehicleRoot)
    if carFlyBV then carFlyBV:Destroy() end
    if carFlyBG then carFlyBG:Destroy() end
    carFlyBV = Instance.new("BodyVelocity")
    carFlyBV.MaxForce = Vector3.new(1e7, 1e7, 1e7)
    carFlyBV.Velocity = Vector3.zero
    carFlyBV.Parent = vehicleRoot
    carFlyBG = Instance.new("BodyGyro")
    carFlyBG.MaxTorque = Vector3.new(1e7, 1e7, 1e7)
    carFlyBG.P = 9e4
    carFlyBG.Parent = vehicleRoot
end

local function stopCarFly()
    if carFlyBV then carFlyBV:Destroy(); carFlyBV = nil end
    if carFlyBG then carFlyBG:Destroy(); carFlyBG = nil end
end

-- ============== SPINBOT ==============
local spinAngle = 0

-- ============== AIMBOT KEY SYSTEM ==============
local aimActive = false
local aimToggled = false

local function isAimKeyInput(input)
    local key = Settings.AimKey
    if key == "Mouse2" then
        return input.UserInputType == Enum.UserInputType.MouseButton2
    end
    -- Match any KeyCode by name
    local ok, kc = pcall(function() return Enum.KeyCode[key] end)
    if ok and kc then
        return input.KeyCode == kc
    end
    return false
end

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if not Settings.AimbotEnabled then return end
    if not isAimKeyInput(input) then return end

    if Settings.AimMode == "Toggle" then
        aimToggled = not aimToggled
        aimActive = aimToggled
    else -- Hold
        aimActive = true
    end
end)

UserInputService.InputEnded:Connect(function(input, _)
    if Settings.AimMode == "Hold" and isAimKeyInput(input) then
        aimActive = false
    end
end)

-- ============== MAIN LOOP ==============
local lastFOV = Settings.CustomFOV
local gunModTick = 0

RunService.RenderStepped:Connect(function(dt)
    -- FOV — only set when changed
    if Settings.CustomFOV ~= lastFOV then
        Camera.FieldOfView = Settings.CustomFOV
        lastFOV = Settings.CustomFOV
    end

    -- FOV circle
    if fovCircle then
        fovCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
        fovCircle.Radius = Settings.FOVRadius
        fovCircle.Visible = Settings.ShowFOV
    end

    -- Team color cache refresh (once per second)
    refreshTeamColors()

    -- Aimbot (supports Hold/Toggle with custom key)
    if Settings.AimbotEnabled and aimActive then
        local t = getClosestPlayer()
        if t and t.Character then
            local part = t.Character:FindFirstChild(Settings.AimPart) or t.Character:FindFirstChild("HumanoidRootPart")
            if part then
                local goal = CFrame.lookAt(Camera.CFrame.Position, part.Position)
                Camera.CFrame = Camera.CFrame:Lerp(goal, 1 / Settings.Smoothness)
            end
        end
    end

    -- ESP
    updateESP()

    -- Chams
    updateChams()

    -- Tool Chams
    updateToolChams()

    -- Gun Mods (every 0.5s to avoid spam)
    gunModTick = gunModTick + dt
    if gunModTick >= 0.5 then
        gunModTick = 0
        if Settings.NoRecoil or Settings.NoSpread or Settings.RapidFire or Settings.InstaReload then
            applyGunMods()
        end
    end

    -- Camera shake
    if Settings.NoCameraShake then
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.CameraOffset = Vector3.zero end
    end

    -- Force time
    if Settings.ForceTime then
        Lighting.ClockTime = Settings.ClockTime
    end

    -- Custom ambient
    if Settings.Ambient then
        Lighting.Ambient = rgb(Settings.AmbientR, Settings.AmbientG, Settings.AmbientB)
    end

    -- Speed
    if Settings.Speed then
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = Settings.SpeedValue end
    end

    -- Noclip
    if Settings.Noclip then
        local c = player.Character
        if c then
            for _, part in ipairs(c:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end

    -- Spinbot
    if Settings.Spinbot then
        local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if root then
            spinAngle = spinAngle + Settings.SpinSpeed * dt * 20
            root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, math.rad(spinAngle), 0)
        end
    end

    -- Fly
    if Settings.Fly then
        if not flyBV then startFly() end
        local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if root and flyBV and flyBG then
            local dir = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
            if dir.Magnitude > 0 then dir = dir.Unit end
            flyBV.Velocity = dir * Settings.FlySpeed
            flyBG.CFrame = Camera.CFrame
        end
    else
        if flyBV then stopFly() end
    end

    -- Car Fly
    if Settings.CarFly then
        local vehicleModel, seat = getSeatedVehicle()
        if vehicleModel and seat then
            local vRoot = vehicleModel:FindFirstChild("VehicleSeat") or seat
            if not carFlyBV or carFlyBV.Parent ~= vRoot then
                startCarFly(vRoot)
            end
            local dir = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
            if dir.Magnitude > 0 then dir = dir.Unit end
            carFlyBV.Velocity = dir * Settings.CarFlySpeed
            carFlyBG.CFrame = Camera.CFrame
        end
    else
        if carFlyBV then stopCarFly() end
    end
end)

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if Settings.InfiniteJump then
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- Anti-AFK
pcall(function()
    if Settings.AntiAFK then
        local vu = game:GetService("VirtualUser")
        player.Idled:Connect(function()
            vu:CaptureController()
            vu:ClickButton2(Vector2.new())
        end)
    end
end)

-- ============== TOGGLE KEY ==============
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        setMenuVisible(not menuOpen)
    end
end)

-- ============== WATERMARK ==============
local WM = Instance.new("TextLabel")
WM.Size = UDim2.new(0, 170, 0, 20)
WM.Position = UDim2.new(0, 8, 0, 4)
WM.BackgroundColor3 = COLORS.card
WM.BackgroundTransparency = 0.1
WM.BorderSizePixel = 0
WM.Text = "  KittyWare | Rob Rush"
WM.FontFace = FONT_BOLD
WM.TextSize = 10
WM.TextColor3 = COLORS.accent
WM.TextXAlignment = Enum.TextXAlignment.Left
WM.Parent = ScreenGui
roundify(WM, 4)
addStroke(WM, COLORS.divider, 1)

notify("KittyWare loaded — RightShift to toggle", 4)
