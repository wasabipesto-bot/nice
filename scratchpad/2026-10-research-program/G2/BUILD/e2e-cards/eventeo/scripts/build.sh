#!/bin/bash
# build.sh: every binary of the e2e run at the worktree e2e (fork dev/mo-server head), into $R/bin/e2e.
. "$HOME/research/scripts/env.sh"
W=$SRC/.worktrees/e2e; L=$R/e2e/logs; B=$R/bin/e2e; mkdir -p $L $B
export CARGO_BUILD_JOBS=4
cd $W || exit 1; echo "START $(date -u +%FT%T) $(git log --oneline -1) $(git status --short | wc -l) changes" >> $L/build_rc.txt
b() { n=$1; shift; s=$(date +%s); nice -n 10 "$@" > $L/b_$n.log 2>&1; echo "$(date -u +%T) $n rc=$? $(( $(date +%s) - s )) s" >> $L/build_rc.txt; }
export CARGO_TARGET_DIR=$R/t/e2e-srv
b srv cargo build --release -p nice_api -p nice_jobs
cp $CARGO_TARGET_DIR/release/nice_api $CARGO_TARGET_DIR/release/nice_jobs $B/
( cd $R/e2e/ins && b ins cargo build --release ) ; cp $CARGO_TARGET_DIR/release/insert_midout_fields $B/
export CARGO_TARGET_DIR=$R/t/e2e-cuda
b client_cuda cargo build --release -p nice_client --features gpu
cp $CARGO_TARGET_DIR/release/nice_client $B/nice_client_cuda
export CARGO_TARGET_DIR=$R/t/e2e-spv
b client_spv cargo build --release -p nice_client --features cubecl-spirv
cp $CARGO_TARGET_DIR/release/nice_client $B/nice_client_spv
export CARGO_TARGET_DIR=$R/t/e2e-cuda
b bench_cuda cargo build --release -p nice_common --features cubecl-cuda,midout-bench --example midout_bench --example midout_fields
mkdir -p $B/bench-cuda; cp $CARGO_TARGET_DIR/release/examples/midout_bench $CARGO_TARGET_DIR/release/examples/midout_fields $B/bench-cuda/
export CARGO_TARGET_DIR=$R/t/e2e-spv
b bench_spv cargo build --release -p nice_common --features cubecl-spirv,midout-bench --example midout_bench --example midout_fields
mkdir -p $B/bench-spv; cp $CARGO_TARGET_DIR/release/examples/midout_bench $CARGO_TARGET_DIR/release/examples/midout_fields $B/bench-spv/
md5sum $B/* $B/*/* 2>/dev/null > $L/bins.txt; echo "END $(date -u +%FT%T)" >> $L/build_rc.txt; echo done > $L/build.done
