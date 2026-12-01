#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

backup_and_copy() {
  local src="$1"
  local dest="$2"

  if [ -e "$dest" ]; then
    mkdir -p "$BACKUP_DIR/$(dirname "${dest#"$HOME/"}")"
    cp -a "$dest" "$BACKUP_DIR/${dest#"$HOME/"}"
  fi

  mkdir -p "$(dirname "$dest")"
  cp -a "$src" "$dest"
}

echo "Installing CachyOS dotfiles from $REPO_DIR..."
echo "Existing configs (if any) will be backed up to $BACKUP_DIR"

# TUI & Shell configs
for dir in fastfetch fish mpd cava rmpc; do
  backup_and_copy "$REPO_DIR/config/$dir" "$HOME/.config/$dir"
done

# Konsole profiles & colorschemes
mkdir -p "$HOME/.local/share/konsole"
for file in "$REPO_DIR"/local/share/konsole/*; do
  [ -e "$file" ] || continue
  backup_and_copy "$file" "$HOME/.local/share/konsole/$(basename "$file")"
done

# KDE Plasma / KWin / Konsole rc files (opt-in prompt if interactive)
install_kde="y"
if [ -t 0 ]; then
  read -r -p "Also copy KDE rc files (kwinrc, plasmarc, konsolerc)? [y/N] " reply
  case "${reply,,}" in
    y|yes) install_kde="y" ;;
    *) install_kde="n" ;;
  esac
fi

if [ "$install_kde" = "y" ]; then
  for rc in "$REPO_DIR"/config/kde/*; do
    [ -e "$rc" ] || continue
    backup_and_copy "$rc" "$HOME/.config/$(basename "$rc")"
  done
  echo "KDE rc files copied. Log out and back in (or reload KWin) to apply."
fi

echo "Done!"
