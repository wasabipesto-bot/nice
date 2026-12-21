#!/bin/bash
# Referee A, PR 158: sequential exact tree runs, one process at a time.
cd ~/claude/contrib-check-pr158-a
mkdir -p out
for spec in "$@"; do
  b=${spec%:*}; K=${spec#*:}
  nice -n 19 ./tree $b $K > out/tree_${b}.txt.part 2> out/tree_${b}.err && mv out/tree_${b}.txt.part out/tree_${b}.txt
  echo "done $b $K $(date -u +%H:%M:%S)" >> out/progress.txt
done
echo ALLDONE >> out/progress.txt
