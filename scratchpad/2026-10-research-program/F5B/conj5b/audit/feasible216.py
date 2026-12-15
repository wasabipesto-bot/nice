"""Auditor: KFeasible 216 k, read literally: exists n with len(n^2)+len(n^3) = 216k and
n^2+n^3 = k*(216*215//2) (mod 215). Exhibits a witness n (a multiple of 215) for k = 1..40. Run: python3 -I feasible216.py"""
b = 216
def blen(x):  # Niceness.len: number of base-b digits, len 0 = 0
    L, p = 0, 1
    while p <= x: p *= b; L += 1
    return L
def lsum(n): return blen(n * n) + blen(n ** 3)
target = lambda k: (k * (b * (b - 1) // 2)) % (b - 1)
print("k*(b(b-1)/2) mod (b-1) for k=1..5:", [target(k) for k in range(1, 6)], " (b(b-1)/2 =", b * (b - 1) // 2, ")")
res = {}
for k in range(1, 41):
    w = k * b
    lo, hi = 0, 1
    while lsum(hi) < w: hi *= 2
    while lo < hi:  # least n with lsum(n) >= w (lsum is monotone)
        mid = (lo + hi) // 2
        if lsum(mid) >= w: hi = mid
        else: lo = mid + 1
    n = -(-lo // 215) * 215
    ok = lsum(n) == w and (n * n + n ** 3) % (b - 1) == target(k)
    res[k] = ok
print("feasible (witness = least multiple of 215 in the class) for k:", [k for k in res if res[k]])
print("no such witness for k:", [k for k in res if not res[k]], " (k % 5 == 1 means 216k % 5 == 1, the excluded class)")
