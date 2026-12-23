#!/usr/bin/env python3
"""Leg 16 preparation (builder B): the package build script with round 6 added (DRAFT; not applied).

Round 6's files go into the package unmodified as flat top-level modules in a folder `R6/` (as `Lumen/` and
`Generated/`; no import is renamed, so every file keeps its sha256 from `F12S/r6-work/src/`), compiled after
`F12S.Remaining11` in dependency order (from their `import` lines), then `F12S.Remaining12`. Test copies
(`R6Remaining12`) are excluded. Usage: gen_build_all.py <package build-all.sh> <r6 src dir> <out>"""
import re, os, sys
base, srcdir, out = sys.argv[1:4]
mods = {f[:-5] for f in os.listdir(srcdir) if f.startswith('R6') and f.endswith('.lean')} - {'R6Remaining12'}
deps = {m: re.findall(r'^import (\S+)', open(os.path.join(srcdir, m + '.lean')).read(), re.M) for m in mods}
order, seen = [], set()
def visit(m):
    if m in seen or m not in mods: return
    seen.add(m)
    for d in deps[m]: visit(d)
    order.append(m)
for m in sorted(mods): visit(m)
s = open(base).read()
r6 = ' '.join(order)
s = s.replace('F12S.Remaining11 Check ', 'F12S.Remaining11 %s F12S.Remaining12 Check ' % r6, 1)
assert r6 in s
s = s.replace('GENERATED=" MixedLedger OddCert "', 'GENERATED=" MixedLedger OddCert "\nR6=" %s "' % r6, 1)
s = s.replace('''    *" $m "*) src="Generated/$m.lean"; out="build/$m.olean" ;;''',
              '''    *" $m "*) src="Generated/$m.lean"; out="build/$m.olean" ;;
    *) case "$R6" in
    *" $m "*) src="R6/$m.lean"; out="build/$m.olean" ;;''', 1)
s = s.replace('''       else src="$(echo $m | tr . /).lean"; out="build/$(echo $m | tr . /).olean"; fi ;;
  esac ;;
  esac''', '''       else src="$(echo $m | tr . /).lean"; out="build/$(echo $m | tr . /).olean"; fi ;;
  esac ;;
  esac ;;
  esac''', 1)
s = s.replace('# Usage (in the package', '# ROUND 6 (DRAFT, leg 16 preparation): R6/*.lean (round 6, flat modules, unmodified copies of\n# F12S/r6-work/src/) and F12S/Remaining12.lean are compiled after F12S.Remaining11.\n#\n# Usage (in the package', 1)
open(out, 'w').write(s)
print(len(order), 'R6 modules')
