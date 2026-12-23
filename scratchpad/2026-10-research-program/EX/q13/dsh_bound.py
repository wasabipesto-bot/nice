# Test of Lemma D'' (EX/Q-CORNERS.md §3.2): for the constant block shift
#   Dsh_(r,s) = N0^-1 sum_{n in J(r,s)} w(n) E_t prod_c F^(c)( floor(((n+h_c)^3 + t b^(mu+w)) / b^mu) mod M3 ),
# |Dsh_(r,s)| <= (|J(r,s)|/N0) * 5 (2 + ln H) Gamma^(1/2) max_xi |A1^(xi)|, Gamma = H^3 sum_a p(a)^2,
# p = law of a(n) = (floor((z + E_c(n)) / b^(mu+w)) mod H)_{c=2,3,4}, z = n^3 mod b^(mu+w), n uniform on J(r,s).
# usage: python3 dsh_bound.py b L D h seed
import sys, random, cmath, math
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from corners import *

b, L, D, h, seed = map(int, sys.argv[1:6])
P = setup(b, L, D); mu, q = P['mu'], P['q']; H = b**h
n3pos = P['l3'] - mu; n2pos = P['l2'] - mu
rng = random.Random(seed)
worst = 0.0
for w in range(0, n3pos - h + 1):
    for fam in range(2):
        phi, psi = randfam(P, rng, 'cx')
        if fam == 1:
            for i in range(h): phi[w+i] = [cmath.exp(2j*math.pi*(d*d % b)/b) for d in range(b)]  # quadratic phase block
        # max |A1^| over xi in Z/H for the block product A1(t) = prod_i phi[w+i][digit_i(t)]
        A = [1]*H
        for t in range(H):
            for i, d in enumerate(digits(t, b, h)): A[t] *= phi[w+i][d]
        mA = max(abs(sum(A[t]*cmath.exp(-2j*math.pi*xi*t/H) for t in range(H))/H) for xi in range(H))
        pw = b**(mu + w)
        Fv = lambda x: winval(P, None, phi, (x // q) % P['M3'], n3pos)
        Gv = lambda m: winval(P, None, psi, ((m*m) // q) % P['M2'], n2pos)
        for r in range(1, P['R']):
            for s in list(range(1, P['S'])) + list(range(-P['S']+1, 0)):
                u = s*q; hc = (0, r, u, r+u)
                tot = 0; cnt = 0; law = {}
                for n in range(P['J0'], P['J1']):
                    if not all(P['J0'] <= n + x < P['J1'] for x in hc): continue
                    cnt += 1
                    wn = Gv(n) * Gv(n+r).conjugate() * Gv(n+u).conjugate() * Gv(n+r+u)
                    inner = 0
                    for t in range(H):
                        v = [Fv((n+x)**3 + t*pw) for x in hc]
                        inner += v[0] * v[1].conjugate() * v[2].conjugate() * v[3]
                    tot += wn * inner / H
                    z = n**3 % pw
                    a = tuple(((z + (n+x)**3 - n**3) // pw) % H for x in hc[1:])
                    law[a] = law.get(a, 0) + 1
                Dsh = abs(tot) / P['N0']
                Gam = H**3 * sum((c/cnt)**2 for c in law.values())
                bound = (cnt/P['N0']) * 5 * (2 + math.log(H)) * math.sqrt(Gam) * mA
                worst = max(worst, Dsh / bound)
                if Dsh > bound: print("VIOLATION", w, fam, r, s, Dsh, bound)
    print(f"block offset w={w} (cube positions [{mu+w},{mu+w+h})): worst ratio so far {worst:.4f}", flush=True)
print(f"b={b} L={L} D={D} h={h}: worst |Dsh_(r,s)| / bound = {worst:.4f}")
