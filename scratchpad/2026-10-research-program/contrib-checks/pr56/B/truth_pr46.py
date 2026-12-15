# Ground truth for the ends J(x), K(x) of a digit x in base b (any b), by exact long division with Python integers.
# Independent of any closed-form digit formula: the b-adic digits of a rational A/Q (gcd(Q, b) = 1) come from the
# recurrence d = A * Q^{-1} mod b, A <- (A - d*Q) / b; the real digits after the point of A/Q in (0,1) from
# d = floor(b*A/Q), A <- b*A mod Q.
# Definitions (XII2 §0, [C12]): J(x) = largest v <= L-1 with the low v digits of x^2/m^2 and of -x^3/m^3 2v distinct
# values; K(x) = largest u <= L-1 with square digits z2+1..u-3 of (x/m)^2 and cube digits z3+1..u-4 of (x/m)^3
# pairwise distinct (z = number of leading zero digits after the point), K >= 7 by convention.
import sys


def badic_digits(A, Q, b, n):
    inv = pow(Q, -1, b)
    out = []
    for _ in range(n):
        d = (A * inv) % b
        out.append(d)
        A = (A - d * Q) // b
    return out


def real_digits(A, Q, b, n):
    out = []
    for _ in range(n):
        A *= b
        out.append(A // Q)
        A %= Q
    return out


def J(x, b):
    m = b - 1
    L = -(-b // 5)
    sq = badic_digits(x * x, m * m, b, L)
    cu = badic_digits(-x ** 3, m ** 3, b, L)
    seen = set()
    for v in range(L - 1):
        a, c = sq[v], cu[v]
        if a == c or a in seen or c in seen:
            return v
        seen.add(a); seen.add(c)
    return L - 1


def K(x, b):
    m = b - 1
    L = -(-b // 5)
    sq = real_digits(x * x, m * m, b, L + 2)   # sq[i] = digit i+1 after the point
    cu = real_digits(x ** 3, m ** 3, b, L + 2)
    z2 = 0
    while sq[z2] == 0:
        z2 += 1
    z3 = 0
    while cu[z3] == 0:
        z3 += 1
    best = None
    for u in range(1, L):
        vals = [sq[j - 1] for j in range(z2 + 1, u - 2)] + [cu[j - 1] for j in range(z3 + 1, u - 3)]
        if len(set(vals)) == len(vals):
            best = u
        else:
            break
    return max(best, 7)


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "lines":  # check XII6 E lines: b x J|K value
        for ln in sys.stdin:
            t = ln.split()
            b, x, w, v = int(t[1]), int(t[2]), t[3], int(t[4])
            got = J(x, b) if w == "J" else K(x, b)
            print(b, x, w, v, got, "OK" if got == v else "MISMATCH")
    elif mode == "dyadic":  # print J K for every x of base 2^e+1
        e = int(sys.argv[2])
        b = 2 ** e + 1
        for x in range(1, b - 1):
            print(x, J(x, b), K(x, b))
