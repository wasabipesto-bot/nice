import sys
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2')
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2b')
from lib2 import J_of, K_of
from dc import to_digits
# verify an example of (high m-2, low m/2 +- 2) end-passing by an actual word: forced high digits / low digits real
for b in map(int, sys.argv[1:]):
    m = b - 1; L = -(-b // 5)
    for c in (m // 2 - 2, m // 2 + 2):
        a = m - 2
        K = K_of(a, b, L)[0]; J = J_of(c, b, L)
        if K + J >= L:
            u = max(1, L - J); v = L - u
            n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
            d2 = to_digits(n * n, b); d3 = to_digits(n ** 3, b)
            low = d2[:v] + d3[:v]
            hi2 = d2[::-1][1:u - 3] if len(d2) == 2 * L else d2[::-1][:u - 4]
            print(b, "a=m-2 c=", c, "K(a)=%d J(c)=%d L=%d u=%d v=%d" % (K, J, L, u, v), "low 2v digits distinct:", len(set(low)) == 2 * v)
