#!/bin/bash
# fin21.sh (round 13 design, eventeo): one sequential job, no waiting on anything else.
#   1. the kernel run R13Run3_21 in the final block layout (Mathlib-free, outside the lock, cap 2000 MB)
#   2. copy the compiled run modules of i = 21 from runs2/ to the build folder
#   3. compile the generated glue of i = 21 through the shared compile.sh (under the lock)
# End marker: a line CHAIN_DONE or CHAIN_STOPPED in ~/research/design13/sk5.log.
D=$HOME/research/design13
cd "$D" || exit 1
# 0. the axioms of two run theorems (a two-second Mathlib-free compile; its log is runs2/R13Ax.log)
./krun2.sh "$D/runs2" R13Ax 300 2000
./krun2.sh "$D/runs2" R13Run3_21 900 2000
if [ -f "$D/runs2/R13Run3_21.olean" ]; then
  cp "$D"/runs2/R13Run3_21.olean "$D"/runs2/R13Run6_21_*.olean "$HOME/research/f12s-r6/build/"
  ./skchain.sh "$D/sk5.log" R13Glue_21
else
  echo "CHAIN_STOPPED no R13Run3_21.olean $(date -u +%H:%M:%SZ)" >> "$D/sk5.log"
fi
