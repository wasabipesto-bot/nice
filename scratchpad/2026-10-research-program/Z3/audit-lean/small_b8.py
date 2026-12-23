# Z-A: literal evaluation of the conj3 quantities at b = 8 (k = 3), written from the Lean definitions
# (Niceness.len, dig, rootLen, rootBound, lengthRoots, DigitSumOK, cubeMiddle, cubeExterior, MiddleUsesLeftover).
import math, sys

def digits(b, x):            # Nat.digits: least significant first, [] for 0
    out = []
    while x:
        out.append(x % b); x //= b
    return out

def length(b, x): return len(digits(b, x))
def dig(b, x, i): return x // b**i % b
def root_len(b): return (b + 3) // 5
def root_bound(b): return (b - 2) // 5 + 1

def middle(b, n):
    L = root_len(b); return [dig(b, n**3, L + i) for i in range(L)]

def exterior(b, n):
    L = root_len(b)
    return digits(b, n**2) + [dig(b, n**3, i) for i in range(length(b, n**3)) if i < L or 2 * L <= i]

def uses_leftover(b, n):
    e = exterior(b, n)
    return len(set(e)) == len(e) and all(d not in e for d in middle(b, n))

for b in map(int, sys.argv[1:]):
    A = [n for n in range(b ** root_bound(b))
         if length(b, n**2) + length(b, n**3) == b and (n**2 + n**3) % (b - 1) == (b * (b - 1) // 2) % (b - 1)]
    good = [n for n in A if uses_leftover(b, n)]
    lhs = math.exp(-0.85 * b) * len(A)
    print(f"b={b} L={root_len(b)} range={b**root_bound(b)} |A_b|={len(A)} good={len(good)} "
          f"exp(-0.85b)|A_b|={lhs:.6g} inequality={'holds' if lhs <= len(good) else 'FAILS'}")
    print("  A_b:", A[:40], "..." if len(A) > 40 else "")
    print("  good:", good[:40])
    for n in good[:3]:
        print(f"  n={n}: n^2 digits {digits(b, n**2)} n^3 digits {digits(b, n**3)} middle {middle(b, n)} exterior {exterior(b, n)}")
