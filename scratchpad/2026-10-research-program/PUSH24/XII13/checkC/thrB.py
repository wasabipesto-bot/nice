# referee C: Theorem B(a) threshold from the stated constants (first sum 0.00174, c3 = 0.42016, Xi = 1.11442)
from math import sin, pi, sqrt
def sinc(u): return sin(pi*u)/(pi*u)
def kap(z): return (pi*z/sin(pi*z))**2
a = 0.07
def B(tau, M0, first=0.00174, c3=0.42016, Xi=1.11442):
    m0 = 3*M0; b0 = m0 + 1; t0 = (a*m0 - 6)/2
    D = min(1, (sinc(a*tau/2)**2 + 3*pi*tau/m0)*kap(tau/m0), 1/((a - 6/m0)*tau)**2)
    nr = (sqrt(m0)/t0)*(3*b0*Xi/t0 - 0.5)
    return first + c3*D + nr + 3*pi**2/(4*b0**3), D, nr
for M0 in (10819335, 10819336):
    worst = max((B(t, M0)[0], t) for t in range(23, 401) if t % 3)
    print(M0, 'worst tau', worst, 'D(23) %.4f nr %.4f' % B(23, M0)[1:])
for tau, MB in ((11,40292185),(13,27908346),(14,23825265),(16,18214206),(17,16286252),(19,13562574),(20,12610727),(22,11272682)):
    print(tau, MB, B(tau, MB)[0] < 0.5, B(tau, MB-1)[0] < 0.5)
