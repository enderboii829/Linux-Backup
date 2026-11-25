#!/usr/bin/env bash
ICON_DIR="$HOME/.local/share/icons/Papirus-Matugen"
mkdir -p "$ICON_DIR"
cp -rf /usr/share/icons/Papirus/* "$ICON_DIR/"
sed -i "s/Name=Papirus/Name=Papirus-Matugen/" "$ICON_DIR/index.theme"
find "$ICON_DIR" -type f -name "folder*.svg" -exec sed -i -e "s/#5294e2/{{colors.primary.default.hex}}/gi" -e "s/#4877b1/{{colors.inverse_primary.default.hex}}/gi" -e "s/#1d344f/{{colors.primary_container.default.hex}}/gi" {} +
gtk-update-icon-cache -f -t "$ICON_DIR" >/dev/null 2>&1
