#!/bin/bash
# Miniature run of the Anvil package without SLURM (eventeo, ~/research/anvilpkg/mini):   bash test_mini.sh PKGDIR
# C12_TEST=1: 40 bases (10^6, 1,000,050] in 8 blocks (T1 = first 4). Two "nodes" (A, B) of one worker each share
# run/; a fake stale claim (job "deadjob", no heartbeat) on block 00006 must be reclaimed; A's worker is killed by
# its recorded PID while it holds a block, A is restarted as A2; then merge T1 and T2, and merge must fail on a
# corrupted copy. At most two bridge processes at a time (one worker per node).
set -u
export C12_TEST=1 STALE_MIN=1
cd "$1" || exit 1
now() { date -u +%FT%TZ; }
rm -rf run; mkdir -p run/claims/00006
echo "deadjob 0 nowhere 2026-12-14T00:00:00Z" > run/claims/00006/owner
echo "$(now) start A and B"
SLURM_JOB_ID=A nice -n 10 timeout 900 bash runjob.sh T2 1 > A.log 2>&1 &
SLURM_JOB_ID=B nice -n 10 timeout 900 bash runjob.sh T2 1 > B.log 2>&1 &
# wait until A's worker 0 holds a block with its bridge running, then kill the worker by its recorded PID
for i in $(seq 1 3000); do
  c=$(grep -l '^A 0 ' run/claims/*/owner 2>/dev/null | head -n 1)
  if [ -n "$c" ] && ls run/out/*.A.0.tmp > /dev/null 2>&1; then break; fi
  sleep 0.1
done
wpid=$(cut -d' ' -f1 run/logs/A/pids)
blk=$(basename "$(dirname "$c")")
echo "$(now) killing A's worker pid $wpid (recorded in run/logs/A/pids) while it holds block $blk"
kill "$wpid"
wait %1
echo "$(now) A ended (exit $?); claim of $blk now: $(cat run/claims/$blk/owner 2>/dev/null || echo released)"
echo "--- A's worker log"; cat run/logs/A/worker.0.log
echo "$(now) restart A as A2"
SLURM_JOB_ID=A2 nice -n 10 timeout 900 bash runjob.sh T2 1 > A2.log 2>&1
wait
echo "$(now) all invocations ended"
for j in A B A2; do echo "--- $j.log"; cat $j.log; echo "--- $j worker log"; cat run/logs/$j/worker.0.log; done
echo "--- progress T1 / T2"; python3 -I progress.py run T1; python3 -I progress.py run T2
echo "--- leftovers: claims $(ls run/claims | tr '\n' ' '); out $(ls run/out | wc -l); failed $(ls run/failed | wc -l); alive $(ls run/alive | wc -l)"
echo "--- merge T1"; python3 -I merge.py run T1; echo "exit $?"
echo "--- merge T2"; python3 -I merge.py run T2; echo "exit $?"
echo "--- block sizes"; ls -l run/done | awk 'NR>1{print $5, $9}'; zcat run/done/*.gz | wc -c
# negative tests on copies
rm -rf neg; mkdir neg
cp -r run neg/flip; f=neg/flip/done/blk_00002.out.gz
python3 -I - "$f" <<'EOF'
import gzip, sys
L = gzip.open(sys.argv[1], 'rt').read().split('\n')
i = next(k for k, l in enumerate(L) if l.startswith('S '))
h = L[i].rsplit('chk=', 1); d = h[1][0]; L[i] = h[0] + 'chk=' + ('1' if d != '1' else '2') + h[1][1:]
gzip.open(sys.argv[1], 'wt').write('\n'.join(L))
EOF
echo "--- negative: one checksum digit changed"; python3 -I merge.py neg/flip T2 | tail -n 3; echo "exit ${PIPESTATUS[0]}"
cp -r run neg/miss; rm neg/miss/done/blk_00005.out.gz
echo "--- negative: one block missing"; python3 -I merge.py neg/miss T2 | grep -E 'MISSING|VERIFIED|FAILED'
echo "--- same, partial"; python3 -I merge.py neg/miss T2 partial | grep -E 'MISSING|VERIFIED|FAILED|bases verified'
cp -r run neg/err; f=neg/err/done/blk_00003.out.gz; (zcat $f | head -n 2; echo "leading zeros b=1000020 x=5"; zcat $f | tail -n +3) | gzip -n > neg/x.gz; mv neg/x.gz $f
echo "--- negative: an error line inserted"; python3 -I merge.py neg/err T2 | grep -E 'ERROR|VERIFIED|FAILED'
cp -r run neg/dup; f=neg/dup/done/blk_00004.out.gz; (zcat $f | grep '^S ' | head -n 1; zcat $f) | gzip -n > neg/x.gz; mv neg/x.gz $f
echo "--- negative: a base duplicated"; python3 -I merge.py neg/dup T2 | grep -E 'SEQUENCE|VERIFIED|FAILED'
echo "$(now) test done"
