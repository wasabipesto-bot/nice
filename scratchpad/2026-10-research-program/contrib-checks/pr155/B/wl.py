#!/usr/bin/env python3
"""PR 155 referee B: own implementation of the window-list method (from NOTES.md §1-§2 as written),
a direct brute-force join from Dan's definitions, and work counters.

Usage: wl.py SPEC_FILE OUT_FILE      (one JSON instance spec per line; results appended as JSON lines)
Python standard library only. Written from the mathematics; the contributed listing.py was not read first.
"""
import sys, json, random, math, bisect, time

# ---------- Dan's definitions (Basic.lean / Statements.lean), written directly ----------
def digits(b, v):            # Nat.digits: LSB first, no leading zeros, [] for 0
    out = []
    while v:
        out.append(v % b); v //= b
    return out

def ln(b, v): return len(digits(b, v))
def dig(b, v, i): return v // b**i % b
def low(b, v, k): return [dig(b, v, i) for i in range(k)]

def common_top(b, u, v, k):
    du, dv = digits(b, u), digits(b, v)
    if len(du) != len(dv): return []
    out = []
    for p, q in zip(reversed(du), reversed(dv)):
        if p != q: break
        out.append(p)
    return out[:k]

def params(b):
    L = (b + 3) // 5; s = L // 2; e = L - 2 * s
    return L, s, e, b**s, b**(s + e)

def top_list(b, x):
    L, s, e, B, U = params(b)
    return (common_top(b, (x*B)**2, (x*B + B - 1)**2, s) + common_top(b, (x*B)**3, (x*B + B - 1)**3, s))

def brute(b, X, Y, windows):
    """For every pair: the modified JoinPasses for every (o, w) in windows, computed from n directly."""
    L, s, e, B, U = params(b)
    rb = (b - 2) // 5 + 1 if b >= 2 else 1           # rootBound b 2 3 (b >= 2 here)
    target = b * (b - 1) // 2
    tops = {x: top_list(b, x) for x in X}
    out = {ow: [] for ow in windows}
    for x in X:
        tx = tops[x]
        for y in Y:
            n = x * B + y
            n2, n3 = n * n, n * n * n
            if not (n < b**rb and ln(b, n2) + ln(b, n3) == b and (n2 + n3 - target) % (b - 1) == 0):
                continue
            F = low(b, n2, s) + low(b, n3, s) + tx
            if len(set(F)) != len(F): continue
            Fs = set(F)
            for (o, w) in windows:
                win = [dig(b, n3, L + o + i) for i in range(w)]
                if not any(dd in Fs for dd in win):
                    out[(o, w)].append((x, y))
    return out

# ---------- the method of NOTES.md §1-§2, my own implementation ----------
def mask_of(lst):
    m = 0
    for v in lst: m |= 1 << v
    return m

def runs_on_traj(A, r, k, C):
    """Maximal runs of f(i) = floor((A + r i)/C) on 0 <= i < k; yields (i0, i1, f)."""
    i = 0
    while i < k:
        f = (A + r * i) // C
        if r > 0:      # smallest i' > i with A + r i' >= (f+1) C
            nxt = -(-((f + 1) * C - A) // r)
        elif r < 0:    # smallest i' > i with A + r i' <= f C - 1
            nxt = -(-(A - f * C + 1) // (-r))
        else:
            nxt = k
        nxt = min(max(nxt, i + 1), k)
        yield i, nxt, f
        i = nxt

def method(b, X, Y, o, w, W):
    """Lists the passing pairs for window (o, w); W = dict of work counters (incremented)."""
    L, s, e, B, U = params(b)
    C, Q = b**(L + o), b**w
    m = C * Q
    d = b**(-(-(e + o + w) // 2))
    assert U % d == 0 and ((B * d)**2) % m == 0
    N = U // d
    T = math.isqrt(N * Q)
    if T * T < N * Q: T += 1
    target = b * (b - 1) // 2
    bm1 = b - 1
    # length interval of n in [0, U B): first n with total length >= b, first with >= b+1
    UB = U * B
    def first_ge(thr):
        lo, hi = 0, UB                         # sentinel UB
        while lo < hi:
            mid = (lo + hi) // 2
            if ln(b, mid * mid) + ln(b, mid**3) >= thr: hi = mid
            else: lo = mid + 1
        return lo
    nlo, nhi = first_ge(b), first_ge(b + 1)
    # index over x: groups by (H, v, a); keys (H, v, a, t, j) built lazily per t (nominal records M*T counted)
    groups = {}
    for x in X:
        tl = top_list(b, x)
        W['x_top'] += 1
        if len(set(tl)) != len(tl): continue
        key = (mask_of(tl), x % bm1, x % d)
        groups.setdefault(key, []).append(x)
    for g in groups.values(): g.sort()
    W['records_nominal'] += sum(len(g) for g in groups.values()) * T
    by_a = {}
    for (H, v, a) in groups: by_a.setdefault(a, []).append((H, v))
    lazy = {}
    def keyed(H, v, a, t):
        kk = (H, v, a, t)
        if kk not in lazy:
            dd = {}
            for x in groups[(H, v, a)]:
                dd.setdefault((x // d) % t, []).append(x)   # stays sorted
            lazy[kk] = dd
            W['records_built'] += len(groups[(H, v, a)])
        return lazy[kk]
    out = []
    for y in Y:
        W['y'] += 1
        bot = low(b, (y * y) % B, s) + low(b, (y**3) % B, s)
        if len(set(bot)) != len(bot): continue
        bmask = mask_of(bot)
        xlo = max(0, -(-(nlo - y) // B)); xhi = max(0, -(-(nhi - y) // B))
        if xlo >= xhi: continue
        for a, hv in by_a.items():
            n0 = a * B + y
            c = 3 * n0 * n0 * B * d % m
            A0 = n0**3 % m
            # step search: first t in 1..T with centred residue r, |r| T < m
            t = None
            for tt in range(1, T + 1):
                W['step_trials'] += 1
                r = c * tt % m
                if r > m // 2: r -= m
                if abs(r) * T < m: t = tt; break
            assert t is not None, "pigeonhole step not found"
            rr = c * t % m
            if rr > m // 2: rr -= m
            # runs of every trajectory (shared by the triples of this a; charged per triple below)
            runs_by_j = {}
            nruns = 0
            for j in range(min(t, N)):
                k = (N - 1 - j) // t + 1
                A = (A0 + c * j) % m
                starts, rl = [], []
                for i0, i1, f in runs_on_traj(A, rr, k, C):
                    blk = f % Q
                    starts.append(i0); rl.append((i0, i1, mask_of(low(b, blk, w))))
                runs_by_j[j] = (starts, rl)
                nruns += len(rl)
            W['runs_core'] += nruns
            W['core_units'] += t + nruns
            for (H, v) in hv:
                W['triples'] += 1
                if H & bmask: continue
                nr = (v + y) % bm1
                if (nr * nr + nr**3 - target) % bm1: continue
                W['triples_run'] += 1
                W['runs_charged'] += nruns
                kill = H | bmask
                kd = keyed(H, v, a, t)
                # Same output as querying every kept run: runs of an empty key or outside the key's
                # x-span return nothing, so they are skipped here (their cost is charged nominally above).
                for j, lst in kd.items():
                    starts, rl = runs_by_j[j]
                    ia = (lst[0] // d - j) // t; ib = (lst[-1] // d - j) // t
                    p0 = bisect.bisect_right(starts, ia) - 1
                    p1 = bisect.bisect_right(starts, ib)
                    for (i0, i1, bm) in rl[max(p0, 0):p1]:
                        if bm & kill: continue
                        W['queries'] += 1
                        lo = max(a + d * (j + t * i0), xlo)
                        hi = min(a + d * (j + t * i1), xhi)
                        if lo >= hi: continue
                        p, q = bisect.bisect_left(lst, lo), bisect.bisect_left(lst, hi)
                        for x in lst[p:q]:
                            out.append((x, y))
                        W['answers'] += q - p
    W['T'] = T; W['N'] = N; W['d'] = d; W['Q'] = Q
    return out

# ---------- instances ----------
def full_lists(b):
    L, s, e, B, U = params(b)
    return list(range(b**(L - s - 1), U)), list(range(B))

def make(spec):
    b = spec['b']; L, s, e, B, U = params(b)
    rnd = random.Random(spec.get('seed', 1))
    Xf, Yf = full_lists(b)
    kind = spec['kind']
    if kind == 'full': X, Y = Xf, Yf
    elif kind == 'pruned':      # shaped like the real lists: tops distinct / bottoms distinct
        X = [x for x in Xf if len(set(top_list(b, x))) == len(top_list(b, x))]
        Y = [y for y in Yf if len(set(low(b, y*y % B, s) + low(b, y**3 % B, s))) == 2 * s]
    elif kind == 'sample':
        fx, fy = spec['fx'], spec['fy']
        X = [x for x in Xf if rnd.random() < fx]; Y = [y for y in Yf if rnd.random() < fy]
    elif kind == 'count':
        X = rnd.sample(Xf, min(spec['nx'], len(Xf))); Y = rnd.sample(Yf, min(spec['ny'], len(Yf)))
    elif kind == 'holes':       # a contiguous band of x removed, every 3rd y removed, plus duplicates-free shuffle
        lo, hi = len(Xf) // 3, 2 * len(Xf) // 3
        X = Xf[:lo] + Xf[hi:]; Y = [y for y in Yf if y % 3]
        rnd.shuffle(X); rnd.shuffle(Y)
    elif kind == 'pruned_sub':  # real-shaped X in full, a random sample of real-shaped Y
        X = [x for x in Xf if len(set(top_list(b, x))) == len(top_list(b, x))]
        Yp = [y for y in Yf if len(set(low(b, y*y % B, s) + low(b, y**3 % B, s))) == 2 * s]
        Y = rnd.sample(Yp, min(spec.get('ny', 60), len(Yp)))
    elif kind == 'empty_x': X, Y = [], Yf
    elif kind == 'single':
        X, Y = [Xf[-1]], Yf
    else: raise ValueError(kind)
    return X, Y

def main():
    spec_file, out_file = sys.argv[1], sys.argv[2]
    specs = [json.loads(l) for l in open(spec_file) if l.strip()]
    for spec in specs:
        b = spec['b']; L, s, e, B, U = params(b)
        X, Y = make(spec)
        windows = [(o, w) for w in range(0, s + 1) for o in range(0, s - w + 1)]
        if 'windows' in spec: windows = [tuple(v) for v in spec['windows']]
        t0 = time.time()
        br = brute(b, X, Y, windows)
        tb = time.time() - t0
        for (o, w) in windows:
            W = dict.fromkeys(['x_top', 'records_nominal', 'records_built', 'y', 'step_trials', 'runs_core',
                               'core_units', 'triples', 'triples_run', 'runs_charged', 'queries', 'answers'], 0)
            t1 = time.time()
            got = method(b, X, Y, o, w, W)
            tm = time.time() - t1
            want = sorted(br[(o, w)]); gots = sorted(got)
            miss = sorted(set(want) - set(gots)); extra = sorted(set(gots) - set(want))
            dup = len(gots) - len(set(gots))
            work = (W['x_top'] + W['records_nominal'] + W['y'] + W['step_trials'] + W['triples']
                    + W['runs_charged'] + W['queries'] + W['answers'])
            rec = dict(spec=spec, b=b, L=L, s=s, e=e, o=o, w=w, nX=len(X), nY=len(Y),
                       M=max(len(X), len(Y)), dense=max(len(X), len(Y)) >= B**0.95,
                       row1=(o == 0 and 2 * w <= s), row2=(3 * w <= s),
                       pairs=len(X) * len(Y), Z=len(want), agree=(want == gots), missing=miss[:50],
                       extra=extra[:50], n_missing=len(miss), n_extra=len(extra), dup=dup, work=work,
                       bound_sqrtUQd=math.sqrt(U * W['Q'] * W['d']), secs_brute=round(tb, 2),
                       secs_method=round(tm, 2), **W)
            with open(out_file, 'a') as fh: fh.write(json.dumps(rec) + '\n')
            print(b, spec['kind'], (o, w), 'pairs', rec['pairs'], 'Z', rec['Z'], 'agree', rec['agree'],
                  'work/pairs', round(work / max(1, rec['pairs']), 3), flush=True)

if __name__ == '__main__':
    main()
