#!/usr/bin/env bash
# Verlinkt alle (oder die angegebenen) Pakete nach $HOME.
#   ./install.sh            -> alle Pakete
#   ./install.sh nvim git   -> nur diese
set -euo pipefail
cd "$(dirname "$0")"
command -v stow >/dev/null || { echo "stow fehlt: sudo pacman -S stow"; exit 1; }
pkgs=("$@")
[ ${#pkgs[@]} -eq 0 ] && mapfile -t pkgs < <(find . -maxdepth 1 -mindepth 1 -type d ! -name '.*' -printf '%f\n' | sort)
# --no-folding: nur Dateien verlinken, nie ganze Ordner. So koennen Omarchy und
# andere Tools eigene Dateien in ~/.config ablegen, ohne im Repo zu landen.
stow --no-folding -v -t "$HOME" "${pkgs[@]}"
