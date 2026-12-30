#!/usr/bin/env python3
# Second FAM audit (own): every set_option line in code of the named files, old tree and new tree, with value and
# the first declaration it governs (scan.py's reading). usage: setopt_pairs.py OLD_SRC NEW_SRC FILE...
import sys
src = open(__file__.replace('setopt_pairs.py', 'scan.py')).read().split('def tree(src):')[0]
ns = {}
exec(src, ns)
for f in sys.argv[3:]:
    for tag, root in (('old', sys.argv[1]), ('new', sys.argv[2])):
        hits, lines, cls, starts = ns['scan'](root + '/' + f)
        out = []
        for h in hits:
            if h[0] == 'set_option' and h[1] == 'code':
                o, v, sc, d = ns['set_option_info'](lines, cls, starts, h[2])
                first = d.split(', ')[0] if d else '-'
                out.append(f'{h[2]}:{o}={v}:{first}')
        print(tag, f, len(out), ' '.join(out))
