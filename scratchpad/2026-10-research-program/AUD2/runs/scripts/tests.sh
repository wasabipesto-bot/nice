#!/bin/bash
# tests.sh REV: build the AUD2 test binaries at REV, then on the RTX 3060 (CUDA index 1, wgpu DiscreteGpu(1)):
# phase A (both runtimes): the counter-wrap faults (narrow, wide) and the wide sampled-nice test; phase B/C
# (Vulkan/SPIR-V): group-128 parity, base 64 (128 slices vs CPU) and base 65 (8 slices); phase D (CUDA): the same
# with another seed and fewer CPU slices. Output $R/runs/aud2/<rt>_<name>.txt, one line per test in rc.txt.
. "$HOME/research/scripts/env.sh"
REV=$1; O=$R/runs/aud2; mkdir -p $O
cd $SRC && git fetch -q fork aud/mo-soundness-2 || exit 1
bash $R/aud2/scripts/build.sh $REV || exit 1
export NICE_BUILD_SHA=test RUST_LOG=${RUST_LOG:-warn} CUDA_VISIBLE_DEVICES=1
T="--nocapture --test-threads 1"
g() { rt=$1; n=$2; shift 2; s0=$(date +%s)
  [ -e $R/aud2/stop ] && { echo "stopped before $rt $n" >> $O/rc.txt; exit 0; }
  if [ $rt = cuda ]; then env MIDOUT_CUDA=1 "$@" $T > $O/${rt}_$n.txt 2>&1
  else ( . $R/scripts/env_vulkan.sh; export CUBECL_WGPU_DEFAULT_DEVICE="DiscreteGpu(1)"; env "$@" $T ) > $O/${rt}_$n.txt 2>&1; fi
  rc=$?; echo "$(date -u +%T) ${rt}_$n rc=$rc $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" $O/${rt}_$n.txt | tail -1)" >> $O/rc.txt; }
XC=$R/bin/aud2-t-cuda/t_box; XV=$R/bin/aud2-t-spv/t_box; N=midout::gpu::tests; W=midout::gpu_wide::tests
for rt in vk cuda; do X=$XV; [ $rt = cuda ] && X=$XC
  g $rt wrap $X --ignored --exact $N::aud2_counter_wrap
  g $rt wwrap $X --ignored --exact $W::aud2_wide_counter_wrap
  g $rt wnice $X --ignored --exact $W::aud2_wide_sampled_nice_once
done
g vk g128 AUD2_SEED=20261129 AUD2_NCPU=128 AUD2_NFN=8 $XV --ignored --exact $N::aud2_group128_parity
g vk wg128 AUD2_SEED=20261129 AUD2_NCPU=8 AUD2_NFN=2 $XV --ignored --exact $W::aud2_wide_group128_parity
g cuda g128 AUD2_SEED=20261130 AUD2_NCPU=24 AUD2_NFN=4 $XC --ignored --exact $N::aud2_group128_parity
g cuda wg128 AUD2_SEED=20261130 AUD2_NCPU=4 AUD2_NFN=1 $XC --ignored --exact $W::aud2_wide_group128_parity
echo done > $O/done
