"""Referee B, PR 310: own checks of the sampled freezing statements, from the definitions.

Times, cells, tags, counts, shifts, steps and coefficients are exact rationals (Fraction).
Complex values are computed in Decimal at PREC digits (e(x) by argument reduction of the
exact rational x modulo 1 and Taylor series); every residual of an identity is printed.
Ratio searches (sections R*) use double precision and the top cases are recomputed at PREC.
Standard library only.  Size limits: see LIMIT_* below.
"""
import sys, random, cmath, math
from fractions import Fraction as Q
from decimal import Decimal as Dec, getcontext
from math import ceil, floor

PREC = 80
getcontext().prec = PREC + 10
LIMIT_POINTS = 400      # sample points per configuration
LIMIT_TERMS = 200       # H * (number of frequencies)
EPS = Dec(10) ** (-60)  # stated error bound for one complex value (rounding at PREC digits)

# ---------- Decimal constants and e(x) ----------
def atan_inv(n):
    x = Dec(1) / n; x2 = x * x; s = x; t = x; k = 1
    while True:
        t = -t * x2; k += 2; d = t / k
        if abs(d) < Dec(10) ** (-(PREC + 8)): break
        s += d
    return s
PI = 16 * atan_inv(5) - 4 * atan_inv(239)

def cos_sin(th):
    c = Dec(1); s = Dec(0); term = Dec(1); n = 0
    tiny = Dec(10) ** (-(PREC + 8))
    while True:
        n += 1; term = term * th / n
        if n % 4 == 1: s += term
        elif n % 4 == 2: c -= term
        elif n % 4 == 3: s -= term
        else: c += term
        if abs(term) < tiny and n > 4: break
    return c, s

_cache = {}
def e(x):
    """e(x) = exp(2 pi i x) for an exact rational x, as a pair of Decimals."""
    x = Q(x)
    r = x - floor(x + Q(1, 2))
    v = _cache.get(r)
    if v is None:
        th = 2 * PI * Dec(r.numerator) / Dec(r.denominator)
        v = cos_sin(th)
        if len(_cache) < 2_000_000: _cache[r] = v
    return v

def cadd(a, b): return (a[0] + b[0], a[1] + b[1])
def csub(a, b): return (a[0] - b[0], a[1] - b[1])
def cmul(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def cscale(a, r): return (a[0] * r, a[1] * r)
def cabs2(a): return a[0] * a[0] + a[1] * a[1]
def cabs(a): return cabs2(a).sqrt()
def cdec(z): return (Dec(z[0].numerator) / Dec(z[0].denominator), Dec(z[1].numerator) / Dec(z[1].denominator))
ZERO = (Dec(0), Dec(0))

# ---------- objects from the definitions ----------
def window(N, xi, x, w):
    lo = ceil(N * x - xi); hi = ceil(N * (x + w) - xi)
    return list(range(lo, hi))

def sample(N, xi, j): return (Q(j) + xi) / N

def start(w, s): return Q(1, 2) + s * w

def cell(w, t):
    y = (t - Q(1, 2)) / w
    return max(0, floor(y))  # natural floor (Lean's Nat.floor: 0 for negatives)

def tag(w, t): return start(w, cell(w, t))

def slope(k, t): return 2 * k[0] * t + 3 * k[1] * t * t

def Fval(a, z):
    s = ZERO
    for k, c in a.items():
        s = cadd(s, cmul(c, e(k[0] * z[0] + k[1] * z[1])))
    return s

def A(a, H, beta, t, z):
    """H^-1 sum_{h<H} F(z + h beta (2t, 3t^2)); Lean's 1/0 = 0 at H = 0."""
    if H == 0: return ZERO
    s = ZERO
    for h in range(H):
        zz = (z[0] + h * beta * 2 * t, z[1] + h * beta * 3 * t * t)
        s = cadd(s, Fval(a, zz))
    return cscale(s, Dec(1) / H)

def pulse(H, beta, t, k):
    if H == 0: return ZERO
    s = ZERO
    for h in range(H): s = cadd(s, e(h * beta * slope(k, t)))
    return cscale(s, Dec(1) / H)

def diag(a, H, beta, t):
    return sum((cabs2(c) * cabs2(pulse(H, beta, t, k)) for k, c in a.items()), Dec(0))

def Zpt(R, t):
    x, y = R * t * t, R * t * t * t
    return (x - floor(x), y - floor(y))

def grid_mean(a, H, beta, t, q):
    s = Dec(0)
    for x in range(q):
        for y in range(q):
            s += cabs2(A(a, H, beta, t, (Q(x, q), Q(y, q))))
    return s / (q * q)

def degree(a): return max([max(abs(k[0]), abs(k[1])) for k in a] + [0])

def costD(D, H, beta, w):  # 256 pi D H |beta| w as Decimal
    return 256 * PI * D * H * Dec(abs(beta).numerator) / Dec(abs(beta).denominator) * Dec(w.numerator) / Dec(w.denominator)

# ---------- one configuration ----------
def run_config(N, xi, M, H, beta, a_q, R, out, stats, want_grid=2):
    a = {k: cdec(c) for k, c in a_q.items()}
    D = degree(a_q)
    w = Q(1, 4 * M)
    W = window(N, xi, Q(1, 2), Q(1, 4))
    assert len(W) <= LIMIT_POINTS and H * max(1, len(a)) <= LIMIT_TERMS
    ts = [sample(N, xi, j) for j in W]
    n = len(ts)
    # cells by Lean's window(start s, w), independently of the floor
    cnt = [len(window(N, xi, start(w, s), w)) for s in range(M)]
    union = sorted(j for s in range(M) for j in window(N, xi, start(w, s), w))
    assert union == W, "cover fails"
    for j, t in zip(W, ts):
        s = cell(w, t)
        assert 0 <= s < M and j in window(N, xi, start(w, s), w), "cell_eq fails"
        tg = tag(w, t)
        assert 0 <= tg <= 1 and 0 <= t <= 1 and 0 <= t - tg < w, "tagged fails"
    stats['points'] += n; stats['configs'] += 1
    stats['edges'] += sum(1 for t in ts if t == tag(w, t))
    if len(set(cnt)) > 1: stats['uneven'] += 1
    if 0 in cnt: stats['emptycell'] += 1
    if n == 0:
        stats['emptywin'] += 1
    # exact target_tags with arbitrary rational values v(start s)
    rng = random.Random(hash((N, xi, M)) & 0xffff)
    vq = [Q(rng.randint(-50, 50), rng.randint(1, 9)) for _ in range(M)]
    if n:
        lhs = sum(Q(cnt[s], n) * vq[s] for s in range(M))
        rhs = sum(vq[cell(w, t)] for t in ts) / n
        assert lhs == rhs, "target_tags exact fails"
        stats['tt_exact'] += 1
        eq = sum(vq) / M
        if eq != rhs: stats['eqw_exact_diff'] += 1
    # values
    Zs = [Zpt(R, t) for t in ts]
    tags = [tag(w, t) for t in ts]
    cost = costD(D, H, beta, w)
    raw_v = [cabs2(A(a, H, beta, t, Z)) for t, Z in zip(ts, Zs)]
    frz_v = [cabs2(A(a, H, beta, tg, Z)) for tg, Z in zip(tags, Zs)]
    dg_t = [diag(a, H, beta, t) for t in ts]
    dg_s = [diag(a, H, beta, start(w, s)) for s in range(M)]
    dg_tag = [dg_s[cell(w, t)] for t in ts]
    dhb = Dec(D * H) * Dec(abs(beta).numerator) / Dec(abs(beta).denominator) * Dec(w.numerator) / Dec(w.denominator)
    for r, f, dt, dtag in zip(raw_v, frz_v, dg_t, dg_tag):
        ch = abs(r - f); chd = abs(dt - dtag)
        if ch > cost + EPS: stats['power_fail'] += 1
        if chd > cost + EPS: stats['diag_fail'] += 1
        stats['pointwise'] += 1
        if dhb > 0:
            stats['max_ratio_power'] = max(stats['max_ratio_power'], ch / dhb)
            stats['max_ratio_diag'] = max(stats['max_ratio_diag'], chd / dhb)
        elif ch > EPS or chd > EPS:
            stats['zero_cost_nonzero_change'] += 1
    if n == 0:
        out.append(f"cfg N={N} xi={xi} M={M} H={H} beta={beta} D={D}: empty window, every mean 0")
        return
    raw = sum(raw_v) / n; frozen = sum(frz_v) / n
    target = sum(Dec(cnt[s]) / n * dg_s[s] for s in range(M))
    tagged_mean = sum(dg_tag) / n
    restored = sum(dg_t) / n
    rho = {k: sum(cabs2(pulse(H, beta, t, k)) for t in ts) / n for k in a}
    spectral = sum(cabs2(a[k]) * rho[k] for k in a)
    stats['res_target_tags'] = max(stats['res_target_tags'], abs(target - tagged_mean))
    stats['res_swap'] = max(stats['res_swap'], abs(restored - spectral))
    for k in a:
        if H > 0 and rho[k] > 1 + EPS: stats['rho_fail'] += 1
    lhs = abs(raw - spectral); rhs = abs(frozen - target) + 2 * cost
    if lhs > rhs + EPS: stats['chain_fail'] += 1
    stats['chain'] += 1
    # equal weights mutant (target with 1/M)
    teq = sum(dg_s) / M
    stats['eqw_max'] = max(stats['eqw_max'], abs(teq - tagged_mean))
    if lhs > abs(frozen - teq) + 2 * cost + EPS: stats['eqw_chain_fail'] += 1
    # tags at right end / centre, used consistently (target with the same tau) and inconsistently
    for name, off in (('right', w), ('centre', w / 2)):
        dg_s2 = [diag(a, H, beta, start(w, s) + off) for s in range(M)]
        tg2 = [cell(w, t) for t in ts]
        frz2 = [cabs2(A(a, H, beta, start(w, s) + off, Z)) for s, Z in zip(tg2, Zs)]
        ok = all(abs(x - y) <= cost + EPS for x, y in zip(raw_v, frz2))
        ok2 = all(abs(dg_t[i] - dg_s2[tg2[i]]) <= cost + EPS for i in range(n))
        tgt2 = sum(Dec(cnt[s]) / n * dg_s2[s] for s in range(M))
        same = abs(tgt2 - sum(dg_s2[s] for s in tg2) / n)
        stats[f'{name}_consistent_res'] = max(stats[f'{name}_consistent_res'], same)
        if not (ok and ok2): stats[f'{name}_cost_fail'] += 1
        mix = abs(target - sum(dg_s2[s] for s in tg2) / n)  # left-endpoint target vs shifted tags
        stats[f'{name}_mixed_max'] = max(stats[f'{name}_mixed_max'], mix)
    # Z moved with the time (spatial point at the tag)
    for t, tg, r in zip(ts, tags, raw_v):
        ch = abs(r - cabs2(A(a, H, beta, tg, Zpt(R, tg))))
        if ch > cost + EPS: stats['Ztag_fail'] += 1
        if dhb > 0: stats['Ztag_ratio'] = max(stats['Ztag_ratio'], ch / dhb)
    # Cauchy-Schwarz (bounded_test) with several multipliers of time
    Av = [A(a, H, beta, t, Z) for t, Z in zip(ts, Zs)]
    Gs = {
        'one': [(Dec(1), Dec(0))] * n,
        'zero': [ZERO] * n,
        'e(t^2)': [e(t * t) for t in ts],
        'e(-7t)': [e(-7 * t) for t in ts],
        'rational<=1': [cdec((Q(3, 5), Q(-4, 5))) if (j % 3) else cdec((Q(-1, 2), Q(1, 3))) for j in range(n)],
        'aligned': [(x[0] / cabs(x), -x[1] / cabs(x)) if cabs(x) > 0 else (Dec(1), Dec(0)) for x in Av],
        'space-too': [e(Z[0] - 2 * Z[1]) for Z in Zs],
    }
    for g, G in Gs.items():
        m = ZERO
        for gi, ai in zip(G, Av): m = cadd(m, cmul(gi, ai))
        m = cscale(m, Dec(1) / n)
        if cabs2(m) > raw + EPS: stats['cs_fail'] += 1
        stats['cs'] += 1
        if cabs2(m) > spectral + abs(raw - spectral) + EPS: stats['red_fail'] += 1
        # mutant |G| <= 2
        m2 = cabs2(cscale(m, Dec(2)))
        if m2 > raw + EPS: stats['G2_fail'] += 1
        stats['G2'] += 1
    # grid_mean spot checks (q = 2D + 1, and the alias q = 2D when D > 0)
    for t in ([ts[0], tags[-1]] if want_grid else [])[:want_grid]:
        q = 2 * D + 1
        stats['res_grid'] = max(stats['res_grid'], abs(grid_mean(a, H, beta, t, q) - diag(a, H, beta, t)))
        stats['grid'] += 1
        if D > 0:
            al = abs(grid_mean(a, H, beta, t, 2 * D) - diag(a, H, beta, t))
            stats['alias_max'] = max(stats['alias_max'], al)
    out.append(f"cfg N={N} xi={xi} M={M} H={H} beta={beta} D={D} R={R} n={n} counts={cnt} "
               f"raw={float(raw):.12g} spectral={float(spectral):.12g} |raw-spec|={float(lhs):.3e} "
               f"|frozen-target|+2cost={float(rhs):.3e} eqw={float(abs(teq - tagged_mean)):.3e}")

def gauss(rng, scale):
    return (Q(rng.randint(-9, 9), 10) * scale, Q(rng.randint(-9, 9), 10) * scale)

def families(rng):
    fams = []
    fams.append({(0, 0): (Q(2), Q(0))})                           # D = 0
    fams.append({(0, 0): (Q(1), Q(1))})                           # D = 0, |a| < 2
    fams.append({(-1, 0): (Q(0), Q(3, 5)), (0, 1): (Q(2, 5), Q(0)), (1, -1): (Q(3, 5), Q(-1, 5))})
    fams.append({(-2, 2): (Q(3, 10), Q(1, 5)), (0, 0): (Q(1, 4), Q(0)), (1, 2): (Q(0), Q(-7, 10))})
    fams.append({(1, 1): (Q(1), Q(0)), (-1, -1): (Q(1), Q(0))})    # extremal pair, D = 1
    fams.append({(2, 2): (Q(1), Q(0)), (-2, -2): (Q(0), Q(1))})    # D = 2
    fams.append({(1, 0): (Q(2), Q(0))})                           # one character, |a| = 2
    for _ in range(4):
        ks = rng.sample([(u, v) for u in range(-2, 3) for v in range(-2, 3)], 4)
        cs = [gauss(rng, Q(1)) for _ in ks]
        tot = sum(abs(complex(float(c[0]), float(c[1]))) for c in cs)
        sc = Q(2) / Q(ceil(tot * 1000) + 1, 1000) if tot > 0 else Q(1)
        fams.append({k: (c[0] * sc, c[1] * sc) for k, c in zip(ks, cs)})
    for f in fams:  # sum |a| <= 2 gives |F| <= 2 and |F(z)-F(v)| <= 4 pi D |z-v|_1 (so Regular D F)
        assert sum(math.hypot(float(c[0]), float(c[1])) for c in f.values()) <= 2 + 1e-12
    return fams

def main_suite(seed):
    rng = random.Random(seed)
    stats = {k: 0 for k in ['points', 'configs', 'edges', 'uneven', 'emptycell', 'emptywin', 'tt_exact',
                            'eqw_exact_diff', 'power_fail', 'diag_fail', 'pointwise', 'zero_cost_nonzero_change',
                            'rho_fail', 'chain_fail', 'chain', 'eqw_chain_fail', 'right_cost_fail', 'centre_cost_fail',
                            'Ztag_fail', 'cs_fail', 'cs', 'red_fail', 'G2_fail', 'G2', 'grid']}
    for k in ['max_ratio_power', 'max_ratio_diag', 'res_target_tags', 'res_swap', 'eqw_max', 'right_consistent_res',
              'centre_consistent_res', 'right_mixed_max', 'centre_mixed_max', 'Ztag_ratio', 'res_grid', 'alias_max']:
        stats[k] = Dec(0)
    out = []
    fams = families(rng)
    Ns = [Q(52), Q(56), Q(64), Q(193, 3), Q(60), Q(40), Q(37, 2), Q(100), Q(3), Q(9, 2), Q(1)]
    xis = [Q(0), Q(-1, 3), Q(1, 7), Q(-2), Q(5, 2), Q(99, 100)]
    Ms = [1, 2, 3, 4, 5, 7]
    Hs = [0, 1, 2, 3, 5, 8]
    betas = [Q(0), Q(31, 100), Q(-17, 100), Q(7, 100), Q(1, 20000), Q(3, 7), Q(-2, 9), Q(1, 2)]
    Rs = [Q(11), Q(1), Q(7, 3), Q(1000)]
    cfgs = set()
    want = int(sys.argv[2]) if len(sys.argv) > 2 else 160
    while len(cfgs) < want:
        cfgs.add((rng.choice(Ns), rng.choice(xis), rng.choice(Ms), rng.choice(Hs), rng.choice(betas),
                  rng.randrange(len(fams)), rng.choice(Rs)))
    for (N, xi, M, H, beta, fi, R) in sorted(cfgs, key=str):
        run_config(N, xi, M, H, beta, fams[fi], R, out, stats)
    return stats, out

def contributed_cases():
    """The 50 cases of the contributed control, recomputed with this file's own code at PREC digits."""
    res = []
    for n, xi, m in [(Q(52), Q(0), 3), (Q(56), Q(-1, 3), 4), (Q(64), Q(0), 4), (Q(193, 3), Q(1, 7), 5), (Q(60), Q(-2), 3)]:
        for H, beta in [(1, Q(31, 100)), (3, Q(7, 100)), (4, Q(-17, 100)), (5, Q(5, 100000)), (2, Q(0))]:
            for aq in [{(-1, 0): (Q(0), Q(6, 10)), (0, 1): (Q(4, 10), Q(0)), (1, -1): (Q(6, 10), Q(-2, 10))},
                       {(-2, 2): (Q(3, 10), Q(2, 10)), (0, 0): (Q(25, 100), Q(0)), (1, 2): (Q(0), Q(-7, 10))}]:
                a = {k: cdec(c) for k, c in aq.items()}
                D = degree(aq); w = Q(1, 4 * m)
                W = window(n, xi, Q(1, 2), Q(1, 4)); ts = [sample(n, xi, j) for j in W]
                cnt = [len(window(n, xi, start(w, s), w)) for s in range(m)]
                cost = costD(D, H, beta, w)
                Zs = [Zpt(Q(11), t) for t in ts]
                raw_v = [cabs2(A(a, H, beta, t, Z)) for t, Z in zip(ts, Zs)]
                frz_v = [cabs2(A(a, H, beta, tag(w, t), Z)) for t, Z in zip(ts, Zs)]
                dg_s = [diag(a, H, beta, start(w, s)) for s in range(m)]
                dg_t = [diag(a, H, beta, t) for t in ts]
                N_ = len(ts)
                weighted = sum(Dec(cnt[s]) * dg_s[s] for s in range(m)) / N_
                equal = sum(dg_s) / m
                raw = sum(raw_v) / N_; fixed = sum(frz_v) / N_; restored = sum(dg_t) / N_
                strict = (0 < cost < 1) and abs(fixed - raw) > Dec('1e-9') and abs(restored - weighted) > Dec('1e-9')
                res.append((len(set(cnt)) > 1, sum(1 for t in ts if t == tag(w, t)), abs(equal - weighted), strict))
    un = sum(r[0] for r in res); ed = sum(r[1] for r in res); st = sum(r[3] for r in res)
    gap = max(r[2] for r in res)
    return f"{len(res)} cases, {un} uneven, {ed} exact left endpoints, {st} strict, max equal-weight gap {gap:.10f}"

if __name__ == '__main__':
    what = sys.argv[1]
    if what == 'suite':
        stats, out = main_suite(20261231)
        for line in out: print(line)
        print('== STATS')
        for k in sorted(stats):
            v = stats[k]
            print(f"{k} = {v:.6e}" if isinstance(v, Dec) else f"{k} = {v}")
        print(f"256*pi = {float(256 * PI):.6f}")
    elif what == 'contrib':
        print(contributed_cases())

# ---------- ratio searches (double precision; top cases rechecked at PREC digits) ----------
def fA(a, H, beta, t, z):
    if H == 0: return 0j
    s = 0j
    for h in range(H):
        z0 = z[0] + h * beta * 2 * t; z1 = z[1] + h * beta * 3 * t * t
        for k, c in a.items():
            s += c * cmath.exp(2j * math.pi * (k[0] * z0 + k[1] * z1))
    return s / H

def fpulse(H, beta, t, k):
    x = beta * (2 * k[0] * t + 3 * k[1] * t * t)
    return sum(cmath.exp(2j * math.pi * h * x) for h in range(H)) / H

def fdiag(a, H, beta, t):
    return sum(abs(c) ** 2 * abs(fpulse(H, beta, t, k)) ** 2 for k, c in a.items())

def fams_search(D, rng):
    """(label, freq-scale) families with sum|a| = 2.  'poly' = degree D (Regular via Bernstein);
    'general' = frequencies up to 2D in each coordinate with l1-Lipschitz exactly 8 pi D (Regular D, Small)."""
    out = []
    ph = Q(rng.randint(0, 999), 1000)
    for lab, ks in [('poly', [(D, D), (-D, -D)]), ('poly', [(D, D), (-D, D)]), ('poly', [(D, 0), (-D, 0)]),
                    ('poly', [(D, D)]), ('poly', [(D, D), (0, 0)]), ('poly', [(D, D), (-D, -D), (D, -D), (-D, D)]),
                    ('general', [(2 * D, 2 * D), (-2 * D, -2 * D)])]:
        cs = [e(ph * j) for j in range(len(ks))]
        cs = [(c[0] * 2 / len(ks), c[1] * 2 / len(ks)) for c in cs]
        out.append((lab, {k: c for k, c in zip(ks, cs)}))
    return out

def search(mode, seed, trials):
    """mode: 'base' (ratio change/(D H |beta| w)), 'noH' (change/(D |beta| w)), 'noD' (change/(H |beta| w))."""
    rng = random.Random(seed)
    best = {}
    Hs = [2, 3, 4, 8, 16, 32] if mode != 'noH' else [16, 32, 64, 128, 256]
    Ds = [1, 2, 3, 5] if mode != 'noD' else [8, 16, 32, 64]
    for _ in range(trials):
        H = rng.choice(Hs); D = rng.choice(Ds)
        kappa = Q(rng.choice([1, 5, 20, 50, 100, 200, 400]), 1000)
        beta = kappa / (H * D) * rng.choice([1, -1])
        M = rng.choice([10, 100, 1000]); w = Q(1, 4 * M)
        t = Q(1, 2) + Q(rng.randint(0, 10 ** 6 - 1), 4 * 10 ** 6)
        u = t - w if t - w >= Q(1, 2) else t + w
        z = (Q(rng.randint(0, 10 ** 6), 10 ** 6), Q(rng.randint(0, 10 ** 6), 10 ** 6))
        for lab, aq in fams_search(D, rng):
            a = {k: complex(float(c[0]), float(c[1])) for k, c in aq.items()}
            p = abs(abs(fA(a, H, float(beta), float(t), (float(z[0]), float(z[1])))) ** 2
                    - abs(fA(a, H, float(beta), float(u), (float(z[0]), float(z[1])))) ** 2)
            dd = abs(fdiag(a, H, float(beta), float(t)) - fdiag(a, H, float(beta), float(u)))
            den = {'base': D * H, 'noH': D, 'noD': H}[mode] * abs(float(beta)) * float(w)
            for what, ch in (('power', p), ('diag', dd)):
                key = (lab, what)
                r = ch / den
                if key not in best or r > best[key][0]:
                    best[key] = (r, H, D, beta, w, t, u, z, aq)
    print(f"== search {mode} trials={trials}")
    for key, (r, H, D, beta, w, t, u, z, aq) in sorted(best.items()):
        a = {k: c for k, c in aq.items()}
        if key[1] == 'power':
            ch = abs(cabs2(A(a, H, beta, t, z)) - cabs2(A(a, H, beta, u, z)))
        else:
            ch = abs(diag(a, H, beta, t) - diag(a, H, beta, u))
        den = {'base': D * H, 'noH': D, 'noD': H}[mode] * Dec(abs(beta).numerator) / Dec(abs(beta).denominator) * Dec(w.numerator) / Dec(w.denominator)
        rr = ch / den
        print(f"{key[0]:8s} {key[1]:6s} max ratio (double) {r:.6f}; at {PREC} digits {float(rr):.10f} = {float(rr / PI):.6f}*pi; "
              f"exceeds 256pi: {rr > 256 * PI}; H={H} D={D} beta={beta} w={w} t={t} u={u} z={z} freqs={sorted(aq)}")

def exact_linear():
    """shift_diff and motion for the linear F(z) = 8 pi D (z1 + z2) (Regular D, not bounded): exact rationals.
    A(t,z) - A(u,z) = 8 pi D * beta * (H-1)/2 * (t-u)(2 + 3(t+u)); ratio to 64 pi D H |beta| w, and
    motion: max_h displacement_l1 / (8 H |beta| w)."""
    print("== exact linear F (ratios are exact rationals)")
    for dom, lo, hi in (('[0,1]', Q(0), Q(1)), ('sample [1/2,3/4)', Q(1, 2), Q(3, 4))):
        best = Q(0); bestm = Q(0)
        for H in (1, 2, 3, 10, 1000):
            for M in (1, 4, 100):
                w = Q(1, 4 * M)
                for t in [lo + (hi - lo) * Q(i, 40) for i in range(41)]:
                    for u in (t - w, t + w):
                        if not (lo <= u <= hi) or (dom != '[0,1]' and (t >= hi or u >= hi)): continue
                        r = Q(H - 1, 2 * H) * abs(t - u) * (2 + 3 * (t + u)) / (8 * w)
                        best = max(best, r)
                        disp = Q(H - 1) * (2 * abs(t - u) + 3 * abs(t + u) * abs(t - u))
                        bestm = max(bestm, disp / (8 * H * w))
        print(f"{dom}: max |A(t)-A(u)| / (64 pi D H |beta| w) = {best} = {float(best):.6f};"
              f" max motion / (8 H |beta| w) = {bestm} = {float(bestm):.6f}")

if __name__ == '__main__' and sys.argv[1] == 'search':
    exact_linear()
    for mode in ('base', 'noH', 'noD'):
        search(mode, 7 + len(mode), int(sys.argv[2]))
