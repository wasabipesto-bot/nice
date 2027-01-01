"""r2b_extra.py -- sharper versions of three r2_checks sections.
  E' Lemma 13 with masks aligned on one orbit (so the sum is >= 1), incl. one non-phased position (r0 = 1)
  D' Lemma 13 spacing mutant: block one digit shorter than required (m - 1): count cell collisions
  G' non-phased mask: sigma for a chirp at b = 202 against 4 + ln b
"""
import cmath, math, random
from fractions import Fraction as Fr
from math import gcd
random.seed(7)
def e(x):
    if isinstance(x, Fr): x = x - (x.numerator // x.denominator)
    return cmath.exp(2j * math.pi * float(x))
def frac_mod1(x): return x - (x.numerator // x.denominator)
def thetas(Q, b):
    out = []
    for q in range(Q, 2 * Q):
        if gcd(q, b) != 1: continue
        for u2 in range(q):
            for u3 in range(q):
                if gcd(gcd(u2, u3), q) == 1: out.append((Fr(u2, q), Fr(u3, q)))
    return out
def phi_gen(f, x):
    b = len(f); return abs(sum(f[z] * cmath.exp(-2j * math.pi * x * z) for z in range(b)) / b)

print("== E': Lemma 13 with aligned masks")
worst = 0
for b in [10, 14]:
    w = 1
    for (Q, d, G, r0) in [(1, 2, 7, 0), (2, 1, 7, 0), (1, 3, 9, 0), (2, 2, 9, 0), (1, 2, 7, 1), (2, 2, 9, 1)]:
        m = 0
        while b ** m < 8 * Q * Q * 2 ** d: m += 1
        if m > (G - w) / 2: continue
        TH = thetas(Q, b)
        th0 = TH[-1]; a0 = (1, 1)
        x0 = [frac_mod1(b ** w * th0[j] + Fr(a0[j], 2 ** d)) for j in range(2)]
        masks = [[None] * G for _ in range(2)]
        for j in range(2):
            for i in range(w, G):
                beta = float(frac_mod1(b ** (i - w) * x0[j]))
                masks[j][i] = [cmath.exp(2j * math.pi * beta * z) for z in range(b)]
        if r0 == 1:   # one non-phased position: the unimodular two-lift extremiser, in word 2 at position w
            masks[0][w] = [(1 + 1j * (-1) ** z) / math.sqrt(2) for z in range(b)]
        tot = 0.0
        for th in TH:
            for a2 in range(2 ** d):
                for a3 in range(2 ** d):
                    val = 1.0
                    for j in range(2):
                        xj = float(frac_mod1(b ** w * th[j] + Fr((a2, a3)[j], 2 ** d)))
                        for i in range(w, G): val *= phi_gen(masks[j][i], (b ** (i - w) * xj) % 1.0)
                    tot += val
        rstar = r0  # worst case: the non-phased position may lie in the chosen block
        bound = math.exp(2 * math.sqrt(2) * G / b) * 2 ** (r0 / 2) * (4 + math.log(b)) ** (2 * m) * b ** rstar
        worst = max(worst, tot / bound)
        print(f"INFO b={b} Q={Q} d={d} G={G} m={m} r0={r0}: sum L = {tot:.4f}, bound {bound:.1f}")
print(("PASS" if worst <= 1 else "FAIL") + f" Lemma 13 with aligned masks: max ratio {worst:.5f} (bound vacuous at toy sizes)")

print("== D': spacing mutant, block one digit shorter")
for b in [10, 14]:
    w = 1; coll = 0; cases = 0
    for Q in [1, 2, 4]:
        TH = thetas(Q, b)
        for d in range(0, 5):
            m = 0
            while b ** m < 8 * Q * Q * 2 ** d: m += 1
            mm = m - 1
            if mm < 0: continue
            for j0 in range(0, 3):
                ys = set()
                for th in TH:
                    for a2 in range(2 ** d):
                        for a3 in range(2 ** d):
                            x = tuple(frac_mod1(b ** w * th[j] + Fr((a2, a3)[j], 2 ** d)) for j in range(2))
                            ys.add(tuple(frac_mod1(b ** j0 * xj) for xj in x))
                cm = {}
                for y in ys:
                    cell = tuple(int(yj * b ** mm) for yj in y)
                    cm[cell] = cm.get(cell, 0) + 1
                coll += sum(v - 1 for v in cm.values()); cases += 1
    print(f"INFO b={b}: with m-1 digits, {coll} cell collisions over {cases} cases (the one-point-per-cell claim then fails)")

print("== G': non-phased mask")
b = 202; K = 20
chirp = [cmath.exp(2j * math.pi * z * z / (2 * b)) for z in range(b)]
def phi_c(x): return abs(sum(chirp[z] * cmath.exp(-2j * math.pi * x * z) for z in range(b)) / b)
sig = sum(max(phi_c((c + s / K) / b) for s in range(K + 1)) for c in range(b))
print(f"INFO chirp e(z^2/2b), b={b}: sigma >= {sig:.2f} (sampled) vs 4 + ln b = {4 + math.log(b):.2f}, sqrt b = {math.sqrt(b):.2f}")
