# referee C: J, K from the definitions of [C12] with big integers (reference for endsC.c), small M only.
import sys
M = int(sys.argv[1]); m = 3*M; b = m + 1; L = -(-b//5)
def badic(A, D, v):
    mod = b**v; N = A*pow(D, -1, mod) % mod
    out = []
    for _ in range(v): out.append(N % b); N //= b
    return out
def real(A, D, j):  # digit j>=1 after point of A/D
    return (A*b**j//D) % b
for x in range(1, m):
    V = L - 1
    sq = badic(x*x, m*m, V); cu = badic(-x**3, m**3, V)
    J = V
    for v in range(1, V+1):
        if len(set(sq[:v] + cu[:v])) < 2*v: J = v-1; break
    rs = [None] + [real(x*x, m*m, j) for j in range(1, V)]
    rc = [None] + [real(x**3, m**3, j) for j in range(1, V)]
    z2 = 0
    while rs[z2+1] == 0: z2 += 1
    z3 = 0
    while rc[z3+1] == 0: z3 += 1
    K = 7
    for u in range(7, V+1):
        s = rs[z2+1:u-2] + rc[z3+1:u-3]
        if len(set(s)) < len(s): K = max(7, u-1); break
    else: K = max(7, V)
    print(x, J, K)
