# C6M kill tests (rules fixed in SKETCH.md before the first run). Exact integers only.
# usage: python3 killtests.py k [k ...]      (k = 13 on ivory; 17, 19, contrasts on eventeo)
import sys, math, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6m_lib import *


def lam_exact(p):
    return sum(1.0 / math.sin(math.pi * h / p) for h in range(1, p)) / p


def lam_bound(p):
    m = (p - 1) // 2
    return (2 / math.pi) * (math.log(m) + 0.5773 + 1 / (2 * m)) + math.pi / (4 * (6 - math.pi ** 2 / 4))


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def status_sets(P, S0):
    """R_i^+(y) and R_j^-(y+1) as functions of y (sizes, and the piece structure)."""
    p, E = P['p'], P['E']
    nR = E - W3

    def zeta(i, r):
        return cube_yz(P, i, r)[1]
    zmin = {i: min(zeta(i, 0), zeta(i, nR - 1)) for i in (1, 2, 3)}
    zmax = {i: max(zeta(i, 0), zeta(i, nR - 1)) for i in (1, 2, 3)}
    return nR, zmin, zmax


def Rplus(P, i, y, nR):
    """#{r in R : y + zeta_i(r) >= p} and its status (0 empty, 1 partial, 2 full)."""
    p, h, d, E, M = P['p'], P['h'], P['d'], P['E'], P['M']
    if i == 1:      # zeta = 3h + r >= p - y  <=>  r >= p - y - 3h
        lo = max(0, p - y - 3 * h); hi = nR - 1
    elif i == 3:    # zeta = p - E - 3d + r >= p - y <=> r >= E + 3d - y
        lo = max(0, E + 3 * d - y); hi = nR - 1
    else:           # zeta = p + M - 2r >= p - y <=> 2r <= M + y
        lo = 0; hi = min(nR - 1, (M + y) // 2)
    c = max(0, hi - lo + 1)
    return c, (0 if c == 0 else (2 if c == nR else 1))


def Rminus(P, j, y1, nR):
    """#{s in R : y1 + zeta_j(s) <= p - 1} (no carry at value y1)."""
    p, h, d, E, M = P['p'], P['h'], P['d'], P['E'], P['M']
    if j == 1:      # 3h + s <= p - 1 - y1
        lo = 0; hi = min(nR - 1, p - 1 - y1 - 3 * h)
    elif j == 3:    # p - E - 3d + s <= p - 1 - y1  <=> s <= E + 3d - 1 - y1
        lo = 0; hi = min(nR - 1, E + 3 * d - 1 - y1)
    else:           # p + M - 2s <= p - 1 - y1 <=> 2s >= M + 1 + y1
        lo = max(0, -((-(M + 1 + y1)) // 2)); hi = nR - 1
    c = max(0, hi - lo + 1)
    return c, (0 if c == 0 else (2 if c == nR else 1))


def pieces_and_omega(P, S0, i, j, nR):
    p = P['p']
    pieces = []          # (y_start, y_end, st_i, st_j)
    omega = 0
    cur = None
    for y in range(0, p - 1):
        inY = (y + 1) not in S0
        ci, si = Rplus(P, i, y, nR)
        cj, sj = Rminus(P, j, y + 1, nR)
        if inY and ci and cj:
            omega += ci * cj
            key = (si, sj)
            if cur and cur[3] == key and cur[1] == y - 1:
                cur[1] = y
            else:
                cur = [y, y, None, key]
                pieces.append(cur)
        else:
            cur = None
    return pieces, omega


def T_piece(lam, iota):
    return (lam + iota) * (lam * lam + 0.4 * lam + 0.04 * (lam + iota))


def run(k):
    t0 = time.time()
    P = params(k)
    p, b, E = P['p'], P['b'], P['E']
    prime = all(p % q for q in range(3, int(p ** 0.5) + 1, 2))
    out = []
    pr = lambda *a: out.append(' '.join(str(x) for x in a))
    pr(f'=== k = {k}, p = {p} ({"prime" if prime else "composite"}), E = {E}, h = {P["h"]}, d = {P["d"]}, M = {P["M"]}')
    # K1: digit formulas against exact big-integer digits
    n = root(P)
    sq = digits(n * n, k); cu = digits(n ** 3, k)
    pr('in I_b (len n^2 + len n^3 = b):', len(sq) + len(cu) == b, (len(sq), len(cu)))
    Dexact = len(set(sq) | set(cu))
    pr('D exact', Dexact, 'D/b %.5f' % (Dexact / b), '4D >= 3b:', 4 * Dexact >= 3 * b)
    mism = 0; firstbad = {}
    for name in ('s1', 's2', 1, 2, 3):
        arr = sq if name in ('s1', 's2') else cu
        w = W2 if name in ('s1', 's2') else W3
        f = (lambda r: sq_top(P, r)) if name == 's1' else (lambda r: sq_bot(P, r)) if name == 's2' else (lambda r, i=name: cube_digit(P, i, r))
        bad = [r for r in range(E) if arr[position(P, name, r)] != f(r)]
        firstbad[name] = min(bad) if bad else None
        mism += sum(1 for r in bad if r < E - w)
    pr('K1 formula mismatches on clean ranges:', mism, '| first failing r per string (clean range ends at E-1-w):', firstbad, 'E-1 =', E - 1)
    vf = all(vertex_form(P, i, r) == cube_yz(P, i, r)[0] for i in (1, 2, 3) for r in range(0, E - W3, max(1, (E - W3) // 2000)))
    pr('vertex form y = K + a X^2 (sampled):', vf)
    # K2 square
    S0, cube = clean_sets(P)
    nS = E - W2
    pr('K2 |S0| =', len(S0), 'expected 2(E-7) =', 2 * nS, 'intervals [%d,%d] u [%d,%d]' % (2 * P['h'], 2 * P['h'] + nS - 1, 2 * P['d'] + W2 + 1, 2 * P['d'] + E))
    # K3 pre-carry injectivity
    nR = E - W3
    ys = {}
    rep = 0
    for i in (1, 2, 3):
        for r in range(nR):
            y = cube_yz(P, i, r)[0]
            if y in ys:
                rep += 1
            ys[y] = (i, r)
    pr('K3 pre-carry repeats among 3 strings:', rep, 'of', 3 * nR)
    # K4 identity
    Cset = set(cube[1] + cube[2] + cube[3])
    CminusS = len(Cset - S0)
    Pi = {i: sum(1 for v in cube[i] if v not in S0) for i in (1, 2, 3)}
    Nij = {}
    for i in (1, 2, 3):
        for j in (1, 2, 3):
            cnt = 0
            for r in range(nR):
                y, z = cube_yz(P, i, r)
                if y + z < p or y > p - 2 or (y + 1) in S0:
                    continue
                t = ys.get(y + 1)
                if t and t[0] == j:
                    y2, z2 = cube_yz(P, j, t[1])
                    if y2 + z2 < p:
                        cnt += 1
            Nij[(i, j)] = cnt
    ident = (CminusS == sum(Pi.values()) - sum(Nij.values())) if rep == 0 else 'n/a (repeats)'
    pr('K4 |C0\\S0| =', CminusS, '= sum P_i - sum N_ij ?', ident, '| D_clean = |S0|+|C0\\S0| =', len(S0) + CminusS, '(%.5f b)' % ((len(S0) + CminusS) / b), '4 D_clean >= 3b:', 4 * (len(S0) + CminusS) >= 3 * b)
    if not prime:
        pr('(composite p: K5-K8 not applicable; contrast only)')
        pr('secs %.1f' % (time.time() - t0)); return out
    lam = lam_exact(p); lamb = lam_bound(p)
    pr('lambda_p exact %.4f, analytic bound %.4f' % (lam, lamb))
    sp = math.sqrt(p)
    # K5 P_i lower bound
    S0p = S0 | {v - 1 for v in S0}
    for i in (1, 2, 3):
        cnt = sum(1 for r in range(nR) if cube_yz(P, i, r)[0] in S0p)
        main = nR * len(S0p) / p
        bnd = 2 * lam * (lam + nR / p) * sp
        pr('K5 string %d: #{y in S0\'} = %d, main %.1f, dev %.1f, dev/sqrt p %.3f, proved bound %.0f, within: %s' % (i, cnt, main, cnt - main, (cnt - main) / sp, bnd, abs(cnt - main) <= bnd))
    # K6/K8 N_ij against main term and the proved error
    tot_main = 0.0; tot_err = 0.0; npieces = 0
    for i in (1, 2, 3):
        for j in (1, 2, 3):
            pcs, omega = pieces_and_omega(P, S0, i, j, nR)
            eps = legendre((([1, -2, 1][i - 1]) * ([1, -2, 1][j - 1])), p)  # a_i a_j up to squares: (1/2)(1/2)~1, (1/2)(-1)~-2, (-1)(-1)=1
            Ncon = p - eps
            main = omega * Ncon / p ** 3
            prog = 0; T = 0.0
            for (y0, y1, _, (si, sj)) in pcs:
                par = 2 if ((i == 2 and si == 1) or (j == 2 and sj == 1)) else 1
                prog += par
                T += par * T_piece(lam, (y1 - y0 + 1) / p / par)
            err = 4 * sp * T
            tot_main += main; tot_err += err; npieces += prog
            pr('K6 N(%d,%d) = %d, main %.1f, dev %.1f (dev/sqrt p %.2f), progressions %d, proved |dev| <= %.3g: %s' % (i, j, Nij[(i, j)], main, Nij[(i, j)] - main, (Nij[(i, j)] - main) / sp, prog, err, abs(Nij[(i, j)] - main) <= err))
    pr('K8 total progressions:', npieces)
    mainP = sum(nR - nR * len(S0p) / p for i in (1, 2, 3))
    MainTotal = len(S0) + mainP - tot_main
    pr('K7 MainTotal = %.2f ; (847/1125) p = %.2f ; difference %.2f ; MainTotal/b = %.6f' % (MainTotal, 847 / 1125 * p, MainTotal - 847 / 1125 * p, MainTotal / b))
    pr('    sum N main %.2f vs (8/1125)p = %.2f' % (tot_main, 8 / 1125 * p))
    pr('    actual sum N = %d, actual sum P = %d' % (sum(Nij.values()), sum(Pi.values())))
    pr('secs %.1f' % (time.time() - t0))
    return out


if __name__ == '__main__':
    for k in map(int, sys.argv[1:]):
        print('\n'.join(run(k)), flush=True)
