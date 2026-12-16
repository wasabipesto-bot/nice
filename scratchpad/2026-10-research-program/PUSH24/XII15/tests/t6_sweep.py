#!/usr/bin/env python3
"""XII-15 test 6 / finite table for Proposition 6 (the unit digits x = Z + a*N, m = h*N, Z = +-1, h in {2, 3, 9}).

Notation (g = 1): c = (2Za + a^2 N) mod h, s = 1 + cN, q2 = (2Za + a^2 N - c)/h, ct = -c * (1 + cN)^(-1) mod h
(R = 1 + ct*N), e = 3a + 3Z a^2 N + a^3 N^2 (X = Z + eN), psi' = 3Z a^2 + a^3 N, Psi(k) = h e k + psi' - eps c h,
tau0(k) = (Psi(k) mod h^2)/h^2, J(k) = (X C(k,2) - eps q2 + floor(Psi(k)/h^2)) mod h,
omega1 = (-eps (c h + a^2) + ct J h) / h^2 mod 1, omega2 = omega1 + ct/h.

PART 1 (exact, random real instances): for every k with Psi(k) mod h^2 != 0 and |sigma(k)| < 1/h^2:
   frac(T(k)) = tau0 + sigma(k), sigma(k) = (Zk + 3a/h - eps)/m + Z/m^2;  floor(T(k)) mod h = J(k);
   R s = 1 (mod m);  frac(R floor(T(k)) / m) = z' + omega1 - delta_plus (mod 1), delta_plus = (tau_plus + eps (1 + 2aZ/h))/m + eps/m^2;
   z(k0 + w l) - z(k0) = q(l)/m (mod 1), q(l) = Z (w^2 C(l,2) + l (w k0 + C(w,2) + 6 a h Z + w/m)), w = 2 h^2.
PART 2 (finite table): for every h in {2,3,9}, a, Z, eps and every residue N mod h^3 with gcd(Z + aN, h) = 1, the class
   k0 mod 2h^2 (with Psi(k0) mod h^2 != 0) maximising
      ov = max( |(I - omega1) cap [0, 1 - tau0)| , |(I - omega2) cap [1 - tau0, 1)| ),  I = [0, 1/10];
   if Psi(k0) = 0 mod h^2 the class is degenerate: T(k) = integer + sigma(k), one lift t0 = sigma(k), and ov = the longest
   piece of (I - omega1) not containing 0 (>= 1/20).
   printed: the number of classes, the least ov over all classes, and every class with ov < 1/1000 (none expected).
PART 3 (exact, in situ): random large m of the four shapes E1, E2, E3a, E3b; table look-up by residues; walk the
   progression k = k0 + w*l (eps = 1) or k0 - w*l (eps = -1) to the l at which z' enters the non-nested arc (found by solving the
   quadratic, then checked exactly); check that D(k) equals the
   square digit at the address, that the address is in the window of Lemma B for E = ceil(m/10), and that |k| <= sqrt(2m) + 3w + 2.
PART 4 (exact, in situ): the same check once for EVERY class of the table (one m between 1e13 and 1e14 per class).
Usage: t6_sweep.py [seed] [n3]
"""
import sys, random
from fractions import Fraction as Fr
from math import gcd, isqrt

def params(h, N, a, Z):
    c = (2 * Z * a + a * a * N) % h
    q2 = (2 * Z * a + a * a * N - c) // h
    ct = (-c * pow((1 + c * N) % h, -1, h)) % h
    e = 3 * a + 3 * Z * a * a * N + a**3 * N * N
    psi = 3 * Z * a * a + a**3 * N
    X = Z + e * N
    return c, q2, ct, e, psi, X

def cls(h, N, a, Z, eps, k):
    """(tau0 as Fraction, J, omega1, omega2, psi_k) from the formulas (depends on N mod h^3, k mod 2h^2 only)."""
    c, q2, ct, e, psi, X = params(h, N, a, Z)
    Psi = h * e * k + psi - eps * c * h
    pk = Psi % (h * h)
    J = (X * (k * (k - 1) // 2) - eps * q2 + (Psi - pk) // (h * h)) % h
    om1 = Fr((-eps * (c * h + a * a) + ct * J * h) % (h * h), h * h)
    om2 = (om1 + Fr(ct, h)) % 1
    return Fr(pk, h * h), J, om1, om2, pk

def arc_overlap(start, length, lo, hi):
    """measure of ([start, start+length] mod 1) cap [lo, hi), 0 <= lo <= hi <= 1; start in [0,1)."""
    tot = Fr(0)
    for (a, b) in ((start, min(start + length, Fr(1))), (Fr(0), max(Fr(0), start + length - 1))):
        l, r = max(a, lo), min(b, hi)
        if r > l: tot += r - l
    return tot

def components(start, length, lo, hi):
    out = []
    for (a, b) in ((start, min(start + length, Fr(1))), (Fr(0), max(Fr(0), start + length - 1))):
        l, r = max(a, lo), min(b, hi)
        if r > l: out.append((r - l, l, r))
    return sorted(out)

def best_class(h, Nres, a, Z, eps):
    N = Nres + h**3
    w = 2 * h * h
    best = None
    for k0 in range(w):
        tau0, J, om1, om2, pk = cls(h, N, a, Z, eps, k0)
        if pk == 0:
            # degenerate class: T(k) = integer + sigma(k); one lift t0 = sigma(k) (tiny), j'0 = T(k) - sigma(k), J as above;
            # the usable arc is [-omega1, -omega1 + 1/10] cut at the point 0; its longest piece has length >= 1/20
            ov = components((-om1) % 1, Fr(1, 10), Fr(0), Fr(1))[-1][0]
            cand = (ov, k0, 'z', tau0, om1, om2)
        else:
            ovA = arc_overlap((-om1) % 1, Fr(1, 10), Fr(0), 1 - tau0)
            ovB = arc_overlap((-om2) % 1, Fr(1, 10), 1 - tau0, Fr(1))
            cand = (max(ovA, ovB), k0, 'a' if ovA >= ovB else 'b', tau0, om1, om2)
        if best is None or cand[0] > best[0]: best = cand
    return best

def part2():
    table = {}; worst = None; n = 0; bad = []
    for h in (2, 3, 9):
        for a in range(1, h):
            for Z in (1, -1):
                for Nres in range(h**3):
                    if gcd(Z + a * (Nres + h**3), h) != 1: continue
                    for eps in (1, -1):
                        b = best_class(h, Nres, a, Z, eps)
                        table[(h, a, Z, eps, Nres)] = b
                        n += 1
                        if b is None or b[0] < Fr(1, 1000): bad.append((h, a, Z, eps, Nres, b))
                        if worst is None or (b is not None and b[0] < worst[0]): worst = (b[0], (h, a, Z, eps, Nres), b)
    kinds = {}
    for v in table.values(): kinds[v[2]] = kinds.get(v[2], 0) + 1
    print('PART 2: %d classes (h, a, Z, eps, N mod h^3); least overlap %s = %.5f at %s; classes with overlap < 1/1000: %d; best lift by kind (a: t_plus, b: t_minus, z: Psi = 0 mod h^2): %s' % (n, worst[0], float(worst[0]), worst[1], len(bad), sorted(kinds.items())))
    for h in (2, 3, 9):
        vals = [v[0] for (kk, v) in table.items() if kk[0] == h]
        print('        h = %d: %d classes, least overlap %s' % (h, len(vals), min(vals)))
    for b in bad[:20]: print('   NOT COVERED:', b)
    # ledger line 14: 1/40 - 2 (kmax + 12)/m >= eta, kmax = sqrt(2m) + 3w + 1, eta = (w sqrt(2m) + 4 w^2)/m;  and kmax <= min(m/10 - 5, m/h^2 - 5)
    for h in (2, 3, 9):
        w = 2 * h * h
        def ok(m):
            r2 = (2 * m) ** 0.5
            return (1 / 40.0 >= ((w + 2) * (r2 + 1) + 4 * w * w + 6 * w + 26) / m) and (r2 + 3 * w + 2 <= min(m / 10.0 - 5, m / (h * h) - 5))
        lo, hi = 10.0, 1e13
        while hi / lo > 1.001:
            mid = (lo * hi) ** 0.5
            if ok(mid): hi = mid
            else: lo = mid
        print('        ledger line 14, h = %d (w = %d): 1/40 >= ((w+2) sqrt(2m) + 4w^2 + 6w + 26)/m and kmax <= min(m/10, m/h^2) - 5 hold for m >= %.3e' % (h, w, hi))
    return table

def Dk(X, m, k):
    b = m + 1
    Nk = X * (k * (k - 1) // 2) * m * m + X * k * m + X
    return (b * (Nk % m**3)) // m**3, Nk

def part1(rng, n1):
    cnt = 0
    for _ in range(n1):
        h = rng.choice([2, 3, 9, 4, 5, 6, 7]); N = rng.randrange(200, 10**6); m = h * N
        a = rng.randrange(1, h); Z = rng.choice([1, -1]); x = Z + a * N
        if gcd(x, m) != 1 or not (1 <= x < m): continue
        c, q2, ct, e, psi, X = params(h, N, a, Z)
        assert X == x**3 and (x * x) % m == 1 + c * N and (x * x) // m == q2
        s = 1 + c * N; R = (1 + ct * N) % m
        assert (R * s) % m == 1
        for eps in (1, -1):
            for k in [rng.randrange(-300, 300) for _ in range(12)]:
                tau0, J, om1, om2, pk = cls(h, N, a, Z, eps, k)
                if pk == 0: continue
                sigma = Fr(Z * k, m) + Fr(3 * a, h * m) - Fr(eps, m) + Fr(Z, m * m)
                if not (abs(sigma) < Fr(1, h * h)): continue
                D, Nk = Dk(X, m, k)
                T = Fr(Nk, m * m) - eps * Fr(x * x, m)
                fl = T.numerator // T.denominator
                assert T - fl == tau0 + sigma, (h, N, a, Z, eps, k)
                assert fl % h == J
                z = Fr(Nk % m**3, m**3); zz = z + eps * Fr(s, m); zp = zz - (zz.numerator // zz.denominator)
                tp = T - fl
                Vp = Fr((R * fl) % m, m)
                delta = (tp + eps * (1 + Fr(2 * a * Z, h))) / m + Fr(eps, m * m)
                assert (Vp - (zp + om1 - delta)).denominator == 1
                Vm = Fr((R * (fl + 1)) % m, m)
                assert (Vm - (zp + om2 - delta + Fr(1, m))).denominator == 1
                # sweep identity
                w = 2 * h * h; l = rng.randrange(-40, 40)
                D2, Nk2 = Dk(X, m, k + w * l)
                q = Z * (w * w * Fr(l * (l - 1), 2) + l * (w * k + w * (w - 1) // 2 + 6 * a * h * Z + Fr(w, m)))
                assert ((Fr(Nk2, m**3) - Fr(Nk, m**3)) - q / m).denominator == 1
                # class depends on residues only
                assert cls(h, N % h**3 + h**3, a, Z, eps, k % (2 * h * h)) == (tau0, J, om1, om2, pk)
                cnt += 1
    print('PART 1: %d exact cases (tau_plus, J, R s = 1, V_plus, V_minus, sweep identity, dependence on residues only): 0 failures' % cnt)

def shapes(rng, lo, hi):
    """random (m, h, a, Z) of the four exceptional shapes."""
    t = rng.choice(['E1', 'E2', 'E3a', 'E3b'])
    while True:
        if t == 'E1':
            m = 9 * rng.randrange(lo // 9, hi // 9); h = 3; a = rng.choice([1, 2]); Z = rng.choice([1, -1])
        elif t == 'E2':
            m = 4 * rng.randrange(lo // 4, hi // 4); h = 2; a = 1; Z = rng.choice([1, -1])
        elif t == 'E3a':
            m = 27 * rng.randrange(lo // 27, hi // 27); h = 9; a = rng.choice([1, 2, 4, 5, 7, 8]); Z = rng.choice([1, -1])
        else:
            m = 3 * rng.randrange(lo // 3, hi // 3)
            if m % 9 == 0: continue
            h = 3; Z = rng.choice([1, -1]); a = [a for a in (1, 2) if (a * (m // 3) - Z) % 3 == 0][0]
        x = Z + a * (m // h)
        if 1 <= x < m and gcd(x, m) == 1: return t, m, h, a, Z

def check_one(shape, m, h, a, Z, eps, table):
    """exact check of the collision predicted by the table for the unit digit x = Z + a*m/h at the end eps; returns |k|."""
    N = m // h; x = Z + a * N; b = m + 1; w = 2 * h * h; E = -(-m // 10)
    c, q2, ct, e, psi, X = params(h, N, a, Z)
    s = 1 + c * N; R = (1 + ct * N) % m
    ov, k0, which, tau0, om1, om2 = table[(h, a, Z, eps, N % h**3)]
    if which == 'a': start, lo_, hi_ = (-om1) % 1, Fr(0), 1 - tau0
    elif which == 'b': start, lo_, hi_ = (-om2) % 1, 1 - tau0, Fr(1)
    else: start, lo_, hi_ = (-om1) % 1, Fr(0), Fr(1)
    ln, l_, r_ = components(start, Fr(1, 10), lo_, hi_)[-1]          # longest component of the overlap
    target = (l_ + r_) / 2
    kst = k0 if eps == 1 else k0 - w
    if eps == 1 and kst < 2: kst += w
    def zprime(k):
        D, Nk = Dk(X, m, k)
        z = Fr(Nk % m**3, m**3); zz = z + eps * Fr(s, m)
        return zz - (zz.numerator // zz.denominator), D, Nk
    zp0, _, _ = zprime(kst)
    Delta = (Z * (target - zp0)) % 1                                  # z' moves in the direction Z along the walk
    kap = w * kst + w * (w - 1) // 2 + 6 * a * h * Z
    A2 = w * w / 2.0; B = eps * kap - w * w / 2.0                     # |q(lam)| = A2 lam^2 + B lam on the outward walk
    lam_r = (-B + (B * B + 4 * A2 * float(Delta) * m) ** 0.5) / (2 * A2)
    for lam in sorted(set(max(0, int(lam_r) + dl) for dl in range(-3, 5)), key=lambda v: abs(v - lam_r)):
        k = kst + eps * w * lam
        zp, D, Nk = zprime(k)
        rel = (zp - start) % 1
        marg = min(ln / 4, Fr(1, 4000))
        inside = (marg < rel < Fr(1, 10) - marg) and (lo_ + marg < zp < hi_ - marg)
        if not inside: continue
        T = Fr(Nk, m * m) - eps * Fr(x * x, m); fl = T.numerator // T.denominator
        if which == 'z':
            sigma = Fr(Z * k, m) + Fr(3 * a, h * m) - Fr(eps, m) + Fr(Z, m * m)
            jp = T - sigma; assert jp.denominator == 1; jp = int(jp)
            assert -zp <= sigma < 1 - zp and Fr(1, b) <= zp < 1 - Fr(1, b)        # Lemma A (i), (ii) with t = sigma
        else:
            assert abs((T - fl) - tau0) < Fr(abs(k) + 5, m)
            jp = fl if which == 'a' else fl + 1
            tl = (T - fl) if which == 'a' else (T - fl - 1)
            assert -zp <= tl < 1 - zp and Fr(1, b) <= zp < 1 - Fr(1, b)           # Lemma A (i), (ii)
        addr = (R * jp) % m
        if eps == 1:
            assert 1 <= addr <= E - 4 and 2 <= k <= E - 5, (shape, m, x, k, addr)
            j = addr + 1; Nn = (q2 + (j - 1) * s) % m; y = Nn + (1 if Nn + s >= m else 0)
        else:
            assert 3 <= addr <= E - 2 and -E <= k <= -1, (shape, m, x, k, addr)
            kp = addr - 1; Nn = ((kp + 1) * s - q2 - 1) % m; y = Nn + (1 if Nn >= s else 0)
        assert y == D, ('NO COLLISION', shape, m, x, eps, k, y, D)
        assert abs(k) <= isqrt(2 * m) + 3 * w + 2
        return abs(k)
    raise AssertionError(('arc not reached', shape, m, x, eps, float(lam_r)))

def part3(rng, table, n3):
    done = 0; maxratio = 0.0; stats = {}
    for _ in range(n3):
        lo, hi = rng.choice([(10**12, 10**13), (10**14, 10**15), (2 * 10**17, 10**18), (10**20, 10**21)])
        shape, m, h, a, Z = shapes(rng, lo, hi)
        for eps in (1, -1):
            k = check_one(shape, m, h, a, Z, eps, table)
            done += 1; maxratio = max(maxratio, k / (2 * m) ** 0.5)
            stats[shape] = stats.get(shape, 0) + 1
    print('PART 3: %d (m, x, eps), m from 1e12 to 1e21: the predicted square-cube collision occurs in every case, inside the windows; by shape %s; max |k|/sqrt(2m) = %.3f' % (done, sorted(stats.items()), maxratio), flush=True)

def part4(rng, table):
    """every class of the table once: N = Nres + h^3 * t with m = h N between 1e13 and 1e14."""
    done = 0; byh = {}; maxratio = 0.0
    for (h, a, Z, eps, Nres) in sorted(table):
        t = rng.randrange(10**13 // h**4, 10**14 // h**4)
        N = Nres + h**3 * t; m = h * N; x = Z + a * N
        assert 1 <= x < m and gcd(x, m) == 1
        k = check_one('class', m, h, a, Z, eps, table)
        done += 1; byh[h] = byh.get(h, 0) + 1; maxratio = max(maxratio, k / (2 * m) ** 0.5)
    print('PART 4: every class of the table once (m between 1e13 and 1e14): %d classes, the predicted collision occurs in every one; by h %s; max |k|/sqrt(2m) = %.3f' % (done, sorted(byh.items()), maxratio), flush=True)

if __name__ == '__main__':
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    n3 = int(sys.argv[2]) if len(sys.argv) > 2 else 400
    rng = random.Random(seed)
    part1(rng, 1500); sys.stdout.flush()
    table = part2(); sys.stdout.flush()
    part3(rng, table, n3)
    part4(rng, table)
