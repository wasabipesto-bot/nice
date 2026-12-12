"""T2 (round-3 Lemma 2): U = sum_k w_T(k) e(a/r C(k,2) + theta k), (a, r) = 1, eta = a(r-1)/2, beta = ||r theta + eta||.
Checks (30): |U| <= sqrt(r)/T (r >= T), <= (1 + r^2/(4T^2))/sqrt(r) (r <= T); (31): |U| <= r^{3/2}/(4 T^2 beta^2).
Random cases plus theta chosen near the resonance (beta small) and exactly rational theta."""
import math, cmath, random, sys
from math import gcd
random.seed(int(sys.argv[1])); N = int(sys.argv[2])
w30 = w31 = 0; worst = None
for i in range(N):
    T = random.randint(5, 200); r = random.choice([random.randint(1, 30), random.randint(1, 400)])
    a = random.randint(1, 4*r) if r > 1 else 1
    while gcd(a, r) != 1: a += 1
    eta = a*(r-1)/2
    mode = random.random()
    if mode < 0.3: theta = random.random()
    elif mode < 0.7: theta = ((random.randint(0, r*50)/50) - eta + random.uniform(-0.05, 0.05))/r
    else: theta = (random.randint(0, 997)/997 - eta)/r
    U = sum((T-abs(k))/T**2 * cmath.exp(2j*math.pi*((a*(k*(k-1)//2) % r)/r + theta*k)) for k in range(-(T-1), T))
    U = abs(U)
    b30 = math.sqrt(r)/T if r >= T else (1 + r*r/(4*T*T))/math.sqrt(r)
    w30 = max(w30, U/b30)
    beta = abs((r*theta + eta) - round(r*theta + eta))
    if beta > 1e-9:
        b31 = r**1.5/(4*T*T*beta*beta)
        if U/b31 > w31: w31 = U/b31; worst = (T, r, a, theta, beta, U, b31)
print(f"cases {N}: max |U|/bound(30) = {w30:.4f}; max |U|/bound(31) = {w31:.4f} (claims <= 1); worst (31) case {worst}")
