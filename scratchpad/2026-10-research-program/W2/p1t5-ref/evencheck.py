# evencheck.py (referee): the report's grandparent route for even i (eventable.G, read-only copy of the author's code,
# run from a copy) with the author's one-cap family bound F replaced by the referee's four-cap LP bound pairs.F_lp.
# Prints, per type, the theta_g-pair sums that are negative at the given q.
import sys
sys.path.insert(0, '.')
import eventable
from pairs import F_lp
def Fnew(i, typ, w, x, y, q):
    d = 1 if typ == 'special' else ('inf' if typ == 'plain' else typ)
    return F_lp(i, d, w, x, y, q)
eventable.F = Fnew
i = int(sys.argv[1]); qs = [int(v) for v in sys.argv[2:]]
for typ in ['special', 2, 3, 4, 'plain']:
    bad = []
    for w in range(0, 2 * i - 5):
        for y in (0, 1):
            vals = [eventable.G(i, typ, w, 0, y, q) + eventable.G(i, typ, w, 1, y, q) for q in qs]
            if any(v < 0 for v in vals): bad.append(((w, y), [float(v) for v in vals]))
    print(f"i={i} type={typ}: pair sums negative at some q in {qs}: {len(bad)} {bad[:4]}", flush=True)
