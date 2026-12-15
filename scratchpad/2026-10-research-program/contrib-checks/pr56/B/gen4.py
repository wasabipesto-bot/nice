"""Referee B, PR 56: digits satisfying the EVEN-r alternative (4) (removed by §3 of the proof) at exponent i,
sampled; plus the (6) alternative for d = 9 (removed at i >= 27). Output: x per line, not in my list (3)."""
import sys, random
sys.path.insert(0, '.')
from cert import solve, gen
i = int(sys.argv[1]); nsamp = int(sys.argv[2]); random.seed(int(sys.argv[3]))
m = 9 << i
lst = gen(i)
out = set()
# d = 1: q = 2N < 4*1*384, N odd; d = 8: q < 4*8*384; |t| < 6000, t = 2 mod 4.  d = 9: q < 4*9*1024, |t| < 17500
# (c = 3q for the row x = 3y, Z = 3y^3).  Sample (q, t) pairs, solve all digits for each.
pairs = []
for h, qmax, T in ((1, 1536, 6000), (2, 12288, 6000), (3, 36864, 17500)):
    for _ in range(nsamp):
        N = random.randrange(1, qmax // 2, 2)
        t = random.choice([1, -1]) * random.randrange(2, T, 4)
        pairs.append((h, 2 * N, t))
for h, q, t in pairs:
    S = set()
    c = 3 * q if h == 3 else q
    # solve(i,h,c,T,...) scans all |t'|<=T; restrict to the single t by a local copy
    from cert import v2, cuberoot2
    v = v2(c); k = i - v
    if v2(t) != v:
        continue
    a = ((t >> v) * pow(c >> v, -1, 1 << k)) % (1 << k)
    r = cuberoot2(a, k)
    n = 0
    while True:
        y = r + n * (1 << k); n += 1
        if h * y >= m: break
        if h != 3 and y % 3 == 0: continue
        if (c * y ** 3 - t) % m: continue
        out.add(h * y)
if len(sys.argv) > 4 and i <= 26:
    pass
new = sorted(out - lst)
print(len(new), 'digits from', len(pairs), 'pairs, in list already', len(out & lst), file=sys.stderr)
for x in new: print(x)
