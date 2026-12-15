# Referee C: own implementation of the C6A root n_k from PROOF.md section 1 (written from the text only).
import sys

def iroot(x, n):
    lo, hi = 0, 1
    while hi ** n <= x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** n <= x:
            lo = mid
        else:
            hi = mid
    return lo

def nint_frac(num, den):  # nint(num/den) = floor(num/den + 1/2)
    return (2 * num + den) // (2 * den)

def members(k):
    b = 1 << k; p = b - 1
    mu, ga = (5, 9) if k % 2 else (15, 3)
    out = []
    for j in range(1, k):
        g = ga << (k - j)
        if p > g and (p - g) % 5 == 0:
            out.append(j)
    return out

def params(k, j=None, alpha=16, gamma_p=28, withT=True):
    assert k % 4 != 0
    b = 1 << k; p = b - 1
    odd = k % 2 == 1
    mu, ga = (5, 9) if odd else (15, 3)
    if j is None:
        cands = [jj for jj in members(k) if 216 * (mu << jj) ** 3 >= b and 27 * (mu << jj) ** 3 < 512 * b]
        if len(cands) != 1:
            return None
        j = cands[0]
    m = mu << j
    F5 = p - (ga << (k - j)); assert F5 % 5 == 0
    F = F5 // 5
    s = F // m; E = s * m; V = F - E
    if odd:
        J = 1 if (p - m) % 3 == 0 else 2
        assert (J * p - m) % 3 == 0
    else:
        J = 1
    Ds = (J * p - m) // 3
    assert J * p - m == 3 * Ds
    dmin = max(6 * V - 66, -30)
    # least v0 with 12 v0 - p - s - 6V >= dmin
    v0 = -((-(dmin + p + s + 6 * V)) // 12)
    if not odd:
        while v0 % 3:
            v0 += 1
    delta = 12 * v0 - p - s - 6 * V
    v2 = v0 - V
    e0 = s + 6 * V + delta; e2 = s - 6 * V + delta; e1 = s + delta
    assert 12 * v0 == p + e0 and 12 * v2 == p + e2 and 6 * (v0 + v2) == p + e1
    inv3 = pow(3, -1, p) if odd else None
    if odd:
        h = v0 * inv3 % p
        z = (-(v2 + m)) * inv3 % p
    else:
        assert v0 % 3 == 0 and (p - v2 - m) % 3 == 0
        h = v0 // 3; z = (p - v2 - m) // 3
    assert (3 * h - v0) % p == 0 and (v2 + m + 3 * z) % p == 0
    k0 = (3 * h - v0) // p; k2 = (v2 + m + 3 * z) // p
    beta = m * (m - 1) // 2
    v1c = p - 1 - v0 - v2; w1 = p - v0 - v2
    a = nint_frac(alpha * p, 360); c = nint_frac(gamma_p * p, 360)
    if not odd:
        a0, c0 = a, c
        while (a - k0) % 3: a += 1
        while (c - (1 - s - k2)) % 3: c += 1
        assert a - a0 < 3 and c - c0 < 3
    def div3(N):
        N %= p
        if odd:
            return N * inv3 % p
        assert N % 3 == 0, "non-divisible numerator"
        return N // 3
    T = [0] * (s + 1) if withT else None
    if withT:
        T[0] = div3(a - k0 - 3 * h * h)
        T[s] = div3(1 - s - k2 - m * v2 - beta - c + 3 * z * z)
        for i in range(1, s):
            T[i] = div3(-2 - m * v0 - beta - J - 6 * h * Ds - 3 * (i - 1) * Ds * Ds)
    T0 = div3(a - k0 - 3 * h * h); Ts = div3(1 - s - k2 - m * v2 - beta - c + 3 * z * z)
    if not odd:
        div3(-2 - m * v0 - beta - J - 6 * h * Ds)  # iota=1 divisibility
        div3(-2 - m * v0 - beta - J - 6 * h * Ds - 3 * Ds * Ds)
    H = [Ds] * (s + 1) if withT else None
    if withT: H[0] = h; H[s] = z
    r4 = k % 4
    num = {1: 1, 2: 3, 3: 2}[r4]
    cst = iroot(1 << (k * num), 5)
    L = (b + 3) // 5
    o = L - 3 - E
    return dict(k=k, b=b, p=p, odd=odd, mu=mu, ga=ga, j=j, m=m, F=F, s=s, E=E, V=V, J=J, Ds=Ds,
                dmin=dmin, v0=v0, v2=v2, delta=delta, e0=e0, e1=e1, e2=e2, h=h, z=z, k0=k0, k2=k2,
                T0=T0, Ts=Ts, beta=beta, v1c=v1c, w1=w1, a=a, c=c, T=T, H=H, cst=cst, L=L, o=o,
                rho=o % m, rho2=(2 * o) % m)

def build_n(P):
    k, b, p, L, E, m, s = P['k'], P['b'], P['p'], P['L'], P['E'], P['m'], P['s']
    n = P['cst'] * p * p * (1 << (k * (L - 3))) + ((1 << (k * E)) - 1) // p
    for i in range(s + 1):
        n += (P['H'][i] + p * P['T'][i]) << (k * (E - i * m))
    return n

def ndig(x, k):
    return (x.bit_length() + k - 1) // k
