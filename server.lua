
--[[
    Roblox Lowest Player Server Finder
    Version: 1.0
]]

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")

local placeId = game.PlaceId
local currentJobId = game.JobId

local function findLowestPlayerServer(serverData)
    local lowestServer = nil
    local lowestPlayers = math.huge

    for _, server in ipairs(serverData) do
        if server.id ~= currentJobId
            and server.playing < lowestPlayers
            and server.playing < server.maxPlayers then

            lowestPlayers = server.playing
            lowestServer = server
        end
    end

    return lowestServer
end

print("================================")
print(" LOWEST PLAYER SERVER FINDER")
print("================================")
print("Place ID:", placeId)
print("Current Server:", currentJobId)

-- Server ma'lumotlarini qabul qilgandan keyin
-- eng kam o'yinchili serverni aniqlash.
local exampleServers = {
    {id = "SERVER_1", playing = 10, maxPlayers = 20},
    {id = "SERVER_2", playing = 3, maxPlayers = 20},
    {id = "SERVER_3", playing = 15, maxPlayers = 20}
}

local result = findLowestPlayerServer(exampleServers)

if result then
    print("Lowest server:", result.id)
    print("Players:", result.playing)
else
    print("No available server found")
end
