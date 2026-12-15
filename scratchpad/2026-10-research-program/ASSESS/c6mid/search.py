# Small parameter search in the block-formula family (recipe.py) for the CERTIFIED objective: the union of digit
# values in runs (>= 3 elements, constant step +-1/+-2) of n^2 (stride 1) and n^3 (stride m), from exact digits
# (c6score). Usage: python3 -I search.py k stage [args]. Runs on eventeo, one process (c6score called in batches).
import sys, os, math, subprocess, json, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from recipe import row, Rf, fhead

k = int(sys.argv[1]); stage = sys.argv[2]
b = 1 << k; p = b - 1; L = (b + 3) // 5; T = 3 * b // 4
D3 = math.gcd(3, p)
TMP = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'tmp_%d' % k)
os.makedirs(TMP, exist_ok=True)
EXE = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'c6w')
t0 = time.time()


def spec_terms(r):
    E = r['s'] * r['m']
    t = [(L - 3, r['f'] * p * p), (E, r['A']), (0, r['C'])]
    for i in range(1, r['s']):
        t.append((E - i * r['m'], (r['B'] + (i - 1) * r['Dl']) % r['M']))
    return E, t


def evaluate(cands):
    """cands: list of parameter dicts -> list of (cert, D, ok) (None if the recipe rejects)."""
    files, idx = [], []
    for j, c in enumerate(cands):
        try:
            r = row(k, c['m'], c['s'], c['V'], c['v'], c['u'], c['g'], c['a'], c['c'])
        except (AssertionError, ValueError):
            continue
        E, t = spec_terms(r)
        fn = os.path.join(TMP, 'c%d.spec' % j)
        with open(fn, 'w') as f:
            f.write('%d %d %d %d %d\n' % (k, L, E, c['m'], len(t)))
            for pos, v in t:
                f.write('%d %d\n' % (pos, v))
        files.append(fn); idx.append(j)
    out = [None] * len(cands)
    if files:
        res = subprocess.run([EXE, 'pscore', '6', '9'] + files, capture_output=True, text=True, timeout=550).stdout.split('\n')
        for j, line in zip(idx, res):
            fn, ok, D, cert, used, tag, pc, marg = line.split()
            out[j] = (int(pc), int(D), int(ok))   # objective: runs at clean positions, exact term sites, windows 6/9
    return out


def fix3(c):
    """even k: the recipe needs a = K0 and c = -(s-1)(u-g) - K2 (mod 3); adjust upward by < 3."""
    if D3 == 1:
        return c
    v, V, m = c['v'], c['V'], c['m']
    v2 = v - V
    h = Rf(v, p); z = Rf(-v2 - m, p)
    K0 = (3 * h - v) // p; K2 = (3 * z + v2 + m) // p
    c = dict(c)
    c['a'] = (c['a'] + (K0 - c['a']) % 3) % p
    c['c'] = (c['c'] + (-(c['s'] - 1) * (c['u'] - c['g']) - K2 - c['c']) % 3) % p
    return c


def configs(mlo, mhi, smin_ratio=3):
    out = []
    for m in range(mlo, mhi + 1):
        if k % 2 == 1 and m % 3 == 0:
            continue
        if k % 2 == 0 and m % 3 != 0:
            continue
        for t in range(0, (m + 11) // 12):
            if (m - t) % 5 or (k % 2 == 0 and (m - t) % 15):
                continue
            for g in (-3, 0, 3):
                num = ((m - t) // 5) * p + 3 * g
                if num % m:
                    continue
                F = num // m
                if k % 2 == 0 and F % 3:
                    continue
                s = (2 * F + m) // (2 * m)
                s = min(s, (L - 3) // m)
                if s < smin_ratio * m:
                    continue
                V = F - s * m
                for u in (-2, -1, 1, 2):
                    if not (1 <= abs(g - 2 * u) <= 2 and 1 <= abs(u - g) <= 2):
                        continue
                    for q in (6, 12):
                        if g == 0 and ((q // 2) * V) % 2:
                            continue
                        out.append(dict(m=m, t=t, g=g, s=s, V=V, u=u, q=q))
    return out


def vval(cf, x):
    v = round((p + cf['s']) / cf['q'] + cf['V'] / 2 + x * cf['m'] / 4)
    if k % 2 == 0:
        v += (-v) % 3
    return v


def grid(cf, v, G):
    cs = []
    for i in range(G):
        for j in range(G):
            c = dict(cf); c['v'] = v; c['a'] = (2 * i + 1) * p // (2 * G); c['c'] = (2 * j + 1) * p // (2 * G)
            cs.append(fix3(c))
    return cs


def refine(c, sc, step0, rounds=8):
    best, bs = c, sc
    step = step0
    for _ in range(rounds):
        improved = True
        while improved:
            improved = False
            nb = []
            for da, dc in ((step, 0), (-step, 0), (0, step), (0, -step), (step, step), (-step, -step), (step, -step), (-step, step)):
                n = dict(best); n['a'] = (n['a'] + da) % p; n['c'] = (n['c'] + dc) % p
                nb.append(fix3(n))
            res = evaluate(nb)
            for n, r in zip(nb, res):
                if r and r[2] and r[0] > bs[0]:
                    best, bs, improved = n, r, True
        step = max(1, step // 2)
    return best, bs


def show(tag, c, r):
    print('%s %s cert=%d (%.5f b, %+d vs 3b/4) D=%d (%.5f b) [%.0fs]' % (tag, json.dumps({x: c[x] for x in c}), r[0], r[0] / b,
          r[0] - T, r[1], r[1] / b, time.time() - t0), flush=True)


if stage == 'local':
    # around a given row: m t g u V s v a c (from recipe.recover)
    m, t, g, u, V, s, v, a, c = map(int, sys.argv[3:12])
    G = int(sys.argv[12]) if len(sys.argv) > 12 else 16
    base = dict(m=m, t=t, g=g, s=s, V=V, u=u, q=0, v=v, a=a, c=c)
    r0 = evaluate([base])[0]; show('given', base, r0)
    cands = grid(base, v, G)
    res = evaluate(cands)
    order = sorted([(r[0], i) for i, r in enumerate(res) if r and r[2]], reverse=True)[:3]
    for sc, i in order:
        show('grid', cands[i], res[i])
    best, bs = base, r0
    for sc, i in order + [(r0[0], -1)]:
        c0 = cands[i] if i >= 0 else base
        r = res[i] if i >= 0 else r0
        cb, rb = refine(c0, r, p // (2 * G))
        show('refined', cb, rb)
        if rb[0] > bs[0]:
            best, bs = cb, rb
    show('BEST', best, bs)
elif stage == 'scan':
    mlo, mhi, G = int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
    xs = [int(x) for x in sys.argv[6].split(',')] if len(sys.argv) > 6 else [-1]
    ratio = int(sys.argv[7]) if len(sys.argv) > 7 else 3
    cfs = configs(mlo, mhi, ratio)
    print('configs', len(cfs), flush=True)
    top = []
    for cf in cfs:
        for x in xs:
            v = vval(cf, x)
            cands = grid(cf, v, G)
            res = evaluate(cands)
            ok = [(r[0], i) for i, r in enumerate(res) if r and r[2]]
            if not ok:
                continue
            sc, i = max(ok)
            top.append((sc, cands[i], res[i]))
            show('cfg x=%d' % x, cands[i], res[i])
    top.sort(key=lambda z: -z[0])
    print('TOP', flush=True)
    for sc, c, r in top[:5]:
        show('top', c, r)
    for sc, c, r in top[:4]:
        cb, rb = refine(c, r, p // (2 * G))
        show('BEST-refined', cb, rb)
