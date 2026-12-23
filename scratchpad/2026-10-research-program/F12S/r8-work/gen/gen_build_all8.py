#!/usr/bin/env python3
"""Leg F-INT8 (round 8, builder F): add round 8 (track S) to round 7's build script draft (r7-work/pkg/build-all.sh).
R8S/*.lean = the modules of pkg/MANIFEST-R8.txt in its order (unmodified copies of ~/research/f12s-r6/src/),
compiled after F12S.Remaining13, then F12S.Remaining14. DRAFT: legs S3, S8 (T2), S9 are open; regenerate then.
Usage: gen_build_all8.py <round-7 build-all.sh> <gen/man/order8.tsv> <out>"""
import sys
base, t8, out = sys.argv[1:4]
order = [l.split('\t')[0] for l in open(t8) if l.strip()]
r8 = ' '.join(order + ['R8SLink'])
r8v = r8 + ' R8SCheckAll'
s = open(base).read()
assert s.count(' F12S.Remaining13 R7CheckAll Check ') == 1
s = s.replace(' F12S.Remaining13 R7CheckAll Check ', ' F12S.Remaining13 R7CheckAll %s F12S.Remaining14 R8SCheckAll Check ' % r8, 1)
assert s.count('\nR7="') == 1
s = s.replace('\nR7="', '\nR8S=" %s "\nR7="' % r8v, 1)
old = '''    *" $m "*) src="R7/$m.lean"; out="build/$m.olean" ;;'''
assert s.count(old) == 1
s = s.replace(old, old + '''
    *) case "$R8S" in
    *" $m "*) src="R8S/$m.lean"; out="build/$m.olean" ;;''', 1)
old2 = '''  esac ;;
  esac ;;
  esac ;;
  esac'''
assert s.count(old2) == 1
s = s.replace(old2, old2 + ' ;;\n  esac', 1)
s = s.replace('# Usage (in the package', '''# ROUND 8 (DRAFT, builder F, leg F-INT8): R8S/*.lean = the %d modules of F12S/r8-work/pkg/MANIFEST-R8.txt in that order
# (unmodified copies of ~/research/f12s-r6/src/; track S, the field c12_55s), then F12S/Remaining14.lean
# (r8-work/pkg/F12S/); R8SLink after the modules, R8SCheckAll (axioms, tested) after F12S.Remaining14. Copy step:
# all R8S sources from F12S/r8-work/src/ (the one source of record). Provisional until legs S3, S8 (T2), S9 are DONE (R8SRanks, R8SExtract have no olean yet).
#
# Usage (in the package''' % len(order), 1)
assert s.count('AXCHECKS="R7Link:4 R7CheckAll:48"') == 1
s = s.replace('AXCHECKS="R7Link:4 R7CheckAll:48"', 'AXCHECKS="R7Link:4 R7CheckAll:48 R8SLink:2 R8SCheckAll:43"', 1)
open(out, 'w').write(s)
print(len(order), 'R8S modules')
