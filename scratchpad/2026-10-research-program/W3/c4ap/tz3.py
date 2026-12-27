#!/usr/bin/env python3
"""Three-part twin-zero families TZ3 (C4-AP.md section 2): sizes, model, and pinned checks.

b = P1 * P2 * Q, pairwise coprime, P1 >= 3, P2 >= 2, Q >= 2 (each a product of full prime-power parts of b).
  L = (b+3)//5, s = L//2, e = L - 2s
  P1 (carries E):   alpha1 = 2s+e, gamma1 = 0
  P2 (twin part):   gamma2 = ceil(s/2), alpha2 = max(ceil(e/3), ceil((s+e-gamma2)/2), 2s+e-2*gamma2)
  Q  (live part):   a0 = floor((s+e+1)/2), gammaQ = max(ceil(s/2), ceil((2s+e-a0)/2), s+e-2*a0, 0)
  Mx = P1^alpha1 P2^alpha2 Q^a0,  My = P2^gamma2 Q^gammaQ
Twin class of eta0 (mod P1^s): y = My*eta, eta = eta0 (mod P1^s), y^3 < b^L.

  tz3.py scan BMAX          float scan of all admissible b <= BMAX and all splits; first bases with both sides >= 2^t
  tz3.py exact b P1 P2 Q    exact sizes
  tz3.py check b P1 P2 Q n  (Y0) search, pinned checks of the twin identity, zero window and Lemma S, n prefixes sampled
"""
import sys
import random
from math import gcd, log2, lgamma, log
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from tz_sizes import params, icbrt


def exps(b):
    L, s, e = params(b)
    g2 = -(-s // 2)
    a2 = max(-(-e // 3), -(-(s + e - g2) // 2), 2 * s + e - 2 * g2)
    a0 = (s + e + 1) // 2
    gq = max(-(-s // 2), -(-(2 * s + e - a0) // 2), s + e - 2 * a0, 0)
    return L, s, e, (2 * s + e, 0), (a2, g2), (a0, gq)


def factor(n):
    f, p = [], 2
    while p * p <= n:
        if n % p == 0:
            q = 1
            while n % p == 0:
                n //= p
                q *= p
            f.append(q)
        p += 1
    if n > 1:
        f.append(n)
    return f


def splits(b):
    f = factor(b)
    k = len(f)
    for code in range(3 ** k):
        parts = [1, 1, 1]
        c = code
        for q in f:
            parts[c % 3] *= q
            c //= 3
        P1, P2, Q = parts
        if P1 >= 3 and P2 >= 2 and Q >= 2:
            yield P1, P2, Q


def fsizes(b, P1, P2, Q):
    L, s, e, (a1, _), (a2, g2), (a0, gq) = exps(b)
    lfx = (s + e) * log2(b) - a1 * log2(P1) - a2 * log2(P2) - a0 * log2(Q)
    ly = (L / 3) * log2(b) - g2 * log2(P2) - gq * log2(Q) - s * log2(P1) - log2(b - 1)
    return s, lfx, ly


def dens(b, s, k=None):
    k = 2 * s if k is None else k
    dz = (lgamma(b - 2 * s) - lgamma(b - 2 * s - k) - k * log(b)) / log(2)
    dh = (lgamma(k + 1) - k * log(b)) / log(2)
    return dz, dh


def scan(bmax):
    first = {}
    rows = []
    for b in range(17, bmax + 1):
        if b % 5 == 1 or b % 4 == 3:
            continue
        best = None
        for P1, P2, Q in splits(b):
            s, lfx, ly = fsizes(b, P1, P2, Q)
            m = min(lfx, ly)
            if best is None or m > best[0]:
                best = (m, P1, P2, Q, lfx, ly, s)
        if best is None:
            continue
        m, P1, P2, Q, lfx, ly, s = best
        dz, dh = dens(b, s)
        nx = lfx - log2(b - 1) + dz
        for key, val in (("sizes>=0", m), ("sizes>=64", m - 64), ("modelQ>=0", min(nx, ly))):
            if val >= 0 and key not in first:
                first[key] = (b, P1, P2, Q, round(lfx, 1), round(ly, 1), round(nx, 1))
        if m >= 0 and len(rows) < 12:
            rows.append((b, s, P1, P2, Q, round(lfx, 1), round(ly, 1), round(nx, 1)))
    print("first admissible base (b, P1, P2, Q, log2|F_x|, log2|Y class per residue|, model log2 N_X(Z0)):")
    for k, v in first.items():
        print(" ", k, v)
    print("first bases with both sizes >= 1 (b, s, P1, P2, Q, log2|F_x|, log2 Y/res, model log2 N_X):")
    for r in rows:
        print(" ", r)


def exact(b, P1, P2, Q):
    assert P1 * P2 * Q == b and gcd(P1, P2) == gcd(P1, Q) == gcd(P2, Q) == 1
    L, s, e, (a1, _), (a2, g2), (a0, gq) = exps(b)
    Mx = P1 ** a1 * P2 ** a2 * Q ** a0
    My = P2 ** g2 * Q ** gq
    U = b ** (s + e)
    lo, hi = -(-(U // b) // Mx), (U - 1) // Mx
    C = icbrt(b ** L - 1)
    return L, s, e, Mx, My, lo, hi, C


def check(b, P1, P2, Q, n):
    import functools
    global print
    print = functools.partial(print, flush=True)
    n = min(n, 30000 if b < 3000 else 2000)
    import pinned
    from tz_check import y0_search, fast_D
    rng = random.Random(7)
    L, s, e, Mx, My, lo, hi, C = exact(b, P1, P2, Q)
    B = b ** s
    nfx = max(0, hi - lo + 1)
    print(f"b={b} P1={P1} P2={P2} Q={Q} L={L} s={s} e={e} exps={exps(b)[3:]} |F_x|={nfx}")
    found, nodes, _, _ = y0_search(b, P1, s, 3_000_000)
    print(f"  (Y0) with P={P1}: found={found is not None} nodes={nodes}")
    if found is None:
        return
    eta0 = found[0]
    E0 = [d for d, _ in found[1]] + [d for _, d in found[1]]
    # eta0 is a class of eta mod P1^s for y = (b/P1)^s * eta; the twin class here is y = My * eta', y = y0 (mod P1^s)
    Ps = P1 ** s
    target = ((b // P1) ** s * eta0) % Ps            # y mod P1^s of the class found
    inv = pow(My, -1, Ps)
    e0 = target * inv % Ps                            # eta' mod P1^s
    top = C // My
    ny = (top - e0) // Ps + 1 if top >= e0 else 0     # the class is y_t = My*(e0 + Ps*t), 0 <= t < ny (never listed)

    def yt(t):
        return My * (e0 + Ps * t)
    print(f"  twin class in the zero window: {ny} suffixes; per residue mod b-1 >= {ny // (b - 1)}")
    ts = list(range(min(ny, 20))) + list(range(max(20, ny - 20), ny))
    sy = [yt(t) for t in ts]
    assert all(y ** 3 < b ** L for y in sy)
    sx = [Mx * rng.randint(lo, hi) for _ in range(5)] if nfx else []
    bad = 0
    for y in sy:
        if pinned.E_list(b, y) != E0:
            bad += 1
        for x in sx:
            nn = x * B + y
            if pinned.join_window(b, x, y) != [0] * s or (nn ** 3 - y ** 3) % b ** (L + s):
                bad += 1
    print(f"  pinned checks on {len(sy)} suffixes x {len(sx)} prefixes: failures={bad}")
    if not nfx:
        return
    cache = {}

    def pows(l):
        if l not in cache:
            cache[l] = b ** l
        return cache[l]
    G0 = set(E0) | {0}
    js = range(lo, hi + 1) if nfx <= n else [rng.randint(lo, hi) for _ in range(n)]
    tot = df = df0 = good = lens = 0
    zeros = 0
    goods = []
    for k, j in enumerate(js):
        x = Mx * j
        D = fast_D(b, x, s, B, pows)
        if k < 3:
            assert D == pinned.D_list(b, x)
        tot += 1
        lens += len(D)
        zeros += 0 in D
        if len(set(D)) == len(D):
            df += 1
            if 0 not in D:
                df0 += 1
                if not set(D) & G0:
                    good += 1
                    goods.append(x)
    ml = lens / tot
    dz, dh = dens(b, s, round(ml))
    l2 = 1 / log(2)
    dfree = (lgamma(b + 1) - lgamma(b - round(ml) + 1) - round(ml) * log(b)) * l2
    print(f"  prefixes {'all' if nfx <= n else 'sampled'} {tot}: mean |D|={ml:.2f} share with 0 in D={zeros / tot:.3f}"
          f" (model {1 - (1 - 1 / b) ** ml:.3f}); duplicate-free={df} (model log2 share {dfree:.1f}); "
          f"and 0-free={df0}; and outside E0+{{0}}={good} (model log2 share {dz:.1f})")
    R = pinned.residues_ok(b)
    for x in goods[:3]:
        Yr = []
        t = 0
        while t < ny and len(Yr) < 200:
            if (x + yt(t)) % (b - 1) in R:
                Yr.append(yt(t))
            t += 1
        npass = sum(pinned.join_passes(b, x, y) for y in Yr)
        print(f"  RECTANGLE {{{x}}} x (first {len(Yr)} compatible suffixes): pinned JoinPasses holds on {npass}")


if __name__ == "__main__":
    if sys.argv[1] == "scan":
        scan(int(sys.argv[2]))
    elif sys.argv[1] == "exact":
        b, P1, P2, Q = map(int, sys.argv[2:6])
        L, s, e, Mx, My, lo, hi, C = exact(b, P1, P2, Q)
        print(dict(b=b, s=s, e=e, Fx=max(0, hi - lo + 1), Mx_bits=Mx.bit_length(), My_bits=My.bit_length()))
    else:
        check(*map(int, sys.argv[2:7]))
