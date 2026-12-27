"""PR 208 referee A: first level of NOTES §2 on continuous t in I = [1/2, 199/200), own code.
(1) count long first cells (fast span >= d(a) at the cell's left end), check uniqueness per power;
(2) a greedy adversarial alphabet omitting 3b/10 letters, chosen after seeing the cells: clean measure
    (first digits of t^2, t^3 in Z and distinct) against p_1 = z(z-1)/b^2, and long clean cells left."""
import math, sys, random, resource
try:
    resource.setrlimit(resource.RLIMIT_AS, (2 << 30, 2 << 30))
except Exception as e:
    print('setrlimit refused:', type(e).__name__)

def rss_ok():
    if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss > 2_500_000_000:
        sys.exit('memory bound hit')

LO, HI = 0.5, 0.995

def cells(b):
    pts = {LO, HI, 2 / 3}
    for k in range(1, b):
        for r in (math.sqrt(k / b), (k / b) ** (1 / 3)):
            if LO < r < HI:
                pts.add(r)
    pts = sorted(pts)
    out = []
    for l, r in zip(pts, pts[1:]):
        m = (l + r) / 2
        d2, d3 = int(b * m * m), int(b * m ** 3)
        if l < 2 / 3:
            span = b * (r * r - l * l); a = 1.5 * l
        else:
            span = b * (r ** 3 - l ** 3); a = 2 / (3 * l)
        dd = 0.3 * (1 + 1 / a) + 0.01
        out.append((l, r, d2, d3, span >= dd))
    return out

def run(b, adversary=True, seed=1):
    cs = cells(b); rss_ok()
    longc = [c for c in cs if c[4]]
    u2 = len({c[2] for c in longc}); u3 = len({c[3] for c in longc})
    print('b=%d cells=%d long=%d (%.4f b; asymptotic 0.6257 b) unique t2-digits=%d unique t3-digits=%d' % (
        b, len(cs), len(longc), len(longc) / b, u2, u3))
    assert u2 == len(longc) and u3 == len(longc)
    zc = 3 * b // 10; z = b - zc; p1 = z * (z - 1) / b**2
    def clean_measure(Zbar):
        return sum(r - l for l, r, d2, d3, _ in cs if d2 != d3 and d2 not in Zbar and d3 not in Zbar) / (HI - LO)
    def long_clean(Zbar):
        return sum(1 for l, r, d2, d3, lg in cs if lg and d2 != d3 and d2 not in Zbar and d3 not in Zbar)
    # random alphabets
    rng = random.Random(seed); vals = []
    for _ in range(20):
        Zbar = set(rng.sample(range(b), zc)); vals.append(clean_measure(Zbar) / p1)
    print('  random Z (20): clean/p1 min %.4f max %.4f' % (min(vals), max(vals)))
    if not adversary:
        return
    # greedy by mass
    Zbar = set(); mass = {}
    for l, r, d2, d3, _ in cs:
        if d2 != d3:
            mass[d2] = mass.get(d2, 0) + (r - l); mass[d3] = mass.get(d3, 0) + (r - l)
    alive = [c for c in cs if c[2] != c[3]]
    for _ in range(zc):
        best = max((v, k) for k, v in mass.items() if k not in Zbar)[1]
        Zbar.add(best)
        new = []
        for c in alive:
            if c[2] == best or c[3] == best:
                o = c[3] if c[2] == best else c[2]
                mass[o] -= (c[1] - c[0])
            else:
                new.append(c)
        alive = new
    print('  greedy-by-mass Z: clean/p1 = %.4f ; long clean cells = %d (%.4f b; NOTES claims >= 0.007 b asymptotically)' % (
        clean_measure(Zbar) / p1, long_clean(Zbar), long_clean(Zbar) / b))
    # greedy by long-cell kills (the quantity NOTES bounds)
    Zbar = set(); alive = [c for c in longc if c[2] != c[3]]
    for _ in range(zc):
        cnt = {}
        for c in alive:
            cnt[c[2]] = cnt.get(c[2], 0) + 1; cnt[c[3]] = cnt.get(c[3], 0) + 1
        cand = [(v, k) for k, v in cnt.items() if k not in Zbar]
        best = max(cand)[1] if cand else next(k for k in range(b) if k not in Zbar)
        Zbar.add(best); alive = [c for c in alive if c[2] != best and c[3] != best]
    print('  greedy-by-long-kills Z: long clean cells = %d (%.4f b), clean/p1 = %.4f' % (
        len(alive), len(alive) / b, clean_measure(Zbar) / p1))

for b in (1000, 10000):
    run(b, adversary=(b <= 1000))
print('max RSS (bytes on macOS):', resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)
