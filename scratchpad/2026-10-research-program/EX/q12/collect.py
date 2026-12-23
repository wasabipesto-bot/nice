"""Q12: collect the run outputs (directories m4/ and ev/ copied from the M4 and eventeo) into the tables of the report.
Usage: python3 collect.py > tables.md"""
import glob, os, re

DIRS = ['m4', 'ev', '.']
num = r'([0-9.]+e[+-][0-9]+)'


def find(name):
    for d in DIRS:
        p = os.path.join(d, name)
        if os.path.exists(p):
            return p
    return None


def advbest1(fn):
    if not fn:
        return None
    for line in open(fn):
        if line.startswith('ADVBEST'):
            m = re.search(r'\|Delta\|=' + num, line)
            return float(m.group(1)), line
    return None


def advbest(fn):
    """best of adv_X.out and, if present, adv_XR.out (the extra random-start runs of m4c.sh, seed 2)"""
    a = advbest1(fn)
    if fn and fn.endswith('.out'):
        b = advbest1(find(os.path.basename(fn)[:-4] + 'R.out'))
        if b and (not a or b[0] > a[0]):
            return b
    return a


def restarts(fn):
    """restart values of adv_X.out, then those of adv_XR.out (random starts) appended"""
    if not fn:
        return []
    out = [float(re.search(r'\|Delta\|=' + num, l).group(1)) for l in open(fn) if l.startswith('adv restart')]
    f2 = find(os.path.basename(fn)[:-4] + 'R.out')
    if f2:
        out += [float(re.search(r'\|Delta\|=' + num, l).group(1)) for l in open(f2) if l.startswith('adv restart')]
    return out


def cyl(fn):
    """best real cylinder and its null-2 value; best per (bottom/top, k)"""
    if not fn:
        return None
    best = None
    for line in open(fn):
        if line.startswith('cyl '):
            m = re.match(r'cyl (\w+) k=(\d+) pat=(\d+) \|Delta\|=' + num + r'.*\|Dsamp\|=' + num + r' \|Dcarry\|=' + num +
                         r'.*null \|Delta\|=' + num, line)
            v = (float(m.group(4)), m.group(1), int(m.group(2)), int(m.group(3)), float(m.group(5)), float(m.group(6)), float(m.group(7)))
            if best is None or v[0] > best[0]:
                best = v
    return best


def sets(fn):
    if not fn:
        return None
    best = None
    for line in open(fn):
        if line.startswith('set pos'):
            m = re.match(r'set pos=(\d+) S=(\d+) \|Delta\|=' + num + r'.*null \|Delta\|=' + num, line)
            v = (float(m.group(3)), int(m.group(1)), int(m.group(2)), float(m.group(4)))
            if best is None or v[0] > best[0]:
                best = v
    return best


def fams(fn):
    out = {}
    if not fn:
        return out
    for line in open(fn):
        if line.startswith('fam '):
            m = re.match(r'fam (.*?) b=\d+ L=\d+ D=\d+ \|Delta\|=' + num, line)
            out[m.group(1)] = float(m.group(2))
    return out


cells = set()
for d in DIRS:
    for f in glob.glob(os.path.join(d, 'adv_b*_real.out')) + glob.glob(os.path.join(d, 'cyl_b*.out')):
        cells.add(re.search(r'(b\d+L\d+D\d+)', f).group(1))


def key(c):
    b, L, D = map(int, re.findall(r'\d+', c))
    return (D, b, L)


print('| cell | elems | adversary real (restarts) | null 1 | null 2 | real/null2 | best cylinder (real; its null 2) | disk from cyl | mean-field real / null |')
print('|---|---|---|---|---|---|---|---|---|')
for c in sorted(cells, key=key):
    r = advbest(find(f'adv_{c}_real.out')); n1 = advbest(find(f'adv_{c}_null.out')); n2 = advbest(find(f'adv_{c}_null2.out'))
    cy = cyl(find(f'cyl_{c}.out')); dk = advbest(find(f'adv_{c}_diskcyl.out')); fm = fams(find(f'fams_{c}.out'))
    el = ''
    for x in (r, n2, n1):
        if x:
            el = re.search(r'elems=(\d+)', x[1]).group(1); break
    rr = restarts(find(f'adv_{c}_real.out'))
    s = lambda x: f'{x[0]:.4f}' if x else '–'
    ratio = f'{r[0] / n2[0]:.2f}' if (r and n2) else '–'
    cys = f'{cy[0]:.4f} ({cy[1]} k={cy[2]} pat={cy[3]}; carry part {cy[5]:.4f}; null2 {cy[6]:.4f})' if cy else '–'
    mf = f"{fm.get('meanfield', float('nan')):.4f} / {fm.get('meanfield-NULL', float('nan')):.4f}" if fm else '–'
    print(f'| {c} | {el} | {s(r)} ({len(rr)}: {min(rr):.3f}–{max(rr):.3f}) | {s(n1)} | {s(n2)} | {ratio} | {cys} | {s(dk)} | {mf} |'
          if rr else f'| {c} | {el} | – | {s(n1)} | {s(n2)} | – | {cys} | {s(dk)} | {mf} |')


# ---- worst |Delta| per cell over every class, and decay fits ----
def worst(c):
    cands = []
    r = advbest(find(f'adv_{c}_real.out'))
    if r:
        rr = restarts(find(f'adv_{c}_real.out'))
        tag = 'gradient adversary, restart 0 = from the mean-field start (edge)' if rr and rr.index(max(rr)) == 0 else 'gradient adversary, random start (generic)'
        cands.append((r[0], tag))
    cy = cyl(find(f'cyl_{c}.out'))
    if cy: cands.append((cy[0], f'edge: cylinder, {cy[1]} k={cy[2]} positions, pattern {cy[3]} (base-b digits of the pattern, lowest digit = lowest position)'))
    dk = advbest(find(f'adv_{c}_diskcyl.out'))
    if dk: cands.append((dk[0], 'disk adversary from best cylinder'))
    st = sets(find(f'set_{c}.out'))
    if st:
        S = '{' + ', '.join(str(d) for d in range(16) if (st[2] >> d) & 1) + '}'
        cands.append((st[0], f'edge: indicator of digit set {S} at window position {st[1]}'))
    for k, v in fams(find(f'fams_{c}.out')).items():
        if 'NULL' not in k: cands.append((v, ('edge: ' if ('cylinder' in k or 'meanfield' in k or 'carrychain' in k) else '') + 'family ' + k))
    return max(cands) if cands else None


import math
print()
print('| cell | worst real |Delta| | attained by | null optimum (null 2; null 1 in brackets where null 2 did not run) | worst/null | worst/b^(-m/3), m = min(mu, 3L-l3) |')
print('|---|---|---|---|---|---|')
series = {}
for c in sorted(cells, key=key):
    w = worst(c); n2 = advbest(find(f'adv_{c}_null2.out')); n1 = advbest(find(f'adv_{c}_null.out'))
    b, L, D = map(int, re.findall(r'\d+', c))
    if w:
        series.setdefault((b, D), []).append((L, w[0], n2[0] if n2 else None, cyl(find(f'cyl_{c}.out'))))
        m = max(min(L - D - 3, L - 4 * D), 0); ref = b ** (-m / 3)
        nn = n2[0] if n2 else (n1[0] if n1 else None)
        ns = f'{n2[0]:.4f}' if n2 else (f'({n1[0]:.4f})' if n1 else '–')
        rs = f'{w[0] / nn:.2f}' if nn else '–'
        print(f"| {c} | {w[0]:.4f} | {w[1]} | {ns} | {rs} | {w[0] / ref:.2f} |")


def fit(pts):
    """least squares of log_b |Delta| against L: slope = -alpha, |Delta| ~ b^(-alpha L)."""
    n = len(pts)
    if n < 2: return None
    mx = sum(p[0] for p in pts) / n; my = sum(p[1] for p in pts) / n
    sxx = sum((p[0] - mx) ** 2 for p in pts)
    return -sum((p[0] - mx) * (p[1] - my) for p in pts) / sxx


print()
print('| (b, D) | L range | alpha (worst real) | alpha (null 2) | alpha (best cylinder) |')
print('|---|---|---|---|---|')
for (b, D), pts in sorted(series.items()):
    lb = math.log(b)
    pts = sorted(pts)
    aw = fit([(L, math.log(w) / lb) for L, w, n, cy in pts])
    an = fit([(L, math.log(n) / lb) for L, w, n, cy in pts if n])
    ac = fit([(L, math.log(cy[0]) / lb) for L, w, n, cy in pts if cy and cy[0] > 0])
    f = lambda a: f'{a:.3f}' if a is not None else '–'
    print(f'| ({b}, {D}) | {pts[0][0]}–{pts[-1][0]} | {f(aw)} | {f(an)} | {f(ac)} |')

# fit against the number of base points N0 = b^L - b^(L-1), all D = 1 cells together: |Delta| ~ N0^(-beta)
print()
for label, idx in (('worst real', 1), ('null-2 adversary', 2)):
    pts = []
    for (b, D), ser in series.items():
        if D != 1: continue
        for L, w, n, cy in ser:
            v = (w, n)[idx - 1]
            if v: pts.append((math.log(b ** L - b ** (L - 1)), math.log(v)))
    if len(pts) >= 2:
        nn = len(pts); mx = sum(p[0] for p in pts) / nn; my = sum(p[1] for p in pts) / nn
        beta = -sum((p[0] - mx) * (p[1] - my) for p in pts) / sum((p[0] - mx) ** 2 for p in pts)
        print(f'D = 1, all bases, {label}: |Delta| ~ N0^(-{beta:.3f}) over {nn} cells')

# the sampling floor: null optimum against sqrt(P/N0), P = 2(b-1)(Wc+Ws) real parameters, N0 base points
print()
print('| cell | N0 | P | sqrt(P/N0) | null 1 / sqrt(P/N0) | null 2 / sqrt(P/N0) | generic real / sqrt(P/N0) |')
print('|---|---|---|---|---|---|---|')
for c in sorted(cells, key=key):
    b, L, D = map(int, re.findall(r'\d+', c))
    N0 = b ** L - b ** (L - 1); P = 2 * (b - 1) * (L + 10 * D + 6); h = (P / N0) ** 0.5
    n1 = advbest(find(f'adv_{c}_null.out')); n2 = advbest(find(f'adv_{c}_null2.out'))
    rr = restarts(find(f'adv_{c}_real.out'))
    gen = max(rr[1:]) if len(rr) > 1 else None
    f = lambda x: f'{x / h:.2f}' if x is not None else '–'
    print(f"| {c} | {N0} | {P} | {h:.4f} | {f(n1[0] if n1 else None)} | {f(n2[0] if n2 else None)} | {f(gen)} |")

# edge series: best cylinder and best digit-set indicator per cell, each with its null-2 value and parts
print()
print('| cell | best cylinder: |Delta| (Dsamp, Dcarry) / null 2 | best set indicator: |Delta| / null 2 | mean field real / null |')
print('|---|---|---|---|')
for c in sorted(cells, key=key):
    cy = cyl(find(f'cyl_{c}.out')); st = sets(find(f'set_{c}.out')); fm = fams(find(f'fams_{c}.out'))
    rr = restarts(find(f'adv_{c}_real.out')); n2r = restarts(find(f'adv_{c}_null2.out'))
    mfr = fm.get('meanfield', rr[0] if rr else None); mfn = fm.get('meanfield-NULL', n2r[0] if n2r else None)
    a = f'{cy[0]:.4f} ({cy[4]:.4f}, {cy[5]:.4f}) / {cy[6]:.5f}' if cy else '–'
    S = ('{' + ', '.join(str(d) for d in range(16) if (st[2] >> d) & 1) + '}') if st else ''
    bb = f'{st[0]:.4f} (position {st[1]}, S = {S}) / {st[3]:.5f}' if st else '–'
    m = f'{mfr:.4f} / {mfn:.4f}' if (mfr is not None and mfn is not None) else '–'
    print(f'| {c} | {a} | {bb} | {m} |')
