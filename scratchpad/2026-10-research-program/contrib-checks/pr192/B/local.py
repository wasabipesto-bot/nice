"""Referee B, PR 192: the local claim of section 2, rebuilt and tested exactly.

Case p not dividing Q: arguments A and A + delta modulo p^k (Q a unit, so x <-> A is a bijection).
Profile of an argument = min(v_p(A), c), c = ceil(k/3) (v_p(0) = infinity -> c).
S(p, k, delta) = sum over profile pairs of max over targets (A^3, (A+delta)^3 mod p^k) of the number of A.
Claim: S <= p^(2 v_p(delta)) * F_{p,k}.

Case p | Q: q = v_p(Q) >= 1, V1 a unit, x modulo p^(k+2q), targets modulo p^(k+3q); column 2 has a profile at p
only when p does not divide t2 (then v_p(V2) = q); claim: sum over its profiles of the max count <= (c+1) r_p <= F.

Mutants (must fail somewhere): M1 no factor p^(2 d0); M2 s_p replaced by 1; M3 2c r_p replaced by c r_p.
"""
from fractions import Fraction as Fr
import sys


def vp(a, p, cap):
    if a == 0:
        return cap
    v = 0
    while a % p == 0 and v < cap:
        a //= p
        v += 1
    return v


def consts(p, k):
    a = 3 if (p == 3 or p % 3 == 1) else 1
    r = 3 if p == 3 else 1
    s = 3 if p == 3 else min(2, a)
    c = -(-k // 3)
    F = Fr(s) + 2 * c * r + (Fr(a, p * p - 1) if k > 1 else 0)
    return a, r, s, c, F


def S_noQ(p, k, delta):
    M = p ** k
    c = -(-k // 3)
    best = {}
    cnt = {}
    for A in range(M):
        B = (A + delta) % M
        key = (min(vp(A, p, c), c), min(vp(B, p, c), c), pow(A, 3, M), pow(B, 3, M))
        cnt[key] = cnt.get(key, 0) + 1
    for (p1, p2, s1, s2), v in cnt.items():
        if v > best.get((p1, p2), 0):
            best[(p1, p2)] = v
    return sum(best.values())


def S_Q(p, k, q, V1, V2, t2_has_p):
    mx = p ** (k + 2 * q)
    mt = p ** (k + 3 * q)
    Q = p ** q
    c = -(-k // 3)
    cnt = {}
    for x in range(mx):
        A1 = Q * x + V1
        A2 = Q * x + V2
        if t2_has_p:
            pr = 0
        else:
            pr = min(vp(A2 % mt, p, q + c) - q, c)
        key = (pr, pow(A1, 3, mt), pow(A2, 3, mt))
        cnt[key] = cnt.get(key, 0) + 1
    best = {}
    for (pr, s1, s2), v in cnt.items():
        best[pr] = max(best.get(pr, 0), v)
    return sum(best.values())


def main():
    cases = [(2, k) for k in range(1, 11)] + [(3, k) for k in range(1, 7)] + [(5, k) for k in range(1, 5)] + \
            [(7, k) for k in range(1, 5)] + [(11, 1), (11, 2), (11, 3), (13, 1), (13, 2), (13, 3), (19, 1), (19, 2),
                                            (31, 1), (31, 2), (37, 1), (37, 2), (61, 1), (61, 2), (17, 2), (23, 2)]
    fails = 0
    mut = [0, 0, 0]
    worst = Fr(0)
    ntest = 0
    for (p, k) in cases:
        a, r, s, c, F = consts(p, k)
        M = p ** k
        wl = Fr(0)
        for delta in range(1, M + 1):
            d0 = vp(delta, p, 10 ** 6)
            S = S_noQ(p, k, delta)
            ntest += 1
            bound = p ** (2 * d0) * F
            if S > bound:
                fails += 1
                print("FAIL local", p, k, delta, S, bound)
            ratio = Fr(S) / bound
            wl = max(wl, ratio)
            if S > F:
                mut[0] += 1
            if S > p ** (2 * d0) * (F - s + 1):
                mut[1] += 1
            if S > p ** (2 * d0) * (F - c * r):
                mut[2] += 1
        worst = max(worst, wl)
        print(f"p={p} k={k} F={float(F):.4f} largest S/(p^(2d0)F) = {float(wl):.4f}")
    print(f"no-Q case: {ntest} (p,k,delta) instances, failures {fails}, largest ratio {float(worst):.4f}")
    print(f"mutants violated: M1 (no p^(2d0)) {mut[0]}, M2 (s_p->1) {mut[1]}, M3 (2c r_p -> c r_p) {mut[2]}")
    # p | Q case
    qf = 0
    qn = 0
    qworst = Fr(0)
    for (p, k) in [(2, 1), (2, 2), (2, 3), (2, 4), (3, 1), (3, 2), (3, 3), (5, 1), (5, 2), (7, 1), (7, 2), (13, 1)]:
        a, r, s, c, F = consts(p, k)
        for q in (1, 2):
            if p ** (k + 2 * q) > 20000:
                continue
            for V1 in range(1, min(p ** (k + 3 * q), 60)):
                if V1 % p == 0:
                    continue
                for V2 in range(0, min(p ** (k + 3 * q), 60)):
                    if V2 == V1:
                        continue
                    for t2p in (True, False):
                        if t2p and V2 % p == 0:
                            continue
                        if (not t2p) and vp(V2, p, 99) != q:
                            continue
                        S = S_Q(p, k, q, V1, V2, t2p)
                        qn += 1
                        bnd = (c + 1) * r
                        if S > bnd or bnd > F:
                            qf += 1
                            print("FAIL pQ", p, k, q, V1, V2, t2p, S, bnd, F)
                        qworst = max(qworst, Fr(S, bnd))
    print(f"p|Q case: {qn} instances, failures {qf}, largest S/((c+1) r_p) = {float(qworst):.4f}")


main()
