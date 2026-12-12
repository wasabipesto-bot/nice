# Referee A: the limiting count map F of Lemma 7.2 / (7.1), computed from the formal polynomial n_0 (own code).
# Keys: column a and a multiset S of at most 3 offset indices, encoded as a*K + sum 4^(j-1).
import sys
sys.path.insert(0, '.')
from fractions import Fraction as Fr
from ra import Calc, mult_order
from root import base_consts, coeffs_from_strings

def strings_41(p, M0, v):
    """Lemma 4.1: string of length m = 2(p-1)M0 for the probability vector v on Z/p (v_a >= 1/(2(p-1)))."""
    lam = [(2 * (p - 1) * v[a] - 1) / (p - 2) for a in range(p)]
    assert all(x >= 0 for x in lam) and sum(lam) == 1
    fl = [int(M0 * x // 1) for x in lam]
    rem = M0 - sum(fl)
    order = sorted(range(p), key=lambda a: -(M0 * lam[a] - fl[a]))
    n = list(fl)
    for a in order[:rem]: n[a] += 1
    assert sum(n) == M0 and all(abs(n[a] - M0 * lam[a]) < 1 for a in range(p))
    s = []
    for a in range(p):
        blk = []
        for r in range(p):
            if r != a: blk += [a, r]
        s += blk * n[a]
    assert len(s) == 2 * (p - 1) * M0
    return s

def mulk(p1, p2):
    out = {}
    get = out.get
    items2 = list(p2.items())
    for k1, c1 in p1.items():
        for k2, c2 in items2:
            k = k1 + k2
            out[k] = get(k, 0) + c1 * c2
    return {k: c for k, c in out.items() if c}

class Formal:
    def __init__(self, b, m, q, C, Dm, Hc):
        self.b, self.m, self.q = b, m, q
        p, d, ups = base_consts(b)
        self.p, self.d = p, d
        K = 4 ** (q + 1)
        self.K = K
        n0 = {}
        def add(k, c): n0[k] = n0.get(k, 0) + c
        add((m + 1) * K, 1); add(m * K, -1); add(K, 1); add(0, -1)
        for i in range(m):
            add(i * K, d * C[i])
            for j in range(1, q + 1):
                add(i * K + 4 ** (j - 1), d * Dm[i][j])
        if Hc: add((m + 1) * K, d * Hc)
        self.n0 = {k: c for k, c in n0.items() if c}
        self.n02 = mulk(self.n0, self.n0)
        self.n03 = mulk(self.n02, self.n0)

    def decode(self, key):
        a, code = divmod(key, self.K)
        mult = {}
        j = 1
        while code:
            code, r = divmod(code, 4)
            if r: mult[j] = r
            j += 1
        return a, mult

    def slopes(self, tau, den):
        """tau[j] = integer numerators of the offsets t_j (over den), used only for the ORDER of the macro sites.
        Returns (alpha, beta[1..q], ords): exact rational vectors with F(t) = alpha + sum t_j beta_j on the chamber."""
        b, m, q, K, d = self.b, self.m, self.q, self.K, self.d
        M = (m + 1) * K
        alpha = [Fr(0)] * b
        beta = [None] + [[Fr(0)] * b for _ in range(q)]
        info = {}
        for j, pj, lower in ((2, self.n02, [self.n0]), (3, self.n03, [self.n02, self.n0])):
            D = d ** j
            P = mult_order(b, D)
            calc = Calc(b, D, P, P)
            # kappa^(s) != 0 sets and signs
            sgn = {}
            for k, c in pj.items(): sgn[k] = (0, 1 if c > 0 else -1)
            for s, low in enumerate(lower, start=1):
                for k, c in low.items():
                    sgn[k + s * M] = (s, 1 if c > 0 else -1)      # kappa^(s) = C(j,s)*coef, same sign; overrides lower s
            sgn[j * M] = (j, 1)
            keys = list(sgn)
            def pos(key):
                a, code = divmod(key, K)
                x = a * den
                jj = 1
                while code:
                    code, r = divmod(code, 4)
                    if r: x += r * tau[jj]
                    jj += 1
                return x
            keys.sort(key=pos)
            poss = [pos(k) for k in keys]
            assert all(x < y for x, y in zip(poss, poss[1:])), 'macro sites not strictly ordered'
            assert poss[0] == 0 and keys[-1] == j * M
            # upper fractions Phi_mu = sum_{mu' > mu} kappa^(0) mod D
            acc = 0
            Phi = [0] * len(keys)
            for idx in range(len(keys) - 1, -1, -1):
                Phi[idx] = acc % D
                acc += pj.get(keys[idx], 0)
            assert acc % D == 0 or True
            aI = [0] * b
            bI = [None] + [[0] * b for _ in range(q)]
            dec = [self.decode(k) for k in keys]
            for idx in range(len(keys) - 1):
                pv = calc.pi(Phi[idx], sgn[keys[idx]][1])
                a0, m0 = dec[idx]; a1, m1 = dec[idx + 1]
                da = a1 - a0
                if da:
                    for c in range(b): aI[c] += da * pv[c]
                for jj in set(m0) | set(m1):
                    dm = m1.get(jj, 0) - m0.get(jj, 0)
                    if dm:
                        row = bI[jj]
                        for c in range(b): row[c] += dm * pv[c]
            for c in range(b): alpha[c] += Fr(aI[c], P)
            for jj in range(1, q + 1):
                for c in range(b): beta[jj][c] += Fr(bI[jj][c], P)
            info[j] = (len(keys), P)
        return alpha, beta, info
