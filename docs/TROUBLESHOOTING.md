# Troubleshooting — ThalesHUD

🌐 Languages: [English](TROUBLESHOOTING.md) | [Português](TROUBLESHOOTING.pt-BR.md)

This document covers common issues that may occur while installing, configuring or using **ThalesHUD v1.0.0**.

Also see:

- [Installation](INSTALLATION.md)
- [Configuration](CONFIGURATION.md)
- [Taskbar](TASKBAR.md)

---

# 1. ThalesHUD Does Not Appear in Rainmeter

Confirm that the project folder is inside the Rainmeter skins directory.

Expected structure:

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
3. look for `ThalesHUD`.

If it still does not appear, restart Rainmeter.

---

# 2. Text Looks Different

ThalesHUD uses:

```text
Rajdhani
```

Confirm that the font is installed in Windows.

After installing it:

1. close Rainmeter;
2. open Rainmeter again;
3. refresh the skins.

A fallback font can change dimensions, spacing and alignment.

---

# 3. Settings.inc Does Not Exist

This is expected on a new installation.

The file:

```text
@Resources\Settings.inc
```

is intentionally not tracked by Git.

Copy:

```text
@Resources\Settings.example.inc
```

and rename the copy to:

```text
Settings.inc
```

Then configure the values for your computer.

---

# 4. Weather Does Not Show My Location

Open:

```text
@Resources\Settings.inc
```

Confirm:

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

Then refresh:

```text
Weather\Weather.ini
```

---

# 5. Weather Does Not Show Temperature

Check whether:

- latitude is correct;
- longitude is correct;
- an internet connection is available;
- `Settings.inc` exists.

The Weather module uses Open-Meteo and does not require an API key.

If the service is temporarily unavailable, try refreshing the skin again later.

---

# 6. System Displays Zero or Empty Values

The System module depends on values provided by HWiNFO.

Confirm that:

1. HWiNFO is installed;
2. the required sensors are available;
3. their values are being published;
4. the indexes in `Settings.inc` are correct.

Example:

```ini
HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

These indexes may vary between computers.

## Values Work After Opening HWiNFO Manually

If the System values work after manually opening HWiNFO but remain empty after restarting or signing in to Windows, the problem is probably HWiNFO automatic startup.

Under:

```text
HWiNFO → Settings → General / User Interface
```

enable:

- **Show Sensors on Startup**
- **Auto Start**
- **Minimize Sensors on Startup**

After enabling **Auto Start**, HWiNFO should create a Windows Scheduled Task named:

```text
HWiNFO
```

In the configuration tested with ThalesHUD, this task uses:

```text
MSFT_TaskLogonTrigger
Delay: PT5S
```

This means HWiNFO starts automatically five seconds after Windows logon.

### Why HWiNFO Does Not Appear in Startup Apps

HWiNFO may not appear under:

```text
Task Manager → Startup apps
```

This is expected when HWiNFO uses Windows Task Scheduler for automatic startup.

The absence of HWiNFO from the Startup apps list does not necessarily mean that automatic startup is disabled.

### Check the Scheduled Task

Open PowerShell and run:

```powershell
Get-ScheduledTask |
    Where-Object {
        $_.TaskName -match "HWiNFO" -or
        $_.TaskPath -match "HWiNFO"
    } |
    Select-Object TaskName, TaskPath, State
```

A working configuration may return:

```text
TaskName TaskPath State
-------- -------- -----
HWiNFO   \        Ready
```

`Ready` means the task is enabled and waiting for its trigger.

To inspect the trigger:

```powershell
Get-ScheduledTask -TaskName "HWiNFO" |
    Select-Object -ExpandProperty Triggers |
    Select-Object `
        @{Name="Type";Expression={$_.CimClass.CimClassName}},
        Enabled,
        Delay,
        UserId
```

In the configuration tested with ThalesHUD, the expected result includes:

```text
Type                  Enabled Delay
----                  ------- -----
MSFT_TaskLogonTrigger True    PT5S
```

`PT5S` represents a five-second delay.

### Test the Task Without Restarting Windows

You can manually start the scheduled task with:

```powershell
Start-ScheduledTask -TaskName "HWiNFO"
```

Then refresh:

```text
System\System.ini
```

If the System values appear, the HWiNFO integration itself is working.

The remaining issue is related to automatic startup.

---

# 7. CPU or GPU Values Are Incorrect

This usually means an index points to the wrong sensor.

Check which values are being published as:

```text
ValueRaw0
ValueRaw1
ValueRaw2
...
```

Then associate each sensor with the corresponding index in:

```text
Settings.inc
```

Do not blindly copy sensor indexes from another computer.

---

# 8. Temperature Appears Instead of CPU/GPU Usage

This also indicates an incorrect sensor index.

For example, if:

```text
ValueRaw1
```

contains a temperature but your configuration says:

```ini
HWiNFOCPUUsageIndex=1
```

the HUD will display the wrong value.

Correct the association in `Settings.inc`.

---

# 9. Spotify Information Does Not Appear

The Audio module depends on WebNowPlaying.

Confirm that:

1. WebNowPlaying is installed;
2. the media integration is working;
3. media is currently playing;
4. `Audio.ini` is loaded.

Then refresh:

```text
Audio\Audio.ini
```

---

# 10. Another Media Source Appears Instead of Spotify

WebNowPlaying may detect another active media source.

Examples include:

- YouTube;
- Twitch;
- browser media;
- another media player.

Pause or close other media sources and test again.

The current version also includes logic in:

```text
@Resources\Scripts\SpotifyPlayer.lua
```

to assist the module behavior.

---

# 11. Play/Pause Works but Track or Artist Does Not Appear

This may indicate that media commands are reaching Windows while WebNowPlaying metadata is unavailable.

Check the WebNowPlaying installation and integration.

Then restart:

```text
Spotify
Rainmeter
```

and test again.

---

# 12. Mission Displays #MISSIONNAME#

If you see values such as:

```text
#MISSIONNAME#
#Goal1#
#Goal2#
```

Rainmeter could not correctly load the module variables.

Confirm that this file exists:

```text
@Resources\Data\Mission.inc
```

and contains:

```ini
[Variables]
```

followed by the required variables.

Then refresh:

```text
Mission\Mission.ini
```

---

# 13. Mission Lost Its Formatting After Editing

Do not modify:

```text
Mission.ini
```

when you only want to change your tasks.

Mission data is stored in:

```text
@Resources\Data\Mission.inc
```

Use the integrated editor by clicking:

```text
MISSION // 01
```

or edit only the data file.

---

# 14. Clicking MISSION // 01 Briefly Opens a Terminal Window

The editor uses PowerShell to open the Mission data file.

A terminal window may briefly appear while the script runs.

The expected behavior is for Notepad to open afterward.

If it does not, confirm that this file exists:

```text
@Resources\Scripts\EditMission.ps1
```

---

# 15. I Edited Mission but Nothing Changed

After editing:

1. save the file;
2. close Notepad.

The module should refresh its data.

If it does not, manually refresh the skin through Rainmeter.

---

# 16. I Clicked the ACTIVE Mission and It Disappeared

This is expected behavior.

When the active mission is completed:

```text
Goal1 → MissionName
Goal2 → Goal1
Goal3 → Goal2
Goal4 → Goal3
Goal5 → Goal4
empty → Goal5
```

The next queued task automatically becomes the active mission.

---

# 17. I Want to Complete a Mission Out of Order

Click directly on the desired item inside the Mission module's queued goals.

Only that item will be removed.

The items below it move up automatically.

The ACTIVE mission remains unchanged.

---

# 18. Mission Has No Active Task

This can happen after the entire queue has been completed.

Click:

```text
MISSION // 01
```

and add new tasks.

---

# 19. Goals Displays Incorrect Values

Check:

```text
@Resources\Data\Goals.inc
```

The current version uses the categories:

```text
PERSONAL
PROJECTS
```

Then refresh:

```text
Goals\Goals.ini
```

---

# 20. I Clicked a Goal and It Disappeared

This is expected.

Clicking a goal marks it as completed.

The remaining goals are automatically reorganized.

---

# 21. I Only Want to Edit Goals

Click:

```text
GOALS // 01
```

The data file will open for editing.

Save and close it after making your changes.

---

# 22. The Taskbar Returned to Normal

Check whether:

1. Windhawk is running;
2. Windows 11 Taskbar Styler is enabled;
3. the selected theme is `DockLike`;
4. the Control Styles are still configured.

See:

[TASKBAR.md](TASKBAR.md)

---

# 23. DockLike Does Not Match the Screenshot

Selecting only `DockLike` does not reproduce the ThalesHUD look.

The reference configuration uses:

```text
Theme: DockLike
Style Constants: 4
Control Styles: 2
```

The easiest way to apply it is to import:

```text
windhawk\windows-11-taskbar-styler.reg
```

Details in [TASKBAR.md](TASKBAR.md).

---

# 24. The Taskbar Looks Wrong After a Windows Update

Windows 11 Taskbar Styler modifies internal Windows UI elements.

Windows updates may change those elements.

Try:

1. updating Windhawk;
2. updating Windows 11 Taskbar Styler;
3. restarting Windows Explorer;
4. checking the Control Styles.

If necessary, temporarily disable the mod.

---

# 25. The Taskbar Became Unusable

You do not need to reinstall Windows.

Open Windhawk and disable:

```text
Windows 11 Taskbar Styler
```

The taskbar should return to its standard Windows behavior.

Correct the configuration before enabling the mod again.

---

# 26. The Dock Is Not Centered

Confirm that the selected theme is `DockLike`.

The DockLike theme centers the dock by itself. Do not add structural styles (`ColumnDefinitions`, `Grid.Column`, `Margin` or `Width` on `Taskbar.TaskbarFrame`): with Taskbar Styler 1.11 or newer they hide the system tray.

The distance between the dock and the tray is controlled by the style constant:

```text
TrayGap=6
```

---

# 27. The Containers Do Not Look Like They Are Floating

Confirm the style constants:

```text
DockTopGap=1
DockBottomGap=4
```

The four-pixel bottom gap creates the visual separation between the dock and the edge of the display.

---

# 28. The Border Is Too Bright

The reference configuration uses:

```text
BorderThickness=1
BorderBrush=#40FFFFFF
```

Avoid fully opaque white if you want to reproduce the original appearance.

---

# 29. The Dock Background Is Too Dark

The reference configuration uses the style constant:

```text
DockBackground=<SolidColorBrush Color="#CC111111" />
```

The `CC` prefix is the transparency. Lower it (for example `99`) for a lighter background.

---

# 30. Application Running Indicators Are Too Large

Check the target:

```text
Taskbar.TaskListLabeledButtonPanel@RunningIndicatorStates > Rectangle#RunningIndicator
```

and the styles:

```text
Height=2
Width=6
Width@ActiveRunningIndicator=10
Fill=#BFFFFFFF
Fill@ActiveRunningIndicator=#FFFFFFFF
RadiusX=1
RadiusY=1
```

---

# 31. The System Tray Disappeared (no ^, Wi-Fi, Volume or Clock)

With Windows 11 Taskbar Styler 1.11 or newer, the DockLike theme places the tray inside the taskbar frame.

Control Styles that change `Margin`, `Padding`, `Width`, `Background`, `Grid.Column` or `ColumnDefinitions` of the taskbar frame or the tray make the whole tray disappear. The v1.0.0 configuration had several of those.

Fix:

1. disable Windows 11 Taskbar Styler in Windhawk;
2. import `windhawk\windows-11-taskbar-styler.reg`;
3. enable the mod again.

If the tray is still missing, import `windhawk\recuperacao-docklike-puro.reg` the same way.

To confirm the cause, disable the mod: if the tray comes back, the problem is the Styler configuration.

The language indicator is controlled by **Taskbar tray system icon tweaks** (`windhawk\taskbar-tray-system-icon-tweaks.reg`).

---

# 32. The Wallpaper Is Cropped

The original wallpaper uses:

```text
1920 × 1080
16:9
```

Windows may crop it on another resolution or aspect ratio.

Try another Windows background fit option or use a wallpaper designed for your monitor resolution.

---

# 33. Modules Are in Different Positions

Rainmeter skin positions can depend on:

- resolution;
- Windows display scaling;
- monitor;
- number of monitors;
- monitor arrangement.

The reference layout was created at:

```text
1920 × 1080
```

Reposition the modules as necessary.

---

# 34. I Reinstalled Windows

ThalesHUD was structured specifically to make this scenario easier.

Follow:

[INSTALLATION.md](INSTALLATION.md)

Recommended recovery order:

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
Layout
```

---

# 35. Settings.inc Is Missing After Cloning from GitHub

This is expected.

`Settings.inc` is intentionally excluded from Git.

Create it again from:

```text
Settings.example.inc
```

This prevents machine-specific configuration from being distributed with the project.

---

# 36. I Changed Something and Want to Undo It

If the project is under Git version control, first run:

```powershell
git status
```

Before discarding any changes, check exactly which files were modified.

Avoid deleting or overwriting files before understanding what will be lost.

---

# 37. HWiNFO Does Not Appear in Startup Apps

This can be normal.

When **Auto Start** is enabled, HWiNFO can use a Windows Scheduled Task instead of the traditional Startup apps mechanism.

Check for the task with:

```powershell
Get-ScheduledTask |
    Where-Object {
        $_.TaskName -match "HWiNFO" -or
        $_.TaskPath -match "HWiNFO"
    } |
    Select-Object TaskName, TaskPath, State
```

If the `HWiNFO` task exists and its state is:

```text
Ready
```

the task is enabled and waiting for its trigger.

You can inspect the trigger using:

```powershell
Get-ScheduledTask -TaskName "HWiNFO" |
    Select-Object -ExpandProperty Triggers |
    Select-Object `
        @{Name="Type";Expression={$_.CimClass.CimClassName}},
        Enabled,
        Delay,
        UserId
```

The configuration tested with ThalesHUD uses:

```text
MSFT_TaskLogonTrigger
Delay: PT5S
```

---

# 38. HWiNFO Starts but System Values Still Do Not Appear

Wait a few seconds after Windows logon.

The tested HWiNFO scheduled task uses a five-second startup delay.

If the values still do not appear:

1. confirm that HWiNFO is running;
2. confirm that its sensors are active;
3. refresh `System\System.ini`;
4. check the sensor indexes in `Settings.inc`;
5. verify that the expected values exist under `Software\HWiNFO64\VSB`.

If manually refreshing `System.ini` fixes the issue, Rainmeter may have loaded before HWiNFO finished publishing the sensor data.

---

# 39. It Still Does Not Work

Before opening an issue, gather:

```text
Windows version
Rainmeter version
HWiNFO version
Windhawk version
Windows 11 Taskbar Styler version
Affected module
Description of the issue
Screenshot
```

Also mention whether the issue happens:

```text
always
after startup
after a Windows update
after a Rainmeter update
after changing a setting
```

This makes troubleshooting much easier.

---

# 40. Security

Never publish the following in an issue:

- passwords;
- tokens;
- credentials;
- private information;
- files containing secrets.

Before sharing `Settings.inc`, inspect its contents.

In most cases, sharing this file should not be necessary.

---

# 41. Related Documentation

Installation:

[INSTALLATION.md](INSTALLATION.md)

Configuration:

[CONFIGURATION.md](CONFIGURATION.md)

Taskbar:

[TASKBAR.md](TASKBAR.md)

Main page:

[README](../README.md)

---

## ThalesHUD v1.0.0

If it broke, you probably do not need to reinstall Windows. :)