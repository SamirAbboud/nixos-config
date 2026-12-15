#!/usr/bin/env bash

WALL="$HOME/Pictures/Wallpapers/wall1.png"
LOCK_IMG="$HOME/.cache/oxwm-lock.png"

# Regenerate cached darkened/blurred wallpaper only if missing or wallpaper changed
if [ ! -f "$LOCK_IMG" ] || [ "$WALL" -nt "$LOCK_IMG" ]; then
  mkdir -p "$HOME/.cache"
  magick "$WALL" -fill black -colorize 95% "$LOCK_IMG"
fi

exec i3lock \
  --nofork \
  --image="$LOCK_IMG" \
  --fill \
  --indicator \
  --radius 215 \
  --ring-width 10 \
  --inside-color=1a1b26ff \
  --ring-color=7aa2f7ff \
  --insidever-color=1a1b26ff \
  --ringver-color=7dcfffff \
  --insidewrong-color=1a1b26ff \
  --ringwrong-color=f7768eff \
  --line-uses-inside \
  --keyhl-color=9ece6aff \
  --bshl-color=f7768eff \
  --separator-color=00000000 \
  --verif-color=c0caf5ff \
  --wrong-color=f7768eff \
  --layout-color=a9b1d6ff \
  --time-color=c0caf5ff \
  --date-color=a9b1d6ff \
  --clock \
  --time-str="%H:%M" \
  --date-str="%a, %b %d" \
  --verif-text="Checking..." \
  --wrong-text="Wrong password" \
  --noinput-text="Empty" \
  --time-font="JetBrainsMono Nerd Font" \
  --date-font="JetBrainsMono Nerd Font" \
  --verif-font="JetBrainsMono Nerd Font" \
  --wrong-font="JetBrainsMono Nerd Font" \
  --time-size=48 \
  --date-size=20 \
  --verif-size=22 \
  --wrong-size=22
