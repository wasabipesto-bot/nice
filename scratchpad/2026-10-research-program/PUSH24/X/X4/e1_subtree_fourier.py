"""X4 / E1: exact digit-wise Fourier expansion of a product event on one subtree, full frequency range.

Subtree: n in the nice range of base b, n = r (mod b^s), and the leading j digits of n fixed (j may be 0).
Certified positions: positions of n^e (e = 2 or 3) whose digit is constant over the subtree. U = their values
(both powers); subtrees where U repeats are skipped (the trees kill them). C = complement of U.
Event E_e: every non-constant position of n^e has its digit in C (necessary for niceness, a product of
single-digit indicators, the shape BLUEPRINT-6 D3 expands).
Expansion on Z/N, N = b^len(n^e): g(m) = sum_A ghat(A) e(A m / N), ghat(A) = prod_t phi_t(A b^t / N),
phi_t(theta) = b^-1 sum_{d allowed at t} e(-d theta)  (digit-wise factorisation).
Count of E_e on the subtree = sum_A ghat(A) S(A), S(A) = sum_x e(A n_x^e / N)  (checked exactly).
Reported per subtree: X, #nice, #E_e, T = sum_A |ghat||S| (the best possible absolute-value certificate),
max over 64 random translates v of #{x : g(n_x^e - v)} (T must be >= it, and >= 1),
k* = smallest k such that keeping the k largest |ghat S| terms exactly and bounding the rest by their exact
moduli gives a bound < 1 (only when #E_e = 0), and how many of the kept terms are 'structured'
(A divisible by b^(w-s): frequencies that see only the low s digits, i.e. the low-tree node).
usage: python3 -I e1_subtree_fourier.py b e s j [maxsub]
"""
import sys, cmath, math, random

def digits(x, b):
    out = []
    while x:
        out.append(x % b); x //= b
    return out

def nice_range(b):
    lo = 1
    while len(digits(lo*lo, b)) + len(digits(lo**3, b)) < b: lo += 1
    hi = lo
    while len(digits(hi*hi, b)) + len(digits(hi**3, b)) == b: hi += 1
    return lo, hi  # [lo, hi)

def main():
    b, e, s, j = (int(a) for a in sys.argv[1:5])
    maxsub = int(sys.argv[5]) if len(sys.argv) > 5 else 10**9
    lo, hi = nice_range(b)
    Ln = len(digits(lo, b)); w = len(digits(lo**e, b)); N = b**w
    TWO_PI = 2*math.pi
    # phi tables: phi_t depends on A mod b^(w-t)
    groups = {}
    for n in range(lo, hi):
        lead = n // b**(Ln - j) if j else 0
        groups.setdefault((n % b**s, lead), []).append(n)
    random.seed(12345)
    print(f"# b={b} e={e} s={s} j={j} range=[{lo},{hi}) w={w} N={N} subtrees={len(groups)}")
    print("# r lead | X nice E_e | T maxTranslate | k* kstruct | k*/X  nonzero_ghat")
    rows = 0; summary = []
    for (r, lead), pts in sorted(groups.items()):
        if rows >= maxsub: break
        pw = [n**e for n in pts]
        pw2 = [n*n for n in pts]; pw3 = [n**3 for n in pts]
        dig2 = [digits(m, b) for m in pw2]; dig3 = [digits(m, b) for m in pw3]
        l2 = len(dig2[0]); l3 = len(dig3[0])
        const2 = [t for t in range(l2) if all(d[t] == dig2[0][t] for d in dig2)]
        const3 = [t for t in range(l3) if all(d[t] == dig3[0][t] for d in dig3)]
        U = [dig2[0][t] for t in const2] + [dig3[0][t] for t in const3]
        if len(set(U)) < len(U): continue
        C = set(range(b)) - set(U)
        consts = const2 if e == 2 else const3
        digs = dig2 if e == 2 else dig3
        X = len(pts)
        nice = sum(1 for a, c in zip(dig2, dig3) if len(set(a + c)) == b and len(a) + len(c) == b)
        cntE = sum(1 for d in digs if all(d[t] in C for t in range(w) if t not in consts))
        # phi tables
        allowed = [list(range(b)) if t in consts else sorted(C) for t in range(w)]
        phit = []
        for t in range(w):
            M = b**(w - t)
            tab = [sum(cmath.exp(-1j*TWO_PI*d*a/M) for d in allowed[t])/b for a in range(M)]
            phit.append((M, tab))
        terms = []; total = 0j; T = 0.0; nz = 0
        for A in range(N):
            gh = 1+0j
            for (M, tab) in phit:
                gh *= tab[A % M]
                if gh == 0: break
            if abs(gh) < 1e-15: continue
            nz += 1
            S = sum(cmath.exp(1j*TWO_PI*((A*m) % N)/N) for m in pw)
            tau = gh*S
            total += tau
            a = abs(tau); T += a
            terms.append((a, tau, A))
        assert abs(total - cntE) < 1e-6, (total, cntE)
        # translates
        best = 0
        for _ in range(64):
            v = random.randrange(N)
            c = 0
            for m in pw:
                dd = digits((m - v) % N, b) + [0]*w
                if all(dd[t] in allowed[t] for t in range(w)): c += 1
            best = max(best, c)
        # guaranteed translate with >= 1: v = n_0^e - m*, m* any allowed residue
        mstar = sum(allowed[t][0]*b**t for t in range(w))
        v0 = (pw[0] - mstar) % N
        c0 = sum(1 for m in pw if all((digits((m - v0) % N, b)+[0]*w)[t] in allowed[t] for t in range(w)))
        best = max(best, c0)
        kstar = '-'; kstruct = '-'
        if cntE == 0:
            terms.sort(key=lambda z: -z[0])
            tail = T; kept = 0j
            for k, (a, tau, A) in enumerate(terms, 1):
                tail -= a; kept += tau
                if kept.real + tail < 1 - 1e-9:
                    kstar = k
                    kstruct = sum(1 for z in terms[:k] if z[2] % (b**(w - s)) == 0)
                    break
        ratio = (kstar / X) if kstar != '-' else float('nan')
        print(f"{r:6d} {lead:3d} | {X:4d} {nice:2d} {cntE:4d} | {T:12.3f} {best:4d} | {kstar} {kstruct} | {ratio:8.2f} {nz}")
        summary.append((X, nice, cntE, T, best, kstar))
        rows += 1
    emp = [z for z in summary if z[2] == 0]
    print(f"# subtrees reported {len(summary)}; with E_e empty {len(emp)}; min T over all {min(z[3] for z in summary):.3f}")
    if emp:
        ks = [z[5]/z[0] for z in emp]
        print(f"# k*/X over E_e-empty subtrees: min {min(ks):.2f} median {sorted(ks)[len(ks)//2]:.2f} max {max(ks):.2f}")
        print(f"# k*/N: median {sorted(z[5] for z in emp)[len(emp)//2]/N:.4f}")

main()
