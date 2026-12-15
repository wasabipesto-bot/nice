# Referee B, PR 36: exact tests of the end bound at cofactor eight (own code; standard library only).
# Usage: python3 -I ends8.py validate          (small-m validation of the digit formulas against long division
#                                               and b-adic expansion by big integers)
#        python3 -I ends8.py run P CAP [names]  (constructed class digits at prime P; for each digit and each end,
#                                               scan cube positions in order and stop at the first cube digit equal
#                                               to a square digit inside the window; report positions)
import sys, random, math

def is_prime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def C2(k): return k * (k - 1) // 2

class Digit:
    def __init__(self, m, x):
        self.m, self.b, self.x = m, m + 1, x
        self.X = x ** 3
        self.B, self.s = divmod(x * x, m)
        self.m3 = m ** 3
        self.g = math.gcd(self.s, m)
        self.mg = m // self.g
        self.sinv = pow(self.s // self.g, -1, self.mg) if self.mg > 1 else 0
    def D(self, k):   # cube digit: low digit j is D(-j-1), high digit j is D(j-1)
        m, X = self.m, self.X
        r = (X * C2(k) * m * m + X * k * m + X) % self.m3
        return self.b * r // self.m3
    def sq_low(self, p):   # low square digit p >= 2 (Lemma 1(a) of XII-5)
        N = ((p + 1) * self.s - self.B - 1) % self.m
        return N + (1 if N >= self.s else 0)
    def sq_high(self, p):  # high square digit p >= 1 (Lemma 1(b))
        N = (self.B + (p - 1) * self.s) % self.m
        return N + (1 if N >= self.m - self.s else 0)
    def _solve(self, rhs):  # all p mod m/g with p*s = rhs (mod m); returns least nonneg rep or None
        if rhs % self.g: return None
        return (rhs // self.g) * self.sinv % self.mg
    def inv_low(self, y, lo, hi):  # p in [lo,hi] with sq_low(p) == y
        out = []
        for N in (y, y - 1):
            if N < 0 or N >= self.m: continue
            if (N >= self.s) != (N == y - 1): continue
            p1 = self._solve(N + self.B + 1)   # p+1
            if p1 is None: continue
            p = (p1 - 1) % self.mg
            while p < lo: p += self.mg
            while p <= hi:
                out.append(p); p += self.mg
        return out
    def inv_high(self, y, lo, hi):
        out = []
        for N in (y, y - 1):
            if N < 0 or N >= self.m: continue
            if (N >= self.m - self.s) != (N == y - 1): continue
            pm1 = self._solve(N - self.B)
            if pm1 is None: continue
            p = (pm1 + 1) % self.mg
            while p < lo: p += self.mg
            while p <= hi:
                out.append(p); p += self.mg
        return out

def validate():
    random.seed(1)
    bad = 0; n = 0
    for P in (11, 13, 101, 103):
        m = 8 * P; b = m + 1
        J = 32; bJ = b ** J
        for x in range(1, m):
            d = Digit(m, x)
            # high digits by long division
            for e, f in ((2, d.sq_high), (3, None)):
                me = m ** e; xe = x ** e
                for j in range(1, 25):
                    dig = b * (pow(b, j - 1, me) * xe % me) // me
                    want = f(j) if e == 2 else d.D(j - 1)
                    n += 1; bad += (dig != want)
            # low digits: b-adic expansions of x^2/m^2 and -x^3/m^3
            V2 = x * x * pow(m * m, -1, bJ) % bJ
            V3 = (-x ** 3) * pow(m ** 3, -1, bJ) % bJ
            for j in range(0, 25):
                d2 = V2 // b ** j % b; d3 = V3 // b ** j % b
                if j >= 2:
                    n += 1; bad += (d2 != d.sq_low(j))
                n += 1; bad += (d3 != d.D(-j - 1))
            # inverses
            for p in range(2, 25):
                if p not in d.inv_low(d.sq_low(p), 2, 24): bad += 1
                if p not in d.inv_high(d.sq_high(p), 2, 24): bad += 1
                n += 2
    print(f"validate: {n} digit comparisons and inverse checks, {bad} mismatches")

def in_K8(m, x):
    if math.gcd(x * x, m) != 4: return False
    r = x ** 3 % (4 * m)
    return r in (8, 24, 4 * m - 8, 4 * m - 24)

def cube_roots(c, P):
    c %= P
    if P % 3 == 2:
        return [pow(c, (2 * P - 1) // 3, P)]
    # P = 1 mod 3: brute force via a generator of the cube roots of unity and a root found by search on c = +-1 only
    if c not in (1, P - 1): return []
    for gg in range(2, 1000):
        w = pow(gg, (P - 1) // 3, P)
        if w != 1: break
    base = 1 if c == 1 else P - 1
    return sorted({base, base * w % P, base * w * w % P})

def crt(r1, m1, r2, m2):
    return (r1 + m1 * ((r2 - r1) * pow(m1, -1, m2) % m2)) % (m1 * m2)

def build(P):
    m = 8 * P; out = []
    # even, g = 4: x = 2y, y odd, q*Y = 4P*a + v, gcd(q,a) = 1
    for q, v in [(1, 5), (1, 7), (1, 15), (2, 2), (2, 4), (2, 6), (3, 1), (3, 5), (4, 2), (5, 1), (7, 3), (15, 1),
                 (1, 1), (1, 3)]:
        for sg in (1, -1):
            vv = sg * v
            for z in cube_roots(vv * pow(q, -1, P), P):
                for y4 in (1, 3):
                    y = crt(z, P, y4, 4)
                    if y == 0 or y >= 4 * P: continue
                    Y = y ** 3
                    if (q * Y - vv) % (4 * P): continue
                    a = (q * Y - vv) // (4 * P)
                    if math.gcd(q, a) != 1: continue
                    out.append((f"g4 q={q} v={vv}", 2 * y))
    # even, g = 8: x = 4u, q*u^3 = P*a + eps, gcd(q,a) = 1
    for q in range(1, 8):
        for eps in (1, -1):
            for z in cube_roots(eps * pow(q, -1, P), P):
                for u in (z, z + P):
                    if u == 0 or u >= 2 * P: continue
                    a = (q * u ** 3 - eps) // P
                    if math.gcd(q, a) != 1: continue
                    out.append((f"g8 q={q} eps={eps}", 4 * u))
    # odd, case I: q*X = 4P*A + tau, A odd, q odd;  case II: X = mA + tau
    for q, tau in [(1, 1), (1, 3), (3, 1), (3, 7), (5, 3), (15, 1)]:
        for sg in (1, -1):
            t = sg * tau
            for z in cube_roots(t * pow(q, -1, P), P):
                x8 = (t + 4 * P) * pow(q, -1, 8) % 8
                x = crt(z, P, x8, 8)
                if x % 2 == 0: continue
                out.append((f"odd-I q={q} tau={t}", x))
    for tau in (3, 9):
        for sg in (1, -1):
            t = sg * tau
            for z in cube_roots(t, P):
                x = crt(z, P, t % 8, 8)
                out.append((f"odd-II tau={t}", x))
    out.append(("odd-II x=1", 1)); out.append(("odd-II x=m-1", m - 1))
    seen = set(); res = []
    for name, x in out:
        if x in seen or not (1 <= x < m): continue
        seen.add(x); res.append((name, x))
    return res

def scan_stride(P, d, end, nsamp, E):
    # sample cube positions over the whole window at a fixed stride (first hit by position order of the samples)
    best = None
    lo, hi = (0, E - 1) if end == "low" else (3, E - 4)
    stride = max(1, (hi - lo) // nsamp)
    for j in range(lo, hi + 1, stride):
        if end == "low":
            y = d.D(-j - 1); ps = d.inv_low(y, 2, E - 3)
            if ps:
                assert d.sq_low(ps[0]) == y
                bd = max(j, ps[0])
                if best is None or bd < best[2]: best = (j, ps[0], bd)
        else:
            y = d.D(j - 1); ps = d.inv_high(y, 2, E - 3)
            if ps:
                assert d.sq_high(ps[0]) == y
                bd = max(ps[0] + 2, j + 3)
                if best is None or bd < best[2]: best = (j, ps[0], bd)
    return best, stride

def refl(P, d, end, E, q, eps, a):
    # section 2.1 of the contribution: S with P | 4 eps (S-1) + a; e = 1 or 2 by parity of S; e' = e + 16;
    # pairs (k-, k+) = ((S-qe)/2, (S+qe)/2) and (k- - 8q, (S+qe')/2). Cube positions k as in D(k).
    kmin, kmax = (-E, -1) if end == "low" else (2, E - 5)
    S0 = (-a * pow(4 * eps, -1, P) + 1) % P
    out = []
    S = S0
    while S < 2 * kmin: S += P
    while S - P >= 2 * kmin: S -= P
    while S <= 2 * kmax:
        e = 1 if S % 2 else 2
        ep = e + 16
        if 2 * kmin + q * ep <= S <= 2 * kmax - q * ep:
            km, kp = (S - q * e) // 2, (S + q * e) // 2
            km2, kp2 = km - 8 * q, (S + q * ep) // 2
            c1 = d.D(km) == d.D(kp); c2 = d.D(km2) == d.D(kp2)
            out.append((S, c1, c2, km2, kp2))
        S += P
    return out

def scan(P, d, end, cap, E):
    # low: cube digit j = D(-j-1), j = 0..E-1; square positions 2..E-3 (both inside the first E low digits)
    # high: cube digit j = D(j-1), j = 3..E-4; square digits 2..E-3; then K <= max(p+2, j+3)
    if end == "low":
        for j in range(0, min(E, cap)):
            y = d.D(-j - 1)
            ps = d.inv_low(y, 2, E - 3)
            if ps:
                p = ps[0]
                assert d.sq_low(p) == y
                return j, p, max(j, p)
    else:
        for j in range(3, min(E - 3, cap)):
            y = d.D(j - 1)
            ps = d.inv_high(y, 2, E - 3)
            if ps:
                p = ps[0]
                assert d.sq_high(p) == y
                return j, p, max(p + 2, j + 3)
    return None

def run(P, cap, only):
    assert is_prime(P)
    m = 8 * P; E = -(-5999 * P // 10000)
    digs = build(P)
    print(f"P={P} (mod 3 = {P % 3}) m={m} E={E} digits={len(digs)} cap={cap}", flush=True)
    for name, x in digs:
        if only and not any(name.startswith(o) for o in only): continue
        d = Digit(m, x)
        k8 = in_K8(m, x)
        for end in ("low", "high"):
            r = scan(P, d, end, cap, E)
            if r is None:
                print(f"{name:22s} x={x} K8={k8} {end}: no collision within cap {cap}", flush=True)
            else:
                j, p, bound = r
                print(f"{name:22s} x={x} K8={k8} {end}: cube j={j} square p={p} end<={bound} "
                      f"({bound/P:.6f} P) ok={bound < .5999*P}", flush=True)

def run2(P, nsamp, xs):
    m = 8 * P; E = -(-5999 * P // 10000)
    for x in xs:
        d = Digit(m, x)
        for end in ("low", "high"):
            r, st = scan_stride(P, d, end, nsamp, E)
            if r is None:
                print(f"x={x} {end}: stride {st}: no square-cube collision among samples", flush=True)
            else:
                j, p, bd = r
                print(f"x={x} {end}: stride {st}: cube j={j} square p={p} end<={bd} ({bd/P:.6f} P) ok={bd < .5999*P}", flush=True)

def run3(P, xs):
    m = 8 * P; E = -(-5999 * P // 10000)
    for x in xs:
        assert x % 4 == 0
        u = x // 4; d = Digit(m, x)
        for q in range(1, 8, 2):
            for eps in (1, -1):
                if (q * u ** 3 - eps) % P == 0 and math.gcd(q, (q * u ** 3 - eps) // P) == 1:
                    a = (q * u ** 3 - eps) // P
                    for end in ("low", "high"):
                        for S, c1, c2, km2, kp2 in refl(P, d, end, E, q, eps, a):
                            span = (abs(km2) if end == "low" else kp2 + 5)
                            print(f"x={x} q={q} eps={eps} {end}: S={S} pair1={c1} pair2={c2} "
                                  f"positions within [{km2},{kp2}] ok={(c1 or c2)}", flush=True)

if __name__ == "__main__":
    if sys.argv[1] == "stride":
        run2(int(sys.argv[2]), int(sys.argv[3]), [int(v) for v in sys.argv[4:]]); sys.exit()
    if sys.argv[1] == "refl":
        run3(int(sys.argv[2]), [int(v) for v in sys.argv[3:]]); sys.exit()
    if sys.argv[1] == "validate":
        validate()
    else:
        run(int(sys.argv[2]), int(sys.argv[3]), sys.argv[4:])
