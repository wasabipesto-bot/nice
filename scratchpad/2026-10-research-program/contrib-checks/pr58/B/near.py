# Referee B, PR 58: digits NEAR the list but outside it (c y^3 = t mod m, row-wise Z, c <= CMAX, |t| <= TMAX), for a
# targeted completeness test at exponents in the claim's range.
import sys; sys.path.insert(0, '.')
from gen import member, cuberoot_odd
i = int(sys.argv[1]); CMAX = int(sys.argv[2]); TMAX = int(sys.argv[3])
m = 3 << i; out = set()
for row in (1, 2, 3):
    for c0 in range(1, CMAX + 1):
        c = c0 * (9 if row == 3 else 1)
        f = c & -c; P = (1 << i) // f; co = c // f
        for t in range(-TMAX * (3 if row == 3 else 1), TMAX * (3 if row == 3 else 1) + 1):
            if t % f or (t // f) % 2 == 0: continue
            y = cuberoot_odd((t // f) * pow(co, -1, P) % P, P)
            while row * y < m:
                if y % 2 and (c * y ** 3 - t) % m == 0 and (row == 3 or y % 3):
                    x = row * y
                    if not member(x, m, six=(i in (23, 24))): out.add(x)
                y += P
for x in sorted(out): print(x)
