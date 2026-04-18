#!/usr/bin/env bash
set -e

BOLD="\033[1m"
GREEN="\033[32m"
YELLOW="\033[33m"
RED="\033[31m"
RESET="\033[0m"

ok()   { echo -e "${GREEN}✅ $*${RESET}"; }
warn() { echo -e "${YELLOW}⚠️  $*${RESET}"; }
err()  { echo -e "${RED}❌ $*${RESET}"; exit 1; }
info() { echo -e "${BOLD}$*${RESET}"; }

echo ""
info "=== Termius Theme Switcher — 安装向导 ==="
echo ""

# ── 1. 检查 macOS ────────────────────────────────────────
[[ "$(uname)" == "Darwin" ]] || err "仅支持 macOS"

# ── 2. 检查 Termius ──────────────────────────────────────
ASAR="/Applications/Termius.app/Contents/Resources/app.asar"
[[ -f "$ASAR" ]] || err "未找到 Termius.app，请先安装 Termius"
ok "Termius.app 已检测到"

# ── 3. 检查 Node / npx ──────────────────────────────────
if ! command -v npx &>/dev/null; then
    warn "未找到 npx，正在安装 Node.js..."
    if command -v brew &>/dev/null; then
        brew install node
    else
        err "请先安装 Homebrew (https://brew.sh) 或 Node.js (https://nodejs.org)"
    fi
fi
ok "Node.js / npx 已就绪"

# ── 4. 安装 SwiftBar ─────────────────────────────────────
if ! command -v swiftbar &>/dev/null && [[ ! -d "/Applications/SwiftBar.app" ]]; then
    if command -v brew &>/dev/null; then
        info "正在安装 SwiftBar..."
        brew install --cask swiftbar
        ok "SwiftBar 安装完成"
    else
        warn "未安装 SwiftBar，请手动从 https://swiftbar.app 下载安装"
        warn "安装后重新运行此脚本，或手动复制 plugins/termius-theme.5m.sh 到 SwiftBar 插件目录"
    fi
else
    ok "SwiftBar 已就绪"
fi

# ── 5. 安装 CLI 脚本 ─────────────────────────────────────
BIN_DIR="$HOME/bin"
mkdir -p "$BIN_DIR"
CLI_SRC="$(cd "$(dirname "$0")" && pwd)/bin/termius-theme"
CLI_DST="$BIN_DIR/termius-theme"

[[ -f "$CLI_SRC" ]] || err "找不到 bin/termius-theme，请在项目根目录运行此脚本"
cp "$CLI_SRC" "$CLI_DST"
chmod +x "$CLI_DST"
ok "CLI 已安装到 $CLI_DST"

# 确保 ~/bin 在 PATH 里
SHELL_RC=""
if [[ "$SHELL" == *"zsh"* ]]; then
    SHELL_RC="$HOME/.zshrc"
elif [[ "$SHELL" == *"bash"* ]]; then
    SHELL_RC="$HOME/.bash_profile"
fi
if [[ -n "$SHELL_RC" ]] && ! grep -q 'HOME/bin' "$SHELL_RC" 2>/dev/null; then
    echo '[ -d "$HOME/bin" ] && export PATH="$HOME/bin:$PATH"' >> "$SHELL_RC"
    warn "已将 ~/bin 加入 PATH（$SHELL_RC），请重启终端或运行 source $SHELL_RC"
fi

# ── 6. 安装 SwiftBar 插件 ────────────────────────────────
PLUGIN_SRC="$(cd "$(dirname "$0")" && pwd)/plugins/termius-theme.5m.sh"
SWIFTBAR_DIR="$(defaults read com.ameba.SwiftBar PluginDirectory 2>/dev/null || echo "")"

if [[ -z "$SWIFTBAR_DIR" ]] || [[ ! -d "$SWIFTBAR_DIR" ]]; then
    SWIFTBAR_DIR="$HOME/swiftbar-plugins"
    mkdir -p "$SWIFTBAR_DIR"
    defaults write com.ameba.SwiftBar PluginDirectory "$SWIFTBAR_DIR"
    warn "SwiftBar 插件目录已设置为 $SWIFTBAR_DIR"
fi

cp "$PLUGIN_SRC" "$SWIFTBAR_DIR/termius-theme.5m.sh"
chmod +x "$SWIFTBAR_DIR/termius-theme.5m.sh"
ok "SwiftBar 插件已安装到 $SWIFTBAR_DIR"

# ── 7. 提取主题 ──────────────────────────────────────────
info "正在从 Termius 提取主题..."
"$CLI_DST" extract
echo ""

# ── 8. 启动 SwiftBar ─────────────────────────────────────
if [[ -d "/Applications/SwiftBar.app" ]]; then
    open -a SwiftBar 2>/dev/null || true
    ok "SwiftBar 已启动"
fi

echo ""
info "=== 安装完成 🎉 ==="
echo ""
echo "  CLI 命令："
echo "    termius-theme list            列出所有主题"
echo "    termius-theme apply \"Tokyo Night\"   切换主题"
echo "    termius-theme rollback        恢复上次颜色"
echo ""
echo "  菜单栏：点击 🎨 图标即可切换主题"
echo ""
