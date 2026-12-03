#!/bin/sh
# client_w4.sh NAME [ARGS...]: window 4 step 3, demoux. One nice_client midout run (dd8d9188, cubecl-spirv) against
# the local test server through the loopback forward: --api-base http://127.0.0.1:18700 always, explicitly.
# Card sampled; client PID in out/NAME.pid; its exit status in the END line; cwd out/NAME.d (a core would land there).
W=$HOME/claude-exp-2026-12-03-w4; OUT=$W/out; BIN=$W/bin
NAME=$1; shift
mkdir -p $OUT/$NAME.d; cd $OUT/$NAME.d
export RUST_LOG=${RUST_LOG:-info} NICE_BUILD_SHA=dd8d9188
ulimit -c unlimited 2>/dev/null
sh $W/scripts/smp.sh $OUT/$NAME.gpu & MON=$!
echo "START $NAME $(date -u +%FT%T.%3N) md5=$(md5sum $BIN/client | cut -c1-8) core_pattern=$(cat /proc/sys/kernel/core_pattern) args=[midout --api-base http://127.0.0.1:18700 --username w4-demoux --gpu-backend cubecl $*]" > $OUT/$NAME.log
$BIN/client midout --api-base http://127.0.0.1:18700 --username w4-demoux --gpu-backend cubecl "$@" >> $OUT/$NAME.log 2>&1 &
P=$!; echo $P > $OUT/$NAME.pid; wait $P; RC=$?
echo "END $NAME $(date -u +%FT%T.%3N) rc=$RC" >> $OUT/$NAME.log
kill $MON 2>/dev/null
ls -la $OUT/$NAME.d >> $OUT/$NAME.log
