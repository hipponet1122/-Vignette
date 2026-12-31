# macOS 打包（macOS packaging）

本 fork 在原作者 Winston372 的 `desktop/`（Electron 殼，原出 Windows 版）基礎上，補了 **macOS arm64 打包**。

## 一鍵打包

```bash
./desktop-mac/build-mac.sh
```

產物在 `desktop/dist/mac-arm64/Vignette.app`（未簽章，本機 ad-hoc 簽即可自用）。
裝法：整包 `Vignette.app` 拖進 `/Applications`，首次開若跳開發者驗證，右鍵→打開。

## 前置需求

- macOS arm64（Apple Silicon）
- Node.js（實測 v26）＋網路（electron-builder 會抓 Electron 二進位）
- 若 npm 擋了 install script：`node node_modules/electron/install.js` 手動補跑

## 与原專案的差異

只新增 `build-mac.sh` 與本說明，未改動任何原始碼；原作者 README 與 `desktop/package.json` 原樣保留。

Upstream: https://github.com/Winston372/-Vignette
