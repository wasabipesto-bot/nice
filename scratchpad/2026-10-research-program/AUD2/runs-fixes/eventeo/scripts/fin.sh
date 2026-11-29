#!/bin/bash
# fin.sh: after the B3 timing (runs/fix/t5/done): the full device set of bin/f4-t-* (the final tree) on the RTX
# 3060 through CUDA and Vulkan (tests_fx.sh set + the fixes tests), the brute-force test on the GTX 1060 alongside,
# `just lint` in tree fixl; then the final timing against hk1 (6abf5743) and one field per base and runtime with
# the sampled CPU check.
. "$HOME/research/scripts/env.sh"
until [ -e $R/runs/fix/t5/done ]; do sleep 15; done
N=midout::gpu::tests; W=midout::gpu_wide::tests; A=midout::gpu::audit
# brute force on the GTX 1060 (CUDA index 0 / wgpu DiscreteGpu(0)), both runtimes, in the background
( O=$R/runs/fix/f4; mkdir -p $O; export NICE_BUILD_SHA=test RUST_LOG=warn
  s0=$(date +%s); env CUDA_VISIBLE_DEVICES=0 MIDOUT_CUDA=1 $R/bin/f4-t-cuda/t_box --ignored --exact $W::wide_whole_small_bases_vs_brute_force --nocapture --test-threads 1 > $O/cuda1060_brute.txt 2>&1
  echo "$(date -u +%T) cuda1060_brute rc=$? $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/cuda1060_brute.txt | tail -1)" >> $O/rc.txt
  s0=$(date +%s); ( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE="DiscreteGpu(0)"; $R/bin/f4-t-spv/t_box --ignored --exact $W::wide_whole_small_bases_vs_brute_force --nocapture --test-threads 1 ) > $O/vk1060_brute.txt 2>&1
  echo "$(date -u +%T) vk1060_brute rc=$? $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/vk1060_brute.txt | tail -1)" >> $O/rc.txt
  echo brute > $O/brute.done ) &
# just lint (CPU only) in its own tree and target
( W2=$SRC/.worktrees/fixl; cd $SRC; [ -d $W2 ] || git worktree add -q --detach $W2 934ea0f2; cd $W2 && git checkout -q --detach 934ea0f2
  export CARGO_TARGET_DIR=$R/t/fixl; s0=$(date +%s); just lint > $R/runs/fix/lint.txt 2>&1; echo "$(date -u +%T) lint rc=$? $(( $(date +%s) - s0 )) s head $(git rev-parse --short=8 HEAD)" >> $R/runs/fix/f4/rc.txt ) &
for rt in cuda vk; do T=f4-t-cuda; [ $rt = vk ] && T=f4-t-spv
bash $R/fix/scripts/tf2.sh f4 $T $rt tier=~cubecl_midout \
  wslices=$W::wide_slices_equal_cpu MIDOUT_WIDE_SHARE=1 wslices_sh=$W::wide_slices_equal_cpu MIDOUT_FORCE_W=64 wforce64=$W::wide_slices_equal_cpu \
  wfaults=$W::wide_faults_are_loud wshare=$W::wide_field_parent_sharing_is_exact_and_loud \
  nslices=$N::gpu_slices_equal_cpu MIDOUT_SHARE8=1 nslices_sh=$N::gpu_slices_equal_cpu nfaults=$A::accounts_faults_are_loud \
  nshare=$N::field_parent_sharing_is_exact_and_loud \
  fo=$N::field_only_defect_is_loud wfo=$W::wide_field_only_defect_is_loud chk=$N::check_input_defect_is_loud \
  wchk=$W::wide_check_input_defect_is_loud t2=$N::transpose_bit_defect_is_loud wt2=$W::wide_transpose_bit_defect_is_loud \
  wrap=$N::counter_wrap_is_loud_for_survivors_only wwrap=$W::wide_counter_wrap_is_loud_for_survivors_only
done
until [ -e $R/runs/fix/f4/brute.done ]; do sleep 15; done; wait
bash $R/fix/scripts/ab.sh fix/fin fx-fin hk1 cu64n vk64n cu65 vk65
S=$R/b65/scripts
bash $S/run_b65.sh fix/fin chk_cu64n fx-fin-bench-cuda/midout_bench cuda -- --threads 5 --fields 77777 --group 128
bash $S/run_b65.sh fix/fin chk_vk64n fx-fin-bench-spv/midout_bench vk -- --threads 5 --fields 77777 --group 128
bash $S/run_b65.sh fix/fin chk_cu65 fx-fin-bench-cuda/midout_wide_bench cuda -- --base 65 --fields 77777 --group 128 --cpu-check
bash $S/run_b65.sh fix/fin chk_vk65 fx-fin-bench-spv/midout_wide_bench vk -- --base 65 --fields 77777 --group 128 --cpu-check
echo done > $R/runs/fix/fin.done
