# Configuration — ThalesHUD

🌐 Languages: [English](CONFIGURATION.md) | [Português](CONFIGURATION.pt-BR.md)

This document explains how to configure **ThalesHUD v1.0.0** after installation.

The goal is to keep machine-specific settings separated from the main skin files so the project can be safely versioned, shared and restored.

---

# 1. Configuration Overview

ThalesHUD separates reusable project files from local machine settings.

The main local configuration file is:

```text
@Resources\Settings.inc
```

This file contains settings that may vary between computers, such as:

- location;
- geographic coordinates;
- temperature unit;
- audio device;
- HWiNFO sensor indexes.

Because these values are machine-specific, `Settings.inc` is intentionally ignored by Git.

A public template is provided:

```text
@Resources\Settings.example.inc
```

---

# 2. Creating Settings.inc

After cloning or downloading ThalesHUD, navigate to:

```text
@Resources
```

You should find:

```text
Settings.example.inc
```

Create a copy and rename it to:

```text
Settings.inc
```

The final structure should contain both files:

```text
@Resources
├── Settings.example.inc
└── Settings.inc
```

Do not delete `Settings.example.inc`.

It serves as the public configuration template for the project.

---

# 3. Settings Structure

The default configuration follows this structure:

```ini
[Variables]

; ==================================================
; LOCATION
; ==================================================

LocationName=YOUR CITY
LocationRegion=YOUR REGION

Latitude=0
Longitude=0

TemperatureUnit=celsius

; ==================================================
; HWiNFO SENSOR INDEXES
; ==================================================

HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

Each section is explained below.

---

# 4. Location

The Weather module displays the configured city and region.

Example:

```ini
LocationName=CURITIBA
LocationRegion=PR
```

These values are visual labels.

They do not determine the actual weather data returned by Open-Meteo.

The geographic coordinates are responsible for that.

---

# 5. Latitude and Longitude

Weather data is retrieved using latitude and longitude.

Example:

```ini
Latitude=-25.4284
Longitude=-49.2733
```

Use the coordinates of the city or location you want the Weather module to represent.

The Weather module uses these variables when requesting data from Open-Meteo.

Example request structure:

```text
https://api.open-meteo.com/
```

No API key is required.

---

# 6. Temperature Unit

The default configuration uses:

```ini
TemperatureUnit=celsius
```

ThalesHUD v1.0.0 was designed and tested primarily with Celsius.

If you modify the Weather implementation to support another unit, update this value accordingly.

---

# 7. Audio Device

ThalesHUD does not need an audio device name.

System volume is controlled by the native Windows volume icon in the taskbar (see [TASKBAR.md](TASKBAR.md)). The Spotify module follows the Spotify player detected by WebNowPlaying.

Versions up to 1.0.0 had an `AudioDeviceName` variable in `Settings.inc`. It was never used and can be deleted from existing `Settings.inc` files.

---

# 8. HWiNFO Sensor Indexes

The System module reads hardware information exposed by HWiNFO.

The current configuration uses:

```ini
HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

These values correspond to sensor entries exposed through:

```text
Software\HWiNFO64\VSB
```

The System skin reads values such as:

```text
ValueRaw0
ValueRaw1
ValueRaw2
ValueRaw3
ValueRaw4
```

The correct indexes may vary between computers and HWiNFO configurations.

Do not assume another machine will use the same values.

## Automatic Startup

For CPU, GPU and RAM metrics to be available automatically after signing in to Windows, configure HWiNFO to start with your Windows session.

Under **Settings → General / User Interface**, enable:

- **Show Sensors on Startup**
- **Auto Start**
- **Minimize Sensors on Startup**

When **Auto Start** is enabled, HWiNFO creates a Windows Scheduled Task named:

```text
HWiNFO
```

In the configuration tested with ThalesHUD, this task uses a logon trigger with a 5-second delay:

```text
MSFT_TaskLogonTrigger
Delay: PT5S
```

This allows HWiNFO to start automatically, expose the required sensor data and remain minimized during normal Windows use.

> HWiNFO may not appear under **Task Manager → Startup apps**, because its automatic startup is handled through Windows Task Scheduler.

---

# 9. Required Sensors

ThalesHUD v1.0.0 expects five hardware values:

```text
RAM usage
CPU usage
CPU temperature
GPU temperature
GPU usage
```

The exact sensor names may differ depending on hardware.

For example, CPU temperature may appear as:

```text
CPU Package
CPU (Tctl/Tdie)
Core Temperatures
```

GPU values may differ between NVIDIA, AMD and Intel hardware.

Choose the sensor that best represents the desired metric.

---

# 10. Finding HWiNFO Sensor Indexes

Open HWiNFO and confirm that the required sensors are available.

The values used by ThalesHUD must be exposed through the HWiNFO registry interface.

The System module currently reads:

```text
RegKey=Software\HWiNFO64\VSB
```

with values based on the indexes defined in `Settings.inc`.

For example:

```ini
HWiNFOCPUUsageIndex=1
```

causes the skin to read:

```text
ValueRaw1
```

If `ValueRaw1` corresponds to CPU usage on your machine, the configuration is correct.

If it corresponds to another sensor, change the index.

---

# 11. Testing HWiNFO Values

You can inspect the HWiNFO registry values using PowerShell.

Example:

```powershell
Get-ItemProperty "HKCU:\Software\HWiNFO64\VSB"
```

Depending on the HWiNFO configuration, you may see values such as:

```text
ValueRaw0
ValueRaw1
ValueRaw2
ValueRaw3
ValueRaw4
```

Compare those values with the sensors currently displayed by HWiNFO.

This helps determine which index belongs to each metric.

---

# 12. System Module Mapping

The System module uses the variables approximately as follows:

```text
HWiNFORAMIndex
        ↓
RAM usage

HWiNFOCPUUsageIndex
        ↓
CPU usage

HWiNFOCPUTempIndex
        ↓
CPU temperature

HWiNFOGPUTempIndex
        ↓
GPU temperature

HWiNFOGPUUsageIndex
        ↓
GPU usage
```

After changing indexes, refresh:

```text
System\System.ini
```

through Rainmeter.

---

# 13. Weather Configuration

The Weather module reads:

```ini
LocationName
LocationRegion
Latitude
Longitude
TemperatureUnit
```

from:

```text
@Resources\Settings.inc
```

The module then requests weather information from Open-Meteo.

If weather information does not appear:

1. confirm your internet connection;
2. verify latitude;
3. verify longitude;
4. confirm `Settings.inc` exists;
5. refresh the Weather skin.

---

# 14. Weather Privacy

Coordinates are stored locally in:

```text
Settings.inc
```

and are intentionally excluded from Git.

This allows each user to configure their own location without modifying the public project files.

Before publishing a fork, verify that:

```text
@Resources/Settings.inc
```

is still ignored.

---

# 15. WebNowPlaying

The Audio module uses:

```text
WebNowPlaying
```

to retrieve media information.

The current implementation reads information such as:

```text
title
artist
player state
position
duration
volume
```

The module also provides playback controls.

---

# 16. Spotify Behavior

ThalesHUD was designed with Spotify as the primary media source.

The Audio module contains:

```text
@Resources\Scripts\SpotifyPlayer.lua
```

which assists with Spotify-related behavior.

Because WebNowPlaying interacts with active media sessions, another media source may occasionally become visible.

Examples:

```text
YouTube
Twitch
browser media
another player
```

If that happens, pause or close the other media source and test again.

---

# 17. Mission Data

Mission content is stored separately from the visual module.

The data file is:

```text
@Resources\Data\Mission.inc
```

This file contains the active mission and queued tasks.

It is personal data and is ignored by Git. On the first load, the Mission module creates it from:

```text
@Resources\Data\Mission.example.inc
```

Example structure:

```ini
[Variables]

MissionName=ACTIVE TASK

Goal1=NEXT TASK
Goal2=ANOTHER TASK
Goal3=
Goal4=
Goal5=
```

The visual skin is:

```text
Mission\Mission.ini
```

Avoid editing `Mission.ini` when you only want to change task content.

---

# 18. Mission Editor

Clicking:

```text
MISSION // 01
```

opens the Mission data file for editing.

The action uses:

```text
@Resources\Scripts\EditMission.ps1
```

The script opens:

```text
@Resources\Data\Mission.inc
```

in Notepad.

After editing:

1. save the file;
2. close Notepad.

The Mission module will then use the updated data.

---

# 19. Completing the Active Mission

The ACTIVE mission is interactive.

Clicking the active task marks it as completed.

The queue is automatically reorganized:

```text
Goal1 → MissionName
Goal2 → Goal1
Goal3 → Goal2
Goal4 → Goal3
Goal5 → Goal4
empty → Goal5
```

This behavior is handled by:

```text
@Resources\Scripts\Mission.lua
```

---

# 20. Completing a Queued Mission

Queued missions are also interactive.

If you click a task inside the queue, only that specific item is removed.

Example:

Before:

```text
ACTIVE
Task A

GOALS
Task B
Task C
Task D
Task E
Task F
```

If `Task D` is completed:

```text
ACTIVE
Task A

GOALS
Task B
Task C
Task E
Task F
```

The active task does not change.

The remaining items move upward automatically.

---

# 21. Editing Mission Manually

You can also edit:

```text
@Resources\Data\Mission.inc
```

manually.

Keep the following structure:

```ini
[Variables]

MissionName=
Goal1=
Goal2=
Goal3=
Goal4=
Goal5=
```

Do not remove:

```ini
[Variables]
```

Rainmeter requires this section to load the values correctly.

---

# 22. Goals Data

Goals are stored in:

```text
@Resources\Data\Goals.inc
```

Like `Mission.inc`, it is ignored by Git and created on the first load from `Goals.example.inc`.

The current version organizes goals into two categories:

```text
PERSONAL
PROJECTS
```

The visual module is:

```text
Goals\Goals.ini
```

---

# 23. Goals Editor

Click:

```text
GOALS // 01
```

to open the Goals data file.

The action uses:

```text
@Resources\Scripts\EditGoals.ps1
```

After editing:

1. save the file;
2. close Notepad.

---

# 24. Completing Goals

Goals can be clicked directly.

When a goal is completed, the remaining items in that category are reorganized automatically.

This behavior is handled by:

```text
@Resources\Scripts\Goals.lua
```

The visual structure remains unchanged.

---

# 25. Editing Goals Manually

You can manually edit:

```text
@Resources\Data\Goals.inc
```

Keep the expected variable structure intact.

Do not remove the:

```ini
[Variables]
```

section.

---

# 26. Clock Module

The Clock module does not require machine-specific configuration.

It uses Windows system time.

The skin is:

```text
Clock\Clock.ini
```

If the displayed time is incorrect, verify Windows date, time and timezone settings first.

---

# 27. Celestial Module

The Celestial module provides decorative astronomical information.

The skin is:

```text
Celestial\Celestial.ini
```

Its purpose is primarily visual and thematic.

It does not require the same machine-specific configuration as Weather or System.

---

# 28. Orbit Module

The Orbit module provides the central orbital visualization.

The skin is:

```text
Orbit\Orbit.ini
```

It is primarily a visual component and does not require local configuration.

---

# 29. Font

ThalesHUD uses:

```text
Rajdhani
```

The skin files reference the font through variables such as:

```ini
FontName=Rajdhani
```

and:

```ini
FontFace=#FontName#
```

Install Rajdhani before troubleshooting layout differences.

A fallback font may change:

- text width;
- alignment;
- spacing;
- module dimensions.

---

# 30. Display Resolution

The reference layout was created for:

```text
1920 × 1080
```

Other resolutions may require manual repositioning.

Rainmeter skin positions are not universally identical between:

- resolutions;
- scaling levels;
- monitor layouts.

The modules themselves can still function normally.

---

# 31. Windows Scaling

The reference environment uses standard Windows scaling.

If your system uses:

```text
125%
150%
175%
```

or another value, some visual spacing may differ.

If necessary, reposition the skins manually.

---

# 32. Wallpaper

The reference wallpaper is stored in:

```text
assets\wallpapers
```

The original ThalesHUD wallpaper uses:

```text
1920 × 1080
16:9
```

If your display uses another aspect ratio, Windows may crop the image.

Choose the background fit option that works best for your display.

---

# 33. Taskbar Configuration

Taskbar customization is not controlled by Rainmeter.

It uses:

```text
Windhawk
Windows 11 Taskbar Styler
DockLike
```

Detailed configuration is documented separately:

[TASKBAR.md](TASKBAR.md)

---

# 34. Local Configuration Philosophy

ThalesHUD separates:

```text
reusable code
```

from:

```text
machine-specific configuration
```

Whenever possible, avoid placing personal or hardware-specific values directly inside:

```text
*.ini
*.lua
*.ps1
```

Prefer storing configurable values in:

```text
@Resources\Settings.inc
```

when appropriate.

---

# 35. Git and Settings.inc

The project `.gitignore` contains:

```gitignore
@Resources/Settings.inc
@Resources/Data/Mission.inc
@Resources/Data/Goals.inc
```

This prevents local settings, missions and goals from being committed. The repository only keeps the `*.example.inc` templates.

You can verify this using:

```powershell
git check-ignore -v "@Resources/Settings.inc"
```

Expected output should reference:

```text
.gitignore
```

---

# 36. Updating the Public Template

If a future version introduces a new local configuration variable, update:

```text
@Resources\Settings.example.inc
```

Example:

```ini
NewSetting=YOUR VALUE
```

Then document the new variable here.

Do not add your personal value to the public template.

---

# 37. Safe Configuration Workflow

Recommended workflow:

```text
Settings.example.inc
        ↓
copy
        ↓
Settings.inc
        ↓
configure local values
        ↓
test
        ↓
keep Settings.inc outside Git
```

This keeps the repository reusable.

---

# 38. After Changing Configuration

After modifying `Settings.inc`, refresh the affected skin.

For example:

```text
Weather settings changed
        ↓
Refresh Weather.ini
```

or:

```text
HWiNFO indexes changed
        ↓
Refresh System.ini
```

You can also use:

```text
Rainmeter → Refresh all
```

---

# 39. Backup

The public repository is not a backup of:

```text
Settings.inc
```

because that file is intentionally ignored.

If you want to preserve your local settings across a Windows reinstall, create a private backup of:

```text
@Resources\Settings.inc
```

Do not publish that backup without reviewing its contents.

---

# 40. Security

Before committing changes, check for:

- passwords;
- tokens;
- API keys;
- private paths;
- personal information;
- machine-specific identifiers.

A useful command is:

```powershell
git diff --cached
```

Review what will be committed before pushing.

---

# 41. Recommended Configuration Order

For a new installation:

```text
1. Install dependencies
2. Install Rajdhani
3. Create Settings.inc
4. Configure location
5. Configure audio device
6. Configure HWiNFO
7. Enable HWiNFO automatic startup
8. Configure WebNowPlaying
9. Load Rainmeter modules
10. Configure Windhawk
11. Apply wallpaper
12. Position modules
```

---

# 42. Configuration Checklist

Before considering the setup complete:

```text
[ ] Settings.inc created
[ ] Location configured
[ ] Coordinates configured
[ ] Audio device configured
[ ] HWiNFO indexes configured
[ ] HWiNFO automatic startup enabled
[ ] HWiNFO sensors working after Windows login
[ ] WebNowPlaying working
[ ] Mission editable
[ ] Mission completion working
[ ] Goals editable
[ ] Goals completion working
[ ] Weather working
[ ] System metrics working
[ ] Font installed
[ ] Taskbar configured
[ ] Wallpaper applied
```

---

# 43. Troubleshooting

If something does not work, see:

[TROUBLESHOOTING.md](TROUBLESHOOTING.md)

For installation:

[INSTALLATION.md](INSTALLATION.md)

For taskbar configuration:

[TASKBAR.md](TASKBAR.md)

---

## ThalesHUD v1.0.0

Configuration complete.