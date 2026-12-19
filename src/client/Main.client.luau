-- Client code runs on each player's own device. Put things the
-- player sees and controls here (menus, camera, input).
-- In Studio this lives at StarterPlayer > StarterPlayerScripts > Client > Main.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Greeting = require(ReplicatedStorage.Shared.Greeting)

print(Greeting.say(Players.LocalPlayer.Name) .. " (from your client)")
