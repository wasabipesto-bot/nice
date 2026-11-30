#!/bin/bash
# base 30 on the M4: 60 disjoint n ranges, six single-threaded processes at the lowest priority.
# Everything stays under ~/claude/runs/cube-1130; nothing is installed and no service is started.
cd "$(dirname "$0")" || exit 1
lo=190037275571927; hi=590489999999999; P=60
span=$(( (hi - lo + 1) / P ))
: > ../logs/pieces.txt
i=0
while [ $i -lt $P ]; do
  a=$(( lo + i * span )); if [ $i -eq $((P - 1)) ]; then z=$hi; else z=$(( a + span - 1 )); fi
  echo "$i $a $z" >> ../logs/pieces.txt
  i=$((i + 1))
done
echo "$(date -u +%FT%TZ) start" >> ../logs/progress.txt
xargs -P 6 -L 1 sh -c 'nice -n 19 ./pcube30 "$1" "$2" ../logs/b30_p"$0".log 1 30 2>> ../logs/b30_p"$0".err; echo "$(date -u +%FT%TZ) piece $0 rc=$?" >> ../logs/progress.txt' < ../logs/pieces.txt
echo "$(date -u +%FT%TZ) all done" >> ../logs/progress.txt
