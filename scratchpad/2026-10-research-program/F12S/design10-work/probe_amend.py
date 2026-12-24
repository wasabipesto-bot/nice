# design-10 amendment probe (ours, floating point, advisory): (1) parity identity of Fmin; (2) X5b on small
# instances with the true |c| of sin^2 and sin; (3) X4b (the expansion) at small m against direct evaluation;
# (4) the case I / case II totals from the frozen + amended statements only.
from math import sin, pi, sqrt, cos
import cmath, random
def Fmin(t):
    t = abs(t); return (2 - t + sin(pi * t) / pi) / 4 if t <= 2 else 0.0
worst = max(abs(sum(Fmin(t + k) for k in range(-6, 7, 2)) - .5) for t in [i / 997 for i in range(-2000, 2000)])
worst2 = max(abs(sum(Fmin(t + k) for k in range(-5, 7, 2)) - .5) for t in [i / 997 for i in range(-2000, 2000)])
print("parity: max |sum_{k even} F(t+k) - 1/2| = %.2e, odd: %.2e" % (worst, worst2))
def c2(u):   # |∫0^1 sin^2(pi t) e(-ut) dt|
    if abs(u) < 1e-12: return .5
    if abs(abs(u) - 1) < 1e-12: return .25
    return abs(sin(pi * u)) / (2 * pi * abs(u * (1 - u * u)))
def c1(u):   # |∫0^1 sin(pi t) e(-ut) dt|
    if abs(abs(u) - .5) < 1e-12: return 1 / pi * 1.0 if False else abs(2 * cos(pi * u) / (pi * (1 - 4 * u * u))) if abs(1-4*u*u)>1e-12 else 0.5
    return abs(2 * cos(pi * u) / (pi * (1 - 4 * u * u)))
def DT(T, z):
    s = sin(pi * z)
    return 1.0 if abs(s) < 1e-13 else (sin(pi * T * z) / (T * s)) ** 2
random.seed(3)
for c, name in ((c2, "sin2"), (c1, "sin")):
    for (m, T) in ((20, 5), (36, 7), (64, 9)):
        b = m + 1
        s = random.choice([s for s in range(1, m) if __import__("math").gcd(s, m) == 1])
        L = max(sum(c((m / b) * (u - t)) for u in range(-3000, 3001)) for t in [i / 200 for i in range(0, 201)])
        lhs = 0.0
        for h in range(-2 * b, 2 * b + 1):
            g = 1 / sqrt(2) if h % 2 == 0 else 1.0
            lhs += Fmin(h / b) * g * sum(c(i - h / b) * DT(T, (h - i) * s / m) for i in range(h - 3000, h + 3001))
        bound = (1 + 1 / sqrt(2)) / 2 * L * m / T
        print("X5b %s m=%d T=%d s=%d: lhs %.4f <= bound %.4f : %s (plain X5 bound %.4f)" % (name, m, T, s, lhs, bound, lhs <= bound, L * m / T))
# (3) X4b at m = 30: direct V(h) vs the expansion (truncated |i| <= 4000)
def e(t): return cmath.exp(2j * pi * t)
m, x, T, a0 = 30, 7, 4, 10
for eps in (1, -1):
    s = x * x % m; q2 = x * x // m
    A0, l = ((-s, q2 + s) if eps == 1 else (s + 1, -s - q2 - 1))
    def square(a):
        num = x * x * (eps + m * a); return ((m + 1) * (num % (m * m))) // (m * m)
    for f, cfn in ((lambda t: sin(pi * t) ** 2, None), (lambda t: sin(pi * t), None)):
        err = 0
        for h in (0, 1, 5, 30, 31, -7):
            V = sum(max(0, T - abs(a - a0)) / T ** 2 * f(((l + a * s) % m) / m) * e(-h * square(a) / (m + 1))
                    for a in range(a0 - T + 1, a0 + T))
            # numeric c(u) by quadrature of f on [0,1]
            N = 4000
            cu = lambda u: sum(f((k + .5) / N) * e(-u * (k + .5) / N) for k in range(N)) / N
            rhs = sum(cu(i - h / (m + 1)) * sum(max(0, T - abs(k)) / T ** 2 * e((i - h) * (l + (a0 + k) * s) / m) for k in range(-T + 1, T))
                      for i in range(h - 60, h + 61))
            err = max(err, abs(e(h * A0 / (m + 1)) * V - rhs))
        print("X4b eps=%d: max |e(hA0/b)V(h) - expansion(|i-h|<=60)| = %.3e" % (eps, err))
K = (1 + 1 / sqrt(2)) / 2; base = 26.7 ** 2 / 4000
cI = K * 1.17 * base; cII = K * 1.282 * base
print("case I: (3) <= %.5f; total q=1 %.5f, q>=3 %.5f  (< .245 needed)" % (cI, cI + .708 * 3.01 * .025, cI + .708 * .84 * .086))
print("case II: (3) <= %.5f; total %.5f (< .3115 needed)" % (cII, cII + .501 * .227))
print("without the factor: case I %.5f, case II %.5f" % (1.17 * base + .708 * 3.01 * .025, 1.282 * base + .501 * .227))
