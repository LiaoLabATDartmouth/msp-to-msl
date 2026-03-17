#!/bin/bash
# Complete setup: authenticate, create repo, push, run conversion
set -e
cd "$(dirname "$0")"

echo "=== MSP → MSL Conversion Setup ==="
echo ""

# Check gh auth (needs GH_TOKEN for non-interactive, or run: gh auth login)
if ! gh auth status 2>/dev/null; then
  echo "Step 1: Log in to GitHub"
  echo "  Run: gh auth login"
  echo "  Choose: GitHub.com → HTTPS → Login with a web browser"
  echo ""
  echo "  Or set GH_TOKEN: export GH_TOKEN=your_personal_access_token"
  exit 1
fi

# Get username
USER=$(gh api user -q .login)
echo "Logged in as: $USER"
echo ""

# Create repo (idempotent)
REPO="msp-to-msl"
if ! gh repo view "$USER/$REPO" &>/dev/null; then
  echo "Step 2: Creating repo $USER/$REPO"
  gh repo create "$REPO" --public --source=. --remote=origin --push
else
  echo "Step 2: Repo exists, pushing..."
  git remote remove origin 2>/dev/null || true
  gh repo set-default "$USER/$REPO"
  git remote add origin "https://github.com/$USER/$REPO.git"
  git push -u origin main
fi

echo ""
echo "=== Done! ==="
echo "  Workflow is running: https://github.com/$USER/$REPO/actions"
echo "  Wait ~5-10 min, then download the MoNA-GC-MS-MSL artifact"
echo ""
