
-- CHILLI HUB GUI
-- Roblox LocalScript

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ChilliHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function create(class, parent, props)
    local obj = Instance.new(class)
    for key, value in pairs(props) do
        obj[key] = value
    end
    obj.Parent = parent
    return obj
end

local function corner(obj, radius)
    create("UICorner", obj, {
        CornerRadius = UDim.new(0, radius)
    })
end

local function stroke(obj, color, thickness)
    create("UIStroke", obj, {
        Color = color,
        Thickness = thickness
    })
end

local function button(parent, text, position, size)
    local b = create("TextButton", parent, {
        Text = text,
        Position = position,
        Size = size,
        BackgroundColor3 = Color3.fromRGB(230, 35, 35),
        TextColor3 = Color3.fromRGB(255,255,255),
        TextScaled = true,
        Font = Enum.Font.GothamBold,
        TextStrokeTransparency = 0.2,
        AutoButtonColor = true
    })

    corner(b, 3)
    stroke(b, Color3.fromRGB(40,0,0), 2)

    create("UIGradient", b, {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255,100,100)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(190,0,0))
        })
    })

    return b
end

-- CENTER PANEL

local main = create("Frame", gui, {
    Size = UDim2.new(0.615, 0, 0.83, 0),
    Position = UDim2.new(0.193, 0, 0.07, 0),
    BackgroundColor3 = Color3.fromRGB(15,15,15),
    BackgroundTransparency = 0.18
})

stroke(main, Color3.fromRGB(20,0,0), 3)

-- HEADER

local header = create("Frame", main, {
    Size = UDim2.new(1,0,0.12,0),
    BackgroundColor3 = Color3.fromRGB(210,20,20)
})

local heading = create("TextLabel", header, {
    Size = UDim2.new(0.6,0,1,0),
    Position = UDim2.new(0.05,0,0,0),
    BackgroundTransparency = 1,
    Text = "Chilli Hub",
    TextColor3 = Color3.new(1,1,1),
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local language = button(
    header,
    "⚑    English",
    UDim2.new(0.68,0,0.1,0),
    UDim2.new(0.19,0,0.8,0)
)

local close = button(
    header,
    "X",
    UDim2.new(0.94,0,0.1,0),
    UDim2.new(0.05,0,0.8,0)
)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- LEFT MENU

local leftNames = {
    "Farm",
    "Event",
    "Player",
    "Predictor",
    "Server",
    "Misc",
    "Auto Hop"
}

for i, name in ipairs(leftNames) do
    button(
        gui,
        name,
        UDim2.new(0.019,0,0.17 + (i-1)*0.092,0),
        UDim2.new(0.162,0,0.075,0)
    )
end

-- RIGHT MENU

local rightNames = {
    "Admin Abuse",
    "Discord",
    "Venyx",
    "Quick & Keys",
    "Settings",
    "Config"
}

for i, name in ipairs(rightNames) do
    button(
        gui,
        name,
        UDim2.new(0.819,0,0.17 + (i-1)*0.105,0),
        UDim2.new(0.162,0,0.09,0)
    )
end

-- AUTO STEAL PANEL

local auto = create("Frame", main, {
    Position = UDim2.new(0.03,0,0.32,0),
    Size = UDim2.new(0.94,0,0.21,0),
    BackgroundColor3 = Color3.fromRGB(0,0,0),
    BackgroundTransparency = 0.2
})

stroke(auto, Color3.fromRGB(0,0,0), 3)

local autoText = create("TextLabel", auto, {
    Size = UDim2.new(0.7,0,1,0),
    BackgroundTransparency = 1,
    Text = "Auto Steal",
    TextColor3 = Color3.new(1,1,1),
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local toggle = create("TextButton", auto, {
    Position = UDim2.new(0.86,0,0.15,0),
    Size = UDim2.new(0.11,0,0.7,0),
    BackgroundColor3 = Color3.fromRGB(20,220,20),
    Text = "ON",
    TextColor3 = Color3.new(1,1,1),
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

corner(toggle, 4)

local enabled = true

toggle.MouseButton1Click:Connect(function()
    enabled = not enabled
    toggle.Text = enabled and "ON" or "OFF"
    toggle.BackgroundColor3 = enabled
        and Color3.fromRGB(20,220,20)
        or Color3.fromRGB(180,30,30)
end)

-- MOVE TO EGG

local move = create("Frame", main, {
    Position = UDim2.new(0.03,0,0.57,0),
    Size = UDim2.new(0.94,0,0.2,0),
    BackgroundColor3 = Color3.fromRGB(0,0,0),
    BackgroundTransparency = 0.2
})

stroke(move, Color3.fromRGB(0,0,0), 3)

create("TextLabel", move, {
    Size = UDim2.new(0.55,0,1,0),
    BackgroundTransparency = 1,
    Text = "Move To Egg",
    TextColor3 = Color3.new(1,1,1),
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local teleport = button(
    move,
    "Teleport    ▼",
    UDim2.new(0.68,0,0.15,0),
    UDim2.new(0.3,0,0.7,0)
)

-- DELIVERY

local delivery = create("Frame", main, {
    Position = UDim2.new(0.045,0,0.82,0),
    Size = UDim2.new(0.91,0,0.15,0),
    BackgroundColor3 = Color3.fromRGB(0,0,0),
    BackgroundTransparency = 0.2
})

create("TextLabel", delivery, {
    Size = UDim2.new(0.5,0,1,0),
    BackgroundTransparency = 1,
    Text = "Delivery",
    TextColor3 = Color3.new(1,1,1),
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local quick = button(
    delivery,
    "Quick Steps    ▼",
    UDim2.new(0.62,0,0.15,0),
    UDim2.new(0.35,0,0.7,0)
)

-- SEARCH BAR

local search = create("TextBox", main, {
    Position = UDim2.new(0.01,0,1.015,0),
    Size = UDim2.new(0.98,0,0.07,0),
    BackgroundColor3 = Color3.fromRGB(30,30,30),
    TextColor3 = Color3.new(1,1,1),
    PlaceholderText = "Filter features...",
    PlaceholderColor3 = Color3.fromRGB(180,180,180),
    Text = "",
    TextSize = 14,
    Font = Enum.Font.GothamBold,
    ClearTextOnFocus = false
})

print("CHILLI HUB GUI LOADED!")
