# Referee B, PR 50: exact tests of the intermediate claims on real bases b = 4*3^j + 1 (own code).
import random, math, cmath, sys
from math import comb, gcd
from fractions import Fraction as Fr
random.seed(50)
part = sys.argv[1]

def digits(x, b):
    out = []
    while x:
        x, r = divmod(x, b); out.append(r)
    return out

def cube_coeffs(a, c, L, v):
    Y = {}
    for e, y in [(0, -c**3), (v, 3*c*c*(c-a)), (2*v, -3*c*(c-a)**2), (3*v, (c-a)**3), (L, 3*a*c*c),
                 (L+v, -6*a*c*(c-a)), (L+2*v, 3*a*(c-a)**2), (2*L, -3*a*a*c), (2*L+v, 3*a*a*(c-a)), (3*L, a**3)]:
        Y[e] = Y.get(e, 0) + y
    return Y

if part == "segments":
    # (1) on the four segments with eta = -1: digit = floor(b{F(k)/m}), F = Q(k) + (W1-(k+1)X)/m + X/m^2,
    # Q(k) = X C(k,2) + c1 k + c0; record whether d | c1 for the designated segments.
    stats = {}
    for j in (4, 5, 6, 7):
        b = 4*3**j + 1; m = b - 1; L = -(-b // 5)
        for trial in range(60):
            kind = random.choice(["evenA", "evenC", "odd3"])
            def ev():
                while True:
                    y = random.randrange(1, m//2)
                    if y % 3: return 2*y
            def o3():
                while True:
                    A = random.randrange(1, m//3, 2)
                    if A % 3: return 3*A
            if kind == "evenA": a, c = ev(), o3()
            elif kind == "evenC": a, c = o3(), ev()
            else:
                a, c = o3(), o3()
                if a == c: continue
            u = random.randrange(1, L); v = L - u
            n = a*(b**u - 1)//m*b**v + c*(b**v - 1)//m
            d3 = digits(n**3, b)
            Y = cube_coeffs(a, c, L, v)
            segs = {"X7": (2*L, 2*L+v) if u >= v else (L+2*v, 2*L+v), "X1": (v, 2*v) if u >= v else (v, L)}
            for name, (lo, hi) in segs.items():
                above = {f: y for f, y in Y.items() if f > lo}
                X = sum(above.values()); W1 = sum(f*y for f, y in above.items())
                if X % m == 0: continue
                ok = True; c1s = set()
                for k in range(lo + 4, hi):
                    Q = sum(y*comb(f-k-1, 2) for f, y in above.items())
                    c1s.add((Q - X*comb(k, 2)) - 0)  # Q - X C(k,2) = c1 k + c0
                    N = Q*m*m + (W1 - (k+1)*X)*m + X        # m^2 F(k)
                    D = b*(N % m**3)//m**3
                    if D != d3[k]: ok = False
                # c1 from two consecutive positions
                ks = list(range(lo+4, min(hi, lo+6)))
                if len(ks) == 2:
                    q0 = [sum(y*comb(f-k-1, 2) for f, y in above.items()) - X*comb(k, 2) for k in ks]
                    c1 = q0[1] - q0[0]
                else:
                    c1 = None
                d = 27 if kind == "odd3" else 4
                key = (kind, name)
                s = stats.setdefault(key, [0, 0, 0, 0])
                s[0] += 1; s[1] += ok
                if c1 is not None:
                    s[2] += 1; s[3] += (c1 % d == 0) and (X % d == 0)
    for k, s in sorted(stats.items()):
        print(k, "segments", s[0], "digit form ok", s[1], "c1 tested", s[2], "d | c1 and d | X", s[3])

if part == "ends":
    # end forms: low end digit k of n^3 = floor(b{F(-k-1)/m}), X = c^3; high end digit after the point via F(k), X = a^3
    bad = tot = 0
    for j in (4, 5, 6):
        b = 4*3**j + 1; m = b - 1
        for trial in range(200):
            x = random.randrange(1, m); X = x**3
            # low end of -X/m^3 : digits of N = X*(b^T-1)/m^3 periodic; take the b-adic digits of the integer
            # -X/m^3 mod b^K computed as (-X * inverse(m^3)) mod b^K
            K = 12
            Nlow = (-X * pow(m**3, -1, b**K)) % b**K
            dl = digits(Nlow, b) + [0]*K
            for k in range(K - 1):
                kk = -k - 1
                Nn = X*(kk*(kk-1)//2)*m*m + X*kk*m + X
                tot += 1; bad += (b*(Nn % m**3)//m**3 != dl[k])
    print("low-end form: positions", tot, "mismatches", bad)

if part == "short":
    # Short displacement (section 2), exact integers. F(k) m^2 = m^2 (X C(k,2) + dWk) + eta X k m + c0.
    def run(j, cond_factor, trials):
        m = 4*3**j; b = m + 1; Bf = Fr(b, m)
        tested = failures = i1fail = 0
        for trial in range(trials):
            d, Dc = random.choice([(1, 36), (4, 9), (27, 4)])
            M = m // (d*Dc)
            assert M * d * Dc == m and M % 3 == 0 and M % 2 == 1
            # choose q, t with 7.1 d|t| q D^2 <= cond_factor*m, 3 ∤ t, then Z with qZ = mH + t, 3 ∤ Z
            lim = cond_factor * m / (7.1 * d * Dc * Dc)
            if lim < 1: continue
            q = random.randint(1, max(1, int(lim)))
            tmax = int(lim // q)
            if tmax < 1: continue
            t = random.choice([s*x for x in range(1, tmax+1) if x % 3 for s in (1, -1)] or [1])
            Hs = [H for H in range(q) if (m*H + t) % q == 0]
            if not Hs: continue
            H = random.choice(Hs); Z = (m*H + t)//q
            if Z % 3 == 0: continue
            X = d*Z; eta = random.choice([1, -1]); W = random.randrange(-10**6, 10**6)
            c0 = random.randrange(0, m**3)
            N = lambda k: m*m*(X*comb(k, 2) + d*W*k) + eta*X*k*m + c0 if k >= 0 else m*m*(X*(k*(k-1)//2) + d*W*k) + eta*X*k*m + c0
            Dg = lambda k: b*(N(k) % m**3)//m**3
            inv = pow(2*t, -1, M)
            z0 = ((t - 2*(eta*H + q*W)) * inv) % M
            tau = d*t
            for s in range(3):
                z = z0 + s*M
                h = t*(2*z - 1) + 2*(eta*H + q*W)
                assert h % M == 0
                for i in (1, 2):
                    assert (N(z+i*q*Dc) - N(z-i*q*Dc) - 2*eta*i*Dc*tau*m) % m**3 == 0
                tested += 1
                c1 = Dg(z+q*Dc) == Dg(z-q*Dc); c2 = Dg(z+2*q*Dc) == Dg(z-2*q*Dc)
                i1fail += (not c1)
                if not (c1 or c2): failures += 1
        return tested, i1fail, failures
    for j, cf, tr in [(9, 1, 3000), (11, 1, 3000), (13, 1, 2000), (9, 40, 2000), (11, 40, 2000)]:
        print(f"j={j} condition x{cf}: centres tested, i=1 pair distinct, no collision at all =", run(j, cf, tr))

if part == "large":
    # identities of the large displacement
    bad = 0; tot = 0
    for j in (9, 12, 30):
        m = 4*3**j
        for trial in range(300):
            for d, Dc in [(1, 36), (4, 9), (27, 4)]:
                M = m//(d*Dc); Z = random.randrange(1, m); X = d*Z; eta = random.choice([1, -1])
                W = random.randrange(-10**9, 10**9); c0 = random.randrange(m**3); k = random.randrange(-10**9, 10**9)
                N = lambda k: m*m*(X*(k*(k-1)//2) + d*W*k) + eta*X*k*m + c0
                if d in (1, 4):
                    ok = (Dc*(N(k+M) - N(k)) - eta*Z*m*m) % m**3 == 0
                else:
                    ok = (N(k + 2*m//27) - N(k) - 2*eta*Z*m*m) % m**3 == 0 and 2*m//27 == 8*M
                tot += 1; bad += not ok
    print("large-displacement identities:", tot, "bad", bad)

if part == "fourier":
    # U(h) at the d = 27 grid h = j m/108 against c_r D_T(theta/r) + 48/T^2; theta from the shifted test
    def DT(z, T):
        z = z - round(z)
        if abs(z) < 1e-15: return 1.0
        return (math.sin(math.pi*T*z)/(T*math.sin(math.pi*z)))**2
    j = 9; m = 4*3**j; b = m + 1; T = 400
    worst = 0.0; cnt = 0; mism_shift = 0; unshift_bad = 0
    for trial in range(40):
        q = random.choice([3, 6, 9, 12, 18, 24, 30, 36]); t = random.choice([x for x in range(-30, 31) if x and x % 3 == 0 and (x//3) % 3])
        Hs = [H for H in range(q) if (m*H + t) % q == 0 and gcd(H, q) == 1]
        if not Hs: continue
        H = random.choice(Hs); Z = (m*H + t)//q
        if Z % 3 == 0 or Z % 2 == 0: continue
        X = 27*Z; eta = random.choice([1, -1]); W = random.randrange(-10**6, 10**6); c0 = random.randrange(m**3); k0 = random.randrange(10**5)
        N = lambda k: m*m*(X*(k*(k-1)//2) + 27*W*k) + eta*X*k*m + c0
        Ns = {kap: N(k0 + kap) for kap in range(-T+1, T)}
        for jj in range(1, 216):
            h = jj*m//108
            U = sum((T - abs(kap))/T**2 * cmath.exp(2j*math.pi*((h*Ns[kap]) % m**3)/m**3) for kap in Ns)
            r = 4//gcd(jj, 4); pp = jj//gcd(jj, 4)
            theta = abs((Fr(pp*Z, m) + Fr(int(r > 1), 2)) - round(Fr(pp*Z, m) + Fr(int(r > 1), 2)))
            bound = (1/math.sqrt(r))*DT(float(theta)/r, T) + 48/T**2
            worst = max(worst, abs(U)/bound); cnt += 1
            act = (2*pp + (q if r > 1 else 0)) % (2*q) == 0
            act0 = (pp % q == 0)
            # shifted test: active iff theta = p'|t|/(qm)
            if act != (theta == Fr(pp*abs(t), q*m)): mism_shift += 1
            if (not act0) and act and abs(U) > 0.05: unshift_bad += 1
    print(f"U checks {cnt}: max |U|/bound {worst:.6f}; shifted-test mismatches {mism_shift}; "
          f"indices with |U|>.05 that the unshifted test calls inactive {unshift_bad}")

if part == "arith":
    # residue facts
    print("Z=2y^3 mod 9 for 3∤y:", sorted({(2*y**3) % 9 for y in range(1, 9) if y % 3}))
    print("y^2(3z-4y) mod 9, 3|z, 3∤y:", sorted({(y*y*(3*z-4*y)) % 9 for y in range(81) if y % 3 for z in range(0, 81, 3)}))
    print("3Z mod 27 for Z=+-2 mod 9:", sorted({(3*Z) % 27 for Z in range(81) if Z % 9 in (2, 7)}))
    print("3Z mod 27 for Z=+-4 mod 9:", sorted({(3*Z) % 27 for Z in range(81) if Z % 9 in (4, 5)}))
    bad = 0
    for A in range(1, 243):
        for C in range(1, 243):
            if A % 3 and C % 3 and A % 3 != C % 3:
                v1 = min(30, max(k for k in range(31) if (9*C*(C-2*A)) % 3**k == 0))
                v2 = min(30, max(k for k in range(31) if (9*A*(2*C-A)) % 3**k == 0))
                if min(v1, v2) != 3: bad += 1
    print("A≢C mod 3: min v3 of the two square sums != 3 in", bad, "cases (A,C<243)")
    out = []
    for jj in range(1, 80):
        b = 4*3**jj + 1; m = b - 1; L = -(-b//5)
        out.append((5*L - m, L % 9 == 0))
    print("5L-m values", sorted({o[0] for o in out}), "9|L ever:", any(o[1] for o in out))
    print("m(m+1)/2 mod 4:", {(4*3**jj)*(4*3**jj+1)//2 % 4 for jj in range(1, 40)})
    # binding inequality
    for jj in (28, 29, 30):
        m = 4*3**jj; B = Fr(m+1, m)
        lhs = Fr(71, 10)*36**2*2592*B*11000000
        print(f"j={jj}: 7.1*36^2*2592*B*1.1e7 = {float(lhs):.6e}  m = {m:.6e}  ok={lhs < m}  m/lhs={float(m/lhs):.5f}")
    # worst rows of the reset across d, with the |t| actually derivable per use
    def tbound(R, Tm, gam):
        return 2*R**0.75/(Tm*3.14*gam**0.5)
    print("|t| bound I/II (r<520000, T/m .03499, gamma .0014):", tbound(520000, .03499, .0014))
    print("|t| bound III (r<700000, T/m .04439, gamma .0012):", tbound(700000, .04439, .0012))
    print("1/gamma^2:", 1/.0014**2, 1/.0012**2)
    print("grid |t| r<=4: I", tbound(4, .06499, .0014), "II", tbound(4, .03499, .0014), "III", tbound(4, .04439, .0012))
    m = 4*3**29; b = m + 1
    for al, gam in [(.13, .0014), (.1, .0014), (.0888, .0012)]:
        S = (math.ceil(al*m) - 5)//2
        print(f"alpha {al}: 2b/S = {2*b/S:.5f}, gamma*2b/S = {gam*2*b/S:.6f}")
    for al in (.13, .07, .0888):
        T = (math.ceil(al*m) - 5)//2
        print(f"cube alpha {al}: T/m = {T/m:.8f}")
    f = lambda x: (2 - abs(x) + math.sin(math.pi*abs(x))/math.pi)/4
    print("2f(3/4), 2f(3/2):", 2*f(.75), 2*f(1.5))
    Tm = .06499
    print("sec4 |t|>=12 :", .044 + .738/(Tm*3.14*12)**2 + .091)
    s1 = math.sin(math.pi*.065*6); s2 = math.sin(math.pi*Tm*12)
    print("sin numerators", s1, s2, "sec4 |t|=6:", .044 + .738*(.945/(Tm*3.14*6))**2 + .091*(.65/(Tm*3.14*12))**2)
    print("sec4 r=4,2:", .057 + .738/2 + .091*.708)
    print("sec4 mixed:", .057 + .738/(.03499*3.14*12)**2 + .091/(.03499*3.14*24)**2)
    print("1/(3.14*.04439)", 1/(3.14*.04439), " 215*1200*4*430 =", 215*1200*4*430)
