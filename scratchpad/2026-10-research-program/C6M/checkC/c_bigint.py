# Referee C: build n_k from the §1 table independently, check lengths, D(n_k), the five clean strings,
# pre-carry injectivity, and the clean-only count |S0 u C0|.  Usage: python3 c_bigint.py k
import sys, math
def iroot(x, n):
    r = int(round(x ** (1.0/n))) if x < 2**1000 else 1 << (x.bit_length()//n)
    while r**n > x: r -= 1
    while (r+1)**n <= x: r += 1
    return r
def build(k):
    b = 1 << k; p = b-1
    assert k % 2 == 1
    caseA = (k % 4 == 1)
    q = (p-1)//30 if caseA else (p-7)//30
    assert p == 30*q + (1 if caseA else 7)
    L = (b+3)//5
    E = L-3; h = -(-7*p//30)+4; d = p//10-4; M = E-3*h+3*d
    U = iroot(b, 5) if caseA else iroot(b*b, 5)
    inv = lambda x: pow(x % p, p-2, p)
    i2, i8, i4 = inv(2), inv(8), inv(4)
    A = (-3*h*h*i2 + 3*h*i2 - i8) % p
    B = (-3*d*d*i2 - 3*d*i2 - i8) % p
    C = (6*h*d + 3*h*E + E*(E-1)//2 + (M+1)**2*i4) % p
    J = (C+B-2*A-2)*inv(9) % p
    T = ((B-A-1)*inv(3) - J) % p
    K = (3*J+A) % p
    H = h + p*J + p*p*U; tau = d + p*T
    bE = 1 << (k*E)
    assert (bE-1) % p == 0
    n = H*bE + (bE-1)//p + tau
    return dict(b=b, p=p, q=q, L=L, E=E, h=h, d=d, M=M, U=U, J=J, T=T, K=K, n=n, caseA=caseA)
def digits(x, k):
    s = bin(x)[2:]; pad = (-len(s)) % k; s = '0'*pad + s
    return [int(s[i:i+k], 2) for i in range(0, len(s), k)][::-1]   # little-endian
if __name__ == '__main__':
    k = int(sys.argv[1]); P = build(k); n = P['n']; p = P['p']; E = P['E']; h, d, M = P['h'], P['d'], P['M']
    J, T, K = P['J'], P['T'], P['K']
    d2 = digits(n*n, k); d3 = digits(n**3, k)
    print("k", k, "case", "A" if P['caseA'] else "B", "q", P['q'], "L", P['L'], "U", P['U'])
    print("lengths", len(d2), len(d3), "sum", len(d2)+len(d3), "b", P['b'], "inI", len(d2)+len(d3) == P['b'])
    D = len(set(d2) | set(d3)); print("D", D, "3b/4", 3*P['b']/4, "ok", 4*D >= 3*P['b'], "ratio", D/P['b'])
    # clean strings
    mis = 0; S0 = set(); C0 = []; Y = []
    for r in range(0, E-7):
        mis += d2[2*E-1-r] != 2*h+r; mis += d2[E-1-r] != 2*d+E-r
        S0.add(2*h+r); S0.add(2*d+E-r)
    i2 = pow(2, p-2, p)
    for r in range(0, E-11):
        y1 = (3*J+3*h*h+3*h*r+r*(r-1)//2) % p; z1 = 3*h+r
        N = -3*J+3*T+3*h*E+E*(E-1)//2+6*h*d
        y2 = (N-1+M*r-r*(r-1)) % p; z2 = p+M-2*r
        s = r-E; y3 = (3*d*d-3*T-3*d*s+s*(s-1)//2-1) % p; z3 = p-E-3*d+r
        for (y, z, pos) in ((y1, z1, 3*E-1-r), (y2, z2, 2*E-1-r), (y3, z3, E-1-r)):
            dig = y + (1 if y+z >= p else 0)
            mis += d3[pos] != dig; C0.append(dig); Y.append(y)
    # vertex form spot check
    X1 = (0 + 3*h - i2) % p
    assert (K + i2*X1*X1) % p == (3*J+3*h*h) % p
    print("clean-string mismatches", mis, "pre-carry repeats", len(Y)-len(set(Y)))
    print("clean count |S0 u C0|", len(S0 | set(C0)), "|S0|", len(S0))
