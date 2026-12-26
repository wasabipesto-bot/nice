# PR 186 referee B: rectangles in the UNCOVERED range (m > 100H, n < 11H) above the bound, power case B = b^s.
# Family: Y = {0}, X = {x in [B, bB) : b | x^3}; then (xB)^3/(bB^2) = (x^3/b) B, so W(x, 0) = 0 on X.
# At b = c^3: |X| = (b - 1)B/c, ratio m n / (b^(1/3) B) = (c^3 - 1)/c^2.  Exact enumeration where small; at
# c = 1001 (b = 1001^3) a check of W on random members, the count by formula, and the exact range/size tests.
import random

def W(b, B, x, y): return (x * B + y) ** 3 // (b * B * B) % B

def tests(b, B, m, n):
    R = b * B ** 3
    covm = m ** 6 <= 100 ** 6 * R; covn = 11 ** 6 * R <= n ** 6; cov9 = m <= 9 * n
    viol = (m * n) ** 3 > 1000 ** 3 * R
    return covm, covn, cov9, viol

print("exact enumeration, Y = {0}, class W(x,0) = 0 and the largest class of column 0:")
for c in range(2, 8):
    b = c ** 3
    for s in (0, 1, 2):
        B = b ** s
        if (b - 1) * B > 2_000_000: continue
        X0 = [x for x in range(B, b * B) if W(b, B, x, 0) == 0]
        cls = {}
        for x in range(B, b * B): cls[W(b, B, x, 0)] = cls.get(W(b, B, x, 0), 0) + 1
        mbest = max(cls.values())
        print(f"  b={b} s={s} B={B}: |W=0 class|={len(X0)} formula (b-1)B/c={(b - 1) * B // c} "
              f"ratio={len(X0) / (c * B):.3f} (formula {(c ** 3 - 1) / c ** 2:.3f}); largest class {mbest} ratio {mbest / (c * B):.3f}; "
              f"covered(m,n,9n)/violates1000={tests(b, B, len(X0), 1)}")
rng = random.Random(185)
for c in (1000, 1001, 2000):
    b = c ** 3
    for s in (0, 1, 2, 3):
        B = b ** s
        m = (b - 1) * B // c if s >= 1 else b - 1
        # members: multiples of c in [B, bB) (s >= 1); at s = 0 every x in [1, b)
        bad = 0
        for _ in range(2000):
            if s >= 1: x = c * rng.randrange(B // c, b * B // c)
            else: x = rng.randrange(1, b)
            if W(b, B, x, 0) != 0 and s >= 1: bad += 1
        allzero = (s == 0)  # mod 1
        cm, cn, c9, v = tests(b, B, m, 1)
        print(f"  c={c} b=c^3 s={s}: m={m} n=1 ratio={m / (c * B):.3f}; W(x,0)=0 failures on 2000 random members: {bad}"
              f"{' (s=0: W is 0 mod 1)' if allzero else ''}; m<=100H {cm}, n>=11H {cn}, m<=9n {c9}; (mn)^3 > 1000^3 bB^3: {v}")
