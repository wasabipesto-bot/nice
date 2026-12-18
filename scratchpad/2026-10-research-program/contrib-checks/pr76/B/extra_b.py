# Referee B, PR 76: the non-unit rows of §4 (for the synthesis), §5.2 (class (4;2;16) at bar .1) and the seven
# rows of §5.3 (7*2^i), with the same rigorous engine as units_b.py.
import sys, math
from fractions import Fraction as Fr
sys.path.insert(0, '.')
import ledger_b as Lb
from ledger_b import err1, Dval, ff, PI_HI
from units_b import least_M, lam_lo

M0 = 9 * 10 ** 12
q = Fr
DPLUS = {3: 3, 4: 8, 7: 7, 8: 8, 9: 27}
KEEP = {(3, 1, 3), (4, 1, 2), (4, 1, 4), (4, 2, 4), (7, 1, 7), (8, 1, 8), (9, 1, 3), (9, 1, 6), (9, 2, 3), (9, 2, 6), (9, 3, 3)}
RAD = {3: 3, 4: 2, 7: 7, 8: 8, 9: 3}   # t (units of g) must be a multiple of this (Lemma G; 64 | tau for g = 8)

def is_cube(n):
    c = round(n ** (1 / 3))
    return any((c + d) ** 3 == n for d in (-1, 0, 1)) if n >= 0 else False

def gen_row(g, Qm, Qp, tm, tp, w, h, p, c, rho, nu, M, kind='proj', hi=True):
    f = min(rho / Qp, nu / tp)
    Dv = Dval(g, rho, nu, Qm, tm, tp, M)
    ok = dict(sU=(w + h < g * (Fr(1, 10) - Fr(5) / M)), plat=(p - c >= Dv + Fr(2 * g) / M), sP=(p + c < 1), T=(f * M > 1))
    E, _ = err1(M, DPLUS.get(g, 1), 1, Qp, f, w, h, p, c, hi)
    marg = (w - p) if kind == 'proj' else w * (1 - p)
    return ok, marg, Fr(E), Dv

def main():
    out = sys.stdout
    print("== §4 projection rows", file=out)
    for g in (3, 4, 7, 8, 9):
        for (Qm, Qp, tm, tp, pars, rho, nu) in [(8, 60, 1, 13, ('.086', '.013', '.073', '.010'), '.012', '.004'),
                                                 (1, 60, 14, 300, ('.080', '.019', '.035', '.020'), '.006', '.014')]:
            w, h, p, c = [g * q('0' + s) for s in pars]
            ok, marg, E, Dv = gen_row(g, Qm, Qp, tm, tp, w, h, p, c, q('0' + rho), q('0' + nu), M0)
            lm = least_M(lambda M: (lambda r: all(r[0].values()) and r[1] > r[2])(gen_row(g, Qm, Qp, tm, tp, w, h, p, c, q('0' + rho), q('0' + nu), M)))
            print(f"g={g} Q {Qm}..{Qp} t {tm}..{tp}: {ok} margin {ff(marg*10**6)}e-6 cost <= {ff(E*10**6)}e-6 ratio {ff(marg/E)} least M ~ {lm:.4g}", file=out, flush=True)
    for (g, Qm, Qp, tm, tp, pars) in [(3, 1, 7, 9, 13, ('.26', '.039', '.215', '.03')), (4, 3, 7, 6, 13, ('.35', '.049', '.32', '.03')),
                                      (9, 3, 7, 9, 13, ('.70', '.10', '.4', '.10'))]:
        w, h, p, c = [q('0' + s) for s in pars]
        rho, nu = q('0.001'), q('0.002')
        ok, marg, E, Dv = gen_row(g, Qm, Qp, tm, tp, w, h, p, c, rho, nu, M0)
        lm = least_M(lambda M: (lambda r: all(r[0].values()) and r[1] > r[2])(gen_row(g, Qm, Qp, tm, tp, w, h, p, c, rho, nu, M)))
        print(f"g={g} Q {Qm}..{Qp} t {tm}..{tp}: {ok} D={ff(Dv)} p-c={ff(p-c)} margin {ff(marg*10**6)}e-6 cost <= {ff(E*10**6)}e-6 ratio {ff(marg/E)} least M ~ {lm:.4g}", file=out, flush=True)
    print("\n== §4 zero-mode rows (.085g,.014g,.89,.035,.0005,.001), Q+ = 7, t+ = 13", file=out)
    total = 0
    for g in (3, 4, 7, 8, 9):
        w, h, p, c = g * q('0.085'), g * q('0.014'), q('0.89'), q('0.035')
        rho, nu = q('0.0005'), q('0.001')
        f = min(rho / 7, nu / 13)
        E = Fr(err1(M0, DPLUS[g], 1, 7, f, w, h, p, c, True)[0])
        mu = w * (1 - p) - E
        J = math.ceil(Fr(5294, 10000) / mu)
        tau = 13 * g
        t4 = J ** 3 * 7 ** 3 * tau * (tau ** 2 + 49 * g ** 3)
        pairs = []
        for Q in range(1, 8):
            for t in range(1, 14):
                if t % RAD[g]: continue
                if (g, Q, t) in KEEP: continue
                if g == 3 and 9 <= t <= 13: continue
                if g == 4 and 3 <= Q <= 7 and 6 <= t <= 13: continue
                if g == 9 and 3 <= Q <= 7 and 9 <= t <= 13: continue
                pairs.append((Q, t))
        bad = []
        for (Q, t) in pairs:
            Dv = Dval(g, rho, nu, Q, t, t, M0)
            if not (Dv < q('0.85') and p - c >= Dv + Fr(2 * g) / M0): bad.append(('D', Q, t, float(Dv)))
            num, den = t * t, Q * Q * g
            gg = math.gcd(num, den); num //= gg; den //= gg
            if is_cube(num) and is_cube(den): bad.append(('cube', Q, t))
        total += len(pairs)
        print(f"g={g}: pairs {len(pairs)}; zero mode {ff(w*(1-p)*10**6)}e-6; cost <= {ff(E*10**6)}e-6; J = {J}; "
              f"(4) value {t4} < M: {t4 < M0}; supports U {w + h < g*(Fr(1,10)-Fr(5)/M0)}; failures {bad}", file=out, flush=True)
    print(f"total pairs {total}", file=out)
    print("\n== §5.2 (4;2;16), (.35,.049,.655,.03,.002,.002), Q=2, t=4 (units of g)", file=out)
    w, h, p, c, rho, nu = q('0.35'), q('0.049'), q('0.655'), q('0.03'), q('0.002'), q('0.002')
    ok, marg, E, Dv = gen_row(4, 2, 2, 4, 4, w, h, p, c, rho, nu, M0, kind='zero')
    mu = marg - E
    J = Fr(5294, 10000) / mu
    print(f"checks {ok} D={ff(Dv)} p-c={ff(p-c)}; zero {ff(marg*10**6)}e-6 cost <= {ff(E*10**6)}e-6; mu >= {ff(mu)}; "
          f"sqrt(r)|ln| <= {ff(J)}; r <= {math.floor(J*J)} on |ln| = 1; (4) at J=5: {125*8*16*(256+4*64)}", file=out, flush=True)
    lm = least_M(lambda M: (lambda r: all(r[0].values()) and (r[1] - r[2]) > 0 and Fr(5294, 10000) ** 2 / (r[1] - r[2]) ** 2 < 22)(gen_row(4, 2, 2, 4, 4, w, h, p, c, rho, nu, M, kind='zero')))
    print(f"least M with r <= 21 still forced ~ {lm:.4g}", file=out)
    S = 2 * 21 ** 2; N = 3 * 10 ** 6
    print(f"sweep at N = 3e6, S = {S}: S/N = {S/N:.3g} < 1/380 = {1/380:.3g}: {S*380 < N}; 24S+12 < N: {24*S+12 < N}; "
          f"28S+12 < N: {28*S+12 < N}; N > 4S: {N > 4*S}; 9S/N = {9*S/N:.4g} (< .024); R=7: 9*98/N = {9*98/N:.3g}; 400/N = {400/N:.3g}", file=out)
    print("\n== §5.3 sevens, d- = d+ = 7", file=out)
    for M in (M0, 7 * 2 ** 41):
        a0, kappa, Q1 = q('0.026'), 400, 80
        e1 = 1 / (400 * q('0.0424'))
        lam = a0 * (1 - 10 * e1 ** 2 / 6) - (1 + 10 * e1 ** 2 / 4) / (3 * a0 * Q1 ** 2)
        lamP = a0 * (1 - Fr(PI_HI) ** 2 * e1 ** 2 / 6) - (1 + Fr(PI_HI) ** 2 * e1 ** 2 / 4) / (3 * a0 * Q1 ** 2)
        rows = [('extraction', 1, q('0.0424'), ('.45', '.14', '.25', '.065'), 'lam', 4765, 1476),
                ('alpha t=7', 1, q('0.00004'), ('.78', '.024', '.736', '.024'), 'proj', 44000, 19017),
                ('beta Q=3 t=7', 3, q('0.00004'), ('.56', '.03', '.52', '.026'), 'proj', 40000, 23032),
                ('beta Q>=4 / t>=14', 80, q('0.00001'), ('.50', '.09', '.43', '.05'), 'proj', 70000, 67473),
                ('cross g=1,4', 8, q('0.00002'), ('.06', '.024', '.03', '.02'), 'proj', 30000, 22542),
                ('interior', 1, q('0.00002'), ('.50', '.09', '.43', '.05'), 'proj', 70000, 21368)]
        print(f"M = {M}: lambda (pi^2 -> 10) = {ff(lam)}, with pi bound {ff(lamP)}", file=out)
        for (name, Qp, f, pars, kind, cm, cc) in rows:
            w, h, p, c = [q('0' + s) for s in pars]
            E = Fr(err1(M, 7, 7, Qp, f, w, h, p, c, True)[0])
            marg = (w - p) * lam if kind == 'lam' else (w - p)
            print(f"  {name}: margin {ff(marg*10**6)}e-6 (claimed {cm}); cost <= {ff(E*10**6)}e-6 (claimed {cc}); ratio {ff(marg/E)}", file=out, flush=True)
    print(f"7*2^40 = {7*2**40} < M0; 7*2^41 = {7*2**41}", file=out)

if __name__ == '__main__':
    if len(sys.argv) > 1: Lb.N = int(sys.argv[1])
    main()
