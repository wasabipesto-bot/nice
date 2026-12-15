#!/bin/bash
# Path C for one root: n2 = n*n, n3 = n2*n by cw (own NTT), then count. Usage: runc.sh label k [step]
# step: all (default) | sq | cu | count   (separate steps keep each call short; products go to w/, deleted after)
set -e
cd ~/research/reverify
lab=$1; k=$2; step=${3:-all}
mkdir -p w
ulimit -v 6000000
if [ $step = all -o $step = sq ]; then nice -n 15 ./cw mul n/$lab.bin n/$lab.bin w/$lab.n2; fi
if [ $step = all -o $step = cu ]; then nice -n 15 ./cw mul w/$lab.n2 n/$lab.bin w/$lab.n3; fi
if [ $step = all -o $step = count ]; then
  nice -n 15 ./cw count $k n/$lab.bin w/$lab.n2 w/$lab.n3 | sed "s/^{/{\"label\":\"$lab\",/" | tee -a c.out
  rm -f w/$lab.n2 w/$lab.n3
fi
