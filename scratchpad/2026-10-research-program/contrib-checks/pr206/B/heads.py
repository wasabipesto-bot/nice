# pr206 referee B: exact shortened-test counts on the TZ3 prefix progression (own code, stdlib only).
# Usage: python3 heads.py p P2 Q Dmax mode [arg] [e0mode]
#   mode = exact        : every multiple x of Mx with x/B in [1/2,3/4), all classes mod b-1
#   mode = sample n     : n uniform draws per class for 6 fixed classes
#   mode = dense n      : control: n uniform x in the band (all integers, no Mx) = continuous model
#   e0mode = y0 (default; a (Y0) class found by my own DFS) | adv (2s letters packed into [b/4, 9b/16)) | rand
import sys, random, resource, math

def membound(gb=2.5):
    lim = int(gb * 2**30)
    for r in (getattr(resource, 'RLIMIT_AS', None), getattr(resource, 'RLIMIT_DATA', None)):
        if r is None: continue
        try:
            resource.setrlimit(r, (lim, lim)); return
        except Exception:
            pass
def rss_guard():
    m = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss   # bytes on macOS
    if m > 2.5 * 2**30: sys.exit('memory bound exceeded')
membound()

p, P2, Q, Dmax = map(int, sys.argv[1:5]); mode = sys.argv[5]
arg = int(sys.argv[6]) if len(sys.argv) > 6 else 0
e0mode = sys.argv[7] if len(sys.argv) > 7 else 'y0'
b = p * P2 * Q; R = P2 * Q
assert b % 20 == 0
L = (b + 3) // 5; s = L // 2; e = L - 2 * s
assert e == 0 and s * 10 == b and s % 2 == 0
B = b ** s
Mx = p ** (2 * s) * P2 ** s * Q ** (s // 2)

def lowdigits(n, k):
    out = []
    for _ in range(k):
        n, r = divmod(n, b); out.append(r)
    return out

def find_y0():
    # eta mod p^i determines the low i digits of (R^s eta)^2, ^3 (they vanish mod R^i, fixed mod p^i).
    Rs = R ** s; nodes = [0]
    sys.setrecursionlimit(10000)
    def visit(i, eta, used):
        if i == s: return eta
        pi = p ** i; pi_b = b ** i
        for t in range(p):
            nodes[0] += 1
            if nodes[0] > 2_000_000: raise SystemExit('node cap')
            et = eta + t * pi
            if i == 0 and et % p == 0: continue
            y = Rs * et
            a = (y * y // pi_b) % b; c = (y ** 3 // pi_b) % b
            if a == 0 or c == 0 or a == c or a in used or c in used: continue
            used.add(a); used.add(c)
            r = visit(i + 1, et, used)
            if r is not None: return r
            used.discard(a); used.discard(c)
        return None
    eta = visit(0, 0, set())
    y = Rs * eta
    E = lowdigits(y * y, s) + lowdigits(y ** 3, s)
    assert len(set(E)) == 2 * s and 0 not in E
    return eta, E, nodes[0]

rng = random.Random(20261227)
if e0mode == 'y0':
    eta, E0, nodes = find_y0(); info = f'y0 eta found after {nodes} nodes'
elif e0mode == 'adv':
    lo, hi = -(-b // 4), (9 * b) // 16
    pool = list(range(lo, hi)); assert len(pool) >= 2 * s
    E0 = rng.sample(pool, 2 * s); info = f'adversarial E0 inside [{lo},{hi})'
else:
    E0 = rng.sample(range(1, b), 2 * s); info = 'random E0'
bad = set(E0) | {0}
zs = b - 1 - 2 * s

def p_d(d):
    v = 1.0
    for k in range(2 * d): v *= (zs - k) / b
    return v

POW = {k: (b ** (k * L - 1), b ** (k * L), b ** (k * L - Dmax)) for k in (2, 3)}

def first_fail(x):
    """largest d <= Dmax such that D_d(x) (pinned commonTop, cap d) passes; heads read from both ends."""
    lo, hi = x * B, x * B + B - 1
    heads = []
    for k in (2, 3):
        a, z = lo ** k, hi ** k
        lo_n, hi_n, f = POW[k]
        assert lo_n <= a and z < hi_n      # full lengths 2L, 3L, as the band requires
        ha, hz = lowdigits(a // f, Dmax)[::-1], lowdigits(z // f, Dmax)[::-1]
        heads.append((ha, hz))
    seen = set(bad)
    for i in range(Dmax):
        (sa, sz), (ca, cz) = heads
        if sa[i] != sz[i] or ca[i] != cz[i]: return i          # common head shorter than i+1
        u, v = sa[i], ca[i]
        if u == v or u in seen or v in seen: return i
        seen.add(u); seen.add(v)
    return Dmax

M = b - 1
lowx, highx = B // 2, (3 * B) // 4     # x/B in [1/2, 3/4)
print(f'b={b} p={p} P2={P2} Q={Q} s={s} {info}; Mx steps; log_b(N)={math.log(B/(M*Mx))/math.log(b):.3f}')
if mode == 'exact':
    cnt = [[0] * (Dmax + 1) for _ in range(M)]
    j0 = -(-lowx // Mx); j1 = (highx - 1) // Mx
    for j in range(j0, j1 + 1):
        x = Mx * j; r = x % M; f = first_fail(x)
        row = cnt[r]
        for d in range(f + 1): row[d] += 1
        if (j & 0xffff) == 0: rss_guard()
    tot = j1 - j0 + 1
    print(f'points {tot}, per class {tot / M:.1f}')
    print('d  p_d        passes  expected  ratio   chi2/df(E>=5)  maxdev(sd)  minratio maxratio classes_used')
    for d in range(Dmax + 1):
        pd = p_d(d); P = sum(c[d] for c in cnt); Ex = sum(c[0] for c in cnt) * pd
        chi = 0.0; df = 0; mx = 0.0; rmin, rmax = 9e9, 0
        for c in cnt:
            E = c[0] * pd
            if E >= 5:
                chi += (c[d] - E) ** 2 / E; df += 1
                mx = max(mx, abs(c[d] - E) / math.sqrt(E)); rmin = min(rmin, c[d] / E); rmax = max(rmax, c[d] / E)
        rho = P / Ex; chi2 = 0.0
        for c in cnt:
            E = c[0] * pd * rho
            if E >= 5: chi2 += (c[d] - E) ** 2 / E
        pm = 1.0
        for k in range(2 * d): pm *= (zs + 1 - k) / b
        print(f'{d:2d} {pd:.3e} {P:8d} {Ex:10.1f} {P / Ex:7.4f}  {chi / df if df else float("nan"):8.3f}   {mx:7.2f}   {rmin:7.3f} {rmax:7.3f} {df}  pooled-chi2/df {chi2 / df if df else float("nan"):6.3f}  mutant(z*+1) ratio {P / (sum(c[0] for c in cnt) * pm):7.4f}')
elif mode == 'exactcls':
    # every point of `arg` evenly spaced classes
    print('class points ' + ' '.join(f'd={d}' for d in range(Dmax + 1)))
    tot = [0] * (Dmax + 1); exp = [0.0] * (Dmax + 1)
    for q in range(arg):
        r = (q * M) // arg
        jr = (r * pow(Mx, -1, M)) % M
        k0 = -(-(-(-lowx // Mx) - jr) // M); k1 = ((highx - 1) // Mx - jr) // M
        c = [0] * (Dmax + 1)
        for k in range(k0, k1 + 1):
            x = Mx * (jr + M * k); assert x % M == r and lowx <= x < highx
            f = first_fail(x)
            for d in range(f + 1): c[d] += 1
        rss_guard()
        for d in range(Dmax + 1): tot[d] += c[d]; exp[d] += c[0] * p_d(d)
        print(f'{r:6d} {c[0]:6d} ' + ' '.join(f'{c[d] / (c[0] * p_d(d)):.3f}' for d in range(1, Dmax + 1)))
    print('pooled ratio passes/(points*p_d): ' + ' '.join(f'd={d}:{tot[d]}/{exp[d]:.0f}={tot[d] / exp[d]:.4f}' for d in range(Dmax + 1)))
elif mode in ('sample', 'dense'):
    classes = [0, 1, M // 3, M // 2, M - 2, M - 1]
    rows = []
    groups = classes if mode == 'sample' else ['dense']
    for r in groups:
        c = [0] * (Dmax + 1)
        for it in range(arg):
            if mode == 'sample':
                # x = Mx*j, x = r mod M, x in band: j = j_r + M*k
                jr = (r * pow(Mx, -1, M)) % M
                k0 = -(-(lowx // Mx - jr) // M); k1 = ((highx - 1) // Mx - jr) // M
                x = Mx * (jr + M * rng.randint(k0, k1))
            else:
                x = rng.randrange(lowx, highx)
            f = first_fail(x)
            for d in range(f + 1): c[d] += 1
        rows.append((r, c)); rss_guard()
    print('class  ' + ' '.join(f'd={d}:ratio' for d in range(Dmax + 1)))
    for r, c in rows:
        print(f'{r!s:>6} ' + ' '.join(f'{c[d]}/{c[0] * p_d(d):.0f}={c[d] / (c[0] * p_d(d)):.3f}' for d in range(Dmax + 1)))
