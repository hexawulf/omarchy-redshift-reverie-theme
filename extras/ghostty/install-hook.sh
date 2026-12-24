#!/usr/bin/env bash
# Author: 0xWulf <dev@0xwulf.dev>
# Description: Install the Redshift Reverie Ghostty theme and an Omarchy
#              theme-set hook that selects it with the theme.
# Modified: 2026-12-24

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NAME="Redshift Reverie"
SLUG="redshift-reverie"
MARK="omarchy-ghostty-theme-hook-v1"
BEGIN="  # >>> $SLUG"
END="  # <<< $SLUG"

THEME_FILE="$HOME/.config/ghostty/themes/$NAME"
GHOSTTY_CONFIG="$HOME/.config/ghostty/config"
HOOK_FILE="$HOME/.config/omarchy/hooks/theme-set.d/20-ghostty-theme"
LINK_PATH="$HOME/.local/state/omarchy/current-ghostty-theme.conf"
INCLUDE_LINE="config-file = ?\"~/.local/state/omarchy/current-ghostty-theme.conf\""
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="$HOME/.local/state/$SLUG/backups/$STAMP"
LOG_FILE="$HOME/logs/$SLUG-ghostty-$STAMP.log"

DRY_RUN=0
UNINSTALL=0

usage() {
  cat <<'USAGE'
Usage: install-hook.sh [--uninstall] [--dry-run]

  --uninstall   Remove the theme file and the hook entry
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

backup() {
  mkdir -p "$BACKUP_DIR"
  cp -aL "$1" "$BACKUP_DIR/"
}

# Write through symlinks, so a dotfiles setup keeps its links.
replace_content() {
  local file="$1" content="$2"
  backup "$file"
  printf '%s\n' "$content" > "$file"
}

hook_kind() {
  if [[ ! -f "$HOOK_FILE" ]]; then echo none
  elif grep -q "$MARK" "$HOOK_FILE"; then echo ours
  elif grep -qE "^[[:space:]]*$SLUG\)" "$HOOK_FILE"; then echo has-entry
  elif grep -q 'case "$THEME_SLUG" in' "$HOOK_FILE" && grep -q 'THEMES_DIR=' "$HOOK_FILE"; then echo case
  else echo unknown
  fi
}
KIND="$(hook_kind)"

if (( UNINSTALL )); then
  say "Remove $THEME_FILE"
  (( DRY_RUN )) || rm -f "$THEME_FILE"
  if [[ "$KIND" == "has-entry" ]] && grep -qF "$BEGIN" "$HOOK_FILE"; then
    say "Remove the $SLUG entry from $HOOK_FILE"
    if (( ! DRY_RUN )); then
      replace_content "$HOOK_FILE" "$(awk -v b="$BEGIN" -v e="$END" '$0==b{skip=1} !skip{print} $0==e{skip=0}' "$HOOK_FILE")"
    fi
  elif [[ "$KIND" == "has-entry" ]]; then
    say "Keep $HOOK_FILE. Its $SLUG entry was not added by this script."
  fi
  if (( ! DRY_RUN )) && [[ -x "$HOOK_FILE" ]]; then
    "$HOOK_FILE"
  fi
  say "Done. A shared hook stays for your other Ghostty themes."
  exit 0
fi

if [[ "$KIND" == "unknown" ]]; then
  printf 'Error: %s exists and has an unknown format.\n' "$HOOK_FILE" >&2
  printf 'Copy the theme file by hand and set "theme = %s" in Ghostty.\n' "$NAME" >&2
  exit 1
fi

say "Copy the theme file to $THEME_FILE"
if (( ! DRY_RUN )); then
  mkdir -p "$(dirname "$THEME_FILE")" "$(dirname "$HOOK_FILE")" "$(dirname "$LINK_PATH")"
  install -m 0644 "$SCRIPT_DIR/$NAME" "$THEME_FILE"
fi

case "$KIND" in
  none|ours)
    say "Install the hook at $HOOK_FILE"
    (( DRY_RUN )) || install -m 0755 "$SCRIPT_DIR/20-ghostty-theme" "$HOOK_FILE"
    ;;
  case)
    say "Add a $SLUG entry to your existing $HOOK_FILE (backup in $BACKUP_DIR)"
    if (( ! DRY_RUN )); then
      replace_content "$HOOK_FILE" "$(awk -v b="$BEGIN" -v e="$END" -v s="$SLUG" -v n="$NAME" '
        {print}
        !done && /case "\$THEME_SLUG" in/ {
          print b; print "  " s ")"; print "    TARGET=\"$THEMES_DIR/" n "\""; print "    ;;"; print e; done=1
        }' "$HOOK_FILE")"
    fi
    ;;
  has-entry)
    say "Keep $HOOK_FILE. It already has a $SLUG entry."
    ;;
esac

if ! grep -qsF 'current-ghostty-theme.conf' "$GHOSTTY_CONFIG"; then
  say "Add one config-file line to $GHOSTTY_CONFIG (backup in $BACKUP_DIR)"
  if (( ! DRY_RUN )); then
    if [[ -f "$GHOSTTY_CONFIG" ]]; then backup "$GHOSTTY_CONFIG"; fi
    printf '\n# Colors for the active Omarchy theme (20-ghostty-theme hook)\n%s\n' "$INCLUDE_LINE" >> "$GHOSTTY_CONFIG"
  fi
fi

(( DRY_RUN )) || "$HOOK_FILE"
say "Done. Ghostty follows the theme."
