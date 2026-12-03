#!/bin/sh
# step5.sh: window 4, step 5: slices per group at base 64, bench only (midout_bench, sampled check on as in the
# route). Groups 16, 128, 256; each quiet, then each with ten busy host threads (sh spin loops in their own
# process group, recorded in pgids, killed by that group). Fields 4095 (warm-up), 13107, 131072 per process.
# ROUNDS (default 1) repeats the whole set. A $W/stop file or END_AT (epoch) ends it before the next run.
W=$HOME/claude-exp-2026-12-03-w4; S=$W/scripts; : "${ROUNDS:=1}" "${END_AT:=9999999999}"
F=4095,13107,131072
ok() { [ -e $W/stop ] && { echo "stopped by stop file $(date -u +%T)"; exit 0; }; [ "$(date +%s)" -ge "$END_AT" ] && { echo "stopped at END_AT $(date -u +%T)"; exit 0; }; }
echo "STEP5 START $(date -u +%T)"
r=1
while [ $r -le $ROUNDS ]; do
  for g in 16 128 256; do ok; sh $S/run_b.sh s5_r${r}_q_g$g mo_bench -- --fields $F --group $g; done
  setsid nohup sh -c 'for i in 1 2 3 4 5 6 7 8 9 10; do sh -c "while :; do :; done" & done; wait' > /dev/null 2>&1 < /dev/null &
  B=$!; echo "busy$r $B" >> $W/pgids; sleep 2; echo "busy threads pgid $B: $(ps -o pid= -g $B | wc -l) processes"
  for g in 16 128 256; do
    if [ -e $W/stop ] || [ "$(date +%s)" -ge "$END_AT" ]; then echo "busy runs cut short $(date -u +%T)"; break; fi
    sh $S/run_b.sh s5_r${r}_b_g$g mo_bench -- --fields $F --group $g
  done
  kill -TERM -$B; sleep 1; echo "busy threads stopped: $(ps -o pid= -g $B | wc -l) left"
  r=$((r+1))
done
echo "STEP5 DONE $(date -u +%T)"
