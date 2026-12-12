"""Global rank on one real root (construction-style states, Fact-2 strings, coefficients (57)-(58)); also
validates reductionB_engine against real roots in base 8 (exact big integers).
q = 8 offsets (as the construction uses q = p + 1), m columns, generic C, D, H = Hc + HL b^T.
Checks: engine Jacobian * P == measured first differences N(x + P e_j) - N(x) (square and cube separately),
and the engine's N(t0)*V against the measured N (difference must be O(boundary), i.e. bounded as V grows).
Usage: reductionB_validate8.py m Vmult seed"""
import sys, random
from fractions import Fraction as Fr
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from reductionB_engine import limiting_map
b = 8; p = 7; d = 7; P = 49
m, Vm, seed = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
random.seed(seed)
q = 8
# offsets: multiples of P, x_1 < ... < x_8 < 2 x_1, 3 x_8 < V, all distinct sums of <= 3 at least 5P apart
import itertools
def greedy_B3(k):
    S = [0]
    while len(S) < k:
        c = S[-1] + 1
        while True:
            T = S + [c]
            sm = [sum(x) for x in itertools.combinations_with_replacement(T, 3)]
            if len(set(sm)) == len(sm): break
            c += 1
        S.append(c)
    return S
g = greedy_B3(q)
gmax = g[-1]
X0 = 4 * g[-1] + 4 + random.randrange(0, 50)
while True:
    offs = [X0 + 4 * gj for gj in g]
    sums = sorted(sum(c) for r in (1, 2, 3) for c in itertools.combinations_with_replacement(offs, r))
    if min(y - x for x, y in zip(sums, sums[1:])) >= 4: break
    X0 += 1
xs = [(X0 + 4 * gj) * P for gj in g]
assert xs[-1] < 2 * xs[0]
Vm = max(Vm, 3 * (X0 + 4 * gmax) + 20)
V = Vm * P
# construction-style states: state l = W_{a1(l)} W_{a2(l)} ... (Fact-2 words, uniform non-zero differences)
def W(a):
    out = []
    for rr in range(p):
        if rr != a: out += [a, rr]
    return out
nblk = m // (2 * (p - 1))
states = []
for l in range(q + 1):
    s_ = []
    for k in range(nblk): s_ += W((l + 3 * k) % p if l < q else (3 * k) % p)
    c_ = [(4 * x) % p for x in s_]; c_[-1] = (c_[-1] - sum(c_)) % p
    states.append(c_)
K0 = 100
dd = [[0] * (q + 1) for _ in range(m)]
for j in range(1, q + 1):
    acc = 0
    for i in range(m):
        acc += states[j][i] - states[j - 1][i]; dd[i][j] = acc % p
D = [[-p * K0 + dd[i][j + 1] for j in range(q)] for i in range(m)]
C = [p * K0 + (states[0][i] - (sum(dd[i - 1][1:]) if i >= 1 else 0)) % p for i in range(m)]
Hc = (-(sum(C) + sum(map(sum, D)))) % p; HL, T = 49 * 1000, 30
TS = V
eng = limiting_map(b, d, m, C, D, Hc, HL, xs, TS, log=lambda s: print(" engine:", s))
B = b ** V
R = (B - 1) * (1 + B ** m) // d
def root(xv):
    Cv = sum(C[i] * B ** i for i in range(m)) + sum(b ** xv[j] * sum(D[i][j] * B ** i for i in range(m)) for j in range(q))
    return R + Cv + (Hc + HL * b ** T) * B ** (m + 1)
def cnt(N):
    v = [0] * b
    for ch in format(N, 'o'): v[int(ch)] += 1
    return v
n0 = root(xs)
N2, N3 = cnt(n0 * n0), cnt(n0 ** 3)
pred2 = [eng[2]['N'][c] * V for c in range(b)]; pred3 = [eng[3]['N'][c] * V for c in range(b)]
print(f"m={m} V={V} offsets/P={[x // P for x in xs]}")
print(" square measured", N2, " engine*V", [round(float(x), 1) for x in pred2], " diff", [N2[c] - round(float(pred2[c])) for c in range(b)])
print(" cube   measured", N3, " engine*V", [round(float(x), 1) for x in pred3], " diff", [N3[c] - round(float(pred3[c])) for c in range(b)])
bad = 0; meas = []
for j in range(q):
    x2 = list(xs); x2[j] += P
    n1 = root(x2)
    d2 = [a - c for a, c in zip(cnt(n1 * n1), N2)]; d3 = [a - c for a, c in zip(cnt(n1 ** 3), N3)]
    e2 = [eng[2]['J'][c][j] * P for c in range(b)]; e3 = [eng[3]['J'][c][j] * P for c in range(b)]
    ok = d2 == e2 and d3 == e3
    meas.append([x + y for x, y in zip(d2, d3)])
    bad += not ok
    print(f" offset {j}: measured dN2 {d2} engine {[str(x) for x in e2]} | dN3 {d3} engine {[str(x) for x in e3]} {'OK' if ok else 'MISMATCH'}")
print("engine agreement:", "PASS" if bad == 0 else f"FAIL ({bad} offsets)")
# exact rank of the measured Jacobian over the 7 free offsets (x_8 fixed), digits 0..6 (sum fixed)
from fractions import Fraction as Fq
Mrows = [[Fq(meas[j][c]) for j in range(q - 1)] for c in range(b - 1)]
rank = 0
for col in range(q - 1):
    pr = next((r_ for r_ in range(rank, len(Mrows)) if Mrows[r_][col] != 0), None)
    if pr is None: continue
    Mrows[rank], Mrows[pr] = Mrows[pr], Mrows[rank]
    for r_ in range(len(Mrows)):
        if r_ != rank and Mrows[r_][col] != 0:
            f = Mrows[r_][col] / Mrows[rank][col]; Mrows[r_] = [x - f * y for x, y in zip(Mrows[r_], Mrows[rank])]
    rank += 1
print(f"measured Jacobian (counts per step P, square + cube) rank {rank}/{q - 1}; n mod p = {n0 % p}")
