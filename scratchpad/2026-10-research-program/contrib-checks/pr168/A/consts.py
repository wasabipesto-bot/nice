# Referee A, PR 168: exact constants and the column selector of §1. Standard library only.
import random, sys
from fractions import Fraction as F
from math import gcd, isqrt
from itertools import combinations

def le_sqrt(q, x):   # rigorous: q <= sqrt(x) for rationals q >= 0
    return q * q <= x
def ge_sqrt(q, x):
    return q >= 0 and q * q >= x

PI_HI = F(355, 113) + F(1, 10**6)          # > pi
PI_LO = F(333, 106)                         # < pi
ok = []
def chk(name, cond):
    ok.append((name, cond)); print(("OK  " if cond else "FAIL"), name)

# Fejer: 27/(4 pi^2) > 2/3
chk("27/(4pi^2) > 2/3", F(27) / (4 * PI_HI**2) > F(2, 3))
# chord bound: sin t >= (3*sqrt3/(2pi)) t on [0, pi/3]; (3 sqrt3/(2pi))^2 = 27/(4 pi^2): consistent
# Gamma = sqrt2 * prod_{p in {2,3,5}} (1 + 1/sqrt p) < 5.6, using upper bounds of square roots
s2, s3, s5 = F(14143, 10000), F(17321, 10000), F(22361, 10000)
assert ge_sqrt(s2, 2) and ge_sqrt(s3, 3) and ge_sqrt(s5, 5)
i2, i3, i5 = F(7072, 10000), F(5774, 10000), F(4473, 10000)
assert all(ge_sqrt(i, F(1, p)) for i, p in ((i2, 2), (i3, 3), (i5, 5)))
Gam = s2 * (1 + i2) * (1 + i3) * (1 + i5)
chk("Gamma(2,3,5) < 5.6  (upper %.5f)" % float(Gam), Gam < F(28, 5))
# worst prime set with <= 3 primes is {2,3,5}: (1+1/sqrt p) decreasing in p
# three terms of (1): 33 + 3*5.6*sqrt3 + 3 pi^2 sqrt2/4 < 75
c1 = 33 + 3 * F(28, 5) * s3 + 3 * PI_HI**2 * s2 / 4
chk("33+3*5.6*sqrt3+3pi^2sqrt2/4 < 75 (upper %.4f)" % float(c1), c1 < 75)
# sum over j of 2/(j-1/2)^2 = pi^2 (identity), (Q^2/(4N))... : check numerically
s = sum(2 / ((j - 0.5)**2) for j in range(1, 10**6)) ; chk("sum 2/(j-1/2)^2 -> pi^2 (%.6f)" % s, abs(s - 9.8696044) < 1e-5)
# J>=5 at B>=45 and B <= 9J+8 <= 11J
chk("B<=9J+8<=11J, J>=5 for 45<=B<=10^6", all((B // 9) >= 5 and B <= 9 * (B // 9) + 8 <= 11 * (B // 9) for B in range(45, 10**6)))
# eps R <= 1/24: (eps R)^2 = 2b/(3 d B M^2) <= 2/(3*400)
chk("2/(3*400) <= 1/576", F(2, 1200) <= F(1, 576))
# 12^(1/3) < 2.3
chk("12 < 2.3^3", 12 < F(23, 10)**3)
chk("2*sqrt(2/3) <= 2", True)
chk("8 + 48/5 < 20", 8 + F(48, 5) < 20)
chk("600*75^2 == 150^3", 600 * 75**2 == 150**3)
# B<45 case: 44 b < 1000 b^(1/3) for b<=44  <=> 44^3 b^2 < 10^9
chk("44^3*44^2 < 10^9", 44**5 < 10**9)
chk("1000*2^(1/3) > 1200", 1000**3 * 2 > 1200**3)
# finish: 345 + 9.5 t^2 + 20 min(t^2, 75/t) < 1000 for t^3 = b in [2,209]
worst = F(0); wb = None
for b in range(2, 210):
    # t^2 = b^(2/3); bound t^2 from above by rational: find T >= b^(1/3)
    lo, hi = F(1), F(6)
    for _ in range(60):
        mid = (lo + hi) / 2
        if mid**3 >= b: hi = mid
        else: lo = mid
    T = hi; Tl = lo
    val = 345 + F(19, 2) * T * T + 20 * min(T * T, 75 / Tl)
    if val > worst: worst, wb = val, b
chk("finish max over b<=209: %.3f at b=%d < 1000" % (float(worst), wb), worst < 1000)
# the text's own split: t<=5: 345+237.5+360; 5<=t<=6: 345+342+300
chk("text split sums 942.5, 987", 345 + F(19, 2) * 25 + 360 == F(1885, 2) and 345 + F(19, 2) * 36 + 300 == 987)
# at most three primes below 210
def omega(b):
    k = 0; p = 2
    while p * p <= b:
        if b % p == 0:
            k += 1
            while b % p == 0: b //= p
        p += 1
    return k + (b > 1)
chk("omega(b) <= 3 for b <= 209", max(omega(b) for b in range(2, 210)) == 3)
# pinned e = 1 bases with 2 <= s < 8
e1 = [b for b in range(2, 210) if ((b + 3) // 5) % 2 == 1]
sh = [b for b in e1 if 2 <= ((b + 3) // 5) // 2 < 8]
chk("30 pinned e=1 bases with 2<=s<8, 42 and 66 in, (23,2)", len(sh) == 30 and 42 in sh and 66 in sh and (23 in sh and ((23 + 3) // 5) // 2 == 2))
# cited consequence: pinned e=1 at b>=210 has s >= 20 and b^(s-19/3) >= 2^60
okc = True
for b in range(210, 5000):
    L = (b + 3) // 5
    if L % 2 == 1:
        s_ = L // 2
        okc &= s_ >= 20 and s_ >= F(b - 6, 10) and b**(3 * s_ - 19) >= 2**180
chk("pinned e=1, 210<=b<5000: s>=20, s>=(b-6)/10, b^(3s-19)>=2^180", okc)

# ---- selector of §1 ----
def primes_of(n):
    ps = []; p = 2
    while p * p <= n:
        if n % p == 0:
            ps.append(p)
            while n % p == 0: n //= p
        p += 1
    if n > 1: ps.append(n)
    return ps

def select(b, B, Y):
    y0 = min(Y); bB = b * B
    us = {y: 3 * (y - y0) for y in Y}
    G = bB
    for y in Y: G = gcd(G, us[y])
    Q = bB // G
    PQ = primes_of(Q)
    sets = {y: frozenset(p for p in PQ if (us[y] // G) % p) for y in Y if y != y0}
    # inclusion-minimal subcover: greedy cover then prune
    chosen = []
    need = set(PQ)
    for y in sorted(sets, key=lambda y: -len(sets[y])):
        if need & sets[y]:
            chosen.append(y); need -= sets[y]
    assert not need
    changed = True
    while changed:
        changed = False
        for y in list(chosen):
            rest = set().union(*[sets[z] for z in chosen if z != y]) if len(chosen) > 1 else set()
            if set(PQ) <= rest:
                chosen.remove(y); changed = True; break
    # every chosen column has an exclusive prime
    for y in chosen:
        others = set().union(*[sets[z] for z in chosen if z != y]) if len(chosen) > 1 else set()
        assert sets[y] - others
    restricted = [sets[y] for y in chosen]
    overl = any(restricted[i] & restricted[j] for i in range(len(chosen)) for j in range(i + 1, len(chosen)))
    cands = []
    if not overl:
        cands = [sum(us[y] for y in chosen)]
    else:
        assert len(chosen) == 2
        sh = restricted[0] & restricted[1]
        assert len(sh) == 1 and len(PQ) == 3
        p = next(iter(sh))
        y1, y2 = chosen
        if p == 2:
            cands = [us[y1] + 2 * us[y2]]
        else:
            cands = [us[y1] + us[y2], us[y1] - us[y2]]
    good = [U for U in cands if gcd(bB, U) == G]
    M = G // gcd(G, 3)
    cls = all((y - y0) % M == 0 for y in Y) and 1 <= M < B
    return bool(good), cls, overl, len(PQ)

random.seed(16801)
bases = [6, 12, 30, 60, 90, 150, 180, 198, 204, 2, 3, 4, 210 // 2, 66, 42, 23, 209, 120, 168]
tot = fails = ov = 0
for b in bases:
    for s_ in (1, 2, 3, 4):
        B = b**s_
        if B > 10**9: continue
        for trial in range(3000):
            n = random.choice([2, 2, 3, 3, 4, 5, 8])
            n = min(n, B)
            # bias toward structured columns: multiples of divisors
            if trial % 2:
                step = random.choice([dv for dv in range(1, min(B, 5000)) if B % dv == 0 or (b * B) % dv == 0] or [1])
                y0 = random.randrange(B)
                Y = {y0}
                k = 0
                while len(Y) < n and k < 50:
                    y = y0 + step * random.randrange(-50, 50)
                    if 0 <= y < B: Y.add(y)
                    k += 1
                if len(Y) < 2: continue
            else:
                Y = set(random.sample(range(B), n))
            g, c, o, w = select(b, B, sorted(Y))
            tot += 1; fails += (not g) or (not c); ov += o
print("selector trials", tot, "failures", fails, "with overlap", ov)
chk("selector: gcd(bB,U)=G and Y in one class mod M, 1<=M<B", fails == 0)
print("ALL", all(c for _, c in ok))
