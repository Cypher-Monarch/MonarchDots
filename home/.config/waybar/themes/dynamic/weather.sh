#!/usr/bin/env bash

WEATHER=$(curl -fsS --max-time 10 \
  'https://wttr.in/Bengaluru?format=j1' 2>/dev/null) || {
  printf '{"text":"󰖐 --","class":"unavailable","tooltip":"Weather unavailable"}\n'
  exit 0
}

TEMP=$(jq -r '.current_condition[0].temp_C // "--"' <<<"$WEATHER")
FEELS=$(jq -r '.current_condition[0].FeelsLikeC // "--"' <<<"$WEATHER")
CODE=$(jq -r '.current_condition[0].weatherCode // "113"' <<<"$WEATHER")
CONDITION=$(jq -r '.current_condition[0].weatherDesc[0].value // "Unknown"' <<<"$WEATHER")
HUMIDITY=$(jq -r '.current_condition[0].humidity // "--"' <<<"$WEATHER")
WIND=$(jq -r '.current_condition[0].windspeedKmph // "--"' <<<"$WEATHER")

# Monochrome Nerd Font weather glyphs.
case "$CODE" in
113) ICON="󰖙" ;;                                                                                                                   # Clear
116) ICON="󰖕" ;;                                                                                                                   # Partly cloudy
119 | 122) ICON="󰖐" ;;                                                                                                             # Cloudy
143 | 248 | 260) ICON="󰖑" ;;                                                                                                       # Mist / fog
176 | 263 | 266 | 293 | 296 | 353) ICON="󰖗" ;;                                                                                     # Light rain
299 | 302 | 305 | 308 | 311 | 314 | 356 | 359) ICON="󰖖" ;;                                                                         # Rain
179 | 182 | 185 | 281 | 284 | 317 | 320 | 323 | 326 | 329 | 332 | 335 | 338 | 350 | 362 | 365 | 368 | 371 | 374 | 377) ICON="󰖘" ;; # Snow / sleet
200 | 386 | 389 | 392 | 395) ICON="󰖓" ;;                                                                                           # Thunder
*) ICON="󰖐" ;;
esac

TEXT="${ICON}  ${TEMP}°C"

TOOLTIP="${CONDITION}
Feels like: ${FEELS}°C
Humidity: ${HUMIDITY}%
Wind: ${WIND} km/h"

jq -cn \
  --arg text "$TEXT" \
  --arg tooltip "$TOOLTIP" \
  '{text: $text, tooltip: $tooltip}'
