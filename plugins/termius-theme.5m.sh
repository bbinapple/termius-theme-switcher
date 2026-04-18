#!/usr/bin/env bash
# Termius 主题切换器 - SwiftBar 插件
# 每 5 分钟自动刷新，点击菜单项立即切换

export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/bin:$PATH"

exec "$HOME/bin/termius-theme" swiftbar
