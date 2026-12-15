#!/bin/bash
# run_list.sh OUT LIST : resumable over a list of bases (one per line)
OUT=$1; LIST=$2
cd ~/research/c12-second
n=0; [ -s "$OUT" ] && n=$(grep -c '^b ' "$OUT")
tail -n +$((n+1)) "$LIST" | nice -n 15 timeout 540 ./c12 list >> "$OUT"
echo "exit $? have $(grep -c '^b ' "$OUT") of $(wc -l < "$LIST")"
