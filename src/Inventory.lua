--!strict
-- Simple in-memory inventory with stack counts and an optional capacity.
local Inventory = {}
Inventory.__index = Inventory

export type Inventory = typeof(setmetatable({} :: {
    Capacity: number?,
    _items: {[string]: number},
    _total: number,
}, Inventory))

local function isPositiveInteger(value: number): boolean
    return value > 0 and value % 1 == 0
end

function Inventory.new(capacity: number?)
    if capacity ~= nil then
        assert(capacity >= 0 and capacity % 1 == 0, "capacity must be a non-negative integer")
    end

    return setmetatable({
        Capacity = capacity,
        _items = {},
        _total = 0,
    }, Inventory)
end

function Inventory:Add(itemId: string, amount: number?): (boolean, string?)
    local quantity = amount or 1
    assert(itemId ~= "", "itemId cannot be empty")
    assert(isPositiveInteger(quantity), "amount must be a positive integer")

    if self.Capacity ~= nil and self._total + quantity > self.Capacity then
        return false, "Inventory capacity exceeded"
    end

    self._items[itemId] = (self._items[itemId] or 0) + quantity
    self._total += quantity
    return true, nil
end

function Inventory:Remove(itemId: string, amount: number?): (boolean, string?)
    local quantity = amount or 1
    assert(itemId ~= "", "itemId cannot be empty")
    assert(isPositiveInteger(quantity), "amount must be a positive integer")

    local current = self._items[itemId] or 0
    if current < quantity then
        return false, "Not enough items"
    end

    local remaining = current - quantity
    if remaining == 0 then
        self._items[itemId] = nil
    else
        self._items[itemId] = remaining
    end

    self._total -= quantity
    return true, nil
end

function Inventory:GetCount(itemId: string): number
    return self._items[itemId] or 0
end

function Inventory:Has(itemId: string, amount: number?): boolean
    local quantity = amount or 1
    assert(isPositiveInteger(quantity), "amount must be a positive integer")
    return self:GetCount(itemId) >= quantity
end

function Inventory:GetTotalCount(): number
    return self._total
end

function Inventory:GetItems(): {[string]: number}
    return table.clone(self._items)
end

function Inventory:Clear()
    table.clear(self._items)
    self._total = 0
end

return Inventory
