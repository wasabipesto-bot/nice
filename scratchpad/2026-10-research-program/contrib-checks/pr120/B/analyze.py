"""PR 120 referee B: analysis of enum_<b>.txt (own code)."""
import sys, glob, re
from math import sqrt, exp, pi, comb

def load(fn):
    L = open(fn).read().split('\n')
    head = L[0].split()
    h = dict(zip(head[0::2], head[1::2]))
    b = int(h['b'])
    parts3 = [int(x) for x in L[0].split('parts3')[1].split()]
    cls = []
    hist = {}
    for line in L[1:]:
        if line.startswith('class'):
            t = line.split(); d = dict(zip(t[0::2], t[1::2]))
            cls.append({k: int(v) for k, v in d.items()})
        elif line.startswith('hist'):
            t = line.split(); hist[(int(t[1]), int(t[2]))] = [int(x) for x in t[3:]]
    return b, h, parts3, cls, hist

def binom_central(b, h, tgt):
    p = h / b
    return comb(b, tgt) * p ** tgt * (1 - p) ** (b - tgt)

files = sorted(glob.glob('enum_*.txt'), key=lambda f: int(re.findall(r'\d+', f)[0]))
print('== half-count: sqrt(b) * Pr(count = floor(b/2)) for intervals of floor/ceil(b/2) labels')
print('   H0=[0,fl) H1=[0,ce) H2=[q,q+ce) H3=[q,q+fl), q=floor(b/4); pooled | sieve | class min..max; binomial reference')
for fn in files:
    b, h, parts3, cls, hist = load(fn)
    Ntot = sum(c['N'] for c in cls)
    sv = [c for c in cls if c['sieve']]
    Ns = sum(c['N'] for c in sv)
    row = []
    for key, hh in (('H0', b // 2), ('H1', (b + 1) // 2), ('H2', (b + 1) // 2), ('H3', b // 2)):
        if b % 2 == 0 and key in ('H1', 'H2'): continue
        pooled = sqrt(b) * sum(c[key] for c in cls) / Ntot
        sieve = sqrt(b) * sum(c[key] for c in sv) / Ns if Ns else float('nan')
        per = [sqrt(b) * c[key] / c['N'] for c in cls if c['N'] > 0]
        ref = sqrt(b) * binom_central(b, hh, b // 2)
        row.append(f'{key}: {pooled:.3f} | {sieve:.3f} | {min(per):.3f}..{max(per):.3f} (bin {ref:.3f})')
    print(f'b={b:2d} N={Ntot:>11d} sieve N={Ns:>10d}  ' + '; '.join(row))

print('\n== conditional digit laws at interior positions P1 (square middle), P2 = P1+1, P3 (cube middle)')
print('   cond 0 = all roots, 1 = two-part balanced [0,fl(b/2)) count = fl(b/2), 2 = three-part balanced')
print('   single: max_a |b f(a) - 1| and chi2/df; pairs aggregated by part: ratio obs/uniform-product for same-part and')
print('   different-part pairs, the without-replacement prediction in brackets, and 1-sigma noise')
for fn in files:
    b, h, parts3, cls, hist = load(fn)
    if b < 17: continue
    t1, t2 = b // 3, (2 * b) // 3
    for set_ in (0, 1):
        for cond in (0, 1, 2):
            H = hist[(cond, set_)]
            s1 = H[:b]; s3 = H[b:2 * b]; p12 = H[2 * b:2 * b + b * b]; p13 = H[2 * b + b * b:]
            n = sum(s1)
            if n == 0: continue
            out = []
            for nm, s in (('P1', s1), ('P3', s3)):
                dev = max(abs(b * x / n - 1) for x in s)
                chi = sum((x - n / b) ** 2 / (n / b) for x in s) / (b - 1)
                out.append(f'{nm} maxdev {dev:.3f} chi2/df {chi:.2f}')
            if cond == 2:
                part = lambda a: 0 if a < t1 else (1 if a < t2 else 2)
                sizes = [t1, t2 - t1, b - t2]
            else:
                part = lambda a: 0 if a < b // 2 else 1
                sizes = [b // 2, b - b // 2]
            for nm, pp in (('P1P2', p12), ('P1P3', p13)):
                same_o = sum(pp[a * b + c] for a in range(b) for c in range(b) if part(a) == part(c)) / n
                diff_o = 1 - same_o
                same_u = sum((m / b) ** 2 for m in sizes); diff_u = 1 - same_u
                same_w = sum(m * (m - 1) for m in sizes) / (b * (b - 1)); diff_w = 1 - same_w
                se = sqrt(same_u * (1 - same_u) / n) / same_u
                if cond == 0:
                    out.append(f'{nm} same {same_o/same_u:.4f} diff {diff_o/diff_u:.4f} (+-{se:.4f})')
                else:
                    out.append(f'{nm} same {same_o/same_u:.4f}[{same_w/same_u:.4f}] diff {diff_o/diff_u:.4f}[{diff_w/diff_u:.4f}] (+-{se:.4f})')
            print(f'b={b:2d} {"sieve " if set_ else "pooled"} cond {cond} n={n:>10d}: ' + '; '.join(out))
