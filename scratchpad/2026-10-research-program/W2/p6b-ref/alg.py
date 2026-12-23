# Referee's own checks of the polynomial statements of P6-TEMPLATES (no code shared with W2/p6b/).
# usage: python3 -I alg.py LAMMAX
import sys, itertools
from collections import Counter
from fractions import Fraction

def mul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        if a:
            for j, c in enumerate(q):
                r[i + j] += a * c
    return r

def co(p):
    return Counter(x for x in p if x)

out = []
# 1. Proposition 1, exhaustive on small boxes
for deg, cmax in [(5, 5), (8, 2), (3, 12), (11, 1)]:
    n = bad = 0
    for coeffs in itertools.product(range(cmax + 1), repeat=deg + 1):
        if not any(coeffs):
            continue
        n += 1
        c3 = mul(mul(coeffs, coeffs), coeffs)
        ok = all(x not in (2, 5) for x in c3)
        for i in (1, 2):
            if sum(1 for x in c3 if x % 3 == i) != sum(1 for x in coeffs if x % 3 == i):
                ok = False
        if not ok:
            bad += 1
    out.append(f"prop1 deg<={deg} coeff<={cmax}: polys={n} failures={bad}")

# 2. exponent sets: Sidon, 3-sum coincidences (exhaustive, finite)
def sums(S, k):
    d = {}
    for M in itertools.combinations_with_replacement(sorted(S), k):
        d.setdefault(sum(M), []).append(M)
    return d
for S in [(0, 1, 3), (0, 1, 4), (0, 1, 6, 8), (0, 1, 4, 13)]:
    s2 = sums(S, 2); s3 = sums(S, 3)
    sid = all(len(v) == 1 for v in s2.values())
    coin = [v for v in s3.values() if len(v) > 1]
    out.append(f"set {S}: Sidon={sid} 3-sum coincidences={coin}")

# 3. the three families, by polynomial multiplication
LAM = int(sys.argv[1])
bad = 0
for lam in range(1, LAM + 1):
    fams = [("F1", [1, 1, 0, lam], [1, 1, 0, 0, lam], 1 + 3 * lam, 1),
            ("F2", [1, 2, 0, lam], [1, 2, 0, 0, lam], 8 + 3 * lam, 8),
            ("F0", [1, 1, 0, 0, 0, 0, 1, 0, lam], [1, 1, 0, 0, 1] + [0] * 8 + [lam], 3 + 3 * lam, 3)]
    for name, R, Rp, t, c in fams:
        R2, Rp2 = mul(R, R), mul(Rp, Rp)
        R3, Rp3 = mul(R2, R), mul(Rp2, Rp)
        d = Counter(co(R3)); d.subtract(co(Rp3))
        d = {k: v for k, v in d.items() if v}
        exp = Counter({t: 1}); exp[c] -= 1; exp[t - c] -= 1
        exp = {k: v for k, v in exp.items() if v}
        if co(R) != co(Rp) or co(R2) != co(Rp2) or d != exp or max(len(R), len(Rp)) - 1 > 13:
            bad += 1; out.append(f"FAMILY FAIL {name} lam={lam} d={d} exp={exp}")
out.append(f"families lam=1..{LAM}: failures={bad}")

# 4. the pairs D, E, F: delta and kappa
pairs = {"D": ([1, 1, 1], [1, 1, 0, 1]), "E": ([1, 0, 1, 2], [1, 1, 2]), "F": ([1, 0, 1, 1, 1], [1, 1, 0, 1, 1])}
dk = {}
for k, (R, Rp) in pairs.items():
    assert co(R) == co(Rp)
    d = Counter(co(mul(R, R))); d.subtract(co(mul(Rp, Rp)))
    kp = Counter(co(mul(mul(R, R), R))); kp.subtract(co(mul(mul(Rp, Rp), Rp)))
    d = {a: v for a, v in sorted(d.items()) if v}; kp = {a: v for a, v in sorted(kp.items()) if v}
    dk[k] = (d, kp)
    out.append(f"pair {k}: delta={d} kappa={kp}")

# 5. Phi images from the formulas (W: e_{3s-1}+e_{b-3s}-2e_0 ; Q: e_s, e_{3As}, e_{3sX_i}, kappa) and det, symbolic in b mod 3
def det(M):
    M = [[Fraction(x) for x in r] for r in M]; n = len(M); D = Fraction(1)
    for i in range(n):
        p = next((j for j in range(i, n) if M[j][i] != 0), None)
        if p is None: return 0
        if p != i: M[i], M[p] = M[p], M[i]; D = -D
        D *= M[i][i]
        for j in range(i + 1, n):
            f = M[j][i] / M[i][i]
            M[j] = [a - f * c for a, c in zip(M[j], M[i])]
    return D
def phi(v, m):  # v: dict label->coef, labels 1..m
    s = sum(d * x for d, x in v.items())
    assert s % m == 0
    return (v.get(2, 0), v.get(5, 0), sum(x for d, x in v.items() if d % 3 == 1 and d > 0),
            sum(x for d, x in v.items() if d % 3 == 2), s // m)
for b in [7022, 7024, 7029, 7030, 7032, 7033, 10**6 + 2]:
    m = b - 1; rows = []
    for k in "DEF":
        d = dk[k][0]; v = Counter()
        for s, x in d.items():
            v[3 * s - 1] += x; v[b - 3 * s] += x
        rows.append(phi(v, m))
    for k in "DF":
        d, kp = dk[k]; v = Counter()
        A, X = 5, [7, 0, 11]  # arbitrary multiples-of-3 labels; Phi independent of them
        for s, x in d.items():
            v[s] += x; v[3 * A * s] += x
            for Xi in X:
                if Xi: v[3 * s * Xi] += x
        for c, x in kp.items(): v[c] += x
        v = {a: x for a, x in v.items() if a}
        # sigma: sum d v_d must be 0 here only if digit sums balance: X fixed for both, so check
        rows.append(phi(v, m))
    out.append(f"b={b} b%3={b%3} rows={rows} det={det(rows)}")
print("\n".join(out))
