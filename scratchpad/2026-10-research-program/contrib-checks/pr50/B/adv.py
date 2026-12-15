# Referee B, PR 50: adversarial short-displacement test: the constant is chosen so that the i = 1 pair is distinct
# (psi(z - qD) placed inside the failing interval), then the i = 2 pair must collide.
import random
from math import comb
random.seed(7)
def run(j, cf, trials):
    m = 4*3**j; b = m + 1; m3 = m**3; binv = pow(b, -1, m3)
    tested = i1 = fail = 0
    for _ in range(trials):
        d, Dc = random.choice([(1, 36), (4, 9), (27, 4)]); M = m//(d*Dc)
        lim = cf*m/(7.1*d*Dc*Dc)
        if lim < 1: continue
        q = random.randint(1, int(lim)); tmax = int(lim//q)
        ts = [s*x for x in range(1, tmax+1) if x % 3 for s in (1, -1)]
        if not ts: continue
        t = random.choice(ts)
        Hs = [H for H in range(q) if (m*H+t) % q == 0]
        if not Hs: continue
        H = random.choice(Hs); Z = (m*H+t)//q
        if Z % 3 == 0: continue
        X = d*Z; eta = random.choice([1, -1]); W = random.randrange(-10**6, 10**6)
        z = ((t - 2*(eta*H+q*W))*pow(2*t, -1, M)) % M + M*random.randrange(0, 5)
        N0 = lambda k: m*m*(X*(k*(k-1)//2) + d*W*k) + eta*X*k*m
        k2 = z - q*Dc
        P0 = (b*(N0(k2) % m3)) % m3
        eps_num = 2*b*Dc*abs(d*t)*m  # epsilon * m^3 = 2 b D |tau| m
        if eta*t > 0:
            Pt = m3 - random.randrange(1, max(2, eps_num))   # psi in [1 - eps, 1)
        else:
            Pt = random.randrange(0, max(1, eps_num))        # psi in [0, eps)
        c0 = ((Pt - P0)*binv) % m3
        Dg = lambda k: b*((N0(k)+c0) % m3)//m3
        tested += 1
        c1 = Dg(z+q*Dc) == Dg(z-q*Dc); c2 = Dg(z+2*q*Dc) == Dg(z-2*q*Dc)
        i1 += not c1
        fail += not (c1 or c2)
    return tested, i1, fail
for j, cf, tr in [(9, 1, 4000), (11, 1, 4000), (13, 1, 3000), (9, 3, 3000), (11, 5, 3000)]:
    print(f"j={j} cond x{cf}: tested, i=1 distinct, no collision =", run(j, cf, tr), flush=True)
