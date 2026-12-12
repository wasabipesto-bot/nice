"""Reduction B, composite branch (answer 2's lifted variant): b with composite p = b - 1, d = p (odd) or 2p (even),
R = (B-1)(1+B^m)/d, C_i -> C_i + p L_i with lifts L_i uniform mod 4p (seeded), marginals from (34) with the
cube law (27)/(31), Fact-2 state strings, exact limiting map by reductionB_engine; rank, residual, affine solution.
Usage: reductionB_composite.py b m seed"""
import sys, os, math, itertools, random, time
from fractions import Fraction as Fr
from math import gcd
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from reductionB_engine import limiting_map
from reductionB_interior import ulaw
b, m, seed = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
ts0 = time.time()
p = b - 1; d = p if p % 2 else 2 * p; q = b; K0 = 10 ** 6
assert m % (2 * (p - 1)) == 0
random.seed(seed)
TS = 10 ** 8 * 100 * (q - 1)
r = [109 * ((j * j) % 37) + (j ** 3) % 37 for j in range(q)]
tnum0 = [15 * TS // 100 + 12 * TS // 100 * j // (q - 1) + r[j] * (TS // 10 ** 8) for j in range(q)]
forms = [c for k in (1, 2, 3) for c in itertools.combinations_with_replacement(range(q), k)]
sums = sorted(sum(tnum0[j] for j in f) for f in forms)
print(f"b={b} p={p} d={d} m={m}: offsets t1={tnum0[0]/TS}, z={tnum0[-1]/TS:.6f}, 3-sums distinct: {min(y-x for x,y in zip(sums,sums[1:])) > 0}", flush=True)
t0 = [Fr(x, TS) for x in tnum0]; t1, z = t0[0], t0[-1]
u = ulaw(b, True)
Abar = [Fr(5, b) - 3 * u[0]] + [(Fr(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
As0 = Abar[0] / (2 * (1 - t1)); Astar = [As0] + [(1 - As0) / (p - 1)] * (p - 1)
Ap = [(Abar[c] - (1 + t1 - z) * Astar[c]) / (z - t1) for c in range(p)]
w = [(t0[j + 1] - t0[j]) / (z - t1) for j in range(p)]
A = [[Ap[c] + (Fr(1 if c == j else 0) - w[c]) / 10 for c in range(p)] for j in range(p)]
thr = Fr(1, 2 * (p - 1)); mn = min(min(Astar), min(min(x) for x in A))
print(f"  interior: min entry*p {float(mn*p):.4f} vs {float(thr*p):.4f}: {'holds' if mn > thr else 'FAILS'}", flush=True)
def state_string(v):
    lam = [(2 * (p - 1) * v[a] - 1) / (p - 2) for a in range(p)]
    M0 = m // (2 * (p - 1)); raw = [M0 * x for x in lam]; n = [math.floor(x) for x in raw]
    rem = M0 - sum(n)
    for a in sorted(range(p), key=lambda a: (-(raw[a] - n[a]), a))[:rem]: n[a] += 1
    s = []
    for a in range(p):
        Wa = []
        for rr in range(p):
            if rr != a: Wa += [a, rr]
        s += Wa * n[a]
    if p % 2: c = [(pow(2, -1, p) * x) % p for x in s]     # square residue 2c (d = p)
    else: c = list(s)                                    # square residue c (d = 2p)
    c[-1] = (c[-1] - sum(c)) % p
    return c
states = [state_string(Astar)] + [state_string(A[j]) for j in range(p)] + [state_string(Astar)]
dd = [[0] * (q + 1) for _ in range(m)]
for j in range(1, q + 1):
    acc = 0
    for i in range(m):
        acc += states[j][i] - states[j - 1][i]; dd[i][j] = acc % p
L = [random.randrange(4 * p) for _ in range(m)]
Dm = [[-p * K0 + dd[i][j + 1] for j in range(q)] for i in range(m)]
Cm = [p * K0 + (states[0][i] - (sum(dd[i - 1][1:]) if i >= 1 else 0)) % p + p * L[i] for i in range(m)]
Hc = (-(sum(Cm) + sum(map(sum, Dm)))) % p
eng = limiting_map(b, d, m, Cm, Dm, Hc, d * d, tnum0, TS, log=lambda s: print("   engine:", s, flush=True))
N = [eng[2]['N'][c] + eng[3]['N'][c] for c in range(b)]
J = [[eng[2]['J'][c][j] + eng[3]['J'][c][j] for j in range(q)] for c in range(b)]
target = Fr(5 * (m + 1), b); n_u = q - 1
rows = [[J[c][j] for j in range(n_u)] + [target - N[c]] for c in range(b - 1)]
rank = 0; piv = []
for col in range(n_u):
    pr = next((r_ for r_ in range(rank, len(rows)) if rows[r_][col] != 0), None)
    if pr is None: continue
    rows[rank], rows[pr] = rows[pr], rows[rank]; pv = rows[rank][col]; rows[rank] = [x / pv for x in rows[rank]]
    for r_ in range(len(rows)):
        if r_ != rank and rows[r_][col] != 0:
            f = rows[r_][col]; rows[r_] = [x - f * y for x, y in zip(rows[r_], rows[rank])]
    piv.append(col); rank += 1
out = f"  sum N = {sum(N)} (expected {5*(m+1)}); rank {rank}/{n_u}; max|N - target| = {float(max(abs(x - target) for x in N)):.4g} V (target {float(target):.2f})"
if rank == n_u:
    dt = [Fr(0)] * n_u
    for k, col in enumerate(piv): dt[col] = rows[k][n_u]
    sol = [t0[j] + dt[j] for j in range(n_u)] + [t0[-1]]
    glob = all(sol[j] < sol[j + 1] for j in range(q - 1)) and sol[-1] < 2 * sol[0] and 3 * sol[-1] < 1 and sol[0] > 0
    out += f"; max|dt| = {float(max(abs(x) for x in dt)):.3g}; global constraints {glob}"
print(out, f"({time.time() - ts0:.0f} s)")
