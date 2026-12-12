"""Helpers shared by check2b scripts (copied from cert2.py)."""
def sieve(n):
    s = bytearray([1]) * n
    s[0] = s[1] = 0
    for d in range(2, int(n ** 0.5) + 1):
        if s[d]:
            s[d * d::d] = bytes(len(range(d * d, n, d)))
    return s


def sqrt_mod(a, p):
    """Tonelli-Shanks."""
    a %= p
    if p % 4 == 3:
        return pow(a, (p + 1) // 4, p)
    q, s = p - 1, 0
    while q % 2 == 0:
        q //= 2; s += 1
    z = 2
    while pow(z, (p - 1) // 2, p) != p - 1:
        z += 1
    mm, c, t, r = s, pow(z, q, p), pow(a, q, p), pow(a, (q + 1) // 2, p)
    while t != 1:
        i, tt = 0, t
        while tt != 1:
            tt = tt * tt % p; i += 1
        bb = pow(c, 1 << (mm - i - 1), p)
        mm, c, t, r = i, bb * bb % p, t * bb * bb % p, r * bb % p
    return r



def family_core(P):
    """F(m) for M = 2P (P prime = 1 mod 3), by CRT. Returns [(x, t, p, r)]."""
    M = 2 * P; N = 2 * M
    sq = sqrt_mod(-3, P)
    zeta = (-1 + sq) * pow(2, -1, P) % P
    assert zeta != 1 and pow(zeta, 3, P) == 1
    out = []
    for rp in (1, zeta, zeta * zeta % P):
        for t in (1, -1):
            r_P = (t * rp) % P
            r = (r_P + P * ((t - r_P) * pow(P, -1, 4) % 4)) % N
            assert (r ** 3 - t) % N == 0
            out.append((2 * r, t, (r ** 3 - t) // N, r))
    return out
