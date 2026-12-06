# Exp 2: Lemma 3.2' (rho_j). sup over ||t|| >= 1/(3b) of psi_B(t) (= sup over theta of |phi|), and of |phi|
# for random / adversarial theta, against rho_j = 1 - 1/(6 m^2).
# Falsifier: any value > rho_j; (1-sup)m^2 < 1/6.
# Also: tightness of the envelope on cells with g_j < 1.
import cmath, math, random
random.seed(777)
TAU = 2 * math.pi
def e(x): return cmath.exp(1j * TAU * x)

def psi(m, B, x):
    # psi_B at t = x/b, b = mB
    b = m * B
    t = x / b
    return (m / b) * abs(math.sin(math.pi * B * t)) / abs(math.sin(math.pi * t))

lines = []
worst = 1.0
for jm in range(1, 13):
    m = 2 ** jm
    for jB in range(3, 21):
        B = 2 ** jB
        b = m * B
        # x = b t in [1/3, b/2]; dense up to 4m, then geometric
        best = (0, None)
        xs = [1/3 + i * (4 * m - 1/3) / 4000 for i in range(4001)]
        x = 4 * m
        while x < b / 2:
            xs.append(x); x *= 1.01
        xs.append(b / 2)
        for x in xs:
            v = psi(m, B, x)
            if v > best[0]: best = (v, x)
        rho = 1 - 1 / (6 * m * m)
        if best[0] > rho:
            lines.append('FAIL m=%d B=%d sup=%.10f rho=%.10f' % (m, B, best[0], rho))
        q = (1 - best[0]) * m * m
        worst = min(worst, q)
        if jB in (3, 4, 10, 20):
            lines.append('m=%5d B=%8d sup psi_B=%.12f at x=b t=%.4f  (1-sup)m^2=%.5f  rho_j=%.12f' % (m, B, best[0], best[1], q, rho))
lines.append('min over all (m,B) of (1-sup)m^2 = %.5f  (needs >= 1/6 = 0.16667; pi^2/54 = %.5f)' % (worst, math.pi**2/54))

# random / adversarial theta: sup |phi(t)| over a grid of ||t||>=1/(3b)
def phi(b, m, th, t):
    B = b // m
    s = math.sin(math.pi * t)
    D = e(-(B - 1) * t / 2) * math.sin(math.pi * B * t) / s
    return D / b * sum(e(th[c] - c * B * t) for c in range(m))
for (b, m) in ((64, 2), (64, 8), (256, 4), (256, 32), (1024, 8), (1024, 128), (8192, 1024), (32768, 4096)):
    B = b // m
    rho = 1 - 1 / (6 * m * m)
    t0 = 1 / (3 * b)
    fams = {'rand': [random.random() for _ in range(m)], 'altsign': [0.5 * (c % 2) for c in range(m)],
            'oneblock': [0.5] + [0.0] * (m - 1),
            'aligned@1/(3b)': [c * B * t0 for c in range(m)],
            'aligned@1/(b-1)': [c * B / (b - 1) for c in range(m)]}
    npts = 3000 if m < 1024 else 400
    for nm, th in fams.items():
        best = (0, None)
        ts = [t0 + i * (4 / b) / npts for i in range(npts)] + [random.uniform(t0, 0.5) for _ in range(npts // 3)] + [1 / (b - 1)]
        for t in ts:
            v = abs(phi(b, m, th, t))
            if v > best[0]: best = (v, t * b)
        flag = 'FAIL' if best[0] > rho else 'ok'
        lines.append('%s b=%6d m=%5d %-16s sup|phi|=%.8f at bt=%.4f rho_j=%.8f' % (flag, b, m, nm, best[0], best[1], rho))
    # remark: aligned theta at t=1/(b-1)
    v = abs(phi(b, m, fams['aligned@1/(b-1)'], 1 / (b - 1)))
    lines.append('   remark check: |phi(1/(b-1))| aligned = %.6f ; 1 - pi^2/(6m^2) = %.6f' % (v, 1 - math.pi**2 / (6 * m * m)))

# tightness of envelope on cells where g_j<1
def g(b, m, a):
    mn = min(a, b - 1 - a)
    return 1.0 if mn == 0 else min(1.0, (m / 2) / mn)
for (b, m) in ((64, 2), (256, 8), (1024, 32), (1024, 128)):
    B = b // m
    best = (0, None)
    for a in range(b):
        ga = g(b, m, a)
        if ga >= 1: continue
        for u in range(200):
            t = (a + u / 200) / b
            v = psi(m, B, t * b) / ga
            if v > best[0]: best = (v, a)
    lines.append('envelope tightness b=%d m=%d: max psi_B/g_j on cells with g_j<1 = %.4f (cell a=%s)' % (b, m, best[0], best[1]))
print('\n'.join(lines))
