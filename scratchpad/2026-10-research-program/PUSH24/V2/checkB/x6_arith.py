"""X6: arithmetic stages, own code from PROOF.md definitions.
 (1) Lemma 2.7: span(d_1..d_p) = Lambda (|det| of the p x p coordinate block = p), decomposition + bound.
 (2) Lemma 2.9: Omega(0,K_al)-Omega(0,K_sep) = d_c on real digits, every c, b = 7..40.
 (3) u from Definition 2.3 directly (cosets), vs Lemma 2.5 claims; IC(b) for 20 <= b <= 400 from Definition 5.1/5.2.
 (4) Lemma 8.1 leading coefficients; residue classes r for feasible k; reachable kb."""
import sys, os, time, random, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from math import gcd, comb, isqrt
from cb import *


def det(Mx):
    M = [[Fr(x) for x in row] for row in Mx]
    n = len(M); dt = Fr(1)
    for c in range(n):
        piv = next((r for r in range(c, n) if M[r][c] != 0), None)
        if piv is None:
            return 0
        if piv != c:
            M[c], M[piv] = M[piv], M[c]; dt = -dt
        dt *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]
            if f:
                for k in range(c, n):
                    M[r][k] -= f * M[c][k]
    return dt


def is_prime(n):
    return n >= 2 and all(n % t for t in range(2, isqrt(n) + 1))


t0 = time.time()
out = []
# (1) lattice
rng = random.Random(5)
for b in [7, 8, 9, 10, 12, 16, 20, 22, 26, 28, 33, 36, 50, 64, 70]:
    p = b - 1
    Dv = [dvec(b, c) for c in range(1, p + 1)]
    for v in Dv:
        assert sum(v) == 0 and sum(c * x for c, x in enumerate(v)) % p == 0
    dt = det([v[1:] for v in Dv])
    assert abs(dt) == p, (b, dt)
    # decomposition (Lemma 2.7 recipe) on random v in Lambda
    for _ in range(30):
        v = [rng.randint(-20, 20) for _ in range(b)]
        v[0] -= sum(v)
        mom = sum(c * x for c, x in enumerate(v)) % p
        v[1] -= mom; v[0] += mom  # fix first moment mod p (keeps sum 0)
        assert sum(v) == 0 and sum(c * x for c, x in enumerate(v)) % p == 0
        ap = Fr(-sum(c * x for c, x in enumerate(v)), p)
        assert ap.denominator == 1
        ap = int(ap)
        vp = [x - ap * y for x, y in zip(v, Dv[p - 1])]
        a = [sum(vp[c] for c in range(i + 1, b)) for i in range(1, p)] + [ap]
        rec = [sum(a[c] * Dv[c][k] for c in range(p)) for k in range(b)]
        assert rec == v, (b, v, a)
        assert max(abs(x) for x in a) <= (p + 1) * (p + 2) * max(abs(x) for x in v)
out.append("(1) Lemma 2.7: |det| = p and decomposition+bound for b in 7,8,9,10,12,16,20,22,26,28,33,36,50,64,70: PASS")

# (2) Lemma 2.9 on real digits
for b in range(7, 41):
    p, d, Pfull, _ = params(b)
    P = Pfull if b <= 13 else order(b, d ** 3)
    L0 = d * d * ((p * p * pow(d * d, -1, b * b)) % (b * b) or b * b)
    assert L0 % (d * d) == 0 and (L0 - p * p) % (b * b) == 0
    X = L0 ** 3
    h = P
    while b ** h <= 6 * X:
        h += P
    for c in range(1, p + 1):
        ac = -(-c * b ** h // (6 * X))
        rc = 6 * X * ac - c * b ** h
        assert 0 <= rc < 6 * X
        Kal = (X + c) * b ** h + rc
        Ksep = X * b ** (h + 3 * P) + c * b ** h + rc
        lw = len(digits(Ksep, b)) + 1
        ca, la = counts(Kal, b); cs, ls = counts(Ksep, b)
        ca[0] += lw - la; cs[0] += lw - ls
        diff = [x - y for x, y in zip(ca, cs)]
        assert diff == dvec(b, c), (b, c, diff)
print("(1),(2) done", time.time()-t0, flush=True)
out.append("(2) Lemma 2.9 (collision vector = d_c) on real digits, all c, b = 7..40: PASS")


# (3) u from the definition; IC
def u_def(b):
    p, d, _, _ = params(b)
    us = []
    for kp in (1, 2):
        g = gcd(3 * kp, d * d // p)
        tot = [Fr(0)] * b
        for delta in range(1, p):
            x0 = (3 * kp * delta) % (g * p)
            step = g * p
            nel = d * d // step
            cnt = [0] * b
            # count t in [0,nel) with floor(b*(x0+step*t)/d^2) = c
            for c in range(b):
                lo = -(-(c * d * d) // b)       # smallest xi with b*xi >= c d^2
                hi = -(-((c + 1) * d * d) // b)  # smallest xi with b*xi >= (c+1) d^2
                # t with lo <= x0 + step t < hi
                tl = max(0, -(-(lo - x0) // step)); th = min(nel, -(-(hi - x0) // step))
                cnt[c] = max(0, th - tl)
            assert sum(cnt) == nel
            for c in range(b):
                tot[c] += Fr(cnt[c], nel)
        us.append([x / (p - 1) for x in tot])
    u = [(2 * x + y) / 3 for x, y in zip(*us)]
    return us, u


def design(b):
    p = b - 1; q = p + 1
    t1 = Fr(3, 20)
    N1 = (5 * p) // 4
    sig = t1 / (N1 + Fr(1, 4))
    e0 = sig / 4 ** (q + 2)
    t = [t1 + (j - 1) * sig + e0 * (4 ** (j - 1) - 1) for j in range(1, q + 1)]
    return t, e0


def IC(b, u):
    p = b - 1
    t, e0 = design(b)
    t1, z = t[0], t[-1]
    Q = Fr(5, b) - 3 * u[0]
    assert Q == Fr(5, b) - 3 * u[p]
    Abar = [Q] + [(Fr(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
    assert sum(Abar) == 1
    As0 = Q / (2 * (1 - t1))
    As = [As0] + [(1 - As0) / (p - 1)] * (p - 1)
    Ap = [(Abar[c] - (1 + t1 - z) * As[c]) / (z - t1) for c in range(p)]
    wl = [(t[l] - t[l - 1]) / (z - t1) for l in range(1, p + 1)]  # w_l, l = 1..p  (t[l] = t_{l+1})
    assert sum(wl) == 1
    eps = Fr(1, 20)
    # entry (A_l)_c = A'_c + eps([c = l-1] - w_c); for each c its minimum over l (p >= 2) is A'_c - eps w_c
    colmin = [Ap[c] - eps * wl[c] for c in range(p)]
    Al = None
    thr = Fr(1, 2 * (p - 1))
    allv = [(As[c], "A_*", c) for c in range(p)] + [(colmin[c], "A_l (l != c+1)", c) for c in range(p)]
    wv = min(allv)
    worst = wv[0]
    return worst >= thr, float(worst * 2 * (p - 1)), wv[1:], As, Al


fails = []
ic_report = []
t_ic = time.time()
for b in range(20, 401):
    p = b - 1
    if b <= 120:
        us, u = u_def(b)
        # Lemma 2.5 claims
        for uu in us:
            assert sum(uu) == 1
            for c in range(b):
                assert abs(uu[c] - Fr(1, b)) <= Fr(6, p * (p - 1)), (b, c)
                assert uu[c] == uu[p - c]
            if is_prime(p) and p >= 5:
                assert uu[0] == uu[p] == Fr(1, p) and all(uu[c] == Fr(p - 2, p * (p - 1)) for c in range(1, p))
    else:
        # Lemma 2.5 law: floor(b R'/U), R' uniform on [0,U) minus pZ  (verified against the definition for b <= 120)
        p, d, _, _ = params(b)
        us = []
        for kp in (1, 2):
            g = gcd(3 * kp, d * d // p)
            U = d * d // g
            cnt = [0] * b
            for c in range(b):
                lo = -(-(c * U) // b); hi = -(-((c + 1) * U) // b)
                cnt[c] = (hi - lo) - ((hi - 1) // p - (lo - 1) // p)
            tot = sum(cnt)
            us.append([Fr(x, tot) for x in cnt])
        u = [(2 * x + y) / 3 for x, y in zip(*us)]
        if b <= 140:
            pass
    ok, worst, wv, As, Al = IC(b, u)
    if not ok:
        fails.append(b)
        ic_report.append(f"   b={b}: min entry * 2(p-1) = {worst:.4f} at {wv[0]} coord {wv[1]}")
claimed = [21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70]
out.append(f"(3) u from Definition 2.3 (b<=120; law of Lemma 2.5 for b>120), Lemma 2.5 bounds/symmetry/prime closed form: PASS; "
           f"IC fails for b in {fails}  ({'== PROOF list' if fails == claimed else '!= PROOF list ' + str(claimed)})  [{time.time()-t_ic:.0f}s]")
out += ic_report


# (4) lengths and residues
for b in range(20, 61):
    p, d, _, _ = params(b)
    for j in range(3, 7):
        got = set()
        found = {}
        # we do not scan every multiple: jump into each interval I_lambda
        for lam, lo_exp in [(2, 0), (3, 1 / 3), (4, 1 / 2), (5, 2 / 3)]:
            lo = int(round(b ** (j + lo_exp))) + 2
            A = d * d * (-(-lo // (d * d)))
            for _ in range(3):
                ll = len(digits(A * A, b)) + len(digits(A ** 3, b)) - 5 * j
                if ll == lam:
                    found[lam] = A
                    break
                A += d * d
        assert set(found) >= {2, 3, 4, 5}, (b, j, found)
# feasible residue: for 20<=b<=80, k<=200 with kb !=1 mod 5 and not(b=3 mod 4 and k odd), an r exists
for b in range(20, 81):
    p = b - 1
    S = set((r * r + r ** 3) % p for r in range(p))
    for k in range(1, 201):
        feas = (k * b) % 5 != 1 and not (b % 4 == 3 and k % 2 == 1)
        tgt = (k * (b * (b - 1) // 2)) % p
        if feas:
            assert tgt in S, (b, k)
        # also: when no r exists the closed form says infeasible
        if tgt not in S:
            assert not feas
out.append("(4) Lemma 8.1 (A_{lambda,j} for every lambda, b=20..60, j=3..6); every closed-form-feasible k has a residue r: PASS")
print("\n".join(out))
print(f"total {time.time()-t0:.0f}s")
