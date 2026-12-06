# Exp 1: envelope Lemma 3.1' (|phi(t)| <= g_j(a), |mu phi1(t)| <= g_j(a), G_j <= m(ln b + 2)),
# plus the Identity (block formula == direct DFT, |phi| <= psi_B) and Lemma 3.3' (Lipschitz).
# Falsifier: any grid point with |phi| > g_j(a)(1+1e-12), any G_j > m(ln b+2), identity mismatch.
import cmath, math, random, sys
random.seed(12345)
TAU = 2 * math.pi
def e(x): return cmath.exp(1j * TAU * x)

def DB(B, t):
    # sum_{u<B} e(-u t), computed in closed form with care near integers
    s = math.sin(math.pi * t)
    if abs(s) < 1e-300:
        return complex(B)
    # D_B(t) = e(-(B-1)t/2) sin(pi B t)/sin(pi t)
    return e(-(B - 1) * t / 2) * math.sin(math.pi * B * t) / s

def phi_block(b, m, theta, t):
    B = b // m
    d = DB(B, t)
    return d / b * sum(e(theta[c] - c * B * t) for c in range(m))

def phi_direct(b, m, theta, t):
    B = b // m
    return sum(e(theta[dd // B]) * e(-dd * t) for dd in range(b)) / b

def g(b, m, a):
    mn = min(a, b - 1 - a)
    if mn == 0: return 1.0
    return min(1.0, (m / 2) / mn)

def psiB(b, m, t):
    B = b // m
    s = abs(math.sin(math.pi * t))
    if s < 1e-300: return 1.0
    return (m / b) * abs(math.sin(math.pi * B * t)) / s

out = []
worst_ratio = 0.0; worst_at = None
idmax = 0.0; lipworst = 0.0
for b in (64, 256, 1024):
    m = 2
    while m <= b // 8:
        B = b // m
        # G_j exact
        Gj = sum(g(b, m, a) for a in range(b))
        Gbound = m * (math.log(b) + 2)
        assert 1 <= Gj <= Gbound, (b, m, Gj, Gbound)
        # f families
        fams = {}
        for r in range(3):
            fams['rand%d' % r] = [random.random() for _ in range(m)]
        fams['altsign'] = [0.5 * (c % 2) for c in range(m)]
        fams['oneblock'] = [0.5 if c == 0 else 0.0 for c in range(m)]
        fams['const'] = [0.3] * m
        sub = 32 if b <= 256 else 12   # grid points per cell [a/b,(a+1)/b)
        # psi_B (sup over theta, attained by alignment) on a finer grid
        fine = 64 if b <= 256 else 24
        for a in range(b):
            ga = g(b, m, a)
            for u in range(fine + 1):
                t = (a + min(u / fine, 1 - 1e-9)) / b
                p = psiB(b, m, t)
                p1 = abs(cmath.exp(0) * DB(b, t)) / b  # |phi_1|
                for val, nm in ((p, 'psiB'), (p1, 'phi1')):
                    rt = val / ga
                    if rt > worst_ratio:
                        worst_ratio = rt; worst_at = (b, m, a, t, nm)
        for nm, th in fams.items():
            mu = sum(e(x) for x in th) / m
            for a in range(b):
                ga = g(b, m, a)
                for u in range(sub):
                    t = (a + u / sub + 0.5 / sub * random.random()) / b
                    ph = phi_block(b, m, th, t)
                    val = abs(ph)
                    ps = psiB(b, m, t)
                    if val > ps * (1 + 1e-9) + 1e-15:
                        out.append('FAIL |phi|>psiB %s' % ((b, m, nm, t, val, ps),))
                    if val / ga > worst_ratio:
                        worst_ratio = val / ga; worst_at = (b, m, a, t, nm)
                    # mu*phi1
                    mp = abs(mu * DB(b, t) / b)
                    if mp / ga > worst_ratio:
                        worst_ratio = mp / ga; worst_at = (b, m, a, t, nm + '-muphi1')
            # identity + Lipschitz on random t (direct DFT)
            for _ in range(20 if b < 1024 else 6):
                t = random.random()
                d1 = phi_block(b, m, th, t); d2 = phi_direct(b, m, th, t)
                idmax = max(idmax, abs(d1 - d2))
                tt = (random.random() - 0.5) * (4.0 / b) * random.random()
                lhs = abs(phi_direct(b, m, th, tt) - mu)
                lipworst = max(lipworst, lhs / (math.pi * b * abs(tt)) if tt else 0)
                lhs2 = abs(mu * DB(b, tt) / b - mu)
                lipworst = max(lipworst, lhs2 / (math.pi * b * abs(tt)) if tt else 0)
        out.append('b=%5d m=%4d  G_j=%.4f  bound m(ln b+2)=%.4f  ratio=%.4f' % (b, m, Gj, Gbound, Gj / Gbound))
        m *= 2
out.append('worst max(|phi|,|mu phi1|,psiB,|phi1|)/g_j(a) over all grids = %.12f at %s' % (worst_ratio, worst_at))
out.append('identity block-formula vs direct DFT: max abs diff = %.3e' % idmax)
out.append('Lipschitz Lemma 3.3: worst |phi(t)-mu|/(pi b|t|) = %.6f (must be <= 1)' % lipworst)
print('\n'.join(out))
