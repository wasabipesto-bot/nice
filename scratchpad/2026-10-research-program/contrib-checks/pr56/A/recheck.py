"""Referee A, PR 56: recheck sample certificates by plain long division / b-adic division (no modular shortcut).
Input lines from dispose output:  sample x side ('sq'|'cc', a, b)   (i given on the command line).
Only certificates with both positions below LIMIT in absolute value are rechecked."""
import sys, ast
i = int(sys.argv[1]); LIMIT = int(sys.argv[3]) if len(sys.argv) > 3 else 400000
m = 9 << i; b = m + 1; E = -(-888 * m // 10000)

def high_digit(num, den, j):
    """digit j >= 1 after the point of num/den in base b, by long division."""
    r = num % den
    for _ in range(j - 1):
        r = r * b % den
    return r * b // den

def low_digit(num, den, j):
    """digit j >= 0 of the b-adic expansion of num/den (gcd(den, b) = 1), by repeated subtraction/division."""
    iq = pow(den, -1, b)
    A = num
    for _ in range(j):
        d = A * iq % b
        A = (A - d * den) // b
    return A * iq % b

n = 0
for line in open(sys.argv[2]):
    if not line.startswith('sample'):
        continue
    _, x, side, rest = line.split(' ', 3)
    x, side = int(x), int(side)
    kind, a, c = ast.literal_eval(rest.strip())
    if max(abs(a), abs(c)) > LIMIT:
        continue
    X = x ** 3
    def cube(k):  # high: k = j - 1 -> digit j of (x/m)^3; low: k = -j - 1 -> digit j of -X/m^3
        return high_digit(X, m ** 3, k + 1) if side == 1 else low_digit(-X, m ** 3, -k - 1)
    def square(p):
        return high_digit(x * x, m * m, p) if side == 1 else low_digit(x * x, m * m, p)
    if kind == 'sq':
        okrange = (2 <= a <= E - 5 if side == 1 else -E <= a <= -1) and 2 <= c <= E - 3
        v1, v2 = cube(a), square(c)
    else:
        okrange = all((2 <= k <= E - 5) if side == 1 else (-E <= k <= -1) for k in (a, c)) and a != c
        v1, v2 = cube(a), cube(c)
    n += 1
    print(f"i={i} x={x} side={side} {kind} ({a},{c}) labels {v1} {v2} equal={v1 == v2} in-window={okrange}")
print("rechecked", n)
