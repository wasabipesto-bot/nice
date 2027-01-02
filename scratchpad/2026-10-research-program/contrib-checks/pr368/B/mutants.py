"""Referee B, PR 368: changes that must fail, evaluated on the objects of objects.py (own code).

M1  Cover without `low` (slow parent index raised by one): label_spec / injective must fail.
M2  Cover without `high` (slow parent index lowered by one): label < b and charge must fail.
M3  Supports tested on graph q (no inversion of the power) at the label: charge must fail.
M4  Supports tested at scale B instead of bB: charge must fail.
M5  count with all long children (fast mask dropped) in place of kept: must fail.
M6  bad restricted to slow units wholly inside the image of the cut: charge must fail.
M7  Supports tested on the slow unit CLIPPED to the image of the fast cut: expected to hold (room).
M8  Fits with a weak half width (lo + 1/2 <= hi): `ordered` must fail on spans (abstract).
M9  floor containment on the closed span [lo, hi]: must fail on a span with hi = digit + 1 (abstract).
M10 Supports with depth(1/H) + 1/100 (required length tightened): fails or room, decided by data.
M11 Supports with depth(H) in place of depth(1/H) (slope not inverted): weaker, expected room.
"""
import random
import sys
from decimal import Decimal as Dm
from fractions import Fraction as Fr

import objects as O


def supp_mut(q, m, k, kind, clip=None):
    """Mutant Supports decisions for slow origin k at scale m."""
    p = O.inv(q)
    if kind == "noinv":
        Y = lambda t: O.height(q, m, Dm(k) + t)
        Hs = lambda t: O.slope(q, (Dm(k) + t) / Dm(m))
        crossing = lambda n: O.height(p, m, n) - k
    elif kind == "scaleB":
        mm = m  # caller passes B as m for this mutant
        Y = lambda t: O.height(p, mm, Dm(k) + t)
        Hs = lambda t: O.slope(p, (Dm(k) + t) / Dm(mm))
        crossing = lambda n: O.height(q, mm, n) - k
    else:
        Y = lambda t: O.height(p, m, Dm(k) + t)
        Hs = lambda t: O.slope(p, (Dm(k) + t) / Dm(m))
        crossing = lambda n: O.height(q, m, n) - k
    if kind == "tight":
        need = lambda s: O.depth(1 / Hs(s)) + Dm(1) / 100
    elif kind == "noinvslope":
        need = lambda s: O.depth(Hs(s))
    else:
        need = lambda s: O.depth(1 / Hs(s))
    lo_t, hi_t = (Dm(0), Dm(1)) if clip is None else clip
    if hi_t < lo_t:
        return False, None
    ylo, yhi = Y(lo_t), Y(hi_t)
    f0 = int(ylo)
    cands = [(lo_t, f0)]
    n = f0 + 1
    while n <= yhi:
        s = crossing(n)
        if lo_t <= s <= hi_t:
            cands.append((s, n))
        n += 1
    best = None
    for s, n0 in cands:
        top = min(yhi, Dm(n0 + 1))
        mg = top - Y(s) - need(s)
        best = mg if best is None or mg > best else best
    return best >= 0, best


def main(seed):
    rng = random.Random(seed)
    out = {}
    ex = {}

    def hit(name, ok_fail, inst):
        out.setdefault(name, [0, 0])
        out[name][0 if ok_fail else 1] += 1
        if ok_fail and name not in ex:
            ex[name] = inst

    configs = [(100, 100), (216, 216), (100, 400), (50, 200)]
    for (b, B) in configs:
        m = b * B
        for q in (Fr(3, 2), Fr(2, 3)):
            Ps = O.parents(q, b, B)
            for P in sorted(rng.sample(Ps, min(5, len(Ps)))):
                for (Q, u, v) in O.covered_cuts(q, b, B, P):
                    base = O.check_instance(q, b, B, P, Q, u, v, set(), "base")
                    if base is None or base["kept"] < 2:
                        continue
                    labs = base["labels"]
                    inst = dict(q=str(q), b=b, B=B, P=P, Q=Q, u=u, v=v)
                    # M1: Q+1, Lean natural subtraction
                    r1 = O.build(q, b, B, P, Q + 1, u, v, set())
                    # Cover.low fails for Q+1 (build returns None); evaluate labels without the check
                    labs1, digs1 = {}, {}
                    for r, ws in O.build_nocover(q, b, B, P, u, v, set()).items():
                        digs1[r] = ws[0][2]
                        labs1[r] = max(digs1[r] - b * (Q + 1), 0)
                    spec_fail = any(digs1[r] != b * (Q + 1) + labs1[r] for r in labs1)
                    inj_fail = len(set(labs1.values())) < len(labs1)
                    hit("M1 drop Cover.low", (r1 is None) and (spec_fail or inj_fail),
                        dict(inst, Qm=Q + 1, labels=sorted(set(labs1.values()))[:5]))
                    # M2: Q-1
                    if Q >= 1:
                        labs2 = {r: l + b for r, l in labs.items()}
                        Dm2 = set(sorted(labs2.values())[: (3 * b) // 10])
                        rej = [r for r in labs2 if labs2[r] in Dm2]
                        bad2 = [s for s in range(b) if s in Dm2]
                        hit("M2 drop Cover.high", any(l >= b for l in labs2.values()) and len(rej) > len(bad2),
                            dict(inst, Qm=Q - 1, rejected=len(rej), bad=len(bad2)))
                    # M3/M4/M10/M11 on each kept child's label
                    for name, kind, mm in (("M3 no inversion of the power", "noinv", m),
                                           ("M4 scale B not bB", "scaleB", B),
                                           ("M10 depth + 1/100", "tight", m),
                                           ("M11 depth(H) not depth(1/H)", "noinvslope", m)):
                        nf = 0
                        for r, l in labs.items():
                            ok, mg = supp_mut(q, mm, b * Q + l, kind)
                            nf += (not ok)
                        # with D = all labels, rejected = all kept; mutant bad = supporting labels only
                        hit(name, nf > 0, dict(inst, kept=len(labs), failing_units=nf))
                    # M5: long instead of kept, D = fast indices of the long children (first 3b/10)
                    longs = sorted(O.build(q, b, B, P, Q, u, v, set())["long"])
                    Dm5 = set(longs[: (3 * b) // 10])
                    r5 = O.check_instance(q, b, B, P, Q, u, v, Dm5, "M5")
                    hit("M5 long in place of kept", len(longs) - r5["bad"] > r5["both"],
                        dict(inst, long=len(longs), bad=r5["bad"], both=r5["both"]))
                    # M6: bad restricted to slow units wholly inside [height(bP+u), height(bP+v)]
                    Dm6 = set(labs.values())
                    if len(Dm6) <= (3 * b) // 10 or True:
                        inside = [s for s in range(b) if s in Dm6 and O.supports_slow(q, m, b * Q + s)[0]
                                  and O.height_le_int(q, m, b * P + u, b * Q + s)
                                  and O.height_ge_int(q, m, b * P + v, b * Q + s + 1)]
                        hit("M6 bad on slow units wholly inside the cut's image", len(labs) > len(inside),
                            dict(inst, rejected=len(labs), bad_inside=len(inside), nD=len(Dm6)))
                    # M7: clipped test; sub-cuts too
                    cuts = [(u, v)]
                    if v - u > 4:
                        cuts.append((rng.randrange(u, (u + v) // 2), rng.randrange((u + v) // 2 + 1, v + 1)))
                    for (uu, vv) in cuts:
                        rr = O.check_instance(q, b, B, P, Q, uu, vv, set(), "sub")
                        lo_img, hi_img = O.height(q, m, b * P + uu), O.height(q, m, b * P + vv)
                        nf = 0
                        for r, l in rr["labels"].items():
                            k = b * Q + l
                            # slow offsets of the slow unit that lie in the image of the cut
                            clip = (max(Dm(0), lo_img - k), min(Dm(1), hi_img - k))
                            ok, mg = supp_mut(q, m, k, "clip", clip)
                            nf += (not ok)
                        hit("M7 clipped support test", nf > 0, dict(inst, u=uu, v=vv, failing=nf))
        print("done", b, B, {k: v for k, v in out.items()}, flush=True)
    # M8, M9 abstract spans (exact rationals)
    s, t = (Fr(0), Fr(1, 2)), (Fr(1, 2), Fr(1))
    fits_weak = lambda w: 0 <= w[0] and w[0] + Fr(1, 2) <= w[1] and w[1] <= int(w[0]) + 1
    hit("M8 weak half width breaks ordered", fits_weak(s) and fits_weak(t) and s[1] <= t[0] and not int(s[0]) < int(t[0]),
        dict(s=str(s), t=str(t)))
    w = (Fr(3, 10), Fr(1))
    fits = lambda w: 0 <= w[0] and w[0] + Fr(1, 2) < w[1] and w[1] <= int(w[0]) + 1
    hit("M9 closed floor containment", fits(w) and int(w[1]) != int(w[0]), dict(w=str(w)))
    print("RESULTS (name: [instances where the change fails, instances where it holds])")
    for k in sorted(out):
        print(k, out[k], "example:", ex.get(k))


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 7)
