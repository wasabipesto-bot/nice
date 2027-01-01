#!/usr/bin/env python3
# pr328 referee B: exact test of the midpoint lemma (the statement of `midpoint`, read as:
# f continuous, |f t - f u| <= B for t,u in [0,1], |t-u| <= w/2  ==>  |sum_{s<M} 4 w f(c_s) - 4 int_[1/2,3/4) f| <= B,
# c_s = 1/2 + s w + w/2, w = 1/(4M)) on continuous piecewise-linear f with rational breakpoints, where the
# integral and the exact modulus are computable in rationals; and of the left-endpoint mutant (c_s -> 1/2 + s w)
# with the same B (must fail somewhere), and the left-endpoint version with B at distance w (must hold).
# Standard library only.
import random
from fractions import Fraction as Q

def make_eval(bp):  # bp: sorted list of (x, y), covering [0,1]
    xs = [p[0] for p in bp]
    def f(t):
        for k in range(len(bp) - 1):
            x0, y0 = bp[k]; x1, y1 = bp[k + 1]
            if x0 <= t <= x1:
                return y0 + (y1 - y0) * (t - x0) / (x1 - x0)
        raise ValueError(t)
    return f, xs

def integral(bp, lo, hi):
    f, xs = make_eval(bp)
    pts = sorted(set([lo, hi] + [x for x in xs if lo < x < hi]))
    tot = Q(0)
    for k in range(len(pts) - 1):
        a, b = pts[k], pts[k + 1]
        tot += (f(a) + f(b)) * (b - a) / 2
    return tot

def modulus(bp, r):
    # max |f(t)-f(u)| over t,u in [0,1], 0 <= u-t <= r: vertices of the piecewise-linear pieces
    f, xs = make_eval(bp)
    best = Q(0)
    cand = []
    for x in xs:
        for y in xs:
            if 0 <= y - x <= r: cand.append((x, y))
        if x + r <= 1: cand.append((x, x + r))
        if x - r >= 0: cand.append((x - r, x))
    for t, u in cand:
        best = max(best, abs(f(t) - f(u)))
    return best

def test(bp, M):
    w = Q(1, 4 * M)
    f, _ = make_eval(bp)
    I4 = 4 * integral(bp, Q(1, 2), Q(3, 4))
    B = modulus(bp, w / 2)
    Bw = modulus(bp, w)
    mid = sum(4 * w * f(Q(1, 2) + s * w + w / 2) for s in range(M))
    left = sum(4 * w * f(Q(1, 2) + s * w) for s in range(M))
    return abs(mid - I4), abs(left - I4), B, Bw

def staircase(M, B):
    # ramps of height B at start_s + eps and start_s + w/2 + eps (spacing w/2): modulus B at w/2
    w = Q(1, 4 * M); eps = w / 1000
    bp = [(Q(0), Q(0))]
    y = Q(0)
    for s in range(M):
        for off in (Q(0), w / 2):
            x = Q(1, 2) + s * w + off
            bp.append((x + eps / 10, y)); y += B; bp.append((x + eps, y))
    bp.append((Q(1), y))
    return bp

def main():
    rnd = random.Random(328)
    nfail_mid = nfail_left_w = 0; nfail_left_half = 0; ncase = 0; worst = Q(0)
    eq_cases = 0
    for M in (1, 2, 3, 4, 5, 7, 10):
        for trial in range(60):
            k = rnd.randint(1, 12)
            xs = sorted(set([Q(0), Q(1)] + [Q(rnd.randint(1, 999), 1000) for _ in range(k)] +
                            ([Q(1, 2) + Q(s, 4 * M) + Q(1, 8 * M) for s in range(M)] if trial % 3 == 0 else [])))
            bp = [(x, Q(rnd.randint(-50, 50), rnd.randint(1, 9))) for x in xs]
            dm, dl, B, Bw = test(bp, M)
            ncase += 1
            if dm > B: nfail_mid += 1
            if dm == B and B > 0: eq_cases += 1
            if dl > Bw: nfail_left_w += 1
            if dl > B: nfail_left_half += 1
            if B > 0: worst = max(worst, dm / B)
        # a linear function: midpoint error 0, left error exactly the modulus at w/2
        bp = [(Q(0), Q(0)), (Q(1), Q(7))]
        dm, dl, B, Bw = test(bp, M)
        print('linear M=%d: mid err %s, left err %s, B(w/2) %s' % (M, dm, dl, B))
        bp = staircase(M, Q(1))
        dm, dl, B, Bw = test(bp, M)
        print('staircase M=%d: mid err %s, left err %s (= %.6f B), B(w/2) %s, B(w) %s' % (M, dm, dl, dl / B, B, Bw))
    print('random piecewise-linear cases', ncase)
    print('midpoint lemma failures', nfail_mid, 'largest err/B', float(worst), 'equality cases', eq_cases)
    print('left endpoint with B(w/2): failures', nfail_left_half, '(mutant, must fail somewhere)')
    print('left endpoint with B(w): failures', nfail_left_w, '(must be 0)')

if __name__ == '__main__':
    main()
