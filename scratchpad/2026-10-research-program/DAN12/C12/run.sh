#!/bin/sh
# Restartable chunked run:  nohup nice -n 19 ./run.sh LO HI STEP THREADS &
# Builds halfblock if missing; one output file per chunk under chunks/, complete iff its last line is "DONE lo hi".
cd "$(dirname "$0")" || exit 1
[ -x halfblock ] || cc -O2 -Wall -pthread -o halfblock halfblock.c || exit 1
lo=$1; hi=$2; step=$3; th=$4
mkdir -p chunks
b=$lo
while [ "$b" -lt "$hi" ]; do
  e=$((b + step)); [ "$e" -gt "$hi" ] && e=$hi
  f=chunks/c_$(printf %07d "$b")_$(printf %07d "$e").out
  if ! tail -1 "$f" 2>/dev/null | grep -q "^DONE $b $e\$"; then
    ./halfblock run "$b" "$e" "$th" > "$f.tmp" && mv "$f.tmp" "$f" || { echo "$(date -u +%FT%TZ) FAIL $b $e" >> progress.log; exit 1; }
    echo "$(date -u +%FT%TZ) chunk $b $e" >> progress.log
  fi
  b=$e
done
echo "$(date -u +%FT%TZ) ALL DONE $lo $hi" >> progress.log
