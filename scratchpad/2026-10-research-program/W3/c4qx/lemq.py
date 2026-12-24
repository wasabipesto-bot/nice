# Test of Lemma Q (C4-QX.md): for x != x', y1 < y2 < y3, r_i = T(x, y_i) - T(x', y_i) mod N (centred),
# 3d(y2-y1)(y3-y1)(y3-y2) == (y3-y2) r1 - (y3-y1) r2 + (y2-y1) r3 (mod N), d = x - x'. Mutant: without the factor 3.
import random
rng = random.Random(1)
bad = mut = tot = 0
for _ in range(200000):
    b = rng.randrange(5, 60); s = rng.choice([1, 2]); e = rng.choice([0, 1])
    N, U, B = b ** (2 * s + e), b ** (s + e), b ** s
    x, x2 = rng.randrange(U // b, U), rng.randrange(U // b, U)
    if x == x2 or B < 3: continue
    y1, y2, y3 = sorted(rng.sample(range(B), 3))
    T = lambda x, y: B * B * x ** 3 + 3 * B * x * x * y + 3 * x * y * y
    def c(v):
        v %= N
        return v - N if v > N // 2 else v
    r = [c(T(x, y) - T(x2, y)) for y in (y1, y2, y3)]
    d = x - x2; D = (y2 - y1) * (y3 - y1) * (y3 - y2)
    rhs = (y3 - y2) * r[0] - (y3 - y1) * r[1] + (y2 - y1) * r[2]
    tot += 1
    bad += (3 * d * D - rhs) % N != 0
    mut += (d * D - rhs) % N != 0
print('Lemma Q: %d random cases, failures %d; mutant (no factor 3): failures %d' % (tot, bad, mut))
