#!/usr/bin/env bash
# Open URLs and app deeplinks from notification body/summary on action.

text="${SWAYNC_BODY:-} ${SWAYNC_SUMMARY:-}"
url="$(
  printf '%s' "$text" | grep -oE '(https?://|slack://|discord://|vscode://|cursor://|jetbrains://)[^[:space:)<>"]+' | head -1 || true
)"

if [ -z "$url" ]; then
  exit 0
fi

browser="${BROWSER:-brave}"
case "$url" in
  http://*|https://*)
    "$browser" "$url" 2>/dev/null || xdg-open "$url"
    ;;
  *)
    xdg-open "$url"
    ;;
esac
