#!/bin/sh
# XII-10: the kill tests on six primes above the exact program's limit (SKETCH section 2): M = 2000003, 5000011,
# 10000019, 20000003, 50000017, 100000007.   ./ktBig.sh A   or   ./ktBig.sh B     (one process each)
cd "$(dirname "$0")" || exit 1
PR=2000003,5000011,10000019,20000003,50000017,100000007
if [ "$1" = A ]; then
  python3 -I ktA.py 0 1 $PR > ktA_big.out 2> ktA_big.err
  # exhibited collisions for the same digits (the five classes), by the prober
  python3 -I mkdig.py c9 $(echo $PR | tr ',' ' ') > ktA_big.in
  ./probe run < ktA_big.in > ktA_big.probe
  date -u > ktA_big.done
else
  cc -O2 -o ktB ktB.c -lm || exit 1
  python3 -I ktB_gen.py $PR V > ktB_big.in 2> ktB_big.classes
  ./ktB 0 < ktB_big.in > ktB_big.out
  python3 -I mkdig.py c1 $(echo $PR | tr ',' ' ') > ktB_big.pin
  ./probe run < ktB_big.pin > ktB_big.probe
  date -u > ktB_big.done
fi
