# PR 208 referee B: own transcription of the pinned join definitions, family-G identities, rectangle test,
# exact prefix fractions at small G-like bases. Standard library only. Memory bound: RLIMIT_AS if accepted,
# otherwise an RSS check (abort above 2 GB).
import random, resource, sys
from math import comb
try:
    resource.setrlimit(resource.RLIMIT_AS, (2_500_000_000, 2_500_000_000))
except Exception:
    pass
def rss_ok():
    r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss  # bytes on macOS
    if r > 2_000_000_000:
        print("RSS bound exceeded"); sys.exit(3)

def digits(b, n):            # Nat.digits: least significant first, [] for 0
    out = []
    while n:
        out.append(n % b); n //= b
    return out
def ln_(b, n): return len(digits(b, n))
def dig(b, n, i): return n // b**i % b
def lowDigits(b, n, k): return [dig(b, n, i) for i in range(k)]
def commonTop(b, u, v, k):
    if ln_(b, u) != ln_(b, v): return []
    du, dv = digits(b, u)[::-1], digits(b, v)[::-1]
    out = []
    for p, q in zip(du, dv):
        if p != q: break
        out.append(p)
    return out[:k]
def rootLen(b): return (b + 3) // 5
def inA(b, n):
    L = rootLen(b)
    if not n < b**((b - 2) // 5 + 1): return False
    if ln_(b, n*n) + ln_(b, n**3) != b: return False
    return (n*n + n**3) % (b - 1) == (b*(b - 1)//2) % (b - 1)
def forced(b, x, y):
    s = rootLen(b)//2; B = b**s; n = x*B + y
    return (lowDigits(b, n*n, s) + lowDigits(b, n**3, s) +
            commonTop(b, (x*B)**2, (x*B + B - 1)**2, s) + commonTop(b, (x*B)**3, (x*B + B - 1)**3, s))
def window(b, x, y):
    s = rootLen(b)//2; n = x*b**s + y; L = rootLen(b)
    return [dig(b, n**3, L + i) for i in range(s)]
def passes(b, x, y):
    s = rootLen(b)//2; f = forced(b, x, y); w = set(window(b, x, y))
    return inA(b, x*b**s + y) and len(set(f)) == len(f) and not (set(f) & w)

# family-G objects (my definitions from FIRST.md)
def H(b, s, x):  # first s digits of x^2 and of x^3, most significant first
    return digits(b, x*x)[::-1][:s] + digits(b, x**3)[::-1][:s]
def E(b, s, y):
    return lowDigits(b, y*y, s) + lowDigits(b, y**3, s)
def W(b, s, y):
    B = b**s; return lowDigits(b, y**3 // (B*B), s)
def is_sublist(a, c):
    it = iter(c); return all(any(t == u for u in it) for t in a)

def grid(b, s, P, r, mx=None, lo=(1, 2), hi=(199, 200)):
    B = b**s; Mx = P**(2*s) if mx is None else mx
    k0 = -(-B*lo[0] // (lo[1]*Mx)); k1 = -(-B*hi[0] // (hi[1]*Mx))  # x/B in [lo, hi)
    for k in range(k0, k1):
        x = Mx*k
        if x % (b - 1) == r: yield x

def identities(rng):
    print("== identities: window, sublist, low digits (random family pairs) and mutants")
    for (b, P, Q) in [(30, 3, 10), (40, 5, 8), (60, 3, 20), (60, 4, 15), (70, 7, 10), (90, 5, 18), (100, 4, 25), (120, 3, 40)]:
        s = b//10; B = b**s
        bad = dict(win=0, sub=0, low=0, len=0, m_x=0, m_y=0, m_top=0); n = 0
        k0, k1 = -(-B//(2*P**(2*s))), (199*B)//(200*P**(2*s))
        if k1 <= k0: print(f'b={b} P={P}: empty band grid'); continue
        for _ in range(300):
            x = P**(2*s)*rng.randrange(k0, k1)
            y = Q**s*rng.randrange(P**s)
            n += 1
            if window(b, x, y) != W(b, s, y): bad['win'] += 1
            D = commonTop(b, (x*B)**2, (x*B+B-1)**2, s) + commonTop(b, (x*B)**3, (x*B+B-1)**3, s)
            if not is_sublist(D, H(b, s, x)): bad['sub'] += 1
            if forced(b, x, y)[:2*s] != E(b, s, y): bad['low'] += 1
            if ln_(b, (x*B+y)**2) + ln_(b, (x*B+y)**3) != b: bad['len'] += 1
            # mutants (must fail at least sometimes)
            x2 = x + P**(2*s - 1)  # divisible by P^(2s-1) only
            if window(b, x2, y) != W(b, s, y): bad['m_x'] += 1
            y2 = Q**(s-1)*rng.randrange(1, P**s*Q) if s > 1 else y + 1
            if y2 < B and window(b, x, y2) != W(b, s, y2): bad['m_y'] += 1
            Hlow = digits(b, x*x)[:s] + digits(b, x**3)[:s]   # wrong end of the powers
            if not is_sublist(D, Hlow): bad['m_top'] += 1
        print(f"b={b} P={P} Q={Q} s={s} pairs={n} fail[win,sub,low,len]={bad['win']},{bad['sub']},{bad['low']},{bad['len']}"
              f"  mutants fail[x/P,y/Q,lowend]={bad['m_x']},{bad['m_y']},{bad['m_top']}")
        rss_ok()

def rectangle(rng):
    print("== the selection of Section 4 at small bases, every pair checked with the pinned transcription")
    for (b, P, Q) in [(30, 3, 10), (40, 5, 8), (60, 3, 20), (60, 4, 15), (90, 5, 18)]:
        s = b//10
        Ys = []
        for eta in range(P**s):
            y = Q**s*eta; e = E(b, s, y)
            if len(set(e)) == 2*s and not (set(e) & set(W(b, s, y))): Ys.append(y)
        if not Ys: print(f"b={b} P={P}: V=0"); continue
        # largest group with one low set and one residue
        grp = {}
        for y in Ys: grp.setdefault((frozenset(E(b, s, y)), y % (b-1)), []).append(y)
        (Eset, ry), G = max(grp.items(), key=lambda kv: len(kv[1]))
        rx = (-ry) % (b-1)
        rows = [x for x in grid(b, s, P, rx) if len(set(H(b, s, x))) == 2*s and not (set(H(b, s, x)) & Eset)]
        keys = {}
        for x in rows:
            D = commonTop(b, (x*b**s)**2, (x*b**s+b**s-1)**2, s) + commonTop(b, (x*b**s)**3, (x*b**s+b**s-1)**3, s)
            keys.setdefault(frozenset(D), []).append(x)
        best = None
        for K, xs in keys.items():
            ys = [y for y in G if not (set(W(b, s, y)) & K)]
            if best is None or len(xs)*len(ys) > best[0]: best = (len(xs)*len(ys), xs, ys)
        tot = good = 0
        if best and best[0]:
            for x in best[1]:
                for y in best[2]:
                    tot += 1; good += passes(b, x, y)
        # mutant: same rectangle but with the residues not opposite (shift y-residue class)
        mut = mt = 0
        if best and best[0]:
            for x in best[1][:20]:
                for y in Ys[:200]:
                    if (x + y) % (b-1) == 0: continue
                    mt += 1; mut += passes(b, x, y)
        print(f"b={b} P={P} Q={Q}: V={len(Ys)} group={len(G)} rows={len(rows)} keys={len(keys)} "
              f"rect={0 if not best else len(best[1])}x{0 if not best else len(best[2])} pass {good}/{tot}; "
              f"mutant (residue not opposite, other suffixes) pass {mut}/{mt}")
        rss_ok()

def fraction_small():
    print("== exact grid fraction, every residue class, at G-like bases (hypotheses NOT met); z = 7s")
    for (b, P, Q) in [(60, 3, 20), (90, 5, 18), (70, 5, 14)]:
        s = b//10; z = 7*s
        p = 1.0
        for i in range(2*s): p *= (z - i)/b
        letters = list(range(b))
        rng = random.Random(b)
        Zs = {"random%d" % j: set(rng.sample(letters, z)) for j in range(3)}
        Zs["drop[b/4,b/4+3s)"] = set(letters) - set(range(b//4, b//4 + 3*s))
        Zs["drop top 3s"] = set(range(z))
        Hs = {}
        tot = 0
        for r in range(b-1):
            Hs[r] = [set(H(b, s, x)) for x in grid(b, s, P, r) if len(set(H(b, s, x))) == 2*s]
            tot += sum(1 for _ in grid(b, s, P, r))
        for name, Z in Zs.items():
            per = [sum(1 for h in Hs[r] if h <= Z) for r in range(b-1)]
            print(f"b={b} P={P} Q={Q} s={s} grid={tot} (per class ~{tot/(b-1):.0f}) Z={name}: hits={sum(per)} "
                  f"expected grid*p={tot*p:.1f} ratio={sum(per)/(tot*p):.3f} classes with 0 hits={per.count(0)}/{b-1}")
        rss_ok()

if __name__ == "__main__":
    rng = random.Random(208)
    identities(rng); rectangle(rng); fraction_small()
