#!/usr/bin/env python3
"""analyse.py OUT... : compare exact ends with the claims (O: <= E-1; S, K: <= U-1)."""
import sys, collections
viol = []; mx = collections.defaultdict(lambda: (0.0, None)); primes = set(); n = 0
for fn in sys.argv[1:]:
    for line in open(fn):
        f = line.split()
        if len(f) < 8: continue
        M, x, J, K, L, E, U = map(int, f[:7]); tag = f[7]; m = 3 * M; n += 1; primes.add(M)
        kind = tag[-1]
        bound = E - 1 if kind == 'O' else U - 1
        if J > bound or K > bound: viol.append(line.strip())
        grp = tag[:-1].replace('+', '').replace('-', '') if not tag.startswith('rand') else 'rand'
        for v in (J, K):
            if v / m > mx[grp][0]: mx[grp] = (v / m, (M, x))
print('lines %d, primes %d (M from %d to %d), violations %d' % (n, len(primes), min(primes), max(primes), len(viol)))
for v in viol[:30]: print('VIOLATION', v)
top = sorted(mx.items(), key=lambda kv: -kv[1][0])
for g, (r, w) in top[:12]: print('  largest end/m %-12s %.5f at %s' % (g, r, w))
o = max((r for g, (r, w) in mx.items() if not g.startswith('3|(1;')), default=0)
print('largest end/m outside S: %.5f' % o)
