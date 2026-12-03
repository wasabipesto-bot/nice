#!/bin/bash
# stop3.sh N NAME (ivory): wait until eventeo's relay log shows N recorded submissions, then SIGTERM demoux's client
# by the PID it recorded in out/NAME.pid. Times to G2/window_2026-12-03/stop3_NAME.txt.
N=$1; NAME=$2; D=/home/claude/projects/nice/scratchpad/2026-10-research-program/G2/window_2026-12-03
while :; do
  c=$(ssh -o BatchMode=yes claude@eventeo 'grep -c "POST /submit/midout 200" ~/research/w4prep/runs/relay_w4_demoux.log')
  [ "${c:-0}" -ge "$N" ] && break
  sleep 1
done
echo "$(date -u +%FT%T.%3N) relay shows $c recorded submissions" >> $D/stop3_$NAME.txt
ssh -o BatchMode=yes justin@demoux "P=\$(cat claude-exp-2026-12-03-w4/out/$NAME.pid); echo \"kill -TERM \$P \$(date -u +%FT%T.%3N)\"; kill -TERM \$P; echo rc=\$?" >> $D/stop3_$NAME.txt 2>&1
