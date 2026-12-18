# Referee B, PR 68: control (far below the theorem's range): exact J, K of the two (7;1;49) digits and of
# every gcd-7 digit at m = 7*2^i, small i, from the definitions in [C12] (b-adic low digits, long division high digits).
import sys

def lowdigits(A, D, b):
    # b-adic digits of A/D with D = +-1 mod b
    Dinv = pow(D, -1, b)
    while True:
        d = (A * Dinv) % b
        yield d
        A = (A - d * D) // b

def highdigits(num, den, b):
    r = num % den
    while True:
        r *= b
        d, r = divmod(r, den)
        yield d

def J(x, m, b, L):
    g2 = lowdigits(x * x, m * m, b); g3 = lowdigits(-x**3, m**3, b)
    seen = set(); v = 0
    while v < L - 1:
        s, c = next(g2), next(g3)
        if s in seen or c in seen or s == c: break
        seen.add(s); seen.add(c); v += 1
    return v

def K(x, m, b, L):
    sq = highdigits(x * x, m * m, b); cu = highdigits(x**3, m**3, b)
    S = [None] + [next(sq) for _ in range(3)]; C = [None] + [next(cu) for _ in range(4)]
    z2 = 0
    while S[z2 + 1] == 0: z2 += 1
    z3 = 0
    while C[z3 + 1] == 0: z3 += 1
    seen = set(); u = 7; best = 7
    # forced for u: square digits z2+1..u-3, cube digits z3+1..u-4
    sqd = []; cud = []
    def sqdig(j):
        while len(S) <= j: S.append(next(sq))
        return S[j]
    def cudig(j):
        while len(C) <= j: C.append(next(cu))
        return C[j]
    items = [sqdig(j) for j in range(z2 + 1, 7 - 3 + 1)] + [cudig(j) for j in range(z3 + 1, 7 - 4 + 1)]
    if len(set(items)) < len(items): return 7
    seen = set(items)
    u = 7
    while u < L - 1:
        a, c = sqdig(u + 1 - 3), cudig(u + 1 - 4)
        if a in seen or c in seen or a == c: break
        seen.add(a); seen.add(c); u += 1
    return u

for i in range(6, int(sys.argv[1]) + 1):
    m = 7 * 2**i; b = m + 1; L = -(-b // 5)
    rows = []
    best = (0, None)
    for x in range(7, m, 14):  # odd multiples of 7: gcd(x^2, m) = 7
        j, k = J(x, m, b, L), K(x, m, b, L)
        cls = "+49" if (x**3 - 49) % (7 * m) == 0 else ("-49" if (x**3 + 49) % (7 * m) == 0 else "")
        e = max(j, k)
        if cls: rows.append((x, cls, j, k))
        if e > best[0]: best = (e, x, cls)
    print(f"i={i} m={m}: class digits " + ", ".join(f"x={x}({c}) J={j} ({j/m:.4f}m) K={k} ({k/m:.4f}m)" for x, c, j, k in rows)
          + f"; longest end over all gcd-7 digits {best[0]} = {best[0]/m:.4f}m at x={best[1]} {best[2]}", flush=True)
