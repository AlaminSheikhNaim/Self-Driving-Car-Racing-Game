#!/usr/bin/env bash
# Usage: bash push_to_github.sh https://github.com/YOUR_USERNAME/ai-racing-league.git
set -e
if [ -z "$1" ]; then echo "Give the repo URL, e.g. bash push_to_github.sh https://github.com/you/ai-racing-league.git"; exit 1; fi
git config user.name  >/dev/null 2>&1 || git config user.name  "$(read -p 'Your name: ' n; echo $n)"
git config user.email >/dev/null 2>&1 || git config user.email "$(read -p 'Your GitHub email: ' e; echo $e)"
git add -A
git commit -m "AI Racing League" || true
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin "$1"
git push -u origin main
