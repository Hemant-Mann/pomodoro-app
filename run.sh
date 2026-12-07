#!/bin/bash
# Rebuild and (re)launch Pomodoro.
set -euo pipefail

cd "$(dirname "$0")"

./build.sh

# cowsay is optional (the app falls back to its own cows), so a "no" here is fine.
if ! command -v cowsay >/dev/null && command -v brew >/dev/null && [ -t 0 ]; then
    read -r -p "cowsay not found. Install it with 'brew install cowsay'? [y/N] " reply
    [[ $reply =~ ^[Yy]$ ]] && { brew install cowsay || echo "Install failed; using built-in cows."; }
fi

pkill -f "Pomodoro.app/Contents/MacOS/Pomodoro" 2>/dev/null || true
open build/Pomodoro.app

echo "Running — look for the 🍅 in your menu bar."
