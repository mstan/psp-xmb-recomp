# PSP XMB Recomp

The PSP's system menu (the XMB, firmware 6.61) running as a native Windows
application. Built on [PSPLLR](https://github.com/mstan/pspllr), which this
repository pins as a Git submodule.

> [!WARNING]
> **Very early.** The menu boots and you can browse every column, but **most
> functions are untested or unimplemented**. See the
> [compatibility matrix](#compatibility) below. To play a game, see
> [Mega Man Maverick Hunter X Recompiled](https://github.com/mstan/MaverickHunterXRecomp).

<p align="center">
  <img src="docs/images/xmb-game.png" width="720" alt="The PSP XMB Game column">
</p>

<table>
  <tr>
    <td width="50%"><img src="docs/images/xmb-settings.png" width="100%" alt="Settings column"></td>
    <td width="50%"><img src="docs/images/xmb-system-settings.png" width="100%" alt="System Settings"></td>
  </tr>
  <tr>
    <td width="50%"><img src="docs/images/xmb-saved-data.png" width="100%" alt="Saved Data Utility"></td>
    <td width="50%"><img src="docs/images/xmb-network.png" width="100%" alt="Network column"></td>
  </tr>
</table>

## What you need

Your own PSP firmware 6.61 system files, dumped from your console: a folder
containing `flash0` and `flash1` (with `flash0/vsh/module/vshmain.prx`). No
firmware is included with this project.

## Running

1. Download and extract the
   [latest release](https://github.com/mstan/psp-xmb-recomp/releases/latest).
2. Open **PSPMenu.exe**, click **Browse For Game / VSH** and pick
   `flash0/vsh/module/vshmain.prx` inside your firmware folder.
3. Press **Play**.

The launcher checks that your firmware is the supported 6.61 build. It is
copied into a private profile on first launch; your original files are never
modified.
Settings live in `UserData` next to the application; keep it when you update.

**Keyboard:** arrows = D-pad, X = Cross, A = Circle, Z = Square, S = Triangle,
Q / W = L / R, Enter = Start, Right Shift = Select. XInput controllers work too.

## Compatibility

"Opens" means the screen appears and you can back out of it. It does not mean
the feature behind it works.

| Area | Status | Notes |
|---|---|---|
| Boot, column navigation, sounds and animations | ✅ Works | |
| Settings menus | 🟡 Opens | All 14 Settings pages open. Individual options are mostly untested. |
| Photo Settings → Slideshow Speed | ✅ Works | Changes save and survive a restart. |
| Theme, Date & Time, Sound, Power Save, Security | 🟡 Opens | Changing values is untested. |
| Photo / Music / Video from Memory Stick | 🟡 Opens | Tested only with an empty Memory Stick; playback untested. |
| Game → Saved Data Utility | 🟡 Opens | Shows "There is no data." Tested only with no saves. |
| Launching games from the XMB | ❌ Not supported | Play games through their own recompiled ports. |
| UMD drive | ❌ Not supported | |
| Camera | ❌ Not supported | No camera device is presented. |
| USB Connection | ❌ Not supported | Menu opens; no USB mode. |
| System Update | ❌ Not supported | Menu opens; no network. |
| Wireless LAN / Network Settings | ❌ Not implemented | Wireless is reported as off. |
| Game Sharing / ad hoc | ❌ Not implemented | Shows a connection error. |
| Internet Browser, Radio, RSS, Search, Skype, Remote Play | ❌ Not implemented | |
| LocationFree Player | 🟡 Opens | Setup wizard opens and cancels. |
| PlayStation Network / PlayStation Store | ❌ Not implemented | These online services are retired. |
| Digital Comics, Music Unlimited, SensMe | 🟡 Opens | Shows the original "not installed" message. |
| Save states | ❌ Not supported | |

Results are from a fresh English profile on the original theme. Other PSP
models, languages and regions are untested.

## Building from source

You need Python 3.11+, Git, and MSYS2 with the MinGW x64 GCC, CMake, Ninja,
ccache and SDL2 packages.

```powershell
git clone --recurse-submodules https://github.com/mstan/psp-xmb-recomp.git
cd psp-xmb-recomp
./build.ps1 -Nand D:/MyPSP/nand -Output ./build/app
```

Add `-Package dist/PSPXMB.zip` for an optimized release archive. The menu code
is generated from your firmware during the build; your files are never
modified.

## Legal

This project contains no Sony firmware or code. You must supply firmware
dumped from your own PSP. PSP and XMB are trademarks of Sony Interactive
Entertainment. This project is not affiliated with or endorsed by Sony.

Original files in this repository are licensed under the PolyForm
Noncommercial License 1.0.0; the engine keeps its own licenses. See
[LICENSING.md](LICENSING.md).

---

<p align="center">
  <sub><b>R.A.I.D. — Retro AI Development</b> · a Discord for AI-assisted retro reverse-engineering, decomp &amp; recomp</sub>
</p>

<p align="center">
  <a href="https://discord.gg/Ad9BwSzctP"><img src=".github/raid-discord.png" alt="Join the Retro AI Development (R.A.I.D.) Discord" width="200"></a>
</p>
