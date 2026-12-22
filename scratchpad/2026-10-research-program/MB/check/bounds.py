#!/usr/bin/env python3
"""Exact checks of the bounds of MB/PROOF.md, written independently of the prover's scripts.
Usage: bounds.py lemmas | table <lpfile...> | th6 <bmin> <bmax> | asym
"""
import sys, re, math
from fractions import Fraction as Fr
from math import comb, factorial, prod
from decimal import Decimal, getcontext
sys.path.insert(0, __import__("os").path.dirname(__file__))
from mylp import partitions, nwords, feature


def ff(x, n):
    r = Fr(1)
    for i in range(n):
        r *= (x - i)
    return r


def esym(lam, t):
    # elementary symmetric e_t of counts (zeros omitted)
    e = [Fr(1)] + [Fr(0)] * t
    for x in lam:
        for j in range(t, 0, -1):
            e[j] += e[j - 1] * x
    return e[t]


def w_direct(b, s):
    a = sum(comb(s, t) * (-1) ** (s - t) * Fr(b ** t) / ff(b, t) for t in range(s + 1))
    return comb(b, s) * a


def w_genfun(b):
    """coefficients of sum_s w_s r^s = E_pi[(1-r)^(b-F) (1-r+r b)^F], F = fixed points."""
    # number of perms with exactly f fixed points = C(b,f) * D_{b-f}
    Dn = [1, 0]
    for n in range(2, b + 1):
        Dn.append((n - 1) * (Dn[-1] + Dn[-2]))
    coef = [Fr(0)] * (b + 1)
    for f in range(b + 1):
        pf = Fr(comb(b, f) * Dn[b - f], factorial(b))
        # (1-r)^(b-f) (1+(b-1) r)^f
        p1 = [comb(b - f, j) * (-1) ** j for j in range(b - f + 1)]
        p2 = [comb(f, j) * (b - 1) ** j for j in range(f + 1)]
        for i, x in enumerate(p1):
            if x:
                for j, y in enumerate(p2):
                    coef[i + j] += pf * x * y
    return coef


def Gk_norm(b, k):
    return sum(w_direct(b, s) for s in range(k + 1))


def profile_law(b):
    profs = list(partitions(b))
    prob = [Fr(nwords(l, b), b ** b) for l in profs]
    return profs, prob


def PA(lam, b):
    """law of the number of agreements A(w, sigma) for w with counts lam, sigma uniform permutation."""
    EC = [esym(lam, j) / ff(b, j) for j in range(b + 1)]  # E C(A,j)
    return [sum((-1) ** (j - a) * comb(j, a) * EC[j] for j in range(a, b + 1)) for a in range(b + 1)]


def lagrange_nodes(nodes, X):
    out = []
    for i, ai in enumerate(nodes):
        v = Fr(1)
        for j, aj in enumerate(nodes):
            if j != i:
                v *= Fr(X - aj, ai - aj)
        out.append(v)
    return out


def rho(b, a):
    return Fr(b ** b, 1) / (ff(b, a) * (b - 1) ** (b - a))


def lemmas():
    # Lemma 2: G_k norms two ways; G_k formula (a) reproduces S_{k+1} at pand.
    for b in (8, 9, 11, 13):
        gf = w_genfun(b)
        for s in range(b + 1):
            assert gf[s] == w_direct(b, s), (b, s)
        assert sum(gf) == Fr(b ** b, factorial(b))  # ||g||^2
        profs, prob = profile_law(b)
        pand = tuple([1] * b)
        for k in range(0, 5):
            Gk = [sum((-1) ** (k - t) * comb(b - t - 1, k - t) * Fr(b ** t) / ff(b, t) * esym(l, t) for t in range(k + 1)) for l in profs]
            # E_U[G_k P] = P(pand) for every power-sum product of degree <= k
            for d in range(k + 1):
                for nu in partitions(d):
                    lhs = sum(p * g * feature(nu, l) for p, g, l in zip(prob, Gk, profs))
                    assert lhs == feature(nu, pand), (b, k, nu)
            # and for degree k+1 it generally fails (sanity: projection is degree exactly k)
            iP = profs.index(pand)
            assert Gk[iP] == Gk_norm(b, k), (b, k)
        print(f"Lemma 2 (a),(b),(c) exact at b={b}: w_s two ways agree for all s; E_U[G_k P]=P(pand) for deg P<=k<=4; G_k(pand)=||G_k||^2")
    # Lemma 4 brute force on small b: P_sigma(A=a) by enumerating permutations
    from itertools import permutations
    b = 6
    profs, prob = profile_law(b)
    for l in profs:
        w = [lab for lab, cnt in enumerate(l) for _ in range(cnt)]
        cnt = [0] * (b + 1)
        for s in permutations(range(b)):
            cnt[sum(1 for i in range(b) if w[i] == s[i])] += 1
        law = [Fr(c, factorial(b)) for c in cnt]
        assert law == PA(l, b), l
        beta = [comb(b, a) * Fr((b - 1) ** (b - a), b ** b) for a in range(b + 1)]
        for a in range(b):
            assert law[a] / beta[a] <= rho(b, a)
    print("Lemma 4 + agreement-law formula: brute force over all 720 permutations, every profile, b=6: OK")
    # Lemma 3 / Theorem 5 / Theorem 6 nodes: phi on profiles
    for b, k in ((9, 2), (10, 3), (12, 4), (13, 5), (14, 3), (11, 3)):
        profs, prob = profile_law(b)
        pand = tuple([1] * b)
        nodes = [2 * i for i in range(k + 1)]
        assert nodes[-1] <= b - 1
        nu_ = lagrange_nodes(nodes, b)
        beta = [comb(b, a) * Fr((b - 1) ** (b - a), b ** b) for a in range(b + 1)]
        phi = []
        for l in profs:
            law = PA(l, b)
            phi.append(sum(v * law[a] / beta[a] for v, a in zip(nu_, nodes)))
        for d in range(k + 1):
            for nu in partitions(d):
                assert sum(p * f * feature(nu, l) for p, f, l in zip(prob, phi, profs)) == feature(nu, pand)
        # degree k+1 must fail for some nu (sanity that the test can fail)
        fails = any(sum(p * f * feature(nu, l) for p, f, l in zip(prob, phi, profs)) != feature(nu, pand) for nu in partitions(k + 1))
        V2 = sum(v * rho(b, a) for v, a in zip(nu_, nodes) if v > 0)
        mx = max(phi)
        print(f"Lemma 3 at b={b},k={k}: E_U[P phi]=P(pand) exact for all deg<=k (deg k+1 fails somewhere: {fails}); "
              f"max phi={float(mx):.4g}, V_2={float(V2):.4g}, ratio {float(V2/mx):.3g}; 1/max phi={float(1/mx):.4g}")


def th6(bmin, bmax):
    LB = Fr(23396, 10000)  # < e^0.85 = 2.339646...
    worst = 0.0
    for b in range(bmin, bmax + 1):
        Dstar = 2 * ((b - 1) // 5)
        k = Dstar - 1
        if k < 0:
            continue
        assert 2 * k <= b - 1
        x = Fr(b, 2)
        V2 = Fr(0)
        for i in range(k + 1):
            if (k - i) % 2 == 0:
                l = comb(k, i) * ff(x, k + 1) / (factorial(k) * (x - i))
                assert l > 0
                V2 += l * rho(b, 2 * i)
        assert V2 <= LB ** b, b
        # log of a Fraction via bit lengths
        lv = math.log(V2.numerator) - math.log(V2.denominator)
        worst = max(worst, lv / b)
        if b % 50 == 0 or b == bmax:
            print(f"b={b}: ln V2/b = {lv / b:.5f}; running max {worst:.5f}", flush=True)
    print(f"Theorem 6 exact: V_2(b) <= 2.3396^b < e^(0.85 b) for all {bmin} <= b <= {bmax}; max ln V2/b = {worst:.5f}")


def asym():
    getcontext().prec = 50
    D = Decimal
    s = D("0.2").sqrt()
    y = s / (1 - s)
    k = D("0.2")
    H = -k * k.ln() - (1 - k) * (1 - k).ln()
    g = H + k * y.ln() + 1 - 1 / (1 + y) - (1 + y).ln()
    print(f"saddle exponent at kappa=0.2: y={y:.12f}, value={g:.15f}")
    f08 = D("0.2") * D("0.2").ln() + D("0.8")
    print(f"f(0.8)/0.8 = {f08 / D('0.8'):.10f}; 1+exp(1.19528) = {1 + D('1.19528').exp():.10f}; 0.4*ln(4.3047) = {D('0.4') * D('4.3047').ln():.10f}")
    h = D("0.788")
    print(f"H(0.788) = {-(h * h.ln()) - (1 - h) * (1 - h).ln():.10f}; e^0.85 = {D('0.85').exp():.10f}; e^(8/7) = {(D(8) / 7).exp():.6f}")
    print(f"1.5e(1+e) = {D('1.5') * D(1).exp() * (1 + D(1).exp()):.6f}; 2e^(8/7) = {2 * (D(8) / 7).exp():.6f}; ln15.17={D('15.17').ln():.5f}; ln6.28={D('6.28').ln():.5f}")
    for b in (8, 9, 10):
        print(f"(b/(b-1))^b at b={b}: {float(Fr(b, b - 1) ** b):.5f} vs e^(8/7)=3.13570")
    print(f"(4/3)^4 = {float(Fr(4,3)**4):.5f}, (5/4)^5 = {float(Fr(5,4)**5):.5f}")
    # exact ||G_k||^2 at D*, k = largest even (and largest any) with 2k+1 <= D*
    for b in (100, 200, 400, 800):
        Dstar = 2 * ((b - 1) // 5)
        kk = (Dstar - 1) // 2
        ke = kk - (kk % 2)
        n = Gk_norm(b, kk)
        we = w_direct(b, ke)
        ln = lambda q: math.log(q.numerator) - math.log(q.denominator)
        print(f"b={b} D*={Dstar}: k={kk} ln||G_k||^2/b = {ln(n) / b:.5f}; even k={ke}: ln w_k/b = {ln(we) / b:.5f}")


if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == "lemmas":
        lemmas()
    elif cmd == "th6":
        th6(int(sys.argv[2]), int(sys.argv[3]))
    elif cmd == "asym":
        asym()


def table(files):
    vals = {}
    pat1 = re.compile(r"b=(\d+) D=(\d+): .*")
    for fn in files:
        txt = open(fn).read()
        for m in re.finditer(r"b=(\d+) D=(\d+)(?: profiles=\d+ rows=\d+ rank=\d+ M=(\S+) |: profiles [^\n]*\n[^\n]*LP max (\S+) = (\S+);)", txt):
            b, D = int(m.group(1)), int(m.group(2))
            if m.group(3):
                v, src = Fr(m.group(3)), "own"
            elif m.group(5) != "...":
                v, src = Fr(m.group(5)), "file"
            else:
                v, src = Fr(m.group(4)), "filef"
            if (b, D) in vals and "filef" in {src} | vals[(b, D)][1]:
                old = vals[(b, D)][0]
                if abs(float(old) - float(v)) > 1e-6 * float(v):
                    print(f"DISAGREE(float) b={b} D={D}: {float(old)} vs {float(v)}")
                if src == "filef":
                    vals[(b, D)][1].add(src); continue
                vals[(b, D)] = (v, vals[(b, D)][1] | {src}); continue
            if (b, D) in vals and vals[(b, D)][0] != v:
                print(f"DISAGREE b={b} D={D}: {vals[(b, D)]} vs {v}")
            vals.setdefault((b, D), (v, set()))[1].add(src)
    print(f"{len(vals)} distinct (b,D) LP values")
    print("b  D  src   M_LP        | 2/(b+2)  (b)_{D-1}/b^{D-1}  1/||G_k||^2 [M*||G||^2] Th4  || e^-.85b  1/V2  Th7  (lower bounds; - = n/a)")
    viol = 0
    for (b, D) in sorted(vals):
        M, src = vals[(b, D)]
        row = [f"{b:2d} {D:2d} {'+'.join(sorted(src)):8s} {float(M):.5e}"]
        ub = []
        if D >= 5:
            u = Fr(2, b + 2); ub.append(u); row.append(f"{float(M / u):.3f}")
        else:
            row.append("-")
        u = ff(b, D - 1) / Fr(b) ** (D - 1); ub.append(u); row.append(f"{float(M / u):.3f}")
        k = (D - 1) // 2
        G = Gk_norm(b, k); ub.append(1 / G); row.append(f"{float(M * G):.3f}")
        k4 = 2 * ((D - 1) // 4)
        if k4 >= 2:
            th4 = 2 * math.e * math.sqrt(b + 1) * (2 * math.e * k4 / b) ** (k4 / 2)
            row.append(f"{float(M) / th4:.2e}")
            if float(M) > th4: viol += 1; row.append("VIOL")
        else:
            row.append("-")
        for u in ub:
            if M > u:
                viol += 1; row.append("VIOL")
        Dstar = 2 * ((b - 1) // 5)
        lows = []
        if D <= Dstar:
            lows.append(("e85", math.exp(-0.85 * b)))
        kk = D - 1
        if kk >= 0 and 2 * kk <= b - 1:
            x = Fr(b, 2)
            V2 = sum(comb(kk, i) * ff(x, kk + 1) / (factorial(kk) * (x - i)) * rho(b, 2 * i) for i in range(kk + 1) if (kk - i) % 2 == 0)
            lows.append(("V2", float(1 / V2)))
        if 1 <= kk <= b / 4:
            lows.append(("Th7", (kk / b) ** (kk / 2) * 15.17 ** (-kk) / 6.28))
        for name, lv in lows:
            row.append(f"{name}:{float(M) / lv:.3g}")
            if lv > float(M):
                viol += 1; row.append("VIOL")
        print("  ".join(row))
    print(f"violations: {viol}")


if __name__ == "__main__" and sys.argv[1] == "table":
    table(sys.argv[2:])
