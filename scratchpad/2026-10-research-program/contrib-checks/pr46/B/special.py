# Referee B, PR 46: the explicit collisions cited for x = 1, m-1 (§3) and x = 2 (§4), at e = 24..40, exact integers.
# Positions: low square y_p = digit p of x^2/m^2 (b-adic); low cube D(-j-1) = digit j of -x^3/m^3;
# high square y_p = digit p after the point of (x/m)^2; high cube D(k) = digit k+1 after the point of (x/m)^3.
import math

def low_sq(x, m, p):  # p >= 2 (no carry from the +1 reaches p >= 2 unless x = 0)
    b = m + 1; Q = m * m; R = Q - x * x
    Rk = R * pow(b, -(p + 1), Q) % Q
    return b * Rk // Q

def low_cu(x, m, j):
    b = m + 1; Q = m ** 3
    Rk = x ** 3 * pow(b, -(j + 1), Q) % Q
    return b * Rk // Q

def hi_sq(x, m, p):
    b = m + 1; Q = m * m
    return b * (x * x * pow(b, p - 1, Q) % Q) // Q

def hi_cu(x, m, k):  # D(k), k >= 0: digit k+1 after the point
    b = m + 1; Q = m ** 3
    return b * (x ** 3 * pow(b, k, Q) % Q) // Q

for e in list(range(24, 41)):
    m = 2 ** e; E = -(-m // 10)
    r = []
    # x = 1: D(-3) = y5 (low), D(2) = y2 (high)
    r.append(low_cu(1, m, 2) == low_sq(1, m, 5))
    r.append(hi_cu(1, m, 2) == hi_sq(1, m, 2))
    # x = m-1: D(3) = D(4) (high)
    r.append(hi_cu(m - 1, m, 3) == hi_cu(m - 1, m, 4))
    # x = m-1 low: first j >= 1 with (j+1)(j+2)/2 + 3j + 6 >= .95 m
    j = 1
    while (j + 1) * (j + 2) // 2 + 3 * j + 6 < 0.95 * m:
        j += 1
    Dv = low_cu(m - 1, m, j)
    p = Dv - 3
    ok_range = (j <= math.isqrt(4 * m) + 1) and (0.039 * m < Dv < 0.051 * m) and (2 <= p <= E - 3) and (j <= E - 1)
    r.append(ok_range and low_sq(m - 1, m, p) == Dv)
    # x = 2: D(-2) = y5 = 24 (low), D(2) = y3 = 8 (high)
    r.append(low_cu(2, m, 1) == low_sq(2, m, 5) == 24)
    r.append(hi_cu(2, m, 2) == hi_sq(2, m, 3) == 8)
    print(e, "x=1 low,high; x=m-1 high,low; x=2 low,high:", r, f"(m-1 low: j={j}, D={Dv}, D/m={Dv/m:.4f})")
