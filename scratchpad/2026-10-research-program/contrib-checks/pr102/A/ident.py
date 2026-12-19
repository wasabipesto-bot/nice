# Referee A, PR 102 §5: exact test of the identities of "Limiting data and perturbations"
# against the definitions, at real (m, x) of the diagonal shape, and of the claim that
# v, J mod h, V mod h^3, A' mod h^3 depend on N only through N mod 4h^3.
import random, sys
from fractions import Fraction as Fr
from math import gcd, comb
random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 1)

def frac(q): return q - (q.numerator // q.denominator)

def data(h, z, a, N, eps, j, B=None, m=None):
    k = eps * j
    K = k * (k - 1) // 2
    c = 2*z*a + a*a*N; psi = 3*z*a*a + a**3*N; E = 12*a + N*psi
    x = z + a*N; X = x**3
    P = h*E*k + psi - eps*c*h
    v = (P + 2*h*h) % (4*h*h) - 2*h*h
    assert (P - v) % (4*h*h) == 0 and X % 4 == 0
    J = (X//4)*K + (P - v)//(4*h*h)
    V = h*h*E*K + h*psi*k + a**3 + eps*c*h*h
    Ap = V - eps*(c*h*h + a*a*h) + B*J*h*h
    return dict(k=k, K=K, c=c, psi=psi, E=E, x=x, X=X, P=P, v=v, J=J, V=V, Ap=Ap)

ntest = 0
for trial in range(3000):
    h = random.choice([3, 9, 4]); z = random.choice([-2, 2])
    a = random.choice([t for t in range(1, h) if gcd(t, h) == 1])
    while True:
        N = random.randrange(3, 10**random.randint(2, 9))
        m = h*N; x = z + a*N
        if m % 4 or x % 2: continue
        Y = x*x//4
        if gcd(Y, m//4) != 1: continue
        break
    R = pow(Y, -1, m//4)
    # 4R = 4 + B N with B integer (claimed); test it
    assert (4*R - 4) % N == 0, "4R-4 not divisible by N"
    B = (4*R - 4)//N
    c = 2*z*a + a*a*N
    assert (B*Y + c) % h == 0
    lam = Fr(1, m)
    for eps in (1, -1):
        for j in random.sample(range(2, 3000), 3) + [2, 3]:
            d = data(h, z, a, N, eps, j, B)
            k, K, X = d['k'], d['K'], d['X']
            F = X*(K + Fr(k, m) + Fr(1, m*m))
            A0 = F - eps*Fr(x*x, m)
            zk = frac(F/m + eps*Fr(x*x, m))
            l = A0 - 4*d['J']
            sigma = (z**3*k + Fr(12*a, h) - 4*eps)*lam + z**3*lam**2
            assert l == Fr(d['v'], h*h) + sigma
            delta = ((z**3*K + Fr(12*a*k, h) + Fr(3*z*a*a, h*h) + 4*eps)*lam
                     + (z**3*k + Fr(12*a, h))*lam**2 + z**3*lam**3)
            assert zk == frac(Fr(d['V'], h**3) + delta)
            addr = frac(Fr(4*R*d['J'], m))
            rhs = frac(Fr(d['Ap'], h**3) + delta - eps*(4 + Fr(2*z*a, h) + 4*lam)*lam - l*lam)
            assert addr == rhs
            # bounds
            M = 16_000_000
            if m >= M and j <= 50000:
                assert abs(delta - z**3*K*lam) <= Fr(12*j + 12, M)
                assert abs(sigma) <= Fr(8*j + 18, M)
            # reduction mod 4h^3
            n0 = N % (4*h**3)
            d0 = data(h, z, a, n0, eps, j, B) if n0 > 0 else None
            if d0:
                assert d0['v'] == d['v']
                assert (d0['J'] - d['J']) % h == 0
                assert (d0['V'] - d['V']) % h**3 == 0
                assert (d0['Ap'] - d['Ap']) % h**3 == 0
                assert (d0['E'] - d['E']) % (4*h**3) == 0
            ntest += 1
print("identity tests passed:", ntest)
