"""Span-u representer family (W2/p12), high-precision version.  Same family and same exact final check as repcg2.py;
the LP min tau (over the free gamma_j, j > k, after exact elimination of the reproduction identities) is solved by
column generation with a dense simplex in 90-digit mpmath arithmetic (its dual: max sum theta_c const_c, sum theta = 1,
sum theta_c g_c = 0, theta >= 0, plus box columns |z_f| <= Zbox).  The final gamma is checked EXACTLY (rationals):
reproduction identities and max_c psi(c) over every profile.  Printed bound M(b, D) >= 1/max_c psi is exact.
Usage: python repmp.py b D [D ...]
"""
import sys, time
from fractions import Fraction as Fr
from math import comb, log, gcd
import mpmath as mp

mp.mp.dps = 220
EPS = mp.mpf(10) ** -150


def partitions(n, maxp=None):
    if maxp is None:
        maxp = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxp), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def ff(x, k):
    r = 1
    for i in range(k):
        r *= x - i
    return r


def lcm(a, b):
    return a * b // gcd(a, b)


def esym(b):
    profs = list(partitions(b))
    E = []
    for lam in profs:
        e = [1] + [0] * b
        for c in lam:
            for j in range(b, 0, -1):
                e[j] += c * e[j - 1]
        E.append(e)
    return profs, E


def simplex_max(A, r, cobj):
    """max cobj.x, A x = r (r >= 0), x >= 0; two-phase, Dantzig rule with tolerance; returns (val, x, y)."""
    m, n = len(A), len(A[0])
    T = [list(A[i]) + [mp.mpf(1) if j == i else mp.mpf(0) for j in range(m)] + [r[i]] for i in range(m)]
    basis = [n + i for i in range(m)]
    N = n + m

    def pivot(pr, pc):
        pv = T[pr][pc]
        T[pr] = [v / pv for v in T[pr]]
        for i in range(m):
            if i != pr and abs(T[i][pc]) > 0:
                f = T[i][pc]
                if f != 0:
                    T[i] = [a - f * bb for a, bb in zip(T[i], T[pr])]
        basis[pr] = pc

    def run(cost, allowed, maxit=20000):
        for _ in range(maxit):
            cb = [cost[j] for j in basis]
            best, bj = EPS, None
            inb = set(basis)
            for j in range(N):
                if not allowed(j) or j in inb:
                    continue
                red = cost[j] - mp.fsum(cb[i] * T[i][j] for i in range(m))
                if red > best:
                    best, bj = red, j
            if bj is None:
                return
            rows = [(T[i][-1] / T[i][bj], i) for i in range(m) if T[i][bj] > EPS]
            if not rows:
                raise RuntimeError('unbounded')
            pr = min(rows)[1]
            pivot(pr, bj)
        raise RuntimeError('iteration limit')

    cost1 = [mp.mpf(0)] * n + [mp.mpf(-1)] * m
    run(cost1, lambda j: True)
    if any(T[i][-1] > EPS * 1e10 for i in range(m) if basis[i] >= n):
        raise RuntimeError('infeasible')
    for i in range(m):
        if basis[i] >= n:
            for j in range(n):
                if abs(T[i][j]) > EPS and j not in basis:
                    pivot(i, j)
                    break
    cost2 = list(cobj) + [mp.mpf(0)] * m
    run(cost2, lambda j: j < n)
    x = [mp.mpf(0)] * n
    for i in range(m):
        if basis[i] < n:
            x[basis[i]] = T[i][-1]
    cb = [cost2[j] if basis[i] < n else mp.mpf(0) for i, j in enumerate(basis)]
    y = [mp.fsum(cb[i] * T[i][n + kk] for i in range(m)) for kk in range(m)]
    return mp.fsum(c * v for c, v in zip(cobj, x)), x, y


def mpf_to_fr(v):
    sign, man, exp, bc = mp.mpf(v)._mpf_   # (man_exp drops the sign)
    return (-1 if sign else 1) * Fr(man) * (Fr(2) ** exp)


def run(b, D, profs, E):
    t0 = time.time()
    k = D - 1
    n = b + 1
    free = list(range(k + 1, n))
    nf = len(free)
    beta = [Fr(b ** j, ff(b, j)) for j in range(n)]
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
    H = [[beta[j] / comb(b, j) * aff[j][f] for f in range(nf + 1)] for j in range(n)]
    Ld = [1] * (nf + 1)
    for f in range(nf + 1):
        for j in range(n):
            Ld[f] = lcm(Ld[f], H[j][f].denominator)
    Nn = [[int(H[j][f] * Ld[f]) for f in range(nf + 1)] for j in range(n)]
    LdM = [mp.mpf(L) for L in Ld]

    def grow(i):
        e = E[i]
        return [mp.mpf(sum(e[j] * Nn[j][f] for j in range(n) if e[j])) / LdM[f] for f in range(nf + 1)]

    pand = profs.index(tuple([1] * b))
    # initial working set: pand + profiles with few non-1 parts (near-pandigital) + a spread
    near = sorted(range(len(profs)), key=lambda i: sum(1 for c in profs[i] if c != 1))[:6 * (nf + 1)]
    spread = list(range(0, len(profs), max(1, len(profs) // (2 * (nf + 1)))))
    work = sorted(set([pand] + near + spread))
    g = {}
    Zbox = mp.mpf(10) ** 30
    it = 0
    while True:
        it += 1
        for i in work:
            if i not in g:
                g[i] = grow(i)
        # dual columns: profiles, then box columns +-e_f (cost -Zbox)
        cols = [(g[i][0], [mp.mpf(1)] + g[i][1:]) for i in work]
        for f in range(nf):
            for sg in (1, -1):
                v = [mp.mpf(0)] * (nf + 1); v[1 + f] = mp.mpf(sg)
                cols.append((-Zbox, v))
        A = [[col[1][rr] for col in cols] for rr in range(nf + 1)]
        r = [mp.mpf(1)] + [mp.mpf(0)] * nf
        val, th, y = simplex_max(A, r, [col[0] for col in cols])
        tau = y[0]
        z = [-yy for yy in y[1:]]
        boxused = any(th[len(work) + q] > EPS for q in range(2 * nf))
        # exact gamma and exact psi on every profile
        zf = [mpf_to_fr(v) for v in z]
        gam = [aff[j][0] + sum(aff[j][1 + f] * zf[f] for f in range(nf)) for j in range(n)]
        w = [gam[j] * beta[j] / comb(b, j) for j in range(n)]
        L = 1
        for x in w:
            L = lcm(L, x.denominator)
        W = [int(x * L) for x in w]
        vals = [sum(Wj * ej for Wj, ej in zip(W, e)) for e in E]
        mx = Fr(max(vals), L)
        thr = mpf_to_fr(tau) * (1 + Fr(1, 10 ** 30))
        viol = [i for i, v in enumerate(vals) if Fr(v, L) > thr]
        print(f"  it {it}: work {len(work)}, tau = {mp.nstr(tau, 8)}, exact max psi = {float(mx):.6e}, violated {len(viol)}, "
              f"box used {boxused}, {time.time() - t0:.0f}s", flush=True)
        # dual feasibility of y on the working set (diagnostic)
        dfe = max((g[i][0] - y[0] - mp.fsum(y[1 + f] * g[i][1 + f] for f in range(nf))) for i in work)
        print(f"     max dual violation on working set: {mp.nstr(dfe, 5)}", flush=True)
        if not viol:
            break
        viol.sort(key=lambda i: -vals[i])
        new = [i for i in viol if i not in set(work)]
        if not new:
            print("  stalled: all violated profiles already in the working set (numerical failure)", flush=True)
            break
        work = sorted(set(work) | set(new[:max(150, nf + 1)]))
    rep = all(sum(gam[j] * ff(j, s) for j in range(n)) == ff(b, s) for s in range(k + 1))
    imax = max(range(len(vals)), key=lambda i: vals[i])
    print(f"b={b} D={D}: family optimum tau ~ {mp.nstr(tau, 10)}; EXACT: reproduction {rep}, max_c psi = {float(mx):.8e} "
          f"(attained at {'.'.join(map(str, profs[imax][:12]))}{'...' if len(profs[imax]) > 12 else ''}; psi(pand) = "
          f"{float(Fr(vals[pand], L)):.8e}); CERTIFIED M(b,D) >= {float(1 / mx):.6e} (ln/b = {-log(float(mx)) / b:.4f}); "
          f"{time.time() - t0:.0f}s", flush=True)


if __name__ == '__main__':
    b = int(sys.argv[1])
    profs, E = esym(b)
    for D in map(int, sys.argv[2:]):
        run(b, D, profs, E)
