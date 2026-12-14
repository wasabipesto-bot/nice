#!/bin/bash
# One node of the Anvil run:   runjob.sh TIER [NWORKERS]      (TIER = T1 or T2; called by run.sbatch)
#
# 1. writes run/blocks.txt from the rule and checks it against CHECKSUMS (blocks.py; identical for every job);
# 2. builds the program from bridge.c (sha256 checked) into bin/bridge.JOB and checks it on the 15 reference bases
#    below 10^6 against ref/val_ref.txt (byte for byte); stops if anything differs;
# 3. touches run/alive/JOB every minute (heartbeat), starts NWORKERS workers (worker.sh), waits for them;
# 4. at the end (or on SIGTERM at the time limit) stops the heartbeat, removes alive/JOB, prints progress.
# Several jobs may run at once (one per node) on the same run directory; each block is done exactly once.
set -u
cd "$(dirname "$0")" || exit 1
PKG=$(pwd); RUN=$PKG/run
TIER=${1:?usage: runjob.sh T1|T2 [NWORKERS]}; NW=${2:-128}
JOB=${SLURM_JOB_ID:-local$$}
[ -n "${SLURM_ARRAY_JOB_ID:-}" ] && JOB=${SLURM_ARRAY_JOB_ID}_${SLURM_ARRAY_TASK_ID}
CC=${CC:-$(command -v gcc || command -v cc)}
now() { date -u +%FT%TZ; }
PKGVER=2
echo "$(now) package version $PKGVER; job $JOB host $(hostname) tier $TIER workers $NW; $(python3 --version 2>&1); bash $BASH_VERSION"
v=$(python3 -I blocks.py version); w=$(sed -n 's/^PKGVER=//p' worker.sh)
if [ "$v" != "$PKGVER" ] || [ "$w" != "$PKGVER" ]; then echo "MIXED PACKAGE: runjob.sh is version $PKGVER, blocks.py ${v:-?}, worker.sh ${w:-?}: unpack one version into a fresh directory; stop"; exit 1; fi
TIERHI=$(python3 -I blocks.py tier "$TIER") || exit 1
python3 -I blocks.py make "$RUN" || exit 1
mkdir -p "$RUN"/{alive,claims,done,out,failed,logs/$JOB} bin
sha256sum -c --quiet SHA256SUMS || { echo "bridge.c does not match SHA256SUMS: stop"; exit 1; }
BR=$PKG/bin/bridge.$JOB
"$CC" -O2 -Wall -o "$BR" bridge.c 2> "$RUN/logs/$JOB/build.log" || { cat "$RUN/logs/$JOB/build.log"; echo "build failed: stop"; exit 1; }
# self-test on this node: the 15 reference bases below 10^6 (under a second each, in parallel)
st=$RUN/logs/$JOB/selftest; mkdir -p "$st"; ok=1
mapfile -t VB < <(awk '$1 < 1000000' ref/val_bases.txt)
for b in "${VB[@]}"; do
  while [ "$(jobs -rp | wc -l)" -ge "$NW" ]; do wait -n; done
  "$BR" run "$b" "$((b + 1))" > "$st/$b.out" &
done; wait
for b in "${VB[@]}"; do cat "$st/$b.out"; done > "$st/all.out"
python3 -I - "$st/all.out" ref/val_bases.txt ref/val_ref.txt <<'EOF' || ok=0
import sys
got = open(sys.argv[1]).read().split('\n')
bases = [int(x) for x in open(sys.argv[2]).read().split() if int(x) < 1000000]
ref, cur, seg = {}, [], open(sys.argv[3]).read().split('\n')
for l in seg:
    cur.append(l)
    if l.startswith('DONE '): ref[int(l.split()[1])] = cur; cur = []
want = sum((ref[b] for b in bases), []) + ['']
sys.exit(0 if got == want else 1)
EOF
if [ "$ok" -ne 1 ]; then echo "$(now) SELF-TEST FAILED on $(hostname): outputs differ from ref/val_ref.txt; stop"; exit 1; fi
echo "$(now) self-test passed: ${#VB[@]} reference bases byte-identical (build: $("$CC" --version | head -n 1))"
( while :; do touch "$RUN/alive/$JOB"; sleep 60; done ) & HB=$!
PIDS=()
finish() {
  kill "$HB" 2>/dev/null; rm -f "$RUN/alive/$JOB"
  echo "$(now) job $JOB: workers finished or stopped"
  python3 -I progress.py "$RUN" "$TIER"
}
trap 'kill "${PIDS[@]}" 2>/dev/null; wait; finish; exit 143' TERM INT
for w in $(seq 0 $((NW - 1))); do
  bash "$PKG/worker.sh" "$RUN" "$BR" "$TIERHI" "$JOB" "$w" &
  PIDS+=($!); echo "$! worker=$w job=$JOB host=$(hostname) $(now)" >> "$RUN/logs/$JOB/pids"
done
echo "$(now) started $NW workers"
wait "${PIDS[@]}"
finish
