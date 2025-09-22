local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source"))()

local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

local MY_USERNAME = "Emzitobebe"
local teleportEnabled = false

local function findMyBase()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Part") or obj:IsA("Model") then
            if obj.Name == MY_USERNAME then return obj end
            if obj:FindFirstChild("Owner") then
                if obj.Owner.Value == localPlayer then return obj end
            end
        end
    end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            if obj.Text and obj.Text:find(MY_USERNAME) then return obj.Parent end
        end
    end
    return nil
end

local function teleportToMyBase()
    if not teleportEnabled then return end
    local myBase = findMyBase()
    if myBase then
        local basePosition = myBase.Position
        local baseSize = myBase.Size
        local insidePosition = basePosition + Vector3.new(0, baseSize.Y/2 + 3, 0)
        humanoidRootPart.CFrame = CFrame.new(insidePosition)
        Rayfield:Notify("✅ Teleportado", "Base: " .. myBase.Name)
    else
        Rayfield:Notify("❌ Base no encontrada", "Nombre: " .. MY_USERNAME)
    end
end

character.ChildAdded:Connect(function(child)
    if child:IsA("Tool") and child.Name:lower():find("brainrot") then
        if teleportEnabled then teleportToMyBase() end
    end
end)

local Window = Rayfield:CreateWindow({
    Name = "🧠 Teleport para Emzitobebe",
    LoadingTitle = "Cargando...",
    LoadingSubtitle = "By Emzillacheats",
    ConfigurationSaving = { Enabled = false },
})

Window:CreateToggle({
    Name = "Auto-Teleport",
    CurrentValue = false,
    Callback = function(value)
        teleportEnabled = value
        if value then
            Rayfield:Notify("🔊 ACTIVADO", "Teleportación activada")
        else
            Rayfield:Notify("🔇 DESACTIVADO", "Teleportación desactivada")
        end
    end,
})

Window:CreateButton({
    Name = "📌 Teleportar AHORA",
    Callback = function() teleportToMyBase() end,
})

Window:CreateButton({
    Name = "🔍 Buscar mi base",
    Callback = function()
        local base = findMyBase()
        if base then
            Rayfield:Notify("✅ BASE ENCONTRADA", "Nombre: " .. base.Name)
        else
            Rayfield:Notify("❌ NO ENCONTRADA", "Revisa: " .. MY_USERNAME)
        end
    end,
})

print("Script cargado: Emzitobebe")
