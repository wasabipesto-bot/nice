#!/bin/bash
# Base 30 on the M4: 60 disjoint n ranges, six single-threaded processes at the lowest priority.
# Everything stays under ~/claude/runs/pairs-1201; nothing is installed, no service is started, no network.
# Launch (from ~/claude/runs/pairs-1201/src):
#   nohup caffeinate -i ./run_m4.sh > ../logs/launcher.out 2>&1 & echo $! > ../logs/caffeinate.pid
# This script writes its own PID to ../logs/run_m4.pid. Restart-safe: pairs skips chunks already in a log.
cd "$(dirname "$0")" || exit 1
echo $$ > ../logs/run_m4.pid
lo=107808230993742; hi=590489999999999; P=60      # bounds.py 30 (exact first and last n with 10 + 20 digits)
span=$(( (hi - lo + 1) / P ))
: > ../logs/pieces.txt
i=0
while [ $i -lt $P ]; do
  a=$(( lo + i * span )); if [ $i -eq $((P - 1)) ]; then z=$hi; else z=$(( a + span - 1 )); fi
  echo "$i $a $z" >> ../logs/pieces.txt
  i=$((i + 1))
done
echo "$(date -u +%FT%TZ) start pid=$$" >> ../logs/progress.txt
xargs -P 6 -L 1 sh -c 'nice -n 19 ../bin/pairs30 "$1" "$2" ../logs/b30_p"$0".log 1 30 2>> ../logs/b30_p"$0".err; echo "$(date -u +%FT%TZ) piece $0 rc=$?" >> ../logs/progress.txt' < ../logs/pieces.txt
echo "$(date -u +%FT%TZ) all done" >> ../logs/progress.txt
