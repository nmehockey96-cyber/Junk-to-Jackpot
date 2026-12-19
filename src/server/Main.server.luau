-- Server code runs on Roblox's servers. Put game rules here
-- (scores, damage, saving data). Players can't tamper with it.
-- In Studio this lives at ServerScriptService > Server > Main.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Greeting = require(ReplicatedStorage.Shared.Greeting)

print(Greeting.say("server"))

Players.PlayerAdded:Connect(function(player)
	print(Greeting.say(player.Name) .. " (from the server)")
end)
