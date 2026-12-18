#!/bin/bash
# referee B, PR 60: all-digit scan of family members m = 2^i 3^j (i, j >= 3), sequential, one process.
cd ~/claude/contrib-check-pr60-b
for m in "$@"; do
  /usr/bin/time -p nice -n 19 ./ends $m 1 > scan_$m.out 2> time_$m.txt
  echo "$m $(tail -1 scan_$m.out) $(grep real time_$m.txt)" >> scan_summary.txt
done
echo ALLDONE >> scan_summary.txt
