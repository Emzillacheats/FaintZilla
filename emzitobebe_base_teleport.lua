-- Script: Teleportación a la base de Emzitobebe
-- Plataforma: Roblox
-- Ejecutores compatibles: Delta, KRNL, Synapse, etc.

loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source"))()

local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- Configuración con tu nombre de Roblox
local MY_USERNAME = "Emzitobebe" -- Nombre exacto como lo escribiste

local teleportEnabled = false

-- Función para encontrar TU base por nombre de usuario
local function findMyBase()
    for _, obj in ipairs(workspace:GetDescendants()) do
        -- Buscar objetos que tengan tu nombre
        if obj:IsA("Part") or obj:IsA("Model") then
            if obj.Name == MY_USERNAME or obj:FindFirstChild("Owner") then
                -- Verificar si el propietario eres tú
                if obj:FindFirstChild("Owner") and obj.Owner.Value == localPlayer then
                    return obj
                end
                -- Verificar si el nombre coincide contigo
                if obj.Name == MY_USERNAME then
                    return obj
                end
            end
        end
    end
    
    -- Buscar por textos o placas con tu nombre
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("BillboardGui") then
            if obj.Text:find(MY_USERNAME) then
                return obj.Parent -- Devolver el padre (usually la base)
            end
        end
    end
    
    return nil
end

-- Función para teleportar DENTRO de tu base
local function teleportToMyBase()
    if not teleportEnabled then return end
    
    local myBase = findMyBase()
    
    if myBase then
        local basePosition = myBase.Position
        local baseSize = myBase.Size
        
        -- Calcular posición CENTRAL dentro de la base
        local insidePosition = basePosition + Vector3.new(
            0, -- X: central
            baseSize.Y/2 + 3, -- Y: mitad de altura + offset para no caer
            0  -- Z: central
        )
        
        -- Teleportar directamente dentro
        humanoidRootPart.CFrame = CFrame.new(insidePosition)
        Rayfield:Notify("✅ Teleportado a TU base", "Posición: " .. tostring(insidePosition))
    else
        Rayfield:Notify("❌ Base no encontrada", "No se encontró base para: " .. MY_USERNAME)
    end
end

-- Detectar cuando se agarra el Brainrot
local function onBrainrotCollected()
    if teleportEnabled then
        teleportToMyBase()
    end
end

-- Monitorear mochila para Brainrot
character.ChildAdded:Connect(function(child)
    if child:IsA("Tool") and child.Name:lower():find("brainrot") then
        onBrainrotCollected()
    end
end)

-- Crear GUI
local Window = Rayfield:CreateWindow({
    Name = "🧠 Teleport a MI Base - " .. MY_USERNAME,
    LoadingTitle = "Cargando...",
    LoadingSubtitle = "Base específica para " .. MY_USERNAME,
    ConfigurationSaving = { Enabled = false },
})

-- Toggle principal
Window:CreateToggle({
    Name = "Auto-Teleport al agarrar Brainrot",
    CurrentValue = teleportEnabled,
    Callback = function(value)
        teleportEnabled = value
        if value then
            Rayfield:Notify("🔊 Activado", "Te teleportarás al agarrar Brainrot")
        else
            Rayfield:Notify("🔇 Desactivado", "Teleportación desactivada")
        end
    end,
})

-- Botón de teleport manual
Window:CreateButton({
    Name = "Teleportar a MI Base ahora",
    Callback = function()
        teleportToMyBase()
    end,
})

-- Botón para debug
Window:CreateButton({
    Name = "🔍 Buscar mi base",
    Callback = function()
        local base = findMyBase()
        if base then
            Rayfield:Notify("✅ Base encontrada", "Nombre: " .. base.Name .. "\nPosición: " .. tostring(base.Position))
        else
            Rayfield:Notify("❌ Base NO encontrada", "Verifica que " .. MY_USERNAME .. " sea correcto")
        end
    end,
})

-- Input para cambiar usuario (por si cambias de cuenta)
Window:CreateInput({
    Name = "Tu nombre de Roblox",
    PlaceholderText = "Ej: Emzitobebe",
    RemoveTextAfterFocusLost = false,
    Callback = function(text)
        if text ~= "" then
            MY_USERNAME = text
            Rayfield:Notify("✅ Usuario actualizado", "Ahora buscando base de: " .. MY_USERNAME)
        end
    end,
})
