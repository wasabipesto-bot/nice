# allref.py (referee of W2/P1T-ALL-LEVELS.md): independent tests of Theorem H's closed forms (own code: evenref.py
# from the even-level referee folder, copied here; nothing of W2/p1t-all/ or W2/p1t-even/ is imported).
#  zeros IMAX       : Lemmas 3.1, 3.2, 3.3 and the gamma-pair claim of 5.2, by direct enumeration of sigma(o), for
#                     every 3 <= i <= IMAX and every type (special, d = 2 .. 2i - 1, plain).
#  fam i q [q ...]  : for every type and parent class (w, x, y): the closed family bound FB (Lemma 2.3) <= the exact
#                     four-cap LP minimum V(q); FB = sigma q + kappa (Cor. 2.4) for delta >= 1; kappa >= -6 delta (E+1);
#                     sigma(o) + sigma(o+1) >= 1 for the theta-pairs (odd i); the pair sum Phi0 + Phi1 >= q - (36i^2-18i).
#  grand i q [q ...]: for every type and grandparent class: the exact nested LP minimum (parents' costs = exact
#                     member minima) >= gamma q^2 - K_g q (non-special) resp. >= 0 (special), and the pair sums
#                     >= q^2/2 - 2 K_g q (d >= 3, plain) resp. >= -2 K_g q (d = 2).
import sys
from fractions import Fraction as F
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from evenref import Lb, primal_min, E_of, h_of, pev

def eps(u, typ):
    if typ == 'special': return 1 if u == 0 else 0
    if u < 1: return 0
    if typ == 'plain': return 1 if u == 1 else 0
    return 1 if (u - 1) % typ == 0 else 0
def sigma(i, o, typ):
    if o == i: return 0
    return 2 - eps(i - abs(i - o), typ) - eps(i + abs(i - o), typ)
def types(i): return ['special', 'plain'] + list(range(2, 2*i))

def zeros(imax):
    bad = 0
    for i in range(3, imax + 1):
        for typ in types(i):
            sg = {o: sigma(i, o, typ) for o in range(0, 2*i + 1)}
            if typ == 'special' and any(sg[o] < 1 for o in sg if o != i): bad += 1
            if i % 2 == 1 and typ != 'special' and any(sg[o] + sg[o + 1] < 1 for o in range(0, 2*i)): bad += 1
            if i % 2 == 0 and typ not in ('special', 2):
                zp = [o for o in sg if sg[o] == 0]
                if any(abs(a - b) < 3 for a in zp for b in zp if a < b): bad += 1
                gam = lambda t: min(F(sg.get(t + 1, 2)), F(sg.get(t, 2) + sg.get(t + 2, 2), 2))
                if any(gam(t) + gam(t + 1) < F(1, 2) for t in range(0, 2*i - 3)): bad += 1
            if i % 2 == 0 and typ == 2 and any(sg[o] != 0 for o in range(1, 2*i, 2)): bad += 1   # remark after 3.3
    print(f"zeros: 3 <= i <= {imax}: failures {bad}", flush=True)

def vals(i, o, typ):
    pats = ('00', 'mix', 'mix', '11')
    return [F(Lb(i, o, p, typ) - 2*i) for p in pats]

def FB(v, q, E):
    A = F(q + 1, 2); vm = v[1]
    return vm*(q - E) + A*min(F(0), v[0] + v[3] - 2*vm) - (E + 1)*max(F(0), vm - min(v[0], v[3]))

def fam(i, qs):
    bad = 0; n = 0
    for q in qs:
        for typ in types(i):
            special = typ == 'special'
            for w in range(0, 2*i - 3):
                Phi = {}
                for x in (0, 1):
                    for y in (0, 1):
                        o = w + x + y; E = E_of(2*(i - 1), w, x, y, special); v = vals(i, o, typ)
                        V = primal_min(v, [pev(hh, q) for hh in h_of(E)]); n += 1
                        if E > 4*i - 3: bad += 1
                        if o == i:
                            if V < 0: bad += 1
                            Phi[(x, y)] = max(V, F(0)) if False else V
                            continue
                        fb = FB(v, q, E)
                        if fb > V: bad += 1; print('FB>V', i, q, typ, w, x, y, fb, V)
                        d = abs(i - o); es, eb = eps(i - d, typ), eps(i + d, typ)
                        sg = 2 - es - eb
                        ka = (2 - es - eb - 2*d) - 2*d*E - (E + 1)*(4*d - 2 + 2*es)
                        if fb != sg*q + ka: bad += 1; print('closed', i, q, typ, w, x, y)
                        if ka < -6*d*(E + 1): bad += 1
                        Phi[(x, y)] = min(V, F(0)) if (special and x == y) else V
                for y in (0, 1):
                    s = Phi[(0, y)] + Phi[(1, y)]
                    if special:
                        if Phi[(0, y)] < 0 or Phi[(1, y)] < 0: bad += 1
                    elif s < q - (36*i*i - 18*i): bad += 1; print('pair', i, q, typ, w, y, s)
    print(f"fam i={i} q={qs}: {n} family LPs; failures {bad}", flush=True)

def grand(i, qs):
    bad = 0; cnt = 0
    K1 = 6*i*(4*i - 2); Kg = 4*(4*i - 7) + 4 + K1
    G = [[1, 1, 1, 1], [-1, -1, -1, -1], [-1, -1, 0, 0], [0, 0, -1, -1], [-1, 0, -1, 0], [0, -1, 0, -1]]
    for q in qs:
        for typ in types(i):
            special = typ == 'special'
            memo = {}
            def V(o, xp, yp):
                key = (o, xp, yp)
                if key not in memo:
                    wp = o - xp - yp
                    E = E_of(2*(i - 1), wp, xp, yp, special)
                    val = primal_min(vals(i, o, typ), [pev(hh, q) for hh in h_of(E)])
                    memo[key] = min(val, F(0)) if (special and xp == yp) else val
                return memo[key]
            for wg in range(0, 2*i - 5):
                Gv = {}
                for xg in (0, 1):
                    for yg in (0, 1):
                        og = wg + xg + yg
                        cost = [V(og + a + b, a, b) for (a, b) in ((0, 0), (0, 1), (1, 0), (1, 1))]
                        Eg = E_of(2*(i - 2), wg, xg, yg, special)
                        g = primal_min(cost, [pev(hh, q) for hh in h_of(Eg)]); cnt += 1
                        if special and xg == yg: g = min(g, F(0))
                        sg = [sigma(i, og + a + b, typ) for (a, b) in ((0, 0), (0, 1), (1, 0), (1, 1))]
                        gam = min(F(sg[1]), F(sg[0] + sg[3], 2))
                        if special:
                            if g < 0: bad += 1
                        elif g < gam*q*q - Kg*q: bad += 1; print('G', i, q, typ, wg, xg, yg, g)
                        Gv[(xg, yg)] = g
                for yg in (0, 1):
                    s = Gv[(0, yg)] + Gv[(1, yg)]
                    if typ == 2:
                        if s < -2*Kg*q: bad += 1
                    elif not special and s < F(q*q, 2) - 2*Kg*q: bad += 1; print('pair', i, q, typ, wg, yg, s)
    print(f"grand i={i} q={qs}: {cnt} grandparent LPs; failures {bad}; K_g = {Kg}", flush=True)

if __name__ == '__main__':
    mode = sys.argv[1]
    if mode == 'zeros': zeros(int(sys.argv[2]))
    elif mode == 'fam': fam(int(sys.argv[2]), [int(x) for x in sys.argv[3:]])
    elif mode == 'grand': grand(int(sys.argv[2]), [int(x) for x in sys.argv[3:]])
