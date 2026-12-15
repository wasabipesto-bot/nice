# Referee C, PR 50: exact helpers (rational enclosures of pi, sin), standard library only.
from fractions import Fraction as Fr

def arctan_inv(n, terms=60):
    # arctan(1/n) enclosure via alternating series
    s = Fr(0); x = Fr(1, n); p = x
    for k in range(terms):
        s += (-1)**k * p / (2*k+1)
        p *= x*x
    err = p/(2*terms+1)
    return s - err, s + err

def pi_enc():
    a_lo, a_hi = arctan_inv(5)
    b_lo, b_hi = arctan_inv(239)
    return 16*a_lo - 4*b_hi, 16*a_hi - 4*b_lo

PI_LO, PI_HI = pi_enc()

def sin_enc(xlo, xhi):
    """enclosure of sin(x) for 0 <= xlo <= xhi <= pi/2 (sin increasing there)."""
    def ser(x, terms=40):
        s = Fr(0); p = x
        for k in range(terms):
            s += (-1)**k * p
            p = p * x * x / ((2*k+2)*(2*k+3))
        return s, p  # p bounds the next term
    s1, e1 = ser(xlo); s2, e2 = ser(xhi)
    return s1 - abs(e1), s2 + abs(e2)

def sin_pi_enc(x):
    """enclosure of sin(pi*x) for rational x in [0, 1]."""
    x = Fr(x)
    if x > Fr(1, 2):
        x = 1 - x
    return sin_enc(x*PI_LO, x*PI_HI if x*PI_HI <= Fr(157, 100) else min(x*PI_HI, Fr(15707963, 10**7)))

def f_hi(x):
    """upper bound of f(x)=(2-|x|+sin(pi|x|)/pi)/4 on [-2,2]."""
    x = abs(Fr(x))
    if x >= 2:
        return Fr(0)
    y = x if x <= 1 else x - 1
    lo, hi = sin_pi_enc(y)
    if x <= 1:
        s_over_pi_hi = hi / PI_LO
    else:  # sin(pi x) = -sin(pi (x-1)) <= 0
        s_over_pi_hi = -lo / PI_HI
    return (2 - x + s_over_pi_hi) / 4

def f_lo(x):
    x = abs(Fr(x))
    if x >= 2:
        return Fr(0)
    y = x if x <= 1 else x - 1
    lo, hi = sin_pi_enc(y)
    if x <= 1:
        s = lo / PI_HI
    else:
        s = -hi / PI_LO
    return (2 - x + s) / 4
