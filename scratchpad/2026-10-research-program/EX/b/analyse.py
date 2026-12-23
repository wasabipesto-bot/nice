"""Summarise permphase output: sums by Q, split by multiplicative period of b mod q."""
import math, re, sys
from math import gcd

def parse(fn):
    L = open(fn).read().strip().split('\n')
    out = []
    for i in range(0, len(L), 5):
        h, perq = L[i], L[i + 4]
        lab = h.split()[0]; b = int(re.search(r'b=(\d+)', h)[1]); M = int(re.search(r'M=(\d+)', h)[1])
        bias = float(re.search(r'bias=([\d.]+)', h)[1])
        pq = {int(a): float(c) for a, c in re.findall(r'(\d+):([\d.]+)', perq.split(':', 1)[1])}
        out.append((lab, b, M, bias, pq))
    return out

def order(b, q):
    if q == 1: return 1
    r, x = 1, b % q
    while x != 1 % q: x = x * b % q; r += 1
    return r

def nfrac(b, Q):  # off-congruence reduced fractions with q <= Q, gcd(q,b)=1
    return sum(sum(1 for p in range(q) if gcd(p, q) == 1) for q in range(1, Q + 1) if gcd(q, b) == 1 and (b - 1) % q)

for fn in sys.argv[1:]:
    print('==', fn)
    print('label    b  M  bias |  Q=20   Q=60  Q=200 | Q=e^(.1b): Q  sum  bench | share at Q=200 by ord_q(b): 2, 3-4, >=5')
    for lab, b, M, bias, pq in parse(fn):
        Qc = int(math.exp(0.1 * b))
        s = lambda Q: sum(v for q, v in pq.items() if q <= Q)
        bench = nfrac(b, Qc) * math.sqrt(math.pi / (4 * math.factorial(M)))
        tot = s(200)
        by = [0, 0, 0]
        for q, v in pq.items():
            r = order(b, q); by[0 if r == 2 else 1 if r <= 4 else 2] += v
        print(f"{lab:8s} {b} {M:2d} {bias:.3f} | {s(20):5.2f} {s(60):6.2f} {tot:6.2f} | {Qc:4d} {s(Qc):6.2f} {bench:6.2f} | "
              + ' '.join(f"{x / tot:.2f}" for x in by))
