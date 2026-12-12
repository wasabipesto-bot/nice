"""T4 (round-3 turn 2): (10) F(t) = (2 - |t| + sin(pi|t|)/pi)/4 is the Fourier transform of f(z) = sinc(2z)^2/(1 - 4z^2)
(numerical integral), F >= 0, F(0) = 1/2, sum_j F(z + j) = 1;
(16) median-split square distribution: sum_h F(h/b)|V(h)| <= b/sqrt(|I||J|) <= 2b/T;
(23) subgroup bound: sum_{h != 0, n | h} F(h/b)|V(h)| <= M(D) for D | m/d, k = dD, n = m/k (real digits x, random shifts)."""
import math, cmath, random, sys
from math import gcd
random.seed(int(sys.argv[1])); cases = int(sys.argv[2])
def F(t):
    a = abs(t)
    return (2 - a + math.sin(math.pi*a)/math.pi)/4 if a <= 2 else 0.0
def f(z):
    if abs(z) < 1e-12: return 1.0
    if abs(abs(z)-0.5) < 1e-12: return 0.0   # limit value at |z| = 1/2
    s = math.sin(2*math.pi*z)/(2*math.pi*z)
    return s*s/(1-4*z*z)
# (10) by numerical integration (Simpson on [-200, 200], tail |f| < 1/(z^4) small)
def Fnum(t, Z=200.0, N=400000):
    h = 2*Z/N; tot = 0.0
    for i in range(N+1):
        z = -Z + i*h; w = 1 if i in (0, N) else (4 if i % 2 else 2)
        tot += w*f(z)*math.cos(2*math.pi*t*z)
    return tot*h/3
errs = [abs(Fnum(t) - F(t)) for t in (0, 0.3, 0.77, 1.0, 1.5, 1.9, 2.3)]
print("(10) max |F_numeric - F_formula| over 7 points:", max(errs))
print("(9) min F on grid:", min(F(i/500) for i in range(1001)), "F(0) =", F(0), "; max |sum_j F(z+j) - 1|:", max(abs(sum(F(z/97 + j) for j in range(-3, 4)) - 1) for z in range(97)))
w16 = 0; w23 = 0; n23 = 0
for _ in range(cases):
    m = random.randint(3000, 4000); b = m+1
    while True:
        x = random.randint(2, m-1); s = x*x % m; g = gcd(s, m); dd = gcd(x**3, m)
        if (m//g + 1)//2 >= 20: break
    T = random.randint(20, min(300, (m//g + 1)//2))
    l0 = random.randint(0, m-1)
    a = [(l0 + i*s) % m for i in range(T)]; bb = [(j*s) % m for j in range(T)]
    ma, mb = sorted(a)[T//2], sorted(bb)[T//2]
    if ma >= mb: I = [v for v in a if v >= ma]; Jl = [v for v in bb if v <= mb]
    else: I = [v for v in a if v <= ma]; Jl = [v for v in bb if v >= mb]
    roots = [cmath.exp(-2j*math.pi*i/b) for i in range(b)]
    def P(h, L): return sum(roots[(h*v) % b] for v in L)/len(L)
    Vabs = {}
    for h in range(-2*b, 2*b+1):
        if F(h/b) > 0: Vabs[h] = abs(P(h, I))*abs(P(-h, Jl))
    tot = sum(F(h/b)*v for h, v in Vabs.items())
    w16 = max(w16, tot/(b/math.sqrt(len(I)*len(Jl))))
    for D in [D for D in range(1, m//dd + 1) if (m//dd) % D == 0][:40]:
        k = dd*D; n = m//k
        cg = 3 if g == 1 else 1
        MD = 2*b*k/(m*T)*cg*(1 + ((T-1)*g)//k) - 0.5
        lhs = sum(F(h/b)*v for h, v in Vabs.items() if h != 0 and h % n == 0)
        n23 += 1
        if MD > 0: w23 = max(w23, lhs/MD)
        elif lhs > 1e-9: w23 = max(w23, float('inf'))
print(f"cases {cases}: max (16) ratio = {w16:.10f} (claim <= 1); (23) tests {n23}: max lhs/M(D) = {w23:.4f} (claim <= 1)")
