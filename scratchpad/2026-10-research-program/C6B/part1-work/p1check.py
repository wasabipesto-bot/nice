# p1check.py: direct numerical checks of the statements of C6B/PROOF-PART1.md (Lemmas 1-6), written from the
# definitions of that file, not from br.py's setup (br.py is used only by test (i)).
#   python3 p1check.py member k j ell0 an ad cn cd     -> all lemma checks for one member (exact big integers)
#   python3 p1check.py params kmin kmax                -> Lemma 1 for the canonical member of every odd k in range
import sys

def iroot(x, e):
    lo, hi = 0, 1
    while hi ** e <= x: hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e <= x: lo = mid
        else: hi = mid
    return lo

def canonical_j(k):
    """the j with j = 1 (mod 4) if k = 1 (mod 4), j = 2 (mod 4) if k = 3 (mod 4), and b/216 <= m^3 < 512 b/27."""
    b = 1 << k
    for j in range(1, k):
        m = 5 << j
        if 27 * m ** 3 >= 512 * b: break
        if 216 * m ** 3 >= b and j % 4 == (1 if k % 4 == 1 else 2):
            return j
    return None

def member(k, j, ell0, a=None, c=None):
    assert k % 2 == 1
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    m = 5 << j
    Fn = p - 6 * (1 << (k - j))
    P = dict(k=k, b=b, p=p, L=L, j=j, m=m, ell0=ell0)
    P['div5'] = (Fn > 0 and Fn % 5 == 0)
    if not P['div5']: return P
    F = Fn // 5; s = F // m; E = s * m; V = F - E
    J = 1 if (p - m) % 3 == 0 else 2
    Ds = (J * p - m) // 3
    e0 = s + 3 * V
    while e0 % 3 != 2: e0 += 1
    v0 = (p + e0) // 3; assert (p + e0) % 3 == 0
    v2 = v0 - V; e2 = e0 - 3 * V
    v1c = p - 1 - v0 - v2; w1 = v1c + 1
    i3 = pow(3, -1, p)
    h = v0 * i3 % p; z = (-(v2 + m)) * i3 % p
    kap0 = (3 * h - v0) // p; kap2 = (v2 + m + 3 * z) // p
    beta = m * (m - 1) // 2
    lam = (ell0, -2 - 2 * ell0, ell0 + 2)
    if a is None: a = 0
    if c is None: c = 0
    T0 = (a - kap0 - 3 * h * h) * i3 % p
    Ts = (-kap2 - m * v2 - beta - c - lam[2] * (s - 1) + 3 * z * z) * i3 % p
    Tb = (ell0 - m * v0 - beta - J - 6 * h * Ds) * i3 % p
    D2 = Ds * Ds % p
    d = (V * V * i3 - 2 * s - 1 - a - c) % p
    cstar = iroot(b, 5) if k % 4 == 1 else iroot(b * b, 5)
    o = L - 3 - E
    P.update(F=F, s=s, E=E, V=V, J=J, Ds=Ds, e0=e0, e2=e2, v0=v0, v2=v2, v1c=v1c, w1=w1, h=h, z=z, kap0=kap0,
             kap2=kap2, beta=beta, lam=lam, a=a, c=c, d=d, T0=T0, Ts=Ts, Tb=Tb, D2=D2, cstar=cstar, o=o,
             st=(m + 2 * J * p) // 3)
    assert (m + 2 * J * p) % 3 == 0
    return P

def T(P, i):
    if i == 0: return P['T0']
    if i == P['s']: return P['Ts']
    return (P['Tb'] - (i - 1) * P['D2']) % P['p']

def H(P, i):
    if i == 0: return P['h']
    if i == P['s']: return P['z']
    return P['Ds']

def conditions(P):
    p, b, s, m = P['p'], P['b'], P['s'], P['m']
    C = {}
    C['C0 j>=3, s>=2'] = P['j'] >= 3 and s >= 2
    C['C1 o>=0'] = P['o'] >= 0
    C['C2 2s+12m+8<=p'] = 2 * s + 12 * m + 8 <= p
    C['C3 s+1+2c*<b/2'] = 2 * (s + 1 + 2 * P['cstar']) < b
    return C

def facts(P):
    """Lemma 1 facts."""
    p, s, m, V, e0, e2, v0, v2 = P['p'], P['s'], P['m'], P['V'], P['e0'], P['e2'], P['v0'], P['v2']
    F = {}
    F['V odd, 1<=V<=m-1'] = V % 2 == 1 and 1 <= V <= m - 1
    F['3 !| e0, e2; e0=e2=2 mod 3'] = e0 % 3 == 2 and e2 % 3 == 2
    F['e0+e2 odd'] = (e0 + e2) % 2 == 1
    F['s<=e2<=s+2, e0=e2+3V'] = s <= e2 <= s + 2 and e0 == e2 + 3 * V
    F['p/3 < v2 < v0 <= p/3+(s+3m-1)/3'] = 3 * v2 > p and v2 < v0 and 3 * v0 <= p + s + 3 * m - 1
    F['v0+v2+2 >= p/2'] = 2 * (v0 + v2 + 2) >= p
    F['6(v0+m+1) <= 3p (margin p^2/2)'] = 6 * (v0 + m + 1) <= 3 * p
    F['v1c - 2(m-1) >= 2'] = P['v1c'] - 2 * (m - 1) >= 2
    F['0<v2+m<p, z>=1, h>=1, D*>0'] = 0 < v2 + m < p and P['z'] >= 1 and P['h'] >= 1 and P['Ds'] > 0
    F['J = 1 iff j odd'] = (P['J'] == 1) == (P['j'] % 2 == 1)
    F['mF = (2^j-6)p-6'] = m * P['F'] == ((1 << P['j']) - 6) * p - 6
    return F

def A_coeffs(P):
    p, s = P['p'], P['s']
    A = [p * H(P, i) + p * p * T(P, i) for i in range(s + 1)]
    A[0] += 1; A[s] -= 1
    return A

def kron_pow(A, e, M):
    n = len(A)
    sh = e * M.bit_length() + e * n.bit_length() + 8
    X = 0
    for i in reversed(range(n)): X = (X << sh) | (A[i] % M)
    Y = X ** e
    mask = (1 << sh) - 1
    return [((Y >> (sh * i)) & mask) % M for i in range(e * (n - 1) + 1)]

def make_n(P):
    k, p, E, s, m, L = P['k'], P['p'], P['E'], P['s'], P['m'], P['L']
    n = (P['cstar'] * p * p) << (k * (L - 3))
    n += ((1 << (k * E)) - 1) // p
    for i in range(s + 1):
        n += (H(P, i) + p * T(P, i)) << (k * (E - i * m))
    return n

def digits_of(x, k, count):
    nb = (x.bit_length() + 7) // 8 + 8
    by = x.to_bytes(nb, 'little'); mask = (1 << k) - 1; w = (k + 7) // 8 + 1
    out = [0] * count
    for y in range(count):
        bit = k * y
        out[y] = (int.from_bytes(by[bit >> 3:(bit >> 3) + w], 'little') >> (bit & 7)) & mask
    return out

def excl(P, power, part):
    m, o = P['m'], P['o']; rho, rho2 = o % m, (2 * o) % m
    w = 9 if power == 3 else 6
    X = set(range(m - w, m)); offs = []
    if power == 3: offs = [rho, rho2] if part == 0 else ([rho] if part == 1 else [])
    elif part == 0: offs = [rho]
    for off in offs:
        for dd in range(w): X.add((m - 1 - off - dd) % m)
    return X

def lane_l(P, a_, r):
    t, rho = divmod(r, 3); C2 = r * (r - 1) // 2
    if a_ == 0: return P['a'] + rho * P['v0'] + t * P['e0'] + C2
    if a_ == 2: return P['c'] + rho * P['v2'] + t * P['e2'] + C2
    return P['d'] + rho * P['w1'] - t * (P['e0'] + P['e2']) - 2 * C2

def check_member(P, bigint=True):
    p, s, m, E, k, b, L = P['p'], P['s'], P['m'], P['E'], P['k'], P['b'], P['L']
    lam = P['lam']; out = {}
    out['conditions'] = conditions(P); out['facts'] = facts(P)
    A = A_coeffs(P)
    out['A_i > 0'] = all(x > 0 for x in A)
    # Lemma 3
    B3 = pow(b, m, p ** 3); B2 = pow(b, m, p ** 2)
    C3 = kron_pow(A, 3, p ** 3); C2 = kron_pow(A, 2, p ** 2)
    U = (1 + p * P['v0'], (p - 2) + p * P['v1c'], 1 + p * P['v2']); w0 = (P['a'], P['d'], P['c'])
    bad = 0; W = 0
    for t in range(3 * s + 1):
        W = (W * B3 + C3[t]) % p ** 3
        if t == 3 * s:
            out['W_3s = 0'] = (W == 0); break
        a_, i = divmod(t, s)
        if W != (U[a_] + p * p * ((w0[a_] + lam[a_] * i) % p)) % p ** 3: bad += 1
    out['L3 cube residue mismatches'] = bad
    st = P['st']; y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p
    bad = 0; W = 0
    for t in range(2 * s + 1):
        W = (W * B2 + C2[t]) % p ** 2
        if t == 2 * s:
            out["W'_2s = 0"] = (W == 0); break
        h_, i = divmod(t, s)
        pred = (1 + p * ((2 * P['h'] + i * st) % p)) if h_ == 0 else ((p - 1) + p * ((y10 - i * st) % p))
        if W != pred % p ** 2: bad += 1
    out['L3 square residue mismatches'] = bad
    out['3st = m mod p'] = (3 * st - m) % p == 0
    # Lemma 6 (i), (ii)
    bad_i = bad_ii = 0
    for a_ in range(3):
        for r in range(m):
            C2r = r * (r - 1) // 2
            if a_ == 0: x = (P['a'] + r * P['v0'] + C2r) % p
            elif a_ == 2: x = (P['c'] + r * P['v2'] + C2r) % p
            else: x = (P['d'] + r * P['w1'] - 2 * C2r) % p
            if (lane_l(P, a_, r) - x) % p: bad_i += 1
            if r + 3 < m:
                d0 = lane_l(P, a_, r + 3) - lane_l(P, a_, r)
                want = {0: P['e0'] + 3 * r + 3, 2: P['e2'] + 3 * r + 3, 1: -(P['e0'] + P['e2'] + 6 * r + 6)}[a_]
                if d0 != want: bad_ii += 1
    out['L6(i) x = l mod p failures'] = bad_i; out['L6(ii) step failures'] = bad_ii
    # Lemma 6 (iii)/(iv) on all rows (R = all rows of the lane) and on used rows; (v) interval and mod-p injectivity
    inj = {}
    for a_ in range(3):
        X = excl(P, 3, a_)
        for rho in range(3):
            for label, R in (('all', [r for r in range(rho, m, 3)]), ('used', [r for r in range(rho, m, 3) if r not in X])):
                if lam[a_] != 0:
                    vals = [lane_l(P, a_, r) + lam[a_] * i for r in R for i in range(s)]
                    ok = len(set(vals)) == len(vals)
                    lo, hi = min(vals), max(vals)
                    rf, rl = R[0], R[-1]
                    if lam[a_] > 0 and a_ != 1: pred = (lane_l(P, a_, rf), lane_l(P, a_, rl) + lam[a_] * (s - 1))
                    elif a_ == 0: pred = (lane_l(P, a_, rf) - (s - 1), lane_l(P, a_, rl))
                    else: pred = (lane_l(P, 1, rl) + min(0, lam[1]) * (s - 1), lane_l(P, 1, rf))
                    inj[(a_, rho, label)] = (ok, (lo, hi) == pred, hi - lo + 1 <= p)
                else:
                    vals = [lane_l(P, a_, r) for r in R]
                    inj[(a_, rho, label)] = (len(set(vals)) == len(vals), True, max(vals) - min(vals) + 1 <= p)
    out['L6(iii)/(iv) lifted injectivity, (v) interval formula, extent<=p'] = inj
    if not bigint: return out
    # Lemma 2 and Lemma 5 against exact digits
    n = make_n(P); n2 = n * n; n3 = n2 * n
    l1 = (n.bit_length() + k - 1) // k; l2 = (n2.bit_length() + k - 1) // k; l3 = (n3.bit_length() + k - 1) // k
    out['L2 len(n)=L, len2+len3=b'] = (l1 == L and l2 + l3 == b, l1, l2, l3)
    d2 = digits_of(n2, k, l2); d3 = digits_of(n3, k, l3)
    v = (P['v0'], P['v1c'], P['v2'])
    bad3 = used3 = 0; merge = []
    for a_ in range(3):
        X = excl(P, 3, a_)
        Ys = {}; digs = set(); thetas = []
        for i in range(s):
            for r in range(m):
                if r in X: continue
                y = 3 * E - (a_ * s + i) * m - 1 - r
                C2r = r * (r - 1) // 2
                if a_ == 0: x = (P['a'] + r * P['v0'] + C2r); th = p - P['v0'] - r
                elif a_ == 2: x = (P['c'] + r * P['v2'] + C2r); th = p - P['v2'] - r
                else: x = (P['d'] + r * P['w1'] - 2 * C2r); th = p - 1 - P['v1c'] + 2 * r
                Y = (x + lam[a_] * i) % p
                dg = Y + (1 if Y >= th else 0)
                used3 += 1
                if d3[y] != dg: bad3 += 1
                Ys[(i, r)] = Y; digs.add(dg); thetas.append(th)
        nY = len(set(Ys.values())); N = len(Ys)
        Th = max(0, max(thetas) - min(thetas) - 1)
        merge.append((a_, N, nY, len(digs), Th, (nY < N) or (len(digs) >= N - Th)))
    bad2 = used2 = 0
    y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p
    for h_ in range(2):
        X = excl(P, 2, h_)
        for i in range(s):
            yy = (2 * P['h'] + i * st) % p if h_ == 0 else (y10 - i * st) % p
            for r in range(m):
                if r in X: continue
                if h_ == 0:
                    Xv = (yy + r) % p; dg = Xv + (1 if Xv == p - 1 else 0)
                else:
                    Xv = (yy - r) % p
                    if Xv == 0: continue
                    dg = Xv + 1
                y = 2 * E - (h_ * s + i) * m - 1 - r
                used2 += 1
                if d2[y] != dg: bad2 += 1
    out['L5 cube digit mismatches / used'] = (bad3, used3)
    out['L5 square digit mismatches / used'] = (bad2, used2)
    out['L5(c) merges: (third, N, #Y, #digits, Theta, ok)'] = merge
    return out

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "member":
        k, j, ell0, an, ad, cn, cd = map(int, sys.argv[2:9])
        p = (1 << k) - 1
        P = member(k, j, ell0, a=(an * p) // ad, c=(cn * p) // cd)
        assert P['div5'], "j not admissible"
        print("k=%d j=%d ell0=%d m=%d s=%d E=%d V=%d J=%d e0=%d e2=%d o=%d lam=%s a=%d c=%d d=%d" % (
            k, j, ell0, P['m'], P['s'], P['E'], P['V'], P['J'], P['e0'], P['e2'], P['o'], P['lam'], P['a'], P['c'], P['d']))
        res = check_member(P, bigint=(len(sys.argv) < 10 or sys.argv[9] != 'nobig'))
        for kk, vv in res.items():
            if isinstance(vv, dict):
                bad = [(x, y) for x, y in vv.items() if not (y is True or (isinstance(y, tuple) and all(y)))]
                print("  %s: %s" % (kk, "all ok" if not bad else "FAIL " + repr(bad)))
            else:
                print("  %s: %s" % (kk, vv))
    elif mode == "params":
        kmin, kmax = map(int, sys.argv[2:4])
        for k in range(kmin | 1, kmax + 1, 2):
            j = canonical_j(k)
            if j is None:
                print("k=%d no canonical j" % k); continue
            P = member(k, j, 1)
            if not P['div5']:
                print("k=%d j=%d NOT ADMISSIBLE" % (k, j)); continue
            C = conditions(P); F = facts(P); F['V^2 < p'] = P['V'] ** 2 < P['p']
            okC = all(C.values()); okF = all(F.values())
            if k <= 61 or not (okC and okF):
                b = P['b']
                print("k=%d j=%d m=%d s=%d V=%d o=%d 2s+12m+8=%d K=s+1+2c*=%d V^2<p:%s m/b^(1/3)=%.3f s/b^(2/3)=%.3f C:%s F:%s%s" % (
                    k, j, P['m'], P['s'], P['V'], P['o'], 2 * P['s'] + 12 * P['m'] + 8, P['s'] + 1 + 2 * P['cstar'],
                    P['V'] ** 2 < P['p'], P['m'] / b ** (1 / 3), P['s'] / b ** (2 / 3),
                    "ok" if okC else "FAIL", "ok" if okF else "FAIL",
                    "" if okC and okF else " " + repr([x for x, y in list(C.items()) + list(F.items()) if not y])))
        print("done", kmin, kmax)
