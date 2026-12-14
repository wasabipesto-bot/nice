# independent audit of the author's class-restricted run outputs (rd/ or rd65/)
import sys, os, glob
d = sys.argv[1]; num, den = int(sys.argv[2]), int(sys.argv[3])
LO, HI = 1000000, 1777778
s = bytearray([1]) * (HI + 1); s[0] = s[1] = 0
for i in range(2, int(HI ** .5) + 1):
    if s[i]: s[i*i::i] = bytearray(len(range(i*i, HI + 1, i)))
P = [M for M in range(LO, HI) if s[M]]
want = {9 * M + 1 for M in P}
seen = {}; nd = 0; bad = []; nfiles = 0; notend = []
for f in sorted(glob.glob(os.path.join(d, 'r_*.out'))):
    nfiles += 1
    lines = open(f).read().split('\n')
    if lines[-1] == '': lines = lines[:-1]
    if lines[-1] != 'RDIG-END': notend.append(f)
    for ln in lines[:-1]:
        if not ln.startswith('S '): bad.append((f, ln[:80])); continue
        p = ln.split()
        b = int(p[1]); kv = dict(x.split('=') for x in p[2:])
        m = b - 1
        C = max(9, -((-num * m) // den))
        if int(kv['C']) != C: bad.append(('C', b))
        if kv['und'] != '0' or kv['long'] != '0': bad.append(('undlong', b, kv))
        if b in seen: bad.append(('dup', b))
        seen[b] = (int(kv['n']), kv['chk'])
        nd += int(kv['n'])
print('primes in range', len(P), 'files', nfiles, 'not ending RDIG-END', notend)
print('bases seen', len(seen), 'missing', len(want - set(seen)), 'extra', len(set(seen) - want))
print('digits', nd, 'bad lines', len(bad), bad[:5])
print('min b', min(seen), 'max b', max(seen), 'largest prime', P[-1], 'smallest', P[0])
import json; json.dump({str(k): v for k, v in seen.items()}, open('author_%s.json' % os.path.basename(d.rstrip('/')), 'w'))
