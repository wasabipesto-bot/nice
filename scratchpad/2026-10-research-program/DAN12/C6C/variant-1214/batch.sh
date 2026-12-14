#!/bin/bash
# usage: batch.sh K LIMIT VARIANTS...   (runs the variants one after another, foreground)
cd ~/research/c6variant || exit 1
mkdir -p out
k=$1; lim=$2; shift 2
for v in "$@"; do
  nice -n 10 timeout 560 python3 -I c6v.py run "$k" "$v" "$lim" 1214 > "out/k${k}_${v}.json" || echo "k=$k $v failed/timeout" >&2
done
