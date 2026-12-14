#!/bin/sh
# XII-13, the bridge of Theorem R(c).  NOT RUN (2026-12-14: its launch was declined by the harness; see NOTES.md §4).
# Every prime 10,819,336 <= M < 44,184,955; the digits x (3 !| x) with x^3 = +-tau (mod 3M), tau <= 22, M below the
# threshold of tau (except 1, 2, m-1, m-2: Lemma E); both ends, cut 7/100.
#   ./bridgeB.sh   -> bridgeB.out    (one summary line of bridgeB_agg.py; U lines if any)
#                     bridgeB.sample (the witnesses of 34 slices of 1,000 values of M, re-checked with big integers)
# One pipeline: list generator (Python, cross-checked on every 97th prime by lib13.class1_digits), prober (C),
# aggregator (own sieve: one S line per prime, in order, right cut, no undecided digit-end, PROBE-END).
# Measured on three slices of 20,000 values of M (3,623 primes): about 6 to 7 minutes of CPU on eventeo for the range.
cd "$(dirname "$0")" || exit 1
LO=10819336; HI=44184955
python3 -I mkdig3b.py $LO $HI check | ./probe3 run 7 100 | python3 -I bridgeB_agg.py $LO $HI > bridgeB.out 2>&1
echo "exit status of the aggregator: $?" >> bridgeB.out
: > bridgeB.sample.in
M=$LO
while [ $M -lt $HI ]; do
  E=$((M + 1000)); [ $E -gt $HI ] && E=$HI
  python3 -I mkdig3b.py $M $E >> bridgeB.sample.in
  M=$((M + 1000000))
done
./probe3 run 7 100 w < bridgeB.sample.in | python3 -I probe_check3.py wit - 7 100 > bridgeB.sample 2>&1
echo "exit status of the witness check: $?" >> bridgeB.sample
