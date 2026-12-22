"""Checks for PROOF.md.  python3 -I checks.py part   (part in a, b, c, d)
a: Cantelli bound M(b,D) <= 2/(b+2) for D >= 5: E X, Var X exact vs profile law; compare with every LP value in out/.
b: Lemma 3 (agreement representation) exactly at small b: E_U[F_mu phi] = F_mu(1^b), max phi <= sum nu+ rho.
c: upper bound M(b,D) <= 1/||G_k||^2, k = floor((D-1)/2), vs LP values; Gamma-tail lower bound on w_k.
d: closed-form lower bound V_2(b, D*-1) (nodes 0,2,..,2k) : ln V_2 <= 0.85 b for 8 <= b <= BMAX; ratio to LP.
"""
import sys, os, re, math, glob
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from math import comb, factorial
from momlp import partitions, ff, F, model_prob

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, 'lpout') if os.path.isdir(os.path.join(HERE, 'lpout')) else os.path.join(HERE, '..', 'AGENDA', 'round2', 'out')

def lp_values():
    res = {}
    for fn in glob.glob(os.path.join(OUT, 'out_b*_D*.txt')) + glob.glob(os.path.join(HERE, 'out_lp', 'out_b*_D*.txt')):
        if fn.endswith('_blk.txt'): continue
        m = re.search(r'out_b(\d+)_D(\d+)\.txt', fn)
        s = open(fn).read()
        v = re.search(r'LP max ([0-9.e+-]+) = (\S+);', s)
        val = Fr(v.group(2)) if v.group(2) != '...' else float(v.group(1))
        res[(int(m.group(1)), int(m.group(2)))] = val
    return res

def a_s(b, s):
    return sum(comb(s, t) * (-1) ** (s - t) * Fr(b ** t, ff(b, t)) for t in range(s + 1))

def Gnorm(b, k):  # ||G_k||^2 = sum_{s<=k} C(b,s) a_s
    return sum(comb(b, s) * a_s(b, s) for s in range(k + 1))

def part_a():
    for b in range(8, 31):
        profs = list(partitions(b))
        q = [model_prob(l, b) for l in profs]
        X = [sum(comb(c, 2) for c in l) for l in profs]
        EX = sum(p * x for p, x in zip(q, X)); EX2 = sum(p * x * x for p, x in zip(q, X))
        assert EX == Fr(b - 1, 2) and EX2 - EX ** 2 == Fr((b - 1) ** 2, 2 * b), b
        assert (EX2 - EX ** 2) / EX2 == Fr(2, b + 2)
    print('a: E X = (b-1)/2, Var X = (b-1)^2/(2b), bound Var/E X^2 = 2/(b+2): exact for 8 <= b <= 30')
    for (b, D), v in sorted(lp_values().items()):
        if D >= 5:
            assert v <= Fr(2, b + 2)
            print(f'   b={b} D={D}: LP {float(v):.5f} <= 2/(b+2) = {2/(b+2):.5f}')

def agree_dist(lam, b):
    """P(A = a), A = #agreements between a fixed word of profile lam and a uniform permutation."""
    e = [1] + [0] * b
    for c in lam:
        for t in range(b, 0, -1): e[t] += e[t - 1] * c
    EC = [Fr(e[j], ff(b, j)) for j in range(b + 1)]   # E C(A,j)
    return [sum((-1) ** (j - a) * comb(j, a) * EC[j] for j in range(a, b + 1)) for a in range(b + 1)]

def part_b():
    from vlp import V
    for b, k in [(9, 2), (10, 3), (12, 4), (13, 5)]:
        Vv, nu, rho = V(b, k)
        nu = nu + [Fr(0)]
        beta = [Fr(comb(b, a) * (b - 1) ** (b - a), b ** b) for a in range(b + 1)]
        profs = list(partitions(b))
        q = [model_prob(l, b) for l in profs]
        phi = []
        for l in profs:
            P = agree_dist(l, b)
            assert sum(P) == 1 and all(x >= 0 for x in P)
            assert all(P[a] / beta[a] <= rho[a] for a in range(b))
            phi.append(sum(nu[a] * P[a] / beta[a] for a in range(b + 1)))
        mus = [mu for d in range(k + 1) for mu in partitions(d)]
        pand = tuple([1] * b)
        for mu in mus:
            assert sum(qq * F(mu, l) * ph for qq, l, ph in zip(q, profs, phi)) == F(mu, pand), mu
        mx = max(phi)
        assert mx <= Vv
        print(f'b: b={b} k={k}: E_U[F_mu phi] = F_mu(1^b) for all {len(mus)} mu with |mu| <= {k}; '
              f'max phi = {float(mx):.4e} <= V = {float(Vv):.4e}; LB 1/max phi = {float(1/mx):.4e}')

def part_c():
    lp = lp_values()
    for (b, D), v in sorted(lp.items()):
        k = (D - 1) // 2
        ub = 1 / Gnorm(b, k)
        assert v <= ub
        print(f'c: b={b} D={D}: LP {float(v):.5f} <= 1/||G_{k}||^2 = {float(ub):.5f}  (ratio {float(v/ub):.3f})')
    # Gamma-tail bound: for even k, w_k = C(b,k) a_k >= C(b,k) y^k e^{-t} t^{b+1}/(b+1)!, t = b/(1+y)
    for b in (20, 40, 80, 160):
        for k in (2, 4, 8, b // 5 // 2 * 2, b // 4 // 2 * 2):
            if k < 2: continue
            wk = comb(b, k) * a_s(b, k)
            assert wk >= 0
            best = -1e300
            for j in range(1, 400):
                y = j / 100
                t = b / (1 + y)
                lb = math.log(comb(b, k)) + k * math.log(y) - t + (b + 1) * math.log(t) - math.lgamma(b + 2)
                best = max(best, lb)
            assert best <= math.log(wk) + 1e-9
            print(f'c: b={b} k={k}: ln w_k = {math.log(wk):.3f} >= Gamma-tail bound {best:.3f}; ln||G_k||^2 = {math.log(Gnorm(b,k)):.3f}')

def V2(b, k, exact):
    """sum over i = k mod 2 of l_i(b) rho_{2i}; nodes 2i, i=0..k; l_i(b) = C(k,i) (x)_{k+1}/(k! (x-i)), x=b/2."""
    if exact:
        x = Fr(b, 2)
        xf = Fr(1)
        for j in range(k + 1): xf *= x - j
        tot = Fr(0)
        for i in range(k % 2, k + 1, 2):
            rho = Fr(b ** b, ff(b, 2 * i) * (b - 1) ** (b - 2 * i))
            tot += comb(k, i) * xf / (factorial(k) * (x - i)) * rho
        return math.log(tot.numerator) - math.log(tot.denominator)
    x = b / 2
    lxf = sum(math.log(x - j) for j in range(k + 1))
    terms = []
    for i in range(k % 2, k + 1, 2):
        lrho = b * math.log(b) - (math.lgamma(b + 1) - math.lgamma(b - 2 * i + 1)) - (b - 2 * i) * math.log(b - 1)
        terms.append(math.log(comb(k, i)) + lxf - math.lgamma(k + 1) - math.log(x - i) + lrho)
    m = max(terms)
    return m + math.log(sum(math.exp(t - m) for t in terms))

def part_d(bmax):
    lp = lp_values()
    worst = 0
    for b in range(8, bmax + 1):
        Ds = 2 * ((b - 1) // 5); k = Ds - 1
        if k < 1:
            continue
        lv = V2(b, k, exact=(b <= 200))
        worst = max(worst, lv / b)
        assert lv <= 0.85 * b, (b, lv)
        if (b, Ds) in lp or b % 100 == 0 or b <= 25:
            v = lp.get((b, Ds))
            print(f'd: b={b} D*={Ds}: ln V_2 = {lv:.3f} = {lv/b:.4f} b; lower bound e^-{lv/b:.3f}b; '
                  f'ln model = {math.lgamma(b+1)-b*math.log(b):.3f}' + (f'; LP {float(v):.4e}' if v is not None else ''))
    print(f'd: max over 8 <= b <= {bmax} of ln V_2 / b = {worst:.4f} (<= 0.85)')

if __name__ == '__main__':
    p = sys.argv[1]
    if p == 'a': part_a()
    if p == 'b': part_b()
    if p == 'c': part_c()
    if p == 'd': part_d(int(sys.argv[2]))
