#!/bin/bash
# run2.sh: composite and power-of-two bases, and direct nice counts; sequential, nice -n 15, each call <= 200 s.
cd ~/research/agenda-check-b
{
for b in 4 6 8 9 10 12 14 15 16 18 20 21 22 24 25 26 27 28 30 32 33 34 35 36 39 40 45 49 64; do
  K=$(( b/2 + 1 )); [ $K -gt 6 ] && K=6; [ $b -ge 33 ] && K=5; [ $b -ge 64 ] && K=4
  timeout 200 nice -n 15 ./tree $b $K 0; echo "rc=$? b=$b K=$K check=0"
done
for b in 8 16; do timeout 200 nice -n 15 ./tree $b $(( b/2 + 1 )) 0; echo "rc=$? b=$b full"; done
for b in 9 10 12 15; do timeout 200 nice -n 15 ./tree $b $(( b/2 + 1 )) 0; echo "rc=$? b=$b full"; done
for b in 32; do timeout 200 nice -n 15 ./tree $b 7 0; echo "rc=$? b=$b K=7"; done
for b in 5 10 13 17 29; do timeout 300 nice -n 15 ./nicecount $b; echo "rc=$? nicecount b=$b"; done
echo ALLDONE
} > out_composite.txt 2>&1
