#!/usr/bin/env python3
"""C12.0 scoping probe for Dan Stoyell's conjecture 12 (roots made of two constant runs).  Written 2026-12-04 06:03 UTC.

Root: n = [a]*u + [c]*v in base b (u, v >= 1, a != c, a != 0), L = u + v digits.
Question (before any proof attempt): after the cheap exact filters
  F1  digit sum:      n^2 (n + 1) == b(b-1)/2  (mod b-1),  n == u a + v c
  F2  low block:      the low v digits of n^2 and n^3 depend on (c, v) only; they must be distinct
  F3  top block:      the leading digits of n^2 and n^3 forced on [A b^v, (A+1) b^v), A = a(b^u-1)/(b-1); distinct
  F4  F2 and F3 digit sets disjoint
how many (a, c, u) are left per base, and what do they look like?

KILL CRITERION (fixed before the first run): a proof attempt is opened only if the survivors per base stay
within a bounded number of families as b grows (short u or short v, or a/(b-1), c/(b-1) close to fractions of
small denominator).  If the count grows like a power of b with no such description, the conjecture needs the
middle stretches for generic parameters, and the line is parked as a multi-week computer-assisted project.
"""
import sys, time

def digits(x, b):
    d = []
    while x:
        x, r = divmod(x, b)
        d.append(r)
    return d  # low first

def run(b):
    m = b - 1
    if b % 5 == 1:
        return None
    L = -(-b // 5)
    target = (b * (b - 1) // 2) % m
    # F2: per c, J(c) and masks per v
    lowmask = {}
    J = [0] * b
    for c in range(b):
        x = 0
        masks = [0]
        for v in range(1, L):
            x = x + c * b ** (v - 1)
            s = (x * x) // b ** (v - 1) % b
            q = (x * x * x) // b ** (v - 1) % b
            mk = masks[-1]
            if (mk >> s) & 1 or s == q or (mk >> q) & 1:
                break
            masks.append(mk | (1 << s) | (1 << q))
            J[c] = v
        lowmask[c] = masks
    # F3: per (a, u)
    surv = []
    ntop = 0
    for a in range(1, b):
        A = 0
        for u in range(1, L):
            A = A * b + a
            v = L - u
            lo = A * b ** v
            hi = lo + b ** v - 1
            dl2, dh2 = digits(lo * lo, b), digits(hi * hi, b)
            dl3, dh3 = digits(lo ** 3, b), digits(hi ** 3, b)
            if len(dl2) + len(dl3) > b or len(dh2) + len(dh3) < b:
                continue
            forced = []
            for dl, dh in ((dl2, dh2), (dl3, dh3)):
                if len(dl) == len(dh):
                    i = len(dl) - 1
                    while i >= 0 and dl[i] == dh[i]:
                        forced.append(dl[i]); i -= 1
            mk = 0
            ok = True
            for d in forced:
                if (mk >> d) & 1:
                    ok = False; break
                mk |= 1 << d
            if not ok:
                continue
            ntop += 1
            for c in range(b):
                if c == a or J[c] < v:
                    continue
                if lowmask[c][v] & mk:
                    continue
                r = (u * a + v * c) % m
                if (r * r * (r + 1)) % m != target:
                    continue
                n = lo + c * (b ** v - 1) // m
                d2, d3 = digits(n * n, b), digits(n ** 3, b)
                full = len(d2) + len(d3) == b and len(set(d2 + d3)) == b
                # first repeated value's positions, for classification
                surv.append((a, c, u, v, len(forced), full))
    return L, J, ntop, surv

if __name__ == '__main__':
    bases = [int(x) for x in sys.argv[1:] if x != "-v"]
    for b in bases:
        t = time.time()
        res = run(b)
        if res is None:
            continue
        L, J, ntop, surv = res
        m = b - 1
        Js = sorted(J, reverse=True)
        nice = [s for s in surv if s[5]]
        short = sum(1 for s in surv if s[2] <= 3 or s[3] <= 3)
        print(f"b={b} L={L} words={(b-1)*(b-1)*(L-1)} topOK={ntop} maxJ={Js[0]} J>=L/2:{sum(1 for j in Js if 2*j>=L)} "
              f"survivors={len(surv)} short(u or v<=3)={short} nice={[(s[0],s[1],s[2],s[3]) for s in nice]} "
              f"t={time.time()-t:.1f}s", flush=True)
        if '-v' in sys.argv or len(surv) <= 12:
            for s in surv:
                print(f"   a={s[0]} ({s[0]/m:.4f}) c={s[1]} ({s[1]/m:.4f}) u={s[2]} v={s[3]} forced={s[4]}")
