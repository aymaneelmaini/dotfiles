#!/usr/bin/env bash
# Play notification sound. Respects DND via swaync-client when available.

if command -v swaync-client >/dev/null 2>&1; then
  if swaync-client -D 2>/dev/null | rg -q 'true'; then
    exit 0
  fi
fi

urgency="${1:-normal}"
sound="message-new-instant"

case "$urgency" in
  low) sound="message" ;;
  critical) sound="complete" ;;
esac

if [ -n "${SWAYNC_SOUND_FILE:-}" ] && [ -f "$SWAYNC_SOUND_FILE" ]; then
  paplay "$SWAYNC_SOUND_FILE" 2>/dev/null && exit 0
fi

if [ -n "${SWAYNC_SOUND_NAME:-}" ]; then
  canberra-gtk-play -n "$SWAYNC_SOUND_NAME" 2>/dev/null && exit 0
fi

canberra-gtk-play -i "$sound" 2>/dev/null \
  || paplay "/usr/share/sounds/freedesktop/stereo/${sound}.oga" 2>/dev/null \
  || paplay "/usr/share/sounds/freedesktop/stereo/message.oga" 2>/dev/null
