#!/bin/sh

user=${1:-}
case "$user" in
  ''|*[!A-Za-z0-9_.-]*) exit 2 ;;
esac

omarchy system lock >/dev/null 2>&1 &
lock_pid=$!
sleep 1
wait "$lock_pid" 2>/dev/null || true

dbus-send --system --type=method_call --print-reply \
  --dest=org.freedesktop.DisplayManager \
  /org/freedesktop/DisplayManager/Seat0 \
  org.freedesktop.DisplayManager.Seat.SwitchToUser \
  "string:$user" string: >/dev/null 2>&1
