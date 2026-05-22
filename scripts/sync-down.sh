#!/usr/bin/env bash
# Copy configs from repo into $HOME. Run on a fresh machine after cloning.
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
CFG="$HOME/.config"

read -rp "This will overwrite configs in ~/.config. Continue? [y/N] " ans
[[ "$ans" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 1; }

mkdir -p "$CFG"
for d in "$REPO"/config/*/; do
  name=$(basename "$d")
  echo "==> $name"
  mkdir -p "$CFG/$name"
  rsync -a "$d" "$CFG/$name/"
done

for f in "$REPO"/home/.*; do
  [ -f "$f" ] || continue
  name=$(basename "$f")
  cp "$f" "$HOME/$name"
  echo "==> ~/$name"
done

echo "Done. Re-login or restart Hyprland to apply."
