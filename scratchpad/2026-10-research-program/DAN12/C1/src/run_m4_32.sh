#!/bin/bash
# Base 32 on the M4: 720 disjoint n ranges, six single-threaded processes at the lowest priority.
# Everything stays under ~/claude/runs/pairs32-1210; nothing is installed, no service is started, no network.
# Launch (from ~/claude/runs/pairs32-1210/src):
#   nohup caffeinate -i ./run_m4_32.sh > ../logs/launcher.out 2>&1 < /dev/null & echo $! > ../logs/caffeinate.pid
# This script writes its own PID to ../logs/run_m4.pid. Restartable: a piece whose progress line says rc=0 is
# skipped; an interrupted piece is run again and pairs32 skips the chunks already in its log.
cd "$(dirname "$0")" || exit 1
echo $$ > ../logs/run_m4.pid
lo=1125899906842624; hi=6369051672525772; P=720      # bounds.py 32 (exact first and last n with 11 + 21 digits)
span=$(( (hi - lo + 1) / P ))
: > ../logs/pieces.txt
i=0
while [ $i -lt $P ]; do
  a=$(( lo + i * span )); if [ $i -eq $((P - 1)) ]; then z=$hi; else z=$(( a + span - 1 )); fi
  echo "$i $a $z" >> ../logs/pieces.txt
  i=$((i + 1))
done
echo "$(date -u +%FT%TZ) start pid=$$ pieces=$P" >> ../logs/progress.txt
xargs -P 6 -L 1 sh -c 'if grep -q " piece $0 rc=0\$" ../logs/progress.txt; then exit 0; fi; nice -n 19 ../bin/pairs32 "$1" "$2" ../logs/b32_p"$0".log 1 30 2>> ../logs/b32_p"$0".err; echo "$(date -u +%FT%TZ) piece $0 rc=$?" >> ../logs/progress.txt' < ../logs/pieces.txt
echo "$(date -u +%FT%TZ) all done" >> ../logs/progress.txt
