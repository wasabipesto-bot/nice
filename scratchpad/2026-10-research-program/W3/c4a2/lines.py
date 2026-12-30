# C4A2 item 4 (b), (c): exact conditional law of one line fraction q and of the remaining counts, at toy sizes.
# Toy model (outside S(1): Q is small, d is relaxed so that a > 0 is possible; E is a SYNTHETIC list, not a root).
#   b = p*Q; a letter is c + Q*x with bin c in [0,Q), quotient x in [0,p).
#   Line (c1, c2, beta): points x in F_p, edge (c1 + Q*x, c2 + Q*((3x + beta) mod p)), a loop discarded, weight 1/p.
#   E: ordered list of m = b/5 distinct nonzero letters; E_i = first 2i letters; R_i = E minus E_i; C = rest (has 0).
#   Exact law under a match: V uniform a-subset of E; T0 uniform k-subset of C, k = l - m + a; independent.
#   q(P1,P2) = (1/p) #{x : l1 in A_P1, l2 in A_P2, l1 != l2, both nonzero}, A_marker = R_i & V,
#   A_background = (R_i - V) | T0 (zero removed by the nonzero condition).
# Computed exactly (Fractions): E_unif[q] by brute force over all colourings of the line letters with hypergeometric
# weights (exhaustive), E_ind[q] (independent colours with the same marginals), tau(P1)tau(P2), the deviations eta
# of the four category proportions of the line, and the one-sided tail Pr_unif[q >= E_ind q + lam] against
# exp(-p lam^2/4) and against (m+1)(|C|+1) exp(-p lam^2/4). For c1 != c2 a counting DP (exact, same law) is used at
# larger p and checked against brute force at p = 7.
import itertools, math, random, sys
from fractions import Fraction as F

def line_points(p, Q, c1, c2, beta):
    pts = []
    for x in range(p):
        l1 = c1 + Q * x
        l2 = c2 + Q * ((3 * x + beta) % p)
        if l1 != l2:
            pts.append((l1, l2))
    return pts

def setup(p, Q, seed, c1, c2, force, a):
    b = p * Q; s = b // 10; m = 2 * s
    z = (3 * b) // 4; d = a; l = b - z - d; k = l - m + a
    rng = random.Random(seed)
    onl = [c1 + Q * x for x in range(p)] + [c2 + Q * x for x in range(p)]
    onl = [v for v in dict.fromkeys(onl) if v != 0]
    E = rng.sample(onl, min(force, len(onl)))
    rest = [v for v in range(1, b) if v not in E]
    E += rng.sample(rest, m - len(E))
    rng.shuffle(E)
    return b, s, m, z, d, l, k, E

def categories(E, i, b):
    Ei = set(E[:2 * i]); Ri = set(E[2 * i:]); C = set(range(b)) - set(E)
    return Ei, Ri, C

def exact_brute(p, pts, E, i, b, a, k, P1, P2):
    Ei, Ri, C = categories(E, i, b)
    m = len(E)
    letters = sorted(set(v for pt in pts for v in pt))
    X = [v for v in letters if v in Ri]; Y = [v for v in letters if v in C]
    nC = len(C)
    dist = {}
    for jx in range(len(X) + 1):
        for S in itertools.combinations(X, jx):
            wS = F(math.comb(m - len(X), a - jx), math.comb(m, a)) if 0 <= a - jx <= m - len(X) else F(0)
            if wS == 0:
                continue
            Sset = set(S)
            for jy in range(len(Y) + 1):
                wU0 = F(math.comb(nC - len(Y), k - jy), math.comb(nC, k)) if 0 <= k - jy <= nC - len(Y) else F(0)
                if wU0 == 0:
                    continue
                for U in itertools.combinations(Y, jy):
                    Uset = set(U)
                    cnt = 0
                    for (l1, l2) in pts:
                        if l1 == 0 or l2 == 0:
                            continue
                        ok = True
                        for (v, P) in ((l1, P1), (l2, P2)):
                            if P == 'M':
                                ok &= (v in Ri and v in Sset)
                            else:
                                ok &= ((v in Ri and v not in Sset) or (v in C and v in Uset))
                        cnt += ok
                    dist[cnt] = dist.get(cnt, F(0)) + wS * wU0
    return dist

def exact_dp(p, pts, E, i, b, a, k, P1, P2):
    # valid when every letter occurs in at most one point (c1 != c2). State: (#X marked, #Y in T0, count).
    Ei, Ri, C = categories(E, i, b)
    m = len(E); nC = len(C)
    X = set(v for pt in pts for v in pt if v in Ri); Y = set(v for pt in pts for v in pt if v in C)
    st = {(0, 0, 0): 1}
    for (l1, l2) in pts:
        opts = []
        def colours(v):
            if v in Ri:
                return [('x', 1), ('x', 0)]
            if v in C:
                return [('y', 1), ('y', 0)]
            return [('n', 0)]
        for (t1, c1b) in colours(l1):
            for (t2, c2b) in colours(l2):
                dj = (t1 == 'x' and c1b) + (t2 == 'x' and c2b)
                du = (t1 == 'y' and c1b) + (t2 == 'y' and c2b)
                def good(v, t, cb, P):
                    if v == 0:
                        return False
                    if P == 'M':
                        return t == 'x' and cb == 1
                    return (t == 'x' and cb == 0) or (t == 'y' and cb == 1)
                hit = good(l1, t1, c1b, P1) and good(l2, t2, c2b, P2)
                opts.append((dj, du, int(hit)))
        new = {}
        for (j, u, c), w in st.items():
            for (dj, du, h) in opts:
                key = (j + dj, u + du, c + h)
                new[key] = new.get(key, 0) + w
        st = new
    dist = {}
    for (j, u, c), w in st.items():
        wj = F(math.comb(m - len(X), a - j), math.comb(m, a)) if 0 <= a - j <= m - len(X) else F(0)
        wu = F(math.comb(nC - len(Y), k - u), math.comb(nC, k)) if 0 <= k - u <= nC - len(Y) else F(0)
        if wj and wu:
            dist[c] = dist.get(c, F(0)) + w * wj * wu
    return dist

def analyse(p, Q, seed, c1, c2, beta, force, a, i, method, lams=(F(1, 10), F(2, 10), F(3, 10), F(4, 10), F(1, 2))):
    b, s, m, z, d, l, k, E = setup(p, Q, seed, c1, c2, force, a)
    pts = line_points(p, Q, c1, c2, beta)
    Ei, Ri, C = categories(E, i, b)
    nR, nC = len(Ri), len(C)
    alpha = F(a, m); kap = F(k, nC)
    rho = F(a, m) * F(m - 2 * i, b); sig = (1 - F(a, m)) * F(m - 2 * i, b) + F(l - m + a, b)
    # category proportions of the line (non-loop edges, weight 1/p), zero NOT removed (as in (5)); targets |c1||c2|/b^2
    def cat(v):
        return 'R' if v in Ri else ('C' if v in C else 'U')
    prop = {}
    for (l1, l2) in pts:
        key = cat(l1) + cat(l2)
        prop[key] = prop.get(key, F(0)) + F(1, p)
    size = {'R': F(nR, b), 'C': F(nC, b)}
    eta = {k2: prop.get(k2, F(0)) - size[k2[0]] * size[k2[1]] for k2 in ('RR', 'RC', 'CR', 'CC')}
    print(f"p={p} Q={Q} b={b} m={m} i={i} a={a} k={k} |R_i|={nR} |C|={nC} line=({c1},{c2},{beta}) "
          f"points={len(pts)} method={method}")
    print("  eta (line proportion minus product of category sizes): " +
          ", ".join(f"{k2}={float(v):+.4f}" for k2, v in eta.items()))
    g = {'M': {'R': alpha, 'C': F(0)}, 'B': {'R': 1 - alpha, 'C': kap}}
    for (P1, P2) in (('M', 'M'), ('M', 'B'), ('B', 'M'), ('B', 'B')):
        if method == 'brute':
            dist = exact_brute(p, pts, E, i, b, a, k, P1, P2)
        else:
            dist = exact_dp(p, pts, E, i, b, a, k, P1, P2)
        tot = sum(dist.values())
        assert tot == 1, tot
        Eu = sum(F(c, p) * w for c, w in dist.items())
        # independent-colour mean, exact: sum over points of product of marginal probabilities
        Ei_ = F(0)
        for (l1, l2) in pts:
            if l1 == 0 or l2 == 0:
                continue
            c1_, c2_ = cat(l1), cat(l2)
            if c1_ == 'U' or c2_ == 'U':
                continue
            Ei_ += F(1, p) * g[P1][c1_] * g[P2][c2_]
        tau = (rho if P1 == 'M' else sig) * (rho if P2 == 'M' else sig)
        # the predicted bound: E_ind <= tau1 tau2 + sum_{cats} g g |eta| (+ zero, which only lowers)
        slack = sum(g[P1][k2[0]] * g[P2][k2[1]] * abs(eta[k2]) for k2 in eta)
        corr = Eu - Ei_
        print(f"  ({P1},{P2}): E_unif q={float(Eu):.6f} E_ind q={float(Ei_):.6f} tau1tau2={float(tau):.6f} "
              f"E_unif-E_ind={float(corr):+.2e} (1/(4(m-1))={1/(4*(m-1)):.2e}) "
              f"E_ind<=tau+slack: {Ei_ <= tau + slack}")
        for lam in lams:
            tail = sum(w for c, w in dist.items() if F(c, p) >= Ei_ + lam)
            mc = math.exp(-p * float(lam) ** 2 / 4)
            print(f"    lam={float(lam):.1f}: Pr_unif[q >= E_ind q + lam]={float(tail):.3e}  exp(-p lam^2/4)={mc:.3e}"
                  f"  x(m+1)(|C|+1)={min(1.0, mc*(m+1)*(nC+1)):.3e}  holds_without_cost={float(tail) <= mc}")
    return

def remaining(p, Q, seed, a, force=0):
    # exact law of X_i = |R_i & V| by enumeration of all a-subsets of E (exhaustive), against the hypergeometric pmf,
    # and its two-sided tail against 2 exp(-2 (lam b)^2/(m-2i)) times the cost (m+1).
    b, s, m, z, d, l, k, E = setup(p, Q, seed, 0, 1, force, a)
    print(f"remaining counts: p={p} Q={Q} b={b} m={m} a={a}")
    subsets = list(itertools.combinations(range(m), a))
    for i in (1, s // 2, s - 1):
        cnt = {}
        for S in subsets:
            x = sum(1 for j in S if j >= 2 * i)
            cnt[x] = cnt.get(x, 0) + 1
        n = m - 2 * i
        hyp = {x: F(math.comb(n, x) * math.comb(m - n, a - x), math.comb(m, a)) for x in range(0, min(a, n) + 1)}
        exact = {x: F(c, len(subsets)) for x, c in cnt.items()}
        same = all(exact.get(x, 0) == hyp.get(x, 0) for x in set(exact) | set(hyp))
        mean = sum(F(x) * w for x, w in exact.items())
        rho_b = F(a, m) * n
        line = f"  i={i}: law==hypergeometric {same}; mean={mean} rho_i*b={rho_b}"
        for lam in (F(1, b), F(2, b), F(1, 20), F(1, 10)):
            t = sum(w for x, w in exact.items() if abs(F(x, b) - F(a, m) * F(n, b)) >= lam)
            bd = 2 * math.exp(-2 * (float(lam) * b) ** 2 / max(n, 1))
            line += f"; lam={float(lam):.4f}: tail={float(t):.3e} bound(no cost)={bd:.3e} with cost={min(1,bd*(m+1)):.3e}"
        print(line)

if __name__ == "__main__":
    which = sys.argv[1] if len(sys.argv) > 1 else 'all'
    if which in ('small', 'all'):
        # p = 7: brute force, both a distinct-bin line and a same-bin line; DP cross-check
        for (c1, c2, beta) in ((3, 8, 2), (5, 5, 1)):
            for a in (0, 2, 5):
                for i in (1, 3, 6):
                    analyse(7, 10, 11, c1, c2, beta, 8, a, i, 'brute')
        for a in (2, 5):
            for i in (1, 6):
                d1 = exact_brute(7, line_points(7, 10, 3, 8, 2), setup(7, 10, 11, 3, 8, 8, a)[7], i, 70, a,
                                 setup(7, 10, 11, 3, 8, 8, a)[6], 'B', 'M')
                d2 = exact_dp(7, line_points(7, 10, 3, 8, 2), setup(7, 10, 11, 3, 8, 8, a)[7], i, 70, a,
                              setup(7, 10, 11, 3, 8, 8, a)[6], 'B', 'M')
                print(f"DP vs brute at p=7 a={a} i={i}: identical={d1 == d2}")
        remaining(7, 10, 11, 5)
        remaining(11, 10, 5, 4)
    if which in ('big', 'all'):
        for (p, a, i) in ((11, 6, 2), (31, 10, 5), (31, 10, 25), (41, 12, 8)):
            analyse(p, 10, 7, 2, 7, 4, 2 * p // 2, a, i, 'dp',
                    lams=(F(1, 10), F(2, 10), F(3, 10), F(1, 2)))
    if which == 'rand':
        # E a random synthetic list (no letters forced onto the line): eta small, E_ind close to tau1 tau2
        for (p, a, i) in ((31, 10, 5), (53, 10, 5)):
            analyse(p, 10, 3, 2, 7, 4, 0, a, i, 'dp', lams=(F(1, 10), F(2, 10), F(3, 10)))
