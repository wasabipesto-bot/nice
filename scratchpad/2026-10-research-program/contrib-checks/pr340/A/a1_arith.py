# Referee A, PR 340: exact arithmetic checks of room/sufficient/reserve/mass/next_mass, window counts, mutants.
from fractions import Fraction as F
from math import ceil, floor, pi, sqrt

def falling(n, k):
    r = 1
    for j in range(k):
        r *= max(0, n - j)
    return r

def room(b, n, d, slack=2):
    return b + 4 * d <= 2 * n + slack

def p(b, n, d):
    return F(falling(n, 2 * d), b ** (2 * d))

def factor(b, n, i):  # Lean: choices n (2i) / b^2, choices z m = (z-m)*(z-m-1) with truncated subtraction
    a = max(0, n - 2 * i)
    return F(a * max(0, a - 1), b * b)

# 1. room count over the notes' range, reserve, mass, next_mass, sufficient
cnt = 0
for b in range(2, 101):
    for n in range(b + 1):
        for d in range(b // 10 + 1):
            if 7 * b <= 10 * n:
                assert room(b, n, d)
            if room(b, n, d):
                cnt += 1
                for k in range(2 * d + 1):
                    assert b ** k <= 2 ** k * falling(n, k)
                assert p(b, n, d) >= F(1, 4 ** d)
                if d:
                    assert p(b, n, d) == factor(b, n, d - 1) * p(b, n, d - 1)
print("room cases 2<=b<=100, 0<=n<=b, 0<=d<=b//10:", cnt)
# next_mass unconditionally (Lean's next_mass has no hypothesis)
for b in range(1, 30):
    for n in range(0, 40):
        for i in range(0, 12):
            assert p(b, n, i + 1) == factor(b, n, i) * p(b, n, i)
print("next_mass identity holds for 1<=b<30, n<40, i<12 (truncated subtraction included)")

# 2. room at b = 10d: n = 7d-1 passes, 7d-2 fails
for d in range(1, 200):
    assert room(10 * d, 7 * d - 1, d) and not room(10 * d, 7 * d - 2, d)
print("b=10d: room holds at n=7d-1 and fails at n=7d-2 for 1<=d<200")
# minimum of p_d under room vs 4^-d: is 4^-d approached?
worst = min((p(b, n, d) * 4 ** d, b, n, d) for b in range(2, 101) for n in range(b + 1)
            for d in range(1, b // 10 + 1) if room(b, n, d))
print("min of p_d*4^d over room cases with d>=1:", float(worst[0]), worst[1:])
w1 = min((p(b, n, 1) * 4, b, n) for b in range(2, 400) for n in range(b + 1) if room(b, n, 1))
print("min of 4*p_1 under room, b<400:", w1[0], w1[1:])

# 3. mutants of room / sufficient
# (a) room with 2n+1
bad = [(b, n, d) for b in range(2, 201) for n in range(b + 1) for d in range(b // 10 + 1)
       if 7 * b <= 10 * n and not room(b, n, d, slack=1)]
print("mutant room 2n+1: sufficient counterexamples (b<=200):", len(bad))
print("  one-digit-fewer at b=10d, n=7d-1, d=1..5 under 2n+1:", [room(10 * d, 7 * d - 1, d, 1) for d in range(1, 6)])
# (b) d = b/10 + 1
bad = [(b, n) for b in range(2, 201) for n in range(b + 1)
       if 7 * b <= 10 * n and not room(b, n, b // 10 + 1)]
print("mutant d=b/10+1: first counterexamples:", bad[:3], "count", len(bad))
# (c) 2b <= 3n in place of 7b <= 10n
bad = [(b, n, d) for b in range(2, 201) for n in range(b + 1) for d in range(b // 10 + 1)
       if 2 * b <= 3 * n and not room(b, n, d)]
print("mutant 2b<=3n: first counterexamples:", bad[:3], "count", len(bad))

# 4. wide window counts: #wide = ceil(199N/200 - xi) - ceil(N/2 - xi)
def wide_card(N, xi):
    return ceil(F(199, 200) * N - xi) - ceil(N / 2 - xi)

def wide_enum(N, xi):
    lo = floor(-2 - xi)
    hi = ceil(N) + 2
    return [j for j in range(lo, hi) if F(1, 2) <= (j + xi) / N < F(199, 200)]

tests = lefts = rights = 0
for N in [F(5), F(11, 2), F(20), F(101, 3), F(200), F(1024)]:
    for k in range(200):
        xi = F(k, 200)
        e = wide_enum(N, xi)
        assert len(e) == wide_card(N, xi)
        assert abs(len(e) - N * F(99, 200)) < 1 and len(e) >= N / 4
        if e:
            lefts += (e[0] + xi) / N == F(1, 2)
        rights += (ceil(F(199, 200) * N - xi) + xi) / N == F(199, 200)
        tests += 1
print("grids", tests, "exact left endpoints hit", lefts, "exact right endpoints (excluded) hit", rights)
# samples mutant N >= 4
for N in [F(4), F(201, 50), F(401, 100)]:
    m = min(wide_card(N, F(k, 1000)) for k in range(1000))
    print("N =", N, "min #wide over xi=k/1000:", m, " N/4 =", N / 4, " holds:", m >= N / 4)
print("threshold N*49/200>=1 iff N>=", F(200, 49))

# 5. the constant
C = (64 + 36 * pi ** 2) + (32 + 40 * pi + 36 * pi ** 2) + sqrt(16 * pi ** 2 + 1024 * pi + 837)
C2 = 96 + 40 * pi + 72 * pi ** 2 + sqrt(16 * pi ** 2 + 1024 * pi + 837)
print("C (UTSum form) =", C, " C (notes form) =", C2)
print("startBase(100) = ceil(16^0.04) =", ceil(16 ** 0.04), "; 16^(4/gamma) at gamma=1/500: 2^", 4 * 500 * 4)
