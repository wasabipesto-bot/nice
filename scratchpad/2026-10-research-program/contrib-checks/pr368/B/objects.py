"""Referee B, PR 368: the Lean objects rebuilt from their definitions, and the inner statements tested.

Definitions followed (as the Lean sources state them):
  height q m x = m (x/m)^q;  graph q m x t = height q m (x+t);  speed q m x t = slope q ((x+t)/m);
  slope q y = q y^(q-1);  depth a = 3/10 (1 + 1/a) + 1/100;  unit = [0,1].
  Long Y F: exists r in unit, (r = 0 or Y r integer), r + depth(F r) <= 1, floor Y constant on [r, r+depth(F r)).
  portion = [x + r, x + r + depth(speed at r)] for the chosen witness r (Classical.choose: EVERY witness tested).
  rise w = [height lo, height hi];  digit w = floor lo;  Fits: 0 <= lo, lo + 1/2 < hi, hi <= digit + 1.
  Cover q B b P Q u v: power q, 0 < b <= B, B/8 <= P, P+1 <= B, 10000 <= bB, v <= b, speed in [2/3,1] on every
    child unit of [u,v), bQ <= height(bP+r), height(bP+r+1) <= bQ + b for r in [u,v)  (scale m = bB).
  kept = {r in [u,v) : r not in D, Long(child r)};  label r = digit(rise(portion r)) - bQ  (natural subtraction).
  Supports Y H: exists s in unit, t in [s,1], Y t <= floor(Y s) + 1 and depth(1/H s) <= Y t - Y s.
  bad p Q B b D 0 b = {s in [0,b) : s in D, Supports(graph p m (bQ+s), speed p m (bQ+s))}.
  both / rejected = kept split by label not in D / in D.
Decisions at integer thresholds are exact (integer powers); the rest at 90 significant digits, and the smallest
margin of every inequality decided in floating decimal is printed (a margin below 1e-60 is reported as a tie).
Usage: python3 objects.py SEED  (prints a summary; mutants are in mutants.py)
"""
import random
import sys
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as Fr
from math import isqrt

getcontext().prec = 90
TIE = Dm(10) ** -60
M = {"min": {}}


def note(key, val):
    d = M["min"]
    if key not in d or val < d[key]:
        d[key] = val


def icbrt(n):
    x = int(round(float(n) ** (1 / 3))) if n.bit_length() < 900 else 1 << (n.bit_length() // 3 + 1)
    while x ** 3 > n:
        x -= 1
    while (x + 1) ** 3 <= n:
        x += 1
    return x


def D(x):
    if isinstance(x, Fr):
        return Dm(x.numerator) / Dm(x.denominator)
    return Dm(x)


def pw(x, q):
    x = D(x)
    if x == 0:
        return Dm(0)
    if q == Fr(3, 2):
        return x * x.sqrt()
    if q == Fr(2, 3):
        c = (x * x) ** (Dm(1) / Dm(3))
        return c
    raise ValueError


def height(q, m, x):
    return D(m) * pw(D(x) / D(m), q)


def slope(q, y):
    y = D(y)
    if q == Fr(3, 2):
        return Dm(3) / 2 * y.sqrt()
    return Dm(2) / 3 / (y ** (Dm(1) / Dm(3)))


def depth(a):
    return Dm(3) / 10 * (1 + 1 / a) + Dm(1) / 100


def inv(q):
    return Fr(1) / q


def floor_height_int(q, m, x):
    """floor(height q m x) for integer x >= 0, exact."""
    if q == Fr(3, 2):
        return isqrt(x ** 3 // m)
    return icbrt(x * x * m)


def height_le_int(q, m, x, L):
    """height q m x <= L exactly for integer x, L >= 0 (x rational allowed as Fraction)."""
    x = Fr(x)
    if q == Fr(3, 2):
        return x ** 3 <= Fr(L) ** 2 * m
    return x ** 2 * m <= Fr(L) ** 3


def height_ge_int(q, m, x, L):
    """L <= height q m x exactly."""
    x = Fr(x)
    if q == Fr(3, 2):
        return Fr(L) ** 2 * m <= x ** 3
    return Fr(L) ** 3 <= x ** 2 * m


def in_band(q, y):
    """2/3 <= slope q y <= 1 exactly, y rational."""
    if q == Fr(3, 2):
        return Fr(16, 81) <= y <= Fr(4, 9)
    return Fr(8, 27) <= y <= 1


WC = {}


def witnesses(q, m, x0):
    key = (q, m, x0)
    if key not in WC:
        WC[key] = _witnesses(q, m, x0)
    return WC[key]


def _witnesses(q, m, x0):
    """All witnesses r of Long(graph q m x0, speed q m x0); returns list of (r, d, n0)."""
    out = []
    y0f = floor_height_int(q, m, x0)
    y1f = floor_height_int(q, m, x0 + 1)
    cands = [(Dm(0), y0f)]
    for n in range(y0f + 1, y1f + 1):
        r = height(inv(q), m, n) - x0  # exact crossing Y(r) = n
        cands.append((r, n))
    for r, n0 in cands:
        F = slope(q, (x0 + r) / D(m))
        d = depth(F)
        g1 = 1 - (r + d)
        if abs(g1) < TIE:
            M.setdefault("ties", []).append(("r+d=1", str(q), m, x0))
        if g1 < 0:
            continue
        # floor constant on [r, r+d)  <=>  x0 + r + d <= height p m (n0+1)
        g2 = height(inv(q), m, n0 + 1) - (x0 + r + d)
        if abs(g2) < TIE:
            M.setdefault("ties", []).append(("end at slow integer", str(q), m, x0))
        if g2 < 0:
            continue
        note("long_end_margin", g2)
        note("long_r_margin", g1)
        out.append((r, d, n0))
    return out


SUPC = {}


def supports_slow(q, m, k, grid=0):
    key = (q, m, k, grid)
    if key not in SUPC:
        SUPC[key] = _supports_slow(q, m, k, grid)
    return SUPC[key]


def _supports_slow(q, m, k, grid=0):
    """Own decision of Supports(graph p m k, speed p m k), p = 1/q, for integer slow origin k.
    Candidate s: 0 and the points where Yslow(s) is an integer (Yslow = fast coordinate).
    For each, best t = min(1, point where Yslow reaches floor+1). Returns (bool, best margin)."""
    p = inv(q)
    Y = lambda t: height(p, m, D(k) + t)
    Hs = lambda t: slope(p, (D(k) + t) / D(m))
    f0 = floor_height_int(p, m, k)
    f1 = floor_height_int(p, m, k + 1)
    cands = [(Dm(0), f0)]
    for n in range(f0 + 1, f1 + 1):
        cands.append((height(q, m, n) - k, n))  # Yslow(s) = n
    if grid:
        for g in range(1, grid):
            s = Dm(g) / grid
            ys = Y(s)
            cands.append((s, int(ys)))
    best = None
    for s, n0 in cands:
        ys = Y(s) if s != 0 else Y(Dm(0))
        y1 = Y(Dm(1))
        top = min(y1, Dm(n0 + 1))
        need = depth(1 / Hs(s))
        marg = top - ys - need
        if best is None or marg > best:
            best = marg
    return best >= 0, best


def build(q, b, B, P, Q, u, v, Dset, allw=True):
    """Check Cover exactly; compute kept with all witnesses, labels, supports; return dict or None if no Cover."""
    m = b * B
    if not (0 < b <= B and Fr(B, 8) <= P and P + 1 <= B and 10000 <= m and v <= b and u <= v):
        return None
    for r in range(u, v):
        x0 = b * P + r
        if not (in_band(q, Fr(x0, m)) and in_band(q, Fr(x0 + 1, m))):
            return None
        if not height_ge_int(q, m, x0, b * Q):
            return None
        if not height_le_int(q, m, x0 + 1, b * Q + b):
            return None
    res = {"kept": {}, "long": {}}
    for r in range(u, v):
        x0 = b * P + r
        ws = witnesses(q, m, x0)
        if len(ws) > 1:
            M.setdefault("multi", []).append((str(q), m, x0, len(ws)))
        if ws:
            res["long"][r] = ws
            if r not in Dset:
                res["kept"][r] = ws
    return res


def build_nocover(q, b, B, P, u, v, Dset):
    """kept children (long, fast index not in D) with their witnesses, no Cover check (for mutants)."""
    m = b * B
    out = {}
    for r in range(u, v):
        ws = witnesses(q, m, b * P + r)
        if ws and r not in Dset:
            out[r] = ws
    return out


def check_instance(q, b, B, P, Q, u, v, Dset, tag):
    m = b * B
    res = build(q, b, B, P, Q, u, v, Dset)
    if res is None:
        return None
    fails = []
    labs = {}
    for r, ws in res["kept"].items():
        labs[r] = []
        x0 = b * P + r
        for (r0, d, n0) in ws:
            lo, hi = D(x0) + r0, D(x0) + r0 + d
            slo, shi = height(q, m, lo), height(q, m, hi)
            # Fits of fast and slow spans (Inside, from 360, re-evaluated here)
            note("fast_width_minus_half", hi - lo - Dm(1) / 2)
            note("slow_width_minus_half", shi - slo - Dm(1) / 2)
            dig = n0  # floor of slow.lo (exact: n0 is the floor at the witness)
            if shi > dig + 1 + TIE or lo < x0 or hi > x0 + 1 + TIE:
                fails.append(("Inside", r))
            digit_fast = x0  # floor(lo) with x0 <= lo < x0+1
            lab = dig - b * Q if dig >= b * Q else 0
            # label_spec
            if not (dig == b * Q + lab and lab < b):
                fails.append(("label_spec", r, dig, b * Q))
            labs[r].append((lab, dig, lo, hi, slo, shi))
            # floors: sample points of the half-open spans
            for frac in (Dm(10) ** -30, Dm(1) / 3, Dm(999999) / 1000000):
                x = lo + (hi - lo) * frac
                y = slo + (shi - slo) * frac
                if int(x) != b * P + r or int(y) != b * Q + lab:
                    fails.append(("floors", r, frac))
            # witness: Supports on the full slow unit bQ+label, own decision
            ok, marg = supports_slow(q, m, b * Q + lab)
            note("supports_margin_at_label", marg)
            if not ok:
                fails.append(("witness", r, lab, str(marg)))
    # ordered / injective for every choice of witness
    rs = sorted(labs)
    for i in range(len(rs)):
        for j in range(i + 1, len(rs)):
            for li in labs[rs[i]]:
                for lj in labs[rs[j]]:
                    if not li[0] < lj[0]:
                        fails.append(("ordered", rs[i], rs[j]))
    # both / rejected / bad with each choice of witness = first (witness unique in practice)
    lab1 = {r: labs[r][0][0] for r in rs}
    both = [r for r in rs if lab1[r] not in Dset]
    rej = [r for r in rs if lab1[r] in Dset]
    badset = [s for s in range(0, b) if s in Dset and supports_slow(q, m, b * Q + s)[0]]
    if not set(lab1[r] for r in rej) <= set(badset):
        fails.append(("charge-image",))
    if not len(rej) <= len(badset):
        fails.append(("charge", len(rej), len(badset)))
    if not len(rs) - len(badset) <= len(both):
        fails.append(("count",))
    return dict(tag=tag, q=str(q), b=b, B=B, P=P, Q=Q, u=u, v=v, nD=len(Dset), kept=len(rs),
                long=len(res["long"]), both=len(both), rejected=len(rej), bad=len(badset), fails=fails,
                labels=lab1)


def covered_cuts(q, b, B, P):
    """For fast parent P, the maximal cuts [u,v) covered by one slow parent Q (exact)."""
    m = b * B
    out = []
    r = 0
    while r < b:
        x0 = b * P + r
        Q = floor_height_int(q, m, x0) // b
        v = r
        while v < b and height_le_int(q, m, b * P + v + 1, b * Q + b):
            v += 1
        if v > r:
            out.append((Q, r, v))
            r = v
        else:
            r += 1
    return out


def parents(q, b, B):
    m = b * B
    ok = []
    for P in range((B + 7) // 8, B):
        if in_band(q, Fr(b * P, m)) and in_band(q, Fr(b * P + b, m)):
            ok.append(P)
    return ok


def masks(b, rng, labels):
    L = sorted(set(labels))
    k = (3 * b) // 10
    out = [("empty", set()), ("random", set(rng.sample(range(b), k))),
           ("labels", set(L[:k])), ("every3", set(list(range(0, b, 3))[:k])),
           ("low", set(range(k))), ("high", set(range(b - k, b)))]
    return out


if __name__ == "__main__":
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    rng = random.Random(seed)
    configs = [(100, 100), (216, 216), (100, 400), (10, 1000), (50, 200), (40, 250)]
    tot = {"instances": 0, "kept": 0, "rejected": 0, "bad": 0, "fails": 0}
    for (b, B) in configs:
        for q in (Fr(3, 2), Fr(2, 3)):
            Ps = parents(q, b, B)
            if not Ps:
                print("no parents", q, b, B)
                continue
            for P in sorted(rng.sample(Ps, min(6, len(Ps)))) + [Ps[0], Ps[-1]]:
                for (Q, u, v) in covered_cuts(q, b, B, P):
                    # maximal cut and a clipped sub-cut
                    subs = [(u, v)]
                    if v - u > 4:
                        a1 = rng.randrange(u, (u + v) // 2)
                        a2 = rng.randrange((u + v) // 2 + 1, v + 1)
                        subs.append((a1, a2))
                    base = check_instance(q, b, B, P, Q, u, v, set(), "base")
                    if base is None:
                        continue
                    for (uu, vv) in subs:
                        for name, Ds in masks(b, rng, base["labels"].values()):
                            r = check_instance(q, b, B, P, Q, uu, vv, Ds, name)
                            if r is None:
                                continue
                            tot["instances"] += 1
                            tot["kept"] += r["kept"]
                            tot["rejected"] += r["rejected"]
                            tot["bad"] += r["bad"]
                            if r["fails"]:
                                tot["fails"] += 1
                                print("FAIL", {k: r[k] for k in r if k != "labels"})
            print("done", str(q), b, B, tot, flush=True)
    print("TOTAL", tot)
    print("multi-witness units", len(M.get("multi", [])), M.get("multi", [])[:5])
    print("ties", len(M.get("ties", [])), M.get("ties", [])[:5])
    for k2, v2 in sorted(M["min"].items()):
        print("min", k2, "%.6e" % v2)
