#!/bin/bash
# Export one theorem and its whole dependency closure (Mathlib included) with lean4export, on eventeo.
# Usage: export.sh TAG LEAN_PATH MODULE CONST [CONST...]
#   writes ~/research/cmp/out/TAG.ndjson and TAG.export.log (wall time, peak RSS by measure.py).
# The exporter is the lean4export binary built from leanprover/lean4export at the commit recorded in
# ~/research/cmp/TOOLS.txt, with toolchain v4.36.0. It runs under the shared Lean lock at nice 10.
set -u
TAG=$1; LP=$2; MOD=$3; shift 3
OUT=$HOME/research/cmp/out; mkdir -p "$OUT"
EXP=$HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
export LEAN_PATH="$LP:$TC/lib/lean"
export PATH="$TC/bin:$PATH"   # the exporter finds its sysroot with `lean --print-prefix`
echo "export $TAG start $(date -u +%FT%TZ) module $MOD consts $*" > "$OUT/$TAG.export.log"
flock $HOME/research/pr-lean.lock nice -n 10 python3 -I $HOME/research/cmp/measure.py timeout 3000 "$EXP" "$MOD" -- "$@" > "$OUT/$TAG.ndjson" 2>> "$OUT/$TAG.export.log"
e=$?
echo "exit $e end $(date -u +%FT%TZ) size $(stat -c %s "$OUT/$TAG.ndjson") bytes, $(wc -l < "$OUT/$TAG.ndjson") lines, sha256 $(sha256sum "$OUT/$TAG.ndjson" | cut -c1-16)" >> "$OUT/$TAG.export.log"
exit $e
