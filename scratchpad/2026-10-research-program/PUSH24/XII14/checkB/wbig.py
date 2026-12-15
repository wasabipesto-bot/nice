# Lemma W pairs at wall points for constructed digits with large d (Theorem U range and the hypothesis edge)
import sys, random
sys.path.insert(0, '.')
from wtest import isprime, Dk
random.seed(20261215)
def nextp(n):
    while not (n % 3 == 2 and isprime(n)): n += 1
    return n
def P0(d):
    r = min(d, 168723); return int(6216*d*r**1.75) + 1
tot = neither = second = 0; maxr = 0
for d in (11, 12, 16, 27, 100, 10**4, 168723, 10**6):
    r = min(d, 168723)
    for trial in range(6):
        q = random.choice([1, 2, 3, 4*r-2, 2*r - 1, random.randint(1, 4*r-2)])
        tmax = int(258.3*r**0.75)
        y = random.randrange(d)
        t0 = q*y**3 % d
        # tau = t0 + d*j with 0 < |tau| <= tmax
        cands = [t0 + d*j for j in range(-(tmax//d)-2, tmax//d+3) if 0 < abs(t0 + d*j) <= tmax]
        if not cands: continue
        tau = random.choice(cands)
        edge = trial % 2 == 1
        P = nextp(-(-6*abs(tau)*q*d // 1) if edge else P0(d))
        if edge and 6*abs(tau)*q*d*d > d*P: continue
        m = d*P
        if q*d < 4 or 6*abs(tau)*q*d*d > m: continue
        a = tau * pow(q, -1, P) % P
        xp = pow(a, (2*P-1)//3, P); assert pow(xp, 3, P) == a
        x = (xp + P*((y - xp) * pow(P, -1, d) % d)) % m if d > 1 else xp
        assert x % d == y % d and x % P == xp
        if x == 0: continue
        X = x**3; assert (q*X - tau) % m == 0
        zeta = (q*X - tau)//m
        k0 = ((-2*zeta - tau*(2*q*d-1)) * pow(2*tau, -1, P)) % P
        maxr = max(maxr, 6*abs(tau)*q*d*d/m)
        for k1 in (k0 - P, k0, k0 + 7*P):
            tot += 1
            c1 = Dk(x, m, k1) == Dk(x, m, k1+2*q*d); c2 = Dk(x, m, k1-q*d) == Dk(x, m, k1+3*q*d)
            if not c1 and c2: second += 1
            if not (c1 or c2): neither += 1; print("NEITHER", d, P, x, q, tau, k1)
print("wall points", tot, "second only", second, "neither", neither, "max 6|tau|qd^2/m", round(maxr, 4))
