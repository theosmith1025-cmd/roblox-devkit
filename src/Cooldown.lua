--!strict
-- Per-key cooldown tracker.
local Cooldown = {}
Cooldown.__index = Cooldown

export type Cooldown = typeof(setmetatable({} :: {
    Duration: number,
    _lastUsed: {[any]: number},
}, Cooldown))

function Cooldown.new(duration: number)
    assert(duration >= 0, "duration must be non-negative")

    return setmetatable({
        Duration = duration,
        _lastUsed = {},
    }, Cooldown)
end

function Cooldown:TryUse(key: any): boolean
    local now = os.clock()
    local lastUsed = self._lastUsed[key]

    if lastUsed ~= nil and now - lastUsed < self.Duration then
        return false
    end

    self._lastUsed[key] = now
    return true
end

function Cooldown:GetRemaining(key: any): number
    local lastUsed = self._lastUsed[key]
    if lastUsed == nil then
        return 0
    end

    return math.max(0, self.Duration - (os.clock() - lastUsed))
end

function Cooldown:Reset(key: any)
    self._lastUsed[key] = nil
end

function Cooldown:ResetAll()
    table.clear(self._lastUsed)
end

return Cooldown
