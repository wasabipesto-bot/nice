#!/bin/bash
# run_block.sh OUT LO HI : resumable foreground chunk (<= 540 s wall), one process, nice 15
OUT=$1; LO=$2; HI=$3
cd ~/research/c12-second
START=$LO
if [ -s "$OUT" ]; then last=$(tail -1 "$OUT" | awk '{print $2}'); START=$((last+1)); fi
[ "$START" -gt "$HI" ] && { echo "done $OUT"; exit 0; }
nice -n 15 timeout 540 ./c12 search "$START" "$HI" >> "$OUT"
echo "exit $? last $(tail -1 "$OUT" | awk '{print $2}')"
