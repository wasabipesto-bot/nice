# lpmine.py (W2/P1T level 5): author's own check of the referee's four-cap thresholds (REFEREE-P1T5.md 3b).
# Family bound V(q) = min sum_p v_p m_p over m = (m00, m01, m10, m11) >= 0 with q - E <= sum m <= q and the four
# Lemma-8 caps (each Pi2 value, each Pi3 value <= A = (q+1)/2), solved exactly by vertex enumeration (eventable.lpmin);
# min(V, 0) for special r0 with x = y. v_p = Lb - 2i from oddtable.Lb. For each odd i and candidate Q it reports whether
# at Q: every family's V is nondecreasing (V(Q+1) >= V(Q)) and every theta-pair sum is >= 0, and the same at Q - 1.
import sys
from fractions import Fraction as Fr
sys.path.insert(0, '.')
from oddtable import Lb
from eventable import lpmin
def V(i, typ, w, x, y, q):
    ev = 2*(i - 1) - w
    E = (ev if x == 0 else w) + (ev if y == 0 else w) + (1 if (x == y and typ != 'special') else 0)
    o = w + x + y
    v = {p: Lb(i, o, p, typ) - 2*i for p in ('00', '11', 'mix')}
    val = lpmin([v['00'], v['mix'], v['mix'], v['11']], q, E)
    if typ == 'special' and x == y: val = min(val, Fr(0))
    return val
def prop(i, Q):
    bad = []
    for typ in ['plain', 'special'] + list(range(2, 2*i)):
        for w in range(0, 2*i - 3):
            for y in (0, 1):
                a0, a1 = V(i, typ, w, 0, y, Q), V(i, typ, w, 1, y, Q)
                b0, b1 = V(i, typ, w, 0, y, Q + 1), V(i, typ, w, 1, y, Q + 1)
                if b0 < a0 or b1 < a1 or a0 + a1 < 0: bad.append((typ, w, y, float(a0 + a1)))
    return bad
for arg in sys.argv[1:]:
    i, Q = map(int, arg.split(':'))
    bq, bq1 = prop(i, Q), prop(i, Q - 1)
    print(f"i={i}: property at Q={Q}: {'holds' if not bq else 'FAILS ' + str(bq[:5])}; at Q-1={Q-1}: {'holds' if not bq1 else 'fails, e.g. ' + str(bq1[:6])}")
    sys.stdout.flush()
