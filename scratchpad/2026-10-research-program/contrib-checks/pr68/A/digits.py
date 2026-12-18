# Referee A, PR 68: exact digit tests (own code; test.py of the contribution not used).
# Part 1 (small i): every digit formula used by §1 and §4 against the full big-integer n^2, n^3.
# Part 2 (real size, i = 55..100): the cross-run and middle collisions produced by the proof's own progressions,
#          each verified against digits computed from the definitions (modular powers), not from the F-forms.
import sys, random
from math import comb, gcd

random.seed(68)

def ceil_div(a, b): return -((-a)//b)

class Base:
    def __init__(s, i):
        s.i = i; s.m = 7 * 2**i; s.b = s.m + 1; s.m2 = s.m**2; s.m3 = s.m**3
    # ---- definitions (no F-forms) ----
    def sqhigh(s, y, j):            # digit j>=1 after the point of (y/m)^2
        return (s.b * (pow(s.b, j-1, s.m2) * y*y % s.m2)) // s.m2
    def cubehigh(s, x, j):          # digit j>=1 after the point of (x/m)^3
        return (s.b * (pow(s.b, j-1, s.m3) * x**3 % s.m3)) // s.m3
    def sqlow(s, y, k):             # digit k>=1 of the b-adic y^2/m^2 (= 1 - u/m^2, u = m^2-y^2)
        u = s.m2 - y*y
        d0 = (-u * pow(s.m2, -1, s.b)) % s.b
        assert d0 < s.m             # no carry from adding 1
        if k == 0: return d0 + 1
        P = s.m                     # ord(b mod m^2) | m
        return (s.b * (u * pow(s.b, P-k-1, s.m2) % s.m2)) // s.m2
    def cubelow(s, x, k):           # digit k>=0 of the b-adic -x^3/m^3
        X = x**3
        if k == 0: return (-X * pow(s.m3, -1, s.b)) % s.b
        P = s.m2                    # ord(b mod m^3) | m^2
        return (s.b * (X * pow(s.b, P-k-1, s.m3) % s.m3)) // s.m3
    # ---- the F-form of XII15 / PROOF.md §1 ----
    def Dk(s, X, k):
        num = (X * comb2(k) * s.m2 + X * k * s.m + X) % s.m3
        return (s.b * num) // s.m3

def comb2(k): return k*(k-1)//2

def cube_coeffs(a, c, u, v):
    L = u + v
    Y = {}
    def add(e, val): Y[e] = Y.get(e, 0) + val
    add(0, -c**3); add(v, 3*c*c*(c-a)); add(2*v, -3*c*(c-a)**2); add(3*v, (c-a)**3)
    add(L, 3*a*c*c); add(L+v, -6*a*c*(c-a)); add(L+2*v, 3*a*(c-a)**2); add(2*L, -3*a*a*c)
    add(2*L+v, 3*a*a*(c-a)); add(3*L, a**3)
    return Y

def mid_digit_rho(B, Y, k):        # XII8 Lemma 1: digit of n^3 at k = floor(b rho_k / m^3)
    rho = sum(Yf * pow(B.b, f-k-1, B.m3) for f, Yf in Y.items() if f > k) % B.m3
    return (B.b * rho) // B.m3

def mid_F_num(B, Y, v, k):          # PROOF.md §4: F(k) = X/m^2 + (W-(k+1)X)/m + sum_{f>v} Y_f C(f-k-1,2); returns m^2*F
    X = sum(Yf for f, Yf in Y.items() if f > v)
    W = sum(f*Yf for f, Yf in Y.items() if f > v)
    Q = sum(Yf * comb2(f-k-1) for f, Yf in Y.items() if f > v)
    return X + B.m*(W - (k+1)*X) + B.m2*Q, X

def mid_digit_F(B, Y, v, k):
    num, X = mid_F_num(B, Y, v, k)
    return (B.b * (num % B.m3)) // B.m3

def sevens(B):
    # the digits a = 7a' (a' odd) with a^3 = +-49 mod 7m: 7 a'^3 = +-1 mod 2^i (cubing bijective on odd residues)
    out = {}
    mod = 2**B.i
    for e in (1, -1):
        t = (e * pow(7, -1, mod)) % mod
        ap = pow(t, pow(3, -1, mod // 2), mod) if mod > 2 else 1   # cube root on the odd units (order 2^(i-2) | mod/2)
        assert pow(ap, 3, mod) == t
        a = 7 * ap
        assert (a**3 - 49*e) % (7*B.m) == 0 and 0 < a < B.m
        out[e] = a
    return out

def digits_of(N, b):
    d = []
    while N:
        N, r = divmod(N, b); d.append(r)
    return d

# ---------------- Part 1 ----------------
def part1(i):
    B = Base(i); m, b = B.m, B.b
    L = ceil_div(b, 5)
    S = sevens(B)
    fails = 0; checks = 0
    pairs = [(S[1], S[-1]), (S[-1], S[1])]
    # a partner of gcd 1 and of gcd 4
    y1 = random.randrange(1, m, 2)
    while y1 % 7 == 0: y1 = random.randrange(1, m, 2)
    y4 = 2 * random.randrange(1, m//2, 2)
    while y4 % 7 == 0: y4 = 2 * random.randrange(1, m//2, 2)
    assert gcd(y1*y1, m) == 1 and gcd(y4*y4, m) == 4
    pairs += [(S[1], y1), (y1, S[1]), (S[-1], y4), (y4, S[-1])]
    for (a, c) in pairs:
        for u in (ceil_div(m, 10) + 3, L - ceil_div(85*m, 1000) - 2, L // 2):
            v = L - u
            n = (a * b**L + (c - a) * b**v - c) // m
            assert n * m == a * b**L + (c - a) * b**v - c
            d2 = digits_of(n*n, b); d3 = digits_of(n**3, b)
            top2 = len(d2) - 1
            # high square: digit j of (a/m)^2 sits at position 2L - j of n^2; check j = 2..u-3
            for j in range(2, u - 2):
                checks += 1; fails += (d2[2*L - j] != B.sqhigh(a, j))
            # low square: positions k = 0..v-1 equal digit k of c^2/m^2 (k>=1 here)
            for k in range(1, v):
                checks += 1; fails += (d2[k] != B.sqlow(c, k))
            # high cube: digit j of (a/m)^3 at position 3L - j; j = 3..u-4; also F-form D(j-1)
            for j in range(3, u - 3):
                dd = B.cubehigh(a, j)
                checks += 2; fails += (d3[3*L - j] != dd) + (dd != B.Dk(a**3, j - 1))
            # low cube: positions k = 0..v-1 equal digit k of -c^3/m^3 = D(-k-1)
            for k in range(0, v):
                dd = B.cubelow(c, k)
                checks += 2; fails += (d3[k] != dd) + (dd != B.Dk(c**3, -k - 1))
            # middle segment v+4 <= k < v+min(u,v)
            Y = cube_coeffs(a, c, u, v)
            for k in range(v + 4, v + min(u, v)):
                d_rho = mid_digit_rho(B, Y, k); d_F = mid_digit_F(B, Y, v, k)
                checks += 2; fails += (d3[k] != d_rho) + (d3[k] != d_F)
            if a + c == m:
                X = sum(Yf for f, Yf in Y.items() if f > v)
                assert X == 3*a*c*c - 2*c**3
                e = 1 if (a**3 - 49) % (7*m) == 0 else -1
                checks += 1; fails += ((X - 245*e) % (7*m) != 0)
    print(f"part1 i={i} m={m}: {checks} digit/identity checks, {fails} failures", flush=True)
    return fails

# ---------------- Part 2 ----------------
def collide_search(B, Xc, Fnum_fn, k_lo, k_hi, step, y, eps, Esq, J, label):
    """Proof's progression: k = k_c + step*j in [k_lo, k_hi] (already trimmed), residue of F - eps*y^2/m mod g
    moves by a constant delta; centre at a crossing of gZ; walk j = 0, +-1, ... ; at each j compute the address
    R*j' mod N, and when it lies in the square window compare the ACTUAL digits (definitions)."""
    m, m2, b = B.m, B.m2, B.b
    s = y*y % m; g = gcd(s, m); N = m // g
    R = pow(s // g, -1, N) if N > 1 else 0
    def Gnum(k):   # m^2 * (F(k) - eps*y^2/m)
        return Fnum_fn(k) - eps * y*y * m
    k0 = k_lo + ((-k_lo) % step)
    r0 = Gnum(k0) % (g*m2)                       # residue in [0, g m^2)
    dl = (Gnum(k0 + step) - Gnum(k0)) % (g*m2)
    if dl > g*m2 // 2: dl -= g*m2                # signed step
    assert dl != 0
    # first crossing of gZ going in the direction of dl
    if dl > 0: n = ceil_div(g*m2 - r0, dl); kc = k0 + step*(n-1); tc = r0 + (n-1)*dl - g*m2
    else:      n = ceil_div(r0, -dl) if r0 > 0 else 1; kc = k0 + step*(n-1); tc = r0 + (n-1)*dl
    assert k_lo <= kc <= k_hi, "centre outside trimmed window"
    assert abs(tc) <= abs(dl)
    if eps == 1: lo_a, hi_a = 1, Esq - 4
    else:        lo_a, hi_a = 3, Esq - 2
    hits = eq = 0; first = None
    for jj in range(J):
        for j in ((jj, -jj) if jj else (0,)):
            k = kc + step*j; t = tc + j*dl
            num = Gnum(k) - t
            assert num % (g*m2) == 0
            jp = num // (g*m2)
            rho = (R * jp) % N
            if not (lo_a <= rho <= hi_a): continue
            hits += 1
            dcube = cube_digit(k)
            dsq = B.sqhigh(y, rho + 1) if eps == 1 else B.sqlow(y, rho - 1)
            if dcube == dsq:
                eq += 1
                if first is None: first = (j, k, rho, dcube)
    print(f"  {label}: g={g} delta*m={dl/m:+.0f} centre k={kc} |t|*m^2={abs(tc)}; first {J} steps each side: "
          f"{hits} addresses in window, {eq} equal digits; first collision (j,k,address,digit)={first}", flush=True)
    return eq

cube_digit = None

def part2(i, J=400):
    global cube_digit
    B = Base(i); m, b, m2 = B.m, B.b, B.m2
    L = ceil_div(b, 5); E = ceil_div(m, 10); Ep = ceil_div(85*m, 1000); tr = ceil_div(m, 1000)
    S = sevens(B)
    print(f"part2 i={i} m={m} sevens +49:{S[1]} -49:{S[-1]} sum==m:{S[1]+S[-1]==m}", flush=True)
    tot = 0
    for e in (1, -1):
        x = S[e]; X = x**3
        for gwant in (1, 4):
            while True:
                y = random.randrange(1, m)
                if gcd(y*y, m) == gwant: break
            Fn = lambda k, X=X: X*comb2(k)*m2 + X*k*m + X
            # orientation A: seven high (cube window [2, E-5]), partner low (square addresses [3, Ep-2])
            cube_digit = lambda k, x=x: B.cubehigh(x, k + 1)
            tot += collide_search(B, X, Fn, 2 + tr, E - 5 - tr, 8, y, -1, Ep, J, f"x{e:+d}49 high cube / g={gwant} low square")
            # orientation B: partner high (square addresses [1, Ep-4]), seven low (cube window [-E, -1])
            cube_digit = lambda k, x=x: B.cubelow(x, -k - 1)
            tot += collide_search(B, X, Fn, -E + tr, -1 - tr, 8, y, 1, Ep, J, f"x{e:+d}49 low cube / g={gwant} high square")
    # middle: a = S[e] high, c = m - a low; several splits
    for e in (1, -1):
        a = S[e]; c = m - a
        for u in (E + 1, L - Ep - 1, L // 2):
            v = L - u
            Y = cube_coeffs(a, c, u, v)
            Fn = lambda k, Y=Y, v=v: mid_F_num(B, Y, v, k)[0]
            def cd(k, Y=Y, v=v):
                d1 = mid_digit_rho(B, Y, k); d2 = mid_digit_F(B, Y, v, k)
                assert d1 == d2
                return d1
            cube_digit = cd
            tot += collide_search(B, None, Fn, v + 4 + tr, v + min(u, v) - 1 - tr, 1, a, 1, Ep, J,
                                  f"middle a={'+' if e==1 else '-'}49 u={u}")
    return tot

if __name__ == "__main__":
    f = 0
    for i in (8, 9, 10):
        f += part1(i)
    print("PART1 FAILURES", f, flush=True)
    for i in (55, 56, 57, 60, 64, 80, 100, 128):
        part2(i)
    print("done", flush=True)
