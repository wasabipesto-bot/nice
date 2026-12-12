"""T3: for candidate words (CAND lines b a c u v), list where repeated digit values sit (segment labels)."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import digits
from collections import Counter, defaultdict
def seglabel(pos, exps):
    e = max(x for x in exps if x <= pos)
    return e, pos - e
lines = [l.split() for l in open(sys.argv[1]) if l.startswith('CAND')]
minb = int(sys.argv[2])
for p in lines:
    b, a, c, u, v = map(int, p[1:6])
    if b < minb: continue
    m = b - 1; L = u + v
    n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
    d2 = digits(n * n, b); d3 = digits(n ** 3, b)
    def nm(e):
        # name exponent as i*L + j*v
        for i in range(4):
            for j in range(-3, 4):
                if i * L + j * v == e and e >= 0: return f"{i}L{'+' if j>=0 else ''}{j}v" if i else f"{j}v"
        return str(e)
    E2 = sorted({0, v, 2 * v, L, L + v, 2 * L}); E3 = sorted({0, v, 2 * v, 3 * v, L, L + v, L + 2 * v, 2 * L, 2 * L + v, 3 * L})
    where = defaultdict(list)
    for i, x in enumerate(d2): where[x].append(('sq',) + seglabel(i, E2))
    for i, x in enumerate(d3): where[x].append(('cu',) + seglabel(i, E3))
    types = Counter()
    for x, w in where.items():
        if len(w) > 1:
            types[tuple(sorted(f"{t}[{nm(e)}]" for t, e, o in w))] += 1
    rep = sum(len(w) - 1 for w in where.values())
    a_lab = 'm-2' if a == m - 2 else a; c_lab = 'm-2' if c == m - 2 else c
    print(f"b={b} m%8={m%8} a={a_lab} c={c_lab} u={u} v={v} repeats={rep} missing={b-len(where)}")
    for t, k in types.most_common(6):
        print("    ", k, ' & '.join(t))
