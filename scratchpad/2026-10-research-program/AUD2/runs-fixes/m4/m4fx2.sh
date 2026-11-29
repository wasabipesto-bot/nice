#!/bin/bash
# m4fx2.sh - TAG: the fixes branch (dev/mo-aud2-fixes) from the fork in worktree
# src/TAG; build t_box (cubecl,midout-box-tests, LTO off) into bin/TAG; on Metal through wgpu: the CI-sized tier
# (cubecl_midout) and the fixes tests; then the justfile lint in the same worktree. Out: runs/TAG/.
. "$(dirname "$0")/env.sh"
B=$1; TAG=$2; O=$R/runs/$TAG; W=$R/src/$TAG; mkdir -p "$O" "$R/bin/$TAG"; rm -f "$O/done"
cd "$R/src/nice" || exit 1
git fetch -q origin dev/mo-aud2-fixes 2> "$O/fetch.log"
git fetch -q -f origin dev/mo-aud2-fixes:refs/heads/fx-$TAG 2>> "$O/fetch.log" || { echo "fetch failed" >> "$O/rc.txt"; exit 1; }
if [ -d "$W" ]; then git -C "$W" checkout -q -f --detach fx-$TAG; else git worktree add -q --detach "$W" fx-$TAG; fi
cd "$W" || exit 1; echo "START $(date -u +%FT%T) $(git log --oneline -1)" >> "$O/rc.txt"
export CARGO_TARGET_DIR=$R/t/$TAG
s=$(date +%s)
CARGO_PROFILE_RELEASE_LTO=false CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16 cargo test --release -p nice_common --features cubecl,midout-box-tests --lib --no-run > "$O/b_tests.log" 2>&1; echo "build rc=$? $(( $(date +%s) - s )) s" >> "$O/rc.txt"
X=$(sed -n "s/.*Executable unittests src\/lib.rs (\(.*\))/\1/p" "$O/b_tests.log" | tail -1); [ -n "$X" ] && cp "$X" "$R/bin/$TAG/t_box"
X=$R/bin/$TAG/t_box; export NICE_BUILD_SHA=test RUST_LOG=warn
g() { n=$1; shift; s0=$(date +%s); env "$@" --nocapture --test-threads 1 > "$O/$n.txt" 2>&1; rc=$?
      echo "$n rc=$rc $(( $(date +%s) - s0 )) s $(grep -h -o "test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed" "$O/$n.txt" | tail -1)" >> "$O/rc.txt"; }
N=midout::gpu::tests; W2=midout::gpu_wide::tests
g tier $X --ignored cubecl_midout
for t in $N::field_only_defect_is_loud $W2::wide_field_only_defect_is_loud $N::check_input_defect_is_loud \
         $W2::wide_check_input_defect_is_loud $N::transpose_bit_defect_is_loud $W2::wide_transpose_bit_defect_is_loud \
         $N::counter_wrap_is_loud_for_survivors_only $W2::wide_counter_wrap_is_loud_for_survivors_only $W2::wide_sampled_rerun_with_clipping_equals_cpu; do
  g ${t##*::} $X --ignored --exact $t
done
export CARGO_TARGET_DIR=$R/t/lintfull
cargo fmt --all --check > "$O/fmt.txt" 2>&1; echo "fmt rc=$?" >> "$O/rc.txt"
s=$(date +%s); cargo clippy -p "*" --all-targets -- -D warnings > "$O/clippy_ws.txt" 2>&1; echo "clippy_ws rc=$? $(( $(date +%s) - s )) s" >> "$O/rc.txt"
s=$(date +%s); cargo clippy -p "*" --all-targets --features nice_client/gpu,nice_client/cubecl-spirv -- -D warnings > "$O/clippy_gpu.txt" 2>&1; echo "clippy_gpu rc=$? $(( $(date +%s) - s )) s" >> "$O/rc.txt"
echo "END $(date -u +%FT%T)" >> "$O/rc.txt"; echo done > "$O/done"
