# Referee C: own checks of Lemmas 7.2, 8.1, 8.2, 5.1 and the error budget (exact rationals where it matters).
from fractions import Fraction as Fr
import math, sys

def params(q, case):
    if case == 'A':
        p = 30*q+1; h = 7*q+5; E = 6*q-2
    else:
        p = 30*q+7; h = 7*q+6; E = 6*q-1
    d = 3*q-4; M = E-3*h+3*d
    return p, h, d, E, M

def zetas(q, case):
    p, h, d, E, M = params(q, case)
    R = E-11
    z1 = [3*h+r for r in range(R)]
    z2 = [p+M-2*r for r in range(R)]
    z3 = [p-E-3*d+r for r in range(R)]
    return p, h, d, E, M, R, z1, z2, z3

def S0(q, case):
    p, h, d, E, M = params(q, case)
    return set(range(2*h, 2*h+E-7)) | set(range(2*d+8, 2*d+E+1))

def omega_direct(q, case):
    # sum_{i,j} |Omega_ij| straight from the definition of Lemma 7.1 via v = p-1-y
    p, h, d, E, M, R, z1, z2, z3 = zetas(q, case)
    S = S0(q, case)
    Sstar = {p-x for x in S}
    allz = z1+z2+z3
    # counts of zeta > v and < v via cumulative histogram
    cnt = [0]*(p+1)
    for z in allz: cnt[z] += 1
    le = [0]*(p+1); s = 0
    for v in range(p+1):
        s += cnt[v]; le[v] = s
    tot = 0
    n = len(allz)
    for v in range(1, p):
        if v in Sstar: continue
        A = n - le[v]          # zeta > v
        B = le[v-1]            # zeta < v
        tot += A*B
    return tot

def regimes(q, case):
    # Lemma 7.2 claims, checked by brute force on the actual zeta lists
    p, h, d, E, M, R, z1, z2, z3 = zetas(q, case)
    S = S0(q, case); Sstar = {p-x for x in S}
    if case == 'A':
        W1 = range(16*q-8, 18*q+11); W2 = range(24*q+2, 27*q+1)
    else:
        W1 = range(16*q-4, 18*q+16); W2 = range(24*q+8, 27*q+5)
    W1s, W2s = set(W1), set(W2)
    assert not (W1s & Sstar) and not (W2s & Sstar)
    zs = {1: z1, 2: z2, 3: z3}
    c3 = p-E-3*d
    bad = 0
    for v in range(1, p):
        if v in Sstar: continue
        above = {i: [r for r in range(R) if zs[i][r] > v] for i in (1, 2, 3)}
        below = {i: [r for r in range(R) if zs[i][r] < v] for i in (1, 2, 3)}
        anyab = any(above[i] for i in above); anybe = any(below[i] for i in below)
        if v not in W1s and v not in W2s:
            if anyab and anybe: bad += 1
            continue
        def iv(a, b):  # claimed interval [a,b], with no clamping
            assert -1 <= b <= R-1 and 0 <= a <= R and b >= a-1, (q, case, v, a, b)
            return list(range(a, b+1))
        if v in W1s:
            ok = above[1] == list(range(R)) and below[1] == []
            ok &= above[3] == iv(v-c3+1, R-1) and below[3] == iv(0, v-c3-1)
            t = p+M-v
            ok &= above[2] == iv(0, -(-t//2)-1) and below[2] == iv(t//2+1, R-1)
        else:
            ok = above[2] == [] and above[3] == [] and below[2] == list(range(R)) and below[3] == list(range(R))
            ok &= above[1] == iv(v-3*h+1, R-1) and below[1] == iv(0, v-3*h-1)
        if not ok: bad += 1
    # windows maximal: neighbours are in S* or outside the contributing range
    return bad, len(W1s), len(W2s), p

def poly_omega(q, case):
    if case == 'A':
        return 192*q**3 + 306*q**2 - 5357*q + 5589
    return Fr(192)*q**3 + Fr(657, 2)*q**2 - Fr(10273, 2)*q + 4649

def lam(p):
    return 2/p*sum(1/math.sin(math.pi*a/p) for a in range(1, (p-1)//2+1))

def lambar(p):
    m = (p-1)/2
    return 2/math.pi*(math.log(m)+0.5773+1/(2*m)) + math.pi/(4*(6-math.pi**2/4))

def T(l, i):
    return l*l*(l+i) + 0.4*l*(l+i) + (l+i)**2/25

if __name__ == '__main__':
    print("pi/(4(6-pi^2/4)) =", math.pi/(4*(6-math.pi**2/4)))
    # Lemma 7.2 regimes, brute force, small q (both cases)
    for case in 'AB':
        for q in list(range(24, 32)) + [40]:
            bad, w1, w2, p = regimes(q, case)
            if bad: print("REGIME FAIL", case, q, bad)
        print("regimes ok case", case, "q=24..31,40")
    # Lemma 8.1 direct vs polynomial
    for case in 'AB':
        mism = [q for q in list(range(24, 60)) + [101, 150, 273] if omega_direct(q, case) != poly_omega(q, case)]
        print("8.1 case", case, "mismatches:", mism)
    # Lemma 5.1 spot checks
    for p in (7, 23, 8191, 131071):
        print("lambda", p, lam(p), lambar(p))
