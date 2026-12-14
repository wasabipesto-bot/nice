#!/bin/sh
# XII-8: exact bridge (PUSH24/XII6/bridge.c, unmodified binary) on a list of single bases.
#   ./gap_run.sh list.txt out.txt        appends the output of `./bridge run b b+1` for every base b of the list,
#   then a final line  ALLDONE <number of bases>.
cd "$(dirname "$0")" || exit 1
n=0
: > "$2"
while read -r b; do
  ./bridge run "$b" "$((b + 1))" >> "$2" || { echo "FAIL $b" >> "$2"; exit 1; }
  n=$((n + 1))
done < "$1"
echo "ALLDONE $n" >> "$2"
