#!/bin/bash
# g1.sh: after the g1 builds: (1) the SPIR-V dumps of a base-65 run before (f4) and after (g1) the commh split;
# (2) the full device set + new tests of bin/g1-t-* on the RTX 3060 (CUDA, Vulkan), brute force on the GTX 1060 and
# `just lint` (tree fixl at ed701d6d) alongside; the CI tier alone at the end; (3) the timing (gtime.sh).
. "$HOME/research/scripts/env.sh"
until grep -q g1 $R/fix/bench.build.done 2>/dev/null; do sleep 15; done
O=$R/runs/fix/g1; mkdir -p $O; W=midout::gpu_wide::tests; N=midout::gpu::tests; A=midout::gpu::audit
export NICE_BUILD_SHA=test RUST_LOG=warn CUDA_VISIBLE_DEVICES=1
for t in f4 g1; do D=$R/fix/dump_$t; mkdir -p $D; printf '[compilation.logger]\nlevel = "full"\nfile = "%s/spv.log"\n' $D > $D/cubecl.toml
  ( cd $D; . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE="DiscreteGpu(1)"; $R/bin/$t-t-spv/t_box --ignored --exact $W::wide_counter_wrap_is_loud_for_survivors_only --nocapture --test-threads 1 ) > $D/run.txt 2>&1
  echo "$(date -u +%T) dump $t rc=$? $(ls -la $D/spv.log 2>&1 | awk '{print $5}')" >> $O/rc.txt; done
( s0=$(date +%s); env CUDA_VISIBLE_DEVICES=0 MIDOUT_CUDA=1 $R/bin/g1-t-cuda/t_box --ignored --exact $W::wide_whole_small_bases_vs_brute_force --nocapture --test-threads 1 > $O/cuda1060_brute.txt 2>&1
  echo "$(date -u +%T) cuda1060_brute rc=$? $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/cuda1060_brute.txt | tail -1)" >> $O/rc.txt
  s0=$(date +%s); ( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE="DiscreteGpu(0)"; $R/bin/g1-t-spv/t_box --ignored --exact $W::wide_whole_small_bases_vs_brute_force --nocapture --test-threads 1 ) > $O/vk1060_brute.txt 2>&1
  echo "$(date -u +%T) vk1060_brute rc=$? $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/vk1060_brute.txt | tail -1)" >> $O/rc.txt
  echo brute > $O/brute.done ) &
( W2=$SRC/.worktrees/fixl; cd $W2 && git fetch -q fork dev/mo-aud2-fixes && git checkout -q --detach ed701d6d
  export CARGO_TARGET_DIR=$R/t/fixl; s0=$(date +%s); just lint > $O/lint.txt 2>&1; echo "$(date -u +%T) lint rc=$? $(( $(date +%s) - s0 )) s head $(git rev-parse --short=8 HEAD)" >> $O/rc.txt ) &
for rt in cuda vk; do T=g1-t-cuda; [ $rt = vk ] && T=g1-t-spv
bash $R/fix/scripts/tf.sh g1 $T $rt clip=$W::wide_sampled_rerun_with_clipping_equals_cpu \
  wslices=$W::wide_slices_equal_cpu MIDOUT_WIDE_SHARE=1 wslices_sh=$W::wide_slices_equal_cpu MIDOUT_FORCE_W=64 wforce64=$W::wide_slices_equal_cpu \
  wfaults=$W::wide_faults_are_loud wshare=$W::wide_field_parent_sharing_is_exact_and_loud \
  nslices=$N::gpu_slices_equal_cpu MIDOUT_SHARE8=1 nslices_sh=$N::gpu_slices_equal_cpu nfaults=$A::accounts_faults_are_loud \
  nshare=$N::field_parent_sharing_is_exact_and_loud \
  fo=$N::field_only_defect_is_loud wfo=$W::wide_field_only_defect_is_loud chk=$N::check_input_defect_is_loud \
  wchk=$W::wide_check_input_defect_is_loud t2=$N::transpose_bit_defect_is_loud wt2=$W::wide_transpose_bit_defect_is_loud \
  wrap=$N::counter_wrap_is_loud_for_survivors_only wwrap=$W::wide_counter_wrap_is_loud_for_survivors_only
done
for rt in cuda vk; do T=g1-t-cuda; [ $rt = vk ] && T=g1-t-spv; s0=$(date +%s)
  if [ $rt = cuda ]; then env MIDOUT_CUDA=1 $R/bin/$T/t_box --ignored cubecl_midout --nocapture --test-threads 1 > $O/${rt}_tier.txt 2>&1
  else ( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE="DiscreteGpu(1)"; $R/bin/$T/t_box --ignored cubecl_midout --nocapture --test-threads 1 ) > $O/${rt}_tier.txt 2>&1; fi
  echo "$(date -u +%T) ${rt}_tier rc=$? $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/${rt}_tier.txt | tail -1)" >> $O/rc.txt; done
until [ -e $O/brute.done ]; do sleep 15; done; wait
bash $R/fix/scripts/gtime.sh
