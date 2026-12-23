"""Compare exact bottom-digit laws (low.out, lowc.out from ref.c) with Lemma LOW's bounds."""
import re, math
def omega(n):
    s, p = set(), 2
    while p * p <= n:
        while n % p == 0: s.add(p); n //= p
        p += 1
    if n > 1: s.add(n)
    return len(s)
for fn in ('low.out', 'lowc.out'):
    worst = {}
    print("==", fn)
    for line in open(fn):
        d = {t.split('=')[0]: t.split('=')[-1] for t in line.split() if '=' in t}; b = int(d['b']); e = int(d['e']); t = int(d['t'])
        bpi = float(d['b*max_pi']); w = omega(b)
        if t == 0:
            bnd = (2 * e) ** w * b ** (1 - 1 / e)          # (iv): Z_e <= (2e)^omega b^(1-1/e)
            ok = bpi <= bnd + 1e-9
            tag = f"t=0 Z_e(b)={bpi:.0f} bound(iv)={bnd:.1f}"
        else:
            v = int(d['v']); G = float(d['G']); bii = float(d['bound_ii']); Gb = 3 * 3 ** w * b ** (v / 2)
            ok = bpi <= bii + 1e-9 and G <= Gb + 1e-9
            tag = f"t={t} b*pi={bpi:.4f} (ii)={bii:.4f} G={G:.3f} (iii)G-bound={Gb:.1f}"
        prime3 = (fn == 'low.out' and b >= 5 and bpi > 3 + 1e-9)
        if not ok or prime3 or fn == 'lowc.out':
            print(f"b={b} e={e} {tag} {'OK' if ok else 'VIOLATION'}{' >3/b!' if prime3 else ''}")
    if fn == 'low.out':
        mx = max((float({t.split('=')[0]: t.split('=')[-1] for t in l.split() if '=' in t}['b*max_pi']), l.split()[0], l.split()[1], l.split()[2]) for l in open(fn))
        print("primes: max over b, e, t of b*max_w pi =", mx)
