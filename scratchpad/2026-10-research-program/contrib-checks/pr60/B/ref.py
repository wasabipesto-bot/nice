# referee B, PR 60: J(x), K(x) from the definitions with big integers (b-adic inverse, long division).
# usage: python3 -I ref.py m  -> prints "x J K" for 0<x<m, to compare with `ends m 0`.
import sys
m = int(sys.argv[1]); b = m + 1; L = -(-b // 5); T = L + 2
P = b ** T
inv2 = pow(m * m, -1, P); inv3 = pow(m ** 3, -1, P)
def digits_low(N):
    out = []
    for _ in range(T):
        out.append(N % b); N //= b
    return out
def digits_high(num, den):  # digits 1..T after the point of num/den
    r = num % den; out = []
    for _ in range(T):
        r *= b; out.append(r // den); r %= den
    return out
for x in range(1, m):
    sq = digits_low(x * x * inv2 % P); cu = digits_low((-x ** 3) * inv3 % P)
    J = 0
    for v in range(1, L):
        vals = sq[:v] + cu[:v]
        if len(set(vals)) < 2 * v: break
        J = v
    hs = digits_high(x * x, m * m); hc = digits_high(x ** 3, m ** 3)
    z2 = next(i for i, d in enumerate(hs) if d); z3 = next(i for i, d in enumerate(hc) if d)
    K = 0
    for u in range(1, L):
        vals = hs[z2:max(u - 3, 0)] + hc[z3:max(u - 4, 0)]   # 1-based digits z2+1..u-3 and z3+1..u-4
        if len(set(vals)) < len(vals): break
        K = u
    print(x, J, max(K, 7))
