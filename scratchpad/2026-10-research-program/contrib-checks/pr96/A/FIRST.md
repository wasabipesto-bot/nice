# PR 96, referee A: statement before the proof

Statement (own words). For every m = b-1 >= 16,000,000 with 5 ∤ m, m ≢ 2 (mod 4), and every 1 <= x < m
with g = gcd(m, x^2) > 1, put X = x^3, d = gcd(m, X), Z = m/d, R = (x^2/g)^{-1} mod m/g.
If J(x) >= ceil(m/10) or K(x) >= ceil(m/10) (a long end), then EITHER
 (i) there exist Q, A, tau with Q X = g m A + tau, gcd(Q,A)=1, 1<=Q<=64, 1<=|tau|/g<=300; OR
 (ii) there exist coprime l, n, 1<=l<=7, 1<=|n|<=8 (pair in the cap.py list for (g,d)) with
      r = Z / gcd(Z, l + nR) <= cap(g,d,l,|n|) <= 340.
(g,d) ranges over the seven rows (3,3),(4,4),(4,8),(7,7),(8,8),(9,9),(9,27).

What refutes it: a real (m, x) in range, long end, failing both (i) and (ii); or a (g,d) pair with a long
end outside the seven rows; or a direction cap / margin computed wrongly so that the analytic inequality
does not close (a row whose margin is <= 0 in exact arithmetic).

Small exact tests: margins of the seven rows recomputed with interval arithmetic and rigorous tails; the
direction caps recomputed; the prime-power "charge" bound tested on real Z with many shared gcds.

Weakest points expected: the combined bound over primitive directions sharing a modulus (uniformity in Z);
tails above the cutoff; a margin of 0.002 that floating point cannot certify; the dependence of constants
on M (Z0 = M/d) and whether the inequality is monotone in m above M.
