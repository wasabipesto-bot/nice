#!/bin/bash
# batch2: for k = 14, 18, 22, 26 (u = 0): best phases by the brset grid aid (grid 60), then the exact test at those phases
# (gmpy2: lengths, D, exterior; K2 at every used position; formula set G). Then k = 30: grid aid for u = 0, 2, 6, 7.
cd ~/claude/w2-p9
PY=~/claude/line-a/venv/bin/python3
for k in 14 18 22 26; do
  $PY -B even_member.py export $k 0 56 56 > k${k}_u0.par
  line=$(./brset k${k}_u0.par 60 0 | grep search)
  ix=$(echo "$line" | sed -E 's/.*best G [0-9]+ \([0-9.]+ b\) at shift a (-?[0-9]+)\/60 c (-?[0-9]+)\/60.*/\1/')
  iy=$(echo "$line" | sed -E 's/.*best G [0-9]+ \([0-9.]+ b\) at shift a (-?[0-9]+)\/60 c (-?[0-9]+)\/60.*/\2/')
  aU=$((56 + 3 * ix)); cU=$((56 + 3 * iy))
  echo "== k=$k u=0 aid: $line"
  echo "== exact at aU=$aU cU=$cU"
  $PY -B even_member.py exact $k 0 $aU $cU
done
for u in 0 2 6 7; do
  $PY -B even_member.py export 30 $u 56 56 > k30_u$u.par
  echo "== k=30 u=$u"
  grep '^#' k30_u$u.par
  ./brset k30_u$u.par 60 0
done
echo DONE
