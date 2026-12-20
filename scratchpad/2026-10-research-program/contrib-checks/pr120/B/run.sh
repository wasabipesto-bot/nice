#!/bin/bash
for b in 18 19 20 22 23 24 25 27 28 29 30 32 33; do
  s=$(date +%s); ./enum $b > enum_$b.txt; echo "b $b secs $(($(date +%s)-s))" >> time.txt
done
echo alldone >> time.txt
