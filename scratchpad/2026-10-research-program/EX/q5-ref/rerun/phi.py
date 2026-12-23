# Independent recomputation of Phi(S,c) = prod_i F(e(c_i d^2/b)), F(phi) = sup_{beta real} |mean_{d<b} phi(d) e(beta d)|.
# Grid step 1/(64 b) on [0,1) (F is 1-periodic in beta), then golden-section refinement around the 12 best grid points.
import cmath, math, re, sys
def val(b, c, beta):
    return abs(sum(cmath.exp(2j*math.pi*(c*d*d/b + beta*d)) for d in range(b)))/b
def F(b, c):
    G = 64*b; h = 1.0/G
    vals = sorted(((val(b, c, t*h), t*h) for t in range(G)), reverse=True)[:12]
    best = 0.0
    for v, x in vals:
        lo, hi = x - h, x + h; g = (math.sqrt(5)-1)/2
        for _ in range(60):
            m1, m2 = hi - g*(hi-lo), lo + g*(hi-lo)
            if val(b, c, m1) > val(b, c, m2): hi = m2
            else: lo = m1
        best = max(best, val(b, c, (lo+hi)/2), v)
    return best
cache = {}
rows = []
for fn in sys.argv[1:]:
    for line in open(fn):
        m = re.match(r"\| (\d+) \| (\d) \| ([\d,]+); ([\d,]+) \| \d+ \| \S+ \| (\S+) \| (\S+) \| (\S+) \|", line)
        if not m: continue
        b, k = int(m.group(1)), int(m.group(2)); cs = [int(x) for x in m.group(4).split(",")]
        best, phi_a, ef_a = float(m.group(5)), float(m.group(6)), float(m.group(7).strip("*"))
        phi = 1.0
        for c in cs:
            if (b, c) not in cache: cache[(b, c)] = F(b, c)
            phi *= cache[(b, c)]
        print("b=%d |S|=%d c=%s  Phi_mine=%.5f Phi_author=%.5f rel.diff=%.1e  E_F(author best)=%.4f (author %.3f)" % (
            b, k, m.group(4), phi, phi_a, phi/phi_a-1, best/phi, ef_a))
