# Prop 4.4 main case, more instances with delta >= 0.48 at M = 20000 (closed-form-free direct sums), planted at the edge:
# g2 = a/q0 + nu with q0 <= 4 and nu up to ~3/M^2 (beyond which |S| < 0.48 M), g1 = c/q0 + tau/M.
# Reports the largest needed ratio for (i) the proof's intermediate constants 8192 d^-6, 25768 d^-7 with q <= 64 d^-2,
# and (ii) the bare *structure*: min over q<=64 d^-2 of ||q g2|| M^2 and ||q g1|| M (to see how loose the constants are).
import cmath, math, random
random.seed(3)
TAU = 2 * math.pi
M = 20000
def S2(g2, g1):
    s = 0j
    for m in range(M):
        s += cmath.exp(1j * TAU * ((g2 * m + g1) * m % 1.0))
    return s
nd = lambda x: abs(x - round(x))
worst = 0; worst_raw2 = 0; worst_raw1 = 0; n = 0
for it in range(400):
    q0 = random.choice([1, 2, 3, 4])
    a = random.randrange(q0); c = random.randrange(q0)
    nu = random.uniform(-3, 3) / M ** 2
    tau = random.uniform(-3, 3)
    g2 = a / q0 + nu; g1 = c / q0 + tau / M
    d = abs(S2(g2, g1)) / M
    if d < 0.48:
        continue
    n += 1
    best = min(max(nd(q * g2) / (8192 * d ** -6 / M ** 2), nd(q * g1) / (25768 * d ** -7 / M)) for q in range(1, int(64 / d ** 2) + 1))
    raw = min((max(nd(q * g2) * M ** 2, nd(q * g1) * M), q) for q in range(1, int(64 / d ** 2) + 1))
    worst = max(worst, best)
    worst_raw2 = max(worst_raw2, raw[0])
print('instances with delta>=0.48:', n, ' worst ratio vs intermediate constants:', worst,
      ' worst min_q max(||q g2||M^2, ||q g1||M):', worst_raw2)
