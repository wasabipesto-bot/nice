# PR 356 (claim 355), referee A: statement before the proofs

Written from NOTES.md "Counting curved units" / "Unit comparison" and C4.38 §2.1 only, before reading any proof.

## The statement in my own words

For every natural K >= 1, real b >= (700 K^8)^2, q in {3/2, 2/3}, real A with b/8 <= A and natural n with
A + n <= b, if a(x) = q (x/b)^(q-1) lies in [2/3, 1] for every real x in [A, A+n], then, writing for each i < n
Y_i(t) = b((A+i+t)/b)^q and F_i(t) = a(A+i+t) (0 <= t <= 1), d(a) = 31/100 + 3/(10a), p(a) = 2/5 + 19a/50 and
N = #{ i < n : there is r in [0,1] with (r = 0 or Y_i(r) an integer), r + d(F_i(r)) <= 1 and
floor Y_i(t) = floor Y_i(r) for all t in [r, r + d(F_i(r))) }:   |N - sum_{i<n} p(a(A+i))| <= 50b/K + 64.

Comparison lemma: Y continuous, strictly increasing on [0,1], Y(1) <= Y(0) + 1; a and F(t) in [2/3,1];
|F(t) - a| <= eps, |Y(t) - Y(0) - a t| <= eps, eps <= 1/20 (for all t in [0,1]); u = frac Y(0); H_z(u) = [u <=
1 - a d(a) + z or u >= 1 - a(1 - d(a)) - z]. Then H_{-2eps}(u) <= 1_Long <= H_{2eps}(u).

## My derivation (point 1), before reading the proof

Straight line of slope a <= 1 from u: pieces [0,(1-u)/a) and [(1-u)/a, 1]; long iff u <= 1 - ad or
u >= 1 - a(1-d); disjoint as d >= 1/2; measure 1 + a - 2ad = 2/5 + 19a/50 = p(a). Curved: |d(F) - d(a)| <=
(3/10)|F - a|/(F a) <= (27/40) eps. First test: Y(d(F0)) - Y(0) in [a d(a) - 2eps, a d(a) + 2eps]. Second: a
crossing r has |a r - (1-u)| <= eps and r <= 1 - d(a) + eps, so u >= 1 - a(1-d) - 2eps (uses a <= 1); if u >=
1 - a(1-d) + 2eps the crossing comes by s = 1 - d(a) - eps and r + d(F(r)) <= 1. So margin 2eps on each side.
Local constants: |a'(x)| = |q(q-1)|(x/b)^(q-2)/b <= max(3/4 * 8^(1/2), 2/9 * 8^(4/3))/b = (32/9)/b, so eps =
16/b has room (tangent error <= (16/9)/b). Count: apply 354's statement with a_i = a(A+i) (monotone: increasing
for q = 3/2, decreasing for q = 2/3), shift z = +-32/b, sandwich: error 50b/K + 2(32/b) n <= 50b/K + 64 * n/b,
and n <= 7b/8 gives <= 50b/K + 56. I expect 64 from the crude n <= b.

## What would refute it; small tests

A unit where Long disagrees with both shifted tests (a failure of the comparison); a definition of Long that
is not the record's (threshold at the wrong point, closed vs half-open cell, a crossing at t = 1 counted or not).
Tests: the quadratic local model Y = u + at + ht^2/2 with exact rationals at a = 2/3, a = 1, length ties,
crossing exactly at t = 1, no crossing, u = 0; actual units of b((A+i)/b)^q for small b (exact decisions where
possible); the count at small b against the sum (no content there: the threshold is b >= 4.9e5 at K = 1).

## Where I expect the weakness

(i) The hypotheses of 354's `stable`: is the phase the same Int.fract(b((A+i)/b)^q), the same cutoffs (<= and
>=), the same d and p, the same n range; (ii) the quantifier over t in the slope hypothesis (closed [A, A+n]
needed for the last unit); (iii) whether Lean's Long threshold is d(F(r)) at the intersection's left end;
(iv) no content: 50b/K + 64 < n needs K >= 72 (q = 2/3) or K >= 203 (q = 3/2) given the slope window.
