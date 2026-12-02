#!/bin/bash
# stop_after.sh RELAYLOG N PIDFILE OUT: wait until RELAYLOG holds N lines of a recorded submission
# ("POST /submit/midout 200"), then SIGTERM the PID recorded in PIDFILE at once. Times (date -u) to OUT.
LOG=$1; N=$2; PF=$3; OUT=$4
while :; do
  c=$(grep -c "POST /submit/midout 200" "$LOG" 2>/dev/null)
  [ "${c:-0}" -ge "$N" ] && break
  sleep 0.05
done
P=$(cat "$PF")
echo "$(date -u +%FT%T.%3N) relay shows $c recorded submissions; kill -TERM $P" >> "$OUT"
kill -TERM "$P"
echo "$(date -u +%FT%T.%3N) signal sent rc=$?" >> "$OUT"
