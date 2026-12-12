"""Direct test of the CONCLUSION of the covering steps (Lemma Omega step 5, Lemma R6 step 3 incl. the circular case),
by brute force, for actual core primes: given the two segments' slopes V1, V2 (mod M, from the real digits),
arbitrary shifts C1, C2 and an arbitrary arc A of the minimal length the proof allows (Omega: 0.2 - 8/M,
R6: 0.28 - 8/M) for Z2/M, there are integers j, k in I = (0.002M, 0.29M) with
   z := V1 j + C1 = V2 k + C2 (mod M),  z/M in A,  z in [2, M-3].
Also Lemma R6 step 2 (class 0): for every slope V, shift C, some j in I has (V j + C mod M)/M in (0.005, 0.040),
and some in (0.253, 0.289).
Random (C1, C2, arc start) samples, plus adversarial arc starts next to 0 (the Z-wrap).
Usage: covtest.py nprimes samples [Pmin]"""
import sys, random, time
sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from cert2_lib import sieve, family_core

NP, NS = int(sys.argv[1]), int(sys.argv[2])
Pmin = int(sys.argv[3]) if len(sys.argv) > 3 else 12500
random.seed(Pmin * 31 + NS)
t0 = time.time()
S = sieve(Pmin + 400000)
primes = [P for P in range(Pmin, Pmin + 400000) if S[P] and P % 3 == 1][:NP]


def slopes(a, c, M):
    return {"bot": (c * c // 4) % M, "nbot": ((2 * a * c - c * c) // 4) % M,
            "ntop": ((2 * a * c - a * a) // 4) % M, "top": (a * a // 4) % M}


tests = fails = cls_tests = cls_fails = 0
for P in primes:
    M = 2 * P; m = 4 * M
    jlo = (2 * M) // 1000 + 1; jhi = (290 * M - 1) // 1000
    J = range(jlo, jhi + 1)
    fam = family_core(P)
    podd = [x for x, t, p, r in fam if p % 2 == 1]
    om = [x for x in podd if x != m - 2]
    cases = []  # (V1, V2, arc length)
    for a, c in ((om[0], om[1]), (om[1], om[0])):
        s = slopes(a, c, M)
        for p1, p2 in (("bot", "top"), ("bot", "ntop"), ("top", "ntop"), ("bot", "nbot")):
            cases.append((s[p1], s[p2], 0.2 - 8 / M, "Om"))
    for x in om:
        for a, c, nonres in ((m - 2, x, ("bot", "nbot", "ntop")), (x, m - 2, ("nbot", "ntop", "top"))):
            s = slopes(a, c, M)
            for i in range(3):
                for j in range(i + 1, 3):
                    cases.append((s[nonres[i]], s[nonres[j]], 0.28 - 8 / M, "R6"))
            for q in nonres:
                V = s[q]
                for _ in range(max(1, NS // 10)):
                    C = random.randrange(M)
                    zs = [(V * j + C) % M for j in J]
                    cls_tests += 1
                    if not any(0.005 * M < z < 0.040 * M for z in zs) or not any(0.253 * M < z < 0.289 * M for z in zs):
                        cls_fails += 1; print("CLASS0-FAIL", P, V, C)
    for V1, V2, alen, tag in cases:
        iv2 = pow(V2, -1, M)
        for sidx in range(NS):
            C1 = random.randrange(M); C2 = random.randrange(M)
            if sidx < 4:   # adversarial: arc touching the wrap point from either side
                st = [0.0, 1 - alen, -alen / 2, 1 - alen - 3 / M][sidx] % 1.0
            else:
                st = random.random()
            ok = False
            for j in J:
                z = (V1 * j + C1) % M
                if not (2 <= z <= M - 3):
                    continue
                if (z / M - st) % 1.0 >= alen:
                    continue
                k = iv2 * (z - C2) % M
                if jlo <= k <= jhi:
                    ok = True; break
            tests += 1
            if not ok:
                fails += 1; print("COV-FAIL", tag, P, V1, V2, C1, C2, st, alen)
print("covtest: primes %s..%s (%d), covering tests %d, failures %d; class-0 tests %d, failures %d; %.1fs"
      % (primes[0], primes[-1], len(primes), tests, fails, cls_tests, cls_fails, time.time() - t0))
