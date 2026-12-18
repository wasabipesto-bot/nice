# referee B, PR 60: exact modular-digit tests at real family members m = 2^i 3^j >= 1e16.
# For each m: (a) the 30 digits x = h*m/l + r of PROOF §4 (l, r, h as in its table), both ends;
# (b) the 12 digits x = 3y, y^3 = +-1 (mod m/6) of claim (1), both ends; (c) random digits of each class, both ends.
# A "hit" is a square-cube collision inside the window (finder.py): that end is < E. Prints one line per m.
import sys, os, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from finder import first_collision, setup, cube, hit_high, hit_low
CAP_A = int(sys.argv[2]) if len(sys.argv) > 2 else 200000
CAP_B = int(sys.argv[3]) if len(sys.argv) > 3 else 20000
NR = int(sys.argv[4]) if len(sys.argv) > 4 else 20000
pairs = [tuple(map(int, p.split(','))) for p in sys.argv[1].split(';')]
random.seed(60)
def special_digits(m):
    i3 = m // 6; out = []
    # y^3 = +-1 mod m/6 = 2^(i-1) 3^(j-1): y = +-1 mod 2^(i-1); y = +-c mod 3^(j-1) with c^3 = 1
    i, j = (m & -m).bit_length() - 1, 0
    t = m
    while t % 3 == 0: t //= 3; j += 1
    P2, P3 = 2 ** (i - 1), 3 ** (j - 1)
    roots3 = [1, 1 + P3 // 3, 1 + 2 * P3 // 3]
    for sg in (1, -1):
        for c in roots3:
            y0 = ((sg % P2) * P3 * pow(P3, -1, P2) + (sg * c % P3) * P2 * pow(P2, -1, P3)) % (P2 * P3)
            assert pow(y0, 3, P2 * P3) == sg % (P2 * P3)
            for y in (y0, y0 + P2 * P3):
                if 3 * y < m: out.append(3 * y)
    return sorted(set(out))
def sec4_digits(m):
    out = []
    for l, rs, hs in ((6, (2, -2), (1, 3, 5)), (9, (1, -1), (1, 2, 4, 5, 7, 8)), (12, (1, -1), (1, 3, 5, 7, 9, 11))):
        for r in rs:
            for h in hs: out.append(h * m // l + r)
    return out
def rand_digit(m, cls):
    while True:
        x = random.randrange(2, m - 1); g = math.gcd(x * x, m)
        if (cls == 1 and g == 1) or (cls == 4 and g == 4) or (cls == 8 and g == 8) or (cls == 9 and g == 9) or \
           (cls == 12 and g >= 12): return x
for (i, j) in pairs:
    m = 2 ** i * 3 ** j; E = -(-888 * m // 10000)
    res = {}
    for name, xs, cap in (('sec4', sec4_digits(m), CAP_A), ('special', special_digits(m), CAP_B),
                          ('rand', [rand_digit(m, c) for c in ((1, 4, 8, 9, 12) if i == 3 else (1, 4, 9, 12)) for _ in range(3)], CAP_A)):
        n = ok = 0; kmax = 0; miss = []; nprobe = 0
        for x in xs:
            for side in ('low', 'high'):
                n += 1; h = first_collision(m, x, side, cap)
                if h: ok += 1; kmax = max(kmax, abs(h[0])); continue
                S = setup(m, x); got = None
                for t_ in range(NR):
                    k = random.randrange(2, E - 4) if t_ % 2 == 0 else m // 16 + random.randrange(-4 * math.isqrt(m), 4 * math.isqrt(m))
                    if side == 'low': k = -k
                    y = cube(S, k); p = hit_high(S, y) if side == 'high' else hit_low(S, y)
                    if p is not None: got = k; break
                if got is not None: ok += 1; nprobe += 1
                else:
                    miss.append((x % 1000, side))
                    if name == 'rand': print(f'   MISS rand m={m} x={x} g={math.gcd(x*x, m)} side={side}', flush=True)
        res[name] = f"{ok}/{n} hit ({nprobe} by random probes), max|k| first-scan {kmax}" + (f", NO HIT (cap {cap} + {NR} probes): {len(miss)}" if miss else "")
    print(f"i={i} j={j} m={m:.3e}: " + " | ".join(f"{k}: {v}" for k, v in res.items()), flush=True)
