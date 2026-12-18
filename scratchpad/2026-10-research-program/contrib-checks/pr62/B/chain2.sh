#!/bin/bash
# Referee B PR 62: second sequential chain (one process at a time).
cd ~/claude/contrib-check-pr62-b
cc -O2 -o cert cert.c && cc -O2 -o bf bf.c || exit 1
echo "== cert 20 bases (wall search with every divisor)"
for m in $(cat certbases.txt | tail -1); do
  if [ $m = 161243136 ]; then ./cert sample lists/L_$m.txt 300000 62 > cert_$m.txt
  else ./cert cert lists/L_$m.txt 2000 > cert_$m.txt; fi
  grep -v "^W" cert_$m.txt
done
echo "== verify witnesses (python big integers)"; /opt/homebrew/bin/python3 -I verify_w.py cert_*.txt
echo "== exact end lengths of x = k m/6 +- 3"
for m in 17006112 38263752 76527504 229582512 688747536 1033121304 1811939328 2066242608; do
  xs="3"; for k in 1 2 3 4 5; do xs="$xs $((k*m/6-3)) $((k*m/6+3))"; done
  ./bf len $m $xs
done
echo "== bf: in-range smallest, then the rest below the range"; for m in $(cat bases_bf2.txt); do ./bf run $m; done
echo CHAINDONE
