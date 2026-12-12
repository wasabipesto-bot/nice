"""J, K (C12 definitions) copied from cls4.py."""
def Jfull(b, c, L):
    c2 = c * c; c3 = c2 * c; k2 = k3 = 0; seen = set(); v = 0
    for j in range(L - 1):
        t = c2 * (j + 1) + k2; s = t % b; k2 = t // b
        t = c3 * ((j + 1) * (j + 2) // 2) + k3; q = t % b; k3 = t // b
        if s == q or s in seen or q in seen: break
        seen.add(s); seen.add(q); v = j + 1
    return v
def Kfull(b, a, L):
    m = b - 1
    if a == m: return min(2, L - 1)
    if L - 1 < 8: return L - 1
    m2 = m * m; m3 = m2 * m; r2, r3 = a * a, a ** 3; S = []; C = []
    def n2():
        nonlocal r2
        r2 *= b; S.append(r2 // m2); r2 %= m2
    def n3():
        nonlocal r3
        r3 *= b; C.append(r3 // m3); r3 %= m3
    for _ in range(5): n2()
    for _ in range(4): n3()
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    vals = S[z2:5] + C[z3:4]
    if len(vals) != len(set(vals)): return 7
    seen = set(vals); u = 8
    while u < L - 1:
        n2(); n3(); d1 = S[u - 3]; d2 = C[u - 4]
        if d1 in seen or d2 in seen or d1 == d2: break
        seen.add(d1); seen.add(d2); u += 1
    return u
