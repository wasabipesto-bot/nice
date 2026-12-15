# Referee C, XII-10: exact tests of Lemmas 1, 1', 3 (single-point form) and numeric tests of Lemma 8.
import sys, os, math, random, cmath
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from probe_c import is_prime, d_hi, cu_lo_def, sq_lo_def, E_of

def Ddef(b, m, x, k):
    # [N]: digit j>=1 after the point of (x/m)^3 is D(j-1); digit j>=0 of -x^3/m^3 is D(-j-1)
    return d_hi(b, m, x ** 3, 3, k + 1) if k >= 0 else cu_lo_def(b, m, x, -k - 1)

def test_lemmas(M, rnd, ndig=40):
    m = 9 * M; b = m + 1; E = E_of(m)
    xs = [3 * xp for xp in range(1, 3 * M) if xp % M]
    rnd.shuffle(xs)
    cnt = {'L1': 0, 'L1p': 0, 'L3': 0, 'L3skip': 0}
    for x in xs[:ndig]:
        xp = x // 3
        c, y = divmod(xp ** 3, 3 * M)
        q2, sp9 = divmod(x * x, m); sp = sp9 // 9
        for k in list(range(-E, 0)) + list(range(0, E)):
            eta, rho = divmod(3 * y * k + c, M)
            iota = (27 * y * (k * (k - 1) // 2) + 9 * c * k + eta) % m
            Lam = M - rho
            D = Ddef(b, m, x, k)
            g = D - iota
            assert g in (0, 1), (M, x, k)
            if iota >= 9 * Lam: assert g == 1
            if iota <= 9 * Lam - 10: assert g == 0
            z = (3 * y * (k * (k - 1) // 2) + c * k + eta // 9) % M
            assert iota == 9 * z + eta % 9
            cnt['L1'] += 1
            # Lemma 3, single point I = {0}, k0 = k
            for end in ('lo', 'hi'):
                if end == 'lo':
                    rS = (-q2 - 1) % 9; sig = sp; u0 = (-q2 - 1) // 9 + sp
                else:
                    rS = q2 % 9; sig = M - sp; u0 = q2 // 9 - sp
                cdeg = eta % 9
                base = M * (cdeg - rS - 1) + rho + sig
                for delta in range(-6, 7):
                    dd = base + 9 * M * delta
                    if abs(dd) > M - 8: continue
                    dm, dp = min(dd, 0), max(dd, 0)
                    L = M - (dp - dm) - 8
                    i = (z - (sig - dm + 4)) % M
                    if i > L or not (2 <= z <= M - 3):
                        cnt['L3skip'] += 1; continue
                    assert delta in (-1, 0, 1), (M, x, k, delta)
                    pred = 9 * (z - delta) + rS + (1 if z - delta >= sig else 0)
                    assert D == pred, (M, x, k, end, delta)
                    cnt['L3'] += 1
        # Lemma 1': square digits
        for p in range(2, E):
            u = ((-q2 - 1) // 9 + sp + p * sp) % M
            assert sq_lo_def(b, m, x, p) == 9 * u + (-q2 - 1) % 9 + (1 if u >= sp else 0)
            u = (q2 // 9 - sp + p * sp) % M
            assert d_hi(b, m, x * x, 2, p) == 9 * u + q2 % 9 + (1 if u >= M - sp else 0)
            cnt['L1p'] += 2
    return cnt

# ---------- Lemma 8 ----------
def phit(zeta, m, ell, theta0, sq=False):
    s = 0
    for a in range(theta0, theta0 + ell):
        ph = 0.5 * (1 - math.cos(2 * math.pi * (a - theta0) / ell))
        if sq: ph = ph * ph
        s += ph * cmath.exp(-2j * math.pi * a * zeta / m)
    return abs(s)

def c_closed(zeta, m, ell):
    z = zeta / m; d = 1 / ell; pi = math.pi
    return abs(math.sin(pi * ell * z)) * math.sin(pi * d) ** 2 * abs(math.cos(pi * z)) / (
        ell * abs(math.sin(pi * z)) * abs(math.sin(pi * z) ** 2 - math.sin(pi * d) ** 2))

def c2_closed(zeta, m, ell):
    z = zeta / m; d = 1 / ell; pi = math.pi
    cot = lambda u: math.cos(pi * u) / math.sin(pi * u)
    D4 = cot(z - 2 * d) - 4 * cot(z - d) + 6 * cot(z) - 4 * cot(z + d) + cot(z + 2 * d)
    return abs(math.sin(pi * ell * z)) * D4 / 16 / (3 * ell / 8)

def sinc(u): return 1.0 if u == 0 else math.sin(math.pi * u) / (math.pi * u)
def h(w): return 0.5 if abs(abs(w) - 1) < 1e-12 else abs(sinc(w) / (1 - w * w))
def env(u): return 8.005 / (math.pi * u * (u * u - 4.000001))

def test_L8():
    rnd = random.Random(5); worst = 0
    for _ in range(40):
        m = rnd.choice([99, 207, 333, 999]); ell = rnd.choice([(m - 1) // 2, (m + 1) // 2]); th = rnd.randrange(0, m - ell)
        zeta = rnd.uniform(-m / 2, m / 2)
        if abs(zeta) < 3: continue
        a = phit(zeta, m, ell, th) / (ell / 2); bb = c_closed(zeta, m, ell)
        a2 = phit(zeta, m, ell, th, True) / (3 * ell / 8); b2 = abs(c2_closed(zeta, m, ell))
        worst = max(worst, abs(a - bb), abs(a2 - b2))
    print('Lemma 8(a) closed forms vs direct sums: max abs diff %.2e' % worst)
    m = 9 * 1777781; b = m + 1
    wb = 0; we = 0; w2 = 0
    for ell in ((m - 1) // 2, (m + 1) // 2):
        for j in range(18):
            jp = j * 1777781 / b
            for r in range(-12, 13):
                if r == 0 and j == 0: continue
                wb = max(wb, c_closed(r - jp, m, ell) - h((r - j / 9) / 2))
            for r in list(range(13, 3000)) + list(range(-2999, -12)):
                zz = abs(r - jp)
                we = max(we, c_closed(r - jp, m, ell) / env(zz))
            for r in list(range(13, 400)):
                c2 = abs(c2_closed(r, m, ell)); bound = 128.01 / (math.pi * (r - 4.000001) ** 5)
                w2 = max(w2, c2 / bound)
    print('Lemma 8(b): max c - h = %.2e (claim <= 2e-5); 8(c): max c/env on 13<=|r|<3000 = %.4f; 8(d): max c2/bound on 13..399 = %.4f' % (wb, we, w2))

if __name__ == '__main__':
    if sys.argv[1] == 'L':
        rnd = random.Random(int(sys.argv[3]))
        print(int(sys.argv[2]), test_lemmas(int(sys.argv[2]), rnd, int(sys.argv[4])))
    else:
        test_L8()
