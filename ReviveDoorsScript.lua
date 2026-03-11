-- Referências Principais
local Player = game.Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Criando a Interface (ScreenGui)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DoorsReviveMenu"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

-- Quadro Principal (O Menu)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 220, 0, 130)
MainFrame.Position = UDim2.new(0.5, -110, 0.5, -65)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true -- Permite mover o menu
MainFrame.Parent = ScreenGui

-- Cantos arredondados
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Título
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "Doors The hotel free revive"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 16
Title.Parent = MainFrame

-- Botão de Reviver
local ReviveButton = Instance.new("TextButton")
ReviveButton.Size = UDim2.new(0, 160, 0, 35)
ReviveButton.Position = UDim2.new(0.5, -80, 0.4, 0)
ReviveButton.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
ReviveButton.Text = "Revive"
ReviveButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ReviveButton.Font = Enum.Font.SourceSansBold
ReviveButton.TextSize = 18
ReviveButton.Parent = MainFrame

local ReviveCorner = Instance.new("UICorner")
ReviveCorner.Parent = ReviveButton

-- Botão de Fechar
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 160, 0, 30)
CloseButton.Position = UDim2.new(0.5, -80, 0.75, 0)
CloseButton.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
CloseButton.Text = "Fechar"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.SourceSans
CloseButton.TextSize = 14
CloseButton.Parent = MainFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.Parent = CloseButton

-- FUNCIONALIDADES --

-- Função Reviver (Simulação do evento do jogo)
ReviveButton.MouseButton1Click:Connect(function()
    -- Tenta disparar o evento de revive oficial do DOORS
    local reviveEvent = game:GetService("ReplicatedStorage"):FindFirstChild("RemotesFolder") and 
                        game:GetService("ReplicatedStorage").RemotesFolder:FindFirstChild("Revive")
    
    if reviveEvent then
        reviveEvent:FireServer()
    else
        print("Evento de revive não encontrado ou você ainda está vivo.")
    end
end)

-- Função Fechar
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)
