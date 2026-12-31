# Referee A, pull request 306: the three conclusions of `spectral` on small cases.
# f = phi - (equal-weight parent mean) on the mesh q = (2D+1) b^m, P = b^(m-1); coeff(k) = tent(k1) tent(k2) *
# q^-2 * sum_j f(j/q) e(-k.j/q). Node values are exact rationals; coeff(0,0) is computed exactly; the other
# coefficients use e(t/q) evaluated with the decimal module at 60 significant digits (series for cos, sin;
# pi by the Machin-free recipe of the decimal documentation). Error of each sum: each e value has relative error
# < 1e-58, each sum has at most 2500 terms of modulus <= 2, so every coefficient and every sum of squares below is
# correct to better than 1e-50; all comparisons printed have margins far above that.
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as Q
from itertools import product
from math import floor

getcontext().prec = 60
LIMIT_NODES = 2500

def pi_dec():
    getcontext().prec += 4
    three = Dm(3); lasts, t, s, n, na, d, da = 0, three, 3, 1, 0, 0, 24
    while s != lasts:
        lasts = s; n, na = n + na, na + 8; d, da = d + da, da + 32; t = (t * n) / d; s += t
    getcontext().prec -= 4
    return +s

PI = pi_dec()

def cos_sin(x):
    getcontext().prec += 4
    # cos
    i, lasts, s, fact, num, sign = 0, 0, Dm(1), 1, Dm(1), 1
    while s != lasts:
        lasts = s; i += 2; fact *= i * (i - 1); num *= x * x; sign *= -1; s += num / fact * sign
    c = s
    i, lasts, s, fact, num, sign = 1, 0, x, 1, x, 1
    while s != lasts:
        lasts = s; i += 2; fact *= i * (i - 1); num *= x * x; sign *= -1; s += num / fact * sign
    getcontext().prec -= 4
    return +c, +s

def icbrt(n):
    r = int(round(n ** (1 / 3)))
    while r ** 3 > n: r -= 1
    while (r + 1) ** 3 <= n: r += 1
    return r

units = [(Q(1), Q(0)), (Q(0), Q(1)), (Q(-1), Q(0)), (Q(0), Q(-1)), (Q(3, 5), Q(-4, 5)),
         (Q(1, 5), Q(2, 5)), (Q(-1, 3), Q(1, 7)), (Q(0), Q(0))]

def table(kind, B, b):
    t = {}
    for x, y in product(range(B), repeat=2):
        if kind == "const": v = units[4]
        elif kind == "mixed": v = units[(3 * x + 5 * y + x * y + (x // b) * 2) % 8]
        elif kind == "balanced": v = units[(x % 2) * 2 + (y % 2)]
        elif kind == "halves": v = units[0] if (x % b) < b / 2 else units[2]
        elif kind == "corner": v = units[0] if (x % b, y % b) == (0, 0) else units[7]
        t[x, y] = v
    return t

results = []
worst_low = Dm(0); worst_rel = Dm(0); worst_tot = Dm(0)
for (b, m, D) in [(2, 1, 1), (2, 1, 2), (2, 2, 1), (2, 2, 2), (2, 3, 1), (3, 1, 1), (3, 1, 2), (3, 2, 1),
                  (4, 1, 1), (4, 2, 1), (2, 4, 1), (5, 1, 1), (8, 1, 1)]:
    P = b ** (m - 1); B = b ** m; q = (2 * D + 1) * B
    if q * q > LIMIT_NODES: continue
    r = 2 * D + 1
    ev = [cos_sin(2 * PI * t / q) for t in range(q)]
    for kind in ("const", "mixed", "balanced", "halves", "corner"):
        if kind in ("balanced", "halves") and b % 2: continue
        t = table(kind, B, b)
        av = {}
        for u in product(range(P), repeat=2):
            s0 = sum(t[b * u[0] + a0, b * u[1] + a1][0] for a0 in range(b) for a1 in range(b))
            s1 = sum(t[b * u[0] + a0, b * u[1] + a1][1] for a0 in range(b) for a1 in range(b))
            av[u] = (s0 / (b * b), s1 / (b * b))
        f = {}
        for x, y in product(range(q), repeat=2):
            u = (x // (b * r), y // (b * r)); v = t[x // r, y // r]
            f[x, y] = (v[0] - av[u][0], v[1] - av[u][1])
        # exact: mean, input
        m0 = (sum(z[0] for z in f.values()) / (q * q), sum(z[1] for z in f.values()) / (q * q))
        assert m0 == (0, 0)                                  # coeff(0,0) = tent(0)^2 * mean = 0 exactly
        inp = sum(z[0] ** 2 + z[1] ** 2 for z in f.values()) / (q * q)
        assert inp <= 1
        fd = {key: (Dm(z[0].numerator) / Dm(z[0].denominator), Dm(z[1].numerator) / Dm(z[1].denominator))
              for key, z in f.items()}
        R = icbrt(B)                                        # radius b m = floor(b^(m/3))
        tot = Dm(0); low = Dm(0)
        for k1, k2 in product(range(-D, D + 1), repeat=2):
            if (k1, k2) == (0, 0): continue
            re = Dm(0); im = Dm(0)
            for (x, y), z in fd.items():
                c, s = ev[(k1 * x + k2 * y) % q]            # e(-k.j/q) = c - i s
                re += z[0] * c + z[1] * s; im += z[1] * c - z[0] * s
            mult = Dm((D - abs(k1)) * (D - abs(k2))) / Dm(D * D)
            a2 = (re * re + im * im) * mult * mult / Dm(q) ** 4
            tot += a2
            if max(abs(k1), abs(k2)) <= R: low += a2
        bound_low = 16 * PI * PI * ((Dm(2) - Dm(4 * m) / Dm(3)) * Dm(b).ln()).exp()
        le_bound = (4 * PI * Dm(R) / Dm(P)) ** 2 * (Dm(inp.numerator) / Dm(inp.denominator))
        assert tot <= Dm(inp.numerator) / Dm(inp.denominator) + Dm(10) ** -45
        assert low <= bound_low and low <= le_bound + Dm(10) ** -45
        rl = low / bound_low; worst_low = max(worst_low, rl)
        if le_bound > 0: worst_rel = max(worst_rel, low / le_bound)
        if inp > 0: worst_tot = max(worst_tot, tot / (Dm(inp.numerator) / Dm(inp.denominator)))
        results.append(f"b={b} m={m} D={D} q={q} {kind:8s} input={str(inp):>8s} total={float(tot):.6f} "
                       f"low(R={R})={float(low):.3e} 16pi^2 b^(2-4m/3)={float(bound_low):.3e} ratio={float(rl):.3e}")

lines = results + [
    f"cases: {len(results)}; coeff(0,0) = 0 exactly in every case; total <= input <= 1 in every case; "
    f"low <= (4 pi R/P)^2 input and <= 16 pi^2 b^(2-4m/3) in every case",
    f"largest total/input = {float(worst_tot):.6f}; largest low/(16 pi^2 b^(2-4m/3)) = {float(worst_low):.4e}; "
    f"largest low/((4 pi R/P)^2 input) = {float(worst_rel):.4e}"]
for l in lines: print(l)
with open("spectral_checks.out", "w") as fh:
    fh.write("\n".join(lines) + "\n")
