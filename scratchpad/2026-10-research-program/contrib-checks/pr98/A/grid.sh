#!/bin/bash
# referee A pr98: ledger at smaller M (all quantities evaluated with M in place of 16,000,000)
cd ~/research/contrib-check-pr98-a
ulimit -v 3000000
for M in "$@"; do
  nice -n 15 python3 -I ledger98.py $M prep in$M > prep$M.out 2>&1
  nice -n 15 ./off < in$M > off$M.out
  nice -n 15 python3 -I ledger98.py $M final off$M.out in$M > final$M.out 2>&1
  rm -f in$M
  echo "done $M $(grep 'global min' final$M.out | cut -c1-60)"
done
echo all done
