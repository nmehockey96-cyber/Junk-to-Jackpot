-- Code in "shared" can be used by both the server and the client.
-- In Studio this lives at ReplicatedStorage > Shared > Greeting.

local Greeting = {}

function Greeting.say(who: string): string
	return `Hello, {who}!`
end

return Greeting
