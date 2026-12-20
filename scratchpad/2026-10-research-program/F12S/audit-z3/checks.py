"""Small exact checks for AUDIT-STATEMENTS-C55.md (standard library only)."""
from math import gcd, isqrt
from fractions import Fraction as F

def cdiv(p, q): return -(-p // q)
print("== 1. numerals")
M = 9 * 10**12
print("9*7000*10560^2 =", 9*7000*10560**2, "< M:", 9*7000*10560**2 < M)
Hmax = max(H for H in range(1, 20000) if 63000*H*H <= M)
print("largest H with 63000 H^2 <= M:", Hmax)
print("min over 7<=H<=10560 of floor(M/(9H))/(7000H) >= 1:", min(F(M//(9*H), 7000*H) for H in range(7, 10561)) >= 1)
print("7*2^40 =", 7*2**40, "< M <=", 7*2**41, ":", 7*2**40 < M <= 7*2**41)
print("9*2^39 =", 9*2**39, "< M <", 9*2**40)
# XII16 constants: classes (g,Q,|tau|)
cls15 = [(2,1,8),(2,4,4),(3,1,9),(4,1,8),(4,1,16),(4,2,16),(5,1,25),(6,1,36),(7,1,49),(8,1,64),
         (9,1,27),(9,1,54),(9,2,27),(9,2,54),(9,3,27)]
Hs = {}
for g, Q, T in cls15:
    r0 = 4*T + 1; Nmin = 2*(4*T + 2)**2; c1 = F(6*r0*Q, g); Hstar = 660*F(r0*Q, g) + 60
    Hss = max(cdiv(Nmin, g) - 1, int(11*c1 + F(6, 10)))
    Hs[(g, Q, T)] = (Hstar, Hss)
    print(f"  ({g};{Q};{T}) H* = {float(Hstar):.1f}  H** = {Hss}")
Hstmax = max(h for h, _ in Hs.values())
print("max H* =", float(Hstmax), " 10*H*^2 =", float(10*Hstmax**2), "< 1.02e10:", 10*Hstmax**2 < F(102*10**8))
print("1.02e10/31887 =", 102*10**8 // 31887, "> 110")

print("== 2. TabL rows that contain 9*2^e and 7*2^e (e small), m6 = 1 or 7")
def v(p, n):
    k = 0
    while n % p == 0: n //= p; k += 1
    return k
def m6(m):
    a = m // 2**v(2, m); return a // 3**v(3, a)
def isprime(n):
    if n < 2: return False
    i = 2
    while i*i <= n:
        if n % i == 0: return False
        i += 1
    return True
def isGP(G, m): return m % G == 0 and isprime(m // G)
def isGPow2(G, m): return m % G == 0 and (m // G) & (m // G - 1) == 0
def pow3W(m, B, c):
    f = v(3, m); W = m // 3**f
    return W <= B and c(f, W)
def tabL(g, Q, T, m):
    k = (g, Q, T); out = []
    if k == (3,1,9) and (isGP(3,m) or isGPow2(3,m)): out.append(k)
    if k == (4,1,8) and (isGP(4,m) or isGP(8,m) or (m & (m-1)) == 0): out.append(k)
    if k == (4,1,16) and isGP(4,m): out.append(k)
    if k == (4,2,16):
        e = v(2, m); H = m >> e
        if isGP(4,m) or isGP(8,m) or (e >= 4 and H <= 2177): out.append(k)
    if k == (7,1,49) and isGPow2(7,m): out.append(k)
    if k in ((9,1,27),(9,3,27)) and (isGPow2(9,m) or pow3W(m,2688,lambda f,W: f>=3)): out.append(k)
    if k == (9,1,54) and pow3W(m,10560,lambda f,W: W%4==0 or (W%2==1 and f>=3)): out.append(k)
    if k == (9,2,27):
        e, f = v(2,m), v(3,m); H = m // (2**e*3**f)
        if isGP(9,m) or (f >= 2 and (e,f) != (0,2) and H <= 2688): out.append(k)
    if k == (9,2,54) and (isGP(9,m) or pow3W(m,10560,lambda f,W: W%4==0 or (W%2==1 and f>=3))): out.append(k)
    return out
eleven = [c for c in cls15 if c[0] in (3,4,7,8,9)]
for m in (9*2**5, 9*2**1, 7*2**6):
    print(f"  m = {m} (m6 = {m6(m)}): rows", [c for c in eleven if tabL(*c, m)])
# every non-GP cell has m6 <= 10560 (support for tab_big), over Adm m <= 2e6
bad = 0
for m in range(1, 300000):
    if m % 5 == 0 or m % 4 == 2: continue
    if m6(m) <= 10560: continue
    for c in eleven:
        if tabL(*c, m) and not any(isGP(G, m) for G in (3,4,8,9)): bad += 1
print("  Adm m < 3e5 with m6 > 10560 in a non-GP cell:", bad)

print("== 3. Hit.lean `classes` at the use: g = 9 forces 3 | x, and m even forces x odd (m <= 3000)")
bad = 0; n = 0
for m in range(9, 3001, 9):
    for x in range(1, m):
        if gcd(m, x*x) != 9: continue
        X = x**3
        for Q, T in ((1,27),(1,54),(2,27),(2,54),(3,27)):
            if (Q*X - T) % (9*m) == 0 or (Q*X + T) % (9*m) == 0:
                n += 1
                if x % 3 or (m % 2 == 0 and x % 2 == 0): bad += 1
print("  relations:", n, "violations:", bad)

print("== 4. (4;2;16) relations with A even are (4;1;8) relations; their ends at small Adm m")
def ends(m, x):
    b = m + 1; L = cdiv(b, 5); mod = b**(L - 1)
    y = x*x*pow(m*m, -1, mod) % mod; z = -x**3*pow(m**3, -1, mod) % mod
    seen = set(); J = 0
    for _ in range(L - 1):
        dy, y = y % b, y // b; dz, z = z % b, z // b
        if dy in seen or dz in seen or dy == dz: break
        seen |= {dy, dz}; J += 1
    def frac(p, q, n):
        r, out = p, []
        for _ in range(n): r *= b; out.append(r // q); r %= q
        return out
    def lead0(p, q): return 0 if q <= b*p else (1 if q <= b*b*p else 2)
    s2, s3 = frac(x*x, m*m, L + 2), frac(x**3, m**3, L + 2)
    l2, l3 = lead0(x*x, m*m), lead0(x**3, m**3)
    K = 7
    for u in range(1, L):
        lst = [s2[j-1] for j in range(l2+1, u-2)] + [s3[j-1] for j in range(l3+1, u-3)]
        if len(set(lst)) == len(lst): K = max(K, u)
        else: break
    return J, K
for m in [2**e for e in range(8, 14)] + [16*7*k for k in (1, 3, 9)] + [32*11, 64*13*3]:
    if m % 5 == 0 or m % 4 == 2: continue
    bar = cdiv(m, 10); ev = od = 0; evlong = odlong = 0; evmax = odmax = 0.0
    for x in range(1, m):
        if gcd(m, x*x) != 4: continue
        X = x**3
        for s in (1, -1):
            if (2*X - 16*s) % (4*m): continue
            A = (2*X - 16*s) // (4*m)
            J, K = ends(m, x); r = max(J, K) / m; lg = J >= bar or K >= bar
            if A % 2 == 0: ev += 1; evlong += lg; evmax = max(evmax, r)
            else: od += 1; odlong += lg; odmax = max(odmax, r)
    print(f"  m = {m}: A even {ev} digits, {evlong} long, max end/m {evmax:.4f}; A odd {od}, {odlong} long, max {odmax:.4f}")
