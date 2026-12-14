#!/bin/bash
# Start (or resume) a prime-m bridge run:   start.sh RUNDIR NWORKERS
#
# Refuses if any worker recorded in PIDS (next to this script) is still alive. Otherwise: clears the claims of
# blocks that are not complete, removes their partial out/*.tmp, moves out/*.failed to logs/failed/, writes
# logs/start.txt (time, cost fraction already done), and starts NWORKERS workers, each as
#     setsid nohup nice -n 19 worker.sh RUNDIR i
# appending "pid worker=i rundir=... started=UTC" to PIDS. Complete blocks (done/*.gz) are never touched.
HERE=$(cd "$(dirname "$0")" && pwd)
RUN=$(cd "$1" && pwd) || exit 1
N=$2
PIDS=$HERE/PIDS
touch "$PIDS"
while read -r pid rest; do
  case "$pid" in ''|\#*) continue ;; esac
  if [ -r "/proc/$pid/cmdline" ] && tr '\0' ' ' < "/proc/$pid/cmdline" | grep -q 'worker\.sh'; then
    echo "worker pid $pid ($rest) is still running: stop it first (stop.sh)"; exit 1
  fi
done < "$PIDS"
cd "$RUN" || exit 1
mkdir -p claims done out logs/failed
for c in claims/*; do
  [ -d "$c" ] || continue
  id=${c#claims/}
  [ -f "done/blk_$id.out.gz" ] || rm -rf "$c"
done
rm -f out/*.tmp done/*.gz.tmp
for f in out/*.failed; do [ -f "$f" ] && mv "$f" "logs/failed/$(basename "$f").$(date +%s)"; done
frac=$(python3 -I "$HERE/progress.py" . | sed -n 's/.*cost fraction done \([0-9.]*\).*/\1/p')
echo "$(date +%s) ${frac:-0}" > logs/start.txt
echo "# $(date -u +%FT%TZ) start.sh $RUN $N (cost fraction already done ${frac:-0})" >> "$PIDS"
for i in $(seq 0 $((N - 1))); do
  setsid nohup nice -n 19 "$HERE/worker.sh" "$RUN" "$i" </dev/null >> "logs/nohup.$i.log" 2>&1 &
  pid=$!
  echo "$pid worker=$i rundir=$RUN started=$(date -u +%FT%TZ)" >> "$PIDS"
  sleep 0.2
done
sleep 1
tail -n "$N" "$PIDS" | while read -r pid rest; do
  printf '%s %s: ' "$pid" "$rest"; ps -o ni=,cmd= -p "$pid" || echo NOT RUNNING
done
