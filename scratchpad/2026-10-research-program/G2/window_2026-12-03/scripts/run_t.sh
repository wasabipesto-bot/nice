#!/bin/sh
# run_t.sh NAME TEST [VAR=VALUE ...]: one ignored library test of t_mo (exact name), sampled (window 3's, adapted).
W=$HOME/claude-exp-2026-12-03-w4; OUT=$W/out; BIN=$W/bin; SCRIPTS=$W/scripts
export NICE_BUILD_SHA=test RUST_LOG=${RUST_LOG:-warn} NICE_API_BASE=http://127.0.0.1:9
NAME=$1; T=$2; shift 2
sh "$SCRIPTS/smp.sh" "$OUT/$NAME.gpu" & MON=$!
s0=$(date +%s)
echo "START $NAME $(date -u +%T) md5=$(md5sum "$BIN/t_mo" | cut -c1-8) test=$T env=[$*]" > "$OUT/$NAME.log"
env "$@" "$BIN/t_mo" --ignored --exact "$T" --nocapture --test-threads 1 >> "$OUT/$NAME.log" 2>&1
RC=$?
echo "END $NAME $(date -u +%T) rc=$RC $(( $(date +%s) - s0 )) s" >> "$OUT/$NAME.log"
kill $MON 2>/dev/null
echo "$(date -u +%T) $NAME rc=$RC $(( $(date +%s) - s0 )) s $(grep -h -o 'test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed' "$OUT/$NAME.log" | tail -1) samples=$(grep -c busy= $OUT/$NAME.gpu)"
