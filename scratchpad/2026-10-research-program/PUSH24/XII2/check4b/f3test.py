"""Lemma F3 for the t = +-2 F digits (12 | m, M4 odd): longest window of distinct cube digits (definitions) on
[-2M4, 2M4] plus a random far window vs M4/6 + 24; walls (Y = 0 mod M4/3) collide at e0 or e0 + 18."""
import sys, random, time
random.seed(5); t0 = time.time()
def mdw(seq):
    last = {}; st = 0; best = 0
    for i, v in enumerate(seq):
        j = last.get(v)
        if j is not None and j >= st: st = j + 1
        last[v] = i; best = max(best, i - st + 1)
    return best
nd = fails = wt = wf = 0; worst = 0
lo, hi, step = map(int, sys.argv[1:4])
for b in range(lo, hi, step):
    m = b - 1
    if m % 12 or m % 9 == 0 or m < 3888: continue
    M4 = m // 4
    if M4 % 2 == 0: continue
    N = 2 * M4; m3 = m ** 3
    for r in range(1, N):
        c = r * r * r % N
        for t in (2, -2):
            if c != t % N: continue
            x = 2 * r; X = x ** 3; p = (r ** 3 - t) // N
            nd += 1
            best = 0
            for start, length in ((-2 * M4, 4 * M4 + 1), (random.randrange(m * m), 4 * M4)):
                cur = pow(b, start, m3) * X % m3; seq = []
                for _ in range(length):
                    nb = cur * b; seq.append(nb // m3); cur = nb % m3
                best = max(best, mdw(seq))
            bnd = M4 / 6 + 24; worst = max(worst, best / bnd)
            if best > bnd: fails += 1; print("F3-FAIL", b, x, t, best, bnd)
            D = lambda k: b * (pow(b, k, m3) * X % m3) // m3
            walls = [S for S in range(-M4, M4) if (t * (S - 1) + p) % (M4 // 3) == 0]
            for S in random.sample(walls, min(30, len(walls))):
                e0 = 3 if S % 2 else 6; E = e0 + 18; wt += 1
                if D((S + e0) // 2) != D((S - e0) // 2) and D((S + E) // 2) != D((S - E) // 2):
                    wf += 1; print("WALL-FAIL", b, x, S)
print("F3 t=+-2: bases [%d,%d) step %d: digits %d, window>bound %d, max window/bound %.4f; walls %d, failures %d; %.1fs" % (lo, hi, step, nd, fails, worst, wt, wf, time.time() - t0))
