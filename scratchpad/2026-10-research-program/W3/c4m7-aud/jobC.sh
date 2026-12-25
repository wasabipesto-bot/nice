#!/bin/sh
# job C: smallest counterexample to NB1's original clause for g < P, and the LY0 mutant (P - 1); aud2 = aud.c with those two counters
cd "$(dirname "$0")"
echo "jobC driver $$" >> pids.txt
for a in "tri 2 4" "tri 3 2" "tri 2 5" "tri 6 2" "tri 2 6" "tri 4 3" "tri 3 4" "tri 9 2" "tri 10 2" "tri 11 2" "tri 2 7" "tri 5 3" "tri 12 2" "tri 13 2" "tri 14 2" "tri 15 2" "tri 16 2" "tri 2 8" "tri 4 4" "tri 3 5" "tri 7 3"; do
  nice -n 19 timeout 300 ./aud2 $a >> jobC.out 2>&1 &
  echo "jobC child $! $a" >> pids.txt
  wait $! || echo "EXIT $? : $a" >> jobC.out
done
touch jobC.done
