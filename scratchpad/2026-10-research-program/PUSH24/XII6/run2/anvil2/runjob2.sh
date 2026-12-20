#!/bin/bash
# One node of the second C12 run:   runjob2.sh [NWORKERS]      (called by run2.sbatch with 128)
#
# 1. checks that every script is of this package version, finds the compiler, checks c12x.c against
#    PROGRAM.sha256 (refuses to run otherwise);
# 2. writes run/blocks2.txt from the rule and checks it against CHECKSUMS2 (blocks2.py);
# 3. builds the program with gcc -O2 into bin/c12x.JOB and writes into this job's log the sha256 of the source and
#    of the binary, the compiler version and the package version; refuses if run/ was started with another program;
# 4. runs "c12x selftest" (reference bases, run 101..3000 and length controls built into the program, about 1-2
#    minutes); stops the job unless its last line ends with ": PASSED";
# 5. touches run/alive/JOB every minute (heartbeat), starts NWORKERS workers (worker2.sh), waits for them;
# 6. at the end, or on SIGTERM at the time limit, stops the workers (they release their blocks), prints progress.
# A failed block writes run/HALT (worker2.sh): all workers stop taking blocks, each job ends with "RUN HALTED" and
# exit code 3, and later jobs refuse to start.
# Several jobs (one per node) may share run/: every block is done once.
set -u
cd "$(dirname "$0")" || exit 1
PKG=$(pwd); RUN=$PKG/run
NW=${1:-128}
JOB=${SLURM_JOB_ID:-local$$}
[ -n "${SLURM_ARRAY_JOB_ID:-}" ] && [ -n "${SLURM_ARRAY_TASK_ID:-}" ] && JOB=${SLURM_ARRAY_JOB_ID}_${SLURM_ARRAY_TASK_ID}
PKGVER=2
unset C12X_TESTPRED C12X_CHKSTEP C12X_TIME C12_WORDS     # test/diagnostic switches of the program: never in a run
now() { date -u +%FT%TZ; }
stop() { echo "$(now) STOP: $*"; exit 1; }
echo "$(now) c12x run 2, package version $PKGVER; job $JOB; host $(hostname); workers $NW; $(python3 --version 2>&1); bash $BASH_VERSION"
v=$(python3 -I blocks2.py version 2>&1); w=$(sed -n 's/^PKGVER=//p' worker2.sh); c=$(sed -n 's/^PKGVER=//p' calib2.sh)
[ "$v" = "$PKGVER" ] && [ "$w" = "$PKGVER" ] && [ "$c" = "$PKGVER" ] \
  || stop "MIXED PACKAGE: runjob2.sh is version $PKGVER, blocks2.py ${v:-?}, worker2.sh ${w:-?}, calib2.sh ${c:-?}; unpack one package into a fresh directory"
CC=${CC:-$(command -v gcc 2>/dev/null)}
[ -n "$CC" ] && command -v "$CC" > /dev/null 2>&1 || stop "no C compiler: gcc not found (try 'module load gcc', then resubmit)"
sha256sum -c --quiet PROGRAM.sha256 > /dev/null 2>&1 \
  || stop "PROGRAM HASH MISMATCH: c12x.c has sha256 $(sha256sum c12x.c 2>/dev/null | cut -d' ' -f1), PROGRAM.sha256 says $(cut -d' ' -f1 PROGRAM.sha256 2>/dev/null)"
SRCSHA=$(sha256sum c12x.c | cut -d' ' -f1)
[ -e "$RUN/HALT" ] && stop "RUN HALTED earlier: $(cat "$RUN/HALT"). Do not resubmit; send the results back (see README)"
python3 -I blocks2.py make "$RUN" || stop "block list check failed"
mkdir -p "$RUN"/alive "$RUN"/claims "$RUN"/done "$RUN"/out "$RUN"/failed "$RUN/logs/$JOB" bin
L=$RUN/logs/$JOB
lock=$RUN/PROGRAM.lock
if [ ! -e "$lock" ]; then echo "$SRCSHA" > "$lock.$JOB"; mv -n "$lock.$JOB" "$lock"; rm -f "$lock.$JOB"; fi
[ "$(cat "$lock")" = "$SRCSHA" ] || stop "run/ was started with program sha256 $(cat "$lock"); this package has $SRCSHA: do not mix (use a fresh directory)"
PROG=$PKG/bin/c12x.$JOB
"$CC" -O2 -o "$PROG" c12x.c > "$L/build.log" 2>&1 || { cat "$L/build.log"; stop "build failed ($CC -O2)"; }
BINSHA=$(sha256sum "$PROG" | cut -d' ' -f1)
{
  echo "package version $PKGVER"
  echo "source c12x.c sha256 $SRCSHA (matches PROGRAM.sha256)"
  echo "binary bin/c12x.$JOB sha256 $BINSHA"
  echo "compiler $CC: $("$CC" --version | head -n 1)"
  echo "build: $CC -O2 -o bin/c12x.$JOB c12x.c"
  echo "host $(hostname); $(grep -m1 'model name' /proc/cpuinfo | sed 's/.*: //')"
} | tee "$L/build-info.txt"
"$PROG" selftest > "$L/selftest.txt" 2>&1; rc=$?
st=$(tail -n 1 "$L/selftest.txt")
case $st in "selftest "*": PASSED") stok=1 ;; *) stok=0 ;; esac
if [ "$rc" -ne 0 ] || [ "$stok" -ne 1 ]; then
  cat "$L/selftest.txt"; stop "SELFTEST FAILED on $(hostname) (exit code $rc): nothing computed"
fi
echo "$(now) selftest passed: $(tail -n 1 "$L/selftest.txt")"
( while :; do touch "$RUN/alive/$JOB"; sleep 60; done ) & HB=$!
PIDS=()
finish() {
  kill "$HB" 2>/dev/null; rm -f "$RUN/alive/$JOB"
  echo "$(now) job $JOB: workers finished or stopped; blocks done by this job: $(grep -h ' done: ' "$L"/w.*.log 2>/dev/null | wc -l)"
  python3 -I progress2.py "$RUN"
  if [ -e "$RUN/HALT" ]; then
    echo "################################################################################"
    echo "RUN HALTED: $(cat "$RUN/HALT")"
    echo "Do not resubmit. Send the results back as the README says (run/failed/ is included)."
    echo "################################################################################"
    return 3
  fi
}
trap 'kill "${PIDS[@]}" 2>/dev/null; wait "${PIDS[@]}"; finish; exit 143' TERM INT
for w in $(seq 0 $((NW - 1))); do
  bash "$PKG/worker2.sh" "$RUN" "$PROG" "$JOB" "$w" &
  PIDS+=($!); echo "$! worker=$w job=$JOB host=$(hostname) $(now)" >> "$L/pids"
done
echo "$(now) started $NW workers"
wait "${PIDS[@]}"
finish
