"""Truncated planted density G_k = projection of g = dPerm/dU onto Efron-Stein degree <= k (words [b]^b).
G_k(lam) = sum_{t<=k} (-1)^(k-t) C(b-t-1,k-t) b^t/(b)_t e_t(lam).  Exact rationals.
Usage: python3 -I gk.py b k1 k2 ...   prints per k: G_k(pand), max over non-pandigital profiles, argmax,
lower bound LB = U(p) + (1 - U(p) G(p)) / max_{non-p} G_+  (valid for M(b,k+1)), upper bound 1/G_k(p) (valid for M(b,2k+1)).
"""
import sys
from fractions import Fraction as Fr
from math import comb, factorial

def partitions(n, maxp=None):
    if maxp is None: maxp = n
    if n == 0:
        yield (); return
    for k in range(min(n, maxp), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest

def ff(x, k):
    r = 1
    for i in range(k): r *= x - i
    return r

def elem(lam, kmax):
    e = [1] + [0] * kmax
    for c in lam:
        for t in range(kmax, 0, -1):
            e[t] += e[t - 1] * c
    return e

def main():
    b = int(sys.argv[1]); ks = [int(x) for x in sys.argv[2:]]
    kmax = max(ks)
    profs = list(partitions(b))
    E = [elem(l, kmax) for l in profs]
    pand = profs.index(tuple([1] * b))
    Up = Fr(factorial(b), b ** b)
    for k in ks:
        coef = [Fr((-1) ** (k - t) * comb(b - t - 1, k - t) * b ** t, ff(b, t)) for t in range(k + 1)]
        G = [sum(coef[t] * e[t] for t in range(k + 1)) for e in E]
        Gp = G[pand]
        others = [(G[j], j) for j in range(len(profs)) if j != pand]
        mx, jm = max(others)
        LB = Up + (1 - Up * Gp) / mx if mx > 0 else Fr(1)
        LB = min(LB, Fr(1))
        am = ''.join(str(c) if c < 10 else '(%d)' % c for c in profs[jm])
        print(f"b={b} k={k}: G(p)={float(Gp):.6e} maxother={float(mx):.6e} at {am} ratio={float(mx/Gp):.4f} "
              f"LB[M(b,{k+1})]={float(LB):.6e} UB[M(b,{2*k+1})]=1/G(p)={float(1/Gp):.6e}", flush=True)

main()
