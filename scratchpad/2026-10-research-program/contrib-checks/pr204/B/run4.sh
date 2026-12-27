#!/bin/bash
# batch 4: max offset load along uniform paths, arithmetic vs random offsets (R = p+1 and other R)
cd ~/claude/contrib-check-pr204-b
P=/opt/homebrew/bin/python3
for args in "maxstat 101 102 30 true" "maxstat 101 102 30 rand" "maxstat 101 103 30 true" "maxstat 101 150 30 true" \
  "maxstat 211 212 10 true" "maxstat 211 212 10 rand" "maxstat 211 300 10 true"; do
  echo "== $args $(date -u +%H:%M:%S)"; timeout 900 nice -n 19 $P -I -B b204q.py $args
done
echo MARK-RUN4-END $(date -u +%H:%M:%S)
