"""EXACT optimum of the span-u representer family (W2/p12), by column generation with the exact rational simplex of
MB/momlp.py (imported unchanged).
  psi(c) = sum_{j=0}^{b} gamma_j beta_j u_j(c),  u_j(c) = e_j(c)/C(b, j),  beta_j = b^j/(b)_j,
  reproduction: sum_j gamma_j (j)_s = (b)_s for s = 0..k (k = D - 1)  =>  E_U[P psi] = P(pand) for P in S_D,
  hence M(b, D) >= 1/max_c psi(c)   (report §6, Lemma R).
gamma_0..gamma_k are eliminated (triangular system); free variables z_j = gamma_j, j > k.  Primal: min tau s.t.
tau - sum_j g_cj z_j >= const_c for every profile c.  Solved through its dual (rows: 1 + (b - k), columns: profiles in a
working set), adding the most violated profiles until none is violated; the final gamma is then checked EXACTLY on every
profile and for the reproduction identities.  Output: the exact certified bound.
Usage: python3 -I repcg.py b D [D ...]
"""
import sys, os, time
from fractions import Fraction as Fr
from math import comb, log
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from momlp import simplex_max, partitions, ff


def esym(b):
    E = []
    profs = list(partitions(b))
    for lam in profs:
        e = [1] + [0] * b
        for c in lam:
            for j in range(b, 0, -1):
                e[j] += c * e[j - 1]
        E.append(e)
    return profs, E


def run(b, D, profs, E):
    t0 = time.time()
    k = D - 1
    n = b + 1
    free = list(range(k + 1, n))
    nf = len(free)
    beta = [Fr(b ** j, ff(b, j)) for j in range(n)]
    # gamma_s = alpha_s + sum_f A[s][f] z_f   (s <= k);  gamma_j = z_j for j > k
    aff = {}
    for j in free:
        v = [Fr(0)] * (nf + 1); v[1 + free.index(j)] = Fr(1); aff[j] = v
    for s in range(k, -1, -1):
        v = [Fr(0)] * (nf + 1); v[0] = Fr(ff(b, s))
        for j in range(s + 1, n):
            w = ff(j, s)
            if w:
                v = [a - w * x for a, x in zip(v, aff[j])]
        aff[s] = [a / ff(s, s) for a in v]
    # g vector of a profile: psi(c) = sum_j beta_j u_j(c) aff[j]  -> (const, coefficients)
    coef = [beta[j] / comb(b, j) for j in range(n)]

    def gvec(e):
        v = [Fr(0)] * (nf + 1)
        for j in range(n):
            if e[j]:
                w = coef[j] * e[j]
                v = [a + w * x for a, x in zip(v, aff[j])]
        return v

    pand = profs.index(tuple([1] * b))
    work = [pand] + list(range(0, len(profs), max(1, len(profs) // (4 * (nf + 1)))))
    work = sorted(set(work))
    gcache = {}
    it = 0
    while True:
        it += 1
        for i in work:
            if i not in gcache:
                gcache[i] = gvec(E[i])
        # dual: max sum theta_c const_c  s.t. sum theta_c = 1, sum theta_c g_c = 0, theta >= 0
        A = [[Fr(1)] * len(work)] + [[gcache[i][1 + f] for i in work] for f in range(nf)]
        r = [Fr(1)] + [Fr(0)] * nf
        cobj = [gcache[i][0] for i in work]
        try:
            val, th, y = simplex_max(A, r, cobj)
        except RuntimeError as ex:
            # infeasible working set: add a spread of profiles
            add = [i for i in range(len(profs)) if i not in set(work)][::max(1, len(profs) // 200)][:200]
            work = sorted(set(work) | set(add))
            print(f"  it {it}: {ex}; working set -> {len(work)}", flush=True)
            continue
        tau = y[0]
        z = [-yy for yy in y[1:]]
        gam = [aff[j][0] + sum(aff[j][1 + f] * z[f] for f in range(nf)) for j in range(n)]
        # exact psi on every profile (common denominator)
        w = [gam[j] * coef[j] for j in range(n)]
        L = 1
        for x in w:
            L = L * x.denominator // __import__('math').gcd(L, x.denominator)
        W = [int(x * L) for x in w]
        vals = [sum(Wj * ej for Wj, ej in zip(W, e)) for e in E]
        tauL = tau * L
        viol = [i for i, v in enumerate(vals) if v > tauL]
        print(f"  it {it}: working set {len(work)}, tau = {float(tau):.6e}, violated profiles {len(viol)}, "
              f"{time.time() - t0:.0f}s", flush=True)
        if not viol:
            break
        viol.sort(key=lambda i: -vals[i])
        work = sorted(set(work) | set(viol[:max(20, nf)]))
    # final exact checks
    rep = all(sum(gam[j] * ff(j, s) for j in range(n)) == ff(b, s) for s in range(k + 1))
    mx = Fr(max(vals), L)
    ok = rep and mx == tau
    print(f"b={b} D={D}: EXACT span-u optimum tau = {tau} ~ {float(tau):.6e}; reproduction exact: {rep}; "
          f"max_c psi = tau: {mx == tau}; certified M(b,D) >= 1/tau = {float(1 / tau):.6e} (ln/b = {-log(float(tau)) / b:.4f}); "
          f"psi(pand)/tau = {float(Fr(vals[pand], L) / tau):.4f}; {time.time() - t0:.0f}s", flush=True)


if __name__ == '__main__':
    b = int(sys.argv[1])
    profs, E = esym(b)
    for D in map(int, sys.argv[2:]):
        run(b, D, profs, E)
