#!/usr/bin/env bash
# Copy live configs from $HOME into this repo. Run before `git add`.
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
CFG="$HOME/.config"

# rsync excludes: backups, caches, machine-specific state, secrets
RSYNC_OPTS=(
  -a --delete
  --exclude='*.bak'
  --exclude='*.bak.*'
  --exclude='*.original'
  --exclude='*.original.*'
  --exclude='cache/'
  --exclude='Cache/'
  --exclude='logs/'
  --exclude='*.log'
  --exclude='fish_variables'
  --exclude='fish_history'
)

dirs=(hypr waybar walker mako alacritty kitty ghostty foot fish)
for d in "${dirs[@]}"; do
  if [ -d "$CFG/$d" ]; then
    echo "==> $d"
    mkdir -p "$REPO/config/$d"
    rsync "${RSYNC_OPTS[@]}" "$CFG/$d/" "$REPO/config/$d/"
  fi
done

# Home-level shell rc files
for f in .bashrc .bash_profile .zshrc .profile; do
  if [ -f "$HOME/$f" ]; then
    cp "$HOME/$f" "$REPO/home/$f"
  fi
done

# Package lists
pacman -Qqen > "$REPO/packages/pacman.txt"
pacman -Qqem > "$REPO/packages/aur.txt"

echo "Done. Review with: cd $REPO && git status"
