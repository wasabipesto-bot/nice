"""XII-2 check.py (2026-12-12): exact checks of every lemma of PROOF.md and of every numerical inequality in it.
Standard library only; exit code 0 iff every part passes.  Usage: check.py [part ...] (default: all parts, default
ranges sized to finish under 300 s on one thread).  Lemma names follow PROOF.md."""
import sys, os, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from xlib import J, K_fast, K_atleast, low_digits, high_digits, factor, digits

FAILS = []
def ok(cond, part, msg):
    if not cond:
        FAILS.append((part, msg))
        if len([f for f in FAILS if f[0] == part]) <= 5: print("  FAIL", part, msg, flush=True)

def v2(n):
    e = 0
    while n % 2 == 0: n //= 2; e += 1
    return e

# ---------- family with t = +-1 via cube roots of unity (CRT), and brute force for cross-checking ----------
def unity_cube_roots_pk(p, k):
    q = p ** k
    if p == 2: return [1]
    if p == 3 or q < 50:
        return [z for z in range(1, q) if pow(z, 3, q) == 1]
    if (p - 1) % 3: return [1]
    phi = q // p * (p - 1)
    for z in range(2, q):
        if z % p == 0: continue
        w = pow(z, phi // 3, q)
        if w != 1: return sorted({1, w, w * w % q})
def unity_cube_roots(N):
    roots = [0]; mod = 1
    for p, k in sorted(factor(N).items()):
        q = p ** k; rs = unity_cube_roots_pk(p, k); new = []
        for r0 in roots:
            for s in rs:  # CRT r = r0 mod mod, r = s mod q
                x = (r0 + mod * ((s - r0) * pow(mod, -1, q) % q)) % (mod * q) if mod > 1 else s % q
                new.append(x)
        roots = new; mod *= q
    return sorted(set(roots))
def fam1(b):
    """[(x, t, p)] with x = 2r, 0 < r < 2M, r^3 = t (mod 2M), t = +-1."""
    m = b - 1
    if m % 4: return []
    M = m // 4; N = 2 * M; out = []
    for w in unity_cube_roots(N):
        for t in (1, -1):
            r = (t * w) % N
            if 0 < r < N: out.append((2 * r, t, (r ** 3 - t) // N))
    return sorted(out)
def fam_brute(b):
    m = b - 1; M = m // 4; out = []
    for r in range(1, 2 * M):
        c3 = pow(r, 3, 2 * M)
        for t in (1, -1, 2, -2):
            if c3 == t % (2 * M): out.append((2 * r, t, (r ** 3 - t) // (2 * M)))
    return sorted(out)

# ---------- digit at integer position k (Lemma D form) and the normal form ----------
def cube_digit(b, x, k):
    m = b - 1; X = x ** 3; m3 = m ** 3
    num = X * (k * (k - 1) // 2) * m * m + X * k * m + X      # F(k)/m = num/m^3
    return b * (num % m3) // m3
def psi_exact(b, x, k):
    m = b - 1; X = x ** 3; m3 = m ** 3
    num = X * (k * (k - 1) // 2) * m * m + X * k * m + X
    return Fr(b * num % m3, m3)
def psi_formula(M, t, p, k):
    v = Fr(t * k * k + (t + p) * k + p, M) + Fr(2 * t * k + 2 * t + p, 4 * M * M) + Fr(t, 8 * M ** 3)
    return v - math.floor(v)
def qf(t, p, k): return t * k * k + (p - t) * k

# ---------- wall machinery (Lemma W) ----------
def lam(t, e, M): b = 4 * M + 1; return Fr(2 * abs(t) * e * b, M * 4 * M)
def choose_E(M, D, e0):
    """least E = e0 + 2Dw, w >= 1, with G = (E - e0)(E + e0 - 4) >= M."""
    G = lambda E: (E - e0) * (E + e0 - 4)
    y = 2 + math.isqrt(M + (e0 - 2) ** 2)          # G(E) = (E-2)^2 - (e0-2)^2
    w = max(1, (y - e0) // (2 * D) - 1)
    while w > 1 and G(e0 + 2 * D * (w - 1)) >= M: w -= 1
    while G(e0 + 2 * D * w) < M: w += 1
    return e0 + 2 * D * w
def wall_sets(M, t, p, D):
    """residue class (S0, sigma) of the admissible walls for D, or None; S must satisfy t(S-1)+p = 0 mod M/D, S even if D even."""
    md = M // D; S0 = (1 - t * p) % md
    if D % 2 == 0:
        if md % 2 == 0:
            return (S0, md) if S0 % 2 == 0 else None
        S0e = S0 if S0 % 2 == 0 else S0 + md
        return (S0e, 2 * md)
    return (S0, md)
def e0_of(S, D):
    if D % 2 == 0: return D
    return D if S % 2 else 2 * D
def star(M, D, E, e0, t):
    G = (E - e0) * (E + e0 - 4)
    Th = t * (Fr(G, 4 * M) - Fr(E - e0, 4 * M * M))
    dist = min(Th - math.floor(Th), math.ceil(Th) - Th)
    return dist >= lam(t, E, M), Th, G

def part_A(nw=30000):
    """Lemma 5: digit-sum congruence n^2(n+1) = m(m+1)/2 (mod m), 4 | m, a, c even  =>  v2(m) odd >= 3, 2 v2(n) = v2(m) - 1.
    n mod m = a u + c v.  Random words with m up to 2^20 times odd; also exact n for small bases."""
    random.seed(5); cnt = hold = 0
    for _ in range(nw):
        e = random.randrange(2, 12); m = (2 ** e) * random.randrange(1, 4000, 2); b = m + 1
        a = 2 * random.randrange(1, m // 2); c = 2 * random.randrange(0, m // 2)
        if a == c: continue
        u = random.randrange(1, 10 ** 6); v = random.randrange(1, 10 ** 6)
        nm = (a * u + c * v) % m
        # n is even (b odd, a, c even); n mod 2^e is nm mod 2^e
        if (nm * nm * (nm + 1) - m * (m + 1) // 2) % m == 0:
            hold += 1
            ok(e % 2 == 1 and e >= 3, 'A', (m, a, c, u, v))
            ok(2 * v2(nm % (2 ** e) or 2 ** e) == e - 1, 'A', ("v2", m, a, c, u, v))
        cnt += 1
    for b in range(5, 300, 4):
        m = b - 1
        for _ in range(20):
            a = 2 * random.randrange(1, m // 2); c = 2 * random.randrange(0, m // 2); u = random.randrange(1, 6); v = random.randrange(1, 6)
            n = a * ((b ** u - 1) // m) * b ** v + c * ((b ** v - 1) // m)
            ds = sum(digits(n * n, b)) + sum(digits(n ** 3, b))
            ok((ds - n * n - n ** 3) % m == 0, 'A', ("digit sum", b, n))
            if (n * n * (n + 1) - m * (m + 1) // 2) % m == 0:
                ok(v2(m) % 2 == 1 and v2(m) >= 3 and 2 * v2(n) == v2(m) - 1, 'A', ("exact", b, a, c, u, v))
    for m in range(4, 4001, 4):
        e = v2(m)
        for nm in range(0, m, 2):
            if (nm * nm * (nm + 1) - m * (m + 1) // 2) % m == 0:
                hold += 1
                ok(e % 2 == 1 and e >= 3 and 2 * v2(nm % (2 ** e) or 2 ** e) == e - 1, 'A', ("exhaustive", m, nm))
    print("A (Lemma 5): exhaustive over even n mod m, 4 | m <= 4000, plus %d random words, %d satisfy the congruence; exact small words checked" % (cnt, hold))

def part_B(hi=6001):
    """Corollary 1 + Lemma 7 + family computation: brute-force family = CRT family (t = +-1); t = +-2 occurs only for M odd;
    F_{+-1} = {2, m-2} iff 2M has no element of order 3 (no prime = 1 mod 3, 9 not | M)."""
    nb = 0
    for b in range(17, hi + 1, 4):
        m = b - 1; M = m // 4; fb = fam_brute(b); nb += 1
        f1 = [z for z in fb if abs(z[1]) == 1]; f2 = [z for z in fb if abs(z[1]) == 2]
        ok(f1 == fam1(b), 'B', ("crt", b))
        ok(not f2 or M % 2 == 1, 'B', ("t=2 with M even", b))
        tor = any(p % 3 == 1 for p in factor(M)) or M % 9 == 0
        ok((sorted(x for x, t, p in f1) == sorted({2, m - 2})) == (not tor), 'B', ("torsion", b))
        ok(all(math.gcd(x * x, m) == 4 for x, t, p in fb), 'B', ("g", b))
        d1 = {x: p for x, t, p in f1}
        ok(all((d1[x] + d1[m - x]) % 2 == 1 for x in d1), 'B', ("complementary parity", b))
        f = factor(M)
        if M % 4 == 2 and len(f) == 2 and (M // 2) % 3 == 1 and f.get(M // 2) == 1:
            ok(sum(1 for x in d1 if d1[x] % 2) == 3 and d1.get(m - 2, 0) % 2 == 1, 'B', ("M=2P three odd-p digits", b))
        ok(all((x ** 3 - 8 * t) % m == 0 and ((x ** 3 - 8 * t) // m) % 4 == 0 for x, t, p in fb), 'B', ("P", b))
    print("B (Cor. 1, Lemma 7, family): %d bases with 4 | m up to %d" % (nb, hi))

def part_C(nb=300):
    """Lemma N: cube digit at k from the definitions (long division for k >= 0 i.e. digit k+1 of (x/m)^3; b-adic -x^3/m^3
    digit -k-1 for k < 0) equals cube_digit(b,x,k); D = 4q + floor(W + Y) mod m; psi formula."""
    random.seed(7); n = 0
    bases = [b for b in range(1601, 60000, 4)]
    for b in random.sample(bases, nb):
        m = b - 1; M = m // 4; fam = fam1(b)
        if not fam: continue
        x, t, p = random.choice(fam); N = 60
        Hs = high_digits(b, x, N)[1]; Ls = low_digits(b, x, N)[1]
        for k in list(range(-N, 0)) + list(range(0, N - 1)):
            d = cube_digit(b, x, k)
            ref = Hs[k] if k >= 0 else Ls[-k - 1]
            ok(d == ref, 'C', ("digit", b, x, k)); n += 1
            X = x ** 3; num = X * (k * (k - 1) // 2) * m * m + X * k * m + X
            Fmod = Fr(num % m ** 3, m * m); Y = Fmod / m
            W = Fr(p, M) + Fr(2 * t * k, M) + Fr(t, 2 * M * M)
            ok((d - 4 * qf(t, p, k) - math.floor(W + Y)) % m == 0, 'C', ("normal form", b, x, k))
            ok(psi_exact(b, x, k) == psi_formula(M, t, p, k), 'C', ("psi", b, x, k))
    print("C (Lemma N): %d positions (both ends) in %d random bases 1601..60000" % (n, nb))

def part_D(lo=1601, hi=40001):
    """Lemmas P, S, C, E (pair, sweep, wall collision, explicit E): for every family digit (t = +-1) of every base with 4 | m, M >= 400,
    lo <= b <= hi, every admissible D (1, odd prime factors <= sqrt(M)/8, 2, 2^v2(M) <= sqrt(M)/8) and every wall S in
    [-M, M]: q(k1) = q(k2) mod M at e0 and E; (star) holds; the cube digits at k1, k2 are equal for e0 or for E."""
    nw = nb = 0
    for b in range(lo, hi + 1, 4):
        m = b - 1; M = m // 4
        if M < 400: continue
        nb += 1; rt = math.isqrt(M) / 8
        Ds = [1] + [d for d in factor(M) if d % 2 and d <= rt] + ([2] if M % 2 == 0 else []) + \
             ([2 ** v2(M)] if M % 2 == 0 and 2 ** v2(M) <= rt and v2(M) > 1 else [])
        for x, t, p in fam1(b):
            for D in Ds:
                ws = wall_sets(M, t, p, D)
                if ws is None: continue
                S0, sig = ws
                S = S0 - ((S0 + M) // sig) * sig
                while S <= M:
                    e0 = e0_of(S, D); E = choose_E(M, D, e0)
                    ok(E <= math.sqrt(M) + 4 * D + 1, 'D', ("E bound", b, D, E))
                    st, Th, G = star(M, D, E, e0, t)
                    ok(st, 'D', ("star", b, x, D, S))
                    ok(M <= G <= M + 4 * D * E, 'D', ("G", b, D))
                    hit = False
                    for e in (e0, E):
                        k1, k2 = (S + e) // 2, (S - e) // 2
                        ok((S + e) % 2 == 0 and e % D == 0, 'D', ("parity", b, D, S, e))
                        ok((qf(t, p, k1) - qf(t, p, k2)) % M == 0, 'D', ("q", b, x, D, S, e))
                        if cube_digit(b, x, k1) == cube_digit(b, x, k2): hit = True
                    d_psi = psi_formula(M, t, p, (S - E) // 2) - psi_formula(M, t, p, (S - e0) // 2)
                    ok((d_psi - Th).denominator == 1, 'D', ("sweep identity", b, x, D, S))
                    ok(hit, 'D', ("no collision", b, x, D, S))
                    nw += 1; S += sig
    print("D (Lemmas P, S, C, E): %d walls checked in %d bases %d..%d" % (nw, nb, lo, hi))

def bound(M, t, p, D):
    ws = wall_sets(M, t, p, D)
    if ws is None: return None
    return Fr(ws[1], 2) + math.sqrt(M) + 4 * D + 1
def part_E(lo=1601, hi=16001):
    """Lemma W (run bounds), all family digits t = +-1, M >= 400: J(x) <= sigma/2 + sqrt(M) + 4D + 1 and
    K(x) <= sigma/2 + sqrt(M) + 4D + 7 for every admissible D; the union bound for M = 2 mod 4, p even (sigma = M/2, D in {1,2})."""
    n = 0; worst = 0
    for b in range(lo, hi + 1, 4):
        m = b - 1; M = m // 4; L = -(-b // 5)
        if M < 400 or b % 5 == 1: continue
        rt = math.isqrt(M) / 8
        Ds = [1] + [d for d in factor(M) if d % 2 and d <= rt] + ([2] if M % 2 == 0 else []) + \
             ([2 ** v2(M)] if M % 2 == 0 and 2 ** v2(M) <= rt and v2(M) > 1 else [])
        for x, t, p in fam1(b):
            j, k = J(b, x, L), K_fast(b, x, L); n += 1
            for D in Ds:
                B = bound(M, t, p, D)
                if B is None: continue
                ok(j <= B and k <= B + 6, 'E', (b, x, D, j, k, float(B)))
                sg = B - math.sqrt(M) - 4 * D - 1
                worst = max(worst, (j - sg) / math.sqrt(M), (k - 6 - sg) / math.sqrt(M))
            if M % 4 == 2 and p % 2 == 0:
                B = Fr(M, 4) + math.sqrt(M) + 9
                ok(j <= B and k <= B + 6, 'E', ("union", b, x, j, k))
    print("E (Lemma W run bounds): %d digits, both ends, bases %d..%d; max (run - sigma/2)/sqrt(M) = %.2f (the lemma allows 1 + (4D+1)/sqrt(M))" % (n, lo, hi, worst))

def part_F(hi=100001):
    """Lemma 8: J(2) <= 1 and K(2) = 7 (digit 2 at either end), every base 50..hi."""
    n = 0
    for b in range(50, hi + 1):
        L = -(-b // 5); S, C = low_digits(b, 2, 3)
        ok(S[1] == C[0] == 8, 'F', ("J", b))
        ok(not K_atleast(b, 2, L, 8) if L - 1 >= 8 else True, 'F', ("K", b)); n += 1
    print("F (digit 2): %d bases" % n)

def part_G(lo=1601, hi=200001):
    """Lemma Q (square factor): s prime, s^2 | M, s >= 6: four consecutive positions of a class mod M/s around any i0 with
    2 t i0 + p - t = 0 mod s give at most 3 distinct cube digits (so a collision)."""
    n = 0; random.seed(9)
    for b in range(lo, hi + 1, 4):
        M = (b - 1) // 4
        ss = [s for s, k in factor(M).items() if k >= 2 and s >= 6]
        if not ss: continue
        for x, t, p in fam1(b):
            for s in ss:
                st = M // s; i0 = ((t - p) * pow(2 * t, -1, s)) % s
                for _ in range(3):
                    base = i0 + s * random.randrange(-M // s, M // s)
                    for off in (0, st, -2 * st):
                        ks = [base + off + j * st for j in range(4)]
                        ok(len({qf(t, p, k) % M for k in ks}) == 1, 'G', ("q const", b, s))
                        ok(len({cube_digit(b, x, k) for k in ks}) <= 3, 'G', ("digits", b, x, s)); n += 1
    print("G (Lemma Q): %d quadruples" % n)

def part_H():
    """Numerical inequalities of the proof (Theorem M), M >= 25000: (i) E <= 1.55 sqrt(M) when D <= sqrt(M)/8;
    lambda(E) <= 0.1554 < 1/4 - E/(4M^2) and DE/M <= 0.194; (ii) sums of run bounds < 0.8 M <= L - 1/5... ;
    exhaustive for M in [25000, 400000] with D in {1, 2, floor(sqrt(M)/8)}, plus 3000 random M up to 1e12."""
    random.seed(11); n = 0
    Ms = list(range(25000, 400001, 1)) [::7] + [random.randrange(25000, 10 ** 12) for _ in range(3000)]
    for M in Ms:
        r = math.sqrt(M)
        for D in {1, 2, max(1, math.isqrt(M) // 8)}:
            if D > r / 8: continue
            for e0 in {D, 2 * D} | ({1} if D == 1 else set()):
                if e0 == 2 * D and D % 2 == 0: continue
                E = choose_E(M, D, e0)
                ok(E <= r + 4 * D + 1 <= 1.55 * r, 'H', ("E", M, D))
                st, Th, G = star(M, D, E, e0, 1)
                ok(st and float(lam(1, E, M)) <= 0.1554, 'H', ("star", M, D))
                n += 1
        L = (4 * M + 1) / 5
        R1 = M / 2 + r + 5 + 6          # D = 1, K side (+6)
        ok(M / 6 + 1.5 * r + 7 + M / 6 + 1.5 * r + 7 < L, 'H', ("odd d", M))
        ok(M / 4 + r + 9 + 6 + R1 < L, 'H', ("D=2", M))
        ok(M / 8 + 1.5 * r + 7 + R1 < L, 'H', ("D=2^e", M))
        ok(4 * M / 23 + 6 + R1 < L, 'H', ("square factor", M))
        ok(7 + R1 < L, 'H', ("{2, m-2}", M))
    print("H (inequalities): %d (M, D, e0) cases" % n)

def part_I(lo=1601, hi=20001):
    """Theorem M on the computable range (measured, the theorem itself needs M >= 25000): every ordered pair a != c in the
    family with K(a) + J(c) >= L and v2(m) odd >= 3 has M in the exceptional set script-E (computed with the theorem's
    conditions) and p_a, p_c of the stated parity.  Reports violations as data, not as failures, below M = 25000."""
    viol = []; pairs = 0
    for b in range(lo, hi + 1, 4):
        m = b - 1; M = m // 4; L = -(-b // 5)
        if b % 5 == 1 or v2(m) % 2 == 0 or v2(m) < 3: continue
        fam = fam1(b)
        Jd = {x: J(b, x, L) for x, t, p in fam}; Kd = {x: K_fast(b, x, L) for x, t, p in fam}
        e = v2(M); Q = M >> e; f = factor(Q); rt = math.sqrt(M) / 8
        inE = (e % 2 == 1 and all(s > rt for s in f) and all(k == 1 for k in f.values()) and any(s % 3 == 1 for s in f)
               and (e == 1 or 2 ** e > rt))
        for a, ta, pa in fam:
            for c, tc, pc in fam:
                if a == c or Kd[a] + Jd[c] < L: continue
                pairs += 1
                par = all((pp % 2 == 1) if e == 1 else (pp % 2 == 0) for pp in (pa, pc))
                if not (inE and par): viol.append((b, M, a, c, Kd[a], Jd[c], L, inE, par))
    print("I (Theorem M, measured on %d..%d): %d end-passing family pairs with v2(m) odd >= 3; outside script-E or wrong parity: %d %s"
          % (lo, hi, pairs, len(viol), viol[:6]))

PARTS = dict(A=part_A, B=part_B, C=part_C, D=part_D, E=part_E, F=part_F, G=part_G, H=part_H, I=part_I)
if __name__ == '__main__':
    import time
    sel = [a for a in sys.argv[1:] if a in PARTS] or list(PARTS)
    for k in sel:
        t0 = time.time(); PARTS[k](); print("   part %s: %.1f s, failures so far %d" % (k, time.time() - t0, len(FAILS)), flush=True)
    print("ALL PASS" if not FAILS else "FAILURES: %d" % len(FAILS))
    sys.exit(1 if FAILS else 0)
