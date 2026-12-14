# Audit content checks for conj12_prime (exact integer arithmetic).
from fractions import Fraction
import sys, functools
print = functools.partial(print, flush=True)

def isprime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d//=2; s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a,d,n)
        if x in (1,n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

def digits(b, n):  # Mathlib Nat.digits for b >= 2: LSB first, no leading zeros, [] for 0
    out = []
    while n: out.append(n % b); n //= b
    return out

def nice(b, n):
    w = digits(b, n*n) + digits(b, n**3)
    return sorted(w) == list(range(b))

# (1) Nice is satisfiable as a definition: b=10, n=69, and it is a two-run number.
print("Nice 10 69:", nice(10,69), "digits:", digits(10,69), "= [9]*1+[6]*1 (c=9,a=6)")

# (2) small bases with b-1 prime: exhaustive two-run nice numbers (u,v>=1, a!=c, a!=0), all lengths L
#     such that 2L-1+3L-2 <= b <= 2L+3L, i.e. every L allowed by lengths.
for b in range(3, 64):
    if not isprime(b-1): continue
    found = []
    for L in range(2, b):
        if not (5*L-3 <= b <= 5*L): continue
        for u in range(1, L):
            v = L-u
            for a in range(1,b):
                for c in range(b):
                    if a == c: continue
                    n = sum(c*b**i for i in range(v)) + sum(a*b**(v+i) for i in range(u))
                    if nice(b, n): found.append((n,a,c,u,v))
    print(f"b={b} (m={b-1} prime): two-run nice = {found}")

# (3) threshold: least b >= 2^24 with b-1 prime, and least such with b % 5 != 1 (Admissible length part;
#     b-1 odd prime -> b even -> b % 4 != 3 automatically)
B = 2**24
b0 = next(b for b in range(B, B+10**4) if isprime(b-1))
b1 = next(b for b in range(B, B+10**4) if isprime(b-1) and b % 5 != 1)
print("least b>=2^24 with b-1 prime:", b0, "b%5=", b0%5, "b%4=", b0%4)
print("least such with b%5!=1:", b1, "b%5=", b1%5, "b%4=", b1%4)

# (4) at b=b1: a two-run n satisfying every hypothesis and the two cheap necessary conditions for Nice
#     (len(n^2)+len(n^3)=b and the digit-sum congruence), so Nice is not excluded by them.
b = b1; m = b-1
L = (b + 3)//5   # rootLen
def lens(a, c, u, v):
    # r = n / b^(L-1) exactly, n = a(b^L - b^v)/(b-1) + c(b^v-1)/(b-1); r in [1,b)
    # len(n^k) = k(L-1) + 1 + #{j : r^k >= b^j, j>=1}; decide using bounds on r (exact Fractions, truncated)
    main = Fraction(a*b, m)
    # correction = [(c-a) b^v - c]/(m b^(L-1)) ; |correction| <= b * b^(v-L+1)/m ... bound
    # |corr| <= b^(2-u)/m; for u >= 4 this is < 1/m^2, used as the (valid, larger) bound
    err = Fraction(1, m*m) if u >= 4 else Fraction(b**2, m * b**u)
    lo, hi = main - err, main + err
    res = []
    for k in (2,3):
        jl = sum(1 for j in range(1,k) if lo**k >= b**j)
        jh = sum(1 for j in range(1,k) if hi**k >= b**j)
        if jl != jh: return None
        res.append(k*(L-1) + 1 + jl)
    return tuple(res)
found = 0
for u in (L//2, L-1, 2):
    v = L-u
    for c in range(0, 5000):
        for s in (0, m-1):                     # need s^2 (1+s) = 0 mod m (m prime): s = 0 or -1
            a = (s - v*c) * pow(u, -1, m) % m  # n = u a + v c (mod m)
            if a < 2 or a == c or a >= b: continue
            ls = lens(a, c, u, v)
            if ls is None or ls[0]+ls[1] != b: continue
            assert (s*s + s**3) % m == (b*(b-1)//2) % m
            print(f"b={b}: u={u} v={v} a={a} c={c} len(n^2),len(n^3)={ls} sum={sum(ls)}=b; n = s = {s} mod m, digit-sum condition holds", flush=True)
            found += 1
            break
        if found: break
    if found: break
if not found: print("no example found in the small search")
