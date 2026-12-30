# Referee A, PR 268: exact path checks (own code, written from the Lean definitions as read; no contributed code).
# Objects: letters 0..pR-1, offset = x mod R; fresh(d, m, x) = x != 0 and x not in d[0:m];
# test = (arity, atoms [(w, digits tuple)], due tuple, weighted flag);
# value(z,i,d) = sum w [all digits_q fresh(d, 2 min(i, due_q))];
# centre(i,z) = (sum w) prod (1 - 2 min(i,due_q)/(pR)) if weighted else (1 - 2i/(pR))^arity;
# deficit = centre(0) - sum w; M_z = p * max marginal (the least M with ChargeBound).
# mass(d, m): 0 unless legal (letters fresh in turn); prod over steps of factor = p/(avail_c - k) if k < p//2 else 0.
import random
import resource
import sys
from fractions import Fraction as F
from itertools import product
from math import factorial

resource.setrlimit(resource.RLIMIT_CPU, (240, 240))   # size limit inside the script (CPU seconds)

def exp_lower(x, terms=40):
    s, t = F(0), F(1)
    for k in range(terms):
        s += t
        t = t * x / (k + 1)
    return s  # a lower bound of e^x for x >= 0

def fresh(d, m, x):
    return x != 0 and x not in d[:m]

def value(z, i, d):
    ar, atoms, due, wc = z
    return sum((w for w, dig in atoms if all(fresh(d, 2*min(i, due[q]), dig[q]) for q in range(ar))), F(0))

def centre(z, i, b):
    ar, atoms, due, wc = z
    if wc:
        c = sum((w for w, _ in atoms), F(0))
        for q in range(ar):
            c *= 1 - F(2*min(i, due[q]), b)
        return c
    return (1 - F(2*i, b))**ar

def total(z):
    return sum((w for w, _ in atoms_of(z)), F(0))

def atoms_of(z):
    return z[1]

def Mz(z, p):
    ar, atoms, due, wc = z
    best = F(0)
    for q in range(ar):
        marg = {}
        for w, dig in atoms:
            marg[dig[q]] = marg.get(dig[q], 0) + w
        if marg:
            best = max(best, max(marg.values()))
    return best * p

def digit(b, q, x):
    return x // b**q % b

def tests(p, R, n, s):
    b = p*R
    Z = []
    for c in range(R):
        for t in range(s+1):
            Z.append(("bin", (1, [(F(1, p), (x,)) for x in range(c, b, R)], (t,), True)))
    for E in (1, R):
        mod = R**n * E
        for a in range(mod):
            X = list(range(a, b**n, mod))
            atoms = []
            for x in X:
                dig = tuple(digit(b, q, x) for q in range(n))
                atoms.append((F(1, len(X)) if len(set(dig)) == n else F(0), dig))
            Z.append(("ord" if E == 1 else "nar", (n, atoms, (s,)*n, False)))
    # a weighted extra with frozen and live coordinates, total weight 1/2
    Z.append(("wext", (2, [(F(1, 2*p), (u, (u + R) % b)) for u in range(1, b, R)], (0, 2), True)))
    # an ordinary extra of total weight 1 - 1/p (Compatible), and the empty ordinary extra
    Z.append(("oext", (1, [(F(1, p), (x,)) for x in range(R, b, R)][:p-1], (s,), False)))
    Z.append(("empty", (0, [], (), False)))
    return Z

def inv(a, m):
    return pow(a, -1, m)

def root_paths(p, R, i, a0):
    b = p*R
    out = []
    v = inv(R**i % p**i, p**i) if i > 0 else 1
    for k in range(p**(i-1) if i >= 1 else 1):
        y = a0 + p*k
        u = R**i * (v * y**2 % p**i)
        w = R**i * (v * y**3 % p**i)
        d = []
        for q in range(i):
            d += [digit(b, q, u), digit(b, q, w)]
        out.append(tuple(d))
    return out

def mass(d, m, p, R):
    used = [0]*R
    seen = set()
    wt = F(1)
    for j in range(m):
        x = d[j]
        if x == 0 or x in seen:
            return F(0)
        c = x % R
        avail = p - 1 if c == 0 else p
        k = used[c]
        if not k < p // 2:
            return F(0)
        wt *= F(p, avail - k)
        used[c] += 1
        seen.add(x)
    return wt

def windows(p, R, n):
    b = p*R
    M = R**(n+1)
    for k in range(n+1):
        for t in range(n+1):
            if 2*M <= b**n and M*p**(n-k) <= b**n and M <= b**(n-t) and M*p**(n-t) <= b**(n-k):
                return (k, t)
    return None

def main():
    rnd = random.Random(26830)
    print("== deviation bound |dev| <= deficit + j M/p + i 2j(M+1)/p, minimal M per test ==")
    for (p, R, n, s) in [(11, 1, 2, 4), (13, 1, 2, 4), (7, 2, 2, 3), (11, 2, 2, 4), (5, 3, 1, 3), (13, 1, 3, 2)]:
        b = p*R
        Z = tests(p, R, n, s)
        win = windows(p, R, n)
        imax = min(s, b // 2)
        paths = set()
        for i in range(1, imax+1):
            for d in root_paths(p, R, i, 2):
                paths.add(d + (0,)*(2*imax - len(d)))
        for _ in range(150):
            paths.add(tuple(rnd.randrange(b) for _ in range(2*imax)))
        for _ in range(150):   # distinct nonzero letters
            paths.add(tuple(rnd.sample(range(1, b), 2*imax)))
        paths = sorted(paths)
        stats = {}
        fails = 0; mut_def = 0; mut_zero = 0; slack_min = None; zero_eq = True
        for kind, z in Z:
            ar = z[0]
            M = Mz(z, p)
            c0 = centre(z, 0, b)
            dfc = c0 - total(z)
            st = stats.setdefault(kind, [0, F(0), 0, 0])
            st[0] += 1
            st[1] = max(st[1], dfc)
            for d in paths:
                for i in range(0, imax+1):
                    val = value(z, i, d)
                    dv = val - centre(z, i, b)
                    bound = dfc + ar*M/p + i*2*ar*(M+1)/p
                    if abs(dv) > bound:
                        fails += 1
                    else:
                        sl = bound - abs(dv)
                        slack_min = sl if slack_min is None else min(slack_min, sl)
                    if abs(dv) > ar*M/p + i*2*ar*(M+1)/p:
                        st[2] += 1   # mutant: deficit left out
                    if abs(dv) > dfc + i*2*ar*(M+1)/p:
                        st[3] += 1   # mutant: zero letter not charged
                    if i == 0:
                        loss = total(z) - val
                        zl = sum((w for w, dig in z[1] if any(x == 0 for x in dig)), F(0))
                        if not (abs(dv) == dfc + loss and loss <= zl <= ar*M/p):
                            zero_eq = False
        print(f"p={p} R={R} n={n} s={s} windows(k,t)={win} paths={len(paths)} failures={fails} min slack={float(slack_min):.4g} depth-zero identity {zero_eq}")
        for kind, (cnt, mx, md, mz) in stats.items():
            extra = ""
            if kind in ("ord", "nar"):
                c = 1 if kind == "ord" else 4
                rec = F(n*(n-1), 2*p) if kind == "ord" else F(2*n*(n-1), p)
                extra = f" deficit<=n^2c/p {mx <= F(n*n*c, p)}; vs C4.63(i) bound {float(rec):.4g}: {mx <= rec}"
            print(f"   {kind}: tests {cnt}, max deficit {mx} ({float(mx):.4g}){extra}; mutant no-deficit fails {md}; mutant no-zero-charge fails {mz}")

    print("== weight bound mass(x,2i) <= exp(8 d^2/p) at d = i (4d <= p); mutant (1+2d/p)^(2i) ==")
    for (p, R, i) in [(11, 1, 2), (13, 1, 2), (17, 1, 2), (5, 2, 1), (7, 2, 1), (19, 1, 3)]:
        d = i
        assert 4*d <= p
        b = p*R
        bound = exp_lower(F(8*d*d, p))
        mut = (1 + F(2*d, p))**(2*i)
        if (b)**(2*i) <= 200000:
            src = product(range(b), repeat=2*i)
            label = "all"
        else:
            src = [tuple(rnd.sample(range(1, b), 2*i)) for _ in range(20000)]
            label = "random distinct nonzero"
        mx = F(0); cnt = 0; f1 = 0; f2 = 0
        for x in src:
            m = mass(x, 2*i, p, R)
            cnt += 1
            mx = max(mx, m)
            if m > bound: f1 += 1
            if m > mut: f2 += 1
        print(f"p={p} R={R} i=d={i} ({label} {cnt} paths): max mass {float(mx):.6f} <= e^(8d^2/p) lower {float(bound):.6f}: failures {f1}; mutant (1+2d/p)^(2i)={float(mut):.6f} failures {f2}")

    print("== obstruction witness: nu_1 1 at a0 = 2 (one root) ==")
    for p, R in [(5, 1), (11, 1), (11, 2), (13, 3)]:
        d = root_paths(p, R, 1, 2)[0]
        print(f"p={p} R={R}: first pair {d}, nu_1 1 = mass = {mass(d, 2, p, R)}")

if __name__ == "__main__":
    main()
