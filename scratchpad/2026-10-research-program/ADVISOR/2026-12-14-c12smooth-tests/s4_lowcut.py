"""s4: analyse the low-cut runs (bridge_e: E lines = every digit with an end >= the cut, exact).
Usage: python3 -I s4_lowcut.py FILE CUTDEN [detail] > out
Per base: largest prime factor, max end/m, max end/sqrt(m ln m), digits with end >= m/20 and >= m/10;
for every digit with end >= m/20 (or the base's longest), its class: g = gcd(x^2, m), tau = x^3 mod m centred,
and the least height q*|q x^3 mod m| over q <= 64."""
import sys, math
from collections import defaultdict, Counter

def fac(n):
    f, d = {}, 2
    while d * d <= n:
        while n % d == 0: f[d] = f.get(d, 0) + 1; n //= d
        d += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

def cen(v, m):
    v %= m
    return v - m if v > m // 2 else v

def height(x, m):
    best = None
    for q in range(1, 65):
        t = cen(q * pow(x, 3, m), m)
        h = q * abs(t)
        if best is None or h < best[0]: best = (h, q, t)
    return best

fn, den = sys.argv[1], int(sys.argv[2]); detail = len(sys.argv) > 3
E = defaultdict(list); bases = []
for ln in open(fn):
    p = ln.split()
    if not p: continue
    if p[0] == 'E': E[int(p[1])].append((int(p[2]), p[3], int(p[4])))
    elif p[0] == 'S': bases.append(int(p[1]))
rows = []
cls20 = Counter()
for b in bases:
    m = b - 1; f = fac(m); P = max(f)
    es = E[b]
    mx = max((e for _, _, e in es), default=0)
    n20 = sorted({x for x, _, e in es if e >= m / 20}); n10 = sorted({x for x, _, e in es if e >= m / 10})
    rows.append((b, m, f, P, mx, n20, n10))
    for x in n20:
        g = math.gcd(x * x % m, m); h = height(x, m)
        cls20[(g, h[1], h[2])] += 1
fs = lambda f: '*'.join(f'{p}^{e}' if e > 1 else str(p) for p, e in sorted(f.items()))
print(f'# file {fn}, cut m/{den}; bases {len(rows)}')
mxs = sorted(r[4] / r[1] for r in rows)
sq = sorted(r[4] / math.sqrt(r[1] * math.log(r[1])) for r in rows if r[4])
print(f'# max end/m: max {mxs[-1]:.4f} median {mxs[len(mxs)//2]:.4f}; bases with no end >= cut: {sum(1 for r in rows if not r[4])}')
if sq: print(f'# max end/sqrt(m ln m) (bases with an end >= cut): n {len(sq)} median {sq[len(sq)//2]:.2f} max {sq[-1]:.2f}')
print(f'# bases with a digit end >= m/20: {sum(1 for r in rows if r[5])}; >= m/10: {sum(1 for r in rows if r[6])}')
print('# classes (g, q, q*x^3 mod m) of digits with an end >= m/20:', sorted(cls20.items(), key=lambda z: -z[1])[:30])
for b, m, f, P, mx, n20, n10 in rows:
    if detail or n20 or mx / m >= 0.04:
        xs = sorted(es for es in E[b] if es[2] == mx)
        x = xs[0][0] if xs else 0
        h = height(x, m) if x else None
        g = math.gcd(x * x % m, m) if x else 0
        print(f'b={b} m={fs(f)} P(m)={P} logP/logm={math.log(P)/math.log(m):.3f} maxend/m={mx/m:.4f} '
              f'maxend/sqrt(mlnm)={mx/math.sqrt(m*math.log(m)):.2f} longest x={x} ({xs[0][1] if xs else "-"}) g={g} '
              f'(q,qx^3)={h[1:] if h else None} n20={len(n20)} n10={len(n10)}')
