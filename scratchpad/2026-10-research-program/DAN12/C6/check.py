#!/usr/bin/env python3
"""Machine checks for PROOF.md (conjecture 6, weak form). Run: python3 -I check.py > check_out.txt
Every check raises AssertionError (non-zero exit) on failure. Section numbers refer to PROOF.md."""
import math, random, cmath
from fractions import Fraction as Fr
from math import comb, gcd, log

rng = random.Random(20261202)
OK = []
def ok(name, detail=""):
    OK.append(name); print(f"[ok] {name} {detail}")

def ilen(v, b):
    c = 0
    while v: v //= b; c += 1
    return c
def dig(v, b, i): return v // b**i % b

# ---------- Lemma 2.1: digit recursion ----------
def check_recursion():
    n = 0
    for b in list(range(2, 70)) + [90, 120, 210]:
        for _ in range(40):
            k = rng.randrange(1, 6); ap = rng.randrange(b**k); d = rng.randrange(b)
            hi = rng.randrange(b**3)
            m = ap + d*b**k + hi*b**(k+1)
            a0 = ap % b
            c2 = (ap*ap // b**k) % b; c3 = (ap**3 // b**k) % b
            assert dig(m*m, b, k) == (c2 + 2*a0*d) % b
            assert dig(m**3, b, k) == (c3 + 3*a0*a0*d) % b
            n += 1
    ok("2.1 digit recursion", f"({n} random cases, b in 2..210)")

# ---------- Lemma 2.2: greedy count ----------
def check_greedy():
    worst = None; bases = list(range(7, 131)) + [150, 180, 210, 240, 300]
    for b in bases:
        smax = (b - 5) // 10 + 1          # steps k = 1..smax-1 need b-10k-5 >= 1
        a = b - 1
        used = {1 % b, (b - 1) % b}
        assert (a*a) % b == 1 % b and (a**3) % b == b - 1
        if b > 2: assert len(used) == 2
        g2, g3, g5 = gcd(2, b), gcd(3, b), gcd(5, b)
        for k in range(1, smax):
            bk = b**k; good = []
            for d in range(b):
                c = a + d*bk
                v2 = (c*c // bk) % b; v3 = (c**3 // bk) % b
                if v2 != v3 and v2 not in used and v3 not in used: good.append((d, v2, v3))
            bound = b - (g2 + g3)*len(used) - g5
            assert len(used) == 2*k
            assert len(good) >= bound, (b, k, len(good), bound)
            assert bound >= b - 10*k - 5
            slack = len(good) - bound
            worst = slack if worst is None else min(worst, slack)
            d, v2, v3 = rng.choice(good); a += d*bk; used |= {v2, v3}
        # final check: low smax digits of a^2, a^3 are 2*smax distinct values
        vals = [dig(a*a, b, i) for i in range(smax)] + [dig(a**3, b, i) for i in range(smax)]
        assert len(set(vals)) == 2*smax, b
    ok("2.2 greedy step count >= b-(g2+g3)|U|-g5 >= b-10k-5", f"(b in 7..130 and 150..300 incl. multiples of 2,3,5,6,30; min slack {worst})")

# ---------- Lemma 1.1: I_b is an interval [ceil beta_t, ceil beta_{t+1}) ----------
def iroot_ceil(N, k):
    """least integer n with n^k >= N"""
    lo, hi = 0, 1
    while hi**k < N: hi *= 2
    while lo < hi:
        m = (lo + hi)//2
        if m**k >= N: hi = m
        else: lo = m + 1
    return lo
def check_Ib():
    cnt = 0
    for b in range(7, 260):
        if b % 5 == 1: continue
        L = (b + 3)//5; t = b - 5*L + 3
        assert 0 <= t <= 3
        assert (b - 2)//5 + 1 == L               # Lean rootBound = L
        # thresholds: n^3 >= b^{3L-2}, n^2 >= b^{2L-1}, n^3 >= b^{3L-1}
        beta = [b**(L-1), iroot_ceil(b**(3*L-2), 3), iroot_ceil(b**(2*L-1), 2), iroot_ceil(b**(3*L-1), 3), b**L]
        assert beta == sorted(beta) and len(set(beta)) == 5
        n0, n1 = beta[t], beta[t+1]
        f = lambda n: ilen(n*n, b) + ilen(n**3, b)
        assert f(n0) == b and f(n1 - 1) == b and f(n0 - 1) < b and f(n1) > b
        for _ in range(20):
            n = rng.randrange(n0, n1); assert f(n) == b
        assert n1 <= b**L                    # inside Lean's range(b^rootBound)
        if b >= 64: assert n1 - n0 >= b**(L-1), b
        cnt += 1
    ok("1.1 I_b = [beta_t, beta_{t+1}), length >= b^(L-1) for b >= 64", f"({cnt} bases 7..259, b mod 5 != 1)")

# ---------- Lemma 3.1 (sum of min over a block) ----------
def check_L31():
    for _ in range(300):
        q = rng.randrange(1, 200); r = rng.randrange(q) if q > 1 else 0
        while gcd(r, q) != 1: r = rng.randrange(q)
        Y = rng.randrange(1, 500); Z = rng.randrange(1, 900); h0 = rng.randrange(-1000, 1000)
        tot = 0.0
        for h in range(h0, h0 + Z):
            x = (r*h) % q
            nd = min(x, q - x) / q
            tot += Y if nd == 0 else min(Y, 1/(2*nd))
        assert tot <= (Z/q + 1)*(Y + q*(1 + log(q))) + 1e-9
    ok("3.1 block sum of min(Y,1/(2||beta h||))")

# ---------- Lemmas 3.3 / 3.4: Weyl bounds, exact rationals ----------
def e(t): return cmath.exp(2j*math.pi*t)
def tau(m): return sum(1 for d in range(1, int(m**0.5)+1) if m % d == 0 for _ in ([0] if d*d == m else [0, 0]))
def den(fr): return fr.denominator
def check_weyl():
    worst2 = worst3 = 0
    for _ in range(60):
        q = rng.randrange(2, 400); r = rng.randrange(1, q)
        while gcd(r, q) != 1: r = rng.randrange(1, q)
        al = Fr(r, q); be = Fr(rng.randrange(1000), 997); ga = Fr(rng.randrange(50), 53)
        y0 = rng.randrange(-5000, 5000); Y = rng.randrange(2, 300)
        # quadratic
        S = abs(sum(e(float((al*y*y + be*y) % 1)) for y in range(y0, y0 + Y)))
        q2 = den(2*al)
        B2 = Y + 2*((Y-1)/q2 + 1)*(Y + q2*(1 + log(q2)))
        assert S*S <= B2 + 1e-6, (S*S, B2)
        worst2 = max(worst2, S*S/B2)
        # cubic
        S = abs(sum(e(float((al*y**3 + ga*y*y + be*y) % 1)) for y in range(y0, y0 + Y)))
        q6 = den(6*al); tst = max(tau(m) for m in range(1, Y*Y + 1)) if Y < 60 else None
        if tst is None: continue
        B3 = 2*Y*Y + 8*Y**3 + 16*Y*tst*(Y*Y/q6 + 1)*(Y + q6*(1 + log(q6)))
        assert S**4 <= B3 + 1e-6
        worst3 = max(worst3, S**4/B3)
    ok("3.3/3.4 Weyl differencing bounds (exact rational leading coefficient)", f"(max ratio quad {worst2:.3f}, cubic {worst3:.4f})")

# ---------- Lemma 3.2: divisor bound tau(m) <= m^eps * (1/(eps ln2))^{pi(2^{1/eps})} ----------
def primes_upto(n):
    s = [True]*(n+1); s[0] = s[1] = False
    for i in range(2, int(n**0.5)+1):
        if s[i]: s[i*i::i] = [False]*len(s[i*i::i])
    return [i for i, v in enumerate(s) if v]
def check_divisor():
    N = 60000
    t = [0]*(N+1)
    for d in range(1, N+1):
        for m in range(d, N+1, d): t[m] += 1
    for eps in (1/2, 1/3, 1/4):
        C = (1/(eps*math.log(2)))**len(primes_upto(int(2**(1/eps))))
        assert all(t[m] <= C*m**eps + 1e-9 for m in range(1, N+1)), eps
    ok("3.2 divisor bound", f"(eps=1/2,1/3,1/4; m<={N})")

# ---------- Lemma 4.2: top coefficient of a window combination ----------
def check_gap_gcd():
    n = 0
    for _ in range(3000):
        b = rng.choice([6, 10, 12, 30, 7, 64, 210, 2*101, 3*37])
        H = rng.randrange(2, 200); g = H.bit_length() + 1     # 2^g > H
        k = rng.randrange(1, 5)
        ms = []; m = rng.randrange(1, 30)
        for _ in range(k): ms.append(m); m += g + rng.randrange(0, 5)
        hs = [rng.randrange(-H+1, H) for _ in ms]
        if hs[-1] == 0: hs[-1] = 1
        mu = ms[-1]
        N = sum(h * b**(mu - mi) for h, mi in zip(hs, ms))
        G = gcd(N, b**(mu+5)); Gt = gcd(hs[-1], b**(mu+5))
        assert N != 0 and G == Gt and G <= H
        n += 1
    ok("4.2 gcd(N_e, b^inf) = gcd(h_top, b^inf) <= H when gaps >= g, 2^g > H", f"({n} cases)")

# ---------- Lemma 5.1: solutions of d | A + aB ----------
def check_lin_cong():
    for _ in range(3000):
        b = rng.choice([6, 10, 12, 30, 8, 9, 210]); d = 1
        for p in [2, 3, 5, 7]:
            if b % p == 0: d *= p**rng.randrange(0, 4)
        A = rng.randrange(-10**6, 10**6); B = rng.randrange(-10**6, 10**6)
        sols = [a for a in range(d) if (A + a*B) % d == 0]
        if sols:
            assert len(sols) == gcd(B, d) and gcd(A, gcd(B, d)) == gcd(B, d)
    ok("5.1 #{a mod d: d | A+aB} in {0, gcd(B,d)}, and gcd(B,d) | A when solvable")

# ---------- Lemma 4.1: phase coefficients ----------
def check_phase():
    for _ in range(300):
        b = rng.randrange(3, 40); s = rng.randrange(1, 5); a = rng.randrange(b**s); x = rng.randrange(10**6)
        E2 = Fr(rng.randrange(-50, 50), b**rng.randrange(1, 12)); E3 = Fr(rng.randrange(-50, 50), b**rng.randrange(1, 15))
        n = x*b**s + a
        a3 = b**(3*s)*E3; a2 = b**(2*s)*(E2 + 3*a*E3); a1 = b**s*(2*a*E2 + 3*a*a*E3); a0 = E2*a*a + E3*a**3
        assert E2*n*n + E3*n**3 == a3*x**3 + a2*x*x + a1*x + a0
    ok("4.1 phase = alpha3 x^3 + alpha2 x^2 + alpha1 x + const")

# ---------- Lemma 6.1: Bonferroni ----------
def check_bonf():
    for c in range(0, 80):
        val = sum((-1)**(j+1)*comb(c, j) for j in range(1, 5))
        assert val == (1 if c >= 1 else 0) - (comb(c-1, 4) if c >= 1 else 0)
        assert val <= (1 if c >= 1 else 0)
    ok("6.1 order-4 Bonferroni: sum_{j<=4} (-1)^{j+1} C(c,j) = 1[c>=1] - C(c-1,4)")

# ---------- Lemma 4.4: Fejer tail ----------
def check_fejer():
    for H in (5, 20, 100):
        for rho in (0.01, 0.05, 0.2):
            M = 200000; tot = 0.0
            for i in range(M):
                t = rho + (0.5 - rho)*(i + 0.5)/M
                tot += (math.sin(math.pi*H*t)/math.sin(math.pi*t))**2/H
            tail = 2*tot*(0.5 - rho)/M
            assert tail <= 1/(2*H*rho) + 1e-6, (H, rho, tail)
    ok("4.4 Fejer kernel tail mass outside [-rho,rho] <= 1/(2 H rho)")

# ---------- Section 7: the numbers ----------
def P4(g): return g - g**2/2 + g**3/6 - g**4/24
def check_numbers():
    th0 = 1 - math.exp(-1)
    # sketch's value, delta -> 0
    u = 0.8; f0 = 0.2 + 0.8*P4(0.8)
    assert abs(f0 - (1 - u + u**2 - u**3/2 + u**4/6 - u**5/24)) < 1e-12
    print(f"     sketch limit (delta=0): {f0:.6f}  vs 1-1/e = {th0:.6f}")
    delta = 1e-3
    sig = (1 - 10*delta)/(10 - 50*delta)
    T = 0.2 - sig
    gam = 1 - 2*sig - 15*delta*T
    f = 2*sig + (1 - 2*sig)*P4(gam)
    print(f"     delta=1e-3: sigma={sig:.6f} T0/b={T:.6f} gamma={gam:.6f} limit f={f:.6f}")
    # finite-b version exactly as in PROOF.md 7.4, at the worst values allowed by (B2),(B5)
    lam_b, inv_b, eps_b = 1e-4, 1e-6, 1e-6
    sig_lo = sig - lam_b/(2 - 10*delta) - 3*inv_b
    sig_hi = sig + inv_b
    gam_lo = 1 - 2*sig_hi - 15*delta*(0.2 + 0.6*inv_b - sig_lo) - 2*lam_b - 16*inv_b
    F = lambda sg, gm: 2*sg + (1 - 2*sg)*(P4(gm) - inv_b - 3*eps_b)
    fl = F(sig_lo, gam_lo)
    # monotonicity of F in sigma and gamma near the point (finite differences), and P4 <= 1 on [0,1.5]
    assert F(sig_lo + 1e-4, gam_lo) > fl and F(sig_lo, gam_lo + 1e-4) > fl
    assert all(P4(i/1000) <= 1 for i in range(1501))
    print(f"     worst case under (B2),(B5): sigma_lo={sig_lo:.6f} gamma_lo={gam_lo:.6f} f >= {fl:.6f};  theta = 0.635;  1-1/e = {th0:.6f}")
    assert fl >= 0.6378
    assert fl > 0.635 > th0
    # monotonicity of P4 on [0,1]
    assert all(1 - g + g*g/2 - g**3/6 > 0 for g in [i/1000 for i in range(1501)])
    # parameter inequalities in the limit (exponents / b): case 3 needs s + 10 delta T0 + lam <= T0
    assert sig + 10*delta*T <= T + 1e-12
    # greedy: 10 s <= (1 - 5 delta) b  =>  eta_b >= 5 delta >= 4 delta
    assert 10*sig <= 1 - 5*delta
    # case 2 range: s + delta T0 <= (2 - 4 delta) T0
    assert sig + delta*T <= (2 - 4*delta)*T
    ok("7 final inequality", f"(theta=0.635 > 1-1/e={th0:.5f})")

for fn in (check_recursion, check_greedy, check_Ib, check_L31, check_weyl, check_divisor,
           check_gap_gcd, check_lin_cong, check_phase, check_bonf, check_fejer, check_numbers):
    fn()
print(f"ALL {len(OK)} CHECKS PASSED")
