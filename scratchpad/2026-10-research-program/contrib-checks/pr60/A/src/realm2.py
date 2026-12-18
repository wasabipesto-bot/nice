"""PR 60 referee A: collision certificates at REAL family members m = 2^i 3^j >= 10^16 (exact modular digits).
For a digit x and an end (low: J, high: K), a certificate is a pair of positions inside the window that an end of
length E = ceil(.0888 m) would need to be distinct, with EQUAL digits (square-cube).  Low window: square and cube
digits 0..E-1 of x^2/m^2 and -x^3/m^3 (b-adic); high window: square digits 2..E-3 and cube digits 3..E-4 after the
point of (x/m)^2, (x/m)^3 (these lie inside the forced ranges z2+1..E-3, z3+1..E-4 since z2 <= 1, z3 <= 2).
Search: a random cube position; its digit v; the square positions carrying v found by solving the linear address
congruence; EVERY reported equality is then re-verified by direct modular long division (pow), independent of the
address formula.  Digits tested per base: the 30 shapes of PROOF section 4, the 12 retained digits x = 3y with
y^3 = +-1 (mod m/6), near-rational digits h m/l + r, and random digits.
Usage: python3 realm.py [seed]"""
import random, sys, math, time

def family_pairs():
    fam = sorted((2**i * 3**j, i, j) for i in range(3, 120) for j in range(3, 80) if 2**i * 3**j >= 10**16)
    pairs = []
    pairs += [(i, j) for _, i, j in fam[:15]]                         # 15 smallest members >= 1e16
    pairs += [(3, 32), (3, 33), (3, 40), (3, 63)]                     # i = 3
    pairs += [(49, 3), (50, 3), (60, 3), (100, 3)]                    # j = 3
    pairs += [(4, 32), (5, 31), (5, 40), (6, 30), (6, 31), (4, 61)]   # i <= 5 (mod 243 branch), i = 6
    pairs += [(30, 15), (25, 20), (10, 28), (45, 8), (35, 12)]
    pairs += [(50, 33), (60, 25), (40, 40), (70, 20), (20, 50), (100, 10), (8, 60), (3, 70)]  # above 1e30
    out = []
    for p in pairs:
        if p not in out and 2**p[0] * 3**p[1] >= 10**16:
            out.append(p)
    return out

def retained(m):
    M6 = m // 6
    res = []
    for y0 in range(1, 1):
        pass
    # y^3 = eps mod M6: 2-part y = eps mod 2^a; 3-part y = eps mod 3^(c-1) (3 roots mod 3^c)
    a = (M6 & -M6).bit_length() - 1
    P2 = 2 ** a
    P3 = M6 // P2
    c = 0; t = P3
    while t % 3 == 0: t //= 3; c += 1
    assert t == 1
    for eps in (1, -1):
        for u in range(3):
            y3 = (eps + u * 3 ** (c - 1)) % P3
            y2 = eps % P2
            y = (y2 + P2 * ((y3 - y2) * pow(P2, -1, P3) % P3)) % M6
            for lift in range(2):
                Y = y + lift * M6
                if 0 < 3 * Y < m:
                    assert pow(Y, 3, M6) == eps % M6 and math.gcd(Y, m) == 1
                    res.append(3 * Y)
    return sorted(set(res))

def shapes(m):
    out = []
    for l, rs, hs in ((6, (2, -2), (1, 3, 5)), (9, (1, -1), (1, 2, 4, 5, 7, 8)), (12, (1, -1), range(1, 12, 2))):
        for r in rs:
            for h in hs:
                out.append(h * m // l + r)
    return out

def near_rational(m):
    out = set()
    for l in (2, 3, 4, 6, 8, 9, 12, 16, 18, 24, 27, 36):
        for h in range(1, l):
            for r in (-3, -2, -1, 1, 2, 3):
                x = h * m // l + r
                if 0 < x < m: out.add(x)
    for r in (1, 2, 3, 4, 5, 6, 7, 8):
        out.add(r); out.add(m - r)
    return out

class Digit:
    def __init__(self, m, x):
        self.m, self.x = m, x
        self.b = m + 1
        self.m2, self.m3 = m * m, m ** 3
        self.X = x ** 3
        self.B, self.s = divmod(x * x, m)
        self.g = math.gcd(self.s, m)
        self.E = (888 * m + 9999) // 10000
    # direct digits (modular long division)
    def sq_high(self, j):   # digit j >= 1 after the point of (x/m)^2
        return self.b * (self.x * self.x * pow(self.b, j - 1, self.m2) % self.m2) // self.m2
    def cu_high(self, j):
        return self.b * (self.X * pow(self.b, j - 1, self.m3) % self.m3) // self.m3
    def negrho(self, k):    # digit k of -rho, rho = (m^2 - x^2)/m^2
        return self.b * ((self.m2 - self.x * self.x) * pow(self.b, -(k + 1), self.m2) % self.m2) // self.m2
    def sq_low(self, k):    # digit k >= 2 of the b-adic x^2/m^2 (carry from +1 stops at digit 1 unless digits 0,1 = m)
        assert k >= 2
        assert not (self.negrho(0) == self.m and self.negrho(1) == self.m)
        return self.negrho(k)
    def cu_low(self, j):    # digit j of -x^3/m^3
        return self.b * (self.X * pow(self.b, -(j + 1), self.m3) % self.m3) // self.m3
    # address solve
    def sq_positions(self, v, side):
        m, s, B, g = self.m, self.s, self.B, self.g
        mg = m // g
        inv = pow(s // g, -1, mg)
        cands = []
        if side > 0:     # digit = N + [N >= m - s], N = [B + (j-1) s]_m
            for N in (v, v - 1):
                if not 0 <= N < m: continue
                if N + (1 if N >= m - s else 0) != v: continue
                if (N - B) % g: continue
                t = (N - B) // g * inv % mg
                j = 1 + t if t >= 1 else 1 + t + mg
                while j < 2: j += mg
                if j <= self.E - 3: cands.append(j)
        else:            # digit = N + [N >= s], N = [(k+1) s - B - 1]_m
            for N in (v, v - 1):
                if not 0 <= N < m: continue
                if N + (1 if N >= s else 0) != v: continue
                if (N + B + 1) % g: continue
                t = (N + B + 1) // g * inv % mg
                k = t - 1
                while k < 2: k += mg
                if k <= self.E - 1: cands.append(k)
        return cands

    # ---- fallbacks: square-square (square period m/g inside the window) and cube-cube at XII16 reflection centres ----
    def Zdig(self, k):      # cube digit Z(k): k >= 0 -> high digit k+1 of (x/m)^3; k <= -1 -> low digit -k-1 of -x^3/m^3
        return self.cu_high(k + 1) if k >= 0 else self.cu_low(-k - 1)
    def square_square(self, side):
        per = self.m // self.g
        if side > 0:
            p = 2
            if p + per <= self.E - 3 and self.sq_high(p) == self.sq_high(p + per): return ('sq-sq', p, p + per)
        else:
            p = 2
            if p + per <= self.E - 1 and self.sq_low(p) == self.sq_low(p + per): return ('sq-sq', p, p + per)
        return None
    def cube_cube(self, side, qmax=64, taumax=10**5):
        m, X = self.m, self.X
        lo, hi = (2, self.E - 5) if side > 0 else (-self.E, -1)
        rels = []
        for q in range(1, qmax + 1):
            t = q * X % m
            if t > m // 2: t -= m
            if t != 0 and abs(t) <= taumax:
                rels.append((q, t, (q * X - t) // m))
        divs = sorted(2**a * 3**c for a in range(0, 12) for c in range(0, 8) if m % (2**a * 3**c) == 0)
        for q, tau, zeta in rels:
            for D in divs:
                N = m // D
                # integer centres c: N | tau(2c-1) + 2 zeta  <=> 2 tau c = tau - 2 zeta (mod N)
                for kind in ('int', 'half'):
                    if kind == 'int':
                        A_, rhs = 2 * tau, tau - 2 * zeta
                    else:   # odd s: N | tau (s-1)/2 + zeta; write s = 2z+1: tau z = -zeta (mod N)
                        A_, rhs = tau, -zeta
                    gg = math.gcd(A_, N)
                    if rhs % gg: continue
                    step = N // gg
                    z0 = (rhs // gg) * pow(A_ // gg, -1, step) % step if step > 1 else 0
                    span = 5 * q * D
                    if hi - lo - 2 * span < step: continue
                    z = z0 + ((lo + span - z0) // step + 1) * step
                    if kind == 'int':
                        c = z
                        for j in (1, 2, 3, 5):
                            a_, b_ = c - j * q * D, c + j * q * D
                            if lo <= a_ and b_ <= hi and self.Zdig(a_) == self.Zdig(b_):
                                return ('cube-cube int', q, tau, D, c, j)
                    else:
                        s2 = 2 * z + 1
                        if (q * D) % 2 == 0: continue
                        for j in (1, 3, 7):
                            a_, b_ = (s2 - j * q * D) // 2, (s2 + j * q * D) // 2
                            if lo <= a_ and b_ <= hi and self.Zdig(a_) == self.Zdig(b_):
                                return ('cube-cube half', q, tau, D, s2, j)
        return None
    def certify(self, side, rng, tries):
        E = self.E
        for t in range(tries):
            if side > 0:
                c = rng.randint(3, E - 4); v = self.cu_high(c)
            else:
                c = rng.randint(0, E - 1); v = self.cu_low(c)
            for p in self.sq_positions(v, side):
                w = self.sq_high(p) if side > 0 else self.sq_low(p)
                if w == v:
                    return (t + 1, p, c, v)
                else:
                    raise AssertionError(('address formula disagrees with direct digit', self.m, self.x, side, p, w, v))
        return None

def main():
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    rng = random.Random(seed)
    pairs = family_pairs()
    print('pairs', len(pairs), pairs, flush=True)
    grand = {'shape': [0, 0], 'retained': [0, 0], 'near': [0, 0], 'random': [0, 0]}
    for i, j in pairs:
        t0 = time.time()
        m = 2 ** i * 3 ** j
        groups = {'shape': shapes(m), 'retained': retained(m)}
        nr = near_rational(m) - set(groups['shape']) - set(groups['retained'])
        groups['near'] = sorted(nr)
        groups['random'] = [rng.randrange(1, m) for _ in range(10)]
        line = [f'i {i} j {j} m {m:.3e}']
        for name, xs in groups.items():
            ok = 0; fails = []; maxt = 0; fb = {}
            for x in xs:
                d = Digit(m, x)
                for side in (-1, 1):
                    r = d.certify(side, rng, 4000)
                    if r is None:
                        r = d.square_square(side) or d.cube_cube(side)
                        if r is not None:
                            fb[r[0]] = fb.get(r[0], 0) + 1
                    if r is None:
                        fails.append((x, side, d.g))
                    else:
                        ok += 1; maxt = max(maxt, r[0]) if isinstance(r[0], int) else maxt
            grand[name][0] += ok; grand[name][1] += len(fails)
            line.append(f'{name}: {len(xs)} digits, ends certified {ok} (fallbacks {fb}), uncertified {len(fails)}, max tries {maxt}')
            if fails:
                line.append(f'   UNCERTIFIED {name}: ' + ', '.join(f'(x={x}, side={s}, g={g})' for x, s, g in fails[:12]))
        line.append(f'sec {time.time() - t0:.1f}')
        print(' | '.join(line), flush=True)
    print('TOTAL (certified ends, uncertified ends):', grand, flush=True)

main()
