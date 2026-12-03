#!/bin/sh
# run_b.sh NAME EXE [VAR=VALUE ...] -- ARGS...: one bench process (EXE mo_bench | mo_wide_bench), sampled (window 3's).
W=$HOME/claude-exp-2026-12-03-w4; OUT=$W/out; BIN=$W/bin; SCRIPTS=$W/scripts
export NICE_BUILD_SHA=test RUST_LOG=${RUST_LOG:-warn} NICE_API_BASE=http://127.0.0.1:9
NAME=$1; X=$2; shift 2; E=""; while [ "$1" != "--" ]; do E="$E $1"; shift; done; shift
sh "$SCRIPTS/smp.sh" "$OUT/$NAME.gpu" & MON=$!
echo "START $NAME $(date -u +%T) md5=$(md5sum "$BIN/$X" | cut -c1-8) exe=$X env=[$E] args=[$*] load=$(cut -d' ' -f1-3 /proc/loadavg)" > "$OUT/$NAME.log"
env $E "$BIN/$X" "$@" >> "$OUT/$NAME.log" 2>&1
RC=$?
echo "END $NAME $(date -u +%T) rc=$RC load=$(cut -d' ' -f1-3 /proc/loadavg)" >> "$OUT/$NAME.log"
kill $MON 2>/dev/null
echo "$(date -u +%T) $NAME rc=$RC $(grep -h '^TOTAL' "$OUT/$NAME.log" | cut -c1-120) samples=$(grep -c busy= $OUT/$NAME.gpu)"
