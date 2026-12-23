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


def advbest(fn):
    if not fn:
        return None
    for line in open(fn):
        if line.startswith('ADVBEST'):
            m = re.search(r'\|Delta\|=' + num, line)
            return float(m.group(1)), line
    return None


def restarts(fn):
    if not fn:
        return []
    return [float(re.search(r'\|Delta\|=' + num, l).group(1)) for l in open(fn) if l.startswith('adv restart')]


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
    if r: cands.append((r[0], 'gradient adversary (unimodular)'))
    cy = cyl(find(f'cyl_{c}.out'))
    if cy: cands.append((cy[0], f'cylinder {cy[1]} k={cy[2]} pat={cy[3]}'))
    dk = advbest(find(f'adv_{c}_diskcyl.out'))
    if dk: cands.append((dk[0], 'disk adversary from best cylinder'))
    for k, v in fams(find(f'fams_{c}.out')).items():
        if 'NULL' not in k: cands.append((v, 'family ' + k))
    return max(cands) if cands else None


import math
print()
print('| cell | worst real |Delta| | attained by | null-2 adversary | worst/null2 |')
print('|---|---|---|---|---|')
series = {}
for c in sorted(cells, key=key):
    w = worst(c); n2 = advbest(find(f'adv_{c}_null2.out'))
    b, L, D = map(int, re.findall(r'\d+', c))
    if w:
        series.setdefault((b, D), []).append((L, w[0], n2[0] if n2 else None, cyl(find(f'cyl_{c}.out'))))
        print(f"| {c} | {w[0]:.4f} | {w[1]} | {n2[0]:.4f} | {w[0] / n2[0]:.2f} |" if n2 else f"| {c} | {w[0]:.4f} | {w[1]} | – | – |")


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
