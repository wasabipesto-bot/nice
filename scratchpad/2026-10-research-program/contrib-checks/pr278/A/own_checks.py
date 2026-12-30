# Referee A, PR 278: own checks (standard library only). Exact rationals for phases, distances and
# memberships; complex sums in double precision (cmath, math.fsum): the error of each such sum of m unit
# terms is below m * 4e-16, stated against each margin below.
import cmath, math, random
from fractions import Fraction as Q

def dist(x):            # exact distance to the nearest integer of a rational x
    f = x - math.floor(x)
    return min(f, 1 - f)

def e(x):               # e(x) = exp(2 pi i x), reduced mod 1 exactly first
    f = x - math.floor(x)
    return cmath.exp(2j * math.pi * float(f))

out = []
def say(*a):
    out.append(" ".join(str(t) for t in a))

# 1. Multiplicities: |sum_{a<H} z^a|^2 = sum_{a,a'} z^(a-a'); count of ordered pairs with a-a' = h.
for H in range(1, 81):
    cnt = {}
    for a in range(H):
        for b in range(H):
            cnt[a - b] = cnt.get(a - b, 0) + 1
    assert cnt[0] == H
    for h in range(1, H):
        assert cnt[h] == H - h and cnt[-h] == H - h      # two orientations, each H - h
    assert sum(cnt.values()) == H * H
say("1 multiplicities: diagonal H, each orientation H-h, total H^2, for H = 1..80: OK")

# 2. Kernel at the closed endpoint x = 1/(2H) by the direct sum (no sine quotient), and the ratio to 4H/pi^2.
worst = None
for H in list(range(1, 201)) + [1000, 10000, 100000]:
    x = Q(1, 2 * H)
    if H <= 200:
        s = sum(e(a * x) for a in range(H))
        F = abs(s) ** 2 / H
    else:
        F = 1 / (H * math.sin(math.pi / (2 * H)) ** 2)
    ratio = F / (4 * H / math.pi ** 2)
    assert ratio > 1
    worst = (ratio, H) if worst is None or ratio < worst[0] else worst
    for xx in (-x, x + 7, -x - 3):          # negative and translated endpoints
        if H <= 50:
            s2 = sum(e(a * xx) for a in range(H))
            assert abs(abs(s2) ** 2 / H - F) < 1e-9 * F
say("2 kernel at |x| = 1/(2H) (direct sum H<=200): F_H/(4H/pi^2) > 1 always; smallest", round(worst[0] - 1, 12),
    "above 1 at H =", worst[1], "(ratio -> 1: 4/pi^2 cannot be raised uniformly in H); float error < 1e-12")
# monotone decrease of F_H on [0, 1/(2H)] (sampled at 400 rational points), so the endpoint is the minimum
for H in range(1, 41):
    prev = None
    for k in range(401):
        x = Q(k, 800 * H)
        F = abs(sum(e(a * x) for a in range(H))) ** 2 / H
        assert prev is None or F <= prev + 1e-9
        assert F >= 4 * H / math.pi ** 2 - 1e-12
        prev = F
    assert abs(abs(sum(e(a * Q(7)) for a in range(H))) ** 2 / H - H) < 1e-9   # integer x: F = H
say("2b F_H nonincreasing on [0,1/(2H)] (401 points, H<=40), >= 4H/pi^2 there, = H at integers: OK")

# 3. count_subset / count on families: integers, both closed endpoints, just outside, repeats, negatives,
#    empty family, H = 1; T = all hits and a proper subset.
random.seed(278)
fams = 0; worst3 = 0.0
for H in (1, 2, 3, 4, 5, 8, 13, 32):
    r = Q(1, 2 * H)
    for z in (-11, 0, 4):
        eps = r / 997
        xs = [Q(z), Q(z), z + r, z - r, z + r, z + r - eps, z - r + eps, z + r + eps, z - r - eps, z + Q(1, 2)]
        for rep in range(6):
            fam = xs + [Q(random.randint(-5000, 5000), random.randint(1, 97)) for _ in range(rep * 7)]
            for S in (fam, []):
                A = [sum((e(h * x) for x in S), 0j) for h in range(H)]
                hits = [x for x in S if dist(x) <= r]
                # exact hits: integers, both endpoints and repeats each counted at their index
                if S is fam:
                    base = 2 + 3 + 1 + 2       # z,z ; z+r,z-r,z+r ; inner two ; (H=1 extras below)
                    assert len([x for x in xs if dist(x) <= r]) == (10 if H == 1 else 7)
                lhs_w = len(hits) * (4 / math.pi ** 2) * H * H
                rhs_w = len(S) * H + 2 * math.fsum((H - h) * A[h].real for h in range(1, H))
                sq = math.fsum(abs(sum(e(a * x) for a in range(H))) ** 2 for x in S)
                assert abs(sq - rhs_w) < 1e-7 * max(1, sq)          # the expansion summed over S
                assert lhs_w <= rhs_w + 1e-7
                bound = math.pi ** 2 / (4 * H) * (len(S) + 2 * math.fsum(abs(A[h]) for h in range(1, H)))
                assert len(hits) <= bound + 1e-7
                if hits:
                    assert len(hits) - 1 <= bound              # proper subset
                    worst3 = max(worst3, len(hits) / bound)
                fams += 1
say("3 weighted/count_subset/count on", fams, "families (incl. empty, H=1, repeats, both endpoints, negatives):",
    "all hold; largest hits/bound", round(worst3, 4))
# note: at H = 1 every real is within 1/2 of an integer, so all 10 base points hit (z+1/2 is an endpoint)

# 4. quadratic_count: samples a(r+j)^2, j<n; hits exact; |A_h| <= 4M sqrt(hL) + 9/sqrt(hL); total <= cost.
def cost(n, H, M, L):
    s = math.sqrt(H * L)
    return math.pi ** 2 / 4 * (n / H + 8 * M * s + 36 / s)
cases = 0; worst4 = 0.0; worstA = 0.0
for a in (Q(1, 1000), Q(-3, 7), Q(5, 2), Q(-1, 65536), Q(7), Q(1, 3)):
    for r in (Q(0), Q(-17, 3), Q(5, 11)):
        for n in (0, 1, 2, 3, 10, 57):
            for H in (1, 2, 3, 5, 16):
                for M in (max(1, n - 1), max(1, n - 1) + 2):
                    xs = [a * (r + j) ** 2 for j in range(n)]
                    L = 2 * abs(float(a))
                    for h in range(1, H):
                        Ah = abs(sum((e(h * x) for x in xs), 0j))
                        b = 4 * M * math.sqrt(h * L) + 9 / math.sqrt(h * L)
                        assert Ah <= b + 1e-9
                        worstA = max(worstA, Ah / b)
                    for rho in (Q(1, 2 * H), Q(1, 4 * H)):
                        hits = sum(1 for x in xs if dist(x) <= rho)
                        c = cost(n, H, M, L)
                        assert hits <= c + 1e-9
                        if hits:
                            worst4 = max(worst4, hits / c)
                    cases += 1
say("4 quadratic_count:", cases, "cases (a<0, |a| tiny and large, n=0,1,2,3,10,57, H=1..16, M=max(1,n-1) and +2):",
    "all hold; largest |A_h|/(4M sqrt(hL)+9/sqrt(hL))", round(worstA, 4), "; largest hits/cost", round(worst4, 4))

# 4b. the sum over h exactly as in FJSums: sum_{1<=h<H} 1/sqrt h <= 2 sqrt(H-1) <= 2 sqrt H; 16/3 vs 8 room.
for H in range(1, 3001):
    s = math.fsum(1 / math.sqrt(h) for h in range(1, H))
    assert s <= 2 * math.sqrt(max(H - 1, 0)) + 1e-12
    t = math.fsum(math.sqrt(h) for h in range(1, H))
    assert t <= (H - 1) * math.sqrt(H) + 1e-9 and t <= (2 / 3) * H ** 1.5 + 1e-9
say("4b sum_{1<=h<H} h^(-1/2) <= 2 sqrt(H-1) and sum sqrt h <= (H-1) sqrt H, <= (2/3)H^(3/2), H <= 3000: OK")

# 5. the notes' example: beta = 3/32, v = 4096, |u| <= 8192, H = 16, rho = 1/32.
J, beta, v, H, rho = 8192, Q(3, 32), 4096, 16, Q(1, 32)
hits = sum(1 for u in range(-J, J + 1) if dist(beta * u * u / (3 * v)) <= rho)
L = 2 * float(beta) / (3 * abs(v))
c = cost(2 * J + 1, H, 2 * J, L)
say("5 notes example: hits", hits, "cost", round(c, 3), "(exact cost = (pi^2/4)*5376.0625 =",
    round(math.pi ** 2 / 4 * 5376.0625, 3), "); n =", 2 * J + 1)

# 6. intended use: K = 2^l, H = floor(K^(1/3)/10) (exact integer arithmetic), J = 2K, |v| in [K/3, 2K),
#    beta in (K^(-1/3), 1]; worst per-v bound / K^(2/3) as the sum of the worst of each term.
def icbrt(n):
    x = int(round(n ** (1 / 3)))
    while x ** 3 > n: x -= 1
    while (x + 1) ** 3 <= n: x += 1
    return x
rows = []
for l in list(range(13, 61, 1)):
    K = 2 ** l
    H = 0
    while 1000 * (H + 1) ** 3 <= K: H += 1                 # H = floor(K^(1/3)/10) exactly
    assert H >= 2 and 64 * H ** 3 <= K                      # 4H <= K^(1/3)  <=>  radius 2K^(-1/3) <= 1/(2H)
    k3 = K ** (1 / 3)
    t1 = (4 * K + 1) / H
    t2 = 8 * (2 * K) * math.sqrt(H * 2 * 1.0 / (3 * (K / 3)))         # beta = 1, |v| = K/3
    t3 = 36 / math.sqrt(H * 2 * (1 / k3) / (3 * 2 * K))              # beta = K^(-1/3), |v| = 2K
    tot = math.pi ** 2 / 4 * (t1 + t2 + t3)
    rows.append((l, H, round(t1 / k3 ** 2, 2), round(t2 / k3 ** 2, 2), round(t3 / k3 ** 2, 2), round(tot / k3 ** 2, 1)))
say("6 intended use (l, H, term1/K^(2/3), term2/K^(2/3) at beta=1, term3/K^(2/3) at beta=K^(-1/3), total*pi^2/4 / K^(2/3)):")
for r_ in rows[:6] + rows[-3:]:
    say("   ", r_)
say("   max total / K^(2/3) over l = 13..60:", max(r_[5] for r_ in rows))
# K = 8000 (not dyadic) and the floor transition
for K in (7999, 8000, 8001):
    H = 0
    while 1000 * (H + 1) ** 3 <= K: H += 1
    say("   K =", K, "H =", H, "64H^3 <= K:", 64 * H ** 3 <= K)
print("\n".join(out))
