# r4table.py (W2/P1T level 3): independent recomputation of the class bounds of the referee's proof for b = 2p^2
# (REFEREE-P1T3.md 8a). Q = p^2, A = (Q+1)/2 (upper bound for m11, m00). For each class (p-special or not, w1, (x,y))
# the family bound Phi >= alpha*(Q - E) - beta*A (or the o >= 2 forms), then the per-(r0, w1) sums with n10 = n00,
# n01 = n11 (theta). Prints, per prime p, the coefficients of n00 and n01/n11 and whether all are >= 0.
from fractions import Fraction as F
def bounds(p, special):
    Q = p*p; A = F(Q + 1, 2); out = {}
    for w1 in (0, 1, 2):
        ev, od = 4 - w1, w1
        for x in (0, 1):
            for y in (0, 1):
                o = w1 + x + y
                E = (ev if x == 0 else od) + (ev if y == 0 else od)
                if x == y: E += (p if special else 1)
                N = Q - E
                if o == 0: v = 6*N - (12 if special else 10)*A
                elif o == 1: v = 4*N - (6 if special else 8)*A
                elif o in (2, 4): v = 2*N - 2*A
                else: v = 0
                if special and x == y: v = min(v, 0)  # the family may be empty (N = 0)
                out[(w1, x, y)] = v
    return out
def isprime(n): return n > 1 and all(n % d for d in range(2, int(n**0.5) + 1))
first = None
for p in [n for n in range(5, 60) if isprime(n)]:
    ok = True; worst = None
    for special in (False, True):
        bd = bounds(p, special)
        for w1 in (0, 1, 2):
            c00 = bd[(w1, 0, 0)] + bd[(w1, 1, 0)]   # n00 = n10
            c11 = bd[(w1, 0, 1)] + bd[(w1, 1, 1)]   # n01 = n11
            for c in (c00, c11):
                if c < 0: ok = False
                if worst is None or c < worst[0]: worst = (c, special, w1)
    print(f"p={p} Q={p*p} all class sums >= 0: {ok}; smallest coefficient {float(worst[0])} (p-special={worst[1]}, w1={worst[2]})")
