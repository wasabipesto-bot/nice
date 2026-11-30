#!/bin/bash
# compare the C diagnostic mode with the Python reference on windows at the start, inside and at the end of the range
set -u
S=${1:?scratch dir}; shift
fail=0
for b in "$@"; do
  set -- $(python3 -I bounds.py $b | sed 's/.*nlo=\([0-9]*\) nhi=\([0-9]*\).*/\1 \2/'); lo=$1; hi=$2
  span=$((hi - lo)); w=$(( (b - 1) * 40000 ))
  for frac in 0 137 500 863 1000; do
    a=$(( lo + span / 1000 * frac )); z=$(( a + w ))
    if [ $frac -eq 1000 ]; then z=$hi; a=$(( hi - w )); fi
    rm -f $S/diag.log
    ./pcube${b}d $a $z $S/diag.log 2 13 2>/dev/null
    c=$(python3 -I - $S/diag.log <<'PY'
import sys
tot = {}; hist = None; csum = 0
for line in open(sys.argv[1]):
    p = line.split()
    if p[0] != "C": continue
    for x in p[6:]:
        k, v = x.split("=")
        if k in ("cls", "n0", "excalls"): continue
        if k == "hist":
            hv = list(map(int, v.split(","))); hist = hv if hist is None else [i + j for i, j in zip(hist, hv)]
        elif k == "csum": csum = (csum + int(v)) & ((1 << 64) - 1)
        else: tot[k] = tot.get(k, 0) + int(v)
print(" ".join(f"{k}={tot[k]}" for k in ("cand", "s0", "s1", "exact", "rep0", "repmax", "repother")) + f" csum={csum} d1={tot['d1']} hist={','.join(map(str, hist))}")
PY
)
    p=$(python3 -I slow.py $b $a $z)
    if [ "$c" = "$p" ]; then echo "b=$b window@$frac/1000 OK   $(echo "$c" | cut -c1-110)"; else echo "b=$b window@$frac/1000 DIFFER"; echo "  C : $c"; echo "  py: $p"; fail=1; fi
  done
done
exit $fail
