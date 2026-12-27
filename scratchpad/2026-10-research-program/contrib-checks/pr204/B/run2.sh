#!/bin/bash
# batch 2: walks to the pinned depth (sequential, one process at a time)
cd ~/claude/contrib-check-pr204-b
P=/opt/homebrew/bin/python3
for args in "walk 5 15626 u 1" "walk 5 15626 u 2 0 rand" "walk 7 117650 w 1" "walk 7 117650 u 1" \
  "walk 101 102 w 1" "walk 101 102 w 2" "walk 101 102 w 1 0 rand" "walk 101 102 w 1 0 stuck" \
  "walk 211 212 w 1" "walk 211 44521 w 1" "walk 101 10202 w 1" "walk 1009 1010 w 1"; do
  echo "== $args $(date -u +%H:%M:%S)"; timeout 3000 nice -n 19 $P -I -B b204.py $args
done
echo MARK-RUN2-END $(date -u +%H:%M:%S)
