#!/usr/bin/env bash
# xlb-scanner 배포 스크립트
# 사용: ./deploy.sh <owner/repo>   (예: ./deploy.sh kwonfm13-jpg/xlb-scanner)
# 저장소가 이미 존재해야 합니다(공개 저장소). 푸시 후 Actions가 Pages를 켜고 배포합니다.
set -euo pipefail

REPO="${1:-kwonfm13-jpg/xlb-scanner}"
cd "$(dirname "$0")"

if ! gh repo view "$REPO" >/dev/null 2>&1; then
  echo "저장소 $REPO 를 볼 수 없습니다. 먼저 생성되었는지 확인하세요."
  exit 1
fi

git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/${REPO}.git"
git push -u origin main --force
echo "푸시 완료: https://github.com/${REPO}"

echo "--- Actions 실행 대기 ---"
sleep 10
gh run list -R "$REPO" --limit 3
