# cachyos-hyprland-config

Personal CachyOS + Hyprland (Omarchy) configuration snapshot.

## Layout

```
config/         # ~/.config/ subdirs (hypr, waybar, walker, mako, terminals, fish)
home/           # shell rc files (.bashrc, .zshrc, ...)
packages/       # pacman.txt, aur.txt
scripts/        # sync-up.sh, sync-down.sh, install-packages.sh
```

## Snapshot strategy (not stow)

Configs are **copied** into the repo, not symlinked. Omarchy rewrites several
files on update, which would break stow symlinks. The `sync-up.sh` /
`sync-down.sh` scripts move files between `$HOME` and the repo on demand.

## Update repo from current machine

```bash
./scripts/sync-up.sh
git add -A
git commit -m "snapshot: $(date +%F)"
git push
```

## Bootstrap a fresh machine

1. Install CachyOS + Omarchy as usual.
2. Clone:
   ```bash
   git clone https://github.com/<user>/cachyos-hyprland-config ~/cachyos-hyprland-config
   ```
3. Install packages:
   ```bash
   ~/cachyos-hyprland-config/scripts/install-packages.sh
   ```
4. Apply configs:
   ```bash
   ~/cachyos-hyprland-config/scripts/sync-down.sh
   ```
5. Re-login or restart Hyprland.

## What's excluded

- `*.bak*`, `*.original*` — Omarchy upgrade backups
- `fish_variables`, `fish_history` — machine-specific
- Caches, logs, tokens (see `.gitignore`)
