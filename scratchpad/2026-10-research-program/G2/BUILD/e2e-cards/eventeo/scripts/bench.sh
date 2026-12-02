#!/bin/bash
# bench.sh: midout_bench at the same head on the RTX 3060, CUDA then Vulkan, fields t 0,1,77777, group 128, sampled check on (as the client route).
. "$HOME/research/scripts/env.sh"
O=$R/e2e/runs; export NICE_BUILD_SHA=ad3dbac6 RUST_LOG=warn
( export CUDA_VISIBLE_DEVICES=1; echo "START $(date -u +%FT%T)"; $R/bin/e2e/bench-cuda/midout_bench --cuda --fields 0,1,77777 --group 128; echo "END $(date -u +%FT%T) rc=$?" ) > $O/bench_cuda3060.log 2>&1
( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE="DiscreteGpu(1)"; echo "START $(date -u +%FT%T)"; $R/bin/e2e/bench-spv/midout_bench --fields 0,1,77777 --group 128; echo "END $(date -u +%FT%T) rc=$?" ) > $O/bench_vk3060.log 2>&1
echo done > $O/bench.done
