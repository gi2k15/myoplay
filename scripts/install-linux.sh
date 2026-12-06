#!/usr/bin/env bash
# Builds the Arch/pacman package and installs it on this system.
set -euo pipefail
cd "$(dirname "$0")/.."

pnpm build
node scripts/build-electron.js
pnpm exec electron-builder --linux pacman

pkg=$(ls -t release/*.pacman | head -n 1)
echo "Installing $pkg"
sudo pacman -U --noconfirm "$pkg"
