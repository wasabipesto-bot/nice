#!/bin/bash
# n1.sh HEAD C1 C2 ...: (1) test binaries of HEAD (tree aud2, target t/aud2) for CUDA and SPIR-V: bin/n1-t-{cuda,spv};
# (2) alongside, in tree fixl (target t/fixl): `cargo check` of the lib tests at each Ci and HEAD (cuda and spirv
# features), then `just lint` at HEAD; (3) on the RTX 3060: the touched tests, then the rest of the device set,
# CUDA then Vulkan; the brute-force test on the GTX 1060 alongside (both runtimes); the CI-sized tier alone at the end.
. "$HOME/research/scripts/env.sh"
HEAD=$1; shift; O=$R/runs/notes/n1; mkdir -p $O $R/notes
cd $SRC && git fetch -q fork dev/mo-mode
( W2=$SRC/.worktrees/fixl; export CARGO_TARGET_DIR=$R/t/fixl
  for c in "$@" $HEAD; do cd $W2 && git checkout -q --detach $c || { echo "checkout $c failed" >> $O/rc.txt; continue; }
    for f in cubecl-cuda cubecl-spirv; do s0=$(date +%s)
      cargo check -p nice_common --lib --tests --features $f,midout-box-tests > $O/check_${c}_$f.txt 2>&1
      echo "$(date -u +%T) check $c $f rc=$? $(( $(date +%s) - s0 )) s" >> $O/rc.txt; done; done
  cd $W2 && git checkout -q --detach $HEAD; s0=$(date +%s); just lint > $O/lint.txt 2>&1
  echo "$(date -u +%T) lint rc=$? $(( $(date +%s) - s0 )) s head $(git rev-parse --short=8 HEAD)" >> $O/rc.txt; echo lint > $O/lint.done ) &
bash $R/b65/scripts/build_t.sh aud2 $HEAD cubecl-cuda,midout-box-tests n1-t-cuda; echo "$(date -u +%T) build n1-t-cuda rc=$?" >> $O/rc.txt
bash $R/b65/scripts/build_t.sh aud2 $HEAD cubecl-spirv,midout-box-tests n1-t-spv; echo "$(date -u +%T) build n1-t-spv rc=$?" >> $O/rc.txt
N=midout::gpu::tests; W=midout::gpu_wide::tests; A=midout::gpu::audit
export NICE_BUILD_SHA=test RUST_LOG=warn
( s0=$(date +%s); env CUDA_VISIBLE_DEVICES=0 MIDOUT_CUDA=1 $R/bin/n1-t-cuda/t_box --ignored --exact $W::wide_whole_small_bases_vs_brute_force --nocapture --test-threads 1 > $O/cuda1060_brute.txt 2>&1
  echo "$(date -u +%T) cuda1060_brute rc=$? $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/cuda1060_brute.txt | tail -1)" >> $O/rc.txt
  s0=$(date +%s); ( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE="DiscreteGpu(0)"; $R/bin/n1-t-spv/t_box --ignored --exact $W::wide_whole_small_bases_vs_brute_force --nocapture --test-threads 1 ) > $O/vk1060_brute.txt 2>&1
  echo "$(date -u +%T) vk1060_brute rc=$? $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/vk1060_brute.txt | tail -1)" >> $O/rc.txt
  echo brute > $O/brute.done ) &
for rt in cuda vk; do T=n1-t-cuda; [ $rt = vk ] && T=n1-t-spv
bash $R/notes/scripts/tfn.sh n1 $T $rt \
  wrap=$N::counter_wrap_is_loud_for_survivors_only wwrap=$W::wide_counter_wrap_is_loud_for_survivors_only \
  fo=$N::field_only_defect_is_loud wfo=$W::wide_field_only_defect_is_loud wchk=$W::wide_check_input_defect_is_loud \
  t2=$N::transpose_bit_defect_is_loud \
  chk=$N::check_input_defect_is_loud wt2=$W::wide_transpose_bit_defect_is_loud clip=$W::wide_sampled_rerun_with_clipping_equals_cpu \
  wslices=$W::wide_slices_equal_cpu MIDOUT_WIDE_SHARE=1 wslices_sh=$W::wide_slices_equal_cpu MIDOUT_FORCE_W=64 wforce64=$W::wide_slices_equal_cpu \
  wfaults=$W::wide_faults_are_loud wshare=$W::wide_field_parent_sharing_is_exact_and_loud \
  nslices=$N::gpu_slices_equal_cpu MIDOUT_SHARE8=1 nslices_sh=$N::gpu_slices_equal_cpu nfaults=$A::accounts_faults_are_loud \
  nshare=$N::field_parent_sharing_is_exact_and_loud
done
until [ -e $O/brute.done ]; do sleep 15; done
bash $R/notes/scripts/tfn.sh n1 n1-t-cuda cuda tier=~cubecl_midout
bash $R/notes/scripts/tfn.sh n1 n1-t-spv vk tier=~cubecl_midout
until [ -e $O/lint.done ]; do sleep 15; done; wait
echo all > $O/all.done
