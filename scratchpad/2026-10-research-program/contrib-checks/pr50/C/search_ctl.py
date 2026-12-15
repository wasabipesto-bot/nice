# Referee C, PR 50: exact exhaustive search for nice two-run words n = [a]^u [c]^v in base b = 4*3^j + 1,
# all digit pairs a != c (a >= 1), all splits u + v = L = ceil(b/5) (both orientations are covered by the
# ordered pair).  Filter: digit sum (n^2 + n^3 = m(m+1)/2 mod m, n = u a + v c mod m), solved as a linear
# congruence in u; every survivor is checked in full with big integers.  Standard library only.
import sys, math
j = int(sys.argv[1])
m = int(sys.argv[2]) if len(sys.argv) > 2 else 4*3**j; b = m+1; L = -(-b//5)
R = (m*(m+1)//2) % m
G = [r for r in range(m) if (r*r*(r+1)) % m == R]
surv = 0; nice = []
def full(a, c, u, v):
    n = a*(b**u - 1)//m*b**v + c*(b**v - 1)//m
    seen = bytearray(b); cnt = 0
    for N in (n*n, n**3):
        while N:
            N, d = divmod(N, b)
            if seen[d]: return False
            seen[d] = 1; cnt += 1
    return cnt == b
for a in range(1, m+1):
    for c in range(0, m+1):
        if a == c: continue
        k = (a - c) % m; g = math.gcd(k, m); mg = m//g
        inv = pow(k//g, -1, mg) if mg > 1 else 0
        for rho in G:
            rhs = (rho - L*c) % m
            if rhs % g: continue
            u0 = ((rhs//g) * inv) % mg if mg > 1 else 0
            u = u0 if u0 >= 1 else u0 + mg
            while u <= L-1:
                surv += 1
                if full(a, c, u, L-u):
                    nice.append((a, c, u, L-u))
                u += mg
print(f'j={j} b={b} L={L} |G|={len(G)} digit-sum survivors={surv} nice two-run words={nice}')
