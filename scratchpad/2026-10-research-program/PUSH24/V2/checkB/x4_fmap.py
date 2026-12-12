"""X4: the limiting count map F(t) = alpha + sum t_j beta_j of Lemma 7.2, computed from the macro root by (7.1) in the
exact chamber of the nominal point t0 (Definition 5.1), validated against the count formula (Lemma 1.2) on full
site lists, then compared with the ideal map (Lemmas 5.4, 7.3, 7.5) in base 20 (IC holds, p = 19 prime).
usage: x4_fmap.py validate | x4_fmap.py b M0"""
import sys, os, time, itertools, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from math import comb, gcd
from cb import *


def nominal(b):
    p = b - 1; q = p + 1
    t1 = Fr(3, 20); N1 = (5 * p) // 4
    sig = t1 / (N1 + Fr(1, 4)); e0 = sig / 4 ** (q + 2)
    t = [t1 + (j - 1) * sig + e0 * (4 ** (j - 1) - 1) for j in range(1, q + 1)]
    return t, e0


def marginals(b, u):
    p = b - 1
    t, e0 = nominal(b)
    t1, z = t[0], t[-1]
    Q = Fr(5, b) - 3 * u[0]
    Abar = [Q] + [(Fr(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
    As0 = Q / (2 * (1 - t1))
    As = [As0] + [(1 - As0) / (p - 1)] * (p - 1)
    Ap = [(Abar[c] - (1 + t1 - z) * As[c]) / (z - t1) for c in range(p)]
    wl = [(t[l] - t[l - 1]) / (z - t1) for l in range(1, p + 1)]
    eps = Fr(1, 20)
    Al = [[Ap[c] + eps * ((1 if c == l - 1 else 0) - wl[c]) for c in range(p)] for l in range(1, p + 1)]
    return As, Al, t, e0


class Macro:
    """n0 = R + S0 as {key: integer numerator over d}, key = a*KB + code(S), code = sum 4^(j-1) over the multiset S."""

    def __init__(self, b, m, C, Dm, Hc, q):
        p, d, _, _ = params(b)
        self.b, self.m, self.q, self.d, self.p = b, m, q, d, p
        self.KB = 4 ** q
        n0 = {}

        def add(a, code, c):
            k = a * self.KB + code
            n0[k] = n0.get(k, 0) + c
        add(m + 1, 0, 1); add(m, 0, -1); add(1, 0, 1); add(0, 0, -1)
        for i in range(m):
            add(i, 0, d * C[i])
            for j in range(1, q + 1):
                add(i, 4 ** (j - 1), d * Dm[i][j])
        if Hc:
            add(m + 1, 0, d * Hc)
        self.pw = {1: {k: v for k, v in n0.items() if v}}
        self.pw[0] = {0: 1}
        self.pw[2] = self._mul(self.pw[1], self.pw[1])
        self.pw[3] = self._mul(self.pw[2], self.pw[1])

    @staticmethod
    def _mul(A, B):
        R = {}
        Bi = list(B.items())
        for k1, c1 in A.items():
            for k2, c2 in Bi:
                k = k1 + k2
                R[k] = R.get(k, 0) + c1 * c2
        return {k: v for k, v in R.items() if v}

    def ms(self, code):
        S = []
        for j in range(self.q):
            S += [j] * ((code >> (2 * j)) & 3)
        return S

    def F_affine(self, t_order, P):
        """alpha (const), beta_j as Fraction vectors, for the chamber containing t_order (exact rationals)."""
        b, m, d, KB = self.b, self.m, self.d, self.KB
        alpha = [Fr(0)] * b
        beta = [[Fr(0)] * b for _ in range(self.q)]
        for j in (2, 3):
            D = d ** j
            Fm = Formula(b, D, P, P)
            sites = {}  # key -> {s: kappa numerator over d^j}
            for s in range(0, j + 1):
                src = self.pw[j - s]
                for k, c in src.items():
                    kk = k + s * (m + 1) * KB
                    # kappa^(s) = C(j,s) * c / d^(j-s) ; as numerator over d^j: C(j,s)*c*d^s
                    sites.setdefault(kk, {})[s] = comb(j, s) * c * d ** s
            keys = list(sites)

            def val(k):
                a, code = divmod(k, KB)
                return a + sum(t_order[jj] for jj in self.ms(code))
            keys.sort(key=val)
            vals = [val(k) for k in keys]
            assert all(x < y for x, y in zip(vals, vals[1:])), "t_order not generic"
            # upper fractions (kappa^(0) only; all s >= 1 terms are integers) and signs
            acc = 0
            phis = [0] * len(keys)
            for idx in range(len(keys) - 1, -1, -1):
                phis[idx] = acc
                acc = (acc + sites[keys[idx]].get(0, 0)) % D
            for idx in range(len(keys) - 1):
                k, kn = keys[idx], keys[idx + 1]
                ss = max(s for s, v in sites[k].items() if v)
                sg = 1 if sites[k][ss] > 0 else -1
                pv = Fm.pi(phis[idx], sg)
                a1, c1 = divmod(k, KB); a2, c2 = divmod(kn, KB)
                lin = [Fr(0)] * self.q
                for jj in self.ms(c2):
                    lin[jj] += 1
                for jj in self.ms(c1):
                    lin[jj] -= 1
                for c in range(b):
                    f = Fr(pv[c], P)
                    alpha[c] += (a2 - a1) * f
                    for jj in range(self.q):
                        if lin[jj]:
                            beta[jj][c] += lin[jj] * f
        return alpha, beta


def rank(A):
    M = [list(map(Fr, row)) for row in A]
    r = 0
    for c in range(len(M[0])):
        piv = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if piv is None:
            continue
        M[r], M[piv] = M[piv], M[r]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c] / M[r][c]
                M[i] = [x - f * y for x, y in zip(M[i], M[r])]
        r += 1
    return r


def solve(A, rhs):
    n = len(A)
    M = [list(map(Fr, row)) + [Fr(r)] for row, r in zip(A, rhs)]
    for c in range(n):
        piv = next(r for r in range(c, n) if M[r][c] != 0)
        M[c], M[piv] = M[piv], M[c]
        for r in range(n):
            if r != c and M[r][c] != 0:
                f = M[r][c] / M[c][c]
                M[r] = [x - f * y for x, y in zip(M[r], M[c])]
    return [M[i][n] / M[i][i] for i in range(n)]


def validate():
    """b = 8, q = 3: slopes of (7.1) == differences of the count formula on full site lists at exact chamber points."""
    from x2_root import build
    b, q = 8, 3
    I = build(b, q, 1, "ord", seed=21)
    p, d, P, m = I["p"], I["d"], I["P"], I["m"]
    Mac = Macro(b, m, I["C"], I["Dm"], I["Hc"], q)
    # an exact generic chamber point: offsets of a B3 set
    xs1, Vu = generic_offsets(q, 1)
    t = [Fr(x, Vu) for x in xs1]
    alpha, beta = Mac.F_affine(t, P)
    Atop = I["Atop"]; w = I["w"]; T = w
    Theta = 3 * T + 2 * w
    K = P * Theta * 4
    V = Vu * K; xs = [x * K for x in xs1]

    def N(V_, xs_):
        n, _ = root_poly(b, m, I["C"], I["Dm"], I["Hc"], {T: Atop}, V_, xs_)
        n2 = pmul(n, n); n3 = pmul(n2, n)
        N2, _ = Formula(b, d * d, P, w).count(sorted(n2.items()))
        N3, _ = Formula(b, d ** 3, P, w).count(sorted(n3.items()))
        return [x + y for x, y in zip(N2, N3)]
    N0 = N(V, xs)
    ok = True
    for j in range(q):
        x2 = list(xs); x2[j] += P
        dN = [x - y for x, y in zip(N(V, x2), N0)]
        ok &= dN == [P * x for x in beta[j]]
    dN = [x - y for x, y in zip(N(V + P, xs), N0)]
    ok &= dN == [P * x for x in alpha]
    tot = sum(alpha) + sum(sum(bj) * tj for bj, tj in zip(beta, t))
    print(f"X4 validate {'PASS' if ok else 'FAIL'}: b=8 q=3 m={m}: (7.1) slopes alpha, beta_j == count-formula differences; "
          f"sum F = {tot} (claim 5(m+1) = {5*(m+1)})")


def main(b, M0):
    t0 = time.time()
    p, d, Pf, ups = params(b)
    P = order(b, d ** 3)
    q = p + 1
    us, u = u_def(b)
    As, Al, tnom, e0 = marginals(b, u)
    rho = e0 / 12
    marg = [As] + Al + [As]
    thr = Fr(1, 2 * (p - 1))
    assert all(min(v) >= thr for v in marg), "IC fails"
    m = 2 * (p - 1) * M0
    strings = [lemma41_string(p, v, M0)[0] for v in marg]
    L = [0] * m
    C, Dm, cst = macro_coeffs(b, strings, L)
    Hc = 0
    Mac = Macro(b, m, C, Dm, Hc, q)
    t1 = time.time()
    alpha, beta = Mac.F_affine(tnom, P)
    t2 = time.time()
    z = tnom[-1]

    def F(t):
        return [alpha[c] + sum(t[j] * beta[j][c] for j in range(q)) for c in range(b)]

    def S(t):
        tt = [Fr(0)] + list(t) + [Fr(1)]
        Sv = [Fr(0)] * b
        Sv[0] = (1 - t[0]) * As[0]
        for c in range(1, p):
            Sv[c] = (1 + t[0] - t[-1]) * As[c] + sum((t[l] - t[l - 1]) * Al[l - 1][c] for l in range(1, p + 1))
        Sv[p] = sum((t[l] - t[l - 1]) * Al[l - 1][0] for l in range(1, p + 1)) + (2 * t[0] - t[-1]) * As[0]
        return Sv

    def Fid(t):
        return [m * (2 * s + 3 * uu) for s, uu in zip(S(t), u)]
    F0 = F(tnom); Fi0 = Fid(tnom)
    assert Fi0 == [Fr(5 * m, b)] * b, "Lemma 5.4(b)"
    assert sum(F0) == 5 * (m + 1), sum(F0)
    G0 = [x - y for x, y in zip(F0, Fi0)]
    g1 = sum(abs(x) for x in G0)
    # slopes of the ideal map
    Jfull = [[(Fid([tnom[i] + (1 if i == j else 0) for i in range(q)])[c] - Fi0[c]) for j in range(q)] for c in range(b)]
    gam = [[beta[j][c] - Jfull[c][j] for c in range(b)] for j in range(q)]
    gnorm = max(sum(abs(x) for x in gj) for gj in gam)
    # Lemma 7.5: B = Pi [beta_1..beta_p]; t* with t*_q = z
    Bm = [[beta[j][c] for j in range(p)] for c in range(p)]
    rhs = [Fr(5 * (m + 1), b) - F0[c] for c in range(p)]
    rk = rank(Bm)
    if rk < p:
        print(f"   [m={m}] ||F(t0) - F_id(t0)||_1 = {float(g1):.3f} (bound {2*p*p+5*p+25}); max_j ||gamma_j||_1 = {float(gnorm):.3f}")
        print(f"X4 b={b} m={m}: Pi[beta_1..beta_p] has rank {rk} < p = {p}: no solution t* (strings of the middle states "
              f"coincide at this M0); nonzero beta_j: {[j+1 for j in range(q) if any(beta[j])]}")
        return
    tau = solve(Bm, rhs)
    tstar = [tnom[j] + tau[j] for j in range(p)] + [z]
    Fs = F(tstar)
    assert all(x == Fr(5 * (m + 1), b) for x in Fs)
    taumax = max(abs(x) for x in tau)
    # J and iota
    Jp = [[Jfull[c][j] / m / 2 for j in range(p)] for c in range(p)]  # dS/dt
    iota = (1 + 3 / As[0]) / Fr(1, 20)
    # chamber test: order of all <=3-sums at t* vs at t0 (sample-free: the minimal gap of sums at t0 is >= e0)
    sums0 = []
    for r in range(4):
        for S_ in itertools.combinations_with_replacement(range(q), r):
            sums0.append((sum(tnom[j] for j in S_), sum(tstar[j] for j in S_)))
    sums0.sort()
    inversions = sum(1 for (a0, a1), (b0, b1) in zip(sums0, sums0[1:]) if b1 <= a1)
    bound73 = 2 * p * p + 5 * p + 25
    pred = iota / m * (5 + g1 + 0)
    print(f"X4 b={b} p={p} m={m} q={q} P={P}: F from (7.1) in the chamber of t0 [{t2-t1:.0f}s]")
    print(f"   Lemma 5.4(b) F_id(t0) = 5m/b: PASS; sum F = 5(m+1): PASS")
    print(f"   ||F(t0) - F_id(t0)||_1 = {float(g1):.3f}   (Lemma 7.3 bound 2p^2+5p+25 = {bound73}; total mass {5*(m+1)})")
    print(f"   max_j ||gamma_j||_1 = {float(gnorm):.3f}  (slope defect, per unit t; Lemma 7.5 uses <= 2c2/rho = {float(2*bound73/rho):.3e})")
    print(f"   rho = e0/12 = {float(rho):.3e}; iota = {float(iota):.1f} (<= 120p = {120*p})")
    print(f"   t* (t*_q = z): |t* - t0|_inf = {float(taumax):.4e}  = {float(taumax/rho):.3e} rho;  (iota/m)(5+||G||) = {float(pred):.3e}")
    print(f"   adjacent-sum order inversions between t0 and t*: {inversions} of {len(sums0)-1}  "
          f"(0 would mean t* in the chamber of t0)")
    print(f"   m needed by Lemma 7.5 (24 iota p^2/rho) = {float(24*iota*p*p/rho):.3e}")
    print(f"   ({time.time()-t0:.0f}s)")
    return dict(m=m, g1=g1, taumax=taumax, inv=inversions)


if __name__ == "__main__":
    if sys.argv[1] == "validate":
        validate()
    else:
        main(int(sys.argv[1]), int(sys.argv[2]))
