
local player = game.Players.LocalPlayer
local gui = script.Parent

-- Asosiy oyna
local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.new(0, 350, 0, 250)
frame.Position = UDim2.new(0.5, -175, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.BorderSizePixel = 0
frame.Parent = gui

-- Burchaklarni yumaloqlash
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

-- Sarlavha
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 45)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "CHILLI HUB"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Yopish tugmasi
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 35, 0, 35)
close.Position = UDim2.new(1, -40, 0, 5)
close.Text = "X"
close.TextSize = 18
close.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
close.TextColor3 = Color3.new(1, 1, 1)
close.Parent = frame

-- Funksiya tugmasi
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 250, 0, 50)
button.Position = UDim2.new(0.5, -125, 0, 100)
button.BackgroundColor3 = Color3.fromRGB(80, 80, 180)
button.TextColor3 = Color3.new(1, 1, 1)
button.Text = "Speed: OFF"
button.TextSize = 18
button.Font = Enum.Font.GothamBold
button.Parent = frame

-- Tugmani bosish
local enabled = false

button.MouseButton1Click:Connect(function()
	enabled = not enabled

	if enabled then
		button.Text = "Speed: ON"
		print("Speed yoqildi!")
	else
		button.Text = "Speed: OFF"
		print("Speed o'chirildi!")
	end
end)

-- Hubni yopish
close.MouseButton1Click:Connect(function()
	frame.Visible = false
end)
