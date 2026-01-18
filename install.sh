printf '%s\n' \
  '#!/bin/sh' \
  'set -eu' \
  '' \
  'THEME_NAME="Material-3-icons"' \
  'DEST_USER="$HOME/.local/share/icons"' \
  'DEST_SYSTEM="/usr/share/icons"' \
  'INSTALL_BASE="$DEST_USER"' \
  'DO_SET=1' \
  'DO_RESTART=1' \
  '' \
  'usage() {' \
  '  echo "Usage: ./install.sh [--system] [--no-set] [--no-restart]"' \
  '}' \
  '' \
  'while [ $# -gt 0 ]; do' \
  '  case "$1" in' \
  '    --system)' \
  '      INSTALL_BASE="$DEST_SYSTEM"' \
  '      shift' \
  '      ;;' \
  '    --no-set)' \
  '      DO_SET=0' \
  '      shift' \
  '      ;;' \
  '    --no-restart)' \
  '      DO_RESTART=0' \
  '      shift' \
  '      ;;' \
  '    -h|--help)' \
  '      usage' \
  '      exit 0' \
  '      ;;' \
  '    *)' \
  '      echo "Unknown option: $1" >&2' \
  '      usage' \
  '      exit 1' \
  '      ;;' \
  '  esac' \
  'done' \
  '' \
  'SRC_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)' \
  'DST_DIR="$INSTALL_BASE/$THEME_NAME"' \
  '' \
  'copy_files() {' \
  '  if command -v rsync >/dev/null 2>&1; then' \
  '    rsync -a --delete "$SRC_DIR"/ "$DST_DIR"/' \
  '  else' \
  '    rm -rf "$DST_DIR"' \
  '    mkdir -p "$DST_DIR"' \
  '    cp -R "$SRC_DIR"/. "$DST_DIR"/' \
  '  fi' \
  '}' \
  '' \
  'if [ "$INSTALL_BASE" = "$DEST_SYSTEM" ]; then' \
  '  command -v sudo >/dev/null 2>&1 || { echo "sudo required for system install" >&2; exit 1; }' \
  '  sudo mkdir -p "$DST_DIR"' \
  '  sudo sh -c "$(printf %q copy_files)"' \
  'else' \
  '  mkdir -p "$DST_DIR"' \
  '  copy_files' \
  'fi' \
  '' \
  'if command -v gtk-update-icon-cache >/dev/null 2>&1; then' \
  '  gtk-update-icon-cache -f -t "$DST_DIR" >/dev/null 2>&1 || true' \
  'fi' \
  '' \
  'if [ "$DO_SET" -eq 1 ] && command -v gsettings >/dev/null 2>&1; then' \
  '  gsettings set org.gnome.desktop.interface icon-theme "$THEME_NAME" >/dev/null 2>&1 || true' \
  'fi' \
  '' \
  'if [ "$DO_RESTART" -eq 1 ] && command -v nautilus >/dev/null 2>&1; then' \
  '  nautilus -q >/dev/null 2>&1 || true' \
  'fi' \
  '' \
  'echo "Installed icon theme: $THEME_NAME"' |
  cat >Material-3-icons/install.sh
