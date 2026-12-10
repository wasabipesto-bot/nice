#!/bin/bash
# Collect the base-32 run from the M4 once it has finished, check it, total it, compare with the frozen prediction.
# Run on ivory:  bash /home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C1/src/collect32.sh
# Unlike C8's collect.sh this script DELETES NOTHING on the M4 (it only reads; the run directory stays).
# Steps (any failure stops the script):
#  1. the M4's progress file says "all done" and every one of the 720 pieces ended rc=0; no pairs32 process is left
#  2. every .err file holds only the program's start line(s) (no MISMATCH / exact: / hit buffer / log holds ...)
#  3. copy the logs to runs/m4/ and compare every file with the M4's copy by sha256, file by file
#  4. pieces.txt covers [nlo, nhi] of bounds.py exactly; sumlog.py totals the 720 logs, checks the candidate total
#     against the exact count, re-verifies every listed level-0/1 root with Python integers, prints the level table
#     into runs/sum_b32.txt (roots into runs/roots_b32.txt)
#  5. model/compare32.py: the counts against the frozen prediction (model/pred_*_b32.txt, checked against
#     model/pred_done_b32.txt first) into runs/compare_b32.out
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
RUNS="$HERE/../runs"
MODEL="$HERE/../model"
DEST="$RUNS/m4"
M4=justin@mayalaran
RDIR=claude/runs/pairs32-1210
P=720
SSH="ssh -o BatchMode=yes -o ConnectTimeout=20"
retry() { local i; for i in 1 2 3 4 5; do if "$@"; then return 0; fi; echo "(retry $i: $*)" >&2; sleep 5; done; return 1; }

echo "== 0. the frozen prediction is intact"
(cd "$MODEL" && sha256sum -c pred_done_b32.sums)

echo "== 1. progress on the M4"
retry $SSH $M4 "cat ~/$RDIR/logs/progress.txt" > "$RUNS/m4_progress.txt"
tail -3 "$RUNS/m4_progress.txt"
grep -q ' all done$' "$RUNS/m4_progress.txt" || { echo "NOT DONE: no 'all done' line"; exit 1; }
# the last rc line of every piece decides (a restarted piece may have an earlier failed line)
last=$(grep -E ' piece [0-9]+ rc=' "$RUNS/m4_progress.txt" | awk '{print $3, $4}' | awk '{a[$1]=$2} END {for (k in a) print k, a[k]}')
ok=$(echo "$last" | grep -c ' rc=0$' || true)
bad=$(echo "$last" | grep -vc ' rc=0$' || true)
[ "$ok" -eq "$P" ] && [ "$bad" -eq 0 ] || { echo "FAIL: $ok pieces rc=0, $bad pieces with another rc"; exit 1; }
procs=$(retry $SSH $M4 "ps -Ao pid,comm" | awk '$2 ~ /pairs32$/ {print $1}')
[ -z "$procs" ] || { echo "FAIL: pairs32 still running on the M4: $procs"; exit 1; }
echo "all $P pieces rc=0, no pairs32 process"

echo "== 2. error files"
retry $SSH $M4 "cat ~/$RDIR/logs/b32_p*.err" > "$RUNS/m4_err_all.txt"
if grep -v '^base 32: ' "$RUNS/m4_err_all.txt"; then echo "FAIL: unexpected lines in .err files (above)"; exit 1; fi
echo "$(wc -l < "$RUNS/m4_err_all.txt") start lines, nothing else"

echo "== 3. copy and compare"
mkdir -p "$DEST"
retry scp -q -o BatchMode=yes "$M4:$RDIR/logs/*.log" "$M4:$RDIR/logs/*.err" "$M4:$RDIR/logs/*.txt" "$DEST/"
retry $SSH $M4 "cd ~/$RDIR/logs && shasum -a 256 *.log *.err *.txt" | sort -k2 > "$RUNS/m4_sha_remote.txt"
(cd "$DEST" && sha256sum *.log *.err *.txt) | sed 's/  \*\?/  /' | sort -k2 > "$RUNS/m4_sha_local.txt"
# progress.txt may have grown by one line between the two reads only if something still runs: it must not differ
if ! diff "$RUNS/m4_sha_remote.txt" "$RUNS/m4_sha_local.txt"; then echo "FAIL: copies differ (above)"; exit 1; fi
echo "$(wc -l < "$RUNS/m4_sha_local.txt") files, every sha256 equal"
nlog=$(ls "$DEST"/b32_p*.log | wc -l)
[ "$nlog" -eq "$P" ] || { echo "FAIL: $nlog logs, expected $P"; exit 1; }

echo "== 4. totals and re-verification"
cd "$HERE"
read -r NLO NHI NCAND < <(python3 -I bounds.py 32 | sed 's/.*nlo=\([0-9]*\) nhi=\([0-9]*\).*N=\([0-9]*\).*/\1 \2 \3/')
python3 -I - "$DEST/pieces.txt" "$NLO" "$NHI" "$P" <<'PY'
import sys
rows = [tuple(map(int, l.split())) for l in open(sys.argv[1]) if l.strip()]
lo, hi, P = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
assert [r[0] for r in rows] == list(range(P)), "piece ids"
assert rows[0][1] == lo and rows[-1][2] == hi, "ends"
assert all(rows[i][2] + 1 == rows[i + 1][1] for i in range(P - 1)), "pieces not contiguous"
print(f"pieces cover [{lo}, {hi}] exactly")
PY
python3 -I sumlog.py --expect-cand "$NCAND" --roots "$RUNS/roots_b32.txt" "$DEST"/b32_p*.log | tee "$RUNS/sum_b32.txt"

echo "== 5. comparison with the frozen prediction"
python3 -I "$MODEL/compare32.py" "$RUNS/sum_b32.txt" | tee "$RUNS/compare_b32.out"
echo "$(date -u +%FT%TZ) collected (nothing removed on the M4)" >> "$RUNS/progress_ivory.txt"
