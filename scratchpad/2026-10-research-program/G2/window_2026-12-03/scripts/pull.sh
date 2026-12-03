#!/bin/bash
# pull.sh (ivory): window 4. Every 60 s until 15:04:30 UTC, copy demoux's workspace out/ and scripts/ to
# G2/window_2026-12-03/demoux/ (so that the 15:05 watchdog never removes results ivory lacks); then, at 15:05,
# close the two ssh forwards if their PID files on ivory are still there.
D=/home/claude/projects/nice/scratchpad/2026-10-research-program/G2/window_2026-12-03; mkdir -p $D/demoux
END=$(date -u -d "2026-12-03 15:04:30" +%s)
while [ "$(date +%s)" -lt "$END" ]; do
  rsync -a -e "ssh -o BatchMode=yes" justin@demoux:claude-exp-2026-12-03-w4/out justin@demoux:claude-exp-2026-12-03-w4/scripts justin@demoux:claude-exp-2026-12-03-w4/pgids $D/demoux/ 2>/dev/null
  sleep 60
done
rsync -a -e "ssh -o BatchMode=yes" justin@demoux:claude-exp-2026-12-03-w4/out justin@demoux:claude-exp-2026-12-03-w4/pgids $D/demoux/ 2>/dev/null
sleep 35
for f in ~/w4-fwd-R.pid ~/w4-fwd-L.pid; do [ -f $f ] && kill $(cat $f) 2>/dev/null && echo "pull.sh closed $(cat $f) at $(date -u +%T)" >> $D/pull.log; done
echo "pull.sh done $(date -u +%T)" >> $D/pull.log
