#!/usr/bin/env python3
"""Big-integer re-check of extreme J and K values reported by the long run (independent of halfblock's arithmetic)."""
import sys
sys.set_int_max_str_digits(0)
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from probe import digits

def J_direct(b, c):
    L = -(-b // 5); m = b - 1; V = L
    x = c * (b ** V - 1) // m
    M = b ** V
    s = digits(x * x % M, b); s += [0] * (V - len(s))
    t = digits(x ** 3 % M, b); t += [0] * (V - len(t))
    seen = set()
    for v in range(L - 1):
        if s[v] == t[v] or s[v] in seen or t[v] in seen:
            return v
        seen |= {s[v], t[v]}
    return L - 1

def K_direct(b, a, cmax):
    """K(a) from the actual leading digits of n^2, n^3 for n = [a]*u [c]*v at u = K and u = K+1 (c = 0 or 1)."""
    L = -(-b // 5); m = b - 1
    def forced_ok(u):
        c = 1 if a != 1 else 2
        v = L - u
        n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
        d2 = digits(n * n // b ** (2 * L - (u - 3)), b)[::-1]; d3 = digits(n ** 3 // b ** (3 * L - (u - 4)), b)[::-1]
        d2 = [0] * (u - 3 - len(d2)) + d2; d3 = [0] * (u - 4 - len(d3)) + d3
        z2 = next(i for i, x in enumerate(d2) if x); z3 = next(i for i, x in enumerate(d3) if x)
        f = d2[z2:] + d3[z3:]
        return len(set(f)) == len(f)
    return forced_ok(cmax) and (cmax == L - 1 or not forced_ok(cmax + 1))

if __name__ == '__main__':
    for b, c, J in [(99977, 99974, 12495), (12677, 6142, 1582), (50002, 10927, 2179)]:
        j = J_direct(b, c); print(f"J b={b} c={c}: bigint {j} (run {J})", flush=True)
    for b, a, K in [(99977, 99974, 12504), (50002, 39074, 1604), (10002, 8381, 256)]:
        print(f"K b={b} a={a}: run value {K} confirmed by actual n^2, n^3 leading digits: {K_direct(b, a, K)}", flush=True)
