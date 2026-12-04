#!/usr/bin/env python3
"""Validation of halfblock against probe.py and against big-integer re-derivations (BRIEF-FAST.md)."""
import sys, os, subprocess, random
from multiprocessing import Pool
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from probe import run, digits
from exact import build, is_nice

HB = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'halfblock')

def hb(*args):
    return subprocess.run([HB] + [str(x) for x in args], capture_output=True, text=True, check=True).stdout

def probe_one(b):
    r = run(b)
    if r is None:
        return b, None, None
    L, J, ntop, surv = r
    return b, J, [(s[0], s[1], s[2], s[3], s[5]) for s in surv]

def part1(maxb=400):
    out = hb('run', 2, maxb + 1, 1)
    cands = {}
    for line in out.splitlines():
        if line.startswith('CAND'):
            _, b, a, c, u, v = [0] + list(map(int, line.split()[1:]))
            cands.setdefault(b, set()).add((a, c, u, v))
    with Pool(3) as pool:
        res = pool.map(probe_one, range(2, maxb + 1), chunksize=4)
    nJ = nbase = 0; bad = []; incl = {}; nsurv = 0; nice_probe = []
    for b, J, surv in res:
        if J is None:
            continue
        nbase += 1
        mine = [int(x) for x in hb('J', b).split()]
        if mine != J:
            bad.append(('J', b))
        nJ += len(J)
        S = set((a, c, u, v) for a, c, u, v, full in surv)
        nsurv += len(S)
        nice_probe += [(b,) + s[:4] for s in surv if s[4]]
        C = cands.get(b, set())
        if not S <= C:
            bad.append(('incl', b, sorted(S - C)[:5]))
        incl[b] = (len(S), len(C))
    ncand = sum(len(v) for v in cands.values())
    nice_mine = []
    for b, C in cands.items():
        for a, c, u, v in C:
            if is_nice(build(b, a, c, u, v), b):
                nice_mine.append((b, a, c, u, v))
    print(f"part1: bases {nbase}, J values compared {nJ}, mismatches/inclusion failures {bad}")
    print(f"part1: probe survivors {nsurv} (nice {nice_probe}); halfblock CAND {ncand} (nice after exact {sorted(nice_mine)})")
    last = max((b for b, C in cands.items() if C), default=None)
    print(f"part1: last base <= {maxb} with a CAND line: {last}")
    ten = [b for b in range(10, 151) if b in incl and incl[b][0] > 0][::3][:10]
    print("part1: explicit inclusion (b: probe survivors subset of CAND count):", ", ".join(f"{b}: {incl[b][0]}<={incl[b][1]}" for b in ten))

def part2(n=200, seed=12):
    rnd = random.Random(seed); done = 0; bad = []
    while done < n:
        b = rnd.randint(50, 400)
        if b % 5 == 1: continue
        L = -(-b // 5); m = b - 1
        u = rnd.randint(8, L - 1); v = L - u
        a = rnd.randint(1, m - 1); c = rnd.randint(0, m)
        if c == a: continue
        N = build(b, a, c, u, v)
        d2 = digits(N * N, b)[::-1]; d3 = digits(N ** 3, b)[::-1]
        d2 = [0] * (2 * L - len(d2)) + d2; d3 = [0] * (3 * L - len(d3)) + d3   # positions after the point
        lines = hb('forced', b, a, u).splitlines()
        z2, z3 = map(int, lines[0].split()); sq = list(map(int, lines[1].split())); cu = list(map(int, lines[2].split()))
        ok = d2[:u - 3] == sq and d3[:u - 4] == cu
        ok = ok and len(digits(N * N, b)) == 2 * L - z2 and len(digits(N ** 3, b)) == 3 * L - z3
        if not ok: bad.append((b, a, c, u))
        done += 1
    # a = m: the two leading digits of n^2 are m, m for u >= 3
    am = 0
    for _ in range(100):
        b = rnd.randint(50, 400)
        if b % 5 == 1: continue
        L = -(-b // 5); m = b - 1; u = rnd.randint(3, L - 1); c = rnd.randint(0, m - 1)
        d2 = digits(build(b, m, c, u, L - u) ** 2, b)[::-1]
        if d2[:2] != [m, m]: bad.append(('a=m', b, c, u))
        am += 1
    print(f"part2: {done} random words with u>=8 and {am} words with a=m; failures {bad}")

def J_bigint(b, c, L):
    m = b - 1; x = 0; seen = set(); v = 0
    for v1 in range(1, L):
        x += c * b ** (v1 - 1)
        s = (x * x) // b ** (v1 - 1) % b; t = (x ** 3) // b ** (v1 - 1) % b
        if s == t or s in seen or t in seen: break
        seen |= {s, t}; v = v1
    return v

def K_ref(b, L):
    """K(a) from Python big-int long division of a^2/m^2 and a^3/m^3 (same definition, independent code)."""
    m = b - 1; K = []
    for a in range(1, b):
        if a == m: K.append(min(2, L - 1)); continue
        if L - 1 < 8: K.append(L - 1); continue
        def expand(num, den, k):
            out = []
            for _ in range(k):
                num *= b; out.append(num // den); num %= den
            return out
        k = min(L, 64)
        while True:
            sq = expand(a * a, m * m, k); cu = expand(a ** 3, m ** 3, k)
            z2 = next(i for i, x in enumerate(sq) if x); z3 = next(i for i, x in enumerate(cu) if x)
            Ka = 7
            for u in range(8, min(L, k + 3)):
                f = sq[z2:u - 3] + cu[z3:u - 4]
                if len(set(f)) != len(f): break
                Ka = u
            if Ka < min(L, k + 3) - 1 or k >= L: break
            k = min(L, 4 * k)
        K.append(Ka)
    return K

def part3(bases=(997, 2003, 5003, 10007, 20000, 49999, 65537, 99998)):
    bad = []
    rnd = random.Random(3)
    for b in bases:
        L = -(-b // 5)
        J = [int(x) for x in hb('J', b).split()]
        Js = [int(x) for x in hb('jslow', b).split()]
        if J != Js: bad.append(('jslow', b))
        top = sorted(range(b), key=lambda c: -J[c])[:5]
        for c in top + rnd.sample(range(b), 15):
            if J_bigint(b, c, L) != J[c]: bad.append(('Jbig', b, c))
        K = [int(x) for x in hb('K', b).split()]
        if K != K_ref(b, L): bad.append(('Kref', b))
    print(f"part3: bases {list(bases)}: J == __int128 carry sequences, J(c) == big-int x^2,x^3 digits for 20 c each (top-5 J + 15 random), K == big-int long division; failures {bad}")

if __name__ == '__main__':
    which = sys.argv[1:] or ['1', '2', '3']
    if '2' in which: part2()
    if '3' in which: part3()
    if '1' in which: part1()
