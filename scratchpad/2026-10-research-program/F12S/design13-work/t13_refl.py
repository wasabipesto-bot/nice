"""Round 13 design, sanity tests of the layer R (`F12S/sketch/round13/R13Layer.lean`) on exact instances, with
exact integers: the digit of the phase F(k) = X C(k,2) + c1 k + eta X k/m + c0 (c0 = c0n/m^2) is
floor(b {F(k)/m}), b = m + 1.

  R2 three_centres   d in {1, 8}, D = 9, M = m/(9d), P = M/4.  Instances q Z = m H + t (q even, H odd,
                     t = 2 mod 4, 3 not dividing Z) with the frozen conditions 324 b d |t| < m^2 and
                     3P + 18q + 6 <= E, at i = 21, 22, 23, 40, 57: the extremes of NB (q = 2, |t| = 2;
                     q = 1534 d' , |t| = 5998) AND the extremes of the frozen conditions themselves (the largest
                     q and |t| they allow).  Claim tested: at EVERY centre z (t(2z-1) + 2H = 0 mod M; one class
                     mod P) one of the three pairs z + jP -+ 9q, j = 0, 1, 2, has equal digits.
                     Control: the same pairs at z + 1.
  R3 two_centres     d = 9, D = 1, M = m/9, P = M/4, J = 2P.  Instances q Z = m H + t with 3P + 2q + 6 <= E (no
                     size condition is frozen).  Claim tested: at every centre z, the pair z -+ q or the pair
                     z + J -+ q has equal digits, OR 2Z = m H' + t' with H' odd, t' = 2 mod 4,
                     m |t'| < 72 b |t|.  Both branches occur (instances built with a small t' and without).
  R1 refl_int13      round 12's statement with 5 <= i: tested at i = 7 .. 13 (the smallest exponents at which
                     its conditions can hold at all; round 12 tested i = 14 .. 20) and at i = 21 .. 27, with the
                     parameters of the use in N2 (d = 9, D = 2, q = 2, c1 = 0, eta = 1, |t'| up to the frozen
                     size condition 71 d |t| q D^2 <= 10 m; at i = 27 this covers |t'| < 1261000) and random
                     ones.  Claim tested: at every centre a repeat at z -+ qD or z -+ 2qD.
"""
import random, sys
random.seed(133)
res = []


def report(name, ok, detail=""):
    res.append(ok)
    print(("PASS " if ok else "FAIL ") + name + ("   " + detail if detail else ""))
    sys.stdout.flush()


def E39(m):
    return (111 * m + 1249) // 1250


def digit(m, N):            # N = F(k) * m^2 (an integer); digit = floor(b * frac(F/m))
    return ((m + 1) * (N % m ** 3)) // m ** 3


def Fm2(m, X, c1, eta, c0n, k):
    return X * (k * (k - 1) // 2) * m * m + c1 * k * m * m + eta * X * k * m + c0n


def find_H(m, q, t, need3=None, tries=4000):
    """an odd H with q | m H + t (and 3 not dividing / dividing Z when asked)"""
    for _ in range(tries):
        H = 2 * random.randrange(-10 ** 6, 10 ** 6) + 1
        if (m * H + t) % q:
            continue
        Z = (m * H + t) // q
        if need3 is False and Z % 3 == 0:
            continue
        return H, Z
    return None


def centre(M, t, H):
    """z0 with t(2z - 1) + 2H = 0 mod M (M a power of two, t = 2 mod 4, H odd); the centres are z0 + (M/4) Z"""
    P = M // 4
    t1 = t // 2
    assert t % 4 == 2 and H % 2 and (t1 - H) % 2 == 0
    z0 = (pow(t1, -1, P) * ((t1 - H) // 2)) % P
    assert (t * (2 * z0 - 1) + 2 * H) % M == 0
    return z0


# --- R2 ----------------------------------------------------------------------------------------------------
tot = bad = ctrl = inst = 0
for i in (21, 22, 23, 40, 57):
    m = 9 * 2 ** i
    b = m + 1
    E = E39(m)
    for d in (1, 8):
        M = m // (9 * d)
        P = M // 4
        qmax = (E - 6 - 3 * P) // 18
        qmax -= (qmax - 2) % 4                      # largest q = 2 mod 4 allowed by the room condition
        tmax = (m * m - 1) // (324 * b * d)
        tmax -= (tmax - 2) % 4                      # largest t = 2 mod 4 allowed by the size condition
        qs = [2, 6, 10, 1534 if d == 1 else 12286, qmax]
        ts = [2, -2, 6, -10, 5998, -5998, tmax, -tmax]
        for q in qs:
            for t in ts:
                if not (324 * b * d * abs(t) < m * m and 3 * (m // (36 * d)) + 18 * q + 6 <= E):
                    continue
                got = find_H(m, q, t, need3=False)
                if got is None:
                    continue
                H, Z = got
                X = d * Z
                inst += 1
                z0 = centre(M, t, H)
                for _ in range(6):
                    z = z0 + P * random.randrange(-5, 6)
                    c0n = random.choice([random.randrange(0, m ** 3), X % m ** 3, 0])
                    dg = lambda k: digit(m, Fm2(m, X, 0, 1, c0n, k))
                    tot += 1
                    if not any(dg(z + j * P - 9 * q) == dg(z + j * P + 9 * q) for j in (0, 1, 2)):
                        bad += 1
                    ctrl += any(dg(z + 1 + j * P - 9 * q) == dg(z + 1 + j * P + 9 * q) for j in (0, 1, 2))
report("R2 three_centres: %d instances (i = 21, 22, 23, 40, 57; q up to the room limit, |t| up to the size limit), "
       "%d centres" % (inst, tot), bad == 0 and inst > 100,
       "centres without a repeat: %d | control at z + 1: repeats at %d of %d" % (bad, ctrl, tot))

# --- R3 ----------------------------------------------------------------------------------------------------
tot = bad = coll = concl = inst = 0
for i in (21, 22, 26, 27, 40, 57):
    m = 9 * 2 ** i
    b = m + 1
    E = E39(m)
    M = m // 9
    P = M // 4
    J = 2 * P
    qmax = (E - 6 - 3 * (m // 36)) // 2
    qmax -= (qmax - 2) % 4
    cases = []
    for q in (2, 6, 10, 36862, qmax):
        for t in (2, -2, 6, -10, 17498, -17498, 2 * (m // 400) + 2):
            if 3 * (m // 36) + 2 * q + 6 > E or t % 4 != 2:
                continue
            got = find_H(m, q, t)
            if got:
                cases.append((q, t) + got)
    # instances with a small t' built in: 2 Z = m H' + t', then q = 6 gives 6 Z = 3 m H' + 3 t'
    for tp in (2, -6, 1260998, -1260998, 10):
        Hp = 2 * random.randrange(-10 ** 5, 10 ** 5) + 1
        if (m * Hp + tp) % 2 == 0:
            Z = (m * Hp + tp) // 2
            for mult in (1, 3, 5):
                cases.append((2 * mult, mult * tp, mult * Hp, Z))
    for (q, t, H, Z) in cases:
        if 3 * (m // 36) + 2 * q + 6 > E or t % 4 != 2 or H % 2 == 0 or Z % 2 == 0 or q * Z != m * H + t:
            continue
        X = 9 * Z
        inst += 1
        # the conclusion: some t' = 2Z mod m with H' odd, t' = 2 mod 4, m |t'| < 72 b |t|
        r = (2 * Z) % m
        ok_c = False
        for n in range(-3, 4):
            tp = r + n * m
            Hp = (2 * Z - tp) // m
            if Hp % 2 and tp % 4 == 2 and m * abs(tp) < 72 * b * abs(t):
                ok_c = True
        z0 = centre(M, t, H)
        for _ in range(6):
            z = z0 + P * random.randrange(-5, 6)
            c0n = random.choice([random.randrange(0, m ** 3), X % m ** 3, 0])
            dg = lambda k: digit(m, Fm2(m, X, 0, 1, c0n, k))
            c = dg(z - q) == dg(z + q) or dg(z + J - q) == dg(z + J + q)
            tot += 1
            coll += c
            concl += ok_c
            if not (c or ok_c):
                bad += 1
report("R3 two_centres: %d instances (i = 21, 22, 26, 27, 40, 57; q up to the room limit), %d centres"
       % (inst, tot), bad == 0 and inst > 60,
       "neither a repeat nor NB (6): %d | a repeat at %d centres, NB (6) true at %d" % (bad, coll, concl))

# --- R1 ----------------------------------------------------------------------------------------------------
tot = bad = ctrl = inst = 0
by_i = {}
for i in list(range(7, 14)) + list(range(21, 28)):
    m = 9 * 2 ** i
    E = E39(m)
    cases = []
    # the use in N2: d = 9, D = 2, q = 2, c1 = 0, eta = 1
    tlim = (10 * m) // (71 * 9 * 2 * 4)
    tlim -= (tlim - 2) % 4
    for t in (2, -2, 6, tlim, -tlim, 1260998 if 1260998 <= tlim else 2, -1260998 if 1260998 <= tlim else -2):
        if abs(t) >= 2:
            cases.append((9, 2, t, 0, 1))
    for _ in range(30):
        d = random.choice([1, 8, 9])
        q = random.choice([2, 6, 10, 14, 22, 34])
        t = random.choice([2, 6, 10, 14, 18, 26, 50, 70, 1002]) * random.choice([1, -1])
        cases.append((d, q, t, d * random.randrange(-10 ** 6, 10 ** 6), random.choice([1, -1])))
    for (d, q, t, c1, eta) in cases:
        D = 2 if d == 9 else 9
        if 71 * d * abs(t) * q * D * D > 10 * m or m // (4 * d * D) + 4 * q * D + 6 > E:
            continue
        if m % (4 * d * D):
            continue
        got = find_H(m, q, t)
        if got is None:
            continue
        H, Z = got
        X = d * Z
        W = c1 // d
        M = m // (d * D)
        P4 = M // 4
        # centres: t(2z - 1) + 2(eta H + q W) = 0 mod M
        Hh = eta * H + q * W
        t1 = t // 2
        if (t1 - Hh) % 2:
            continue
        z0 = (pow(t1, -1, P4) * ((t1 - Hh) // 2)) % P4 if P4 > 1 else 0
        assert (t * (2 * z0 - 1) + 2 * Hh) % M == 0
        inst += 1
        by_i[i] = by_i.get(i, 0) + 1
        for _ in range(4):
            z = z0 + P4 * random.randrange(-5, 6)
            c0n = random.randrange(0, m ** 3)
            dg = lambda k: digit(m, Fm2(m, X, c1, eta, c0n, k))
            tot += 1
            if not any(dg(z + j * q * D) == dg(z - j * q * D) for j in (1, 2)):
                bad += 1
            ctrl += any(dg(z + 1 + j * q * D) == dg(z + 1 - j * q * D) for j in (1, 2))
report("R1 refl_int13: %d instances at i = 7..13 and 21..27 (per exponent: %s), %d centres"
       % (inst, " ".join("%d:%d" % kv for kv in sorted(by_i.items())), tot), bad == 0 and inst > 60,
       "centres without a repeat: %d | control at z + 1: repeats at %d of %d" % (bad, ctrl, tot))

print("ALL PASS" if all(res) else "SOME FAIL")
