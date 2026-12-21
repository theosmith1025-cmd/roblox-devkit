-- Place this Script in ServerScriptService.
local Players = game:GetService("Players")
local Cooldown = require(game.ReplicatedStorage.DevKit.Cooldown)

local actionCooldown = Cooldown.new(5)

local function tryPerformAction(player: Player)
    if not actionCooldown:TryUse(player.UserId) then
        local remaining = actionCooldown:GetRemaining(player.UserId)
        print(string.format("%s must wait %.1f seconds", player.Name, remaining))
        return
    end

    print(player.Name .. " performed the action")
end

-- Example hook: replace this with your own validated server-side event.
Players.PlayerRemoving:Connect(function(player)
    actionCooldown:Reset(player.UserId)
end)

-- Call tryPerformAction(player) from your server-side gameplay logic.
