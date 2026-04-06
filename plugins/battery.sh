#!/bin/sh

# Nord colors
AURORA_GREEN=0xffa3be8c
AURORA_YELLOW=0xffebcb8b
AURORA_ORANGE=0xffd08770
AURORA_RED=0xffbf616a
FROST_CYAN=0xff88c0d0

PERCENTAGE="$(pmset -g batt | grep -Eo "\d+%" | cut -d% -f1)"
CHARGING="$(pmset -g batt | grep 'AC Power')"

if [ "$PERCENTAGE" = "" ]; then
  exit 0
fi

case "${PERCENTAGE}" in
  9[0-9]|100) ICON=""; COLOR=$AURORA_GREEN ;;
  [6-8][0-9]) ICON=""; COLOR=$AURORA_GREEN ;;
  [4-5][0-9]) ICON=""; COLOR=$AURORA_YELLOW ;;
  [2-3][0-9]) ICON=""; COLOR=$AURORA_ORANGE ;;
  *) ICON=""; COLOR=$AURORA_RED ;;
esac

if [[ "$CHARGING" != "" ]]; then
  ICON=""
  COLOR=$FROST_CYAN
fi

sketchybar --set "$NAME" \
  icon="$ICON" \
  icon.color=$COLOR \
  label="${PERCENTAGE}%" \
  background.border_color=$COLOR
