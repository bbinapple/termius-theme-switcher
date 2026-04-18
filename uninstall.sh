#!/usr/bin/env bash
set -e

GREEN="\033[32m"
YELLOW="\033[33m"
BOLD="\033[1m"
RESET="\033[0m"

ok()   { echo -e "${GREEN}✅ $*${RESET}"; }
warn() { echo -e "${YELLOW}⚠️  $*${RESET}"; }
info() { echo -e "${BOLD}$*${RESET}"; }

echo ""
info "=== Termius Theme Switcher — 卸载 ==="
echo ""

# 移除 CLI
rm -f "$HOME/bin/termius-theme"
ok "CLI 已移除"

# 移除 SwiftBar 插件
SWIFTBAR_DIR="$(defaults read com.ameba.SwiftBar PluginDirectory 2>/dev/null || echo "$HOME/swiftbar-plugins")"
rm -f "$SWIFTBAR_DIR/termius-theme.5m.sh"
ok "SwiftBar 插件已移除"

# 提示数据目录
warn "主题数据保留在 ~/.termius-themes/（如需完全清除请手动删除）"
echo ""
read -p "是否删除 ~/.termius-themes/ 目录？[y/N] " ans
if [[ "$ans" =~ ^[Yy]$ ]]; then
    rm -rf "$HOME/.termius-themes"
    ok "主题数据已删除"
else
    ok "主题数据已保留"
fi

echo ""
info "=== 卸载完成 ==="
echo ""
