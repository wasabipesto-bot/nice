#!/bin/bash
cd ~/research/f12s-r13-audit
echo "LAUNCH $(date -u +%FT%TZ)" > runs.marker.log
./kbatch.sh $PWD/runs $PWD/list.A 900 2000 > batch.A.out 2>&1 & echo $! > batch.A.pid
./kbatch.sh $PWD/runs $PWD/list.B 900 2000 > batch.B.out 2>&1 & echo $! > batch.B.pid
./kbatch.sh $PWD/runs $PWD/list.C 900 2000 > batch.C.out 2>&1 & echo $! > batch.C.pid
wait
echo "ALLDONE $(date -u +%FT%TZ) ends $(grep -c ^END runs/krun.log) exit0 $(grep -c \"^END .* exit 0 \" runs/krun.log)" >> runs.marker.log
touch RUNS_DONE
