#!/bin/sh
# watchdog.sh W AT_EPOCH: window 4 (dash-safe). Sleeps while the workspace W exists and the clock is before AT;
# at AT: TERM then KILL to every process group recorded in W/pgids ("name pgid" lines), then removes W and itself.
# If W is gone before AT, it removes itself and exits. Results reach ivory through ivory's own pull loop.
W=$1; AT=$2
while [ -d "$W" ] && [ "$(date +%s)" -lt "$AT" ]; do sleep 15; done
if [ -d "$W" ]; then
  G=$(awk '{print $2}' "$W/pgids" 2>/dev/null)
  for g in $G; do kill -TERM -$g 2>/dev/null; done
  sleep 5
  for g in $G; do kill -KILL -$g 2>/dev/null; done
  rm -rf "$W"
fi
rm -f "$0"
