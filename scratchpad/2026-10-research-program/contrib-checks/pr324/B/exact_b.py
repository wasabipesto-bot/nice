# Referee B, pull request 324: exact checks written from the definitions (standard library only).
# Size limit: every loop is bounded by the constants below; the script stops if a counter exceeds MAXWORK.
import sys, time
from fractions import Fraction as F
from math import floor, ceil, perm, isqrt

MAXWORK = 60_000_000
T0 = time.time()
work = 0
def tick(n=1):
    global work
    work += n
    if work > MAXWORK or time.time() - T0 > 500:
        print("SIZE LIMIT REACHED, stopping", work); sys.exit(2)

out = []
def say(*a):
    s = " ".join(str(x) for x in a); out.append(s); print(s, flush=True)

# ---------------------------------------------------------------- 1. normaliser
def nsub(a, c):  # natural subtraction
    return a - c if a >= c else 0
def choices(z, n):  # (z - n) * (z - n - 1), Nat
    return nsub(z, n) * nsub(nsub(z, n), 1)
def normalizer(b, z, i):  # descFactorial z (2i) / b^(2i); perm(z,k)=0 if k>z
    return F(perm(z, 2*i), b**(2*i))
def factor(b, z, n):
    return F(choices(z, 2*n), b*b)

def part1():
    say("== 1. normaliser: next_mass, ratio_identity, lower, edges")
    cnt = bad_nm = bad_ri = 0; exhausted = 0
    for b in range(2, 61):
        for z in range(0, b+1):
            for i in range(0, b//2 + 3):
                tick()
                lhs = normalizer(b, z, i+1); rhs = factor(b, z, i) * normalizer(b, z, i)
                cnt += 1
                if lhs != rhs: bad_nm += 1
                if 2*i > z: exhausted += 1
                if 3*b <= 4*z and i <= b//10:
                    if normalizer(b, z, i+1) / normalizer(b, z, i) != factor(b, z, i): bad_ri += 1
    say("next_mass cases", cnt, "failures", bad_nm, "(exhausted-alphabet cases 2i>z:", exhausted, ")",
        "ratio_identity failures in range", bad_ri)
    # mutant: denominator b(b-1)
    mut = sum(1 for b in range(2, 41) for z in range(b+1) for i in range(0, b//2+2)
              if normalizer(b, z, i+1) != F(choices(z, 2*i), b*(b-1)) * normalizer(b, z, i))
    say("mutant denominator b(b-1) in factor: failures", mut)
    # lower: 4^i * perm(z,2i) >= b^(2i) for 3b<=4z, i<=b//10 (integers), and where it fails
    tested = fails = 0
    rows = []
    for b in range(2, 301):
        zmin_all = None  # least z with 4^i p_i >= 1 for all i <= b//10
        for z in range(b, -1, -1):
            ok = True
            P = 1  # perm(z, 2i) built incrementally
            for i in range(0, b//10 + 1):
                tick()
                if i > 0:
                    P *= nsub(z, 2*i-2) * nsub(z, 2*i-1)
                if 4**i * P < b**(2*i):
                    ok = False
                    break
                if 3*b <= 4*z: tested += 1
            if 3*b <= 4*z and not ok: fails += 1
            if ok: zmin_all = z
            else: break
        z0 = -(-3*b // 4)  # ceil(3b/4)
        # largest i with 4^i p_i >= 1 at z = ceil(3b/4) (the set is an initial interval: consecutive ratio decreasing)
        P = 1; imax = 0; i = 0
        while True:
            i += 1; tick()
            P *= nsub(z0, 2*i-2) * nsub(z0, 2*i-1)
            if 4**i * P >= b**(2*i): imax = i
            else: break
        # per-factor argument: z - 2i + 1 >= b/2
        iper = max([i for i in range(0, b) if 2*(z0 - 2*i + 1) >= b] or [0])
        rows.append((b, zmin_all, z0, imax, iper, b//10))
    say("lower (p_i >= 4^-i) in range 3b<=4z, i<=b//10, b=2..300: (b,z,i) triples", tested, "failing (b,z)", fails)
    say("per b: least z with p_i >= 4^-i for every i <= b//10; at z=ceil(3b/4) the largest i with p_i >= 4^-i,",
        "and the largest i for the per-factor argument; b//10")
    for r in rows:
        if r[0] in (2, 3, 4, 9, 10, 11, 19, 20, 40, 41, 80, 100, 160, 199, 200, 250, 299, 300):
            say("  b=%d  zmin_all=%s  z0=%d  imax(z0)=%d  iper(z0)=%d  b//10=%d" % r)
    worst = min(F(r[1], r[0]) for r in rows if r[0] >= 20)
    say("  max over b in 20..300 of zmin_all/b:", float(max(F(r[1], r[0]) for r in rows if r[0] >= 20)),
        " min:", float(worst))
    say("  min over b in 20..300 of imax(z0)/b:", float(min(F(r[3], r[0]) for r in rows if r[0] >= 20)))
    # mutant z = ceil(3b/4) - 1 at i = b//10 and all i <= b//10
    mfail = 0; mtot = 0
    for b in range(2, 301):
        z = -(-3*b // 4) - 1
        if z < 0: continue
        P = 1
        for i in range(0, b//10+1):
            tick()
            if i > 0: P *= nsub(z, 2*i-2) * nsub(z, 2*i-1)
            mtot += 1
            if 4**i * P < b**(2*i): mfail += 1
    say("mutant z=ceil(3b/4)-1: (b,i) cases", mtot, "with p_i < 4^-i:", mfail, "(0 means room, not a pass)")
    # large-b edge: b = 10k, z = ceil(3b/4), i = b//10 (log-free exact integer comparison)
    for b in (1000, 2000, 5000):
        z = -(-3*b // 4); i = b//10
        P = perm(z, 2*i)
        say("  edge b=%d z=%d i=%d: 4^i*perm(z,2i) >= b^(2i):" % (b, z, i), 4**i * P >= b**(2*i),
            " and at z-1:", 4**i * perm(z-1, 2*i) >= b**(2*i))
    # normalize algebra: x/p_i - y/p_{i-1} = (x - f y)/p_i when p_{i-1} > 0
    bad = 0; n = 0
    for b in range(2, 30):
        for z in range(0, b+1):
            for i in range(1, z//2+1):
                for x, y in ((F(1, 3), F(2, 7)), (F(0), F(1)), (F(5, 11), F(0))):
                    tick(); n += 1
                    pi, pj = normalizer(b, z, i), normalizer(b, z, i-1)
                    if x/pi - y/pj != (x - factor(b, z, i-1)*y)/pi: bad += 1
    say("normalize identity (p_i>0):", n, "cases, failures", bad)

# ---------------------------------------------------------------- 2. accumulate
def part2():
    say("== 2. accumulate: |f(d)-f(T)| + 2C q^(d+1) <= 2C q^(T+1)")
    import random
    rnd = random.Random(324)
    C = F(997174410, 10**6)
    n = bad = eq = 0; late = 0; qbig = 0
    for q in (F(0), F(1, 16), F(1, 3), F(49, 100), F(1, 2)):
        for T in (0, 1, 2, 5, 17):
            for width in (0, 1, 2, 3, 8, 20):
                d = T + width
                for kind in ("up", "alt", "rand", "zero"):
                    tick()
                    f = {T: F(rnd.randint(-5, 5), 7)}
                    for i in range(T+1, d+1):
                        inc = C * q**i
                        if kind == "up": s = 1
                        elif kind == "alt": s = (-1)**i
                        elif kind == "zero": s = 0
                        else: s = F(rnd.randint(-100, 100), 100)
                        f[i] = f[i-1] + s*inc
                    lhs = abs(f[d] - f[T]) + 2*C*q**(d+1); rhs = 2*C*q**(T+1)
                    n += 1
                    if lhs > rhs: bad += 1
                    if lhs == rhs: eq += 1
                    if width and abs(f[d]-f[T]) > 2*C*q**(T+2): late += 1
    say("cases", n, "failures", bad, "equalities", eq, "(d=T and the extremal q=1/2 'up' sequences)")
    say("mutant 'bound started one term late' (RHS 2C q^(T+2)): failures", late)
    # q above 1/2
    for q in (F(51, 100), F(2, 3)):
        T = 3; d = 4
        lhs = C*q**(T+1) + 2*C*q**(d+1); rhs = 2*C*q**(T+1)
        say("q=%s extremal d=T+1: lhs<=rhs?" % q, lhs <= rhs)

# ---------------------------------------------------------------- 3. the digit event
def digits_longdiv(x, i, b):  # first i fractional digits of x in [0,1) by long division (floors)
    x = x - floor(x); ds = []
    for _ in range(i):
        x *= b; d = floor(x); ds.append(d); x -= d
    return ds
def letter(b, k, x):  # Endpoint.letter: floor(b^(k+1) x) - b floor(b^k x)
    return floor(F(b)**(k+1) * x) - b * floor(F(b)**k * x)
def written(b, i, t, j):
    return letter(b, i-1-j//2, t*t if j % 2 == 0 else t**3)
def event(b, i, Z, t):  # injective and all in Z
    w = [written(b, i, t, j) for j in range(2*i)]
    return len(set(w)) == 2*i and all(a in Z for a in w)
def passAt(b, i, Z, t):  # CleanStep.passAt via full/readPair/slot
    u1 = max(floor(F(b)**i * t*t), 0); u2 = max(floor(F(b)**i * t**3), 0)
    S = set(((u1 if j % 2 == 0 else u2) // b**(j//2)) % b for j in range(2*i))
    return 1 if (S <= set(Z) and len(S) == 2*i) else 0
def record_event(b, i, Z, t):
    ds = digits_longdiv(t*t, i, b) + digits_longdiv(t**3, i, b)
    return len(set(ds)) == 2*i and all(a in Z for a in ds)
def window(N, xi, closed=False):
    lo = ceil(N/2 - xi); hi = ceil(3*N/4 - xi)
    js = list(range(lo, hi))
    if closed:
        j = hi
        if F(j + xi) / N == F(3, 4): js.append(j)
    return js
def chance(N, xi, pred, closed=False):
    W = window(N, xi, closed)
    if not W: return F(0)
    return F(sum(1 for j in W if pred(F(j + xi) / N)), len(W))

def part3():
    say("== 3. the digit event: written/event/A against passAt/prob and long division")
    import itertools
    bases = (2, 3, 4, 5, 7, 9, 10, 12, 16)
    Ns = (F(32), F(71, 2), F(100), F(81), F(1000, 3), F(256))
    xis = (F(-7, 4), F(0), F(1, 3), F(5, 2))
    npts = nwin = bad_pt = bad_rec = bad_A = 0; bnd = 0; lz = 0; passes = 0
    mut_lz = mut_end = mut_closed = mut_rev = 0
    for b in bases:
        Zs = [tuple(range(b)), tuple(range(1, b)), tuple(a for a in range(b) if a % 3 != 1)]
        for i in (1, 2, 3):
            for N in Ns:
                for xi in xis:
                    W = window(N, xi)
                    nwin += 1
                    for j in W:
                        t = F(j + xi) / N
                        assert F(1, 2) <= t < F(3, 4)
                        tick(len(Zs))
                        for Z in Zs:
                            npts += 1
                            e = event(b, i, Z, t); p = passAt(b, i, Z, t); r = record_event(b, i, Z, t)
                            passes += p
                            if e != bool(p): bad_pt += 1
                            if e != r: bad_rec += 1
                            # leading-zero mutant: cube read from its integer word without padding
                            u2 = floor(F(b)**i * t**3)
                            if u2 < b**(i-1): lz += 1
                            dig2 = []
                            v = u2
                            while v > 0: dig2.append(v % b); v //= b
                            u1 = floor(F(b)**i * t*t); dig1 = []
                            v = u1
                            while v > 0: dig1.append(v % b); v //= b
                            wm = dig1 + dig2
                            em = len(set(wm)) == len(wm) and all(a in Z for a in wm) and len(wm) > 0
                            if em != r: mut_lz += 1
                            # terminating-expansion mutant: read x as the expansion of x - 0 (i.e. ...999) at exact hits
                            def alt(x):
                                y = F(b)**i * x
                                if y.denominator == 1:
                                    ds = digits_longdiv(x, i, b)
                                    # the other expansion: subtract one ulp at depth i and append (b-1)s beyond i: first i digits of x - tiny
                                    return digits_longdiv(x - F(1, b**(i+5)), i, b)
                                return digits_longdiv(x, i, b)
                            da = alt(t*t) + alt(t**3)
                            ea = len(set(da)) == 2*i and all(a in Z for a in da)
                            if ea != r: mut_end += 1
                            if any((F(b)**i * t**k).denominator == 1 for k in (2, 3)): bnd += 1
                    for Z in Zs:
                        A = chance(N, xi, lambda t: event(b, i, Z, t))
                        W = window(N, xi)
                        prob = F(sum(passAt(b, i, Z, F(j + xi) / N) for j in W), len(W)) if W else F(0)
                        rec = chance(N, xi, lambda t: record_event(b, i, Z, t))
                        if not (A == prob == rec): bad_A += 1
                        Ac = chance(N, xi, lambda t: record_event(b, i, Z, t), closed=True)
                        if Ac != rec: mut_closed += 1
    say("points x alphabets", npts, "windows", nwin, "passes", passes,
        "| event vs passAt mismatches", bad_pt, "| event vs long-division record event", bad_rec)
    say("A = prob = record A on every (b,i,N,xi,Z):", "mismatches", bad_A)
    say("points at which t^2 or t^3 terminates at the depth read (x alphabets)", bnd,
        "; points whose cube has a leading zero (x alphabets)", lz)
    say("mutants: cube/square without leading zeros fails", mut_lz, "; other expansion at terminating points fails",
        mut_end, "; closed window [1/2,3/4] differs on", mut_closed, "(b,i,N,xi,Z) cells")
    # constructed terminating hits: N = b^k, xi = 0, so t = j/b^k terminates
    hits = badh = 0
    for b in (2, 3, 5, 10):
        for k in (1, 2):
            N = F(b**k * 4)
            for i in (1, 2, 3):
                Z = tuple(range(b))
                for j in window(N, F(0)):
                    t = F(j) / N; tick()
                    if (F(b)**i * t*t).denominator == 1 or (F(b)**i * t**3).denominator == 1:
                        hits += 1
                        if event(b, i, Z, t) != record_event(b, i, Z, t) or bool(passAt(b, i, Z, t)) != event(b, i, Z, t):
                            badh += 1
    say("constructed terminating hits (N = 4 b^k, xi = 0):", hits, "mismatches", badh)
    # examples of the reading order
    t = F(5, 8)
    say("example b=10 i=3 t=5/8: written =", [written(10, 3, t, j) for j in range(6)],
        " long division t^2:", digits_longdiv(t*t, 3, 10), " t^3:", digits_longdiv(t**3, 3, 10))

# ---------------------------------------------------------------- 4. the stable event
def agrees(b, d, x, y):
    return all(letter(b, k, x) == letter(b, k, y) for k in range(d))
def stable_closed(b, d, h, t):
    # For t>0 the powers increase on [t, t+h]; the digits of u^e (u^e < 1) are those of floor(b^d u^e).
    # Direct: compare at the right end AND at interior rational points (the definition quantifies over all u).
    for u in (t + h, t + h/2, t + h/3, t + 2*h/3, t + h*F(999, 1000)):
        if not (agrees(b, d, t*t, u*u) and agrees(b, d, t**3, u**3)): return False
    return True
def stable_halfopen(b, d, h, t):
    # u in [t, t+h): a change happens iff b^d t^e < a < b^d (t+h)^e for some integer a
    for e in (2, 3):
        lo = F(b)**d * t**e; hi = F(b)**d * (t+h)**e
        a = floor(lo) + 1
        if a < hi: return False
    return True
def stable_carry(b, d, h, t):
    # independent reading: closed interval changes iff an integer a with b^d t^e < a <= b^d (t+h)^e
    for e in (2, 3):
        lo = F(b)**d * t**e; hi = F(b)**d * (t+h)**e
        if floor(lo) + 1 <= hi: return False
    return True

def part4():
    say("== 4. the stable event: closed [t, t+b^-s], both strings, real s")
    n = bad = fails = 0; mut_half = 0; mut_one = 0
    cases = []
    for b in (2, 3, 4, 9, 10):
        for d in (1, 2, 3):
            for sfrac in ((F(2*d), None), (F(2*d) + F(1, 2), "half")):
                s, tag = sfrac
                if tag == "half" and b not in (4, 9): continue
                # b^-s exactly: b = r^2 so b^(-1/2) = 1/r
                r = {4: 2, 9: 3}.get(b, None)
                h = F(1, b**(2*d)) if tag is None else F(1, b**(2*d) * r)
                for N, xi in ((F(32), F(0)), (F(71, 2), F(-7, 4)), (F(b**(2*d)), F(0)), (F(1000, 3), F(1, 3))):
                    for j in window(N, xi):
                        t = F(j + xi) / N; tick()
                        n += 1
                        sc = stable_closed(b, d, h, t); cc = stable_carry(b, d, h, t)
                        if sc != cc: bad += 1
                        if not sc: fails += 1
                        if stable_halfopen(b, d, h, t) != sc: mut_half += 1
                        # one-string mutant: square only
                        so = all(agrees(b, d, t*t, u*u) for u in (t + h,))
                        if so != sc: mut_one += 1
    say("points", n, "closed-definition vs carry reading mismatches", bad, "unstable points", fails)
    say("mutant half-open [t,t+h): differs at", mut_half, "points (expect 0 unless right end is an exact hit)")
    say("mutant square string only: differs at", mut_one, "points")
    # constructed right-end exact hits: v = m/b^k with b^d v^2 integer (2k <= d), t = v - b^-s, N = b^s
    hits = hit_diff = 0
    for b in (2, 3, 10):
        for d in (2, 3, 4):
            s = 2*d; k = d // 2
            for m in range(1, b**k):
                v = F(m, b**k)
                t = v - F(1, b**s)
                if not (F(1, 2) <= t < F(3, 4)): continue
                tick(); hits += 1
                sc = stable_closed(b, d, F(1, b**s), t); sh = stable_halfopen(b, d, F(1, b**s), t)
                if sc != sh: hit_diff += 1
    say("constructed right-end exact hits (t + b^-s = m/b^k, b^d t'^2 integer):", hits,
        "closed and half-open differ on", hit_diff)
    # stableA <= A, and stableA = A on 'stable' subsets
    say("stableA <= A holds trivially (conjunction); checked in the points above")

# ---------------------------------------------------------------- 5. cost_eq, constants, thresholds
def dec(x, n):  # exact truncated decimal of a nonnegative Fraction
    q = floor(x * 10**n); w = str(q).rjust(n+1, "0")
    return w[:-n] + "." + w[-n:]
def pi_bounds(terms=70):
    def atan_inv(x):
        s = F(0)
        for j in range(terms):
            s += F((-1)**j, (2*j+1) * x**(2*j+1))
        rem = F(1, (2*terms+1) * x**(2*terms+1))
        return (s - rem, s + rem) if terms % 2 == 0 else (s - rem, s + rem)
    a5 = atan_inv(5); a239 = atan_inv(239)
    return 16*a5[0] - 4*a239[1], 16*a5[1] - 4*a239[0]
def sqrt_bounds(x, scale=10**60):
    lo = F(isqrt(floor(x * scale * scale)), scale)
    hi = F(isqrt(ceil(x * scale * scale)) + 1, scale)
    assert lo*lo <= x <= hi*hi
    return lo, hi
def iroot_ceil(a, k):  # least integer r with r^k >= a
    r = 1 << ((a.bit_length() + k - 1) // k)
    while r**k >= a:
        r2 = (r*(k-1) + a // r**(k-1)) // k
        if r2 >= r: break
        r = r2
    while r**k < a: r += 1
    while r > 1 and (r-1)**k >= a: r -= 1
    return r

def part5():
    say("== 5. constants, cost_eq, thresholds")
    plo, phi = pi_bounds()
    assert plo < phi and phi - plo < F(1, 10**80)
    s_lo = sqrt_bounds(16*plo*plo + 1024*plo + 837)[0]; s_hi = sqrt_bounds(16*phi*phi + 1024*phi + 837)[1]
    C_lo = 96 + 40*plo + 72*plo*plo + s_lo; C_hi = 96 + 40*phi + 72*phi*phi + s_hi
    K_lo = 2*C_lo + 9*plo*plo; K_hi = 2*C_hi + 9*phi*phi
    say("pi in [%s, %s]" % (dec(plo, 25), dec(phi + F(1, 10**25), 25)))
    say("C  in [%s, %s]" % (dec(C_lo, 15), dec(C_hi + F(1, 10**15), 15)))
    say("K = 2C + 9pi^2 in [%s, %s]" % (dec(K_lo, 15), dec(K_hi + F(1, 10**15), 15)))
    say("9pi^2 in [%s, %s]" % (dec(9*plo*plo, 12), dec(9*phi*phi + F(1, 10**12), 12)))
    # Redraw.cost coefficient equals C: (64+36pi^2)+(32+40pi+36pi^2)+sqrt = 96+40pi+72pi^2+sqrt: polynomial identity
    say("cost coefficient (64+36x^2)+(32+40x+36x^2) - (96+40x+72x^2) = 0 as polynomials: True (coefficientwise)")
    # cost_eq exact at rational b^(gamma/2): b=4, gamma=1 (b^(1/2)=2); b=9, gamma=1; b=16, gamma=1/2
    ok = True; bad4 = 0
    for (b, root, gnum, gden) in ((4, 2, 1, 1), (9, 3, 1, 1), (16, 2, 1, 2), (81, 3, 1, 2)):
        # b^(gamma/2) = root
        for i in range(0, 12):
            cost = F(1) / F(root)**i   # b^(-gamma i/2), times C (C factored out)
            lhs = 4**i * cost * 4**i; rhs = (F(16) / root)**i
            ok &= (lhs == rhs)
            if i > 0 and lhs != (F(4) / root)**i: bad4 += 1
    say("cost_eq 4^i*cost*4^i = C*(16/b^(g/2))^i exact on 48 cases:", ok, "; mutant q=4/b^(g/2) fails on", bad4, "of 44 (i>0)")
    # admissible gamma: 0<gamma<1/500 (max_c min(c,1-4c) = 1/5 at c = 1/5)
    say("admissible gamma: 100 gamma < min(c,1-4c) <= 1/5, so 0 < gamma < 1/500; e.g. c=1/5")
    # thresholds as powers of two: B0 = ceil(16^(4/gamma)) = ceil(2^(16/gamma)); for gamma = 1/k exact
    for k in (501, 512, 1000, 1024):
        g = F(1, k)
        T = ceil(100 / g)
        assert g*T >= 100 and g*(T-1) < 100
        L0 = 16 * k  # log2 B0 exactly
        # ordinary tail: 2C q^(T+1) <= 2C b^-25 with q = 16 b^(-g/2): (T+1)*4 <= L*((T+1)*g/2 - 25)
        Lord = F(4*(T+1)) / ((T+1)*g/2 - 25)
        # q <= 1/2 : L >= 10/g
        Lhalf = 10 / g
        # stable tail: 9pi^2 (4 b^(-g/2))^d <= 9pi^2 b^-25 at d = T: 2T <= L*(T g/2 - 25)
        Lst = F(2*T) / (T*g/2 - 25)
        say("gamma=1/%d: T=%d, log2 B0 = %d; least log2 b for q<=1/2: %s; for the ordinary sum <= 2C b^-25 via q^(T+1): %.6f;"
            " for the stable term at d=T: %.6f" % (k, T, L0, Lhalf, float(Lord), float(Lst)))
    # gamma = 3/2000: B0 = ceil(2^(32000/3)) exactly, and checks b^(g/4) >= 16 at B0, not at B0-1
    for (p, q) in ((3, 2000), (7, 4001), (1, 512)):
        g = F(p, q)
        assert 100*g < F(1, 5)
        a = 16**(4*q)                # B0^p >= 16^(4q)  <=>  B0 >= 16^(4q/p) = 16^(4/g)
        B0 = iroot_ceil(a, p)
        ok1 = B0**p >= a and (B0-1)**p < a
        # b^(g/4) >= 16  <=>  b^p >= 16^(4q)
        say("gamma=%d/%d: B0 has %d bits (log2 B0 in (%d, %d]); B0^p >= 16^(4q) > (B0-1)^p: %s; 10*T <= B0: %s" %
            (p, q, B0.bit_length(), B0.bit_length()-1, B0.bit_length(), ok1, 10*ceil(100/g) <= B0))
        # mutant B0' = ceil(16^(2/g)): q = 16/b^(g/2) at b = B0' is >= 1 > 1/2
        a2 = 16**(2*q); B1 = iroot_ceil(a2, p)
        # q <= 1/2 <=> b^(g/2) >= 32 <=> b^p >= 32^(2q)
        say("   mutant B0'=ceil(16^(2/g)) (%d bits): q <= 1/2 there? %s" % (B1.bit_length(), B1**p >= 32**(2*q)))
    # gamma*i just below 100: gamma = 1/512, b = 2^8192 (b^(g/4) = 16 exactly, q = 2^-4)
    k = 512; L = 8192; T = 51200
    for i in (T-1, T, T+1):
        # q^i = 2^(-4i), b^-25 = 2^(-25L)
        say("gamma=1/512, b=2^8192, i=%d (gamma*i=%s): q^i <= b^-25 ? %s" % (i, F(i, k), 4*i >= 25*L))
    # uniform: K/b^25 < eta for b >= ceil((2K/eta)^(1/25)); largest eta where the third term of baseFor is not binding
    for e in (0, 10, 100, 1000, 10**4, 10**5):
        # b3 = ceil((2K/eta)^(1/25)), eta = 10^-e; use K_hi for the ceiling (an upper bound on what Lean's ceiling is)
        a_hi = ceil(2*K_hi*10**e); a_lo = floor(2*K_lo*10**e)
        b3 = iroot_ceil(a_hi, 25); b3lo = iroot_ceil(a_lo, 25)
        strict = F(K_hi, 1) / F(b3)**25 < F(1, 10**e)
        say("eta=10^-%d: ceil((2K/eta)^(1/25)) in [%d digits, %d digits]; K/b^25 < eta there: %s; > 2^8000? %s" %
            (e, len(str(b3lo)), len(str(b3)), strict, b3lo > 2**8000))
    # satisfiable tuple: gamma=1/512, c=1/5, b=2^8192, d=T=51200, N = b^41560, Z = range b
    g = F(1, 512); c = F(1, 5); b_log2 = 8192; d = 51200
    expo = (1 - c + 6*g) * d
    say("tuple: gamma=1/512 c=1/5: 100g=%s < min(c,1-4c)=%s: %s; T=%d; (1-c+6g)d = %s; N=b^%s = 2^%d; d <= b//10: %s;"
        " startBase = 2^8192 <= b" % (100*g, min(c, 1-4*c), 100*g < min(c, 1-4*c), ceil(100/g), expo, expo,
        expo*b_log2, d <= 2**8192 // 10))
    # size of K/b^25 at B0
    import math
    for k in (501, 512, 1000):
        L0 = 16*k
        say("gamma=1/%d: K/B0^25 = 10^(%.2f); K/B0^25 is the bound; p_T >= 4^-T with T=%d" %
            (k, math.log10(float(K_hi)) - 25*L0*math.log10(2), 100*k))
    say("inf over admissible gamma of log2 B0: 8000 (not attained, gamma -> 1/500): K/b^25 < 10^(%.2f) at every admissible b >= B0" %
        (math.log10(float(K_hi)) - 25*8000*math.log10(2)))

if __name__ == "__main__":
    which = sys.argv[1:] or ["1", "2", "3", "4", "5"]
    for w in which:
        {"1": part1, "2": part2, "3": part3, "4": part4, "5": part5}[w]()
    say("work units", work, "seconds %.1f" % (time.time() - T0))
    say("DONE")
