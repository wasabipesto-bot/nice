"""Other lemmas from the definitions. Usage: exp_misc.py PART lo hi
PART W : Lemma W and Lemma Q on windows of consecutive cube digits D(k), k in [-2M, 2M] plus one random far window
         of length 4M; every row of the table that applies (D <= sqrt(M)/8), bound sigma/2 + sqrt(M) + 4D + 1,
         and the sharper sigma/2 + Ebar; Lemma Q bound 4M/s for primes s >= 13 with s^2 | M.
         Also J and K of the digit against the K/J consequences.
PART 8 : Lemma 8 (J(2) <= 1, K(2) = 7) for every b in [lo, hi), b > 50.
PART 7 : Corollary 1 (M even => no t = +-2 digit), Lemma 7, Lemma 5 (exhaustive over even residues), M = 2P corollary.
PART E : density of script-E on [lo, hi] (M values), with an independent sieve; and Theorem M's inequalities.
"""
import sys, os, math, time, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib2 import family, J_of, K_of, max_distinct_window, factor, v2

part = sys.argv[1]; lo, hi = int(sys.argv[2]), int(sys.argv[3])
t0 = time.time()
random.seed(12345 + lo)


def Ebar_for(M, D, e0s):
    best = 0
    for e0 in e0s:
        w = 1
        while True:
            E = e0 + 2 * D * w
            if (E - e0) * (E + e0 - 4) >= M:
                break
            w += 1
        best = max(best, E)
    return best


if part == 'W':
    stride = int(sys.argv[4]) if len(sys.argv) > 4 else 1
    ndig = nrow = fails = qtests = qfails = jkfails = 0
    worst = (-1e9, None)
    for b in range(lo, hi, stride):
        if b % 4 != 1:
            continue
        m = b - 1; M = m // 4
        if M < 400:
            continue
        fam = [f for f in family(b) if abs(f[2]) == 1]
        if not fam:
            continue
        m3 = m ** 3
        rt = math.sqrt(M) / 8
        fM = factor(M)
        e = v2(M)
        for (x, r, t, p) in fam:
            ndig += 1
            X = x ** 3
            K0 = 2 * M
            cur = pow(b, -K0, m3) * X % m3
            seq = []
            for k in range(-K0, K0 + 1):
                nb = cur * b
                seq.append(nb // m3)
                cur = nb % m3
            far = random.randrange(0, m * m)
            cur = pow(b, far, m3) * X % m3
            seq2 = []
            for k in range(4 * M):
                nb = cur * b
                seq2.append(nb // m3)
                cur = nb % m3
            win = max(max_distinct_window(seq), max_distinct_window(seq2))
            # rows: (sigma, D, e0 list)
            rows = [(M, 1, [1, 2])]
            for d in fM:
                if d % 2 == 1 and d <= rt:
                    rows.append((M // d, d, [d, 2 * d]))
            # even D: all 2-power times odd divisors <= rt; take D = 2^j * odd small
            divs = [1]
            for q, k in fM.items():
                divs = [dd * q ** i for dd in divs for i in range(k + 1)]
            for D in divs:
                if D % 2 == 0 and D <= rt:
                    if (M // D) % 2 == 0:
                        if p % 2 == 1:
                            rows.append((M // D, D, [D]))
                    else:
                        rows.append((2 * M // D, D, [D]))
                elif D % 2 == 1 and D > 1 and D <= rt:
                    rows.append((M // D, D, [D, 2 * D]))
            if M % 4 == 2 and p % 2 == 0 and 2 <= rt:
                Eb = max(Ebar_for(M, 1, [1, 2]), Ebar_for(M, 2, [2]))
                rows.append((M // 2, 2, None, Eb))
            for row in rows:
                sigma, D = row[0], row[1]
                Eb = row[3] if len(row) > 3 else Ebar_for(M, D, row[2])
                nrow += 1
                bnd = sigma / 2 + math.sqrt(M) + 4 * D + 1
                sharp = sigma / 2 + Eb
                if win > bnd or win > sharp:
                    fails += 1
                    print("W-FAIL", b, M, x, t, p, sigma, D, win, bnd, sharp)
                val = (win - sigma / 2) / math.sqrt(M)
                if val > worst[0]:
                    worst = (val, (b, x, sigma, D, win))
            for s, k in fM.items():
                if s >= 13 and k >= 2:
                    qtests += 1
                    if not win < 4 * M / s:
                        qfails += 1
                        print("Q-FAIL", b, M, x, s, win, 4 * M / s)
            # J, K consequences (D = 1 row): J <= M/2 + sqrt(M) + 5, K <= M/2 + sqrt(M) + 11
            L = -(-b // 5)
            J = J_of(x, b, L); K = K_of(x, b, L)[0]
            if J > M / 2 + math.sqrt(M) + 5 or K > M / 2 + math.sqrt(M) + 11:
                jkfails += 1
                print("JK-FAIL", b, x, J, K)
            if J > win or (K > 7 and K - 6 > win):
                jkfails += 1
                print("JK-vs-window", b, x, J, K, win)
    print("W: digits=%d rows=%d failures=%d; Q tests=%d failures=%d; J/K failures=%d; max (window - sigma/2)/sqrt(M) = %.3f at %s; %.1fs"
          % (ndig, nrow, fails, qtests, qfails, jkfails, worst[0], worst[1], time.time() - t0))

elif part == '8':
    bad = 0; n = 0
    for b in range(max(lo, 51), hi):
        L = -(-b // 5)
        n += 1
        K = K_of(2, b, min(L, 12))[0]
        J = J_of(2, b, L)
        if K != 7 or J > 1:
            bad += 1
            print("L8-FAIL", b, J, K)
    print("Lemma 8: bases=%d failures=%d %.1fs" % (n, bad, time.time() - t0))

elif part == '7':
    nb = c1 = l7 = l7n = l5 = l5n = cor = corn = 0
    for b in range(lo, hi):
        if b % 4 != 1:
            continue
        m = b - 1; M = m // 4
        fam = family(b)
        nb += 1
        f = factor(M) if M > 1 else {}
        if M % 2 == 0 and any(abs(t) == 2 for _, _, t, _ in fam):
            c1 += 1; print("COR1-FAIL", b)
        hyp = not any(q % 3 == 1 for q in f) and M % 9 != 0
        s = sorted(x for x, _, t, _ in fam if abs(t) == 1)
        if hyp:
            l7n += 1
            if s != sorted({2, m - 2}):
                l7 += 1; print("L7-FAIL", b, s)
        # Lemma 5 exhaustive over even residues n mod m
        if b <= 3000:
            e = v2(m)
            for n in range(2, m, 2):
                if (n * n + n ** 3) % m == m // 2:
                    l5n += 1
                    if not (e % 2 == 1 and e >= 3 and 2 * v2(n) == e - 1):
                        l5 += 1; print("L5-FAIL", b, n)
        # M = 2P corollary
        if M % 2 == 0 and M // 2 > 3 and len(factor(M // 2)) == 1 and factor(M // 2).get(M // 2) == 1 and (M // 2) % 3 == 1:
            P = M // 2
            corn += 1
            podd = sorted(x for x, _, t, pp in fam if abs(t) == 1 and pp % 2 == 1)
            allx = [x for x, _, t, _ in fam]
            ok = len(fam) == 6 and len(podd) == 3 and (m - 2) in podd
            # one p-odd digit per complementary pair
            ok = ok and all((m - x) not in podd for x in podd)
            # a != c mod P
            ok = ok and len({x % P for x in allx}) == len(allx)
            if not ok:
                cor += 1; print("COR-FAIL", b, fam)
    print("part 7: bases=%d Cor1 fails=%d; Lemma 7 applicable=%d fails=%d; Lemma 5 residues=%d fails=%d; M=2P bases=%d fails=%d; %.1fs"
          % (nb, c1, l7n, l7, l5n, l5, corn, cor, time.time() - t0))

elif part == 'E':
    X = hi
    spf = list(range(X + 1))
    i = 2
    while i * i <= X:
        if spf[i] == i:
            for j in range(i * i, X + 1, i):
                if spf[j] == j:
                    spf[j] = i
        i += 1

    def fac(n):
        f = {}
        while n > 1:
            q = spf[n]
            f[q] = f.get(q, 0) + 1
            n //= q
        return f
    n = n2p = tot = 0
    by = {}
    for M in range(lo, X + 1):
        tot += 1
        e = v2(M); Q = M >> e
        if e % 2 == 0:
            continue
        rt = math.sqrt(M) / 8
        f = fac(Q)
        if f and all(q > rt and k == 1 for q, k in f.items()) and any(q % 3 == 1 for q in f) and (e == 1 or 2 ** e > rt):
            n += 1
            key = (e, len(f))
            by[key] = by.get(key, 0) + 1
            if e == 1 and len(f) == 1:
                n2p += 1
    print("script-E on M in [%d, %d]: %d of %d (%.4f); M = 2P: %d; by (v2, #primes of Q): %s"
          % (lo, X, n, tot, n / tot, n2p, sorted(by.items())))
    # Theorem M inequalities, exact real arithmetic on the stated bounds, M in [lo, X]
    bad = 0
    for M in range(lo, X + 1):
        Lm = (4 * M + 1) / 5
        s = math.sqrt(M)
        maxrun = M / 2 + s + 11
        rt = s / 8
        # case 1: worst odd d in [3, rt]; bound is convex in d -> check both ends
        for d in (3, rt):
            if d >= 3 and 2 * (M / (2 * d) + s + 4 * d + 1) + 6 >= Lm:
                bad += 1; print("INEQ1", M, d)
        if 4 * M / 23 + 6 + maxrun >= Lm: bad += 1; print("INEQ2", M)
        if M / 4 + s + 15 + maxrun >= Lm: bad += 1; print("INEQ3a", M)
        if M / 8 + 1.5 * s + 7 + maxrun >= Lm: bad += 1; print("INEQ3c", M)
        if 7 + M / 2 + s + 5 >= Lm or 1 + maxrun >= Lm: bad += 1; print("INEQ4", M)
    print("inequalities checked for M in [%d, %d]: failures %d; %.1fs" % (lo, X, bad, time.time() - t0))
