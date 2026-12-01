#!/bin/bash
# tfn.sh OUT TAG RT NAME=TESTPATH [ENV=VAL ...] ... : (tf2.sh with output under runs/notes) each NAME=TESTPATH
# (exact; "~" prefix = filter) of bin/TAG/t_box on the RTX 3060, RT cuda (MIDOUT_CUDA=1, CUDA index 1) or vk
# (env_vulkan.sh, DiscreteGpu(1)), one process each; a token with no "::" and an "=" is an env var for the next
# test only. Output $R/runs/notes/OUT/<RT>_<TAG>_<NAME>.txt, rc.txt.
. "$HOME/research/scripts/env.sh"
OUT=$1; TAG=$2; RT=$3; shift 3
O=$R/runs/notes/$OUT; mkdir -p $O
export NICE_BUILD_SHA=test RUST_LOG=${RUST_LOG:-warn} CUDA_VISIBLE_DEVICES=1
X=$R/bin/$TAG/t_box; EV=""
for tok in "$@"; do
  case "$tok" in *::*|*=~*) ;; *) EV="$EV $tok"; continue;; esac
  n=${tok%%=*}; p=${tok#*=}; EX=--exact; case $p in ~*) p=${p#~}; EX=;; esac; s0=$(date +%s)
  [ -e $R/notes/stop ] && { echo "stopped before $n" >> $O/rc.txt; exit 0; }
  if [ $RT = cuda ]; then env MIDOUT_CUDA=1 $EV $X --ignored $EX $p --nocapture --test-threads 1 > $O/${RT}_${TAG}_$n.txt 2>&1
  else ( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE="DiscreteGpu(1)"; env $EV $X --ignored $EX $p --nocapture --test-threads 1 ) > $O/${RT}_${TAG}_$n.txt 2>&1; fi
  rc=$?; EV=""
  echo "$(date -u +%T) ${RT}_${TAG}_$n rc=$rc $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/${RT}_${TAG}_$n.txt | tail -1)" >> $O/rc.txt
done
echo "done $TAG $RT" >> $O/done
