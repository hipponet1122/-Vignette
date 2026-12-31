#!/bin/bash
# 暮光 Vignette — macOS arm64 一鍵打包（在 repo 根目錄或任意位置執行皆可）
set -euo pipefail
cd "$(dirname "$0")/../desktop"

echo "→ 安裝依賴（已有則快過）"
npm install --no-audit --no-fund
[ -d node_modules/electron/dist ] || node node_modules/electron/install.js

echo "→ 複製網頁版進殼"
npm run copy >/dev/null

echo "→ 打包 macOS arm64（免安裝目錄版）"
npx electron-builder --mac --dir --arm64

APP="dist/mac-arm64/Vignette.app"
echo "→ ad-hoc 簽章"
xattr -cr "$APP"
codesign --force --deep --sign - "$APP"

echo "✅ 完成：$(pwd)/$APP"
echo "   裝法：拖進 /Applications；首次開右鍵→打開（繞過開發者驗證）"
