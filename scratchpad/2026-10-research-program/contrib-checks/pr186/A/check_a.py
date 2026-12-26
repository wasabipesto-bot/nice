# PR 186 referee A: exact arithmetic for the constants of the guide, the vacuity thresholds,
# the parity of L = floor((b+3)/5), and an exact test of the strip lemma at small (b, s).
# Python standard library only; integers and Fractions only.
from fractions import Fraction as F
import random, sys

def iroot(v, k):
    """largest r >= 0 with r**k <= v"""
    lo, hi = 0, 1
    while hi ** k <= v:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** k <= v: lo = mid
        else: hi = mid
    return lo

print("== constants of the guide (exact)")
rows = [
 ("1/2+4/9 < 1", F(1,2)+F(4,9) < 1, F(1,2)+F(4,9)),
 ("3*4400 > 2*81^2", 3*4400 > 2*81**2, (3*4400, 2*81**2)),
 ("2187*450000 < 1000^3", 2187*450000 < 1000**3, 2187*450000),
 ("2*2187 = 6*729 (A d^3 step)", 2*2187 == 6*729, 6*729),
 ("729*1100^3 < 100^6 (reduce, m<=9n)", 729*1100**3 < 100**6, 729*1100**3),
 ("1100^3 < 2*1000^3 (m>1100)", 1100**3 < 2*1000**3, 1100**3),
 ("10*1100 <= 11*(1100-1)? (10k<=11(k-1) iff k>=11)", 10*101 <= 11*100, None),
 ("440000+10000 = 450000 (t m^2)", 4400*100 + 10000 == 450000, None),
 ("11*48400? : 10*m*n^2 >= 100000q > 11*4400q=48400q", 100000 > 11*4400, 11*4400),
 ("n>=109 -> p=floor((n-1)/54)>=2", (109-1)//54 >= 2, None),
 ("p>=2 -> 54p+54 <= 81p", all(54*p+54 <= 81*p for p in range(2,10**4)), None),
 ("(1000^3*2)^(1/3) > 1100 i.e. m^3>2e9", 2*10**9 > 1100**3, iroot(2*10**9,3)),
]
for name, ok, val in rows:
    print(f"{'OK ' if ok else 'FAIL'} {name}  {val if val is not None else ''}")

# exhaustive check of the integer rounding steps of `scales` on a grid of (b,B,m,n)
print("== scales: t and p on all admissible (m,n) for sample (b,B)")
bad = 0; cnt = 0
for b in (2, 3, 10, 210, 1000):
    for s in range(1, 30):
        B = b ** s
        R = b * B ** 3
        M1 = iroot(10 ** 12 * R, 6)
        if M1 < 1: continue
        # m from 1100 to min(M1,(b-1)B) sampled, n chosen so that (mn)^3 > 1e9 R
        rng = random.Random(b * 1000 + s)
        for _ in range(200):
            m = rng.randint(1, min(M1, (b - 1) * B))
            nmin = iroot(10 ** 9 * R // m ** 3, 3)
            while (m * nmin) ** 3 <= 10 ** 9 * R: nmin += 1
            if nmin > B: continue
            n = rng.randint(nmin, B)
            cnt += 1
            q = b * B
            t = 4400 * q // n ** 2 + 1
            p = (n - 1) // 54
            ok = (m > 1100 and n > 108 and m <= 10 * n and m * m <= 10000 * q
                  and m * n * n >= 10000 * q and 0 < t < m and p >= 2 and 54 * p < n <= 81 * p
                  and 4400 * q < t * n * n and t * m * m <= 450000 * q
                  and 2 * q < 3 * t * p * p and 2187 * t * B ** 2 <= m * n ** 3)
            if not ok:
                bad += 1
                if bad < 5: print("violation", b, s, m, n, t, p)
print("cases", cnt, "violations", bad)

print("== vacuity: smallest b for each s (search b <= 10^6), and smallest s at b = 2, 210")
def ranges(b, s):
    B = b ** s; R = b * B ** 3; T = 10 ** 9 * R
    mx = (b - 1) * B
    triv = (mx * B) ** 3 > T                       # some (m,n) at all
    M1 = min(iroot(10 ** 12 * R, 6), mx)
    r1 = (M1 * B) ** 3 > T                         # m <= 100H
    r2 = B ** 6 >= 11 ** 6 * R and (mx * B) ** 3 > T  # n >= 11H possible (n = B)
    # uncovered: m > 100H, n < 11H
    m_unc_min = iroot(10 ** 12 * R, 6) + 1
    n_unc = iroot(11 ** 6 * R, 6)
    if n_unc ** 6 == 11 ** 6 * R: n_unc -= 1
    n_unc = min(n_unc, B)
    unc = m_unc_min <= mx and n_unc >= 1 and (mx * n_unc) ** 3 > T
    return triv, r1, r2, unc
for s in range(0, 13):
    first = [None] * 4
    b = 2
    while b <= 10 ** 6 and None in first:
        r = ranges(b, s)
        for i in range(4):
            if first[i] is None and r[i]: first[i] = b
        b = b + 1 if b < 5000 else b * 11 // 10
    print(f"s={s}: smallest b nonvacuous: any {first[0]}, m<=100H {first[1]}, n>=11H {first[2]}, uncovered {first[3]}")
for b in (2, 3, 7, 14, 63, 64, 210, 1000, 1001, 1331):
    out = []
    for i in range(4):
        ss = next((s for s in range(0, 60) if ranges(b, s)[i]), None)
        out.append(ss)
    print(f"b={b}: smallest s nonvacuous: any {out[0]}, m<=100H {out[1]}, n>=11H {out[2]}, uncovered {out[3]}")
print("== strip b>=210, 1<=s<=7: smallest b with the covered part non-vacuous")
for s in range(1, 8):
    b = 210
    while not (ranges(b, s)[1] or ranges(b, s)[2]): b += 1
    print(f"s={s}: covered part non-vacuous from b={b} (at b=210: {ranges(210, s)})")

print("== parity of L = floor((b+3)/5), b in 2..200")
odd = [b for b in range(2, 201) if ((b + 3) // 5) % 2 == 1]
print("L odd exactly for b mod 10 in", sorted(set(b % 10 for b in odd)),
      "; check:", all((((b + 3) // 5) % 2 == 1) == (b % 10 in (2, 3, 4, 5, 6)) for b in range(2, 10 ** 5)))

print("== strip lemma on exact windows (all x<u in [0,bB), all y<B with equal windows)")
def strip_test(b, s, slack_num=1, slack_den=1):
    B = b ** s; q = b * B; D = b * B * B
    fails = 0; tested = 0
    W = {}
    for x in range(0, b * B):
        W[x] = [((x * B + y) ** 3 // D) % B for y in range(B)]
    for x in range(0, b * B):
        for u in range(x + 1, b * B):
            A = 3 * (u - x); L = 3 * B * (u * u - x * x); C = B * B * (u ** 3 - x ** 3)
            for y in range(B):
                if W[x][y] != W[u][y]: continue
                tested += 1
                v = A * y * y + L * y + C
                z = (2 * v + q * B) // (2 * q * B)   # nearest multiple
                if (v - q * B * z) * slack_den * 1 > q * slack_num or (q * B * z - v) * slack_den > q * slack_num:
                    # try neighbours
                    if not any(abs(v - q * B * zz) * slack_den <= q * slack_num for zz in (z - 1, z, z + 1)):
                        fails += 1
    return tested, fails
for (b, s) in [(2, 1), (2, 2), (2, 3), (2, 4), (3, 1), (3, 2), (3, 3), (5, 1), (5, 2), (7, 1), (10, 1), (12, 1), (20, 1), (4, 2)]:
    t, f = strip_test(b, s)
    tm, fm = strip_test(b, s, 1, 4)   # mutant: bound q/4
    print(f"b={b} s={s}: equal-window triples {t}, failures {f}; mutant q/4 failures {fm}")
print("DONE")
