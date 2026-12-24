#!/usr/bin/env bash
# Author: 0xWulf <dev@0xwulf.dev>
# Description: Opt-in installer for the Redshift Reverie FFmpeg zoom-on-load effect
#              (supports Omarchy native backgrounds/intros or theme-set.d hook).
# Modified: 2026-12-24

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

MODE="hook"
RES="2560x1440"
FPS="60"
DURATION="5.0"
ZOOM="1.12"
DIRECTION="settle"
DRY_RUN=0
UNINSTALL=0

HOOK_DIR="$HOME/.config/omarchy/hooks/theme-set.d"
HOOK_FILE="$HOOK_DIR/30-redshift-reverie-zoom"
CACHE_VIDEO="${XDG_CACHE_HOME:-$HOME/.cache}/omarchy/redshift-reverie/01-redshift-reverie-zoom.mp4"
THEME_DIR="$HOME/.config/omarchy/themes/redshift-reverie"
NATIVE_VIDEO="$THEME_DIR/backgrounds/intros/01-redshift-reverie.mp4"

usage() {
  cat <<'EOF'
Usage: install-hook.sh [options]

Options:
  --mode hook|native   "hook" renders to ~/.cache and installs ~/.config/omarchy/hooks/theme-set.d/30-redshift-reverie-zoom;
                       "native" renders into ~/.config/omarchy/themes/redshift-reverie/backgrounds/intros/01-redshift-reverie.mp4
                       so Omarchy's built-in OWE intro runner plays it automatically (default: hook)
  --res WxH            Resolution passed to render-zoom-intro.sh (default: 2560x1440)
  --fps N              FPS passed to render-zoom-intro.sh (default: 60)
  --duration SEC       Duration passed to render-zoom-intro.sh (default: 5.0)
  --zoom FACTOR        Zoom factor passed to render-zoom-intro.sh (default: 1.12)
  --direction MODE     "settle" or "in" (default: settle)
  --uninstall          Remove the hook and the cached video. The intro that ships with the theme stays.
  --dry-run            Show actions without writing files
  -h, --help           Show this help message
EOF
}

while (( $# > 0 )); do
  case "$1" in
    --mode) MODE="$2"; shift 2 ;;
    --res) RES="$2"; shift 2 ;;
    --fps) FPS="$2"; shift 2 ;;
    --duration) DURATION="$2"; shift 2 ;;
    --zoom) ZOOM="$2"; shift 2 ;;
    --direction) DIRECTION="$2"; shift 2 ;;
    --uninstall) UNINSTALL=1; shift ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Error: unknown argument: %s\n' "$1" >&2; usage >&2; exit 1 ;;
  esac
done

if [[ "$MODE" != "hook" && "$MODE" != "native" ]]; then
  printf 'Error: --mode must be "hook" or "native"\n' >&2
  exit 1
fi

LOG_FILE="$HOME/logs/redshift-reverie-zoom-install-$(date +%Y%m%d-%H%M%S).log"
if (( ! DRY_RUN )); then
  mkdir -p "$HOME/logs"
  exec > >(tee -a "$LOG_FILE") 2>&1
fi

if (( UNINSTALL )); then
  if (( DRY_RUN )); then
    printf '[dry-run] Would remove %s and %s (if present)\n' "$HOOK_FILE" "$CACHE_VIDEO"
    exit 0
  fi
  # The intro in backgrounds/intros/ ships with the theme, so it stays.
  rm -f "$HOOK_FILE" "$CACHE_VIDEO"
  printf 'Removed Redshift Reverie zoom-on-load hook and cached video.\n'
  exit 0
fi

RENDER_SCRIPT="$SCRIPT_DIR/render-zoom-intro.sh"
PLAY_SCRIPT="$SCRIPT_DIR/play-zoom-on-load.sh"

if [[ "$MODE" == "native" ]]; then
  if (( DRY_RUN )); then
    printf '[dry-run] Would render native Omarchy intro to %s\n' "$NATIVE_VIDEO"
    exit 0
  fi
  "$RENDER_SCRIPT" \
    --input "$REPO_ROOT/backgrounds/01-redshift-reverie.jpeg" \
    --out "$NATIVE_VIDEO" \
    --res "$RES" --fps "$FPS" --duration "$DURATION" --zoom "$ZOOM" --direction "$DIRECTION"
  printf 'Installed native Omarchy intro: %s\n' "$NATIVE_VIDEO"
  exit 0
fi

if (( DRY_RUN )); then
  printf '[dry-run] Would render intro to %s\n' "$CACHE_VIDEO"
  printf '[dry-run] Would install Omarchy theme-set hook at %s\n' "$HOOK_FILE"
  exit 0
fi

if [[ -f "$NATIVE_VIDEO" ]]; then
  printf 'Note: Omarchy already plays %s. The hook only runs if you delete that file.\n' "$NATIVE_VIDEO"
fi

"$RENDER_SCRIPT" \
  --input "$REPO_ROOT/backgrounds/01-redshift-reverie.jpeg" \
  --out "$CACHE_VIDEO" \
  --res "$RES" --fps "$FPS" --duration "$DURATION" --zoom "$ZOOM" --direction "$DIRECTION"

mkdir -p "$HOOK_DIR"
cat > "$HOOK_FILE" <<EOF
#!/usr/bin/env bash
# Auto-installed by omarchy-redshift-reverie-theme/extras/zoom-on-load/install-hook.sh
set -euo pipefail

THEME_SLUG="\${1:-}"
if [[ -z "\$THEME_SLUG" && -f "\$HOME/.local/state/omarchy/current/theme.name" ]]; then
  THEME_SLUG="\$(<"\$HOME/.local/state/omarchy/current/theme.name")"
fi

if [[ "\$THEME_SLUG" != "redshift-reverie" ]]; then
  exit 0
fi

# Do nothing if Omarchy already played a native backgrounds/intros clip.
if [[ -f "$NATIVE_VIDEO" ]]; then
  exit 0
fi

if [[ -x "$PLAY_SCRIPT" && -f "$CACHE_VIDEO" ]]; then
  setsid "$PLAY_SCRIPT" --video "$CACHE_VIDEO" </dev/null >/dev/null 2>&1 &
fi
EOF
chmod +x "$HOOK_FILE"

printf 'Installed Omarchy theme-set hook: %s\n' "$HOOK_FILE"
printf 'Rendered intro video: %s\n' "$CACHE_VIDEO"
