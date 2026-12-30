# Plants vs. Zombies 2 Speed Tool (GameGuardian)

A lightweight GameGuardian Lua script that adds a floating speed-control menu for **Plants vs. Zombies 2** on Android.

## Features

- **Quick Speed Presets:** `1x (Normal)`, `5x`, `10x`, `15x`, `20x`, `30x`, and `100x`
- **Active Speed Indicator:** Clearly marks which preset is currently active
- **Custom Speed:** Enter any custom multiplier on the fly
- **Floating Menu Loop:** Tap the floating GameGuardian icon anytime during gameplay to switch speeds
- **Safe Exit:** Reset speed back to `1x` on exit, or exit while keeping the current speed
- **Mod-Friendly:** Works with official PvZ 2 (`pvz2_na`, `pvz2_row`) as well as modded packages (e.g., Reflourished, AltverZ)

## Requirements

- Android device (rooted, or using a virtual space app)
- [GameGuardian](https://gameguardian.net/)
- Plants vs. Zombies 2

## How to Use

1. Download [`pvz2_speed_tool.lua`](pvz2_speed_tool.lua) to your Android device (for example, into `/sdcard/Download/`).
2. Open **GameGuardian**, then launch **Plants vs. Zombies 2**.
3. Tap the floating GameGuardian icon and select **Plants vs. Zombies 2** as the target process.
4. Tap the **Play (Execute script)** button on the right side of the GameGuardian toolbar.
5. Select `pvz2_speed_tool.lua` and tap **Execute**.
6. Choose your desired speed (`1x`, `5x`, `10x`, `15x`, `20x`, `30x`, `100x`, or **Custom Speed**). Tap the floating GameGuardian icon anytime to reopen the menu.

## Tips for High Speeds (30x–100x)

- If the game freezes or lags at `30x` or `100x`, open GameGuardian **Settings → List of timers** and keep only the **green** timers enabled.
- Avoid using high speeds in online/competitive modes like **Arena**, as it can cause desyncs or connection errors.
