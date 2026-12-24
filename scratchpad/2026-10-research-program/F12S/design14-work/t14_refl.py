#!/usr/bin/env python3
"""Round 14 design, sanity tests of the layer R (F12S/sketch/round14: R14R1Int, R14R2Three, R14R3Two) on exact
instances, with exact integers.  m = 3*2^i, b = m + 1.  The digit of the phase
F(k) = X C(k,2) + c1 k + eta X k/m + c0 (c0 = c0n/m^2) is floor(b {F(k)/m}).

  R2 three_centres14  d in {1, 8}, D = 12, 3, M = m/(dD), P = M/4.  Instances q Z = m H + t (q even, H odd,
                      t = 2 mod 4, 3 not dividing Z; Z odd or even: the statement does not assume its parity)
                      with the frozen conditions 12 b d D |t| < m^2 and 3P + 2qD + 6 <= E, at i = 23, 24, 30,
                      57: the extremes of the text (q = 2, |t| = 2; q = 4*d*384 - 2, |t| = 6298) AND the
                      extremes of the frozen conditions themselves (the largest q and |t| they allow).
                      Claim tested: at EVERY centre z (t(2z-1) + 2H = 0 mod M; one class mod P) one of the three
                      pairs z + jP -+ qD, j = 0, 1, 2, has equal digits.  Control: the same pairs at z + 1.
  R3 two_centres14    d = 3, D = 2, M = m/6, P = m/24.  Instances q Z = m H + t, Z odd, with
                      2P + 4q + 6 <= E (no size condition is frozen).  Claim tested: at every centre z the pair
                      z -+ 2q or the pair z + P -+ 2q has equal digits, OR 2Z = m H' + t' with H' odd,
                      t' = 2 mod 4, m |t'| < 192 b |t|.  Both branches occur.
  R1 refl_int41       d in {1, 8, 3}, D = 12, 3, 2, any c1 = d W, eta = -+1: tested at the smallest exponents
                      at which its conditions can hold at all (i = 7 .. 16) and at i = 23 .. 27 with the
                      parameters of the use in N2 (d = 3, D = 2, q = 2, c1 = 0, eta = 1, |t'| up to the frozen
                      size condition 71 d |t| q D^2 <= 10 m; at i = 25 this covers |t'| < 444000) and random
                      ones.  Claim tested: at every centre a repeat at z -+ qD or z -+ 2qD.

The statements quantify over every real c0: tested with c0 = X/m^2 (the end phase), 0 and random c0n.
This is a test of statements of the Lean package conj12s, which is a Lean check of the assembly of a written
proof from named hypotheses and NOT a Lean proof of conjecture 12.
"""
import random
import sys
from math import gcd

random.seed(141)
res = []
DI = {1: 12, 8: 3, 3: 2}


def report(name, ok, detail=""):
    res.append(ok)
    print(("PASS " if ok else "FAIL ") + name + ("   " + detail if detail else ""))
    sys.stdout.flush()


def E41(m):
    return (84 * m + 999) // 1000


def digit(m, N):            # N = F(k) * m^2 (an integer); digit = floor(b * frac(F/m))
    return ((m + 1) * (N % m ** 3)) // m ** 3


def Fm2(m, X, c1, eta, c0n, k):
    return X * (k * (k - 1) // 2) * m * m + c1 * k * m * m + eta * X * k * m + c0n


def find_H(m, q, t, need3=None, odd=None, tries=400):
    """an odd H with q | m H + t (and the conditions asked of Z).  q even and t = 2 mod 4 force q = 2 mod 4
    (m is divisible by 4), so q = 2 q1 with q1 odd and (m/2) H = -(t/2) mod q1 is solved directly"""
    if q % 4 != 2:
        return None
    q1 = q // 2
    g = gcd(q1, m // 2)
    if (t // 2) % g:
        return None
    a, bb, n = (m // 2) // g, (-(t // 2)) // g, q1 // g
    H0 = (bb * pow(a, -1, n)) % n if n > 1 else 0
    for _ in range(tries):
        H = H0 + n * random.randrange(-10 ** 6, 10 ** 6)
        if H % 2 == 0 or (m * H + t) % q:
            continue
        Z = (m * H + t) // q
        if need3 is False and Z % 3 == 0:
            continue
        if odd and Z % 2 == 0:
            continue
        return H, Z
    return None


def centre(M, t, e):
    """z0 with t(2z - 1) + 2e = 0 mod M (M a power of two >= 4, t = 2 mod 4, e odd); the centres are z0 + (M/4) Z"""
    half = M // 2
    w = (-e * pow(t // 2, -1, half)) % half if half > 1 else 1      # 2z - 1 mod M/2
    if w % 2 == 0:
        w += half
    z0 = (w + 1) // 2
    assert (t * (2 * z0 - 1) + 2 * e) % M == 0, (M, t, e, z0)
    return z0


def c0s(m, X):
    return [X, 0, random.randrange(m ** 3), random.randrange(m ** 3)]


def tvals(lim, extra=()):
    out = set()
    for a in (2, -2, 6, -6, 10) + tuple(extra):
        if abs(a) <= lim and a % 4 == 2:
            out.add(a)
    top = lim - (lim - 2) % 4
    for a in (top, -top + (4 if (-top) % 4 != 2 else 0)):
        if abs(a) <= lim and a % 4 == 2:
            out.add(a)
    for _ in range(4):
        a = 4 * random.randrange(-(lim // 4), lim // 4 + 1) + 2
        if abs(a) <= lim:
            out.add(a)
    return sorted(out)


# ---------------------------------------------------------------- R2
def test_R2():
    n = bad = ctl = ctln = 0
    for i in (23, 24, 30, 57):
        m = 3 * 2 ** i
        E = E41(m)
        for d in (1, 8):
            D = DI[d]
            M = m // (d * D)
            P = M // 4
            tmax = (m * m - 1) // (12 * (m + 1) * d * D)                 # the frozen size condition
            qmax = (E - 6 - 3 * P) // (2 * D)
            qmax -= (qmax - 2) % 4
            for q in sorted({2, 6, 10, 4 * d * 384 - 2, qmax, 4 * random.randrange(0, qmax // 4) + 2}):
                for t in tvals(tmax, (6298, -6298)):
                    hz = find_H(m, q, t, need3=False)
                    if hz is None:
                        continue
                    H, Z = hz
                    assert q * Z == m * H + t and Z % 3 != 0
                    assert 12 * (m + 1) * d * D * abs(t) < m * m and 3 * P + 2 * q * D + 6 <= E
                    X = d * Z
                    z0 = centre(M, t, H)
                    for c0n in c0s(m, X):
                        for nz in (0, 1, -2, random.randrange(-50, 50)):
                            z = z0 + nz * P
                            dg = lambda k: digit(m, Fm2(m, X, 0, 1, c0n, k))
                            hit = any(dg(z + j * P - q * D) == dg(z + j * P + q * D) for j in (0, 1, 2))
                            n += 1
                            bad += not hit
                            c = any(dg(z + 1 + j * P - q * D) == dg(z + 1 + j * P + q * D) for j in (0, 1, 2))
                            ctln += 1
                            ctl += c
    report("R2 three_centres14: a repeat at one of three centres", bad == 0,
           "%d instances, %d without a repeat; control (centres shifted by 1): %d of %d repeat" % (n, bad, ctl, ctln))


# ---------------------------------------------------------------- R3
def best_t2(m, Z):
    """the smallest |2Z - m H'| over odd H'"""
    h = (2 * Z) // m
    cands = [h - 2, h - 1, h, h + 1, h + 2]
    return min(abs(2 * Z - m * a) for a in cands if a % 2 == 1)


def test_R3():
    n = bad = br_rep = br_rel = 0
    for i in (23, 24, 25, 40, 57):
        m = 3 * 2 ** i
        E = E41(m)
        M = m // 6
        P = m // 24
        qmax = (E - 6 - 2 * P) // 4
        qmax -= (qmax - 2) % 4
        for q in sorted({2, 6, 10, 4 * 3 * 128 - 2, qmax, 4 * random.randrange(0, qmax // 4) + 2}):
            ts = tvals(20000, (2306, -2306, 2302))
            for t in ts:
                for small in (False, True):
                    if small:
                        # build Z with a small t': 2Z = m H' + t'  and  q Z = m H + t  (q = 2 q1)
                        tp = 4 * random.randrange(-100, 100) + 2
                        Hp = 2 * random.randrange(-10 ** 5, 10 ** 5) + 1
                        if (m * Hp + tp) % 2:
                            continue
                        Z = (m * Hp + tp) // 2
                        if Z % 2 == 0:
                            continue
                        # then q Z = (q/2)(m H' + t'): H = (q/2) H' must be odd, t = (q/2) t'
                        if (q // 2) % 2 == 0:
                            continue
                        H, t2 = (q // 2) * Hp, (q // 2) * tp
                        if t2 % 4 != 2:
                            continue
                        tt = t2
                    else:
                        hz = find_H(m, q, t, odd=True)
                        if hz is None:
                            continue
                        H, Z = hz
                        tt = t
                    assert q * Z == m * H + tt and Z % 2 == 1 and H % 2 == 1 and tt % 4 == 2
                    assert 2 * P + 4 * q + 6 <= E
                    X = 3 * Z
                    z0 = centre(M, tt, H)
                    rel = m * best_t2(m, Z) < 192 * (m + 1) * abs(tt)
                    for c0n in c0s(m, X):
                        for nz in (0, 1, -3, random.randrange(-50, 50)):
                            z = z0 + nz * P
                            dg = lambda k: digit(m, Fm2(m, X, 0, 1, c0n, k))
                            rep = dg(z - 2 * q) == dg(z + 2 * q) or dg(z + P - 2 * q) == dg(z + P + 2 * q)
                            n += 1
                            br_rep += rep
                            br_rel += rel
                            bad += not (rep or rel)
    report("R3 two_centres14: a repeat at one of two centres, or TD (6)", bad == 0,
           "%d instances, %d fail; repeat in %d, relation (6) with m|t'| < 192 b |t| in %d" % (n, bad, br_rep, br_rel))


# ---------------------------------------------------------------- R1
def test_R1():
    n = bad = 0
    used = set()
    for i in list(range(7, 17)) + [23, 24, 25, 26, 27]:
        m = 3 * 2 ** i
        E = E41(m)
        for d in (1, 8, 3):
            D = DI[d]
            M = m // (d * D)
            if M < 4 or m != 4 * d * D * (M // 4):
                continue
            qroom = (E - 6 - m // (4 * d * D)) // (4 * D)
            if qroom < 2:
                continue
            qroom -= (qroom - 2) % 4
            for q in sorted({2, 6, qroom, 4 * random.randrange(0, qroom // 4 + 1) + 2}):
                if q > qroom:
                    continue
                tsize = (10 * m) // (71 * d * q * D * D)                  # the frozen size condition
                if tsize < 2:
                    continue
                for t in tvals(tsize, (443998, -443998)):
                    for eta in (1, -1):
                        for W in (0, 1, -3):
                            hz = find_H(m, q, t)
                            if hz is None:
                                continue
                            H, Z = hz
                            assert 71 * d * abs(t) * q * D * D <= 10 * m
                            assert m // (4 * d * D) + 4 * q * D + 6 <= E
                            X = d * Z
                            z0 = centre(M, t, eta * H + q * W)
                            for c0n in c0s(m, X)[:3]:
                                for nz in (0, 1, -2):
                                    z = z0 + nz * (M // 4)
                                    dg = lambda k: digit(m, Fm2(m, X, d * W, eta, c0n, k))
                                    rep = (dg(z - q * D) == dg(z + q * D) or dg(z - 2 * q * D) == dg(z + 2 * q * D))
                                    n += 1
                                    bad += not rep
                                    used.add((i, d))
    report("R1 refl_int41: a repeat at z -+ qD or z -+ 2qD at every centre", bad == 0,
           "%d instances, %d fail; (i, d) reached: %s" % (n, bad, sorted(used)))
    # the use in N2: d = 3, D = 2, q = 2, i >= 25, every size of |t'| up to 443998
    n = bad = 0
    for i in (25, 26, 31, 57):
        m = 3 * 2 ** i
        M = m // 6
        for t in tvals(443998, (443998, -443998, 443994)):
            hz = find_H(m, 2, t)
            if hz is None:
                continue
            H, Z = hz
            assert 71 * 3 * abs(t) * 2 * 4 <= 10 * m and m // 24 + 16 + 6 <= E41(m)
            z0 = centre(M, t, H)
            for c0n in c0s(m, 3 * Z):
                for nz in (0, 5, -7):
                    z = z0 + nz * (M // 4)
                    dg = lambda k: digit(m, Fm2(m, 3 * Z, 0, 1, c0n, k))
                    n += 1
                    bad += not (dg(z - 4) == dg(z + 4) or dg(z - 8) == dg(z + 8))
    report("R1 as used in N2 (d = 3, D = 2, q = 2, |t'| <= 443998, i >= 25)", bad == 0, "%d instances, %d fail" % (n, bad))


test_R2()
test_R3()
test_R1()
print("ALL PASS" if all(res) else "FAILED %d" % res.count(False))
