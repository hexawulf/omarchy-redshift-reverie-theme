#!/usr/bin/env bash
# Author: 0xWulf <dev@0xwulf.dev>
# Description: Install the Redshift Reverie Fastfetch layout and an Omarchy
#              theme-set hook that selects it with the theme.
# Modified: 2026-12-24

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SLUG="redshift-reverie"
FF_DIR="$HOME/.config/fastfetch"
FF_CONFIG="$FF_DIR/config.jsonc"
FF_DEFAULT="$FF_DIR/default.jsonc"
THEME_FF_DIR="$FF_DIR/themes/$SLUG"
HOOK_FILE="$HOME/.config/omarchy/hooks/theme-set.d/25-fastfetch-theme"
LOG_FILE="$HOME/logs/$SLUG-fastfetch-$(date +%Y%m%d-%H%M%S).log"

DRY_RUN=0
UNINSTALL=0

usage() {
  cat <<'USAGE'
Usage: install-hook.sh [--uninstall] [--dry-run]

  --uninstall   Remove the layout. Your own config comes back.
  --dry-run     Print the actions and change nothing
  -h, --help    Show this help message
USAGE
}

while (( $# > 0 )); do
  case "$1" in
    --uninstall) UNINSTALL=1; shift ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Error: unknown argument: %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
done

say() {
  if (( DRY_RUN )); then
    printf '[dry-run] %s\n' "$*"
  else
    mkdir -p "$HOME/logs"
    printf '%s\n' "$*" | tee -a "$LOG_FILE"
  fi
}

# The hook is shared: any theme with a folder in ~/.config/fastfetch/themes uses it.
hook_is_compatible() {
  grep -qsF 'themes/${THEME_SLUG}/config.jsonc' "$HOOK_FILE"
}

if (( UNINSTALL )); then
  say "Remove config.jsonc and logo.txt from $THEME_FF_DIR"
  if (( ! DRY_RUN )); then
    rm -f "$THEME_FF_DIR/config.jsonc" "$THEME_FF_DIR/logo.txt"
    rmdir "$THEME_FF_DIR" 2>/dev/null || true
  fi
  if (( ! DRY_RUN )) && [[ -x "$HOOK_FILE" ]] && hook_is_compatible; then
    "$HOOK_FILE"
  fi
  others="$(find "$FF_DIR/themes" -mindepth 1 -maxdepth 1 -type d ! -name "$SLUG" 2>/dev/null || true)"
  if [[ -n "$others" ]]; then
    say "Keep the shared hook. Other themes use it."
  else
    say "Remove the hook and restore your own config"
    if (( ! DRY_RUN )); then
      if hook_is_compatible; then rm -f "$HOOK_FILE"; fi
      if [[ -L "$FF_CONFIG" ]]; then
        rm -f "$FF_CONFIG"
        if [[ -f "$FF_DEFAULT" ]]; then mv "$FF_DEFAULT" "$FF_CONFIG"; fi
      fi
    fi
  fi
  say "Done."
  exit 0
fi

if [[ -f "$HOOK_FILE" ]] && ! hook_is_compatible; then
  printf 'Error: %s exists and has an unknown format.\n' "$HOOK_FILE" >&2
  exit 1
fi

say "Copy config.jsonc and logo.txt to $THEME_FF_DIR"
if [[ -f "$FF_CONFIG" && ! -L "$FF_CONFIG" && ! -f "$FF_DEFAULT" ]]; then
  say "Keep your own config as $FF_DEFAULT"
fi
if [[ -f "$HOOK_FILE" ]]; then
  say "Keep the hook at $HOOK_FILE. It already supports this layout."
else
  say "Install the hook at $HOOK_FILE"
fi

if (( ! DRY_RUN )); then
  mkdir -p "$THEME_FF_DIR" "$(dirname "$HOOK_FILE")"
  install -m 0644 "$SCRIPT_DIR/config.jsonc" "$SCRIPT_DIR/logo.txt" "$THEME_FF_DIR/"
  [[ -f "$HOOK_FILE" ]] || install -m 0755 "$SCRIPT_DIR/25-fastfetch-theme" "$HOOK_FILE"
  "$HOOK_FILE"
fi
say "Done. Fastfetch follows the theme."
