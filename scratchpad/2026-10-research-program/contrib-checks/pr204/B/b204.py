"""Referee B, PR 204: own checks of the tree of lifts for (Y0), b = p*R.
Written from the definitions (Lemma D of C4-QD), not from the contributed code.
Modes:
  verify p R depth            linear recursion vs direct CRT arithmetic (random nodes)
  exact  p R depth y0         exhaustive tree over good prefixes: counts, exact nu_i, max exclusions
  next   p R n                law of the offset of letter n+1 in a class mod R^(n+1) (formula (3))
  unif   p R i m y0           TV of (a, W2, W3) from uniform (Sec. 3.1), exhaustive over y mod p^i
  walk   p R mode seed [depth] [offsets]
         mode w: weighted measure (t prop. to weight ratio), u: uniform among good choices
         offsets: true (arithmetic), rand (random-model control), stuck (must-fail control)
"""
import sys, math, random, resource, time
from collections import Counter


def memcap(gb=2.5):
    lim = int(gb * 2**30)
    ok = []
    for r in ('RLIMIT_AS', 'RLIMIT_DATA', 'RLIMIT_RSS'):
        try:
            resource.setrlimit(getattr(resource, r), (lim, lim))
            ok.append(r)
        except Exception:
            pass
    print('memcap', ok, lim, flush=True)


def rss_check(gb=2.5):
    r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    if sys.platform == 'darwin':
        r = r / 2**30
    else:
        r = r / 2**20
    if r > gb:
        print('ABORT memory', r, flush=True)
        sys.exit(3)
    return r


def pinned(b):
    L = (b + 3) // 5
    return L, L // 2


class Node:
    __slots__ = ('k', 'y', 'U2', 'D2', 'U3', 'D3', 'Y2', 'YP', 'P1', 'P2', 'RK',
                 'rkinv', 'pkinvR', 'digits')

    def __init__(self, p, R):
        self.k = 0; self.y = 0; self.U2 = 0; self.D2 = 0; self.U3 = 0; self.D3 = 0
        self.Y2 = 0; self.YP = 0; self.P1 = 1; self.P2 = 1; self.RK = 1
        self.rkinv = 1; self.pkinvR = 1 % R; self.digits = []


class Tree:
    def __init__(self, p, R, offsets='true', rng=None):
        assert math.gcd(p, R) == 1
        self.p, self.R, self.b = p, R, p * R
        self.Rinv_p = pow(R, -1, p)
        self.pinv_R = pow(p, -1, R) if R > 1 else 0
        self.offsets = offsets
        self.rng = rng

    def offs(self, nd):
        R = self.R
        c2 = (-(nd.U2 % R) * nd.pkinvR) % R
        c3 = (-(nd.U3 % R) * nd.pkinvR) % R
        return c2, c3

    def cands(self, nd):
        """For each t in [0,p): (d2, d3). Offsets frozen by the parent."""
        p, R = self.p, self.R
        c2, c3 = self.offs(nd)
        D2p, D3p, yp, Y2p = nd.D2 % p, nd.D3 % p, nd.y % p, nd.Y2 % p
        P1p, P2p = nd.P1 % p, nd.P2 % p
        out = []
        for t in range(p):
            r2 = (D2p + 2 * yp * t + t * t * P1p) * nd.rkinv % p
            r3 = (D3p + 3 * Y2p * t + 3 * yp * t * t * P1p + t**3 * P2p) * nd.rkinv % p
            a2 = (r2 - c2) * self.Rinv_p % p
            a3 = (r3 - c3) * self.Rinv_p % p
            out.append((c2 + R * a2, c3 + R * a3))
        return out

    def child(self, nd, t, d2, d3, keep_digits=False):
        p, R = self.p, self.R
        n = Node.__new__(Node)
        num2 = nd.D2 + 2 * nd.y * t + t * t * nd.P1 - nd.RK * d2
        num3 = nd.D3 + 3 * nd.Y2 * t + 3 * t * t * nd.YP + t**3 * nd.P2 - nd.RK * d3
        q2, r2 = divmod(num2, p); q3, r3 = divmod(num3, p)
        assert r2 == 0 and r3 == 0
        u2, s2 = divmod(nd.U2 + nd.P1 * d2, R); u3, s3 = divmod(nd.U3 + nd.P1 * d3, R)
        assert s2 == 0 and s3 == 0
        n.k = nd.k + 1; n.D2 = q2; n.D3 = q3; n.U2 = u2; n.U3 = u3
        n.y = nd.y + t * nd.P1
        n.Y2 = nd.Y2 + 2 * t * nd.YP + t * t * nd.P2
        n.YP = p * (nd.YP + t * nd.P2)
        n.P1 = nd.P1 * p; n.P2 = nd.P2 * p * p; n.RK = nd.RK * R
        n.rkinv = nd.rkinv * self.Rinv_p % p
        n.pkinvR = nd.pkinvR * self.pinv_R % R if R > 1 else 0
        n.digits = nd.digits + [(d2, d3)] if keep_digits else None
        return n


def direct_digits(y, p, R, i):
    b = p * R
    P = p**i
    Ri = pow(R, -i, P)
    out = []
    for k in (2, 3):
        V = R**i * (Ri * pow(y, k, P) % P)
        ds = []
        for _ in range(i):
            V, d = divmod(V, b); ds.append(d)
        out.append(ds)
    return list(zip(out[0], out[1]))


def mode_verify(p, R, depth, trials=200):
    T = Tree(p, R)
    rng = random.Random(1)
    bad = 0
    for _ in range(trials):
        nd = Node(p, R); nd.digits = []
        for k in range(depth):
            cs = T.cands(nd)
            t = 2 if k == 0 else rng.randrange(p)
            nd = T.child(nd, t, *cs[t], keep_digits=True)
        if nd.digits != direct_digits(nd.y, p, R, depth):
            bad += 1
    print('verify', p, R, depth, 'trials', trials, 'mismatches', bad, flush=True)
    # mutant: wrong sign of the offset must mismatch
    T2 = Tree(p, R)
    orig = T2.offs
    T2.offs = lambda nd: tuple((-c) % R for c in orig(nd))
    mism = 0
    for _ in range(50):
        nd = Node(p, R); nd.digits = []
        try:
            for k in range(depth):
                cs = T2.cands(nd)
                t = 2 if k == 0 else rng.randrange(p)
                nd = T2.child(nd, t, *cs[t], keep_digits=True)
            if nd.digits != direct_digits(nd.y, p, R, depth):
                mism += 1
        except AssertionError:
            mism += 1
    print('verify mutant (offset sign flipped): runs failing', mism, 'of 50', flush=True)


def mode_exact(p, R, depth, y0):
    b = p * R
    T = Tree(p, R)
    cap = p // 2
    L, s = pinned(b)
    print(f'exact p={p} R={R} b={b} L={L} s={s} depth={depth} y0={y0}', flush=True)
    root = Node(p, R)
    cs = T.cands(root)
    d2, d3 = cs[y0 % p]
    lvl = []
    if d2 != 0 and d3 != 0 and d2 != d3:
        n = T.child(root, y0 % p, d2, d3)
        cnt = Counter([d2 % R, d3 % R])
        lvl = [(n, frozenset([d2, d3]), cnt, wt(cnt, p, cap))]
    for i in range(1, depth + 1):
        good = len(lvl)
        ret = [x for x in lvl if x[3] > 0]
        nu = sum(x[3] for x in ret) / p**(i - 1)
        model = p**(i - 1) * math.prod((b - j) / b for j in range(1, 2 * i + 1))
        claim = p**(i - 1) / (2 * 9**i)
        print(f' depth {i}: good {good} retained {len(ret)} nu {nu:.6f} model {model:.4g} '
              f'claim-shape {claim:.4g}', flush=True)
        if i == depth:
            break
        nxt = []
        maxexcl = 0
        for (nd, used, cnt, w) in lvl:
            cands = T.cands(nd)
            excl = 0
            for t, (e2, e3) in enumerate(cands):
                if e2 == 0 or e3 == 0 or e2 == e3 or e2 in used or e3 in used:
                    excl += 1
                    continue
                c2 = cnt.copy(); c2[e2 % R] += 1; c2[e3 % R] += 1
                nxt.append((T.child(nd, t, e2, e3), used | {e2, e3}, c2, wt(c2, p, cap)))
            maxexcl = max(maxexcl, excl)
        print(f'   level {i}: max excluded {maxexcl} (bound 4l+3 = {4*i+3})', flush=True)
        lvl = nxt
        if len(lvl) > 600000:
            print('  stop: too many nodes', flush=True); break
        rss_check()


def mode_proj(p, R, depth, l, y0=2):
    """Actual weighted mass nu_{j+l} against the projected one (Sec. 3.4, (2) with f = 1):
    nu_j * E[draw mass of l independent uniform pairs in the classes mod R^l]."""
    b = p * R
    T = Tree(p, R)
    cap = p // 2
    root = Node(p, R)
    d2, d3 = T.cands(root)[y0 % p]
    n = T.child(root, y0 % p, d2, d3)
    cnt = Counter([d2 % R, d3 % R])
    lvl = [(n, frozenset([d2, d3]), cnt, wt(cnt, p, cap))]
    nus = {1: lvl[0][3]}
    projs = {}
    Rl = R**l
    pinvRl = pow(p, -1, Rl)
    for i in range(1, depth + 1):
        ret = [x for x in lvl if x[3] > 0]
        nus[i] = sum(x[3] for x in ret) / p**(i - 1)
        if i + l <= depth:
            tot = 0.0
            for (nd, used, c0, w) in ret:
                cls = [(-(nd.U2 % Rl) * pow(pinvRl, i, Rl)) % Rl, (-(nd.U3 % Rl) * pow(pinvRl, i, Rl)) % Rl]
                words = [[[(C + Rl * k) // b**j % b for j in range(l)] for k in range(p**l)] for C in cls]
                M = 0.0
                for w2 in words[0]:
                    for w3 in words[1]:
                        u = set(used); cc = c0.copy(); r = 1.0
                        for j in range(l):
                            for a in (w2[j], w3[j]):
                                c = a % R
                                if a == 0 or a in u or cc[c] + 1 > cap:
                                    r = 0.0; break
                                r *= p / (p - (c == 0) - cc[c])
                                u.add(a); cc[c] += 1
                            if r == 0.0:
                                break
                        M += r
                tot += w * M / p**(2 * l)
            projs[i + l] = tot / p**(i - 1)
        if i == depth:
            break
        nxt = []
        for (nd, used, cnt, w) in lvl:
            for t, (e2, e3) in enumerate(T.cands(nd)):
                if e2 == 0 or e3 == 0 or e2 == e3 or e2 in used or e3 in used:
                    continue
                c2 = cnt.copy(); c2[e2 % R] += 1; c2[e3 % R] += 1
                nxt.append((T.child(nd, t, e2, e3), used | {e2, e3}, c2, wt(c2, p, cap)))
        lvl = nxt
        rss_check()
    for i in sorted(projs):
        print(f'proj p={p} R={R} l={l}: depth {i}: actual nu {nus[i]:.6f} projected {projs[i]:.6f} '
              f'rel.diff {(nus[i]-projs[i])/nus[i]:+.4f}', flush=True)


def mode_maxstat(p, R, seeds, offsets):
    """Uniform-among-good paths to the pinned depth: max offset load, its bin, square=cube offset rate."""
    b = p * R
    L, s = pinned(b)
    T = Tree(p, R)
    lam = 2 * s / R
    tail = lambda x: sum(math.exp(-lam + j * math.log(lam) - math.lgamma(j + 1)) for j in range(x, x + 400))
    res = []
    for seed in range(1, seeds + 1):
        rng = random.Random(seed)
        nd = Node(p, R); used = set(); load = Counter(); same = 0; k = 0
        for k in range(s):
            cands = T.cands(nd)
            if offsets == 'rand' and k >= 1:
                o2, o3 = rng.randrange(R), rng.randrange(R)
                shown = [(o2 + R * (d2 // R), o3 + R * (d3 // R)) for d2, d3 in cands]
            else:
                shown = cands
            ts = [2] if k == 0 else range(p)
            goods = [t for t in ts if shown[t][0] and shown[t][1] and shown[t][0] != shown[t][1]
                     and shown[t][0] not in used and shown[t][1] not in used]
            if not goods:
                break
            t = rng.choice(goods)
            e2, e3 = shown[t]
            same += (e2 % R == e3 % R)
            nd = T.child(nd, t, *cands[t])
            used.add(e2); used.add(e3); load[e2 % R] += 1; load[e3 % R] += 1
        c, mx = max(load.items(), key=lambda x: x[1])
        res.append(mx)
        print(f' seed {seed}: depth {nd.k}/{s} maxload {mx} at offset {c} (E#bins>=max {R*tail(mx):.3g}); '
              f'square=cube offset {same} times (expected {nd.k/R:.1f}); load of offset 0: {load[0]}', flush=True)
    print(f'maxstat p={p} R={R} offsets={offsets}: max loads {sorted(res)}', flush=True)


def wt(cnt, p, cap):
    w = 1.0
    for c, k in cnt.items():
        if k > cap:
            return 0.0
        m = p - (1 if c == 0 else 0)
        for j in range(k):
            w *= p / (m - j)
    return w


def mode_next(p, R, n):
    b = p * R
    worst = 0.0
    empty = 0
    for C in range(R**(n + 1)):
        h = Counter()
        for tt in range(p**n):
            w = C % R**n + tt * R**n          # the p^n words of [0,b^n) in class C mod R^n
            # offset of letter n: w + b^n c = C mod R^(n+1)
            c = ((C - w) // R**n * pow(p, -n, R)) % R
            h[c] += 1
        for c in range(R):
            dev = abs(h[c] * R / p**n - 1)
            worst = max(worst, dev)
            empty += h[c] == 0
    print(f'next p={p} R={R} n={n}: max |R*prop-1| = {worst:.4f}, empty offset cells {empty}, '
          f'R/p^n = {R/p**n:.4f}', flush=True)


def mode_unif(p, R, i, m, y0, cube_mutant=False):
    b = p * R
    r = i - m
    P = p**i
    Ri = pow(R, -i, P)
    h = Counter()
    n = 0
    for y in range(y0 % p, P, p):
        v2 = R**i * (Ri * y * y % P)
        v3 = R**i * (Ri * (y * y * 7 if cube_mutant else y**3) % P)
        W2, W3 = v2 // b**r, v3 // b**r
        h[(y % p**m, W2, W3)] += 1
        n += 1
    cells = p**(m - 1) * b**(2 * m)
    tv = 0.5 * (sum(abs(c / n - 1 / cells) for c in h.values()) + (cells - len(h)) / cells)
    print(f'unif p={p} R={R} i={i} m={m} y0={y0} mutant={cube_mutant}: roots {n}, cells {cells}, '
          f'TV {tv:.4f}, p^(-i/20) = {p**(-i/20):.4f}', flush=True)


def mode_walk(p, R, mode, seed, depth=None, offsets='true'):
    b = p * R
    L, s = pinned(b)
    depth = depth or s
    rng = random.Random(seed)
    T = Tree(p, R)
    cap = p // 2
    print(f'walk p={p} R={R} b={b} L={L} s={s} depth={depth} mode={mode} seed={seed} '
          f'offsets={offsets} cap={cap}', flush=True)
    nd = Node(p, R)
    used = set()
    load = Counter()
    lognu = 0.0
    logknuth = 0.0
    minav = p
    t0 = time.time()
    checkpoints = set(int(depth * f / 10) for f in range(1, 11))
    avsum = 0
    avn = 0
    prev = None
    for k in range(depth):
        cands = T.cands(nd)
        if offsets != 'true' and k >= 1:
            # control: replace the arithmetic offsets by random (or stuck) ones
            if offsets == 'rand':
                o2, o3 = rng.randrange(R), rng.randrange(R)
            else:
                o2 = o3 = prev
            cands = [((d2 - d2 % R + o2) if True else d2, (d3 - d3 % R + o3)) for (d2, d3) in cands]
        ts = [2] if k == 0 else range(p)
        ratios = []
        goods = []
        for t in ts:
            e2, e3 = cands[t]
            if e2 == 0 or e3 == 0 or e2 == e3 or e2 in used or e3 in used:
                continue
            c2, c3 = e2 % R, e3 % R
            k2 = load[c2]
            m2 = p - (c2 == 0)
            k3 = load[c3] + (c3 == c2)
            m3 = p - (c3 == 0)
            goods.append(t)
            if k2 + 1 > cap or k3 + 1 > cap:
                continue
            ratios.append((t, (p / (m2 - k2)) * (p / (m3 - k3))))
        nav = len(goods)
        if k >= 1:
            minav = min(minav, nav)
            avsum += nav; avn += 1
            logknuth += math.log(nav) if nav else float('-inf')
        if mode == 'w':
            mu = sum(r for _, r in ratios) / (p if k >= 1 else 1)
            if mu == 0:
                print(f' DEAD at level {k} (weighted measure killed this path)', flush=True)
                break
            lognu += math.log(mu)
            x = rng.random() * sum(r for _, r in ratios)
            for t, r in ratios:
                x -= r
                if x <= 0:
                    break
        else:
            if nav == 0:
                print(f' DEAD at level {k} (no good child)', flush=True)
                break
            t = rng.choice(goods)
        e2, e3 = cands[t]
        if offsets == 'true':
            nd = T.child(nd, t, e2, e3)
        else:
            d2o, d3o = T.cands(nd)[t]
            nd = T.child(nd, t, d2o, d3o)
        used.add(e2); used.add(e3)
        load[e2 % R] += 1; load[e3 % R] += 1
        prev = e2 % R
        if (k + 1) in checkpoints:
            i = k + 1
            lam = 1 - 2 * i / b
            mean = 2 * i / R
            touched = len(load)
            mx = max(load.values())
            # bin deviations |remaining/p - lambda| over ALL bins (untouched bins: remaining = p, or p-1 for bin 0)
            devs = [abs((p - load[c] - (c == 0)) / p - lam) for c in load]
            dmax = max(devs + ([abs(1 - lam)] if touched < R else []))
            nbad = sum(d >= 0.1 for d in devs) + ((R - touched) if abs(1 - lam) >= 0.1 else 0)
            # Poisson prediction of the number of bins with load >= mx
            lamP = mean
            tail = sum(math.exp(-lamP + j * math.log(lamP) - math.lgamma(j + 1)) for j in range(mx, mx + 400))
            print(f' i={i} lam={lam:.4f} meanload={mean:.3f} maxload={mx} (Poisson E#bins>=max {R*tail:.3g}) '
                  f'Dbin={dmax:.3f} bins|dev|>=0.1: {nbad} minav={minav} avgav={avsum/max(avn,1):.2f} '
                  f'log10nu={lognu/math.log(10):.3f} log10knuth={logknuth/math.log(10):.1f} '
                  f't={time.time()-t0:.0f}s rss={rss_check():.2f}GB', flush=True)
    i = nd.k
    hist = Counter(load[c] for c in range(R))
    lamP = 2 * i / R
    print(' final load histogram (load: bins, Poisson expectation):', flush=True)
    for j in sorted(hist):
        print(f'   {j}: {hist[j]}  {R*math.exp(-lamP + j*math.log(lamP) - math.lgamma(j+1)) if lamP > 0 else 0:.1f}', flush=True)
    claim = (s - 1) * math.log10(p) - math.log10(2) - s * math.log10(9)
    model = (s - 1) * math.log10(p) + sum(math.log10((b - j) / b) for j in range(1, 2 * s + 1))
    print(f' log10 claim bound {claim:.1f}; log10 random model {model:.1f}; log10 Knuth est (to depth {i}) '
          f'{logknuth/math.log(10):.1f}; log10 nu est {lognu/math.log(10):.3f}', flush=True)


if __name__ == '__main__':
    memcap()
    a = sys.argv[1:]
    m = a[0]
    if m == 'verify':
        mode_verify(int(a[1]), int(a[2]), int(a[3]))
    elif m == 'exact':
        mode_exact(int(a[1]), int(a[2]), int(a[3]), int(a[4]))
    elif m == 'maxstat':
        mode_maxstat(int(a[1]), int(a[2]), int(a[3]), a[4])
    elif m == 'proj':
        mode_proj(int(a[1]), int(a[2]), int(a[3]), int(a[4]))
    elif m == 'next':
        mode_next(int(a[1]), int(a[2]), int(a[3]))
    elif m == 'unif':
        mode_unif(int(a[1]), int(a[2]), int(a[3]), int(a[4]), int(a[5]), len(a) > 6)
    elif m == 'walk':
        mode_walk(int(a[1]), int(a[2]), a[3], int(a[4]),
                  int(a[5]) if len(a) > 5 and a[5] != '0' else None, a[6] if len(a) > 6 else 'true')
    print('DONE', flush=True)
