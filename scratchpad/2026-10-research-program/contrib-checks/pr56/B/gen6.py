"""Referee B, PR 56: digits x = 3y with 6y^3 = t' mod m, |t'| < 1261000 (alternative (6)), sampled, not in my list."""
import sys, random
sys.path.insert(0, '.')
from cert import gen, v2, cuberoot2
i = int(sys.argv[1]); nsamp = int(sys.argv[2]); random.seed(int(sys.argv[3]))
m = 9 << i
lst = gen(i)
out = set()
for _ in range(nsamp):
    t = random.choice([1, -1]) * random.randrange(6, 1261000, 12)   # t' = 2 mod 4 and 3 | t'
    c = 6; v = 1; k = i - 1
    a = ((t >> 1) * pow(3, -1, 1 << k)) % (1 << k)
    r = cuberoot2(a, k); n = 0
    while True:
        y = r + n * (1 << k); n += 1
        if 3 * y >= m: break
        if (c * y ** 3 - t) % m == 0: out.add(3 * y)
new = sorted(out - lst)
print(len(new), 'digits, in list already', len(out & lst), file=sys.stderr)
for x in new: print(x)
