#!/bin/bash
# Stop every live worker recorded in PIDS (next to this script), by PID only:   stop.sh
# A worker traps SIGTERM, kills the bridge process it is waiting for, and exits; its block stays claimed and
# incomplete, and start.sh re-runs that block from its first base. Complete blocks are not affected.
HERE=$(cd "$(dirname "$0")" && pwd)
while read -r pid rest; do
  case "$pid" in ''|\#*) continue ;; esac
  if [ -r "/proc/$pid/cmdline" ] && tr '\0' ' ' < "/proc/$pid/cmdline" | grep -q 'worker\.sh'; then
    echo "kill $pid ($rest)"; kill "$pid"
  fi
done < "$HERE/PIDS"
