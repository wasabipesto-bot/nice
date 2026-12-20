"""PR 120 referee B: exact and numerical checks of the elementary steps (own code)."""
from fractions import Fraction as F
from itertools import product
from math import factorial, prod, log, log2, exp, pi, sqrt, cos, sin, comb, lgamma, ceil, floor
import random

LN2_HI = F(69315, 100000)  # ln 2 < .69315
LN2_LO = F(69314, 100000)  # ln 2 > .69314


def pow2_ge(x, y):
    """2^x >= y for rational x >= 0, rational y > 0, exactly."""
    x = F(x); y = F(y)
    return F(2) ** x.numerator >= y ** x.denominator if x.denominator < 2000 else 2.0 ** float(x) >= float(y)


def tests1(B, delta, gamma, U):
    """Conditions (1) at b = 2^B, rigorous (ln b <= .69315 B)."""
    out = {}
    out['B>=192'] = B >= 192
    out['U<=b^.4'] = U.bit_length() - 1 < F(2, 5) * B if isinstance(U, int) else None
    out['mass'] = pow2_ge((gamma - delta) * B, 2 * (2 + LN2_HI * B))
    out['contraction'] = pow2_ge((F(1, 5) - 3 * delta) * B, 2 ** 20 * B * B)
    return out


def section(t):
    print('\n== ' + t)


section('A. thresholds of the table (m=45, gamma=.047, U=2^50, A+k+6 <= .013*2^50)')
m = 45; c0 = F(9, m); kappa = 20 + 5 * c0; gamma = F(47, 1000)
omega = 1 - kappa * gamma
print('kappa', kappa, '1/kappa', float(1 / kappa), 'omega', omega)
U = 2 ** 50
assert 2 ** (m + 5) * (F(m, 45)) ** 2 == 2 ** 50
for delta, B0 in ((F(1, 1000), 192), (F(1, 100), 256), (F(4, 100), 2048)):
    r = tests1(B0, delta, gamma, U)
    first = None
    for B in range(192, 4000):
        rr = tests1(B, delta, gamma, U)
        if all(rr.values()):
            first = B; break
    # first B where (1) holds AND for all larger (check up to 20000 sampled)
    ok_after = all(all(tests1(B, delta, gamma, U).values()) for B in range(first, first + 3000))
    print(f'delta={float(delta)}: at B0={B0}:', r, f'| first B with (1): {first}, holds on [{first},{first+3000}): {ok_after}')
    print(f'   at B0: b^delta = 2^{float(delta*B0):.3f} = {2**float(delta*B0):.3f};'
          f' interior tests need |V| >= J*b^(1-delta) = {2**-float(delta*B0):.3f} J b;'
          f' edge partition: at most {floor(2**float(delta*B0))} interval(s)')
    # hidden conditions with U=2^50, D=ceil(16UB), d=4D
    D = -(-16 * U * B0 // 1); d = 4 * D
    b_log2 = B0
    # M >= b^((b-11)/5)/4 >= b^(Y0 U): need (b-11)/5 - log_b 4 >= Y0*U
    Y0 = 6 + F(3, 2) * c0; X = 4 + c0
    print('   M >= b^(Y0 U):', F(2 ** B0 - 11, 5) - F(2, B0) >= Y0 * U,
          '| w_i - 2D > b/3:', F(2 * 2 ** B0 - 7, 5) - 2 * D > F(2 ** B0, 3),
          '| d+k <= 69UB:', d + 1 <= 69 * U * B0,
          '| (69UB)^2 <= b^(1-delta)/2^20*69^2... check (69UB)^2 * 200 <= b^(1-delta):',
          pow2_ge((1 - delta) * B0, 200 * (69 * U * B0) ** 2),
          '| absorption .005c0*U*B >= 20B+20:', F(5, 1000) * c0 * U * B0 >= 20 * B0 + 20)

section('A2. smallest B where some eligible test is nontrivial (b^delta >= 2: a two-interval edge partition, a half interval)')
for delta in (F(1, 1000), F(1, 100), F(4, 100)):
    print(f'delta={float(delta)}: b^delta >= 2 from B = {ceil(1/delta)}; b^delta >= 4 (half-count eligibility 2b^-delta <= 1/2) from B = {ceil(2/delta)}')

section('A3. smallest B at which the half-count route works, m=45, gamma=.047 (delta free, delta*B >= log2(4b/(b-1)))')
for B in range(150, 400):
    delta = F(2, B) + F(1, 10 ** 6)  # just above 2/B
    if gamma <= delta: continue
    r = tests1(B, delta, gamma, U)
    if all(r.values()) and (gamma - delta) * B >= 2 and (F(1, 5) - 3 * delta) * B >= 4:
        print('first B:', B, 'with delta ~', float(delta)); break

section('B. exponent bookkeeping of §2, exact, c0 in {0, 1/5} (all linear in c0)')
cost = F(45 ** 2, 5 * 32 * 192)  # m * log_T(m^(2^m)) bound, times ... see text
for c in (F(0), F(1, 5)):
    X = 4 + c; Y0 = 6 + F(3, 2) * c; R0 = 4 + F(975, 1000) * c
    s = F(5, 1000) * c; tau_seed = F(95, 100) * c; tau = F(475, 1000) * c
    checks = {
        # divisor exponents: (8+2.05c0)/m + cost/m <= .95c0 ; c0 = 9/m  ->  multiply by m/9 ... in units of c0/9
        'seed divisor': (8 + F(205, 100) * c) + cost <= 9 * F(95, 100),
        'lift divisor': R0 + cost <= 9 * F(475, 1000),
        'L^2 <= T^(8+2.05c0)': 2 * X + s <= 8 + F(205, 100) * c,
        'initial r<=R (need R0 - .95c0 - 4 >= s)': R0 - tau_seed - 4 >= s,
        'lift 27R/H<1/2 (X-R0 >= s)': X - R0 >= s,
        'lift 32L^2T^(4+.475c0)<=R': R0 - 4 - tau >= s,
        'cube row R0+s <= X (u=6rc^3)': R0 + s <= X,
        'square width 6+.9625c0 + s <= Y0': 4 + R0 / 2 + tau + s <= Y0,
        'square width 6+1.45c0 + s <= Y0': 2 + R0 + tau + s <= Y0,
        'square denominator 4+.9625c0 + s <= X': 2 + R0 / 2 + tau + s <= X,
        'slopes <= kappa': max(3 * X + Y0, 2 * X + 2 * Y0, 5 * X) == 20 + 5 * c,
    }
    print('c0 =', c, {k: v for k, v in checks.items()})
    print('   margins: lift divisor', float(9 * F(475, 1000) - R0 - cost), ' square width', float(Y0 - (2 + R0 + tau)))
# note: at c0 = 0 the margins s are 0: inequalities with "+ s" hold with equality there; for c0 in (0,1/5] linear.
print('the general-m divisor cost: log_T(m^(2^m)) <= 2^m log2(m) / (U B) with U >= 2^(m+5)(m/45)^2:')
for mm in (45, 46, 60, 100, 200):
    UU = 2 ** (mm + 5) * F(mm, 45) ** 2
    val = 2 ** mm * log2(mm) / (float(UU) * 192)
    print(f'   m={mm}: {val:.3e}  vs  claimed 45^2/(30720 m) = {45**2/(30720*mm):.3e}  ; c0={9/mm:.4f}')

section('C. divisor bound tau(n) <= m^(2^m) n^(1/m): spot check of the per-prime inequality a+1 <= m p^(a/m), p < 2^m')
bad = 0
for mm in (45, 50):
    for p in (2, 3, 5, 7, 2 ** 13 - 1):
        for a in range(0, 400):
            if not (a + 1 <= mm * p ** (a / mm) * (1 + 1e-12)): bad += 1
print('violations:', bad)

section('D. completion sums: direct vs falling-factorial formula (own code), the 168 cases and more')


def completion_direct(sizes, chosen_parts, n_free):
    b = sum(sizes); P = len(sizes)
    p = [F(u, b) for u in sizes]
    r = [chosen_parts.count(i) for i in range(P)]
    need = [sizes[i] - r[i] for i in range(P)]
    if any(x < 0 for x in need) or sum(need) != n_free:
        return F(0)
    # multinomial on the remaining positions
    mult = factorial(n_free)
    for x in need: mult //= factorial(x)
    return mult * prod(p[i] ** need[i] for i in range(P))


def completion_brute(sizes, chosen_parts, n_free):
    b = sum(sizes); P = len(sizes); p = [F(u, b) for u in sizes]
    r = [chosen_parts.count(i) for i in range(P)]
    tot = F(0)
    for x in product(range(P), repeat=n_free):
        if all(x.count(i) + r[i] == sizes[i] for i in range(P)):
            tot += prod(p[i] for i in x)
    return tot


def formula(sizes, chosen_parts):
    b = sum(sizes); P = len(sizes); v = len(chosen_parts)
    r = [chosen_parts.count(i) for i in range(P)]
    Pstar = F(factorial(b), b ** b) * prod(F(u ** u, factorial(u)) for u in sizes)
    fall = lambda a, t: prod(range(a - t + 1, a + 1)) if t > 0 else 1
    return Pstar * F(b ** v, fall(b, v)) * prod(F(fall(u, t), u ** t) for u, t in zip(sizes, r))


cases = 0; fails = 0
for sizes in ((3, 4), (2, 3, 3), (3, 3, 3)):
    P = len(sizes)
    for d_, j_ in ((1, 1), (1, 2), (2, 1), (2, 0)):
        v = d_ + j_
        for ch in product(range(P), repeat=v):
            b = sum(sizes)
            lhs = completion_brute(sizes, list(ch), b - v)
            if lhs != formula(sizes, list(ch)): fails += 1
            cases += 1
print('the 168-case family: cases', cases, 'failures', fails)
# wider: larger b, more parts, multinomial direct
cases = 0; fails = 0; worst = []
for sizes in ((5, 7), (4, 4, 4), (2, 5, 6, 3), (10, 10), (6, 7, 8), (1, 1, 2, 3)):
    P = len(sizes); b = sum(sizes)
    for v in range(0, min(6, min(sizes) * 2) + 1):
        for ch in product(range(P), repeat=v):
            r = [ch.count(i) for i in range(P)]
            if any(r[i] > sizes[i] for i in range(P)):
                # infeasible: formula has a zero falling factorial
                if formula(sizes, list(ch)) != 0: fails += 1
                cases += 1; continue
            lhs = completion_direct(sizes, list(ch), b - v)
            if lhs != formula(sizes, list(ch)): fails += 1
            cases += 1
print('wider family (multinomial direct): cases', cases, 'failures', fails)

section('E. the eta bound: |formula/P_* - 1| <= 2 v^2 / min m  (with v <= min m / 2), exhaustive small')
worst = 0.0; viol = 0; n = 0
for sizes in ((8, 8), (6, 10), (5, 6, 7), (12, 12, 12), (20, 30), (4, 4, 4, 4)):
    P = len(sizes); b = sum(sizes); mn = min(sizes)
    Pstar = F(factorial(b), b ** b) * prod(F(u ** u, factorial(u)) for u in sizes)
    for v in range(0, mn // 2 + 1):
        for r in product(range(v + 1), repeat=P):
            if sum(r) != v: continue
            fall = lambda a, t: prod(range(a - t + 1, a + 1)) if t > 0 else 1
            ratio = F(b ** v, fall(b, v)) * prod(F(fall(u, t), u ** t) for u, t in zip(sizes, r))
            dev = abs(ratio - 1)
            eta = F(2 * v * v, mn)
            n += 1
            if dev > eta: viol += 1
            if v > 0: worst = max(worst, float(dev / eta))
print('cases', n, 'violations', viol, 'max dev/eta', round(worst, 4))
print('the without-replacement factor for j = b^.39 prescribed labels all in one part of size b/2 (iid model):')
for B in (64, 128, 256, 512):
    j = 2 ** (0.39 * B); mm_ = 2 ** (B - 1); bb = 2 ** B
    # log factor = sum_{t<j} log(1-t/m) - sum log(1-t/b) ~ -j^2/(2m) + j^2/(2b)
    print(f'   B={B}: j^2/(2m) - j^2/(2b) = {j*j/(2*mm_) - j*j/(2*bb):.3e}')

section('F. envelope g(a) dominates every union-of-intervals mean; G <= 2(2+ln b) b^delta')
random.seed(1)
viol = 0; tests = 0
for _ in range(20000):
    b = random.randint(16, 400)
    delta = random.choice([0.1, 0.2, 0.3, 0.5])
    bd = b ** delta
    # random V: J intervals with J b/|V| <= b^delta
    J = random.randint(1, max(1, int(bd)))
    cuts = sorted(random.sample(range(b + 1), 2 * J)) if 2 * J <= b + 1 else None
    if cuts is None: continue
    ivs = [(cuts[2 * i], cuts[2 * i + 1]) for i in range(J) if cuts[2 * i + 1] > cuts[2 * i]]
    V = [a for lo, hi in ivs for a in range(lo, hi)]
    if not V or len(ivs) * b / len(V) > bd: continue
    t = random.random() if random.random() < .7 else random.randint(0, b - 1) / b + random.random() * 1e-3 / b
    mean = abs(sum(complex(cos(2 * pi * a * t), -sin(2 * pi * a * t)) for a in V)) / len(V)
    a = int(floor(b * (t % 1.0)))
    s = min(a, b - 1 - a)
    g = min(1.0, bd / max(1, s))
    tests += 1
    if mean > g * (1 + 1e-9): viol += 1
print('random tests', tests, 'violations', viol)
for b in (16, 30, 100, 1000, 10 ** 5):
    for delta in (0.001, 0.01, 0.05):
        bd = b ** delta
        G = sum(min(1.0, bd / max(1, min(a, b - 1 - a))) for a in range(b))
        assert G <= 2 * (2 + log(b)) * bd
print('G bound held on the sample bases')

section('G. §3 contraction pieces: pair count >= N^2/8 (N>=16), 1-cos(2 pi x) >= 8x^2 on |x|<=1/2')
bad = 0
for N in range(16, 3001):
    cnt = sum(2 * (N - g) for g in range(1, N) if 4 * g >= N and 2 * g <= N)
    if 8 * cnt < N * N: bad += 1
print('N in [16,3000] failures:', bad)
print('1-cos >= 8x^2 min slack on grid:', min(1 - cos(2 * pi * x) - 8 * x * x for x in [i / 100000 for i in range(0, 50001)]))
# exact geometric mean bound when N||t||>=1:
print('N||t||>=1 => |interval mean| <= 1/2 sampled max:', max(abs(sin(pi * N * t) / (N * sin(pi * t))) for N in range(16, 200) for t in [k / (N * 7.0) for k in range(7, 7 * N // 2)]))

section('H. §5 local law constants')
# Taylor: |z(t) - exp(-v t^2/2)| <= v|t|^3 on |t|<=pi, z = p e^{it(1-p)} + (1-p) e^{-itp}
worst = 0.0; worst2 = 0.0
for p in [i / 200 for i in range(1, 200)]:
    v = p * (1 - p)
    for k in range(1, 2001):
        t = pi * k / 2000
        z = complex(p * cos(t * (1 - p)) + (1 - p) * cos(t * p), p * sin(t * (1 - p)) - (1 - p) * sin(t * p))
        e = exp(-v * t * t / 2)
        worst = max(worst, abs(z - e) / (v * t ** 3))
        worst2 = max(worst2, max(abs(z), e) / exp(-2 * v * t * t / pi ** 2))
print('max |z - gauss| / (v|t|^3):', round(worst, 4), '(must be <= 1);  max max(|z|,gauss)/exp(-2vt^2/pi^2):', round(worst2, 6))
print('pi^3/2 + 1/pi^2 =', pi ** 3 / 2 + 1 / pi ** 2, '<= 17')
# binomial local law: max_t |P(Bin(n,p)=t) - phi| * s^2
wb = 0.0
for n_ in (2, 3, 5, 10, 20, 50, 100, 300, 1000):
    for p in (0.01, 0.05, 0.1, 0.25, 0.4, 0.5):
        s2 = n_ * p * (1 - p)
        mx = 0.0
        for t in range(n_ + 1):
            lp = lgamma(n_ + 1) - lgamma(t + 1) - lgamma(n_ - t + 1) + (t * log(p) if t else 0) + ((n_ - t) * log(1 - p) if n_ - t else 0)
            ph = exp(-(t - n_ * p) ** 2 / (2 * s2)) / sqrt(2 * pi * s2)
            mx = max(mx, abs(exp(lp) - ph))
        wb = max(wb, mx * s2)
print('max over the grid of sup_t |Bin - Gauss| * s^2 =', round(wb, 4), '(proof uses 17)')
# half-interval main term: sqrt(b) * Gauss at distance <= 1 with b/5 <= sigma^2 <= b/4
for b in (101, 1001, 10 ** 6 + 1):
    for h in (b // 2, (b + 1) // 2):
        p = h / b; s2 = b * p * (1 - p); mean = b * p; tgt = b // 2
        val = sqrt(b) * exp(-(tgt - mean) ** 2 / (2 * s2)) / sqrt(2 * pi * s2)
        print(f'   b={b} h={h}: sqrt(b)*gauss = {val:.5f} >= .797(1-5/(2b)) = {.797*(1-5/(2*b)):.5f}: {val >= .797*(1-5/(2*b))}')
# error term at B=256, exact
B = 256; Uu = 2 ** 50; D = 16 * Uu * B; d = 4 * D
err_scaled_upper = F(5 * (40 + 4 * d), 1) / F(2 ** 128) + F(1, 2 ** (5 * 128))
print('scaled local error at B=256 (5(40+4d)/sqrt b + b^-5/2) =', float(err_scaled_upper), '; contributor wrote (200+1360 U B)/sqrt b =', float(F(200 + 1360 * Uu * B, 2 ** 128)))
print('2 b^-.010 <= (b-1)/(2b) at B=256:', 2 * 2 ** (-2.56) <= 0.5 - 2 ** -257, ' (2^-2.56*2 =', 2 * 2 ** -2.56, ')')

section('I. k = floor(b^.39): smallest B (log2 scale, floats, trend only) where some m, gamma, delta meet (1), A=3')
found = None
for B in range(200, 5000, 10):
    lnb = B * log(2)
    best = None
    for mm in (45, 60, 80, 120):
        cc = 9 / mm; kap = 20 + 5 * cc
        for delta in (0.001, 0.003, 0.01):
            for gam in [delta + i * (1 / kap - delta) / 40 for i in range(1, 40)]:
                om = 1 - kap * gam
                k = 2 ** (0.39 * B)
                Ul2 = max((mm + 5) + 2 * log2(mm / 45), log2(3 + k + 6) - log2(om))
                if Ul2 > 0.4 * B: continue
                if 2 * (2 + lnb) > 2 ** ((gam - delta) * B): continue
                if (0.2 - 3 * delta) * B < 20 + 2 * log2(B): continue
                d_l2 = Ul2 + log2(B) + 6  # d ~ 64 U B
                eta_l2 = 1 + 2 * max(d_l2, 0.39 * B) + 1 - (1 - delta) * B  # 2(d+k)^2 / b^(1-delta), crude
                if best is None or eta_l2 < best[0]: best = (eta_l2, mm, delta, gam)
    if best:
        found = (B, best); break
print('first B (step 10) with (1) satisfiable at k=b^.39:', found[0], ' log2(eta) there ~', round(found[1][0], 1), ' (m, delta, gamma) =', found[1][1:])
