#!/usr/bin/env python3
"""Round 5 probe (run on eventeo): the first repeated digit at the low end of a digit x in base m + 1:
which two positions collide (square digit index / cube digit index, numbered from 0) and the common value."""
import sys
def low(m, x, cap):
    b = m + 1
    inv2 = pow(m * m, -1, b); inv3 = pow(m ** 3, -1, b)
    ry, rz = x * x, -(x ** 3)
    where = {}
    for v in range(cap):
        dy = (ry * inv2) % b; ry = (ry - dy * m * m) // b
        dz = (rz * inv3) % b; rz = (rz - dz * m ** 3) // b
        if dy in where: return v, ('square', v), where[dy], dy
        where[dy] = ('square', v)
        if dz in where: return v, ('cube', v), where[dz], dz
        where[dz] = ('cube', v)
    return None
i, j = int(sys.argv[1]), int(sys.argv[2])
m = 2 ** i * 3 ** j
s = m // 6
for name, x in (('m-3', m - 3), ('m/3+3', 2 * s + 3), ('m/3-3', 2 * s - 3), ('2m/3+3', 4 * s + 3), ('2m/3-3', 4 * s - 3),
                ('m/6+3', s + 3), ('m/6-3', s - 3), ('m/2+3', 3 * s + 3), ('m/2-3', 3 * s - 3), ('5m/6+3', 5 * s + 3),
                ('5m/6-3', 5 * s - 3)):
    r = low(m, x, (m + 5) // 5)
    print('i=%d j=%d m=%d N=m/27=%d x=%s: first repeat at length %s: %s meets %s, value %s (value mod 27 = %s)' %
          (i, j, m, m // 27, name, r[0], r[1], r[2], r[3], r[3] % 27))
