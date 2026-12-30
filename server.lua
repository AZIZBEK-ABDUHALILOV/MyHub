
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local function teleportToServer(player, serverId)
    local options = Instance.new("TeleportOptions")
    options.ServerInstanceId = serverId

    local success, err = pcall(function()
        TeleportService:TeleportAsync(
            game.PlaceId,
            {player},
            options
        )
    end)

    if not success then
        warn("Teleport error:", err)
    end
end

-- Server ID ni server qidirish tizimidan olasan.
-- Bu funksiya faqat server tomonida ishlaydi.
