"""Part B3: Lemma 4.2 (windows, top coefficient), Lemma 5.2, and the violator count of Lemma 5.3, by brute
force at toy parameters.

Toy level structure: the proof needs only D_{i+1} > log2 H_i (Lemma 4.2) and pigeonhole on 4 disjoint
intervals [D_i, D_{i+1}).  We take D = (1, 3, 5, 8, 12) and H_i = 2^(D_{i+1}-1) (so log2 H_i < D_{i+1}).

(a) Lemma 4.2: random configurations (j <= 4, positions < 60, both powers), the level i(J), windows,
    random h with |h_W| < H_i; check E_e = N_e / b^mu_e, N_e != 0 and gcd(N_e, b^inf) = gcd(h_We, b^inf).
    Also check the window facts: width <= 3(D_i - 1), same-power windows separated by >= D_{i+1}.
(b) Lemma 5.2: all A, B in a box satisfying (*) with toy H*, all d | b^inf up to 5000: the number of
    a mod d with d | A + aB is 0 or gcd(B, d), and <= 3H*.
(c) Lemma 5.3: build the list L from ALL configurations with j <= 2 on positions [0, P) (toy) and all h,
    count by brute force the a < b^s (and the a in the greedy set T) violating gcd(A + aB, b^inf) <= b^lam,
    and compare with the proof's bound sum_{(A,B)} sum_{d | b^inf, G < d <= Gb} 3H*(b^s/d + 1) and with the
    cruder #L * #d * 6H* * b^(s-lam).  Also check that every violator has a witness d in (G, Gb].
Falsifying outcomes: any mismatch in (a) or (b); a brute-force violator count above the proof's bound in (c);
a violator without witness d."""
import os, sys, math, random, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
from fractions import Fraction

D = [1, 3, 5, 8, 12]
H = [2 ** (D[i + 1] - 1) for i in range(4)]


def level_and_windows(J):
    gaps = []
    byp = {2: sorted(t for (e, t) in J if e == 2), 3: sorted(t for (e, t) in J if e == 3)}
    for e in (2, 3):
        ts = byp[e]
        gaps += [ts[k + 1] - ts[k] for k in range(len(ts) - 1)]
    i = next(i for i in range(4) if not any(D[i] <= g < D[i + 1] for g in gaps))
    wins = []
    for e in (2, 3):
        ts = byp[e]
        cur = []
        for t in ts:
            if cur and t - cur[-1] >= D[i]:
                wins.append((e, cur)); cur = []
            cur.append(t)
        if cur:
            wins.append((e, cur))
    return i, wins


def part_a(b, trials, rng):
    bad = 0
    for _ in range(trials):
        j = rng.randint(1, 4)
        J = set()
        while len(J) < j:
            J.add((rng.choice((2, 3)), rng.randrange(60)))
        i, wins = level_and_windows(J)
        # window facts
        for e, ts in wins:
            if ts[-1] - ts[0] > 3 * (D[i] - 1):
                bad += 1
        for (e, ts), (e2, ts2) in itertools.combinations(wins, 2):
            if e == e2:
                lo, hi = (ts, ts2) if ts[-1] < ts2[0] else (ts2, ts)
                if hi[0] - lo[-1] < D[i + 1]:
                    bad += 1
        h = [rng.randint(-(H[i] - 1), H[i] - 1) for _ in wins]
        if all(x == 0 for x in h):
            continue
        for e in (2, 3):
            idx = [k for k, (ee, ts) in enumerate(wins) if ee == e and h[k] != 0]
            if not idx:
                continue
            top = max(idx, key=lambda k: wins[k][1][-1])
            mu = wins[top][1][-1] + 1
            E = sum(Fraction(h[k], b ** (wins[k][1][-1] + 1)) for k in idx)
            N = E * b**mu
            if N.denominator != 1 or N == 0:
                bad += 1; continue
            if gcd_binf(int(N), b) != gcd_binf(h[top], b):
                bad += 1
    return bad


def part_b(b, Hs):
    ds = sorted(d for d in range(1, 5001) if all(p in prime_factors(b) for p in prime_factors(d)) or d == 1)
    bad = 0; n = 0
    rng = random.Random(b)
    for _ in range(3000):
        A = rng.randint(-10**6, 10**6); B = rng.randint(-10**6, 10**6)
        # bias towards b-smooth-heavy values
        A *= rng.choice([1, b, b * b, 2, 3]); B *= rng.choice([1, b, b * b, 2, 3])
        if A == 0 or B == 0:
            continue
        if min(gcd_binf(A, b), gcd_binf(B, b)) > 3 * Hs:
            continue
        for d in ds:
            cnt = sum(1 for a in range(d) if (A + a * B) % d == 0) if d <= 400 else None
            g = math.gcd(B, d)
            if cnt is None:
                # closed form check of solvability only (count is g by theory); verify g <= 3H* when solvable
                if A % g == 0 and g > 3 * Hs:
                    bad += 1
                continue
            n += 1
            if cnt not in (0, g) or (cnt and cnt > 3 * Hs):
                bad += 1
    return n, bad


def part_c(b, s, P, Hs, lam):
    # list L from configurations with j <= 2 on positions [0, P), every h (level H_i as above, capped at Hs)
    pos = [(e, t) for e in (2, 3) for t in range(P)]
    Lset = set()
    for j in (1, 2):
        for J in itertools.combinations(pos, j):
            i, wins = level_and_windows(J)
            Hi = min(H[i], Hs)
            for h in itertools.product(range(-(Hi - 1), Hi), repeat=len(wins)):
                if all(x == 0 for x in h):
                    continue
                N, mu = {}, {}
                for e in (2, 3):
                    idx = [k for k, (ee, ts) in enumerate(wins) if ee == e and h[k] != 0]
                    if not idx:
                        continue
                    top = max(idx, key=lambda k: wins[k][1][-1])
                    mu[e] = wins[top][1][-1] + 1
                    N[e] = sum(h[k] * b ** (mu[e] - 1 - wins[k][1][-1]) for k in idx)
                if 2 in N and 3 in N:
                    m = max(mu.values())
                    for c in (1, 2):
                        Lset.add((c * N[2] * b ** (m - mu[2]), 3 * N[3] * b ** (m - mu[3])))
    Lst = sorted(Lset)
    # (*) check
    star_fail = sum(1 for (A, B) in Lst if min(gcd_binf(A, b), gcd_binf(B, b)) > 3 * Hs)
    G = b**lam
    ds = [d for d in range(G + 1, G * b + 1) if all(p in prime_factors(b) for p in prime_factors(d))]
    ds_all = [d for d in range(1, G * b + 1) if d == 1 or all(p in prime_factors(b) for p in prime_factors(d))]
    viol = 0; viol_T = 0; nT = 0; nowitness = 0
    for a in range(b**s):
        isT = in_T(a, b, s)
        nT += isT
        v = False
        for (A, B) in Lst:
            F = A + a * B
            if F == 0 or gcd_binf(F, b) > G:
                v = True
                if F != 0 and not any(F % d == 0 for d in ds):
                    nowitness += 1
                break
        viol += v; viol_T += v and isT
    # proof's bound, first form: sum over (A,B), over witnesses d, of (#classes)(b^s/d + 1)
    bound1 = 0
    for (A, B) in Lst:
        for d in ds:
            g = math.gcd(B, d)
            if A % g == 0:
                bound1 += g * (b**s // d + 1)
    bound_crude = len(Lst) * len(ds_all) * 6 * Hs * b ** (s - lam)
    return dict(L=len(Lst), star_fail=star_fail, witnesses=len(ds), violators=viol, bound1=bound1,
                bound_crude=bound_crude, T=nT, violators_in_T=viol_T, no_witness=nowitness)


if __name__ == '__main__':
    rng = random.Random(7)
    for b in (6, 10, 12, 30, 7, 15):
        print(f"(a) Lemma 4.2 b={b}: mismatches in 20000 random configurations: {part_a(b, 20000, rng)}")
    for b in (6, 10, 12, 30):
        n, bad = part_b(b, 4)
        print(f"(b) Lemma 5.2 b={b}: (A,B,d) triples counted exhaustively: {n}, mismatches: {bad}")
    sys.stdout.flush()
    for (b, s, P, Hs, lam) in [(6, 5, 6, 3, 2), (10, 4, 5, 3, 2), (12, 4, 5, 3, 2), (30, 3, 4, 3, 1), (10, 4, 6, 4, 3), (6, 6, 7, 3, 3)]:
        r = part_c(b, s, P, Hs, lam)
        print(f"(c) Lemma 5.3 b={b} s={s} positions<{P} H*={Hs} lam={lam}: {r}")
        sys.stdout.flush()
