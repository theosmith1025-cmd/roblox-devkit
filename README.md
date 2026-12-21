# Roblox DevKit

A small collection of reusable Luau modules and examples for Roblox developers.

> Status: early-stage starter project. APIs may change while the toolkit is developed.

## What's included

- `Cooldown.lua` — per-key cooldown tracking with cleanup helpers.
- `Signal.lua` — lightweight bindable event abstraction with `Connect`, `Once`, `Fire`, and `Destroy`.
- `WeightedRandom.lua` — choose an item from weighted entries.
- `examples/` — small server-side usage examples.

## Installation

Copy the module(s) you need into your Roblox experience, preferably under `ReplicatedStorage/DevKit` for modules shared by client and server, or `ServerScriptService/DevKit` for server-only code.

Do not put server secrets or DataStore access in replicated modules.

## Quick example

```lua
local Cooldown = require(path.to.Cooldown)

local cooldown = Cooldown.new(3)
if cooldown:TryUse(player.UserId) then
    print("Action allowed")
else
    print("Please wait")
end
```

## Project goals

- Keep modules small and understandable.
- Use Luau and Roblox APIs where appropriate.
- Include examples and clear documentation.
- Welcome bug reports, documentation fixes, and tested improvements.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Please describe what you tested and include reproduction steps for bug fixes.

## License

MIT. See [LICENSE](LICENSE).
