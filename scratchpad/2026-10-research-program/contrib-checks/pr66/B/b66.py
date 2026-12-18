#!/usr/bin/env python3
# Referee B, PR 66: own exact tests (standard library only). Written from the mathematics, not from check.py.
# Z(k) = floor(b*{F(k)/m}), F(k) = X*C(k,2) + X*k/m + X/m^2, computed as an exact integer floor.
import sys, math, random, time
from itertools import product

def Zk(m, X, k):
    b = m + 1
    num = b * X * (m * m * k * (k - 1) + 2 * m * k + 2)   # = 2 m^3 * b F(k)/m
    return (num // (2 * m ** 3)) % b

def vpart(m):
    e = f = 0
    while m % 2 == 0: m //= 2; e += 1
    while m % 3 == 0: m //= 3; f += 1
    return e, f, m

# ---------- T0: Z against true cube digits (long division and b-adic inverse), small m ----------
def t0():
    bad = tot = 0
    for m in list(range(9, 400, 9)) + [1152, 1143, 2016, 4536]:
        b = m + 1
        for x in range(1, m):
            X = x ** 3
            # high digits j>=1 of (x/m)^3 = X/m^3 in base b
            for j in range(1, 12):
                d = (X * b ** j // m ** 3) % b
                tot += 1; bad += d != Zk(m, X, j - 1)
            # low digits j>=0 of the b-adic -X/m^3
            P = b ** 12
            V = (-X * pow(m ** 3, -1, P)) % P
            for j in range(12):
                d = (V // b ** j) % b
                tot += 1; bad += d != Zk(m, X, -j - 1)
    print(f"T0 Z vs cube digits: {tot} digits, {bad} mismatches", flush=True)

# ---------- T1: which g=9 classes occur, brute force over all x ----------
CLASSES = [(1, 27), (1, 54), (2, 27), (2, 54), (3, 27)]
def t1():
    for R, H in [(2, 7), (4, 7), (8, 7), (16, 11), (3, 7), (9, 7), (27, 13), (6, 7), (12, 11), (18, 13), (36, 7),
                 (24, 35), (54, 11), (2, 385), (3, 385), (64, 13), (81, 7), (32, 49), (1, 7), (1, 13)]:
        m = 9 * R * H
        seen = {}
        n9 = 0
        for x in range(3, m, 3):
            if math.gcd(x * x, m) != 9: continue
            n9 += 1
            X = x ** 3
            for (Q, T), e in product(CLASSES, (1, -1)):
                if (Q * X - e * T) % (9 * m) == 0:
                    A = (Q * X - e * T) // (9 * m)
                    key = (Q, T, "A even" if A % 2 == 0 else "A odd", "gcdQA=1" if math.gcd(Q, A) == 1 else "gcdQA>1")
                    seen[key] = seen.get(key, 0) + 1
        print(f"T1 m={m} (R={R}, H={H}, v2,v3={vpart(m)[:2]}): {n9} digits g=9; classes {sorted(seen.items())}", flush=True)

# ---------- digits in the surviving classes, by CRT ----------
def cube_roots(c, mod):
    # all y mod `mod` with y^3 = c (mod mod), by brute force on each prime power then CRT
    fac = {}
    n = mod; p = 2
    while p * p <= n:
        while n % p == 0: fac[p] = fac.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: fac[n] = fac.get(n, 0) + 1
    sols = [(0, 1)]
    for p, k in fac.items():
        q = p ** k
        if q <= 10 ** 6:
            rs = [r for r in range(q) if (r ** 3 - c) % q == 0]
        else:  # q = 2^k or 3^k large: lift from small level by checking candidates r + t*q0
            q0 = p ** 6
            rs = [r for r in range(q0) if (r ** 3 - c) % q0 == 0]
            cur = q0
            while cur < q:
                nxt = cur * p
                rs = [r + t * cur for r in rs for t in range(p) if ((r + t * cur) ** 3 - c) % nxt == 0]
                cur = nxt
        new = []
        for (a, M) in sols:
            for r in rs:
                # CRT a mod M, r mod q
                t = ((r - a) * pow(M, -1, q)) % q
                new.append((a + M * t, M * q))
        sols = new
    return sorted(s for s, _ in sols)

def class_of(m, x):
    X = x ** 3
    out = []
    for (Q, T), e in product(CLASSES, (1, -1)):
        if (Q * X - e * T) % (9 * m) == 0:
            A = (Q * X - e * T) // (9 * m)
            out.append((Q, T, e, A))
    return out

def class_digits(m, R, H, cap=6, seed=1):
    rnd = random.Random(seed)
    xs = set()
    for e in (1, -1):
        mods = [3 * R * H] + ([3 * R * H // 2] if R % 2 == 0 else [])
        for mod in mods:
            ys = cube_roots(e % mod, mod)
            lifts = [y + j * mod for y in ys for j in range(3 * R * H // mod)]
            for y in lifts:
                x = 3 * y
                if 0 < x < m and math.gcd(x * x, m) == 9 and class_of(m, x):
                    xs.add(x)
    xs = sorted(xs)
    pick = set([xs[0], xs[-1]]) if xs else set()
    rest = [x for x in xs if x not in pick]
    rnd.shuffle(rest)
    # prefer one of each class kind
    kinds = {}
    for x in rest:
        k = tuple(sorted((c[0], c[1]) for c in class_of(m, x)))
        kinds.setdefault(k, x)
    pick |= set(kinds.values())
    for x in rest:
        if len(pick) >= cap: break
        pick.add(x)
    return len(xs), sorted(pick)

# ---------- T2: exact shift identity at every l of the right class ----------
def shift_ok(m, R, H, X, e, A2, l):
    # A2 from 2X = 9mA2 + 54e. Claim: if 3e(2l+2R-1)+A2 = 0 mod H then
    # bF(l+2R)/m - bF(l)/m - 6eb/(Hm) is a multiple of b.  (times 2m^3: integers)
    b = m + 1
    N = lambda k: b * X * (m * m * k * (k - 1) + 2 * m * k + 2)
    diff = N(l + 2 * R) - N(l) - e * 108 * b * m * R      # 6eb/(Hm) * 2m^3 = 12 e b m^2/H = 108 e b m R
    return diff % (2 * m ** 3 * b) == 0

# ---------- T3: collisions Z(l) = Z(l+2R) and windows ----------
def residue_l0(m, R, H, A2, e):
    # l with 3e(2l+2R-1) + A2 = 0 mod H
    return ((-A2 - 3 * e * (2 * R - 1)) * pow(6 * e, -1, H)) % H

def t3_full(m, R, H, x):
    """Scan EVERY l in the window region [-E-2R, E] (all residues), list all collisions at gap 2R,
    and check every window [a, a+m/20) for a in the two end windows; also exact cube-only end bounds."""
    X = x ** 3
    E = -(-m // 10)
    cls = class_of(m, x)
    Q, T, e, A0 = cls[0]
    A2 = 2 * A0 if (Q, T) == (1, 27) else A0
    assert 2 * X == 9 * m * A2 + 54 * e, (Q, T)
    l0 = residue_l0(m, R, H, A2, e)
    lo, hi = -E - 2, E + 2
    hits = []
    offclass = 0
    for l in range(lo, hi - 2 * R):
        if Zk(m, X, l) == Zk(m, X, l + 2 * R):
            hits.append(l)
            if (l - l0) % H: offclass += 1
    # the windows the ends need: low end cube positions [-E, -1], high end [2, E-5]
    W = m / 20
    worst = 0.0
    import bisect
    W20 = -(-m // 20)
    amax_low, amax_high = -W20, E - 5 - W20 + 1      # windows of length ceil(m/20) inside [-E,-1] and [2,E-5]
    cand = list(range(-E, -E + 2 * H + 1)) + list(range(2, 2 + 2 * H + 1)) + [h + 1 for h in hits]
    for a in cand:
        if not (-E <= a <= amax_low or 2 <= a <= amax_high): continue
        j = bisect.bisect_left(hits, a)
        if j == len(hits):
            worst = float('inf'); break
        need = hits[j] + 2 * R - a + 1          # positions a..hits[j]+2R
        worst = max(worst, need / m)
    # cube-only end bounds: first repeat in Z(-1), Z(-2), ... and Z(2), Z(3), ...
    def first_rep(seq_k):
        seen = set(); n = 0
        for k in seq_k:
            z = Zk(m, X, k)
            if z in seen: return n
            seen.add(z); n += 1
        return n
    BJ = first_rep(range(-1, -E - 1, -1))
    BK = first_rep(range(2, E + 2))
    return dict(cls=(Q, T, e), l0=l0, nhits=len(hits), offclass=offclass, worst_window_frac=worst,
                BJ=BJ, BK=BK, E=E, ok=(worst < 1 / 20 and BJ < E and BK + 6 < E))

def own_first_hit(m, R, H, x, a, maxsteps):
    """From a: first k >= a in the class, then i = 0,1,2,... along k + 2H i until Z(l)=Z(l+2R). Pure scan."""
    X = x ** 3
    Q, T, e, A0 = class_of(m, x)[0]
    A2 = 2 * A0 if (Q, T) == (1, 27) else A0
    l0 = residue_l0(m, R, H, A2, e)
    k = a + ((l0 - a) % H)
    for i in range(maxsteps):
        l = k + 2 * H * i
        if Zk(m, X, l) == Zk(m, X, l + 2 * R):
            return l, i
    return None, maxsteps

def own_phase_hit(m, R, H, x, a):
    """For m too large to scan: my own phase argument. psi(i) = {e b F(k+2Hi)/m}; its first difference
    w_i = w_0 + i*c (mod 1), c = 108 H^2/m (exactly, mod 1). Jump to the first i with w_i in [1/32, 1/16) then
    scan 40 steps for psi in (0, 1/8]; finally verify Z(l) = Z(l+2R) exactly and the window."""
    X = x ** 3
    b = m + 1
    Q, T, e, A0 = class_of(m, x)[0]
    A2 = 2 * A0 if (Q, T) == (1, 27) else A0
    l0 = residue_l0(m, R, H, A2, e)
    k = a + ((l0 - a) % H)
    D = 2 * m ** 3
    f = lambda i: e * b * X * (m * m * (k + 2 * H * i) * (k + 2 * H * i - 1) + 2 * m * (k + 2 * H * i) + 2)
    w0 = (f(1) - f(0)) % D
    c = (f(2) - 2 * f(1) + f(0)) % D
    assert c == (216 * m * m * H * H) % D, "second difference"
    # smallest i >= 0 with (w0 + i c) mod D in [D/32, D/16): w0 + i c increases by c << D/32 per step
    target = D // 32
    t = (target - w0) % D
    i0 = -(-t // c)
    for i in range(i0, i0 + 40):
        if (f(i) % D) > 0 and 8 * (f(i) % D) <= D:
            l = k + 2 * H * i
            zl, zr = Zk(m, X, l), Zk(m, X, l + 2 * R)
            return l, i, zl == zr, (l + 2 * R - a) / m
    return None, None, False, None

def main():
    mode = sys.argv[1]
    t_start = time.time()
    if mode == "t0": t0()
    if mode == "t1": t1()
    if mode == "t2":
        rnd = random.Random(7)
        tot = bad = 0
        for (R, H) in [(2 ** 19, 7), (3 ** 12, 7), (2 * 3 ** 12, 11), (4 * 3 ** 11, 13), (3 * 2 ** 18, 35), (2 ** 30, 31885),
                       (3 ** 20, 31883), (2 ** 10 * 3 ** 10, 7), (2, 7), (3, 11), (4, 13), (9, 7), (6, 35)]:
            m = 9 * R * H
            n, xs = class_digits(m, R, H, cap=5)
            for x in xs:
                X = x ** 3
                Q, T, e, A0 = class_of(m, x)[0]
                A2 = 2 * A0 if (Q, T) == (1, 27) else A0
                l0 = residue_l0(m, R, H, A2, e)
                for _ in range(200):
                    l = l0 + H * rnd.randrange(-10 ** 6, 10 ** 6)
                    tot += 1; bad += not shift_ok(m, R, H, X, e, A2, l)
                    # and off the class the shift is NOT within 1/H of an integer multiple of b (sanity)
        print(f"T2 exact shift identity: {tot} (m, x, l) cases, {bad} failures", flush=True)
    if mode == "t3":
        # full scans (all l) at moduli meeting R >= 50000 H where affordable, and small-R controls outside it
        cases = [(2 ** 19, 7), (3 ** 12, 7), (4 * 3 ** 11, 7), (3 * 2 ** 18, 7), (2 ** 20, 11)]
        controls = [(2, 7), (4, 7), (8, 7), (3, 7), (9, 7), (6, 7), (12, 7), (2, 11), (3, 11), (2, 13), (4, 385),
                    (2 ** 8, 7), (3 ** 6, 7), (2 ** 10, 11)]
        which = sys.argv[2]
        cases2 = [(2 * 3 ** 12, 7), (9 * 2 ** 16, 7), (2 ** 20, 13), (3 ** 13, 11), (2 * 3 ** 13, 35), (2 ** 21, 17)]
        for (R, H) in {"cases": cases, "controls": controls, "cases2": cases2}[which]:
            m = 9 * R * H
            n, xs = class_digits(m, R, H, cap=3 if which != "controls" else 6)
            for x in xs:
                t = time.time()
                r = t3_full(m, R, H, x)
                print(f"T3 m={m} R={R} H={H} v2,v3={vpart(m)[:2]} R>=50000H:{R >= 50000 * H} ndig={n} x={x} {r} "
                      f"({time.time() - t:.0f}s)", flush=True)
    if mode == "t4":
        # huge m: my own phase jump, exact verification of the collision and the window, many a
        rnd = random.Random(11)
        for (R, H) in [(2 ** 50, 7), (3 ** 32, 7), (2 * 3 ** 31, 7), (4 * 3 ** 31, 11), (2 ** 49 * 3, 13), (2 ** 44, 31885),
                       (3 ** 28, 31883), (2 ** 21 * 3 ** 14, 29), (2 ** 45, 35), (2 ** 35, 31885)]:
            m = 9 * R * H
            n, xs = class_digits(m, R, H, cap=5)
            E = -(-m // 10)
            for x in xs:
                worst = 0; allok = True; maxi = 0
                for a in [-E, -E + 1, 2, 3] + [rnd.randrange(-E, E) for _ in range(25)]:
                    l, i, ok, frac = own_phase_hit(m, R, H, x, a)
                    if l is None or not ok or frac >= 1 / 20: allok = False
                    else:
                        worst = max(worst, frac); maxi = max(maxi, i)
                print(f"T4 m={m:.4e} R={R} H={H} v2,v3={vpart(m)[:2]} R>=50000H:{R >= 50000 * H} x={x} "
                      f"class={class_of(m, x)[0][:3]} all29ok={allok} worst(l+2R-a)/m={worst:.5f} max_i={maxi}", flush=True)
    if mode == "t5":
        # pure scan from the end windows at moderately large m (no phase theory): delay to the first hit
        for (R, H) in [(2 ** 24, 7), (3 ** 16, 7), (2 ** 22, 13), (2 ** 30, 31885)]:
            m = 9 * R * H
            E = -(-m // 10)
            n, xs = class_digits(m, R, H, cap=3)
            for x in xs:
                for a in (-E, 2):
                    l, i = own_first_hit(m, R, H, x, a, 3 * 10 ** 6)
                    print(f"T5 m={m} H={H} x={x} a={a} first hit l={l} i={i} (l+2R-a)/m="
                          f"{(l + 2 * R - a) / m if l is not None else None}", flush=True)
    print(f"done {mode} in {time.time() - t_start:.0f}s", flush=True)

if __name__ == "__main__":
    main()
