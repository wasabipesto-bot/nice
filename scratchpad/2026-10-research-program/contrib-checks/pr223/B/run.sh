#!/bin/bash
# Referee B, PR 223: one computing process at a time, sequentially; marker DONE at the end.
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
run() { out=$1; shift; echo "start $out $(date -u +%H:%M:%S)" >> progress.txt; nice -n 19 timeout 1800 $PY -I "$@" > "$out" 2>&1; echo "end $out exit $? $(date -u +%H:%M:%S)" >> progress.txt; }
run out_box.txt box.py
run out_w_5_1_4_2.txt words.py 5 1 4 2 2 1 2
run out_w_5_3_8_2.txt words.py 5 3 8 2 2 3 1 1
run out_w_7_2_7_2.txt words.py 7 2 7 2 3 4 1 1
run out_w_5_2_9_2.txt words.py 5 2 9 2 2 2 1
touch DONE
