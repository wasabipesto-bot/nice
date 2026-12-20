"""PR 108 referee A: brute-force references (Python integers only) for the C program o8a.
  ref.py digits m x J        -> same format as `o8a digits m x J` (long division / b-adic iteration)
  ref.py enum P              -> every (Q,t,y) instance by brute force over y (same format as `o8a enum P`)
  ref.py ends P E            -> exact J, K of every instance digit, from the definitions of XII2 §0,
                                and whether each is < E (to compare with `o8a cert P E`)
"""
import sys
from math import gcd


def high_digits(A, Q, b, J):           # digits 1..J after the point of A/Q, 0 <= A < Q
    out, r = [], A
    for _ in range(J):
        r *= b
        out.append(r // Q)
        r %= Q
    return out


def low_digits(A, Q, b, J):            # digits 0..J-1 of the b-adic A/Q, gcd(Q,b) = 1
    out, inv = [], pow(Q, -1, b)
    for _ in range(J):
        d = (A * inv) % b
        out.append(d)
        A = (A - d * Q)
        assert A % b == 0
        A //= b
    return out


def digits(m, x, J):
    b = m + 1
    return (high_digits(x * x, m * m, b, J), high_digits(x ** 3, m ** 3, b, J),
            low_digits(x * x, m * m, b, J), low_digits(-x ** 3, m ** 3, b, J))


QS, TS = (2, 4, 6), (2, 4, 6, 8, 10, 12, 14)


def instances(P):
    m = 8 * P
    res = []
    for Q in QS:
        for t in TS:
            for sg in (1, -1):
                for y in range(1, 4 * P):
                    h = Q * y ** 3 - sg * t
                    if h % m == 0 and gcd((h // m) % Q, Q) == 1:
                        res.append((Q, sg * t, y))
    return res


def instances_fast(P):                 # brute force over y, one pass
    m = 8 * P
    targets = {}
    for Q in QS:
        for t in TS:
            for sg in (1, -1):
                targets.setdefault(Q, {})[(sg * t) % m] = sg * t
    res = []
    for y in range(1, 4 * P):
        Y = y * y * y
        for Q in QS:
            v = (Q * Y) % m
            tt = targets[Q].get(v)
            if tt is not None:
                h = Q * Y - tt
                if gcd((h // m) % Q, Q) == 1:
                    res.append((Q, tt, y))
    return res


def ends(m, x):
    b, L = m + 1, -(-(m + 1) // 5)
    sh, ch, sl, cl = digits(m, x, L + 2)
    # J: largest v <= L-1 with the low v digits of x^2/m^2 and -x^3/m^3 2v distinct values
    J, seen = 0, set()
    for v in range(1, L):
        a, c = sl[v - 1], cl[v - 1]
        if a in seen or c in seen or a == c:
            break
        seen.add(a); seen.add(c); J = v
    z2 = next(i for i, d in enumerate(sh) if d)          # leading zeros (sh[0] is digit 1)
    z3 = next(i for i, d in enumerate(ch) if d)
    K = 0
    for u in range(1, L):
        S = [sh[j - 1] for j in range(z2 + 1, u - 3 + 1)] + [ch[j - 1] for j in range(z3 + 1, u - 4 + 1)]
        if len(set(S)) == len(S):
            K = u
        else:
            break
    return J, max(K, 7)


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "digits":
        m, x, J = map(int, sys.argv[2:5])
        sh, ch, sl, cl = digits(m, x, J)
        for name, d in (("sqhigh", sh), ("cubehigh", ch), ("sqlow", sl), ("cubelow", cl)):
            print(name + "".join(" %d" % v for v in d))
    elif mode == "enum":
        P = int(sys.argv[2])
        for Q, t, y in sorted(instances_fast(P)):
            print("I %d %d %d" % (Q, t, y))
    elif mode == "ends":
        P, E = int(sys.argv[2]), int(sys.argv[3])
        m = 8 * P
        for Q, t, y in sorted(instances_fast(P)):
            J, K = ends(m, 2 * y)
            print("E %d %d %d %d J %d K %d Jbelow %d Kbelow %d" % (P, Q, t, 2 * y, J, K, J < E, K < E))


def digit_at(m, x, j):
    """Digits at one position by definitions: high via pow(b, j-1, Q); low via A*Q^-1 mod b^(j+1)."""
    b = m + 1
    out = []
    for A, Q in ((x * x, m * m), (x ** 3, m ** 3)):
        out.append(b * ((A * pow(b, j - 1, Q)) % Q) // Q)
    for A, Q in ((x * x, m * m), (-x ** 3, m ** 3)):
        mod = b ** (j + 1)
        out.append(((A * pow(Q, -1, mod)) % mod) // b ** j)
    return out


if __name__ == "__main__" and sys.argv[1] == "at":
    m, x = int(sys.argv[2]), int(sys.argv[3])
    for j in map(int, sys.argv[4:]):
        print(j, *digit_at(m, x, j))
