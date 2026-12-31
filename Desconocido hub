-- [[ DESCONOCIDO HUB - PRO EDITION (STABLE FULL + AIMBOT + VISUAL + PROTECT FRIENDS) ]] --

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local Success, WindUI = pcall(function()
    return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/download/1.6.66/main.lua"))()
end)

if not Success or not WindUI then
    warn("Fallo al cargar WindUI.")
    return
end

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = Workspace.CurrentCamera

-- ==========================================
-- VARIABLES DE ESTADO
-- ==========================================
getgenv().MortyState = {
    LegitAimbot = false,
    AimbotSmooth = 5,
    NoRecoil = false,
    FloatButton = false,

    ESP_Enemies = false,
    ESP_Names   = false,
    ESP_Weapons = false,

    ProtectedPlayers = {},
}

local ElectricBlue = Color3.fromRGB(0, 160, 255)

-- ==========================================
-- 🎨 COLORES POR RAREZA DE ARMA
-- ==========================================
local WeaponRarity = {
    ["M249"]              = { color = Color3.fromRGB(255, 40, 40),    name = "Omega"     },
    ["Anaconda"]          = { color = Color3.fromRGB(255, 40, 40),    name = "Omega"     },
    ["AWP"]               = { color = Color3.fromRGB(255, 40, 40),    name = "Omega"     },
    ["AK-47"]             = { color = Color3.fromRGB(255, 200, 0),    name = "Legendaria" },
    ["RPG"]               = { color = Color3.fromRGB(255, 200, 0),    name = "Legendaria" },
    ["Remington"]         = { color = Color3.fromRGB(255, 200, 0),    name = "Legendaria" },
    ["M16"]               = { color = Color3.fromRGB(255, 200, 0),    name = "Legendaria" },
    ["MP5"]               = { color = Color3.fromRGB(255, 200, 0),    name = "Legendaria" },
    ["AUG"]               = { color = Color3.fromRGB(255, 200, 0),    name = "Legendaria" },
    ["Pumpkin Launcher"]  = { color = Color3.fromRGB(255, 200, 0),    name = "Legendaria" },
    ["Crossbow"]          = { color = Color3.fromRGB(255, 200, 0),    name = "Legendaria" },
    ["Draco"]             = { color = Color3.fromRGB(160, 60, 255),   name = "Épica" },
    ["Skorpion"]          = { color = Color3.fromRGB(160, 60, 255),   name = "Épica" },
    ["M24"]               = { color = Color3.fromRGB(160, 60, 255),   name = "Épica" },
    ["Double Barrel"]     = { color = Color3.fromRGB(160, 60, 255),   name = "Épica" },
    ["Firework Launcher"] = { color = Color3.fromRGB(160, 60, 255),   name = "Épica" },
    ["Glock"]             = { color = Color3.fromRGB(60, 140, 255),   name = "Rara" },
    ["P226"]              = { color = Color3.fromRGB(60, 140, 255),   name = "Rara" },
    ["Hunting Rifle"]     = { color = Color3.fromRGB(60, 140, 255),   name = "Rara" },
    ["Uzi"]               = { color = Color3.fromRGB(60, 140, 255),   name = "Rara" },
    ["Sawnoff"]           = { color = Color3.fromRGB(60, 140, 255),   name = "Rara" },
}

local function GetWeaponInfo(toolName)
    if not toolName then return nil end
    if WeaponRarity[toolName] then return WeaponRarity[toolName] end
    local lower = toolName:lower()
    for k, v in pairs(WeaponRarity) do
        if lower:find(k:lower(), 1, true) then
            return v
        end
    end
    return { color = Color3.fromRGB(180, 180, 180), name = "Común" }
end

-- ==========================================
-- 🪟 CREAR VENTANA
-- ==========================================
local Window = WindUI:CreateWindow({
    Title = "DESCONOCIDO HUB",
    Theme = "Dark",
    Author = "OWER CESAR",
    Folder = "DesconocidoHub/full_content",
    Acrylic = false,
    Transparent = false,
    NewElements = true,
    HideSearchBar = false,
    OpenButton = {
        Enabled = true,
        Draggable = true,
        Title = "⚪ DESCONOCIDO HUB",
        CornerRadius = UDim.new(1),
        Scale = 0.85
    },
    Topbar = { Height = 44, ButtonsType = "Default" }
})

WindUI:SetTheme("Dark")

-- ==========================================
-- ⚪ FORZAR FONDO BLANCO (LIGHT MODE MANUAL)
-- ==========================================
task.spawn(function()
    task.wait(0.5)
    pcall(function()
        -- Buscar el ScreenGui principal de WindUI
        local windGui = nil
        for _, g in ipairs(CoreGui:GetChildren()) do
            if g.Name:lower():find("windui") or g.Name:lower():find("wind") then
                windGui = g
                break
            end
        end
        if not windGui then
            for _, g in ipairs(LocalPlayer:WaitForChild("PlayerGui"):GetChildren()) do
                if g.Name:lower():find("windui") or g.Name:lower():find("wind") then
                    windGui = g
                    break
                end
            end
        end

        if windGui then
            -- Cambiar fondos de todos los frames principales a blanco
            for _, obj in ipairs(windGui:GetDescendants()) do
                if obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
                    -- Fondo blanco
                    obj.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
                    obj.BackgroundTransparency = 0
                elseif obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                    -- Texto oscuro
                    obj.TextColor3 = Color3.fromRGB(30, 30, 30)
                elseif obj:IsA("UIStroke") then
                    obj.Color = Color3.fromRGB(200, 200, 200)
                end
            end
        end
    end)
end)

-- ==========================================
-- 📋 PESTAÑAS DEL HUB
-- ==========================================

-- 1. GRACIAS
local GraciasTab = Window:Tab({ Title = "Gracias", Icon = "heart" })
GraciasTab:Paragraph({
    Title = "🤍 ¡Gracias por usar el script!",
    Desc = "Hecho con cariño por OWER CESAR. Disfruta del Aimbot, No Recoil, Visual ESP y Protección de Amigos."
})
GraciasTab:Section({ Title = "Créditos" })
GraciasTab:Paragraph({
    Title = "👑 Creador",
    Desc = "OWER CESAR"
})

-- ==========================================
-- 2. COMBATE
-- ==========================================
local CombatTab = Window:Tab({ Title = "Combat", Icon = "target" })

CombatTab:Section({ Title = "Aimbot Legit & No Recoil" })
CombatTab:Toggle({
    Title = "Activar Aimbot Legit",
    Value = false,
    Callback = function(s) getgenv().MortyState.LegitAimbot = s end
})
CombatTab:Slider({
    Title = "Suavizado de Aimbot (Smooth)",
    Value = { Min = 1, Max = 15, Default = 5 },
    Callback = function(v) getgenv().MortyState.AimbotSmooth = v end
})
CombatTab:Toggle({
    Title = "Activar No Recoil (Sin Retroceso)",
    Value = false,
    Callback = function(s) getgenv().MortyState.NoRecoil = s end
})

CombatTab:Section({ Title = "Botón Flotante" })
CombatTab:Toggle({
    Title = "Mostrar Botón Flotante de Aimbot",
    Desc = "Muestra un botón aparte para activar/apagar el Aimbot sin abrir el menú",
    Value = false,
    Callback = function(s) getgenv().MortyState.FloatButton = s end
})

-- ==========================================
-- 🛡️ PROTECCIÓN DE AMIGOS
-- ==========================================
CombatTab:Section({
    Title = "🛡️ Proteger Amigos (No Aimbot)",
    Desc = "Activa el switch en los jugadores que NO quieras que el aimbot apunte"
})

local PlayerToggles = {}

local function ToggleProtection(player, state)
    if state then
        getgenv().MortyState.ProtectedPlayers[player] = true
    else
        getgenv().MortyState.ProtectedPlayers[player] = nil
    end
end

local function AddPlayerToggle(player)
    if PlayerToggles[player] then return end
    if player == LocalPlayer then return end

    local toggle = CombatTab:Toggle({
        Title = "🛡️ " .. player.DisplayName .. " (@" .. player.Name .. ")",
        Desc = "ON = NO le apuntes con el aimbot",
        Value = false,
        Callback = function(state)
            ToggleProtection(player, state)
        end
    })

    PlayerToggles[player] = toggle
end

for _, p in ipairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then
        AddPlayerToggle(p)
    end
end

Players.PlayerAdded:Connect(function(p)
    if p ~= LocalPlayer then
        AddPlayerToggle(p)
    end
end)

Players.PlayerRemoving:Connect(function(p)
    getgenv().MortyState.ProtectedPlayers[p] = nil
    PlayerToggles[p] = nil
end)

CombatTab:Button({
    Title = "🔄 Refrescar Lista de Jugadores",
    Desc = "Vuelve a escanear el servidor por jugadores nuevos",
    Callback = function()
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                AddPlayerToggle(p)
            end
        end
        WindUI:Notify({ Title = "Lista Actualizada", Content = "Jugadores escaneados", Duration = 3, Icon = "check" })
    end
})

-- ==========================================
-- 3. VISUAL
-- ==========================================
local VisualTab = Window:Tab({ Title = "Visual", Icon = "eye" })

VisualTab:Section({ Title = "ESP - Ver Enemigos" })

VisualTab:Toggle({
    Title = "Ver Enemigos",
    Desc = "Resalta a los enemigos con una caja dorada",
    Value = false,
    Callback = function(s) getgenv().MortyState.ESP_Enemies = s end
})

VisualTab:Toggle({
    Title = "Ver Nombre",
    Desc = "Muestra el nombre del jugador arriba de la cabeza",
    Value = false,
    Callback = function(s) getgenv().MortyState.ESP_Names = s end
})

VisualTab:Toggle({
    Title = "Ver Arma",
    Desc = "Muestra el arma que lleva y su rareza (color)",
    Value = false,
    Callback = function(s) getgenv().MortyState.ESP_Weapons = s end
})

VisualTab:Section({ Title = "Leyenda de Rarezas" })
VisualTab:Paragraph({
    Title = "🎨 Colores de Rareza",
    Desc = "🔴 Omega (M249, Anaconda, AWP)\n🟡 Legendaria (AK-47, RPG, Remington, M16, MP5, AUG, Pumpkin Launcher, Crossbow)\n🟣 Épica (Draco, Skorpion, M24, Double Barrel, Firework Launcher)\n🔵 Rara (Glock, P226, Hunting Rifle, Uzi, Sawnoff)"
})

-- ==========================================
-- LOOPS Y MECANISMOS
-- ==========================================
task.spawn(function()
    task.wait(1)

    -- ==========================================
    -- 🎯 BOTÓN FLOTANTE
    -- ==========================================
    local FloatGui = Instance.new("ScreenGui")
    FloatGui.Name = "DesconocidoFloatAimbotGui"
    FloatGui.ResetOnSpawn = false
    FloatGui.Enabled = false
    pcall(function() FloatGui.Parent = CoreGui end)
    if not FloatGui.Parent then FloatGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

    local FloatBtn = Instance.new("TextButton", FloatGui)
    FloatBtn.Size = UDim2.new(0, 130, 0, 40)
    FloatBtn.Position = UDim2.new(0, 20, 0.5, 0)
    FloatBtn.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
    FloatBtn.Text = "Aimbot: OFF"
    FloatBtn.TextColor3 = Color3.fromRGB(30, 30, 30)
    FloatBtn.TextSize = 15
    FloatBtn.Font = Enum.Font.GothamBold
    FloatBtn.BorderSizePixel = 0
    FloatBtn.Active = true
    FloatBtn.Draggable = true

    local FloatCorner = Instance.new("UICorner", FloatBtn)
    FloatCorner.CornerRadius = UDim.new(0, 8)

    local FloatStroke = Instance.new("UIStroke", FloatBtn)
    FloatStroke.Color = ElectricBlue
    FloatStroke.Thickness = 2

    local function updateFloatBtn()
        if getgenv().MortyState.LegitAimbot then
            FloatBtn.Text = "Aimbot: ON"
            FloatBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 80)
            FloatBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            FloatStroke.Color = Color3.fromRGB(0, 255, 120)
        else
            FloatBtn.Text = "Aimbot: OFF"
            FloatBtn.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
            FloatBtn.TextColor3 = Color3.fromRGB(30, 30, 30)
            FloatStroke.Color = ElectricBlue
        end
    end

    FloatBtn.MouseButton1Click:Connect(function()
        getgenv().MortyState.LegitAimbot = not getgenv().MortyState.LegitAimbot
        updateFloatBtn()
    end)

    updateFloatBtn()

    -- ==========================================
    -- 🖼️ ESP GUI
    -- ==========================================
    local ESP_GUI = Instance.new("ScreenGui")
    ESP_GUI.Name = "DesconocidoESP_Gui"
    ESP_GUI.ResetOnSpawn = false
    ESP_GUI.IgnoreGuiInset = true
    pcall(function() ESP_GUI.Parent = CoreGui end)
    if not ESP_GUI.Parent then ESP_GUI.Parent = LocalPlayer:WaitForChild("PlayerGui") end

    local ESP_Cache = {}

    local function DestroyESPFor(player)
        local c = ESP_Cache[player]
        if c then
            for _, obj in pairs(c) do
                if obj and obj.Destroy then obj:Destroy() end
            end
            ESP_Cache[player] = nil
        end
    end

    local function CreateESPFor(player)
        if ESP_Cache[player] then return ESP_Cache[player] end

        local c = {}

        local box = Instance.new("Frame")
        box.Name = "ESP_Box_" .. player.Name
        box.BackgroundTransparency = 1
        box.BorderSizePixel = 0
        box.Visible = false
        box.Parent = ESP_GUI

        local stroke = Instance.new("UIStroke", box)
        stroke.Color = Color3.fromRGB(255, 215, 0)
        stroke.Thickness = 1.5
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

        c.box = box

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Name = "ESP_Name_" .. player.Name
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameLabel.TextStrokeTransparency = 0
        nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        nameLabel.TextSize = 13
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.Text = player.Name
        nameLabel.Size = UDim2.new(0, 120, 0, 16)
        nameLabel.Visible = false
        nameLabel.Parent = ESP_GUI

        c.nameLabel = nameLabel

        local weaponLabel = Instance.new("TextLabel")
        weaponLabel.Name = "ESP_Weapon_" .. player.Name
        weaponLabel.BackgroundTransparency = 1
        weaponLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        weaponLabel.TextStrokeTransparency = 0
        weaponLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        weaponLabel.TextSize = 12
        weaponLabel.Font = Enum.Font.GothamBold
        weaponLabel.Text = ""
        weaponLabel.Size = UDim2.new(0, 140, 0, 14)
        weaponLabel.Visible = false
        weaponLabel.Parent = ESP_GUI

        c.weaponLabel = weaponLabel

        ESP_Cache[player] = c
        return c
    end

    -- ==========================================
    -- 🔁 LOOP PRINCIPAL
    -- ==========================================
    RunService.RenderStepped:Connect(function()
        pcall(function()
            FloatGui.Enabled = getgenv().MortyState.FloatButton
            updateFloatBtn()

            -- AIMBOT
            if getgenv().MortyState.LegitAimbot then
                local closest = nil
                local shortestDist = 130
                local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                local protected = getgenv().MortyState.ProtectedPlayers or {}

                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer
                       and not protected[p]
                       and p.Character
                       and p.Character:FindFirstChild("HumanoidRootPart") then

                        local hum = p.Character:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            local targetPart = p.Character:FindFirstChild("Head") or p.Character.HumanoidRootPart
                            local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
                            if onScreen then
                                local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
                                if dist < shortestDist then
                                    shortestDist = dist
                                    closest = targetPart
                                end
                            end
                        end
                    end
                end

                if closest then
                    local camPos = Camera.CFrame.Position
                    local targetCF = CFrame.new(camPos, closest.Position)
                    Camera.CFrame = Camera.CFrame:Lerp(targetCF, 1 / math.clamp(getgenv().MortyState.AimbotSmooth, 1, 20))
                end
            end

            -- NO RECOIL
            if getgenv().MortyState.NoRecoil then
                local char = LocalPlayer.Character
                if char then
                    local tool = char:FindFirstChildOfClass("Tool")
                    if tool then
                        for _, v in ipairs(tool:GetDescendants()) do
                            if v:IsA("NumberValue") and (v.Name:lower():find("recoil") or v.Name:lower():find("spread")) then
                                v.Value = 0
                            end
                        end
                    end
                end
            end

            -- ESP
            local espActive = getgenv().MortyState.ESP_Enemies
                          or getgenv().MortyState.ESP_Names
                          or getgenv().MortyState.ESP_Weapons

            for plr in pairs(ESP_Cache) do
                if not plr or not plr.Parent then
                    DestroyESPFor(plr)
                end
            end

            if not espActive then
                for plr, c in pairs(ESP_Cache) do
                    if c.box then c.box.Visible = false end
                    if c.nameLabel then c.nameLabel.Visible = false end
                    if c.weaponLabel then c.weaponLabel.Visible = false end
                end
                return
            end

            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local char = p.Character
                    local hrp  = char:FindFirstChild("HumanoidRootPart")
                    local head = char:FindFirstChild("Head")
                    local hum  = char:FindFirstChildOfClass("Humanoid")

                    if hrp and head and hum and hum.Health > 0 then
                        local c = ESP_Cache[p] or CreateESPFor(p)

                        local headPos, onHead = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.8, 0))
                        local footPos, onFoot = Camera:WorldToViewportPoint(char:GetPivot().Position - Vector3.new(0, 2.5, 0))

                        if onHead and onFoot then
                            if getgenv().MortyState.ESP_Enemies then
                                local topY    = math.min(headPos.Y, footPos.Y)
                                local bottomY = math.max(headPos.Y, footPos.Y)
                                local height  = bottomY - topY
                                local width   = height * 0.55
                                local posX    = headPos.X - (width / 2)

                                c.box.Visible  = true
                                c.box.Position = UDim2.new(0, posX, 0, topY)
                                c.box.Size     = UDim2.new(0, width, 0, height)
                            else
                                c.box.Visible = false
                            end

                            if getgenv().MortyState.ESP_Names then
                                c.nameLabel.Visible    = true
                                c.nameLabel.Text       = p.DisplayName
                                c.nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                                c.nameLab
