#!/usr/bin/env python3
"""TZ families (C4-AP.md section 2): the suffix condition (Y0), the twin identity, the zero window, prefix rates.

  tz_check.py y0 b P [cap]          depth-first search over eta mod P^s (P-adic digits, units mod P) for classes whose
                                     2s labels (digits k < s of y^2 and of y^3, y = Q^gamma * eta) are distinct and nonzero;
                                     prints the first class found, the nodes visited, and the number of good classes
                                     found before the node cap (a lower bound unless 'complete').
  tz_check.py full b P gamma n      (Y0) as above, then: the pinned E-list and pinned window (pinned.py) on up to 40
                                     suffixes of the class with y^3 < b^L against n random prefixes of F_x (Lemma S checked
                                     as n^3 = y^3 mod b^(L+s)); exact sizes; n random prefixes of F_x: D(x) statistics
                                     against the random-digit model; any prefix that completes a rectangle is verified with
                                     the pinned JoinPasses on every pair.
Labels do not depend on gamma as long as 2 gamma >= s and 3 gamma >= s (C4-AP.md Lemma TZ (a)); y0 uses gamma = s.
"""
import sys
import random
from math import gcd, lgamma, log
sys.path.insert(0, __file__.rsplit('/', 1)[0])
import pinned
from tz_sizes import params, alpha_of, icbrt


def y0_search(b, P, gamma, cap, want_all=False):
    L, s, e = params(b)
    Q = b // P
    Qg = Q ** gamma
    pw = [b ** (k + 1) for k in range(s)]
    Pk = [P ** k for k in range(s + 1)]
    nodes = 0
    found = None
    count = 0
    # stack entries: (k, eta mod P^k, used-label bitmask, labels list)
    stack = [(0, 0, 1, [])]          # bit 0 set: the label 0 is forbidden (zero window)
    complete = True
    while stack:
        k, eta, used, labs = stack.pop()
        if k == s:
            count += 1
            if found is None:
                found = (eta, labs)
                if not want_all:
                    break
            continue
        for t in range(P - 1, -1, -1):
            if k == 0 and t == 0:
                continue                      # eta must be a unit mod P
            nodes += 1
            if nodes > cap:
                complete = False
                stack = []
                break
            et = eta + t * Pk[k]
            y = Qg * et % pw[k]
            d2 = y * y % pw[k] // (pw[k] // b)
            if used >> d2 & 1:
                continue
            d3 = y * y * y % pw[k] // (pw[k] // b)
            if d3 == d2 or used >> d3 & 1:
                continue
            stack.append((k + 1, et, used | 1 << d2 | 1 << d3, labs + [(d2, d3)]))
    return found, nodes, count, complete


def fast_top(b, u, s, pows):
    """(length, top min(s, length) digits most significant first) of u > 0"""
    l = max(1, int(u.bit_length() / log(b, 2)) - 1)
    while pows(l) <= u:
        l += 1
    while l > 1 and pows(l - 1) > u:
        l -= 1
    k = min(s, l)
    t = u // pows(l - k)
    out = []
    for _ in range(k):
        out.append(t % b)
        t //= b
    return l, out[::-1]


def fast_D(b, x, s, B, pows):
    out = []
    for j in (2, 3):
        lu, tu = fast_top(b, (x * B) ** j, s, pows)
        lv, tv = fast_top(b, (x * B + B - 1) ** j, s, pows)
        if lu != lv:
            continue
        c = []
        for p, q in zip(tu, tv):
            if p != q:
                break
            c.append(p)
        out += c
    return out


def full(b, P, gamma, n):
    import functools
    global print
    print = functools.partial(print, flush=True)
    rng = random.Random(1)
    L, s, e = params(b)
    Q = b // P
    assert b == P * Q and gcd(P, Q) == 1 and 2 * gamma >= s and 3 * gamma >= s and gamma <= s
    a = alpha_of(s, e, gamma)
    Mx, My = P ** (2 * s + e) * Q ** a, Q ** gamma
    B, U = b ** s, b ** (s + e)
    cache = {}

    def pows(l):
        if l not in cache:
            cache[l] = b ** l
        return cache[l]
    print(f"b={b} P={P} Q={Q} L={L} s={s} e={e} gamma={gamma} alpha={a}")
    found, nodes, count, complete = y0_search(b, P, gamma, 2_000_000)
    print(f"(Y0) search: nodes={nodes} good_class_found={found is not None}")
    if found is None:
        return
    eta0 = found[0]
    E0 = [d for d, _ in found[1]] + [d for _, d in found[1]]
    print(f"  eta0={eta0}  E0 square digits={[d for d, _ in found[1]]}")
    print(f"  E0 cube digits={[d for _, d in found[1]]}")
    C = icbrt(b ** L - 1)
    top = C // My
    Ps = P ** s
    ny = (top - eta0) // Ps + 1 if top >= eta0 else 0      # never listed: y_t = My*(eta0 + Ps*t), t < ny
    fx_lo, fx_hi = -(-(U // b) // Mx), (U - 1) // Mx
    nfx = max(0, fx_hi - fx_lo + 1)
    print(f"  |F_x|={nfx}  |twin class with y^3<b^L|={ny}  per residue mod b-1 >= {ny // (b - 1)}")
    # pinned checks on the suffix side
    ts = list(range(min(ny, 20))) + list(range(max(20, ny - 20), ny))
    sample_y = [My * (eta0 + Ps * t) for t in ts]
    ys = sample_y
    sample_x = [Mx * rng.randint(fx_lo, fx_hi) for _ in range(min(n, 5))] if nfx else []
    bad = 0
    for y in sample_y:
        if pinned.E_list(b, y) != E0:
            bad += 1
        for x in sample_x:
            nn = x * B + y
            if pinned.join_window(b, x, y) != [0] * s or (nn ** 3 - y ** 3) % b ** (L + s):
                bad += 1
    print(f"  pinned checks: {len(sample_y)} suffixes x {len(sample_x)} prefixes (E-list = E0, window = zeros, "
          f"Lemma S congruence): failures={bad}")
    if not nfx:
        return
    # prefix side
    G0 = set(E0) | {0}
    nlo, nhi = pinned.n_bounds(b) if b <= 400 else (None, None)
    js = range(fx_lo, fx_hi + 1) if nfx <= n else [rng.randint(fx_lo, fx_hi) for _ in range(n)]
    tot = dupfree = good = 0
    lens = 0
    distinct = 0
    chk = 0
    goods = []
    for j in js:
        x = Mx * j
        D = fast_D(b, x, s, B, pows)
        if chk < 3 and b <= 2500:
            assert D == pinned.D_list(b, x), "fast_D disagrees with pinned"
            chk += 1
        tot += 1
        lens += len(D)
        distinct += len(set(D))
        if len(set(D)) == len(D):
            dupfree += 1
            if not (set(D) & G0):
                good += 1
                goods.append(x)
    ml = lens / tot
    k = round(ml)
    lm = lgamma(b + 1) - lgamma(b - k + 1) - k * log(b)
    lm2 = lgamma(b - len(G0) + 1) - lgamma(b - len(G0) - k + 1) - k * log(b)
    print(f"  prefixes {'all' if nfx <= n else 'sampled'}: {tot}; mean |D|={ml:.2f}; mean distinct={distinct / tot:.2f} "
          f"(model {b * (1 - (1 - 1 / b) ** ml):.2f}); duplicate-free={dupfree} (model share e^{lm:.1f}); "
          f"duplicate-free and outside E0+{{0}}={good} (model share e^{lm2:.1f})")
    print(f"  model N_X(Z0) per residue: log2 = {(log(nfx) + lm2 - log(b - 1)) / log(2):.1f}")
    R = pinned.residues_ok(b)
    for x in goods[:3]:
        Yr = [y for y in ys if (x + y) % (b - 1) in R][:200]
        npass = sum(pinned.join_passes(b, x, y) for y in Yr)
        print(f"  prefix {x}: pinned JoinPasses on {len(Yr)} twin suffixes of compatible residue: {npass} pass")


if __name__ == "__main__":
    if sys.argv[1] == "y0":
        b, P = int(sys.argv[2]), int(sys.argv[3])
        cap = int(sys.argv[4]) if len(sys.argv) > 4 else 2_000_000
        L, s, e = params(b)
        found, nodes, count, complete = y0_search(b, P, s, cap, want_all=True)
        print(f"b={b} P={P} s={s} good_class_found={found is not None} first_eta0="
              f"{found[0] if found else None} nodes={nodes} good_classes={count}{'' if complete else '+'}")
    else:
        full(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]))
