# Taskbar Configuration — ThalesHUD

🌐 Languages: [English](TASKBAR.md) | [Português](TASKBAR.pt-BR.md)

This document describes the Windows 11 taskbar customization used by **ThalesHUD v1.0.0**.

The goal is to transform the standard Windows 11 taskbar into a compact floating dock while keeping the native Windows functionality.

Reference result:

![ThalesHUD Desktop](../assets/screenshots/thaleshud-desktop-v1.png)

---

# 1. Goal

The original ThalesHUD configuration uses:

- centered applications;
- floating application container;
- separate system controls container;
- Wi-Fi close to the applications;
- volume close to the applications;
- hidden icons menu (`^`);
- clock and date removed;
- language indicator removed;
- unnecessary taskbar elements removed;
- compact running indicators;
- dark translucent background;
- subtle borders;
- rounded corners.

The goal is not to completely replace the Windows taskbar.

Windows continues to use its native taskbar while Windhawk modifies its appearance.

---

# 2. Dependency

The customization uses:

```text
Windhawk
```

with the mod:

```text
Windows 11 Taskbar Styler
```

ThalesHUD will continue to work without Windhawk, but the taskbar will retain the standard Windows appearance.

---

# 3. Install Windhawk

Install Windhawk and open the application.

Then:

1. search for `Windows 11 Taskbar Styler`;
2. install the mod;
3. open its settings.

---

# 4. Base Theme

The ThalesHUD taskbar is based on:

```text
DockLike
```

DockLike provides the structural foundation required to transform the Windows taskbar into a compact centered dock.

Additional Control Styles are then used to refine the appearance.

> Option names or internal Windows targets may change between Windows, Windhawk and Windows 11 Taskbar Styler versions.

---

# 5. Visual Structure

The intended structure is approximately:

```text
              ┌──────────────────────────────┐ ┌──────────────┐
              │ APP APP APP APP APP APP APP  │ │ ^  Wi-Fi  🔊 │
              └──────────────────────────────┘ └──────────────┘
```

There are two main visual containers:

```text
APPLICATION DOCK
```

and:

```text
SYSTEM CONTROLS
```

Both remain close together and centered near the bottom of the screen.

---

# 6. Removed Elements

The original ThalesHUD layout does not use the following elements in the taskbar:

```text
Clock
Date
Keyboard Language
```

Clock and date are already displayed by:

```text
Clock\Clock.ini
```

Keeping them in both locations would be visually redundant.

---

# 7. Pinned Applications

Keep only frequently used applications pinned to the dock.

The goal is not to display every installed application.

A smaller number of pinned applications improves:

- symmetry;
- spacing;
- readability;
- dock appearance.

Administrative and occasional applications can remain accessible through Windows Search or the Start menu.

---

# 8. Application Icons

ThalesHUD v1 keeps the original application icons.

A monochromatic icon pack was considered during development but intentionally discarded because it would require manual maintenance for every new application.

Keeping the original icons provides:

- immediate recognition;
- no additional maintenance;
- compatibility with new applications;
- simpler installation.

The interface surrounding the icons remains predominantly monochromatic.

---

# 9. Complete Windhawk Configuration

This section records the configuration used by the reference **ThalesHUD v1.0.0** desktop.

The values were verified against the working development installation.

The final setup uses:

```text
Theme: DockLike
Control Styles: 6
```

---

# 10. Control Style 1 — DockLike Structure

Target:

```text
ScrollViewer > ScrollContentPresenter > Border > Grid
```

Style:

```text
ColumnDefinitions:=<ColumnDefinitionCollection><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/></ColumnDefinitionCollection>
```

This creates four columns:

```text
* | Auto | Auto | *
```

The outer columns consume the remaining space while the two center columns automatically fit their content.

Together with the following Control Styles, this structure keeps the application dock and system tray centered.

> This style is part of the DockLike structure and should be preserved when reproducing the original ThalesHUD layout.

---

# 11. Control Style 2 — Taskbar Position

Target:

```text
Taskbar.TaskbarFrame
```

Style:

```text
Grid.Column=1
```

This places the main taskbar area inside the first automatic center column created by the DockLike structure.

---

# 12. Control Style 3 — System Tray Position

Target:

```text
SystemTray.SystemTrayFrame
```

Style:

```text
Grid.Column=1
```

This places the system tray within the centered structure.

---

# 13. Control Style 4 — Main Container

Target:

```text
Taskbar.TaskbarFrame#TaskbarFrame > Grid#RootGrid
```

Styles:

```text
Margin=0,1,0,4
CornerRadius=8
BorderThickness=1
Background=#CC111111
BorderBrush=#40FFFFFF
Padding=2,0,2,0
```

This creates the floating visual container around the application dock.

---

# 14. Control Style 5 — System Tray Container

Target:

```text
Grid#SystemTrayFrameGrid
```

Styles:

```text
Margin=0,1,0,4
CornerRadius=8
Background=#CC111111
BorderThickness=1
BorderBrush=#40FFFFFF
Padding=2,0,2,0
```

This creates the smaller floating container around system controls such as:

```text
^
Wi-Fi
Volume
```

The main container and system tray container intentionally use the same visual language.

---

# 15. Control Style 6 — Running Indicator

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

A normal running application uses a 6 px indicator.

The currently active application uses a 10 px indicator with higher opacity.

This keeps application state visible without making the indicators visually dominant.

---

# 16. Style Reference

## Margin

```text
Margin=0,1,0,4
```

The bottom margin creates the visual gap between the containers and the edge of the screen.

This is important for the floating dock effect.

---

## Corner Radius

```text
CornerRadius=8
```

Creates the rounded corners used by both containers.

---

## Background

```text
Background=#CC111111
```

Creates the dark translucent background.

The slight transparency helps integrate the dock with the wallpaper.

---

## Border

```text
BorderThickness=1
BorderBrush=#40FFFFFF
```

Creates a very subtle semi-transparent white border.

The border should remain understated.

---

## Padding

```text
Padding=2,0,2,0
```

Keeps the containers compact.

---

# 17. Wi-Fi and Volume

Wi-Fi and volume remain accessible directly from the native Windows taskbar.

The goal is to position essential controls close to the application dock, conceptually creating:

```text
Dock + Control Area
```

There is no need to replace these controls with Rainmeter widgets.

The native Windows controls already provide the required functionality.

---

# 18. Hidden Icons

The:

```text
^
```

button is intentionally kept.

It provides access to applications that need to remain in the system tray without visually cluttering the main dock.

Secondary background applications can remain there.

---

# 19. Clock and Date

The Windows clock and date are hidden because ThalesHUD already provides:

```text
Clock\Clock.ini
```

This prevents duplicated information.

---

# 20. Language Indicator

The keyboard language/layout indicator is also hidden in the reference layout.

Examples include:

```text
ENG
POR
PTB
```

If you frequently switch between keyboard layouts and need this information, you can keep the indicator enabled.

This change is cosmetic and not required for ThalesHUD functionality.

---

# 21. Optional Windows Elements

Depending on your Windows installation, additional elements may appear.

Examples include:

- Search;
- Widgets;
- Task View;
- Copilot;
- additional notification elements;
- other Windows components.

These can be kept or removed according to preference.

The reference layout prioritizes a very compact taskbar.

---

# 22. Colors

The taskbar interface primarily uses:

```text
Black
Gray
White
```

Application icons remain in their original colors.

This provides enough contrast while avoiding the maintenance requirements of a custom icon pack.

---

# 23. Transparency

The containers do not use completely opaque black.

The reference value is:

```text
#CC111111
```

This allows a small amount of the wallpaper to remain visible through the containers.

---

# 24. Borders

The reference border uses:

```text
#40FFFFFF
```

Its purpose is only to subtly separate the dock from the wallpaper.

Avoid significantly increasing its opacity if you want to reproduce the original appearance.

---

# 25. Bottom Spacing

The value:

```text
Margin=0,1,0,4
```

is an important part of the dock appearance.

The four-pixel bottom margin creates the visual separation between the containers and the bottom edge of the display.

Without it, the taskbar may appear attached to the screen edge again.

---

# 26. Wallpaper

The official wallpaper was designed with the taskbar position in mind.

File:

```text
assets\wallpapers\thaleshud-cosmic-01.png
```

Resolution:

```text
1920 × 1080
```

Aspect ratio:

```text
16:9
```

The primary visual element remains near the center while the side areas contain less visual detail.

---

# 27. Other Resolutions

The original layout was developed at:

```text
1920 × 1080
```

Other resolutions may require adjustments to:

- position;
- padding;
- dock size;
- spacing;
- wallpaper;
- Rainmeter module positions.

ThalesHUD does not strictly require 1080p, but it is the reference resolution for v1.0.0.

---

# 28. Recommended Setup Order

To reproduce the original result:

1. install Windows 11 Taskbar Styler;
2. open its settings;
3. select the `DockLike` theme;
4. save the configuration;
5. confirm the structural DockLike styles;
6. configure the main container style;
7. configure the System Tray container style;
8. configure the Running Indicator;
9. save the settings again;
10. visually compare the result with the reference screenshot.

The final configuration should contain the six Control Styles documented above.

> Do not remove the structural Control Styles used by DockLike. They are part of the positioning system used by the reference layout.

---

# 29. After a Windows Update

Windhawk modifications depend on internal Windows UI structures.

A Windows update may change some of these elements.

If the taskbar stops working correctly after an update:

1. open Windhawk;
2. check for updates;
3. update Windows 11 Taskbar Styler;
4. restart Explorer if necessary;
5. verify the Control Styles;
6. consult `TROUBLESHOOTING.md`.

---

# 30. Recovery

If a configuration makes the taskbar unusable:

1. open Windhawk;
2. temporarily disable Windows 11 Taskbar Styler;
3. restart Explorer if necessary.

The taskbar should return to its default Windows behavior.

Fix the configuration before enabling the mod again.

---

# 31. Configuration Summary

```text
Windows 11 Taskbar Styler
│
├── Theme
│   └── DockLike
│
└── Control Styles
    │
    ├── 1. ScrollViewer > ScrollContentPresenter > Border > Grid
    │      └── ColumnDefinitions = * | Auto | Auto | *
    │
    ├── 2. Taskbar.TaskbarFrame
    │      └── Grid.Column=1
    │
    ├── 3. SystemTray.SystemTrayFrame
    │      └── Grid.Column=1
    │
    ├── 4. Taskbar RootGrid
    │      └── Main floating container
    │
    ├── 5. SystemTrayFrameGrid
    │      └── System controls container
    │
    └── 6. RunningIndicator
           └── Compact application state indicator
```

---

# 32. Philosophy

The taskbar customization follows the same principle as the rest of ThalesHUD:

> If a simple solution already produces a good result, do not add complexity only to pursue perfection.

For that reason, v1.0.0 does not require:

- complete taskbar replacement;
- external dock software;
- mandatory icon packs;
- permanent scripts for replacing application icons;
- additional tools used only for cosmetic effects.

Windhawk + Windows 11 Taskbar Styler are enough to achieve the intended visual result.

---

# 33. Related Documentation

Installation:

[INSTALLATION.md](INSTALLATION.md)

Configuration:

[CONFIGURATION.md](CONFIGURATION.md)

Troubleshooting:

[TROUBLESHOOTING.md](TROUBLESHOOTING.md)

Main page:

[README](../README.md)

---

## ThalesHUD v1.0.0

Simple, compact and functional.