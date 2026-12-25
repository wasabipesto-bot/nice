#!/bin/sh
# job B2 (replaces the rest of job B): Lemmas Z, RN, A-D, RP, E0 on every (shape, c); then job C. One child at a time, nice 19.
cd "$(dirname "$0")"
echo "jobB2 driver $$" >> pids.txt
for a in "run 4 5 10 0" "run 5 4 10 0" "run 7 3 10 0" "run 8 3 10 0" "run 9 3 10 0" "run 6 3 20 0" "run 6 4 20 0" "run 10 3 20 0" \
         "run 12 3 20 0" "run 30 2 20 0" "run 42 2 20 0" "run 210 1 40 0" "run 2 11 10 0" "run 3 7 10 0" "run 8 4 10 0" "run 60 2 20 0" \
         "gen 8 120" "gen2 256 36 86" "gen2 360 51 120" "gen2 512 73 171" "gen2 720 102 240" "gen2 1024 146 342" \
         "run 256 1 2 1" "run 64 2 4 1" "run 1024 1 2 1" "run 2048 1 2 1"; do
  nice -n 19 timeout 400 ./aud $a >> jobB.out 2>&1 &
  echo "jobB2 child $! $a" >> pids.txt
  wait $! || echo "EXIT $? : $a" >> jobB.out
done
touch jobB.done
. ./jobC.sh
