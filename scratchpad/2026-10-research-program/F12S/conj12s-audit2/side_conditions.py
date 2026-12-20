# Task 5 spot check: at the smallest admissible m of each placed-row (U composite, prime to 30, m > 16e6), with the
# split D = least prime factor, H = U/D, evaluate every numeric hypothesis of Lumen.ThreeResiduals.placed exactly;
# also the worst-case corner values used in Shapes.lean and the H lower bounds.
from math import isqrt
def lpf(n):
    if n % 2 == 0: return 2
    p = 3
    while p * p <= n:
        if n % p == 0: return p
        p += 2
    return n
def first_composites(G, j_mult, count=3):
    out = []; U = 16000000 // (G) + 1
    while len(out) < count:
        if U % 2 and U % 3 and U % 5 and lpf(U) != U and G * U > 16000000: out.append(U)
        U += 1
    return out
rows = [  # name, G (engine), m = mult*U, q, |h|, c
    ('row3 (G=3)', 3, 3, 1, 6, 25), ('row9 (G=9,q=4)', 9, 9, 4, 3, 13),
    ('row4_j0 (G=4)', 4, 4, 1, 6, 25), ('row4_j1 (G=8)', 8, 8, 1, 3, 13)]
for name, G, mult, q, h, c in rows:
    for U in first_composites(mult, 1):
        m = mult * U; D = lpf(U); H = U // D
        conds = {'D>=7': D >= 7, 'D<=H': D <= H, '2(c+2)^2<=H': 2*(c+2)**2 <= H,
                 '4|h|(m+1)<=cm': 4*h*(m+1) <= c*m, '500(H+6cqD)<49m': 500*(H+6*c*q*D) < 49*m,
                 'H prime to 30': H % 2 and H % 3 and H % 5}
        print(f'{name}: m={m} U={U} D={D} H={H} margin 49m-500(H+6cqD)={49*m-500*(H+6*c*q*D)}',
              'ALL OK' if all(conds.values()) else conds)
print('H bounds: 2309^2 =', 2309**2, '< 5333334;', '1333^2 =', 1333**2, '< 1777778;', '2000^2 =', 2000**2,
      '< 4000001;', '1414^2 =', 1414**2, '< 2000001')
print('corners (Shapes.lean): row3 500*(2310+150*7) =', 500*(2310+150*7), '< 147*7*2310 =', 147*7*2310)
print('                      row9 500*(1334+312*7) =', 500*(1334+312*7), '< 441*7*1334 =', 441*7*1334)
print('                      j0   500*(2001+150*7) =', 500*(2001+150*7), '< 196*7*2001 =', 196*7*2001)
print('                      j1   500*(1415+78*7)  =', 500*(1415+78*7), '< 392*7*1415 =', 392*7*1415)
print('                      big  500*(450+156*1)  =', 500*(450+156), '< 784*1*450 =', 784*450)
print('row4 mid/small: 8*143*449 =', 8*143*449, ', 8*143*60 =', 8*143*60, '(both <= 16e6, so R >= 144)')
print('bar room: ceil(49m/500)+7 <= ceil(m/10) from m >= ?',
      next(m for m in range(1, 10**5) if all(-(-49*k//500)+7 <= -(-k//10) for k in range(m, m+2000))))
