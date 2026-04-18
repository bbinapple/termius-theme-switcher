# Termius Theme Switcher

**One-click switch Termius's built-in themes to macOS Terminal.app** — with a SwiftBar menu bar UI.

**一键将 Termius 内置主题应用到 macOS Terminal.app** — 支持菜单栏快速切换。

![menu preview](docs/screenshot-menu.png)

---

## Features / 功能

- 🎨 **64 themes** extracted directly from your local Termius.app installation
- 🖱️ **SwiftBar menu bar UI** — click to switch, no typing required
- 🪟 **Per-window theming** — each Terminal window gets its own theme
- 🌙☀️ **Auto Dark/Light grouping** — themes sorted by background brightness
- 💾 **Backup & rollback** — undo the last switch or restore your original colors
- 🔄 **Color preview** — each menu item is rendered in that theme's foreground color

---

## Requirements / 环境要求

| Requirement | Notes |
|---|---|
| macOS 12+ | Terminal.app AppleScript support |
| [Termius.app](https://termius.com) | Must be installed (any version) |
| Node.js / npx | For extracting themes from the `.asar` bundle |
| [SwiftBar](https://swiftbar.app) | For the menu bar UI (auto-installed by `install.sh`) |

---

## Installation / 安装

```bash
git clone https://github.com/YOUR_USERNAME/termius-theme-switcher.git
cd termius-theme-switcher
bash install.sh
```

The install script will:
1. Check for Termius.app and Node.js
2. Install SwiftBar via Homebrew (if not already installed)
3. Copy `termius-theme` to `~/bin/`
4. Extract all themes from your local Termius installation
5. Install the SwiftBar plugin and launch it

---

## Usage / 使用

### Menu Bar (recommended) / 菜单栏（推荐）

Click the 🎨 icon in your menu bar:

```
🎨
───────────────────
当前：Tokyo Night         ← current theme
🔙 恢复原样               ← undo last switch
🔙 恢复出厂原样            ← restore original colors
───────────────────
🌙 Dark (48)
    Tokyo Night ✓
    Kanagawa Wave
    Catppuccin Mocha
    ...
☀️ Light (16)
    Catppuccin Latte
    Ayu Light
    ...
───────────────────
🔄 刷新主题库              ← re-extract from Termius
📂 打开主题文件夹
```

### CLI

```bash
# First time: extract themes from Termius
termius-theme extract

# List all themes
termius-theme list

# Apply a theme to the current window
termius-theme apply "Tokyo Night"
termius-theme apply "Catppuccin Mocha"
termius-theme apply "Rosé Pine"

# Undo last switch
termius-theme rollback

# Restore original colors (before first-ever switch)
termius-theme restore

# Show current theme
termius-theme current

# Show backup history
termius-theme history
```

---

## How It Works / 原理

Termius ships as an Electron app. Its built-in themes live inside the `app.asar` bundle:

```
/Applications/Termius.app/Contents/Resources/app.asar
  └── main-process/main-process.js   ← 64 theme objects here
```

This tool:
1. **Extracts** the `.asar` archive using `@electron/asar`
2. **Parses** theme objects (name, 16 ANSI colors, bg/fg/cursor/selection)
3. **Applies** colors to the current Terminal.app window tab via AppleScript

Each window's colors are set at the tab level, so multiple windows can have different themes simultaneously.

---

## Uninstall / 卸载

```bash
bash uninstall.sh
```

---

## Disclaimer / 免责声明

This tool **does not redistribute any Termius code or assets**. It only reads theme color data from your own local Termius installation.

Theme color values (hex codes like `#1a1b26`) are not copyrightable. This project contains no Termius binaries, images, or proprietary content.

本工具**不包含任何 Termius 的代码或资源**，仅从您本机已安装的 Termius 中读取主题颜色数据（十六进制色值）。

---

## Contributing / 贡献

PRs welcome! Ideas:
- iTerm2 support (profile import via XML plist)
- Ghostty / Alacritty / Kitty support
- Automatic re-extraction when Termius updates

---

## License / 许可

MIT — see [LICENSE](LICENSE)
