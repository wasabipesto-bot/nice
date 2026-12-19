# PR 104 referee A: numerical tests of the conclusions of `placed`, `translate8`, `shortTranslate8`
# (noncubes allowed, parameters at the edges of the hypotheses) and controls on real digits at the three
# residual triples.  Own code from the definitions; standard library only.
#   Z(k) = floor(raw(k) / (2 m^3)) mod (m+1),  raw(k) = (m+1) X (m^2 k (k-1) + 2 m k + 2)   (floor division)
import sys, random, math
from array import array

def Zf(m, X, k):
    return ((m + 1) * X * (m * m * k * (k - 1) + 2 * m * k + 2) // (2 * m ** 3)) % (m + 1)

def labels(m, X, k0, n):
    """Z(k0), ..., Z(k0+n-1) by exact incremental arithmetic modulo N = 2m^3(m+1)."""
    T = 2 * m ** 3; b = m + 1; N = T * b
    raw = lambda k: b * X * (m * m * k * (k - 1) + 2 * m * k + 2)
    r = raw(k0) % N
    d = (raw(k0 + 1) - raw(k0)) % N
    s = (2 * b * X * m * m) % N
    out = array('q', [0]) * n
    for i in range(n):
        out[i] = r // T
        r += d
        if r >= N: r -= N
        d += s
        if d >= N: d -= N
    return out

def longest_injective(z, b):
    last = array('q', [-1]) * b
    left = 0; best = 0; best_at = 0
    for i, v in enumerate(z):
        if last[v] >= left: left = last[v] + 1
        last[v] = i
        if i - left + 1 > best: best = i - left + 1; best_at = left
    return best, best_at

def window_len(m):  # number of integers in [a, a + 49m/500) for integer a
    return -(-49 * m // 500)

def test_placed(rng, trials, log):
    bad = 0; done = 0
    while done < trials:
        G = rng.choice([1, 2, 3, 4, 8, 9, 6, 12])
        q = rng.choice([1, 1, 2, 3, 4])
        c = rng.choice([5, 5, 7, 9, 13, 25])
        Hmin = 2 * (c + 2) ** 2
        H = rng.choice([Hmin, Hmin + 1, Hmin + rng.randrange(0, 400)])
        D = rng.choice([1, 2, 3, 7, rng.randrange(1, 40)])
        m = G * D * H
        if not (500 * (H + 6 * c * q * D) < 49 * m): continue
        hmax = (c * m) // (4 * (m + 1))
        if hmax < 1: continue
        h = rng.choice([1, -1]) * rng.randrange(1, hmax + 1)
        if math.gcd(2 * h, H) != 1: continue
        if math.gcd(q, m) != 1: continue
        X0 = (G * h * pow(q, -1, m)) % m
        ok = False
        for kk in range(0, 2 * G * q + 2):
            X = X0 + m * kk + m * rng.randrange(-50, 50) * 2 * G * q
            if (q * X - G * h) % m: continue
            B = (q * X - G * h) // m
            if (2 * B) % G == 0: ok = True; break
        if not ok: continue
        if 4 * abs(h) * (m + 1) > c * m: continue
        W = window_len(m)
        span = 4 * m + 3 * W
        z = labels(m, X, -2 * m - W, span)
        best, at = longest_injective(z, m + 1)
        done += 1
        if best >= W:
            bad += 1
            log(f"PLACED FAIL G={G} D={D} H={H} q={q} c={c} h={h} X={X} m={m}: run {best} >= W {W} at k={-2*m-W+at}")
    log(f"placed: {done} random instances (noncubes, edges c=5 / H=2(c+2)^2 / D=1 included), k-range 4m+3W each, failures {bad}")

def pair_hits(m, X, R, k0, n):
    """positions l in [k0, k0+n) with Z(l) = Z(l+2R)"""
    z = labels(m, X, k0, n + 2 * R)
    return [k0 + i for i in range(n) if z[i] == z[i + 2 * R]]

def test_translate(params, log, tag):
    for (H, R, A, e, ranges) in params:
        m = 8 * R * H
        X = 4 * m * A + 24 * e
        worst = 0; fails = 0
        for k0 in ranges:
            n = m // 12 * 3
            hits = pair_hits(m, X, R, k0, n)
            # for every a in [k0, k0 + n - m//12): least hit l >= a must satisfy 12(l+2R-a) < m
            j = 0
            amax = k0 + n - m // 12 - 2 * R
            if not hits:
                fails += 1; continue
            # scan a over the range using the hit list
            prev = k0
            for l in hits:
                # all a in (prev_hit, l] have least hit l; worst a is prev_hit+1 (or k0)
                a = prev
                if a > amax: break
                need = 12 * (l + 2 * R - a)
                worst = max(worst, (l + 2 * R - a) / m)
                if not need < m:
                    fails += 1
                prev = l + 1
            if prev <= amax:
                fails += 1
        log(f"{tag} H={H} R={R} m={m} A={A} e={e}: worst (l+2R-a)/m = {worst:.5f} (< 1/12 = .08333 needed), failures {fails}")

def roots_rows(m):
    """real digits of the three residual triples at modulus m: list of (triple, x, sign)"""
    out = []
    def add(trip, x, e):
        g, Q, t = trip
        if 1 <= x < m and math.gcd(m, x * x) == g and (Q * x ** 3 - e * g * t) % (g * m) == 0:
            out.append((trip, x, e))
    if m % 3 == 0 and m % 9 and m % 2:
        U = m // 3
        for y in range(1, U):
            v = (3 * y * y * y) % U
            if v == 2 % U: add((3, 1, 6), 3 * y, 1)
            elif v == (-2) % U: add((3, 1, 6), 3 * y, -1)
    if m % 9 == 0 and m % 27 and m % 2:
        V = m // 3
        for y in range(1, V):
            v = (4 * y * y * y) % V
            if v == 1: add((9, 4, 3), 3 * y, 1)
            elif v == V - 1: add((9, 4, 3), 3 * y, -1)
    if m % 4 == 0 and m % 3:
        V = m // 2
        two = V & -V; U = V // two
        ru = {1: [], -1: []}
        for y in range(U):
            v = (y * y * y) % U
            for e in (1, -1):
                if v == (3 * e) % U: ru[e].append(y)
        for e in (1, -1):
            r2 = [y for y in range(1, two, 2) if (y * y * y - 3 * e) % two == 0]
            for a in ru[e]:
                for c2 in r2:
                    # CRT y = a mod U, y = c2 mod two
                    y = (a + U * (((c2 - a) * pow(U, -1, two)) % two)) % V if two > 1 else a
                    add((4, 1, 6), 2 * y, e)
    return out

def test_real(mods, per, log, rng):
    for name, m in mods:
        digs = roots_rows(m)
        W = window_len(m); E = -(-m // 10)
        log(f"real m={m} ({name}): {len(digs)} residual digits; W={W}, E={E}")
        rng.shuffle(digs)
        for trip, x, e in digs[:per]:
            X = x ** 3
            z = labels(m, X, -2 * W, 4 * W)
            best, at = longest_injective(z, m + 1)
            # low run: Z(-1), Z(-2), ... distinct ; high run: Z(0), Z(1), ... distinct
            low = 0; seen = set()
            for i in range(2 * W - 1, -1, -1):
                if z[i] in seen: break
                seen.add(z[i]); low += 1
            high = 0; seen = set()
            for i in range(2 * W, 4 * W):
                if z[i] in seen: break
                seen.add(z[i]); high += 1
            flag = "FAIL" if best >= W else "ok"
            log(f"  {flag} {trip} x={x} e={e}: longest injective run in [-2W,2W) {best} ({best/m:.5f} m) < W; "
                f"run from -1 down {low} ({low/m:.5f} m), from 0 up {high} ({high/m:.5f} m)")

if __name__ == "__main__":
    part = sys.argv[1]
    rng = random.Random(20261219)
    log = lambda s: print(s, flush=True)
    if part == "placed":
        test_placed(rng, int(sys.argv[2]), log)
    elif part == "translate":
        P = []
        for (H, R) in [(61, 144), (61, 145), (61, 146), (67, 150), (449, 144), (449, 256), (1001, 145), (73, 4096), (61, 1024)]:
            if R % 1 == 0 and (3 * H) % R != 0 and math.gcd(6, H) == 1:
                m = 8 * R * H
                P.append((H, R, rng.randrange(-m, m), rng.choice([1, -1]), [-m, -m // 2, 0, m // 3]))
        test_translate(P, log, "translate8")
        # contrast: R | 3H (hypothesis violated)
        test_translate([(61, 183, 5, 1, [0, -20000]), (67, 201, 7, -1, [0])], log, "contrast R|3H")
    elif part == "short":
        P = []
        for H in [7, 11, 13, 17, 19, 29, 49, 59]:
            R = 16_000_000 // (8 * H) + 1
            m = 8 * R * H
            P.append((H, R, rng.randrange(-m, m), rng.choice([1, -1]), [-m // 12 * 3 - 1, 0]))
        test_translate(P, log, "shortTranslate8")
    elif part == "real":
        def isp(n):
            if n < 2: return False
            i = 2
            while i * i <= n:
                if n % i == 0: return False
                i += 1
            return True
        def P2(lo):  # least prime >= lo, = 2 mod 3, not 5
            p = lo
            while not (isp(p) and p % 3 == 2 and p != 5 and p != 2): p += 1
            return p
        M0 = 16_000_000
        mods = []
        p = P2(2309); p2 = P2(p + 20); mods.append(("3*P*P' (3,1,6)", 3 * p * p2))
        p = P2(2310); mods.append(("3*P^2 (3,1,6)", 3 * p * p))
        p = P2(M0 // 33 + 1); mods.append(("3*11*P (3,1,6)", 3 * 11 * p))
        p = P2(1334); p2 = P2(p + 10); mods.append(("9*P*P' (9,4,3)", 9 * p * p2))
        p = P2(M0 // 99 + 1); mods.append(("9*11*P (9,4,3)", 9 * 11 * p))
        p = P2(1334); mods.append(("9*P^2 (9,4,3)", 9 * p * p))
        p = P2(2001); p2 = P2(p + 10); mods.append(("4*P*P' j=0", 4 * p * p2))
        p = P2(M0 // 44 + 1); mods.append(("4*11*P j=0", 4 * 11 * p))
        p = P2(M0 // 88 + 1); mods.append(("8*11*P j=1", 8 * 11 * p))
        p = P2(1415); p2 = P2(p + 10); mods.append(("8*P*P' j=1", 8 * p * p2))
        p = P2(M0 // 16 + 1); mods.append(("16*P j=2", 16 * p))
        p = P2(M0 // 128 + 1); mods.append(("128*P j=5", 128 * p))
        p = P2(M0 // 4096 + 1); mods.append(("4096*P j=10", 4096 * p))
        mods.append(("4*2^14*451 (H=451, D=2^13)", 4 * 2 ** 14 * 451))
        mods.append(("4*2^14*449 (H=449, translate8)", 4 * 2 ** 14 * 449))
        mods.append(("4*2^17*59 (H=59, short)", 4 * 2 ** 17 * 59))
        mods.append(("4*2^20*11 (H=11, short)", 4 * 2 ** 20 * 11))
        mods.append(("4*2^20*7 (H=7, U=7: expect none)", 4 * 2 ** 20 * 7))
        p = P2(M0 // 4 + 1); mods.append(("EXCEPTION 4P", 4 * p))
        p = P2(M0 // 9 + 1); mods.append(("EXCEPTION 9P", 9 * p))
        p = P2(M0 // 3 + 1); mods.append(("EXCEPTION 3P", 3 * p))
        for n, m in mods:
            assert m > M0 and m % 5 and m % 4 != 2, (n, m)
        test_real(mods, int(sys.argv[2]), log, rng)
