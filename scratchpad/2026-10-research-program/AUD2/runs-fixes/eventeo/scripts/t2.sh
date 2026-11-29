#!/bin/bash
# t2.sh: the B1/B4/B2 tests of bin/f2-t-* on both runtimes (after the spv build is done).
. "$HOME/research/scripts/env.sh"
until [ -e $R/fix/f2.build.done ]; do sleep 10; done
N=midout::gpu::tests; W=midout::gpu_wide::tests
for rt in cuda vk; do T=f2-t-cuda; [ $rt = vk ] && T=f2-t-spv
bash $R/fix/scripts/tf.sh f2 $T $rt b10nice=$W::cubecl_midout_wide_b10_sampled_nice_reported_once \
  fo=$N::field_only_defect_is_loud wfo=$W::wide_field_only_defect_is_loud \
  chk=$N::check_input_defect_is_loud wchk=$W::wide_check_input_defect_is_loud
done
