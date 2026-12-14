# Referee B: definitional J, K with big integers (for validating endsB.c at small M)
import sys
def badic(A, B, b, n):
    Binv = pow(B, -1, b); out = []
    for _ in range(n):
        d = (A * Binv) % b; out.append(d); A = (A - d * B) // b
    return out
def frac(A, B, b, n):
    out = [None]; r = A % B
    for _ in range(n):
        r *= b; out.append(r // B); r %= B
    return out
def J(x, m):
    b = m + 1; L = -(-b // 5)
    sq = badic(x * x, m * m, b, L); cu = badic(-x ** 3, m ** 3, b, L)
    seen = set()
    for v in range(1, L):
        a, c = sq[v - 1], cu[v - 1]
        if a == c or a in seen or c in seen: return v - 1
        seen.add(a); seen.add(c)
    return L - 1
def K(x, m):
    b = m + 1; L = -(-b // 5)
    sq = frac(x * x, m * m, b, L + 2); cu = frac(x ** 3, m ** 3, b, L + 2)
    z2 = 0
    while sq[z2 + 1] == 0: z2 += 1
    z3 = 0
    while cu[z3 + 1] == 0: z3 += 1
    best = 0
    for u in range(1, L):
        vals = [sq[j] for j in range(z2 + 1, u - 2)] + [cu[j] for j in range(z3 + 1, u - 3)]
        if len(vals) == len(set(vals)): best = u
        else: break
    return max(best, 7)
M = int(sys.argv[1]); m = 3 * M
for x in range(1, m):
    if x % M == 0: continue
    print(x, J(x, m), K(x, m))
