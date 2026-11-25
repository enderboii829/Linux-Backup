#!/usr/bin/env bash
INTERNAL="eDP-1"
LID_STATE=$(awk "{print \$2}" /proc/acpi/button/lid/*/state 2>/dev/null)
HAS_EXTERNAL=$(hyprctl monitors all -j | grep -v "\"name\": \"$INTERNAL\"" | grep -c "\"name\":")

if [[ "$LID_STATE" == "closed" && "$HAS_EXTERNAL" -gt 0 ]]; then
    hyprctl keyword monitor "$INTERNAL, disable"
else
    hyprctl keyword monitor "$INTERNAL, preferred, auto, 1"
fi
