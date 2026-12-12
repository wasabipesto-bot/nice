import sys, math
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2')
from lib2 import J_of, K_of
def cls(x, m):
    g = math.gcd(x * x, m); out = []
    for q in (1, 2, 3, 4):
        t = q * x ** 3 % m
        if t > m // 2: t -= m
        out.append((q, t))
    return g, min(out, key=lambda z: abs(z[1]))
for b, a, c, u, v in ((1102, 35, 72, 73, 148), (1102, 558, 72, 76, 145), (14644, 1515, 3648, 1554, 1375), (99532, 29721, 81291, 9911, 9996)):
    m = b - 1; L = -(-b // 5)
    K = K_of(a, b, L)[0]; J = J_of(c, b, L)
    print(b, "m=%d" % m, "a=%d %s K=%d" % (a, cls(a, m), K), "c=%d %s J=%d" % (c, cls(c, m), J), "L=%d u+v=%d" % (L, u + v), "end-passing:", K + J >= L and u <= K and v <= J)
