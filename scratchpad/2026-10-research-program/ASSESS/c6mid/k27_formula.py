# C6-MIDDLE kill test, k = 27, formula side (light; ivory). Uses C6A's library (union2) and F6X's check (P, routes).
# Reports: F6X families at k = 27 (disjoint-sum cardinalities), the exact union G with windows 9/6 and 12/8,
# and the number of intervals the certificate needs (cube pieces before/after merging; square lane hole-intervals).
import sys, os, time
R = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
sys.path.insert(0, os.path.join(R, 'C6A')); sys.path.insert(0, os.path.join(R, 'F6X'))
from c6a_lib import setup
import union, union2
import f6x_check as F

k = 27; b = 1 << k; T = 3 * b // 4
q = F.P(k)
print("F6A params at 27: m=%d s=%d E=%d V=%d a=%d c=%d v0=%d" % (q.m, q.s, q.E, q.V, q.a, q.c, q.v0))
print("Side:", {n: v for n, v in q.side().items() if not v}, " Big fails:", [n for n, v in q.big().items() if not v], " HeadOK:", q.head())
Rt = F.routes(q)
for name in ('Gset', 'A0', 'A', 'B'):
    v = Rt[name]; print("  route %-5s %11d = %.5f b  4*size-3b = %d" % (name, v, v / b, 4 * v - 3 * b))
P = setup(k, 8, a_num=16, c_num=28, den=360)
print("C6A params: m=%d s=%d E=%d V=%d a=%d c=%d v0=%d" % (P['m'], P['s'], P['E'], P['V'], P['a'], P['c'], P['v0']))
for (w2, w3) in ((6, 9), (8, 12)):
    t0 = time.time()
    cp, ncube, _ = union.cube_pieces(P, w3)
    m0 = union.merge(union.to_index_intervals(cp, 0)); m1 = union.merge(union.to_index_intervals(cp, 1))
    r = union2.gap_union_fast(P, w2, w3)
    lanes = union2.square_lanes(P, w2)
    nhole_iv = 0
    for (h_, Y, n, holes) in lanes:
        hs = sorted(holes); groups = 1 + sum(1 for x, y in zip(hs, hs[1:]) if y != x + 1)
        nhole_iv += n * groups
    print("windows sq/cube %d/%d: G=%d = %.6f b, margin 4G-3b=%d (G-3b/4=%d = %.5f b); |S|=%d |C|=%d |S^C|=%d; "
          "cube pieces %d (merged parity intervals %d + %d); square: 6 lanes, %d hole-runs (as plain intervals ~%d); %.1fs"
          % (w2, w3, r['G'], r['G'] / b, 4 * r['G'] - 3 * b, r['G'] - T, (r['G'] - T) / b, r['S'], r['C'], r['inter'],
             len(cp), len(m0), len(m1), nhole_iv, nhole_iv + 6, time.time() - t0))
