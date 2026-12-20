#!/bin/bash
# Calibration of the second C12 run:   calib2.sh [NPROC [REPS]]      (called by calib2.sbatch with 128 2)
#
# 1. checks c12x.c against PROGRAM.sha256, builds it with gcc -O2, reports both sha256 and the compiler;
# 2. validation (prints VALIDATION PASSED only if all of these pass):
#    a. "c12x selftest": 19 reference bases built into the program, PASSED;
#    b. 8 bases against the first run's lines (ref2/run1_ref.txt) with compare12.py: low ends identical, nice = 0;
#    c. limits: "run 16000000 16000000" works (exit 0, DONE line, nice = 0; peak memory reported),
#       "run 16000001 16000001" and "run 100 100" are refused (exit 2);
#    d. the run path's tools on this node: blocks2.py make (block list against CHECKSUMS2), worker2.sh on two
#       one-base blocks, progress2.py;
# 3. cost: NPROC processes at once, each timing REPS bases in each of 32 cells (8 equal strata of 1,000,001 ..
#    16,000,000 times the 4 classes b % 5 = 0, 2, 3, 4), wall time per base; a sample over 300 s is stopped and
#    counted as failed (then no submit line);
# 4. prints the estimated core-hours for the whole run (random sample + a separate term for the rare word checks,
#    from the time of one check and the first run's words), whether that is within the limit below, and the exact
#    sbatch line to submit (time limit long enough for the longest single word check); all into calib2-JOB.txt.
set -u
cd "$(dirname "$0")" || exit 1
PKGVER=1
LIMIT_UNITS=${C12X2_LIMIT:-10000}   # the stated limit: do not submit the run if the estimate is above it
NPROC=${1:-128}; REPS=${2:-2}
JOB=${SLURM_JOB_ID:-local$$}
C=calib2/$JOB; rm -rf "$C"; mkdir -p "$C/val" "$C/s" "$C/t"
REP=calib2-$JOB.txt
say() { echo "$*" | tee -a "$REP"; }
: > "$REP"
say "== c12x run 2 calibration, package version $PKGVER, job $JOB, $(date -u +%FT%TZ)"
say "host $(hostname); $(grep -m1 'model name' /proc/cpuinfo | sed 's/.*: //'); nproc $(nproc); $(free -g | awk '/^Mem/{print "mem " $2 " GB"}')"
say "$(python3 --version 2>&1); bash $BASH_VERSION; loaded modules: ${LOADEDMODULES:-none}"
CC=${CC:-$(command -v gcc 2>/dev/null)}
if [ -z "$CC" ] || ! command -v "$CC" > /dev/null 2>&1; then
  say "NO C COMPILER: gcc not found (try 'module load gcc'); VALIDATION FAILED; DO NOT RUN"; exit 1
fi
SRCSHA=$(sha256sum c12x.c | cut -d' ' -f1)
if ! sha256sum -c --quiet PROGRAM.sha256 > /dev/null 2>&1; then
  say "PROGRAM HASH MISMATCH: c12x.c has sha256 $SRCSHA, PROGRAM.sha256 says $(cut -d' ' -f1 PROGRAM.sha256); VALIDATION FAILED; DO NOT RUN"; exit 1
fi
PROG=$C/c12x
if ! "$CC" -O2 -o "$PROG" c12x.c > "$C/build.log" 2>&1; then
  say "BUILD FAILED ($CC -O2); VALIDATION FAILED; DO NOT RUN"; cat "$C/build.log" | tee -a "$REP"; exit 1
fi
say "source c12x.c sha256 $SRCSHA (matches PROGRAM.sha256)"
say "binary sha256 $(sha256sum "$PROG" | cut -d' ' -f1); compiler $CC: $("$CC" --version | head -n 1); build $CC -O2"

# ---- 2. validation (in parallel, at most NPROC processes)
T0=$(date +%s)
par() { while [ "$(jobs -rp | wc -l)" -ge "$NPROC" ]; do wait -n; done; }
memrun() {   # memrun OUT ARGS...: run the program, print "rc maxrss_kB" (Python 3.6: resource, subprocess.call)
  python3 -I -c '
import resource, subprocess, sys
with open(sys.argv[1], "w") as f:
    rc = subprocess.call(sys.argv[2:], stdout=f, stderr=subprocess.STDOUT)
print(rc, resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)' "$@"
}
mapfile -t RB < <(awk '$1 == "S" {print $2}' ref2/run1_ref.txt)
( "$PROG" selftest > "$C/val/selftest.txt" 2>&1; echo $? > "$C/val/selftest.rc" ) &
par; memrun "$C/val/lim16.out" "$PROG" run 16000000 16000000 > "$C/val/lim16.mem" &
for b in "${RB[@]}"; do par; ( "$PROG" run "$b" "$b" > "$C/val/r$b.out" 2>&1; echo $? > "$C/val/r$b.rc" ) & done
par; ( t0=$(date +%s%N); "$PROG" run 100665 100665 > "$C/val/ex.out" 2>&1; rc=$?; t1=$(date +%s%N)
       echo "$rc $(( (t1 - t0) / 1000 ))" > "$C/val/ex.t" ) &          # one exact word check (L = 20133), timed
"$PROG" run 16000001 16000001 > "$C/val/no1.out" 2>&1; rcno1=$?
"$PROG" run 100 100 > "$C/val/no2.out" 2>&1; rcno2=$?
wait
# d. the run path's tools on this node, on a private run directory
D=$C/runpath; mkdir -p "$D"
python3 -I blocks2.py make "$D/full" > "$C/val/blocks.txt" 2>&1; rcblk=$?
mkdir -p "$D/mini"/{alive,claims,done,out,failed,logs/cal}
printf '0 1000002 1000002 1 1000002\n1 1000003 1000003 1 1000003\n' > "$D/mini/blocks2.txt"
touch "$D/mini/alive/cal"
bash worker2.sh "$D/mini" "$(pwd)/$PROG" cal 0 > "$C/val/worker.txt" 2>&1; rcw=$?
python3 -I progress2.py "$D/mini" > "$C/val/progress.txt" 2>&1; rcp=$?
ok=1
st=$(tail -n 1 "$C/val/selftest.txt")
if [ "$(cat "$C/val/selftest.rc")" = 0 ] && [ "$st" = "selftest 19 bases: PASSED" ]; then say "a. selftest: $st"
else say "a. SELFTEST FAILED (exit code $(cat "$C/val/selftest.rc")):"; grep -v ' ok$' "$C/val/selftest.txt" | head -n 25 | tee -a "$REP"; ok=0; fi
rcr=0; for b in "${RB[@]}"; do [ "$(cat "$C/val/r$b.rc")" = 0 ] || rcr=1; cat "$C/val/r$b.out"; done > "$C/val/ref_run2.txt"
python3 -I compare12.py --files ref2/run1_ref.txt "$C/val/ref_run2.txt" > "$C/val/compare.txt" 2>&1; rcc=$?
if [ "$rcr" = 0 ] && [ "$rcc" = 0 ]; then say "b. against the first run at ${#RB[@]} bases: $(tail -n 1 "$C/val/compare.txt")"
else say "b. AGAINST THE FIRST RUN: FAILED (program exit codes ok: $([ "$rcr" = 0 ] && echo yes || echo no))"; tail -n 20 "$C/val/compare.txt" | tee -a "$REP"; ok=0; fi
read -r rc16 mem16 < "$C/val/lim16.mem"
if [ "$rc16" = 0 ] && [ "$(tail -n 1 "$C/val/lim16.out")" = "DONE 16000000 16000000" ] && grep -q '^S 16000000 .* nice=0 ' "$C/val/lim16.out" \
   && [ "$rcno1" = 2 ] && [ "$rcno2" = 2 ]; then
  say "c. limits: b = 16,000,000 runs (nice=0, peak memory $((mem16 / 1024)) MB); 16,000,001 and 100 refused (exit 2)"
else say "c. LIMIT CHECK FAILED: 16000000 exit $rc16 last line '$(tail -n 1 "$C/val/lim16.out")'; refusals exit $rcno1, $rcno2"; ok=0; fi
if [ "$rcblk" = 0 ] && [ "$rcw" = 0 ] && [ -e "$D/mini/done/00000.gz" ] && [ -e "$D/mini/done/00001.gz" ] && [ "$rcp" = 0 ] \
   && [ "$(tail -n 1 "$D/mini/progress2.txt")" = "all done" ]; then
  say "d. run path: $(head -n 1 "$C/val/blocks.txt" | cut -c1-130); worker2.sh and progress2.py OK"
else say "d. RUN PATH FAILED: blocks2.py exit $rcblk, worker2.sh exit $rcw, progress2.py exit $rcp"; cat "$C/val/blocks.txt" "$C/val/worker.txt" "$C/val/progress.txt" | head -n 20 | tee -a "$REP"; ok=0; fi
if [ "$ok" = 1 ]; then say "VALIDATION PASSED"; else say "VALIDATION FAILED: DO NOT RUN; send this file back"; fi
say "(validation phase: $(( $(date +%s) - T0 )) s)"

# ---- 3. cost under a full node
python3 -I - "$NPROC" "$REPS" "$C/s" <<'EOF'
import sys, random
n, reps, d = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
lo, hi = 1000001, 16000000
edges = [lo - 1 + (hi - lo + 1) * j // 8 for j in range(9)]       # strata (edges[j], edges[j+1]]
rnd = random.Random(20261220)
for p in range(n):
    cells = [(s, r) for s in range(8) for r in (0, 2, 3, 4)]
    rows = []
    for rep in range(reps):
        k = (p * 5 + rep * 11) % len(cells)                     # rotate, so the processes are spread over the range
        for s, r in cells[k:] + cells[:k]:
            while True:
                b = rnd.randint(edges[s] + 1, edges[s + 1])
                if b % 5 == r:
                    break
            rows.append('%d %d %d\n' % (s, r, b))
    with open('%s/%d.txt' % (d, p), 'w') as f:
        f.write(''.join(rows))
EOF
T1=$(date +%s)
for p in $(seq 0 $((NPROC - 1))); do
  ( while read -r s r b; do
      t0=$(date +%s%N); timeout 300 "$PROG" run "$b" "$b" > "$C/t/$p.$b.out" 2>&1; rc=$?; t1=$(date +%s%N)
      echo "$s $r $b $(( (t1 - t0) / 1000 )) $rc"
    done < "$C/s/$p.txt" > "$C/t/$p.times" ) &
done
wait
say "(timing phase: $NPROC processes x $((32 * REPS)) bases, $(( $(date +%s) - T1 )) s wall)"

# ---- 4. estimate
# The word check (c12x "exact": n^2 and n^3 by schoolbook multiplication, 3 L^2 digit steps per word) is run only for
# words through the digit-sum congruence, too rare for the random sample.  Its cost is estimated separately from
# the time of one check at b = 100,665 and the first run's words through the congruence (sum of L^2 by b % 5,
# from ~/research/xii6anvil/results: 3,827 words at b % 5 = 0, 3,621 at 3, 34 at 2, 40 at 4).  c12x checks at least
# every first-run word at b % 5 = 0 (lower bound); the upper bound assumes all of them.
python3 -I - "$C" "$NPROC" "$LIMIT_UNITS" "$ok" <<'EOF' 2>&1 | tee -a "$REP"
import sys, os, glob, gzip, math
C, nproc, limit, valok = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4] == '1'
SUML2 = {0: 1.3604e16, 2: 1.0865e14, 3: 1.2556e16, 4: 1.7603e14}     # first run: sum of L^2 over its W words
lo, hi, NBLK = 1000001, 16000000, 21000
edges = [lo - 1 + (hi - lo + 1) * j // 8 for j in range(9)]
def w(b): return 2 * b if b % 5 == 0 else b
def cell_weight(a, z, r):        # sum of w(b) over a < b <= z with b % 5 == r (arithmetic progression)
    f = a + 1 + (r - (a + 1)) % 5
    if f > z: return 0, 0
    n = (z - f) // 5 + 1
    s = n * (2 * f + 5 * (n - 1)) // 2
    return n, (2 * s if r == 0 else s)
k = {}; fails = []; raw = 0; outs = []; nb = 0
for fn in glob.glob(os.path.join(C, 't', '*.times')):
    p = os.path.basename(fn).split('.')[0]
    for line in open(fn):
        s, r, b, us, rc = map(int, line.split())
        o = open(os.path.join(C, 't', '%s.%d.out' % (p, b))).read()
        if rc != 0 or not o.endswith('DONE %d %d\n' % (b, b)) or ' nice=0 ' not in o:
            fails.append('%d (exit %d%s)' % (b, rc, ': over 300 s' if rc == 124 else '')); continue
        k.setdefault((s, r), []).append(us * 1e-6 / w(b))
        raw += len(o) - len('DONE %d %d\n' % (b, b)); nb += 1; outs.append(o)
gz = len(gzip.compress(''.join(outs).encode('ascii'), 6))
print('timing samples %d; failed samples %d%s' % (nb, len(fails), (': ' + ' '.join(fails[:10])) if fails else ''))
print('wall seconds per unit of weight (w = b, or 2b if b %% 5 == 0) per process, %d processes at once:' % nproc)
units = 0.0; var = 0.0; nbases = 0; W = 0
for s in range(8):
    row = []
    for r in (0, 2, 3, 4):
        v = k.get((s, r), [])
        n, ws = cell_weight(edges[s], edges[s + 1], r); nbases += n; W += ws
        if not v:
            print('  NO SAMPLE in stratum %d class %d' % (s, r)); fails.append('cell'); continue
        mu = sum(v) / len(v)
        se = math.sqrt(sum((x - mu) ** 2 for x in v) / (len(v) - 1) / len(v)) if len(v) > 1 else mu
        units += mu * ws / 3600.0; var += (se * ws / 3600.0) ** 2
        row.append('b%%5=%d %.3e' % (r, mu))
    print('  (%8d, %8d]  %s' % (edges[s], edges[s + 1], '  '.join(row)))
units *= 1.03                                   # job starts (build + selftest), last-block tails, resubmissions
se_pc = 100.0 * math.sqrt(var) * 1.03 / units if units else 0.0
ex = open(os.path.join(C, 'val', 'ex.t')).read().split()
exo = open(os.path.join(C, 'val', 'ex.out')).read()
if ex[0] != '0' or '\nW 100665 ' not in '\n' + exo:
    fails.append('word-check timing'); kex = 0.0
else:
    kex = int(ex[1]) * 1e-6 / (3.0 * 20133 ** 2)            # seconds per digit step of the word check
ex_lo = 3 * SUML2[0] * kex / 3600; ex_hi = 3 * sum(SUML2.values()) * kex / 3600
tmax = 3 * 3200000.0 ** 2 * kex / 3600                    # one word check at b = 16,000,000 (L = 3,200,000), hours
print('word check: %.2f s at b = 100,665 (L = 20133): %.3e s per digit step; one word at b = 16,000,000 takes %.1f h'
      % (kex * 3 * 20133 ** 2, kex, tmax))
print('sieve part %.0f units; word checks %.0f units (first-run words at b %% 5 = 0) to %.0f (all first-run words)'
      % (units, ex_lo, ex_hi))
total = units + ex_lo; total_hi = units + ex_hi
nh = total / 128.0
N = max(1, int(math.ceil(nh / 10.0))); wall = nh / N; tl = int(math.ceil(max(wall * 1.25 + 0.5, tmax * 1.25 + 1)))
if tl > 96:
    N = int(math.ceil(nh / 70.0)); wall = nh / N; tl = int(math.ceil(max(wall * 1.25 + 0.5, tmax * 1.25 + 1)))
if tmax * 1.25 + 1 > 96:
    fails.append('one base takes longer than a 96 h job')
print('bases %d (expected 12000000); total weight %.4e' % (nbases, W))
print('ESTIMATE: %.0f units (core-hours), up to %.0f; sieve part +- %.1f %% sampling error; %.1f node-hours; one block '
      'about %.0f core-minutes without word checks' % (total, total_hi, se_pc, nh, units * 60.0 / NBLK))
units = total
print('output: about %.0f MB raw, %.0f MB gzipped (%.0f / %.0f bytes per base in the samples)'
      % (raw / max(nb, 1) * 12e6 / 1e6, gz / max(nb, 1) * 12e6 / 1e6, raw / max(nb, 1), gz / max(nb, 1)))
if units <= limit:
    print('COST WITHIN THE LIMIT: %.0f <= %d units' % (units, limit))
else:
    print('COST ABOVE THE LIMIT: %.0f > %d units: do not submit; send this file back' % (units, limit))
if valok and not fails and units <= limit:
    print('submit (%d node%s, about %.1f h each):' % (N, 's' if N > 1 else '', wall))
    print('    sbatch --array=1-%d --time=%d:00:00 run2.sbatch' % (N, tl))
else:
    print('DO NOT SUBMIT: %s' % ('validation failed' if not valok else ('; '.join(sorted(set(fails)))[:300]) if fails
                                 else 'cost above the limit'))
EOF
grep -q -E '^    sbatch --array=|^DO NOT SUBMIT' "$REP" || say "ESTIMATE FAILED (see the lines above); DO NOT SUBMIT"
say "== end of calibration $(date -u +%FT%TZ); send calib2-$JOB.txt back"
