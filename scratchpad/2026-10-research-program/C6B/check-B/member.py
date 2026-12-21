# Independent reconstruction of the C6B member from PROOF-PART1.md §1 (definitions table + formula for n).
# Written by checker B from the text only.
import gmpy2
from gmpy2 import mpz
from fractions import Fraction as Fr


def iroot(x, r):
    return int(gmpy2.iroot(mpz(x), r)[0])


def canonical_j(k):
    b = 1 << k; p = b - 1
    js = [j for j in range(3, k) if (p - 6 * (1 << (k - j))) % 5 == 0
          and b <= 216 * (5 << j) ** 3 and 27 * (5 << j) ** 3 < 512 * b]
    return js


def params(k, j, ell0, a, c):
    assert k % 2 == 1
    b = 1 << k; p = b - 1
    assert (p - 6 * (1 << (k - j))) % 5 == 0 and 3 <= j < k
    m = 5 << j
    F = (p - 6 * (1 << (k - j))) // 5
    s = F // m; E = s * m; V = F - E
    J = 1 if (1 * p - m) % 3 == 0 else 2
    assert (J * p - m) % 3 == 0
    Ds = (J * p - m) // 3
    e0 = s + 3 * V
    while e0 % 3 != 2: e0 += 1
    assert (p + e0) % 3 == 0
    v0 = (p + e0) // 3; v2 = v0 - V; e2 = e0 - 3 * V
    v1c = p - 1 - v0 - v2; w1 = v1c + 1
    inv3 = pow(3, -1, p)
    h = v0 * inv3 % p; z = (-(v2 + m)) * inv3 % p
    assert (3 * h - v0) % p == 0 and (v2 + m + 3 * z) % p == 0
    k0 = (3 * h - v0) // p; k2 = (v2 + m + 3 * z) // p
    beta = m * (m - 1) // 2
    lam = (ell0, -2 - 2 * ell0, ell0 + 2)
    T0 = (a - k0 - 3 * h * h) * inv3 % p
    Ts = (-k2 - m * v2 - beta - c - lam[2] * (s - 1) + 3 * z * z) * inv3 % p
    T1 = (ell0 - m * v0 - beta - J - 6 * h * Ds) * inv3 % p   # iota = 1
    step = 3 * Ds * Ds * inv3 % p                              # = Ds^2 mod p
    cst = iroot(b, 5) if k % 4 == 1 else iroot(b * b, 5)
    L = (b + 3) // 5
    o = L - 3 - E
    d = (V * V * inv3 - 2 * s - 1 - a - c) % p
    return dict(k=k, b=b, p=p, j=j, m=m, F=F, s=s, E=E, V=V, J=J, Ds=Ds, e0=e0, e2=e2, v0=v0, v2=v2,
                v1c=v1c, w1=w1, h=h, z=z, k0=k0, k2=k2, beta=beta, lam=lam, T0=T0, Ts=Ts, T1=T1,
                step=step, cst=cst, L=L, o=o, d=d, a=a, c=c, ell0=ell0, inv3=inv3)


def build_n(P):
    import numpy as np
    k, b, p, m, s, E = P['k'], P['b'], P['p'], P['m'], P['s'], P['E']
    # coefficients H_i + p*T_i at digit position E - i*m
    coef = np.zeros(s + 1, dtype=np.uint64)
    io = np.arange(1, s, dtype=np.int64)
    Ti = (P['T1'] - (io - 1) * P['step']) % p
    assert Ti.min() >= 0
    coef[1:s] = (np.uint64(P['Ds']) + np.uint64(p) * Ti.astype(np.uint64))
    coef[0] = P['h'] + p * P['T0']
    coef[s] = P['z'] + p * P['Ts']
    # cross-check a few T_iota directly from the text formula
    for it in [1, 2, s // 2, s - 1]:
        if 1 <= it < s:
            direct = (P['ell0'] - m * P['v0'] - P['beta'] - P['J'] - 6 * P['h'] * P['Ds']
                      - 3 * (it - 1) * P['Ds'] ** 2) * P['inv3'] % p
            assert direct == int(Ti[it - 1]), it
    assert (m * k) % 8 == 0
    nbytes = (E * k) // 8 + 16
    buf = np.zeros(nbytes, dtype=np.uint8)
    offs = ((E - np.arange(s + 1, dtype=np.int64) * m) * k) // 8
    cb = coef.view(np.uint8).reshape(-1, 8)
    for q in range(8):
        buf[offs + q] = cb[:, q]
    sumpart = mpz.from_bytes(buf.tobytes(), 'little')
    ones = gmpy2.divexact((mpz(1) << (E * k)) - 1, p)
    head = mpz(P['cst']) * p * p << (k * (P['L'] - 3))
    return head + ones + sumpart


def digits(x, k, ndig=None):
    """base-2^k digits of x, little-endian, as uint32 numpy array."""
    nb = (x.bit_length() + 7) // 8
    if ndig is None:
        ndig = (x.bit_length() + k - 1) // k
    return digits_from_bytes(x.to_bytes(nb + 8, 'little'), k, ndig)


def digits_from_bytes(raw, k, ndig):
    import numpy as np
    buf = np.frombuffer(raw, dtype=np.uint8)
    out = np.empty(ndig, dtype=np.uint32)
    mask = (1 << k) - 1
    CH = 1 << 22
    for st in range(0, ndig, CH):
        idx = np.arange(st, min(ndig, st + CH), dtype=np.int64)
        bp = idx * k
        by = bp >> 3; sh = (bp & 7).astype(np.uint64)
        v = np.zeros(len(idx), dtype=np.uint64)
        for q in range(5):
            v |= buf[by + q].astype(np.uint64) << np.uint64(8 * q)
        out[st:st + len(idx)] = ((v >> sh) & np.uint64(mask)).astype(np.uint32)
    return out
