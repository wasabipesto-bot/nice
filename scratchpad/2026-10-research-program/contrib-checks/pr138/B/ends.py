"""Referee B, PR 138: ends of the candidate digits x = (m/6) r + d at m = 2^i 3^j (own code).
exact_ends: direct digit recursions from the F12S definitions (long division for HighOK, b-adic recursion for LowOK),
  scanning until the first repeat; returns the exact J and K when a repeat occurs before `limit`.
gap_pair: otherwise a certified pair of equal cube digits found by solving the linear congruence for the gap,
  each digit recomputed by digits.lab (validated against the definitions by digits.selftest)."""
import sys, time, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import gcd
from digits import lab, lead0

def exact_ends(m, x, limit):
    b = m + 1; bar = (m + 9) // 10
    lim = min(bar, limit)
    # high end: K = largest u <= L-1 with the square digits z2+1..u-3 and cube digits z3+1..u-4 distinct
    Q2, Q3 = m*m, m**3
    z2, z3 = lead0(b, x*x, Q2), lead0(b, x**3, Q3)
    seen = set(); r2 = x*x; r3 = x**3
    sq = {}; cu = {}
    # precompute digits lazily: position p digit = floor(b * r_{p-1} / Q)
    p2 = 0; p3 = 0; K = None; u = 7
    def nxt2():
        nonlocal r2, p2
        t = b * r2; p2 += 1; d = t // Q2; r2 = t - d*Q2; return d
    def nxt3():
        nonlocal r3, p3
        t = b * r3; p3 += 1; d = t // Q3; r3 = t - d*Q3; return d
    # positions 1..z (leading zeros) are skipped
    while p2 < z2: nxt2()
    while p3 < z3: nxt3()
    # list for u contains square positions z2+1..u-3, cube z3+1..u-4
    u = max(z2 + 3, z3 + 4)  # empty list
    Kfail = None
    while u < lim + 5:
        u += 1
        dup = False
        while p2 < u - 3:
            d = nxt2(); key = d
            if key in seen: dup = True
            seen.add(key)
        while p3 < u - 4:
            d = nxt3(); key = d
            if key in seen: dup = True
            seen.add(key)
        if dup: Kfail = u; break
    K = None if Kfail is None else Kfail - 1
    # low end: J = largest v with the v low digits of y = x^2/m^2 and z = -x^3/m^3 (b-adic) 2v distinct
    py, pz = x*x, -x**3; seen = set(); v = 0; Jfail = None
    while v < lim + 1:
        dy = py % b; py = (py - dy*Q2) // b      # Q2 = m^2 = 1 mod b
        dz = (-pz) % b; pz = (pz + dz*Q3) // b   # Q3 = m^3 = -1 mod b: digit = p * Q3^{-1} = -p mod b
        v += 1
        dup = (dy == dz) or (dy in seen) or (dz in seen)
        seen.add(dy); seen.add(dz)
        if dup: Jfail = v; break
    J = None if Jfail is None else Jfail - 1
    return J, K, bar

def gap_pair(m, x, end):
    """end = +1 (high, exponents e in [z3, bar-5]) or -1 (low, e in [-bar, -1]); cube label pairs (e, e+g)."""
    b = m + 1; bar = (m + 9) // 10; T = m**3; X = x**3
    z3 = lead0(b, X, T)
    lo, hi = (z3, bar - 5) if end == 1 else (-bar, -1)
    w = X % (m*m); w1 = X % m
    a2 = (m & -m).bit_length() - 1; a3 = 0; t = m >> a2
    while t % 3 == 0: t //= 3; a3 += 1
    divs = sorted(m // (2**u * 3**w) for u in range(a2 + 1) for w in range(a3 + 1))
    gs = []
    for q in range(1, 10):
        gs += [q * g for g in divs if 2 <= q * g and q * g * 12 <= m]
    gs = sorted(set(gs)) + list(range(6, 6000, 6))
    for g in gs:
        if g <= 0 or g > hi - lo: continue
        wg = w * g
        e0 = wg % m
        if e0 > m // 2: e0 -= m
        f0 = (wg - e0) // m
        a = (w1 * g) % m
        G = gcd(a, m)
        for delta in (0, 1, -1):
          rhs = (delta - (f0 + w1 * (g*(g-1)//2))) % m
          if rhs % G: continue
          res = _scan(b, X, T, m, x, g, a, G, rhs, lo, hi)
          if res: return res
    return None

def _scan(b, X, T, m, x, g, a, G, rhs, lo, hi):
        step = m // G
        sol = (rhs // G) * pow(a // G, -1, step) % step if step > 1 else 0
        for f in (0, 1e-6, 1e-4, 1e-3, 1e-2, 3e-2, 0.1, 0.2, 0.3, 0.45):
            start = lo + int(f * (hi - lo))
            e = start + (sol - start) % step
            tries = 0
            while e + g <= hi and tries < 40:
                if lab(b, X, T, e) == lab(b, X, T, e + g):
                    return (e, e + g, g)
                e += step; tries += 1
        import random
        rng = random.Random(g ^ x)
        nst = (hi - g - lo) // step
        for _ in range(300 if nst > 50 else 0):
            e = lo + (sol - lo) % step + step * rng.randrange(nst)
            if e + g <= hi and lab(b, X, T, e) == lab(b, X, T, e + g):
                return (e, e + g, g)
        return None

def candidates(i, j):
    m = 2**i * 3**j
    offs = [2, -2, 3, -3] + ([4, -4] if i == 3 else [])
    return m, [(r, d, m//6*r + d) for d in offs for r in range(7) if 0 < m//6*r + d < m]

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "exact":
        limit = int(sys.argv[2]); pairs = [tuple(map(int, s.split(","))) for s in sys.argv[3:]]
        for (i, j) in pairs:
            m, C = candidates(i, j); t0 = time.time(); worst = (0, 0)
            for (r, d, x) in C:
                J, K, bar = exact_ends(m, x, limit)
                flag = "" if (J is not None and K is not None and J < bar and K < bar) else "  <-- NO REPEAT BEFORE LIMIT"
                print(f"m={m} i={i} j={j} r={r} d={d:+d} x={x} J={J} K={K} bar={bar}{flag}")
                if J is not None and K is not None: worst = max(worst, (max(J, K), 0))
            print(f"# base m={m}: {len(C)} digits, max end {worst[0]}, {time.time()-t0:.1f}s", flush=True)

def certify(i, j, scan):
    """every candidate digit: exact ends if a repeat occurs within `scan` positions, else a certified cube pair."""
    m, C = candidates(i, j); bar = (m + 9) // 10; out = []
    for (r, d, x) in C:
        J, K, _ = exact_ends(m, x, scan)
        hi = lo = None
        if K is None:
            hi = gap_pair(m, x, 1)
        if J is None:
            lo = gap_pair(m, x, -1)
        ok = (K is not None or hi is not None) and (J is not None or lo is not None)
        out.append((r, d, x, J, K, hi, lo, ok))
    return m, bar, out

if __name__ == "__main__" and sys.argv[1] in ("certify", "upper"):
    scan = int(sys.argv[2]); pairs = [tuple(map(int, s.split(","))) for s in sys.argv[3:]]
    nbad = 0; ndig = 0; nexact = 0
    for (i, j) in pairs:
        t0 = time.time()
        m, bar, out = certify(i, j, scan)
        for (r, d, x, J, K, hi, lo, ok) in out:
            ndig += 1; nexact += (J is not None and K is not None)
            if not ok: nbad += 1
            print(f"m={m} i={i} j={j} r={r} d={d:+d} J={J} K={K} hiPair={hi} loPair={lo} bar={bar}{'' if ok else '  <-- NOT CERTIFIED'}")
        print(f"# base m={m} i={i} j={j}: {len(out)} digits, {time.time()-t0:.1f}s", flush=True)
    print(f"# TOTAL digits={ndig} both-ends-exact={nexact} not-certified={nbad}")
