# brute-force KFeasible for small kb, to validate feas.py
import sys
sys.path.insert(0, '.')
def ln(b, x):
    c = 0
    while x: x //= b; c += 1
    return c
out = []
for b in range(2, 13):
    p = b - 1
    for k in range(1, 40):
        S = k * b
        if S > 22: break
        T = (k * (b * (b - 1) // 2)) % p if p > 1 else 0
        f = False
        n = 1
        while ln(b, n * n) + ln(b, n ** 3) <= S:
            if ln(b, n * n) + ln(b, n ** 3) == S and (p == 1 or (n * n + n ** 3 - T) % p == 0):
                f = True; break
            n += 1
        out.append((b, k, f))
print(out)
