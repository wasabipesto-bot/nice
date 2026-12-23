# design-8 probe (ours): first collision on each end of a digit x in base b = m+1, by the window formulas of
# nine-bridge §4 (= XII5 Lemma 1): cube label at k, square label at p (lambda = 1 high, -1 low).
# Reports the smallest window size at which a collision appears (an upper bound on the end), or none up to lim.
import sys
def ends(m, x, lim):
    b = m + 1; m2 = m * m; m3 = m2 * m; X = x ** 3; s2 = x * x
    out = {}
    for side in ('high', 'low'):
        lam = 1 if side == 'high' else -1
        seen = {}; first = None
        for l in range(6, lim + 1):
            # new positions entering at window length l: cube k = l-5 (high) or -l (low); square p = l-3
            k = l - 5 if side == 'high' else -l
            cz = (b * ((X * (1 + k * m + k * (k - 1) // 2 * m2)) % m3)) // m3
            p = l - 3
            sq = (b * ((lam * s2 * (1 + (lam * p - 1) * m)) % m2)) // m2
            hit = False
            for lab, kind in ((cz, 'c'), (sq, 's')):
                if lab in seen and not (kind == 's' and seen[lab] == 's'):
                    hit = True
                if kind == 's' and lab in seen and seen[lab] == 's':
                    hit = True
                seen.setdefault(lab, kind)
            if hit:
                first = l; break
        out[side] = first
    return out
if __name__ == '__main__':
    m = int(sys.argv[1]); lim = int(sys.argv[3]) if len(sys.argv) > 3 else -(-m // 10)
    for x in map(int, sys.argv[2].split(',')):
        print(m, x, ends(m, x, lim), 'bar', -(-m // 10), flush=True)
