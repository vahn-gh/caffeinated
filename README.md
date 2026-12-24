# Caffeinated

Caffeinated is a macOS menu bar app in development that wraps `caffeinate` to keep your Mac awake without opening Terminal.

The popover will show a coffee status indicator, start and stop controls, and four sleep-prevention options:

| Option | Prevents |
| --- | --- |
| `-d` | Display sleep |
| `-i` | System sleep due to inactivity |
| `-m` | Disk sleep due to inactivity |
| `-s` | System sleep while on AC power |

Set an optional duration (`-t`) or leave the session running until you stop it. The planned look uses a light-brown background, brown accents, white text, a pixel font, and separate pixel icons for the menu bar and status indicator.

See the [app spec](docs/features/init-app/spec.md) for the development plan.
