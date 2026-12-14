# Referee A (C6A check): own implementation of the parameters of PROOF.md §1, written from the text only.
import sys


def iroot_floor(num_exp_b, den, k):
    """floor(b^(num/den)) for b = 2^k: largest c with c^den <= 2^(k*num)."""
    X = 1 << (k * num_exp_b)
    lo, hi = 0, 1
    while hi ** den <= X:
        hi <<= 1
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** den <= X:
            lo = mid
        else:
            hi = mid
    return lo


def members(k):
    b = 1 << k; p = b - 1
    odd = k % 2 == 1
    mu, gam = (5, 9) if odd else (15, 3)
    out = []
    for j in range(1, k):
        if p > gam * (1 << (k - j)) and (p - gam * (1 << (k - j))) % 5 == 0:
            m = mu << j
            F = (p - gam * (1 << (k - j))) // 5
            if F // m >= 2:
                out.append(j)
    return out


def canonical_j(k):
    b = 1 << k
    mu = 5 if k % 2 else 15
    js = [j for j in members(k) if 216 * (mu << j) ** 3 >= b and 27 * (mu << j) ** 3 < 512 * b]
    return js


def nint_frac(num, den):
    # nearest integer to num/den (num, den > 0), floor(x + 1/2)
    return (2 * num + den) // (2 * den)


def params(k, j, alpha=16, gamp=28):
    assert k % 4 != 0
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    odd = k % 2 == 1
    mu, gam = (5, 9) if odd else (15, 3)
    m = mu << j
    F5 = p - gam * (1 << (k - j)); assert F5 > 0 and F5 % 5 == 0
    F = F5 // 5
    s = F // m; E = s * m; V = F - E
    assert s >= 2 and 0 <= V < m
    if odd:
        J = [x for x in (1, 2) if (x * p - m) % 3 == 0]; assert len(J) == 1; J = J[0]
    else:
        J = 1; assert (p - m) % 3 == 0
    Ds = (J * p - m) // 3
    dmin = max(6 * V - 66, -30)
    v0 = -((-(p + s + 6 * V + dmin)) // 12)   # least v0 with 12 v0 - p - s - 6V >= dmin
    if not odd:
        while v0 % 3:
            v0 += 1
    delta = 12 * v0 - p - s - 6 * V
    v2 = v0 - V
    e0 = s + 6 * V + delta; e2 = s - 6 * V + delta; e1 = s + delta
    assert 12 * v0 == p + e0 and 12 * v2 == p + e2 and 6 * (v0 + v2) == p + e1
    if odd:
        i3 = pow(3, -1, p)
        h = v0 * i3 % p; z = (-(v2 + m)) * i3 % p
    else:
        h = v0 // 3; assert (p - v2 - m) % 3 == 0; z = (p - v2 - m) // 3
    assert (3 * h - v0) % p == 0 and (3 * z + v2 + m) % p == 0
    kap0 = (3 * h - v0) // p; kap2 = (v2 + m + 3 * z) // p
    beta = m * (m - 1) // 2
    v1c = p - 1 - v0 - v2; w1 = v1c + 1
    a = nint_frac(alpha * p, 360); c = nint_frac(gamp * p, 360)
    if not odd:
        while (a - kap0) % 3: a += 1
        while (c - (1 - s - kap2)) % 3: c += 1

    def div3(N):
        N %= p
        if odd:
            return N * pow(3, -1, p) % p
        assert N % 3 == 0
        return N // 3
    T0 = div3(a - kap0 - 3 * h * h)
    Ts = div3(1 - s - kap2 - m * v2 - beta - c + 3 * z * z)

    def Ti(i):
        return div3(-2 - m * v0 - beta - J - 6 * h * Ds - 3 * (i - 1) * Ds * Ds)
    tq = {1: (1, 5), 2: (3, 5), 3: (2, 5)}[k % 4]
    cstar = iroot_floor(tq[0], tq[1], k)
    o = L - 3 - E
    rho = o % m; rho2 = (2 * o) % m
    # d from Lemma 2.2's definition (NOT from Lemma 2.4), to test 2.4 independently
    d = (-a - c + 2 - 3 * s + m * V + 3 * (h + z) ** 2 + 3 * (s - 1) * Ds * Ds) % p
    return dict(k=k, j=j, b=b, p=p, L=L, odd=odd, m=m, F=F, s=s, E=E, V=V, J=J, Ds=Ds, v0=v0, v2=v2, v1c=v1c,
                w1=w1, delta=delta, e0=e0, e1=e1, e2=e2, h=h, z=z, kap0=kap0, kap2=kap2, beta=beta, a=a, c=c, d=d,
                T0=T0, Ts=Ts, Ti=Ti, cstar=cstar, o=o, rho=rho, rho2=rho2)


def coeff(P, i):
    """H_i + p T_i."""
    p, s = P['p'], P['s']
    if i == 0: return P['h'] + p * P['T0']
    if i == s: return P['z'] + p * P['Ts']
    return P['Ds'] + p * P['Ti'](i)


def write_param_file(P, path):
    """Text file consumed by digits.c: header line of integers, then s+1 coefficients."""
    keys = ['k', 'p', 'L', 'm', 's', 'E', 'v0', 'v2', 'v1c', 'a', 'c', 'd', 'h', 'z', 'Ds', 'J', 'cstar', 'o']
    p, s = P['p'], P['s']
    # T_i closed form is iterative in i; compute quickly: Ti(i) = Ti(1) - (i-1)*D*^2 (odd) ; even: div3 of numerator
    with open(path, 'w') as f:
        f.write(' '.join(str(P[x]) for x in keys) + '\n')
        for i in range(s + 1):
            f.write(str(coeff(P, i)) + '\n')


if __name__ == '__main__':
    k = int(sys.argv[1])
    j = int(sys.argv[2]) if len(sys.argv) > 2 and sys.argv[2] != 'c' else canonical_j(k)[0]
    P = params(k, j)
    print({x: P[x] for x in P if x != 'Ti'})
    if len(sys.argv) > 3:
        write_param_file(P, sys.argv[3])
