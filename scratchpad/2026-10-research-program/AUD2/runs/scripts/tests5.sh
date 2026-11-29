#!/bin/bash
# tests5.sh REV: build bin/aud2d-t-{cuda,spv} at REV now; after tests4.sh is done, the field-only fault tests
# (aud2_field_only_seen, aud2_wide_field_only_unseen) on the RTX 3060 through Vulkan then CUDA.
. "$HOME/research/scripts/env.sh"
O=$R/runs/aud2
bash $R/aud2/scripts/build2.sh $1 aud2d || exit 1
until [ -e $O/done4 ]; do sleep 15; done
export NICE_BUILD_SHA=test RUST_LOG=${RUST_LOG:-warn} CUDA_VISIBLE_DEVICES=1
T='--nocapture --test-threads 1'
g() { rt=$1; n=$2; shift 2; s0=$(date +%s)
  [ -e $R/aud2/stop ] && { echo "stopped before $rt $n" >> $O/rc.txt; exit 0; }
  if [ $rt = cuda ]; then env MIDOUT_CUDA=1 "$@" $T > $O/${rt}_$n.txt 2>&1
  else ( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE='DiscreteGpu(1)'; env "$@" $T ) > $O/${rt}_$n.txt 2>&1; fi
  rc=$?; echo "$(date -u +%T) ${rt}_$n rc=$rc $(( $(date +%s) - s0 )) s $(grep -h -o 'test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed' $O/${rt}_$n.txt | tail -1)" >> $O/rc.txt; }
for rt in vk cuda; do X=$R/bin/aud2d-t-spv/t_box; [ $rt = cuda ] && X=$R/bin/aud2d-t-cuda/t_box
  g $rt fo $X --ignored --exact midout::gpu::tests::aud2_field_only_seen
  g $rt wfo $X --ignored --exact midout::gpu_wide::tests::aud2_wide_field_only_unseen
done
echo done > $O/done5
