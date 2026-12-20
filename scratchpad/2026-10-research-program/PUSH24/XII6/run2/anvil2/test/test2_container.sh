#!/bin/bash
# Tests of the c12x run-2 package inside a RHEL 8 container (Rocky Linux 8.10: Python 3.6.8, bash 4.4.20,
# coreutils 8.30, gcc-toolset-11 gcc 11.2.1 first on PATH, system gcc 8.5.0 also present).  Run on eventeo by
# run_tests.sh as
#   nice -n 15 podman run --rm -v PKGTEST:/pkg:ro -v RUN1:/run1:ro -v WORK:/work IMAGE bash /pkg/test2_container.sh STAGE
# /pkg holds anvil-c12x.tar.gz and this script; /run1 is the first run's result directory; everything is written
# under /work.  At most two c12x processes at a time.
#   setup    versions; unpack; sha256sum -c SHA256SUMS; compile every Python file under 3.6; audit2.py; bash -n
#   blocks   blocks2.py make for the full range (CHECKSUMS2 check), sums == CHECKSUMS2, info
#   calib    calib2.sh with 2 processes x 1 rep (64 timed bases)
#   mini     the run path as run2.sbatch calls it, C12X2_TEST=1 (80 bases 1,920,502..1,920,600, 8 blocks, words at 1,920,520 and 1,920,585): two jobs on one run/, a stale
#            claim of a dead job, a worker stopped by SIGTERM and one killed by SIGKILL (by recorded PID), a
#            resubmission; progress2.py; merge2.py and its negative copies; then a time-limit SIGTERM to a job's
#            process group and the resubmission; the block files against the program run directly
#   refuse   wrong source hash; failing selftest (a corrupted reference); no compiler; mixed package; CHECKSUMS2
#            mismatch; run/ of another program
#   gcc8     build with the system gcc 8.5.0, selftest, and the miniature's bases against the gcc 11 output
#   compare  compare12.py against the first run: the miniature run directory (partial), and the raw outputs of
#            bases chosen by run_tests.sh (/pkg/cmp_bases.txt), plus negative copies
set -u
export PATH=/opt/rh/gcc-toolset-11/root/usr/bin:$PATH
unset LANG LC_ALL
now() { date -u +%FT%TZ; }
P=/work/anvil-c12x
stage=$1
echo "== stage $stage $(now); nice $(ps -o ni= -p $$)"
sbatch_like() {   # JOBID TASK NW [DIR]: what run2.sbatch does (cd SLURM_SUBMIT_DIR; bash ./runjob2.sh NW)
  SLURM_JOB_ID=$1$2 SLURM_ARRAY_JOB_ID=$1 SLURM_ARRAY_TASK_ID=$2 SLURM_SUBMIT_DIR=${4:-$P} \
    timeout 1200 bash -c 'cd "${SLURM_SUBMIT_DIR:-.}" || exit 1; bash ./runjob2.sh "$0"' "$3"
}
wait_for() {      # wait_for CMD...: poll (0.2 s) up to 600 s until CMD succeeds
  local i; for i in $(seq 1 3000); do "$@" && return 0; sleep 0.2; done; echo "TIMEOUT waiting for: $*"; return 1
}
case $stage in
setup)
  cat /etc/rocky-release; python3 --version; bash --version | head -n 1; gcc --version | head -n 1; /usr/bin/gcc --version | head -n 1
  rpm -q coreutils-single gzip gawk sed grep findutils util-linux procps-ng diffutils hostname python36 bash tar
  rm -rf "$P"; tar xzf /pkg/anvil-c12x.tar.gz -C /work || exit 1
  cd "$P" && sha256sum -c SHA256SUMS | grep -v ': OK$'; echo "sha256sum -c SHA256SUMS: exit ${PIPESTATUS[0]}"
  sha256sum -c PROGRAM.sha256
  for f in *.py; do python3 -c "import sys; compile(open(sys.argv[1]).read(), sys.argv[1], 'exec')" "$f" && echo "compile under 3.6 OK $f"; done
  python3 -I /pkg/audit2.py "$P"; echo "audit2.py under 3.6: exit $?"
  for f in *.sh *.sbatch; do bash -n "$f" && echo "bash -n OK $f"; done
  ;;
blocks)
  cd "$P" || exit 1
  rm -rf runfull; t0=$(date +%s); python3 -I blocks2.py make runfull; echo "blocks2.py make exit $? ($(( $(date +%s) - t0 )) s)"
  python3 -I blocks2.py sums > full.sums; diff full.sums CHECKSUMS2 && echo "blocks2.py sums == CHECKSUMS2 (byte-identical)"
  python3 -I blocks2.py info; sha256sum runfull/blocks2.txt; wc -l < runfull/blocks2.txt
  head -n 2 runfull/blocks2.txt; tail -n 2 runfull/blocks2.txt
  python3 -I blocks2.py make runfull; echo "second make on the existing file: exit $?"
  awk '{print $3-$2+1, $4}' runfull/blocks2.txt | sort -n | sed -n '1p;$p' | tr '\n' ' '; echo "(smallest and largest span, bases)"
  ;;
calib)
  cd "$P" && rm -rf calib2 calib2-*.txt
  echo "(reduced sample: 2 processes, 1 rep (64 random bases), the first 8 word-bearing bases of ref2/wbases.txt."
  echo " eventeo's cores are slower than a cluster core, so the limit is raised to 20000 with C12X2_LIMIT, and its"
  echo " 15 GB hold 8 workers, not 128, so C12X2_WORKERS=8 for the memory check; the estimate step is then re-run on"
  echo " the same timings with the shipped values 10000 and 128, which must refuse on eventeo)"
  SLURM_JOB_ID=c2proc C12X2_LIMIT=20000 C12X2_WORKERS=8 timeout 3000 bash ./calib2.sh 2 1 8 > /work/calib-stdout.log 2>&1; echo "calib2.sh exit $?"
  cat calib2-c2proc.txt
  echo "--- estimate step again with the shipped limit (10000), same timing files:"
  python3 -I - calib2.sh /work/estimate.py <<'EOF2'
import sys
L = open(sys.argv[1]).read().split('\n')
i = next(k for k, l in enumerate(L) if 'LIMIT_UNITS" "$ok"' in l and l.startswith('python3'))
j = next(k for k in range(i + 1, len(L)) if L[k] == 'PYEOF')
open(sys.argv[2], 'w').write('\n'.join(L[i + 1:j]) + '\n')
EOF2
  python3 -I /work/estimate.py calib2/c2proc 2 10000 1 128 | tail -n 5
  ;;
mini)
  export C12X2_TEST=1 STALE_MIN=2     # 2 minutes (the heartbeat is touched every 60 s)
  cd "$P" || exit 1
  holds() { ls run/out/*."$1".tmp > /dev/null 2>&1; }
  rm -rf run run-A bin; mkdir -p run/claims/00005/g.1 run/claims/00006/g.1 run/claims/00007/g.1 run/alive
  echo "deadjob 0 nowhere 1 2026-12-20T00:00:00Z" > run/claims/00005/g.1/owner
  echo "oldjob 0 otherhost 1 2026-12-20T00:00:00Z" > run/claims/00006/g.1/owner; touch -d '-20 minutes' run/alive/oldjob
  echo "livejob 0 otherhost 1 2026-12-20T00:00:00Z" > run/claims/00007/g.1/owner; touch -d '+30 minutes' run/alive/livejob
  echo "$(now) A: 8001_1 and 8001_2 (1 worker each) on one run/; prepared claims: 00005 of a job with no heartbeat,"
  echo "   00006 of a job whose heartbeat is 20 minutes old, 00007 of a live job on another host (must be left alone)"
  sbatch_like 8001 1 1 > j8001_1.log 2>&1 & J1=$!
  sbatch_like 8001 2 1 > j8001_2.log 2>&1 & J2=$!
  wait_for holds 8001_1.0
  w=$(cut -d' ' -f1 run/logs/8001_1/pids); f=$(ls run/out/*.8001_1.0.tmp); b=$(basename "$f" | cut -d. -f1)
  echo "$(now) SIGTERM to 8001_1's worker pid $w (from run/logs/8001_1/pids) while it runs block $b"
  kill -TERM "$w"; wait "$J1"; echo "$(now) 8001_1 ended, exit $?; claims of block $b now: [$(ls run/claims/$b)]; its tmp files: [$(ls run/out | grep 8001_1 || true)]"
  wait "$J2"; echo "$(now) 8001_2 ended, exit $?; blocks done: $(ls run/done | tr '\n' ' ')"
  echo "--- block 00007 (live job's claim) must not be done yet: $([ -e run/done/00007.gz ] && echo DONE-WRONG || echo 'not done, correct')"
  echo "$(now) the live job's heartbeat stops (alive/livejob set 5 minutes old); resubmission 8002_1 (1 worker)"
  touch -d '-5 minutes' run/alive/livejob
  sbatch_like 8002 1 1 > j8002_1.log 2>&1; echo "8002_1 exit $?"
  for j in 8001_1 8001_2 8002_1; do echo "--- j$j.log"; cat j$j.log; for l in run/logs/$j/w.*.log; do echo "--- $l"; cat "$l"; done; done
  echo "--- blocks done, by block (each must appear once):"; grep -ho 'block [0-9]* done' run/logs/*/w.*.log | sort | uniq -c
  echo "--- claim directories left: $(cd run/claims && ls -d */g.* | tr '\n' ' ')"
  echo "--- out/ left: [$(ls run/out | tr '\n' ' ')]  failed/: [$(ls run/failed | tr '\n' ' ')]  alive/: [$(ls run/alive | tr '\n' ' ')]"
  echo "--- progress2.py"; python3 -I progress2.py run; echo "exit $?"
  echo "--- merge2.py"; python3 -I merge2.py run; echo "exit $?"
  rm -rf neg; mkdir neg
  cp -r run neg/chk; python3 -I - neg/chk/done/00002.gz <<'EOF2'
import gzip, sys
L = gzip.open(sys.argv[1], 'rb').read().decode().split('\n')
i = next(k for k, l in enumerate(L) if l.startswith('S '))
h, t = L[i].rsplit('chk=', 1); L[i] = h + 'chk=' + ('1' if t[0] != '1' else '2') + t[1:]
gzip.open(sys.argv[1], 'wb').write('\n'.join(L).encode())
EOF2
  echo "--- negative: one checksum digit changed"; python3 -I merge2.py neg/chk | grep -E 'PROBLEM|VERIFIED|FAILED'
  cp -r run neg/miss; rm neg/miss/done/00004.gz
  echo "--- negative: block 00004 missing"; python3 -I merge2.py neg/miss | grep -E 'MISSING|VERIFIED|FAILED'
  echo "--- same, partial"; python3 -I merge2.py neg/miss partial | tail -n 1
  cp -r run neg/dup; f=neg/dup/done/00003.gz; (zcat $f | grep '^S ' | head -n 1; zcat $f) | gzip -n > neg/x.gz; mv neg/x.gz $f
  echo "--- negative: a base duplicated"; python3 -I merge2.py neg/dup | grep -E 'PROBLEM|VERIFIED|FAILED'
  cp -r run neg/jline; f=$(for g in neg/jline/done/*.gz; do zcat "$g" | grep -q '^J ' && { echo "$g"; break; }; done)
  zcat "$f" | awk '/^J / && !d {d = 1; next} {print}' | gzip -n > neg/x.gz; mv neg/x.gz "$f"
  echo "--- negative: first J line of $f deleted"; python3 -I merge2.py neg/jline | grep -E 'PROBLEM|VERIFIED|FAILED'
  cp -r run neg/done; f=neg/done/done/00006.gz; zcat $f | sed '$d' | gzip -n > neg/x.gz; mv neg/x.gz $f
  echo "--- negative: DONE line of block 00006 deleted"; python3 -I merge2.py neg/done | grep -E 'PROBLEM|VERIFIED|FAILED'
  cp -r run neg/err; f=neg/err/done/00001.gz; (zcat $f | head -n 2; echo "SELFCHECK low square b=1920510 c=5"; zcat $f | tail -n +3) | gzip -n > neg/x.gz; mv neg/x.gz $f
  echo "--- negative: an error line inserted"; python3 -I merge2.py neg/err | grep -E 'PROBLEM|VERIFIED|FAILED'
  rm -rf neg; mv run run-A
  # ---- B: time limit, then a resubmission in which one worker is killed with SIGKILL
  echo "$(now) B: job 8003_1 with 2 workers on a fresh run/; SIGTERM to its process group (as at a time limit)"
  SLURM_JOB_ID=80031 SLURM_ARRAY_JOB_ID=8003 SLURM_ARRAY_TASK_ID=1 SLURM_SUBMIT_DIR=$P \
    setsid timeout 1200 bash -c 'cd "$SLURM_SUBMIT_DIR"; exec bash ./runjob2.sh 2' > j8003_1.log 2>&1 &
  tl=$!
  two() { [ "$(ls run/out 2>/dev/null | grep -c '\.tmp$')" -ge 2 ]; }
  wait_for two
  pg=$(ps -o pgid= -p "$tl" | tr -d ' ')
  echo "$(now) running: [$(ls run/out | tr '\n' ' ')]; SIGTERM to process group $pg (leader $tl)"
  kill -TERM -- "-$pg"; wait "$tl"; echo "$(now) 8003_1 exit $?"
  sleep 2
  echo "--- processes left in group $pg: [$(ps -o pid=,cmd= -g "$pg" 2>/dev/null)]"
  echo "--- after SIGTERM: claim dirs [$(cd run/claims && ls -d */g.* 2>/dev/null | tr '\n' ' ')] out [$(ls run/out | tr '\n' ' ')] alive [$(ls run/alive | tr '\n' ' ')] done $(ls run/done | wc -l)"
  cat j8003_1.log; cat run/logs/8003_1/w.*.log
  echo "$(now) resubmission 8004_1 (2 workers); worker 0 is killed with SIGKILL while it runs a block; worker 1 goes on"
  sbatch_like 8004 1 2 > j8004_1.log 2>&1 & J4=$!
  wait_for holds 8004_1.0
  w0=$(sed -n '1p' run/logs/8004_1/pids | cut -d' ' -f1); f=$(ls run/out/*.8004_1.0.tmp); bk=$(basename "$f" | cut -d. -f1)
  echo "$(now) SIGKILL to 8004_1's worker 0 pid $w0 while it runs block $bk"
  kill -KILL "$w0"
  wait "$J4"; echo "8004_1 exit $?"; sleep 4
  cat j8004_1.log; cat run/logs/8004_1/w.*.log
  echo "--- blocks done, by block, over 8003_1 and 8004_1:"; grep -ho 'block [0-9]* done' run/logs/*/w.*.log | sort | uniq -c
  echo "--- left: claim dirs [$(cd run/claims && ls -d */g.* 2>/dev/null | tr '\n' ' ')] out [$(ls run/out | tr '\n' ' ')] failed [$(ls run/failed | tr '\n' ' ')] alive [$(ls run/alive | tr '\n' ' ')]"
  echo "--- progress2.py"; python3 -I progress2.py run | tail -n 1
  echo "--- merge2.py (run B)"; python3 -I merge2.py run | tail -n 3
  echo "--- block files of A and B identical:"; n=0
  for f in run/done/*.gz; do n=$((n + 1)); cmp -s <(zcat "$f") <(zcat "run-A/done/${f##*/}") || echo "DIFF $f"; done; echo "compared $n"
  # ---- C: the program run directly on the same bases
  echo "$(now) C: c12x run 1920502 1920600 directly, against the blocks"
  gcc -O2 -o /work/c12x.direct c12x.c && /work/c12x.direct run 1920502 1920600 > /work/direct.out; echo "direct exit $?"
  for i in 0 1 2 3 4 5 6 7; do zcat run-A/done/0000$i.gz | grep -v '^DONE '; done > /work/blocks.cat
  grep -v '^DONE ' /work/direct.out | cmp - /work/blocks.cat && echo "the 8 blocks' lines are byte-identical to the direct run ($(wc -l < /work/blocks.cat) lines, $(grep -c '^S ' /work/blocks.cat) bases)"
  ;;
refuse)
  R=/work/refuse; rm -rf "$R"; mkdir -p "$R"
  fresh() { rm -rf "$R/$1"; mkdir -p "$R/$1"; tar xzf /pkg/anvil-c12x.tar.gz -C "$R/$1"; echo "$R/$1/anvil-c12x"; }
  export C12X2_TEST=1
  d=$(fresh hash); echo '/* changed */' >> "$d/c12x.c"
  echo "--- 1. wrong source hash: runjob2.sh"; sbatch_like 9001 1 1 "$d"; echo "exit $?; done files: $(ls "$d"/run/done 2>/dev/null | wc -l)"
  echo "--- 1b. wrong source hash: calib2.sh"; (cd "$d" && SLURM_JOB_ID=h1 bash ./calib2.sh 2 1); echo "exit $?"
  d=$(fresh selftest)
  sed -i 's/{ 102, 0xb64e5c75fcb4709aULL }/{ 102, 0xb64e5c75fcb4709bULL }/' "$d/c12x.c"; (cd "$d" && sha256sum c12x.c > PROGRAM.sha256)
  grep -c '0xb64e5c75fcb4709bULL' "$d/c12x.c"
  echo "--- 2. selftest failing (reference of base 102 changed by one bit; PROGRAM.sha256 updated to match)"
  sbatch_like 9002 1 1 "$d"; echo "exit $?; done files: $(ls "$d"/run/done 2>/dev/null | wc -l); worker logs: $(ls "$d"/run/logs/9002_1/ 2>/dev/null | tr '\n' ' ')"
  d=$(fresh nocc); mkdir -p /work/nocc-bin
  for f in /usr/bin/*; do case ${f##*/} in gcc*|cc|c++|g++|cpp|x86_64-*) ;; *) ln -sf "$f" /work/nocc-bin/ ;; esac; done
  echo "--- 3. no compiler on PATH (PATH=/work/nocc-bin, which has every /usr/bin tool except gcc/cc)"
  (export PATH=/work/nocc-bin; command -v gcc || echo "gcc: not found, as intended"; sbatch_like 9003 1 1 "$d"; echo "exit $?")
  (export PATH=/work/nocc-bin; cd "$d" && SLURM_JOB_ID=n1 bash ./calib2.sh 2 1; echo "calib2.sh exit $?")
  d=$(fresh mixed); sed -i 's/^PKGVER=.*/PKGVER=99/' "$d/worker2.sh"
  echo "--- 4. mixed package (worker2.sh of another version)"; sbatch_like 9004 1 1 "$d"; echo "exit $?"
  d=$(fresh chk); sed -i '1s/^4/5/' "$d/CHECKSUMS2.test"; head -c 8 "$d/CHECKSUMS2.test"; echo
  echo "--- 5. CHECKSUMS2.test changed"; sbatch_like 9005 1 1 "$d"; echo "exit $?"
  d=$(fresh lock); mkdir -p "$d/run"; echo 0000000000000000000000000000000000000000000000000000000000000000 > "$d/run/PROGRAM.lock"
  echo "--- 6. run/ started with another program"; sbatch_like 9006 1 1 "$d"; echo "exit $?"
  d=$(fresh halt)
  sed -i 's|^        for (long b = lo; b <= hi; b++) fast_base(b, 1, 16, 1, stdout);|        for (long b = lo; b <= hi; b++) { if (b == 1920540) { fprintf(stderr, "SELFCHECK word injected b=%ld\\n", b); return 6; } fast_base(b, 1, 16, 1, stdout); }|' "$d/c12x.c"
  grep -c 'injected' "$d/c12x.c"; (cd "$d" && sha256sum c12x.c > PROGRAM.sha256)
  echo "--- 7. a block fails (exit code 6 injected at base 1,920,540 in run mode; selftest unaffected): jobs 9007_1 and 9007_2 (1 worker each)"
  sbatch_like 9007 1 1 "$d" > "$R/j9007_1.log" 2>&1 & h1=$!
  sbatch_like 9007 2 1 "$d" > "$R/j9007_2.log" 2>&1 & h2=$!
  wait $h1; e1=$?; wait $h2; e2=$?
  echo "9007_1 exit $e1; 9007_2 exit $e2"; tail -n 9 "$R/j9007_1.log"; tail -n 9 "$R/j9007_2.log"
  cat "$d"/run/logs/9007_*/w.*.log; echo "failed/: $(ls "$d/run/failed" | tr '\n' ' ')"; cat "$d"/run/failed/*.err
  echo "done blocks: $(ls "$d/run/done" | tr '\n' ' ')"
  echo "--- 7b. resubmission after the halt"; sbatch_like 9008 1 1 "$d"; echo "exit $?"
  echo "--- 7c. progress2.py"; (cd "$d" && C12X2_TEST=1 python3 -I progress2.py run); echo "exit $?"
  ;;
gcc8)
  cd "$P" || exit 1
  /usr/bin/gcc -O2 -o /work/c12x.gcc8 c12x.c 2>&1; echo "gcc 8 build exit $? ($(/usr/bin/gcc --version | head -n 1)); sha256 $(sha256sum /work/c12x.gcc8 | cut -c1-16)"
  /work/c12x.gcc8 selftest | tail -n 1; echo "selftest exit ${PIPESTATUS[0]}"
  /work/c12x.gcc8 run 1920502 1920600 > /work/direct.gcc8.out; echo "run exit $?"
  cmp /work/direct.gcc8.out /work/direct.out && echo "gcc 8.5 output byte-identical to gcc 11.2 output (bases 1920502..1920600)"
  ;;
compare)
  cd "$P" || exit 1
  echo "--- a. miniature run directory against the first run (partial)"
  C12X2_TEST=1 python3 -I compare12.py run-A /run1 partial; echo "exit $?"
  echo "--- t. exact word lengths of compare12.py against direct big integers"
  python3 -I /pkg/test_lengths.py "$P" 3000 2; echo "exit $?"
  echo "--- b. raw outputs: $(wc -l < /pkg/cmp_bases.txt) bases from /pkg/cmp_bases.txt"
  python3 -I compare12.py --files /pkg/cmp_run1.txt /work/cmp_run2.txt; echo "exit $?"
  echo "--- c. negative copies of the run-2 output"
  python3 -I - /work/cmp_run2.txt /work/neg2.txt <<'EOF'
import sys
L = open(sys.argv[1]).read().split('\n')
out = []; dropped = changed = nice = gone = False
for l in L:
    p = l.split()
    if p and p[0] == 'J' and not dropped:
        dropped = True; print('dropped: ' + l); continue
    if p and p[0] == 'J' and dropped and not changed:
        changed = True; l = ' '.join(p[:3] + [str(int(p[3]) - 1)]); print('changed to: ' + l)
    if p and p[0] == 'S' and not nice and changed:
        nice = True; l = l.replace(' nice=0 ', ' nice=1 '); print('nice=1 at: ' + p[1])
    out.append(l)
open(sys.argv[2], 'w').write('\n'.join(out))
EOF
  python3 -I compare12.py --files /pkg/cmp_run1.txt /work/neg2.txt | grep -v '^diagnostic'; echo "exit ${PIPESTATUS[0]}"
  echo "--- c2. word negatives: (i) a word in both removed from run 2, (ii) a verdict changed, (iii) a word only in run 2"
  python3 -I - /work/cmp_run2.txt /work/negw.txt <<'EOF2'
import sys
L = open(sys.argv[1]).read().split('\n'); out = []; added = changed = removed = False
for l in L:
    p = l.split()
    if p and p[0] == 'W' and not removed:
        removed = True; print('removed: ' + l); continue
    if p and p[0] == 'W' and removed and not changed:
        changed = True; l = l[:-3] + 'NICE'; print('verdict changed to: ' + l)
    if p and p[0] == 'S' and not added and changed:
        added = True; w = 'W %s 7 3 1 %d not' % (p[1], int(p[2][2:]) - 1); out.append(w); print('added: ' + w)
    out.append(l)
open(sys.argv[2], 'w').write('\n'.join(out))
EOF2
  python3 -I compare12.py --files /pkg/cmp_run1.txt /work/negw.txt | grep -v '^diagnostic'; echo "exit ${PIPESTATUS[0]}"
  echo "--- d. a base in run 2 that run 1 does not have (fake S line for 16000005 appended)"
  (cat /work/cmp_run2.txt; echo "S 16000005 L=3200001 need=0 nice=0 chk=0") > /work/neg3.txt
  python3 -I compare12.py --files /pkg/cmp_run1.txt /work/neg3.txt | grep -E 'ONLY|RUNS'; echo "exit ${PIPESTATUS[0]}"
  echo "--- e. full mode (not partial) on the miniature: every one of the first run's 12,000,000 bases is read;"
  echo "    all but the miniature's bases must be reported as BASE ONLY IN RUN 1 (time = the cost of reading run 1 in full)"
  t0=$(date +%s); C12X2_TEST=1 python3 -I compare12.py run-A /run1 > /work/full.txt; rc=$?
  grep -v '^BASE ONLY IN RUN 1: [0-9]*$' /work/full.txt; echo "exit $rc; $(( $(date +%s) - t0 )) s"
  ;;
v3cmp)
  echo "--- version 3 against version 2 (outputs saved from the v2 round as /work/*_v2.*)"
  cmp /work/direct.out /work/direct_v2.out && echo "miniature 1920502..1920600: v3 output byte-identical to v2 ($(grep -c '^S ' /work/direct.out) bases, $(grep -c '^W ' /work/direct.out) W lines)"
  for i in 0 1 2 3 4 5 6 7; do zcat "$P/run-A/done/0000$i.gz" | grep -v '^DONE '; done | cmp - <(grep -v '^DONE ' /work/direct_v2.out) && echo "v3 miniature blocks (run path) byte-identical to v2's lines"
  cmp /work/cmp_run2.txt /work/cmp_run2_v2.txt && echo "compare bases: v3 output byte-identical to v2 ($(grep -c '^S ' /work/cmp_run2.txt) bases, $(grep -c '^W ' /work/cmp_run2.txt) W lines)"
  ;;
v4cmp)
  echo "--- version 4 against version 3 (v3 miniature output saved as /work/direct_v3.out)"
  cmp /work/direct.out /work/direct_v3.out && echo "miniature 1920502..1920600: v4 direct output byte-identical to v3 ($(grep -c '^S ' /work/direct.out) bases, $(grep -c '^W ' /work/direct.out) W lines)"
  for i in 0 1 2 3 4 5 6 7; do zcat "$P/run-A/done/0000$i.gz" | grep -v '^DONE '; done | cmp - <(grep -v '^DONE ' /work/direct_v3.out) && echo "v4 miniature blocks (run path) byte-identical to v3's lines"
  ;;
esac
echo "== end of stage $stage $(now)"
