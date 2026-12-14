#!/bin/sh
# XII-9: measured cost of the finite-range run: 20 bases spread evenly over fr_bases.txt, one process,
# `./ends time b` (bridge.c's own timer: process CPU time of one base, split by phase).  Output: fr_cost.out
cd "$(dirname "$0")" || exit 1
n=$(wc -l < fr_bases.txt)
: > fr_cost.out
i=0
while [ $i -lt 20 ]; do
  k=$((1 + i * (n - 1) / 19))
  b=$(sed -n "${k}p" fr_bases.txt)
  ./ends time "$b" 2>&1 >/dev/null | grep '^TIME' >> fr_cost.out
  i=$((i + 1))
done
awk '{ split($2, a, "="); split($3, c, "="); sb += a[2]; sc += c[2]; n++ } END { printf "SUM 20 bases: b total %d, cpu total %.2f s, cpu per unit of b %.4g s\n", sb, sc, sc / sb }' fr_cost.out >> fr_cost.out
