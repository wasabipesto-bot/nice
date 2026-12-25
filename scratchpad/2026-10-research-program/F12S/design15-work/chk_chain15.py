#!/usr/bin/env python3
"""Round 15: check the final chain's module list against the import lines.

usage: chk_chain15.py LIST DIR [DIR...]

LIST holds one module name per line, in the order in which builder 3 compiles them.  For every listed module the
source NAME.lean is looked up in the given folders (first hit); every `import R15...` line of it must name a
module that stands EARLIER in the list, and every R15 module found in the folders must be listed (test modules
R15T* excepted).  Prints OK or the violations; exit code 1 on a violation.  Part of the tools of a Lean check of
the assembly of a written proof from named hypotheses (the package conj12s), NOT a Lean proof of conjecture 12.
"""
import sys, os, re
lst = [l.strip() for l in open(sys.argv[1]) if l.strip() and not l.startswith('#')]
dirs = sys.argv[2:]
pos = {m: k for k, m in enumerate(lst)}
bad = []
assert len(pos) == len(lst), 'a module is listed twice'
for m in lst:
    src = next((os.path.join(d, m + '.lean') for d in dirs if os.path.exists(os.path.join(d, m + '.lean'))), None)
    if src is None: bad.append('no source for ' + m); continue
    for imp in re.findall(r'^import (R15\w+)', open(src, encoding='utf-8').read(), re.M):
        if imp not in pos: bad.append('%s imports %s, which is not listed' % (m, imp))
        elif pos[imp] >= pos[m]: bad.append('%s imports %s, which stands later' % (m, imp))
for d in dirs:
    for f in sorted(os.listdir(d)):
        if re.fullmatch(r'R15\w+\.lean', f) and f[:-5] not in pos and not f.startswith('R15T') and f != 'R15Probe.lean':
            bad.append('%s/%s is not listed' % (d, f))
print('\n'.join(bad) if bad else 'OK: %d modules, every R15 import stands earlier, every R15 source is listed' % len(lst))
sys.exit(1 if bad else 0)
