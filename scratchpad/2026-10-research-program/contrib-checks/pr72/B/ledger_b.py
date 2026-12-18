# Referee B, PR 72: independent evaluation of the error bound (1) and the tables of PROOF.md at M = 10^14.
# Own code, written from the text of PROOF.md section 1 and XII15 sections 3-9 (not from bounds.py).
# Floating point (IEEE double, math.fsum) with explicit series tails; NOT interval arithmetic. Every margin is
# reported with its ratio so that a comparison closer than 1e-6 relative would be visible.
import math, sys

PI = math.pi
NS = 200000          # partial sums; tails 2/(pi^2 h N), 4/(pi^2 h sqrt N) as in XII15 section 5
M = 10**14

_cache = {}
def coefs(a, h):
    key = (a, h)
    if key not in _cache:
        _cache[key] = [abs(math.sin(PI*a*n)*math.sin(PI*h*n))/(PI*PI*h*n*n) for n in range(1, NS+1)]
    return _cache[key]

def S0(a, h):
    return 2*math.fsum(coefs(a, h)) + 2/(PI*PI*h*NS)
def S12(a, h):
    c = coefs(a, h)
    return 2*math.fsum(math.sqrt(n)*c[n-1] for n in range(1, NS+1)) + 4/(PI*PI*h*math.sqrt(NS))

def err1(w, h, p, c, dp, Qp, f, Mv=M, parts=False):
    u, H1, v, K1 = S0(w, h), S12(w, h), S0(p, c), S12(p, c)
    B0 = (w+u)*(1-p+v)
    B1 = H1*(1-p+v) + (w+u)*K1
    A = (dp*Qp*Qp/Mv)**0.25
    Y = (dp*Qp*Qp/Mv)**(1/3)
    a = 2*p + 4*6/(PI*PI*c*100**2)
    z = 2*math.sqrt(p/PI) + 4*5.66/(PI*PI*c*1000)
    orig = A*B1
    blk = A*A*(H1*(1-p)+K1*w) + 10*Y*u*v + A*(a*H1+z*u)
    tail = math.sqrt(Mv)*B0/(f*Mv-1)
    tot = min(orig, blk) + tail
    if parts:
        return tot, dict(orig=orig, blk=blk, tail=tail, B0=B0, B1=B1, u=u, v=v, H1=H1, K1=K1)
    return tot

def lam_line(w, h, p, c, r=None, weight='gcd', N=NS):
    # sum_{j != 0} |U^(j)| |P^(j)| * sqrt(gcd(j,r)/r)  (weight 'gcd'), or * sqrt(j) (weight 'sqrt'), line (1,-1)
    cu, cp = coefs(w, h), coefs(p, c)
    if weight == 'gcd':
        s = 2*math.fsum(cu[j-1]*cp[j-1]*math.sqrt(math.gcd(j, r)/r) for j in range(1, N+1))
        return s + 2/(PI*PI*N)          # |U^||P^| <= 1/(pi^2 j^2), weight <= 1
    s = 2*math.fsum(cu[j-1]*cp[j-1]*math.sqrt(j) for j in range(1, N+1))
    return s + 4/(PI*PI*math.sqrt(N))

def D2(g, Qm, tm, tp, rho, nu):
    return g*(max(0.0, 1-(0.1-2*rho-9/M)*tm)/(2*Qm) + tp/(2*M) + nu)

out = []
def say(*a):
    s = ' '.join(str(x) for x in a); out.append(s); print(s); sys.stdout.flush()

DMAX = {1: 1, 3: 3, 4: 8, 7: 7, 8: 8, 9: 27}

# ---------- section 2: first pass, Q = 1
a0, Q1, kap = 0.035, 60, 300
e1 = M/(kap*(M/20-3))
L = a0 - (PI**2/6)*a0*e1**2 - (1/(3*a0*Q1**2))*(1+(PI**2/4)*e1**2)
say('PASS1 Lambda_-', L)
for g in [1, 3, 4, 7, 8, 9]:
    w, h, p, c = g*.083999, g*.016, g*.047001, g*.012
    marg = (w-p)*L
    tot, P = err1(w, h, p, c, DMAX[g], 1, 1/20-2/M, parts=True)
    say(f'PASS1 g={g} margin={marg*1e6:.1f} cost={tot*1e6:.1f} (orig {P["orig"]*1e6:.1f}, block {P["blk"]*1e6:.1f}, tail {P["tail"]*1e6:.2f}) ratio={tot/marg:.4f} fits={w+h < g*(.1-5/M)}')
    if g == 1:
        # least m at which the unit first pass still closes (same parameters; margin uses e1(m))
        lo, hi = 1e12, 1e14
        for _ in range(60):
            mid = math.sqrt(lo*hi)
            e1m = mid/(kap*(mid/20-3))
            Lm = a0 - (PI**2/6)*a0*e1m**2 - (1/(3*a0*Q1**2))*(1+(PI**2/4)*e1m**2)
            if (w-p)*Lm > err1(w, h, p, c, 1, 1, 1/20-2/mid, Mv=mid): hi = mid
            else: lo = mid
        say(f'PASS1 g=1 least m (bisection) ~ {hi:.3e}')

# ---------- section 3: unit table (projection rows)
rows = [((16, 60), (1, 13), (.075, .024, .052, .019, .003, .004)),
        ((8, 15), (1, 13), (.090, .0099, .070, .009, .001, .003)),
        ((1, 60), (14, 300), (.080, .019, .035, .020, .006, .014)),
        ((4, 4), (4, 4), (.094, .0059, .082, .0054, .0005, .0008)),
        ((5, 7), (5, 7), (.089, .010, .066, .011, .001, .002))]
for (Qm, Qp), (tm, tp), (w, h, p, c, rho, nu) in rows:
    D = D2(1, Qm, tm, tp, rho, nu)
    f = min(rho/Qp, nu/tp)
    tot = err1(w, h, p, c, 1, Qp, f)
    say(f'UNIT Q{Qm}-{Qp} t{tm}-{tp}: D={D:.6f} p-c={p-c:.6f} plateau_ok={p-c >= D+2/M} fit={w+h < .1-5/M} margin={(w-p)*1e6:.0f} cost={tot*1e6:.1f} ok={w-p > tot}')
# zero-mode row
w, h, p, c, rho, nu = .088, .011, .5, .04, .0005, .002
D = D2(1, 1, 1, 13, rho, nu); f = min(rho/7, nu/13)
tot = err1(w, h, p, c, 1, 7, f); mu = w*(1-p)-tot
J = .5294/mu
say(f'UNIT zero-mode Q1-7 t1-13: maxD(Q=1,t=1)={D:.6f} p-c={p-c} zero={w*(1-p)*1e6:.0f} cost={tot*1e6:.1f} J={J:.3f} resultant={J**3*7**3*13*(13**2+7**2):.3e} < M: {J**3*7**3*13*(13**2+7**2) < M}')
# (1,8)
w, h, p, c, rho, nu = .0899, .01, .117, .01, .0005, .002
D = D2(1, 1, 8, 8, rho, nu); f = min(rho/1, nu/8)
tot = err1(w, h, p, c, 1, 1, f)
say(f'UNIT (1,8): D={D:.6f} p-c={p-c:.6f} ok={p-c >= D+2/M} margin={(w-p*(w+h+.25))*1e6:.1f} cost={tot*1e6:.1f}')
# diagonal
for Q, p, c in [(1, .493, .04), (2, .213, .01), (3, .13, .01)]:
    w, h, rho, nu = .093999, .006, .0005, .002
    D = D2(1, Q, Q, Q, rho, nu); f = min(rho/Q, nu/Q)
    tot, P = err1(w, h, p, c, 1, Q, f, parts=True)
    zero = w*(1-p); mu0 = zero-tot
    Lam = lam_line(w, h, p, c, weight='sqrt')
    cap = (Lam/mu0)**2
    surv = []
    for r in range(1, int(cap)+1):
        cr = min(tot, Q*math.sqrt(r/M)*P['B1'] + P['tail'])
        if zero-cr <= lam_line(w, h, p, c, r, N=20000):
            surv.append(r)
    say(f'DIAG Q={Q}: D={D:.6f} p-c={p-c:.6f} ok={p-c >= D+2/M} zero={zero*1e6:.0f} cost={tot*1e6:.1f} cap={cap:.2f} survivors={surv}')

# ---------- section 4: nonunit projection rows
for g in [3, 4, 7, 8, 9]:
    for (Qm, Qp), (tm, tp), base, rho, nu in [((8, 60), (1, 13), (.086, .013, .073, .010), .003, .004),
                                              ((1, 60), (14, 300), (.080, .019, .035, .020), .006, .014)]:
        w, h, p, c = [g*x for x in base]
        # t is in units of g; the smallest admissible t: multiples of 1 (g=4: 2; g=7: 7; g=8: 8; g=3,9: 3)
        step = {3: 3, 4: 2, 7: 7, 8: 8, 9: 3}[g]
        tmin = max(tm, step) if tm == 1 else tm
        tmin = ((tmin+step-1)//step)*step
        D = D2(g, Qm, tmin, tp, rho, nu); f = min(rho/Qp, nu/tp)
        tot = err1(w, h, p, c, DMAX[g], Qp, f)
        say(f'NONUNIT g={g} Q{Qm}-{Qp} t{tm}-{tp}: D={D:.6f} p-c={p-c:.6f} ok={p-c >= D+2*g/M} fit={w+h < g*(.1-5/M)} supp<1={max(w+h, p+c) < 1} margin={(w-p)*1e6:.0f} cost={tot*1e6:.1f} ok={w-p > tot}')
for g, (Qm, Qp), (tm, tp), (w, h, p, c, rho, nu) in [
        (3, (1, 7), (9, 13), (.26, .039, .215, .03, .001, .002)),
        (4, (3, 7), (6, 13), (.35, .049, .32, .03, .001, .002)),
        (9, (3, 7), (9, 13), (.70, .10, .4, .10, .001, .002))]:
    D = D2(g, Qm, tm, tp, rho, nu); f = min(rho/Qp, nu/tp)
    tot = err1(w, h, p, c, DMAX[g], Qp, f)
    say(f'NONUNIT g={g} Q{Qm}-{Qp} t{tm}-{tp}: D={D:.6f} p-c={p-c:.6f} ok={p-c >= D+2*g/M} fit={w+h < g*(.1-5/M)} margin={(w-p)*1e6:.0f} cost={tot*1e6:.1f} ok={w-p > tot}')

# zero-mode rows and the 57 pairs
def is_cube(n):
    r = round(n**(1/3))
    return any((r+e)**3 == n for e in (-1, 0, 1))
kept = {(3, 1, 3), (4, 1, 2), (4, 1, 4), (4, 2, 4), (7, 1, 7), (8, 1, 8), (9, 1, 3), (9, 1, 6), (9, 2, 3), (9, 2, 6), (9, 3, 3)}
for g in [3, 4, 7, 8, 9]:
    step = {3: 3, 4: 2, 7: 7, 8: 8, 9: 3}[g]
    w, h, p, c, rho, nu = .085*g, .014*g, .89, .035, .0005, .001
    f = min(rho/7, nu/13)
    tot = err1(w, h, p, c, DMAX[g], 7, f); mu = w*(1-p)-tot; J = .5294/mu
    res = J**3*7**3*(13*g)*((13*g)**2+49*g**3)
    pairs = []; bad = []
    for Q in range(1, 8):
        for t in range(step, 14, step):
            if (g, Q, t) in kept: continue
            # excluded by the projection rows?
            if g == 3 and t >= 9: continue
            if g == 4 and Q >= 3 and t >= 6: continue
            if g == 9 and Q >= 3 and t >= 9: continue
            pairs.append((Q, t))
            D = D2(g, Q, t, t, rho, nu)
            from fractions import Fraction
            q = Fraction(t*t, Q*Q*g)
            cube = is_cube(q.numerator) and is_cube(q.denominator)
            if not (D < .85 and p-c >= D+2*g/M) or cube:
                bad.append((Q, t, round(D, 4), cube))
    say(f'ZERO g={g}: count={len(pairs)} zero={w*(1-p)*1e6:.0f} cost={tot*1e6:.1f} J={J:.3f} resultant={res:.3e} <M {res < M}; failing pairs={bad}')

# ---------- section 5: the handoff to PR 64, class (4;2;16) at the .1 bar
w, h, p, c, rho, nu = .35, .049, .66, .035, .001, .001
D = D2(4, 2, 4, 4, rho, nu); f = min(rho/2, nu/4)
tot, P = err1(w, h, p, c, 8, 2, f, parts=True)
mu = w*(1-p)-tot; J = .5294/mu
Lam = lam_line(w, h, p, c, weight='sqrt')
surv = [r for r in range(1, 61) if mu <= lam_line(w, h, p, c, r, N=20000)]
say(f'PR64 (4,2,4): D={D:.6f} p-c={p-c:.6f} ok={p-c >= D+8/M} fit={w+h < 4*(.1-5/M)} supp<1={p+c < 1} zero={w*(1-p)*1e6:.0f} cost={tot*1e6:.1f} J={J:.3f} resultant={J**3*8*16*(256+4*64):.3e} capsqrt={(Lam/mu)**2:.2f} survivors_exact_gcd={surv}')

# ---------- section 5: the handoff to PR 68 rows (d+ = 7)
lamx = None
a0 = .026; e1 = 1/(400*.0424)
lam68 = a0*(1-10*e1**2/6) - (1+10*e1**2/4)/(3*a0*80**2)
for name, (w, h, p, r), q, f, left in [
        ('extraction', (.45, .14, .25, .065), 1, .0424, 'lam'),
        ('long', (.78, .024, .736, .024), 1, .00004, None),
        ('short Q=3', (.56, .03, .52, .026), 3, .00004, None),
        ('short Q>=4', (.50, .09, .43, .05), 80, .00001, None),
        ('short t>=14', (.50, .09, .43, .05), 80, .00001, None),
        ('cross', (.06, .024, .03, .02), 8, .00002, None),
        ('interior', (.50, .09, .43, .05), 1, .00002, None)]:
    marg = (w-p)*lam68 if left == 'lam' else (w-p)
    tot = err1(w, h, p, r, 7, q, f)
    say(f'PR68 {name}: margin={marg*1e6:.0f} cost={tot*1e6:.1f} ok={marg > tot}')
# plateaux of PR 68 with the new f
def d0_short(alpha, rho, Q, U0, f):
    return 7*(max(0.0, 1-(alpha-2*rho-9/M)*U0)/(2*Q) + U0/(2*M) + f*U0)
chk = [('long', d0_short(.115, .0001, 1, 7, .00004), .736-.024, 14/M, .78+.024, .115),
       ('short Q=3', d0_short(.085, .001, 3, 7, .00004), .52-.026, 14/M, .56+.03, .085),
       ('short Q>=4', max(d0_short(.085, .001, Q, 7, .00001) for Q in range(4, 81)), .43-.05, 14/M, .59, .085),
       ('short U0>=14', max(d0_short(.085, .001, Q, U0, .00001) for Q in range(1, 81) for U0 in range(14, 401, 7)), .43-.05, 14/M, .59, .085),
       ('cross', 392*(.00002+1/M), .03-.02, 8/M, .084, None),
       ('interior', 245*(.00002+1/M), .43-.05, 14/M, .59, .085)]
for name, d0, pr, eps, wh, alpha in chk:
    say(f'PR68 plateau {name}: d0={d0:.6f} p-r={pr:.6f} ok={pr >= d0+eps} ; w+h={wh} vs arc={(7*(alpha-5/M) if alpha else .085-5/M):.6f}')
say('PR68 fit: QT+Q/2 <= rho m:', 'long', .00004 <= .0001, 'short Q=3', 3*.00004 <= .001, 'Q<=80 f=1e-5', 80*.00001 <= .001, 'cross', 8*.00002 <= .001)
say('PR68 i>=44: 7*2^43 =', 7*2**43, ' 7*2^44 =', 7*2**44)
say('PR66: 9*50000*10560^2 =', 9*50000*10560**2, '< M', 9*50000*10560**2 < M, '; largest H with R>=50000H at M:', math.isqrt(M//450000))
open('ledger_b.out', 'w').write('\n'.join(out)+'\n')
