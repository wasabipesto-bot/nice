# bre.py: the three-lane block-reset member of C6B (AGENDA/br.py, C6B/PROOF-PART1.md section 1) carried to EVEN k
# (k = 2 mod 4; for k = 0 mod 4, b = 1 mod 5 and I_b is empty). Exact integer arithmetic. Written for problem P9.
#
# Changes against the odd-k member (each forced, see P9-EVEN.md section 2):
#   3 | p, so the per-block p-digit reset 3 D* = J p - m needs 3 | m: m = 15 * 2^j (C6A's even-k choice);
#   h = v0/3 + kh p/3 and z = (p - v2 - m)/3 + kz p/3 need 3 | v0 and 3 | v2, hence 3 | V = F - s m, hence 3 | gam;
#   Gamma = m F / 3 mod p = -gam  (m F = 3((2^j - gam) p - gam));
#   every block slope is = J (mod 3): lam = (ell0, Gamma - 2 ell0, ell0 - Gamma) with ell0 = J (mod 3);
#   T numerators are = 0 (mod 3) only for a = kappa0 (mod 3), c = -kappa2 - lam2 (s - 1) (mod 3); they are divided exactly;
#   anchor: a + c + d = V^2/3 + Gamma s - 1 (mod p)  (V^2/3 an integer since 3 | V);
#   head c* = floor(b^(3/5)) (C6A, k = 2 mod 4); lengths (2L, 3L - 1).
# The lane geometry is q = 3: v0 = (p + e0)/3, v2 = v0 - V, e2 = e0 - 3V; s and e0 are free inputs (V may be large).
import sys

def iroot(x, e):
    lo, hi = 0, 1
    while hi ** e <= x: hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e <= x: lo = mid
        else: hi = mid
    return lo

def valid_js(k, gam, mu=15):
    b = 1 << k; p = b - 1
    return [j for j in range(1, k) if p - gam * (1 << (k - j)) > 0 and (p - gam * (1 << (k - j))) % 5 == 0]

def canonical_j(k, gam=3):
    """j with 5 | p - gam 2^(k-j) and b <= 216 m^3 < 4096 b (C6A's window b/216 <= m^3 < 512 b/27), m = 15 2^j."""
    b = 1 << k
    return [j for j in valid_js(k, gam) if b <= 216 * (15 << j) ** 3 and 27 * (15 << j) ** 3 < 512 * b]

def setup(k, j, s, e0, a, c, gam=3, J=1, ell0=-2, kh=0, kz=0, strict=True):
    assert k % 4 == 2 and k >= 6
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    assert p % 3 == 0
    assert gam % 3 == 0
    Gam = -gam
    m = 15 << j
    Fn = p - gam * (1 << (k - j)); assert Fn > 0 and Fn % 5 == 0, "5 does not divide p - gam 2^(k-j)"
    F = Fn // 5
    assert (m * F) % 3 == 0 and (m * F // 3 - Gam) % p == 0
    E = s * m; V = F - E
    assert s >= 2 and V % 3 == 0
    assert J in (1, 2) and (ell0 - J) % 3 == 0, "block slope of third 0 must be = J (mod 3)"
    Ds = (J * p - m) // 3
    lam = (ell0, Gam - 2 * ell0, ell0 - Gam)
    assert (3 * 0 + p + e0) % 9 == 0, "v0 = (p + e0)/3 must be divisible by 3"
    v0 = (p + e0) // 3
    v2 = v0 - V
    e2 = 3 * v2 - p
    assert v2 % 3 == 0 and 0 < v2 < p and 0 < v0 < p
    h = v0 // 3 + kh * (p // 3)
    z = (p - v2 - m) // 3 + kz * (p // 3)
    assert 0 <= h < p and 0 <= z < p
    assert (3 * h - v0) % p == 0 and (v2 + m + 3 * z) % p == 0
    kap0 = (3 * h - v0) // p
    kap2 = (v2 + m + 3 * z) // p
    beta = m * (m - 1) // 2
    a %= p; c %= p
    n0 = (a - kap0 - 3 * h * h) % p
    ns = (-kap2 - m * v2 - beta - c - lam[2] * (s - 1) + 3 * z * z) % p
    nb = (ell0 - m * v0 - beta - J - 6 * h * Ds) % p
    if strict:
        assert n0 % 3 == 0, "a must be = kappa0 (mod 3)"
        assert ns % 3 == 0, "c in the wrong class mod 3"
        assert nb % 3 == 0
    T0 = n0 // 3; Ts = ns // 3; Tb = nb // 3
    D2 = Ds * Ds % p
    def Tfun(i):
        return (Tb - (i - 1) * D2) % p
    S = (V * V // 3 + Gam * s - 1) % p          # a + c + d = V^2/3 + Gamma s - 1 (mod p)
    d = (S - a - c) % p
    v1c = p - 1 - v0 - v2
    assert 0 <= v1c < p
    cstar = iroot(b ** 3, 5)
    o = L - 3 - E
    return dict(k=k, b=b, p=p, L=L, gam=gam, Gam=Gam, j=j, m=m, F=F, s=s, E=E, V=V, J=J, Ds=Ds, q=3, j0=1,
                e0=e0, e2=e2, v0=v0, v2=v2, v1c=v1c, h=h, z=z, kap0=kap0, kap2=kap2, beta=beta, lam=lam,
                a=a, c=c, d=d, S=S, T0=T0, Ts=Ts, Tfun=Tfun, cstar=cstar, o=o, t=None, opp=None)

def fix_a(P_like_a, kap0):
    return P_like_a - ((P_like_a - kap0) % 3)

def Hcoef(P, i):
    if i == 0: return P['h']
    if i == P['s']: return P['z']
    return P['Ds']

def Tcoef(P, i):
    if i == 0: return P['T0']
    if i == P['s']: return P['Ts']
    return P['Tfun'](i)

def A_coeffs(P):
    p, s = P['p'], P['s']
    A = [p * Hcoef(P, i) + p * p * Tcoef(P, i) for i in range(s + 1)]
    A[0] += 1; A[s] -= 1
    return A

def make_n(P):
    k, p, E, s, m, L = P['k'], P['p'], P['E'], P['s'], P['m'], P['L']
    n = (P['cstar'] * p * p) << (k * (L - 3))
    n += ((1 << (k * E)) - 1) // p
    for i in range(s + 1):
        n += (Hcoef(P, i) + p * Tcoef(P, i)) << (k * (E - i * m))
    return n

def kron_pow(A, e, M):
    n = len(A)
    sh = (e * M.bit_length() + e * n.bit_length() + 8)
    X = 0
    for i, ci in enumerate(A): X += (ci % M) << (sh * i)
    Y = X
    for _ in range(e - 1): Y = Y * X
    mask = (1 << sh) - 1
    return [((Y >> (sh * i)) & mask) % M for i in range(e * (n - 1) + 1)]

def prefixes(C, B, M, count):
    W = []; w = 0
    for t in range(count):
        w = (w * B + C[t]) % M
        W.append(w)
    return W

def third_consts(P, a_):
    p = P['p']
    if a_ == 0: return 1, P['v0'], P['a'], P['lam'][0]
    if a_ == 1: return p - 2, P['v1c'], P['d'], P['lam'][1]
    return 1, P['v2'], P['c'], P['lam'][2]

def predicted_W3(P, t):
    p, s = P['p'], P['s']
    a_, i = divmod(t, s)
    u, v, w0, lam = third_consts(P, a_)
    return (u + p * v + p * p * ((w0 + lam * i) % p)) % p ** 3

def sq_consts(P, h_):
    p, s, m, Ds = P['p'], P['s'], P['m'], P['Ds']
    st = (m + 2 * Ds) % p
    if h_ == 0: return 1, (2 * P['h']) % p, st
    y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p
    return p - 1, y10, (-st) % p

def predicted_W2(P, t):
    p, s = P['p'], P['s']
    h_, i = divmod(t, s)
    u, y0, step = sq_consts(P, h_)
    return (u + p * ((y0 + i * step) % p)) % (p * p)

def cube_digit(P, a_, i, r):
    p = P['p']
    u, v, w0, lam = third_consts(P, a_)
    t1 = v + r * u
    X1 = t1 % p
    X2 = (w0 + lam * i + r * v + (r * (r - 1) // 2) * u + t1 // p) % p
    return X2 + (1 if X1 + X2 >= p else 0) + (1 if (X1 + X2 == p - 1 and u + X1 >= p) else 0)

def square_digit(P, h_, i, r):
    p = P['p']
    u, y0, step = sq_consts(P, h_)
    X1 = ((y0 + i * step) + r * u) % p
    return X1 + (1 if u + X1 >= p else 0)

W3, W2 = 9, 6

def excluded_rows(P, power, part, w):
    m, o = P['m'], P['o']
    rho = o % m
    X = set(range(m - w, m))
    offs = []
    if power == 3:
        if part == 0: offs = [rho, (2 * o) % m]
        elif part == 1: offs = [rho]
    else:
        if part == 0: offs = [rho]
    for off in offs:
        r0 = m - 1 - off
        for dd in range(w): X.add((r0 - dd) % m)
    return X

def describe(P):
    keys = ['k', 'j', 'gam', 'Gam', 'm', 's', 'E', 'V', 'o', 'J', 'e0', 'e2', 'lam', 'L', 'a', 'c', 'd']
    return " ".join("%s=%s" % (kk, P[kk]) for kk in keys)

# --- copied unchanged from AGENDA/br.py (digits_of, nlen, test) ---
def digits_of(x, k, count):
    """Base-2^k digits of x, positions 0..count-1 (little endian), as a list."""
    nb = (x.bit_length() + 7) // 8 + 8
    by = x.to_bytes(nb, 'little')
    mask = (1 << k) - 1
    out = [0] * count
    w = (k + 7) // 8 + 1
    for y in range(count):
        bit = k * y
        out[y] = (int.from_bytes(by[bit >> 3:(bit >> 3) + w], 'little') >> (bit & 7)) & mask
    return out

def nlen(x, k):
    return (x.bit_length() + k - 1) // k

def test(P, verbose=True):
    """K1: prefix residues against the exact powers of A. K2: formula digits against the true digits at every
    used position. Counts: exact D, exterior counts, proved sets."""
    k, b, p, s, m, E, L = P['k'], P['b'], P['p'], P['s'], P['m'], P['E'], P['L']
    res = {}
    A = A_coeffs(P)
    assert all(x > 0 for x in A), "a coefficient of A is not positive"
    B3 = pow(b, m, p ** 3); B2 = pow(b, m, p ** 2)
    C3 = kron_pow(A, 3, p ** 3); C2 = kron_pow(A, 2, p ** 2)
    Wc = prefixes(C3, B3, p ** 3, 3 * s); Wq = prefixes(C2, B2, p ** 2, 2 * s)
    res['K1_cube'] = sum(1 for t in range(3 * s) if Wc[t] != predicted_W3(P, t))
    res['K1_square'] = sum(1 for t in range(2 * s) if Wq[t] != predicted_W2(P, t))
    n = make_n(P)
    n2 = n * n; n3 = n2 * n
    l2, l3 = nlen(n2, k), nlen(n3, k)
    res['len_n'] = nlen(n, k); res['len_sum'] = l2 + l3; res['in_I'] = (l2 + l3 == b)
    d2 = digits_of(n2, k, l2); d3 = digits_of(n3, k, l3)
    seen = bytearray(b)
    for x in d2: seen[x] = 1
    for x in d3: seen[x] = 1
    res['D'] = sum(seen)
    # exterior of conjecture 3: all of n^2, and n^3 outside positions [L, 2L)
    ext = bytearray(b)
    for x in d2: ext[x] = 1
    for y in range(l3):
        if not (L <= y < 2 * L): ext[d3[y]] = 1
    res['ext_positions'] = l2 + l3 - L
    res['ext_distinct'] = sum(ext)
    mid = bytearray(b)
    for y in range(L, 2 * L): mid[d3[y]] = 1
    res['mid_distinct'] = sum(mid)
    res['mid_in_ext'] = sum(1 for y in range(L, 2 * L) if ext[d3[y]])
    # K2 and the proved sets
    bad3 = bad2 = 0; used3 = used2 = 0
    G = bytearray(b); Gext = bytearray(b); per = []
    for a_ in range(3):
        X = excluded_rows(P, 3, a_, W3)
        fam = bytearray(b); cnt = 0
        for i in range(s):
            base = 3 * E - (a_ * s + i) * m - 1
            for r in range(m):
                if r in X: continue
                y = base - r
                f = cube_digit(P, a_, i, r)
                used3 += 1
                if d3[y] != f: bad3 += 1
                fam[f] = 1; G[f] = 1
                if not (L <= y < 2 * L): Gext[f] = 1
        per.append(sum(fam))
    for h_ in range(2):
        X = excluded_rows(P, 2, h_, W2)
        fam = bytearray(b)
        for i in range(s):
            base = 2 * E - (h_ * s + i) * m - 1
            u, y0, step = sq_consts(P, h_)
            yy = (y0 + i * step) % p
            for r in range(m):
                if r in X: continue
                if h_ == 1 and (yy + r * u) % p == 0: continue
                y = base - r
                f = square_digit(P, h_, i, r)
                used2 += 1
                if d2[y] != f: bad2 += 1
                fam[f] = 1; G[f] = 1; Gext[f] = 1
        per.append(sum(fam))
    res.update(K2_cube_bad=bad3, K2_cube_used=used3, K2_square_bad=bad2, K2_square_used=used2,
               G=sum(G), G_ext=sum(Gext), fam_T0=per[0], fam_T1=per[1], fam_T2=per[2], fam_S0=per[3], fam_S1=per[4])
    return res

