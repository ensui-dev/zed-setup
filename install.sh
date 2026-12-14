#!/usr/bin/env bash
set -e
mkdir -p ~/.config/zed ~/.local/bin ~/.local/share/applications
cp -v config/*.json ~/.config/zed/
[ -d config/snippets ] && cp -rv config/snippets ~/.config/zed/
[ -f desktop/dev.zed.Zed.desktop ] && cp -v desktop/dev.zed.Zed.desktop ~/.local/share/applications/ && update-desktop-database ~/.local/share/applications 2>/dev/null || true
cp -v bin/* ~/.local/bin/ 2>/dev/null && chmod +x ~/.local/bin/* || true
echo "Zed configuration deployed!"
