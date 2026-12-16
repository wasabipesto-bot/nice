"""Referee A, PR 58: own exact recomputation of the scalar constants of PROOF.md (sections 1-6, 8).
Exact rationals throughout; sines and pi by enclosures (Taylor with remainder) where they enter."""
from fractions import Fraction as Fr
from math import gcd, isqrt
import itertools

PI_LO, PI_HI = Fr(314159265, 10 ** 8), Fr(314159266, 10 ** 8)


def sin_lo_hi(x):
    """enclosure of sin(x) for 0 <= x <= 4 (alternating Taylor, 12 terms; remainder below the last term)."""
    s, term, n = Fr(0), x, 1
    terms = []
    for j in range(14):
        terms.append(term)
        term = -term * x * x / ((2 * j + 2) * (2 * j + 3))
    s = sum(terms)
    rem = abs(term)
    return s - rem, s + rem


def sinpi(z):
    """enclosure of sin(pi z), z rational in [0,2]."""
    z = z % 2
    sign = 1
    if z > 1:
        z -= 1
        sign = -1
    if z > Fr(1, 2):
        z = 1 - z
    lo1, _ = sin_lo_hi(PI_LO * z)
    _, hi1 = sin_lo_hi(PI_HI * z)
    return (lo1, hi1) if sign == 1 else (-hi1, -lo1)


def f_hi(z):
    """upper bound of f(z) = (2-|z|+sin(pi|z|)/pi)/4 on [-2,2]."""
    z = abs(z)
    if z >= 2:
        return Fr(0)
    lo, hi = sinpi(z)
    sp = hi / PI_LO if hi >= 0 else hi / PI_HI
    return (2 - z + sp) / 4


def ceil(a):
    return -((-a.numerator) // a.denominator)


out = []
P = out.append

# ---------- thresholds and the two-threshold logic ----------
P("== thresholds ==")
worst = None
for i in range(23, 200):
    m = 3 << i
    b = m + 1
    E = ceil(Fr(84 * m, 1000))
    E2 = ceil(Fr(116 * m, 1000))
    L = ceil(Fr(b, 5))
    ok = L >= E + E2 - 1          # u <= E-1  =>  v = L-u >= L-E+1 >= E'
    slack = L - (E + E2 - 1)
    gok = Fr(m, 12) + 4 < E       # g >= 12 impossible for an end >= E (l <= m/g + 4)
    if i <= 60 or not ok or not gok:
        if i in (23, 24, 25, 57, 58) or not ok or not gok:
            P(f"i={i} E={E} E'={E2} L={L} L-(E+E'-1)={slack} m/12+4<E:{gok} m/11+4>=E:{Fr(m,11)+4>=E}")
    assert ok and gok
P("two-threshold inequality L >= E+E'-1 and m/12+4 < E hold for every i in 23..199 (and generally: E+E'-1 <= ceil(m/5) <= L)")

# ---------- section 3/4.1 constants at m0 ----------
P("== inversion constants (m0 = 3*2^23) ==")
m0 = 3 << 23
E0 = ceil(Fr(84 * m0, 1000))
T0 = (E0 - 5) // 2
P(f"E={E0} T={T0} T/m0={float(Fr(T0, m0)):.6f} >= .04199: {Fr(T0, m0) >= Fr(4199, 10 ** 5)}")
s_ = Fr(4199, 10 ** 5)
P(f"2b/T = {float(2 * Fr(m0 + 1) / T0):.4f} < 47.7: {2 * Fr(m0 + 1) / T0 < Fr(477, 10)}")


def mtheta_bound(r, gamma):
    """the bound m*theta <= r^(3/4)/(3.14 * .04199 * sqrt(gamma)); returns its 4th power."""
    return Fr(r ** 3) / ((Fr(314, 100) * s_) ** 4 * gamma ** 2)


def root4_floor(v):
    lo, hi = 0, 10 ** 9
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if Fr(mid ** 4) <= v:
            lo = mid
        else:
            hi = mid
    return lo


for d, r, gam, claim in [(1, 3, Fr(442, 10 ** 4), 83), (8, 3, Fr(442, 10 ** 4), 83), (3, 1, Fr(626, 10 ** 4), 31)]:
    v = mtheta_bound(r, gam)
    P(f"odd r: d={d} r={r} gamma={float(gam)}: m*theta <= {float(v) ** .25:.3f} (floor {root4_floor(v)}) <= {claim}: {v <= claim ** 4}")
for d, r, gam, claim in [(1, 384, Fr(442, 10 ** 4), 6300), (8, 384, Fr(442, 10 ** 4), 6300), (3, 128, Fr(626, 10 ** 4), 2310)]:
    v = mtheta_bound(r, gam)
    P(f"even r: d={d} r={r}: |t| = 2 m theta <= {2 * float(v) ** .25:.2f} < {claim}: {16 * v < claim ** 4}")
    # theta < .001 check: theta <= r^(3/4)/(2 T sqrt(gamma))
    th4 = Fr(r ** 3) / (16 * Fr(T0) ** 4 * gam ** 2)
    P(f"   theta^4 bound {float(th4):.3e} < 1e-12: {th4 < Fr(1, 10 ** 12)}")
# largest r | m/d below the cutoffs
for d, cut in [(1, 512), (8, 512), (3, 256)]:
    md = m0 // d
    P(f"largest even divisor of m/d below {cut} (d={d}): {max(r for r in range(2, cut, 2) if md % r == 0)}")
# sin(pi x) >= 3.14 x for x <= .001
lo, _ = sinpi(Fr(1, 1000))
P(f"sin(pi/1000) >= 3.14/1000: {lo >= Fr(314, 10 ** 5)}")

# ---------- nested subgroup costs ----------
P("== nested subgroup costs at m0 ==")
u = dict(zip(range(8, 18), map(Fr, ['.0626', '.0442', '.031251', '.0221', '.015626', '.011049', '.007813', '.005526',
                                     '.003911', '.002773'])))
beta0 = Fr(m0 + 1, m0)
for d, g, K, k0, last, claim in [(1, 1, 3, 9, 14, '.476'), (8, 4, 24, 9, 16, '.453'), (3, 3, 3, 8, 16, '.462')]:
    cg = 3 if g == 1 else 1
    ok_u = True
    for k in range(k0, last + 2):
        r = 2 ** k
        c1 = (1 + Fr(r * r, 4 * T0 * T0)) ** 2 < r * u[k] ** 2          # (1+r^2/4T^2)/sqrt r < u_k at r = 2^k
        c2 = Fr(m0, d) < u[k] ** 2 * T0 ** 2                             # sqrt(m/d)/T < u_k
        c3 = r < T0
        ok_u &= c1 and c2 and c3
    # u_{k0} equals gamma, and u decreasing
    dec = all(u[k] > u[k + 1] for k in range(8, 17))
    cost_text = Fr(8, (m0 + 1) ** 3) + 47.2 * 0  # placeholder
    tot_text = Fr(8, (m0 + 1) ** 3) + Fr(472, 10) * u[last + 1]
    tot_exact = Fr(8, (m0 + 1) ** 3) + Fr(472, 10) * u[last + 1]
    for k in range(k0, last + 1):
        kk = K * 2 ** k
        assert m0 % kk == 0 and kk % g == 0
        Mk = 2 * cg * (g + Fr(kk, T0)) * beta0 - Fr(1, 2)
        Nk = 1 + (T0 - 1) * g // kk
        Mk_exact = Fr(cg * Nk * (m0 + 1) * kk, m0) / Fr(T0, 2) - Fr(1, 2)   # Lemma 9 with n2 >= T/2
        tot_text += (u[k] - u[k + 1]) * Mk
        tot_exact += (u[k] - u[k + 1]) * Mk_exact
    # the same at i = 57 and 58 (monotone in m)
    P(f"d={d}: u-conditions for k={k0}..{last + 1}: {ok_u}, decreasing: {dec}; cost (text form) {float(tot_text):.5f} "
      f"< {claim}: {tot_text < Fr(claim)}; with exact N_k {float(tot_exact):.5f}; < 1/2: {tot_text < Fr(1, 2)}")

# ---------- section 4.2 ----------
P("== section 4.2 ==")
for d, D, R, tb in [(1, 12, 384, 6300), (8, 3, 384, 6300), (3, 2, 128, 2310)]:
    M = m0 // (d * D)
    assert M & (M - 1) == 0
    Pst = M // 4
    qmax = 4 * d * R - 1
    room = (3 if d != 3 else 2) * Pst + 2 * qmax * D
    eps = Fr(2 * d * D * tb) * beta0 / m0
    P(f"d={d}: M=m/{d * D} power of two; P=M/4={Pst}; room {room} <= E-6={E0 - 6}: {room <= E0 - 6}; 2eps={float(2 * eps):.5f} < 1/3")
    if d != 3:
        # second difference X P^2 / m mod 1 = Z m/(16 d D^2): denominator exactly 3 for every i >= 23
        for i in (23, 24, 57, 58, 100):
            m = 3 << i
            fr = Fr(m, 16 * d * D * D)
            assert fr.denominator == 3, (d, i, fr)
P("second difference Z*m/(16 d D^2) has exact denominator 3 for d=1,8 (Z prime to 3) at i=23,24,57,58,100")
t6 = 16 * 12 * 2310 * beta0
P(f"(6): |t'| < 16 m eps = 192*beta*|t| <= {float(t6):.2f} < 444000: {t6 < 444000}")
for i in (23, 24, 25, 26):
    m = 3 << i
    lhs = Fr(71, 10) * 3 * 444000 * 2 * 4
    # exact form of the reflection condition: 4 D |tau| (3qD/2 - beta) <= m with tau = d t, q = D = 2
    exact = 4 * 2 * 3 * 444000 * (6 - Fr(m + 1, m))
    P(f"i={i}: 7.1*3*444000*2*2^2 = {float(lhs):.4e} <= m={m}: {lhs <= m}; exact 4D|tau|(3qD/2-beta) = {float(exact):.4e} <= m: {exact <= m}")

# ---------- section 5 ----------
P("== section 5 (m1 = 3*2^58) ==")
for i in (57, 58):
    m = 3 << i
    E = ceil(Fr(84 * m, 1000)); E2 = ceil(Fr(116 * m, 1000))
    T = (E - 5) // 2
    beta = Fr(m + 1, m)
    gam = Fr(12, 10 ** 4)
    # even r: (1+r^2/4T^2)/sqrt r >= gamma  =>  r < 700000
    r = 700000
    c1 = (1 + Fr(r * r, 4 * T * T)) ** 2 < r * gam ** 2 and Fr(m, 1) < gam ** 2 * T ** 2
    mt = mtheta_bound(r, gam)
    c2 = mt < Fr(5500000) ** 4
    rows = []
    for d, D in [(1, 12), (8, 3), (3, 2)]:
        q = 4 * d * r
        a = Fr(71, 10) * d * 11000000 * q * D * D <= m
        bb = Fr(m, 4 * d * D) + 4 * q * D <= E - 6
        rows.append((d, a, bb, float(Fr(71, 10) * d * 11000000 * q * D * D / m)))
    odd = 47 * Fr(9, 1000) + Fr(477, 10) * gam + Fr(8, m ** 3) < Fr(1, 2)
    t200 = mtheta_bound(3, Fr(9, 1000)) < 200 ** 4
    half = 4 * 9 * 200 * 8 * (47 * 9 + beta) < m  # half-integer test: 3 beta D|tau|/m * ... crude form
    Mhalf = Fr(m, 24) + 3 * 47 * 9 <= E - 6
    P(f"i={i}: r<700000 bound {c1}; m*theta<5.5e6 {c2}; integer test (7.1 d|t|qD^2<=m, room) per d {rows}; "
      f"odd-r budget 47*.009+47.7*.0012+8/b^3<.5 {odd}; |t'|<200 {t200}; half-integer room M+3qD<=E-6 {Mhalf}")
P(f"odd-r budget value {float(47 * Fr(9, 1000) + Fr(477, 10) * Fr(12, 10 ** 4)):.5f}")

# ---------- table (7) ----------
P("== table (7) at m1 ==")
m1 = 3 << 58


def table(d):
    K = 3 if d == 3 else 3 * d
    rho = 9 if d == 3 else 1
    res = {}
    for q in range(1, 48):
        if q % 4 == 2 or (d == 8 and q % 2):
            continue
        active = []
        for j in range(1, 2 * K):
            e = gcd(K // d, j)
            r, N = (K // d) // e, j // e
            if N % q == 0:
                w = min(Fr(1), 2 * f_hi(Fr(j, K)) + Fr(2, m1))
                C = Fr(1) if r == 1 else Fr(578, 1000)
                active.append((w * C, Fr(759, 100) * q * r / N))
        if not active:
            continue
        passing = []
        for t in range(1, 201):
            if gcd(q, t) != gcd(q, m1) or (q & -q) != (t & -t):
                continue
            if d == 3 and t % 3:
                continue
            if d != 3 and q % 3 and t % 3 == 0:
                continue
            val = sum(w * min(Fr(1), (z / t) ** 2) for w, z in active)
            if val >= Fr(44, 100):
                passing.append(t)
        if passing:
            res[q] = passing
    return res


for d in (1, 8, 3):
    P(f"d={d}: {table(d)}")
# sqrt(3)*.578 >= 1 (C(3) >= 1/sqrt 3)
P(f"C(3)=.578 >= 1/sqrt(3): {3 * Fr(578, 1000) ** 2 >= 1}; 1/(3.14*.04199) < 7.59: {1 / (Fr(314, 100) * s_) < Fr(759, 100)}")

# ---------- section 6 constants ----------
P("== section 6 ==")
for d, g, q, t, lam, l in [(1, 1, 1, tt, 3, 3) for tt in (5, 7, 11, 13, 17, 19, 23, 25, 29)] + \
        [(8, 4, 4, 20, 3, 6), (8, 4, 4, 28, 3, 6), (3, 3, 1, 3, 1, 1), (3, 3, 3, 3, 1, 1)]:
    for i in (58,):
        m = 3 << i
        N0 = m // g
        Pp = N0 // l
        H0 = Pp // 10000
        c = Fr(115, 1000) if d == 3 else Fr(8, 100)
        E0_ = ceil(Fr(116 * m, 1000)) if d == 3 else ceil(Fr(84 * m, 1000))
        roomok = E0_ - 7 - 2 * q * lam * H0 >= c * m
        s0 = Fr(g * gcd(q, d // g), q)
        delta0 = max(Fr(0), (s0 - c * d * t / q) / 2) + Fr(d * t, m)
        v = Fr(d * t * lam * H0, m)
        vb = Fr(31, 10 ** 5) if d == 3 else Fr(3, 1000)
        spread = max(Fr(0), delta0 + v) - min(Fr(0), -delta0 - v)   # worst over the sign of delta(0)
        spread = delta0 + v if delta0 + v > 0 else 0
        dl = (Fr(983, 1000) if d == 3 else Fr(1, 2))
        S = Pp * 4 // 100
        R = Pp * 4 // 1000
        arc = N0 * (1 - spread) - 8 > 4 * l * R
        squares_ok = l * (2 * S + 2) <= ceil(Fr(84 * m, 1000)) - 3
        P(f"d={d} q={q} |t|={t}: room {roomok}; |delta(0)|<={float(delta0):.5f} < {float(dl)}: {delta0 < dl}; "
          f"v={float(v):.6f} < {float(vb)}: {v < vb}; spread {float(spread):.5f} < .9837: {spread < Fr(9837, 10 ** 4)}; "
          f"arc > 4lR: {arc}; l(2S+2) <= E-3: {squares_ok}")
Pp = 2 ** 55
H0, S, R = Pp // 10000, Pp * 4 // 100, Pp * 4 // 1000
# M lower bound with pi enclosures (3.14 < pi)
Mlb = Fr(R, Pp) - (Fr(Pp, 1) / (Fr(314, 100) * 3000 * S)) ** 2 - Fr(Pp * Pp) / (Fr(314, 100) ** 2 * R * S * 3000 ** 2)
P(f"M lower bound {float(Mlb):.6f} > .003: {Mlb > Fr(3, 1000)}")
fin = (Fr(H0 - 1, Pp) * Fr(S - 1, Pp) * Fr(3, 1000)) ** 2 * Pp
P(f"(H0/P)(S/P) M sqrt(P) at P=2^55 with M=.003, floors minus one: squared = {float(fin):.4f} > 1: {fin > 1}")
fin54 = (Fr(2 ** 54 // 10000 - 1, 2 ** 54) * Fr(2 ** 54 * 4 // 100 - 1, 2 ** 54) * Fr(3, 1000)) ** 2 * 2 ** 54
P(f"   (at P=2^54 it would be {float(fin54):.4f})")
sep = (16 ** 2 * 81 + 27 * 29 ** 2) * 3000 ** 3 < Pp
mx = max(q * q * rho * rho for q, rho in [(1, 1), (4, 1), (1, 9), (3, 9)])
mx2 = max(w ** 3 * t * t for w, t in [(1, 29), (1, 28), (3, 3)])
P(f"separation: (16^2*81+27*29^2)*3000^3 < 2^55: {sep}; actual max q^2 rho^2 = {mx}, max w^3 t^2 = {mx2}, "
  f"(sum)*3000^3 < 2^55: {(mx + mx2) * 3000 ** 3 < Pp}")
P(f"(10) margin 1.25^2*256*.0001 < 1: {Fr(125, 100) ** 2 * 256 * Fr(1, 10000) < 1}")

# ---------- section 8 local check ----------
P("== section 8 (mod 128 and the lift) ==")
for mod in (64, 128, 256):
    sig = {(s * v) % mod for s in (1, -1) for v in (1, 3, 9)}
    ends = [A for A in range(1, mod, 2) if 9 * A ** 3 % mod in sig]
    pairs = [(A, C) for A in ends for C in ends
             if 9 * A * A * (3 * C - 2 * A) % mod in sig and 9 * C * C * (3 * A - 2 * C) % mod in sig]
    uneq = [(A, C) for A, C in pairs if A != C]
    diff_res = [(A, C) for A, C in pairs if 9 * A ** 3 % mod != 9 * C ** 3 % mod]
    P(f"mod {mod}: signed set size {len(sig)}, end residues {ends}; passing pairs {len(pairs)}, unequal {uneq}, "
      f"pairs with different 9A^3 residue: {diff_res}")
# full check at small exponents i = 7..16: all odd A, C < 2^i with the four conditions imply A = C
for i in range(7, 17):
    mod = 1 << i
    sig = {(s * v) % mod for s in (1, -1) for v in (1, 3, 9)}
    ends = [A for A in range(1, mod, 2) if 9 * A ** 3 % mod in sig]
    bad = [(A, C) for A in ends for C in ends if A != C and 9 * A * A * (3 * C - 2 * A) % mod in sig
           and 9 * C * C * (3 * A - 2 * C) % mod in sig]
    P(f"i={i}: end roots {len(ends)}, unequal pairs passing all four: {len(bad)}")

print("\n".join(out))
