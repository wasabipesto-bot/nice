# Reading C: own exact test of Lemma 3 (identity) and Proposition 4 (two-pair criterion) on real cube digits.
import sys, math
from fractions import Fraction as Fr
def run(mlo, mhi, step):
    nI = nH = nfail = nid = 0
    pairs = [(2,4),(2,6),(4,8),(2,10),(6,10),(1,3),(1,5),(3,7),(1,7),(3,9)]
    for m in range(mlo, mhi, step):
        b = m + 1; m3 = m**3
        divs = [d for d in range(1, m+1) if m % d == 0]
        def Z(X, k): return (b*((X*(k*(k-1)//2)*m*m + X*k*m + X) % m3)) // m3
        def phi(X, k): return Fr((X*(k*(k-1)//2)*m*m + X*k*m + X) % m3, m3)
        for x in range(1, m, 3):
            X = x**3
            for q in (1, 2, 3):
                tau = (q*X) % m
                if tau > m//2: tau -= m
                if tau == 0: continue
                zeta = (q*X - tau)//m
                for D in divs:
                    N = m//D
                    for s in range(-2*m, 2*m):
                        E = tau*(s-1) + 2*zeta
                        typ = 'I' if (s % 2 == 0 and E % N == 0) else ('H' if (s % 2 == 1 and (q*D) % 2 == 1 and E % (2*N) == 0) else None)
                        if typ is None: continue
                        t = E // N
                        eps = Fr(abs(tau)*b, m*N)
                        for (j1, j2) in pairs:
                            if (typ == 'I') != (j1 % 2 == 0): continue
                            n, p = (j2-j1)//2, (j1+j2)//2
                            k1, k2 = (s - j1*q*D)//2, (s - j2*q*D)//2
                            w = s - 1 - p*q*D
                            Hh = b*n*(zeta*D*w + t) - n*p*tau*q*D*D
                            Om = Fr(n*p*tau*q*D, 2*N)
                            # Lemma 3 identity
                            lhs = b*phi(X, k1) - b*phi(X, k2)
                            rhs = Fr(Hh, 2) - Om + n*(1 if tau > 0 else -1)*eps
                            if (lhs - rhs).denominator != 1: print("LEMMA3 FAIL", m, x, q, D, s, j1, j2); nfail += 1
                            nid += 1
                            if j2*eps >= 1: continue
                            v = Om - Fr(Hh, 2); dist = abs(v - round(v))
                            if dist >= p*eps:
                                if typ == 'I': nI += 1
                                else: nH += 1
                                c1 = Z(X, k1) == Z(X, (s + j1*q*D)//2)
                                c2 = Z(X, k2) == Z(X, (s + j2*q*D)//2)
                                if not (c1 or c2):
                                    nfail += 1; print("PROP4 FAIL", m, x, q, tau, D, s, j1, j2)
    print(f"m in [{mlo},{mhi}) step {step}: Lemma 3 identities {nid}, Prop 4 applicable walls: type I {nI}, type H {nH}, failures {nfail}")
run(int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]))
