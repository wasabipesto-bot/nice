#!/bin/bash
# Version-2 tests inside a RHEL 8 container (Rocky Linux 8.10: Python 3.6.8, bash 4.4.20, coreutils 8.30,
# gcc-toolset-11 gcc 11.2.1 first on PATH as a stand-in for the cluster's gcc 11.2 module).
# Run by test_v2_run.sh on eventeo as:  podman run --rm -v PKG:/pkg:ro -v WORK:/work IMAGE bash /pkg/test/test_v2_container.sh STAGE
#   setup   versions; unpack /pkg/anvil-c12.tar.gz into /work/anvil-c12; py_compile + static audit under 3.6; bash -n
#   calib   (a) calib.sh with 2 processes x 1 rep (8 bases each) -> VALIDATION PASSED / LIMIT OK
#   mini    (b) C12_TEST=1 miniature tier, run.sbatch's call of runjob.sh with SLURM variables set by hand:
#           jobs 7001_1 and 7001_2 (one worker each) share run/; stale claim reclaimed; 7001_1's worker killed by its
#           recorded PID and the job restarted as 7002_1; then a 2-worker job 7003_1 is cut by SIGTERM to its process
#           group on a fresh run/ and resumed as 7004_1; progress.py; merge.py T1/T2 (+ negative copies)
#   full    (c) blocks.py make for the full tiers (T1 and T2 come from one rule; CHECKSUMS check)
#   worker  (d) worker.sh on one-base blocks 1,000,004 and 16,000,000, output against the references
# At most two bridge processes at a time.  Everything is written under /work.
set -u
export PATH=/opt/rh/gcc-toolset-11/root/usr/bin:$PATH
unset LANG LC_ALL                                   # C locale: Python 3.6 then uses ASCII for text I/O (strictest)
now() { date -u +%FT%TZ; }
P=/work/anvil-c12
stage=$1
echo "== stage $stage $(now); nice $(ps -o ni= -p $$)"
case $stage in
setup)
  cat /etc/rocky-release; python3 --version; bash --version | head -n 1; gcc --version | head -n 1
  rpm -q coreutils-single gzip gawk sed grep findutils util-linux procps-ng diffutils hostname python36 bash
  rm -rf "$P"; tar xzf /pkg/anvil-c12.tar.gz -C /work || exit 1
  cd "$P" && sha256sum -c --quiet SHA256SUMS && echo "bridge.c sha256 OK"
  for f in *.py; do python3 -c "import sys; compile(open(sys.argv[1]).read(), sys.argv[1], 'exec')" "$f" && echo "py_compile 3.6 OK $f"; done
  python3 -I /pkg/test/audit36.py "$P"; echo "audit36 under 3.6: exit $?"
  for f in *.sh *.sbatch; do bash -n "$f" && echo "bash -n OK $f"; done
  ;;
calib)
  cd "$P" && rm -rf calib calib-*.txt
  SLURM_JOB_ID=c2proc timeout 1500 bash ./calib.sh 2 1 > /work/calib-stdout.log 2>&1; echo "calib.sh exit $?"
  cat calib-c2proc.txt
  ;;
mini)
  export C12_TEST=1 STALE_MIN=1
  cd "$P" || exit 1
  sbatch_like() {   # JOBID TASK NW: what run.sbatch does (cd SLURM_SUBMIT_DIR; bash ./runjob.sh TIER NW)
    SLURM_JOB_ID=$1$2 SLURM_ARRAY_JOB_ID=$1 SLURM_ARRAY_TASK_ID=$2 SLURM_SUBMIT_DIR=$P \
      timeout 900 bash -c 'cd "${SLURM_SUBMIT_DIR:-.}" || exit 1; bash ./runjob.sh T2 "$0"' "$3"
  }
  rm -rf run bin; mkdir -p run/claims/00006
  echo "deadjob 0 nowhere 2026-12-14T00:00:00Z" > run/claims/00006/owner
  echo "$(now) start 7001_1 and 7001_2 (one worker each)"
  sbatch_like 7001 1 1 > j7001_1.log 2>&1 &
  sbatch_like 7001 2 1 > j7001_2.log 2>&1 &
  for i in $(seq 1 3000); do
    c=$(grep -l '^7001_1 0 ' run/claims/*/owner 2>/dev/null | head -n 1)
    if [ -n "$c" ] && ls run/out/*.7001_1.0.tmp > /dev/null 2>&1; then break; fi
    sleep 0.1
  done
  wpid=$(cut -d' ' -f1 run/logs/7001_1/pids); blk=$(basename "$(dirname "$c")")
  echo "$(now) killing 7001_1's worker pid $wpid (from run/logs/7001_1/pids) while it holds block $blk"
  kill "$wpid"
  wait %1; rc=$?; echo "$(now) 7001_1 ended (exit $rc); claim of $blk now: $(cat run/claims/$blk/owner 2>/dev/null || echo released)"
  echo "$(now) restart as 7002_1"
  sbatch_like 7002 1 1 > j7002_1.log 2>&1
  wait
  echo "$(now) all invocations ended"
  for j in 7001_1 7001_2 7002_1; do echo "--- j$j.log"; cat j$j.log; echo "--- $j worker log"; cat run/logs/$j/worker.0.log; done
  echo "--- leftovers: claims [$(ls run/claims | tr '\n' ' ')] out $(ls run/out | wc -l) failed $(ls run/failed | wc -l) alive $(ls run/alive | wc -l)"
  echo "--- blocks done per job:"; grep -h ' done ' run/logs/*/worker.*.log | wc -l; grep -ho 'block [0-9]* done' run/logs/*/worker.*.log | sort | uniq -c
  echo "--- progress T1 / T2"; python3 -I progress.py run T1; python3 -I progress.py run T2
  echo "--- merge T1"; python3 -I merge.py run T1 | tail -n 4; echo "exit ${PIPESTATUS[0]}"
  echo "--- merge T2"; python3 -I merge.py run T2 | tail -n 4; echo "exit ${PIPESTATUS[0]}"
  # negative copies
  rm -rf neg; mkdir neg
  cp -r run neg/flip; f=neg/flip/done/blk_00002.out.gz
  python3 -I - "$f" <<'EOF'
import gzip, sys
L = gzip.open(sys.argv[1], 'rt').read().split('\n')
i = next(k for k, l in enumerate(L) if l.startswith('S '))
h = L[i].rsplit('chk=', 1); d = h[1][0]; L[i] = h[0] + 'chk=' + ('1' if d != '1' else '2') + h[1][1:]
gzip.open(sys.argv[1], 'wt').write('\n'.join(L))
EOF
  echo "--- negative: checksum digit changed"; python3 -I merge.py neg/flip T2 | tail -n 1
  cp -r run neg/miss; rm neg/miss/done/blk_00005.out.gz
  echo "--- negative: block missing"; python3 -I merge.py neg/miss T2 | tail -n 1
  echo "--- same, partial"; python3 -I merge.py neg/miss T2 partial | tail -n 1
  cp -r run neg/dup; f=neg/dup/done/blk_00004.out.gz; (zcat $f | grep '^S ' | head -n 1; zcat $f) | gzip -n > neg/x.gz; mv neg/x.gz $f
  echo "--- negative: base duplicated"; python3 -I merge.py neg/dup T2 | tail -n 1
  rm -rf neg
  mv run run-mini
  # ---- time limit: a 2-worker job cut by SIGTERM to its process group, then resumed
  echo "$(now) time-limit test: job 7003_1 with 2 workers on a fresh run/"
  SLURM_JOB_ID=70031 SLURM_ARRAY_JOB_ID=7003 SLURM_ARRAY_TASK_ID=1 SLURM_SUBMIT_DIR=$P \
    setsid timeout 900 bash ./runjob.sh T2 2 > j7003_1.log 2>&1 &
  tl=$!
  for i in $(seq 1 3000); do
    [ "$(ls run/out 2>/dev/null | grep -c '\.tmp$')" -ge 2 ] && break; sleep 0.1
  done
  pg=$(ps -o pgid= -p "$tl" | tr -d ' ')
  echo "$(now) running blocks: $(ls run/claims | tr '\n' ' '); SIGTERM to process group $pg (leader pid $tl)"
  kill -TERM -- "-$pg"; wait "$tl"; rc=$?; echo "$(now) 7003_1 exit $rc"
  sleep 1
  echo "--- processes left in group $pg: [$(ps -o pid=,cmd= -g "$pg" 2>/dev/null)]"
  echo "--- after SIGTERM: claims [$(ls run/claims | tr '\n' ' ')] out [$(ls run/out | tr '\n' ' ')] alive [$(ls run/alive | tr '\n' ' ')] done $(ls run/done | wc -l)"
  cat j7003_1.log; cat run/logs/7003_1/worker.*.log
  echo "$(now) resume as 7004_1 (2 workers)"
  SLURM_JOB_ID=70041 SLURM_ARRAY_JOB_ID=7004 SLURM_ARRAY_TASK_ID=1 SLURM_SUBMIT_DIR=$P \
    timeout 900 bash -c 'cd "$SLURM_SUBMIT_DIR"; bash ./runjob.sh T2 2' > j7004_1.log 2>&1; echo "7004_1 exit $?"
  cat j7004_1.log
  echo "--- leftovers: claims [$(ls run/claims | tr '\n' ' ')] out $(ls run/out | wc -l) failed $(ls run/failed | wc -l) alive $(ls run/alive | wc -l)"
  echo "--- merge T2 (time-limit run)"; python3 -I merge.py run T2 | tail -n 2; echo "exit ${PIPESTATUS[0]}"
  echo "--- both v2 runs give identical block files:"
  for f in run/done/*.gz; do cmp -s <(zcat "$f") <(zcat "run-mini/done/$(basename "$f")") || echo "DIFF $f"; done; echo "compared $(ls run/done | wc -l)"
  ;;
full)
  cd "$P" || exit 1
  rm -rf runfull; t0=$(date +%s); timeout 1500 python3 -I blocks.py make runfull; rc=$?
  echo "blocks.py make exit $rc ($(( $(date +%s) - t0 )) s)"
  python3 -I blocks.py sums > full.sums; diff full.sums CHECKSUMS && echo "blocks.py sums == CHECKSUMS (byte-identical file)"
  sha256sum runfull/blocks.txt; wc -l runfull/blocks.txt; python3 -I blocks.py tier T1; python3 -I blocks.py tier T2
  ;;
worker)
  cd "$P" || exit 1
  W=$P/wtest; rm -rf "$W"; mkdir -p "$W"/{alive,claims,done,out,failed,logs/D} bin
  printf '0 1000003 1000004 1 1000004\n1 15999999 16000000 1 16000000\n' > "$W/blocks.txt"
  gcc -O2 -Wall -o bin/bridge.D bridge.c || exit 1
  touch "$W/alive/D"
  timeout 600 bash worker.sh "$W" "$P/bin/bridge.D" 16000000 D 0; echo "worker exit $?"
  cat "$W/logs/D/worker.0.log"
  # the 1000004 section of val_ref: its lines from the DONE before it up to "DONE 1000004 1000005"
  python3 -I - ref/val_ref.txt 1000004 > ref1000004.txt <<'EOF'
import sys
cur = []
for l in open(sys.argv[1]).read().split('\n'):
    cur.append(l)
    if l.startswith('DONE '):
        if int(l.split()[1]) == int(sys.argv[2]): print('\n'.join(cur)); break
        cur = []
EOF
  zcat "$W/done/blk_00000.out.gz" | cmp - ref1000004.txt && echo "base 1,000,004 via worker.sh: byte-identical to ref/val_ref.txt ($(wc -l < ref1000004.txt) lines)"
  zcat "$W/done/blk_00001.out.gz" | cmp - /pkg/test/ref16000000.out && echo "base 16,000,000 via worker.sh: byte-identical to the v1 eventeo calibration output (lim_ok.out)"
  zcat "$W/done/blk_00001.out.gz"
  ;;
esac
echo "== end of stage $stage $(now)"
