#!/bin/bash
# bf.sh <name>: the independent side on one interval of intervals.txt (nice 19):
#   runs/<name>.tab   exact certified top-digit counts per block (bf.py blocks)
#   runs/<name>.fix   brute L1 10, L2 12, J2 = J3 = 10: lines "n inB_{12,10}" for n in B_{10,10}
#   runs/<name>.exa   brute L1 10, L2 12, per-block exact certificate: lines "n inP*" for n in B*
set -e
cd "$(dirname "$0")"
read -r name b lo hi < <(grep "^$1 " intervals.txt)
nice -n 19 python3 bf.py blocks "$b" "$lo" "$hi" "runs/$name.tab" > "runs/$name.tab.log"
nice -n 19 ./brute "$b" "$lo" "$hi" 10 12 10 10 "runs/$name.fix" > "runs/$name.fix.log"
nice -n 19 ./brute "$b" "$lo" "$hi" 10 12 0 0 "runs/$name.exa" "runs/$name.tab" > "runs/$name.exa.log"
cat "runs/$name.tab.log" "runs/$name.fix.log" "runs/$name.exa.log"
