# Referee brute force for (I1)-(I3) and Lemma 4(a),(c) of Q-DEGREE-LOWERING.md (own code).
import random, sys
random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
fails = {"I1": 0, "I2a": 0, "I2b": 0, "I3a": 0, "I3b": 0, "L4a": 0, "L4c": 0, "carry": 0}
trials = 0
maxcarry = 0
for b in (2, 3, 4, 5, 7, 10, 13, 16, 31):
    for L in (3, 5, 8, 12):
        for mu in range(1, L):
            for _ in range(60):
                n = random.randrange(b ** (L - 1), b ** L)
                r = random.randrange(0, b ** 3)
                s = random.randrange(0, b ** 2)
                sp = s * b ** mu
                c = lambda m: m ** 3 // b ** mu
                u00, u10, u01, u11 = c(n), c(n + r), c(n + sp), c(n + r + sp)
                trials += 1
                if u11 - u10 - u01 + u00 != 6 * n * r * s + 3 * r * r * s + 3 * r * s * s * b ** mu:
                    fails["I1"] += 1
                M = b ** mu
                if (u01 - u00 - 3 * n * n * s) % M: fails["I2a"] += 1
                if (u11 - u10 - 3 * (n + r) ** 2 * s) % M: fails["I2b"] += 1
                if ((n + sp) ** 3 - n ** 3) % M: fails["I3a"] += 1
                if ((n + r + sp) ** 3 - (n + r) ** 3) % M: fails["I3b"] += 1
                # Lemma 4(a): digits mu..2mu-1 of (m+s b^mu)^3 = digits of (u + alpha s) mod b^mu
                m = n + r
                u = (m ** 3 // M) % M
                al = 3 * m * m % M
                if ((m + sp) ** 3 // M) % M != (u + al * s) % M: fails["L4a"] += 1
                # Lemma 4(c)
                m1, m2 = m % M, m // M
                if (u - (m1 ** 3 // M + 3 * m1 * m1 * m2)) % M: fails["L4c"] += 1
                # carry term of the digit identity: delta_j vs digit j of D, for each window position j
                D = u11 - u10 - u01 + u00
                for j in range(0, 2 * L):
                    dig = lambda X: (X // b ** j) % b
                    delta = (dig(u11) - dig(u10) - dig(u01) + dig(u00))
                    # integer combination of floors, compared with floor(D/b^j)
                    t = (u11 // b ** j - u10 // b ** j - u01 // b ** j + u00 // b ** j) - D // b ** j
                    maxcarry = max(maxcarry, abs(t))
print("trials", trials, "failures", fails, "max |carry| in digit identity", maxcarry)
