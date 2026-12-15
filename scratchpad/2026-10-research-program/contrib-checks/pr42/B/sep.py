# Referee B, PR 42: the two shortened separations on real digits of base 7P+1.
#  (S2) 7 not| x, q in {2,4}, q x^3 = tau (mod m), tau odd, |tau| <= 63, gcd(q, zeta) = 1:
#       for 1 <= |r| <= 5 the centred residue of r*s mod P (s = x^2 mod m) has |nu| >= 46.
#  (S3) 7 | x, q even <= 12, q Y = t (mod P), t = +-1, Y = x^3/49:  for 1 <= |r| <= 45 the centred residue of
#       r*s' mod P (s' = x^2/7) has |nu| >= 23.
import sys
sys.path.insert(0, '.')
from ends import class_digits

def centred(a, P):
    a %= P
    return a - P if a > P//2 else a

P = int(sys.argv[1]); m = 7*P
digs = class_digits(P, 12, 1, 63)
mn2 = mn3 = None; n2 = n3 = 0
for x, kind, q, t in digs:
    if q % 2: continue
    if kind == 'unit' and q in (2, 4):
        X = x**3; zeta = (q*X - t)//m
        assert (q*X - t) % m == 0
        from math import gcd
        if gcd(q, zeta) != 1: continue
        s = x*x % m
        v = min(abs(centred(r*s, P)) for r in range(-5, 6) if r)
        n2 += 1; mn2 = v if mn2 is None else min(mn2, v)
    if kind == 'sev' and abs(t) == 1:
        Y = x**3 // 49; a = (q*Y - t)//P
        assert (q*Y - t) % P == 0
        from math import gcd
        if gcd(q, a) != 1: continue
        sp = x*x // 7
        v = min(abs(centred(r*sp, P)) for r in range(-45, 46) if r)
        n3 += 1; mn3 = v if mn3 is None else min(mn3, v)
print(f"P={P}: (S2) {n2} digits, min |nu| = {mn2} (need >= 46); (S3) {n3} digits, min |nu| = {mn3} (need >= 23)")
