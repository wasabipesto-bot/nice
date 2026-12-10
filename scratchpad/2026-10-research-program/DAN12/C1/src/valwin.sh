#!/bin/bash
# Base-32 DIAG validation window: every candidate of [A, Z] through the exact path (pairs32d), totals in slow.py's
# format. usage: valwin.sh BINDIR SCRATCH NAME A Z   -> prints "NAME [A,Z] <totals>"; exit 1 on a C failure.
# (run from src/; the log is SCRATCH/NAME.log, the stderr SCRATCH/NAME.err)
set -u
BIN=$1; S=$2; NAME=$3; A=$4; Z=$5
rm -f "$S/$NAME.log"
if ! nice -n 19 "$BIN/pairs32d" "$A" "$Z" "$S/$NAME.log" 1 24 2> "$S/$NAME.err"; then
  echo "$NAME C run FAILED: $(cat "$S/$NAME.err")"; exit 1
fi
echo "$NAME [$A,$Z] $(python3 -I logtot.py "$S/$NAME.log")"
