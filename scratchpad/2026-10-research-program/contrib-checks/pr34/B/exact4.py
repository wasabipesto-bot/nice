"""Referee B, PR 34: exact tests on real bases b = 4P + 1, my own code from the definitions of [C12] (XII-2 §0)
and XII-5 Lemma 1. Standard library only. Usage: python3 -I exact4.py MODE ..."""
import sys, random

def ends_all(P, xs=None):
    m = 4*P; b = m + 1; L = -(-b // 5); m2 = m*m; m3 = m2*m
    res = {}
    for x in (xs if xs is not None else range(1, m)):
        # J: low b-adic digits of x^2/m^2 (m^2 == 1 mod b) and -x^3/m^3 (m^3 == -1 mod b)
        seen = set(); N2 = x*x; N3 = -x**3; v = 0
        while v < L - 1:
            d2 = N2 % b; N2 = (N2 - d2*m2) // b
            d3 = (-N3) % b; N3 = (N3 - d3*m3) // b      # digit = N3 * (m3)^-1 = -N3 mod b
            if d2 == d3 or d2 in seen or d3 in seen: break
            seen.add(d2); seen.add(d3); v += 1
        J = v
        # K: high digits by long division
        def digits(num, den, count):
            out = []; r = num
            for _ in range(count):
                r *= b; out.append(r // den); r %= den
            return out
        sq = []; cu = []; r2 = x*x; r3 = x**3
        # leading zeros
        def nextd(r, den):
            r *= b; return r // den, r % den
        # generate lazily
        sqd = []; cud = []
        def ensure(lst, rr, den, n):
            while len(lst) < n:
                d, rr[0] = nextd(rr[0], den); lst.append(d)
        R2 = [x*x]; R3 = [x**3]
        ensure(sqd, R2, m2, 8); ensure(cud, R3, m3, 8)
        z2 = 0
        while sqd[z2] == 0: z2 += 1
        z3 = 0
        while cud[z3] == 0: z3 += 1
        # forced digits for u: square digit numbers z2+1..u-3, cube z3+1..u-4 (1-based digit numbers)
        K = 7; u = 8; S = set(); ok = True
        # initial set for u=8
        inc_sq = list(range(z2 + 1, u - 3 + 1)); inc_cu = list(range(z3 + 1, u - 4 + 1))
        ensure(sqd, R2, m2, u); ensure(cud, R3, m3, u)
        vals = [sqd[i-1] for i in inc_sq] + [cud[i-1] for i in inc_cu]
        if len(set(vals)) == len(vals):
            S = set(vals); K = 8; u = 9
            while u <= L - 1:
                ensure(sqd, R2, m2, u); ensure(cud, R3, m3, u)
                new = []
                if u - 3 >= z2 + 1: new.append(sqd[u - 4])
                if u - 4 >= z3 + 1: new.append(cud[u - 5])
                if len(new) == 2 and new[0] == new[1]: break
                if any(t in S for t in new): break
                S.update(new); K = u; u += 1
        res[x] = (J, K)
    return res

def Dk(P, X, k):
    m = 4*P; b = m + 1
    num = X*(k*(k-1)//2)*m*m + X*k*m + X   # F(k)*m^2 ; F/m = num/m^3
    return (b*(num % m**3)) // m**3

def mode_scan(Ps):
    for P in Ps:
        m = 4*P; b = m + 1; L = -(-b // 5)
        e = ends_all(P)
        ev = [(max(j, k), x) for x, (j, k) in e.items() if x % 2 == 0]
        od = [(max(j, k), x) for x, (j, k) in e.items() if x % 2 == 1]
        me, xe = max(ev); mo, xo = max(od)
        # end-passing pairs: K(a)+J(c) >= L, a != c, digits 1..m-1 (edge digits treated separately in the proof)
        Ks = sorted(((k, x) for x, (j, k) in e.items()), reverse=True)[:400]
        Js = sorted(((j, x) for x, (j, k) in e.items()), reverse=True)[:400]
        pairs = [(a, c) for ka, a in Ks for jc, c in Js if a != c and ka + jc >= L]
        par = {}
        for a, c in pairs: par[(a % 2, c % 2)] = par.get((a % 2, c % 2), 0) + 1
        cls5 = [x for x in range(4, m, 4) if x % P and pow(x//2, 3, P) in (1, P-1)]
        c5 = [(x, e[x]) for x in cls5]
        print(f"P={P} m={m} L={L}: max even end {me} (x={xe}, J,K={e[xe]}) = P/2{me - P/2:+.1f}; "
              f"max odd end {mo} (x={xo}) = {mo/P:.4f}P; K(m-2)={e[m-2][1]} (P+13)/2={(P+13)/2}; "
              f"end-passing pairs {len(pairs)} by parity (a%2,c%2) {par}; class-(5) digits {c5}", flush=True)

def mode_digits(P, xs):
    e = ends_all(P, xs)
    for x in xs: print(f"P={P} x={x} parity={x%2} J,K={e[x]} P/2={P/2}", flush=True)

def mode_walls(Ps, seed=1):
    """§2.1: even digits x=2h with qY = 2Pa + t, q odd <= 7, |t| <= 12: at every wall S in [-2P, 2P],
    e = 1 (S odd) / 2 (S even): D(k-) = D(k+) or D(k- - 8q) = D(k+ + 8q). Also check the separation
    inequality of the proof on the actual u-values."""
    for P in Ps:
        m = 4*P; tot = 0; fails = 0; only2 = 0; ncls = 0
        for h in range(1, 2*P):
            if h % P == 0: continue
            Y = h**3
            for q in (1, 3, 5, 7):
                r = (q*Y) % (2*P); t = r if r <= P else r - 2*P
                if t == 0 or abs(t) > 12: continue
                a = (q*Y - t) // (2*P)
                from math import gcd
                if gcd(a, q) != 1: continue
                ncls += 1; X = 8*Y
                # walls: P | t(S-1) + a
                S0 = ((-a) * pow(t, -1, P) + 1) % P
                for S in range(S0 - 2*P - P, 2*P + 1, P):
                    if S < -2*P: continue
                    e = 1 if S % 2 else 2; e2 = e + 16
                    km, kp = (S - q*e)//2, (S + q*e)//2
                    km2, kp2 = (S - q*e2)//2, (S + q*e2)//2
                    c1 = Dk(P, X, km) == Dk(P, X, kp); c2 = Dk(P, X, km2) == Dk(P, X, kp2)
                    tot += 1
                    if not (c1 or c2):
                        fails += 1
                        lam = (4*P + 1)/(4*P)
                        sep = 8*abs(t)*(q*(e + 8) - 2*lam)/P; need = 2*lam*abs(t)*e2/P
                        print(f"  FAIL P={P} x={2*h} q={q} t={t} a={a} S={S} e={e}: shift {sep:.4f} (<1/2 needed: "
                              f"{sep < .5}), window {need:.4f}, c*eps<1: {need < 1}", flush=True)
                    if c2 and not c1: only2 += 1
                break  # smallest odd q only
        print(f"walls P={P}: classes {ncls}, walls {tot}, neither pair {fails}, only second pair {only2}", flush=True)

def mode_arc(Ps, trials=4000, seed=7):
    """§2.3: for class-(5) digits, check the square formula y_p = 4u_p + rho + [u_p >= sigma] (both ends) and the
    cube formula D(k0+2n) = 4z + rho + [z >= sigma] whenever the proof's rounding conditions hold."""
    rnd = random.Random(seed)
    for P in Ps:
        m = 4*P; b = m + 1
        bad_sq = bad_cu = n_cu = n_sq = 0
        for x in range(4, m, 4):
            h = x // 2
            if h % P == 0 or pow(h, 3, P) not in (1, P - 1): continue
            Y = h**3; eps = 1 if Y % P == 1 else -1; a = (Y - eps) // P
            assert a % 2 == 1 and h % 2 == 0
            X = x**3; s = (x*x) % m; B = (x*x) // m; s1 = h*h
            for end in ("low", "high"):
                # square digits by definition
                if end == "low":
                    Nf = lambda p: ((p + 1)*s - B - 1) % m
                    # true low digit p of x^2/m^2: b-adic
                    N2 = x*x; dig = []
                    for _ in range(min(P, 3000)):
                        d2 = N2 % b; N2 = (N2 - d2*m*m)//b; dig.append(d2)
                    sigma = s // 4
                else:
                    Nf = lambda p: (B + (p - 1)*s) % m
                    r = x*x; dig = [None]
                    for _ in range(min(P, 3000)):
                        r *= b; dig.append(r // (m*m)); r %= m*m
                    sigma = P - s // 4
                rho = Nf(2) % 4
                for p in range(2, min(P, 3000) - 1):
                    N = Nf(p); assert N % 4 == rho
                    u = N // 4
                    y = 4*u + rho + (1 if u >= sigma else 0)
                    n_sq += 1
                    if y != dig[p]: bad_sq += 1
                # cube formula
                sign = -1 if end == "low" else 1
                H = int(.025*P)
                for _ in range(trials // 8):
                    k0 = sign * rnd.randint(int(.05*P) + 4, int(.45*P) - 4)
                    base = sp = 0
                    from fractions import Fraction as Fr
                    c0real = Fr(2*Y*k0, P) + Fr(Y, 2*P*P) - rho - 1 + Fr(sigma, P)
                    C0 = round(c0real / 4)
                    d0 = c0real - 4*C0
                    n = rnd.randint(-H + 1, H - 1)
                    k = k0 + 2*n
                    Qn = 2*Y*(k*(k-1)//2) + a*n + C0
                    z = Qn % P
                    dn = d0 + Fr(4*eps*n, P)
                    Bp = rho + 1 - Fr(sigma, P) + dn
                    if not (2 <= z <= P - 3): continue
                    zt = z + P if z < sigma else z
                    frac = Fr(zt - sigma, P) + dn + Bp / (4*P)
                    # the identity F = 4Q + rho + 1 - sigma/P + d_n, exactly
                    F = X*Fr(k*(k-1), 2) + Fr(X*k, m) + Fr(X, m*m)
                    assert F == 4*Qn + rho + 1 - Fr(sigma, P) + dn
                    if 0 < frac < 1 and -1 < Bp < 5:
                        n_cu += 1
                        if Dk(P, X, k) != 4*z + rho + (1 if z >= sigma else 0): bad_cu += 1
        print(f"arc P={P}: square formula {n_sq} positions, {bad_sq} mismatches; cube formula {n_cu} cases, "
              f"{bad_cu} mismatches; identity F=4Q+... exact on all sampled", flush=True)

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "scan": mode_scan([int(t) for t in sys.argv[2:]])
    elif mode == "digits": mode_digits(int(sys.argv[2]), [int(t) for t in sys.argv[3:]])
    elif mode == "walls": mode_walls([int(t) for t in sys.argv[2:]])
    elif mode == "arc": mode_arc([int(t) for t in sys.argv[2:]])
