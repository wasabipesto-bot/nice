#!/bin/bash
# run1.sh: sequential, one process at a time, nice -n 15, each call under 540 s.
cd ~/research/agenda-check-b
{
for b in 7 11 13 17 19; do K=$(( (b-1)/2 + 1 )); timeout 540 nice -n 15 ./tree $b $K 1; echo "rc=$? b=$b K=$K check=1"; done
for b in 23 29 31 37; do timeout 540 nice -n 15 ./tree $b 5 1; echo "rc=$? b=$b K=5 check=1"; done
timeout 540 nice -n 15 ./tree 23 12 0; echo "rc=$? b=23 K=12 check=0"
for K in 7 8 9; do timeout 540 nice -n 15 ./tree 29 $K 0; echo "rc=$? b=29 K=$K check=0"; done
for K in 7 8 9; do timeout 540 nice -n 15 ./tree 31 $K 0; echo "rc=$? b=31 K=$K check=0"; done
for K in 6 7; do timeout 540 nice -n 15 ./tree 37 $K 0; echo "rc=$? b=37 K=$K check=0"; done
echo ALLDONE
} > out_primes.txt 2>&1
