-- [[ DESCONOCIDO HUB - PRO EDITION ]]
-- Creador: OWER CESAR

local CoreGui          = game:GetService("CoreGui")
local Players          = game:GetService("Players")
local LocalPlayer      = Players.LocalPlayer
local Workspace        = game:GetService("Workspace")
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local function GetParentGui()
    local g = Instance.new("ScreenGui")
    g.ResetOnSpawn = false
    g.IgnoreGuiInset = true
    pcall(function() g.Parent = CoreGui end)
    if not g.Parent then
        g.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
    return g
end

-- ==========================================
-- ⏳ PANTALLA DE CARGA
-- ==========================================
local function CrearLoading()
    local LoadGui = GetParentGui()
    LoadGui.Name = "DesconocidoLoading"

    local Fondo = Instance.new("Frame", LoadGui)
    Fondo.Size = UDim2.new(1, 0, 1, 0)
    Fondo.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
    Fondo.BorderSizePixel = 0

    local grad = Instance.new("UIGradient", Fondo)
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 10, 18)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(40, 10, 80)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 10, 18)),
    })
    grad.Rotation = 45

    local TitleContainer = Instance.new("Frame", Fondo)
    TitleContainer.Size = UDim2.new(1, 0, 0, 120)
    TitleContainer.Position = UDim2.new(0, 0, 0.5, -100)
    TitleContainer.BackgroundTransparency = 1

    for i = 1, 6 do
        local shadow = Instance.new("TextLabel", TitleContainer)
        shadow.Size = UDim2.new(1, 0, 1, 0)
        shadow.Position = UDim2.new(0, i * 3, 0, i * 3)
        shadow.BackgroundTransparency = 1
        shadow.Text = "DESCONOCIDO HUB"
        shadow.TextColor3 = Color3.fromRGB(70, 20, 150)
        shadow.TextTransparency = 0.3
        shadow.TextScaled = true
        shadow.Font = Enum.Font.GothamBlack
        shadow.ZIndex = 1
    end

    local mainTitle = Instance.new("TextLabel", TitleContainer)
    mainTitle.Size = UDim2.new(1, 0, 1, 0)
    mainTitle.BackgroundTransparency = 1
    mainTitle.Text = "DESCONOCIDO HUB"
    mainTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    mainTitle.TextScaled = true
    mainTitle.Font = Enum.Font.GothamBlack
    mainTitle.ZIndex = 2

    local titleGrad = Instance.new("UIGradient", mainTitle)
    titleGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 100, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 200, 255)),
    })
    titleGrad.Rotation = 90

    local titleStroke = Instance.new("UIStroke", mainTitle)
    titleStroke.Color = Color3.fromRGB(120, 40, 255)
    titleStroke.Thickness = 3

    task.spawn(function()
        while TitleContainer.Parent do
            task.wait(0.05)
            titleGrad.Rotation = (titleGrad.Rotation + 3) % 360
        end
    end)

    local BarraFondo = Instance.new("Frame", Fondo)
    BarraFondo.Size = UDim2.new(0, 300, 0, 16)
    BarraFondo.Position = UDim2.new(0.5, -150, 0.5, 70)
    BarraFondo.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    BarraFondo.BorderSizePixel = 0
    Instance.new("UICorner", BarraFondo).CornerRadius = UDim.new(1, 0)

    local Barra = Instance.new("Frame", BarraFondo)
    Barra.Size = UDim2.new(0, 0, 1, 0)
    Barra.BackgroundColor3 = Color3.fromRGB(130, 50, 255)
    Barra.BorderSizePixel = 0
    Instance.new("UICorner", Barra).CornerRadius = UDim.new(1, 0)

    local Texto = Instance.new("TextLabel", Fondo)
    Texto.Size = UDim2.new(1, 0, 0, 30)
    Texto.Position = UDim2.new(0, 0, 0.5, 95)
    Texto.BackgroundTransparency = 1
    Texto.Text = "Cargando..."
    Texto.TextColor3 = Color3.fromRGB(200, 200, 220)
    Texto.TextSize = 16
    Texto.Font = Enum.Font.GothamBold

    local Porcentaje = Instance.new("TextLabel", Fondo)
    Porcentaje.Size = UDim2.new(1, 0, 0, 30)
    Porcentaje.Position = UDim2.new(0, 0, 0.5, 40)
    Porcentaje.BackgroundTransparency = 1
    Porcentaje.Text = "0%"
    Porcentaje.TextColor3 = Color3.fromRGB(255, 255, 255)
    Porcentaje.TextSize = 18
    Porcentaje.Font = Enum.Font.GothamBold

    task.spawn(function()
        for i = 1, 100 do
            task.wait(0.02)
            Barra.Size = UDim2.new(i / 100, 0, 1, 0)
            Porcentaje.Text = i .. "%"
        end
        task.wait(0.4)
        LoadGui:Destroy()
    end)
end

CrearLoading()

-- ==========================================
-- 🔵 CARGAR WINDUI
-- ==========================================
local Success, WindUI = pcall(function()
    return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/download/1.6.66/main.lua"))()
end)

if not Success or not WindUI then
    warn("Fallo al cargar WindUI.")
    return
end

if not game:IsLoaded() then game.Loaded:Wait() end
task.wait(1.5)

local Camera = Workspace.CurrentCamera

-- ==========================================
-- ESTADO
-- ==========================================
getgenv().MortyState = {
    LegitAimbot      = false,
    AimbotSmooth     = 5,
    NoRecoil         = false,
    FloatButton      = false,
    ESP_Enemies      = false,
    ESP_Names        = false,
    ESP_Weapons      = false,
    ProtectedPlayers = {},
    FOV              = 130,
    ShowFOV          = false,
}

local ElectricBlue = Color3.fromRGB(0, 160, 255)

-- ==========================================
-- RAREZAS
-- ==========================================
local WeaponRarity = {
    ["M249"]              = { color = Color3.fromRGB(255, 40, 40),  name = "Omega" },
    ["Anaconda"]          = { color = Color3.fromRGB(255, 40, 40),  name = "Omega" },
    ["AWP"]               = { color = Color3.fromRGB(255, 40, 40),  name = "Omega" },
    ["AK-47"]             = { color = Color3.fromRGB(255, 200, 0),  name = "Legendaria" },
    ["RPG"]               = { color = Color3.fromRGB(255, 200, 0),  name = "Legendaria" },
    ["Remington"]         = { color = Color3.fromRGB(255, 200, 0),  name = "Legendaria" },
    ["M16"]               = { color = Color3.fromRGB(255, 200, 0),  name = "Legendaria" },
    ["MP5"]               = { color = Color3.fromRGB(255, 200, 0),  name = "Legendaria" },
    ["AUG"]               = { color = Color3.fromRGB(255, 200, 0),  name = "Legendaria" },
    ["Pumpkin Launcher"]  = { color = Color3.fromRGB(255, 200, 0),  name = "Legendaria" },
    ["Crossbow"]          = { color = Color3.fromRGB(255, 200, 0),  name = "Legendaria" },
    ["Draco"]             = { color = Color3.fromRGB(160, 60, 255), name = "Épica" },
    ["Skorpion"]          = { color = Color3.fromRGB(160, 60, 255), name = "Épica" },
    ["M24"]               = { color = Color3.fromRGB(160, 60, 255), name = "Épica" },
    ["Double Barrel"]     = { color = Color3.fromRGB(160, 60, 255), name = "Épica" },
    ["Firework Launcher"] = { color = Color3.fromRGB(160, 60, 255), name = "Épica" },
    ["Glock"]             = { color = Color3.fromRGB(60, 140, 255), name = "Rara" },
    ["P226"]              = { color = Color3.fromRGB(60, 140, 255), name = "Rara" },
    ["Hunting Rifle"]     = { color = Color3.fromRGB(60, 140, 255), name = "Rara" },
    ["Uzi"]               = { color = Color3.fromRGB(60, 140, 255), name = "Rara" },
    ["Sawnoff"]           = { color = Color3.fromRGB(60, 140, 255), name = "Rara" },
}

local function GetWeaponInfo(toolName)
    if not toolName then return nil end
    if WeaponRarity[toolName] then return WeaponRarity[toolName] end
    local lower = toolName:lower()
    for k, v in pairs(WeaponRarity) do
        if lower:find(k:lower(), 1, true) then return v end
    end
    return { color = Color3.fromRGB(180, 180, 180), name = "Común" }
end

-- ==========================================
-- VENTANA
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
        Title = "DESCONOCIDO HUB",
        CornerRadius = UDim.new(1),
        Scale = 0.85
    },
    Topbar = { Height = 44, ButtonsType = "Default" }
})

pcall(function() WindUI:SetTheme("Light") end)

-- ==========================================
-- FONDO BLANCO (solo en la UI de WindUI)
-- ==========================================
task.spawn(function()
    task.wait(2)
    pcall(function()
        local function AplicarBlanco(parentGui)
            if not parentGui:IsA("ScreenGui") then return end
            for _, obj in ipairs(parentGui:GetDescendants()) do
                if obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
                    if obj.BackgroundTransparency < 0.9 then
                        obj.BackgroundColor3 = Color3.fromRGB(250, 250, 255)
                    end
                elseif obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                    obj.TextColor3 = Color3.fromRGB(25, 25, 45)
                elseif obj:IsA("UIStroke") then
                    obj.Color = Color3.fromRGB(180, 180, 210)
                end
            end
        end
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if pg then
            for _, g in ipairs(pg:GetChildren()) do
                if g:IsA("ScreenGui") and g.Name:find("Wind") then
                    AplicarBlanco(g)
                end
            end
        end
    end)
end)

-- ==========================================
-- FOV RGB
-- ==========================================
local FOVGui = GetParentGui()
FOVGui.Name = "DesconocidoFOVGui"

local fovCircle = nil
pcall(function()
    if Drawing then
        fovCircle = Drawing.new("Circle")
        fovCircle.Visible = false
        fovCircle.Thickness = 2
        fovCircle.NumSides = 60
        fovCircle.Transparency = 1
        fovCircle.Color = Color3.fromRGB(255, 0, 0)
    end
end)

-- ==========================================
-- PESTAÑAS
-- ==========================================
local InfoTab = Window:Tab({ Title = "Información", Icon = "info" })
InfoTab:Paragraph({
    Title = "✨ ¡Bienvenido a DESCONOCIDO HUB! ✨",
    Desc = "Hecho con cariño por OWER CESAR. Disfruta del Aimbot, No Recoil, Visual ESP y Protección de Amigos."
})
InfoTab:Section({ Title = "📱 Síguenos en TikTok" })
InfoTab:Paragraph({
    Title = "🎵 TikTok Oficial",
    Desc = "• @owercesar_z17\n• @espatula_1\n\n¡Dale follow y comparte el script!"
})
InfoTab:Section({ Title = "👑 Créditos" })
InfoTab:Paragraph({ Title = "Creador", Desc = "OWER CESAR" })

local CombatTab = Window:Tab({ Title = "Combat", Icon = "target" })
CombatTab:Section({ Title = "Aimbot Legit & No Recoil" })
CombatTab:Toggle({ Title = "Activar Aimbot Legit", Value = false,
    Callback = function(s) getgenv().MortyState.LegitAimbot = s end })
CombatTab:Slider({ Title = "Suavizado de Aimbot (Smooth)",
    Value = { Min = 1, Max = 15, Default = 5 },
    Callback = function(v) getgenv().MortyState.AimbotSmooth = v end })
CombatTab:Toggle({ Title = "Activar No Recoil (Sin Retroceso)", Value = false,
    Callback = function(s) getgenv().MortyState.NoRecoil = s end })

CombatTab:Section({ Title = "🎯 FOV (Círculo de Aimbot RGB)" })
CombatTab:Slider({
    Title = "Tamaño del FOV",
    Value = { Min = 50, Max = 500, Default = 130 },
    Callback = function(v)
        getgenv().MortyState.FOV = v
        if fovCircle then fovCircle.Radius = v / 2 end
    end
})
CombatTab:Toggle({
    Title = "Mostrar Círculo FOV RGB",
    Desc = "Muestra el círculo de colores del FOV en pantalla",
    Value = false,
    Callback = function(s)
        getgenv().MortyState.ShowFOV = s
        if fovCircle then fovCircle.Visible = s end
    end
})

CombatTab:Section({ Title = "Botón Flotante" })
CombatTab:Toggle({ Title = "Mostrar Botón Flotante de Aimbot",
    Desc = "Muestra un botón aparte para activar/apagar el Aimbot",
    Value = false,
    Callback = function(s) getgenv().MortyState.FloatButton = s end })

CombatTab:Section({ Title = "🛡️ Proteger Amigos (No Aimbot)" })

local PlayerToggles = {}
local function ToggleProtection(player, state)
    if state then getgenv().MortyState.ProtectedPlayers[player] = true
    else getgenv().MortyState.ProtectedPlayers[player] = nil end
end
local function AddPlayerToggle(player)
    if PlayerToggles[player] or player == LocalPlayer then return end
    PlayerToggles[player] = CombatTab:Toggle({
        Title = "🛡️ " .. player.DisplayName .. " (@" .. player.Name .. ")",
        Value = false,
        Callback = function(state) ToggleProtection(player, state) end
    })
end
for _, p in ipairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then AddPlayerToggle(p) end
end
Players.PlayerAdded:Connect(function(p)
    if p ~= LocalPlayer then AddPlayerToggle(p) end
end)
Players.PlayerRemoving:Connect(function(p)
    getgenv().MortyState.ProtectedPlayers[p] = nil
    PlayerToggles[p] = nil
end)
CombatTab:Button({
    Title = "🔄 Refrescar Lista de Jugadores",
    Callback = function()
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then AddPlayerToggle(p) end
        end
        WindUI:Notify({ Title = "Lista Actualizada", Content = "Jugadores escaneados",
            Duration = 3, Icon = "check" })
    end
})

local VisualTab = Window:Tab({ Title = "Visual", Icon = "eye" })
VisualTab:Section({ Title = "ESP - Ver Enemigos" })
VisualTab:Toggle({ Title = "Ver Enemigos", Value = false,
    Callback = function(s) getgenv().MortyState.ESP_Enemies = s end })
VisualTab:Toggle({ Title = "Ver Nombre", Value = false,
    Callback = function(s) getgenv().MortyState.ESP_Names = s end })
VisualTab:Toggle({ Title = "Ver Arma", Value = false,
    Callback = function(s) getgenv().MortyState.ESP_Weapons = s end })
VisualTab:Section({ Title = "Leyenda de Rarezas" })
VisualTab:Paragraph({
    Title = "🎨 Colores de Rareza",
    Desc = "🔴 Omega\n🟡 Legendaria\n🟣 Épica\n🔵 Rara"
})-- ==========================================
-- LOOP PRINCIPAL
-- ==========================================
task.spawn(function()
    task.wait(1)

    -- Botón flotante
    local FloatGui = GetParentGui()
    FloatGui.Name = "DesconocidoFloatGui"
    FloatGui.Enabled = false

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
    Instance.new("UICorner", FloatBtn).CornerRadius = UDim.new(0, 8)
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

    -- ESP GUI
    local ESP_GUI = GetParentGui()
    ESP_GUI.Name = "DesconocidoESP_Gui"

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
        box.BackgroundTransparency = 1
        box.Visible = false
        box.Parent = ESP_GUI
        local stroke = Instance.new("UIStroke", box)
        stroke.Color = Color3.fromRGB(255, 215, 0)
        stroke.Thickness = 1.5
        c.box = box
        local nameLabel = Instance.new("TextLabel")
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameLabel.TextStrokeTransparency = 0
        nameLabel.TextSize = 13
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.Size = UDim2.new(0, 120, 0, 16)
        nameLabel.Visible = false
        nameLabel.Parent = ESP_GUI
        c.nameLabel = nameLabel
        local weaponLabel = Instance.new("TextLabel")
        weaponLabel.BackgroundTransparency = 1
        weaponLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        weaponLabel.TextStrokeTransparency = 0
        weaponLabel.TextSize = 12
        weaponLabel.Font = Enum.Font.GothamBold
        weaponLabel.Size = UDim2.new(0, 140, 0, 14)
        weaponLabel.Visible = false
        weaponLabel.Parent = ESP_GUI
        c.weaponLabel = weaponLabel
        ESP_Cache[player] = c
        return c
    end

    -- Loop RenderStepped
    RunService.RenderStepped:Connect(function()
        pcall(function()
            FloatGui.Enabled = getgenv().MortyState.FloatButton
            updateFloatBtn()

            -- FOV RGB
            if fovCircle then
                fovCircle.Visible = getgenv().MortyState.ShowFOV
                if fovCircle.Visible then
                    fovCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                    fovCircle.Radius = getgenv().MortyState.FOV / 2
                    fovCircle.Color = Color3.fromHSV((tick() % 5) / 5, 1, 1)
                end
            end

            -- AIMBOT
            if getgenv().MortyState.LegitAimbot then
                local closest, shortestDist = nil, getgenv().MortyState.FOV
                local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                local protected = getgenv().MortyState.ProtectedPlayers or {}
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and not protected[p] and p.Character then
                        local hum = p.Character:FindFirstChildOfClass("Humanoid")
                        local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                        if hum and hum.Health > 0 and hrp then
                            local targetPart = p.Character:FindFirstChild("Head") or hrp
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
                    local smooth = math.clamp(getgenv().MortyState.AimbotSmooth, 1, 15)
                    local targetPos = closest.Position
                    local currentCF = Camera.CFrame
                    local desiredCF = CFrame.new(currentCF.Position, targetPos)
                    Camera.CFrame = currentCF:Lerp(desiredCF, 1 / (smooth * 2))
                end
            end

            -- ESP
            for _, p in ipairs(Players:GetPlayers()) do
                if p == LocalPlayer or not p.Character then
                    DestroyESPFor(p)
                else
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if hum and hum.Health > 0 and hrp then
                        local esp = CreateESPFor(p)
                        local headPos = (p.Character:FindFirstChild("Head") or hrp).Position
                        local bottomPos = hrp.Position - Vector3.new(0, 3, 0)
                        local topScreen, topOn = Camera:WorldToViewportPoint(headPos)
                        local bottomScreen, bottomOn = Camera:WorldToViewportPoint(bottomPos)
                        if topOn and bottomOn then
                            local height = math.abs(bottomScreen.Y - topScreen.Y)
                            local width = height * 0.6
                            esp.box.Visible = getgenv().MortyState.ESP_Enemies
                            esp.box.Position = UDim2.new(0, topScreen.X - width / 2, 0, topScreen.Y)
                            esp.box.Size = UDim2.new(0, width, 0, height)

                            if esp.nameLabel then
                                esp.nameLabel.Visible = getgenv().MortyState.ESP_Names
                                esp.nameLabel.Text = p.DisplayName
                                esp.nameLabel.Position = UDim2.new(0, topScreen.X - 60, 0, topScreen.Y - 18)
                            end

                            if esp.weaponLabel then
                                esp.weaponLabel.Visible = false
                                if getgenv().MortyState.ESP_Weapons then
                                    local tool = p.Character:FindFirstChildOfClass("Tool")
                                    if tool then
                                        local info = GetWeaponInfo(tool.Name)
                                        if info then
                                            esp.weaponLabel.Visible = true
                                            esp.weaponLabel.Text = info.name
                                            esp.weaponLabel.TextColor3 = info.color
                                            esp.weaponLabel.Position = UDim2.new(0, bottomScreen.X - 70, 0, bottomScreen.Y + 2)
                                        end
                                    end
                                end
                            end
                        else
                            esp.box.Visible = false
                            esp.nameLabel.Visible = false
                            esp.weaponLabel.Visible = false
                        end
                    else
                        DestroyESPFor(p)
                    end
                end
            end
        end)
    end)
end)
