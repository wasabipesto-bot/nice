#!/bin/bash
# tests2.sh: after tests.sh is done (runs/aud2/done) and the aud2b binaries are built, the check-input tests
# (aud2_check_input_unseen, aud2_wide_check_input_unseen) on the RTX 3060 through Vulkan then CUDA.
. "$HOME/research/scripts/env.sh"
O=$R/runs/aud2
until [ -e $O/done ] && [ -e $R/aud2/aud2b.build.done ]; do sleep 15; done
export NICE_BUILD_SHA=test RUST_LOG=${RUST_LOG:-warn} CUDA_VISIBLE_DEVICES=1
T="--nocapture --test-threads 1"
g() { rt=$1; n=$2; shift 2; s0=$(date +%s)
  [ -e $R/aud2/stop ] && { echo "stopped before $rt $n" >> $O/rc.txt; exit 0; }
  if [ $rt = cuda ]; then env MIDOUT_CUDA=1 "$@" $T > $O/${rt}_$n.txt 2>&1
  else ( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE="DiscreteGpu(1)"; env "$@" $T ) > $O/${rt}_$n.txt 2>&1; fi
  rc=$?; echo "$(date -u +%T) ${rt}_$n rc=$rc $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/${rt}_$n.txt | tail -1)" >> $O/rc.txt; }
XC=$R/bin/aud2b-t-cuda/t_box; XV=$R/bin/aud2b-t-spv/t_box; N=midout::gpu::tests; W=midout::gpu_wide::tests
for rt in vk cuda; do X=$XV; [ $rt = cuda ] && X=$XC
  g $rt chk $X --ignored --exact $N::aud2_check_input_unseen
  g $rt wchk $X --ignored --exact $W::aud2_wide_check_input_unseen
done
echo done > $O/done2
