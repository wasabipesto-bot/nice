#!/bin/bash
# batch3: k = 30, u = 6 and 7: refine the phases of batch2's coarse optimum (grid 720, window 8 around it), then the
# exact formula set at the refined phases (brset without search: no rotation, every used position evaluated).
cd ~/claude/w2-p9
PY=~/claude/line-a/venv/bin/python3
for spec in "6 55 43" "7 $1 $2"; do
  set -- $spec
  u=$1; ix=$2; iy=$3
  aU=$((56 + 3 * ix)); cU=$((56 + 3 * iy))
  $PY -B even_member.py export 30 $u $aU $cU > k30r_u$u.par
  echo "== k=30 u=$u coarse phases aU=$aU cU=$cU"
  line=$(./brset k30r_u$u.par 720 8 | grep search)
  echo "$line"
  fx=$(echo "$line" | sed -E 's/.*best G [0-9]+ \([0-9.]+ b\) at shift a (-?[0-9]+)\/720 c (-?[0-9]+)\/720.*/\1/')
  fy=$(echo "$line" | sed -E 's/.*best G [0-9]+ \([0-9.]+ b\) at shift a (-?[0-9]+)\/720 c (-?[0-9]+)\/720.*/\2/')
  aF=$(echo "$aU + $fx / 4" | bc -l); cF=$(echo "$cU + $fy / 4" | bc -l)
  $PY -B even_member.py export 30 $u $aF $cF > k30f_u$u.par
  echo "== k=30 u=$u refined phases aU=$aF cU=$cF (exact formula set)"
  grep '^#' k30f_u$u.par
  ./brset k30f_u$u.par
done
echo DONE
