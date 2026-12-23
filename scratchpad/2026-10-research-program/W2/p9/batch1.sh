#!/bin/bash
# batch1: k = 26, u = 0..9, member at a = c = 56U, brset global grid 60 (3U steps): best phases per u (search aid).
cd ~/claude/w2-p9
PY=~/claude/line-a/venv/bin/python3
for u in 0 1 2 3 4 5 6 7 8 9; do
  $PY -B even_member.py export 26 $u 56 56 > k26_u$u.par
  echo "== k=26 u=$u"
  grep '^#' k26_u$u.par
  ./brset k26_u$u.par 60 0
done
echo DONE
