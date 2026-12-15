"""E-only scan above each threshold: least margin 1/2 - (E + eps) over ALL M (prime or not) up to M_end."""
import math
PI = math.pi
for G, thr, Mend, maxB in ((3, 343543, 1100000, 0.000520), (8, 48313, 6100000, 0.000140), (9, 38183, 800000, 0.000168), (4, 193247, 1300000, 0.000732)):
    th = 0.07; worst = 1; wat = None
    for M in range(thr+1, Mend):
        m = G*M; b = m+1; L = -(-b//5)
        E = 8*math.sqrt(m/G)*(m+1)/((th*m-4)*(L-th*m-4))+3*PI**2/(4*b**3)
        mg = 0.5-E
        if mg < worst: worst = mg; wat = M
    print("G=%d: least 1/2-(E+eps) over M in (%d,%d) = %.7f at M=%d; claimed max B %.6f -> %s" % (G, thr, Mend, worst, wat, maxB, "OK" if worst > maxB else "CHECK PRIMES"))
