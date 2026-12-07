# Passive Mode / Immortality Detection

## Overview

Several FiveM cheats implement a feature known as **Passive Mode** or **Immortality**. Certain implementations rely entirely on the `SetPedConfigFlag` native by enabling three specific ped configuration flags.

## Cheat Implementation

```lua
SetPedConfigFlag(PlayerPedId(), 43, true)
SetPedConfigFlag(PlayerPedId(), 266, true)
SetPedConfigFlag(PlayerPedId(), 423, true)
```

## Detection

By utilizing the `GetPedConfigFlag` native, we can reverse this implementation and monitor whether all three configuration flags are enabled simultaneously.

Whenever all three flags are active, a detection counter is incremented. If the flags are no longer active, the counter is reset. Once the counter exceeds the configured threshold, a punishment can be triggered after excluding legitimate causes.

## False Positive Prevention

Additional checks are required for legitimate systems that may intentionally or indirectly enable these configuration flags.

- Death & Revive Systems
- Safezone Systems
- Spawn Protection
- Administrative Invincibility

These systems should be excluded from the detection to prevent false positives.

## Disclaimer

This detection specifically targets flag-based Passive Mode / Immortality implementations. Proper testing and server-specific compatibility checks are recommended before enabling automatic punishments.
