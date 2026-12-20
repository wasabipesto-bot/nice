"""PR 136 referee B: validate ends.c's digit formulas against the definitions of F12S/Defs.lean, exactly.
Reads `ends dump` output on stdin; for each digit recomputes from the definitions:
  fracDig b p q j = b^j * p // q % b                    (high, j = 1..n)
  lead0 b p q = 0 if q <= b p, 1 if q <= b^2 p, else 2
  y < b^n with b^n | y (b-1)^2 - x^2, its n base-b digits (low square)
  z < b^n with b^n | z (b-1)^3 + x^3, its n base-b digits (low cube)
"""
import sys


def digits(v, b, n):
    out = []
    for _ in range(n):
        out.append(v % b)
        v //= b
    return out


def lead0(b, p, q):
    return 0 if q <= b * p else (1 if q <= b * b * p else 2)


lines = sys.stdin.read().split("\n")
k = 0
bad = 0
count = 0
while k < len(lines):
    if not lines[k].startswith("DUMP"):
        k += 1
        continue
    _, i, x = lines[k].split()
    i, x = int(i), int(x)
    H2 = list(map(int, lines[k + 1].split()[1:]))
    H3 = list(map(int, lines[k + 2].split()[1:]))
    Y = list(map(int, lines[k + 3].split()[1:]))
    Z = list(map(int, lines[k + 4].split()[1:]))
    z2c, z3c = map(int, lines[k + 5].split()[1:])
    k += 6
    m = 7 << i
    b = m + 1
    n = len(H2)
    q2, q3 = m * m, m ** 3
    eH2 = [b ** j * x * x // q2 % b for j in range(1, n + 1)]
    eH3 = [b ** j * x ** 3 // q3 % b for j in range(1, n + 1)]
    B = b ** n
    y = x * x * pow(q2, -1, B) % B
    z = (-x ** 3) * pow(q3, -1, B) % B
    assert (y * q2 - x * x) % B == 0 and (z * q3 + x ** 3) % B == 0
    eY, eZ = digits(y, b, n), digits(z, b, n)
    ok = (eH2 == H2, eH3 == H3, eY == Y, eZ == Z, lead0(b, x * x, q2) == z2c, lead0(b, x ** 3, q3) == z3c)
    count += 1
    if not all(ok):
        bad += 1
        print("MISMATCH", i, x, ok)
print("validated", count, "digits,", bad, "mismatches")
