"""T10 (turn-3 Lemma 6): R1 words a = m - 2 (high run), c even with c^3 = P m + 8t, 4 | P, |t| in {1,2} (low run), 4 | m,
end-passing (u <= K(a), v = L - u <= J(c)), WITHOUT the digit-sum congruence, bases lo..hi.  From the exact n^2:
square segments S1 = [0, v), S2 = [v, min(2v, L)), S3 = [max(2v, L), L + v) (5 positions trimmed at each boundary);
count values each shares with the forced high square digits (j in [3, u-3] of (a/m)^2) and high cube digits
(j in [3, u-4] of (a/m)^3).  Lemma 6 predicts (asymptotically, under its nonresonance hypotheses) that some segment collides."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K, high_sq, high_cu, digits
lo, hi = int(sys.argv[1]), int(sys.argv[2])
words = none = 0
for b in range(lo, hi+1):
    m = b-1
    if m % 4 or b % 5 == 1: continue
    L = -(-b//5); a = m-2; Ka = K(b, a, L)
    for c in range(2, m-2, 2):
        X = c**3; P = (X + m//2)//m; tau = X - P*m
        if tau % 8 or abs(tau//8) not in (1, 2) or P % 4: continue
        Jc = J(b, c, L)
        if Jc + Ka < L: continue
        for u in range(max(8, L-Jc), min(Ka, L-1)+1):
            v = L-u
            n = a*((b**u-1)//m)*b**v + c*((b**v-1)//m)
            d = digits(n*n, b)
            segs = [(0, v), (v, min(2*v, L)), (max(2*v, L), L+v)]
            hs = {high_sq(b, a, j) for j in range(3, u-2)}; hc = {high_cu(b, a, j) for j in range(3, u-3)}
            res = []
            for s, e in segs:
                S = set(d[s+5:e-5]) if e-5 > s+5 else set()
                res.append((len(S & hs), len(S & hc)))
            hit = any(x+y for x, y in res); words += 1; none += (not hit)
            print(b, a, c, u, v, "u/m=%.3f" % (u/m), "M%%4=%d" % ((m//4) % 4), "t_c=%d" % (tau//8), "per segment (vs high sq, vs high cu):", res, "HIT" if hit else "NO-HIT", flush=True)
print("R1 end-passing words", words, "with no segment collision", none)
