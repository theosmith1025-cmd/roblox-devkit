--!strict
-- Weighted selection from an array of { value = ..., weight = ... } entries.
local WeightedRandom = {}

export type Entry<T> = {
    value: T,
    weight: number,
}

function WeightedRandom.choose<T>(entries: {Entry<T>}, random: Random?): T?
    local totalWeight = 0

    for _, entry in ipairs(entries) do
        assert(entry.weight >= 0, "weights must be non-negative")
        totalWeight += entry.weight
    end

    if totalWeight <= 0 then
        return nil
    end

    local rng = random or Random.new()
    local target = rng:NextNumber(0, totalWeight)
    local cumulative = 0

    for _, entry in ipairs(entries) do
        cumulative += entry.weight
        if target <= cumulative then
            return entry.value
        end
    end

    -- Floating-point edge case: return the final positive-weight entry.
    for index = #entries, 1, -1 do
        if entries[index].weight > 0 then
            return entries[index].value
        end
    end

    return nil
end

return WeightedRandom
