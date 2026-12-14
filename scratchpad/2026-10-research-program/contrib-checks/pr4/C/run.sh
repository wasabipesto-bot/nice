#!/bin/bash
# Referee C, PR4: run on eventeo only, inside ~/research/pr4-refC.  One process at a time, foreground.
# usage: run.sh scale   (tiny | 1000 | 10000 | 100000)
set -u
cd "$(dirname "$0")"
scale=$1
mkdir -p blk_$scale out_$scale
nice -n 10 timeout 600 python3 words.py $scale blk_$scale > out_$scale/gen.log 2>&1 || { echo "words.py failed"; tail -5 out_$scale/gen.log; exit 1; }
while read -r name K J J0 R0; do
  nice -n 10 timeout 900 ./modes blk_$scale/$name.blk $K $J $J0 $R0 > out_$scale/$name.out 2> out_$scale/$name.err || echo "modes failed on $name"
done < blk_$scale/manifest.txt
echo "done $scale: $(ls out_$scale/*.out | wc -l) outputs"
grep -l '!!\|VIOLATED' out_$scale/*.out || echo "no violation lines"
