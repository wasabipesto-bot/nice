"""X8: composite b - 1: cosets, lifts, the second-moment choice (Lemmas 2.4 (e), 3.8, 7.3 (Lift_eta), 7.4).
 (i)  Lemma 2.4(e) exactly, every coset element, composite b in 7..37;
 (ii) on actual macro roots (upper fractions of n0^3 in every bulk cube column and formal gap): xi(L) - xi(0) ==
      3k'p(L_{i-1}-L_i) mod d^2 (Lemma 3.8); E_L[pi(xi)/P] == omega(delta) per column (exact enumeration);
 (iii) max_{beta,g,c} |X - Xbar| / m for L = 0 and for random lifts, m growing."""
import sys, os, time, random, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from math import gcd, comb
from cb import *
from x4_fmap import Macro


def omega(b, kp, delta):
    p, d, _, _ = params(b)
    g = gcd(3 * kp, d * d // p)
    x0 = (3 * kp * delta) % (g * p)
    els = list(range(x0, d * d, g * p))
    v = [Fr(0)] * b
    for xi in els:
        v[(b * xi) // (d * d)] += Fr(1, len(els))
    return v, els


t0 = time.time()
# (i)
nb = 0
for b in range(7, 38):
    p, d, _, _ = params(b)
    if all(p % t for t in range(2, p)):
        continue
    P2 = order(b, d * d)
    Fm = Formula(b, d * d, P2, P2)
    for kp in (1, 2):
        for delta in range(1, p):
            om, els = omega(b, kp, delta)
            for xi in els:
                acc = [Fr(0)] * b
                N = d * d // p
                for Lam in range(N):
                    x = (xi + 3 * kp * p * Lam) % (d * d)
                    assert x in set(els)
                    pv = Fm.pi(x, 1)
                    for c in range(b):
                        acc[c] += Fr(pv[c], P2 * N)
                assert acc == om, (b, kp, delta, xi)
    nb += 1
print(f"(i) Lemma 2.4(e) exact for every coset element, {nb} composite bases b in 7..37: PASS ({time.time()-t0:.0f}s)", flush=True)


def column_xis(b, m, strings, L, q, tord):
    """xi[(beta, i, g)] for bulk cube columns; g = index of the formal gap in the column (t-order tord)."""
    p, d, _, _ = params(b)
    C, Dm, cst = macro_coeffs(b, strings, L)
    Mac = Macro(b, m, C, Dm, 0, q)
    KB = Mac.KB
    n3 = Mac.pw[3]
    D = d ** 3
    keys = sorted(n3, key=lambda k: (k // KB) + sum(tord[j] for j in Mac.ms(k % KB)))
    acc = 0
    phi = {}
    for k in reversed(keys):
        phi[k] = acc
        acc = (acc + n3[k]) % D
    # formal sums in t-order
    forms = sorted(set(sum(4 ** j for j in S) for r in range(4) for S in itertools.combinations_with_replacement(range(q), r)),
                   key=lambda code: sum(tord[j] for j in Mac.ms(code)))
    out = {}
    for beta in range(3):
        for i in range(3, m):
            a = beta * m + i
            last = None
            for gi, code in enumerate(forms):
                k = a * KB + code
                if k in phi:
                    last = k
                assert last is not None
                f = phi[last]
                assert f % d == 0
                out[(beta, i, gi)] = f // d
    return out, len(forms), C, Dm


def run(b, q, M0s, nrand=3, seed=5):
    p, d, _, ups = params(b)
    P2 = order(b, d * d)
    Fm = Formula(b, d * d, P2, P2)
    rng = random.Random(seed)
    kps = [1, 2, 1]
    xs1, Vu = generic_offsets(q, 1)
    tord = [Fr(x, Vu) for x in xs1]
    for M0 in M0s:
        m = 2 * (p - 1) * M0
        strings = []
        for l in range(q + 1):
            lam = [rng.randint(1, 9) for _ in range(p)]
            s = sum(lam)
            v = [Fr(x, s) * Fr(p - 2, 2 * (p - 1)) + Fr(1, 2 * (p - 1)) for x in lam]
            strings.append(lemma41_string(p, v, M0)[0])
        # state of formal gap: number of offsets below it
        forms_sorted = sorted(set(sum(4 ** j for j in S) for r in range(4) for S in itertools.combinations_with_replacement(range(q), r)),
                              key=lambda code: sum(tord[j] for j in [jj for jj in range(q) for _ in range((code >> (2 * jj)) & 3)]))
        tvals = [sum(tord[j] for j in range(q) for _ in range((code >> (2 * j)) & 3)) for code in forms_sorted]
        state = [sum(1 for t in tord if t <= tv) for tv in tvals]
        xi0, ng, C0, D0 = column_xis(b, m, strings, [0] * m, q, tord)
        delt = {}
        for (beta, i, g) in xi0:
            l = state[g]
            delt[(i, l)] = (ups * (strings[l][i - 1] - strings[l][i])) % p
        # (ii) Lemma 3.8 for one random lift; exact expectation per column
        Lr = [rng.randrange(4 * p) for _ in range(m)]
        xiL, _, _, _ = column_xis(b, m, strings, Lr, q, tord)
        for (beta, i, g), x in xiL.items():
            assert (x - xi0[(beta, i, g)] - 3 * kps[beta] * p * (Lr[i - 1] - Lr[i])) % (d * d) == 0, "Lemma 3.8"
        omc = {}
        for (beta, i, g), x in xi0.items():
            dl = delt[(i, state[g])]
            if dl == 0:
                continue
            key = (kps[beta], dl)
            if key not in omc:
                omc[key] = omega(b, kps[beta], dl)[0]
            N = d * d // p
            acc = [Fr(0)] * b
            for Lam in range(N):
                pv = Fm.pi((x + 3 * kps[beta] * p * Lam) % (d * d), 1)
                for c in range(b):
                    acc[c] += Fr(pv[c], P2 * N)
            assert acc == omc[key], "E_L != omega"

        # (iii) deviations
        def maxdev(xi):
            worst = Fr(0)
            for beta in range(3):
                for g in range(ng):
                    X = [Fr(0)] * b; Xb = [Fr(0)] * b
                    for i in range(3, m):
                        dl = delt[(i, state[g])]
                        if dl == 0:
                            continue
                        pv = Fm.pi(xi[(beta, i, g)], 1)
                        om = omc[(kps[beta], dl)]
                        for c in range(b):
                            X[c] += Fr(pv[c], P2); Xb[c] += om[c]
                    worst = max(worst, max(abs(x - y) for x, y in zip(X, Xb)))
            return worst
        d0 = maxdev(xi0)
        dr = []
        for _ in range(nrand):
            Lr = [rng.randrange(4 * p) for _ in range(m)]
            xiL, _, _, _ = column_xis(b, m, strings, Lr, q, tord)
            dr.append(maxdev(xiL))
        print(f"  b={b} p={p} d={d} q={q} m={m}: Lemma 3.8 + exact E_L = omega on all {len(xi0)} (beta,i,g): PASS; "
              f"max|X-Xbar|/m: L=0 -> {float(d0/m):.4f}; random lifts -> {[round(float(x/m),4) for x in dr]}"
              f"  (sqrt(1/m) = {(1/m)**0.5:.4f})", flush=True)


for b, q, M0s in [(10, 2, [1, 4, 16]), (7, 2, [1, 4, 16]), (16, 2, [1, 4]), (13, 2, [1, 4]), (22, 1, [1, 3]), (26, 1, [1, 2])]:
    run(b, q, M0s)
print(f"({time.time()-t0:.0f}s)")
