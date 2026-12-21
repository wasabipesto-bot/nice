# br.py: block-reset roots with the skeleton 1 - X^s and general lane count, block slopes and synchronisation
# target (LINE-A-STEP1.md, sections 2 and 3). Exact integer arithmetic. Odd k only.
# It generalises C6A/c6a_lib.py (same notation; the canonical member of C6A is q = 12, gam = 9, ell0 = -2).
#
#   b = 2^k, p = b - 1, m = 5 * 2^j, F = (p - gam 2^(k-j))/5 (needs 5 | p - gam 2^(k-j)), Gamma = -gam/3,
#   s = F // m - t, E = s m, V = F - E (= v0 - v2),  D* = (J p - m)/3,
#   v0 = (j0 p + e0)/q with e0 >= s + q V, e0 = -j0 p (mod q);  v2 = v0 - V;
#   block slopes (lam0, lam1, lam2) = (ell0, Gamma - 2 ell0, ell0 - Gamma);
#   n = c* p^2 b^(L-3) + (b^E - 1)/p + sum_{i=0..s} (H_i + p T_i) b^(E - i m).
import sys

def iroot(x, e):
    lo, hi = 0, 1
    while hi ** e <= x: hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e <= x: lo = mid
        else: hi = mid
    return lo

def valid_js(k, gam):
    b = 1 << k; p = b - 1
    return [j for j in range(1, k) if p - gam * (1 << (k - j)) > 0 and (p - gam * (1 << (k - j))) % 5 == 0]

def setup(k, j, gam=9, q=12, j0=1, ell0=-2, t=0, a_frac=(8, 180), c_frac=(14, 180), a_abs=None, c_abs=None,
          e0_add=0, opp=False):
    # opp: steps of opposite sign in the outer thirds (e0 = +s, e2 <= -s - q m), so that the middle third does not
    # spread over rows; t is then counted from the least t that makes q V >= 2 s + q m + 12.
    assert k % 2 == 1 and k >= 5
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    assert gam % 3 == 0
    Gam = -gam // 3
    m = 5 << j
    Fn = p - gam * (1 << (k - j)); assert Fn > 0 and Fn % 5 == 0, "5 does not divide p - gam 2^(k-j)"
    F = Fn // 5
    if opp:
        tt = 0
        while True:
            s_ = F // m - tt; V_ = F - s_ * m
            if q * V_ >= 2 * s_ + q * m + 12: break
            tt += 1
        t = tt + t
    s = F // m - t; E = s * m; V = F - E
    assert s >= 2
    J = 1 if (p - m) % 3 == 0 else 2
    assert (J * p - m) % 3 == 0
    Ds = (J * p - m) // 3
    lam = (ell0, Gam - 2 * ell0, ell0 - Gam)
    # v0
    e0 = (s if opp else s + max(q * V, 0)) + e0_add
    e0 += (-j0 * p - e0) % q
    assert (j0 * p + e0) % q == 0
    v0 = (j0 * p + e0) // q
    v2 = v0 - V
    e2 = q * v2 - j0 * p
    assert 0 < v2 < p and 0 < v0 < p
    i3 = pow(3, -1, p)
    h = v0 * i3 % p
    z = (-(v2 + m)) * i3 % p
    assert (3 * h - v0) % p == 0 and (v2 + m + 3 * z) % p == 0
    kap0 = (3 * h - v0) // p
    kap2 = (v2 + m + 3 * z) // p
    beta = m * (m - 1) // 2
    a = (a_frac[0] * p) // a_frac[1] if a_abs is None else a_abs
    c = (c_frac[0] * p) // c_frac[1] if c_abs is None else c_abs
    a %= p; c %= p
    T0 = (a - kap0 - 3 * h * h) * i3 % p
    Ts = (-kap2 - m * v2 - beta - c - lam[2] * (s - 1) + 3 * z * z) * i3 % p
    base = ell0 - m * v0 - beta - J - 6 * h * Ds
    D2 = Ds * Ds % p
    Tb = base * i3 % p
    def Tfun(i):
        return (Tb - (i - 1) * D2) % p
    S = (V * V * i3 + Gam * s - 1) % p            # a + c + d = V^2/3 + Gamma s - 1 (mod p)
    d = (S - a - c) % p
    v1c = p - 1 - v0 - v2
    assert 0 <= v1c < p, "v0 + v2 >= p: the middle third leaves the range of the digit lemma"
    t_head = {1: (1, 5), 3: (2, 5)}[k % 4]
    cstar = iroot(b ** t_head[0], t_head[1])
    o = L - 3 - E
    assert o >= 0
    return dict(k=k, b=b, p=p, L=L, gam=gam, Gam=Gam, j=j, m=m, F=F, s=s, E=E, V=V, J=J, Ds=Ds, q=q, j0=j0,
                e0=e0, e2=e2, v0=v0, v2=v2, v1c=v1c, h=h, z=z, kap0=kap0, kap2=kap2, beta=beta, lam=lam,
                a=a, c=c, d=d, S=S, T0=T0, Ts=Ts, Tfun=Tfun, cstar=cstar, o=o, t=t, opp=opp)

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
    """(X0, W1, w_{a,0}, lambda_a): canonical base-p digits of the prefix residue of cube third a at block 0."""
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
    """(X0, y at block 0, per-block step) for square half h."""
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
    """Digit of n^3 at position 3E - (a s + i) m - 1 - r (Lemma 3.2 with canonical base-p digits)."""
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

def export(P, fh):
    """Parameter file for brset.c."""
    p, m, s = P['p'], P['m'], P['s']
    print("p %d m %d s %d E %d L %d b %d" % (p, m, s, P['E'], P['L'], P['b']), file=fh)
    for a_ in range(3):
        u, v, w0, lam = third_consts(P, a_)
        X = sorted(excluded_rows(P, 3, a_, W3))
        print("cube %d %d %d %d %d %d %s" % (a_, u, v, w0, lam % p, len(X), " ".join(map(str, X))), file=fh)
    for h_ in range(2):
        u, y0, step = sq_consts(P, h_)
        X = sorted(excluded_rows(P, 2, h_, W2))
        print("square %d %d %d %d %d %s" % (h_, u, y0, step, len(X), " ".join(map(str, X))), file=fh)

def conditions(P):
    """The side conditions of C6A Lemmas 1.1(v), 1.2 and 3.2 and the lane conditions, re-read for this member.
    Returns a dict name -> (bool, numbers)."""
    b, p, m, s, q = P['b'], P['p'], P['m'], P['s'], P['q']
    v0, v2, v1c, e0, e2, lam, cs = P['v0'], P['v2'], P['v1c'], P['e0'], P['e2'], P['lam'], P['cstar']
    C = {}
    C['o>=0 (Lemma 1.2: E <= L-3)'] = (P['o'] >= 0, P['o'])
    C['tail: 10(s+1+2c*) < 4b'] = (10 * (s + 1 + 2 * cs) < 4 * b, 10 * (s + 1 + 2 * cs))
    C['thirds 0,2 margin: 6(v0+m+1) <= 5p'] = (6 * (v0 + m + 1) <= 5 * p, round(6 * (v0 + m + 1) / (5 * p), 4))
    C['third 2: v2+m < p'] = (v2 + m < p, None)
    C['third 1: v1c-2(m-1) >= 2'] = (v1c - 2 * (m - 1) >= 2, None)
    C['third 1 margin: 6(v0+v2) >= p'] = (6 * (v0 + v2) >= p, round(6 * (v0 + v2) / p, 4))
    C['z >= 1 and h >= 1 (positive coefficients)'] = (P['z'] >= 1 and P['h'] >= 1, None)
    # lane steps: thirds 0 and 2, rows r -> r + q: e + q r + C(q,2); third 1 (three lanes when q = 3): e0 + e2 + 2 (q r + C(q,2))
    cq = q * (q - 1) // 2
    if P.get('opp'):
        C['steps: third 0 >= s, third 2 <= -s (all rows)'] = (e0 + cq >= s and e2 + q * (m - 1) + cq <= -s,
                                                             (e0 + cq, e2 + q * (m - 1) + cq, s))
    else:
        C['steps of thirds 0, 2 >= s'] = (e0 + cq >= s and e2 + cq >= s, (e0 + cq, e2 + cq, s))
    if q % 2 == 1 and not P.get('opp'):
        need = 2 * s if lam[1] != 0 else 0
        C['step of third 1 >= 2s (striped) '] = (e0 + e2 + 2 * cq >= need, (e0 + e2 + 2 * cq, need))
        C['3 does not divide the steps of a third with |lambda| = 3'] = (
            all((abs(l) != 3) or (e % 3 != 0) for l, e in ((lam[0], e0), (lam[2], e2))), (e0 % 3, e2 % 3))
        C['|lambda_1| = 4: steps of third 1 odd'] = ((abs(lam[1]) != 4) or ((e0 + e2) % 2 == 1), (e0 + e2) % 2)
    return C

def describe(P):
    keys = ['k', 'j', 'gam', 'Gam', 'q', 'j0', 't', 'opp', 'm', 's', 'E', 'V', 'o', 'J', 'e0', 'e2', 'lam', 'L', 'a', 'c', 'd']
    return " ".join("%s=%s" % (kk, P[kk]) for kk in keys)

if __name__ == "__main__":
    mode = sys.argv[1]
    k, j, gam, q, j0, ell0, t = map(int, sys.argv[2:9])
    an, ad, cn, cd = map(int, sys.argv[9:13])
    opp = len(sys.argv) > 13 and sys.argv[13] == "opp"
    if mode == "js":
        print(valid_js(k, gam)); sys.exit(0)
    if mode == "sscan":
        # the constant S = a + c + d (mod p/3), in units U = p/180, for t offsets 0..t (opposite-sign members)
        for toff in range(0, t + 1):
            P = setup(k, j, gam=gam, q=q, j0=j0, ell0=ell0, t=toff, a_frac=(an, ad), c_frac=(cn, cd), opp=opp)
            p = P['p']
            print("toff=%d t=%d s=%d V=%d e0=%d e2=%d  S mod p/3 = %.3f U   (-e2-3m)/s = %.3f" % (
                toff, P['t'], P['s'], P['V'], P['e0'], P['e2'], (P['S'] % (p // 3)) * 180.0 / p,
                (-P['e2'] - 3 * P['m']) / P['s']))
        sys.exit(0)
    P = setup(k, j, gam=gam, q=q, j0=j0, ell0=ell0, t=t, a_frac=(an, ad), c_frac=(cn, cd), opp=opp)
    if mode == "test":
        print(describe(P))
        r = test(P)
        b = P['b']
        print(" ".join("%s=%s" % kv for kv in r.items()))
        print("D/b=%.5f G/b=%.5f ext_distinct/(b-L)=%.5f ext_distinct/b=%.5f G_ext/b=%.5f" % (
            r['D'] / b, r['G'] / b, r['ext_distinct'] / (b - P['L']), r['ext_distinct'] / b, r['G_ext'] / b))
    elif mode == "export":
        export(P, sys.stdout)
        print("# " + describe(P))
    elif mode == "cond":
        print(describe(P))
        for name, (ok, val) in conditions(P).items():
            print("  %-58s %s %s" % (name, "ok" if ok else "FAILS", "" if val is None else val))
    elif mode == "js":
        print(valid_js(k, gam))
