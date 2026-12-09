<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/jetbrains-light.svg">
  <img src="assets/jetbrains-dark.svg" width="64" height="64" alt="JetBrains logo">
</picture>
&nbsp;&nbsp;&nbsp;<b>+</b>&nbsp;&nbsp;&nbsp;
<img src="assets/vscode.svg" width="64" height="64" alt="Visual Studio Code logo">

# VS Code JetBrains Look

**Make Visual Studio Code look and feel like JetBrains Rider.**<br>
Matte-black Islands Dark UI · Rider syntax colors · JetBrains Mono · JetBrains icons · IntelliJ keymap

[![Platform](https://img.shields.io/badge/Windows%20%7C%20macOS%20%7C%20Linux-555555?style=for-the-badge)](#-requirements)
[![No admin rights](https://img.shields.io/badge/Admin%20rights-not%20needed-2EA043?style=for-the-badge)](#-what-it-changes-and-what-it-never-touches)
[![Uninstall](https://img.shields.io/badge/Uninstall-clean%20%26%20reversible-3574F0?style=for-the-badge)](#-uninstall)
[![License: MIT](https://img.shields.io/badge/License-MIT-F5C542?style=for-the-badge)](LICENSE)

[**📸 Screenshots**](#-screenshots) ·
[**✨ Features**](#-what-you-get) ·
[**🚀 Install**](#-quick-start) ·
[**🔒 Safety**](#-what-it-changes-and-what-it-never-touches) ·
[**🛠 Troubleshooting**](#-troubleshooting)

</div>

## 📚 Contents

- [📸 Screenshots](#-screenshots)
- [✨ What you get](#-what-you-get)
- [🎨 Syntax palette](#-syntax-palette)
- [🚀 Quick start](#-quick-start)
- [📋 Requirements](#-requirements)
- [⚙️ Options](#-options)
- [🗑 Uninstall](#-uninstall)
- [🔒 What it changes and what it never touches](#-what-it-changes-and-what-it-never-touches)
- [🖥 Manual install (no script)](#-manual-install-no-script)
- [🛠 Troubleshooting](#-troubleshooting)
- [📁 Repository layout](#-repository-layout)
- [🙏 Credits](#-credits)

## 📸 Screenshots

### Editor

JetBrains Mono (size 14, ligatures on), Islands Dark syntax colors, JetBrains icons, activity bar on top.

<div align="center">
  <img src="screenshots/editor.png" alt="Editor view with the JetBrains look" width="880">
</div>

### Source Control, diff view and terminal

Side-by-side diff, Source Control panel and integrated terminal in the same matte-black theme.

<div align="center">
  <img src="screenshots/diff-terminal.png" alt="Source Control, side-by-side diff and terminal with the JetBrains look" width="880">
</div>

<sub>Palette: frame `#131416` · panels `#191A1C` · accent `#3574F0`</sub>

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

## 🚀 Quick start

1. **Get the files** — [download the ZIP](https://github.com/faysalmahmud74/vscode-jetbrains-look/archive/refs/heads/main.zip) (and extract it) or clone the repo:
   ```bash
   git clone https://github.com/faysalmahmud74/vscode-jetbrains-look.git
   ```
2. **Run the installer**

   | Platform | Command |
   |---|---|
   | 🪟 Windows | Double-click **`Install.cmd`** |
   | 🪟 Windows (PowerShell) | `powershell -ExecutionPolicy Bypass -File .\setup-vscode-jetbrains.ps1 -Action Install` |
   | 🍎 macOS / 🐧 Linux | `pwsh ./setup-vscode-jetbrains.ps1 -Action Install` |

3. **Fully restart VS Code** (quit and reopen, not just *Reload Window*) so the new font loads.

> 💡 Re-running the installer is safe — it skips what is already done and re-registers the font if needed.

## 📋 Requirements

- **Visual Studio Code** with the `code` command on your PATH
  (`Ctrl+Shift+P` → **Shell Command: Install 'code' command in PATH**; already set up on most Windows installs).
- **Windows:** PowerShell 5.1+ (built in) · **macOS / Linux:** [PowerShell 7](https://github.com/PowerShell/PowerShell) (`pwsh`).
- **Internet access** for the first install (downloads JetBrains Mono from the official JetBrains GitHub release).
- **No admin rights** — everything is installed for the current user only.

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
assets/                         logos used by this README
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
