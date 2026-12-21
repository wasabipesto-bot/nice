#!/bin/bash
# test (i) of LINE-A-STEP1.md section 7, for one value of ell0 ($1)
L=$1
for kj in "17 5" "19 6" "21 5" "23 6"; do
  set -- $kj
  echo "== k=$1 j=$2 l0=$L"
  python3 br.py test $1 $2 6 3 1 $L 0 224 720 272 720
done
