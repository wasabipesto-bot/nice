# Referee A, PR 114: float sanity checks of the two-digit envelope (6) and the column sums (7)
# at small b (the proof's bounds are analytic; this only guards against a misread formula).
import cmath, math, random
random.seed(114)
def e(x): return cmath.exp(2j*math.pi*x)
def geo(t, n0, n1):  # sum_{d=n0}^{n1-1} e(-d t), closed form
    z = e(-t)
    if abs(1-z) < 1e-15: return complex(n1-n0)
    return (z**n0 - z**n1)/(1-z)
def phi(t, b, th):   return (e(th)*geo(t,0,b//2) + geo(t,b//2,b))/b
def muphi1(t, b, th): return (1+e(th))/2*geo(t,0,b)/b
def g(a, a2, b):
    r = min(a, b-1-a)
    if r == 0: return 1.0
    return min(1.0, (2/(math.pi*r)+2/b)*(abs(math.sin(math.pi/2*(a+a2/b)))+math.pi/(2*b)))
worst_env = 0.0; worst_col = 0.0; worst_free = 0.0
for k in (6, 8, 10):
    b = 2**k; G = 6 + .91*math.log(b)
    sup = [0.0]*b
    for a2 in range(b):
        col = 0.0
        for a in range(b):
            v = g(a, a2, b); col += v; sup[a] = max(sup[a], v)
        worst_col = max(worst_col, col/G)
    worst_free = max(worst_free, sum(sup)/(2*G))
    nsamp = 200000 if k < 10 else 100000
    for _ in range(nsamp):
        a = random.randrange(b); a2 = random.randrange(b); frac = random.random()
        t = (a + (a2+frac)/b)/b
        th = random.random()
        m = max(abs(phi(t,b,th)), abs(muphi1(t,b,th)))
        worst_env = max(worst_env, m - g(a,a2,b))
    # adversarial: frac at ends, theta = 1/2
    for a in range(b):
        for a2 in (0, 1, b//2, b-1):
            for frac in (0.0, 1-1e-12):
                t = (a + (a2+frac)/b)/b
                for th in (0.0, 0.5, 0.25):
                    m = max(abs(phi(t,b,th)), abs(muphi1(t,b,th)))
                    worst_env = max(worst_env, m - g(a,a2,b))
print("max over sampled points of (|factor| - envelope):", worst_env)
print("max column sum / G:", worst_col)
print("max free sum / 2G:", worst_free)
