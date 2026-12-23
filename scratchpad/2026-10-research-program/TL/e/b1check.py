# Evaluate the explicit sufficient condition of THEOREM.md for b1 = ceil(exp(Lb)).
#   eps_d = sqrt(2) * exp(min(d*psi, b*Lam(2d/b))) * [ th^(-r) (1-th)^(-m) b^(-m/2) + th^(-r) (1-th)^(-2m) sqrt(19 b^(-s)) ]
#   d = r + m, s = floor((d - 5m)/12) >= 1, k = m - 1, psi = 1 + x - x ln x, x = (2m+1)/(2d).
# Condition: sum_{d>=17} eps_d <= 1/4 (and the fixed-depth margins, trivially true at this size).
# Part A: d = 17..D1 by direct evaluation (best m, theta from grids); part B: d > D1 analytic geometric tail.
import math, sys

def Lam_times_b(d, Lb):
    # b * Lam(2d/b), Lam(z) = z + (1-z) ln(1-z) = sum_{n>=2} z^n/(n(n-1)); here z = 2d/b is tiny (b ~ e^50)
    z = 2 * d * math.exp(-Lb)
    s, t, n = 0.0, z * z, 2
    while t > 1e-30 * max(s, 1e-300) and n < 60:
        s += t / (n * (n - 1)); t *= z; n += 1
    return s * math.exp(Lb)

THS = [1 - 10 ** (-x / 40) for x in range(1, 160)]

def log_eps(d, m, th, Lb, pref):
    s = (d - 5 * m) // 12; r = d - m
    t1 = -r * math.log(th) - m * math.log(1 - th) - m * Lb / 2
    t2 = -r * math.log(th) - 2 * m * math.log(1 - th) + 0.5 * (math.log(19) - s * Lb)
    hi = max(t1, t2)
    return 0.5 * math.log(2) + pref + hi + math.log(math.exp(t1 - hi) + math.exp(t2 - hi))

def part_a(Lb, D1):
    tot = 0.0; worst = (-1e9, None)
    for d in range(17, D1 + 1):
        best = None
        for m in range(max(1, int(0.03 * d)), min((d - 12) // 5, int(0.09 * d) + 2) + 1):
            x = (2 * m + 1) / (2 * d)
            psi = 1 + x - x * math.log(x)
            pref = min(d * psi, Lam_times_b(d, Lb))
            for th in THS[::4]:
                v = log_eps(d, m, th, Lb, pref)
                if best is None or v < best[0]: best = (v, m, th)
        tot += math.exp(best[0])
        if best[0] > worst[0]: worst = (best[0], d, best[1], best[2])
    return tot, worst

def part_b(Lb, D1, mu, th):
    xb = mu + 3 / (2 * D1)
    psib = 1 + xb - xb * math.log(xb)
    k1 = -(psib + math.log(1 / th) - mu * (Lb / 2 - math.log(1 / (1 - th))))
    A1 = 0.5 * math.log(2)
    k2 = -(psib + math.log(1 / th) + 2 * mu * math.log(1 / (1 - th)) - (1 - 5 * mu) * Lb / 24)
    A2 = 0.5 * math.log(2) + 0.5 * math.log(19) + 2 * math.log(1 / (1 - th)) + (2 / 3) * Lb
    if k1 <= 0 or k2 <= 0: return float('inf'), k1, k2
    tail = sum(math.exp(A - k * (D1 + 1)) / (1 - math.exp(-k)) for A, k in ((A1, k1), (A2, k2)))
    return tail, k1, k2

if __name__ == "__main__":
    Lb = float(sys.argv[1]); D1 = int(sys.argv[2])
    best = min((part_b(Lb, D1, mu / 1000, 1 - 10 ** (-x / 40))[0], mu / 1000, 1 - 10 ** (-x / 40))
               for mu in range(20, 120) for x in range(1, 160))
    print("Lb", Lb, "part B tail", best)
    a, w = part_a(Lb, D1)
    print("part A sum", a, "worst log eps (value, d, m, theta)", w)
    print("total", a + best[0], "OK" if a + best[0] <= 0.25 else "FAIL")
