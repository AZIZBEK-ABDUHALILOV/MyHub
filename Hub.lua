
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ChilliHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.fromOffset(350, 250)
frame.Position = UDim2.new(0.5, -175, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 45)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "CHILLI HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -40, 0, 5)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
close.TextColor3 = Color3.new(1, 1, 1)
close.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.fromOffset(250, 50)
button.Position = UDim2.new(0.5, -125, 0, 100)
button.BackgroundColor3 = Color3.fromRGB(80, 80, 180)
button.TextColor3 = Color3.new(1, 1, 1)
button.Text = "Speed: OFF"
button.TextSize = 18
button.Font = Enum.Font.GothamBold
button.Parent = frame

local enabled = false

button.MouseButton1Click:Connect(function()
    enabled = not enabled
    button.Text = enabled and "Speed: ON" or "Speed: OFF"
    print("Speed:", enabled)
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("CHILLI HUB muvaffaqiyatli yuklandi!")
