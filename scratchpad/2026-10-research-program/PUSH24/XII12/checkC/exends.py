# Reading C: exact J and K from the definitions of §0 (big-integer expansions only, no closed forms).
# usage: python3 exends.py Mlo Mhi   -> one line per class digit: M x' t J K U flagJ flagK
import sys

def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def to_digits_low(Y, b, n):  # n low base-b digits of Y (divide and conquer)
    if n <= 64:
        out = []
        for _ in range(n): Y, d = divmod(Y, b); out.append(d)
        return out
    h = n // 2; hi, lo = divmod(Y, b**h)
    return to_digits_low(lo, b, h) + to_digits_low(hi, b, n - h)

def J_K(M, xp):
    m = 3 * M; b = m + 1; L = -(-b // 5); x = 3 * xp
    n = L + 2
    mod = b**n
    # b-adic: x^2/m^2 and -x^3/m^3
    s_d = to_digits_low(x * x * pow(m * m, -1, mod) % mod, b, n)
    q_d = to_digits_low((-x**3) * pow(m**3, -1, mod) % mod, b, n)
    seen = set(); J = L - 1
    for j in range(0, L - 1):
        sj, qj = s_d[j], q_d[j]
        if sj == qj or sj in seen or qj in seen: J = j; break
        seen.add(sj); seen.add(qj)
    # real: digits after the point of x^2/m^2, x^3/m^3: floor(Z*b^n/den), top n digits
    Sd = to_digits_low(x * x * mod // (m * m), b, n)[::-1]   # index 0 = first after point
    Cd = to_digits_low(x**3 * mod // m**3, b, n)[::-1]
    z2 = 0
    while Sd[z2] == 0: z2 += 1
    z3 = 0
    while Cd[z3] == 0: z3 += 1
    # forced at u: S_i z2<=i<=u-4, C_i z3<=i<=u-5; literal "largest u <= L-1 with distinct" (check monotone too)
    K = 7; seen = set(); ok = True
    Sinc = list(range(z2, 8 - 4 + 1)); Cinc = list(range(z3, 8 - 5 + 1))
    for i in Sinc:
        if Sd[i] in seen: ok = False
        seen.add(Sd[i])
    for i in Cinc:
        if Cd[i] in seen: ok = False
        seen.add(Cd[i])
    if ok:
        K = 8
        for u in range(9, L):
            new = []
            if u - 4 >= z2: new.append(Sd[u - 4])
            if u - 5 >= z3: new.append(Cd[u - 5])
            bad = False
            for d in new:
                if d in seen: bad = True
                seen.add(d)
            if bad: break
            K = u
    return J, K, L, z2, z3

if __name__ == "__main__":
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    for M in range(lo, hi):
        if M < 5 or not isprime(M): continue
        m = 3 * M; U = -(-39 * M // 100); L = -(-(m + 1) // 5)
        cls = [(xp, t) for xp in range(1, M) for t in (1, -1) if (3 * xp**3 - t) % M == 0]
        if not cls: print("Z", M); continue
        for xp, t in cls:
            J, K, L, z2, z3 = J_K(M, xp)
            print("E", M, xp, t, J, K, U, int(J >= U), int(K >= U), "%.5f" % (max(J, K) / m), z2, z3, flush=True)
