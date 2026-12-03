#!/bin/sh
# steps12.sh: window 4, steps 1 (base 64 at 64 lanes) and 2 (base 65). Test names from dd8d9188's source.
# A failing test: its output kept, the same test run once more (NAME_again), then the driver stops (go to step 6).
# STOP file $W/stop ends it before the next test.
W=$HOME/claude-exp-2026-12-03-w4; OUT=$W/out; S=$W/scripts
N=midout::gpu::tests; A=midout::gpu::audit; WT=midout::gpu_wide::tests
SL=712012851,270093339,116403413,0,1073741823   # 712012851 + two drawn from splitmix64(20261203) + 0 and 2^30-1
ok() { [ -e $W/stop ] && { echo "stopped by $W/stop $(date -u +%T)"; exit 0; }; }
pass() { grep -q 'test result: ok. 1 passed' "$OUT/$1.log"; }
t() { ok; n=$1; sh $S/run_t.sh "$@"; pass $n && return 0
      echo "FAIL $n: $(grep -h -m3 'panicked\|error\|Error' $OUT/$n.log | cut -c1-240)"
      shift; sh $S/run_t.sh ${n}_again "$@"; pass ${n}_again && echo "AGAIN $n passed" || echo "AGAIN $n failed"
      echo "STOP after $n $(date -u +%T)"; exit 1; }
echo "STEP1 START $(date -u +%T) t_mo=$(md5sum $W/bin/t_mo | cut -c1-8)"
vulkaninfo --summary 2>/dev/null | grep -E 'deviceName|driverInfo|driverName|apiVersion' | head -8 > $OUT/device.txt; cat $OUT/device.txt
t s1_slices      $N::gpu_slices_equal_cpu MIDOUT_GPU_SLICES=$SL
grep -h -o ' W [0-9]*' $OUT/s1_slices.log | sort -u | tr '\n' ' '; echo "<- plane width(s) in s1_slices"
t s1_slices_sh8  $N::gpu_slices_equal_cpu MIDOUT_GPU_SLICES=$SL MIDOUT_SHARE8=1
t s1_rebuild     $N::cubecl_midout_check_rebuilds_the_survivors
t s1_faults      $A::accounts_faults_are_loud
t s1_share       $N::field_parent_sharing_is_exact_and_loud
t s1_transpose   $N::transpose_bit_defect_is_loud
t s1_checkin     $N::check_input_defect_is_loud
t s1_fieldonly   $N::field_only_defect_is_loud
t s1_wrap        $N::counter_wrap_is_loud_for_survivors_only
t s1_wtranspose  $WT::wide_transpose_bit_defect_is_loud
t s1_wcheckin    $WT::wide_check_input_defect_is_loud
t s1_wfieldonly  $WT::wide_field_only_defect_is_loud
t s1_wwrap       $WT::wide_counter_wrap_is_loud_for_survivors_only
t s1_b10nice     $WT::cubecl_midout_wide_b10_sampled_nice_reported_once
t s1_clip        $WT::wide_sampled_rerun_with_clipping_equals_cpu
echo "STEP1 SHORT DONE $(date -u +%T)"
# the group-128 parity test (base 64, new seed) beside step 2 (CPU-heavy: about 1,300 s on eventeo's FX-6300)
ok; sh $S/run_t.sh s1_g128 $N::group128_equals_group1_and_cpu MIDOUT_SEED=20261203 > $OUT/s1_g128.res 2>&1 &
G=$!
echo "STEP2 START $(date -u +%T)"
t s2_wslices     $WT::wide_slices_equal_cpu
t s2_wslices_sh  $WT::wide_slices_equal_cpu MIDOUT_WIDE_SHARE=1
t s2_wfaults     $WT::wide_faults_are_loud
t s2_wshare      $WT::wide_field_parent_sharing_is_exact_and_loud
echo "STEP2 DONE $(date -u +%T)"
wait $G; cat $OUT/s1_g128.res
pass s1_g128 || { echo "FAIL s1_g128: $(grep -h -m3 'panicked' $OUT/s1_g128.log | cut -c1-240)"; exit 1; }
echo "STEPS12 DONE $(date -u +%T)"
