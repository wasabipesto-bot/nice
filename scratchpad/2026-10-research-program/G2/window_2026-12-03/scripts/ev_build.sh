#!/bin/bash
# ev_build.sh: window 4 on eventeo: the API, the jobs and the CUDA client from dd8d9188 (worktree p6s, clean),
# into $R/bin/w4, reusing the warm target dirs e2e-srv and e2e-cuda. Log in $R/w4prep/w4/.
. "$HOME/research/scripts/env.sh"
W=$SRC/.worktrees/p6s; L=$R/w4prep/w4; B=$R/bin/w4; mkdir -p $L $B
export CARGO_BUILD_JOBS=6
cd $W || exit 1; echo "START $(date -u +%FT%T) $(git rev-parse HEAD) $(git status --short | wc -l) changes" >> $L/build_rc.txt
b() { n=$1; shift; s=$(date +%s); nice -n 10 "$@" > $L/b_$n.log 2>&1; echo "$(date -u +%T) $n rc=$? $(( $(date +%s) - s )) s" >> $L/build_rc.txt; }
export CARGO_TARGET_DIR=$R/t/e2e-srv
b srv cargo build --release -p nice_api -p nice_jobs
cp $CARGO_TARGET_DIR/release/nice_api $CARGO_TARGET_DIR/release/nice_jobs $B/
export CARGO_TARGET_DIR=$R/t/e2e-cuda
b client_cuda cargo build --release -p nice_client --features gpu
cp $CARGO_TARGET_DIR/release/nice_client $B/nice_client_cuda
md5sum $B/* > $L/bins.txt; echo "END $(date -u +%FT%T)" >> $L/build_rc.txt; echo done > $L/build.done
