"""Reading C of XII8: exact small-case tests (own code). Run on ivory, < 5 s."""
import math, random, cmath, sys
random.seed(20261215)
PI = math.pi
def e(z): return cmath.exp(2j*PI*z)
def sinc(x): return 1.0 if x == 0 else math.sin(PI*x)/(PI*x)
def f(z):
    if abs(abs(z)-0.5) < 1e-12: return 0.0
    return sinc(2*z)**2/(1-4*z*z)
def F(t):
    t = abs(t)
    return 0.0 if t >= 2 else (2-t+math.sin(PI*t)/PI)/4
def DT(T, z):
    s = math.sin(PI*z)
    if abs(s) < 1e-15: return 1.0
    return (math.sin(PI*T*z)/(T*s))**2

out = []
# --- F = fhat (numerical Fourier transform of f) at a few t
def fhat(t, R=400.0, N=400000):
    h = 2*R/N; s = 0.0
    for i in range(N+1):
        z = -R + i*h; wgt = 0.5 if i in (0, N) else 1.0
        s += wgt*f(z)*math.cos(2*PI*t*z)
    return s*h
for t in (0.0, 0.5, 1.3, 1.9, 2.5):
    out.append("F vs fhat t=%.2f: %.6f %.6f" % (t, F(t), fhat(t, R=200.0, N=80000)))
# F(2-s) <= pi^2 s^3/24 ; |F'|<=1/2 ; f<=0 for |z|>=1/2
ok = all(F(2-s) <= PI**2*s**3/24 + 1e-15 for s in [i/1000 for i in range(1, 1001)])
ok2 = all(abs(F(i/1000+1e-6)-F(i/1000)) <= 0.5e-6+1e-12 for i in range(0, 2000))
ok3 = all(f(0.5+i/97) <= 1e-15 for i in range(0, 2000))
out.append("F tail bound %s, |F'|<=1/2 %s, f<=0 off [-1/2,1/2] %s" % (ok, ok2, ok3))

# --- exponents and coefficients (own derivation by polynomial multiplication)
def expansion(a, c, u, v, p):
    L = u+v
    terms = {L: a, v: c-a, 0: -c}
    cur = {0: 1}
    for _ in range(p):
        nxt = {}
        for e1, z1 in cur.items():
            for e2, z2 in terms.items():
                nxt[e1+e2] = nxt.get(e1+e2, 0)+z1*z2
        cur = nxt
    return {k: z for k, z in cur.items()}
def word(a, c, u, v, b): return sum(a*b**(v+i) for i in range(u)) + sum(c*b**i for i in range(v))
def digit(N, k, b): return (N // b**k) % b
def rho(Z, k, m, p):
    s = sum(z*pow(m+1, ex-k-1) for ex, z in Z.items() if ex > k)
    return s % m**p

# Lemma 1, 2, 3 on random words
bad1 = n1 = 0; bad2 = 0; bad3 = 0; badX = 0; nX = 0
for trial in range(250):
    b = random.randint(8, 60); m = b-1
    L = -(-b//5)
    if L < 2: continue
    u = random.randint(1, L-1); v = L-u
    a = random.randint(1, m); c = random.randint(0, m)
    if a == c: continue
    n = word(a, c, u, v, b)
    assert m*n == a*b**L+(c-a)*b**v-c
    for p in (2, 3):
        Z = expansion(a, c, u, v, p)
        assert sum(Z.values()) == 0
        N = n**p
        exps = sorted(ex for ex, z in Z.items() if z != 0) if False else sorted(Z)
        for k in range(p*L):
            es = max(ex for ex in Z if ex <= k)
            r = rho(Z, k, m, p)
            if r != 0 and k-es >= p+1:
                n1 += 1
                if (b*r)//m**p != digit(N, k, b): bad1 += 1
                # congruence of Lemma 1
                r2 = sum(z*(1+(ex-k-1)*m+math.comb(ex-k-1, 2)*m*m) for ex, z in Z.items() if ex > k) % m**p
                if r2 != r: bad1 += 1
    # Lemma 2 (top run if u>=v, low run otherwise), Lemma 2(a),(b)
    Z2 = expansion(a, c, u, v, 2); N2 = n*n
    rng = range(L+v+3, 2*L-1) if u >= v else range(3, v)
    for k in rng:
        sig = sum(z for ex, z in Z2.items() if ex > k)
        if sig % m == 0: break
        S1 = sum(ex*z for ex, z in Z2.items() if ex > k)
        B = sig % m; s1 = (sig-B)//m
        Nk = (s1+S1-(k+1)*sig) % m
        y = Nk+(1 if Nk+B >= m else 0)
        l = (Nk+B) % m
        if y != digit(N2, k, b) or (y-(-B+l)) % b != 0: bad2 += 1
    # Lemma 3(d): segments and X
    Z3 = expansion(a, c, u, v, 3)
    X1 = 3*a*c*c-2*c**3; X5 = a**3+3*a*c*c-6*a*a*c; X7 = 3*a*a*c-2*a**3; X3 = c**3-6*a*c*c+3*a*a*c
    segs = [(v, 2*v, X1), (L+v, L+2*v, X5), (2*L, 2*L+v, X7)] if u >= v else \
           [(v, L, X1), (2*v, L+v, X3), (L+2*v, 2*L+v, X7)]
    for lo, hi, X in segs:
        nX += 1
        if any(lo < ex < hi for ex, z in Z3.items() if z != 0): badX += 1
        if sum(z for ex, z in Z3.items() if ex > lo) != X: badX += 1
        if hi-lo != min(u, v): badX += 1
out.append("Lemma1: %d digits, %d failures; Lemma2 failures %d; Lemma3(d): %d segments, %d failures" % (n1, bad1, bad2, nX, badX))

# --- Lemma 4 random
worst = 0
for trial in range(300):
    r = random.randint(1, 60); T = random.randint(1, r)
    aa = random.randint(1, 5*r)
    if math.gcd(aa, r) != 1: continue
    be = random.random(); ga = random.random(); k0 = random.randint(-50, 50)
    s = sum((T-abs(k))/T**2*e(aa/r*math.comb(k0+k, 2) if k0+k >= 0 else aa/r*((k0+k)*(k0+k-1)//2)+be*(k0+k)+ga) for k in range(-T+1, T))
    # note: comb for negative handled via formula
    s = sum((T-abs(k))/T**2*e(aa/r*((k0+k)*(k0+k-1)//2)+be*(k0+k)+ga) for k in range(-T+1, T))
    worst = max(worst, abs(s)/(math.sqrt(r)/T))
out.append("Lemma4 worst ratio %.4f (must be <= 1)" % worst)
print("\n".join(out))
