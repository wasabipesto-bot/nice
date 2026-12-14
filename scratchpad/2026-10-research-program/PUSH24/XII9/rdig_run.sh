#!/bin/sh
# XII-9: class-restricted exact run.  For every prime M in [MLO, MHI) the digits of the residual classes R(m) of
# Theorem 4 (M0 = 10^6) are tested at the cut ceil(0.0885 m) by the validated probe sieve of bridge.c.
#   nohup nice -n 10 ./rdig_run.sh MLO MHI STEP [odd] &      one process; start several on disjoint ranges
# One output per chunk of STEP values of M under rd/ (rdodd/ with "odd"), complete iff its last line is RDIG-END;
# resumable (complete chunks are skipped).  Verify with  python3 -I check.py G   (part G reads rd/)
cd "$(dirname "$0")" || exit 1
[ -x ends ] || cc -O2 -o ends ends.c || exit 1
lo=$1; hi=$2; step=$3; odd=$4
dir=rd; [ "$odd" = odd ] && dir=rdodd
# optional: another cut NUM/DEN and output directory, from the environment (e.g. RD_NUM=13 RD_DEN=200 RD_DIR=rd65)
num=${RD_NUM:-177}; den=${RD_DEN:-2000}; dir=${RD_DIR:-$dir}
mkdir -p $dir
a=$lo
while [ "$a" -lt "$hi" ]; do
  e=$((a + step)); [ "$e" -gt "$hi" ] && e=$hi
  f=$dir/r_$(printf %08d "$a")_$(printf %08d "$e").out
  if ! tail -1 "$f" 2>/dev/null | grep -q '^RDIG-END$'; then
    python3 -I mkrdig.py "$a" "$e" 1000000 $odd 2>> $dir/progress.log | ./ends rdig "$num" "$den" > "$f.tmp" && mv "$f.tmp" "$f" || { echo "$(date -u +%FT%TZ) FAIL $a $e" >> $dir/progress.log; exit 1; }
    echo "$(date -u +%FT%TZ) chunk $a $e" >> $dir/progress.log
  fi
  a=$e
done
echo "$(date -u +%FT%TZ) ALL DONE $lo $hi" >> $dir/progress.log
