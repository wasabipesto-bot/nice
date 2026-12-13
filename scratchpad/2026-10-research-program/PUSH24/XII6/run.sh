#!/bin/sh
# Restartable chunked bridge run (one process per invocation; start several on different ranges for more cores):
#   nohup nice -n 19 ./run.sh LO HI STEP &        e.g. ./run.sh 100001 1000001 5000
# One output per chunk under out/, complete iff its last line is "DONE lo hi"; verify with
#   python3 -I merge_check.py LO HI out/b_*.out
cd "$(dirname "$0")" || exit 1
[ -x bridge ] || cc -O2 -o bridge bridge.c || exit 1
lo=$1; hi=$2; step=$3
mkdir -p out
b=$lo
while [ "$b" -lt "$hi" ]; do
  e=$((b + step)); [ "$e" -gt "$hi" ] && e=$hi
  f=out/b_$(printf %08d "$b")_$(printf %08d "$e").out
  if ! tail -1 "$f" 2>/dev/null | grep -q "^DONE $b $e\$"; then
    ./bridge run "$b" "$e" > "$f.tmp" && mv "$f.tmp" "$f" || { echo "$(date -u +%FT%TZ) FAIL $b $e" >> out/progress.log; exit 1; }
    echo "$(date -u +%FT%TZ) chunk $b $e" >> out/progress.log
  fi
  b=$e
done
echo "$(date -u +%FT%TZ) ALL DONE $lo $hi" >> out/progress.log
