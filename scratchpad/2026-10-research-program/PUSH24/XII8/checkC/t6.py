import math
PI = math.pi
for G, lo, Mend in ((8, 70000, 6100000), (4, 205000, 1300000)):
    th = 0.07; worst = 1
    for M in range(lo, Mend):
        m = G*M; b = m+1; L = -(-b//5)
        E = 8*math.sqrt(m/G)*(m+1)/((th*m-4)*(L-th*m-4))+3*PI**2/(4*b**3)
        worst = min(worst, 0.5-E)
    print("G=%d: least 1/2-(E+eps) over M in [%d,%d) = %.6f" % (G, lo, Mend, worst))
