"""PR 60 referee A: own evaluation of the section 2 inequalities (unit extraction, pass 1, pass 2) from the formulas of
XII5 (Lemmas 5, 6, 8, 9 with c_g = 2) and XII15 (Lemma F(ii), Proposition 1 (L1), Proposition 2 (L2), section 5 norms),
at the bar alpha = .0888, written from the formulas, not from bounds.py.
Numerics: double precision with explicit upward safety factors (relative 1e-9 on every computed sum, absolute tails as in
XII15 section 5); every margin reported is many orders larger than the rounding.  Usage: python3 ledger.py [M]"""
import math, sys

ALPHA = 0.0888
SAFE = 1 + 1e-9
NT = 200000

_cache = {}
def norms(a, beta):
    """upper bounds for S0(a,beta), S_1/2(a,beta) with N = NT terms + XII15 tails"""
    k = (a, beta)
    if k in _cache: return _cache[k]
    assert 0 < beta <= a and a + beta < 1, (a, beta)
    s0 = sh = 0.0
    pi2b = math.pi ** 2 * beta
    for n in range(1, NT + 1):
        t = abs(math.sin(math.pi * a * n) * math.sin(math.pi * beta * n)) / (pi2b * n * n)
        s0 += t; sh += t * math.sqrt(n)
    s0 = 2 * s0 * SAFE + 2 / (pi2b * NT) * SAFE
    sh = 2 * sh * SAFE + 4 / (pi2b * math.sqrt(NT)) * SAFE
    _cache[k] = (s0, sh)
    return s0, sh

def err(w, wb, p, pb, Q, d, M, T):
    u0, u1 = norms(w, wb)
    v0, v1 = norms(p, pb)
    B0 = (w + u0) * (1 - p + v0) - w * (1 - p)
    B1 = u1 * (1 - p + v0) + (w + u0) * v1
    return (math.sqrt(Q) * (d / M) ** 0.25 * B1 + math.sqrt(M) * B0 / T) * SAFE

D_OF = {1: 1, 4: 8, 8: 8, 9: 27}

def run(M, verbose=True):
    lines = []
    iota = 0.088799
    assert iota < ALPHA - 5 / M
    s0 = 0.04439
    T = (ALPHA * M - 6) / 2          # T >= (alpha m - 6)/2
    assert T >= s0 * M or not verbose
    T = max(T, 1)
    b = M + 1
    # ---------- unit extraction (section 2.1) ----------
    mass_all = 2 * b / T
    D = math.gcd(int(M), 2 ** 20 * 3 ** 12) if M == int(M) else 2 ** 20 * 3 ** 12
    D = 2 ** 20 * 3 ** 12            # worst case (largest D)
    mass_D = 4 * (1 + D / T) * b / M - 0.5     # c_g = 2, N_k <= 1 + T/D, n2 >= T/2
    Bbig = 1 / math.sqrt(2 ** 20) + (2 ** 20) ** 1.5 / (4 * T * T)
    Cfar = max(Bbig, math.sqrt(M) / T, 1 / math.sqrt(2 ** 20) + 1 / (4 * math.sqrt(T)))
    gam = 0.128
    lhs = mass_D * gam + mass_all * Cfar + 8 / b ** 3
    lines.append(('unit: mass at r|D * .128 + far', 0.5 - lhs, lhs))
    # r < 62: B_T(62) < .128
    B62 = (1 + 62 ** 2 / (4 * T * T)) / math.sqrt(62)
    lines.append(('unit: B_T(62) < .128', gam - B62, B62))
    # theta: sin(pi theta) <= sqrt(r^1.5/gam)/T with r <= 61
    sinb = math.sqrt(61 ** 1.5 / gam) / T
    th = sinb / 3.14 if sinb < 0.00314 else 1
    lines.append(('unit: m*theta < 450', 450 - M * th, M * th))
    # ---------- pass 1 ----------
    Q1, kap, a0, be, ga = 80, 400, 0.026, 0.012, 0.009
    e1 = M / (kap * T)
    lam = a0 * (1 - math.pi ** 2 * e1 ** 2 / 6) - (1 + math.pi ** 2 * e1 ** 2 / 4) / (3 * a0 * Q1 ** 2)
    for g in (4, 8, 9):
        w, p = (iota - be) * g, (a0 + ga + 2 / M) * g
        left = (w - p) * lam
        e = err(w, be * g, p, ga * g, 1, D_OF[g], M, T)
        lines.append((f'pass1 g={g}', left - e, (left, e)))
    # ---------- pass 2 ----------
    def p2(g, qa, qb, ua, ub, rho, x0, y0, z0):
        a1 = ALPHA - 2 * rho - 9 / M
        v = max(0.0, 1 - a1 * ua) / (2 * qa) + ub / (2 * M)
        room = iota - v
        bb, cc, nu = x0 * room, y0 * room, z0 * room
        w, p = (iota - bb) * g, (v + nu + cc + 2 / M) * g
        T2 = M * min(nu / ub, rho / qb) - 1
        if T2 < 1 or p + cc * g >= 1:
            lines.append((f'pass2 g={g} Q{qa}-{qb} U{ua}-{ub}', -1, 'inadmissible'))
            return
        e = err(w, bb * g, p, cc * g, qb, D_OF[g], M, T2)
        lines.append((f'pass2 g={g} Q{qa}-{qb} U{ua}-{ub}', (w - p) - e, (w - p, e)))
    dash = (0.0005, 0.23, 0.23, 0.09)
    p2(1, 80, 248, 1, 900, 0.006, 0.25, 0.18, 0.06)
    p2(1, 40, 79, 1, 900, 0.003, 0.22, 0.19, 0.08)
    p2(1, 16, 39, 1, 900, 0.002, 0.20, 0.18, 0.10)
    for g in (4, 8, 9):
        p2(g, 16, 80, 1, 400, *dash)
    for g in (1, 4, 8, 9):
        p2(g, 1, 15, 12, 900 if g == 1 else 400, *dash)
        p2(g, 12, 15, 1, 11, *dash)
    p2(1, 6, 15, 6, 11, *dash)
    for g in (4, 8, 9):
        p2(g, 6, 15, 3, 11, *dash)
    for g in (4, 9):
        p2(g, 3, 5, 6, 11, *dash)
    if verbose:
        for name, margin, val in lines:
            print(f'{name:40s} margin {margin: .6e}  values {val}')
    worst = min(lines, key=lambda t: t[1] if isinstance(t[1], float) else -1)
    return all(l[1] > 0 for l in lines), worst, lines

if __name__ == '__main__':
    M = float(sys.argv[1]) if len(sys.argv) > 1 else 1e16
    ok, worst, lines = run(M)
    print('ALL HOLD' if ok else 'SOME FAIL', 'binding:', worst[0], worst[1])
    # relative margins
    rel = []
    for name, margin, val in lines:
        if isinstance(val, tuple):
            rel.append((margin / val[1], name))
    rel.sort()
    print('smallest relative margins (margin/error):', rel[:4])
    # least M (grid of 10^(k/20)) at which every line holds with the same parameters
    lo = None
    for k in range(300, 321):
        Mk = 10 ** (k / 20)
        try:
            ok, worst, _ = run(Mk, verbose=False)
        except AssertionError:
            ok = False; worst = ('assert', 0)
        print(f'M = 10^{k/20:.2f}: {"hold" if ok else "FAIL"}  binding {worst[0]} {worst[1]:.3e}')
