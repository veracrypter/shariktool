for _, value in next, getgc(true) do
    if typeof(value) == 'table' then
        if rawget(value, "indexInstance") or rawget(value, "newindexInstance") or rawget(value, "newIndexInstance") then
            value.tvk = { "kick", function() return task.wait(9e9) end }
        end
    end
end
task.wait(1)
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/sametexe001/sametlibs/refs/heads/main/Scoot/Library.lua"))()
local Notifications; do
    local tweenService, coreGui = game:GetService("TweenService"), game:GetService("CoreGui");

    local insert, find, remove = table.insert, table.find, table.remove
    local format = string.format

    local newInstance = Instance.new
    local fromRGB = Color3.fromRGB

    local notificationPositions = {
        ["Middle"] = UDim2.new(0.445, 0, 0.7, 0),
        ["MiddleRight"] = UDim2.new(0.85, 0, 0.7, 0),
        ["MiddleLeft"] = UDim2.new(0.01, 0, 0.7, 0),

        ["Top"] = UDim2.new(0.445, 0, 0.007, 0),
        ["TopLeft"] = UDim2.new(0.06, 0, 0.001, 0),
        ["TopRight"] = UDim2.new(0.8, 0, 0.001, 0),
    };

    local function protectScreenGui(screenGui)
        if syn and syn.protect_gui then
            syn.protect_gui(screenGui);
            screenGui.Parent = coreGui
        elseif gethui then
            screenGui.Parent = gethui();
        else
            screenGui.Parent = coreGui();
        end
    end

    local function createObject(className, properties)
        local instance = newInstance(className);

        for index, value in next, properties do
            instance[index] = value
        end

        return instance
    end

    local function fadeObject(object, onTweenCompleted)
        local tweenInformation = tweenService:Create(object, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        });

        tweenInformation.Completed:Connect(onTweenCompleted);
        tweenInformation:Play();
    end

    local notifications = {}; do
        function notifications.new(settings)
            assert(settings, "missing argument #1 in function notifications.new(settings)");
            assert(typeof(settings) == "table", format("expected table for argument #1 in function notifications.new(settings), got %s", typeof(settings)));

            local notificationSettings = {ui = {notificationsFrame = nil, notificationsFrame_UIListLayout = nil}};

            for setting, value in next, settings do
                notificationSettings[setting] = value
            end

            setmetatable(notificationSettings, {__index = notifications});
            return notificationSettings
        end

        function notifications:SetNotificationLifetime(number)
            assert(number, "missing argument #1 in function SetNotificationLifetime(number)");
            assert(typeof(number) == "number",  format("expected number for argument #1 in function SetNotificationLifetime, got %s", typeof(number)));

            self.NotificationLifetime = number
        end

        function notifications:SetTextColor(color3)
            assert(color3, "missing argument #1 in function SetTextColor(Color3)");
            assert(typeof(color3) == "Color3", format("expected Color3 for argument #1 in function SetTextColor3, got %s", typeof(color3)));

            self.TextColor = color3
        end

        function notifications:SetTextSize(number)
            assert(number, "missing argument #1 in function SetTextSize(number)");
            assert(typeof(number) == "number",  format("expected number for argument #1 in function SetTextSize, got %s", typeof(number)));

            self.TextSize = number
        end

        function notifications:SetTextStrokeTransparency(number)
            assert(number, "missing argument #1 in function SetTextStrokeTransparency(number)");
            assert(typeof(number) == "number",  format("expected number for argument #1 in function SetTextStrokeTransparency, got %s", typeof(number)));

            self.TextStrokeTransparency = number
        end

        function notifications:SetTextStrokeColor(color3)
            assert(color3, "missing argument #1 in function SetTextStrokeColor(Color3)");
            assert(typeof(color3) == "Color3", format("expected Color3 for argument #1 in function SetTextStrokeColor, got %s", typeof(color3)));

            self.TextStrokeColor = color3
        end

        function notifications:SetTextFont(font)
            assert(font, "missing argument #1 in function SetTextFont(Font)");
            assert((typeof(font) == "string" or typeof(font) == "EnumItem"))

            self.TextFont = Enum.Font[font];
        end

        function notifications:SetTextFontFace(fontFace)
            self.TextFontFace = fontFace
        end

        function notifications:BuildNotificationUI()
            if notifications_screenGui then
                notifications_screenGui:Destroy();
            end

            getgenv().notifications_screenGui = createObject("ScreenGui", {
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            }); protectScreenGui(notifications_screenGui);

            self.ui.notificationsFrame = createObject("Frame", {
                Name = "notificationsFrame",
                Parent = notifications_screenGui,
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                BackgroundTransparency = 1.000,
                Position = notificationPositions[self.NotificationPosition],
                Size = UDim2.new(0, 236, 0, 215)
            });

            self.ui.notificationsFrame_UIListLayout = createObject("UIListLayout", {
                Name = "notificationsFrame_UIListLayout",
                Parent = self.ui.notificationsFrame,
                Padding = UDim.new(0, 1),
                SortOrder = Enum.SortOrder.LayoutOrder
            });
        end

        function notifications:Notify(text)
            local notification = createObject("TextLabel", {
                Name = "notification",
                Parent = self.ui.notificationsFrame,
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                BackgroundTransparency = 1.000,
                Size = UDim2.new(1, 0, 0, 14),
                Text = text,

                Font = self.TextFont,
                TextColor3 = self.TextColor,
                TextSize = self.TextSize,
                TextStrokeColor3 = self.TextStrokeColor,
                TextStrokeTransparency = self.TextStrokeTransparency,
                TextXAlignment = Enum.TextXAlignment.Center,
            });

            if self.TextFontFace then
                notification.FontFace = self.TextFontFace
            end

            task.delay(self.NotificationLifetime, function()
                fadeObject(notification, function()
                    notification:Destroy();
                end);
            end);
        end
    end

    Notifications = notifications
end

local HitLog = Notifications.new({ NotificationPosition = "Middle" })
HitLog:SetNotificationLifetime(1.5)
HitLog:SetTextColor(Color3.fromRGB(255, 255, 255))
HitLog:SetTextSize(12)
HitLog:SetTextStrokeColor(Color3.new(0, 0, 0))
HitLog:SetTextStrokeTransparency(0)
HitLog:SetTextFont("SourceSansBold")
HitLog:BuildNotificationUI()

task.wait(0.1)

if HitLog.ui and HitLog.ui.notificationsFrame then
    local frame = HitLog.ui.notificationsFrame
    frame.AnchorPoint = Vector2.new(0.5, 1)
    frame.Position = UDim2.new(0.5, 0, 0.85, 0)
    frame.Size = UDim2.new(0, 600, 0, 200)
    frame.ClipsDescendants = true
end

local HitLogSett = { On = false, LastLogTime = 0, MinInterval = 0.15 }

local Plrs  = game:GetService("Players")
local RepSt = game:GetService("ReplicatedStorage")
local RS    = game:GetService("RunService")
local UIS   = game:GetService("UserInputService")
local LP    = Plrs.LocalPlayer
local Cam   = workspace.CurrentCamera

local Playerlist

local function get_player_status(player)
    local entry = Playerlist and Playerlist.Players and Playerlist.Players[player.Name]
    if entry and entry.PlayerStatus and entry.PlayerStatus.Instance then
        return entry.PlayerStatus.Instance.Text
    end
    return "Neutral"
end

local RB = {
    Enabled            = false,
    FovLimit           = true,
    ShowFov            = true,
    FovRadius          = 150,
    FovColor           = Color3.new(1, 1, 1),
    FireRate           = 50,
    CheckDowned        = false,
    CheckTeam          = false,
    FovCircle          = nil,
    FovUpdateConn      = nil,
    TPHit              = false,
    TPHitPrevFovLimit  = nil,
    TPHitReturnDelay   = 0.15,
    TPHitInterval      = 0.5,
    SpectateTarget     = false,
    NoFallDamage       = false,
    NoFallDamageMethod = "Block Remote",
    NoFallDamageFF     = nil,
    NoFallDamageCharConn = nil,
    SphereMode         = "Fibonacci",
}

local BB = {
    On = false,
    Col = Color3.fromRGB(255, 0, 0),
    Thick = 0.1,
    Life = 2,
    Type = "Beam",
    Trans = 0.7,
    Active = {},
    CurTex = "DNA",
    CustomTex = "rbxassetid://7071778278",
    Conns = {},
}

local TTexs = {
    ["Obelus"]       = {Tex = "rbxassetid://2382169232",    Len = 5,  Spd = 0, Mode = "Stretch", Segs = 1,  W0 = 0.3, W1 = 0.3},
    ["BoltBeam"]     = {Tex = "rbxassetid://7151778302",    Len = 1,  Spd = 1, Mode = "Stretch", Segs = 10, W0 = 1.2, W1 = 1.2},
    ["DNA"]          = {Tex = "rbxassetid://7071778278",    Len = 12, Spd = 1, Mode = "Wrap",    Segs = 1,  W0 = 0.6, W1 = 0.6},
    ["Straight"]     = {Tex = "rbxassetid://4595131819",    Len = 5,  Spd = 0, Mode = "Stretch", Segs = 1,  W0 = 0.3, W1 = 0.3},
    ["Taser"]        = {Tex = "rbxassetid://446111271",     Len = 8,  Spd = 1, Mode = "Stretch", Segs = 6,  W0 = 0.8, W1 = 0.8},
    ["Edge"]         = {Tex = "rbxassetid://9149045341",    Len = 6,  Spd = 1, Mode = "Stretch", Segs = 1,  W0 = 0.6, W1 = 0.6},
    ["Energy"]       = {Tex = "rbxassetid://6091341618",    Len = 10, Spd = 1, Mode = "Wrap",    Segs = 4,  W0 = 0.9, W1 = 0.9},
}

local HitSounds = {
    ["Rust"]      = "rbxassetid://5043539486",
    ["Minecraft"] = "rbxassetid://7151570575",
    ["Neverlose"] = "rbxassetid://6607204501",
}
local HSett = { On = true, SoundId = "rbxassetid://5043539486", Vol = 1 }
local HSound = Instance.new("Sound")
HSound.Volume  = HSett.Vol
HSound.SoundId = HSett.SoundId
HSound.Parent  = workspace

local function UpdHSound()
    HSound.SoundId = HSett.SoundId
    HSound.Volume  = HSett.Vol
end

local function PlayHSound()
    if not HSett.On then return end
    pcall(function() HSound:Play() end)
end

local function findMzl(gun)
    if not gun or gun.Parent == nil then return nil end
    local names = {"Muzzle", "Flash", "FirePoint", "Handle", "WeaponHandle"}
    for _, n in pairs(names) do
        local p = gun:FindFirstChild(n)
        if p and p:IsA("BasePart") then return p end
    end
    return gun:FindFirstChildWhichIsA("BasePart") or gun
end

local function crBeam(sPos, ePos, col)
    if not BB.On or not sPos or not ePos then return nil end
    local bm, a0, a1
    local suc, err = pcall(function()
        bm = Instance.new("Beam")
        a0 = Instance.new("Attachment")
        a1 = Instance.new("Attachment")
        local par = workspace:FindFirstChild("Terrain") or workspace
        a0.Position = sPos; a0.Parent = par
        a1.Position = ePos; a1.Parent = par
        bm.Attachment0 = a0; bm.Attachment1 = a1
        bm.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, col), ColorSequenceKeypoint.new(1, col)})
        local tData = TTexs[BB.CurTex] or TTexs["Classic"]
        bm.Width0 = tData.W0 or BB.Thick
        bm.Width1 = tData.W1 or (BB.Thick * 0.5)
        if BB.CurTex == "Custom" then bm.Texture = BB.CustomTex else bm.Texture = tData.Tex end
        bm.TextureLength = tData.Len; bm.TextureSpeed = tData.Spd
        bm.TextureMode = Enum.TextureMode[tData.Mode] or Enum.TextureMode.Wrap
        if tData.Segs then bm.Segments = tData.Segs end
        bm.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, BB.Trans * 0.5),
            NumberSequenceKeypoint.new(0.5, BB.Trans),
            NumberSequenceKeypoint.new(1, 1)
        })
        bm.FaceCamera = true; bm.LightEmission = 0.5; bm.LightInfluence = 0.1; bm.Parent = par
    end)
    if not suc then
        if bm then bm:Destroy() end
        if a0 then a0:Destroy() end
        if a1 then a1:Destroy() end
        return nil
    end
    local id = #BB.Active + 1
    BB.Active[id] = {Beam = bm, Atts = {a0, a1}, Created = tick(), Type = "Beam"}
    task.delay(BB.Life, function()
        if BB.Active[id] then
            pcall(function()
                if bm and bm.Parent then bm:Destroy() end
                for _, a in ipairs(BB.Active[id].Atts) do
                    if a and a.Parent then a:Destroy() end
                end
            end)
            BB.Active[id] = nil
        end
    end)
    return id
end

local function crLine(sPos, ePos, col)
    if not BB.On or not sPos or not ePos then return nil end
    local line
    local suc, err = pcall(function()
        if not Drawing then error("Drawing lib not available") end
        line = Drawing.new("Line")
        line.Visible = true
        line.From = Vector2.new(sPos.X, sPos.Y)
        line.To = Vector2.new(ePos.X, ePos.Y)
        line.Color = col
        line.Thickness = math.floor(BB.Thick * 10)
        line.Transparency = BB.Trans
        line.ZIndex = 999
    end)
    if not suc then warn("Line tracer fail:", err); return nil end
    local id = #BB.Active + 1
    BB.Active[id] = {Line = line, Created = tick(), Type = "Line"}
    local st = tick()
    task.spawn(function()
        while tick() - st < BB.Life do
            if BB.Active[id] and BB.Active[id].Line then
                local el = tick() - st
                local a = 1 - (el / BB.Life)
                pcall(function() BB.Active[id].Line.Transparency = 1 - (a * (1 - BB.Trans)) end)
            end
            task.wait(0.01)
        end
        if BB.Active[id] and BB.Active[id].Line then
            pcall(function() BB.Active[id].Line:Remove() end)
            BB.Active[id] = nil
        end
    end)
    return id
end

local function crAstralix(sPos, ePos, col)
    if not BB.On or not sPos or not ePos then return nil end
    local suc, err = pcall(function()
        local dir    = (ePos - sPos)
        local dist   = dir.Magnitude
        local mid    = sPos + dir * 0.5
        local cf     = CFrame.lookAt(mid, ePos) * CFrame.Angles(0, math.rad(90), 0)

        local par = Instance.new("Part")
        par.Name         = "RapidSting"
        par.Size         = Vector3.new(dist, 0.1, 0.1)
        par.CFrame       = cf
        par.Anchored     = true
        par.CanCollide   = false
        par.CanQuery     = false
        par.CanTouch     = false
        par.CastShadow   = false
        par.Massless     = true
        par.Transparency = 1
        par.Parent       = workspace

        local trFd = NumberSequence.new({NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(1,1)})
        local szSeq = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1.5),
            NumberSequenceKeypoint.new(0.5, 1),
            NumberSequenceKeypoint.new(1, 0)
        })
        local sqSeq = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.5),
            NumberSequenceKeypoint.new(1, 0)
        })

        local function mkSlash(name, tex)
            local pe = Instance.new("ParticleEmitter")
            pe.Name              = name
            pe.Brightness        = 2
            pe.Color             = ColorSequence.new(col)
            pe.LightEmission     = 1; pe.LightInfluence = 0
            pe.Orientation       = Enum.ParticleOrientation.VelocityParallel
            pe.Size              = szSeq
            pe.Squash            = sqSeq
            pe.Texture           = tex
            pe.Transparency      = trFd
            pe.ZOffset           = 0
            pe.EmissionDirection = Enum.NormalId.Back
            pe.Enabled           = true
            pe.Lifetime          = NumberRange.new(0.3, 0.3)
            pe.Rate              = 10
            pe.Rotation          = NumberRange.new(90, 90)
            pe.RotSpeed          = NumberRange.new(0, 0)
            pe.Speed             = NumberRange.new(40, 40)
            pe.SpreadAngle       = Vector2.new(0, 0)
            pe.Shape             = Enum.ParticleEmitterShape.Box
            pe.ShapeInOut        = Enum.ParticleEmitterShapeInOut.Outward
            pe.ShapeStyle        = Enum.ParticleEmitterShapeStyle.Surface
            pe.Drag              = 2
            pe.LockedToPart      = false
            pe:SetAttribute("EmitCount", 1)
            pe.Parent            = par
            pe:Emit(math.ceil(dist / 2))
            pe.Enabled = false
            return pe
        end

        local sl1 = mkSlash("MainSlash1", "http://www.roblox.com/asset/?id=6820821916")
        local sl2 = mkSlash("MainSlash2", "http://www.roblox.com/asset/?id=12684715885")

        local weld = Instance.new("Motor6D")
        weld.Name         = "Weld"
        weld.C0           = CFrame.new(-dist * 0.5 - 0.023, 0, -6.5)
        weld.C1           = CFrame.new(0, 0, 0)
        weld.Part1        = par
        weld.MaxVelocity  = 0
        weld.Parent       = par

        local id = #BB.Active + 1
        BB.Active[id] = {Part = par, Atts = {sl1, sl2, weld}, Created = tick(), Type = "Astralix"}
        task.delay(BB.Life, function()
            if BB.Active[id] then
                pcall(function() if par and par.Parent then par:Destroy() end end)
                BB.Active[id] = nil
            end
        end)
    end)
end

local function crTracer(sPos, ePos, col)
    if not BB.On then return nil end
    if not sPos or not ePos then return nil end
    if BB.CurTex == "Astralix" then
        return crAstralix(sPos, ePos, col)
    elseif BB.Type == "Beam" then
        return crBeam(sPos, ePos, col)
    elseif BB.Type == "Line" and Drawing then
        return crLine(sPos, ePos, col)
    end
    return nil
end

local function clrTracers()
    for id, t in pairs(BB.Active) do
        pcall(function()
            if t.Beam then t.Beam:Destroy()
            elseif t.Line then t.Line:Remove()
            elseif t.Part then t.Part:Destroy() end
            if t.Atts then
                for _, a in ipairs(t.Atts) do
                    if a and a.Parent then a:Destroy() end
                end
            end
        end)
        BB.Active[id] = nil
    end
    BB.Active = {}
end

local function setupBB()
    local ev2 = RepSt:FindFirstChild("Events2")
    if ev2 then
        local viz = ev2:FindFirstChild("Visualize")
        if viz then
            local c = viz.Event:Connect(function(_, sc, _, gun, _, sPos, bps)
                if not BB.On or not bps then return end
                local char = LP.Character; if not char then return end
                local myTool = char:FindFirstChildOfClass("Tool"); if myTool ~= gun then return end
                local mzl = findMzl(gun); local mzlPos = mzl and mzl.Position or sPos
                for _, bDir in pairs(bps) do
                    local ray = Ray.new(mzlPos, bDir * 1000)
                    local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {Cam, char, gun})
                    local ePos = hit and hitPos or mzlPos + (bDir * 500)
                    crTracer(mzlPos, ePos, BB.Col)
                end
            end)
            table.insert(BB.Conns, c)
        end
    end
    local ev = RepSt:FindFirstChild("Events")
    if ev then
        local fire = ev:FindFirstChild("GNX_S")
        if fire then
            local c = fire.OnClientEvent:Connect(function(st, sc, gun, ft, sPos, dirs, silenced)
                if not BB.On or not dirs then return end
                local char = LP.Character; if not char then return end
                local tool = char:FindFirstChildOfClass("Tool"); if tool ~= gun then return end
                local mzl = findMzl(gun); local mzlPos = mzl and mzl.Position or sPos
                for _, dir in pairs(dirs) do
                    local ray = Ray.new(mzlPos, dir * 1000)
                    local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {Cam, char, gun})
                    local ePos = hit and hitPos or mzlPos + (dir * 500)
                    crTracer(mzlPos, ePos, BB.Col)
                end
            end)
            table.insert(BB.Conns, c)
        end
    end
end

local function toggleBB(state)
    BB.On = state
    if BB.On then
        clrTracers()
        for _, c in pairs(BB.Conns) do if c then c:Disconnect() end end
        BB.Conns = {}
        local suc, err = pcall(setupBB)
        if not suc then warn("BB setup fail:", err) end
        local charC = LP.CharacterAdded:Connect(function()
            if not BB.On then return end
            clrTracers()
            task.wait(1); pcall(setupBB)
        end)
        table.insert(BB.Conns, charC)
        local remC = LP.CharacterRemoving:Connect(function() if BB.On then clrTracers() end end)
        table.insert(BB.Conns, remC)
    else
        clrTracers()
        for _, c in pairs(BB.Conns) do if c then c:Disconnect() end end
        BB.Conns = {}
    end
end

local Window = Library:Window({
    Logo = "77218680285262",
    FadeTime = 0.3,
})

local Watermark = Library:Watermark("priv13 | test | v2.4")
local KeybindList = Library:KeybindList()

local CombatPage = Window:Page({Name = "Combat", Columns = 2})
local VisualsPage = Window:Page({Name = "Visuals", Columns = 2})
local MiscPage = Window:Page({Name = "Misc", Columns = 2})
local PlayersPage = Window:Page({Name = "Players", Columns = 2})
local SettingsPage = Library:CreateSettingsPage(Window, Watermark, KeybindList)

local esp_workspace     = cloneref(game:GetService("Workspace"))
local esp_run           = cloneref(game:GetService("RunService"))
local esp_http_service  = cloneref(game:GetService("HttpService"))
local esp_players       = cloneref(game:GetService("Players"))

local vec2 = Vector2.new
local vec3 = Vector3.new
local dim2 = UDim2.new
local dim = UDim.new
local rect = Rect.new
local cfr = CFrame.new
local empty_cfr = cfr()
local point_object_space = empty_cfr.PointToObjectSpace
local angle = CFrame.Angles
local dim_offset = UDim2.fromOffset

local espcolor = Color3.new
local rgb = Color3.fromRGB
local hex = Color3.fromHex
local hsv = Color3.fromHSV
local rgbseq = ColorSequence.new
local rgbkey = ColorSequenceKeypoint.new
local numseq = NumberSequence.new
local numkey = NumberSequenceKeypoint.new

local esp_camera = esp_workspace.CurrentCamera

local flags = { 
    ["Enabled"] = false;
    ["Names"] = true;
    ["Name_Color"] = { Color = rgb(255, 255, 255) };
    ["Name_Mode"] = "Both";
    ["Boxes"] = true;
    ["Box_Type"] = "Corner";
    ["Box_Color"] = { Color = rgb(0, 255, 0) };
    ["Box_Gradient"] = false;
    ["Box_Gradient_Color"] = { Color = rgb(255, 255, 255) };
    ["Healthbar"] = true;
    ["Health_High"] = { Color = rgb(0, 255, 0) };
    ["Health_Low"] = { Color = rgb(255, 0, 0) };
    ["Healthbar_Gradient"] = false;
    ["Healthbar_Gradient_Color"] = { Color = rgb(255, 255, 255) };
    ["Distance"] = true;
    ["Weapon"] = true;
    ["Distance_Color"] = { Color = rgb(0, 255, 0) };
    ["Weapon_Color"] = { Color = rgb(0, 255, 255) };
    ["Max_Distance"] = 1000;
}

local fonts = {}; do
    function Register_Font(Name, Weight, Style, Asset)
        if not isfile(Asset.Id) then
            writefile(Asset.Id, Asset.Font)
        end

        if isfile(Name .. ".font") then
            delfile(Name .. ".font")
        end

        local Data = {
            name = Name,
            faces = {
                {
                    name = "Normal",
                    weight = Weight,
                    style = Style,
                    assetId = getcustomasset(Asset.Id),
                },
            },
        }
        writefile(Name .. ".font", esp_http_service:JSONEncode(Data))

        return getcustomasset(Name .. ".font");
    end

    local function b64decode(s)
        if crypt then
            if crypt.base64 and crypt.base64.decode then return crypt.base64.decode(s) end
            if crypt.base64decode then return crypt.base64decode(s) end
        end
        if base64decode then return base64decode(s) end
        if base64_decode then return base64_decode(s) end
        return s
    end

    local MinecraftiaB64 = "AAEAAAANAIAAAwBQRFNJRwAAAAEAAQX0AAAACEdERUYDBAAkAAEF/AAAAChPUy8y1NZFSAAAANwAAABgY21hcNZo3swAAQp8AAAIOGdhc3AAAAADAAEF7AAAAAhnbHlmEGqBuwAAGjgAANTQaGVhZAZHGCYAAPpgAAAANmhoZWERQQ7WAAAZ9AAAACRobXR4Ywj7gAAA+pgAAAtUbG9jYQEl1TwAAO8IAAALWG1heHAC4wA8AAAaGAAAACBuYW1lomnC7QABBiQAAARWcG9zdN5ON9IAAAE8AAAYuAADBGEBkAAFAAQDAAMAAAABgAMAAwAAAAMAAEwBMgAAAAAEAAAAAAAAAKAAAL9AAGB7AAAAAAAAAABGU1RSAEAAIPsCCQADAAAACoD9wAAAAf8AAAAAB4AJAAAAACAAAQACAAAAAAAAAJgATAAAAAAAAAAAAAAAAAAAAAAAAAAAAtUAAAABAAIAAwAEAAUABgAHAAgACQAKAAsADAANAA4ADwAQABEAEgATABQAFQAWABcAGAAZABoAGwAcAB0AHgAfACAAIQAiACMAJAAlACYAJwAoACkAKgArACwALQAuAC8AMAAxADIAMwA0ADUANgA3ADgAOQA6ADsAPAA9AD4APwBAAEEAQgBDAEQARQBGAEcASABJAEoASwBMAE0ATgBPAFAAUQBSAFMAVABVAFYAVwBYAFkAWgBbAFwAXQBeAF8AYABhAKMAhACFAL0AlgDoAIYAjgCLAJ0AqQCkAIoA2gCDAJMA8gDzAI0AlwCIAMMA3gDxAJ4AqgD1APQA9gCiAK0AyQDHAK4AYgBjAJAAZADLAGUAyADKAM8AzADNAM4A6QBmANMA0ADRAK8AZwDwAJEA1gDUANUAaADrAO0AiQBqAGkAawBtAGwAbgCgAG8AcQBwAHIAcwB1AHQAdgB3AOoAeAB6AHkAewB9AHwAuAChAH8AfgCAAIEA7ADuALoBAgEDAQQBBQEGAQcA/QD+AQgBCQEKAQsA/wEAAQwBDQEOAQEBDwEQAREBEgETARQBFQEWARcBGAEZARoA+AD5ARsBHAEdAR4BHwEgASEBIgEjASQBJQEmAScBKAEpASoA+gDXASsBLAEtAS4BLwEwATEBMgEzATQBNQE2ATcBOAE5AOIA4wE6ATsBPAE9AT4BPwFAAUEBQgFDAUQBRQFGAUcBSACwALEBSQFKAUsBTAFNAU4BTwFQAVEBUgD7APwA5ADlAVMBVAFVAVYBVwFYAVkBWgFbAVwBXQFeAV8BYAFhAWIBYwFkAWUBZgFnAWgAuwFpAWoBawFsAOYA5wFtAW4BbwFwAKYBcQFyAXMBdAF1AXYBdwF4AXkBegF7AXwBfQF+AX8BgAGBAYIBgwGEAYUBhgGHAYgBiQGKANgA4QGLAYwBjQDbANwA3QDgANkA3wGOAY8BkAGRAZIBkwGUAZUBlgGXAZgBmQGaAZsBnAGdAZ4BnwGgAaEBogGjAaQBpQGmAacBqAGpAaoBqwGsAa0BrgGvAbABsQGyAJ8BswG0AbUBtgG3AbgBuQG6AbsBvAG9Ab4BvwHAAcEBwgHDAcQBxQHGAccByACbAckBygHLAcwBzQHOAc8B0AHRAdIB0wHUAdUB1gHXAdgB2QHaAdsB3AHdAd4B3wHgAeEB4gHjAeQB5QHmAecB6AHpAeoB6wHsAe0B7gHvAfAB8QHyAfMB9AH1AfYB9wH4AfkB+gH7AfwB/QH+Af8CAAIBAgICAwIEAgUCBgIHAggCCQIKAgsCDAINAg4CDwIQAhECEgITAhQCFQIWAhcCGAIZAhoCGwIcAh0CHgIfAiACIQIiAiMCJAIlAiYCJwIoAikCKgIrAiwCLQIuAi8CMAIxAjICMwI0AjUCNgI3AjgCOQI6AjsCPAI9Aj4CPwJAAkECQgJDAkQCRQJGAkcCSAJJAkoCSwJMAk0CTgJPAlACUQJSAlMCVAJVAlYCVwJYAlkCWgJbAlwCXQJeAl8CYAJhAmICYwJkAmUCZgJnAmgCaQJqAmsCbAJtAm4CbwJwAnECcgJzAnQCdQJ2AncCeAJ5AnoCewJ8An0CfgJ/AoACgQKCAoMChAKFAoYChwKIAokCigC2ALcAxAKLALQAtQDFAowAggDCAIcCjQCrAMYCjgKPApACkQC+AL8AvAKSApMClAKVApYClwKYApkCmgKbApwCnQKeAp8CoAKhAqICowKkAqUCpgKnAqgCqQKqAqsCrAKtAq4CrwKwAIwCsQKyArMCtAK1ArYCtwK4ArkCugK7ArwCvQK+Ar8CwALBAsICwwLEAsUCxgLHAsgCyQLKAssAqAClAJIAnALMAKcAjwCUAJUCzQLOAs8C0ALRAtIC0wLUAtUC1gLXAtgC2QLaAtsC3ALdAt4AwADBB0FtYWNyb24HYW1hY3JvbgZBYnJldmUGYWJyZXZlB0FvZ29uZWsHYW9nb25lawtDY2lyY3VtZmxleAtjY2lyY3VtZmxleARDZG90BGNkb3QGRGNhcm9uBmRjYXJvbgZEY3JvYXQHRW1hY3JvbgdlbWFjcm9uBkVicmV2ZQZlYnJldmUERWRvdARlZG90B0VvZ29uZWsHZW9nb25lawZFY2Fyb24GZWNhcm9uC0djaXJjdW1mbGV4C2djaXJjdW1mbGV4BEdkb3QEZ2RvdAhHY2VkaWxsYQhnY2VkaWxsYQtIY2lyY3VtZmxleAtoY2lyY3VtZmxleARIYmFyBGhiYXIGSXRpbGRlBml0aWxkZQdJbWFjcm9uB2ltYWNyb24GSWJyZXZlBmlicmV2ZQdJb2dvbmVrB2lvZ29uZWsCSUoCaWoLSmNpcmN1bWZsZXgLamNpcmN1bWZsZXgIS2NlZGlsbGEIa2NlZGlsbGEMa2dyZWVubGFuZGljBkxhY3V0ZQZsYWN1dGUITGNlZGlsbGEIbGNlZGlsbGEGTGNhcm9uBmxjYXJvbgRMZG90BGxkb3QGTmFjdXRlBm5hY3V0ZQhOY2VkaWxsYQhuY2VkaWxsYQZOY2Fyb24GbmNhcm9uC25hcG9zdHJvcGhlA0VuZwNlbmcHT21hY3JvbgdvbWFjcm9uBk9icmV2ZQZvYnJldmUJT2RibGFjdXRlCW9kYmxhY3V0ZQZSYWN1dGUGcmFjdXRlCFJjZWRpbGxhCHJjZWRpbGxhBlJjYXJvbgZyY2Fyb24GU2FjdXRlBnNhY3V0ZQtTY2lyY3VtZmxleAtzY2lyY3VtZmxleAhUY2VkaWxsYQh0Y2VkaWxsYQZUY2Fyb24GdGNhcm9uBFRiYXIEdGJhcgZVdGlsZGUGdXRpbGRlB1VtYWNyb24HdW1hY3JvbgZVYnJldmUGdWJyZXZlBVVyaW5nBXVyaW5nCVVkYmxhY3V0ZQl1ZGJsYWN1dGUHVW9nb25lawd1b2dvbmVrC1djaXJjdW1mbGV4C3djaXJjdW1mbGV4C1ljaXJjdW1mbGV4C3ljaXJjdW1mbGV4BlphY3V0ZQZ6YWN1dGUEWmRvdAR6ZG90BWxvbmdzB0J0b3BiYXIHYnRvcGJhcgVTY2h3YQdac3Ryb2tlB3pzdHJva2UDRXpoB0dzdHJva2UHZ3N0cm9rZQZHY2Fyb24GZ2Nhcm9uBktjYXJvbgZrY2Fyb24HT29nb25lawdvb2dvbmVrCEV6aGNhcm9uCGV6aGNhcm9uCkFyaW5nYWN1dGUKYXJpbmdhY3V0ZQdBRWFjdXRlB2FlYWN1dGULT3NsYXNoYWN1dGULb3NsYXNoYWN1dGUMU2NvbW1hYWNjZW50DHNjb21tYWFjY2VudAtUY29tbWFiZWxvdwt0Y29tbWFiZWxvdwhkb3RsZXNzagVzY2h3YQNlemgQZmlyc3R0b25lY2hpbmVzZRFzZWNvbmR0b25lY2hpbmVzZRFmb3VydGh0b25lY2hpbmVzZRBudW1lcmFsc2lnbmdyZWVrFW51bWVyYWxzaWdubG93ZXJncmVlaw1xdWVzdGlvbmdyZWVrBXRvbm9zDmRpYWx5dGlrYXRvbm9zCkFscGhhdG9ub3MJYW5vdGVsZWlhDEVwc2lsb250b25vcwhFdGF0b25vcwlJb3RhdG9ub3MMT21pY3JvbnRvbm9zDFVwc2lsb250b25vcwpPbWVnYXRvbm9zEWlvdGFkaWVyZXNpc3Rvbm9zBUFscGhhBEJldGEFR2FtbWEKRGVsdGFncmVlawdFcHNpbG9uBFpldGEDRXRhBVRoZXRhBElvdGEFS2FwcGEGTGFtYmRhAk11Ak51AlhpB09taWNyb24CUGkDUmhvBVNpZ21hA1RhdQdVcHNpbG9uA1BoaQNDaGkDUHNpDElvdGFkaWVyZXNpcw9VcHNpbG9uZGllcmVzaXMKYWxwaGF0b25vcwxlcHNpbG9udG9ub3MIZXRhdG9ub3MJaW90YXRvbm9zFHVwc2lsb25kaWVyZXNpc3Rvbm9zBWFscGhhBGJldGEFZ2FtbWEFZGVsdGEHZXBzaWxvbgR6ZXRhA2V0YQV0aGV0YQRpb3RhBWthcHBhBmxhbWJkYQdtdWdyZWVrAm51AnhpB29taWNyb24DcmhvBnNpZ21hMQVzaWdtYQN0YXUHdXBzaWxvbgNwaGkDY2hpA3BzaQVvbWVnYQxpb3RhZGllcmVzaXMPdXBzaWxvbmRpZXJlc2lzDG9taWNyb250b25vcwx1cHNpbG9udG9ub3MKb21lZ2F0b25vcwd1bmkwM0Q3B3VuaTA0MDAJYWZpaTEwMDIzCWFmaWkxMDA1MQlhZmlpMTAwNTIJYWZpaTEwMDUzCWFmaWkxMDA1NAlhZmlpMTAwNTUJYWZpaTEwMDU2CWFmaWkxMDA1NwlhZmlpMTAwNTgJYWZpaTEwMDU5CWFmaWkxMDA2MAlhZmlpMTAwNjEHdW5pMDQwRAlhZmlpMTAwNjIJYWZpaTEwMTQ1CUFjeXJpbGxpYwlhZmlpMTAwMTgJYWZpaTEwMDE5CWFmaWkxMDAyMAlhZmlpMTAwMjEJYWZpaTEwMDIyCWFmaWkxMDAyNAlhZmlpMTAwMjUJYWZpaTEwMDI2CWFmaWkxMDAyNwlhZmlpMTAwMjgJYWZpaTEwMDI5CWFmaWkxMDAzMAlhZmlpMTAwMzEJYWZpaTEwMDMyCWFmaWkxMDAzMwlhZmlpMTAwMzQJYWZpaTEwMDM1CWFmaWkxMDAzNglhZmlpMTAwMzcJYWZpaTEwMDM4CWFmaWkxMDAzOQlhZmlpMTAwNDAJYWZpaTEwMDQxCWFmaWkxMDA0MglhZmlpMTAwNDMJYWZpaTEwMDQ0CWFmaWkxMDA0NQlhZmlpMTAwNDYJYWZpaTEwMDQ3CWFmaWkxMDA0OAlhZmlpMTAwNDkJYWN5cmlsbGljCWFmaWkxMDA2NglhZmlpMTAwNjcJYWZpaTEwMDY4CWFmaWkxMDA2OQlhZmlpMTAwNzAJYWZpaTEwMDcyCWFmaWkxMDA3MwlhZmlpMTAwNzQJYWZpaTEwMDc1CWFmaWkxMDA3NglhZmlpMTAwNzcJYWZpaTEwMDc4CWFmaWkxMDA3OQlhZmlpMTAwODAJYWZpaTEwMDgxCWFmaWkxMDA4MglhZmlpMTAwODMJYWZpaTEwMDg0CWFmaWkxMDA4NQlhZmlpMTAwODYJYWZpaTEwMDg3CWFmaWkxMDA4OAlhZmlpMTAwODkJYWZpaTEwMDkwCWFmaWkxMDA5MQlhZmlpMTAwOTIJYWZpaTEwMDkzCWFmaWkxMDA5NAlhZmlpMTAwOTUJYWZpaTEwMDk2CWFmaWkxMDA5Nwd1bmkwNDUwCWFmaWkxMDA3MQlhZmlpMTAwOTkJYWZpaTEwMTAwCWFmaWkxMDEwMQlhZmlpMTAxMDIJYWZpaTEwMTAzCWFmaWkxMDEwNAlhZmlpMTAxMDUJYWZpaTEwMTA2CWFmaWkxMDEwNwlhZmlpMTAxMDgJYWZpaTEwMTA5B3VuaTA0NUQJYWZpaTEwMTEwCWFmaWkxMDE5MwlhZmlpMTAxNDYJYWZpaTEwMTk0CWFmaWkxMDE0NwlhZmlpMTAxOTUJYWZpaTEwMTQ4CWFmaWkxMDE5Ngd1bmkwNDhBB3VuaTA0OEIHdW5pMDQ4Qwd1bmkwNDhEB3VuaTA0OEUHdW5pMDQ4RglhZmlpMTAwNTAJYWZpaTEwMDk4EUdoZXN0cm9rZWN5cmlsbGljEWdoZXN0cm9rZWN5cmlsbGljFFpoZWRlc2NlbmRlcmN5cmlsbGljFHpoZWRlc2NlbmRlcmN5cmlsbGljE1plZGVzY2VuZGVyY3lyaWxsaWMTemVkZXNjZW5kZXJjeXJpbGxpYxNLYWRlc2NlbmRlcmN5cmlsbGljE2thZGVzY2VuZGVyY3lyaWxsaWMYS2F2ZXJ0aWNhbHN0cm9rZWN5cmlsbGljGGthdmVydGljYWxzdHJva2VjeXJpbGxpYxFLYWJhc2hraXJjeXJpbGxpYxFrYWJhc2hraXJjeXJpbGxpYxNFbmRlc2NlbmRlcmN5cmlsbGljE2VuZGVzY2VuZGVyY3lyaWxsaWMTRXNkZXNjZW5kZXJjeXJpbGxpYxNlc2Rlc2NlbmRlcmN5cmlsbGljEVVzdHJhaWdodGN5cmlsbGljEXVzdHJhaWdodGN5cmlsbGljF1VzdHJhaWdodHN0cm9rZWN5cmlsbGljF3VzdHJhaWdodHN0cm9rZWN5cmlsbGljE0hhZGVzY2VuZGVyY3lyaWxsaWMTaGFkZXNjZW5kZXJjeXJpbGxpYxRDaGVkZXNjZW5kZXJjeXJpbGxpYxRjaGVkZXNjZW5kZXJjeXJpbGxpYxlDaGV2ZXJ0aWNhbHN0cm9rZWN5cmlsbGljGWNoZXZlcnRpY2Fsc3Ryb2tlY3lyaWxsaWMMU2hoYWN5cmlsbGljDHNoaGFjeXJpbGxpYxBwYWxvY2hrYWN5cmlsbGljEFpoZWJyZXZlY3lyaWxsaWMQemhlYnJldmVjeXJpbGxpYwd1bmkwNEM1B3VuaTA0QzYORW5ob29rY3lyaWxsaWMOZW5ob29rY3lyaWxsaWMHdW5pMDRDOQd1bmkwNENBB3VuaTA0Q0QHdW5pMDRDRQd1bmkwNENGEUFkaWVyZXNpc2N5cmlsbGljEWFkaWVyZXNpc2N5cmlsbGljC0FpZWN5cmlsbGljC2FpZWN5cmlsbGljDVNjaHdhY3lyaWxsaWMJYWZpaTEwODQ2D0ltYWNyb25jeXJpbGxpYw9pbWFjcm9uY3lyaWxsaWMRSWRpZXJlc2lzY3lyaWxsaWMRaWRpZXJlc2lzY3lyaWxsaWMRT2RpZXJlc2lzY3lyaWxsaWMRb2RpZXJlc2lzY3lyaWxsaWMPT2JhcnJlZGN5cmlsbGljD29iYXJyZWRjeXJpbGxpYwd1bmkwNEVDB3VuaTA0RUQPVW1hY3JvbmN5cmlsbGljD3VtYWNyb25jeXJpbGxpYxFVZGllcmVzaXNjeXJpbGxpYxF1ZGllcmVzaXNjeXJpbGxpYwZXZ3JhdmUGd2dyYXZlBldhY3V0ZQZ3YWN1dGUJV2RpZXJlc2lzCXdkaWVyZXNpcwd1bmkxRTlFBllncmF2ZQZ5Z3JhdmURcXVvdGVsZWZ0cmV2ZXJzZWQHdW5pMjAxRgd1bmkyMDIzBm1pbnV0ZQZzZWNvbmQNcHJpbWVyZXZlcnNlZAd1bmkyMDM2DHplcm9zdXBlcmlvcgd1bmkyMDcxDGZvdXJzdXBlcmlvcgxmaXZlc3VwZXJpb3ILc2l4c3VwZXJpb3INc2V2ZW5zdXBlcmlvcg1laWdodHN1cGVyaW9yDG5pbmVzdXBlcmlvcgx6ZXJvaW5mZXJpb3ILb25laW5mZXJpb3ILdHdvaW5mZXJpb3INdGhyZWVpbmZlcmlvcgxmb3VyaW5mZXJpb3IMZml2ZWluZmVyaW9yC3NpeGluZmVyaW9yDXNldmVuaW5mZXJpb3INZWlnaHRpbmZlcmlvcgxuaW5laW5mZXJpb3IDd29uBEV1cm8HdW5pMjBBRQd1bmkyMEIxB3VuaTIwQjQHdW5pMjBCOAd1bmkyMEI5B3VuaTIwQkEJYWZpaTYxMjQ4CWFmaWk2MTI4OQlhZmlpNjEzNTIHdW5pMjExNwd1bmkyMTIwCWVzdGltYXRlZAd1bmkyMTUwB3VuaTIxNTEHdW5pMjE1MghvbmV0aGlyZAl0d290aGlyZHMHdW5pMjE1NQd1bmkyMTU2B3VuaTIxNTcHdW5pMjE1OAd1bmkyMTU5B3VuaTIxNUEJb25lZWlnaHRoDHRocmVlZWlnaHRocwtmaXZlZWlnaHRocwxzZXZlbmVpZ2h0aHMJYXJyb3dsZWZ0B2Fycm93dXAKYXJyb3dyaWdodAlhcnJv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wMDAwMABgP6AwAGA/oDAwMDAwMDAwAAAAAQAAAPAA8AJwAADAAkADQARAAARETMRFTUhETMRATUzFSU1MxXAAkDA/cDA/oDABIADAP0AwMADAPxABIDAwMDAwAAABAAAA8ADwAnAAAMACQANABEAABERMxEVNSERMxEBNTMVNTUzFcACQMD9wMDABIADAP0AwMADAPxABIDAwMDAwAAAAAAFAAADwAPACcAAAwAJAA0AEQAVAAARETMRFTUhETMRATUzFTM1MxUlNTMVwAJAwP0AwMDA/oDABIADAP0AwMADAPxABIDAwMDAwMDAAAAAAAQAAAPAA8AJAAADAAkADQARAAARETMRFTUhETMRATUzFTM1MxXAAkDA/QDAwMAEgAMA/QDAwAMA/EAEgMDAwMAAAAAABQAAAwADwAnAAAMABwAPABMAFwAAETUhFQERMxEBNSE1IREzEQE1MxU1NTMVAwD9AMACQP3AAkDA/cDAwAMAwMACQAJA/cD+gMDAAkD8QASAwMDAwMAAAAMAAAMAA8AJAAADAAcAEwAAAREzEQE1IRUBETMRMxUjFSEVIREDAMD9wAGA/QDAwMACQP3ABUABgP6AAYDAwPxABgD9wMDAwP6AAAADAAADAAPAB4AAAwAHAA8AABE1IRUBETMRATUhNSERMxEDAP0AwAJA/cACQMADAMDAAkACQP3A/oDAwAJA/EAAAwAAA8ADwAqAAAsADwATAAARETMVITUzESMRIRERNSEVATUhFcACQMDA/cACQP3AAkADwASAwMD7gAMA/QAEgMDAAYDAwAAABAAAA8ADwAkAAAMADQARABUAABE1MxUVNSE1ITUhNTMRATUhFQE1IRXAAkD9wAJAwP0AAkD9wAJABIDAwMDAwMDA/QADAMDAAYDAwAAAAAACAAADwAPACoAACwATAAARETMVITUzESMRIRERETMVMzUzEcACQMDA/cDAwMADwASAwMD7gAMA/QAEgAJAwMD9wAAAAAQAAAPAA8AJwAADAA0AEQAZAAARNTMVFTUhNSE1ITUzEQE1IRUBETMVMzUzEcACQP3AAkDA/QACQP3AwMDABIDAwMDAwMDA/QADAMDAAYABgMDA/oAAAAADAAACQAPACQAABQARABUAAAERMxUzFQERMxUhNTMRIxEhERE1IRUCQMDA/EDAAkDAwP3AAkAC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AAAAAAADAAADAAPAB4AABwALAA8AABERMxEhFSERAREzEQE1IRXAAkD9wAJAwP0AAkADAAPA/oDA/oACQAGA/oABgMDAAAAAAAQAAAMAA8AHgAADAAcACwAPAAABETMRATUhFSURMxERNSEVAwDA/QACQP0AwAMAAwABgP6AAYDAwMABgP6AAYDAwAAAAwAAA8ADwAeAAAMABwAPAAATNSEVJREzESERITUhFSMRwAGA/cDAAYD+gAMAwAPAwMDAAkD9wAJAwMD9wAAAAAEAAAPAA8AHgAAHAAABESE1IRUhEQGA/oADwP6AA8ADAMDA/QAAAAADAAADwAPAB4AAAwAHAAsAABM1IRUlETMRIREzEcACQP0AwAJAwAPAwMDAAwD9AAMA/QAAAwAAAwADwAeAAAMABwAVAAABETMRIREzERMRIzUzESEVIxEzFSMRAwDA/EDAwMDAAYDAwMAFQAGA/oACQP3A/cABgMACQMD+gMD+gAAAAAAJAAADAAPAB4AAAwAHAAsADwATABcAGwAfACMAABERMxEhETMRATUzFTM1MxUlNTMVJTUzFTM1MxUlNTMVITUzFcACQMD9AMDAwP6AwP6AwMDA/QDAAkDAAwABgP6AAYD+gAGAwMDAwMDAwMDAwMDAwMDAwMAAAAADAAADAAPAB4AAAwAPABMAABERMxETESM1MxEzETMVIxETETMRwMDAwMDAwMDABUACQP3A/cABgMACQP3AwP6AAkACQP3AAAAFAAADwAPAB4AAAwAHAAsADwATAAATNTMVMzUzFSURMxEhETMRIREzEcDAwMD+gMD9wMACQMADwMDAwMDAAYD+gAMA/QADAP0AAAAAAwAAA8ACQAkAAAMABwALAAATETMRATUzFTM1MxXAwP6AwMDAA8ADwPxABIDAwMDAAAAAAAUAAAPAA8AJAAADAAcACwAPABMAABM1IRUlETMRIREzEQE1MxUzNTMVwAJA/QDAAkDA/QDAwMADwMDAwAMA/QADAP0AA8DAwMDAAAAEAAADwAPAB4AAAwAHAAsADwAAEzUhFSURMxEhETMRATUhFcACQP0AwAJAwP0AAkADwMDAwAJA/cACQP3AAkDAwAAAAAQAAAPAA8AJwAADAAcACwAPAAATNSEVJREzESERMxEBETMRwAJA/QDAAkDA/cDAA8DAwMADAP0AAwD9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AADDrAAAxEAAAMTIAADFYAAAxggAAMacAADHOAAAx9gAAMhwAADIyAAAySAAAMl4AADJ1AAAyjwAAMqoAADLDAAAy2QAAMvIAADMJAAAzMwAAM0YAADNdAAAzdwAAM4MAADOPAAAzqgAAM7sAADPRAAAz5wAAM+4AADP4AAA0AwAANBUAADQhAAA0NQAANFIAADRhAAA0eQAANI0AADSYAAA0pwAANLoAADTLAAA03AAANPMAADUBAAA1DwAANSEAADU0AABAAAAAgAANpQQ/l8PPPUACwYAAAAAANA0HEwAAAAA0DOsHP6AAkAIQAqAAAAACAACAAEAAAAAAYAAAAAAAAABgAAAAYAAAAGAAAADAAAABIAAAASAAAAEgAAABIAAAAGAAAADwAAAA8AAAAPAAAAEgAAAAYAAAASAAAABgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAABgAAAAYAAAAPAAAAEgAAAA8AAAASAAAAFQAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAADAAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAADAAAABIAAAAMAAAAEgAAABIAAAAJAAAAEgAAABIAAAASAAAAEgAAABIAAAAPAAAAEgAAABIAAAAGAAAAEgAAAA8AAAAJAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAAAwAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAAPAAAABgAAAA8AAAAVAAAABgAAAA8AAAASAAAAEgAAABIAAAAGAAAAEgAAAA8AAwAYAAAADAAAAA8AAAAPAAAAGAAAABIAAAAMAAAAEgAAAAwAAAAMAAAACQAAABIAAAASAAAABgAAAAwAAwAMAAAADAAAAA8AAAAbAAAAGwAAABsAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAHgAAABIAAAASAAAAEgAAABIAAAASAAAADAAAAAwAAAAMAAAADAAAABUAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAAPAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAAeAAAAEgAAABIAAAASAAAAEgAAABIAAAAGA/0ACQAAAAkD/QAJA/0AEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABgAAAAVAAAAFQAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABUAAAAPA/0ADwP9AAwAAAAJA/0ADAAAAAkD/QAMAAAACQAAAAwAAAAGAAAAHgAAABgAAAASAAAAFQAAABIAAAAPAAAADwAAABIAAAAJAAAAEgAAAAkAAAASAAAADAAAABIAAAAMAAAAFQAAAAwAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAAYAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAAeAAAAHgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAAAwAAAASAAAAEgAAABIAAAAMAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAAPAAAAEgAAAA8AAAASAAAAEgAAABIAAAASAAAAEgAAABUAAAAVAAAAEgAAABIAAAASAAAADwAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAAB4AAAAeAAAAEgAAABIAAAASAAAAEgAAABIAAAAMAAAAEgAAABIAAAASAAAADAAAAAwAAAAMAAAACQAAAAkAAAAMAAAACQADAAwAAAAJAAAAEgAAAA8AAAAJAAAACQAAAAYAAAAGAAAAEgAAABgAAAAGAAAAGAAAABgAAAASAAAAGAAAABgAAAAYAAAADwP9ABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAADAAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAAAwAAAASAAAAEgAAABIAAAASAAAABgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAADwAAAAYAAAAPAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAADAAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAAVAAAAEgAAABIAAAASAAAADAAAAAwAAAASAAAAHgAAAB4AAAAVAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAAVAAAAEgAAABIAAAAVAAAAFQAAABgAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAAA8AAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAAYAAAAEgAAABUAAAASAAAAEgAAABUAAAASAAAAFQAAAA8AAAASAAAAEgAAABIAAAASAAAAEgAAABUAAAASAAAAEgAAABIAAAAGAAAADAAAABIAAAAbAAAAGwAAABUAAAAPAAAAEgAAABIAAAASAAAAFQAAABUAAAASAAAAEgAAABIAAAASAAAAFQAAABUAAAAVAAAAEgAAABIAAAASAAAAEgAAABIAAAAVAAAAFQAAABUAAAAVAAAAEgAAABIAAAAVAAAADwAAABIAAAASAAAAFQAAABIAAAAVAAAAFQAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABUAAAAVAAAAFQAAABUAAAASAAAAEgAAABIAAAASAAAABgAAABIAAAASAAAAFQAAABUAAAASAAAAEgAAABUAAAAVAAAAFQAAABIAAAAGAAAAEgAAABIAAAAeAAAAHgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAAJAAAACQAAAAkAAAAJAAAADwAAAA8AAAAPAAAADwAAAAwAAAAMAAAACQAAAAwAAAASAAAAGAAAAAwAAAASAAAADAAAABIAAAAJAAAACQAAAAwD+gAMAAAABgAAAAwAAAAMAAAADAAAAAwAAAAMAAAADAAAAAwAAAAMAAAADAAAAAwAAAAMAAAADAAAAAwAAAAMAAAADAAAAAwAAAASAAAAEgAAABIAAAASAAAAEgAAABIAAAASAAAAEgAAABgAAAAPAAAAGwAAABgAAAAYAAAAGAAAABUAAAAbAAAAGwAAACQAAAAbAAAAGwAAABsAAAAbAAAAGwAAABsAAAAbAAAAGwAAABsAAAAbAAAAGwAAABsAAAAYAAAAGAAAABgAAAAYAAAAGAAAABUAAwAYAAAAGAAAABgAAAAYAAAAGAAAABIAAAAbAAAAGAAAABIAAAASAAAAFQAAABIAAAAVAAAAFQAAAAwAAAAMAAAAEgAAABIAAAAPAAAADwAAABUAAAAVAAAAEgAAABUAAAAPAAAAFQAAABUAAAAPAAAADwAAABIAAAAJAAAACQAAABUAAAAYAAAAAAQAB//8AAgAAAAEAAAAAAAEAAAAOAAAAGAAgAAAAAgABAAEC1AABAAQAAAACAAAAAQAAAAEAAAAAABoBPgABAAAAAAAAABsAAAABAAAAAAABAAsAGwABAAAAAAACAAcAJgABAAAAAAADAA8ALQABAAAAAAAEAA8APAABAAAAAAAFAAsASwABAAAAAAAGABMAVgABAAAAAAAIABYAaQABAAAAAAAJAAwAfwABAAAAAAALABYAiwABAAAAAAAMABYAoQABAAAAAAANACgAtwABAAAAAAATACkA3wADAAEECQAAADYBCAADAAEECQABABYBPgADAAEECQACAA4BVAADAAEECQADAB4BYgADAAEECQAEAB4BgAADAAEECQAFABYBngADAAEECQAGACYBtAADAAEECQAIACwB2gADAAEECQAJABgCBgADAAEECQALACwCHgADAAEECQAMACwCSgADAAEECQANAFACdgADAAEECQATAFICxkNvcHlyaWdodCBBbmRyZXcgVHlsZXIgMjAxNE1pbmVjcmFmdGlhUmVndWxhck1pbmVjcmFmdGlhIDIuME1pbmVjcmFmdGlhIDIuMFZlcnNpb24gMi4wTWluZWNyYWZ0aWEtUmVndWxhcmh0dHA6Ly9hbmRyZXd0eWxlci5uZXRBbmRyZXcgVHlsZXJodHRwOi8vYW5kcmV3dHlsZXIubmV0aHR0cDovL2FuZHJld3R5bGVyLm5ldENyZWF0aXZlIENvbW1vbnMgQXR0cmlidXRpb24gU2hhcmUgQWxpa2VGaXZlIGJpZyBxdWFja2luZyB6ZXBoeXJzIGpvbHQgbXkgd2F4IGJlZABDAG8AcAB5AHIAaQBnAGgAdAAgAEEAbgBkAHIAZQB3ACAAVAB5AGwAZQByACAAMgAwADEANABNAGkAbgBlAGMAcgBhAGYAdABpAGEAUgBlAGcAdQBsAGEAcgBNAGkAbgBlAGMAcgBhAGYAdABpAGEAIAAyAC4AMABNAGkAbgBlAGMAcgBhAGYAdABpAGEAIAAyAC4AMABWAGUAcgBzAGkAbwBuACAAMgAuADAATQBpAG4AZQBjAHIAYQBmAHQAaQBhAC0AUgBlAGcAdQBsAGEAcgBoAHQAdABwADoALwAvAGEAbgBkAHIAZQB3AHQAeQBsAGUAcgAuAG4AZQB0AEEAbgBkAHIAZQB3ACAAVAB5AGwAZQByAGgAdAB0AHAAOgAvAC8AYQBuAGQAcgBlAHcAdAB5AGwAZQByAC4AbgBlAHQAaAB0AHQAcAA6AC8ALwBhAG4AZAByAGUAdwB0AHkAbABlAHIALgBuAGUAdABDAHIAZQBhAHQAaQB2AGUAIABDAG8AbQBtAG8AbgBzACAAQQB0AHQAcgBpAGIAdQB0AGkAbwBuACAAUwBoAGEAcgBlACAAQQBsAGkAawBlAEYAaQB2AGUAIABiAGkAZwAgAHEAdQBhAGMAawBpAG4AZwAgAHoAZQBwAGgAeQByAHMAIABqAG8AbAB0ACAAbQB5ACAAdwBhAHgAIABiAGUAZAAAAAAAAwAAAAMAAAAeAAEAAAAAAyYAAwABAAAFMAAAAAQDCAAAAK4AgAAGAC4AfgCsAX8BgwGPAZIBtwHrAe8B/wIbAjcCWQKSAscCywLdA3UDfgOKA4wDoQPOA9cEXwRjBHUEkwSdBKMEqwSzBLsEwgTKBM8E1QTZBOkE8R6FHp4e8yAjICYgMCAzIDYgOiBEIHEgeSCJIKkgrCCuILEgtCC6IQUhEyEXISAhIiEuIV4hmSIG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"

    local Minecraftia = Register_Font("AstraMinecraftia!", 400, "Normal", {
        Id = "AstraMinecraftia.ttf",
        Font = b64decode(MinecraftiaB64),
    })

    fonts = {
        main = Font.new(Minecraftia, Enum.FontWeight.Regular, Enum.FontStyle.Normal);
    }
end

HitLog:SetTextFontFace(fonts.main)

local function ensure_gradient(parent, name)
    name = name or "BoxGradient"
    local grad = parent:FindFirstChild(name)
    if not grad then
        grad = Instance.new("UIGradient")
        grad.Name = name
        grad.Parent = parent
    end
    return grad
end

local function get_name_text(player)
    if flags["Name_Mode"] == "DisplayName" then
        return player.DisplayName
    elseif flags["Name_Mode"] == "Username" then
        return "@" .. player.Name
    end
    return string.format("%s (@%s)", player.DisplayName, player.Name)
end

local esp = { players = {}, screengui = Instance.new("ScreenGui", gethui()), cache = Instance.new("ScreenGui", gethui()), connections = {}}; do
    esp.screengui.IgnoreGuiInset = true
    esp.screengui.Name = "\0"

    esp.cache.Enabled = false

        function esp:get_screen_pos(world_position)
            local viewport_size = esp_camera.ViewportSize
            local local_position = esp_camera.CFrame:pointToObjectSpace(world_position)

            local aspect_ratio = viewport_size.x / viewport_size.y
            local half_height = -local_position.z * math.tan(math.rad(esp_camera.FieldOfView / 2))
            local half_width = aspect_ratio * half_height

            local far_plane_corner = Vector3.new(-half_width, half_height, local_position.z)
            local relative_position = local_position - far_plane_corner

            local screen_x = relative_position.x / (half_width * 2)
            local screen_y = -relative_position.y / (half_height * 2)

            local is_on_screen = -local_position.z > 0 and screen_x >= 0 and screen_x <= 1 and screen_y >= 0 and screen_y <= 1

            return Vector3.new(screen_x * viewport_size.x, screen_y * viewport_size.y, -local_position.z), is_on_screen
        end

        function esp:box_solve(torso)
            if not torso then
                return nil, nil, nil
            end

            local ViewportTop = torso.Position + (torso.CFrame.UpVector * 1.8) + esp_camera.CFrame.UpVector
            local ViewportBottom = torso.Position - (torso.CFrame.UpVector * 2.5) - esp_camera.CFrame.UpVector
            local Distance = (torso.Position - esp_camera.CFrame.p).Magnitude

            local Top, TopIsRendered = esp:get_screen_pos(ViewportTop)
            local Bottom, BottomIsRendered = esp:get_screen_pos(ViewportBottom)

            local Width = math.max(math.floor(math.abs(Top.X - Bottom.X)), 3)
            local Height = math.max(math.floor(math.max(math.abs(Bottom.Y - Top.Y), Width / 2)), 3)
            local BoxSize = Vector2.new(math.floor(math.max(Height / 1.5, Width)), Height)
            local BoxPosition = Vector2.new(math.floor(Top.X * 0.5 + Bottom.X * 0.5 - BoxSize.X * 0.5), math.floor(math.min(Top.Y, Bottom.Y)))

            return BoxSize, BoxPosition, TopIsRendered, Distance

        end

        function esp:create(instance, options)
            local ins = Instance.new(instance)

            for prop, value in options do
                ins[prop] = value
            end

            return ins
        end

        function esp:create_object( player )
            esp[ player.Name ] = { objects = { }, info = {character = character; humanoid = humanoid}; drawings = { }}
            local data = esp[ player.Name ]

            local objects = data.objects; do
                objects[ "holder" ] = esp:create( "Frame" , {
                    Parent = esp.screengui;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 0, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                objects[ "box_outline" ] = esp:create( "UIStroke" , {
                    Parent = (flags["Boxes"] and flags["Box_Type"] ~= "Corner" and objects["holder"]) or esp.cache;
                    LineJoinMode = Enum.LineJoinMode.Miter
                });

                objects[ "name" ] = esp:create( "TextLabel" , {
                    FontFace = fonts.main;
                    Parent = objects[ "holder" ];
                    TextColor3 = flags["Name_Color"].Color;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = get_name_text(player);
                    Name = "\0";
                    TextStrokeTransparency = 0;
                    AnchorPoint = vec2(0, 1);
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, -5);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 10;
                });

                objects[ "ff_text" ] = esp:create( "TextLabel" , {
                    FontFace = fonts.main;
                    Parent = objects[ "holder" ];
                    TextColor3 = rgb(0, 140, 255);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "FF";
                    Name = "\0";
                    TextStrokeTransparency = 0;
                    AnchorPoint = vec2(0, 0);
                    Size = dim2(0, 0, 0, 0);
                    BackgroundTransparency = 1;
                    Position = dim2(1, 4, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 10;
                    Visible = false;
                });

                objects[ "box_handler" ] = esp:create( "Frame" , {
                    Parent = (flags["Boxes"] and flags["Box_Type"] ~= "Corner" and objects["holder"]) or esp.cache;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                objects[ "box_color" ] = esp:create( "UIStroke" , {
                    Color = rgb(255, 255, 255);
                    LineJoinMode = Enum.LineJoinMode.Miter;
                    Name = "\0";
                    Parent = objects[ "box_handler" ]
                });

                objects[ "outline" ] = esp:create( "Frame" , {
                    Parent = objects[ "box_handler" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                esp:create( "UIStroke" , {
                    Parent = objects[ "outline" ];
                    LineJoinMode = Enum.LineJoinMode.Miter
                });

                    objects[ "corners" ] = esp:create( "Frame" , {
                        Visible = true;
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = flags["Boxes"] and flags["Box_Type"] == "Corner" and objects["holder"] or esp.cache;
                        BackgroundTransparency = 1;
                        Position = dim2(0, -1, 0, 2);
                        Name = "\0";
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });

                    objects[ "1" ] = esp:create( "Frame" , {
                        Parent = objects[ "corners" ];
                        Name = "line";
                        Position = dim2(0, 0, 0, -2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0.4, 0, 0, 3);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });

                    esp:create( "Frame" , {
                        Parent = objects[ "1" ];
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = flags["Box_Color"].Color
                    });

                    objects[ "2" ] = esp:create( "Frame" , {
                        Parent = objects[ "corners" ];
                        Name = "line";
                        Position = dim2(0, 0, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 3, 0.25, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });

                    esp:create( "Frame" , {
                        Parent = objects[ "2" ];
                        Position = dim2(0, 1, 0, -2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = flags["Box_Color"].Color
                    });

                    objects[ "3" ] = esp:create( "Frame" , {
                        AnchorPoint = vec2(1, 0);
                        Parent = objects[ "corners" ];
                        Name = "line";
                        Position = dim2(1, 0, 0, -2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0.4, 0, 0, 3);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });

                    esp:create( "Frame" , {
                        Parent = objects[ "3" ];
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = flags["Box_Color"].Color
                    });

                    objects[ "4" ] = esp:create( "Frame" , {
                        AnchorPoint = vec2(1, 0);
                        Parent = objects[ "corners" ];
                        Name = "line";
                        Position = dim2(1, 0, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 3, 0.25, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });

                    esp:create( "Frame" , {
                        Parent = objects[ "4" ];
                        Position = dim2(0, 1, 0, -2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = flags["Box_Color"].Color
                    });

                    objects[ "5" ] = esp:create( "Frame" , {
                        AnchorPoint = vec2(0, 1);
                        Parent = objects[ "corners" ];
                        Name = "line";
                        Position = dim2(0, 0, 1, -2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0.4, 0, 0, 3);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });

                    esp:create( "Frame" , {
                        Parent = objects[ "5" ];
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = flags["Box_Color"].Color
                    });

                    objects[ "6" ] = esp:create( "Frame" , {
                        BorderColor3 = rgb(0, 0, 0);
                        Rotation = 180;
                        Parent = objects[ "corners" ];
                        Name = "line";
                        Position = dim2(0, 0, 1, -5);
                        AnchorPoint = vec2(0, 1);
                        Size = dim2(0, 3, 0.25, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });

                    esp:create( "Frame" , {
                        Parent = objects[ "6" ];
                        Position = dim2(0, 1, 0, -2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = flags["Box_Color"].Color
                    });

                    objects[ "7" ] = esp:create( "Frame" , {
                        AnchorPoint = vec2(1, 1);
                        Parent = objects[ "corners" ];
                        Name = "line";
                        Position = dim2(1, 0, 1, -2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0.4, 0, 0, 3);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });

                    esp:create( "Frame" , {
                        Parent = objects[ "7" ];
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = flags["Box_Color"].Color
                    });

                    objects[ "7" ] = esp:create( "Frame" , {
                        BorderColor3 = rgb(0, 0, 0);
                        Rotation = 180;
                        Parent = objects[ "corners" ];
                        Name = "line";
                        Position = dim2(1, 0, 1, -5);
                        AnchorPoint = vec2(1, 1);
                        Size = dim2(0, 3, 0.25, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });

                    esp:create( "Frame" , {
                        Parent = objects[ "7" ];
                        Position = dim2(0, 1, 0, -2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = flags["Box_Color"].Color
                    });

                    objects[ "healthbar_holder" ] = esp:create( "Frame" , {
                        AnchorPoint = vec2(1, 0);
                        Parent = flags["Healthbar"] and objects[ "holder" ] or esp.cache;
                        Name = "\0";
                        Position = dim2(0, -3, 0, -1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 2, 1, 2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });

                    objects[ "healthbar" ] = esp:create( "Frame" , {
                        Parent = objects[ "healthbar_holder" ];
                        Name = "\0";
                        Position = dim2(0, 0, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });

                    objects[ "health_text" ] = esp:create( "TextLabel" , {
                        FontFace = fonts.main;
                        Parent = objects[ "holder" ];
                        TextColor3 = flags["Health_High"].Color;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "100";
                        Name = "\0";
                        TextStrokeTransparency = 0;
                        AnchorPoint = vec2(1, 0);
                        Size = dim2(0, 0, 0, 0);
                        BackgroundTransparency = 1;
                        Position = flags["Healthbar"] and dim2(0, -3, 0, -1) or dim2(0, 0, 0, -1);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 10;
                    });
                    objects[ "distance" ] = esp:create( "TextLabel" , {
                        FontFace = fonts.main;
                        TextColor3 = flags["Distance_Color"].Color;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "127st";
                        Parent = flags[ "Distance" ] and objects[ "holder" ] or esp.cache;
                        TextStrokeTransparency = 0;
                        Name = "\0";
                        Size = dim2(1, 0, 0, 0);
                        BackgroundTransparency = 1;
                        Position = dim2(0, 0, 1, 5);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        TextSize = 10;
                    });
                    objects[ "weapon" ] = esp:create( "TextLabel" , {
                        FontFace = fonts.main;
                        TextColor3 = flags["Weapon_Color"].Color;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "[ak-47]";
                        Parent = esp.cache;
                        TextStrokeTransparency = 0;
                        Name = "\0";
                        Size = dim2(1, 0, 0, 0);
                        BackgroundTransparency = 1;
                        Position = dim2(0, 0, 1, 19);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        TextSize = 10;
                    });
            end

            do
                data.health_changed = function( value )
                    local humanoid = data.info.humanoid

                    local multiplier = math.clamp(humanoid.MaxHealth > 0 and value / humanoid.MaxHealth or 0, 0, 1)
                    local color = flags[ "Health_Low" ].Color:Lerp( flags["Health_High"].Color, multiplier )

                    objects[ "health_text" ].Text = tostring(math.floor(value))
                    objects[ "health_text" ].TextColor3 = color

                    if not flags[ "Healthbar" ] then
                        return
                    end

                    objects[ "healthbar" ].Size = UDim2.new(1, 0, multiplier, -2)
                    objects[ "healthbar" ].Position = UDim2.new(0, 0, 1 - multiplier, 1)
                    objects[ "healthbar" ].BackgroundColor3 = color

                    local healthbar_gradient = ensure_gradient(objects[ "healthbar" ], "HealthGradient")
                    healthbar_gradient.Enabled = flags["Healthbar_Gradient"]
                    healthbar_gradient.Rotation = 90
                    healthbar_gradient.Color = rgbseq({
                        rgbkey(0, color),
                        rgbkey(1, flags["Healthbar_Gradient_Color"].Color),
                    })
                end

                data.tool_added = function( item )
                    if not item:IsA("Tool") then
                        return
                    end

                    local exists = data.info.character:FindFirstChild(item.Name)
                    objects[ "weapon" ].Text = item.Name
                    objects[ "weapon" ].Parent = exists and objects[ "holder" ] or esp.cache
                end

                data.refresh_offsets = function()
                    local offset = 5;

                    if objects["distance"].Parent == objects[ "holder" ] then
                        offset += 5
                        objects[ "weapon" ].Position = dim2(0, 0, 1, offset)
                    end

                    if objects[ "weapon" ].Parent == objects[ "holder" ] then
                        offset += 5
                        objects[ "weapon" ].Position = dim2(0, 0, 1, offset)
                    end
                end

                data.refresh_descendants = function()
                    local character = player.Character or player.CharacterAdded:Wait()
                    local humanoid = character:WaitForChild("Humanoid")
                    local rp = character:WaitForChild("HumanoidRootPart")

                    data.info.character = character
                    data.info.humanoid  = humanoid
                    data.info.rootpart  = rp

                    humanoid.HealthChanged:Connect(data.health_changed)

                    character.ChildAdded:Connect(data.tool_added)
                    character.ChildRemoved:Connect(data.tool_added)

                    data.health_changed(humanoid.Health)

                    local tool = character:FindFirstChildOfClass("Tool")
                    if tool then data.tool_added(tool) end
                end
            end

            do
                task.spawn(function()
                    data.refresh_descendants()
                end)

                player.CharacterAdded:Connect(data.refresh_descendants)
            end
        end

        function esp:remove_object(player)
            local holder = esp[player.Name]

            if not holder then return end

            local objects = holder.objects

            for _, line in holder.drawings do
                line:Remove()
            end

            objects[ "holder" ]:Destroy()
            esp[player.Name] = nil
        end

        function esp.refresh_elements( )
            for _,v in esp_players:GetPlayers() do
                if v == esp_players.LocalPlayer then
                    continue
                end

                local path = esp[v.Name]
                local objects = path and path.objects

                if not objects then
                    continue
                end
                objects.holder.Parent = flags["Enabled"] and esp.screengui or esp.cache

                objects[ "name" ].Parent = flags["Names"] and objects["holder"] or esp.cache

                local v_status = get_player_status(v)
                if v_status == "Priority" then
                    objects[ "name" ].TextColor3 = rgb(255, 255, 0)
                elseif v_status == "Friendly" then
                    objects[ "name" ].TextColor3 = rgb(0, 255, 0)
                else
                    objects[ "name" ].TextColor3 = flags["Name_Color"].Color
                end

                objects[ "name" ].Text = get_name_text(v)

                local is_corner = flags[ "Box_Type" ] == "Corner"

                if flags["Boxes"] then
                    objects[ "corners" ].Parent = (is_corner and objects["holder"]) or esp.cache
                    objects[ "box_handler" ].Parent = (is_corner and esp.cache or objects[ "holder" ])
                    objects[ "box_outline" ].Parent = (is_corner and esp.cache or objects[ "holder" ])
                else
                    objects[ "corners" ].Parent =  esp.cache
                    objects[ "box_handler" ].Parent = esp.cache
                    objects[ "box_outline" ].Parent = esp.cache
                end
                objects[ "box_color" ].Color = flags["Box_Color"].Color

                local box_gradient_seq = rgbseq({
                    rgbkey(0, flags["Box_Color"].Color),
                    rgbkey(1, flags["Box_Gradient_Color"].Color),
                })

                local box_color_gradient = ensure_gradient(objects[ "box_color" ], "BoxGradient")
                box_color_gradient.Enabled = flags["Box_Gradient"]
                box_color_gradient.Rotation = 90
                box_color_gradient.Color = box_gradient_seq

                for _, corner in objects[ "corners" ]:GetChildren() do
                    corner.Frame.BackgroundColor3 = flags["Box_Color"].Color

                    local corner_gradient = ensure_gradient(corner.Frame, "BoxGradient")
                    corner_gradient.Enabled = flags["Box_Gradient"]
                    corner_gradient.Rotation = 90
                    corner_gradient.Color = box_gradient_seq
                end

                objects[ "healthbar_holder" ].Parent = flags[ "Healthbar" ] and objects[ "holder" ] or esp.cache
                objects[ "health_text" ].Position = flags["Healthbar"] and dim2(0, -3, 0, -1) or dim2(0, 0, 0, -1)
                if path.health_changed and path.info.humanoid then
                    path.health_changed(path.info.humanoid.Health)
                end

                objects[ "weapon" ].TextColor3 = flags["Weapon_Color"].Color
                objects[ "weapon" ].Parent = flags["Weapon"] and v.Character and v.Character:FindFirstChildOfClass("Tool") and objects[ "holder" ] or esp.cache
                objects[ "weapon" ].Position = flags["Distance"] and dim2(0, 0, 1, 19) or dim2(0, 0, 1, 5)

                objects[ "distance" ].TextColor3 = flags["Distance_Color"].Color
                objects[ "distance" ].Parent = flags["Distance"] and objects[ "holder" ] or esp.cache
            end
        end

        esp.connection = esp_run.RenderStepped:Connect(function()
            if not flags["Enabled"] then
                return
            end

            for _, player in esp_players:GetPlayers() do
                local data = esp[player.Name]

                if not data then
                    continue
                end

                local character = data.info.character
                local humanoid = data.info.humanoid

                if not (character and humanoid) then
                    continue
                end

                local objects = data and data.objects

                if not objects then
                    continue
                end

                local holder = objects[ "holder" ]

                if not humanoid.RootPart then
                    if holder.Visible then
                        holder.Visible = false
                    end
                    continue
                end

                local box_size, box_pos, on_screen, distance = esp:box_solve(humanoid.RootPart)
                on_screen = on_screen or false

                if holder.Visible ~= on_screen then
                    holder.Visible = on_screen
                end

                if not on_screen then
                    continue
                end

                if flags["Max_Distance"] and distance > flags["Max_Distance"] then
                    holder.Visible = false
                    continue
                end


                local v_status = get_player_status(player)
                if v_status == "Priority" then
                    objects[ "name" ].TextColor3 = rgb(255, 255, 0)
                elseif v_status == "Friendly" then
                    objects[ "name" ].TextColor3 = rgb(0, 255, 0)
                else
                    objects[ "name" ].TextColor3 = flags["Name_Color"].Color
                end

                objects[ "ff_text" ].Visible = character:FindFirstChildOfClass("ForceField") ~= nil

                local pos = dim_offset(box_pos.X, box_pos.Y)
                if pos ~= holder.Position then
                    holder.Position = dim_offset(box_pos.X, box_pos.Y)
                end

                local size = dim_offset(box_size.X, box_size.Y)
                if size ~= holder.Size then
                    holder.Size = size
                end

                local distance_label = objects[ "distance" ]
                if distance_label.Text ~= tostring( math.round(distance) )  .. "st" then
                    distance_label.Text = tostring( math.round(distance) ) .. "st"
                end

            end
        end)

        function esp:unload()
            for _, player in esp_players:GetPlayers() do
                esp:remove_object(player)
            end

            esp.connection:Disconnect()
            esp.player_added:Disconnect()
            esp.player_removed:Disconnect()

            esp.cache:Destroy()
            esp.screengui:Destroy()

            esp = nil
        end
end

for _,v in esp_players:GetPlayers() do
    if v ~= esp_players.LocalPlayer then
        esp:create_object(v)
    end
end

esp.player_added = esp_players.PlayerAdded:Connect(function(v)
    esp:create_object(v)
    esp.refresh_elements()
end)

esp.player_removed = esp_players.PlayerRemoving:Connect(function(v)
    esp:remove_object(v)
end)

esp.refresh_elements()

local CombatSection = CombatPage:Section({Name = "Combat", Side = 1})
local BulletSection  = CombatPage:Section({Name = "Bullet",   Side = 2})

local VisualsSection = VisualsPage:Section({Name = "Visuals", Side = 1})

local MiscSection = MiscPage:Section({Name = "Misc", Side = 1})

local function remove_no_fall_damage_ff()
    if RB.NoFallDamageFF then
        pcall(function() RB.NoFallDamageFF:Destroy() end)
        RB.NoFallDamageFF = nil
    end
end

local function apply_no_fall_damage_ff(character)
    remove_no_fall_damage_ff()
    if not character then return end

    local ff = Instance.new("ForceField")
    ff.Visible = false
    ff.Parent = character
    RB.NoFallDamageFF = ff
end

RS.Heartbeat:Connect(function()
    if not (RB.NoFallDamage and RB.NoFallDamageMethod == "ForceField") then
        return
    end

    local char = LP.Character
    if not char then return end

    local existing = char:FindFirstChildOfClass("ForceField")
    if not existing or existing ~= RB.NoFallDamageFF then
        apply_no_fall_damage_ff(char)
    end
end)

local NoFallDamageHookOriginal = nil
local function install_no_fall_damage_hook()
    if NoFallDamageHookOriginal then return end

    local events = RepSt:FindFirstChild("Events")
    local fall_event = events and events:FindFirstChild("__RZDONL")
    if not fall_event then return end

    NoFallDamageHookOriginal = hookmetamethod(game, "__namecall", function(self, ...)
        if getnamecallmethod() == "FireServer" and self == fall_event then
            local args = { ... }
            if RB.NoFallDamage and RB.NoFallDamageMethod == "Block Remote"
                and (args[1] == "FlllD" or args[1] == "FllH") then
                return
            end
        end
        return NoFallDamageHookOriginal(self, ...)
    end)
end

MiscSection:Toggle({
    Name     = "No Fall Damage",
    Flag     = "MiscNoFallDamage",
    Default  = false,
    Callback = function(state)
        RB.NoFallDamage = state
        install_no_fall_damage_hook()

        if state and RB.NoFallDamageMethod == "ForceField" then
            apply_no_fall_damage_ff(LP.Character)

            if RB.NoFallDamageCharConn then RB.NoFallDamageCharConn:Disconnect() end
            RB.NoFallDamageCharConn = LP.CharacterAdded:Connect(function(char)
                if RB.NoFallDamage and RB.NoFallDamageMethod == "ForceField" then
                    apply_no_fall_damage_ff(char)
                end
            end)
        else
            remove_no_fall_damage_ff()
            if RB.NoFallDamageCharConn then
                RB.NoFallDamageCharConn:Disconnect()
                RB.NoFallDamageCharConn = nil
            end
        end
    end,
})

MiscSection:Dropdown({
    Name     = "Method",
    Flag     = "MiscNoFallDamageMethod",
    Items    = {"Block Remote", "ForceField"},
    Default  = "Block Remote",
    Multi    = false,
    Callback = function(v)
        RB.NoFallDamageMethod = v
        install_no_fall_damage_hook()

        if not RB.NoFallDamage then return end

        if v == "ForceField" then
            apply_no_fall_damage_ff(LP.Character)

            if RB.NoFallDamageCharConn then RB.NoFallDamageCharConn:Disconnect() end
            RB.NoFallDamageCharConn = LP.CharacterAdded:Connect(function(char)
                if RB.NoFallDamage and RB.NoFallDamageMethod == "ForceField" then
                    apply_no_fall_damage_ff(char)
                end
            end)
        else
            remove_no_fall_damage_ff()
            if RB.NoFallDamageCharConn then
                RB.NoFallDamageCharConn:Disconnect()
                RB.NoFallDamageCharConn = nil
            end
        end
    end,
})

local MovementSection = MiscPage:Section({Name = "Movement", Side = 2})

local Movement = {
    TPWalkOn    = false,
    TPWalkSpeed = 16,
    TPWalkConn  = nil,

    SpeedOn     = false,
    SpeedMethod = "CFrame",
    SpeedValue  = 16,
    SpeedConn   = nil,
}

local function get_speed_move_vector()
    local camCF = Cam.CFrame
    local flatLook = Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z)
    if flatLook.Magnitude == 0 then flatLook = Vector3.new(0, 0, -1) end
    flatLook = flatLook.Unit
    local flatRight = Vector3.new(camCF.RightVector.X, 0, camCF.RightVector.Z).Unit

    local moveVec = Vector3.new()
    if UIS:IsKeyDown(Enum.KeyCode.W) then moveVec += flatLook end
    if UIS:IsKeyDown(Enum.KeyCode.S) then moveVec -= flatLook end
    if UIS:IsKeyDown(Enum.KeyCode.D) then moveVec += flatRight end
    if UIS:IsKeyDown(Enum.KeyCode.A) then moveVec -= flatRight end

    return moveVec
end

MovementSection:Toggle({
    Name     = "TPWalk",
    Flag     = "MiscTPWalk",
    Default  = false,
    Callback = function(state)
        Movement.TPWalkOn = state

        if Movement.TPWalkConn then
            Movement.TPWalkConn:Disconnect()
            Movement.TPWalkConn = nil
        end

        if state then
            Movement.TPWalkConn = RS.RenderStepped:Connect(function(dt)
                local char = LP.Character
                local hrp  = char and char:FindFirstChild("HumanoidRootPart")
                local hum  = char and char:FindFirstChildOfClass("Humanoid")
                if not (hrp and hum) then return end

                local moveDir = hum.MoveDirection
                if moveDir.Magnitude > 0 then
                    hrp.CFrame = hrp.CFrame + (moveDir.Unit * Movement.TPWalkSpeed * dt)
                end
            end)
        end
    end,
})

MovementSection:Slider({
    Name     = "TPWalk Speed",
    Flag     = "MiscTPWalkSpeed",
    Min      = 1,
    Max      = 200,
    Default  = 16,
    Decimals = 1,
    Suffix   = "st/s",
    Callback = function(value) Movement.TPWalkSpeed = value end,
})

MovementSection:Toggle({
    Name     = "Speed",
    Flag     = "MiscSpeed",
    Default  = false,
    Callback = function(state)
        Movement.SpeedOn = state

        if Movement.SpeedConn then
            Movement.SpeedConn:Disconnect()
            Movement.SpeedConn = nil
        end

        if state then
            Movement.SpeedConn = RS.RenderStepped:Connect(function(dt)
                local char = LP.Character
                local hrp  = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local moveVec = get_speed_move_vector()
                local hasInput = moveVec.Magnitude > 0
                if hasInput then moveVec = moveVec.Unit end

                if Movement.SpeedMethod == "Velocity" then
                    local horizontal = moveVec * Movement.SpeedValue
                    local vel = hrp.AssemblyLinearVelocity
                    hrp.AssemblyLinearVelocity = Vector3.new(horizontal.X, vel.Y, horizontal.Z)
                elseif hasInput then
                    hrp.CFrame = hrp.CFrame + (moveVec * Movement.SpeedValue * dt)
                end
            end)
        end
    end,
})

MovementSection:Dropdown({
    Name     = "Method",
    Flag     = "MiscSpeedMethod",
    Items    = {"CFrame", "Velocity"},
    Default  = "CFrame",
    Multi    = false,
    Callback = function(v) Movement.SpeedMethod = v end,
})

MovementSection:Slider({
    Name     = "Speed Value",
    Flag     = "MiscSpeedValue",
    Min      = 1,
    Max      = 200,
    Default  = 16,
    Decimals = 1,
    Suffix   = "st/s",
    Callback = function(value) Movement.SpeedValue = value end,
})

local FlyState = { On = false, Conn = nil, Speed = 50, Mode = "Normal" }

local function fly(hrp)
    local events = RepSt:FindFirstChild("Events")
    local event  = events and events:FindFirstChild("__RZDONL")

    if FlyState.On then
        if FlyState.Conn then FlyState.Conn:Disconnect() end

        local function onStep()
            if not FlyState.On or not hrp or not hrp.Parent then
                if FlyState.Conn then FlyState.Conn:Disconnect() end
                return
            end

            local moveVector = Vector3.new(0, 0, 0)
            if UIS:IsKeyDown(Enum.KeyCode.W) then
                moveVector = moveVector + (Cam.CFrame.LookVector * FlyState.Speed)
            end
            if UIS:IsKeyDown(Enum.KeyCode.S) then
                moveVector = moveVector - (Cam.CFrame.LookVector * FlyState.Speed)
            end
            if UIS:IsKeyDown(Enum.KeyCode.A) then
                moveVector = moveVector - (Cam.CFrame.RightVector * FlyState.Speed)
            end
            if UIS:IsKeyDown(Enum.KeyCode.D) then
                moveVector = moveVector + (Cam.CFrame.RightVector * FlyState.Speed)
            end

            hrp.Velocity = moveVector

            if FlyState.Mode == "Bypass" and event then
                event:FireServer("__---r", Vector3.new(0, 0, 0), hrp.CFrame, false)
            end
        end

        FlyState.Conn = RS.RenderStepped:Connect(onStep)
        task.spawn(onStep)
    else
        if hrp then hrp.Velocity = Vector3.new(0, 0, 0) end
    end
end

local function enable_fly()
    FlyState.On = true
    local char = LP.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then fly(hrp) end
end

local function disable_fly()
    FlyState.On = false
    local char = LP.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    fly(hrp)
end

local FlyToggle = MovementSection:Toggle({
    Name     = "Fly",
    Flag     = "MiscFly",
    Default  = false,
    Callback = function(state)
        if state then
            enable_fly()
        else
            disable_fly()
        end
    end,
})

FlyToggle:Keybind({
    Flag     = "MiscFlyKey",
    Default  = false,
    Mode     = "Toggle",
    Callback = function(Value)
        FlyToggle:Set(Value)
    end,
})

MovementSection:Dropdown({
    Name     = "Fly Mode",
    Flag     = "MiscFlyMode",
    Items    = {"Normal", "Bypass"},
    Default  = "Normal",
    Multi    = false,
    Callback = function(v) FlyState.Mode = v end,
})

MovementSection:Slider({
    Name     = "Fly Speed",
    Flag     = "MiscFlySpeed",
    Min      = 10,
    Max      = 200,
    Default  = 50,
    Decimals = 1,
    Suffix   = "st/s",
    Callback = function(value) FlyState.Speed = value end,
})


local OtherSection = MiscPage:Section({Name = "Other", Side = 1})

local HideBody = {
    Enabled   = false,
    Conn      = nil,   
    Track     = nil,  
    OldOffset = nil, 
}

local function invis_set_local_transparency(char, value)
    if not char then return end
    for _, v in ipairs(char:GetDescendants()) do
        if v:IsA("BasePart") or v:IsA("Decal") then
            v.LocalTransparencyModifier = value
        end
    end
end

local function enable_hidebody()
    HideBody.Enabled = true

    local char = LP.Character
    if not char then return end
    local hrp      = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChild("Humanoid")
    if not hrp or not humanoid then return end

    HideBody.OldOffset = humanoid.CameraOffset

    workspace.CurrentCamera.CameraSubject = hrp

    if HideBody.Conn then HideBody.Conn:Disconnect() end
    HideBody.Conn = RS.Heartbeat:Connect(function()
        if not HideBody.Enabled then return end
        local c  = LP.Character
        if not c then return end
        local h  = c:FindFirstChild("Humanoid")
        local r  = c:FindFirstChild("HumanoidRootPart")
        if not h or not r then return end

        local _, y = workspace.CurrentCamera.CFrame:ToOrientation()
        r.CFrame = CFrame.new(r.CFrame.Position)
            * CFrame.fromOrientation(0, y, 0)
            * CFrame.Angles(math.rad(90), 0, 0)
        h.CameraOffset = Vector3.new(0, 2.8, 0)

        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://215384594"
        local track = h:LoadAnimation(anim)
        track.Priority = Enum.AnimationPriority.Action4
        track:Play()
        track:AdjustSpeed(0)
        track.TimePosition = 0.3
        if HideBody.Track then
            pcall(function() HideBody.Track:Stop() end)
        end
        HideBody.Track = track

        RS.RenderStepped:Wait()

        track:Stop()

        if not HideBody.Enabled then return end
        local lv = workspace.CurrentCamera.CFrame.LookVector
        local hz = Vector3.new(lv.X, 0, lv.Z).Unit
        if hz.Magnitude > 0 then
            r.CFrame = CFrame.new(r.Position, r.Position + hz)
        end

        invis_set_local_transparency(c, 1)
    end)
end

local function disable_hidebody()
    HideBody.Enabled = false

    if HideBody.Conn then
        HideBody.Conn:Disconnect()
        HideBody.Conn = nil
    end
    if HideBody.Track then
        pcall(function() HideBody.Track:Stop() end)
        HideBody.Track = nil
    end

    local char = LP.Character
    if char then
        local humanoid = char:FindFirstChild("Humanoid")
        local hrp      = char:FindFirstChild("HumanoidRootPart")

        if humanoid then
            workspace.CurrentCamera.CameraSubject = humanoid
            humanoid.CameraOffset = HideBody.OldOffset or Vector3.new(0, 0, 0)
        end

        if hrp then
            local _, y = workspace.CurrentCamera.CFrame:ToOrientation()
            hrp.CFrame = CFrame.new(hrp.Position)
                * CFrame.fromOrientation(0, y, 0)
        end

        invis_set_local_transparency(char, 0)
    end

    HideBody.OldOffset = nil
end

local InvisibleKeybind
local InvisibleToggle = OtherSection:Toggle({
    Name     = "Invisible",
    Flag     = "MiscInvisible",
    Default  = false,
    Callback = function(state)
        if state then
            enable_hidebody()
        else
            disable_hidebody()
        end
    end,
})

InvisibleKeybind = InvisibleToggle:Keybind({
    Flag     = "MiscInvisibleKey",
    Default  = false,
    Mode     = "Toggle",
    Callback = function(Value)
        InvisibleToggle:Set(Value)
    end,
})

LP.CharacterAdded:Connect(function(new_char)
    if HideBody.Enabled then
        if not new_char then
            LP.CharacterAdded:Wait()
        end
        task.wait(3)
        enable_hidebody()
    end
end)

if LP.Character and LP.Character:FindFirstChild("Humanoid") then
    LP.Character.Humanoid.Died:Connect(disable_hidebody)
end

LP.CharacterRemoving:Connect(disable_hidebody)

local fastPickupEnabled = false

local function bypassProximityPrompts()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("ProximityPrompt") then
            v.HoldDuration = 0
        end
    end
end

local function enableBypass()
    fastPickupEnabled = true
    bypassProximityPrompts()
    game:GetService("ProximityPromptService").PromptButtonHoldBegan:Connect(function(v)
        if fastPickupEnabled then
            v.HoldDuration = 0
        end
    end)
end

local function disableBypass()
    fastPickupEnabled = false
end

OtherSection:Toggle({
    Name     = "Instant Pickup",
    Flag     = "MiscInstantPickup",
    Default  = false,
    Callback = function(state)
        if state then
            enableBypass()
        else
            disableBypass()
        end
    end,
})

local InfStamina = { Enabled = false, Hook = nil, CharConn = nil }

local function apply_inf_stamina()
    pcall(function()
        local cloned   = getrenv()._G.S_Get
        local original = debug.getupvalue(cloned, 1)
        InfStamina.Hook = hookfunction(original, function()
            return 100, 100
        end)
    end)
end

OtherSection:Toggle({
    Name     = "Infinity Stamina",
    Flag     = "MiscInfStamina",
    Default  = false,
    Callback = function(state)
        InfStamina.Enabled = state
        if state then
            apply_inf_stamina()
            if InfStamina.CharConn then InfStamina.CharConn:Disconnect() end
            InfStamina.CharConn = LP.CharacterAdded:Connect(function()
                if InfStamina.Enabled then
                    task.wait(1)
                    apply_inf_stamina()
                end
            end)
        else
            if InfStamina.CharConn then
                InfStamina.CharConn:Disconnect()
                InfStamina.CharConn = nil
            end
            if InfStamina.Hook then
                pcall(function()
                    local cloned   = getrenv()._G.S_Get
                    local original = debug.getupvalue(cloned, 1)
                    hookfunction(original, InfStamina.Hook)
                end)
                InfStamina.Hook = nil
            end
        end
    end,
})

local NoclipConn = nil
local NoclippedParts = {}

local NoclipToggle = OtherSection:Toggle({
    Name     = "Noclip",
    Flag     = "MiscNoclip",
    Default  = false,
    Callback = function(state)
        if NoclipConn then
            NoclipConn:Disconnect()
            NoclipConn = nil
        end

        if state then
            NoclipConn = RS.RenderStepped:Connect(function()
                local char = LP.Character
                if not char then return end
                local humanoid = char:FindFirstChildOfClass("Humanoid")
                if not (humanoid and humanoid.Health > 15) then return end

                for _, descendant in ipairs(char:GetDescendants()) do
                    if descendant:IsA("BasePart") and descendant.CanCollide == true then
                        descendant.CanCollide = false
                        NoclippedParts[descendant] = true
                    end
                end
            end)
        else
            for part in pairs(NoclippedParts) do
                if part and part.Parent then
                    part.CanCollide = true
                end
            end
            NoclippedParts = {}
        end
    end,
})

NoclipToggle:Keybind({
    Flag     = "MiscNoclipKey",
    Default  = false,
    Mode     = "Toggle",
    Callback = function(Value)
        NoclipToggle:Set(Value)
    end,
})

local NoFailLockPick = { Enabled = false }

local function modify_lockpick_gui(gui)
    for _, element in ipairs(gui:GetDescendants()) do
        if element:IsA("ImageLabel") and element.Name == "Bar" and element.Parent.Name ~= "Attempts" then
            local original_size = element.Size
            RS.RenderStepped:Connect(function()
                if not NoFailLockPick.Enabled then
                    element.Size = original_size
                else
                    element.Size = UDim2.new(0, 280, 0, 280)
                end
            end)
        end
    end
end

OtherSection:Toggle({
    Name     = "No Fail Lockpick",
    Flag     = "MiscNoFailLockpick",
    Default  = false,
    Callback = function(state)
        NoFailLockPick.Enabled = state
        LP.PlayerGui.ChildAdded:Connect(function(child)
            if child:IsA("ScreenGui") and child.Name == "LockpickGUI" then
                modify_lockpick_gui(child)
            end
        end)
    end,
})

local AutoPickupMoney = { Enabled = false, Conn = nil }

OtherSection:Toggle({
    Name     = "Auto Pickup Money",
    Flag     = "MiscAutoPickupMoney",
    Default  = false,
    Callback = function(state)
        AutoPickupMoney.Enabled = state

        if AutoPickupMoney.Conn then
            AutoPickupMoney.Conn:Disconnect()
            AutoPickupMoney.Conn = nil
        end

        if not state then return end

        local pickup_event  = RepSt.Events:FindFirstChild("CZDPZUS")
        local spawned_money = workspace:FindFirstChild("Filter") and workspace.Filter:FindFirstChild("SpawnedBread")
        if not pickup_event or not spawned_money then return end

        local can_pickup      = true
        local last_pickup_time = tick()

        AutoPickupMoney.Conn = RS.RenderStepped:Connect(function()
            if not AutoPickupMoney.Enabled then return end

            local char = LP.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end

            local nearest  = nil
            local min_dist = 5

            for _, money in pairs(spawned_money:GetChildren()) do
                local dist = (hrp.Position - money.Position).Magnitude
                if dist < min_dist then
                    min_dist = dist
                    nearest  = money
                end
            end

            if nearest and can_pickup then
                pickup_event:FireServer(nearest)
                can_pickup = false
            end

            if not can_pickup and tick() - last_pickup_time >= 1 then
                can_pickup        = true
                last_pickup_time  = tick()
            end
        end)
    end,
})

OtherSection:Toggle({
    Name     = "No Barriers",
    Flag     = "MiscNoBarriers",
    Default  = false,
    Callback = function(state)
        local barriers_folder = workspace:FindFirstChild("Filter")
            and workspace.Filter:FindFirstChild("Parts")
            and workspace.Filter.Parts:FindFirstChild("F_Parts")
        
        if not barriers_folder then return end

        for _, part in ipairs(barriers_folder:GetDescendants()) do
            if part:IsA("Part") or part:IsA("MeshPart") then
                part.CanTouch = not state
            end
        end
    end,
})

local AutoRefillAmmo = { Enabled = false, Conn = nil, LastRefill = 0 }

OtherSection:Toggle({
    Name     = "Auto Refill Ammo",
    Flag     = "MiscAutoRefillAmmo",
    Default  = false,
    ToolTip  = {
        Name        = "Auto refill ammo",
        Description = "Simply but helpful",
    },
    Callback = function(state)
        AutoRefillAmmo.Enabled = state

        if AutoRefillAmmo.Conn then
            AutoRefillAmmo.Conn:Disconnect()
            AutoRefillAmmo.Conn = nil
        end

        if not state then return end

        AutoRefillAmmo.Conn = RS.Heartbeat:Connect(function()
            if not AutoRefillAmmo.Enabled then return end
            
            if tick() - AutoRefillAmmo.LastRefill < 0.5 then return end

            local char = LP.Character
            if not char then return end
            
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            
            local tool = char:FindFirstChildOfClass("Tool")
            if not tool then return end

            local weapon_name = tool.Name

            local open_event  = RepSt.Events:FindFirstChild("BYZERSPROTEC")
            local buy_event   = RepSt.Events:FindFirstChild("SSHPRMTE1")
            
            if not open_event or not buy_event then return end

            local shopz = workspace:FindFirstChild("Map") 
                and workspace.Map:FindFirstChild("Shopz")
            
            if not shopz then return end

            local closest_store = nil
            local closest_dist  = 15

            for _, store_folder in ipairs(shopz:GetChildren()) do
                local main_part = store_folder:FindFirstChild("MainPart")
                if main_part then
                    local dist = (hrp.Position - main_part.Position).Magnitude
                    if dist < closest_dist then
                        closest_dist = dist
                        local store_type = "IllegalStore"
                        if store_folder.Name:lower():find("armor") or store_folder.Name:lower():find("legal") then
                            store_type = "LegalStore"
                        end
                        closest_store = {
                            name = store_type,
                            main_part = main_part,
                            dist = dist,
                            folder = store_folder.Name
                        }
                    end
                end
            end

            if closest_store then
                local success, err = pcall(function()
                    open_event:FireServer()
                    buy_event:InvokeServer(closest_store.name, "Guns", weapon_name, closest_store.main_part, "ResupplyAmmo", true)
                    AutoRefillAmmo.LastRefill = tick()
                    
                    task.wait(0.1)
                    local backpack_weapon = LP.Backpack:FindFirstChild(weapon_name)
                    if backpack_weapon and char:FindFirstChild("Humanoid") then
                        char.Humanoid:EquipTool(backpack_weapon)
                    end
                end)
            end
        end)
    end,
})

local AutoBuy = { Enabled = false, Conn = nil, Item = "Beretta", LastBuy = 0 }

local AutoBuyDropdown = OtherSection:Dropdown({
    Name     = "Auto Buy Item",
    Flag     = "MiscAutoBuyItem",
    Items    = {"Beretta", "TEC-9"},
    Default  = "Beretta",
    Multi    = false,
    ToolTip  = {
        Name        = "Auto buy",
        Description = "Simple good for HvH",
    },
    Callback = function(selected)
        AutoBuy.Item = selected
    end
})

OtherSection:Toggle({
    Name     = "Auto Buy",
    Flag     = "MiscAutoBuy",
    Default  = false,
    Callback = function(state)
        AutoBuy.Enabled = state

        if AutoBuy.Conn then
            AutoBuy.Conn:Disconnect()
            AutoBuy.Conn = nil
        end

        if not state then return end

        AutoBuy.Conn = RS.Heartbeat:Connect(function()
            if not AutoBuy.Enabled then return end
            
            if tick() - AutoBuy.LastBuy < 1 then return end

            local char = LP.Character
            if not char then return end
            
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end

            local buy_event = RepSt.Events:FindFirstChild("SSHPRMTE1")
            if not buy_event then return end

            local shopz = workspace:FindFirstChild("Map") 
                and workspace.Map:FindFirstChild("Shopz")
            
            if not shopz then return end

            local closest_dealer = nil
            local closest_dist = 15

            for _, store_folder in ipairs(shopz:GetChildren()) do
                local main_part = store_folder:FindFirstChild("MainPart")
                if main_part then
                    local dist = (hrp.Position - main_part.Position).Magnitude
                    if dist < closest_dist then
                        closest_dist = dist
                        closest_dealer = main_part
                    end
                end
            end

            if closest_dealer then
                local item = AutoBuy.Item
                local categories = {"Melees", "Guns", "Throwables", "Misc"}
                local stores = {"IllegalStore", "LegalStore"}
                
                local success = false
                for _, store_type in ipairs(stores) do
                    for _, category in ipairs(categories) do
                        local ok, result = pcall(function()
                            return buy_event:InvokeServer(store_type, category, item, closest_dealer)
                        end)
                        if ok and result then
                            success = true
                            break
                        end
                    end
                    if success then break end
                end
                
                AutoBuy.LastBuy = tick()
            end
        end)
    end,
})

local AutoClaimAllowance = { Enabled = false, Conn = nil }

local function find_nearest_atm(max_distance)
    local char = LP.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    local map = workspace:FindFirstChild("Map")
    local atm_folder = map and map:FindFirstChild("ATMz")
    if not atm_folder then return nil end

    local closest_part, closest_dist = nil, max_distance
    for _, atm in ipairs(atm_folder:GetChildren()) do
        local main_part = atm:FindFirstChild("MainPart")
        if main_part then
            local distance = (hrp.Position - main_part.Position).Magnitude
            if distance < closest_dist then
                closest_dist  = distance
                closest_part  = main_part
            end
        end
    end

    return closest_part
end

OtherSection:Toggle({
    Name     = "Auto Claim Allowance",
    Flag     = "MiscAutoClaimAllowance",
    Default  = false,
    Callback = function(state)
        AutoClaimAllowance.Enabled = state

        if AutoClaimAllowance.Conn then
            AutoClaimAllowance.Conn:Disconnect()
            AutoClaimAllowance.Conn = nil
        end

        if not state then return end

        AutoClaimAllowance.Conn = RS.Heartbeat:Connect(function()
            if not AutoClaimAllowance.Enabled then return end

            local data = RepSt:FindFirstChild("PlayerbaseData2")
            local player_data = data and data:FindFirstChild(LP.Name)
            local next_allowance = player_data and player_data:FindFirstChild("NextAllowance")
            if not next_allowance or next_allowance.Value ~= 0 then return end

            local atm_part = find_nearest_atm(math.huge)
            if atm_part then
                RepSt.Events.CLMZALOW:InvokeServer(atm_part)
            end
        end)
    end,
})

Playerlist = PlayersPage:Playerlist({
    Callback = function(player, status, team)
        esp.refresh_elements()
    end
})


local FovLimitToggle

local RageBotToggle = CombatSection:Toggle({
    Name     = "Enable Rage Bot",
    Flag     = "RageBotToggle",
    Default  = false,
    ToolTip  = {
        Name        = "Rage Bot",
        Description = "Automatically shoots at enemies in FOV",
    },
    Callback = function(state)
        RB.Enabled = state
        local start_shoot_event  = RepSt.Events.GNX_S
        local finish_shoot_event = RepSt.Events.ZFKLF__H

        if not RB.Enabled then
            if RB.FovUpdateConn then
                RB.FovUpdateConn:Disconnect()
                RB.FovUpdateConn = nil
            end
            if RB.FovCircle then
                RB.FovCircle:Remove()
                RB.FovCircle = nil
            end

            local my_humanoid = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if my_humanoid then
                Cam.CameraSubject = my_humanoid
            end

            Library:Notification("Rage Bot", "Rage Bot disabled", 2)
        else
            if RB.ShowFov ~= false and RB.FovLimit ~= false then
                if RB.FovCircle then RB.FovCircle:Remove() end
                RB.FovCircle           = Drawing.new("Circle")
                RB.FovCircle.Thickness = 1
                RB.FovCircle.Filled    = false
                RB.FovCircle.Visible   = true
                RB.FovCircle.NumSides  = 64
                RB.FovCircle.Radius    = RB.FovRadius or 150
                RB.FovCircle.Color     = RB.FovColor or Color3.new(1, 1, 1)
                local mp = UIS:GetMouseLocation()
                RB.FovCircle.Position  = Vector2.new(mp.X, mp.Y)
            end

            if RB.FovUpdateConn then RB.FovUpdateConn:Disconnect() end
            RB.FovUpdateConn = RS.RenderStepped:Connect(function()
                if RB.FovCircle then
                    local mp = UIS:GetMouseLocation()
                    RB.FovCircle.Position = Vector2.new(mp.X, mp.Y)
                    RB.FovCircle.Radius   = RB.FovRadius or 150
                    RB.FovCircle.Color    = RB.FovColor or Color3.new(1, 1, 1)
                    RB.FovCircle.Visible  = (RB.ShowFov and RB.FovLimit) or false
                end
            end)

            local function generate_random_string(length)
                local result = ""
                for i = 1, length do
                    result = result .. string.char(math.random(97, 122))
                end
                return result
            end

            local function find_closest_target()
                local my_hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                if not my_hrp then
                    return nil
                end

                local mouse_pos = UIS:GetMouseLocation()
                local priority_target, priority_dist = nil, math.huge
                local fov_target, fov_dist = nil, math.huge

                for _, player in ipairs(Plrs:GetPlayers()) do
                    if player ~= LP then
                        local character = player.Character
                        local humanoid  = character and character:FindFirstChildOfClass("Humanoid")
                        local root_part = character and character:FindFirstChild("HumanoidRootPart")
                        local head      = character and character:FindFirstChild("Head")
                        local valid = root_part and humanoid and head
                            and humanoid.Health ~= 0
                            and (not RB.CheckDowned or RepSt.CharStats[player.Name].Downed.Value == false)
                            and not character:FindFirstChildOfClass("ForceField")
                            and (not RB.CheckTeam or LP.Team ~= player.Team)

                        local playerStatus = get_player_status(player)
                        if valid and playerStatus == "Friendly" then
                            valid = false
                        end

                        if valid then
                            if playerStatus == "Priority" then
                                local dist3d = (root_part.Position - my_hrp.Position).Magnitude
                                if dist3d < priority_dist then
                                    priority_dist = dist3d
                                    priority_target = player
                                end
                            else
                                local sp, on_screen = Cam:WorldToViewportPoint(head.Position)
                                if on_screen then
                                    local dist = (Vector2.new(sp.X, sp.Y) - mouse_pos).Magnitude
                                    if (not RB.FovLimit or dist <= (RB.FovRadius or 150)) and dist < fov_dist then
                                        fov_dist = dist
                                        fov_target = player
                                    end
                                end
                            end
                        end
                    end
                end

                return priority_target or fov_target
            end

            local SERVER_TICK = 1 / 64

            local function get_extrapolated_position(player, part)
                if not part then return nil end
                local character = player and player.Character
                local hrp = character and character:FindFirstChild("HumanoidRootPart")
                local velocity = hrp and hrp.AssemblyLinearVelocity or Vector3.new()

                local ping = 0
                local ok, result = pcall(function() return player:GetNetworkPing() end)
                if ok and result then ping = result end

                local extrapolation_time = (ping * 0.5) + SERVER_TICK
                return part.Position + velocity * extrapolation_time
            end

            local function get_random_sphere_offsets(point_amount, radius)
                local positions = {}
                local two_pi = math.pi * 2

                for i = 1, point_amount do
                    local distance        = radius * (math.random() ^ (1 / 3))
                    local cosine          = math.random() * 2 - 1
                    local sine_component  = distance * ((1 - cosine * cosine) ^ 0.5)
                    local theta           = math.random() * two_pi

                    positions[i] = Vector3.new(
                        sine_component * math.cos(theta),
                        sine_component * math.sin(theta),
                        distance * cosine
                    )
                end

                return positions
            end

            local CARDINAL_DIRECTIONS = {
                Vector3.new(0, 1, 0),
                Vector3.new(0, -1, 0),
                Vector3.new(0, 0, 1),
                Vector3.new(0, 0, -1),
                Vector3.new(1, 0, 0),
                Vector3.new(-1, 0, 0),
            }

            local function get_cardinal_offsets(point_amount, radius)
                local positions      = {}
                local cardinal_index = 1

                for i = 1, point_amount do
                    positions[i]  = CARDINAL_DIRECTIONS[cardinal_index] * radius
                    cardinal_index = cardinal_index % 6 + 1
                end

                return positions
            end

            local function raycast_function(origin, direction)
                local rp = RaycastParams.new()
                rp.FilterType = Enum.RaycastFilterType.Exclude
                rp.FilterDescendantsInstances = { Cam, LP.Character }
                rp.IgnoreWater = true
                return workspace:Raycast(origin, direction, rp)
            end

            local function find_tphit_target()
                local my_char = LP.Character
                local my_hrp  = my_char and my_char:FindFirstChild("HumanoidRootPart")
                if not my_hrp then return nil end

                local mouse_pos = UIS:GetMouseLocation()
                local priority_target, priority_dist = nil, math.huge
                local fov_target, fov_dist = nil, math.huge

                for _, player in ipairs(Plrs:GetPlayers()) do
                    if player ~= LP then
                        local character = player.Character
                        local humanoid  = character and character:FindFirstChildOfClass("Humanoid")
                        local root_part = character and character:FindFirstChild("HumanoidRootPart")
                        local head      = character and character:FindFirstChild("Head")
                        local valid = root_part and humanoid and head
                            and humanoid.Health ~= 0
                            and (not RB.CheckDowned or RepSt.CharStats[player.Name].Downed.Value == false)
                            and not character:FindFirstChildOfClass("ForceField")
                            and (not RB.CheckTeam or LP.Team ~= player.Team)

                        local playerStatus = get_player_status(player)
                        if valid and playerStatus == "Friendly" then
                            valid = false
                        end

                        if valid then
                            if playerStatus == "Priority" then
                                local dist3d = (root_part.Position - my_hrp.Position).Magnitude
                                if dist3d < priority_dist then
                                    priority_dist = dist3d
                                    priority_target = player
                                end
                            else
                                local sp, on_screen = Cam:WorldToViewportPoint(head.Position)
                                if on_screen then
                                    local dist2d = (Vector2.new(sp.X, sp.Y) - mouse_pos).Magnitude
                                    if dist2d <= (RB.FovRadius or 150) and dist2d < fov_dist then
                                        fov_dist = dist2d
                                        fov_target = player
                                    end
                                end
                            end
                        end
                    end
                end

                return priority_target or fov_target
            end

            task.spawn(function()
                while RB.Enabled do
                    if not RB.TPHit then
                        RS.RenderStepped:Wait()
                        continue
                    end

                    local target_player = find_tphit_target()
                    local my_char = LP.Character
                    local my_hrp  = my_char and my_char:FindFirstChild("HumanoidRootPart")

                    if target_player and target_player.Character and my_hrp then
                        local target_hrp = target_player.Character:FindFirstChild("HumanoidRootPart")
                        if target_hrp then
                            local tp_cf = CFrame.new(
                                target_hrp.Position - (target_hrp.CFrame.LookVector * 3),
                                target_hrp.Position
                            )
                            my_hrp.CFrame = tp_cf
                        end
                    end

                    RS.RenderStepped:Wait()
                end
            end)

            task.spawn(function()
                while RB.Enabled do
                    if not RB.SpectateTarget then
                        RS.RenderStepped:Wait()
                        continue
                    end

                    local target_player = find_closest_target() or find_tphit_target()
                    local target_humanoid = target_player and target_player.Character and target_player.Character:FindFirstChildOfClass("Humanoid")

                    if target_humanoid then
                        if Cam.CameraSubject ~= target_humanoid then
                            Cam.CameraSubject = target_humanoid
                        end
                    else
                        local my_humanoid = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
                        if my_humanoid and Cam.CameraSubject ~= my_humanoid then
                            Cam.CameraSubject = my_humanoid
                        end
                    end

                    RS.RenderStepped:Wait()
                end
            end)

            task.spawn(function()
                while RB.Enabled do
                    local target_player = find_closest_target()
                    if target_player then
                        local target_char = target_player.Character
                        if target_char then
                            local target_head     = target_char:FindFirstChild("Head")
                            local target_humanoid = target_char:FindFirstChildOfClass("Humanoid")
                            if target_head and target_humanoid then
                                local local_char = LP.Character
                                if local_char then
                                    local local_hrp  = local_char:FindFirstChild("HumanoidRootPart")
                                    local local_tool = local_char:FindFirstChildOfClass("Tool")
                                    if local_hrp and local_tool then
                                        local tool_values = local_tool:FindFirstChild("Values")
                                        local hitmarker   = local_tool:FindFirstChild("Hitmarker")
                                        if tool_values and hitmarker then
                                            local server_ammo  = tool_values:FindFirstChild("SERVER_Ammo")
                                            local stored_ammo  = tool_values:FindFirstChild("SERVER_StoredAmmo")
                                            if server_ammo and stored_ammo and server_ammo.Value > 0 then

                                                local priority_parts = {}
                                                for _, name in ipairs({"Head", "UpperTorso", "HumanoidRootPart", "Torso"}) do
                                                    local p = target_char:FindFirstChild(name)
                                                    if p then table.insert(priority_parts, p) end
                                                end

                                                local offsets = (function()
                                                    local R = 19
                                                    local N = 22

                                                    if RB.SphereMode == "Random" then
                                                        local pts = { Vector3.new(0, 0, 0), Vector3.new(0, R, 0) }
                                                        for _, point in ipairs(get_random_sphere_offsets(N, R)) do
                                                            pts[#pts + 1] = point
                                                        end
                                                        return pts
                                                    end

                                                    if RB.SphereMode == "Cardinals" then
                                                        local pts = { Vector3.new(0, 0, 0), Vector3.new(0, R, 0) }
                                                        for _, point in ipairs(get_cardinal_offsets(N, R)) do
                                                            pts[#pts + 1] = point
                                                        end
                                                        return pts
                                                    end
                                                    -- offset never drops below local_hrp
                                                    local phi   = (1 + math.sqrt(5)) * 0.5
                                                    local twoPi = math.pi * 2

                                                    local rim = {}
                                                    for i = 0, N - 1 do
                                                        local t     = (i + 0.5) / N
                                                        local y     = 1 - t
                                                        local r     = math.sqrt(1 - y * y)
                                                        local theta = twoPi * i / phi
                                                        local x     = r * math.cos(theta)
                                                        local z     = r * math.sin(theta)
                                                        rim[#rim + 1] = { pos = Vector3.new(x * R, y * R, z * R), r = r }
                                                    end
                                                    local pts = { Vector3.new(0, 0, 0), Vector3.new(0, R, 0) }
                                                    for _, point in ipairs(rim) do
                                                        pts[#pts + 1] = point.pos
                                                    end

                                                    return pts
                                                end)()

                                                local function random_hit_offset()
                                                    return Vector3.new(
                                                        math.random(-3, 3),
                                                        math.random(-3, 3),
                                                        math.random(-3, 3)
                                                    )
                                                end

                                                local hit_found = false
                                                local direction_vector
                                                local random_origin = local_hrp.Position
                                                local hit_part_name = "Body"

                                                local extrapolated_head = get_extrapolated_position(target_player, target_head) or target_head.Position

                                                for _, offset in ipairs(offsets) do
                                                    if hit_found then break end
                                                    local candidate_origin = local_hrp.Position + offset
                                                    for _, part in ipairs(priority_parts) do
                                                        local part_pos   = get_extrapolated_position(target_player, part) or part.Position
                                                        local hit_pos    = part_pos + random_hit_offset()
                                                        local dir        = (hit_pos - candidate_origin).Unit * 1000
                                                        local ray_result = raycast_function(candidate_origin, dir)
                                                        if ray_result and (ray_result.Position - hit_pos).Magnitude <= 25 then
                                                            random_origin    = candidate_origin
                                                            direction_vector = dir
                                                            hit_found        = true
                                                            hit_part_name    = part.Name
                                                            break
                                                        end
                                                    end
                                                end

                                                if hit_found then
                                                    local random_id = generate_random_string(30) .. 0
                                                    start_shoot_event:FireServer(tick(), random_id, local_tool, "FDS9I83", random_origin, { direction_vector }, false)

                                                    if BB.On then
                                                        crTracer(random_origin, extrapolated_head, BB.Col)
                                                    end

                                                    local delay_time = (1 - (RB.FireRate or 50) / 100) * 0.2
                                                    task.wait(delay_time)
                                                    finish_shoot_event:FireServer("\240\159\167\136", local_tool, random_id, 1, target_head, target_head.Position, direction_vector)
                                                    server_ammo.Value = math.max(server_ammo.Value - 1, 0)
                                                    hitmarker:Fire(target_head)
                                                    PlayHSound()
                                                    stored_ammo.Value = tool_values:FindFirstChild("SERVER_StoredAmmo").Value
                                                    RepSt.Events.GNX_R:FireServer(tick(), "KLWE89U0", local_tool)

                                                    if HitLogSett.On and (tick() - HitLogSett.LastLogTime) >= HitLogSett.MinInterval then
                                                        HitLogSett.LastLogTime = tick()
                                                        local hit_dist = (local_hrp.Position - target_head.Position).Magnitude
                                                        HitLog:Notify(string.format(
                                                            "[%s] hit %s | HP: %d | Dist: %dst",
                                                            hit_part_name,
                                                            target_player.Name,
                                                            math.max(target_humanoid.Health, 0),
                                                            math.round(hit_dist)
                                                        ))
                                                    end
                                                else
                                                    RS.RenderStepped:Wait()
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    RS.RenderStepped:Wait()
                end
            end)
            Library:Notification("Rage Bot", "Rage Bot enabled", 2)
        end
    end,
})

RageBotToggle:Keybind({
    Flag     = "RageBotKey",
    Default  = false,
    Mode     = "Toggle",
    Callback = function(Value)
        RageBotToggle:Set(Value)
    end,
})

CombatSection:Dropdown({
    Name     = "Sphere Algorithm",
    Flag     = "RageSphereMode",
    Items    = {"Fibonacci", "Random", "Cardinals"},
    Default  = "Fibonacci",
    Multi    = false,
    Callback = function(v) RB.SphereMode = v end,
})

CombatSection:Slider({
    Name     = "Fire Rate",
    Flag     = "RageFireRate",
    Min      = 0,
    Max      = 100,
    Default  = 50,
    Decimals = 1,
    Suffix   = "%",
    Callback = function(value) RB.FireRate = value end,
})

FovLimitToggle = CombatSection:Toggle({
    Name     = "FOV Limit",
    Flag     = "RageFovLimit",
    Default  = true,
    Callback = function(state)
        RB.FovLimit = state
    end,
})

CombatSection:Slider({
    Name     = "FOV Radius",
    Flag     = "RageFovRadius",
    Min      = 10,
    Max      = 600,
    Default  = 150,
    Decimals = 1,
    Suffix   = "px",
    Callback = function(value)
        RB.FovRadius = value
        if RB.FovCircle then RB.FovCircle.Radius = value end
    end,
})

CombatSection:Toggle({
    Name     = "Show FOV circle",
    Flag     = "RageShowFov",
    Default  = true,
    Callback = function(state)
        RB.ShowFov = state
    end,
}):Colorpicker({
    Name     = "FOV Color",
    Flag     = "RageFovColor",
    Default  = Color3.new(1, 1, 1),
    Alpha    = 0,
    Callback = function(color)
        RB.FovColor = color
        if RB.FovCircle then RB.FovCircle.Color = color end
    end,
})

CombatSection:Toggle({
    Name     = "Check downed",
    Flag     = "RageCheckDowned",
    Default  = false,
    Callback = function(state) RB.CheckDowned = state end,
})

CombatSection:Toggle({
    Name     = "Check team",
    Flag     = "RageCheckTeam",
    Default  = false,
    Callback = function(state) RB.CheckTeam = state end,
})

CombatSection:Toggle({
    Name     = "TP Hit",
    Flag     = "RageTPHit",
    Default  = false,
    Callback = function(state)
        RB.TPHit = state

        if state then
            RB.TPHitPrevFovLimit = RB.FovLimit
            RB.FovLimit = false
            if FovLimitToggle then FovLimitToggle:Set(false) end
            Library:Notification("TP Hit", "TP Hit enabled, FOV limit forced off", 2)
        else
            if RB.TPHitPrevFovLimit ~= nil then
                RB.FovLimit = RB.TPHitPrevFovLimit
                if FovLimitToggle then FovLimitToggle:Set(RB.TPHitPrevFovLimit) end
                RB.TPHitPrevFovLimit = nil
            end
            Library:Notification("TP Hit", "TP Hit disabled", 2)
        end
    end,
})

CombatSection:Toggle({
    Name     = "Spectate Target",
    Flag     = "RageSpectateTarget",
    Default  = false,
    Callback = function(state)
        RB.SpectateTarget = state
        if not state then
            local my_humanoid = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if my_humanoid then
                Cam.CameraSubject = my_humanoid
            end
        end
    end,
})

CombatSection:Toggle({
    Name     = "Enable hitsounds",
    Flag     = "RageSoundsToggle",
    Default  = true,
    Callback = function(v)
        HSett.On = v
    end,
})

CombatSection:Toggle({
    Name     = "Hit Log",
    Flag     = "RageHitLogToggle",
    Default  = false,
    Callback = function(v)
        HitLogSett.On = v
    end,
})

CombatSection:Dropdown({
    Name     = "Sound type",
    Flag     = "RageSoundType",
    Items    = {"Rust","Minecraft", "Neverlose"},
    Default  = "Rust",
    Multi    = false,
    Callback = function(v)
        HSett.SoundId = HitSounds[v] or HitSounds["Rust"]
        UpdHSound()
    end,
})

CombatSection:Slider({
    Name     = "Volume",
    Flag     = "RageSoundVolume",
    Min      = 0,
    Max      = 10,
    Default  = 1,
    Decimals = 1,
    Suffix   = "",
    Callback = function(v) HSett.Vol = v; UpdHSound() end,
})

local HitsoundPreviewToggle
HitsoundPreviewToggle = CombatSection:Toggle({
    Name     = "Preview Hitsound",
    Flag     = "RagePreviewHitsound",
    Default  = false,
    Callback = function(state)
        if state then
            PlayHSound()
            task.delay(0.1, function()
                if HitsoundPreviewToggle then
                    HitsoundPreviewToggle:Set(false)
                end
            end)
        end
    end,
})

local GunAdjustSection = CombatPage:Section({Name = "Gun Adjustment", Side = 1})

local NoRecoil = {
    Enabled = false,
    Method  = "CoordinateFrame",
    Hook    = nil,
}

local function apply_norecoil_coordinateframe()
    if NoRecoil.Hook then return end
    NoRecoil.Hook = hookmetamethod(game, "__newindex", function(self, key, value, ...)
        if checkcaller() then
            return NoRecoil.Hook(self, key, value)
        end
        if self == Cam and (key == "CoordinateFrame" or key == "coordinateFrame") then
            local char = LP.Character
            local tool = char and char:FindFirstChildOfClass("Tool")
            if tool and NoRecoil.Enabled and NoRecoil.Method == "CoordinateFrame" then
                return NoRecoil.Hook(self, key, Cam.CFrame)
            end
        end
        return NoRecoil.Hook(self, key, value)
    end)
end

local NoRecoilAngleConn = nil
local WeaponModCache = {}

local function apply_norecoil_angle_manipulation()
    if NoRecoilAngleConn then
        NoRecoilAngleConn:Disconnect()
        NoRecoilAngleConn = nil
    end

    if not NoRecoil.Enabled or NoRecoil.Method ~= "Angle Manipulation" then
        return
    end

    NoRecoilAngleConn = RS.RenderStepped:Connect(function()
        local char = LP.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if not tool then return end

        local weapon_name = tool.Name
        local weapons_folder = RepSt:FindFirstChild("Weapons")
        local weapon_module = weapons_folder and weapons_folder:FindFirstChild(weapon_name)

        if weapon_module and weapon_module:IsA("ModuleScript") then
            if not WeaponModCache[weapon_name] then
                local success, weaponData = pcall(require, weapon_module)
                if success and type(weaponData) == "table" then
                    WeaponModCache[weapon_name] = weaponData
                end
            end

            local wdata = WeaponModCache[weapon_name]
            if wdata then
                pcall(function()
                    wdata.Recoil = 0
                    wdata.CameraRecoilingEnabled = false
                    wdata.AngleX_Min = 0
                    wdata.AngleX_Max = 0
                    wdata.AngleY_Min = 0
                    wdata.AngleY_Max = 0
                    wdata.AngleZ_Min = 0
                    wdata.AngleZ_Max = 0
                end)
            end
        end
    end)
end

GunAdjustSection:Toggle({
    Name     = "No Recoil",
    Flag     = "GunNoRecoil",
    Default  = false,
    Callback = function(state)
        NoRecoil.Enabled = state
        if state then
            if NoRecoil.Method == "CoordinateFrame" then
                apply_norecoil_coordinateframe()
            elseif NoRecoil.Method == "Angle Manipulation" then
                apply_norecoil_angle_manipulation()
            end
        else
            if NoRecoilAngleConn then
                NoRecoilAngleConn:Disconnect()
                NoRecoilAngleConn = nil
            end
        end
    end,
})

GunAdjustSection:Dropdown({
    Name     = "Method",
    Flag     = "GunNoRecoilMethod",
    Items    = {"CoordinateFrame", "Angle Manipulation"},
    Default  = "CoordinateFrame",
    Multi    = false,
    Callback = function(v)
        NoRecoil.Method = v
        if NoRecoil.Enabled then
            if v == "CoordinateFrame" then
                apply_norecoil_coordinateframe()
            elseif v == "Angle Manipulation" then
                apply_norecoil_angle_manipulation()
            end
        end
    end,
})



BulletSection:Toggle({
    Name     = "Enable Bullet Beam",
    Flag     = "BulletBeamToggle",
    Default  = false,
    Callback = function(state) toggleBB(state) end,
}):Colorpicker({
    Name     = "Beam Color",
    Flag     = "BBColor",
    Default  = Color3.fromRGB(255, 0, 0),
    Alpha    = 0,
    Callback = function(color) BB.Col = color end,
})

BulletSection:Dropdown({
    Name     = "Texture",
    Flag     = "BBTexture",
    Items    = {"Obelus", "BoltBeam", "DNA", "Straight", "Taser", "Edge", "Energy"},
    Default  = "DNA",
    Multi    = false,
    Callback = function(v)
        BB.CurTex = v
    end,
})

BulletSection:Dropdown({
    Name     = "Type",
    Flag     = "BBType",
    Items    = {"Beam", "Line"},
    Default  = "Beam",
    Multi    = false,
    Callback = function(v)
        BB.Type = v
    end,
})

BulletSection:Slider({
    Name     = "Thickness",
    Flag     = "BBThickness",
    Min      = 0.01,
    Max      = 5,
    Default  = 0.1,
    Decimals = 0.01,
    Suffix   = "",
    Callback = function(value) BB.Thick = value end,
})

BulletSection:Slider({
    Name     = "Lifetime",
    Flag     = "BBLife",
    Min      = 0.1,
    Max      = 10,
    Default  = 2,
    Decimals = 0.1,
    Suffix   = "s",
    Callback = function(value) BB.Life = value end,
})

BulletSection:Slider({
    Name     = "Transparency",
    Flag     = "BBTransparency",
    Min      = 0,
    Max      = 1,
    Default  = 0.7,
    Decimals = 0.01,
    Suffix   = "",
    Callback = function(value) BB.Trans = value end,
})

VisualsSection:Toggle({
    Name     = "Enable ESP",
    Flag     = "ESPEnabled",
    Default  = false,
    Callback = function(state)
        flags["Enabled"] = state
        esp.refresh_elements()
    end,
})

VisualsSection:Toggle({
    Name     = "Names",
    Flag     = "ESPNames",
    Default  = true,
    Callback = function(state)
        flags["Names"] = state
        esp.refresh_elements()
    end,
}):Colorpicker({
    Name     = "Name Color",
    Flag     = "ESPNameColor",
    Default  = Color3.fromRGB(255, 255, 255),
    Alpha    = 0,
    Callback = function(color)
        flags["Name_Color"].Color = color
        esp.refresh_elements()
    end,
})

VisualsSection:Dropdown({
    Name     = "Name Display",
    Flag     = "ESPNameMode",
    Items    = {"Both", "DisplayName", "Username"},
    Default  = "Both",
    Multi    = false,
    Callback = function(v)
        flags["Name_Mode"] = v
        esp.refresh_elements()
    end,
})

VisualsSection:Toggle({
    Name     = "Boxes",
    Flag     = "ESPBoxes",
    Default  = true,
    Callback = function(state)
        flags["Boxes"] = state
        esp.refresh_elements()
    end,
}):Colorpicker({
    Name     = "Box Color",
    Flag     = "ESPBoxColor",
    Default  = Color3.fromRGB(0, 255, 0),
    Alpha    = 0,
    Callback = function(color)
        flags["Box_Color"].Color = color
        esp.refresh_elements()
    end,
})

VisualsSection:Toggle({
    Name     = "Box Gradient",
    Flag     = "ESPBoxGradient",
    Default  = false,
    Callback = function(state)
        flags["Box_Gradient"] = state
        esp.refresh_elements()
    end,
}):Colorpicker({
    Name     = "Box Gradient Color",
    Flag     = "ESPBoxGradientColor",
    Default  = Color3.fromRGB(255, 255, 255),
    Alpha    = 0,
    Callback = function(color)
        flags["Box_Gradient_Color"].Color = color
        esp.refresh_elements()
    end,
})

VisualsSection:Dropdown({
    Name     = "Box Type",
    Flag     = "ESPBoxType",
    Items    = {"Corner", "Normal"},
    Default  = "Corner",
    Multi    = false,
    Callback = function(v)
        flags["Box_Type"] = v
        esp.refresh_elements()
    end,
})

VisualsSection:Toggle({
    Name     = "Healthbar",
    Flag     = "ESPHealthbar",
    Default  = true,
    Callback = function(state)
        flags["Healthbar"] = state
        esp.refresh_elements()
    end,
}):Colorpicker({
    Name     = "Health High Color",
    Flag     = "ESPHealthHigh",
    Default  = Color3.fromRGB(0, 255, 0),
    Alpha    = 0,
    Callback = function(color)
        flags["Health_High"].Color = color
        esp.refresh_elements()
    end,
})

VisualsSection:Toggle({
    Name     = "Healthbar Low Color",
    Flag     = "ESPHealthbarLowToggle",
    Default  = true,
    Callback = function(state)
        flags["Healthbar"] = state
        esp.refresh_elements()
    end,
}):Colorpicker({
    Name     = "Health Low Color",
    Flag     = "ESPHealthLow",
    Default  = Color3.fromRGB(255, 0, 0),
    Alpha    = 0,
    Callback = function(color)
        flags["Health_Low"].Color = color
        esp.refresh_elements()
    end,
})

VisualsSection:Toggle({
    Name     = "Healthbar Gradient",
    Flag     = "ESPHealthbarGradient",
    Default  = false,
    Callback = function(state)
        flags["Healthbar_Gradient"] = state
        esp.refresh_elements()
    end,
}):Colorpicker({
    Name     = "Healthbar Gradient Color",
    Flag     = "ESPHealthbarGradientColor",
    Default  = Color3.fromRGB(255, 255, 255),
    Alpha    = 0,
    Callback = function(color)
        flags["Healthbar_Gradient_Color"].Color = color
        esp.refresh_elements()
    end,
})

VisualsSection:Toggle({
    Name     = "Distance",
    Flag     = "ESPDistance",
    Default  = true,
    Callback = function(state)
        flags["Distance"] = state
        esp.refresh_elements()
    end,
}):Colorpicker({
    Name     = "Distance Color",
    Flag     = "ESPDistanceColor",
    Default  = Color3.fromRGB(0, 255, 0),
    Alpha    = 0,
    Callback = function(color)
        flags["Distance_Color"].Color = color
        esp.refresh_elements()
    end,
})

VisualsSection:Slider({
    Name     = "ESP Distance",
    Flag     = "ESPMaxDistance",
    Min      = 50,
    Max      = 5000,
    Default  = 1000,
    Decimals = 1,
    Suffix   = "st",
    Callback = function(value)
        flags["Max_Distance"] = value
    end,
})

VisualsSection:Toggle({
    Name     = "Weapon",
    Flag     = "ESPWeapon",
    Default  = true,
    Callback = function(state)
        flags["Weapon"] = state
        esp.refresh_elements()
    end,
}):Colorpicker({
    Name     = "Weapon Color",
    Flag     = "ESPWeaponColor",
    Default  = Color3.fromRGB(0, 255, 255),
    Alpha    = 0,
    Callback = function(color)
        flags["Weapon_Color"].Color = color
        esp.refresh_elements()
    end,
})

local VisualsOtherSection = VisualsPage:Section({Name = "Other", Side = 1})
local SafeESP = { Enabled = false, LockpickConn = nil }

local function apply_lockpick_wh(state)
    if SafeESP.LockpickConn then
        SafeESP.LockpickConn:Disconnect()
        SafeESP.LockpickConn = nil
    end

    local function patch_bgui(obj)
        if obj:IsA("BillboardGui") and obj.Name == "RequiresLockpickBGUI" then
            obj.AlwaysOnTop      = state
            obj.MaxDistance      = state and math.huge or 100
            obj.Enabled          = true
        end
    end

    for _, obj in ipairs(game:GetDescendants()) do
        patch_bgui(obj)
    end

    if state then
        SafeESP.LockpickConn = game.DescendantAdded:Connect(patch_bgui)
    end
end

VisualsOtherSection:Toggle({
    Name     = "Safe ESP",
    Flag     = "VisualsSafeESP",
    Default  = false,
    Callback = function(state)
        flags["SafeESP"] = state
        SafeESP.Enabled  = state
        apply_lockpick_wh(state)
        esp.refresh_elements()
    end,
})

local WorldSection = VisualsPage:Section({Name = "World", Side = 2})

local Lighting     = game:GetService("Lighting")
local Fullbright   = { Enabled = false, OldClockTime = nil, OldBrightness = nil }
local FB_ClockConn, FB_BrightConn

local function enable_fullbright()
    Fullbright.OldClockTime  = Lighting.ClockTime
    Fullbright.OldBrightness = Lighting.Brightness

    if #Lighting:GetChildren() ~= 0 then
        local folder = Instance.new("Folder")
        folder.Name   = "Index"
        folder.Parent = game:GetService("ReplicatedStorage")
        for _, child in ipairs(Lighting:GetChildren()) do
            child.Parent = folder
        end
    end

    Lighting.ClockTime    = 14
    Lighting.Brightness   = 6
    Lighting.GlobalShadows = false

    FB_ClockConn = Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
        if Fullbright.Enabled then Lighting.ClockTime = 14 end
    end)
    FB_BrightConn = Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
        if Fullbright.Enabled then Lighting.Brightness = 6 end
    end)
end

local function disable_fullbright()
    if FB_ClockConn  then FB_ClockConn:Disconnect();  FB_ClockConn  = nil end
    if FB_BrightConn then FB_BrightConn:Disconnect(); FB_BrightConn = nil end

    local folder = game:GetService("ReplicatedStorage"):FindFirstChild("Index")
    if folder then
        for _, child in ipairs(folder:GetChildren()) do
            child.Parent = Lighting
        end
        folder:Destroy()
    end

    if Fullbright.OldClockTime  ~= nil then Lighting.ClockTime  = Fullbright.OldClockTime  end
    if Fullbright.OldBrightness ~= nil then Lighting.Brightness = Fullbright.OldBrightness end
    Lighting.GlobalShadows = true

    Fullbright.OldClockTime  = nil
    Fullbright.OldBrightness = nil
end

WorldSection:Toggle({
    Name     = "Fullbright",
    Flag     = "WorldFullbright",
    Default  = false,
    Callback = function(state)
        Fullbright.Enabled = state
        if state then
            enable_fullbright()
        else
            disable_fullbright()
        end
    end,
})

Library:Notification("Loaded!", "priv13 loaded successfully", 5)