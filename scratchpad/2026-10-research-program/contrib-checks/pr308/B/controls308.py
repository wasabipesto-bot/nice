"""Referee B, PR 308: the four named controls of the notes, recomputed exactly with Gaussian rationals.
Phases used are e(1/4) = i, e(1/2) = -1, e(0) = 1 only. Own code, from the definitions."""
from fractions import Fraction as Fr

I4 = {0: (1, 0), 1: (0, 1), 2: (-1, 0), 3: (0, -1)}   # e(r/4)


def e4(r):  # r = multiple of 1/4
    m = r * 4
    assert m.denominator == 1
    return I4[int(m) % 4]


def mul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def add(a, b):
    return (a[0] + b[0], a[1] + b[1])


def conj(a):
    return (a[0], -a[1])


def square_coeffs(c):
    C = {}
    for u, cu in c.items():
        for v, cv in c.items():
            l = (u[0] - v[0], u[1] - v[1])
            C[l] = add(C.get(l, (0, 0)), mul(cu, conj(cv)))
    return C


def ev(C, z1, z2):
    s = (0, 0)
    for (l1, l2), cl in C.items():
        s = add(s, mul(cl, e4(l1 * z1 + l2 * z2)))
    return s


# 1. repeated difference with cancellation, H = 1, beta = 0 (pulse = 1)
C = square_coeffs({(-1, 0): (1, 0), (0, 0): (1, 0), (1, 0): (-1, 0)})
print("control 1: C(1,0) =", C[(1, 0)], " C(0,0) =", C[(0, 0)], " (notes: 0 and 3)")
# 2. conjugation reversed: a = {(0,0): 1, (1,0): i}, z = (1/4, 0)
a = {(0, 0): (1, 0), (1, 0): (0, 1)}
C = square_coeffs(a)
z1, z2 = Fr(1, 4), Fr(0)
A = (0, 0)
for (k1, k2), c in a.items():
    A = add(A, mul(c, e4(k1 * z1 + k2 * z2)))
true = mul(A, conj(A))
wrong = ev({l: conj(v) for l, v in C.items()}, z1, z2)
print("control 2: |A|^2 =", true, " right square poly =", ev(C, z1, z2), " conjugated poly =", wrong,
      " gap", abs(wrong[0] - true[0]), "(notes: > 3.9)")
# 3. alias: unit modes at +-(2,0); grid order 4 vs 5 checked exactly in exact308.py (control lines)
# 4. unit wave, H = 2, beta = 1/2, t = 1/2: step beta*2t = 1/2 in z1
z = Fr(1, 4)
A = add(e4(z), e4(z + Fr(1, 2)))
print("control 4: 2A =", A, " mean of |F|^2 over the two translates = 1")
