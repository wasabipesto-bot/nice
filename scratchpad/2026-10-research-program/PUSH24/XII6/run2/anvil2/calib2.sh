#!/bin/bash
# Calibration of the second C12 run:   calib2.sh [NPROC [REPS [NW]]]      (called by calib2.sbatch with 128 2 64)
#
# 1. checks c12x.c against PROGRAM.sha256, builds it with gcc -O2, reports both sha256 and the compiler;
# 2. validation (prints VALIDATION PASSED only if all of these pass):
#    a. "c12x selftest" (the program's own reference checks): last line ends with ": PASSED";
#    b. 12 bases against the first run's lines (ref2/run1_ref.txt; 4 of them with words through the congruence)
#       with compare12.py: low ends identical, words consistent, nice = 0;
#    c. limits: "run 16000000 16000000" works (exit 0, DONE line, nice = 0; peak memory reported),
#       "run 16000001 16000001" and "run 100 100" are refused (exit 2);
#    d. the run path's tools on this node: blocks2.py make (block list against CHECKSUMS2), worker2.sh on two
#       one-base blocks, progress2.py;
# 3. cost: NPROC processes at once, each timing REPS bases in each of 32 cells (8 equal strata of 1,000,001 ..
#    16,000,000 times the 4 classes b % 5 = 0, 2, 3, 4), and, spread over the processes, the first NW bases of
#    ref2/wbases.txt (bases where the first run had a word through the congruence; the first 4 are the largest
#    with b % 5 = 0): wall time and peak resident memory of every base; a base over 300 s is stopped and counted
#    as failed;
# 4. prints the estimated core-hours (random sample, plus the measured extra cost of the 6,265 word-bearing bases,
#    too rare for the random sample), the peak memory seen and what a node of 128 workers needs, whether all is
#    within the limits, and the exact sbatch line to submit; all into calib2-JOB.txt.  No submit line if the
#    validation failed, a sample failed, the estimate is above the limit or the memory does not fit the node.
set -u
cd "$(dirname "$0")" || exit 1
unset C12X_TESTPRED C12X_CHKSTEP C12X_TIME C12_WORDS
PKGVER=2
LIMIT_UNITS=${C12X2_LIMIT:-10000}   # the stated limit: do not submit the run if the estimate is above it
WORKERS=${C12X2_WORKERS:-128}       # workers per node in the run (run2.sbatch: 128); for the memory check
NPROC=${1:-128}; REPS=${2:-2}; NW=${3:-64}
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
for b in "${RB[@]}"; do par; memrun "$C/val/r$b.out" "$PROG" run "$b" "$b" > "$C/val/r$b.mem" & done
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
case $st in "selftest "*": PASSED") stok=1 ;; *) stok=0 ;; esac
if [ "$(cat "$C/val/selftest.rc")" = 0 ] && [ "$stok" = 1 ]; then say "a. selftest: $st"
else say "a. SELFTEST FAILED (exit code $(cat "$C/val/selftest.rc")):"; grep -v ' ok$' "$C/val/selftest.txt" | head -n 25 | tee -a "$REP"; ok=0; fi
rcr=0; : > "$C/val/rss.txt"
for b in "${RB[@]}"; do
  read -r x y < "$C/val/r$b.mem"; [ "$x" = 0 ] || rcr=1; echo "$y" >> "$C/val/rss.txt"; cat "$C/val/r$b.out"
done > "$C/val/ref_run2.txt"
python3 -I compare12.py --files ref2/run1_ref.txt "$C/val/ref_run2.txt" > "$C/val/compare.txt" 2>&1; rcc=$?
if [ "$rcr" = 0 ] && [ "$rcc" = 0 ]; then
  say "b. against the first run at ${#RB[@]} bases: $(tail -n 1 "$C/val/compare.txt")"
  say "   $(grep '^words through' "$C/val/compare.txt")"
else say "b. AGAINST THE FIRST RUN: FAILED (program exit codes ok: $([ "$rcr" = 0 ] && echo yes || echo no))"; grep -v '^diagnostic' "$C/val/compare.txt" | tail -n 20 | tee -a "$REP"; ok=0; fi
read -r rc16 mem16 < "$C/val/lim16.mem"; echo "$mem16" >> "$C/val/rss.txt"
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

# ---- 3. cost under a full node: per process a list "kind stratum class b" (kind W: a word-bearing base, T: random)
python3 -I - "$NPROC" "$REPS" "$NW" "$C/s" <<'PYEOF'
import sys, random
n, reps, nw, d = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
lo, hi = 1000001, 16000000
edges = [lo - 1 + (hi - lo + 1) * j // 8 for j in range(9)]       # strata (edges[j], edges[j+1]]
wb = [int(l) for l in open('ref2/wbases.txt') if l.strip() and not l.startswith('#')][:nw]
rnd = random.Random(20261220)
for p in range(n):
    cells = [(s, r) for s in range(8) for r in (0, 2, 3, 4)]
    rows = ['W -1 %d %d\n' % (b % 5, b) for b in wb[p::n]]       # word-bearing bases first, while every process is busy
    for rep in range(reps):
        k = (p * 5 + rep * 11) % len(cells)                     # rotate, so the processes are spread over the range
        for s, r in cells[k:] + cells[:k]:
            while True:
                b = rnd.randint(edges[s] + 1, edges[s + 1])
                if b % 5 == r:
                    break
            rows.append('T %d %d %d\n' % (s, r, b))
    with open('%s/%d.txt' % (d, p), 'w') as f:
        f.write(''.join(rows))
PYEOF
cat > "$C/runner.py" <<'PYEOF'
# runner.py PROG LIST OUTDIR: run each base of LIST alone, at most 300 s; print "kind s r b microseconds rc maxrss_kB"
import os, sys, time, signal, subprocess
prog, lst, outd = sys.argv[1], sys.argv[2], sys.argv[3]
tag = os.path.basename(lst).split('.')[0]
for line in open(lst):
    kind, s, r, b = line.split()
    with open(os.path.join(outd, '%s.%s.out' % (tag, b)), 'w') as f:
        t0 = time.time(); killed = False
        p = subprocess.Popen([prog, 'run', b, b], stdout=f, stderr=subprocess.STDOUT)
        while True:
            pid, st, ru = os.wait4(p.pid, os.WNOHANG)
            if pid:
                break
            if not killed and time.time() - t0 > 300:
                os.kill(p.pid, signal.SIGKILL); killed = True
            time.sleep(0.005)
        us = int((time.time() - t0) * 1e6)
        rc = 124 if killed else (os.WEXITSTATUS(st) if os.WIFEXITED(st) else 128 + os.WTERMSIG(st))
    print('%s %s %s %s %d %d %d' % (kind, s, r, b, us, rc, ru.ru_maxrss))
    sys.stdout.flush()
PYEOF
T1=$(date +%s)
for p in $(seq 0 $((NPROC - 1))); do
  python3 -I "$C/runner.py" "$PROG" "$C/s/$p.txt" "$C/t" > "$C/t/$p.times" 2> "$C/t/$p.err" &
done
wait
nwt=$(cat "$C"/s/*.txt | grep -c '^W ')
say "(timing phase: $NPROC processes x $((32 * REPS)) random bases + $nwt word-bearing bases, $(( $(date +%s) - T1 )) s wall)"

# ---- 4. estimate
python3 -I - "$C" "$NPROC" "$LIMIT_UNITS" "$ok" "$WORKERS" <<'PYEOF' 2>&1 | tee -a "$REP"
import sys, os, glob, gzip, math
C, nproc, limit, valok, WORKERS = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4] == '1', int(sys.argv[5])
lo, hi, NBLK = 1000001, 16000000, 21000
edges = [lo - 1 + (hi - lo + 1) * j // 8 for j in range(9)]
WGROUP = {}                                     # first run's word-bearing bases: group -> (count, sum of weights)
for l in open('ref2/wbases.txt'):
    p = l.split()
    if l.startswith('# group'):
        WGROUP[p[2]] = (int(p[4]), int(p[6]))
def w(b): return 2 * b if b % 5 == 0 else b
def cell_weight(a, z, r):        # sum of w(b) over a < b <= z with b % 5 == r (arithmetic progression)
    f = a + 1 + (r - (a + 1)) % 5
    if f > z: return 0, 0
    n = (z - f) // 5 + 1
    s = n * (2 * f + 5 * (n - 1)) // 2
    return n, (2 * s if r == 0 else s)
k = {}; kw = {'0': [], 'other': []}; kt = {'0': [], 'other': []}; fails = []; raw = 0; outs = []; nb = 0
rss = [int(x) for x in open(os.path.join(C, 'val', 'rss.txt')).read().split() if x.isdigit()]
slow = (0, 0); wslow = (0, 0); wlines = 0; wrss = 0
for fn in glob.glob(os.path.join(C, 't', '*.times')):
    p = os.path.basename(fn).split('.')[0]
    for line in open(fn):
        kind, s, r, b, us, rc, kb = line.split()
        s, r, b, us, rc, kb = int(s), int(r), int(b), int(us), int(rc), int(kb)
        o = open(os.path.join(C, 't', '%s.%d.out' % (p, b))).read()
        if rc != 0 or not o.endswith('DONE %d %d\n' % (b, b)) or ' nice=0 ' not in o:
            fails.append('%d (exit %d%s)' % (b, rc, ': over 300 s' if rc == 124 else '')); continue
        rss.append(kb); g = '0' if b % 5 == 0 else 'other'
        slow = max(slow, (us, b))
        if kind == 'W':
            kw[g].append(us * 1e-6 / w(b)); wslow = max(wslow, (us, b)); wrss = max(wrss, kb)
            wlines += sum(1 for x in o.split('\n') if x.startswith('W '))
            continue
        kt[g].append(us * 1e-6 / w(b))
        k.setdefault((s, r), []).append(us * 1e-6 / w(b))
        raw += len(o) - len('DONE %d %d\n' % (b, b)); nb += 1; outs.append(o)
gz = len(gzip.compress(''.join(outs).encode('ascii'), 6))
print('random samples %d, word-bearing samples %d (with %d W lines); failed samples %d%s' % (
    nb, len(kw['0']) + len(kw['other']), wlines, len(fails), (': ' + ' '.join(fails[:10])) if fails else ''))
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
se_pc = 100.0 * math.sqrt(var) / units if units else 0.0
extra = 0.0
for g in ('0', 'other'):
    cnt, wsum = WGROUP[g]
    if kw[g] and kt[g]:
        mw = sum(kw[g]) / len(kw[g]); mt = sum(kt[g]) / len(kt[g])
        extra += max(0.0, mw - mt) * wsum / 3600.0
        print('word-bearing bases, %s: %d timed, %.3e s per unit weight against %.3e for random bases (%.2fx); '
              'the first run has %d such bases' % ('b % 5 = 0' if g == '0' else 'b % 5 != 0', len(kw[g]), mw, mt, mw / mt, cnt))
    elif cnt:
        print('word-bearing bases, %s: none timed (counted at the random-base rate)' % g)
print('slowest base: %d in %.1f s; slowest word-bearing base: %d in %.1f s' % (slow[1], slow[0] / 1e6, wslow[1], wslow[0] / 1e6))
total = (units + extra) * 1.03                  # job starts (build + selftest), last-block tails, resubmissions
nh = total / 128.0
N = max(1, int(math.ceil(nh / 10.0))); wall = nh / N; tl = int(math.ceil(wall * 1.25 + 0.5))
if tl > 96:
    N = int(math.ceil(nh / 70.0)); wall = nh / N; tl = int(math.ceil(wall * 1.25 + 0.5))
print('bases %d (expected 12000000); total weight %.4e' % (nbases, W))
print('ESTIMATE: %.0f units (core-hours) +- %.1f %% sampling error (random part %.0f, extra for word-bearing bases %.0f, '
      '+3 %% overhead); %.1f node-hours; one block about %.0f core-minutes' % (total, se_pc, units, extra, nh, total * 60.0 / NBLK))
print('output: about %.0f MB raw, %.0f MB gzipped (%.0f / %.0f bytes per base in the samples)'
      % (raw / max(nb, 1) * 12e6 / 1e6, gz / max(nb, 1) * 12e6 / 1e6, raw / max(nb, 1), gz / max(nb, 1)))
peak = max(rss) if rss else 0
memtot = 0
for l in open('/proc/meminfo'):
    if l.startswith('MemTotal:'):
        memtot = int(l.split()[1])
need = WORKERS * peak
memok = peak > 0 and need <= 0.9 * memtot
print('PEAK MEMORY: %d MB resident in one process (largest seen; %d MB at a word-bearing base); %d workers at that '
      'size need %.1f GB; this node has %.1f GB: %s' % (peak // 1024, wrss // 1024, WORKERS, need / 1048576.0,
                                                        memtot / 1048576.0, 'MEMORY OK' if memok else 'MEMORY TOO SMALL'))
if total <= limit:
    print('COST WITHIN THE LIMIT: %.0f <= %d units' % (total, limit))
else:
    print('COST ABOVE THE LIMIT: %.0f > %d units: do not submit; send this file back' % (total, limit))
if not memok:
    fails.append('memory')
if valok and not fails and total <= limit:
    print('submit (%d node%s, about %.1f h each):' % (N, 's' if N > 1 else '', wall))
    print('    sbatch --array=1-%d --time=%d:00:00 run2.sbatch' % (N, tl))
else:
    why = (['validation failed'] if not valok else []) + sorted(set(fails))[:10] + (['cost above the limit'] if total > limit else [])
    print('DO NOT SUBMIT: %s' % '; '.join(why))
PYEOF
grep -q -E '^    sbatch --array=|^DO NOT SUBMIT' "$REP" || say "ESTIMATE FAILED (see the lines above); DO NOT SUBMIT"
say "== end of calibration $(date -u +%FT%TZ); send calib2-$JOB.txt back"
