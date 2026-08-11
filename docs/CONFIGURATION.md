# ThalesHUD Configuration

🌐 Languages: [English](CONFIGURATION.md) | [Português](CONFIGURATION.pt-BR.md)

This document describes the main ThalesHUD settings after installation.

For the complete installation process, see:

[INSTALLATION.md](INSTALLATION.md)

---

# 1. Configuration Files

ThalesHUD separates application code from local machine settings.

The public template is:

```text
@Resources\Settings.example.inc
```

The configuration used by your computer is:

```text
@Resources\Settings.inc
```

`Settings.inc` is not tracked by Git.

This keeps machine-specific settings outside the public repository.

---

# 2. Creating Settings.inc

Inside:

```text
ThalesHUD\@Resources
```

copy:

```text
Settings.example.inc
```

and rename the copy to:

```text
Settings.inc
```

The structure should become:

```text
@Resources/
├── Data/
├── Scripts/
├── Settings.example.inc
└── Settings.inc
```

Do not rename or remove `Settings.example.inc`.

---

# 3. Settings.inc Structure

The default configuration contains:

```ini
[Variables]

LocationName=YOUR CITY
LocationRegion=YOUR REGION

Latitude=0
Longitude=0

TemperatureUnit=celsius

AudioDeviceName=YOUR AUDIO DEVICE

HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

---

# 4. Location

Configure:

```ini
LocationName=
LocationRegion=
Latitude=
Longitude=
```

Example:

```ini
LocationName=CURITIBA
LocationRegion=PR

Latitude=-25.4284
Longitude=-49.2733
```

Latitude and longitude are used by modules that require geographic information.

Use decimal coordinates.

---

# 5. Temperature Unit

The default configuration is:

```ini
TemperatureUnit=celsius
```

The current version was primarily developed and tested using Celsius.

---

# 6. Weather

The Weather module is located at:

```text
Weather\Weather.ini
```

It uses Open-Meteo.

No API key is required.

Coordinates are loaded from:

```text
@Resources\Settings.inc
```

After changing your location:

1. save `Settings.inc`;
2. open Rainmeter;
3. refresh `Weather`;
4. confirm the new location and temperature.

---

# 7. System

The module:

```text
System\System.ini
```

displays hardware information.

The current version monitors:

```text
RAM
CPU Usage
CPU Temperature
GPU Usage
GPU Temperature
```

Sensor data is provided by HWiNFO.

---

# 8. HWiNFO Integration

ThalesHUD reads values published by HWiNFO through the Windows Registry.

The current version uses:

```text
Software\HWiNFO64\VSB
```

Values read by `System.ini` follow this format:

```text
ValueRaw0
ValueRaw1
ValueRaw2
...
```

This is why `Settings.inc` contains configurable indexes.

Example:

```ini
HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

The correct indexes may vary between computers and HWiNFO configurations.

Do not assume another machine will use the same values.

---

# 9. Required Sensors

Configure HWiNFO values equivalent to:

```text
RAM Usage
CPU Total Usage
CPU Temperature
GPU Temperature
GPU Usage
```

Then associate each published position with the corresponding index in:

```text
Settings.inc
```

Conceptual example:

```text
ValueRaw0 → RAM
ValueRaw1 → CPU Usage
ValueRaw2 → CPU Temperature
ValueRaw3 → GPU Temperature
ValueRaw4 → GPU Usage
```

which results in:

```ini
HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

---

# 10. Testing System

After configuring the sensors:

1. keep HWiNFO running;
2. refresh `System.ini`;
3. generate some system load;
4. observe CPU and GPU values;
5. confirm that the readings change.

Values that remain permanently at zero usually indicate an incorrect index or a value that is not being published by HWiNFO.

---

# 11. Audio

The Audio module is located at:

```text
Audio\Audio.ini
```

It uses WebNowPlaying to receive media information.

It can display:

```text
Track
Artist
Progress
Position
Duration
Volume
Playback State
```

It also provides controls for:

```text
Previous
Play / Pause
Next
```

---

# 12. WebNowPlaying

WebNowPlaying must be installed and working before the Audio module can receive media information.

If no media source is available, the module may remain without playback information.

The exact integration depends on the player and how the media is being played.

---

# 13. Spotify

The current implementation contains additional logic in:

```text
@Resources\Scripts\SpotifyPlayer.lua
```

This script assists the Spotify-related behavior of the Audio module.

After configuring WebNowPlaying:

1. open Spotify;
2. play a song;
3. refresh `Audio.ini`;
4. confirm track and artist;
5. test Play/Pause;
6. test Previous;
7. test Next.

---

# 14. Audio Device

The audio device can be configured in:

```ini
AudioDeviceName=YOUR AUDIO DEVICE
```

Use the device name recognized by Windows.

Avoid hardcoding your personal device name inside `Audio.ini`.

Machine-specific configuration should remain in:

```text
Settings.inc
```

---

# 15. Mission

Mission data is stored in:

```text
@Resources\Data\Mission.inc
```

Structure:

```ini
[Variables]

MissionName=SETUP THALESHUD

Goal1=CUSTOMIZE SYSTEM
Goal2=CONFIGURE WEATHER
Goal3=CONFIGURE SPOTIFY
Goal4=CHOOSE WALLPAPER
Goal5=
```

`MissionName` represents the active task.

`Goal1` through `Goal5` represent the queue.

---

# 16. Completing the Active Mission

Click the task displayed under:

```text
ACTIVE
```

The current mission is removed.

The queue then moves forward automatically:

```text
Goal1 → MissionName
Goal2 → Goal1
Goal3 → Goal2
Goal4 → Goal3
Goal5 → Goal4
empty → Goal5
```

This allows the module to work as a small execution queue.

---

# 17. Completing a Task Out of Order

Items inside `GOALS` are also clickable.

When clicking a specific queued task:

1. only that task is removed;
2. the tasks below move up;
3. the ACTIVE mission remains unchanged.

---

# 18. Editing Mission

Click:

```text
MISSION // 01
```

The script:

```text
@Resources\Scripts\EditMission.ps1
```

opens the data file in Notepad.

After editing:

1. save;
2. close Notepad;
3. the module is refreshed.

---

# 19. Goals

Longer-term goals are stored in:

```text
@Resources\Data\Goals.inc
```

The current version uses:

```text
PERSONAL
PROJECTS
```

Example:

```ini
[Variables]

Personal1=ADD YOUR PERSONAL GOAL
Personal2=
Personal3=
Personal4=

Project1=ADD YOUR PROJECT GOAL
Project2=
Project3=
Project4=
```

---

# 20. Completing Goals

Click directly on a goal to remove it.

The remaining items are automatically compacted so empty spaces are not left between goals.

---

# 21. Editing Goals

Click:

```text
GOALS // 01
```

The script:

```text
@Resources\Scripts\EditGoals.ps1
```

opens the data file in Notepad.

After saving and closing the editor, the module is refreshed.

---

# 22. Clock

The module is located at:

```text
Clock\Clock.ini
```

It uses the time and date provided by Windows.

No external API is required.

---

# 23. Celestial

The module is located at:

```text
Celestial\Celestial.ini
```

It provides astronomical information in a compact presentation designed to match the rest of the HUD.

Shared geographic settings should remain in `Settings.inc`.

---

# 24. Orbit

The module is located at:

```text
Orbit\Orbit.ini
```

Its purpose is primarily visual.

It complements the astronomical section without requiring additional user configuration in the default setup.

---

# 25. Font

The visual identity of ThalesHUD v1 uses:

```text
Rajdhani
```

Modules normally define:

```ini
FontName=Rajdhani
```

and later:

```ini
FontFace=#FontName#
```

Changing `FontName` allows another typeface to be tested.

Keep in mind that changing fonts can affect element width, height and alignment.

---

# 26. Visual Customization

The `.ini` files can be customized to change:

- colors;
- transparency;
- size;
- typography;
- spacing;
- alignment;
- position;
- text.

Before significantly modifying a module, keep a working copy or use Git to track your changes.

---

# 27. Paths

Avoid absolute paths such as:

```text
C:\Users\Name\...
```

Prefer Rainmeter resources, environment variables or relative paths.

ThalesHUD was structured this way so it can continue working regardless of the Windows username or whether Documents is redirected through OneDrive.

---

# 28. Private Configuration

Do not place the following in tracked source files:

- passwords;
- tokens;
- private API keys;
- personal paths;
- unnecessary machine-specific information;
- credentials.

When a setting is specific to one computer, use:

```text
Settings.inc
```

This file is excluded through `.gitignore`.

---

# 29. Applying Changes

After modifying `.ini` or `.inc` files:

1. save the file;
2. refresh the corresponding Rainmeter skin.

Some interactive modules already trigger refreshes automatically.

---

# 30. Related Documentation

Installation:

[INSTALLATION.md](INSTALLATION.md)

Taskbar:

[TASKBAR.md](TASKBAR.md)

Troubleshooting:

[TROUBLESHOOTING.md](TROUBLESHOOTING.md)

Main page:

[README](../README.md)

---

## ThalesHUD v1.0.0

Portable, simple and reproducible configuration.