#!/usr/bin/env python3
"""XII-16 test T8: Lemma 8 and the wall sets used in Theorem B' (i)-(iv), by brute force from the definitions.
For random small m, class-type data (g | m, Q, u, sign, A) and every divisor D of m: the set of walls
   type I: even s with N | E(s);   type H (QD odd): odd s with 2N | E(s),   E(s) = tau (s - 1) + 2 g A, tau = +-g u,
is enumerated over one full period (s in [0, 2N)) and compared with the description of Lemma 8:
   (I) non-empty iff gcd(2u, N0) | 2A - eps u, and then one class of c = s/2 modulo N0/gcd(2u, N0);
   (H) non-empty iff gcd(u, N0) | A, and then one class of e = (s-1)/2 modulo N0/gcd(u, N0);
and with the consequences (a), (b), (c) (the moduli used in Theorem B' (i)-(iv)).
usage: t8_lemma8.py NCASES SEED"""
import sys, random, math
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import divisors

ncases, seed = int(sys.argv[1]), int(sys.argv[2])
random.seed(seed)
bad = 0
cnt = {'I': 0, 'H': 0, 'a': 0, 'a+H': 0, 'b': 0, 'c odd A': 0, 'c even A': 0, 'empty I': 0, 'empty H': 0}
done = 0
while done < ncases:
    g = random.choice([1, 2, 3, 4, 5, 6, 7, 8, 9, 12])
    m = g * random.randrange(2, 700)
    Q = random.choice([1, 1, 2, 3, 4])
    u = random.choice([1, 2, 3, 4, 5, 6, 7, 8, 10, 12, 14, 18])
    eps = random.choice([1, -1])
    A = random.randrange(-50, 50)
    tau = eps * g * u
    z = g * A
    for D in divisors(m):
        N = m // D
        N0 = N // math.gcd(N, g)
        E = lambda s: tau * (s - 1) + 2 * z
        WI = [s for s in range(0, 2 * N, 2) if E(s) % N == 0]
        WH = [s for s in range(1, 2 * N, 2) if E(s) % (2 * N) == 0] if (Q * D) % 2 else []
        # (I)
        gI = math.gcd(2 * u, N0)
        exI = (2 * A - eps * u) % gI == 0
        if exI != bool(WI):
            bad += 1
        if WI:
            cnt['I'] += 1
            step = N0 // gI
            cs = sorted(s // 2 for s in WI)
            if len(cs) != N // step or any((c - cs[0]) % step for c in cs):
                bad += 1
        else:
            cnt['empty I'] += 1
        # (H)
        if (Q * D) % 2:
            gH = math.gcd(u, N0)
            exH = A % gH == 0
            if exH != bool(WH):
                bad += 1
            if WH:
                cnt['H'] += 1
                step = N0 // gH
                es = sorted((s - 1) // 2 for s in WH)
                if len(es) != N // step or any((e - es[0]) % step for e in es):
                    bad += 1
            else:
                cnt['empty H'] += 1
        # (a)
        if math.gcd(N0, 2 * u) == 1:
            cnt['a'] += 1
            if len(WI) != N // N0:
                bad += 1
            if (Q * D) % 2:
                cnt['a+H'] += 1
                allw = sorted(WI + WH)
                Y = lambda s: eps * u * (s - 1) + 2 * A
                if allw != [s for s in range(2 * N) if Y(s) % N0 == 0]:
                    bad += 1
        # (b)
        if (Q * D) % 2 and math.gcd(N0, u) == 1:
            cnt['b'] += 1
            if len(WH) != N // N0 or any((s - WH[0]) % (2 * N0) for s in WH):
                bad += 1
        # (c)
        if u % 4 == 2 and N0 % 4 == 0 and math.gcd(N0, u) == 2:
            if A % 2:
                cnt['c odd A'] += 1
                if not WI or any((s // 2 - WI[0] // 2) % (N0 // 4) for s in WI) or len(WI) != N // (N0 // 4):
                    bad += 1
                if WH:
                    bad += 1
            elif (Q * D) % 2:
                cnt['c even A'] += 1
                if not WH or any((s - WH[0]) % N0 for s in WH) or len(WH) != 2 * N // N0:
                    bad += 1
                if WI:
                    bad += 1
    done += 1
print("T8 cases:", done, cnt, "failures:", bad)
