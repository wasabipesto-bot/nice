#!/usr/bin/env python3
"""Director's independent check of the fast run (own code; shares nothing with halfblock.c, exact.py, probe.py).
Part 1: every CAND line of all_cands.txt, exact niceness with big integers.
Part 2: at sample bases, J(c), K(a) and the candidate list recomputed from SKETCH.md's definitions and compared
        with the run's summary line and CAND lines."""
import sys, glob

def digs(x, b):
    # divide and conquer base conversion, low digit first
    if x < b:
        return [x] if x else []
    pw = [b]
    while pw[-1] * pw[-1] <= x:
        pw.append(pw[-1] * pw[-1])
    def rec(y, k, width):
        if k < 0:
            return [y]
        hi, lo = divmod(y, pw[k])
        half = width // 2
        return rec(lo, k - 1, half) + rec(hi, k - 1, half)
    width = 1 << len(pw)
    out = rec(x, len(pw) - 1, width)
    while out and out[-1] == 0:
        out.pop()
    return out

def nice(n, b):
    d2 = digs(n * n, b); d3 = digs(n ** 3, b)
    return len(d2) + len(d3) == b and len(set(d2 + d3)) == b

def part1():
    cnt = 0; found = []
    for line in open('all_cands.txt'):
        p = line.split()
        if not p or p[0] != 'CAND':
            continue
        b, a, c, u, v = map(int, p[1:6])
        m = b - 1
        n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
        dd = digs(n, b)
        assert dd == [c] * v + [a] * u, (b, a, c, u, v)
        cnt += 1
        if nice(n, b):
            found.append((b, a, c, u, v))
    print('part1: CAND lines checked', cnt, 'nice:', found, flush=True)

def JK(b):
    m = b - 1; L = -(-b // 5)
    J = [0] * b
    for c in range(b):
        c2 = c * c; c3 = c2 * c
        k2 = k3 = 0; seen = set(); v = 0
        for j in range(L - 1):
            t = c2 * (j + 1) + k2; s = t % b; k2 = t // b
            t = c3 * ((j + 1) * (j + 2) // 2) + k3; q = t % b; k3 = t // b
            if s == q or s in seen or q in seen:
                break
            seen.add(s); seen.add(q); v = j + 1
        J[c] = v
    K = [0] * b
    m2 = m * m; m3 = m2 * m
    for a in range(1, b):
        if a == m:
            K[a] = min(2, L - 1); continue
        if L - 1 < 8:
            K[a] = L - 1; continue
        r2 = a * a; r3 = r2 * a
        sq = [None]; cu = [None]            # 1-based digit lists, extended on demand
        def ext2():
            nonlocal r2
            t = r2 * b; sq.append(t // m2); r2 = t % m2
        def ext3():
            nonlocal r3
            t = r3 * b; cu.append(t // m3); r3 = t % m3
        for _ in range(5): ext2()
        for _ in range(4): ext3()
        z2 = 0
        while z2 < 2 and sq[z2 + 1] == 0: z2 += 1
        z3 = 0
        while z3 < 3 and cu[z3 + 1] == 0: z3 += 1
        seen = set(); ok = True
        for k in range(z2 + 1, 6):
            if sq[k] in seen: ok = False
            seen.add(sq[k])
        for k in range(z3 + 1, 5):
            if cu[k] in seen: ok = False
            seen.add(cu[k])
        if not ok:
            K[a] = 7; continue
        u = 8
        while u < L - 1:
            u += 1
            ext2(); ext3()
            d = sq[u - 3]
            if d in seen: u -= 1; break
            seen.add(d)
            d = cu[u - 4]
            if d in seen: u -= 1; break
            seen.add(d)
        K[a] = u
    return L, J, K

def part2(b):
    m = b - 1
    L, J, K = JK(b)
    target = (b * (b - 1) // 2) % m
    mJ = max(J); mK = max(K[1:])
    cands = set()
    byJ = sorted(range(b), key=lambda c: -J[c])
    for a in range(1, b):
        need = L - min(K[a], L - 1)
        for c in byJ:
            if J[c] < need: break
            if c == a: continue
            for u in range(max(1, L - J[c]), min(K[a], L - 1) + 1):
                v = L - u
                r = (u * a + v * c) % m
                if (r * r * (r + 1)) % m == target:
                    cands.add((a, c, u, v))
    theirs = set()
    for line in open('all_cands.txt'):
        p = line.split()
        if p and p[0] == 'CAND' and int(p[1]) == b:
            theirs.add(tuple(map(int, p[2:6])))
    summ = None
    for f in glob.glob('chunks/*.out'):
        for line in open(f):
            if line.startswith(str(b) + ' '):
                summ = line.split()
    print(f'part2: b={b} L={L} mine: maxJ={mJ} at c={J.index(mJ)} maxK={mK} at a={K.index(mK)} cands={sorted(cands)}')
    print(f'       run:  {summ}  CAND={sorted(theirs)}  equal={cands == theirs}'
          f' maxJ_equal={summ is not None and int(summ[2]) == mJ} maxK_equal={summ is not None and int(summ[4]) == mK}', flush=True)

if __name__ == '__main__':
    if sys.argv[1] == 'p1':
        part1()
    else:
        for b in map(int, sys.argv[2:]):
            part2(b)
