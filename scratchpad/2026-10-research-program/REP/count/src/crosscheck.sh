#!/usr/bin/env bash
# Cross-check the C counter (dump mode, one byte K per n) against slow.py on every n of the given window.
# usage: crosscheck.sh <counter-binary> <b> <T> <lo> <hi> <workdir>
set -euo pipefail
BIN=$1; b=$2; T=$3; lo=$4; hi=$5; W=$6
SRC=$(dirname "$(readlink -f "$0")")
f="$W/dump_${b}_${T}_${lo}_${hi}.bin"
"$BIN" dump "$b" "$T" "$lo" "$hi" > "$f"
python3 "$SRC/slow.py" check "$b" "$T" "$lo" "$hi" "$f"
sha256sum "$f" | awk -v b="$b" -v T="$T" -v lo="$lo" -v hi="$hi" '{print "SHA," b "," T "," lo "," hi "," $1}'
