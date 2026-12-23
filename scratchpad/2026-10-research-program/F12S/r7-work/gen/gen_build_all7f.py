#!/usr/bin/env python3
"""Leg F-AUD7 (round 7, builder F): add round 7 to builder D's round-6 build script (r6-work/pkg/build-all.sh,
updated 19:25 UTC). R7/*.lean = the 44 modules of pkg/MANIFEST-R7.txt in its order (unmodified copies of
~/research/f12s-r6/src/), compiled after D's round-6 tail (F12S.Remaining12 R6Link F12S.Remaining12M3 R6CheckM3), then F12S.Remaining13.
Supersedes builder E's gen_build_all7.py (18:20 UTC), whose module list predated the rows and R7M3.
Usage: gen_build_all7f.py <round-6 build-all.sh> <manifest_R7M3.tsv> <manifest_R6M3.tsv> <out>"""
import sys
base, t7, t6, out = sys.argv[1:5]
six = {l.split('\t')[0] for l in open(t6) if l.strip()}
order = [l.split('\t')[0] for l in open(t7) if l.strip() and l.split('\t')[0] not in six]
assert len(order) == 44 and order[-1] == 'R7M3'
r7 = ' '.join(order + ['R7Link'])
r7v = r7 + ' R7CheckAll'
s = open(base).read()
assert s.count(' F12S.Remaining12 R6Link F12S.Remaining12M3 R6CheckM3 Check ') == 1
s = s.replace(' R6CheckM3 Check ', ' R6CheckM3 %s F12S.Remaining13 R7CheckAll Check ' % r7, 1)
assert s.count('\nR6="') == 1
s = s.replace('\nR6="', '\nR7=" %s "\nR6="' % r7v, 1)
old = '''    *" $m "*) src="R6/$m.lean"; out="build/$m.olean" ;;'''
assert s.count(old) == 1
s = s.replace(old, old + '''
    *) case "$R7" in
    *" $m "*) src="R7/$m.lean"; out="build/$m.olean" ;;''', 1)
old2 = '''  esac ;;
  esac ;;
  esac'''
assert s.count(old2) == 1
s = s.replace(old2, old2 + ' ;;\n  esac', 1)
s = s.replace('# Usage (in the package', '''# ROUND 7 (DRAFT, updated 2026-12-23 by builder F, legs F-AUD7 and the audit's D1/D2/D5; on D's round-6 script of 20:05 UTC):
# after R6CheckM3, R7/*.lean = the 44 modules of F12S/r7-work/pkg/MANIFEST-R7.txt in that order (unmodified copies of
# ~/research/f12s-r6/src/; R7M3 last, it needs R6M3), then F12S/Remaining13.lean (r7-work/pkg/F12S/). Kernel-heavy:
# R7Lines9_0 (83 s, 7.8 GB), R7Lines9_1 (42 s), R7Tabs9A/B (30-38 s), R7Data9 (55 s). Then R7Link (the link to the
# package's fields) and, after F12S.Remaining13, R7CheckAll (axioms, tested at the end). Copy step: all R7 sources
# from F12S/r7-work/src/ (the one source of record; R7Data9, R7Tables9 moved there 2026-12-23, sha256 unchanged).
#
# Usage (in the package''', 1)
old3 = 'echo "build-all.sh end'
assert s.count(old3) == 1
s = s.replace(old3, '''# audit defect D2 of round 7: the axioms of the rounds' results (R7Link 4 lines, R7CheckAll 48 lines), each a
# subset of [propext, Classical.choice, Quot.sound]; never Lean.ofReduceBool or Lean.trustCompiler
AXCHECKS="R7Link:4 R7CheckAll:48"
if [ $status -eq 0 ]; then
  for pc in $AXCHECKS; do
    f=${pc%%:*}; want=${pc##*:}
    n=$(grep -c "axioms" "logs-all/$f.log")
    ok=$(grep -cE 'depends on axioms: \\[(propext|Classical\\.choice|Quot\\.sound)(, (propext|Classical\\.choice|Quot\\.sound))*\\]$|does not depend on any axioms' "logs-all/$f.log")
    echo "--- $f axioms: $ok of $n lines standard (expected $want of $want)"
    grep "axioms" "logs-all/$f.log"
    [ "$ok" -eq "$want" ] && [ "$n" -eq "$want" ] || status=5
  done
fi
''' + old3, 1)
open(out, 'w').write(s)
print(len(order), 'R7 modules')
