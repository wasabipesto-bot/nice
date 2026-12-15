# Referee C: own lane bound L(k) (Lemma 5.4) and hypotheses H (H1a, H1c, H2) from the statements of Lemmas 4.1-5.4.
import sys
sys.path.insert(0, sys.argv[1])
from c6 import params

def pieces(lo, hi, p):  # lifted interval [lo, hi] (hi - lo < p) -> list of [x, y] in [0, p-1]
    assert hi - lo < p
    x = lo % p; y = x + (hi - lo)
    return [(x, y)] if y < p else [(x, p - 1), (0, y - p)]

def inter(P1, P2):
    tot = 0
    for (a, b) in P1:
        for (c, d) in P2:
            lo, hi = max(a, c), min(b, d)
            if hi >= lo:
                tot += hi - lo + 1
    return tot

def circ_dist(P1, P2, mod):  # min circular distance between two piece sets on Z/mod (0 if overlap)
    best = None
    for (a, b) in P1:
        for (c, d) in P2:
            if max(a, c) <= min(b, d):
                return 0
            for g in ((c - b) % mod, (a - d) % mod):
                best = g if best is None else min(best, g)
    return best

def run(k):
    P = params(k, withT=False)
    p, m, s, E = P['p'], P['m'], P['s'], P['E']
    a, c, h, z, Ds, V, J = P['a'], P['c'], P['h'], P['z'], P['Ds'], P['V'], P['J']
    v0, v2, v1c, w1, e0, e1, e2 = P['v0'], P['v2'], P['v1c'], P['w1'], P['e0'], P['e1'], P['e2']
    d = (-a - c + 2 - 3 * s + m * V + 3 * (h + z) ** 2 + 3 * (s - 1) * Ds * Ds) % p
    rho, rho2 = P['rho'], P['rho2']
    X2 = set(range(m - 9, m)); X1 = X2 | {(m - 1 - rho - dd) % m for dd in range(9)}
    X0 = X1 | {(m - 1 - rho2 - dd) % m for dd in range(9)}
    Xs = [X0, X1, X2]
    Y1 = set(range(m - 6, m)); Y0 = Y1 | {(m - 1 - rho - dd) % m for dd in range(6)}; Ys = [Y0, Y1]
    C2 = lambda r: r * (r - 1) // 2
    def ell(aa, r):
        if aa == 0:
            q = 12; t, rr = divmod(r, q); return a + rr * v0 + t * e0 + C2(r)
        if aa == 2:
            q = 12; t, rr = divmod(r, q); return c + rr * v2 + t * e2 + C2(r)
        q = 6; t, rr = divmod(r, q); return d + rr * w1 - t * e1 - 2 * C2(r)
    phi = [lambda r: r * v0 + C2(r), lambda r: r * w1 - 2 * C2(r), lambda r: r * v2 + C2(r)]
    w0 = [a, d, c]
    ok = True; notes = []
    for aa in range(3):
        for r in range(m):
            if (ell(aa, r) - w0[aa] - phi[aa](r)) % p:
                ok = False; notes.append(('L4.2 fails', aa, r)); break
    cube = []  # (third, digit pieces)
    Ntot = 0; Theta = 0
    for aa in range(3):
        q = 6 if aa == 1 else 12
        used = [r for r in range(m) if r not in Xs[aa]]
        Ntot += s * len(used)
        th = [(p - v0 - r) if aa == 0 else (p - v2 - r) if aa == 2 else (p - v1c + 2 * r - 1) for r in used]
        Theta += max(0, max(th) - min(th) - 1)
        lanes_pre = []
        for rr in range(q):
            rows = [r for r in used if r % q == rr]
            if not rows:
                continue
            vals = [ell(aa, r) for r in rows]
            steps = [vals[i + 1] - vals[i] for i in range(len(vals) - 1)]
            if aa == 1:
                if any(-st_ < s for st_ in steps): ok = False; notes.append(('H1a', aa, rr))
                lo, hi = vals[-1], vals[0] + s - 1
            elif aa == 2:
                if any(st_ < s for st_ in steps): ok = False; notes.append(('H1a', aa, rr))
                lo, hi = vals[0], vals[-1] + s - 1
            else:
                if any(st_ < s for st_ in steps): ok = False; notes.append(('H1a', aa, rr))
                lo, hi = vals[0] - 2 * (s - 1), vals[-1]
            if hi - lo >= p:
                ok = False; notes.append(('long lane', aa, rr)); continue
            pre = pieces(lo, hi, p)
            lanes_pre.append(pre)
            cube.append((aa, [(x, y + 1) for (x, y) in pre]))
        for i in range(len(lanes_pre)):
            for j in range(i + 1, len(lanes_pre)):
                if inter(lanes_pre[i], lanes_pre[j]):
                    ok = False; notes.append(('H1c', aa, i, j))
    # squares
    st = (m + 2 * J * p) // 3
    y10 = (2 * z + (s - 1) * st + m - 1) % p
    sq_X1 = []; sq_dig = []; NS = 0
    for hh in range(2):
        used = [r for r in range(m) if r not in Ys[hh]]
        NS += s * len(used)
        for l3 in range(3):
            nl = -(-(s - l3) // 3)
            if nl <= 0:
                continue
            if hh == 0:
                y = (2 * h + l3 * st) % p
                lo, hi = y + min(used), y + (nl - 1) * m + max(used)
                pre = pieces(lo, hi, p); dg = [(x, y_ + 1) for (x, y_) in pre]
            else:
                y = (y10 - l3 * st) % p
                lo, hi = y - (nl - 1) * m - max(used), y - min(used)
                pre = pieces(lo, hi, p); dg = [(x + 1, y_ + 1) for (x, y_) in pre]
            if hi - lo >= p:
                ok = False; notes.append(('H2 long', hh, l3))
            sq_X1.append(pre); sq_dig.append(dg)
    for i in range(len(sq_X1)):
        for j in range(i + 1, len(sq_X1)):
            if circ_dist(sq_X1[i], sq_X1[j], p) < 2:
                ok = False; notes.append(('H2 dist', i, j))
    NS -= 3  # X1 = 0 positions of half 1: at most one per half-1 lane (values distinct in a lane)
    ov_sc = sum(inter(cd, sd) for (_, cd) in cube for sd in sq_dig)
    ov_cc = sum(inter(cube[i][1], cube[j][1]) for i in range(len(cube)) for j in range(i + 1, len(cube))
                if cube[i][0] != cube[j][0])
    L = NS + Ntot - Theta - ov_sc - ov_cc
    b = p + 1
    return dict(k=k, H=ok, notes=notes[:5], L_over_b=round(L / b, 6), ok34=4 * L >= 3 * b, NS=NS, NC=Ntot,
                Theta=Theta, ov_sc=ov_sc, ov_cc=ov_cc)

if __name__ == '__main__':
    for k in map(int, sys.argv[2:]):
        print(run(k), flush=True)
