"""T1a (round-3 Lemma 1 ingredients): (12) fhat >= 0 and fhat(0) = 2/3 - 2/pi^2; (25) sup_z sum_n |G(lambda(n - z))| <= 1.30
for lambda = m/b, m >= 3000; (22) W >= 15/32 and (28) sum_h fhat(h/b)|V(h)| <= 1.30 m/T for the sine-tapered lifted AP
(random and adversarial m, s, T, l0, with order of s >= 2T - 1 and |s*| > m/T); (17) small-step case sum <= b/T'."""
import math, cmath, random, sys
random.seed(int(sys.argv[1])); cases = int(sys.argv[2])
def fhat(xi):
    a = abs(xi)
    if a <= 1: return 2/3 - a*a + a**3/2 + (-2 + 3*a)/math.pi**2
    if a <= 2: return (2-a)**3/6 + (2-a)/math.pi**2
    return 0.0
print("fhat(0) =", fhat(0), "2/3-2/pi^2 =", 2/3-2/math.pi**2, "; min fhat on grid:", min(fhat(i/1000) for i in range(0, 2001)))
def Gabs(t):
    if abs(abs(t) - 0.5) < 1e-12: return 0.5   # removable: |2cos(pi t)/(pi(1-4t^2))| -> 1/2 at t = 1/2
    return abs(2*math.cos(math.pi*t)/(math.pi*(1-4*t*t)))
worst25 = 0
for lam in (3000/3001, 0.9999, 1.0):
    for zi in range(0, 200):
        z = zi/200; s = sum(Gabs(lam*(n - z)) for n in range(-4000, 4001))
        worst25 = max(worst25, s)
print("(25) sup sum |G| (truncated |n| <= 4000, tail < 1e-3) =", round(worst25, 4), "(claim <= 1.30)")
worstW = 10; worst28 = 0; n = 0
for _ in range(cases):
    m = random.randint(3000, 3600); b = m+1
    T = random.choice([20, 25, 40, random.randint(20, 150)])
    adv = random.random() < 0.5
    while True:
        s = (m//T + random.randint(1, 3)) * random.choice([1, -1]) % m if adv else random.randint(1, m-1); g = math.gcd(s, m)
        ss = s if s <= m//2 else s - m
        if m//g >= 2*T-1 and abs(ss) > m/T: break
    l0 = random.randint(0, m-1)
    ks = range(-(T-1), T)
    w = {k: (T-abs(k))/T**2 for k in ks}
    l = {k: (l0 + k*s) % m for k in ks}
    v = {k: w[k]*math.sin(math.pi*l[k]/m) for k in ks}
    W = sum(v.values()); worstW = min(worstW, W)
    roots = [cmath.exp(-2j*math.pi*i/b) for i in range(b)]
    tot = 0.0
    for h in range(-2*b, 2*b+1):
        if h == 0: continue
        fh = fhat(h/b)
        if fh == 0: continue
        Vh = sum(v[k]*roots[(h*l[k]) % b] for k in ks)
        tot += fh*abs(Vh)
    r = tot/(1.30*m/T); worst28 = max(worst28, r); n += 1
print(f"cases {n}: min W = {worstW:.4f} (claim >= 15/32 = 0.46875); max [sum_h!=0 fhat|V|] / (1.30 m/T) = {worst28:.4f} (claim <= 1)")
