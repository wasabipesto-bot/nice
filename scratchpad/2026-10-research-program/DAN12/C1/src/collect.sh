#!/bin/bash
# Collect the base-30 run from the M4 once it has finished, check it, total it, and only then clean up the M4.
# Run on ivory:  bash /home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C8/src/collect.sh
# Steps (any failure stops the script before the M4 is touched):
#  1. the M4's progress file says "all done" and every one of the 60 pieces ended rc=0; no pairs30 process is left
#  2. every .err file holds only the program's start line(s) (no MISMATCH / exact: / hit buffer / log holds ...)
#  3. copy the logs to runs/m4/ and compare every file with the M4's copy by sha256, file by file
#  4. pieces.txt covers [nlo, nhi] of bounds.py exactly; sumlog.py totals the 60 logs, checks the candidate total
#     against the exact count, re-verifies every listed level-0/1 root with Python integers, prints the level table
#  5. remove ~/claude/runs/pairs-1201 on the M4 and confirm that no counter process is left there
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
RUNS="$HERE/../runs"
DEST="$RUNS/m4"
M4=justin@mayalaran
RDIR=claude/runs/pairs-1201
SSH="ssh -o BatchMode=yes -o ConnectTimeout=20"
retry() { local i; for i in 1 2 3 4 5; do if "$@"; then return 0; fi; echo "(retry $i: $*)" >&2; sleep 5; done; return 1; }

echo "== 1. progress on the M4"
retry $SSH $M4 "cat ~/$RDIR/logs/progress.txt" > "$RUNS/m4_progress.txt"
tail -3 "$RUNS/m4_progress.txt"
grep -q ' all done$' "$RUNS/m4_progress.txt" || { echo "NOT DONE: no 'all done' line"; exit 1; }
ok=$(grep -cE ' piece [0-9]+ rc=0$' "$RUNS/m4_progress.txt" || true)
bad=$(grep -E ' piece [0-9]+ rc=' "$RUNS/m4_progress.txt" | grep -vc ' rc=0$' || true)
[ "$ok" -ge 60 ] && [ "$bad" -eq 0 ] || { echo "FAIL: $ok pieces rc=0, $bad pieces with another rc"; exit 1; }
procs=$(retry $SSH $M4 "ps -Ao pid,comm" | awk '$2 ~ /pairs30$/ {print $1}')
[ -z "$procs" ] || { echo "FAIL: pairs30 still running on the M4: $procs"; exit 1; }
echo "all 60 pieces rc=0, no pairs30 process"

echo "== 2. error files"
retry $SSH $M4 "cat ~/$RDIR/logs/b30_p*.err" > "$RUNS/m4_err_all.txt"
if grep -v '^base 30: ' "$RUNS/m4_err_all.txt"; then echo "FAIL: unexpected lines in .err files (above)"; exit 1; fi
echo "$(wc -l < "$RUNS/m4_err_all.txt") start lines, nothing else"

echo "== 3. copy and compare"
mkdir -p "$DEST"
retry scp -q -o BatchMode=yes "$M4:$RDIR/logs/*" "$DEST/"
retry $SSH $M4 "cd ~/$RDIR/logs && shasum -a 256 *" | sort -k2 > "$RUNS/m4_sha_remote.txt"
(cd "$DEST" && sha256sum *) | sed 's/  \*\?/  /' | sort -k2 > "$RUNS/m4_sha_local.txt"
if ! diff "$RUNS/m4_sha_remote.txt" "$RUNS/m4_sha_local.txt"; then echo "FAIL: copies differ (above)"; exit 1; fi
echo "$(wc -l < "$RUNS/m4_sha_local.txt") files, every sha256 equal"
nlog=$(ls "$DEST"/b30_p*.log | wc -l)
[ "$nlog" -eq 60 ] || { echo "FAIL: $nlog logs, expected 60"; exit 1; }

echo "== 4. totals and re-verification"
cd "$HERE"
read -r NLO NHI NCAND < <(python3 -I bounds.py 30 | sed 's/.*nlo=\([0-9]*\) nhi=\([0-9]*\).* N=\([0-9]*\).*/\1 \2 \3/')
python3 -I - "$DEST/pieces.txt" "$NLO" "$NHI" <<'PY'
import sys
rows = [tuple(map(int, l.split())) for l in open(sys.argv[1]) if l.strip()]
lo, hi = int(sys.argv[2]), int(sys.argv[3])
assert [r[0] for r in rows] == list(range(60)), "piece ids"
assert rows[0][1] == lo and rows[-1][2] == hi, "ends"
assert all(rows[i][2] + 1 == rows[i + 1][1] for i in range(59)), "pieces not contiguous"
print(f"pieces cover [{lo}, {hi}] exactly")
PY
python3 -I sumlog.py --expect-cand "$NCAND" --roots "$RUNS/roots_b30.txt" "$DEST"/b30_p*.log | tee "$RUNS/sum_b30.txt"

echo "== 5. clean up the M4"
retry $SSH $M4 "rm -rf ~/$RDIR && ls ~/claude/runs | grep -c pairs-1201 || true; ps -Ao pid,comm | awk '\$2 ~ /pairs30\$/'" > "$RUNS/m4_cleanup.txt"
cat "$RUNS/m4_cleanup.txt"
if [ "$(head -1 "$RUNS/m4_cleanup.txt")" = "0" ] && [ "$(wc -l < "$RUNS/m4_cleanup.txt")" -eq 1 ]; then
  echo "M4: ~/$RDIR removed, no pairs30 process left"
else
  echo "CHECK: M4 cleanup output unexpected (above)"; exit 1
fi
echo "$(date -u +%FT%TZ) collected" >> "$RUNS/progress_ivory.txt"
