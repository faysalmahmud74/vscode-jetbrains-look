<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://cdn.simpleicons.org/jetbrains/white">
  <img src="https://cdn.simpleicons.org/jetbrains/000000" width="72" height="72" alt="JetBrains logo">
</picture>
<img src="https://cdn.simpleicons.org/visualstudiocode/007ACC" width="72" height="72" alt="Visual Studio Code logo">

# VS Code JetBrains Look

**Make Visual Studio Code look and feel like JetBrains Rider** — the matte-black Islands Dark UI, Rider's syntax colors, the JetBrains Mono font, JetBrains icons and the IntelliJ keymap.

One-click install · clean uninstall · per-user only · no admin rights

[![VS Code](https://img.shields.io/badge/Visual%20Studio%20Code-007ACC?style=for-the-badge&logo=visualstudiocode&logoColor=white)](https://code.visualstudio.com)
[![JetBrains Look](https://img.shields.io/badge/JetBrains_Look-000000?style=for-the-badge&logo=jetbrains&logoColor=white)](https://www.jetbrains.com)
[![JetBrains Mono](https://img.shields.io/badge/JetBrains_Mono-3B3B3B?style=for-the-badge&logo=jetbrains&logoColor=white)](https://www.jetbrains.com/lp/mono/)
[![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](https://learn.microsoft.com/powershell/)
[![Windows](https://img.shields.io/badge/Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white)]()
[![macOS](https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=apple&logoColor=white)]()
[![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)]()
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[📸 Screenshots](#-screenshots) · [✨ Features](#-what-you-get) · [🚀 Install](#-install) · [🔒 Safety](#-what-it-changes-and-what-it-never-touches) · [🛠 Troubleshooting](#-troubleshooting)

</div>

## 📚 Contents

- [📸 Screenshots](#-screenshots)
- [✨ What you get](#-what-you-get)
- [🎨 Syntax palette](#-syntax-palette)
- [🚀 Install](#-install)
- [⚙️ Options](#-options)
- [🗑 Uninstall](#-uninstall)
- [🔒 What it changes and what it never touches](#-what-it-changes-and-what-it-never-touches)
- [🖥 Manual install (no script)](#-manual-install-no-script)
- [🛠 Troubleshooting](#-troubleshooting)
- [📁 Repository layout](#-repository-layout)
- [🙏 Credits](#-credits)

## 📸 Screenshots

**The Rider look in real use** — JetBrains Mono (size 14, ligatures on), Islands Dark syntax colors, JetBrains icons, activity bar on top:

![VS Code with the JetBrains look applied](screenshots/editor.png)

<sup>Frame `#131416` · panels `#191A1C` · accent `#3574F0`</sup>

## ✨ What you get

| Area | Result |
|---|---|
| 🖋 Editor font | JetBrains Mono, size 14, line height 1.6, ligatures on |
| 🎨 UI colors | Deep matte-black frame (`#131416`) and panels (`#191A1C`), Rider-style blue accent `#3574F0` |
| 🌈 Syntax colors | Rider "Islands Dark" palette (see [palette](#-syntax-palette)) |
| 📁 Icons | JetBrains Icon Theme (2023+ new UI, dark) |
| ⌨️ Keymap | IntelliJ IDEA keybindings |
| ⚙️ Editor details | No minimap, no bracket-pair guide lines, dim indent guides, sticky scroll, activity bar on top, preview tabs off |

## 🎨 Syntax palette

| Code element | Swatch | Color |
|---|---|---|
| Plain text, variables, parameters, punctuation | ![swatch](https://img.shields.io/badge/%23BDBDBD-BDBDBD?style=flat-square) | `#BDBDBD` |
| Keywords | ![swatch](https://img.shields.io/badge/%236C95EB-6C95EB?style=flat-square) | `#6C95EB` |
| Classes, types, interfaces, namespaces, HTML tags | ![swatch](https://img.shields.io/badge/%23C191FF-C191FF?style=flat-square) | `#C191FF` |
| Enums, structs | ![swatch](https://img.shields.io/badge/%23E1BFFF-E1BFFF?style=flat-square) | `#E1BFFF` |
| Methods and functions | ![swatch](https://img.shields.io/badge/%2339CC9B-39CC9B?style=flat-square) | `#39CC9B` |
| Properties, fields, constants | ![swatch](https://img.shields.io/badge/%2366C3CC-66C3CC?style=flat-square) | `#66C3CC` |
| Strings | ![swatch](https://img.shields.io/badge/%23C9A26D-C9A26D?style=flat-square) | `#C9A26D` |
| Numbers | ![swatch](https://img.shields.io/badge/%23ED94C0-ED94C0?style=flat-square) | `#ED94C0` |
| Comments (italic) | ![swatch](https://img.shields.io/badge/%2385C46C-85C46C?style=flat-square) | `#85C46C` |
| Escape sequences | ![swatch](https://img.shields.io/badge/%23D688D4-D688D4?style=flat-square) | `#D688D4` |

## 🚀 Install

**Windows:** download or clone this repo and double-click **`Install.cmd`**.

**Any OS (PowerShell):**

```powershell
powershell -ExecutionPolicy Bypass -File .\setup-vscode-jetbrains.ps1 -Action Install   # Windows
pwsh ./setup-vscode-jetbrains.ps1 -Action Install                                       # macOS / Linux
```

Then **fully restart VS Code** so the new font loads.

> 💡 Re-running the installer is safe — it skips what is already done and re-registers the font if needed.

### Requirements

- Visual Studio Code with the `code` command on your PATH
  (VS Code: `Ctrl+Shift+P` -> **Shell Command: Install 'code' command in PATH**; it is already set up on most Windows installs).
- Windows (PowerShell 5.1+, built in) **or** macOS/Linux with [PowerShell 7](https://github.com/PowerShell/PowerShell) (`pwsh`).
- Internet access for the first install (downloads the JetBrains Mono font from the official JetBrains GitHub release).
- No admin rights needed; everything is installed for the current user.

## ⚙️ Options

| Option | Meaning |
|---|---|
| `-Action Install` / `Uninstall` | What to do. Leave it out to get a 1/2 menu. |
| `-KeepFont` | On uninstall, keep the JetBrains Mono font files. |
| `-SkipFont` | Don't install/remove the font. |
| `-SkipExtensions` | Don't install/remove extensions (settings only). |
| `-SettingsDir <path>` | Use another VS Code user folder (for testing). |

## 🗑 Uninstall

**Windows:** double-click **`Uninstall.cmd`**.

**Any OS:** run the same script with `-Action Uninstall`.

Uninstall puts your previous settings back (settings the installer added are removed), removes only the extensions and font files that the installer itself added, and deletes its record file. Anything you already had (for example JetBrains Mono) is left alone.

## 🔒 What it changes and what it never touches

**Changes (all per-user):**

- **Extensions installed:** `chadalen.vscode-jetbrains-icon-theme`, `k--kato.intellij-idea-keybindings`
- **Font installed (per user):** JetBrains Mono (SIL Open Font License 1.1) — registered only for the current user (`%LOCALAPPDATA%\Microsoft\Windows\Fonts` + HKCU)
- **Settings changed:** only the keys listed in [`settings/jetbrains-look.settings.json`](settings/jetbrains-look.settings.json) in your VS Code `settings.json`
  (Windows `%APPDATA%\Code\User`, macOS `~/Library/Application Support/Code/User`, Linux `~/.config/Code/User`)
- **Safety net:** a timestamped `.bak` copy of `settings.json` is made before install and before uninstall, and the original value of every touched key is stored in `jetbrains-look.state.json` next to it

**Never:**

- ✋ Nothing system-wide — no `HKLM`, no `C:\Windows\Fonts`, no Windows defaults, no admin rights
- ✋ Your existing setup is left alone — fonts, extensions and settings you already had are skipped on install and kept on uninstall
- ✋ No silent edits — if your `settings.json` contains comments or trailing commas the script refuses and changes nothing

### Manual install (no script)

Install the two extensions and the [JetBrains Mono font](https://www.jetbrains.com/lp/mono/) yourself, then merge [`settings/jetbrains-look.settings.json`](settings/jetbrains-look.settings.json) into your `settings.json`.

## 🛠 Troubleshooting

| Problem | Fix |
|---|---|
| Double-clicking `Install.cmd` says the script was not found | You opened it from inside the .zip. **Extract the whole zip** (or clone the repo) first, then run it again. |
| `VS Code's 'code' command was not found` | VS Code: `Ctrl+Shift+P` -> *Shell Command: Install 'code' command in PATH*, reopen the terminal. The installer also looks in the default VS Code install folders, so this only happens with unusual installs. |
| Font still looks different | Fully quit and reopen VS Code (not just reload the window). |
| Font still not applied after restart | Re-run the installer — it re-registers JetBrains Mono with Windows under its real font name (older versions registered it under the file name, which VS Code cannot see). Existing manual font installs are left untouched. |
| Script blocked by execution policy | Use `Install.cmd`, or run with `powershell -ExecutionPolicy Bypass -File ...`. |
| `settings.json` has comments | Remove the comments/trailing commas once, then re-run. |
| Text looks too dim or too bright | Edit `editor.foreground` under `workbench.colorCustomizations` (default `#BDBDBD`). |

## 📁 Repository layout

```
Install.cmd                     double-click installer (Windows)
Uninstall.cmd                   double-click uninstaller (Windows)
setup-vscode-jetbrains.ps1      the installer / uninstaller
settings/                       the settings that get applied (for manual use)
screenshots/                    the look in action
LICENSE                         MIT
```

## 🙏 Credits

- Developed and remastered by **Faysal Mahmud**.
- Color palette and font metrics were read from the JetBrains Rider "Islands Dark" theme, for personal-style matching. No JetBrains files are included.
- Font: [JetBrains Mono](https://www.jetbrains.com/lp/mono/) by JetBrains (OFL-1.1), downloaded from the official release at install time.
- Extensions by their respective authors: *JetBrains Icon Theme* (`chadalen`) and *IntelliJ IDEA Keybindings* (`k--kato`).
- Not affiliated with, endorsed by, or sponsored by JetBrains s.r.o. or Microsoft. JetBrains, Rider and IntelliJ are trademarks of JetBrains s.r.o.

## 📄 License

[MIT](LICENSE) © 2026 Faysal Mahmud
