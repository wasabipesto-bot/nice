# closedtest.py -- tests [C] of the closed forms of P1T-ALL-LEVELS.md against exact LPs (uses ../p1t-even/evenlp.py).
# Usage: python3 -I closedtest.py MODE i [i ...]
#   MODE fam   : for every type d in {1, 2, ..., 2i-1, inf}, parent class (w in 0..2i-4, x, y) and q in a list:
#                (T1) FB(q) <= V(q) (V = exact four-cap LP optimum), (T2) FB(q) = sigma*q + kappa with sigma, kappa from
#                the closed form (eps from Lb), (T3) kappa >= -6*delta*(E+1), (T4) E <= 4i - 3.
#   MODE grand : even i: for every type, grandparent class (w_g in 0..2i-6, x_g, y_g) and q: the closed-form grandparent
#                bound Gc(q) = q*S(q) - K1*q <= exact nested LP min G_LP(q) (costs: exact family LP values V_xy(q);
#                special types: the closed form claims G >= 0 instead, tested as G_LP >= 0 at q >= K1).
#   MODE zeros : the zero-point lemma for i = 3..60: for every d >= 3 and even i (and every d >= 2 for odd i), the
#                zero set {o : sigma(o) = 0} union {i} has no two points at distance 1 or 2 (even i, d >= 3), and the
#                odd-i pair claim (sigma0 + sigma1 >= 1 or a delta = 0 family) holds for every consecutive pair.
import sys
sys.path.insert(0, '../p1t-even')
from fractions import Fraction as Fr
import evenlp as ev

PATS = ((0, 0), (0, 1), (1, 0), (1, 1))
def vals(i, o, d):
    return {pt: Fr(ev.lb(i, o, '%d%d' % pt, d) - 2 * i) for pt in PATS}
def eps(i, u, d):
    return (2 * u + 2 - ev.lb(i, 2 * i - u, '00', d)) // 2   # Lb of a (0,0) pattern with e = u
def FB(v, E, q):
    vm, v00, v11 = v[(0, 1)], v[(0, 0)], v[(1, 1)]
    A = Fr(q + 1, 2)
    assert vm >= 0 and v[(1, 0)] == vm
    return vm * (q - E) + A * min(0, v00 + v11 - 2 * vm) - (E + 1) * max(0, vm - min(v00, v11))
def V(i, d, w, x, y, q):
    o = w + x + y; v = vals(i, o, d)
    E = ev.E_of(2 * (i - 1), w, x, y, d == 1)
    return ev.dual_line([v[pt] for pt in PATS], E, Fr(q))[2], v, E
def types(i): return [1] + list(range(2, 2 * i)) + ['inf']

def fam(i, qs):
    bad = 0; n = 0
    for d in types(i):
        for w in range(0, 2 * i - 3):
            for x in (0, 1):
                for y in (0, 1):
                    o = w + x + y; delta = abs(i - o)
                    for q in qs:
                        Vq, v, E = V(i, d, w, x, y, q)
                        f = FB(v, E, q); n += 1
                        if not f <= Vq: bad += 1; print('T1 fail', i, d, w, x, y, q, f, Vq)
                        if E > 4 * i - 3: bad += 1; print('T4 fail', i, d, w, x, y, E)
                        if delta >= 1:
                            es, eb = eps(i, i - delta, d), eps(i, i + delta, d)
                            sig = 2 - es - eb
                            kap = (2 - es - eb - 2 * delta) - 2 * delta * E - (E + 1) * (4 * delta - 2 + 2 * es)
                            if f != sig * q + kap: bad += 1; print('T2 fail', i, d, w, x, y, q, f, sig, kap)
                            if kap < -6 * delta * (E + 1): bad += 1; print('T3 fail', i, d, w, x, y, kap)
                        else:
                            if f != 0 or min(v.values()) < 0: bad += 1; print('delta0 fail', i, d, w, x, y, f, v)
    print(f"fam i={i} q={qs}: {n} (type, class, q) tested, failures {bad}", flush=True)

def sigma(i, o, d):
    delta = abs(i - o)
    if delta == 0: return 0
    return 2 - eps(i, i - delta, d) - eps(i, i + delta, d)

def grand(i, qs):
    K1 = 6 * i * (4 * i - 2)
    bad = 0; n = 0
    A_rows = [[ev.Grows[k][j] for k in range(6)] for j in range(4)] + [[-1 if k == kk else 0 for k in range(6)] for kk in range(6)]
    for d in types(i):
        for wg in range(0, 2 * i - 5):
            for xg in (0, 1):
                for yg in (0, 1):
                    og = wg + xg + yg
                    Eg = ev.E_of(2 * (i - 2), wg, xg, yg, d == 1)
                    for q in qs:
                        cost = []
                        for (xp, yp) in PATS:
                            Vq = V(i, d, og, xp, yp, q)[0]
                            if d == 1 and xp == yp: Vq = min(Vq, 0)
                            cost.append(Vq)
                        h = [ev.peval(hh, Fr(q)) for hh in ev.hvec(Eg)]
                        GLP = ev.lp_max(h, A_rows, cost + [0] * 6)[0]      # = min over the parent polytope (duality)
                        if d == 1 and xg == yg: GLP = min(GLP, 0)
                        n += 1
                        if d == 1:
                            if q >= K1 and GLP < 0: bad += 1; print('special G<0', i, wg, xg, yg, q, GLP)
                            continue
                        s = {pt: sigma(i, og + pt[0] + pt[1], d) for pt in PATS}
                        S = FB({pt: Fr(s[pt]) for pt in PATS}, Eg, q)
                        Gc = q * S - K1 * q
                        if not Gc <= GLP: bad += 1; print('grand fail', i, d, wg, xg, yg, q, Gc, GLP)
    print(f"grand i={i} q={qs}: {n} tested, failures {bad}", flush=True)

def zeros(imax):
    bad = 0
    for i in range(3, imax + 1):
        for d in list(range(2, 2 * i)) + ['inf', 1]:
            Z = [o for o in range(0, 2 * i + 1) if sigma(i, o, d) == 0]
            if i % 2 == 0 and d not in (1, 2):
                for a in Z:
                    for b in Z:
                        if 1 <= abs(a - b) <= 2: bad += 1; print('zeros fail', i, d, a, b)
            if i % 2 == 1 and d != 1:
                for o in range(0, 2 * i):
                    s0, s1 = sigma(i, o, d), sigma(i, o + 1, d)
                    if not (s0 + s1 >= 1 or (o == i and s1 >= 1) or (o + 1 == i and s0 >= 1)):
                        bad += 1; print('odd pair fail', i, d, o)
                    if (o != i and o + 1 != i) and s0 + s1 < 1: bad += 1
            if i % 2 == 0 and d not in (1, 2):
                gam = lambda o: min(sigma(i, o + 1, d), Fr(sigma(i, o, d) + sigma(i, o + 2, d), 2))
                for t in range(0, 2 * i - 4):        # theta_g pair: o_g = t (x_g = 0) and t + 1 (x_g = 1)
                    if gam(t) + gam(t + 1) < Fr(1, 2): bad += 1; print('even pair gamma fail', i, d, t)
            if d == 1:
                for o in range(0, 2 * i + 1):
                    if o != i and sigma(i, o, d) < 1: bad += 1; print('special sigma fail', i, o)
    print(f"zeros i=3..{imax}: failures {bad}", flush=True)

if __name__ == '__main__':
    mode = sys.argv[1]
    for i in map(int, sys.argv[2:]):
        if mode == 'fam':
            Q = 36 * i * i - 18 * i if i % 2 else 96 * i * i + 16 * i
            fam(i, [2 * i + 1 + (i % 2 == 0), 101, Q, 10 ** 6 + 3])
        elif mode == 'grand':
            grand(i, [96 * i * i + 16 * i, 10 ** 6 + 3])
        elif mode == 'zeros':
            zeros(i)
