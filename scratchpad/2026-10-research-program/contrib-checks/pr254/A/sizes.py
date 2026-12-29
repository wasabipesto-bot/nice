# Referee A, PR 254: exact checks of the finite size statements (density_bounds, typical_of_test, one_bin gaps,
# margins), with their boundaries.
fails = []
for b in range(5, 40001, 5):
    m = b // 5; z = 3 * b // 4
    for d in range(0, b // 100 + 1):
        l = b - z - d
        for a in (0, d):
            k = l + a - m
            if k < 0:
                fails.append((b, d, a, 'k<0')); continue
            if not (50 * (b - m) <= 1000 * k <= 64 * (b - m)):
                fails.append((b, d, a))
bad_ge1000 = [f for f in fails if f[0] >= 1000]
print("density_bounds: failures with b >= 1000:", len(bad_ge1000), "; largest failing b:", max(f[0] for f in fails),
      "; examples:", sorted(set(f[0] for f in fails))[-5:])
# in the application 10 | b: least b with 10|b from which it holds for all larger b with 10|b
fb10 = sorted(set(f[0] for f in fails if f[0] % 10 == 0))
print("  with 10 | b, largest failing b:", fb10[-1] if fb10 else None)
# actual k/|C| range in the application (10 | b, 100 d <= b, a <= d): min and max over b in [1000, 40000]
lo = min(((b - 3*b//4 - b//100 - b//5) / (b - b//5)) for b in range(1000, 40001, 10))
hi = max(((b - 3*b//4 - b//5) / (b - b//5)) for b in range(1000, 40001, 10))
print(f"  k/|C| ranges over [{lo:.5f}, {hi:.5f}] (Lean allows [.050, .064])")
# typical_of_test: 1000|J∩C| <= 1000(|J∩S|+1) <= 801p + 1000 <= 802p iff p >= 1000
print("typical_of_test upper step needs p >= 1000:", all((801*p + 1000 <= 802*p) == (p >= 1000) for p in range(1, 5000)))
# one_bin: gap conditions 200*r*|B| <= 199*d with 1000|B| <= 802p (worst |B| = 802p/1000)
from fractions import Fraction as F
Bmax = F(802, 1000)
print("one_bin lower side gap (r=950, d=767p):", 200*950*Bmax, "<=", 199*767, 200*950*Bmax <= 199*767)
print("one_bin upper side gap (r=64, d=55p):", 200*64*Bmax, "<=", 199*55, 200*64*Bmax <= 199*55)
print("mutant 99/100, lower side:", 100*950*Bmax, "<=", 99*767, 100*950*Bmax <= 99*767,
      "; upper side:", 100*64*Bmax <= 99*55)
# largest |B|/p for which the lower side still closes (199/200): 199*767/(200*950)
print("lower side closes for |B| <= p *", float(F(199*767, 200*950)), "; upper for |B| <= p *", float(F(199*55, 200*64)))
# hits: lower side needs 767p + 1000*floor(p/1000) <= 1000|B ∩ rest|, and 1000|B ∩ rest| >= 798p - (30p - 1)
print("hits lower:", all(767*p + 1000*(p//1000) <= 798*p - 30*p + 1 for p in range(1, 10**5)))
print("hits upper:", all(55*p + 1000*(p//1000) <= 56*p + 1 for p in range(1, 10**5)))
# mutant threshold .05 with same accuracy: lower side needs (798-50)p - ... >= d + 1000t with gap d >= 200*950*|B|/199
print("mutant .05: needed d >= ", float(200*950*Bmax/199), "p ; available 1000|B∩rest| - 1000t >= ", 798-50-1, "p : closes?",
      float(200*950*Bmax/199) <= 798-50-1)
# margins: |J ∩ T| <= |J ∩ W| + |J \ C| <= .056p + .202p
print("margins: .056 + .202 =", F(56+202, 1000), "<= .26", F(258, 1000) <= F(26, 100))
