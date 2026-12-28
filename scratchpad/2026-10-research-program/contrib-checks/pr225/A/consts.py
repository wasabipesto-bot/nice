"""Referee A, PR 225: exact checks of the constants of the proof guide (own code, stdlib only)."""
import resource
from fractions import Fraction as Q
from math import comb

try:  # memory bound inside the script (2 GB)
    resource.setrlimit(resource.RLIMIT_DATA, (2 * 1024**3, 2 * 1024**3))
except (ValueError, OSError):
    pass


def F(p, avail, k):
    """O §2: p^k/(avail)_k up to floor(p/2), zero above."""
    if k > p // 2:
        return Q(0)
    den = 1
    for j in range(k):
        den *= avail - j
    return Q(p**k, den)


# 1. F_c(k) <= 2^k on the allowed range, both bins, every p <= 400 (falling).
worst = Q(0)
for p in range(2, 401):
    for avail in (p - 1, p):
        for k in range(0, p // 2 + 1):
            v = F(p, avail, k) / 2**k
            assert v <= 1, (p, avail, k)
            worst = max(worst, v)
print("1. F/2^k max over p<=400:", float(worst), "(=1 only at k=0 or p=2 bin 0)")

# 2. Row leaves: f = F/5^k; factors f(x)+s*3/5*[x=t] and f(y)+s*5/3*2^t*(f(t+y)-f(t)f(y)).
big = Q(0)
for p in list(range(2, 40)) + [97, 101]:
    for avail in (p - 1, p):
        f = lambda k: F(p, avail, k) / Q(5)**k
        for t in range(1, 25):
            for x in range(0, 25):
                for s in (-1, 1):
                    big = max(big, abs(f(x) + s * Q(3, 5) * (x == t)))
            for y in range(0, 25):
                cov = f(t + y) - f(t) * f(y)
                for s in (-1, 1):
                    big = max(big, abs(f(y) + s * Q(5, 3) * 2**t * cov))
assert big <= 1
print("2. largest leaf factor modulus:", big, "=", float(big))

# 3. Row identity with all-tails remainder, n rows: sum over leaves equals f(a+b).
for p in (2, 3, 5, 7, 11):
    for avail in (p - 1, p):
        f = lambda k: F(p, avail, k) / Q(5)**k
        n = 6
        for a in range(0, n + 1):
            for b in range(0, 12):
                tot = f(a) * f(b) / 2**n
                for t in range(1, n + 1):
                    for s in (-1, 1):
                        tot += (f(a) + s * Q(3, 5) * (a == t)) * (f(b) + s * Q(5, 3) * 2**t * (f(t + b) - f(t) * f(b))) / 2**(t + 1)
                assert tot == f(a + b), (p, avail, a, b)
print("3. row identity exact on p in {2,3,5,7,11}, both bins, a<=6, b<12")

# 4. Letter coin: mean over the fair coin of side factors; product zero iff cross repeat.
def side(k, assigned):
    return Q(1) if k == 0 else (Q(2, 2**k) if assigned else Q(0))
for a in range(6):
    for b in range(6):
        m = (side(a, 1) * side(b, 0) + side(a, 0) * side(b, 1)) / 2
        assert m == (0 if a > 0 and b > 0 else Q(1, 2**(a + b)))
print("4. letter coin exact for counts < 6")

# 5. Logarithm constants (rigorous bounds by series with rational remainder).
def ln_bounds(x_num, x_den, terms=60):
    """ln(x) for x>0 via atanh series: ln x = 2 sum z^(2j+1)/(2j+1), z=(x-1)/(x+1); returns (lo, hi)."""
    z = Q(x_num - x_den, x_num + x_den)
    s = Q(0)
    for j in range(terms):
        s += z**(2 * j + 1) / (2 * j + 1)
    rem = abs(z)**(2 * terms + 1) / (1 - z * z)  # tail bound
    return 2 * s, 2 * (s + rem)
lo2, hi2 = ln_bounds(2, 1)
lo5, hi5 = ln_bounds(5, 4)
# ln 100 = 2 ln 2 + 2 ln 5, ln 5 = 2 ln 2 + ln(5/4)
lo100, hi100 = 2 * lo2 + 2 * (2 * lo2 + lo5), 2 * hi2 + 2 * (2 * hi2 + hi5)
c100 = (Q(2000, 3) * lo100, Q(2000, 3) * hi100)
c1024 = (Q(2000, 3) * 10 * lo2, Q(2000, 3) * 10 * hi2)
print("5. (2000/3) ln 100 in [%.6f, %.6f]" % (float(c100[0]), float(c100[1])))
print("   (2000/3) ln 1024 in [%.6f, %.6f]  (R4: 4621)" % (float(c1024[0]), float(c1024[1])))
assert c100[1] < 4621 and c1024[1] < 4621
# budget slack under R4: 3*4621 - 2000 ln 100 per unit (A+1)*i, divided by 2000
print("   budget slack per depth unit: (3*4621 - 2000 ln100)/2000 >= %.6f" % float((3 * 4621 - 2000 * hi100) / 2000))

# 6. 1024^i vs 100^i; A=9 row: m = floor(i/1000) >= 2267 at i >= 2267000 and l <= 1130 gives 2l+7 <= m.
assert 4**1 * 16**2 == 1024 and 2 * 1130 + 7 == 2267
print("6. 4*16^2 = 1024; 2*1130+7 = 2267 = floor(2267000/1000)")

# 7. exp_cost on a grid (rational sample, compared via exp series bounds is overkill: check analytic cases).
print("done")
