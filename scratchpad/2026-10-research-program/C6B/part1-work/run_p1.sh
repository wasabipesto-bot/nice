#!/bin/bash
# direct checks of the lemma statements, one ell0 ($1), two phase pairs
L=$1
for kj in "17 5" "19 6" "21 5" "23 6"; do
  set -- $kj
  python3 p1check.py member $1 $2 $L 224 720 272 720
  python3 p1check.py member $1 $2 $L 1 7 5 11
done
python3 p1check.py member 17 9 $L 224 720 272 720
