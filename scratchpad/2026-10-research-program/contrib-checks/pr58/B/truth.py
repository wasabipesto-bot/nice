# Referee B, PR 58: ground truth for J, K from the definitions by exact big-integer arithmetic (no recurrences shared
# with ends3.c): low digits from A = c^2 * m^-2 mod b^N (pow with modulus b^N), high digits from integer division.
import sys
def ends(x, m):
    b = m + 1; L = -(-b // 5)
    N = L
    BN = b ** N
    A2 = x * x * pow(m * m, -1, BN) % BN
    A3 = (-x ** 3) * pow(m ** 3, -1, BN) % BN
    def digs(A):
        out = []
        for _ in range(N):
            out.append(A % b); A //= b
        return out
    s, c = digs(A2), digs(A3)
    J = L - 1
    seen = set()
    for v in range(L - 1):
        if s[v] == c[v] or s[v] in seen or c[v] in seen:
            J = v; break
        seen.add(s[v]); seen.add(c[v])
    # high: digits after the point of x^2/m^2 and x^3/m^3
    hs = (x * x * b ** (L + 8)) // (m * m)
    hc = (x ** 3 * b ** (L + 8)) // (m ** 3)
    def hd(H):
        d = []
        for _ in range(L + 8):
            d.append(H % b); H //= b
        return d[::-1]  # digit 1,2,... after the point
    S, C = hd(hs), hd(hc)
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    K = L - 1
    seen = set()
    for u in range(1, L):
        hit = False
        if u - 3 >= 1 and u - 3 > z2:
            d = S[u - 4]
            if d in seen: hit = True
            seen.add(d)
        if not hit and u - 4 >= 1 and u - 4 > z3:
            d = C[u - 5]
            if d in seen: hit = True
            seen.add(d)
        if hit:
            K = u - 1; break
    return J, max(K, 7)

if __name__ == "__main__":
    i = int(sys.argv[1]); m = 3 << i
    for x in range(1, m):
        J, K = ends(x, m)
        print("D", x, J, K)
