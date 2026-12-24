#!/bin/sh
# referee run on the M4: own program rref; b = 22 to full depth 11 (with direct digit check), then b = 26 to depth 13
# one residue r0 after the other (resumable: a residue whose file ends with END is skipped); end marker ALLDONE
cc -O2 -o rref rref.c || exit 1
date -u > START
[ -f tree_22_K11.txt ] && grep -q '^END' tree_22_K11.txt || ./rref 22 11 -1 check > tree_22_K11.txt
r=0
while [ $r -lt 26 ]; do
  if ! grep -q '^END' out26_$r.txt 2>/dev/null; then
    ./rref 26 13 $r > out26_$r.tmp && mv out26_$r.tmp out26_$r.txt
  fi
  r=$((r+1))
done
date -u > ALLDONE
