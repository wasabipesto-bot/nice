#!/usr/bin/env python3
"""Leg 10 preparation (round 7, builder E): add round 7 to builder B's round-6 build-script draft (DRAFT; not applied).

Round 7's files go into the package unmodified as flat top-level modules in a folder `R7/` (as B proposes for `R6/`),
compiled after `F12S.Remaining12` in dependency order (from their `import` lines), then `F12S.Remaining13`. Test
copies (`R7Remaining13`) are excluded. The module list must be regenerated at leg 10 proper.
Usage: gen_build_all7.py <round-6 build-all.sh draft> <r7 src dir> <out>"""
import re, os, sys
base, srcdir, out = sys.argv[1:4]
mods = {f[:-5] for f in os.listdir(srcdir) if f.startswith('R7') and f.endswith('.lean')} - {'R7Remaining13', 'R7CheckRemaining13'}
deps = {m: re.findall(r'^import (\S+)', open(os.path.join(srcdir, m + '.lean')).read(), re.M) for m in mods}
order, seen = [], set()
def visit(m):
    if m in seen or m not in mods: return
    seen.add(m)
    for d in deps[m]: visit(d)
    order.append(m)
for m in sorted(mods): visit(m)
s = open(base).read()
r7 = ' '.join(order)
assert s.count('F12S.Remaining12 Check ') == 1
s = s.replace('F12S.Remaining12 Check ', 'F12S.Remaining12 %s F12S.Remaining13 Check ' % r7, 1)
assert s.count('\nR6="') == 1
s = s.replace('\nR6="', '\nR7=" %s "\nR6="' % r7, 1)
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
s = s.replace('# Usage (in the package', '# ROUND 7 (DRAFT, leg 10 preparation): R7/*.lean (round 7, flat modules, unmodified copies of\n# F12S/r7-work/src/) and F12S/Remaining13.lean are compiled after F12S.Remaining12.\n#\n# Usage (in the package', 1)
open(out, 'w').write(s)
print(len(order), 'R7 modules:', r7)
