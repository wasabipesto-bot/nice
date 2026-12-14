#!/bin/sh
# XII-10 bridge (PROOF section 9): for every prime M in [MLO, MHI) the listed digits of the base 9M + 1 are probed
# at the cut ceil(0.0885 m) by probe.c.   NOT RUN by its author.
#   nohup nice -n 10 ./bridge_run.sh MLO MHI STEP [MODE] &     one process; start several on disjoint ranges
# MODE (mkdig.py): c41 (default) = the class (4; +-1) of 3 | x, the only class Theorem C leaves open;
#                  res = all 21 even classes (a check that does not rest on Theorems A, B).
# One output per chunk of STEP values of M under br_MODE/, complete iff its last line is PROBE-END; resumable.
# The range Theorem C leaves is  ./bridge_run.sh 1777778 4775437 100000  (200,353 primes); verify with
#   python3 -I bridge_merge.py c41 1777778 4775437
# (up to 16161395, 907,297 primes, if one wants the ends of (4; +-1) below Theorem A's threshold without Theorem D).
cd "$(dirname "$0")" || exit 1
[ -x probe ] || cc -O2 -o probe probe.c || exit 1
lo=$1; hi=$2; step=$3; mode=${4:-c41}
dir=br_$mode
mkdir -p $dir
a=$lo
while [ "$a" -lt "$hi" ]; do
  e=$((a + step)); [ "$e" -gt "$hi" ] && e=$hi
  f=$dir/p_$(printf %09d "$a")_$(printf %09d "$e").out
  if ! tail -1 "$f" 2>/dev/null | grep -q '^PROBE-END$'; then
    if python3 -I mkdig.py "$mode" range "$a" "$e" | ./probe run > "$f.tmp"; then
      mv "$f.tmp" "$f"; echo "$(date -u +%FT%TZ) chunk $a $e" >> $dir/progress.log
    else
      echo "$(date -u +%FT%TZ) FAIL $a $e" >> $dir/progress.log; exit 1
    fi
  fi
  a=$e
done
echo "$(date -u +%FT%TZ) ALL DONE $lo $hi" >> $dir/progress.log
