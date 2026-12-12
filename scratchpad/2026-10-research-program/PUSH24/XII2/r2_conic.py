"""R2 (independent re-check of the cross-end curve): all end-passing triples (b, a, c), a != c both in the family
(xlib.family, t in {+-1, +-2}), 400 <= b <= hi, b mod 5 != 1.  For each allowed u (v = L - u):
 - actual cross cube-cube coincidences: pairs (high cube digit j in [3, u-4] of (a/m)^3, low cube digit j' in [1, v-1]
   of -c^3/m^3) with equal values (digits from the definitions: long division / b-adic inverse);
 - the normal form q_x(k) = t k^2 + (p - t) k, W_x(k) = p/M + t/(2M^2) + 2tk/M (high k = j - 1, low k = -j'-1);
   admissible h: min over the ranges of |W_a - W_c - 4h| < 1; conic q_a(i) - q_c(j) + h = 0 mod Pr (Pr the largest
   prime of M) singular iff 4 t_a t_c h - t_c B_a^2 + t_a B_c^2 = 0 mod Pr (B = p - t); anisotropic iff t_c/t_a is a
   nonsquare mod Pr;
 - volume (1/M) sum_{i,j,h} (1 - |W_a(i) - W_c(j) - 4h|)_+.
Output per triple at the middle allowed u; plus any u with zero coincidences."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from math import floor, ceil
from xlib import J, K_fast, family, factor, low_digits, high_digits
hi = int(sys.argv[1]); lo = int(sys.argv[2]) if len(sys.argv) > 2 else 400
def leg(x, p):
    x %= p
    return 0 if x == 0 else (1 if pow(x, (p - 1) // 2, p) == 1 else -1)
ntr = 0; aniso = []; zero = []; ratios = []
for b in range(lo, hi + 1):
    m = b - 1
    if m % 4 or b % 5 == 1: continue
    M = m // 4; L = -(-b // 5); fam = family(b)
    if not fam: continue
    Pr = max(factor(M))
    Jd = {x: J(b, x, L) for x, t, p in fam}; Kd = {x: K_fast(b, x, L) for x, t, p in fam}
    HS = {}; LS = {}
    for a, ta, pa in fam:
        for c, tc, pc in fam:
            if a == c or Kd[a] + Jd[c] < L: continue
            us = list(range(max(8, L - Jd[c]), min(Kd[a], L - 1) + 1))
            if not us: continue
            ntr += 1
            if a not in HS: HS[a] = high_digits(b, a, L)[1]
            if c not in LS: LS[c] = low_digits(b, c, L)[1]
            Ba, Bc = pa - ta, pc - tc
            Wa = lambda k: F(pa, M) + F(ta, 2 * M * M) + F(2 * ta * k, M)
            Wc = lambda k: F(pc, M) + F(tc, 2 * M * M) + F(2 * tc * k, M)
            umid = us[len(us) // 2]
            for u in us:
                v = L - u
                hd = [HS[a][j - 1] for j in range(3, u - 3)]           # digit numbers 3..u-4
                ld = [LS[c][j] for j in range(1, v)]                   # positions 1..v-1
                from collections import Counter
                cl = Counter(ld); actual = sum(cl[d] for d in hd)
                Ia = [j - 1 for j in range(3, u - 3)]; Ic = [-j - 1 for j in range(1, v)]
                ends = [Wa(Ia[0]) - Wc(Ic[0]), Wa(Ia[0]) - Wc(Ic[-1]), Wa(Ia[-1]) - Wc(Ic[0]), Wa(Ia[-1]) - Wc(Ic[-1])]
                lo_, hi_ = min(ends), max(ends)
                hs = [h for h in range(floor((lo_ - 1) / 4), ceil((hi_ + 1) / 4) + 1) if lo_ - 1 < 4 * h < hi_ + 1]
                cats = []
                for h in hs:
                    D = (4 * ta * tc * h - tc * Ba * Ba + ta * Bc * Bc) % Pr
                    if D: cats.append('nonsing')
                    else: cats.append('split' if leg(tc * pow(ta, -1, Pr), Pr) == 1 else 'ANISO')
                if 'ANISO' in cats: aniso.append((b, a, c, u, v, M, actual))
                if actual == 0: zero.append((b, a, c, u, v, len(hs), 'ANISO' in cats))
                if u == umid:
                    vol = F(0)
                    for i in Ia:
                        wa = Wa(i)
                        for j in Ic:
                            dl = wa - Wc(j)
                            for h in hs:
                                z = 1 - abs(dl - 4 * h)
                                if z > 0: vol += z
                    vol = float(vol / M)
                    if vol >= 10: ratios.append((actual / vol, b, a, c, M % 2))
print("triples (b,a,c) end-passing with both in family, b in [%d,%d]:" % (lo, hi), ntr)
print("(b,a,c,u,v) with an anisotropic singular admissible h:", len(aniso), sorted({x[:3] for x in aniso}), "first:", aniso[:3])
print("(b,a,c,u,v) with zero cross cube-cube coincidences:", len(zero), "of which with no admissible h:", sum(1 for z in zero if z[5] == 0),
      "anisotropic:", sum(1 for z in zero if z[6]), "triples:", sorted({z[:3] for z in zero})[:40])
print("lowest ratios:", sorted(ratios)[:4])
if ratios:
    print("middle-u triples with volume >= 10:", len(ratios), "actual/volume range %.2f-%.2f" % (min(r[0] for r in ratios), max(r[0] for r in ratios)),
          "M odd: %.2f-%.2f" % (min([r[0] for r in ratios if r[4]] or [0]), max([r[0] for r in ratios if r[4]] or [0])),
          "M even: %.2f-%.2f" % (min([r[0] for r in ratios if not r[4]] or [0]), max([r[0] for r in ratios if not r[4]] or [0])))
