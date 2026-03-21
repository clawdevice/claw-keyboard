# claw-keyboard

Control keyboard RGB backlight and macros via USB HID.

Discovers and controls USB keyboards that support the vendor HID protocol (UsagePage `0xFF60`, Usage `0x61`). Tested with LUXSWH R68pro.

## Features

- Auto-discover connected keyboards via USB HID
- RGB backlight control (color, brightness, effects, speed)
- Macro management (list, clear)
- Key mapping (read layout, list layers)
- Factory reset
- Multi-keyboard support via `--device` flag
- JSON output via `--json` flag

## Usage

```
claw-keyboard discover              # scan for connected keyboards
claw-keyboard info                  # show keyboard details
claw-keyboard rgb color red         # set backlight to red
claw-keyboard rgb brightness 128    # set brightness (0-255)
claw-keyboard rgb effect 1          # set lighting effect mode
claw-keyboard rgb save              # persist settings to flash
claw-keyboard macro list            # show macro count and storage
claw-keyboard keymap read           # dump current key layout
claw-keyboard reset                 # factory reset
```

## Install

Download precompiled binaries from [GitHub Releases](https://github.com/clawdevice/claw-keyboard/releases).

Supported platforms: macOS (arm64/amd64), Linux (amd64/arm64), Windows (amd64/arm64).
