# Lemmas 2 and 3 checked from the definitions: U(h) = sum_k w_T(k) e(h phi(k0+k)), phi(k) = F(k)/m exactly (Fractions)
import random, cmath
from fractions import Fraction as Fr
from math import gcd, pi, sin
random.seed(5)
def DT(T, z):
    z = z - round(z)
    return 1.0 if abs(z) < 1e-15 else (sin(pi*T*z)/(T*sin(pi*z)))**2
def phi_mod1(m, X, k):            # F(k)/m mod 1, F = X C(k,2) + X k/m + X/m^2
    num = (X*(k*(k-1)//2)*m*m + X*k*m + X) % (m**3)
    return Fr(num, m**3)
worst2 = 0; worst3a = 0; worst3b = 0; n2 = n3 = 0
for M in (1009, 2003, 4001):
    m = 9*M
    for trial in range(40):
        x = random.randrange(1, m)
        if x % M == 0: continue
        X = x**3; T = random.randrange(5, 60); k0 = random.randrange(-10**6, 10**6)
        ph = [phi_mod1(m, X, k0+k) for k in range(-T+1, T)]
        w = [(T-abs(k))/T**2 for k in range(-T+1, T)]
        for j in range(1, 18):
            h = j*M
            U = abs(sum(wk*cmath.exp(2j*pi*float((h*p) % 1)) for wk, p in zip(w, ph)))
            if x % 3 == 0:
                xp = x//3; v = DT(T, (j*xp**3 % (3*M))/(3*M)); worst2 = max(worst2, abs(U-v)); n2 += 1
            else:
                g = gcd(j, 9); p, r = j//g, 9//g
                z = j*X/(9*m)
                b1 = r**-0.5*sum(DT(T, t/r + (j*X % (9*m))/(9*m)) for t in range(r))
                rho = (p*X % m)/m; rho = min(rho, 1-rho)
                b2 = r**-0.5*(DT(T, rho/r) + (r-1)*r*r/T**2)
                worst3a = max(worst3a, U/b1); worst3b = max(worst3b, b1/b2 if b2 > 0 else 0); n3 += 1
print('Lemma 2: %d cases, max |U - D_T| = %.2e' % (n2, worst2))
print('Lemma 3: %d cases, max U/bound1 = %.6f, max bound1/bound2 = %.6f' % (n3, worst3a, worst3b))
