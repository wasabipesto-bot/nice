# Referee B, PR 32: light checks of the analytic lemmas of PROOF §3 (my own code).
import cmath, math, random
from math import gcd
def e(t): return cmath.exp(2j*math.pi*t)
def c_formula(u):
    if abs(u) < 1e-12: return 0.5
    if abs(abs(u)-1) < 1e-12: return 0.25
    return abs(math.sin(math.pi*u))/(2*math.pi*abs(u*(1-u*u)))
def c_num(u, N=4000):   # midpoint rule for int_0^1 sin^2(pi t) e(-u t) dt
    return abs(sum(math.sin(math.pi*(i+.5)/N)**2*e(-u*(i+.5)/N) for i in range(N))/N)
rng = random.Random(5)
worst = max(abs(c_formula(u)-c_num(u)) for u in [rng.uniform(-6,6) for _ in range(60)] + [0.0, 1.0, -1.0, 2.0, 0.5])
print("c(u) formula vs numerical integral, max abs diff:", worst)
print("max |c| on grid <= 1/2:", max(c_formula(k/1000) for k in range(-6000, 6001)))
# sup over t, lambda of sum_p |c(lambda (p - t))|
sup = 0
for lam in (0.999, 0.9995, 1.0):
    for k in range(0, 1001):
        t = k/1000
        s = sum(c_formula(lam*(p - t)) for p in range(-400, 401))
        sup = max(sup, s)
print("sup_{t, lambda in [.999,1]} sum_p |c(lambda(p-t))| (|p|<=400, tail < 1e-5):", sup, "(claim < 1.5)")
def W(t):
    t = abs(t)
    return (2 - t + math.sin(math.pi*t)/math.pi)/4 if t <= 2 else 0.0
print("max |sum_n W(t+n) - 1|:", max(abs(sum(W(k/997+n) for n in range(-3,4)) - 1) for k in range(997)))

# §3 inequality (4) and the mass bound sum_h W(h/b)|V(h)| <= 1.5 m/T on small bases, real square windows
def check_base(P, T, trials):
    m = 7*P; b = m+1; worst4 = 0; worstmass = 0
    for _ in range(trials):
        x = rng.randrange(1, m)
        if gcd(x, m) != 1: continue
        s = x*x % m; l = rng.randrange(m)
        ps = range(-T+1, T)
        lp = [(l + i*s) % m for i in ps]
        w = [(T-abs(i))/T**2 * math.sin(math.pi*lp[k]/m)**2 for k, i in enumerate(ps)]
        mass = 0
        for h in range(-2*b+1, 2*b):
            V = abs(sum(w[k]*e(-h*lp[k]/b) for k in range(len(w))))   # |V| does not depend on A
            if abs(h) <= 2*m + 1 and rng.random() < 0.02:
                rhs = 0
                for r in range(-60, 61):
                    z = (h - r)*s/m
                    sz = math.sin(math.pi*z)
                    DT = 1.0 if abs(sz) < 1e-12 else (math.sin(math.pi*T*z)/(T*sz))**2
                    rhs += c_formula(r - h/b)*DT
                worst4 = max(worst4, V - rhs)
            mass += W(h/b)*V
        worstmass = max(worstmass, mass/(1.5*m/T))
    return worst4, worstmass
for P, T in ((13, 9), (31, 20), (53, 30)):
    w4, wm = check_base(P, T, 4)
    print(f"P={P} T={T}: max (|V(h)| - RHS(4)) = {w4:.2e} (<= ~0 expected; RHS truncated |r|<=60); "
          f"max mass/(1.5 m/T) = {wm:.4f} (<= 1 claimed)")
