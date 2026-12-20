# PR 132 referee B. (1) validate ./ends against elines (random 400 lines, exact J/K values);
# (2) every elines entry with x^3 = +-8 (mod 2m): does m have an odd t >= 7 with 2t | m?  report max m/t^2;
# (3) completeness at 60 random bases: LONG lines of ./ends == elines entries with x^3 = +-8 (mod 2m).
import random, subprocess, collections
random.seed(132)
L = [l.split() for l in open('elines_1001_1e6.txt') if l.startswith('E ')]
print('elines entries', len(L))
# (1)
samp = random.sample(L, 400); bad = 0
for _, b, x, side, v in samp:
    m = int(b) - 1
    out = subprocess.run(['./ends', '-x', str(m), x], capture_output=True, text=True).stdout.split()
    J = int(out[2][2:]); K = int(out[3][2:])
    got = J if side == 'J' else K
    if got != int(v): bad += 1; print('MISMATCH', b, x, side, v, got)
print('(1) sampled 400, mismatches', bad)
# (2)
hits = []; byb = collections.defaultdict(set)
for _, b, x, side, v in L:
    m = int(b) - 1; x = int(x)
    c = pow(x, 3, 2 * m)
    if c in (8 % (2 * m), (-8) % (2 * m)):
        byb[m].add((x, side, int(v)))
        h = m // 2 if m % 2 == 0 else 0
        while h and h % 2 == 0: h //= 2
        ts = [t for t in range(7, int(h ** 0.5) + 2, 2) if h % t == 0] + [h // t for t in range(1, int(h ** 0.5) + 2, 2) if h and h % t == 0 and h // t >= 7]
        if ts:
            hits.append((m, x, side, int(v), min(ts), m / min(ts) ** 2))
print('(2) entries with x^3=+-8 mod 2m:', sum(len(s) for s in byb.values()), 'at', len(byb), 'bases')
print('    of which m has odd t>=7, 2t|m:', len(hits))
hits.sort(key=lambda h: -h[5])
for h in hits[:15]: print('    m=%d x=%d %s=%d t_min=%d m/t^2=%.3f' % h)
open('elines_hits.txt', 'w').write(''.join('m=%d x=%d %s=%d t_min=%d m/t^2=%.4f\n' % h for h in hits))
# (3)
bases = random.sample(sorted(byb), 30) + random.sample([m for m in range(2000, 1000000) if m % 5 and m not in byb and m % 2 == 0], 30)
bad3 = 0
for m in bases:
    out = subprocess.run(['./ends', str(m)], capture_output=True, text=True).stdout
    got = set()
    for l in out.splitlines():
        if l.startswith('LONG'):
            d = dict(kv.split('=') for kv in l.split()[1:])
            got.add(int(d['x']))
    exp = {x for (x, s, v) in byb.get(m, set())}
    if got != exp: bad3 += 1; print('(3) DIFF m', m, sorted(got), sorted(exp))
print('(3) bases compared', len(bases), 'differences', bad3)
