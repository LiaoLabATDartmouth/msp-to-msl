#!/bin/bash
# One-command setup: push to GitHub and run MSP→MSL conversion
# Prerequisites: GitHub account, repo "msp-to-msl" created at https://github.com/new?name=msp-to-msl

set -e
REPO_URL="${1:-}"
if [ -z "$REPO_URL" ]; then
  echo "Usage: ./PUSH_AND_RUN.sh https://github.com/YOUR_USERNAME/msp-to-msl.git"
  echo ""
  echo "1. Create repo: https://github.com/new?name=msp-to-msl (empty, no README)"
  echo "2. Run: ./PUSH_AND_RUN.sh https://github.com/YOUR_USERNAME/msp-to-msl.git"
  echo "3. Go to Actions → MSP to MSL → Run workflow"
  echo "4. Download artifact when done"
  exit 1
fi

cd "$(dirname "$0")"
git remote remove origin 2>/dev/null || true
git remote add origin "$REPO_URL"
git push -u origin main
echo ""
echo "✅ Pushed! Now:"
echo "   1. Go to: $REPO_URL/actions"
echo "   2. Click 'MSP to MSL' → 'Run workflow'"
echo "   3. Wait ~5-10 min, then download the MoNA-GC-MS-MSL artifact"
