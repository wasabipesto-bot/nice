# Reading B, own code: exact tests of Lemmas 1-5 (occupancy model) and Lemma 12.
import itertools, math, cmath, random
from fractions import Fraction as Fr

def stirling2(n, k):
    S = [[0]*(n+2) for _ in range(n+2)]
    S[0][0] = 1
    for i in range(1, n+1):
        for kk in range(1, i+1):
            S[i][kk] = kk*S[i-1][kk] + S[i-1][kk-1]
    return S[n][k] if k <= n else 0

def ff(b, m):
    r = 1
    for i in range(m): r *= (b - i)
    return r

def law_O(b, g):  # exact P(O=m)
    return {m: Fr(stirling2(g, m)*ff(b, m), b**g) for m in range(0, min(g, b)+1)}

# Lemma 1 brute force
bad = 0
for b, g in [(2,3),(3,3),(3,5),(4,4),(5,3),(4,6),(5,5)]:
    cnt = {}
    for t in itertools.product(range(b), repeat=g):
        m = len(set(t)); cnt[m] = cnt.get(m, 0) + 1
    L = law_O(b, g)
    for m in L:
        if Fr(cnt.get(m, 0), b**g) != L[m]: bad += 1
    for k in range(0, b+1):
        E = sum(p*math.comb(b-m, k) for m, p in L.items())
        if E != math.comb(b, k)*Fr(b-k, b)**g: bad += 1
print("Lemma1 brute-force mismatches:", bad)

# Lemma 2: Sturm count of distinct real roots of A_g/x in (-inf,0), and check degree
def polydiv_rem(a, d):
    a = a[:]
    while len(a) >= len(d) and any(a):
        c = a[-1]/d[-1]; s = len(a)-len(d)
        for i in range(len(d)): a[s+i] -= c*d[i]
        a.pop()
        while a and a[-1] == 0: a.pop()
    return a
def sturm_neg_roots(p):  # number of distinct real roots in (-inf, 0)
    if len(p) == 1: return 0
    seq = [p, [i*p[i] for i in range(1, len(p))]]
    while True:
        r = polydiv_rem(seq[-2], seq[-1])
        if not r: break
        seq.append([-c for c in r])
    def sc(vals):
        v = [x for x in vals if x != 0]
        return sum(1 for i in range(len(v)-1) if (v[i] > 0) != (v[i+1] > 0))
    at_minf = [ (c[-1] if (len(c)-1) % 2 == 0 else -c[-1]) for c in seq]
    at0 = [c[0] for c in seq]
    return sc(at_minf) - sc(at0)
fail2 = 0; tested = 0
for b in range(2, 12):
    for g in range(1, 15):
        A = [Fr(stirling2(g, m)*ff(b, m)) for m in range(0, min(g, b)+1)]
        d = min(g, b)
        if A[-1] == 0 or len(A)-1 != d: fail2 += 1; continue
        P = A[1:]  # A/x
        if P[0] == 0: fail2 += 1; continue
        if sturm_neg_roots(P) != d-1: fail2 += 1
        tested += 1
print("Lemma2 Sturm: tested", tested, "failures", fail2)

# Lemma 3 (b),(c): f and f' numerically with mp-free high precision via Decimal
from decimal import Decimal as D, getcontext
getcontext().prec = 200
def f_dec(b, t):
    b = D(b); t = D(t)
    x = (1 - 1/b) ** t if t == t.to_integral() else ((1-1/b).ln()*t).exp()
    y = (1 - 2/b) ** t if t == t.to_integral() else ((1-2/b).ln()*t).exp()
    return b*(x-y) - b*b*(x*x-y)
c0 = (D(-1).exp())*(1 - 2*D(-1).exp())
worst_c = D(0); worst_fp = D(0)
for b in [10, 11, 37, 100, 1000, 12345, 10**6, 10**9, 2**40, 2**100]:
    dd = f_dec(b, b) - c0*b
    worst_c = max(worst_c, abs(dd))
    if b >= 1000:
        for frac in [D(0), D(1)/4, D(1)/2, D(9)/10, D(1)]:
            t = (frac*b).to_integral()
            h = D(1)
            fp = (f_dec(b, t+h) - f_dec(b, t-h))/(2*h) if t >= 1 else (f_dec(b, t+h)-f_dec(b, t))/h
            worst_fp = max(worst_fp, abs(fp))
print("Lemma3(c) max |f(b)-c0 b| over sample:", float(worst_c), " Lemma3(b) max |f'| sample:", float(worst_fp))
print("f(2^100+1)-c0 b =", float(f_dec(2**100+1, 2**100+1) - c0*(2**100+1)))

# Lemma 4 and 5 on exact laws
def law_N_float(b, g):
    L = law_O(b, g)
    return {b-m: float(p) for m, p in L.items()}
worst4 = 0; worst5 = 0
for b, g in [(30, 30), (60, 60), (60, 55), (100, 100), (120, 110), (200, 200)]:
    LN = law_N_float(b, g)
    mu = b*(1-1/b)**g
    var = sum(p*(n-mu)**2 for n, p in LN.items())
    sig = math.sqrt(var)
    for k in range(1, 8):
        if 2*k <= math.e*var:
            m2k = sum(p*((n-mu)/sig)**(2*k) for n, p in LN.items())
            worst4 = max(worst4, m2k/(math.e*math.sqrt(2*k)*(2*k)**k))
    for i in range(1, 400):
        u = (sig/2)*i/400
        psi = sum(p*cmath.exp(1j*u*(n-mu)/sig) for n, p in LN.items())
        lhs = abs(psi - math.exp(-u*u/2))
        rhs = 0.19*u**3/sig*math.exp(-0.405*u*u)
        worst5 = max(worst5, lhs/rhs)
print("Lemma4 worst ratio:", worst4, " Lemma5 worst ratio:", worst5)
# Lemma 5 also on random Bernoulli sums (the proof only uses this structure)
random.seed(7)
for trial in range(20):
    ps = [random.random() for _ in range(random.randint(30, 120))]
    var = sum(p*(1-p) for p in ps); sig = math.sqrt(var)
    for i in range(1, 200):
        u = (sig/2)*i/200
        psi = 1
        for p in ps:
            psi *= ((1-p)*cmath.exp(-1j*u*p/sig) + p*cmath.exp(1j*u*(1-p)/sig))
        lhs = abs(psi - math.exp(-u*u/2)); rhs = 0.19*u**3/sig*math.exp(-0.405*u*u)
        worst5 = max(worst5, lhs/rhs)
print("Lemma5 worst ratio incl. Bernoulli sums:", worst5)
print("Lemma5 integral const:", 0.19*math.sqrt(math.pi)/(2*0.405**1.5))

# Lemma 12 numerically
Phi = lambda z: 0.5*(1+math.erf(z/math.sqrt(2)))
worst12 = 0
for r in [0.5, 0.9, 0.955, 1.0, 1.045, 1.5, 3]:
    for c in [-1, -0.1, 0, 0.05, 0.7]:
        rhs = abs(c)/math.sqrt(2*math.pi) + abs(r-1)/(min(r, 1)*math.sqrt(2*math.pi*math.e))
        lhs = max(abs(Phi(r*x+c)-Phi(x)) for x in [i/100 for i in range(-800, 801)])
        if rhs > 0: worst12 = max(worst12, lhs/rhs)
print("Lemma12 worst ratio:", worst12)
print("constants: 24/(pi sqrt(2pi))=", 24/(math.pi*math.sqrt(2*math.pi)), " 2e/sqrt(2pi)=", 2*math.e/math.sqrt(2*math.pi),
      " e^2/0.3=", math.e**2/0.3, " 4.03/(0.955 sqrt(2pi e))=", 4.03/(0.955*math.sqrt(2*math.pi*math.e)))
