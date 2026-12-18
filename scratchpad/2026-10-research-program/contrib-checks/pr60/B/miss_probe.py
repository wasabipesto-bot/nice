# referee B: which section-4 digits have no collision in the first CAP cube positions; then probe random positions
# of the whole cube window and the band |k - m/16| < 4 sqrt(m) for them.
import sys, os, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from finder import first_collision, setup, cube, hit_high, hit_low
random.seed(1)
i, j, CAP, NR = map(int, sys.argv[1:5]); m = 2 ** i * 3 ** j
for l, rs, hs in ((6, (2, -2), (1, 3, 5)), (9, (1, -1), (1, 2, 4, 5, 7, 8)), (12, (1, -1), (1, 3, 5, 7, 9, 11))):
    for r in rs:
        for h in hs:
            x = h * m // l + r
            for side in ('low', 'high'):
                if first_collision(m, x, side, CAP): continue
                S = setup(m, x); E = S['E']; found = []
                for kind in ('whole', 'band'):
                    for _ in range(NR):
                        if kind == 'whole': k = random.randrange(2, E - 4)
                        else: k = m // 16 + random.randrange(-4 * math.isqrt(m), 4 * math.isqrt(m))
                        if side == 'low': k = -k
                        y = cube(S, k); p = hit_high(S, y) if side == 'high' else hit_low(S, y)
                        if p is not None: found.append((kind, k)); break
                print(f"l={l} r={r:+d} h={h} {side}: no hit in first {CAP}; random probes -> {found}", flush=True)
