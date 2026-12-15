# Referee B, PR 28: exact size of the collision-free low-part tree against the independent model.
# T_k(b) = #{a < b^k : the 2k digits digit_i(a^2), digit_i(a^3), i<k, pairwise distinct}.
# Model: b^k * prod_{i<2k} (1 - i/b). Also the subtree a = b-1 mod b^2 (GREEDY's start).
import sys
from math import log

def tree(b, kmax, restrict):
    # nodes: (a, used-set as int bitmask); digits via Lemma 2.1 at each level
    counts = [0] * (kmax + 1)
    # level 1
    level = []
    for a0 in range(b):
        x2, x3 = (a0 * a0) % b, (a0 ** 3) % b
        if x2 != x3:
            if restrict and a0 != b - 1:
                continue
            level.append((a0, (1 << x2) | (1 << x3)))
    counts[1] = len(level)
    k = 1
    while k < kmax and level:
        bk = b ** k
        nxt = []
        for a, used in level:
            a0 = a % b
            c2 = (a * a // bk) % b
            c3 = (a ** 3 // bk) % b
            for d in range(b):
                if restrict and k == 1 and d != 0:
                    continue
                A = (c2 + 2 * a0 * d) % b
                B = (c3 + 3 * a0 * a0 * d) % b
                if A == B or (used >> A) & 1 or (used >> B) & 1:
                    continue
                nxt.append((a + d * bk, used | (1 << A) | (1 << B)))
        k += 1
        level = nxt
        counts[k] = len(level)
    return counts

def model(b, k):
    m = b ** k
    p = 1.0
    for i in range(2 * k):
        p *= (1 - i / b)
    return m * p

if __name__ == "__main__":
    bases = [int(x) for x in sys.argv[1:]]
    for b in bases:
        kmax = b // 2
        for restrict in (False, True):
            c = tree(b, kmax, restrict)
            row = []
            for k in range(1, kmax + 1):
                mo = model(b, k)
                if c[k] == 0:
                    row.append(f"k={k}:0(m={mo:.3g})")
                else:
                    row.append(f"k={k}:{c[k]}(ln obs/model={log(c[k] / mo):+.2f})")
            print(f"b={b} {'a=b-1 mod b^2' if restrict else 'all a'}: " + " ".join(row), flush=True)
