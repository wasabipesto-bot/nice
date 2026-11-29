#!/bin/bash
# t3.sh: after f2 tests and the f3 spv build: the transpose-count tests and quick clean checks of bin/f3-t-*.
. "$HOME/research/scripts/env.sh"
until [ -e $R/fix/f3.build.done ] && grep -q "f2-t-spv vk" $R/runs/fix/f2/done 2>/dev/null; do sleep 10; done
N=midout::gpu::tests; W=midout::gpu_wide::tests
for rt in cuda vk; do T=f3-t-cuda; [ $rt = vk ] && T=f3-t-spv
bash $R/fix/scripts/tf.sh f3 $T $rt t2=$N::transpose_bit_defect_is_loud wt2=$W::wide_transpose_bit_defect_is_loud \
  b40=$W::cubecl_midout_wide_b40_slice_equals_cpu brute=$W::wide_whole_small_bases_vs_brute_force
done
