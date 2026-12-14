#!/bin/sh
# XII-10: cost of the bridge on a sample (PROOF section 9).  For 12 points of [1777778, 16161395) the chunk of 2000
# values of M starting there is run in the modes c41 and res (list generation and probe timed apart, milliseconds of
# wall time on a loaded machine).  The first three points lie in the range [1777778, 4775437) that Theorem C leaves;
# the others cost the longer range of Theorem A.  Then two chunks of 20000 values of M in the mode c41, as bridge_run.sh
# would run them (to see the fixed cost per chunk: the sieve and the start of Python).
cd "$(dirname "$0")" || exit 1
[ -x probe ] || cc -O2 -o probe probe.c || exit 1
for mode in c41 res; do
  for a in 1777778 3000000 4300000 5600000 6900000 8200000 9500000 10800000 12100000 13400000 14700000 16159395; do
    e=$((a + 2000))
    t0=$(date +%s%N)
    python3 -I mkdig.py $mode range $a $e > cost.in
    t1=$(date +%s%N)
    ./probe run < cost.in > cost.out
    t2=$(date +%s%N)
    np=$(grep -c '^S' cost.out); nd=$(awk '$1=="S"{split($4,a,"=");s+=a[2]}END{print s+0}' cost.out)
    pr=$(awk '$1=="S"{split($6,a,"=");s+=a[2]}END{print s+0}' cost.out); un=$(grep -c '^U' cost.out)
    echo "$mode M=$a..$e primes=$np digits=$nd undecided=$un probes=$pr list_ms=$(( (t1 - t0) / 1000000 )) probe_ms=$(( (t2 - t1) / 1000000 ))"
  done
done
for a in 1777778 4755437; do
  e=$((a + 20000))
  t0=$(date +%s%N)
  python3 -I mkdig.py c41 range $a $e > cost.in
  t1=$(date +%s%N)
  ./probe run < cost.in > cost.out
  t2=$(date +%s%N)
  np=$(grep -c '^S' cost.out); nd=$(awk '$1=="S"{split($4,a,"=");s+=a[2]}END{print s+0}' cost.out)
  pr=$(awk '$1=="S"{split($6,a,"=");s+=a[2]}END{print s+0}' cost.out); un=$(grep -c '^U' cost.out)
  echo "c41 chunk M=$a..$e primes=$np digits=$nd undecided=$un probes=$pr list_ms=$(( (t1 - t0) / 1000000 )) probe_ms=$(( (t2 - t1) / 1000000 ))"
done
rm -f cost.in cost.out
