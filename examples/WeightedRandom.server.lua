-- Place this Script in ServerScriptService.
local WeightedRandom = require(game.ReplicatedStorage.DevKit.WeightedRandom)

local rewards = {
    { value = "Coins", weight = 70 },
    { value = "RareItem", weight = 25 },
    { value = "LegendaryItem", weight = 5 },
}

local reward = WeightedRandom.choose(rewards)
print("Selected reward:", reward)
