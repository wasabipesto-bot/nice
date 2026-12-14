# Referee B: independent re-implementation of PROOF-v1.md section 1-7 objects (does NOT import c6m_lib).
# usage: python3 own.py k [k ...]   (13, 17 on ivory; also prints params for 31 without big integers)
import sys, math, cmath
from fractions import Fraction as Fr


def iroot(x, n):
    r = int(round(x ** (1.0 / n))) if x < 2 ** 1000 else 1 << (x.bit_length() // n)
    while r ** n > x:
        r -= 1
    while (r + 1) ** n <= x:
        r += 1
    return r


def par(k):
    b = 2 ** k; p = b - 1
    L = (b + 3) // 5; E = L - 3
    h = -((-7 * p) // 30) + 4          # ceil(7p/30) + 4
    d = p // 10 - 4
    M = E - 3 * h + 3 * d
    i = lambda x: pow(x % p, -1, p)
    F = lambda x: x % p
    A = F(-3 * h * h * i(2) + 3 * h * i(2) - i(8))
    B = F(-3 * d * d * i(2) - 3 * d * i(2) - i(8))
    C = F(6 * h * d + 3 * h * E + E * (E - 1) * i(2) + (M + 1) ** 2 * i(4))
    J = F((C + B - 2 * A - 2) * i(9))
    T = F((B - A - 1) * i(3) - J)
    K = F(3 * J + A)
    U = iroot(b, 5) if k % 4 == 1 else iroot(b * b, 5)
    return dict(b=b, p=p, L=L, E=E, h=h, d=d, M=M, A=A, B=B, C=C, J=J, T=T, K=K, U=U)


def strings(P):
    """my own derivation of the pre-carry y and carry threshold zeta, by direct residue arithmetic mod p^3
    (NOT the proof's closed forms): W = residue of G_l b^r mod p^3, then u, z, y digits and the exact carry."""
    p, b, E, h, d, J, T, U = (P[x] for x in 'p b E h d J T U'.split())
    p3 = p ** 3
    H = h + p * J + p * p * U; tau = d + p * T
    al = (1 + p * H) % p3; be = (-1 + p * tau) % p3
    binv = pow(b, -1, p3)
    G2 = pow(al, 3, p3)
    G1 = (pow(al, 3, p3) * pow(b, E, p3) + 3 * al * al * be) % p3
    G0 = (-pow(be, 3, p3) * pow(binv, E, p3)) % p3
    out = {}
    nR = E - 11
    for i, G in ((1, G2), (2, G1), (3, G0)):
        ys, ds = [], []
        W = G
        for r in range(nR):
            u, z, y = W % p, (W // p) % p, W // (p * p)
            if y + z >= p:
                c = 1
            elif y + z <= p - 2:
                c = 0
            else:
                c = 1 if p * (z + u) + u >= p * p else 0
            ys.append(y); ds.append(y + c)
            W = W * b % p3
        out[i] = (ys, ds)
    return out


def main(k):
    P = par(k)
    p, b, E, h, d, M = (P[x] for x in 'p b E h d M'.split())
    print(f'=== k={k} p={p} E={E} h={h} d={d} M={M} J={P["J"]} T={P["T"]} K={P["K"]} U={P["U"]}')
    # proof closed forms (Lemma 2.3) vs my residue-arithmetic derivation
    N = (-3 * P['J'] + 3 * P['T'] + 3 * h * E + E * (E - 1) // 2 + 6 * h * d) % p
    nR = E - 11
    print('N =', N, '(args31-style line:', k, p, h, d, E, P['J'], P['T'], N, M, ')')
    if k > 20:
        return
    def yz(i, r):
        if i == 1:
            return (3 * P['J'] + 3 * h * h + 3 * h * r + r * (r - 1) // 2) % p, 3 * h + r
        if i == 2:
            return (N - 1 + M * r - r * (r - 1)) % p, p + M - 2 * r
        s = r - E
        return (3 * d * d - 3 * P['T'] - 3 * d * s + s * (s - 1) // 2 - 1) % p, p - E - 3 * d + r
    own = strings(P)
    bad = 0
    for i in (1, 2, 3):
        for r in range(nR):
            y, z = yz(i, r)
            if y != own[i][0][r] or y + (1 if y + z >= p else 0) != own[i][1][r]:
                bad += 1
    print('closed forms of Lemma 2.3 vs own residue arithmetic (y and digit), mismatches:', bad)
    # vertex form
    i2 = pow(2, -1, p)
    X = {1: lambda r: (r + 3 * h - i2) % p, 2: lambda r: (r - (M + 1) * i2) % p, 3: lambda r: (r - E - 3 * d - i2) % p}
    a = {1: i2, 2: p - 1, 3: i2}
    vb = sum(1 for i in (1, 2, 3) for r in range(nR) if (P['K'] + a[i] * X[i](r) ** 2) % p != yz(i, r)[0])
    print('vertex form mismatches:', vb)
    ally = [yz(i, r)[0] for i in (1, 2, 3) for r in range(nR)]
    print('pre-carry repeats:', len(ally) - len(set(ally)))
    if k > 20:
        return
    # big integers: n, lengths, true digits
    bE = b ** E
    n = (P['h'] + p * P['J'] + p * p * P['U']) * bE + (bE - 1) // p + (d + p * P['T'])
    assert n * p == (1 + p * (P['h'] + p * P['J'] + p * p * P['U'])) * bE + (-1 + p * (d + p * P['T']))
    def digs(x):
        s = bin(x)[2:]; L_ = -(-len(s) // k); s = s.zfill(L_ * k)
        return [int(s[len(s) - (t + 1) * k: len(s) - t * k], 2) for t in range(L_)]
    d2, d3 = digs(n * n), digs(n ** 3)
    print('lengths', len(d2), len(d3), 'sum = b:', len(d2) + len(d3) == b, 'n < b^L:', n < b ** P['L'])
    Dexact = len(set(d2) | set(d3))
    print('D exact', Dexact, '4D >= 3b:', 4 * Dexact >= 3 * b, f'D/b = {Dexact / b:.5f}')
    # digit formulas against true digits on the clean ranges
    mm = 0
    for r in range(E - 7):
        mm += d2[2 * E - 1 - r] != 2 * h + r
        mm += d2[E - 1 - r] != 2 * d + E - r
    for i, base in ((1, 3 * E), (2, 2 * E), (3, E)):
        for r in range(nR):
            y, z = yz(i, r)
            mm += d3[base - 1 - r] != y + (1 if y + z >= p else 0)
    print('clean-range digit mismatches vs big integers:', mm)
    # how far beyond the clean window do the formulas keep holding (diagnostic)
    for i, base in ((1, 3 * E), (2, 2 * E), (3, E)):
        r = nR
        while r < E:
            y, z = yz(i, r)
            if d3[base - 1 - r] != y + (1 if y + z >= p else 0):
                break
            r += 1
        print(f'  cube string {i}: formula first fails at r = {r} (clean range ends at {nR - 1}, E-1 = {E - 1})')
    # counting identity and the collision counts
    S0 = set(range(2 * h, 2 * h + E - 7)) | set(range(2 * d + 8, 2 * d + E + 1))
    S0p = S0 | {x - 1 for x in S0}
    C0 = set(); pos = {}
    for i in (1, 2, 3):
        for r in range(nR):
            y, z = yz(i, r); c = 1 if y + z >= p else 0
            C0.add(y + c); pos[y] = (i, r, c)
    Dclean = len(S0 | C0)
    Pp = [sum(1 for r in range(nR) if yz(i, r)[0] in S0p) for i in (1, 2, 3)]
    Nij = {}
    for y, (i, r, c) in pos.items():
        if c == 1 and y + 1 in pos and pos[y + 1][2] == 0 and (y + 1) not in S0:
            j = pos[y + 1][0]
            Nij[(i, j)] = Nij.get((i, j), 0) + 1
    lower = len(S0) + sum(nR - x for x in Pp) - sum(Nij.values())
    print('D_clean =', Dclean, ' Lemma 4.1 lower bound =', lower, ' (<= D_clean:', lower <= Dclean, ')')
    # Omega_ij from the definition (r, s, y triple count), compared to N_ij
    zeta = {i: [yz(i, r)[1] for r in range(nR)] for i in (1, 2, 3)}
    Sstar = {p - x for x in S0}
    above = {i: [0] * (p + 1) for i in (1, 2, 3)}; below = {i: [0] * (p + 1) for i in (1, 2, 3)}
    for i in (1, 2, 3):
        cnt = [0] * (p + 2)
        for z in zeta[i]:
            cnt[z] += 1
        acc = 0
        for v in range(p + 1):
            below[i][v] = acc; acc += cnt[v]
            above[i][v] = nR - acc
    lam = sum(1 / math.sin(math.pi * t / p) for t in range(1, p)) / p
    sp = math.sqrt(p)
    tot_dev = 0
    for i in (1, 2, 3):
        for j in (1, 2, 3):
            Om = sum(above[i][v] * below[j][v] for v in range(1, p) if v not in Sstar)
            leg = 1 if pow(a[i] * a[j] % p, (p - 1) // 2, p) == 1 else -1
            main_ = Fr(Om * (p - leg), p ** 3)
            nij = Nij.get((i, j), 0)
            tot_dev += abs(nij - main_)
            print(f'  N_{i}{j} = {nij:6d}  |Omega| = {Om:14d}  main |Omega|#Q/p^3 = {float(main_):10.3f}  dev/sqrt p = {float((nij - main_)) / sp:+.4f}')
    T01 = lam * lam * (lam + 0.1) + 0.4 * lam * (lam + 0.1) + 0.04 * (lam + 0.1) ** 2
    print(f'  sum |dev| = {float(tot_dev):.2f}; proved error 52 sqrt p T(0.1) = {52 * sp * T01:.3e} (lambda_p = {lam:.4f})')
    for i in (1, 2, 3):
        dev = Pp[i - 1] - nR * len(S0p) / p
        print(f'  P_{i}: #{{y in S0prime}} = {Pp[i - 1]}, dev = {dev:+.2f}, bound 2 lam (lam + 0.2) sqrt p = {2 * lam * (lam + 0.2) * sp:.0f}')


if __name__ == '__main__':
    for k in map(int, sys.argv[1:]):
        main(k)
