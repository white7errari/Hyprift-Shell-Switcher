#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/b1ond3d/Hyprift-Shell-Switcher.git"
BIN_DIR="$HOME/.local/bin"
CFG_DIR="$HOME/.config/quickshell/hyprift"
HYPR_CONF="$HOME/.config/hypr/hyprland.conf"
HYPR_LUA_KB="$HOME/.config/hypr/hyprland/keybinds.lua"
HYPR_LUA_BINDS="$HOME/.config/hypr/config/binds.lua"
HYPR_LUA_MAIN="$HOME/.config/hypr/hyprland.lua"

if [[ "${1:-}" == "--uninstall" ]]; then
  rm -rf "$BIN_DIR/hyprift" "$CFG_DIR" /tmp/hyprift-*
  for f in "$HYPR_CONF" "$HYPR_LUA_KB" "$HYPR_LUA_BINDS" "$HYPR_LUA_MAIN"; do
    [[ -f "$f" ]] && sed -i "/Hyprift Shell Switcher/d; /hyprift/d" "$f"
  done
  command -v hyprctl >/dev/null && hyprctl reload >/dev/null 2>&1 || true
  echo "✓ Uninstalled hyprift."
  exit 0
fi

for cmd in qs hyprctl; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "✗ Missing dependency: $cmd (install quickshell and hyprland first)"
    exit 1
  fi
done

SCRIPT_DIR=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

TMP_DIR=""
if [[ -z "$SCRIPT_DIR" || ! -f "$SCRIPT_DIR/bin/hyprift" ]]; then
  TMP_DIR="$(mktemp -d)"
  trap "rm -rf \"$TMP_DIR\"" EXIT
  echo "→ Downloading Hyprift..."
  git clone --depth=1 "$REPO_URL" "$TMP_DIR" >/dev/null 2>&1
  SCRIPT_DIR="$TMP_DIR"
fi

mkdir -p "$BIN_DIR" "$CFG_DIR"
install -m 755 "$SCRIPT_DIR/bin/hyprift" "$BIN_DIR/hyprift"
install -m 755 "$SCRIPT_DIR/install.sh" "$CFG_DIR/uninstall.sh"
install -m 644 "$SCRIPT_DIR/quickshell/hyprift/shell.qml" "$CFG_DIR/shell.qml"
if [[ -f "$SCRIPT_DIR/quickshell/hyprift/wallpaper.jpeg" ]]; then
  install -m 644 "$SCRIPT_DIR/quickshell/hyprift/wallpaper.jpeg" "$CFG_DIR/wallpaper.jpeg"
fi

LUA_TARGET=""
for f in "$HYPR_LUA_KB" "$HYPR_LUA_BINDS" "$HYPR_LUA_MAIN"; do
  [[ -f "$f" ]] && LUA_TARGET="$f" && break
done

if [[ -n "$LUA_TARGET" ]]; then
  if ! grep -q "hyprift" "$LUA_TARGET"; then
    printf "\n-- Hyprift Shell Switcher\nhl.bind(\"SUPER + H\", hl.dsp.exec_cmd(os.getenv(\"HOME\") .. \"/.local/bin/hyprift\"))\n" >> "$LUA_TARGET"
    hyprctl reload >/dev/null 2>&1 || true
    echo "✓ Bound SUPER + H in $LUA_TARGET"
  fi
elif [[ -f "$HYPR_CONF" ]] && ! grep -q "hyprift" "$HYPR_CONF"; then
  printf "\n# Hyprift Shell Switcher\nbind = SUPER, H, exec, %s/hyprift\n" "$BIN_DIR" >> "$HYPR_CONF"
  hyprctl reload >/dev/null 2>&1 || true
  echo "✓ Bound SUPER + H in $HYPR_CONF"
fi

case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "! Add $BIN_DIR to your PATH to run hyprift from anywhere." ;;
esac

echo "✓ Hyprift installed! Press SUPER + H to launch."
