#!/usr/bin/env bash
KITTY_THEME="$HOME/.local/state/quickshell/user/generated/terminal/kitty-theme.conf"
GHOSTTY_THEME="$HOME/.config/ghostty/themes/matugen"
[[ -f "$KITTY_THEME" ]] || exit 0
awk '/^(background|foreground)[[:space:]]+/ { print $1 " = " $2 } /^cursor[[:space:]]+/ { print "cursor-color = " $2 } /^selection_background[[:space:]]+/ { print "selection-background = " $2 } /^selection_foreground[[:space:]]+/ { print "selection-foreground = " $2 } /^color([0-9]+)[[:space:]]+/ { sub(/^color/, "", $1); print "palette = " $1 "=" $2 }' "$KITTY_THEME" > "$GHOSTTY_THEME"
pkill -SIGUSR2 ghostty 2>/dev/null || true
