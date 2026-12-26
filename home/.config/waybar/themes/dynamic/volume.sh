#!/usr/bin/env bash

raw=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null)

if [[ -z "$raw" ]]; then
  printf '{"text":"󰖁","class":"unavailable","tooltip":"Audio unavailable"}\n'
  exit 0
fi

value=$(awk '{print $2}' <<<"$raw")

percent=$(awk -v v="$value" '
BEGIN {
    p = int(v * 100 + 0.5)
    if (p > 100) p = 100
    if (p < 0) p = 0
    print p
}')

filled=$(((percent * 8 + 50) / 100))

bar=""

for ((i = 0; i < 8; i++)); do
  if ((i < filled)); then
    bar+="▰"
  else
    bar+="▱"
  fi
done

if [[ "$raw" == *"[MUTED]"* ]]; then
  icon="󰖁"
  bar="▱▱▱▱▱▱▱▱"
  class="muted"
else
  if ((percent < 35)); then
    icon="󰖀"
  else
    icon="󰕾"
  fi
  class="normal"
fi

printf '{"text":"%s %s","class":"%s","tooltip":"Volume: %s%%"}\n' \
  "$icon" "$bar" "$class" "$percent"
