local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- Rimuove vecchie versioni se presenti
if game.CoreGui:FindFirstChild("CoordFinder") then
    game.CoreGui.CoordFinder:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CoordFinder"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- Funzione per trascinare la GUI
local function makeDraggable(frame)
    local dragging, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true; dragStart = input.Position; startPos = frame.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    frame.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
end

-- Finestra Principale
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 350, 0, 220)
Main.Position = UDim2.new(0.5, -175, 0.5, -110)
Main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui
makeDraggable(Main)
Instance.new("UICorner", Main)

local Title = Instance.new("TextLabel")
Title.Text = "📍 COORDINATE FINDER"
Title.Size = UDim2.new(1, 0, 0, 40)
Title.TextColor3 = Color3.new(1, 1, 1)
Title.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = Main
Instance.new("UICorner", Title)

-- Bottone Prendi Coordinate
local GetBtn = Instance.new("TextButton")
GetBtn.Text = "CATTURA POSIZIONE ATTUALE"
GetBtn.Size = UDim2.new(0.9, 0, 0, 45)
GetBtn.Position = UDim2.new(0.05, 0, 0, 55)
GetBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
GetBtn.TextColor3 = Color3.new(1, 1, 1)
GetBtn.Font = Enum.Font.GothamBold
GetBtn.Parent = Main
Instance.new("UICorner", GetBtn)

-- TextBox display
local Display = Instance.new("TextBox")
Display.Text = "Coordinate..."
Display.Size = UDim2.new(0.9, 0, 0, 40)
Display.Position = UDim2.new(0.05, 0, 0, 110)
Display.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Display.TextColor3 = Color3.fromRGB(0, 255, 0)
Display.Font = Enum.Font.Code
Display.TextSize = 14
Display.ClearTextOnFocus = false
Display.Parent = Main
Instance.new("UICorner", Display)

-- Bottone Copia
local CopyBtn = Instance.new("TextButton")
CopyBtn.Text = "📋 COPIA VECTOR3"
CopyBtn.Size = UDim2.new(0.9, 0, 0, 45)
CopyBtn.Position = UDim2.new(0.05, 0, 0, 160)
CopyBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
CopyBtn.TextColor3 = Color3.new(1, 1, 1)
CopyBtn.Font = Enum.Font.GothamBold
CopyBtn.Parent = Main
Instance.new("UICorner", CopyBtn)

-- Logica
GetBtn.MouseButton1Click:Connect(function()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then
        local p = hrp.Position
        -- Formato pronto per Vector3
        Display.Text = string.format("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
    else
        Display.Text = "Errore: Personaggio non trovato!"
    end
end)

CopyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard("Vector3.new(" .. Display.Text .. ")")
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Copiato!",
            Text = "Vector3 salvato negli appunti",
            Duration = 2
        })
    end
end)
