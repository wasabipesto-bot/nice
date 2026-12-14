# Referee B: independent implementation of the C6A root and its digit formulas, written from PROOF.md only
# (no import of the author's code).  Exact integer arithmetic.

def nint_frac(num, den):          # nint(num/den) = floor(num/den + 1/2)
    return (2 * num + den) // (2 * den)


def floor_root(x, e):
    lo, hi = 0, 1
    while hi ** e <= x: hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e <= x: lo = mid
        else: hi = mid
    return lo


def members_j(k):
    b = 1 << k; p = b - 1
    mu, gam = (5, 9) if k % 2 else (15, 3)
    out = []
    for j in range(1, k):
        x = p - gam * (1 << (k - j))
        if x > 0 and x % 5 == 0:
            m = mu << j
            if (x // 5) // m >= 2:
                out.append(j)
    return out


def canon_j(k):
    b = 1 << k; mu = 5 if k % 2 else 15
    c = [j for j in members_j(k) if 216 * (mu << j) ** 3 >= b and 27 * (mu << j) ** 3 < 512 * b]
    assert len(c) <= 1
    return c[0] if c else None


def params(k, j, alpha=16, gamma_=28):
    assert k % 4 and k >= 9
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    odd = k % 2 == 1
    mu, gam = (5, 9) if odd else (15, 3)
    m = mu << j
    F5 = p - gam * (1 << (k - j)); assert F5 > 0 and F5 % 5 == 0
    F = F5 // 5; s = F // m; E = s * m; V = F - E
    assert s >= 2
    if odd:
        J = [x for x in (1, 2) if (x * p - m) % 3 == 0][0]
    else:
        J = 1
    Ds = (J * p - m) // 3; assert 3 * Ds == J * p - m
    dmin = max(6 * V - 66, -30)
    v0 = -(-(p + s + 6 * V + dmin) // 12)
    if not odd:
        while v0 % 3: v0 += 1
    delta = 12 * v0 - p - s - 6 * V
    v2 = v0 - V
    if odd:
        i3 = pow(3, -1, p); h = v0 * i3 % p; z = (-(v2 + m)) * i3 % p
    else:
        assert v0 % 3 == 0 and (p - v2 - m) % 3 == 0
        h = v0 // 3; z = (p - v2 - m) // 3
    k0 = (3 * h - v0); assert k0 % p == 0; k0 //= p
    k2 = (v2 + m + 3 * z); assert k2 % p == 0; k2 //= p
    beta = m * (m - 1) // 2
    v1c = p - 1 - v0 - v2; w1 = v1c + 1
    a = nint_frac(alpha * p, 360); c = nint_frac(gamma_ * p, 360)
    if not odd:
        while (a - k0) % 3: a += 1
        while (c - (1 - s - k2)) % 3: c += 1

    def div3(N):
        N %= p
        if odd: return N * pow(3, -1, p) % p
        assert N % 3 == 0
        return N // 3
    T0 = div3(a - k0 - 3 * h * h)
    Ts = div3(1 - s - k2 - m * v2 - beta - c + 3 * z * z)

    def Ti(i):
        return div3(-2 - m * v0 - beta - J - 6 * h * Ds - 3 * (i - 1) * Ds * Ds)
    t_num = {1: 1, 2: 3, 3: 2}[k % 4]
    cstar = floor_root(b ** t_num, 5)
    o = L - 3 - E
    d = (-a - c + 2 - 3 * s + m * V + 3 * (h + z) ** 2 + 3 * (s - 1) * Ds * Ds) % p   # Lemma 2.2 definition
    return dict(k=k, j=j, b=b, p=p, L=L, odd=odd, m=m, F=F, s=s, E=E, V=V, J=J, Ds=Ds, v0=v0, v2=v2, v1c=v1c,
                w1=w1, delta=delta, h=h, z=z, k0=k0, k2=k2, beta=beta, a=a, c=c, d=d, T0=T0, Ts=Ts, Ti=Ti,
                cstar=cstar, o=o, alpha=alpha, gamma_=gamma_,
                e0=12 * v0 - p, e2=12 * v2 - p, e1=6 * (v0 + v2) - p)


def build_n(P):
    k, b, p, E, s, m, L = (P[x] for x in ('k', 'b', 'p', 'E', 's', 'm', 'L'))
    n = P['cstar'] * p * p * b ** (L - 3) + (b ** E - 1) // p
    for i in range(s + 1):
        H = P['h'] if i == 0 else (P['z'] if i == s else P['Ds'])
        T = P['T0'] if i == 0 else (P['Ts'] if i == s else P['Ti'](i))
        n += (H + p * T) * b ** (E - i * m)
    return n


def excl(P, cube, part):
    m = P['m']; rho = P['o'] % m; rho2 = (2 * P['o']) % m
    w = 9 if cube else 6
    X = set(range(m - w, m))
    offs = []
    if cube:
        if part <= 1: offs.append(rho)
        if part == 0: offs.append(rho2)
    else:
        if part == 0: offs.append(rho)
    for off in offs:
        for dd in range(w):
            X.add((m - 1 - off - dd) % m)
    return X


def cube_Y_theta(P, a_, i, r):
    p = P['p']; C2 = r * (r - 1) // 2
    if a_ == 0:
        x = (P['a'] + r * P['v0'] + C2) % p; lam = -2; th = p - P['v0'] - r
    elif a_ == 2:
        x = (P['c'] + r * P['v2'] + C2) % p; lam = 1; th = p - P['v2'] - r
    else:
        x = (P['d'] + r * P['w1'] - 2 * C2) % p; lam = 1; th = p - P['v1c'] + 2 * r - 1
    return (x + lam * i) % p, th


def sq_X1(P, h_, i, r):
    p, s, m = P['p'], P['s'], P['m']
    st = (m + 2 * P['J'] * p) // 3; assert 3 * st == m + 2 * P['J'] * p
    if h_ == 0:
        y = (2 * P['h'] + i * st) % p
        return (y + r) % p
    y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p
    y = (y10 - i * st) % p
    return (y - r) % p
