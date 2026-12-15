"""Auditor: KFeasible 216 k, read literally: exists n with len(n^2)+len(n^3) = 216k and
n^2+n^3 = k*(216*215//2) (mod 215). Exhibits a witness n (a multiple of 215) for k = 1..25. Run: python3 -I feasible216.py"""
import math
b = 216
P = [1]
for _ in range(20000): P.append(P[-1] * b)
def blen(x):  # Niceness.len b x = length of Nat.digits b x (0 for x = 0)
    if x == 0: return 0
    L = max(0, int(x.bit_length() / math.log2(b)) - 2)
    while P[L] <= x: L += 1
    return L
def iroot_ceil(x, e):  # least n with n^e >= x
    n = 1 << ((x.bit_length() + e - 1) // e)
    while True:
        m = ((e - 1) * n + x // n ** (e - 1)) // e
        if m >= n: break
        n = m
    while n ** e >= x and n > 0: n -= 1
    return n + 1
lsum = lambda n: blen(n * n) + blen(n ** 3)
target = lambda k: (k * (b * (b - 1) // 2)) % (b - 1)
print("b(b-1)/2 =", b * (b - 1) // 2, "; target residue mod 215 for k=1..5:", [target(k) for k in range(1, 6)])
out = {}
for k in range(1, 26):
    w = k * b
    if (w - 2) % 5 == 4: out[k] = None; continue   # w % 5 == 1: no class (len sum mod 5 lemma)
    K, i = (w - 2) // 5, (w - 2) % 5
    B = P[K]
    start = [B, iroot_ceil(P[3 * K + 1], 3), iroot_ceil(P[2 * K + 1], 2), iroot_ceil(P[3 * K + 2], 3)][i]
    n = -(-start // 215) * 215
    out[k] = (lsum(n) == w and (n * n + n ** 3) % 215 == target(k), K, i)
print("k: (witness ok, K, i):")
for k, v in out.items(): print(" ", k, v)
