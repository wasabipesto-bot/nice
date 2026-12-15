# PR 42 referee A: before the proof (written after reading only the statement and §1 header lines)

Statement: for every prime P with 7P >= 16,000,000 (so P >= 2,285,715; smallest prime is computed below), m = 7P,
b = m + 1: for every digit 1 <= x <= m - 1, J(x) < m/10 and K(x) < m/10. Consequence (via the closing argument of
XII-14 Theorem U, as in PR 32): no nice two-run number in base b.

Refutation: a prime P in range and a digit x with J(x) >= m/10 or K(x) >= m/10 (exact computation on a base 7P+1).

Small exact cases: the end bound itself on real bases 7P+1 near P ~ 2.29e6 (all digits if affordable, else the
classes q in {2,4} with small |tau|, 7 | x with |t| = 1, plus random digits); the separation inequalities
(integers); the W-sum bounds at jP/b; the c(u) sum lemma.

Expected weak points: PR 32's three binding margins at its threshold: sqrt(m)/T < .004 (P ~ 3.57e6), the §3
separation 16·45^3 + 8^3·64^2 = 3,555,152 < P, and |d0| <= .639 (margin 2.5e-4). Each must be lifted at P ~ 2.29e6;
the odd wall hypothesis M >= 100·G·q·|tau| needs a new constant; a reduced |tau| bound changes the q-range and the
count; constants that were monotone in P now evaluated at a smaller P may fail (T/P, sqrt P / P terms).
