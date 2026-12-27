# PR 198 referee A: exact checks (own code). Run on the M4.
from math import gcd
from fractions import Fraction as Fr
out = []
def keep(R, x): return x % R != 0 and gcd(R**15, x) < R**5
# 1. R = 385 example of the notes
R = 385; m = 5**15; d = 77**15 * (R**10 + 1); G = R**15
out.append(f"R=385: R|m {m%R==0}, R|d {d%R==0}, m<=R^100 {m<=R**100}, R^20<=d<R^25 {R**20<=d<R**25}, "
           f"G|3md {(3*m*d)%G==0}; keep(m) {keep(R,m)}, keep(d) {keep(R,d)}")
# 2. exclusion (i) exhaustive at R = 4: all m, d < R^6 kept, q, j <= R^2 (R^15 | G; G minimal = R^15 suffices)
for R in (4, 6):
    G = R**15; bad = 0; kept = [t for t in range(1, R**6) if keep(R, t)]
    gs = sorted({gcd(G, t) for t in kept})
    # G | 3qjmd iff R^15 | 3qj*gcd-part; check worst case over q, j and over gcd values
    worst = max(3*q*j for q in range(1, R*R+1) for j in range(1, R*R+1))
    viol = sum(1 for g1 in gs for g2 in gs if (worst*g1*g2) % G == 0 or (3*R**4*g1*g2) >= G)
    out.append(f"R={R}: max gcd(R^15,kept t<R^6)={max(gs)} < R^5={R**5}; 3R^4*maxgcd^2 < R^15: {3*R**4*max(gs)**2 < G}; pairs at risk={viol}")
# 3. counts: #{t <= R^(k+5) : not keep} <= 4R^(k+4)  and shifts <= 5 R^24 scaled form
for R in (4, 5, 6):
    for k in (0, 1, 2):
        n = sum(1 for t in range(0, R**(k+5)+1) if not keep(R, t))
        out.append(f"R={R} k={k}: bad values {n} <= 4R^(k+4)={4*R**(k+4)} {n <= 4*R**(k+4)}")
# 4. strip count: for c <= E < N, #{a < N : exists z, |c a - z N| <= E} <= 6E (all c), small N
worst = 0
for N in (50, 97, 128):
    for E in range(1, N):
        for c in range(1, E+1):
            cnt = sum(1 for a in range(N) if min((c*a) % N, N - (c*a) % N) <= E)
            if cnt > 6*E: worst += 1
out.append(f"strip: violations of 6E bound for N in (50,97,128), all 1<=c<=E<N: {worst}")
# 5. pool and small_rate constants
R = Fr(1); out.append(f"pool: 2*24/R + 2*5/R = {2*24+2*5}/R; small_rate 4*(32+128*3+128*58)={4*(32+128*3+128*58)} <= 10^6")
# 6. section 3 ingredients: unit roots at p = 2, 3; gcd bounds; low start recursion constant
def units_roots(p, u, h):
    M = p**u; best = 0
    for w in range(M):
        if w % p == 0: continue
        best = max(best, sum(1 for y in range(M) if y % p and pow(y, h, M) == w))
    return best
for p, u in ((2, 1), (2, 2), (2, 3), (2, 6), (3, 1), (3, 4), (5, 3), (7, 2)):
    out.append(f"p={p} u={u}: max unit square roots {units_roots(p,u,2)} (<=4), cube roots {units_roots(p,u,3)} (<=3)")
for p in (2, 3, 5):
    for a in range(1, 10):
        j = -(-a//3); M = p**a; ok = True
        for x in range(M):
            if x % p**j == 0 or (x-1) % p**j == 0 or (3*x-2) % p**j == 0: continue
            g1 = gcd(2*x, M); g2 = gcd(3*x*x, M); g3 = gcd(x*(3*x-2), M)
            if g1 > 2*p**(j-1) or g2 > 3*p**(2*j-2) or g3 > p**(2*j-2): ok = False
            if (x*x - x**3) % M == 0: ok = False
        out.append(f"p={p} a={a} j={j}: gcd bounds and x^2 != x^3 for regular x: {ok}; 2j-1<=a {2*j-1<=a}, 3j-2<=a {3*j-2<=a}")
# 7. induction constant: 3+7t + sum_{i<k}(10i+5t+1) <= 3 S(k,t)
okI = all(3+7*t + sum(10*i+5*t+1 for i in range(1, k)) <= 3*(2*k*k+k+(2*k+3)*t) for k in range(1, 300) for t in range(0, 300))
out.append(f"low-start induction constant holds for k<300, t<300: {okI}")
# 8. kernel divisor: gcd(L,3v) | 2u and gcd(L,u,v)=1 => gcd(L,3v) | 6 ; and #roots of L | 2u+3va <= 6
worstk = 0
for L in (8, 9, 16, 27, 32, 81, 64, 72, 216):
    for u in range(L):
        for v in range(L):
            if gcd(L, gcd(u, v)) != 1: continue
            r = sum(1 for a in range(L) if (2*u + 3*v*a) % L == 0)
            worstk = max(worstk, r)
out.append(f"kernel: max roots of L | 2u+3va over primitive (u,v), L in (8,9,16,27,32,81,64,72,216): {worstk} (<=6)")
# 9. TV divisor slack and transfer slack (exact integers at the boundary)
s, m = 120000, 192
out.append(f"tv_slack 144(3+s+m) <= s m at s=120000,m=192: {144*(3+s+m) <= s*m}; (m-1)/40 >= 4+m/1000: {Fr(m-1,40) >= 4+Fr(m,1000)}; m/32>=4+m/1000: {Fr(m,32)>=4+Fr(m,1000)}")
print("\n".join(out))
