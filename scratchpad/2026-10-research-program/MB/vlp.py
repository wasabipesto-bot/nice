"""V(b,k) = max { p(b) : deg p <= k, 0 <= p(a) <= rho_a for a = 0..b-1 },  rho_a = b^b / ((b)_a (b-1)^(b-a)).
Lower bound M(b,k+1) >= 1/V(b,k)  (PROOF.md, Lemma 3).  Solved as the primal
  min sum_a rho_a nu+_a  s.t.  sum_a (nu+_a - nu-_a) C(a,j) = C(b,j), j=0..k,  nu+,nu- >= 0
with the exact simplex of momlp.py; the dual polynomial is checked separately (p(a) in [0,rho_a]).
Usage: python3 -I vlp.py b k1 k2 ...
"""
import sys, math
from fractions import Fraction as Fr
from math import comb
sys.path.insert(0, __import__("os").path.dirname(__import__("os").path.abspath(__file__)))
from momlp import simplex_max, ff

def V(b, k):
    rho = [Fr(b ** b, ff(b, a) * (b - 1) ** (b - a)) for a in range(b)]
    A = [[Fr(comb(a, j)) for a in range(b)] + [Fr(-comb(a, j)) for a in range(b)] for j in range(k + 1)]
    r = [Fr(comb(b, j)) for j in range(k + 1)]
    c = [-x for x in rho] + [Fr(0)] * b
    val, x, y = simplex_max(A, r, c)
    Vv = -val
    nu = [x[a] - x[b + a] for a in range(b)]
    # checks: moment identities and objective
    for j in range(k + 1):
        assert sum(nu[a] * comb(a, j) for a in range(b)) == comb(b, j)
    assert sum(rho[a] * x[a] for a in range(b)) == Vv
    return Vv, nu, rho

if __name__ == '__main__':
    b = int(sys.argv[1])
    for k in map(int, sys.argv[2:]):
        Vv, nu, rho = V(b, k)
        pos = [a for a in range(b) if nu[a] > 0]
        print(f"b={b} k={k}: V={float(Vv):.6e} LB[M(b,{k+1})]=1/V={float(1/Vv):.6e} lnV/b={math.log(Vv)/b:.4f} "
              f"model={math.lgamma(b+1)-b*math.log(b):.3f}(ln) nu+ support {pos}", flush=True)
