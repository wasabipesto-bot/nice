"""Float recomputation (orientation only) of the caps of (4) for the cube lines (1, c^2), from the text:
mu <= (2/sqrt r) sum_k sqrt(gcd(k,r)) x_{kN} Y_{kL}, Y_i <= Y/i^2, Y = 1/(2 pi^2 a^2), a = 1/2 - 1/M."""
import math
from math import gcd
M = 16_000_000; a = 0.5 - 1 / M; Y = 1 / (2 * math.pi ** 2 * a * a); w, h = .07, .029999
def x(j): return w if j == 0 else abs(math.sin(math.pi*w*j)*math.sin(math.pi*h*j))/(math.pi**2*h*j*j)
def mass(r, L, N, kmax=400):
    return sum(2*Y*x(k*N)/(k*L)**2*math.sqrt(gcd(k, r) if r else k) for k in range(1, kmax))
for (c, mu) in ((1, 2898e-6), (2, 2274e-6)):
    N = c * c
    caps = [r for r in range(1, 3000) if gcd(r, 10) == 1 and r * mu * mu <= mass(r, 1, N) ** 2]
    caps_any = [r for r in range(1, 3000) if r * mu * mu <= mass(r, 1, N) ** 2]
    print('c=%d mu=%g: largest r with gcd(r,10)=1 passing (4): %d; without the restriction: %d' % (c, mu, max(caps), max(caps_any)))
# section 5 final pass mu = 7759 ppm: caps for L=1, N=1..10 and L=2
mu = 7759e-6
for L, N in [(1, n) for n in range(1, 11)] + [(2, 1), (2, 3), (3, 1), (1, 11)]:
    rs = [r for r in range(1, 400) if r * mu * mu <= mass(r, L, N) ** 2]
    print('L=%d N=%d cap %s' % (L, N, max(rs) if rs else None))
