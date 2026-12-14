# exploratory: the five digit formulas (windows 12 / 8, uniform row rule) and the phase congruences on real digits
import sys
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/F6A')
from f6a_lib import *
ks = [int(x) for x in sys.argv[1:]] or [14, 15, 18]
for k in ks:
    P = Par(k); p, m, s, b = P.p, P.m, P.s, P.b
    n = P.root()
    d2 = digits(n * n, k); d3 = digits(n ** 3, k)
    print(k, "m", m, "s", s, "V", P.V, "len", len(d2), len(d3), len(d2) + len(d3) == b, "o", P.o, "rho", P.rho1, P.rho2)
    rowsC = [r for r in range(m) if r + 12 < m and (r + P.rho1) % m + 12 < m and (r + P.rho2) % m + 12 < m]
    rowsS = [r for r in range(m) if r + 8 < m and (r + P.rho1) % m + 8 < m]
    st = m + 2 * P.D
    y10 = 2 * P.z + (s - 1) * st + m - 1
    bad = [0] * 5; tot = [0] * 5; badph = [0] * 5
    for i in range(s):
        for r in rowsC:
            c2r = choose2(r)
            # T0
            Y = (P.a - 2 * i + r * P.v0 + c2r) % p; l = 1 + p * (P.v0 + r)
            car = 1 if p ** 3 <= p * p * Y + (p + 1) * l else 0
            dg = d3[(3 * s - i) * m - 1 - r]
            tot[0] += 1; bad[0] += (dg != Y + car)
            Phi = 3 * P.a - 6 * i + (r // 4) * P.e0 + 3 * (r % 4) * P.v0 + 3 * c2r + 3 * car
            badph[0] += ((3 * dg - Phi) % p != 0)
            # T1
            Y = (P.d + i - r * (P.v0 + P.v2) - 2 * c2r) % p; l = p * p - 2 - p * (P.v0 + P.v2 + 2 * r)
            car = 1 if p ** 3 <= p * p * Y + (p + 1) * l else 0
            dg = d3[(2 * s - i) * m - 1 - r]
            tot[1] += 1; bad[1] += (dg != Y + car)
            Phi = p - 3 * P.a - 3 * P.c + P.V ** 2 - 9 * s - 3 + 3 * i - (r // 2) * P.e1 - 3 * (r % 2) * (P.v0 + P.v2) - 6 * c2r + 3 * car
            badph[1] += ((3 * dg - Phi) % p != 0)
            # T2
            Y = (P.c + i + r * P.v2 + c2r) % p; l = 1 + p * (P.v2 + r)
            car = 1 if p ** 3 <= p * p * Y + (p + 1) * l else 0
            dg = d3[(s - i) * m - 1 - r]
            tot[2] += 1; bad[2] += (dg != Y + car)
            Phi = 3 * P.c + 3 * i + (r // 4) * P.e2 + 3 * (r % 4) * P.v2 + 3 * c2r + 3 * car
            badph[2] += ((3 * dg - Phi) % p != 0)
        for r in rowsS:
            Y = (2 * P.h + i * st + r) % p
            car = 1 if p * p <= p * Y + (p + 1) else 0
            dg = d2[(2 * s - i) * m - 1 - r]
            tot[3] += 1; bad[3] += (dg != Y + car)
            Phi = 2 * P.v0 + i * m + 3 * r + 3 * car
            badph[3] += ((3 * dg - Phi) % p != 0)
            Y = (y10 - i * st - r) % p
            car = 1 if p * p <= p * Y + (p + 1) * (p - 1) else 0
            dg = d2[(s - i) * m - 1 - r]
            tot[4] += 1; bad[4] += (dg != Y + car)
            Phi = P.E - 2 * P.v2 - i * m - 3 - 3 * r + 3 * car
            badph[4] += ((3 * dg - Phi) % p != 0)
    print("   positions", tot, "digit mismatches", bad, "phase mismatches", badph)
