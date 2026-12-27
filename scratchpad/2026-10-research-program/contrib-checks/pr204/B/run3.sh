#!/bin/bash
# batch 3: actual vs projected weighted mass (Sec. 3.4 / (2), f = 1), and a 2-5-smooth R in range
cd ~/claude/contrib-check-pr204-b
P=/opt/homebrew/bin/python3
for args in "proj 7 10 7 1" "proj 7 10 7 2" "proj 11 6 6 1" "proj 13 4 5 1" "proj 11 6 6 2" "proj 7 10 7 3" \
  "walk 7 125000 w 1" "walk 7 125000 u 1" "walk 211 44522 w 1" "walk 1009 1010 w 1"; do
  echo "== $args $(date -u +%H:%M:%S)"; timeout 1500 nice -n 19 $P -I -B b204p.py $args
done
echo MARK-RUN3-END $(date -u +%H:%M:%S)
