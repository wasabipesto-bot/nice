#!/bin/bash
# Compare pairs.c's diagnostic build with the Python reference slow.py on windows at the start, inside and at the
# end of the range. usage: diagcheck.sh SCRATCHDIR BINDIR BASE [BASE ...]   (run from src/)
# Each window: about 2 x 40,000 candidates. Prints OK / DIFFER per window; exit status 1 on any difference.
# A BASE argument of the form B:A:Z checks the single window [A, Z] of base B instead (e.g. around known roots).
set -u
S=${1:?scratch dir}; BIN=${2:?bin dir}; shift 2
fail=0
for arg in "$@"; do
  b=${arg%%:*}
  set -- $(python3 -I bounds.py $b | sed 's/.*nlo=\([0-9]*\) nhi=\([0-9]*\).*/\1 \2/'); lo=$1; hi=$2
  span=$((hi - lo)); w=$(( (b - 1) * 40000 ))
  fracs="0 137 500 863 1000"; [ "$arg" != "$b" ] && fracs=custom
  for frac in $fracs; do
    if [ $frac = custom ]; then a=$(echo $arg | cut -d: -f2); z=$(echo $arg | cut -d: -f3);
    else a=$(( lo + span / 1000 * frac )); z=$(( a + w )); fi
    if [ $frac = 1000 ]; then z=$hi; a=$(( hi - w )); fi
    rm -f $S/diag$b.log
    if ! $BIN/pairs${b}d $a $z $S/diag$b.log 2 13 2>$S/diag$b.err; then echo "b=$b window@$frac C run failed: $(cat $S/diag$b.err)"; fail=1; continue; fi
    c=$(python3 -I - $S/diag$b.log <<'PY'
import sys
tot = {}; vec = {}; csum = 0
for line in open(sys.argv[1]):
    p = line.split()
    if p[0] != "C": continue
    for x in p[6:]:
        k, v = x.split("=")
        if k in ("cls", "n0", "excalls"): continue
        if k in ("lev", "maxp"):
            hv = list(map(int, v.split(","))); vec[k] = hv if k not in vec else [i + j for i, j in zip(vec[k], hv)]
        elif k == "csum": csum = (csum + int(v)) & ((1 << 64) - 1)
        else: tot[k] = tot.get(k, 0) + int(v)
print(" ".join(f"{k}={tot[k]}" for k in ("cand", "s0", "s1", "pb")) + f" csum={csum} lev={','.join(map(str, vec['lev']))} maxp={','.join(map(str, vec['maxp']))}")
PY
)
    p=$(python3 -I slow.py $b $a $z)
    if [ "$c" = "$p" ]; then echo "b=$b window@$frac/1000 [$a,$z] OK  $c"; else echo "b=$b window@$frac/1000 [$a,$z] DIFFER"; echo "  C : $c"; echo "  py: $p"; fail=1; fi
  done
done
exit $fail
