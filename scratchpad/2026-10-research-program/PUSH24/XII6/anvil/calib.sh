#!/bin/bash
# Calibration of the Anvil run:   calib.sh [NPROC [REPS]]      (called by calib.sbatch with NPROC = 128)
#
# 1. builds bridge.c (sha256 reported) into calib/bridge;
# 2. correctness: runs the 21 reference bases of ref/val_bases.txt (12 + 6 of XII6/runprime, 3 composite bases with
#    E/P/W lines from the 10^6 run) and compares the output byte for byte with ref/val_ref.txt; checks the limit:
#    "run 16000000 16000001" must work, "run 16000001 16000002" must be refused (exit 2);
# 3. peak memory and CPU time of one process at b = 8,000,000 and 16,000,000 ("bridge time");
# 4. cost under a full node: NPROC concurrent processes, each running REPS bases in each of 8 strata of
#    (10^6, 1.6*10^7] (4 equal-width strata in T1, 4 above), wall time per base;
# 5. prints the estimated units (core-hours) for T1 and T2, the recommended nodes and time limit, and the expected
#    output size, into calib-JOB.txt (one small text file to paste back).
set -u
cd "$(dirname "$0")" || exit 1
NPROC=${1:-128}; REPS=${2:-4}
JOB=${SLURM_JOB_ID:-local$$}
CC=${CC:-$(command -v gcc || command -v cc)}
C=calib/$JOB; mkdir -p "$C/val" "$C/s" "$C/t"
REP=calib-$JOB.txt
say() { echo "$*" | tee -a "$REP"; }
: > "$REP"
say "== C12 Anvil calibration, package version 2, job $JOB, $(date -u +%FT%TZ)"
say "host $(hostname); $(grep -m1 'model name' /proc/cpuinfo | sed 's/.*: //'); nproc $(nproc); $(free -g | awk '/^Mem/{print "mem " $2 " GB"}')"
say "compiler: $CC: $("$CC" --version | head -n 1); $(python3 --version 2>&1); bash $BASH_VERSION"
say "loaded modules: ${LOADEDMODULES:-none}"
if sha256sum -c --quiet SHA256SUMS; then say "bridge.c sha256 matches SHA256SUMS"; else say "WARNING: bridge.c sha256 differs from SHA256SUMS"; fi
BR=$C/bridge
"$CC" -O2 -Wall -o "$BR" bridge.c 2> "$C/build.log" || { say "BUILD FAILED"; cat "$C/build.log" | tee -a "$REP"; exit 1; }
say "build: $CC -O2 -Wall OK; binary sha256 $(sha256sum "$BR" | cut -c1-16) (informational)"

# ---- 2 + 3: validation, limit and memory, in parallel
T0=$(date +%s)
par() { while [ "$(jobs -rp | wc -l)" -ge "$NPROC" ]; do wait -n; done; }   # at most NPROC at once
mapfile -t VB < ref/val_bases.txt
"$BR" time 16000000 > "$C/val/time16.out" 2> "$C/val/time16.err" &
par; "$BR" time 8000000 > "$C/val/time8.out" 2> "$C/val/time8.err" &
par; "$BR" run 16000000 16000001 > "$C/val/lim_ok.out" 2>&1 &
for b in "${VB[@]}"; do par; "$BR" run "$b" "$((b + 1))" > "$C/val/$b.out" 2>&1 & done
wait
"$BR" run 16000001 16000002 > "$C/val/lim_no.out" 2>&1; rcno=$?
for b in "${VB[@]}"; do cat "$C/val/$b.out"; done > "$C/val/all.out"
if cmp -s "$C/val/all.out" ref/val_ref.txt; then
  say "VALIDATION PASSED: ${#VB[@]} reference bases, output byte-identical to ref/val_ref.txt"
else
  say "VALIDATION FAILED: output differs from ref/val_ref.txt (first differences below); DO NOT RUN"
  diff "$C/val/all.out" ref/val_ref.txt | head -n 20 | tee -a "$REP"
fi
lo=$(tail -n 1 "$C/val/lim_ok.out")
if [ "$lo" = "DONE 16000000 16000001" ] && grep -q '^S 16000000 .* bad=0 ' "$C/val/lim_ok.out" && [ "$rcno" -eq 2 ]; then
  say "LIMIT OK: b = 16,000,000 runs (bad=0); 16,000,001 refused (exit 2: $(head -c 60 "$C/val/lim_no.out"))"
else
  say "LIMIT CHECK FAILED: last line '$lo', refusal exit $rcno"
fi
for x in 8 16; do
  say "b = ${x},000,000 alone: $(grep -o 'VmHWM:.*' "$C/val/time$x.err" | tr -s ' \t' ' ') peak; $(grep -o 'cpu=[0-9.]* s' "$C/val/time$x.err") CPU"
done
say "(validation and memory phase: $(( $(date +%s) - T0 )) s)"

# ---- 4: cost under a full node
python3 -I - "$NPROC" "$REPS" "$C/s" <<'EOF'
import sys, random
n, reps, d = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
edges = [1000000, 2750000, 4500000, 6250000, 8000000, 10000000, 12000000, 14000000, 16000000]
rnd = random.Random(20261214)
for p in range(n):
    L = []
    for r in range(reps):
        for j in range(8):
            s = (p + j + r) % 8                      # rotate: at any moment the processes are spread over the range
            while True:
                b = rnd.randint(edges[s] + 1, edges[s + 1])
                if b % 5 != 1: break
            L.append((s, b))
    open('%s/%d.txt' % (d, p), 'w').write(''.join('%d %d\n' % x for x in L))
EOF
T1=$(date +%s)
for p in $(seq 0 $((NPROC - 1))); do
  ( while read -r s b; do
      a=$(date +%s%N); "$BR" run "$b" "$((b + 1))" > "$C/t/$p.$b.out" 2>&1; rc=$?; z=$(date +%s%N)
      echo "$s $b $(( (z - a) / 1000 )) $rc"
    done < "$C/s/$p.txt" > "$C/t/$p.times" ) &
done
wait
say "(full-node phase: $NPROC processes x $((8 * REPS)) bases, $(( $(date +%s) - T1 )) s wall)"

# ---- 5: estimate
python3 -I - "$C" "$NPROC" <<'EOF' | tee -a "$REP"
import sys, glob, gzip, math, os
C, nproc = sys.argv[1], int(sys.argv[2])
edges = [1000000, 2750000, 4500000, 6250000, 8000000, 10000000, 12000000, 14000000, 16000000]
def cnt1(n): return (n + 4) // 5
def sum1(n): c = cnt1(n); return c * (2 + 5 * (c - 1)) // 2
def sb(lo, hi): return (hi * (hi + 1) // 2 - lo * (lo + 1) // 2) - (sum1(hi) - sum1(lo))
def nb(lo, hi): return (hi - lo) - (cnt1(hi) - cnt1(lo))
k = [[] for _ in range(8)]; bad = 0; raw = 0; nbases = 0; pass2 = 0; epw = 0; nice = 0; outs = []
for f in glob.glob(C + '/t/*.times'):
    for l in open(f):
        s, b, us, rc = map(int, l.split())
        o = open('%s/t/%s.%d.out' % (C, os.path.basename(f).split('.')[0], b)).read()
        ok = rc == 0 and o.endswith('DONE %d %d\n' % (b, b + 1)) and ' bad=0 ' in o
        if not ok: bad += 1; continue
        k[s].append(us * 1e-6 / b); raw += len(o) - len('DONE %d %d\n' % (b, b + 1)); nbases += 1
        pass2 += ' cut2=0,0 ' not in o; epw += sum(1 for x in o.split('\n') if x[:2] in ('E ', 'P ', 'W '))
        nice += o.count(' NICE\n'); outs.append(o)
gz = len(gzip.compress(''.join(outs).encode(), 6))
print('samples %d (bad or failed: %d); pass-2 bases %.1f %%; E/P/W lines per base %.3f; NICE words %d' % (
    nbases, bad, 100.0 * pass2 / max(nbases, 1), epw / max(nbases, 1), nice))
print('wall seconds per unit of b per process, with %d processes running (mean, s.e.), by stratum:' % nproc)
units = {'T1': 0.0, 'T2': 0.0}; var = {'T1': 0.0, 'T2': 0.0}
for s in range(8):
    v = k[s]; mu = sum(v) / len(v); se = math.sqrt(sum((x - mu) ** 2 for x in v) / (len(v) - 1) / len(v)) if len(v) > 1 else mu
    S = sb(edges[s], edges[s + 1])
    print('  (%8d, %8d]  n=%4d  k=%.3e  s.e. %.1f %%' % (edges[s], edges[s + 1], len(v), mu, 100 * se / mu))
    for t in ('T1', 'T2'):
        if t == 'T2' or s < 4:
            units[t] += mu * S / 3600; var[t] += (se * S / 3600) ** 2
bpb = raw / max(nbases, 1); gzb = gz / max(nbases, 1)
for t, nbt in (('T1', nb(1000000, 8000000)), ('T2', nb(1000000, 16000000))):
    u = units[t]; nh = u / 128
    N = max(1, math.ceil(nh / 10)); wall = nh / N; lim = math.ceil(wall * 1.2 + 0.5)
    print('ESTIMATE %s: %d bases, %.0f units (core-hours) +- %.1f %% sampling error; %.1f node-hours' % (
        t, nbt, u, 100 * math.sqrt(var[t]) / u, nh))
    print('  recommended: %d node%s, about %.1f h each: sbatch --array=1-%d --time=%d:00:00 run.sbatch %s' % (
        N, 's' if N > 1 else '', wall, N, lim, t))
    print('  output: about %.0f MB raw; gzipped at most %.0f MB (%.0f / %.0f bytes per base in the scattered samples; '
          'contiguous blocks compress about 2x better)' % (bpb * nbt / 1e6, gzb * nbt / 1e6, bpb, gzb))
EOF
say "== end of calibration $(date -u +%FT%TZ); send this file (calib-$JOB.txt) back"
