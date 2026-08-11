# ThalesHUD Installation

🌐 Languages: [English](INSTALLATION.md) | [Português](INSTALLATION.pt-BR.md)

This guide explains how to install **ThalesHUD** on Windows 11.

The goal is to make the desktop fully reproducible even after a clean Windows installation, without depending on developer-specific paths, files or settings.

> ThalesHUD was developed and tested on Windows 11.

---

## 1. Expected Result

After installation, your desktop can include:

- Rainmeter clock and date;
- CPU, GPU and RAM monitoring;
- weather information;
- astronomical information;
- orbital visualization;
- Spotify information and controls;
- interactive Mission queue;
- interactive Goals module;
- customized Windows 11 taskbar;
- centered floating dock;
- wallpaper designed for the HUD layout.

Reference desktop:

![ThalesHUD Desktop](../assets/screenshots/thaleshud-desktop-v1.png)

---

# 2. Dependencies

Before installing ThalesHUD, prepare:

- Rainmeter;
- Rajdhani font;
- HWiNFO;
- WebNowPlaying;
- Windhawk.

Windows PowerShell is also used by Mission and Goals, but it is already included with Windows.

---

# 3. Install Rainmeter

Install the latest stable version of Rainmeter.

Open Rainmeter at least once so Windows creates its skin directories.

The skin directory is normally located inside Documents:

```text
Rainmeter\Skins
```

Do not assume an absolute path such as:

```text
C:\Users\username\Documents\Rainmeter\Skins
```

because Windows may use:

- another username;
- OneDrive;
- `Documents`;
- a localized Documents folder;
- another redirected personal folder.

---

# 4. Install Rajdhani

ThalesHUD uses:

```text
Rajdhani
```

Install the Rajdhani font family before loading the skins.

If Rainmeter was already running, restarting it after installing the font is recommended.

---

# 5. Download ThalesHUD

You can obtain the project in two ways.

## Option A — Git

Clone the repository:

```powershell
git clone https://github.com/thalespinheiro11/ThalesHUD.git
```

## Option B — GitHub ZIP

On GitHub:

1. open the ThalesHUD repository;
2. click `Code`;
3. choose `Download ZIP`;
4. extract the archive.

---

# 6. Install the Skin

Copy the:

```text
ThalesHUD
```

folder into the Rainmeter skins directory.

The final structure should look similar to:

```text
Rainmeter
└── Skins
    └── ThalesHUD
        ├── @Resources
        ├── Audio
        ├── Celestial
        ├── Clock
        ├── Goals
        ├── Mission
        ├── Orbit
        ├── System
        └── Weather
```

Then:

1. open Rainmeter;
2. click **Refresh all**;
3. confirm that `ThalesHUD` appears in the skin list.

---

# 7. Create Local Configuration

The file:

```text
@Resources\Settings.inc
```

is not included in Git.

This is intentional.

It contains settings specific to each computer.

The project provides:

```text
@Resources\Settings.example.inc
```

Copy that file and rename the copy to:

```text
Settings.inc
```

The structure should become:

```text
@Resources
├── Data
├── Scripts
├── Settings.example.inc
└── Settings.inc
```

There is no need to modify `Settings.example.inc`.

---

# 8. Configure Location

Open:

```text
@Resources\Settings.inc
```

Find:

```ini
LocationName=YOUR CITY
LocationRegion=YOUR REGION

Latitude=0
Longitude=0

TemperatureUnit=celsius
```

Replace the values with your location.

Example:

```ini
LocationName=CURITIBA
LocationRegion=PR

Latitude=-25.4284
Longitude=-49.2733

TemperatureUnit=celsius
```

Coordinates are used by modules that require geographic information.

---

# 9. Configure Weather

The Weather module uses **Open-Meteo**.

No API key is required.

After configuring latitude and longitude in:

```text
Settings.inc
```

load:

```text
ThalesHUD\Weather\Weather.ini
```

If location or temperature is incorrect, see:

```text
TROUBLESHOOTING.md
```

---

# 10. Configure HWiNFO

The System module uses data provided by HWiNFO.

Install and open HWiNFO.

ThalesHUD expects sensor values to be available through the Windows Registry.

The indexes are configured in:

```text
@Resources\Settings.inc
```

Example:

```ini
HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

These are examples only.

Indexes may vary between systems.

Configure values equivalent to:

- RAM usage;
- CPU usage;
- CPU temperature;
- GPU temperature;
- GPU usage.

Then load:

```text
ThalesHUD\System\System.ini
```

Confirm that the values update correctly.

Detailed sensor configuration is covered in:

```text
CONFIGURATION.md
```

### HWiNFO Automatic Startup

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

# 11. Configure WebNowPlaying

The Audio module uses:

```text
WebNowPlaying
```

to receive media information.

Install WebNowPlaying according to its project instructions.

Depending on how Spotify is being used, the corresponding browser/player integration may also be required.

Then load:

```text
ThalesHUD\Audio\Audio.ini
```

The module should display:

- track;
- artist;
- progress;
- elapsed time;
- total duration;
- playback state;
- volume.

Controls should also work:

- previous;
- play / pause;
- next.

If browser media is shown instead of Spotify, see:

```text
TROUBLESHOOTING.md
```

---

# 12. Configure Audio Device

Open:

```text
@Resources\Settings.inc
```

Find:

```ini
AudioDeviceName=YOUR AUDIO DEVICE
```

Replace it with the device name shown by Windows.

Example:

```ini
AudioDeviceName=MY HEADPHONES
```

Do not hardcode personal device names directly into module `.ini` files.

---

# 13. Mission

Load:

```text
ThalesHUD\Mission\Mission.ini
```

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

## Interactions

Click the active mission to complete it.

When completed:

```text
Goal1
```

is automatically promoted to:

```text
MissionName
```

The remaining items move up and the last slot becomes empty.

You can also click any individual queued item to complete only that task.

To edit the queue manually, click:

```text
MISSION // 01
```

The data file opens in Notepad.

Save and close the editor to apply changes.

---

# 14. Goals

Load:

```text
ThalesHUD\Goals\Goals.ini
```

Data is stored in:

```text
@Resources\Data\Goals.inc
```

The available categories are:

```text
PERSONAL
PROJECTS
```

Click an item to mark it as completed and remove it.

To edit the list, click:

```text
GOALS // 01
```

Edit the file in Notepad, save and close it.

---

# 15. Load the Modules

Load the following Rainmeter skins:

```text
ThalesHUD\Clock\Clock.ini
ThalesHUD\System\System.ini
ThalesHUD\Weather\Weather.ini
ThalesHUD\Celestial\Celestial.ini
ThalesHUD\Orbit\Orbit.ini
ThalesHUD\Audio\Audio.ini
ThalesHUD\Mission\Mission.ini
ThalesHUD\Goals\Goals.ini
```

Position them as desired.

The original layout places system/world information on the left and personal/interactive modules on the right.

The center remains open for the wallpaper and desktop workspace.

---

# 16. Install the Wallpaper

The official v1 wallpaper is included at:

```text
assets\wallpapers\thaleshud-cosmic-01.png
```

Resolution:

```text
1920 × 1080
16:9
```

It was designed with lower-detail side areas to improve HUD readability.

Using this wallpaper is optional.

When choosing another one, wallpapers with low-detail edges generally work better with the original layout.

---

# 17. Install Windhawk

Install Windhawk.

Windhawk is only required for the customized taskbar.

Rainmeter and the ThalesHUD modules will continue to work without it.

In Windhawk, install:

```text
Windows 11 Taskbar Styler
```

The original ThalesHUD taskbar is based on the DockLike theme.

---

# 18. Configure the Taskbar

The taskbar setup contains several specific settings and is documented separately.

See:

```text
TASKBAR.md
```

That document explains how to reproduce:

- floating dock;
- application container;
- system tray container;
- Wi-Fi;
- volume;
- hidden clock/date;
- hidden language indicator;
- compact running indicators;
- spacing;
- borders;
- transparency;
- positioning.

---

# 19. Recommended Taskbar Organization

Avoid pinning too many applications.

The original layout keeps only frequently used apps in the dock.

Administrative or occasional tools do not need permanent space.

Application icons can remain in their original colors.

ThalesHUD v1 does not require a custom icon pack.

This avoids manual maintenance whenever a new app is added.

---

# 20. Apply the Layout

After loading the modules:

1. apply the wallpaper;
2. place system modules on the left;
3. place Audio, Mission and Goals on the right;
4. keep the center mostly clear;
5. configure the taskbar;
6. adjust spacing for your resolution.

Reference layout:

![ThalesHUD Desktop](../assets/screenshots/thaleshud-desktop-v1.png)

---

# 21. Restart Windows

After completing the setup, restart Windows.

After login, confirm:

- Rainmeter started;
- modules loaded;
- HWiNFO started automatically;
- HWiNFO is providing data;
- Weather works;
- Spotify information appears;
- Mission works;
- Goals works;
- Windhawk applied the taskbar.

If the HWiNFO metrics do not appear but start working after opening HWiNFO manually, review the **HWiNFO Automatic Startup** section above.

---

# 22. Final Checklist

```text
[ ] Rainmeter installed
[ ] Rajdhani installed
[ ] ThalesHUD installed
[ ] Settings.inc created
[ ] Location configured
[ ] Weather working
[ ] HWiNFO installed
[ ] HWiNFO automatic startup enabled
[ ] Sensors configured
[ ] System working after Windows login
[ ] WebNowPlaying installed
[ ] Spotify working
[ ] Mission working
[ ] Goals working
[ ] Wallpaper applied
[ ] Windhawk installed
[ ] Taskbar Styler installed
[ ] Dock configured
[ ] Tray configured
[ ] Windows clock hidden
[ ] Keyboard language indicator hidden
[ ] Final layout organized
```

---

# 23. After Reinstalling Windows

If you used ThalesHUD before formatting your PC, the recovery process is:

```text
Windows
   ↓
Dependencies
   ↓
ThalesHUD
   ↓
Settings.inc
   ↓
HWiNFO
   ↓
HWiNFO Auto Start
   ↓
WebNowPlaying
   ↓
Rainmeter
   ↓
Windhawk
   ↓
Wallpaper
   ↓
Desktop restored
```

You do not need to rebuild the modules manually.

The repository contains the code required to reproduce the interface.

---

# 24. Related Documentation

Configuration:

[CONFIGURATION.md](CONFIGURATION.md)

Taskbar:

[TASKBAR.md](TASKBAR.md)

Troubleshooting:

[TROUBLESHOOTING.md](TROUBLESHOOTING.md)

Back to the main page:

[README](../README.md)

---

## ThalesHUD v1.0.0

Minimal. Functional. Reproducible.