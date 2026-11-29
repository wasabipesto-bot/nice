#!/bin/bash
# gtime.sh: (1) multi-field processes with the sampled check on, RTX 3060: base 65 wide and base 64 narrow, fields
# 13731,77777,100001 / 4095,77777,100001 in one process, group 128, CUDA then Vulkan, for hk1 (floor, before B2),
# fx-fin (a5e44146, before the review's fixes) and fx-g1 (after); (2) base 65 wide through Vulkan, no CPU check, two
# alternating rounds fx-fin / fx-g1 (warm-up 13731, timed 77777): the commh split.
. "$HOME/research/scripts/env.sh"; S=$R/b65/scripts; RUN=fix/gtime
for rt in cuda vk; do sfx=cuda; [ $rt = vk ] && sfx=spv
  for t in hk1 fx-fin fx-g1; do
    bash $S/run_b65.sh $RUN m65_${rt}_$t $t-bench-$sfx/midout_wide_bench $rt -- --base 65 --fields 13731,77777,100001 --group 128 --cpu-check
    bash $S/run_b65.sh $RUN m64_${rt}_$t $t-bench-$sfx/midout_bench $rt -- --threads 5 --fields 4095,77777,100001 --group 128
  done; done
for r in 1 2; do if [ $r = 1 ]; then X=fx-fin; Y=fx-g1; else X=fx-g1; Y=fx-fin; fi
  for t in $X $Y; do bash $S/run_b65.sh $RUN s3_vk65_${t}_$r $t-bench-spv/midout_wide_bench vk -- --base 65 --fields 13731,77777 --group 128; done; done
echo done > $R/runs/fix/gtime.done
