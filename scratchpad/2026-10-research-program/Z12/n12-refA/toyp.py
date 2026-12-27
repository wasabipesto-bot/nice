# N12 referee A: toy of compareAt for the N9.1-type witness with a prime p | b in place of 2 (our own program,
# adapted from Z12/n9-ref/toy.py part A; no outside code). f_i(d) = e(-d b^i / p^F) at every position of n^2, g = 1;
# projectedAL keeps G low and G high digits exact and projects the middle onto Theta = {u/s : s <= H, gcd(s,b)=1}.
# Usage: python3 toyp.py b p F H   (G = 2)
import sys, math, cmath
from fractions import Fraction as Fr
def e(x): return cmath.exp(2j*math.pi*float(x))
b, p, F, H = (int(x) for x in sys.argv[1:5]); G = 2
Th = sorted({Fr(u, s) for s in range(1, H+1) if math.gcd(s, b) == 1 for u in range(s) if math.gcd(u, s) == 1})
def dig(x, i): return x // b**i % b
def ln(x):
    k = 0
    while x: x //= b; k += 1
    return k
L2 = 2*G + 1
while b**(L2-2*G) < 300: L2 += 1
lo = math.isqrt(b**(L2-1) - 1) + 1; hi = math.isqrt(b**L2 - 1)
cnt = {}
for v in range(lo, hi+1): cnt[ln(v**3)] = cnt.get(ln(v**3), 0) + 1
L3 = max(cnt, key=cnt.get); t = (b*(b-1)//2) % (b-1)
n = [v for v in range(lo, hi+1) if ln(v**3) == L3 and (v*v + v**3) % (b-1) == t][:1500]
M2, M3 = L2-2*G, L3-2*G; V2, V3 = b**M2, b**M3
ph = [Fr(-(b**i), p**F) % 1 for i in range(L2)]
Fmid = [e(sum(ph[G+i]*dig(y, i) for i in range(M2))) for y in range(V2)]
S2 = [sum(Fmid[y]*e(-th*y) for y in range(V2))/V2 for th in Th]
S3 = [1 if th == 0 else (1 - e(-th*V3))/(1 - e(-th))/V3 for th in Th]
sa = sp = 0
for v in n:
    s, c = v*v, v**3
    act = e(sum(ph[i]*dig(s, i) for i in range(L2)))
    low = e(sum(ph[i]*dig(s, i) for i in range(G))); high = e(sum(ph[G+M2+i]*dig(s, G+M2+i) for i in range(G)))
    y = s // b**G % V2; y3 = c // b**G % V3
    P2 = sum(e(th*y)*S2[k] for k, th in enumerate(Th)); P3 = sum(e(th*y3)*S3[k] for k, th in enumerate(Th))
    sa += act; sp += low*P2*high*P3
N = len(n); mid = Fr(b**G, p**F) % 1
print(f"b={b} p={p} F={F} H={H} G={G} |band|={N} V2={V2} middle freq={mid} cleared(p^(G+1)>H)={p**(G+1) > H} "
      f"|actual|={abs(sa)/N:.5f} |proj|={abs(sp)/N:.2e} |gap|={abs(sa-sp)/N:.5f} p^-F/2={p**(-F/2):.5f}")
