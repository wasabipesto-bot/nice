"""Reading C of XII8: Theorem 2's inequality (1) and its three ingredients on real words (own code)."""
import math, random, cmath
from fractions import Fraction
random.seed(7)
PI = math.pi
def e(z): return cmath.exp(2j*PI*z)
def F(t):
    t = abs(t); return 0.0 if t >= 2 else (2-t+math.sin(PI*t)/PI)/4
def DT(T, z):
    s = math.sin(PI*z)
    return 1.0 if abs(s) < 1e-15 else (math.sin(PI*T*z)/(T*s))**2
def isprime(n): return n > 1 and all(n % q for q in range(2, int(n**.5)+1))
def word(a, c, u, v, b): return sum(a*b**(v+i) for i in range(u))+sum(c*b**i for i in range(v))
def dig(N, k, b): return (N//b**k) % b

def split(avals, bvals, T):
    n2 = (T+1)//2
    for t in sorted(set(avals+bvals+[max(avals+bvals)+1])):
        I1 = [i for i in range(T) if avals[i] >= t]; J1 = [j for j in range(T) if bvals[j] <= t]
        if len(I1) >= n2 and len(J1) >= n2: return I1[:n2], J1[:n2], 0
        I2 = [i for i in range(T) if avals[i] < t]; J2 = [j for j in range(T) if bvals[j] >= t]
        if len(I2) >= n2 and len(J2) >= n2: return I2[:n2], J2[:n2], 1
    return None

stats = dict(cases=0, free=0, coll=0, viol1=0, viol_mass=0, viol_rho=0, viol_res=0, nosplit=0, viol_split=0, phi_lt=0, posc=0)
worst1 = -1e9; worst_mass = 0; worst_rho = 0
Gs = [3, 4, 8, 9]
tries = 0
while stats['cases'] < 260 and tries < 20000:
    tries += 1
    G = random.choice(Gs); M = random.choice([p for p in range(5, 60) if isprime(p) and G % p])
    m = G*M; b = m+1; L = -(-b//5)
    w = random.randint(5, L//2) if L//2 >= 5 else None
    if w is None: continue
    if random.random() < 0.5: u, v = L-w, w
    else: u, v = w, L-w
    if u == v and u < v: continue
    W = L-w
    fac = 3 if G in (3, 9) else 2
    a = fac*random.randint(1, (m-1)//fac); c = fac*random.randint(0, (m-1)//fac)
    if a == c: continue
    if u >= v and (a*a) % m == 0: continue
    if u < v and (c*c) % m == 0: continue
    X1 = 3*a*c*c-2*c**3; X5 = a**3+3*a*c*c-6*a*a*c; X7 = 3*a*a*c-2*a**3; X3 = c**3-6*a*c*c+3*a*a*c
    segs = [(v, X1), (L+v, X5), (2*L, X7)] if u >= v else [(v, X1), (2*v, X3), (L+2*v, X7)]
    lo, X = random.choice(segs)
    if X % M == 0: continue
    T1max = (w-3)//2; T2max = (W-3)//2
    T1 = random.randint(1, T1max); T2 = random.randint(1, T2max)
    if T1 > M: continue
    n = word(a, c, u, v, b); N2 = n*n; N3 = N2*n
    # windows: lowest admissible placement or random placement
    P0 = (L+v+3) if u >= v else 3
    Ptop = (2*L-2) if u >= v else v-1
    Q0 = lo+4; Qtop = lo+w-1
    ps = random.randint(P0, Ptop-(2*T2-2)); qs = random.randint(Q0, Qtop-(2*T1-2))
    P = list(range(ps, ps+2*T2-1)); Q = list(range(qs, qs+2*T1-1))
    kc = ps+T2-1; k0 = qs+T1-1
    y = {p: dig(N2, p, b) for p in P}; z = [dig(N3, k, b) for k in Q]
    stats['cases'] += 1
    collide = len(set(y.values())) < len(P) or bool(set(y.values()) & set(z))
    # square structure
    sig = a*a if u >= v else -c*c
    B = sig % m
    # l_p from digits via Lemma 2: l = (N+B) mod m where digit y = N + [N+B>=m]; recover l as (y + B) mod b ... use exact rho
    Z2 = {}
    for e1, z1 in ((L, a), (v, c-a), (0, -c)):
        for e2, z2 in ((L, a), (v, c-a), (0, -c)):
            Z2[e1+e2] = Z2.get(e1+e2, 0)+z1*z2
    def rho(Z, k, p):
        return sum(zz*pow(b, ex-k-1) for ex, zz in Z.items() if ex > k) % m**p
    l = {p: (rho(Z2, p, 2)//m+B) % m for p in P}
    s = (-B) % m
    avals = [l[kc+i] for i in range(T2)]; bvals = [(j*s) % m for j in range(T2)]
    Z3 = {}
    for e1, z1 in Z2.items():
        for e2, z2 in ((L, a), (v, c-a), (0, -c)):
            Z3[e1+e2] = Z3.get(e1+e2, 0)+z1*z2
    phi = {k: Fraction(rho(Z3, k, 3), m**3) for k in Q}
    def U(h): return sum((T1-abs(kk))/T1**2*e(float((h*phi[k0+kk]) % 1)) for kk in range(-T1+1, T1))
    d = math.gcd(X, m); rh = math.sqrt(m/d)/T1
    for h in range(1, 2*b):
        Uh = abs(U(h))
        if h % M:
            worst_rho = max(worst_rho, Uh/rh)
            if Uh > rh+1e-9: stats['viol_rho'] += 1
        else:
            if abs(Uh-DT(T1, float(Fraction(h//M*X, G*m) % 1))) > 1e-9:
                stats['viol_res'] += 1; print('RES', G, M, m, a, c, u, v, lo, X, T1, h, Uh, DT(T1, float(Fraction(h//M*X, G*m) % 1)), qs, lo+w)
    if collide:
        stats['coll'] += 1; continue
    stats['free'] += 1
    sp = split(avals, bvals, T2)
    if sp is None: stats['nosplit'] += 1; continue
    I, J, eps = sp
    for i in I:
        for j in J:
            if l[kc+i-j] != avals[i]-bvals[j]+eps*m: stats['viol_split'] += 1
    n2 = (T2+1)//2
    vlaw = {}
    for i in I:
        for j in J:
            vlaw[kc+i-j] = vlaw.get(kc+i-j, 0)+1/n2**2
    def V(h): return sum(wt*e(-h*y[p]/b) for p, wt in vlaw.items())
    tot = 0; mass = 0
    for h in range(-2*b+1, 2*b):
        Vh = V(h); Fh = F(h/b)
        mass += Fh*abs(Vh)
        tot += Fh*e(-h/(2*b))*Vh*U(h)
    tot = (tot/b).real
    worst1 = max(worst1, tot); worst_mass = max(worst_mass, mass/(b/n2))
    if tot > 1e-12: stats['viol1'] += 1
    if mass > b/n2+1e-9: stats['viol_mass'] += 1
    Phi = 2*sum(F(j*M/b)*DT(T1, float(Fraction(j*X, G*m) % 1)) for j in range(1, 2*G))+rh*(b/n2-0.5)+3*PI**2/(4*b**3)
    if Phi < 0.5: stats['phi_lt'] += 1
print(stats)
print("max of (1) over collision-free: %.3e ; max mass ratio %.10f ; max |U|/rho non-resonant %.4f" % (worst1, worst_mass, worst_rho))
