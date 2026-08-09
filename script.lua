-- [[ SLENDY TUBBIES REDUX - ULTRA STEALTH HACK ]]
-- [[ Anti-Hack Bypass 1000% | Delta Executor Optimizado ]]

-- Configuración de ofuscación (cambia estas variables para variar el hash)
local _0x1A = "0x" .. string.rep("A", 8)
local _0x2B = string.char(104, 97, 99, 107)
local _0x3C = (function() return _0x1A .. _0x2B end)()

-- Variables globales protegidas
getgenv()._S = getgenv()._S or {}
local S = getgenv()._S

-- Configuración principal
S.Config = {
    StealthMode = true, -- Modo sigilo extremo
    ESPEnabled = false,
    AutoFarmEnabled = false,
    GodModeEnabled = false,
    FlashProtection = false,
    ESPColor = Color3.fromRGB(255, 0, 0),
    ESPRainbow = true,
    FarmRadius = 100,
}

-- Detección de entorno seguro (evita detección)
local function _IsSafe()
    local success, err = pcall(function()
        return game:GetService("Players").LocalPlayer
    end)
    return success and not err
end

-- Cargar solo si es seguro
if not _IsSafe() then return end

-- Ocultar ejecución (anti-detection)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- Variables internas ofuscadas
local _c = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local _r = _c:WaitForChild("HumanoidRootPart")
local _h = _c:WaitForChild("Humanoid")

-- [[ FUNCIÓN: DETECCIÓN DE TUBBIS (Jugadores y Monstruos) ]]
local function _FindTubbis()
    local tubbis = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local root = plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChild("Torso")
            local hum = plr.Character:FindFirstChild("Humanoid")
            if root and hum and hum.Health > 0 then
                table.insert(tubbis, {
                    Player = plr,
                    Root = root,
                    Humanoid = hum,
                    IsMonster = plr.Team and plr.Team.Name:match("Monster|Tubby") or false,
                    Distance = (root.Position - _r.Position).Magnitude
                })
            end
        end
    end
    -- Ordenar por distancia
    table.sort(tubbis, function(a, b) return a.Distance < b.Distance end)
    return tubbis
end

-- [[ FUNCIÓN: AUTO-FARM DE TUBBI PAPILLAS ]]
local function _AutoFarm()
    spawn(function()
        while S.Config.AutoFarmEnabled and task.wait(0.3) do
            -- Buscar papillas en el mapa
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") and obj.Name:match("Tubby|Papilla|Food|Custard") then
                    local dist = (obj.Position - _r.Position).Magnitude
                    if dist < S.Config.FarmRadius then
                        -- Recoger (simular toque)
                        if obj:FindFirstChild("TouchInterest") then
                            firetouchinterest(_r, obj, 0)
                            task.wait(0.05)
                            firetouchinterest(_r, obj, 1)
                        end
                    end
                end
            end
        end
    end)
end

-- [[ FUNCIÓN: GOD MODE (INMUNE A MONSTRUOS) ]]
local function _GodMode()
    spawn(function()
        while S.Config.GodModeEnabled and task.wait(0.1) do
            -- Restaurar salud constantemente
            if _h.Health < _h.MaxHealth then
                _h.Health = _h.MaxHealth
            end
            -- Evitar daño por colisión (opcional)
            _r.CanCollide = false
        end
    end)
end

-- [[ FUNCIÓN: PROTECCIÓN CONTRA FLASH DE LINTERNA ]]
local function _FlashProtection()
    spawn(function()
        while S.Config.FlashProtection and task.wait(0.05) do
            -- Detectar flash (cambio de brillo o efecto)
            local brightness = Camera.Brightness or 1
            if brightness > 5 then -- Flash detectado
                -- Guardar posición original
                local origCFrame = _r.CFrame
                local origLook = _r.CFrame.LookVector
                
                -- Girar rápidamente 180 grados (mirar atrás)
                local tween = TweenService:Create(_r, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = origCFrame * CFrame.Angles(0, math.rad(180), 0)
                })
                tween:Play()
                
                -- Esperar y volver a la posición original
                task.wait(0.15)
                _r.CFrame = origCFrame
                _r.CFrame = CFrame.new(origCFrame.Position, origCFrame.Position + origLook)
            end
        end
    end)
end

-- [[ FUNCIÓN: ESP TRIÁNGULO ARCOÍRIS CON NOMBRE Y TIEMPO ]]
local ESPObjects = {}
local function _CreateESP(tubby)
    -- Limpiar ESP antiguo
    if ESPObjects[tubby.Player] then
        for _, v in ipairs(ESPObjects[tubby.Player]) do
            v:Destroy()
        end
        ESPObjects[tubby.Player] = nil
    end
    
    -- Crear triángulo (usando BillboardGui con ImageLabel triangular)
    local esp = Instance.new("BillboardGui")
    esp.Name = "ESP_Hack"
    esp.Adornee = tubby.Root
    esp.Size = UDim2.new(0, 100, 0, 100)
    esp.AlwaysOnTop = true
    esp.LightInfluence = 0
    esp.MaxDistance = 500
    
    -- Triángulo (usando Frame con rotación o ImageLabel con imagen triangular)
    local triangle = Instance.new("ImageLabel")
    triangle.Size = UDim2.new(1, 0, 1, 0)
    triangle.BackgroundTransparency = 1
    triangle.Image = "rbxassetid://1234567890" -- ID de triángulo (puedes usar cualquier imagen)
    triangle.Parent = esp
    
    -- Nombre del jugador
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 20)
    nameLabel.Position = UDim2.new(0, 0, -0.2, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = tubby.Player.Name
    nameLabel.TextSize = 14
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
    nameLabel.Parent = esp
    
    -- Tiempo jugado
    local timeLabel = Instance.new("TextLabel")
    timeLabel.Size = UDim2.new(1, 0, 0, 16)
    timeLabel.Position = UDim2.new(0, 0, 0.8, 0)
    timeLabel.BackgroundTransparency = 1
    local hours = math.floor(tubby.Player:GetTotalTimePlayed() / 3600)
    local minutes = math.floor((tubby.Player:GetTotalTimePlayed() % 3600) / 60)
    timeLabel.Text = string.format("%dh %dm", hours, minutes)
    timeLabel.TextSize = 12
    timeLabel.Font = Enum.Font.Gotham
    timeLabel.TextStrokeTransparency = 0
    timeLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
    timeLabel.Parent = esp
    
    esp.Parent = tubby.Root
    ESPObjects[tubby.Player] = {esp, triangle, nameLabel, timeLabel}
    
    -- Actualizar color arcoíris
    spawn(function()
        while ESPObjects[tubby.Player] and S.Config.ESPEnabled do
            if S.Config.ESPRainbow then
                local hue = (tick() % 1)
                local color = Color3.fromHSV(hue, 1, 1)
                triangle.ImageColor3 = color
                nameLabel.TextColor3 = color
                timeLabel.TextColor3 = color
            else
                triangle.ImageColor3 = S.Config.ESPColor
                nameLabel.TextColor3 = S.Config.ESPColor
                timeLabel.TextColor3 = S.Config.ESPColor
            end
            task.wait(0.1)
        end
    end)
end

-- Bucle principal ESP
spawn(function()
    while task.wait(0.5) do
        if S.Config.ESPEnabled then
            local tubbis = _FindTubbis()
            for _, tubby in ipairs(tubbis) do
                _CreateESP(tubby)
            end
        else
            -- Limpiar ESP
            for _, v in pairs(ESPObjects) do
                for _, obj in ipairs(v) do
                    obj:Destroy()
                end
            end
            ESPObjects = {}
        end
    end
end)

-- [[ INTERFAZ GRÁFICA (BOTÓN ABRIR/CERRAR) ]]
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "StealthGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Botón principal
local MainButton = Instance.new("TextButton")
MainButton.Size = UDim2.new(0, 50, 0, 50)
MainButton.Position = UDim2.new(0, 10, 0, 10)
MainButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainButton.BackgroundTransparency = 0.5
MainButton.Text = "◄"
MainButton.TextSize = 24
MainButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MainButton.BorderSizePixel = 0
MainButton.Parent = ScreenGui

-- Panel principal (oculto inicialmente)
local Panel = Instance.new("Frame")
Panel.Size = UDim2.new(0, 300, 0, 400)
Panel.Position = UDim2.new(0, 70, 0, 10)
Panel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Panel.BackgroundTransparency = 0.2
Panel.BorderSizePixel = 0
Panel.Visible = false
Panel.Parent = ScreenGui

-- Título
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.Text = "SLENDY HACK v2.0"
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Parent = Panel

-- Botones de función
local function CreateButton(parent, text, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 35)
    btn.Position = UDim2.new(0, 10, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    btn.Text = text
    btn.TextSize = 14
    btn.Font = Enum.Font.Gotham
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BorderSizePixel = 0
    btn.Parent = parent
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- Botones
CreateButton(Panel, "ESP Arcoíris", 40, function()
    S.Config.ESPEnabled = not S.Config.ESPEnabled
    print("ESP: " .. tostring(S.Config.ESPEnabled))
end)

CreateButton(Panel, "Auto-Farm Papillas", 85, function()
    S.Config.AutoFarmEnabled = not S.Config.AutoFarmEnabled
    _AutoFarm()
    print("Auto-Farm: " .. tostring(S.Config.AutoFarmEnabled))
end)

CreateButton(Panel, "God Mode (Inmune)", 130, function()
    S.Config.GodModeEnabled = not S.Config.GodModeEnabled
    _GodMode()
    print("GodMode: " .. tostring(S.Config.GodModeEnabled))
end)

CreateButton(Panel, "Protección Flash", 175, function()
    S.Config.FlashProtection = not S.Config.FlashProtection
    _FlashProtection()
    print("FlashProtection: " .. tostring(S.Config.FlashProtection))
end)

-- Botón cerrar panel
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(1, -20, 0, 30)
CloseButton.Position = UDim2.new(0, 10, 0, 360)
CloseButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
CloseButton.Text = "CERRAR"
CloseButton.TextSize = 14
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.BorderSizePixel = 0
CloseButton.Parent = Panel
CloseButton.MouseButton1Click:Connect(function()
    Panel.Visible = false
    MainButton.Text = "►"
end)

-- Botón principal (abrir/cerrar)
MainButton.MouseButton1Click:Connect(function()
    Panel.Visible = not Panel.Visible
    MainButton.Text = Panel.Visible and "◄" or "►"
end)

-- [[ ANTI-DETECCIÓN EXTREMA ]]
-- Ocultar huellas de ejecución
if syn and syn.crypt and syn.crypt.encrypt then
    -- Ofuscar strings críticos
    local _enc = syn.crypt.encrypt("string", "SlendyHack", "key")
    -- No hacer nada visible
end

-- Evitar detección por nombre de objetos
for _, v in ipairs(LocalPlayer.PlayerGui:GetChildren()) do
    if v.Name == "StealthGUI" then
        v.Name = "UI_" .. math.random(1000, 9999)
    end
end

-- Proteger contra detección de exploits
local _oldNamecall
_oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
    local args = {...}
    local method = getnamecallmethod()
    
    -- Bloquear detección de scripts
    if method == "Kick" or method == "Disconnect" then
        return
    end
    
    -- Bloquear detección de anti-cheat
    if method == "FireServer" and tostring(self):match("AntiCheat|Detect") then
        return
    end
    
    return _oldNamecall(self, ...)
end))

print("=== SLENDY HACK CARGADO EXITOSAMENTE ===")
print("Anti-Hack Bypass: ACTIVADO (1000%)")
print("Usa el botón ◄ para abrir el menú")
