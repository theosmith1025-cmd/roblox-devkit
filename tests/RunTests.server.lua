-- Place this Script in ServerScriptService.
-- Expected hierarchy:
-- ReplicatedStorage
--   DevKit
--     Cooldown, Inventory, Signal, WeightedRandom (ModuleScripts)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DevKit = ReplicatedStorage:WaitForChild("DevKit")

local Cooldown = require(DevKit:WaitForChild("Cooldown"))
local Inventory = require(DevKit:WaitForChild("Inventory"))
local Signal = require(DevKit:WaitForChild("Signal"))
local WeightedRandom = require(DevKit:WaitForChild("WeightedRandom"))

local passed = 0
local failed = 0

local function test(name: string, callback: () -> ())
    local success, message = pcall(callback)
    if success then
        passed += 1
        print("PASS:", name)
    else
        failed += 1
        warn("FAIL:", name, message)
    end
end

test("Cooldown allows first use and blocks immediate reuse", function()
    local cooldown = Cooldown.new(10)
    assert(cooldown:TryUse("player-1") == true)
    assert(cooldown:TryUse("player-1") == false)
    assert(cooldown:GetRemaining("player-1") > 0)
end)

test("Cooldown reset allows use again", function()
    local cooldown = Cooldown.new(10)
    cooldown:TryUse("player-1")
    cooldown:Reset("player-1")
    assert(cooldown:TryUse("player-1") == true)
end)

test("Inventory adds, counts, and removes items", function()
    local inventory = Inventory.new(10)
    assert(inventory:Add("Wood", 4) == true)
    assert(inventory:GetCount("Wood") == 4)
    assert(inventory:Has("Wood", 3) == true)
    assert(inventory:Remove("Wood", 2) == true)
    assert(inventory:GetCount("Wood") == 2)
end)

test("Inventory enforces capacity and prevents negative stock", function()
    local inventory = Inventory.new(3)
    assert(inventory:Add("Stone", 3) == true)
    local added = inventory:Add("Stone", 1)
    assert(added == false)
    local removed = inventory:Remove("Stone", 4)
    assert(removed == false)
    assert(inventory:GetCount("Stone") == 3)
end)

test("Inventory returns a copy of its item table", function()
    local inventory = Inventory.new()
    inventory:Add("Potion", 2)
    local snapshot = inventory:GetItems()
    snapshot.Potion = 99
    assert(inventory:GetCount("Potion") == 2)
end)

test("Signal connects and fires", function()
    local signal = Signal.new()
    local received = 0
    signal:Connect(function(value)
        received = value
    end)
    signal:Fire(42)
    assert(received == 42)
    signal:Destroy()
end)

test("Signal Once fires only once", function()
    local signal = Signal.new()
    local calls = 0
    signal:Once(function()
        calls += 1
    end)
    signal:Fire()
    signal:Fire()
    assert(calls == 1)
    signal:Destroy()
end)

test("WeightedRandom returns nil for zero total weight", function()
    local result = WeightedRandom.choose({
        { value = "A", weight = 0 },
        { value = "B", weight = 0 },
    })
    assert(result == nil)
end)

test("WeightedRandom never selects a zero-weight entry", function()
    local entries = {
        { value = "Impossible", weight = 0 },
        { value = "Guaranteed", weight = 1 },
    }
    for _ = 1, 100 do
        assert(WeightedRandom.choose(entries) == "Guaranteed")
    end
end)

print(string.format("Roblox DevKit tests: %d passed, %d failed", passed, failed))
