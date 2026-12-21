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
        assert(
            entry.weight >= 0 and entry.weight < math.huge,
            "weights must be finite and non-negative"
        )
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
        -- Strict comparison prevents a zero-weight first entry being selected
        -- if the random target is exactly zero.
        if entry.weight > 0 and target < cumulative then
            return entry.value
        end
    end

    -- Handles the upper endpoint and floating-point rounding safely.
    for index = #entries, 1, -1 do
        if entries[index].weight > 0 then
            return entries[index].value
        end
    end

    return nil
end

return WeightedRandom
