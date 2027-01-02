"""Referee A, pull request 372: Trim, Cover, reference, child portions, and mutants, exactly.

Run: python3 test_a.py   (imports geom.py from the same folder)
"""
from fractions import Fraction as Fr
from math import floor, ceil
from collections import Counter
from geom import (slope_bracket, band_ok, depth, hcmp, hfloor, is_portion, cover_fail)

Q32, Q23 = Fr(3, 2), Fr(2, 3)
SCALES = [(100, 100), (2500, 4), (1000, 10), (1000, 37), (1000, 1000), (500, 37), (300, 64), (250, 40),
          (10007, 5)]
C = Counter()
room = {}          # smallest (v-u) - (b*dU - 2) per power
examples = {}


def note(key, val):
    if key not in examples:
        examples[key] = val


def portions(q, B, b):
    lo_s, hi_s = (Fr(16, 81), Fr(4, 9)) if q == Q32 else (Fr(8, 27), Fr(1))
    Pmin, Pmax = ceil(max(lo_s * B, Fr(B, 8))), floor(hi_s * B) - 1
    step = max(1, (Pmax - Pmin) // 20)
    Ps = list(range(Pmin, Pmax + 1, step)) + [Pmax]
    xs_extra = []
    if B == 1000:   # slow ties: G_B(x) an integer and the slope rational
        xs_extra = [250, 360] if q == Q32 else [343, 512, 729]
    for P in sorted(set(Ps + xs_extra)):
        if not (Fr(B, 8) <= P and P + 1 <= B):
            continue
        xs = [Fr(P), Fr(P) + Fr(1, b), Fr(P) + Fr(1, 7 * b), Fr(P) + Fr(max(1, b // 5), b) + Fr(1, 1000 * b)]
        for x in xs:
            if x - P > Fr(24, 100):
                continue
            s = x / B
            if not band_ok(q, s):
                continue
            aL, aU = slope_bracket(q, s)
            dL, dU = depth(aU), depth(aL)
            Q = hfloor(q, B, x)
            ys = [x + dU, Fr(P + 1), Fr(P) + Fr(ceil(b * (x + dU - P)), b), x + dU + Fr(1, 997 * b)]
            for y in ys:
                if is_portion(q, B, P, Q, x, y, dU):
                    yield P, Q, x, y, dL, dU


def run():
    for q in (Q32, Q23):
        for (B, b) in SCALES:
            assert 4 <= b <= B and b * B >= 10000
            print("scale", str(q), B, b, "portions so far", C[(str(q), "portions")], flush=True)
            for P, Q, x, y, dL, dU in portions(q, B, b):
                C[(str(q), "portions")] += 1
                X, Y = b * (x - P), b * (y - P)
                u, v = ceil(X), floor(Y)
                # Trim
                assert 0 <= u <= v <= b
                assert b * x <= b * P + u and b * P + v <= b * y
                assert 0 <= u - X < 1 and 0 <= Y - v < 1          # each loss < 1, zero at a tie
                assert v - u > b * (y - x) - 2                     # strict, with the actual length
                ln = (v - u) >= b * dU - 2
                assert ln, (q, B, b, P, x, y)                      # Trim.length decided true
                r0 = (v - u) - (b * dU - 2)
                if str(q) not in room or r0 < room[str(q)][0]:
                    room[str(q)] = (r0, B, b, P, x, y)
                C[(str(q), "tie_left")] += X == u
                C[(str(q), "tie_right")] += Y == v
                C[(str(q), "tie_both")] += X == u and Y == v
                C[(str(q), "slow_tie")] += hcmp(q, B, x, Q) == 0
                # Cover (Row: b <= B, B/8 <= P, P+1 <= B checked in portions(); size asserted above)
                fails = cover_fail(q, B, b, P, Q, u, v)
                assert not fails, (q, B, b, P, x, y, fails[:3])
                C[(str(q), "cover_ok")] += 1
                # reference: x/B in [P/B,(P+1)/B], (x/B)^q in [Q/B,(Q+1)/B]  <=>  Q <= G(x) <= Q+1
                assert P <= x <= P + 1 and hcmp(q, B, x, Q) >= 0 and hcmp(q, B, x, Q + 1) <= 0
                # mutant M2: constant -2 tightened to -1
                if (v - u) < b * dL - 1:
                    C[(str(q), "M2_minus1_fails")] += 1
                    note(("M2", str(q)), (B, b, P, str(x), str(y), u, v, float(b * dL - 1)))
                # mutant M3: b = 1, 2, 3 instead of b >= 4
                for bb in (1, 2, 3):
                    uu, vv = ceil(bb * (x - P)), floor(bb * (y - P))
                    if not (uu <= vv):
                        C[(str(q), "M3_b%d_order_fails" % bb)] += 1
                        note(("M3", bb, str(q)), (B, P, str(x), str(y), uu, vv))
                    elif not ((vv - uu) >= bb * dU - 2):
                        C[(str(q), "M3_b%d_length_fails" % bb)] += 1
                # mutant M1: outward rounding
                uo, vo = floor(X), ceil(Y)
                if (uo, vo) != (u, v):
                    C[(str(q), "outward_differs")] += 1
                    tl = b * x <= b * P + uo and b * P + vo <= b * y
                    C[(str(q), "outward_trim_holds")] += tl
                    fo = cover_fail(q, B, b, P, Q, uo, vo)
                    kinds = sorted({f if isinstance(f, str) else f[0] for f in fo})
                    C[(str(q), "outward_cover_fails:" + ",".join(kinds))] += 1
                # children with the witness offset 0 (left end of the unit)
                rs = range(u, v) if v - u <= 40 else sorted({u, u + 1, (u + v) // 2, v - 2, v - 1})
                m_ = b * B
                for r in rs:
                    Xc = b * P + r
                    mlab = hfloor(q, m_, Xc)
                    aL, aU = slope_bracket(q, Fr(Xc, m_))
                    cL, cU = depth(aU), depth(aL)
                    if hcmp(q, m_, Xc + cU, mlab + 1) <= 0:
                        C[(str(q), "child_long0")] += 1
                        ok = (is_portion(q, m_, b * P + r, mlab, Fr(Xc), Xc + cU, cU)
                              and Xc + cU <= Xc + 1 and b * x <= Xc and Xc + cU <= b * y
                              and 0 <= mlab - b * Q < b and r < b)
                        assert ok, (q, B, b, P, x, y, r)
                    elif hcmp(q, m_, Xc + cL, mlab + 1) > 0:
                        C[(str(q), "child_not_long0")] += 1
                    else:
                        C[(str(q), "child_undecided")] += 1
    # M4: Portion.slopes required only at the left end
    q, B, b, P = Q32, 1000, 10, 444
    x = Fr(444); aL, aU = slope_bracket(q, x / B); y = x + depth(aL)
    Q = hfloor(q, B, x)
    print("M4 (slope only at left end): q=3/2 B=1000 b=10 P=444 x=444 y=%s Q=%d; band at y: %s; G(y)<=Q+1: %s"
          % (float(y), Q, band_ok(q, y / B), hcmp(q, B, y, Q + 1) <= 0))
    u, v = ceil(b * (x - P)), floor(b * (y - P))
    print("   Cover failures:", cover_fail(q, B, b, P, Q, u, v)[:4])
    # M5: drop the top condition G(y) <= Q+1
    q, B, b = Q23, 1000, 10
    for P in range(400, 1000):
        x = Fr(P); aL, aU = slope_bracket(q, x / B); y = x + depth(aL)
        Q = hfloor(q, B, x)
        if hcmp(q, B, y, Q + 1) > 0 and band_ok(q, y / B):
            u, v = ceil(b * (x - P)), floor(b * (y - P))
            print("M5 (no top condition): q=2/3 B=1000 b=10 P=%d x=%d y=%s Q=%d; Cover failures: %s"
                  % (P, P, float(y), Q, cover_fail(q, B, b, P, Q, u, v)[:4]))
            break
    for k in sorted(C):
        print(k, C[k])
    for k in room:
        r0, B, b, P, x, y = room[k]
        print("least room in Trim.length, q=%s: %s (B=%d b=%d P=%d x=%s y=%s)" % (k, float(r0), B, b, P, x, y))
    for k in sorted(examples, key=str):
        print("example", k, examples[k])


if __name__ == "__main__":
    run()
