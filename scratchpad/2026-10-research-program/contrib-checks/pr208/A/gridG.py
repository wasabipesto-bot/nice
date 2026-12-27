"""PR 208 referee A: family-G-shaped grid at b = 60 (P = 3, Q = 20; hypotheses P <= b^(1/8-eps) NOT met:
it needs b >= 3^8). Own digit code. All multiples x of 3^12 with x/B in [1/2, 199/200), all residues mod 59:
fraction with H(x) clean in Z (|Z| = 42 = 7s) for random Z and for a greedy adversarial Z chosen after the grid,
against p(42); D(x) sublist of H(x); V and the 'distinct E' count of NOTES §6."""
import random, sys, resource
try:
    resource.setrlimit(resource.RLIMIT_AS, (2 << 30, 2 << 30))
except Exception as e:
    print('setrlimit refused:', type(e).__name__)

def digs(b, n):  # most significant first
    out = []
    while n:
        n, r = divmod(n, b); out.append(r)
    return out[::-1]

def common_top(b, u, v, k):
    du, dv = digs(b, u), digs(b, v)
    if len(du) != len(dv):
        return []
    out = []
    for a, c in zip(du, dv):
        if a != c:
            break
        out.append(a)
    return out[:k]

def low(b, n, k):
    return [(n // b**i) % b for i in range(k)]

P, Q = 3, 20; b = P * Q; s = b // 10; B = b**s; L = (b + 3) // 5
assert L == 2 * s
M = P**(2 * s)
xs = []
m = (B + 1) // 2 // M
while M * m * 2 < B: m += 1
while 200 * M * m < 199 * B:
    xs.append(M * m); m += 1
print('b=%d s=%d grid points (all residues) %d' % (b, s, len(xs)))
H = []; subl = 0
for x in xs:
    h2 = digs(b, x * x)[:s]; h3 = digs(b, x**3)[:s]
    assert len(digs(b, x * x)) == 2 * s and len(digs(b, x**3)) == 3 * s
    D = common_top(b, (x * B)**2, (x * B + B - 1)**2, s) + common_top(b, (x * B)**3, (x * B + B - 1)**3, s)
    hh = h2 + h3
    # sublist check: D = prefix of h2 ++ prefix of h3
    c2 = common_top(b, (x * B)**2, (x * B + B - 1)**2, s); c3 = common_top(b, (x * B)**3, (x * B + B - 1)**3, s)
    assert h2[:len(c2)] == c2 and h3[:len(c3)] == c3
    subl += (D != hh)
    H.append(frozenset(hh) if len(set(hh)) == 2 * s else None)
print('cases D != H: %d of %d (D always prefix-of-each-half sublist of H)' % (subl, len(xs)))
rf = [h for h in H if h is not None]
print('H repetition-free: %d (%.4f; random model (60)_12/60^12 = %.4f)' % (
    len(rf), len(rf) / len(xs), __import__('math').prod((60 - k) / 60 for k in range(12))))
z = 7 * s; pz = __import__('math').prod((z - k) / b for k in range(2 * s))
print('p(42) = %.6g ; expected clean count N*p = %.2f' % (pz, len(xs) * pz))
rng = random.Random(7); vals = []
for _ in range(200):
    Zbar = frozenset(rng.sample(range(b), b - z))
    vals.append(sum(1 for h in rf if not (h & Zbar)) / (len(xs) * pz))
vals.sort()
print('random Z (200): ratio min %.3f median %.3f max %.3f' % (vals[0], vals[100], vals[-1]))
# greedy adversary: remove 18 letters, each the letter in most remaining clean sets
Zbar = set(); alive = list(rf)
for _ in range(b - z):
    cnt = {}
    for h in alive:
        for c in h: cnt[c] = cnt.get(c, 0) + 1
    best = max((v, k) for k, v in cnt.items() if k not in Zbar)[1] if cnt else next(k for k in range(b) if k not in Zbar)
    Zbar.add(best); alive = [h for h in alive if best not in h]
print('greedy adversarial Z: clean %d, ratio %.3f ; removed letters %s' % (len(alive), len(alive) / (len(xs) * pz), sorted(Zbar)))
# V: eta < P^s, y = Q^s eta, E(y) distinct, E disjoint from window digits 2s..3s-1 of y^3
dist = 0; V = 0
for eta in range(P**s):
    y = Q**s * eta
    E = low(b, y * y, s) + low(b, y**3, s)
    if len(set(E)) != 2 * s: continue
    dist += 1
    W = [(y**3 // b**(L + i)) % b for i in range(s)]
    # window formula of NOTES §5: floor(b^s (eta/P^s)^3)
    assert (y**3 // b**(2 * s)) == (B * eta**3) // P**(3 * s)
    if not set(E) & set(W): V += 1
print('P^s=%d distinct-E=%d V=%d (NOTES §6 row: 729 108 33)' % (P**s, dist, V))
print('max RSS (bytes on macOS):', resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)
