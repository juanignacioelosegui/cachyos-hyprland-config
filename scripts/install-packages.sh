#!/usr/bin/env bash
# Install pacman + AUR packages from saved lists. Run on new machine.
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"

if ! command -v paru >/dev/null && ! command -v yay >/dev/null; then
  echo "Install an AUR helper first (paru or yay), then re-run." >&2
  exit 1
fi
HELPER=$(command -v paru || command -v yay)

echo "==> Official repo packages"
sudo pacman -S --needed --noconfirm - < "$REPO/packages/pacman.txt"

echo "==> AUR packages"
"$HELPER" -S --needed --noconfirm - < "$REPO/packages/aur.txt"

echo "Done."
