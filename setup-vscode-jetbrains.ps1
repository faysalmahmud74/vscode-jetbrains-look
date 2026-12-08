<#
 JetBrains (Rider) look for VS Code: install or cleanly uninstall.
 Author / developer / remastered by: Faysal Mahmud   |   License: MIT

   Install   : installs the JetBrains icon theme + IntelliJ keymap extensions and the
               JetBrains Mono font (per-user, no admin), then applies the look settings.
               Everything it overwrites is recorded first.
   Uninstall : puts your previous settings back (keys it added are removed), removes the
               extensions and font files IT installed (anything you already had is left alone).

 Usage:
   Windows : double-click Install.cmd / Uninstall.cmd
             or: powershell -ExecutionPolicy Bypass -File .\setup-vscode-jetbrains.ps1 -Action Install
   macOS/Linux : pwsh ./setup-vscode-jetbrains.ps1 -Action Install   (or Uninstall)

 Options: -KeepFont (uninstall: keep font files)  -SkipFont  -SkipExtensions
          -SettingsDir <path> (use another VS Code user folder, e.g. for testing)
#>
[CmdletBinding()]
param(
  [ValidateSet('Install','Uninstall')][string]$Action,
  [switch]$KeepFont,
  [switch]$SkipFont,
  [switch]$SkipExtensions,
  [string]$SettingsDir
)
$ErrorActionPreference = 'Stop'

$extensionIds = @(
  'chadalen.vscode-jetbrains-icon-theme',
  'k--kato.intellij-idea-keybindings'
)
$fontUrl = 'https://github.com/JetBrains/JetBrainsMono/releases/download/v2.304/JetBrainsMono-2.304.zip'

$settingsJson = @'
{
  "workbench.colorTheme": "Dark Modern",
  "editor.cursorBlinking": "solid",
  "editor.smoothScrolling": true,
  "editor.minimap.enabled": false,
  "editor.scrollbar.verticalScrollbarSize": 10,
  "editor.renderLineHighlight": "all",
  "editor.bracketPairColorization.enabled": false,
  "editor.stickyScroll.enabled": true,
  "breadcrumbs.enabled": true,
  "workbench.tree.renderIndentGuides": "always",
  "workbench.startupEditor": "none",
  "workbench.activityBar.location": "top",
  "workbench.sideBar.location": "left",
  "window.commandCenter": true,
  "window.titleBarStyle": "custom",
  "explorer.compactFolders": false,
  "workbench.editor.showTabs": "multiple",
  "workbench.editor.tabActionLocation": "left",
  "workbench.editor.tabSizing": "shrink",
  "problems.decorations.enabled": true,
  "files.autoSave": "onFocusChange",
  "editor.fontFamily": "'JetBrains Mono', Consolas, 'Courier New', monospace",
  "editor.letterSpacing": 0,
  "editor.fontLigatures": true,
  "terminal.integrated.fontFamily": "'JetBrains Mono'",
  "terminal.integrated.lineHeight": 1.2,
  "debug.console.fontFamily": "'JetBrains Mono'",
  "scm.inputFontFamily": "editor",
  "editor.lineHeight": 1.6,
  "terminal.integrated.fontSize": 13,
  "workbench.tree.indent": 20,
  "workbench.colorCustomizations": {
    "editor.selectionBackground": "#08335E",
    "editor.inactiveSelectionBackground": "#0A2B4D",
    "editorCursor.foreground": "#F0F0F0",
    "editorWhitespace.foreground": "#2F3135",
    "editorWidget.background": "#232427",
    "editorWidget.border": "#383A3F",
    "editorSuggestWidget.background": "#232427",
    "editorSuggestWidget.selectedBackground": "#2E436E",
    "activityBar.activeBorder": "#3574F0",
    "activityBarBadge.background": "#3574F0",
    "tab.activeBorderTop": "#00000000",
    "statusBar.debuggingBackground": "#3574F0",
    "panelTitle.activeBorder": "#3574F0",
    "panelTitle.activeForeground": "#DFE1E5",
    "list.activeSelectionBackground": "#2E436E",
    "list.inactiveSelectionBackground": "#2F3135",
    "list.hoverBackground": "#27282C",
    "list.focusBackground": "#2E436E",
    "breadcrumb.focusForeground": "#DFE1E5",
    "input.background": "#191A1C",
    "input.border": "#383A3F",
    "focusBorder": "#3574F0",
    "button.background": "#3574F0",
    "button.hoverBackground": "#366ACF",
    "dropdown.background": "#232427",
    "dropdown.border": "#383A3F",
    "menu.selectionBackground": "#2E436E",
    "scrollbarSlider.background": "#4E515680",
    "scrollbarSlider.hoverBackground": "#5A5D6380",
    "commandCenter.border": "#383A3F",
    "quickInput.background": "#232427",
    "badge.background": "#3574F0",
    "progressBar.background": "#3574F0",
    "terminal.background": "#191A1C",
    "panel.border": "#131416",
    "activityBar.border": "#131416",
    "sideBarSectionHeader.background": "#191A1C",
    "editorGutter.background": "#191A1C",
    "tab.inactiveBackground": "#191A1C",
    "titleBar.border": "#131416",
    "commandCenter.background": "#131416",
    "sideBar.background": "#191A1C",
    "titleBar.activeBackground": "#131416",
    "tab.activeBorder": "#00000000",
    "statusBar.border": "#131416",
    "statusBar.background": "#131416",
    "sideBar.border": "#131416",
    "editor.lineHighlightBackground": "#202126",
    "editorGroupHeader.tabsBackground": "#191A1C",
    "breadcrumb.background": "#191A1C",
    "menu.background": "#232427",
    "activityBar.background": "#131416",
    "editor.background": "#191A1C",
    "panel.background": "#191A1C",
    "tab.activeBackground": "#232427",
    "statusBar.noFolderBackground": "#131416",
    "tab.border": "#191A1C",
    "titleBar.inactiveBackground": "#131416",
    "editorGroup.border": "#131416",
    "breadcrumb.foreground": "#B4B7BE",
    "statusBar.foreground": "#E3E5EA",
    "foreground": "#E3E5EA",
    "editorLineNumber.foreground": "#808080",
    "list.activeSelectionForeground": "#FFFFFF",
    "activityBar.inactiveForeground": "#9DA0A8",
    "activityBar.foreground": "#F0F1F3",
    "sideBar.foreground": "#F0F1F3",
    "titleBar.activeForeground": "#F0F1F3",
    "descriptionForeground": "#A9ACB3",
    "terminal.foreground": "#BDBDBD",
    "sideBarTitle.foreground": "#FFFFFF",
    "editorLineNumber.activeForeground": "#A0A0A0",
    "tab.activeForeground": "#FFFFFF",
    "tab.inactiveForeground": "#B4B7BE",
    "editorIndentGuide.background1": "#2A2C30",
    "editorIndentGuide.activeBackground1": "#2A2C30",
    "editor.foreground": "#BDBDBD"
  },
  "editor.fontWeight": "450",
  "workbench.editor.enablePreview": false,
  "workbench.editor.enablePreviewFromQuickOpen": false,
  "workbench.iconTheme": "vscode-jetbrains-icon-theme-2023-dark",
  "editor.fontSize": 14,
  "editor.guides.bracketPairs": false,
  "editor.guides.bracketPairsHorizontal": false,
  "editor.guides.highlightActiveBracketPair": false,
  "editor.guides.highlightActiveIndentation": false,
  "editor.guides.indentation": true,
  "editor.tokenColorCustomizations": {
    "textMateRules": [
      {
        "scope": [
          "source",
          "text",
          "variable",
          "variable.other",
          "variable.parameter",
          "variable.other.readwrite",
          "meta.definition.variable",
          "support.variable",
          "entity.name.variable",
          "punctuation",
          "meta.brace",
          "keyword.operator",
          "punctuation.separator",
          "punctuation.terminator",
          "punctuation.definition",
          "meta.embedded"
        ],
        "settings": {
          "foreground": "#BDBDBD"
        }
      },
      {
        "scope": [
          "keyword",
          "keyword.control",
          "storage",
          "storage.type",
          "storage.modifier",
          "constant.language",
          "variable.language",
          "keyword.other"
        ],
        "settings": {
          "foreground": "#6C95EB"
        }
      },
      {
        "scope": [
          "entity.name.type",
          "entity.name.class",
          "entity.name.namespace",
          "entity.other.inherited-class",
          "support.class",
          "support.type",
          "support.other.namespace",
          "entity.name.type.class",
          "entity.name.type.interface",
          "entity.name.tag",
          "meta.attribute entity.name.type",
          "punctuation.definition.tag"
        ],
        "settings": {
          "foreground": "#C191FF"
        }
      },
      {
        "scope": [
          "entity.name.type.enum",
          "entity.name.type.struct",
          "entity.name.type.delegate"
        ],
        "settings": {
          "foreground": "#E1BFFF"
        }
      },
      {
        "scope": [
          "entity.name.function",
          "support.function",
          "meta.function-call",
          "entity.name.function.member"
        ],
        "settings": {
          "foreground": "#39CC9B"
        }
      },
      {
        "scope": [
          "variable.other.property",
          "variable.other.member",
          "variable.other.object.property",
          "meta.object-literal.key",
          "support.variable.property",
          "variable.other.constant",
          "variable.other.enummember",
          "constant.other",
          "entity.name.variable.field",
          "entity.name.variable.property",
          "support.type.property-name"
        ],
        "settings": {
          "foreground": "#66C3CC"
        }
      },
      {
        "scope": [
          "constant.numeric"
        ],
        "settings": {
          "foreground": "#ED94C0"
        }
      },
      {
        "scope": [
          "string",
          "string.quoted",
          "string.template",
          "string.regexp"
        ],
        "settings": {
          "foreground": "#C9A26D"
        }
      },
      {
        "scope": [
          "constant.character.escape",
          "constant.character.entity"
        ],
        "settings": {
          "foreground": "#D688D4"
        }
      },
      {
        "scope": [
          "comment",
          "punctuation.definition.comment"
        ],
        "settings": {
          "foreground": "#85C46C",
          "fontStyle": "italic"
        }
      },
      {
        "scope": [
          "entity.other.attribute-name"
        ],
        "settings": {
          "foreground": "#85C46C"
        }
      },
      {
        "scope": [
          "support.type.property-name.css",
          "meta.property-name.css"
        ],
        "settings": {
          "foreground": "#6C95EB"
        }
      }
    ]
  },
  "editor.semanticTokenColorCustomizations": {
    "enabled": true,
    "rules": {
      "variable": "#BDBDBD",
      "parameter": "#BDBDBD",
      "operator": "#BDBDBD",
      "property": "#66C3CC",
      "enumMember": "#66C3CC",
      "event": "#66C3CC",
      "namespace": "#C191FF",
      "class": "#C191FF",
      "interface": "#C191FF",
      "typeParameter": "#C191FF",
      "type": "#C191FF",
      "decorator": "#C191FF",
      "enum": "#E1BFFF",
      "struct": "#E1BFFF",
      "method": "#39CC9B",
      "function": "#39CC9B",
      "macro": "#39CC9B",
      "keyword": "#6C95EB",
      "string": "#C9A26D",
      "number": "#ED94C0",
      "comment": "#85C46C",
      "regexp": "#C9A26D"
    }
  }
}
'@

# ---------------- paths ----------------
if     ($SettingsDir) { $userDir = $SettingsDir }
elseif ($IsMacOS)     { $userDir = "$HOME/Library/Application Support/Code/User" }
elseif ($IsLinux)     { $userDir = "$HOME/.config/Code/User" }
else                  { $userDir = "$env:APPDATA\Code\User" }
$settingsPath = Join-Path $userDir 'settings.json'
$statePath    = Join-Path $userDir 'jetbrains-look.state.json'

if     ($IsMacOS) { $fontDir = "$HOME/Library/Fonts" }
elseif ($IsLinux) { $fontDir = "$HOME/.local/share/fonts" }
else              { $fontDir = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts" }
$onWindows = -not ($IsMacOS -or $IsLinux)
$fontRegKey = 'HKCU:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts'

function Get-JBFontRegName([string]$fileName) {
  # Windows must register a font under its real face name (e.g. "JetBrains Mono Bold"),
  # not the file name - otherwise VS Code can't find it. Map the files we install;
  # fall back to the file name for anything unknown.
  $map = [ordered]@{
    'JetBrainsMono-Regular.ttf'          = 'JetBrains Mono'
    'JetBrainsMono-Bold.ttf'             = 'JetBrains Mono Bold'
    'JetBrainsMono-Italic.ttf'           = 'JetBrains Mono Italic'
    'JetBrainsMono-BoldItalic.ttf'       = 'JetBrains Mono Bold Italic'
    'JetBrainsMono-Light.ttf'            = 'JetBrains Mono Light'
    'JetBrainsMono-LightItalic.ttf'      = 'JetBrains Mono Light Italic'
    'JetBrainsMono-Medium.ttf'           = 'JetBrains Mono Medium'
    'JetBrainsMono-MediumItalic.ttf'     = 'JetBrains Mono Medium Italic'
    'JetBrainsMono-SemiBold.ttf'         = 'JetBrains Mono SemiBold'
    'JetBrainsMono-SemiBoldItalic.ttf'   = 'JetBrains Mono SemiBold Italic'
    'JetBrainsMono-ExtraBold.ttf'        = 'JetBrains Mono ExtraBold'
    'JetBrainsMono-ExtraBoldItalic.ttf'  = 'JetBrains Mono ExtraBold Italic'
    'JetBrainsMono-ExtraLight.ttf'       = 'JetBrains Mono ExtraLight'
    'JetBrainsMono-ExtraLightItalic.ttf' = 'JetBrains Mono ExtraLight Italic'
    'JetBrainsMono-Thin.ttf'             = 'JetBrains Mono Thin'
    'JetBrainsMono-ThinItalic.ttf'       = 'JetBrains Mono Thin Italic'
  }
  if ($map.Contains($fileName)) { return $map[$fileName] }
  return [IO.Path]::GetFileNameWithoutExtension($fileName)
}

# ---------------- helpers ----------------
function Find-Code {
  $c = Get-Command code -ErrorAction SilentlyContinue
  if ($c) { return $c.Source }
  $candidates = @(
    "$env:LOCALAPPDATA\Programs\Microsoft VS Code\bin\code.cmd",
    "$env:ProgramFiles\Microsoft VS Code\bin\code.cmd",
    "${env:ProgramFiles(x86)}\Microsoft VS Code\bin\code.cmd",
    '/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code',
    '/usr/local/bin/code', '/usr/bin/code', '/snap/bin/code'
  )
  foreach ($p in $candidates) { if ($p -and (Test-Path $p)) { return $p } }
  return $null
}
$script:codePath = $null
function Invoke-Code {
  # 'code' prints harmless warnings on stderr; don't let them abort the script.
  $exe = if ($script:codePath) { $script:codePath } else { 'code' }
  $old = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
  try { & $exe @args 2>&1 | ForEach-Object { "$_" } } finally { $ErrorActionPreference = $old }
}
function Get-InstalledExtensions {
  Invoke-Code --list-extensions | Where-Object { $_ -match '^[A-Za-z0-9_.-]+\.[A-Za-z0-9_.-]+$' } | ForEach-Object { $_.ToLower() }
}
function Read-Settings {
  $h = [ordered]@{}
  if (Test-Path $settingsPath) {
    $raw = Get-Content $settingsPath -Raw
    if ($raw -and $raw.Trim()) {
      try { $o = $raw | ConvertFrom-Json }
      catch { throw "Your settings.json has comments or trailing commas, so it can't be edited safely. Nothing was changed. Clean the file and re-run." }
      foreach ($p in $o.PSObject.Properties) { $h[$p.Name] = $p.Value }
    }
  }
  return $h
}
function Save-Settings($h) { $h | ConvertTo-Json -Depth 12 | Set-Content $settingsPath -Encoding utf8 }
function Backup-Settings($tag) {
  if (Test-Path $settingsPath) { Copy-Item $settingsPath "$settingsPath.$tag.$(Get-Date -Format yyyyMMdd-HHmmss).bak" }
}
function Read-State {
  $s = [ordered]@{ version = 1; previous = [ordered]@{}; extensions = @(); fonts = @(); fontDir = '' }
  if (Test-Path $statePath) {
    $o = Get-Content $statePath -Raw | ConvertFrom-Json
    if ($o.previous) { foreach ($p in $o.previous.PSObject.Properties) { $s.previous[$p.Name] = $p.Value } }
    $s.extensions = @($o.extensions | Where-Object { $_ })
    $s.fonts      = @($o.fonts | Where-Object { $_ })
    if ($o.fontDir) { $s.fontDir = $o.fontDir }
  }
  return $s
}
function Save-State($s) { $s | ConvertTo-Json -Depth 14 | Set-Content $statePath -Encoding utf8 }
function Assert-Code {
  $script:codePath = Find-Code
  if (-not $script:codePath) {
    throw "VS Code's 'code' command was not found. Install VS Code first (https://code.visualstudio.com), or in VS Code run: Shell Command: Install 'code' command in PATH - then re-run. (Use -SkipExtensions to apply settings only.)"
  }
}

try {
# ---------------- choose action ----------------
if (-not $Action) {
  Write-Host ''
  Write-Host '  1) Install   JetBrains look for VS Code'
  Write-Host '  2) Uninstall (restore your previous look)'
  $c = Read-Host '  Choose 1 or 2'
  if     ($c -eq '1') { $Action = 'Install' }
  elseif ($c -eq '2') { $Action = 'Uninstall' }
  else   { throw 'No valid choice made. Nothing was changed.' }
}

# ================= INSTALL =================
if ($Action -eq 'Install') {
  if (-not $SkipExtensions) { Assert-Code }
  New-Item -ItemType Directory -Force $userDir | Out-Null

  $cur   = Read-Settings            # throws before any change if the file is unreadable
  $want  = $settingsJson | ConvertFrom-Json
  $state = Read-State
  Backup-Settings 'before-install'

  # 1. settings (remember the original value of every key, once)
  foreach ($p in $want.PSObject.Properties) {
    if (-not $state.previous.Contains($p.Name)) {
      $state.previous[$p.Name] = [ordered]@{ existed = $cur.Contains($p.Name); value = $cur[$p.Name] }
    }
    $cur[$p.Name] = $p.Value
  }
  Save-State $state
  Save-Settings $cur
  Write-Host 'Settings applied.'

  # 2. extensions
  if (-not $SkipExtensions) {
    $have = @(Get-InstalledExtensions)
    foreach ($id in $extensionIds) {
      if ($have -contains $id.ToLower()) { Write-Host "Already installed: $id"; continue }
      Write-Host "Installing $id ..."
      Invoke-Code --install-extension $id --force | Where-Object { $_ -match 'successfully|Error|Failed' }
      if ((@(Get-InstalledExtensions)) -contains $id.ToLower()) {
        if ($state.extensions -notcontains $id) { $state.extensions += $id }
      } else { Write-Warning "Could not install $id" }
    }
    Save-State $state
  }

  # 3. font
  if (-not $SkipFont) {
    if ((Test-Path (Join-Path $fontDir 'JetBrainsMono-Regular.ttf')) -and ($state.fonts.Count -eq 0)) {
      Write-Host 'JetBrains Mono is already installed - leaving it as is.'
    } else {
      $zip = Join-Path ([IO.Path]::GetTempPath()) 'jbmono.zip'
      $tmp = Join-Path ([IO.Path]::GetTempPath()) 'jbmono'
      if (Test-Path (Join-Path $fontDir 'JetBrainsMono-Regular.ttf')) {
        Write-Host 'JetBrains Mono files found - re-registering the font with Windows (no download needed).'
        $fontSrc = $fontDir
      } else {
        try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch {}
        Write-Host 'Downloading JetBrains Mono ...'
        $oldProgress = $ProgressPreference; $ProgressPreference = 'SilentlyContinue'
        try { Invoke-WebRequest $fontUrl -OutFile $zip } finally { $ProgressPreference = $oldProgress }
        if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
        Expand-Archive $zip $tmp -Force
        $fontSrc = Join-Path $tmp 'fonts/ttf'
      }
      New-Item -ItemType Directory -Force $fontDir | Out-Null
      $count = 0
      foreach ($f in (Get-ChildItem $fontSrc -Filter 'JetBrainsMono-*.ttf' | Where-Object { $_.Name -notmatch '_\d+\.ttf$' })) {
        $dest = Join-Path $fontDir $f.Name
        if (-not (Test-Path $dest)) { Copy-Item $f.FullName $dest }
        if ($onWindows) {
          # Windows lists a font under its real face name, e.g. "JetBrains Mono Bold".
          # Registering it under the file name made the font invisible to VS Code.
          # Only add an entry if none exists yet, or the existing one points to a
          # missing file - never touch an entry the user (or Windows) made.
          $regName = "$(Get-JBFontRegName $f.Name) (TrueType)"
          $existing = Get-ItemProperty $fontRegKey -Name $regName -ErrorAction SilentlyContinue
          if ($existing) { $existing = $existing.$regName }
          if (-not ($existing -and (Test-Path $existing))) {
            New-ItemProperty $fontRegKey -Name $regName -Value $dest -PropertyType String -Force | Out-Null
          }
        }
        if ($state.fonts -notcontains $f.Name) { $state.fonts += $f.Name }
        $count++
      }
      if ($onWindows) {
        # remove entries an older version of this installer registered under the wrong
        # name - only the ones pointing at font files this installer itself put there
        $ours = @($state.fonts | ForEach-Object { Join-Path $fontDir $_ })
        Get-Item $fontRegKey -ErrorAction SilentlyContinue | ForEach-Object {
          foreach ($n in $_.GetValueNames()) {
            if ($n -match '^JetBrainsMono-[^ ]+ \(TrueType\)$') {
              $v = [string]$_.GetValue($n)
              if ($ours -contains $v) { Remove-ItemProperty $fontRegKey -Name $n -ErrorAction SilentlyContinue }
            }
          }
        }
        # broadcast WM_FONTCHANGE so running apps notice the new font (no state change)
        try {
          if (-not ('Win32.Fonts' -as [type])) {
            Add-Type -Namespace Win32 -Name Fonts -MemberDefinition '[DllImport("user32.dll")] public static extern bool PostMessageW(System.IntPtr hWnd, uint Msg, System.IntPtr wParam, System.IntPtr lParam);'
          }
          [Win32.Fonts]::PostMessageW([IntPtr]0xffff, 0x001D, [IntPtr]::Zero, [IntPtr]::Zero) | Out-Null
        } catch {}
      }
      $state.fontDir = $fontDir
      if ($IsLinux) { & fc-cache -f 2>$null }
      Remove-Item $zip, $tmp -Recurse -Force -ErrorAction SilentlyContinue
      Write-Host "Font files installed: $count"
    }
    Save-State $state
  }

  Write-Host "`nInstalled. Fully restart VS Code so the font loads."
  Write-Host 'To undo later, run this script with -Action Uninstall (or Uninstall.cmd).'
  return
}

# ================= UNINSTALL =================
if (-not (Test-Path $statePath)) {
  Write-Host 'Nothing to uninstall: no install record was found for this VS Code.'
  return
}
$state = Read-State
$cur   = Read-Settings
Backup-Settings 'before-uninstall'

# 1. settings: restore originals, drop keys that did not exist before
foreach ($name in @($state.previous.Keys)) {
  $rec = $state.previous[$name]
  if ($rec.existed) { $cur[$name] = $rec.value }
  elseif ($cur.Contains($name)) { $cur.Remove($name) }
}
Save-Settings $cur
Write-Host 'Previous settings restored.'

# 2. extensions we installed
if (-not $SkipExtensions -and $state.extensions.Count -gt 0) {
  Assert-Code
  foreach ($id in $state.extensions) {
    Write-Host "Removing $id ..."
    Invoke-Code --uninstall-extension $id | Where-Object { $_ -match 'successfully|Error|Failed' }
  }
}

# 3. fonts we installed
if (-not ($SkipFont -or $KeepFont) -and $state.fonts.Count -gt 0) {
  $fd = if ($state.fontDir) { $state.fontDir } else { $fontDir }
  foreach ($name in $state.fonts) {
    $path = Join-Path $fd $name
    try {
      if (Test-Path $path) { Remove-Item $path -Force }
      if ($onWindows) {
        # remove only the registry entries that point at this exact file, so entries
        # the user made themselves (e.g. a manual font install) are left alone
        foreach ($regName in @("$(Get-JBFontRegName $name) (TrueType)", "$([IO.Path]::GetFileNameWithoutExtension($name)) (TrueType)")) {
          $entry = Get-ItemProperty $fontRegKey -Name $regName -ErrorAction SilentlyContinue
          if ($entry -and ($entry.$regName -eq $path)) {
            Remove-ItemProperty $fontRegKey -Name $regName -ErrorAction SilentlyContinue
          }
        }
      }
    } catch { Write-Warning "Could not remove $name (in use?). Close apps using it and re-run, or delete it manually." }
  }
  if ($IsLinux) { & fc-cache -f 2>$null }
  Write-Host 'JetBrains Mono files removed.'
}

Remove-Item $statePath -Force
Write-Host "`nUninstalled. Restart VS Code."
}
catch {
  Write-Host ''
  Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
  Write-Host 'Nothing further was changed after this point. See README.md > Troubleshooting.' -ForegroundColor Yellow
  exit 1
}
