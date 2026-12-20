"""PR 136 referee B: second implementation (Python big integers, modular powers) of the certificate reading in
ends.c, to cross-check its limb arithmetic at deep positions.
  high square index j: floor(b * (x^2 b^(j-1) mod m^2) / m^2);  high cube index j: same with x^3, m^3
  low y index t >= 1:  floor(b * ((m^2 - x^2) b^(-t-1) mod m^2) / m^2);  low z index t: floor(b * (x^3 b^(-t-1) mod m^3) / m^3)
Input: ends_input.txt lines "i x a k c j". Output per digit: high ok, u at which HighOK fails, low ok, v at which
LowOK fails, and the two ratios to bar = ceil(m/10)."""
import sys


def D(a, k, q, b):
    return b * (a * pow(b, k, q) % q) // q


for line in open(sys.argv[1]):
    f = list(map(int, line.split()))
    if len(f) < 6:
        print("NOCERT", line.strip())
        continue
    i, x, a, k, c, j = f
    m = 7 << i
    b = m + 1
    q2, q3 = m * m, m ** 3
    bar = (m + 9) // 10
    z2 = 0 if q2 <= b * x * x else (1 if q2 <= b * b * x * x else 2)
    z3 = 0 if q3 <= b * x ** 3 else (1 if q3 <= b * b * x ** 3 else 2)
    H2 = lambda jj: D(x * x, jj - 1, q2, b)
    H3 = lambda jj: D(x ** 3, jj - 1, q3, b)
    Y = lambda t: D(q2 - x * x, -t - 1, q2, b)
    Zl = lambda t: D(x ** 3, -t - 1, q3, b)
    if a > 0:
        hok = a + 1 >= z2 + 1 and k + 1 >= z3 + 1 and H2(a + 1) == H3(k + 1)
        u = max(a + 4, k + 5)
    else:
        hok = -a + 1 >= z3 + 1 and -a < k and H3(-a + 1) == H3(k + 1)
        u = k + 5
    if c > 0:
        ty, tz = c - 1, -j - 1
        lok = ty >= 1 and tz >= 0 and Y(ty) == Zl(tz)
        v = max(ty, tz) + 1
    else:
        t1, t2 = -c - 1, -j - 1
        lok = t1 > t2 >= 0 and Zl(t1) == Zl(t2)
        v = t1 + 1
    print(f"i={i} x={x} high_ok={int(hok)} u={u} u/bar={u/bar:.6f} low_ok={int(lok)} v={v} v/bar={v/bar:.6f} "
          f"both_le_bar={int(hok and lok and u <= bar and v <= bar)}")
