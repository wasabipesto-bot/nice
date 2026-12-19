"""Referee B, PR 96: own float re-derivation of loss/base/axis/joint (§§1-3), the caps of §4/(4),
and an adversarial test of the combined bound (3) against the true clipped box cost for real Z and R.
Float64 throughout: comparison only, not a certificate."""
import math, sys, random
from math import gcd, sin, pi, sqrt, log2

M = 16_000_000
ROWS = [(3,3),(4,4),(4,8),(7,7),(8,8),(9,9),(9,27)]
TABLE = {(3,3):(64,4003,42,1211,8904,4778,222),(4,4):(94,3409,53,1104,9793,4549,260),
         (4,8):(94,2410,148,1356,12109,2886,340),(7,7):(195,2394,109,830,10481,4992,210),
         (8,8):(237,2320,136,823,10484,5001,198),(9,9):(285,2122,169,747,9756,5924,142),
         (9,27):(285,1225,973,1033,13477,2009,276)}
I = J = 64
a = 0.5 - 1/M
Y = 1/(2*pi*pi*a*a)
T0 = M/20 - 3

def params(g, d):
    w = .076*g; h = .023999*g
    Z0 = M/d
    S = sqrt(Z0)/T0; b0 = 1/(4*sqrt(T0)); s = S - b0
    return w, h, Z0, S, b0, s

def xj(j, w, h):
    if j == 0: return w
    return abs(sin(pi*w*j)*sin(pi*h*j))/(pi*pi*h*j*j)

def yi(i):
    if i == 0: return 2*a/3
    return Y/(i*i)

def primpairs():
    out = []
    for L in range(1, I+1):
        for N in range(1, J+1):
            if gcd(L, N) == 1:
                out.append((L, N)); out.append((L, -N))
    return out

def fP(P, t, w, h, Z0, s):
    L, n = P; N = abs(n); K = min(I//L, J//N)
    return sum(2*xj(k*N, w, h)*yi(k*L)*max(0.0, sqrt(k/Z0)*2**(t/2) - s) for k in range(1, K+1))

def primes_upto(n):
    sv = bytearray([1])*(n+1); sv[0] = sv[1] = 0
    for p in range(2, int(n**.5)+1):
        if sv[p]: sv[p*p::p] = bytearray(len(sv[p*p::p]))
    return [p for p in range(2, n+1) if sv[p]]

def row(g, d, verbose=True):
    w, h, Z0, S, b0, s = params(g, d)
    main = w*a*a/g
    y0 = 2*a/3
    loss = w*((y0 - a*a/g)*(M/(600*T0))**2 + 2*g**3/(3*pi**4*a*a*64**3))
    NJ = 200000
    u = 2*sum(xj(j, w, h) for j in range(1, NJ))
    base = S*(w + u - w*y0)
    axis = 2*sum(w*yi(i)*max(0.0, sqrt(i/Z0) - s) for i in range(1, NJ)) \
         + 2*sum(y0*xj(j, w, h)*max(0.0, sqrt(j/Z0) - s) for j in range(1, NJ))
    pairs = primpairs()
    B = {}; C = {}
    for P in pairs:
        L, n = P; N = abs(n)
        U = 0.5*log2(Z0*(L*L + N*N))
        b_ = fP(P, 0.0, w, h, Z0, s); e_ = fP(P, U, w, h, Z0, s)
        B[P] = b_; C[P] = max(0.0, (e_ - b_)/U)
    # H_q
    Hq = {}
    for p in primes_upto(2*I*J):
        if p == 5: continue
        q = p
        while q <= 2*I*J:
            cls = {}
            for P, c in C.items():
                L, n = P
                if n % p == 0 or L % p == 0: continue
                cl = (-L*pow(n, -1, q)) % q
                cls[cl] = cls.get(cl, 0.0) + c
            Hq[(p, q)] = (max(cls.values()) if cls else 0.0, cls)
            q *= p
    cmax = max(C.values())
    cands = sorted(set([cmax] + [v[0] for v in Hq.values() if v[0] > cmax]))
    best = None
    for th in cands:
        val = th*log2(Z0) + sum(max(0.0, v[0] - th)*log2(p) for (p, q), v in Hq.items())
        if best is None or val < best[0]: best = (val, th)
    joint = sum(B.values()) + best[0]
    tail_tab = TABLE[(g, d)][3]*1e-6
    mu = main - loss - base - axis - joint - tail_tab
    if verbose:
        t = TABLE[(g, d)]
        print(f"row {g},{d}: main {main*1e6:.0f} loss {loss*1e6:.1f}[{t[0]}] base {base*1e6:.1f}[{t[1]}] "
              f"axis {axis*1e6:.1f}[{t[2]}] joint {joint*1e6:.1f}[{t[4]}] theta {best[1]:.3e} "
              f"mu(using table tail) {mu*1e6:.1f}[{t[5]}]", flush=True)
    return dict(w=w, h=h, Z0=Z0, s=s, B=B, C=C, Hq=Hq, theta=best[1], joint=joint, mu=mu, main=main)

def caps(g, d, mu, w, h, Z0):
    """Largest r not excluded by (4) for each primitive (L, N) (both signs same); float, k <= 200."""
    out = {}
    for L in range(1, 65):
        for N in range(1, 65):
            if gcd(L, N) > 1: continue
            if mu*L*L > 6*w*Y or mu*N*N > 2*Y*1.4/(pi*pi*h): continue
            cP = ((L*L + N*N)/Z0)**0.25
            rmax = int(1/(cP*cP)) + 1
            K = min(64//L, 64//N)
            co = [(k, 2*xj(k*N, w, h)*Y/(k*L)**2, (sqrt(k)*cP if k <= K else 0.0)) for k in range(1, 201)]
            def mass(r):
                return sum(c*max(0.0, sqrt(gcd(k, r)/r) - sub) for k, c, sub in co)
            r = rmax
            while r and mass(r) < mu: r -= 1
            if r: out[(L, N)] = r
    return out

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "rows":
        for g, d in ROWS: row(g, d)
    elif mode == "caps":
        for g, d in ROWS:
            R = row(g, d, verbose=False)
            mu_tab = TABLE[(g, d)][5]*1e-6
            cp = caps(g, d, mu_tab, R['w'], R['h'], R['Z0'])
            print(f"caps {g},{d} (mu table {mu_tab}): {cp}", flush=True)

def factor(n):
    f = {}; p = 2
    while p*p <= n:
        while n % p == 0: f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

def true_box_cost(Rw, Z, R, clipped=True):
    w, h, Z0, s = Rw['w'], Rw['h'], Rw['Z0'], Rw['s']
    lam = log2(Z0)/log2(Z)
    tot = 0.0; lin = 0.0
    for P in Rw['B']:
        L, n = P; N = abs(n)
        G = gcd(Z, (L + n*R) % Z)
        tP = log2(G)*lam
        U = 0.5*log2(Z0*(L*L + N*N))
        if clipped:
            tot += fP(P, min(tP, U), w, h, Z0, s)
        else:
            r = Z//G; K = min(I//L, J//N)
            tot += sum(2*xj(k*N, w, h)*yi(k*L)*max(0.0, sqrt(gcd(k, r)/r) - s) for k in range(1, K+1))
        lin += Rw['B'][P] + Rw['C'][P]*tP
    return tot, lin

def adversarial_R(Rw, Z):
    """Greedy per prime: choose R mod p^e maximising sum_P C_P * #{a<=e: p^a | L+nR}, lifting digit by digit."""
    C = Rw['C']; fac = factor(Z); residues = []
    for p, e in fac.items():
        q = p**e
        best_r = None
        # level-by-level greedy lift over the classes at p^a, a <= e (bounded by 8192 levels of interest)
        cur = [0]; mod = 1
        for lev in range(1, e+1):
            nm = mod*p
            cands = []
            for c in cur:
                if p <= 64:
                    trial = [c + t*mod for t in range(p)]
                else:  # only classes hit by some pair matter
                    trial = set()
                    for (L, n) in C:
                        if n % p == 0: continue
                        r1 = (-L*pow(n, -1, nm)) % nm
                        if r1 % mod == c % mod: trial.add(r1)
                    trial = list(trial) or [c + mod]
                for r0 in trial:
                    if r0 % p == 0: continue
                    sc = sum(v for (L, n), v in C.items() if (L + n*r0) % nm == 0)
                    cands.append((sc, r0))
            cands.sort(reverse=True)
            top = cands[0][0]
            cur = [r for sc, r in cands if sc == top][:3]
            mod = nm
            if top == 0: break
        r0 = cur[0] % mod
        residues.append((r0, mod, q))
    # CRT: R ≡ r0 mod 'mod' (<= q), extend arbitrarily (keep unit)
    R = 0; Mod = 1
    for r0, mod, q in residues:
        # solve R ≡ r0 (mod mod), R arbitrary mod q/mod -> just use mod
        t = ((r0 - R) * pow(Mod, -1, mod)) % mod
        R += Mod*t; Mod *= mod
    # make unit mod Z
    while gcd(R, Z) != 1: R += Mod
    return R % Z

if __name__ == "__main__" and sys.argv[1] == "adv":
    random.seed(96)
    for g, d in ROWS:
        Rw = row(g, d, verbose=False)
        Z0 = Rw['Z0']; Zmin = math.ceil(Z0)
        Zs = {}
        for name, Z in [("2^k", 2**math.ceil(log2(Zmin))), ("3^k", 3**math.ceil(math.log(Zmin, 3))),
                        ("7^k", 7**math.ceil(math.log(Zmin, 7))), ("11^k", 11**math.ceil(math.log(Zmin, 11))),
                        ("2^12*3^k", 2**12*3**math.ceil(math.log(Zmin/4096, 3))),
                        ("smooth 2^4*9*7*11*13*17*19", 16*9*7*11*13*17*19),
                        ("primorial-no5 *23", 2*3*7*11*13*17*19*23),
                        ("2^6*3^3*7*11*13*k", None), ("prime", None)]:
            if Z is None and name.startswith("2^6"):
                base_ = 64*27*7*11*13; Z = base_*math.ceil(Zmin/base_)
            if Z is None:
                Z = Zmin
                while any(Z % p == 0 for p in range(2, int(Z**.5)+1)): Z += 1
            if Z < Zmin: Z *= 2
            Zs[name] = Z
        joint = Rw['joint']
        for name, Z in Zs.items():
            R = adversarial_R(Rw, Z)
            tc, lin = true_box_cost(Rw, Z, R)
            un, _ = true_box_cost(Rw, Z, R, clipped=False)
            worst_rand = 0.0
            for _ in range(30):
                Rr = random.randrange(1, Z)
                while gcd(Rr, Z) != 1: Rr = random.randrange(1, Z)
                worst_rand = max(worst_rand, true_box_cost(Rw, Z, Rr)[0])
            print(f"{g},{d} Z={Z} ({name}) adversR: clipped {tc*1e6:.1f} linear {lin*1e6:.1f} unclipped {un*1e6:.1f} "
                  f"| joint {joint*1e6:.1f} ratio {tc/joint:.4f} lin/joint {lin/joint:.4f} | worst of 30 random R clipped {worst_rand*1e6:.1f}", flush=True)
