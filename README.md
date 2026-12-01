# ThalesHUD

🌐 Languages: [English](README.md) | [Português](README.pt-BR.md)

![ThalesHUD Desktop](assets/screenshots/thaleshud-desktop-v1.png)

**ThalesHUD** is a minimal and customizable Windows desktop HUD built with Rainmeter and Windhawk.

The project combines system monitoring, weather, astronomy information, Spotify controls, missions, personal goals and a customized Windows 11 taskbar into a clean monochrome interface designed around the desktop wallpaper.

The main goal is simple:

> Build a beautiful desktop that remains practical, lightweight and easy to reproduce after reinstalling Windows.

---

## Features

### Clock

Large minimal clock and date display for the desktop. Since v1.1 the Windows clock also stays visible in the taskbar.

### System Monitor

Displays:

- CPU usage
- CPU temperature
- GPU usage
- GPU temperature
- RAM usage

System information is provided by HWiNFO through its registry sensor values.

### Weather

Displays current weather information using the Open-Meteo API.

The location is configurable through:

```text
@Resources/Settings.inc
```

No API key is required.

### Celestial

Displays astronomical information in a compact HUD-style layout.

### Orbit

Minimal animated orbital visualization designed to complement the astronomical modules.

### Spotify

Displays and controls Spotify playback through WebNowPlaying.

Includes:

- current track
- artist
- playback progress
- elapsed / total time
- previous track
- play / pause
- next track
- volume

The module is configured to prioritize Spotify playback instead of unrelated browser media.

### Mission

A lightweight execution queue.

Example:

```text
ACTIVE
FINALIZE PROJECT

GOALS
[ ] UPDATE WEBSITE
[ ] WRITE DOCUMENTATION
[ ] PUBLISH RELEASE
```

Clicking the **active mission** marks it as completed and automatically promotes the first queued mission.

Clicking any queued mission removes that specific item.

Clicking:

```text
MISSION // 01
```

opens the mission configuration in Notepad.

After saving and closing the file, Rainmeter refreshes the module automatically.

### Goals

Longer-term goals separated into:

```text
PERSONAL
PROJECTS
```

Items can be completed directly from the desktop.

The configuration can also be edited through Notepad by clicking:

```text
GOALS // 01
```

### Custom Windows 11 Dock

The Windows 11 taskbar is customized using Windhawk.

The final layout uses:

- floating application dock
- system tray right next to the dock
- centered layout
- Wi-Fi
- volume
- clock and date
- hidden keyboard language indicator
- hidden unnecessary tray elements
- compact running indicators
- transparent / dark HUD-style containers

The original Windows taskbar remains underneath, preserving normal system functionality.

---

## Preview

![ThalesHUD Desktop](assets/screenshots/thaleshud-desktop-v1.png)

The included wallpaper was designed specifically for the HUD layout, keeping darker low-detail areas on both sides so that the widgets remain readable.

Wallpaper:

```text
assets/wallpapers/thaleshud-cosmic-01.png
```

---

## Requirements

ThalesHUD currently targets Windows 11.

Required:

- Windows 11
- Rainmeter
- Rajdhani font
- HWiNFO
- WebNowPlaying
- PowerShell
- Windhawk

PowerShell is already included with Windows.

Internet access is required for:

- weather information
- Spotify integration

---

## Project Structure

```text
ThalesHUD/
│
├── @Resources/
│   ├── Data/
│   │   ├── Goals.example.inc
│   │   └── Mission.example.inc
│   │
│   ├── Scripts/
│   │   ├── EditGoals.ps1
│   │   ├── EditMission.ps1
│   │   ├── Goals.lua
│   │   ├── Mission.lua
│   │   └── SpotifyPlayer.lua
│   │
│   ├── Settings.example.inc
│   └── Settings.inc
│
├── Audio/
│   └── Audio.ini
│
├── Celestial/
│   └── Celestial.ini
│
├── Clock/
│   └── Clock.ini
│
├── Goals/
│   └── Goals.ini
│
├── Mission/
│   └── Mission.ini
│
├── Orbit/
│   └── Orbit.ini
│
├── System/
│   └── System.ini
│
├── Weather/
│   └── Weather.ini
│
├── assets/
│   ├── screenshots/
│   │   └── thaleshud-desktop-v1.png
│   │
│   └── wallpapers/
│       └── thaleshud-cosmic-01.png
│
├── docs/
│   ├── INSTALLATION.md
│   ├── CONFIGURATION.md
│   ├── TASKBAR.md
│   └── TROUBLESHOOTING.md
│
├── windhawk/
│   ├── windows-11-taskbar-styler.reg
│   ├── taskbar-tray-system-icon-tweaks.reg
│   └── recuperacao-docklike-puro.reg
│
├── .gitignore
└── README.md
```

---

## Configuration

Local machine settings are stored in:

```text
@Resources/Settings.inc
```

This file is intentionally ignored by Git.

A public template is provided:

```text
@Resources/Settings.example.inc
```

After installing ThalesHUD, copy:

```text
Settings.example.inc
```

to:

```text
Settings.inc
```

and configure your environment.

Example:

```ini
[Variables]

LocationName=YOUR CITY
LocationRegion=YOUR REGION

Latitude=0
Longitude=0

TemperatureUnit=celsius

HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

No absolute user paths are required.

ThalesHUD is designed to work regardless of:

- Windows username
- OneDrive usage
- Documents folder language
- Rainmeter installation location

---

## Installation

A complete installation guide is available in:

```text
docs/INSTALLATION.md
```

It covers a clean Windows installation from zero, including:

1. Rainmeter
2. Rajdhani
3. HWiNFO
4. WebNowPlaying
5. ThalesHUD
6. local configuration
7. Spotify
8. weather
9. system sensors
10. Windhawk taskbar configuration
11. wallpaper
12. final desktop layout

---

## Taskbar Setup

The customized Windows 11 dock is documented separately:

```text
docs/TASKBAR.md
```

The configuration uses Windhawk with the **Windows 11 Taskbar Styler** (DockLike theme) and **Taskbar tray system icon tweaks**. Both settings are exported in `windhawk/*.reg`.

The system tray is grouped next to the application dock while keeping Wi-Fi and volume easily accessible.

---

## Mission Workflow

Mission behaves as a queue.

Example:

```text
ACTIVE
SETUP THALESHUD

GOALS
[ ] CUSTOMIZE SYSTEM
[ ] CONFIGURE WEATHER
[ ] CONFIGURE SPOTIFY
```

Completing:

```text
SETUP THALESHUD
```

automatically produces:

```text
ACTIVE
CUSTOMIZE SYSTEM

GOALS
[ ] CONFIGURE WEATHER
[ ] CONFIGURE SPOTIFY
```

The final queue position becomes available automatically.

---

## Design Philosophy

ThalesHUD follows a few simple principles:

### Useful before decorative

Every permanent widget should provide information or functionality.

### Minimal dependencies

If Windows or Rainmeter can solve something simply, adding another application is avoided.

### Portable configuration

User-specific information stays outside the main module code.

### Reproducible

A clean Windows installation should be able to recreate the desktop using only this repository and the documented dependencies.

### Keep it simple

Complex solutions are avoided when a simpler solution provides nearly the same result.

---

## Known Limitations

### Bluetooth headset battery

Bluetooth headset battery monitoring was investigated during development.

Some Bluetooth Classic / HFP devices expose battery information to Windows Settings but do not expose that value through the normal APIs available to desktop applications.

Because supporting these devices would require significantly more complexity, Bluetooth headset battery monitoring is not included in ThalesHUD v1.

### HWiNFO indexes

HWiNFO sensor indexes can vary between computers.

They must be configured in:

```text
@Resources/Settings.inc
```

### Spotify

Spotify information depends on WebNowPlaying and the corresponding media integration being available.

See:

```text
docs/TROUBLESHOOTING.md
```

if playback information does not appear.

---

## Reinstalling Windows

One of the main reasons ThalesHUD exists as a repository is reproducibility.

After reinstalling Windows:

1. install the dependencies;
2. clone or download ThalesHUD;
3. copy it to the Rainmeter skins folder;
4. create `Settings.inc`;
5. configure HWiNFO;
6. configure WebNowPlaying;
7. apply the Windhawk taskbar configuration;
8. apply the included wallpaper;
9. load the Rainmeter modules.

The complete procedure is documented in:

```text
docs/INSTALLATION.md
```

---

## Version

Current release:

```text
ThalesHUD v1.1.0
```

---

## License

ThalesHUD is licensed under the [MIT License](LICENSE).

You are free to use, modify and redistribute the project under the terms of the license.

---

## Credits

Built with:

- Rainmeter
- HWiNFO
- WebNowPlaying
- Windhawk
- Open-Meteo

ThalesHUD is an independent community project and is not affiliated with those projects or their developers.