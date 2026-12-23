# t5: the outside model's turn-3 test (93): b=2, L=20, mu=18, r=1, u=2^18; tags g_j = XOR over the four corners of bit 18+j
# of the cubes (j=1..20; g_0 checked constant), label y = bit 39 of n^3; exact max over all 2^20 Walsh masks, plus
# permuted-label controls; prediction: max of control size (0.007 to 0.016); > 0.04 with controls ~0.01 would count against.
# Optional argv[1] = 'quad' uses tags g'_j = XOR of d_(18+j) d_(19+j) for j=1..19 plus g_20 linear.
import sys, random
mode = sys.argv[1] if len(sys.argv) > 1 else 'lin'
L, mu, r = 20, 18, 1; u = 1 << mu
ns = range(1 << (L-1), (1 << L) - u - r); N = len(ns)
K = 1 << 20
hist = [0]*K; g0 = set(); labels = []; tagl = []
for n in ns:
    xs = [(n+h)**3 for h in (0, r, u, r+u)]
    x = xs[0] ^ xs[1] ^ xs[2] ^ xs[3]
    g0.add((x >> mu) & 1)
    if mode == 'lin':
        t = (x >> (mu+1)) & (K-1)
    else:
        t = 0
        for j in range(1, 20):
            bit = 0
            for X in xs: bit ^= ((X >> (mu+j)) & 1) & ((X >> (mu+j+1)) & 1)
            t |= bit << (j-1)
        t |= ((x >> (mu+20)) & 1) << 19
    y = (xs[0] >> 39) & 1
    tagl.append(t); labels.append(y)
print("g_0 values:", g0, "samples", N, "mode", mode, flush=True)
def fwht_max(signs):
    a = [0]*K
    for t, s in zip(tagl, signs): a[t] += s
    h = 1
    while h < K:
        for i in range(0, K, 2*h):
            for j in range(i, i+h):
                x, y2 = a[j], a[j+h]; a[j] = x+y2; a[j+h] = x-y2
        h *= 2
    best = max(range(K), key=lambda i: abs(a[i]))
    m4 = (sum(v**4 for v in a)/K)**0.25/N
    return abs(a[best])/N, best, m4
sg = [1-2*y for y in labels]
v, msk, m4 = fwht_max(sg)
print(f"cube: max corr {v:.5f} mask {msk:020b} 4th-moment root {m4:.5f}", flush=True)
rng = random.Random(123)
for k in range(3):
    s2 = sg[:]; rng.shuffle(s2)
    v0, _, m40 = fwht_max(s2)
    print(f"permuted-label control {k}: max {v0:.5f} 4th-moment root {m40:.5f}", flush=True)
