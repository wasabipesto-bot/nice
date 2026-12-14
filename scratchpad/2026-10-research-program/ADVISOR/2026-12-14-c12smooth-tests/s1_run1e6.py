"""s1: smooth m in the finished all-digit run 100,001 <= b <= 10^6 (E lines = every digit with an end >= h ~ m/10,
exact; P lines = end-passing pairs; W lines = words through the digit-sum congruence).
Usage: python3 -I s1_run1e6.py 'GLOB' LO HI > out"""
import sys, os, glob, math
from array import array
from collections import defaultdict, Counter

N = 1_000_001
spf = array('i', [0]) * N
for i in range(2, N):
    if spf[i] == 0:
        for j in range(i, N, i):
            if spf[j] == 0:
                spf[j] = i

def fac(n):
    f = {}
    while n > 1:
        p = spf[n]; f[p] = f.get(p, 0) + 1; n //= p
    return f

def cls(m, x):
    g = math.gcd(x * x % m, m)
    t = pow(x, 3, m)
    if t > m // 2: t -= m
    return g, t

def kind(m):
    f = fac(m); P = max(f)
    ks = []
    if P ** 3 < m: ks.append('smooth13')       # largest prime factor < m^(1/3)
    if P ** 2 < m: ks.append('smooth12')
    if set(f) <= {2, 3}: ks.append('2a3b')
    if set(f) == {2}: ks.append('2a')
    if len(f) >= 5: ks.append('omega5')
    return ks, f

E = defaultdict(list)   # b -> [(x, side, end)]
pairs = defaultdict(list)
words = defaultdict(list)
for fn in sorted(glob.glob(sys.argv[1])):
    with open(fn) as fh:
        for ln in fh:
            if ln[0] == 'E':
                _, b, x, s, e = ln.split(); E[int(b)].append((int(x), s, int(e)))
            elif ln[0] == 'P':
                _, b, a, c, K, J = ln.split()[:6]; pairs[int(b)].append((int(a), int(c), int(K), int(J)))
            elif ln[0] == 'W':
                p = ln.split(); words[int(p[1])].append(p[2:])

groups = defaultdict(list)
LO, HI = int(sys.argv[2]), int(sys.argv[3])
allb = [b for b in range(LO, HI) if b % 5 != 1]
for b in allb:
    m = b - 1
    ks, f = kind(m)
    groups['all'].append(b)
    for k in ks: groups[k].append(b)
    if not ks: groups['nonsmooth13'].append(b)

print('# group, bases, bases with an end >= m/10 (E line with end >= ceil(m/10)), fraction; pairs; words')
for k in ['all', 'nonsmooth13', 'smooth12', 'smooth13', '2a3b', '2a', 'omega5']:
    bs = groups[k]
    n10 = sum(1 for b in bs if any(e >= math.ceil((b - 1) / 10) for _, _, e in E[b]))
    np_ = sum(len(pairs[b]) for b in bs); nw = sum(len(words[b]) for b in bs)
    nb_p = sum(1 for b in bs if pairs[b])
    print(f'{k:12s} bases {len(bs):7d}  long>=m/10 in {n10:6d} ({n10/len(bs):.4f})  pairs {np_:6d} in {nb_p} bases  words {nw}')

print('\n# smooth13 bases: every E line (end >= h or pass-2 cut), with class (g, tau = x^3 mod m centred), end/m')
cc = Counter()
for b in groups['smooth13']:
    m = b - 1
    if not E[b]: continue
    f = fac(m)
    fs = '*'.join(f'{p}^{e}' if e > 1 else str(p) for p, e in sorted(f.items()))
    for x, s, e in sorted(E[b]):
        g, t = cls(m, x)
        cc[(g, t)] += 1
        print(f'E b={b} m={fs} x={x} {s}={e} end/m={e/m:.4f} g={g} tau={t} x/m={x/m:.5f}')
    for a, c, K, J in pairs[b]:
        print(f'P b={b} a={a} c={c} K={K} J={J} cls_a={cls(m,a)} cls_c={cls(m,c)}')
    for w in words[b]:
        print('W', b, *w)
print('\n# smooth13 class counts of long digits:', sorted(cc.items(), key=lambda z: -z[1])[:40])

print('\n# 2a3b and 2a bases in range: m, number of E lines, max end/m')
for b in groups['2a3b']:
    m = b - 1
    mx = max((e for _, _, e in E[b]), default=0)
    print(f'b={b} m={fac(m)} E={len(E[b])} maxend/m={mx/m:.4f} pairs={len(pairs[b])}')

print('\n# max end/m among E lines by group (only bases with an E line)')
for k in ['nonsmooth13', 'smooth12', 'smooth13', 'omega5']:
    vals = sorted((max(e for _, _, e in E[b]) / (b - 1), b) for b in groups[k] if E[b])
    if vals:
        print(k, 'n', len(vals), 'max', f'{vals[-1][0]:.4f}', 'at', vals[-1][1], 'median', f'{vals[len(vals)//2][0]:.4f}')
