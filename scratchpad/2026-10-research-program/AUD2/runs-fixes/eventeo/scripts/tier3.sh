#!/bin/bash
# the CI-sized tier on both runtimes, alone on the RTX 3060, after the f4 test loop
. "$HOME/research/scripts/env.sh"; O=$R/runs/fix/f4; export NICE_BUILD_SHA=test RUST_LOG=warn CUDA_VISIBLE_DEVICES=1
until grep -q "done f4-t-spv vk" $O/done 2>/dev/null; do sleep 10; done
s0=$(date +%s); env MIDOUT_CUDA=1 $R/bin/f4-t-cuda/t_box --ignored cubecl_midout --nocapture --test-threads 1 > $O/cuda_f4-t-cuda_tier3.txt 2>&1
echo "$(date -u +%T) cuda_f4-t-cuda_tier3 rc=$? $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/cuda_f4-t-cuda_tier3.txt | tail -1)" >> $O/rc.txt
s0=$(date +%s); ( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE="DiscreteGpu(1)"; $R/bin/f4-t-spv/t_box --ignored cubecl_midout --nocapture --test-threads 1 ) > $O/vk_f4-t-spv_tier3.txt 2>&1
echo "$(date -u +%T) vk_f4-t-spv_tier3 rc=$? $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/vk_f4-t-spv_tier3.txt | tail -1)" >> $O/rc.txt
