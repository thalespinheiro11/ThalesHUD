# Taskbar Configuration — ThalesHUD

🌐 Languages: [English](TASKBAR.md) | [Português](TASKBAR.pt-BR.md)

This document describes the Windows 11 taskbar customization used by **ThalesHUD v1.1**.

The goal is to turn the standard Windows 11 taskbar into a compact centered dock, with the system controls right next to it, while keeping the native Windows functionality.

Reference result (v1.0 desktop):

![ThalesHUD Desktop](../assets/screenshots/thaleshud-desktop-v1.png)

---

# 1. Goal

The ThalesHUD taskbar uses:

- centered applications in a floating dock;
- the system tray right next to the dock;
- hidden icons menu (`^`);
- Wi-Fi;
- volume;
- clock and date;
- language indicator removed;
- unnecessary tray icons removed;
- compact running indicators;
- dark translucent background;
- subtle border;
- rounded corners.

The goal is not to replace the Windows taskbar.

Windows keeps its native taskbar while Windhawk changes its appearance.

---

# 2. Dependencies

The customization uses **Windhawk** with two mods:

```text
Windows 11 Taskbar Styler          (tested with 1.11.x)
Taskbar tray system icon tweaks    (tested with 1.3.x)
```

ThalesHUD keeps working without Windhawk, but the taskbar will keep the standard Windows appearance.

---

# 3. Quick Setup

The repository contains the exported settings of both mods:

```text
windhawk\windows-11-taskbar-styler.reg
windhawk\taskbar-tray-system-icon-tweaks.reg
```

For each mod:

1. install the mod in Windhawk;
2. **disable** the mod;
3. double-click the matching `.reg` file and confirm (administrator permission is required);
4. enable the mod again.

The mod reads its settings when it is enabled, so importing while it is disabled guarantees a clean apply.

The `.reg` files only contain the mod **settings**. They do not install the mods and do not depend on a specific mod build.

---

# 4. Visual Structure

```text
              ┌──────────────────────────────┐   ^  Wi-Fi  🔊  12:00
              │ APP APP APP APP APP APP APP  │      01/12/2026
              └──────────────────────────────┘
```

The application dock stays centered.

The system tray sits 6 px after the dock, instead of at the right edge of the screen.

---

# 5. Windows 11 Taskbar Styler

## Theme

```text
DockLike
```

## Click-through taskbar

```text
Enabled
```

Only the dock and the tray stay clickable. Empty parts of the taskbar let clicks through to the desktop.

## Style Constants

The ThalesHUD look is applied through the **DockLike constants**, not by overriding its layout:

```text
DockBackground=<SolidColorBrush Color="#CC111111" />
DockTopGap=1
DockBottomGap=4
TrayGap=6
```

| Constant | Effect |
| --- | --- |
| `DockBackground` | dark translucent background (`#CC111111`) |
| `DockTopGap` | 1 px gap above the dock |
| `DockBottomGap` | 4 px gap between the dock and the bottom edge of the screen |
| `TrayGap` | distance between the dock and the system tray |

Constants defined in the settings override the theme constants with the same name.

## Control Style 1 — Dock Border

Target:

```text
Taskbar.TaskbarFrame > Grid#RootGrid > Taskbar.TaskbarBackground > Grid
```

Styles:

```text
CornerRadius=8
BorderThickness=1
BorderBrush=#40FFFFFF
```

Only appearance: corners and a very subtle semi-transparent white border.

## Control Style 2 — Running Indicator

Target:

```text
Taskbar.TaskListLabeledButtonPanel@RunningIndicatorStates > Rectangle#RunningIndicator
```

Styles:

```text
Height=2
Width=6
Width@ActiveRunningIndicator=10
Fill=#BFFFFFFF
Fill@ActiveRunningIndicator=#FFFFFFFF
RadiusX=1
RadiusY=1
```

A running application uses a 6 px indicator. The active application uses a 10 px indicator with higher opacity.

---

# 6. Why v1.1 Changed the Configuration

ThalesHUD v1.0.0 was built with Windows 11 Taskbar Styler **1.8**. It used six Control Styles: a four-column grid (`* | Auto | Auto | *`), `Grid.Column` for the dock and the tray, and margins, padding and background on `Grid#RootGrid` and `Grid#SystemTrayFrameGrid`.

Starting with Taskbar Styler **1.11** (tested on Windows 11 25H2), DockLike places the system tray **inside the taskbar frame** and computes its position from the widths and margins of that frame.

Any Control Style that changes margin, padding, width or background of those elements breaks that calculation, and the **whole system tray disappears**: no `^`, Wi-Fi, volume or clock.

Rule for v1.1:

> Change the look only through the DockLike constants and through styles that affect color, border and corners. Do not set `Margin`, `Padding`, `Width`, `Grid.Column` or `ColumnDefinitions` on the taskbar frame or on the tray.

---

# 7. Taskbar tray system icon tweaks

This mod chooses which system icons appear in the tray.

| Setting | Value |
| --- | --- |
| Hide volume icon | no |
| Hide network icon | no |
| Hide battery icon | yes |
| Grayscale battery icon | yes |
| Hide microphone icon | yes |
| Hide geolocation icon | yes |
| Hide studio effects icon | yes |
| Hide Recall icon | yes |
| Hide language bar | yes |
| Hide language supplementary icons | yes |
| Hide bell icon | always |
| Show desktop button width | 5 |

If you frequently switch keyboard layouts, keep the language bar visible.

---

# 8. Clock and Date

Since v1.1, the Windows clock and date stay visible in the taskbar, next to Wi-Fi and volume.

The `Clock\Clock.ini` module is still available for the desktop. Load it or unload it in Rainmeter according to preference.

If the clock does not appear, check:

```text
Settings > Time & language > Date & time > Show time and date in the System tray
```

---

# 9. Hidden Icons

The `^` button is intentionally kept.

It provides access to applications that need to stay in the system tray without cluttering the dock.

---

# 10. Pinned Applications

Keep only frequently used applications pinned to the dock.

A smaller number of pinned applications improves symmetry, spacing and readability.

Administrative and occasional applications can stay in Windows Search or the Start menu.

---

# 11. Application Icons

ThalesHUD keeps the original application icons.

A monochromatic icon pack was considered but discarded, because it would need manual maintenance for every new application.

---

# 12. Resolution and Wallpaper

The reference layout was developed at:

```text
1920 × 1080
```

The official wallpaper was designed with the taskbar position in mind:

```text
assets\wallpapers\thaleshud-cosmic-01.png
```

Other resolutions may require adjustments to the Rainmeter module positions.

---

# 13. After a Windows or Windhawk Update

Windhawk modifications depend on internal Windows UI structures, which updates may change.

If the taskbar or the tray stops working:

1. open Windhawk;
2. update Windows 11 Taskbar Styler;
3. disable the mod, import `windhawk\windows-11-taskbar-styler.reg` again and enable it;
4. if the tray is still missing, apply the recovery configuration below;
5. consult `TROUBLESHOOTING.md`.

---

# 14. Recovery

```text
windhawk\recuperacao-docklike-puro.reg
```

This file applies the DockLike theme with no custom styles. It is the simplest configuration known to show both the dock and the tray.

If even that fails, disable Windows 11 Taskbar Styler in Windhawk. The taskbar returns to its default Windows behavior.

---

# 15. Configuration Summary

```text
Windows 11 Taskbar Styler
│
├── Theme: DockLike
├── Click-through taskbar: enabled
│
├── Style Constants
│   ├── DockBackground = #CC111111
│   ├── DockTopGap     = 1
│   ├── DockBottomGap  = 4
│   └── TrayGap        = 6
│
└── Control Styles
    ├── 1. Dock border (CornerRadius 8, border #40FFFFFF)
    └── 2. Running indicator (6 px / 10 px)

Taskbar tray system icon tweaks
│
├── Visible: ^, Wi-Fi, volume, clock and date
└── Hidden:  battery, microphone, location, studio effects, Recall, language, bell
```

---

# 16. Related Documentation

Installation: [INSTALLATION.md](INSTALLATION.md)

Configuration: [CONFIGURATION.md](CONFIGURATION.md)

Troubleshooting: [TROUBLESHOOTING.md](TROUBLESHOOTING.md)

Main page: [README](../README.md)

---

## ThalesHUD v1.1

Simple, compact and functional.
