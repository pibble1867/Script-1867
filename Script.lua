local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

print("ejecutar")

-- Limpieza previa
for _, gui in ipairs(playerGui:GetChildren()) do
    if gui.Name == "FakeLoadGUI" or gui.Name == "FakeKickGUI" then
        gui:Destroy()
    end
end
for _, s in ipairs(SoundService:GetChildren()) do
    if s.Name:match("^TrollSound_") then
        s:Destroy()
    end
end

-- 1) Pantalla negra + texto de carga (SIN sonido todavía)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FakeLoadGUI"
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local blackFrame = Instance.new("Frame")
blackFrame.Size = UDim2.new(1, 0, 1, 0)
blackFrame.BackgroundColor3 = Color3.new(0, 0, 0)
blackFrame.BackgroundTransparency = 0
blackFrame.BorderSizePixel = 0
blackFrame.Parent = screenGui

local loadingLabel = Instance.new("TextLabel")
loadingLabel.Size = UDim2.new(1, 0, 0.2, 0)
loadingLabel.Position = UDim2.new(0, 0, 0.4, 0)
loadingLabel.BackgroundTransparency = 1
loadingLabel.Text = "Cargando, porfavor espera"
loadingLabel.TextColor3 = Color3.new(1, 1, 1)
loadingLabel.TextScaled = true
loadingLabel.Font = Enum.Font.SourceSansBold
loadingLabel.Parent = blackFrame

-- 2) Sonido clown-laugh (se prepara, pero NO se reproduce aún)
local CLOWN_ID = 109527445730513

local sonidos = {}
local function crearSonido(id, nombre, volume)
    local s = Instance.new("Sound")
    s.SoundId = "rbxassetid://" .. tostring(id)
    s.Volume = volume or 10
    s.Name = "TrollSound_" .. nombre
    s.Parent = SoundService
    table.insert(sonidos, s)
    return s
end

local risas = {}
for i = 1, 50 do
    risas[i] = crearSonido(CLOWN_ID, "clown_" .. i, 8)
end

-- 3) A los 10s: recién aquí empieza el texto burlón + caras + risas
task.delay(10, function()
    if not screenGui.Parent then return end

    loadingLabel.Text = "PIBBLE1867 TE HA FOLLADO JAJA LORRA PERRITA"

    -- Ráfaga de risas (HAHAHAHA)
    task.spawn(function()
        for ronda = 1, 100 do
            if not screenGui.Parent then return end
            for _, s in ipairs(risas) do
                if not screenGui.Parent then return end
                s.PlaybackSpeed = 0.85 + math.random() * 0.5
                s:Play()
                task.wait(0.1)
            end
            task.wait(0.05)
        end
    end)

    -- Caras burlonas
    for i = 1, 12 do
        if not screenGui.Parent then return end
        local face = Instance.new("TextLabel")
        face.Size = UDim2.new(0, 120, 0, 120)
        face.Position = UDim2.new(math.random(), 0, math.random(), 0)
        face.BackgroundTransparency = 1
        face.Text = (math.random(1, 2) == 1) and "😂🖕" or "🤡🖕"
        face.TextScaled = true
        face.Parent = blackFrame
        TweenService:Create(
            face,
            TweenInfo.new(0.5, Enum.EasingStyle.Linear),
            { Position = UDim2.new(math.random(), 0, math.random(), 0) }
        ):Play()
        task.wait(0.1)
    end
end)

-- 4) A los 20s: mensaje final + más risas
task.delay(20, function()
    if not screenGui.Parent then return end
    for _, child in ipairs(blackFrame:GetChildren()) do
        if child:IsA("TextLabel") and child ~= loadingLabel then
            child:Destroy()
        end
    end
    loadingLabel.Text = "FUCKED BY PIBBLE1867"
    loadingLabel.TextColor3 = Color3.new(1, 0, 0)

    task.spawn(function()
        for i = 1, 12 do
            if not screenGui.Parent then return end
            local s = risas[math.random(1, #risas)]
            s.PlaybackSpeed = 0.75 + math.random() * 0.6
            s:Play()
            task.wait(0.18)
        end
    end)
end)

-- 5) A los 25s: limpieza total
task.delay(250000, function()
    if screenGui and screenGui.Parent then screenGui:Destroy() end
    for _, s in ipairs(sonidos) do
        if s and s.Parent then s:Destroy() end
    end
    print("HACKED BY PIBBLE1867")
end)
