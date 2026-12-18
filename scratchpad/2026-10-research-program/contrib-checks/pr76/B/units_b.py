# Referee B, PR 76: driver.  Evaluates at M = 9*10^12 (and bisects the least M at which each tight line holds):
#  first pass (g = 1 and, for the synthesis, g = 3,4,7,8,9), the eight unit rows of §3 with their plateau and support
#  checks, row seven's J and test (4), the diagonal table (cap, ratio per r), the non-unit rows of §4 and §5.2.
import sys, math, time
from fractions import Fraction as Fr
from decimal import Decimal as Dm
sys.path.insert(0, '.')
import ledger_b as Lb
from ledger_b import err1, Dval, ff, UP, DN, PI_LO, PI_HI, sqrt_b

M0 = 9 * 10 ** 12
F = Fr
def q(s): return Fr(s)

def lam_lo(M, a0=q('0.035'), kappa=300, Q1=60):
    e1 = Fr(M) / (kappa * (Fr(M) / 20 - 3))
    pih = Fr(PI_HI)
    return a0 * (1 - pih ** 2 * e1 ** 2 / 6) - (1 + pih ** 2 * e1 ** 2 / 4) / (3 * a0 * Q1 * Q1)

def first_pass(g, dplus, M, hi=True):
    w, h, p, c = [g * q(s) for s in ('0.084999', '0.015', '0.044001', '0.009')]
    ok = (w + h < g * (Fr(1, 10) - Fr(5) / M)) and (p - c > g * (q('0.035') + Fr(2) / M)) and w + h < 1 and p + c < 1
    f = Fr(1, 20) - Fr(2) / M
    E, _ = err1(M, dplus, 1, 1, f, w, h, p, c, hi)
    marg = (w - p) * lam_lo(M)
    return ok, marg, E

UNIT_ROWS = [  # Qm,Qp,tm,tp, w,h,p,c,rho,nu, kind, claimed margin, claimed cost
    (24, 60, 1, 13, '.078', '.021', '.044', '.015', '.012', '.006', 'proj', 34000, 19558),
    (13, 23, 1, 13, '.081', '.018', '.057', '.014', '.006', '.006', 'proj', 24000, 13664),
    (8, 12, 1, 13, '.088', '.011', '.071', '.009', '.006', '.004', 'proj', 17000, 13459),
    (1, 60, 14, 300, '.080', '.019', '.035', '.020', '.008', '.014', 'proj', 45000, 35953),
    (4, 4, 4, 4, '.095999', '.004', '.082801', '.003', '.0024', '.0024', 'proj', 13198, 11832),
    (5, 7, 5, 7, '.089', '.010', '.069', '.011', '.003', '.004', 'proj', 20000, 9358),
    (1, 7, 1, 13, '.088', '.011', '.5', '.04', '.002', '.007', 'zero', 44000, 13791),
    (1, 1, 8, 8, '.0899', '.01', '.117', '.01', '.0005', '.002', 'refined4', 48961, 9097),
]

def row_eval(row, M, g=1, dplus=1, hi=True, scale=1):
    Qm, Qp, tm, tp, w, h, p, c, rho, nu, kind = row[:11]
    w, h, p, c = [q('0' + s if s.startswith('.') else s) * scale for s in (w, h, p, c)]
    rho, nu = q('0' + rho), q('0' + nu)
    f = min(rho / Qp, nu / tp)
    Dv = Dval(g, rho, nu, Qm, tm, tp, M)
    checks = dict(support_U=(w + h < g * (Fr(1, 10) - Fr(5) / M)), plateau=(p - c >= Dv + Fr(2 * g) / M),
                  support_P=(p + c < 1), w_lt1=(w + h < 1), T2pos=(f * M - 1 > 0))
    E, det = err1(M, dplus, 1, Qp, f, w, h, p, c, hi)
    if kind == 'proj': marg = w - p
    elif kind == 'refined4': marg = w - p * (w + h + Fr(1, 4))
    else: marg = w * (1 - p)
    return checks, marg, E, Dv, (p - c), det

def fmtc(ch): return ','.join(k for k, v in ch.items() if not v) or 'all ok'

def least_M(pred, lo=10 ** 8, hi=M0):
    # least M (to 3 significant digits) in [lo, hi] with pred(M) true, assuming monotone; None if pred(hi) false
    if not pred(hi): return None
    if pred(lo): return lo
    while hi / lo > 1.001:
        mid = int(math.sqrt(lo * hi))
        if pred(mid): hi = mid
        else: lo = mid
    return hi

def main():
    out = sys.stdout
    t0 = time.time()
    print(f"N = {Lb.N}; M = {M0}", file=out)
    # ---------------- first pass
    print("\n== First pass (margin = (w-p)*lambda_lo, cost = Err(1) upper; enclosure of Err from lower evaluation)", file=out)
    for g, dp in [(1, 1), (3, 3), (4, 8), (7, 7), (8, 8), (9, 27)]:
        ok, marg, E = first_pass(g, dp, M0)
        _, _, El = first_pass(g, dp, M0, hi=False)
        lm = least_M(lambda M: first_pass(g, dp, M)[0] and first_pass(g, dp, M)[1] > Fr(first_pass(g, dp, M)[2]))
        print(f"g={g} d+={dp}: constraints {ok}; margin {ff(marg*10**6)}e-6; cost in [{ff(El*10**6)}, {ff(E*10**6)}]e-6;"
              f" ratio >= {ff(marg/Fr(E))}; holds: {marg > Fr(E)}; least M where it holds ~ {lm:.4g}" if lm else
              f"g={g}: FAILS at M0", file=out, flush=True)
    # ---------------- unit rows
    print("\n== Unit rows of §3", file=out)
    for row in UNIT_ROWS:
        ch, marg, E, Dv, pc, det = row_eval(row, M0)
        _, _, El, _, _, _ = row_eval(row, M0, hi=False)
        line = (f"Q {row[0]}..{row[1]} t {row[2]}..{row[3]} {row[10]}: checks {fmtc(ch)} (D={ff(Dv)}, p-c={ff(pc)}); "
                f"margin {ff(marg*10**6)}e-6 (claimed {row[11]}); cost in [{ff(El*10**6)}, {ff(E*10**6)}]e-6 (claimed <= {row[12]})")
        if row[10] == 'zero':
            mu = marg - Fr(E)
            J = Fr(5294, 10000) / mu
            Jc = math.ceil(J)
            test4 = Jc ** 3 * 7 ** 3 * 13 * (13 ** 2 + 7 ** 2 * 1) < M0
            line += f"; mu >= {ff(mu)}; sqrt(r)|ln| <= {ff(J)} -> J = {Jc}; (4) at Q=7,t=13: {Jc**3*343*13*(169+49)} < M: {test4}"
            # check 2 zeta(3/2)/pi^2 < .5294
        else:
            line += f"; holds {marg > Fr(E)}; ratio {ff(marg/Fr(E))}"
            lm = least_M(lambda M: (lambda r: all(r[0].values()) and r[1] > Fr(r[2]))(row_eval(row, M)))
            line += f"; least M ~ {lm:.4g}" if lm else "; FAILS"
        print(line, file=out, flush=True)
    # zeta(3/2) bound: 2*zeta(3/2)/pi^2 with zeta(3/2) <= sum_{n<=K} n^-1.5 + 2/sqrt(K)
    K = 10 ** 6
    z = sum(Fr(1) / (Fr(n) * Fr(sqrt_b(Dm(n), False))) for n in range(1, 2001))
    zt = float(z) + sum(n ** -1.5 for n in range(2001, K + 1)) + 2 / math.sqrt(K)
    print(f"2*zeta(3/2)/pi^2 <= {2*zt/float(PI_LO)**2:.7f} (float tail, crude) ", file=out)
    # ---------------- diagonal
    print("\n== Diagonal table (w,h,rho,nu) = (.093999,.006,.0014,.0015)", file=out)
    w, h, rho, nu = q('0.093999'), q('0.006'), q('0.0014'), q('0.0015')
    for Q, p, c in [(1, q('0.493'), q('0.04')), (2, q('0.213'), q('0.01')), (3, q('0.13'), q('0.01'))]:
        diag(Q, w, h, p, c, rho, nu, M0, out, verbose=True)
        lm = least_M(lambda M: diag(Q, w, h, p, c, rho, nu, M, None))
        print(f"  Q={Q}: least M at which all r between the claimed weakest and the cap are excluded ~ {lm:.4g}" if lm else
              f"  Q={Q}: FAILS at M0", file=out, flush=True)
    print(f"\nelapsed {time.time()-t0:.0f}s", file=out)

CLAIM_WEAK = {1: 5, 2: 3, 3: 2}
_LS = {}
def diag(Q, w, h, p, c, rho, nu, M, out, verbose=False):
    f = min(rho / Q, nu / Q)
    Dv = Dval(1, rho, nu, Q, Q, Q, M)
    checks = dict(support_U=(w + h < Fr(1, 10) - Fr(5) / M), plateau=(p - c >= Dv + Fr(2) / M), support_P=(p + c < 1))
    zero = w * (1 - p)
    E, det = err1(M, 1, 1, Q, f, w, h, p, c, True)
    mu = zero - Fr(E)
    X = Lb.series(w, h, True); Y = Lb.series(p, c, True)
    Xl = Lb.series(w, h, False); Yl = Lb.series(p, c, False)
    x, y, sq = X['arr'], Y['arr'], X['sq']
    NN = Lb.N
    pil2 = Fr(PI_LO) ** 2
    Lam = 2 * sum(Fr(UP.multiply(sq[j], UP.multiply(x[j], y[j]))) for j in range(1, NN + 1)) + 4 / (pil2 * Fr(sqrt_b(Dm(NN), False)))
    cap = math.floor((Lam / mu) ** 2) if mu > 0 else None
    u, u1, v, v1 = [Fr(X['S0']), Fr(X['S12']), Fr(Y['S0']), Fr(Y['S12'])]
    B = (w + u) * (1 - p + v)
    Bterm = Fr(sqrt_b(Dm(M), True)) * B / (f * M - 1)
    off_base = Q * (u1 * (1 - p + v) + (w + u) * v1)
    res = {}
    ok_all = all(checks.values()) and mu > 0
    for r in range(1, (cap or 0) + 1):
        # line sum with gcd weights, upper and lower
        key = (w, h, p, c, r)
        if key in _LS:
            lhi, llo = _LS[key]
        else:
          lhi = Dm(0); llo = Dm(0)
          for j in range(1, NN + 1):
            gw = math.gcd(j, r)
            wt_hi = sqrt_b(Dm(gw) / Dm(r) if gw != r else Dm(1), True)
            wt_lo = sqrt_b(Dm(gw) / Dm(r) if gw != r else Dm(1), False)
            lhi = UP.add(lhi, UP.multiply(wt_hi, UP.multiply(x[j], y[j])))
            llo = DN.add(llo, DN.multiply(wt_lo, DN.multiply(Xl['arr'][j], Yl['arr'][j])))
          _LS[key] = (lhi, llo)
        line_hi = 2 * Fr(lhi) + 2 / (pil2 * NN)
        line_lo = 2 * Fr(llo)
        off_hi = Fr(sqrt_b(Dm(r) / Dm(M), True)) * off_base + Bterm
        # lower enclosure of the same formula (finite parts, lower coefficient bounds)
        ul, u1l, vl, v1l = [Fr(Xl['S0']), Fr(Xl['S12']), Fr(Yl['S0']), Fr(Yl['S12'])]
        off_lo = Fr(sqrt_b(Dm(r) / Dm(M), False)) * Q * (u1l * (1 - p + vl) + (w + ul) * v1l) + \
                 Fr(sqrt_b(Dm(M), False)) * (w + ul) * (1 - p + vl) / (f * M - 1)
        rat_lo = zero / (off_hi + line_hi); rat_hi = zero / (off_lo + line_lo)
        res[r] = (rat_lo, rat_hi)
        if r >= CLAIM_WEAK[Q] and rat_lo <= 1: ok_all = False
    if verbose:
        print(f"Q={Q} p,c={ff(p)},{ff(c)}: checks {fmtc(checks)} (D={ff(Dv)}, p-c={ff(p-c)}); zero mode {ff(zero*10**6)}e-6;"
              f" cost(1) <= {ff(E*10**6)}e-6; mu >= {ff(mu)}; Lambda <= {ff(Lam)}; cap {cap}", file=out)
        for r, (a, b) in res.items():
            tag = 'excluded' if a > 1 else ('NOT excluded' + (' (claimed excluded!)' if r >= CLAIM_WEAK[Q] else ' (claimed left)'))
            print(f"   r={r}: ratio in [{float(a):.7f}, {float(b):.7f}]  {tag}", file=out, flush=True)
    return ok_all

if __name__ == '__main__':
    if len(sys.argv) > 1: Lb.N = int(sys.argv[1])
    main()
