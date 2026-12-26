# Referee A, PR 168: tests of (1), (2) and the flat-triple claims of §2 on exact windows.
# Standard library only. Usage: python3 windows.py  (prints a summary; asserts nothing, counts violations)
import random, sys, math
from fractions import Fraction as F
from math import gcd
from collections import Counter, defaultdict

random.seed(1682)

def W(b, B, x, y):
    return ((x * B + y) ** 3 // (b * B * B)) % B

def rhs2(b, B, d, M):
    return 2.3 * (d * B / (b * M)) ** (1 / 3) + (2 / M) * math.sqrt(b * B / d) + 2 + 20 / M

viol2 = 0; tests2 = 0; worst2 = 0.0; worst2_at = None
flat_stats = dict(pairs=0, flat=0, multi=0, qR=0, cnt=0, sumq=0, near=0)
worst_sumq = 0.0

def test_pair(b, B, x, d, Ms):
    global viol2, tests2, worst2, worst2_at, worst_sumq
    den = b * B ** 3
    hits = []
    for y in range(B):
        if W(b, B, x, y) == W(b, B, x + d, y):
            hits.append(y)
            # reduction: ||P_y(x+d)-P_y(x)|| < 1/B
            Nm = ((x + d) * B + y) ** 3 - (x * B + y) ** 3
            k = (2 * Nm + den) // (2 * den)
            if not (abs(Nm - k * den) * B < den):
                flat_stats['near'] += 1
    for M in Ms:
        if M < 1 or M > B: continue
        c = Counter(y % M for y in hits)
        mx = max(c.values(), default=0)
        r = rhs2(b, B, d, M)
        tests2 += 1
        if mx > r * (1 - 1e-12): viol2 += 1
        if mx / r > worst2: worst2, worst2_at = mx / r, (b, B, x, d, M, mx)
    # flat triples at M = 1 (z = y): lattice points (y, nearest integer of the difference)
    pts = []
    for y in hits:
        Nm = ((x + d) * B + y) ** 3 - (x * B + y) ** 3
        k = (2 * Nm + den) // (2 * den)
        pts.append((y, k))
    R = math.sqrt(2 * b * B / (3 * d))
    lines = defaultdict(lambda: defaultdict(int))
    for (y1, k1), (y2, k2), (y3, k3) in zip(pts, pts[1:], pts[2:]):
        if (y2 - y1) * (k3 - k2) == (k2 - k1) * (y3 - y2):
            sl = F(k2 - k1, y2 - y1)
            u, q = sl.numerator, sl.denominator
            icpt = k1 * q - u * y1          # q * intercept, an integer
            lines[(u, q)][icpt] += 1
            flat_stats['flat'] += 1
            if not q < R: flat_stats['qR'] += 1
    for (u, q), dct in lines.items():
        if len(dct) > 1: flat_stats['multi'] += 1
        if sum(dct.values()) > 2 * R / q + 1e-9: flat_stats['cnt'] += 1
    if lines:
        sq = R * sum(1 / q for (u, q) in lines)
        lim = R + 24 / 5          # L*eps = 1 at M = 1
        if sq > lim + 1e-9: flat_stats['sumq'] += 1
        worst_sumq = max(worst_sumq, sq / lim)
    flat_stats['pairs'] += 1

def M_list(b, B):
    Ms = set(range(1, 13)) | {dv for dv in range(1, B + 1) if (b * B) % dv == 0 and dv <= B}
    Ms |= {random.randrange(1, B + 1) for _ in range(5)}
    return sorted(Ms)

cases = [(209, 1), (199, 1), (150, 1), (120, 1), (97, 1), (64, 1), (23, 2), (30, 2), (42, 2), (12, 3), (6, 4),
         (10, 3), (2, 12), (3, 7), (4, 6), (7, 4), (13, 3)]
for b, s in cases:
    B = b ** s
    Ms = M_list(b, B)
    npairs = max(20, min(4000, 400000 // B))
    for t in range(npairs):
        x = random.randrange(B, b * B - 400)
        if t % 4 == 0:
            d = 400 + random.randrange(0, 50)
        else:
            d = random.randrange(400, b * B - x) if b * B - x > 400 else 400
        if x + d >= b * B: continue
        test_pair(b, B, x, d, Ms)
    print("done", b, s, "tests2", tests2, "viol2", viol2, "worst ratio %.4f" % worst2, worst2_at, flush=True)
print("(2):", tests2, "tests,", viol2, "violations; worst count/RHS %.4f at" % worst2, worst2_at)
print("flat triples:", flat_stats, "worst R*sum(1/q)/(R+24/5) %.4f" % worst_sumq)

# (1): for column pairs and triples, largest class of x in [B,bB) with equal window vectors, vs 75*sqrt(bB M)
viol1 = 0; tests1 = 0; worst1 = 0.0; worst1_at = None
for b, s in [(209, 1), (180, 1), (150, 1), (101, 1), (64, 1), (12, 3), (10, 3), (23, 2), (6, 4), (2, 12), (30, 2)]:
    B = b ** s
    if b * B > 300000: continue
    for t in range(60):
        n = random.choice([2, 2, 3])
        if t % 2:
            dv = random.choice([v for v in range(1, B) if (b * B) % v == 0 and v * 2 < B])
            y0 = random.randrange(B)
            Y = sorted({y0} | {y0 + dv * j for j in random.sample(range(-20, 21), 4) if 0 <= y0 + dv * j < B})[:n]
        else:
            Y = sorted(random.sample(range(B), n))
        if len(Y) < 2: continue
        G = b * B
        for y in Y: G = gcd(G, 3 * (y - Y[0]))
        M = G // gcd(G, 3)
        cls = Counter(tuple(W(b, B, x, y) for y in Y) for x in range(B, b * B))
        m = max(cls.values())
        r = 75 * math.sqrt(b * B * M)
        tests1 += 1
        if m > r: viol1 += 1
        if m / r > worst1: worst1, worst1_at = m / r, (b, s, Y, M, m)
print("(1):", tests1, "tests,", viol1, "violations; worst m/(75 sqrt(bBM)) %.5f at" % worst1, worst1_at)
