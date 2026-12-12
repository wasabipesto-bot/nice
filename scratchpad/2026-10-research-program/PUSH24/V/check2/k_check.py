# Lemma 6.1 (c): sum_x g(x)^2 = rho0/2, sum_x x^2 g(x)^2 = 1/(8 rho0), g(x) = int c(t) e(xt) dt,
# c(t) = cos(pi t/rho0) on |t| <= rho0/2.  g by direct quadrature (Simpson) AND by the closed form.
import math
def g_quad(x, r, n=4000):
    h = r / n; s = 0.0
    for i in range(n + 1):
        t = -r / 2 + i * h
        w = 1 if i in (0, n) else (4 if i % 2 else 2)
        s += w * math.cos(math.pi * t / r) * math.cos(2 * math.pi * x * t)
    return s * h / 3
def g_closed(x, r):
    d = 1 - 4 * r * r * x * x
    if abs(d) < 1e-12:
        return r / 2   # limit value at x = 1/(2r)
    return (2 * r / math.pi) * math.cos(math.pi * r * x) / d
for r in (0.05, 0.2, 0.45):
    mx = max(abs(g_quad(x, r) - g_closed(x, r)) for x in (0, 1, 2, 5, 17))
    X = 200000
    s0 = sum(g_closed(x, r) ** 2 for x in range(-X, X + 1))
    s2 = sum(x * x * g_closed(x, r) ** 2 for x in range(-X, X + 1))
    print("rho0=%.2f |quad-closed|max=%.1e  sum g^2=%.8f (rho0/2=%.8f)  sum x^2 g^2=%.5f (1/(8rho0)=%.5f; tail ~1/X)" %
          (r, mx, s0, r / 2, s2, 1 / (8 * r)))
