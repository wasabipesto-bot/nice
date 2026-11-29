#!/bin/bash
# tests4.sh: after tests3.sh is done, longer group-128 parity runs through Vulkan with new seeds: base 65, all 128
# slices of a group against the CPU (4 n for n); base 64, another 128 (8 n for n).
. "$HOME/research/scripts/env.sh"
O=$R/runs/aud2
until [ -e $O/done3 ]; do sleep 15; done
export NICE_BUILD_SHA=test RUST_LOG=${RUST_LOG:-warn} CUDA_VISIBLE_DEVICES=1
T='--nocapture --test-threads 1'
g() { rt=$1; n=$2; shift 2; s0=$(date +%s)
  [ -e $R/aud2/stop ] && { echo "stopped before $rt $n" >> $O/rc.txt; exit 0; }
  ( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE='DiscreteGpu(1)'; env "$@" $T ) > $O/${rt}_$n.txt 2>&1
  rc=$?; echo "$(date -u +%T) ${rt}_$n rc=$rc $(( $(date +%s) - s0 )) s $(grep -h -o 'test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed' $O/${rt}_$n.txt | tail -1)" >> $O/rc.txt; }
X=$R/bin/aud2c-t-spv/t_box
g vk wg128b AUD2_SEED=20261131 AUD2_NCPU=128 AUD2_NFN=4 $X --ignored --exact midout::gpu_wide::tests::aud2_wide_group128_parity
g vk g128b AUD2_SEED=20261131 AUD2_NCPU=128 AUD2_NFN=8 $X --ignored --exact midout::gpu::tests::aud2_group128_parity
echo done > $O/done4
