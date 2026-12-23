#!/bin/bash
# auditor: compare regenerated files with ~/research/f12s-r6/src (read only)
cd ~/research/f12s-r6-audit/gen || exit 1
S=~/research/f12s-r6/src
same=0; diff=0; nosrc=0
for f in lean/*.lean lean2/*.lean lean3/*.lean lean4/*.lean lines/*.lean leaves/*.lean; do
  b=$(basename $f)
  if [ ! -f $S/$b ]; then echo "NOSRC $f"; nosrc=$((nosrc+1)); continue; fi
  if cmp -s $f $S/$b; then same=$((same+1)); else echo "DIFF $f"; diff=$((diff+1)); fi
done
echo "main: same $same diff $diff nosrc $nosrc"
for m in n4/*; do s=0; d=0; for f in $m/*.lean; do b=$(basename $f); if cmp -s $f $S/$b; then s=$((s+1)); else d=$((d+1)); fi; done; echo "N4 maxent $(basename $m): files $(ls $m/*.lean | wc -l) same $s diff $d"; done
echo "--- run.log"; cat run.log
echo "--- logs with errors"; grep -l -i -E 'error|traceback' log.* 2>/dev/null
echo "--- linescover / genleaves tail"; for l in log.*; do echo "## $l"; tail -3 $l; done
