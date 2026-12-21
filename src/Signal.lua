--!strict
-- Lightweight signal built on RBXScriptSignal.
local Signal = {}
Signal.__index = Signal

export type Signal = typeof(setmetatable({} :: {
    _event: BindableEvent,
    _destroyed: boolean,
}, Signal))

function Signal.new()
    return setmetatable({
        _event = Instance.new("BindableEvent"),
        _destroyed = false,
    }, Signal)
end

function Signal:Connect(callback: (...any) -> ())
    assert(not self._destroyed, "cannot connect to a destroyed Signal")
    return self._event.Event:Connect(callback)
end

function Signal:Once(callback: (...any) -> ())
    assert(not self._destroyed, "cannot connect to a destroyed Signal")
    return self._event.Event:Once(callback)
end

function Signal:Fire(...: any)
    if self._destroyed then
        return
    end
    self._event:Fire(...)
end

function Signal:Wait(): ...any
    assert(not self._destroyed, "cannot wait on a destroyed Signal")
    return self._event.Event:Wait()
end

function Signal:Destroy()
    if self._destroyed then
        return
    end

    self._destroyed = true
    self._event:Destroy()
end

return Signal
