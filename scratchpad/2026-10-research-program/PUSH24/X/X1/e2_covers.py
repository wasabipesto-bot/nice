"""X1 E2: can a lattice call that covers MANY window values at once beat the digit tree?  Exact, small bases.

Setting (the join): a top T (t digits) and a bottom R (r digits) whose certified digits are distinct; the gap
x (g digits) is unknown, n = T*b^(g+r) + x*b^r + R.  U = the digits certified by the two ends.

Baseline (exact): the digit tree on x, from the bottom (low digits of n^2, n^3) or from the top (leading digits),
whichever is cheaper for that pair.  Cost = nodes generated (every child of a survivor, leaves included).

Lattice-type methods, every call at UNIT cost (generous: a lattice call costs at least one reduction):
  window = w consecutive uncertified output digits of n^2 or n^3; V(x) = its value; allowed = digits pairwise
  distinct and not in U.  A call returns every x with V(x) in a set K.  Cost = #calls + #x returned (each returned
  x is then checked like a tree leaf).  Two families of K:
  (I) intervals of V (convex in the 1-D lattice of window values): the cover chosen from U alone, merging two
      allowed runs whenever the gap between them holds less than one expected x (gap * X / b^w < 1): optimal in
      expectation for interval covers.
  (B) digit boxes: each window digit in a run of A = complement of U (distinctness relaxed); per position choose
      'constrained by runs' or 'free', best subset.
  Hybrid (D1's internal nodes, generalised): run the bottom tree to depth d, then cover the remaining g - d digits
  at every surviving node; best d.
All per-pair choices (window, d) are taken as the minimum over the options (oracle choice: generous again).
"""
import random
import sys
from functools import lru_cache


def digits(v, b):
    out = []
    while v:
        out.append(v % b)
        v //= b
    return out  # little-endian


def nice_range(b):
    lo = None
    hi = None
    n = 1
    # find the n-range with len(n^2) + len(n^3) == b by bisection on monotone total length
    def tot(n):
        return len(digits(n * n, b)) + len(digits(n ** 3, b))
    a, c = 1, b ** b
    while a < c:
        m = (a + c) // 2
        if tot(m) < b:
            a = m + 1
        else:
            c = m
    lo = a
    a, c = lo, b ** b
    while a < c:
        m = (a + c) // 2
        if tot(m) <= b:
            a = m + 1
        else:
            c = m
    hi = a
    return lo, hi


def common_top(a, c, b):
    """number of leading digits shared by a and c (equal length required); returns (count, digits-big-endian)."""
    da, dc = digits(a, b)[::-1], digits(c, b)[::-1]
    if len(da) != len(dc):
        return 0, []
    k = 0
    while k < len(da) and da[k] == dc[k]:
        k += 1
    return k, da[:k]


class Ends:
    def __init__(self, b, lo_n, hi_n, T, R, t, r, g):
        self.b = b
        self.g = g
        self.r = r
        base = T * b ** (g + r)
        lo = max(base, lo_n)
        hi = min(base + b ** (g + r), hi_n)
        self.ok = lo < hi
        if not self.ok:
            return
        self.lo, self.hi = lo, hi
        self.base = base
        self.R = R
        self.len2 = len(digits(lo * lo, b))
        self.len3 = len(digits(lo ** 3, b))
        if len(digits((hi - 1) ** 2, b)) != self.len2 or len(digits((hi - 1) ** 3, b)) != self.len3:
            self.ok = False
            return
        c2, top2 = common_top(lo * lo, (hi - 1) ** 2, b)
        c3, top3 = common_top(lo ** 3, (hi - 1) ** 3, b)
        c2 = min(c2, self.len2 - r)
        c3 = min(c3, self.len3 - r)
        self.ct2, self.ct3 = c2, c3
        low2 = [(R * R) // b ** i % b for i in range(r)]
        low3 = [(R ** 3) // b ** i % b for i in range(r)]
        cert = top2[:c2] + top3[:c3] + low2 + low3
        self.U = set(cert)
        self.ok = len(self.U) == len(cert)

    def n_of(self, x):
        return self.base + x * self.b ** self.r + self.R


def is_nice(n, b):
    d = digits(n * n, b) + digits(n ** 3, b)
    return len(d) == b and len(set(d)) == b


def tree_bottom(E, U, xlo_digits_fixed=0, prefix=0):
    """bottom tree over the remaining gap digits; returns (cost, list of survivors at each depth)."""
    b, g, r = E.b, E.g, E.r
    cost = 0
    level = [(prefix, set(U))]
    for d in range(xlo_digits_fixed + 1, g + 1):
        nxt = []
        for (xl, used) in level:
            for dig in range(b):
                cost += 1
                x = xl + dig * b ** (d - 1)
                if d == g:
                    n = E.n_of(x)
                    if E.lo <= n < E.hi and is_nice(n, b):
                        nxt.append((x, used))
                    continue
                m = E.R + x * b ** r
                pos = r + d - 1
                a2 = (m * m) // b ** pos % b
                a3 = (m ** 3) // b ** pos % b
                if a2 == a3 or a2 in used or a3 in used:
                    continue
                nu = used | {a2, a3}
                nxt.append((x, nu))
        level = nxt
    return cost


def tree_bottom_skip(E, U):
    """IDEAL child skipping (A1 D3, generous): per expanded node cost 1 + number of children whose two new low
    digits pass (they are enumerated, not generated); at the last level the passing children are full-checked."""
    b, g, r = E.b, E.g, E.r
    cost = 0
    level = [(0, set(U))]
    for d in range(1, g + 1):
        nxt = []
        for (xl, used) in level:
            cost += 1
            for dig in range(b):
                x = xl + dig * b ** (d - 1)
                m = E.R + x * b ** r
                pos = r + d - 1
                a2 = (m * m) // b ** pos % b
                a3 = (m ** 3) // b ** pos % b
                if a2 == a3 or a2 in used or a3 in used:
                    continue
                cost += 1
                nxt.append((x, used | {a2, a3}))
        level = nxt
    return cost


def tree_top(E):
    b, g, r = E.b, E.g, E.r
    cost = 0
    level = [0]  # top digits of x fixed so far, as an integer
    for d in range(1, g + 1):
        nxt = []
        for xt in level:
            for dig in range(b):
                cost += 1
                x_top = xt * b + dig
                if d == g:
                    n = E.n_of(x_top)
                    if E.lo <= n < E.hi and is_nice(n, b):
                        nxt.append(x_top)
                    continue
                span = b ** (g - d)
                lo = max(E.n_of(x_top * span), E.lo)
                hi = min(E.n_of(x_top * span + span - 1) + 1, E.hi)
                if lo >= hi:
                    continue
                c2, t2 = common_top(lo * lo, (hi - 1) ** 2, b)
                c3, t3 = common_top(lo ** 3, (hi - 1) ** 3, b)
                if c2 == 0 and len(digits(lo * lo, b)) != len(digits((hi - 1) ** 2, b)):
                    continue  # leaves the length class: outside the nice range anyway
                c2 = min(c2, E.len2 - r)
                c3 = min(c3, E.len3 - r)
                low2 = [(E.R ** 2) // b ** i % b for i in range(r)]
                low3 = [(E.R ** 3) // b ** i % b for i in range(r)]
                cert = t2[:c2] + t3[:c3] + low2 + low3
                if len(set(cert)) == len(cert):
                    nxt.append(x_top)
        level = nxt
    return cost


# ---------- interval covers of the allowed window values -------------------------------------------------

def make_cover_tools(b, U, w, Gstar):
    """Allowed values: w digits (big-endian) pairwise distinct, none in U.  Returns
    (n_intervals, in_union(V)).  Merge rule: a disallowed gap of length < Gstar is covered."""
    bad = frozenset(U)

    def can_complete(used, rem):
        return b - len(used) >= rem

    def min_completion(used, rem):
        free = [d for d in range(b) if d not in used]
        if len(free) < rem:
            return None
        v = 0
        for d in free[:rem]:
            v = v * b + d
        return v

    def max_completion(used, rem):
        free = [d for d in range(b - 1, -1, -1) if d not in used]
        if len(free) < rem:
            return None
        v = 0
        for d in free[:rem]:
            v = v * b + d
        return v

    # summary of a block: (has_allowed, lead_disallowed, trail_disallowed, cuts_inside)
    def block(used, rem):
        S = b ** rem
        if not can_complete(used, rem):
            return (False, S, S, 0)
        if S < Gstar or rem == 0:
            mn = min_completion(used, rem)
            mx = max_completion(used, rem)
            return (True, mn, S - 1 - mx, 0)
        has = False
        lead = 0
        trail = 0
        cuts = 0
        sub = b ** (rem - 1)
        for d in range(b):
            if d in used:
                ch = (False, sub, sub, 0)
            else:
                ch = block(used | {d}, rem - 1)
            if not ch[0]:
                if has:
                    trail += sub
                else:
                    lead += sub
                continue
            if has:
                gap = trail + ch[1]
                if gap >= Gstar:
                    cuts += 1
            else:
                lead += ch[1]
            cuts += ch[3]
            has = True
            trail = ch[2]
        return (has, lead, trail, cuts)

    top = block(bad, w)
    n_int = (top[3] + 1) if top[0] else 0

    def allowed(V):
        ds = []
        for _ in range(w):
            ds.append(V % b)
            V //= b
        return len(set(ds)) == w and not (set(ds) & bad)

    next_allowed = _next_tools(b, w, bad)

    def prev_allowed(V):
        # mirror: map digit d -> b-1-d turns max into min
        mbad = frozenset(b - 1 - d for d in bad)
        Vm = b ** w - 1 - V
        # reuse next_allowed logic on the mirrored problem
        return mirror_next(Vm, mbad)

    def mirror_next(Vm, mbad):
        tools = _next_tools(b, w, mbad)
        r = tools(Vm)
        return None if r is None else b ** w - 1 - r

    def in_union(V):
        if n_int == 0:
            return False
        if allowed(V):
            return True
        nx = next_allowed(V)
        pv = prev_allowed(V)
        if nx is None or pv is None:
            return False
        return (nx - pv - 1) < Gstar

    return n_int, in_union


def _next_tools(b, w, bad):
    def min_completion(used, rem):
        free = [d for d in range(b) if d not in used]
        if len(free) < rem:
            return None
        v = 0
        for d in free[:rem]:
            v = v * b + d
        return v

    def nxt(V):
        ds = []
        x = V
        for _ in range(w):
            ds.append(x % b)
            x //= b
        ds = ds[::-1]
        used_k = [set(bad)]
        for k in range(w):
            prev = used_k[-1]
            if ds[k] in prev:
                break
            used_k.append(prev | {ds[k]})
        if len(used_k) == w + 1:
            return V
        for k in range(len(used_k) - 1, -1, -1):
            if k >= w:
                continue
            uk = used_k[k]
            for e in range(ds[k] + 1, b):
                if e in uk:
                    continue
                mc = min_completion(uk | {e}, w - k - 1)
                if mc is None:
                    continue
                pre = 0
                for j in range(k):
                    pre = pre * b + ds[j]
                return ((pre * b + e) * b ** (w - k - 1)) + mc
        return None
    return nxt


def runs_count(A, b):
    s = sorted(A)
    if not s:
        return 0
    c = 1
    for i in range(1, len(s)):
        if s[i] != s[i - 1] + 1:
            c += 1
    return c


def cover_costs(E, U, xs, wmax):
    """best interval-cover and digit-box costs over all windows, for the x in xs (the remaining gap)."""
    b = E.b
    X = len(xs)
    dig2 = {}
    dig3 = {}
    for x in xs:
        n = E.n_of(x)
        d2 = digits(n * n, b)
        d3 = digits(n ** 3, b)
        dig2[x] = d2 + [0] * (E.len2 - len(d2))
        dig3[x] = d3 + [0] * (E.len3 - len(d3))
    best_I = None
    best_B = None
    fairI = {}
    fairB = {}
    A = [d for d in range(b) if d not in U]
    R = runs_count(A, b)
    for (dig, ln, ct) in ((dig2, E.len2, E.ct2), (dig3, E.len3, E.ct3)):
        for s in range(E.r, ln - ct):
            for w in range(1, min(wmax, ln - ct - s) + 1):
                Gstar = b ** w / X
                n_int, in_union = make_cover_tools(b, U, w, Gstar)
                out = 0
                for x in xs:
                    ds = dig[x][s:s + w][::-1]
                    V = 0
                    for d in ds:
                        V = V * b + d
                    if in_union(V):
                        out += 1
                c = n_int + out
                fairI.setdefault(w, []).append(c)
                if best_I is None or c < best_I[0]:
                    best_I = (c, n_int, out, 'sq' if dig is dig2 else 'cu', s, w)
                # boxes: best subset of constrained positions
                for mask in range(1, 1 << w):
                    k = bin(mask).count('1')
                    calls = R ** k
                    outb = 0
                    for x in xs:
                        ok = True
                        for j in range(w):
                            if mask >> j & 1 and dig[x][s + j] in U:
                                ok = False
                                break
                        outb += ok
                    cb = calls + outb
                    if mask == (1 << w) - 1:
                        fairB.setdefault(w, []).append(cb)
                    if best_B is None or cb < best_B[0]:
                        best_B = (cb, calls, outb, 'sq' if dig is dig2 else 'cu', s, w, k)
    fI = min(sum(v) / len(v) for v in fairI.values())
    fB = min(sum(v) / len(v) for v in fairB.values())
    return best_I, best_B, fI, fB


def main():
    b = int(sys.argv[1])
    t = int(sys.argv[2])
    r = int(sys.argv[3])
    npairs = int(sys.argv[4])
    wmax = int(sys.argv[5]) if len(sys.argv) > 5 else 5
    seed = int(sys.argv[6]) if len(sys.argv) > 6 else 1
    extra = int(sys.argv[7]) if len(sys.argv) > 7 else 0  # SYNTHETIC: add this many random digits to U
    rng = random.Random(seed)
    lo_n, hi_n = nice_range(b)
    L = len(digits(lo_n, b))
    assert L == len(digits(hi_n - 1, b))
    g = L - t - r
    print(f"base {b}: n in [{lo_n}, {hi_n}), L = {L}, t = {t}, r = {r}, gap g = {g}, X = b^g = {b**g}")
    tops = list(range(lo_n // b ** (L - t), (hi_n - 1) // b ** (L - t) + 1))
    pairs = []
    tries = 0
    while len(pairs) < npairs and tries < 200000:
        tries += 1
        T = rng.choice(tops)
        R = rng.randrange(b ** r)
        if R % b == 0:
            continue
        E = Ends(b, lo_n, hi_n, T, R, t, r, g)
        if E.ok and E.lo == E.base and E.hi == E.base + b ** (g + r):
            if extra:
                pool = [d for d in range(b) if d not in E.U]
                E.U = E.U | set(rng.sample(pool, extra))
            pairs.append(E)
    print(f"pairs passing both ends sampled: {len(pairs)} (tries {tries}); synthetic extra used digits: {extra}")
    tot = {'tree_bot': 0, 'tree_top': 0, 'tree_min': 0, 'I': 0, 'B': 0, 'fairI': 0, 'fairB': 0, 'hyb': 0, 'tree_skip': 0, 'hyb_skip': 0}
    hyb_by_d = [0] * g
    hyb_skip_d = [0] * g
    wins = 0
    for E in pairs:
        X = b ** g
        tb = tree_bottom(E, E.U)
        tt = tree_top(E)
        tm = min(tb, tt)
        ts = tree_bottom_skip(E, E.U)
        tot['tree_skip'] += ts
        xs = [x for x in range(X) if E.lo <= E.n_of(x) < E.hi]
        bi, bb, fI, fB = cover_costs(E, E.U, xs, wmax)
        # hybrid: bottom tree to depth d (d = 1..g-1), then cover the rest at each survivor (fair choice)
        best_h = min(fI, fB)
        hyb_by_d[0] += best_h
        tot['fairI'] += fI
        tot['fairB'] += fB
        best_hs = best_h
        for d in range(1, g):
            cost = 0
            level = [(0, set(E.U))]
            for dd in range(1, d + 1):
                nxt = []
                for (xl, used) in level:
                    for dig in range(b):
                        cost += 1
                        x = xl + dig * b ** (dd - 1)
                        m = E.R + x * b ** r
                        pos = r + dd - 1
                        a2 = (m * m) // b ** pos % b
                        a3 = (m ** 3) // b ** pos % b
                        if a2 == a3 or a2 in used or a3 in used:
                            continue
                        nxt.append((x, used | {a2, a3}))
                level = nxt
            prefix_cost_plain = cost
            for (xl, used) in level:
                xs2 = [xl + y * b ** d for y in range(b ** (g - d))]
                xs2 = [x for x in xs2 if E.lo <= E.n_of(x) < E.hi]
                # the cover sees the low certified digits as used; windows start above them
                E2 = Ends.__new__(Ends)
                E2.__dict__.update(E.__dict__)
                E2.r = E.r  # positions: n_of uses r; windows must start at r + d
                ci, cb, fi2, fb2 = cover_costs_shift(E2, used, xs2, wmax, r + d)
                cost += min(fi2, fb2)
            hyb_by_d[d] += cost
            best_h = min(best_h, cost)
            # same hybrid with the ideal-skip prefix tree: prefix cost = nodes expanded + children passing
            pc = 0
            lv = [(0, set(E.U))]
            for dd in range(1, d + 1):
                nx = []
                for (xl, used) in lv:
                    pc += 1
                    for dig in range(b):
                        x = xl + dig * b ** (dd - 1)
                        m = E.R + x * b ** r
                        pos = r + dd - 1
                        a2 = (m * m) // b ** pos % b
                        a3 = (m ** 3) // b ** pos % b
                        if a2 == a3 or a2 in used or a3 in used:
                            continue
                        pc += 1
                        nx.append((x, used | {a2, a3}))
                lv = nx
            hyb_skip_d[d] += pc + (cost - prefix_cost_plain)
            best_hs = min(best_hs, pc + (cost - prefix_cost_plain))
        tot['tree_bot'] += tb
        tot['tree_top'] += tt
        tot['tree_min'] += tm
        tot['I'] += bi[0]
        tot['B'] += bb[0]
        tot['hyb'] += best_h
        tot['hyb_skip'] += best_hs
        if best_hs < ts:
            wins += 1
        print(f"  pair T={E.base // b**(g+r)} R={E.R}: |U|={len(E.U)} tree bot {tb} top {tt}; "
              f"oracle-window interval {bi}; box {bb}; fair interval {fI:.0f} box {fB:.0f}; fair hybrid best {best_h:.0f}")
        sys.stdout.flush()
    print("TOTALS over pairs:", tot)
    print("hybrid total by switch depth d (d = 0: cover at once):", hyb_by_d)
    print("hybrid (ideal-skip prefix) total by switch depth d:", hyb_skip_d[1:])
    print(f"pairs where the fair hybrid (skip prefix) beats the ideal-skip tree: {wins}/{len(pairs)}")
    print(f"ratios to tree_skip: fair interval {tot['fairI']/tot['tree_skip']:.3f}, fair box {tot['fairB']/tot['tree_skip']:.3f}, "
          f"fair hybrid(skip prefix) {tot['hyb_skip']/tot['tree_skip']:.3f}; tree_skip/tree_min {tot['tree_skip']/tot['tree_min']:.3f}")
    print(f"ratios to tree_min: oracle-window interval {tot['I']/tot['tree_min']:.3f}, oracle-window box "
          f"{tot['B']/tot['tree_min']:.3f}, fair interval {tot['fairI']/tot['tree_min']:.3f}, fair box "
          f"{tot['fairB']/tot['tree_min']:.3f}, fair hybrid {tot['hyb']/tot['tree_min']:.3f}")
    print(f"mean |U| = {sum(len(E.U) for E in pairs)/len(pairs):.2f} of b = {b} (p = {sum(len(E.U) for E in pairs)/len(pairs)/b:.3f})")


def cover_costs_shift(E, U, xs, wmax, smin):
    old_r = E.r
    # windows must start at smin; reuse cover_costs by temporarily raising r for window placement only
    class W:  # light wrapper exposing the fields cover_costs reads
        pass
    Wr = W()
    Wr.__dict__.update(E.__dict__)
    Wr.n_of = E.n_of
    Wr.r = smin
    return cover_costs(Wr, U, xs, wmax)


if __name__ == "__main__":
    main()
