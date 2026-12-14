# C6A: block-reset root with synchronisation target -3 (re-derived; see PROOF.md for every formula).
# Everything here is exact integer arithmetic. Written 2026-12-14.
#
# n = c* p^2 b^(L-3) + R_E + sum_{i=0}^{s} (H_i + p T_i) b^(E - i m),  E = s m,
# H = (h, D*, ..., D*, z), T from the closed-form triangular solve (PROOF Lemma 3.2).

def iroot(x, e):
    lo, hi = 0, 1
    while hi ** e <= x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e <= x:
            lo = mid
        else:
            hi = mid
    return lo


def valid_js(k):
    """All j with 1 <= j < k, 5 | p - gamma 2^(k-j), F > 0."""
    b = 1 << k; p = b - 1
    mu, gam = (5, 9) if k % 2 else (15, 3)
    out = []
    for j in range(1, k):
        x = p - gam * (1 << (k - j))
        if x > 0 and x % 5 == 0:
            out.append(j)
    return out


def setup(k, j, delta_min=None, a_num=8, c_num=14, den=180, a_abs=None, c_abs=None):
    """Parameters of n_k. delta_min: lower bound for delta = 12 v0 - p - s - 6V (default: injectivity rule).
    a, c: targets a_num/den * p, c_num/den * p (nearest integer, then the mod-3 adjustment for even k)."""
    assert k % 4 != 0 and k >= 3
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    odd = k % 2 == 1
    mu, gam = (5, 9) if odd else (15, 3)
    m = mu << j
    Fn = p - gam * (1 << (k - j)); assert Fn > 0 and Fn % 5 == 0
    F = Fn // 5
    s = F // m; E = s * m; V = F - E
    assert s >= 2
    if odd:
        J = 1 if (p - m) % 3 == 0 else 2
        assert (J * p - m) % 3 == 0
    else:
        J = 1
        assert p % 3 == 0 and m % 3 == 0 and F % 3 == 0 and V % 3 == 0
    Ds = (J * p - m) // 3
    if delta_min is None:
        delta_min = max(6 * V - 66, -30)
    # v0 = smallest admissible with 12 v0 - p - s - 6V >= delta_min (v0 = 0 mod 3 for even k)
    num = p + s + 6 * V + delta_min
    v0 = -(-num // 12)
    if not odd:
        v0 += (-v0) % 3
    delta = 12 * v0 - p - s - 6 * V
    v2 = v0 - V
    assert 0 < v2 < v0 < p
    if odd:
        i3 = pow(3, -1, p)
        h = v0 * i3 % p
        z = (-(v2 + m)) * i3 % p
    else:
        i3 = None
        h = v0 // 3
        assert (p - v2 - m) % 3 == 0
        z = (p - v2 - m) // 3
    assert (3 * h - v0) % p == 0 and (v2 + m + 3 * z) % p == 0
    kap0 = (3 * h - v0) // p
    kap2 = (v2 + m + 3 * z) // p
    beta = m * (m - 1) // 2
    # targets
    a = (2 * a_num * p + den) // (2 * den) if a_abs is None else a_abs
    c = (2 * c_num * p + den) // (2 * den) if c_abs is None else c_abs
    if not odd:
        a += (kap0 - a) % 3
        c += ((1 - s - kap2) - c) % 3
    a %= p; c %= p

    def div3(x):
        x %= p
        if odd:
            return x * i3 % p
        assert x % 3 == 0
        return x // 3

    T0 = div3(a - kap0 - 3 * h * h)
    Ts = div3(1 - s - kap2 - m * v2 - beta - c + 3 * z * z)
    base = -2 - m * v0 - beta - J - 6 * h * Ds
    D2 = Ds * Ds % p
    # T_iota = div3(base - 3 (iota - 1) D*^2), iota = 1..s-1 (kept implicit: Tfun)
    if odd:
        Tb = base * i3 % p
        def Tfun(i):
            return (Tb - (i - 1) * D2) % p
    else:
        def Tfun(i):
            return div3(base - 3 * (i - 1) * D2)
    # middle phase (Lemma 3.3): a + c + d = V^2/3 - 3s - 1 (mod p)
    if odd:
        S = (V * V * i3 - 3 * s - 1) % p
    else:
        S = (V * V // 3 - 3 * s - 1) % p
    d = (S - a - c) % p
    v1c = p - 1 - v0 - v2        # canonical second base-p digit of U_1
    assert 0 <= v1c < p
    t_head = {1: (1, 5), 2: (3, 5), 3: (2, 5)}[k % 4]
    cstar = iroot(b ** t_head[0], t_head[1])
    o = L - 3 - E
    assert o >= 0
    return dict(k=k, b=b, p=p, L=L, odd=odd, mu=mu, gam=gam, j=j, m=m, F=F, s=s, E=E, V=V, J=J, Ds=Ds,
                v0=v0, v2=v2, v1c=v1c, delta=delta, h=h, z=z, kap0=kap0, kap2=kap2, beta=beta,
                a=a, c=c, d=d, S=S, T0=T0, Ts=Ts, Tfun=Tfun, cstar=cstar, o=o)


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
    """The integer n_k (exact)."""
    k, b, p, E, s, m, L = P['k'], P['b'], P['p'], P['E'], P['s'], P['m'], P['L']
    n = (P['cstar'] * p * p) << (k * (L - 3))
    n += ((1 << (k * E)) - 1) // p
    for i in range(s + 1):
        n += (Hcoef(P, i) + p * Tcoef(P, i)) << (k * (E - i * m))
    return n


def kron_pow(A, e, M):
    """Coefficients of A(X)^e reduced mod M (exact via Kronecker substitution)."""
    n = len(A)
    sh = (e * max(1, max(abs(x) for x in A)).bit_length() + e * n.bit_length() + 8)
    off = 0
    X = 0
    for i, ci in enumerate(A):
        X += (ci % M) << (sh * i)
    Y = X
    for _ in range(e - 1):
        Y = Y * X
    out = []
    mask = (1 << sh) - 1
    for i in range(e * (n - 1) + 1):
        out.append(((Y >> (sh * i)) & mask) % M)
    return out


def prefixes(C, B, M, count):
    W = []; w = 0
    for t in range(count):
        w = (w * B + C[t]) % M
        W.append(w)
    return W


def predicted_W3(P, t):
    """Lemma 3.2/3.3: W_t mod p^3 for the cube, t = a s + i."""
    p, s = P['p'], P['s']
    a_, i = divmod(t, s)
    if a_ == 0:
        U = 1 + p * P['v0']; w = P['a'] - 2 * i
    elif a_ == 1:
        U = (p - 2) + p * P['v1c']; w = P['d'] + i
    else:
        U = 1 + p * P['v2']; w = P['c'] + i
    return (U + p * p * (w % p)) % p ** 3


def predicted_W2(P, t):
    p, s, m, Ds = P['p'], P['s'], P['m'], P['Ds']
    h_, i = divmod(t, s)
    st = (m + 2 * Ds) % p
    if h_ == 0:
        return (1 + p * ((2 * P['h'] + i * st) % p)) % (p * p)
    y10 = (2 * P['h'] + (s - 1) * st + m + 2 * P['z'] - 2 * P['h'] - 1) % p
    return ((p - 1) + p * ((y10 - i * st) % p)) % (p * p)


def third_consts(P, a_):
    """(u', v', w_{a,0}, lambda_a) for cube third a (canonical base-p digits)."""
    p = P['p']
    if a_ == 0: return 1, P['v0'], P['a'], -2
    if a_ == 1: return p - 2, P['v1c'], P['d'], 1
    return 1, P['v2'], P['c'], 1


def cube_digit_formula(P, a_, i, r):
    """Lemma 2.3: the cube digit in third a, block i, row r (position 3E - (a s + i) m - 1 - r)."""
    p = P['p']
    u, v, w0, lam = third_consts(P, a_)
    X1 = (v + r * u) % p
    phi = r * v + (r * (r - 1) // 2) * u + (v + r * u) // p
    X2 = (w0 + lam * i + phi) % p
    theta = p - X1 - (1 if u + X1 >= p else 0)
    return X2 + (1 if X2 >= theta else 0)


def square_digit_formula(P, h_, i, r):
    p = P['p']
    W = predicted_W2(P, h_ * P['s'] + i)
    u, y = W % p, W // p
    X1 = (y + r * u) % p
    return X1 + (1 if u + X1 >= p else 0)


def sites(P, power):
    """Positions of all terms of (p n)^power (grid and head cross terms), as a set."""
    E, m, s, L = P['E'], P['m'], P['s'], P['L']
    P0 = L - 3
    S = set()
    if power == 3:
        for nu in range(3 * s + 1): S.add(3 * E - nu * m)
        for nu in range(2 * s + 1): S.add(P0 + 2 * E - nu * m)
        for i in range(s + 1): S.add(2 * P0 + E - i * m)
        S.add(3 * P0)
    else:
        for nu in range(2 * s + 1): S.add(2 * E - nu * m)
        for i in range(s + 1): S.add(P0 + E - i * m)
        S.add(2 * P0)
    return S


def excluded_rows(P, power, part, w):
    """Rows r (0..m-1) excluded in every block of cube third / square half `part` (uniform rule, PROOF Lemma 2.2):
    grid window r in [m-w, m-1]; head windows at offsets rho (and 2 rho), cyclic."""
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
        r0 = m - 1 - off          # the site row
        for d in range(w):
            X.add((r0 - d) % m)
    return X
