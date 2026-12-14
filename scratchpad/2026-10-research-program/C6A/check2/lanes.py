# Referee A (C6A check): own lane bound L(k) (PROOF Lemma 5.4) with the hypotheses checked as the referee derived
# them, plus the Theorem 7.1 containment (every Ext' within its ideal band +- eta*). Written from the text only.
import sys
from fractions import Fraction as Fr
sys.path.insert(0, '.')
from params import params, canonical_j


def C2(r):
    return r * (r - 1) // 2


def used_rows(P):
    m, rho, rho2 = P['m'], P['rho'], P['rho2']
    X2 = set(range(m - 9, m))
    X1 = X2 | {(m - 1 - rho - d) % m for d in range(9)}
    X0 = X1 | {(m - 1 - rho2 - d) % m for d in range(9)}
    Y1 = set(range(m - 6, m))
    Y0 = Y1 | {(m - 1 - rho - d) % m for d in range(6)}
    U = lambda X: [r for r in range(m) if r not in X]
    return U(X0), U(X1), U(X2), U(Y0), U(Y1)


def modint(lo, hi, p):
    """Integer interval [lo, hi] (hi - lo < p) reduced mod p: list of intervals in [0, p-1]."""
    assert hi - lo < p
    a, b = lo % p, hi % p
    if a <= b and hi - lo == b - a:
        return [(a, b)]
    return [(a, p - 1), (0, b)]


def enlarge(ivs):
    return [(x, y + 1) for (x, y) in ivs]


def inter(I, J):
    t = 0
    for (a, b) in I:
        for (c, d) in J:
            lo, hi = max(a, c), min(b, d)
            if hi >= lo:
                t += hi - lo + 1
    return t


def lane_data(P):
    p, s, m = P['p'], P['s'], P['m']
    R0, R1, R2, Q0, Q1 = used_rows(P)
    cube = []   # (third, lo, hi) integer extents of pre-carry values
    for th, R, q in ((0, R0, 12), (2, R2, 12), (1, R1, 6)):
        for rho in range(q):
            rows = [r for r in R if r % q == rho]
            if not rows:
                continue
            rf, rl = rows[0], rows[-1]
            if th == 0:
                l = lambda r: P['a'] + rho * P['v0'] + (r // 12) * P['e0'] + C2(r)
                lo, hi = l(rf) - 2 * (s - 1), l(rl)
            elif th == 2:
                l = lambda r: P['c'] + rho * P['v2'] + (r // 12) * P['e2'] + C2(r)
                lo, hi = l(rf), l(rl) + s - 1
            else:
                l = lambda r: P['d'] + rho * P['w1'] - (r // 6) * P['e1'] - 2 * C2(r)
                lo, hi = l(rl), l(rf) + s - 1
            # sanity: the lift agrees with x_a(r) mod p at every used row of the lane (Lemma 4.2)
            for r in (rf, rl, rows[len(rows) // 2]):
                if th == 0: x = (P['a'] + r * P['v0'] + C2(r)) % p
                elif th == 2: x = (P['c'] + r * P['v2'] + C2(r)) % p
                else: x = (P['d'] + r * P['w1'] - 2 * C2(r)) % p
                assert l(r) % p == x
            cube.append((th, rho, lo, hi))
    st = (P['m'] + 2 * P['J'] * p) // 3
    assert 3 * st == P['m'] + 2 * P['J'] * p
    y0 = [(2 * P['h'] + l * st) % p for l in range(3)]
    y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p
    y1 = [(y10 - l * st) % p for l in range(3)]
    sq = []
    for l in range(3):
        nl = -(-(s - l) // 3)
        sq.append((0, l, y0[l] + Q0[0], y0[l] + (nl - 1) * m + Q0[-1], nl))
        sq.append((1, l, y1[l] - (nl - 1) * m - Q1[-1], y1[l] - Q1[0], nl))
    return cube, sq, (R0, R1, R2, Q0, Q1)


def lane_bound(P):
    p, s, m = P['p'], P['s'], P['m']
    cube, sq, (R0, R1, R2, Q0, Q1) = lane_data(P)
    H = {}
    H['H1a'] = P['e0'] + 66 >= s and P['e2'] + 66 >= s and P['e1'] + 30 >= s
    ok_len = all(hi - lo < p for (_, _, lo, hi) in cube) and all(hi - lo < p for (_, _, lo, hi, _) in sq)
    H['len<p'] = ok_len
    if not ok_len:
        return None, H
    cm = [(th, rho, modint(lo, hi, p)) for (th, rho, lo, hi) in cube]
    disj = True
    for i in range(len(cm)):
        for j in range(i + 1, len(cm)):
            if cm[i][0] == cm[j][0] and inter(cm[i][2], cm[j][2]) > 0:
                disj = False
    H['H1c'] = disj
    sm = [(hh, l, enlarge(modint(lo, hi, p))) for (hh, l, lo, hi, _) in sq]
    sqdisj = all(inter(sm[i][2], sm[j][2]) == 0 for i in range(6) for j in range(i + 1, 6))
    H['H2(Ext\' disjoint)'] = sqdisj
    H['H1b'] = all(lo // p == hi // p for (th, _, lo, hi) in cube if th == 0)
    NS = s * len(Q0) + s * len(Q1) - 3
    Na = [s * len(R0), s * len(R1), s * len(R2)]
    Th0 = max(0, (R0[-1] - R0[0]) - 1)
    Th2 = max(0, (R2[-1] - R2[0]) - 1)
    Th1 = max(0, 2 * (R1[-1] - R1[0]) - 1)
    ce = [(th, enlarge(iv)) for (th, _, iv) in cm]
    ov_sc = sum(inter(I, J) for (_, I) in ce for (_, _, J) in sm)
    ov_cc = sum(inter(ce[i][1], ce[j][1]) for i in range(len(ce)) for j in range(i + 1, len(ce)) if ce[i][0] != ce[j][0])
    Lk = NS + sum(Na) - Th0 - Th1 - Th2 - ov_sc - ov_cc
    return dict(L=Lk, NS=NS, Na=Na, Theta=Th0 + Th1 + Th2, ov_sc=ov_sc, ov_cc=ov_cc), H


def eta_check(P):
    """Max deviation of every Ext' (cube, square digit extents) from its ideal band, divided by eta*.
    Bands (units U = p/180): T0 [8,11]+15rho, T2 [14,17]+15rho, T1 [2,8]+30rho', sq0 [10,22]+60kap, sq1 [50,62]+60kap;
    each lane is matched to the band (among its family) nearest to its midpoint."""
    p, s, m = P['p'], P['s'], P['m']
    U = Fr(p, 180)
    eta = 3 * m * m + 5 * s + 5 * m + 7
    cube, sq, _ = lane_data(P)
    fam = {('c', 0): [(8 + 15 * r, 11 + 15 * r) for r in range(12)], ('c', 2): [(14 + 15 * r, 17 + 15 * r) for r in range(12)],
           ('c', 1): [(2 + 30 * r, 8 + 30 * r) for r in range(6)], ('s', 0): [(10 + 60 * r, 22 + 60 * r) for r in range(3)],
           ('s', 1): [(50 + 60 * r, 62 + 60 * r) for r in range(3)]}
    worst = Fr(0)
    used = {}
    items = [(('c', th), lo, hi + 1) for (th, _, lo, hi) in cube] + [(('s', hh), lo, hi + 1) for (hh, _, lo, hi, _) in sq]
    for key, lo, hi in items:
        best = None
        for (bl, bh) in fam[key]:
            # shift the lifted interval by a multiple of p to be nearest the band
            mid = Fr(lo + hi, 2)
            bmid = (bl + bh) * U / 2
            q = round((mid - bmid) / p)
            l2, h2 = lo - q * p, hi - q * p
            dev = max(bl * U - l2, h2 - bh * U, 0)
            if best is None or dev < best[0]:
                best = (dev, (bl, bh))
        used.setdefault(key, []).append(best[1])
        worst = max(worst, best[0] / eta)
    distinct = all(len(set(v)) == len(v) for v in used.values())
    return float(worst), distinct


if __name__ == '__main__':
    ks = [int(x) for x in sys.argv[1:]] if len(sys.argv) > 1 else [k for k in range(27, 42) if k % 4]
    for k in ks:
        j = canonical_j(k)
        assert len(j) == 1, (k, j)
        P = params(k, j[0])
        b = P['b']
        res, H = lane_bound(P)
        w, dist = eta_check(P)
        if res is None:
            print(k, 'j', j[0], 'm', P['m'], 's', P['s'], H)
            continue
        print(f"k={k} j={j[0]} m={P['m']} s={P['s']} L/b={res['L'] / b:.5f} 4L>=3b:{4 * res['L'] >= 3 * b} "
              f"NS={res['NS']} Na={res['Na']} Th={res['Theta']} ovSC={res['ov_sc']} ovCC={res['ov_cc']} H={H} "
              f"maxdev/eta*={w:.4f} bands-distinct={dist}")
