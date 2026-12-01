#!/bin/bash
# MouseBERT 정적 사이트 → GitHub Pages 최초 퍼블리시 (한 번만 실행)
# 사용법: cd ~/Downloads/MouseBERT/static_site && bash publish.sh
set -e
USER_GH="kdh4win4"
REPO="mousebert-site"

cd "$(dirname "$0")"

# 1) GitHub CLI 확인
if ! command -v gh >/dev/null; then
  echo "▶ GitHub CLI(gh)가 없습니다. 설치: brew install gh  → 다시 실행하세요."; exit 1
fi
gh auth status >/dev/null 2>&1 || gh auth login --web

# 2) git 저장소 만들기 + 첫 커밋
if [ ! -d .git ]; then
  git init -b main
fi
git add -A
git commit -m "MouseBERT static site" || echo "(변경 없음)"

# 3) GitHub 저장소 생성 + 업로드
if ! gh repo view "$USER_GH/$REPO" >/dev/null 2>&1; then
  gh repo create "$USER_GH/$REPO" --public --source=. --remote=origin --push \
     --description "MouseBERT — mouse knowledge-graph triangulation (mousebert.org)"
else
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$USER_GH/$REPO.git"
  git push -u origin main
fi

# 4) GitHub Pages 켜기 (main 브랜치 루트) + 커스텀 도메인
gh api -X POST "repos/$USER_GH/$REPO/pages" \
   -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 \
   || echo "(Pages 이미 켜져 있음)"
gh api -X PUT "repos/$USER_GH/$REPO/pages" -f cname=mousebert.org >/dev/null 2>&1 || true

echo ""
echo "✅ 업로드 완료"
echo "   임시 주소:  https://$USER_GH.github.io/$REPO/  (1~2분 후)"
echo "   다음 단계:  Namecheap DNS 설정 (README_LAUNCH.md 2번)"
