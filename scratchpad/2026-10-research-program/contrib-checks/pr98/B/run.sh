#!/bin/sh
# args per line: m ends_stride line_stride
cd ~/claude/contrib-check-pr98-b
for spec in "19891872 1 400" "16000632 1 50" "20593188 2 400" "16000029 1 20" "43046721 1 50" "161414428 1 50" "35243208 2 400" "16744728 1 400"; do
  set -- $spec
  echo "=== $1 start $(date -u +%H:%M:%S)"
  ./attack attack $1 $2 $3
  echo "=== $1 end $(date -u +%H:%M:%S)"
done
echo ALLDONE
