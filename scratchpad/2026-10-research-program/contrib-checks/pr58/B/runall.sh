#!/bin/bash
# Referee B, PR 58: my generator + my certifier at every exponent listed; one process at a time.
cd ~/research/contrib-check-pr58-b
ulimit -v 2000000
for i in $(seq 25 63) 64 70 80 100 128 200; do
  python3 -I gen.py $i no L$i.txt > g$i.out
  python3 -I cert.py $i L$i.txt > c$i.out
  echo "$i $(cat g$i.out) | $(tail -1 c$i.out) | $(grep -c '^E2' c$i.out) E2: $(grep '^E2\|^FAIL' c$i.out | awk '{print $2,$3}' | tr '\n' ';')"
done
echo "all done"
