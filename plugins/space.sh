#!/bin/sh

# Nord Aurora colors for spaces
SPACE_COLORS=(
  "0xffbf616a"  # red
  "0xffd08770"  # orange
  "0xffebcb8b"  # yellow
  "0xffa3be8c"  # green
  "0xff8fbcbb"  # teal
  "0xff88c0d0"  # cyan
  "0xff81a1c1"  # blue
  "0xff5e81ac"  # deep blue
  "0xffb48ead"  # purple
  "0xffbf616a"  # red
)

POLAR_NIGHT_4=0xff4c566a
IDX=${1:-0}
COLOR=${SPACE_COLORS[$IDX]}

if [ "$SELECTED" = "true" ]; then
  sketchybar --set "$NAME" \
    icon.color=$COLOR \
    background.drawing=on \
    background.color=0x30${COLOR:4}
else
  sketchybar --set "$NAME" \
    icon.color=$POLAR_NIGHT_4 \
    background.drawing=off
fi
