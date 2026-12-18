#!/bin/bash
# Referee B PR 62: sequential chain (one process at a time).
cd ~/claude/contrib-check-pr62-b
cc -O2 -o cert cert.c || exit 1
echo "== listcheck"; for m in 17006112 17915904 20155392 28311552 38263752; do ./cert listcheck lists/L_$m.txt; done
echo "== count all 591"; for f in lists_all/L_*.txt; do ./cert count $f; done > count_all.txt
echo "== cert 20 bases"
for m in $(cat certbases.txt | tail -1); do
  if [ $m = 161243136 ]; then ./cert sample lists/L_$m.txt 300000 62 > cert_$m.txt
  else ./cert cert lists/L_$m.txt 2000 > cert_$m.txt; fi
  grep -v "^W" cert_$m.txt
done
echo "== verify witnesses (python big integers)"; /opt/homebrew/bin/python3 -I verify_w.py cert_*.txt
echo "== bf: in-range smallest, then the rest below the range"; for m in $(cat bases_bf2.txt); do ./bf run $m; done
echo CHAINDONE
