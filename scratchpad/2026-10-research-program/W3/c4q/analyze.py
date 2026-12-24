"""C4Q: tables and structure of the extremal all-pass rectangles (reads frontier.c outputs; light work).

Usage: python3 -I analyze.py table FILE...      per (b, w, mode): both sides' frontiers, transposition check,
                                                  max min, max product (excluding stars), the frontier
       python3 -I analyze.py struct FILE b w     structure of the witnesses at (b, w): digits, forced sets,
                                                  windows, residues, differences
"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_q import root_len, forced, window, digits, passes

def parse(files):
    runs = {}
    cur = None
    for fn in files:
        for line in open(fn):
            t = line.split()
            if not t:
                continue
            model = t[0] == 'MODEL'
            if model:
                t = t[1:]
            if t[0].startswith('b=') and any(x.startswith('side=') for x in t):
                d = dict(x.split('=', 1) for x in t if '=' in x)
                cur = (int(d['b']), int(d['w']), d['mode'], d['side'], model)
                runs[cur] = {'hdr': d, 'F': [], 'wit': []}
            elif t[0] == 'frontier' and cur:
                runs[cur]['F'] = [int(x.split(':')[1]) for x in t if ':' in x and x[0].isdigit()]
            elif t[0] == 'witness' and cur:
                k, F = int(t[1][2:]), int(t[2][2:])
                A = [int(v) for v in t[3].split('=')[1].strip('[]').split(',')]
                Bv = [int(v) for v in t[4].split('=')[1].strip('[]').split(',')]
                X, Y = (Bv, A) if t[3].startswith('Y') else (A, Bv)
                runs[cur]['wit'].append((X, Y))
    return runs


def transpose(F):
    # F[k-1] = largest other side for k on this side; return G[j-1] = largest k with F(k) >= j
    if not F:
        return []
    return [max(k + 1 for k in range(len(F)) if F[k] >= j) for j in range(1, F[0] + 1)]


def table(files):
    runs = parse(files)
    keys = sorted({(b, w, m, mo) for (b, w, m, sd, mo) in runs})
    print("| b | w | mode | model | edges | max min | max product with both sides >= 2 | frontier F(k), k = 1, 2, ... (|Y| = k) | sides agree |")
    print("|---|---|---|---|---|---|---|---|---|")
    for (b, w, m, mo) in keys:
        ry, rx = runs.get((b, w, m, 'y', mo)), runs.get((b, w, m, 'x', mo))
        r = ry or rx
        F = ry['F'] if ry else transpose(rx['F'])
        agree = '-'
        if ry and rx:
            agree = 'yes' if transpose(rx['F']) == ry['F'] and transpose(ry['F']) == rx['F'] else 'NO'
        mm = max([min(k + 1, f) for k, f in enumerate(F)], default=0)
        mp = max([(k + 1) * f for k, f in enumerate(F) if k + 1 >= 2 and f >= 2], default=0)
        fs = ' '.join(str(f) for f in F[:12]) + (' ...' if len(F) > 12 else '')
        print(f"| {b} | {w} | {m} | {'model' if mo else 'true'} | {r['hdr']['edges']} | {mm} | {mp} | {fs} | {agree} |")


def struct(files, b, w):
    runs = parse(files)
    L = root_len(b); s = L // 2; B = b ** s; m = b - 1
    seen = set()
    for key, r in sorted(runs.items()):
        if key[0] != b or key[1] != w or key[4]:
            continue
        for X, Y in r['wit']:
            if min(len(X), len(Y)) < 2:
                continue
            sig = (tuple(sorted(X)), tuple(sorted(Y)))
            if sig in seen:
                continue
            seen.add(sig)
            X, Y = sorted(X), sorted(Y)
            print(f"== b={b} w={w} rectangle {len(X)} x {len(Y)} (side {key[3]})")
            assert all(passes(b, x, y, w) for x in X for y in Y)
            print("  x residues mod b-1:", sorted({x % m for x in X}), " y residues:", sorted({y % m for y in Y}))
            for x in X:
                print(f"  x={x} digits(top first)={digits(b, x)[::-1]} D(x)={forced(b, x, 0)[2 * s:]}")
            for y in Y:
                print(f"  y={y} digits={digits(b, y)[::-1]} E(y)={forced(b, U_any(b), y)[:2 * s]}")
            UD = set(); UE = set(); UW = set()
            for x in X:
                UD |= set(forced(b, x, 0)[2 * s:])
            for y in Y:
                UE |= set(forced(b, U_any(b), y)[:2 * s])
            print("  union D:", sorted(UD), " union E:", sorted(UE))
            for x in X:
                row = []
                for y in Y:
                    win = window(b, x, y)[:w]
                    UW |= set(win)
                    row.append(''.join(f"{d:3d}" for d in win))
                print("  windows x=%d:" % x, ' |'.join(row))
            free = set(range(b)) - UD - UE
            print("  window digits used:", sorted(UW), " digits outside union D, E:", sorted(free),
                  " window digits inside the union of forced sets (avoided pairwise only):", sorted(UW & (UD | UE)))
            dx = [X[i + 1] - X[i] for i in range(len(X) - 1)]
            dy = [Y[i + 1] - Y[i] for i in range(len(Y) - 1)]
            print("  x differences:", dx, " y differences:", dy)


def U_any(b):
    L = root_len(b); s = L // 2
    return b ** (L - s - 1)  # any valid prefix: the E part of forcedDigits depends on y only


if __name__ == '__main__':
    if sys.argv[1] == 'table':
        table(sys.argv[2:])
    elif sys.argv[1] in ('table2', 'wstats'):
        pass
    else:
        struct(sys.argv[2:-2], int(sys.argv[-2]), int(sys.argv[-1]))


def parse2(files):
    """frontier2 lines: '[MODEL ]fixedk b=B w=W mode=M side=S: 1:F1 2:F2 ... end ...' -> {(b,w,mode,model,seedidx): {side: [(F, exact)]}}"""
    runs = {}
    cnt = {}
    for fn in files:
        for line in open(fn):
            t = line.split()
            if not t:
                continue
            model = t[0] == 'MODEL'
            if model:
                t = t[1:]
            if t[0] != 'fixedk':
                continue
            d = dict(x.rstrip(':').split('=', 1) for x in t[1:5])
            vals = []
            for x in t[5:]:
                if x == 'end':
                    break
                k, f = x.split(':')
                vals.append((int(f.rstrip('+')), not f.endswith('+')))
            complete = 'end' in t
            key = (int(d['b']), int(d['w']), d['mode'], model)
            c = cnt.setdefault((key, d['side']), 0)
            cnt[(key, d['side'])] = c + 1
            runs.setdefault(key + (c,), {})[d['side']] = (vals, complete)
    return runs


def table2(files):
    runs = parse2(files)
    print("| b | w | window | kind | F(k) by suffix count k = 1, 2, ... | F'(j) by prefix count j = 1, 2, ... | max min | max product (sides >= 2) | max product (any) | transposition check |")
    print("|---|---|---|---|---|---|---|---|---|---|")
    for key in sorted(runs):
        b, w, mode, model, rep = key
        r = runs[key]
        fy, cy = r.get('y', ([], False)); fx, cx = r.get('x', ([], False))
        def fmt(v, c):
            return ' '.join(f"{f}{'' if ex else '+'}" for f, ex in v) + ('' if c else ' (run cut)')
        exact = all(ex for f, ex in fy + fx) and cy and cx
        mm = max([min(k + 1, f) for k, (f, ex) in enumerate(fy)] + [min(j + 1, f) for j, (f, ex) in enumerate(fx)], default=0)
        mp2 = max([(k + 1) * f for k, (f, ex) in enumerate(fy) if k >= 1 and f >= 2] +
                  [(j + 1) * f for j, (f, ex) in enumerate(fx) if j >= 1 and f >= 2], default=0)
        mpa = max([(k + 1) * f for k, (f, ex) in enumerate(fy)] + [(j + 1) * f for j, (f, ex) in enumerate(fx)], default=0)
        chk = 'ok'
        for k, (j, ex) in enumerate(fy):
            k1 = k + 1
            if ex and j <= len(fx) and fx[j - 1][1]:
                if fx[j - 1][0] < k1:
                    chk = 'FAIL'
                if j + 1 <= len(fx) and fx[j][1] and fx[j][0] >= k1:
                    chk = 'FAIL'
        tag = ('model' if model else 'true') + (f" #{rep + 1}" if model else '')
        print(f"| {b} | {w} | {'lowest' if mode == 'lo' else 'highest'} | {tag} | {fmt(fy, cy)} | {fmt(fx, cx)} | {mm}{'' if exact else ' (lower bound)'} | {mp2} | {mpa} | {chk} |")


if __name__ == '__main__' and sys.argv[1] == 'table2':
    table2(sys.argv[2:])


def wstats(files, bases):
    """Per witness (both sides >= 2): mean |D(x)| over X, |union D(X)|, |union E(Y)| and the number of distinct E-lists
    in Y; compared with 2s."""
    runs = parse(files)
    for key, r in sorted(runs.items()):
        b, w = key[0], key[1]
        if b not in bases or key[4]:
            continue
        s = root_len(b) // 2
        seen = set()
        for X, Y in r['wit']:
            if min(len(X), len(Y)) < 2:
                continue
            sig = (tuple(sorted(X)), tuple(sorted(Y)))
            if sig in seen:
                continue
            seen.add(sig)
            Ds = [Dlist(b, x) for x in X]
            Es = [tuple(forced(b, U_any(b), y)[:2 * s]) for y in Y]
            UD = set().union(*map(set, Ds)); UE = set().union(*map(set, Es))
            print(f"b={b} w={w} side={key[3]} {len(X)}x{len(Y)}: 2s={2 * s} mean|D(x)|={sum(map(len, Ds)) / len(Ds):.1f} "
                  f"|union D|={len(UD)} |union E|={len(UE)} distinct E-lists={len(set(Es))} distinct E-sets={len(set(map(frozenset, Es)))}")


def Dlist(b, x):
    s = root_len(b) // 2
    return forced(b, x, 0)[2 * s:]


if __name__ == '__main__' and sys.argv[1] == 'wstats':
    wstats(sys.argv[2:-1], {int(v) for v in sys.argv[-1].split(',')})
