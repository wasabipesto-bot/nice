# Monotonicity test for EX/Q-CORNERS.md §3: is avgB (true box) <= avgDsh (block-translated box) + small,
# or >= ?  Search over +-1-valued digit families (unimodular, real, identical corners, square weight a
# digit product of the same n) by coordinate ascent; final values recomputed EXACTLY (Fractions).
# usage: python3 mono.py b L D w h restarts seed sense(+1 maximise avgB-avgDsh / -1 minimise)
import sys, random
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from corners import *

b, L, D, w, h, restarts, seed, sense = map(int, sys.argv[1:9])
freeze = int(sys.argv[9]) if len(sys.argv) > 9 else 0   # 1: block functions fixed non-constant, not optimised
P = setup(b, L, D)
mu, q = P['mu'], P['q']; H = b**h; pw = b**(mu + w)
n3pos = P['l3'] - mu; n2pos = P['l2'] - mu
ns = list(range(P['J0'], P['J1']))
dig3 = [[digits(((n**3 + t*pw) // q) % P['M3'], b, n3pos) for n in ns] for t in range(H)]
dig2 = [digits(((n*n) // q) % P['M2'], b, n2pos) for n in ns]
wr, ws = weights(P)
pairs = [(r, s) for r in range(1, P['R']) for s in list(range(1, P['S'])) + list(range(-P['S']+1, 0))]
Om = sum(wr[r]*ws[s] for r, s in pairs)

def fvals(phi, psi, t):
    out = []
    for k in range(len(ns)):
        v = 1
        for i, d in enumerate(dig3[t][k]): v *= phi[i][d]
        for i, d in enumerate(dig2[k]): v *= psi[i][d]
        out.append(v)
    return out

def aB(arr, exact=False):
    num = 0
    for r, s in pairs:
        U = boxU(P, arr, r, s)
        num += wr[r]*ws[s]*U if exact else float(wr[r]*ws[s])*U
    return num / (Om*P['N0']) if exact else num / (float(Om)*P['N0'])

def obj(phi, psi, exact=False):
    t0 = aB(fvals(phi, psi, 0), exact)
    sh = sum(aB(fvals(phi, psi, t), exact) for t in range(H)) / H
    return t0, sh

rng = random.Random(seed)
best = None
for rs in range(restarts):
    phi = [[rng.choice((-1, 1)) for _ in range(b)] for _ in range(n3pos)]
    psi = [[rng.choice((-1, 1)) for _ in range(b)] for _ in range(n2pos)]
    if freeze:
        for i in range(h): phi[w+i] = [1]*(b-1) + [-1]   # non-constant block function (1,...,1,-1)
    t0, sh = obj(phi, psi); cur = sense*(t0 - sh)
    improved = True; sweeps = 0
    while improved and sweeps < 6:
        improved = False; sweeps += 1
        coords = [('c', i, d) for i in range(n3pos) if not (freeze and w <= i < w+h) for d in range(b)] + [('s', i, d) for i in range(n2pos) for d in range(b)]
        rng.shuffle(coords)
        for kind, i, d in coords:
            tab = phi if kind == 'c' else psi
            tab[i][d] *= -1
            t0n, shn = obj(phi, psi); val = sense*(t0n - shn)
            if val > cur + 1e-12:
                cur = val; improved = True
            else:
                tab[i][d] *= -1
    t0, sh = obj(phi, psi)
    print(f"restart {rs}: sweeps={sweeps} avgB={t0:+.6f} avgDsh={sh:+.6f} diff={t0-sh:+.6f}", flush=True)
    if best is None or sense*(t0 - sh) > sense*(best[0] - best[1]):
        best = (t0, sh, [row[:] for row in phi], [row[:] for row in psi])

t0, sh, phi, psi = best
e0, esh = obj(phi, psi, exact=True)
print(f"BEST b={b} L={L} D={D} block=[{mu+w},{mu+w+h}) H={H} sense={sense} freeze={freeze}")
print(f"  exact avgB   = {e0}  = {float(e0):+.10f}")
print(f"  exact avgDsh = {esh}  = {float(esh):+.10f}")
print(f"  exact diff   = {e0-esh}  = {float(e0-esh):+.10f}")
dB = avgDB(P, phi, psi, w, h)
print(f"  avgDB (Q11 block translate, float) = {dB:+.10f}; avgB - avgDB = {float(e0)-dB:+.10f}")
# convexity check: Q(Pf) <= E_t Q(f_t), Pf = E_t f_t (normalised by R S N0)
RS = P['R']*P['S']; N0 = P['N0']
farrs = [fvals(phi, psi, t) for t in range(H)]
Pf = [sum(fa[k] for fa in farrs)/H for k in range(len(ns))]
QPf = Qschatten(P, Pf) / (RS*N0)
EQ = sum(Qschatten(P, fa) for fa in farrs) / H / (RS*N0)
Q0 = Qschatten(P, farrs[0]) / (RS*N0)
print(f"  Qnorm(f)={Q0:.6f}  E_t Qnorm(f_t)={EQ:.6f}  Qnorm(E_t f_t)={QPf:.6f}  (convexity: last <= middle)")
print(f"  block functions phi at cube positions {list(range(mu+w, mu+w+h))}: {[phi[w+i] for i in range(h)]}")
print("  phi =", phi)
print("  psi =", psi)
