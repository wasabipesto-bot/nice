def badic(num, den, b, K):
    v = num * pow(den, -1, b**K) % b**K
    return [(v // b**i) % b for i in range(K)]
def J(c, m):
    b = m + 1; L = -(-b // 5)
    sq = badic(c*c, m*m, b, L); cu = badic(-c**3, m**3, b, L)
    seen = set(); v = 0
    for i in range(L - 1):
        if sq[i] in seen: break
        seen.add(sq[i])
        if cu[i] in seen: break
        seen.add(cu[i]); v = i + 1
    return v
for first, x in [(1005, 100), (1005, 1002)]:
    for m in (first, first - 1):
        try: print(first, x, "as m=", m, "J=", J(x, m))
        except Exception as e: print(m, e)
