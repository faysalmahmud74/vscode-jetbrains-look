# VS Code JetBrains Look

Make **Visual Studio Code look and feel like JetBrains Rider** (Islands Dark): matte-black UI, Rider's syntax colors, the JetBrains Mono font, JetBrains icons and the IntelliJ keymap. One-click **install** and clean **uninstall**.

> **Author / developer / remastered by: Faysal Mahmud**

## What you get

| Area | Result |
|---|---|
| Editor font | JetBrains Mono, size 14, line height 1.6, ligatures on |
| UI colors | Deep matte-black frame (`#131416`) and panels (`#191A1C`), Rider-style blue accent `#3574F0` |
| Syntax colors | Rider "Islands Dark" palette (table below) |
| Icons | JetBrains Icon Theme (2023+ new UI, dark) |
| Keymap | IntelliJ IDEA keybindings |
| Editor details | No minimap, no bracket-pair guide lines, dim indent guides, sticky scroll, activity bar on top, preview tabs off |

### Syntax palette

| Code element | Color |
|---|---|
| Plain text, variables, parameters, punctuation | `#BDBDBD` |
| Keywords | `#6C95EB` |
| Classes, types, interfaces, namespaces, HTML tags | `#C191FF` |
| Enums, structs | `#E1BFFF` |
| Methods and functions | `#39CC9B` |
| Properties, fields, constants | `#66C3CC` |
| Strings | `#C9A26D` |
| Numbers | `#ED94C0` |
| Comments (italic) | `#85C46C` |
| Escape sequences | `#D688D4` |

## Requirements

- Visual Studio Code with the `code` command on your PATH
  (VS Code: `Ctrl+Shift+P` -> **Shell Command: Install 'code' command in PATH**; it is already set up on most Windows installs).
- Windows (PowerShell 5.1+, built in) **or** macOS/Linux with [PowerShell 7](https://github.com/PowerShell/PowerShell) (`pwsh`).
- Internet access for the first install (downloads the JetBrains Mono font from the official JetBrains GitHub release).
- No admin rights needed; everything is installed for the current user.

## Install

**Windows:** download or clone this repo and double-click **`Install.cmd`**.

**Any OS (PowerShell):**

```powershell
powershell -ExecutionPolicy Bypass -File .\setup-vscode-jetbrains.ps1 -Action Install   # Windows
pwsh ./setup-vscode-jetbrains.ps1 -Action Install                                       # macOS / Linux
```

Then **fully restart VS Code** so the new font loads.

## Uninstall

**Windows:** double-click **`Uninstall.cmd`**.

**Any OS:** run the same script with `-Action Uninstall`.

Uninstall puts your previous settings back (settings the installer added are removed), removes only the extensions and font files that the installer itself added, and deletes its record file. Anything you already had (for example JetBrains Mono) is left alone.

## Options

| Option | Meaning |
|---|---|
| `-Action Install` / `Uninstall` | What to do. Leave it out to get a 1/2 menu. |
| `-KeepFont` | On uninstall, keep the JetBrains Mono font files. |
| `-SkipFont` | Don't install/remove the font. |
| `-SkipExtensions` | Don't install/remove extensions (settings only). |
| `-SettingsDir <path>` | Use another VS Code user folder (for testing). |

## What it changes

- **Extensions installed:** `chadalen.vscode-jetbrains-icon-theme`, `k--kato.intellij-idea-keybindings`
- **Font installed (per user):** JetBrains Mono (SIL Open Font License 1.1) — registered only for the current user (`%LOCALAPPDATA%\Microsoft\Windows\Fonts` + HKCU). Nothing system-wide is changed; no admin rights, no Windows defaults touched.
- **Settings changed:** only the keys listed in [`settings/jetbrains-look.settings.json`](settings/jetbrains-look.settings.json) in your VS Code `settings.json`
  (Windows `%APPDATA%\Code\User`, macOS `~/Library/Application Support/Code/User`, Linux `~/.config/Code/User`).
- **Safety:** a timestamped `.bak` copy of `settings.json` is made before install and before uninstall, and the original value of every touched key is stored in `jetbrains-look.state.json` next to it. If your `settings.json` contains comments or trailing commas the script refuses and changes nothing.

### Manual install (no script)

Install the two extensions and the [JetBrains Mono font](https://www.jetbrains.com/lp/mono/) yourself, then merge [`settings/jetbrains-look.settings.json`](settings/jetbrains-look.settings.json) into your `settings.json`.

## Troubleshooting

| Problem | Fix |
|---|---|
| Double-clicking `Install.cmd` says the script was not found | You opened it from inside the .zip. **Extract the whole zip** (or clone the repo) first, then run it again. |
| `VS Code's 'code' command was not found` | VS Code: `Ctrl+Shift+P` -> *Shell Command: Install 'code' command in PATH*, reopen the terminal. The installer also looks in the default VS Code install folders, so this only happens with unusual installs. |
| Font still looks different | Fully quit and reopen VS Code (not just reload the window). |
| Font still not applied after restart | Re-run the installer — it re-registers JetBrains Mono with Windows under its real font name (older versions registered it under the file name, which VS Code cannot see). Existing manual font installs are left untouched. |
| Script blocked by execution policy | Use `Install.cmd`, or run with `powershell -ExecutionPolicy Bypass -File ...`. |
| `settings.json` has comments | Remove the comments/trailing commas once, then re-run. |
| Text looks too dim or too bright | Edit `editor.foreground` under `workbench.colorCustomizations` (default `#BDBDBD`). |

## Repository layout

```
Install.cmd                     double-click installer (Windows)
Uninstall.cmd                   double-click uninstaller (Windows)
setup-vscode-jetbrains.ps1      the installer / uninstaller
settings/                       the settings that get applied (for manual use)
LICENSE                         MIT
```

## Credits

- Developed and remastered by **Faysal Mahmud**.
- Color palette and font metrics were read from the JetBrains Rider "Islands Dark" theme, for personal-style matching. No JetBrains files are included.
- Font: [JetBrains Mono](https://www.jetbrains.com/lp/mono/) by JetBrains (OFL-1.1), downloaded from the official release at install time.
- Extensions by their respective authors: *JetBrains Icon Theme* (`chadalen`) and *IntelliJ IDEA Keybindings* (`k--kato`).
- Not affiliated with, endorsed by, or sponsored by JetBrains s.r.o. or Microsoft. JetBrains, Rider and IntelliJ are trademarks of JetBrains s.r.o.

## License

[MIT](LICENSE) (c) 2026 Faysal Mahmud
