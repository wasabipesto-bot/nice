#!/bin/bash
# run.sh WORKER  -- XII-12 witness run on eventeo (~/research/xii12).  Worker w in {0,1} takes blocks i with i % 2 == w.
# Blocks: [101, 1e7), [k 1e7, (k+1) 1e7) for k = 1..64, [6.5e8, 654,400,000).  Resumable: a block whose .ver line ends
# in OK is skipped.  Each block: wit (generator) then wver (independent verifier), one process at a time, nice 10.
cd ~/research/xii12 || exit 1
W=$1
mkdir -p out
blocks() {
  echo "101 10000000"
  for k in $(seq 1 64); do echo "$((k*10000000)) $(((k+1)*10000000))"; done
  echo "650000000 654400000"
}
i=0
blocks | while read lo hi; do
  if [ $((i % 2)) -eq "$W" ]; then
    b=out/w_$lo
    if ! grep -q ' OK$' $b.ver 2>/dev/null; then
      nice -n 10 ./wit $lo $hi $b.bin > $b.sum 2> $b.log
      nice -n 10 ./wver $b.bin > $b.ver 2>&1
    fi
  fi
  i=$((i+1))
done
echo "worker $W finished $(date -u)" >> out/finished
