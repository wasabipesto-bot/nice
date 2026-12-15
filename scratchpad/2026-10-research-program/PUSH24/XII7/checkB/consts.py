# Reading B: recompute the constants of PROOF.md 3.6 and Lemma G1 in high-precision Decimal arithmetic.
from decimal import Decimal as D, getcontext
getcontext().prec = 60

def pi():
    # Machin
    getcontext().prec += 10
    def arctan_inv(x):
        x = D(x); s = D(0); t = 1 / x; n = 1; x2 = x * x; sign = 1
        while True:
            term = t / n
            if term < D(10) ** -(getcontext().prec):
                break
            s += sign * term; t /= x2; n += 2; sign = -sign
        return s
    p = 4 * (4 * arctan_inv(5) - arctan_inv(239))
    getcontext().prec -= 10
    return +p
PI = pi()

def sin(x):
    x = D(x); s = D(0); t = x; n = 1
    while abs(t) > D(10) ** -70:
        s += t; t = -t * x * x / ((n + 1) * (n + 2)); n += 2
    return s

def cbrt(x):
    x = D(x); y = D(float(x) ** (1 / 3))
    for _ in range(100):
        y = y - (y ** 3 - x) / (3 * y * y)
    return y

def t_of(m): return (D(m) / 10 - 6) / 2
def kappa(m, T=None):
    m = D(m); b = m + 1; T = t_of(m) if T is None else D(T)
    return (1 - (m.sqrt() / T) * (4 * b / T - 1) - 3 * PI ** 2 / (2 * b ** 3)) / (1 + 2 / b)
def Dt(t, z):
    t = D(t); z = D(z)
    return (sin(PI * t * z) / (t * sin(PI * z))) ** 2
def nu(L, b):
    L = D(L); b = D(b)
    two = D(2).sqrt()
    return (two / 2 + (1 + two / 4) / (2 * L) + PI * (2 + two) / b) ** 2
def Lstar(m):
    return cbrt(D(m) - 392) * t_of(m) / D(m)

def conds(m):
    k = kappa(m); t = t_of(m)
    return k, Dt(t, D(8) / m), nu(Lstar(m), m + 1), Lstar(m)

for m in (14287921, 14287922, 14287923, 20000000, 10 ** 8, 10 ** 12):
    k, d8, n, L = conds(m)
    print(m, "kappa=%.8f D8=%.8f nu=%.10f Lstar=%.6f" % (k, d8, n, L),
          "C1", k > D(1) / 4, "C2", d8 < k, "C3", n < k, "margin3=%.3e" % (k - n))
m = 6880923
t = t_of(m); k = kappa(m)
print("G1", m, "kappa=%.6f D_t(11/m)=%.6f D_t(10/m)=%.6f" % (k, Dt(t, D(11) / m), Dt(t, D(10) / m)),
      "ok", k > D(1) / 4 and Dt(t, D(11) / m) < k)
m = 6880922
t = t_of(m); k = kappa(m)
print("G1 at m-1", m, "kappa=%.6f D_t(11/m)=%.6f" % (k, Dt(t, D(11) / m)), Dt(t, D(11) / m) < k)
# kappa(m,T) monotone in T for T<8b: spot check
m = 14287922
for T in (t_of(m), t_of(m) + D(1) / 2, t_of(m) + 1):
    print("kappa(m,T)", "%.10f" % kappa(m, T))
# Lemma 3.6 step 2 arithmetic: |sigma|^3 < (m-392) and 8*49 = 392
print("Lstar*m/t)^3 == m-392:", (Lstar(m) * m / t_of(m)) ** 3, D(m) - 392)
