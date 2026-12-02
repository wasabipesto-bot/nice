#!/bin/bash
# e2e_run.sh NAME [ARGS]: bin/e2e/nice_client midout on Metal (wgpu) against the e2e API, reached through an ssh
# remote forward on 127.0.0.1:18604 (closed after the run). PID in runs/e2e/NAME.pid.
. "$HOME/claude/scripts/env.sh"
NAME=$1; shift; O=$R/runs/e2e; X=$R/bin/e2e/nice_client
export RUST_LOG=info NICE_BUILD_SHA=ad3dbac6
echo "START $NAME $(date -u +%FT%T) args=[midout --api-base http://127.0.0.1:18604 --username e2e-m4-metal --gpu-backend cubecl $*]" > $O/$NAME.log
s0=$(date +%s)
$X midout --api-base http://127.0.0.1:18604 --username e2e-m4-metal --gpu-backend cubecl "$@" >> $O/$NAME.log 2>&1 &
P=$!; echo $P > $O/$NAME.pid; wait $P; RC=$?
echo "END $NAME $(date -u +%FT%T) rc=$RC wall=$(( $(date +%s) - s0 )) s" >> $O/$NAME.log
