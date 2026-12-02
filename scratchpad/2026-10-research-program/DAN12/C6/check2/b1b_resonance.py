"""Part B1b: try to construct a resonance that the conditions of Section 5 do not exclude.

Setting of the proof's Remark: one square window and one cube window with tops t2, t3 in [s, 2s+T),
so that alpha3, alpha2 are integers or have small denominators.  We run over ALL a < b^s with
a = -1 mod b (not only the greedy set: a larger pool makes a counterexample more likely), all such
pairs of positions and |h| <= 3, X = b^T consecutive x.  For each sum we compute
lam_eff = max_c log_b gcd(F_c, b^inf) and the proof's guaranteed lower bound on q1 = den(alpha1 Q):
b^(mu - s) / (gcd(F1,b^inf) * Q).  Falsifying outcome: a sum with |S|/X >= 0.5 although that lower
bound is >= 2*X/Q (then Lemma 3.6 would force |S| <= Q*q1/2 ... no: it would force |S| <= Q*q1/2 only
from above; so instead we test the exact consequence: |S| <= Q*q1/2 whenever q1 >= 2, and that every
sum with |S|/X >= 0.99 has q1 = 1 (a true resonance) AND violates the genericity condition at the
level lam = mu - s - 2 - log_b Q (the largest lam for which the position would be 'good')."""
import os, sys, math, cmath, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
from fractions import Fraction

TWO_PI_I = 2j * math.pi


def run(b, s, T):
    X = b**T; x0 = b**T + 1
    stats = dict(sums=0, full=0, full_generic=0, lin_viol=0, max_ratio_generic=0.0, ex=None)
    for a in range(b - 1, b**s, b):
        ns = [x * b**s + a for x in range(x0, x0 + X)]
        sq = [n * n for n in ns]; cu = [n**3 for n in ns]
        for t2 in range(s, 2 * s + T):
            M2 = b ** (t2 + 1); u2 = [(v % M2) / M2 for v in sq]
            for t3 in range(s, 2 * s + T):
                M3 = b ** (t3 + 1); u3 = [(v % M3) / M3 for v in cu]
                for h2 in (1, 2, 3):
                    for h3 in (-3, -2, -1, 1, 2, 3):
                        S = sum(cmath.exp(TWO_PI_I * (h2 * u2[i] + h3 * u3[i])) for i in range(X))
                        r = abs(S) / X
                        E2 = Fraction(h2, M2); E3 = Fraction(h3, M3)
                        a3 = b ** (3 * s) * E3; a2 = b ** (2 * s) * (E2 + 3 * a * E3); a1 = b**s * (2 * a * E2 + 3 * a * a * E3)
                        Q = math.lcm(den(a3), den(a2)); q1 = den(a1 * Q)
                        mu = max(t2, t3) + 1
                        F = {c: c * h2 * b ** (mu - t2 - 1) + 3 * a * h3 * b ** (mu - t3 - 1) for c in (1, 2)}
                        g = {c: (gcd_binf(F[c], b) if F[c] else float('inf')) for c in (1, 2)}
                        stats['sums'] += 1
                        if q1 >= 2 and abs(S) > Q * q1 / 2 + 1e-6:
                            stats['lin_viol'] += 1
                        lam_good = mu - s - 2 - math.log(Q, b)  # largest lambda for which mu >= s+lam+2+log_b Q
                        generic = max(g[1], g[2]) <= b ** max(lam_good, 0) and lam_good >= 0
                        if generic:
                            if r > stats['max_ratio_generic']:
                                stats['max_ratio_generic'] = r
                                stats['ex'] = dict(a=a, t2=t2, t3=t3, h2=h2, h3=h3, ratio=round(r, 4), Q=Q, q1=q1, g1=g[1], g2=g[2], mu=mu)
                        if r >= 0.99:
                            stats['full'] += 1
                            if generic:
                                stats['full_generic'] += 1
                            # classification of every (near-)full sum
                            if q1 == 1:
                                stats['q1=1'] = stats.get('q1=1', 0) + 1
                                # proof's inequality (v)+(Q): q1 >= b^(mu-s)/(gcd(F1)*Q) must allow q1 = 1
                                if b ** (mu - s) > g[2] * Q:
                                    stats['q1=1_but_proof_says_>=2'] = stats.get('q1=1_but_proof_says_>=2', 0) + 1
                                key = f"q1=1 mu-s={mu - s} log_b gcd(F1)={round(math.log(g[2], b), 2) if g[2] != float('inf') else 'F1=0'} Q={Q}"
                                stats.setdefault('q1=1_kinds', {})
                                stats['q1=1_kinds'][key] = stats['q1=1_kinds'].get(key, 0) + 1
                            else:
                                # then Lemma 3.6 forces Q*q1/2 >= |S| ~ X: the interval is too short for q1
                                stats['q1>=2_and_Qq1>=X'] = stats.get('q1>=2_and_Qq1>=X', 0) + (Q * q1 >= X)
                                stats['q1>=2_other'] = stats.get('q1>=2_other', 0) + (Q * q1 < X)
    return stats


if __name__ == '__main__':
    for (b, s, T) in [(10, 3, 2), (6, 3, 3), (12, 2, 2), (15, 2, 2), (7, 3, 2)]:
        st = run(b, s, T)
        print(f"b={b} s={s} T={T}: {st}")
        sys.stdout.flush()
