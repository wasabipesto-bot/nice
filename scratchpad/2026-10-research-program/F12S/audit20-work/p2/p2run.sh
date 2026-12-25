#!/bin/bash
# round-14 phase-2 audit driver (detached): the checker once, the 51 runs in three lanes outside the lock,
# phase A (R14Defs and the 19 legs) under the lock meanwhile, then phase B (glue, R14Fin, F1Field, Check, Dump,
# Axioms). End marker: the last line of marker.log, "ALLDONE <time> runs_end <n> runs_exit0 <n> A <s> B <s>".
cd ~/research/f12s-r14-audit || exit 1
D=$PWD
echo "PID driver $$ $(date -u +%FT%TZ)" >> pids.log
echo "LAUNCH $(date -u +%FT%TZ)" > marker.log
./krun14a.sh $D/runs R14Chk 900 2000
echo "CHECKER $(tail -1 runs/krun.log)" >> marker.log
./kbatch14a.sh $D/runs $D/lane1 900 2000 > runs/batch.1.out 2>&1 & L1=$!
./kbatch14a.sh $D/runs $D/lane2 900 2000 > runs/batch.2.out 2>&1 & L2=$!
./kbatch14a.sh $D/runs $D/lane3 900 2000 > runs/batch.3.out 2>&1 & L3=$!
./mbatch14.sh listA A
echo "A $(tail -1 A.driver.log)" >> marker.log
wait $L1 $L2 $L3
echo "RUNS $(date -u +%FT%TZ) end $(grep -c '^END' runs/krun.log) exit0 $(grep -c '^END .* exit 0 ' runs/krun.log) done $(grep -c BATCH_DONE runs/krun.log)" >> marker.log
./mbatch14.sh listB B
echo "B $(tail -1 B.driver.log)" >> marker.log
echo "ALLDONE $(date -u +%FT%TZ) A=$(tail -1 A.driver.log | awk '{print $4}') B=$(tail -1 B.driver.log | awk '{print $4}') runs_end $(grep -c '^END' runs/krun.log) runs_exit0 $(grep -c '^END .* exit 0 ' runs/krun.log)" >> marker.log
echo "GONE driver $$ $(date -u +%FT%TZ)" >> pids.log
