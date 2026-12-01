#!/bin/bash
# 사이트 수정 후 다시 올리기:  cd ~/Downloads/MouseBERT/static_site && bash update.sh
set -e
cd "$(dirname "$0")"
git add -A
git commit -m "update $(date +%Y-%m-%d)" || { echo "변경 없음"; exit 0; }
git push
echo "✅ 1~2분 후 https://mousebert.org 에 반영"
