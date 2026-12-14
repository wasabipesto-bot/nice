# C6M library: the explicit root n_k and the proved digit formulas (PROOF.md sections 1-2).
# Standard library only. Written 2026-12-14.
import math

W2, W3 = 7, 11          # clean-window widths for the square and the cube (Lemma 2.1)


def iroot5(x):
    lo, hi = 0, 1
    while hi ** 5 <= x:
        hi *= 2
    while hi - lo > 1:
        m = (lo + hi) // 2
        if m ** 5 <= x:
            lo = m
        else:
            hi = m
    return lo


def params(k, dh=4, dd=4):
    """All parameters of n_k (PROOF.md section 1). k odd, k >= 13; p need not be prime here
    (the formulas are algebraic; primality is used only for injectivity and Weil)."""
    b = 1 << k
    p = b - 1
    L = (b + 3) // 5
    E = L - 3
    h = (7 * p + 29) // 30 + dh
    d = p // 10 - dd
    inv = lambda x: pow(x, -1, p)
    A = (-3 * h * h * inv(2) + 3 * h * inv(2) - inv(8)) % p
    B = (-3 * d * d * inv(2) - 3 * d * inv(2) - inv(8)) % p
    M = E - 3 * h + 3 * d
    C = (6 * h * d + 3 * h * E + E * (E - 1) // 2 + (M + 1) ** 2 * inv(4)) % p
    J = ((C + B - 2 * A - 2) * inv(9)) % p
    T = ((B - A - 1) * inv(3) - J) % p
    K = (3 * J + A) % p
    if k % 4 == 1:
        U = iroot5(b)
    elif k % 4 == 3:
        U = iroot5(b * b)
    else:
        raise ValueError("k must be odd")
    H = h + p * J + p * p * U
    tau = d + p * T
    N = (-3 * J + 3 * T + 3 * h * E + E * (E - 1) // 2 + 6 * h * d) % p
    return dict(k=k, b=b, p=p, L=L, E=E, h=h, d=d, A=A, B=B, C=C, M=M, J=J, T=T, K=K,
                U=U, H=H, tau=tau, N=N, dh=dh, dd=dd)


def root(P):
    b, E, p = P['b'], P['E'], P['p']
    bE = b ** E
    return P['H'] * bE + (bE - 1) // p + P['tau']


def digits(x, k):
    """base-2^k digits of x, lowest first (exact)."""
    mask = (1 << k) - 1
    n = (x.bit_length() + k - 1) // k
    s = x.to_bytes((x.bit_length() + 7) // 8 or 1, 'little')
    out = []
    acc = bits = 0
    for byte in s:
        acc |= byte << bits
        bits += 8
        while bits >= k and len(out) < n:
            out.append(acc & mask)
            acc >>= k
            bits -= k
    while len(out) < n:
        out.append(acc & mask)
        acc >>= k
    return out


# ---- the proved gap formulas (Lemma 2.2): r = 0..E-1-w counted from the top of the gap ----
def sq_top(P, r):
    return 2 * P['h'] + r                       # position 2E-1-r


def sq_bot(P, r):
    return 2 * P['d'] + P['E'] - r               # position E-1-r


def cube_yz(P, i, r):
    """(y, zeta) for cube string i (1 = top, positions 3E-1-r; 2 = middle, 2E-1-r; 3 = bottom, E-1-r).
    digit = y + [y + zeta >= p]."""
    p, h, d, E, J, T, M, N = (P[x] for x in ('p', 'h', 'd', 'E', 'J', 'T', 'M', 'N'))
    if i == 1:
        y = (3 * J + 3 * h * h + 3 * h * r + r * (r - 1) // 2) % p
        zeta = 3 * h + r
    elif i == 2:
        y = (N - 1 + M * r - r * (r - 1)) % p
        zeta = p + M - 2 * r                  # = z + 1 (carry threshold shifted, Lemma 2.2)
    else:
        s = r - E
        y = (3 * d * d - 3 * T - 3 * d * s + s * (s - 1) // 2 - 1) % p
        zeta = p + r - E - 3 * d
    return y, zeta


def cube_digit(P, i, r):
    y, z = cube_yz(P, i, r)
    return y + (1 if y + z >= P['p'] else 0)


def vertex_form(P, i, r):
    """y_i(r) = K + a_i X_i(r)^2 mod p, a = (1/2, -1, 1/2) (Lemma 3.1)."""
    p, h, d, E, M, K = (P[x] for x in ('p', 'h', 'd', 'E', 'M', 'K'))
    i2 = pow(2, -1, p)
    if i == 1:
        X = (r + 3 * h - i2) % p
        return (K + i2 * X * X) % p
    if i == 2:
        X = (r - (M + 1) * i2) % p
        return (K - X * X) % p
    X = (r - E - 3 * d - i2) % p
    return (K + i2 * X * X) % p


def position(P, string, r):
    E = P['E']
    return {'s1': 2 * E - 1 - r, 's2': E - 1 - r, 1: 3 * E - 1 - r, 2: 2 * E - 1 - r, 3: E - 1 - r}[string]


def clean_sets(P):
    """S0 (square clean digits) and the cube clean digits per string (lists)."""
    E = P['E']
    S0 = set()
    for r in range(E - W2):
        S0.add(sq_top(P, r))
        S0.add(sq_bot(P, r))
    cube = {i: [cube_digit(P, i, r) for r in range(E - W3)] for i in (1, 2, 3)}
    return S0, cube
