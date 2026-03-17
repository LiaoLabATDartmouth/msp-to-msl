#!/bin/bash
# Run MSP→MSL conversion - paste these commands in Terminal
set -e
cd "$(dirname "$0")"

echo "Step 1: Log in to GitHub"
gh auth login -h github.com -p https -w

echo ""
echo "Step 2: Creating repo and running conversion..."
gh repo create msp-to-msl --public --source=. --remote=origin --push 2>/dev/null || {
  git remote remove origin 2>/dev/null || true
  gh repo set-default $(gh api user -q .login)/msp-to-msl
  git remote add origin https://github.com/$(gh api user -q .login)/msp-to-msl.git
  git push -u origin main
}

echo ""
echo "✅ Conversion running! Download artifact in ~5-10 min:"
echo "   https://github.com/$(gh api user -q .login)/msp-to-msl/actions"
