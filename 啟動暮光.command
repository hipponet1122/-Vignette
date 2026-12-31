#!/bin/bash
# 暮光 Vignette 一鍵啟動：本機開伺服器＋瀏覽器直接打開
DIR="$(cd "$(dirname "$0")" && pwd)"
PORT=8791
if curl -s -m 1 "http://127.0.0.1:$PORT/" | grep -q "Vignette"; then
  echo "伺服器已在運行"
else
  cd "$DIR" && nohup python3 -m http.server $PORT --bind 0.0.0.0 > "$DIR/.server.log" 2>&1 &
  sleep 1
fi
open "http://127.0.0.1:$PORT/"
echo "已打開 http://127.0.0.1:$PORT/ （關掉此視窗不會停伺服器）"
