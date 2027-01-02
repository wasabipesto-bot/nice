# Pull request 350, referee B: FIRST.md (written before reading the contribution's proofs)

Read so far: C4.38 `full-heads/NOTES.md` §2.2 and §2.3 (lines 146 to 235); the statement `power_scale` of 348
with `entry`, `peak`, `cuts`; the finite smoother `weight q D x j = kernel D (x - j/q)/q` with the Fejér
`kernel D x = |sum_{a<D} e(a x)|^2 / D` (C4.74, C4.84) and its tail `tail`: the weight of the nodes at distance
>= rho from x is at most 8/(D rho) (0 < D <= q, rho > 0); the assignments' summary of the nine modules. Not read:
the contribution's NOTES, proofs and Lean bodies.

## What §2.3 says (record), with quantifiers

Fix j >= 1 (independent of b). For every base b (large), for every weight vector w in [0,1]^b fixed for all
parents, there is a set E(w, b) of level-j long parents with #E = o(b^j) such that for every long parent outside
E, for every digit subinterval J' of {0,...,b-1} and every interval I of the circle,
  | sum_{r in J'} w_r 1_I({m g((bA+r)/m)}) - |I| sum_{r in J'} w_r | = o(b),
the o(b) uniform in w; m = b^(j+1), A = floor(b^j F) the parent index; the same in slow units (g inverse). The
order: w, then E, then (J', I) per parent. The error is absolute (o(b)), not relative to the weight of J': for
short J' the statement is empty. The record's proof goes through (3), a mean square in the slope alpha(t), then
summation by parts from alpha(t) r to the actual phase, then Fejér/ramp bracketing and a mesh of endpoints.

## What a finite statement must contain to replace it

(F1) A finite discrepancy inequality (Erdős–Turán type) for nonnegative weights: for points x_i, weights w_i >= 0
with W = sum w_i, a degree D and a smoothing width rho: for every arc of length l,
  |sum w_i 1_arc(x_i) - l W| <= c(D, rho) W + sum_{0<|k|<=D} |sum_i w_i e(k x_i)|,
with my expectation for the Fejér route: widening the arc by rho on each side costs 2 rho W; the Fejér tail
outside rho costs 8/(D rho) W (C4.84 `tail`); the node discretisation and the Fejér coefficients (1 - |k|/D) cost
O(1/D) W. Nonnegativity is needed for the majorant/minorant step: signed weights should break it.
(F2) For each integer mode k with 1 <= |k| <= D, 348's `power_scale` with h = k (needs 32|k| <= P, P^5 <= b <= B,
B/8 <= A, A + n <= B, |w_r| <= 1): P^2 sum_j peak_k(j)^2 <= 64 B b^2, where peak is the max over cuts u <= v <= b
of the digit sum. Cauchy–Schwarz over the 2D modes and Chebyshev at eta b give
  #E eta^2 b^2 <= 2D sum_j sum_k peak_k(j)^2 <= 2D * 2D * 64 B b^2 / P^2,  i.e.  P^2 #E eta^2 <= 256 D^2 B.
Outside E, for every cut and every arc: error <= (c(D, rho) + eta) b, using W <= v - u <= b.
(F3) A substitution for an integer T: my guess P = 32 T^4, D = T^2, rho = 2/T, eta = 1/T gives
c = 2 rho + 1/D + 8/(D rho) = 8/T + 1/T^2, total <= 9/T + 1/T^2 <= 10/T, and 4 T^2 #E <= B; requires
(32 T^4)^5 <= b. The claimed 12/T has room under this guess. 12 b / T beats the trivial bound b only for T >= 13,
i.e. b >= (32 * 13^4)^5 (about 10^40 by my estimate; to be computed exactly).
(F4) Endpoints: an arc [a, a+l) mod 1 with arbitrary values in [0,1] at its two endpoints (points exactly at an
endpoint counted with any weight in [0,1]); l = 0, l = 1 (whole circle), l > 1 must be either excluded or
meaningful.

## What would break it; small exact tests

- (F1) at small sizes: a grid i/N, clustered points, all arcs with endpoints at and between the points, exact
  rational endpoints; signed weights (-1)^i at N = 2(D+1) should exceed the bound; D = 1, rho tiny or huge.
- The per-parent lemmas (the value of a mode sum below its peak, the digit mass <= b, one mode's Chebyshev count,
  the Cauchy–Schwarz over modes) at small b, B, exactly with the wave evaluated to 50 digits.
- The substitution: exact integer/rational arithmetic for loss + eta <= 12/T and 4 T^2 #E <= B.

## Where I expect a statement of this shape to be weakest

1. The order of quantifiers: E must be chosen after w, D, rho, eta but before the cut and the arc; a statement
   with E depending on the arc or the cut would be useless for "all intervals at once".
2. The error is (loss + eta) b, absolute in b, not relative to the weight of [u, v): for digit subintervals of
   weight below 12 b / T nothing is said.
3. "All but o(b^j) long parents": the finite form gives #E <= B/(4 T^2) among n <= B parents of ONE scale with
   A >= B/8; the restriction to long parents, the thresholds of §2.1 varying by parent, and B = b^j with
   integer parents A + j are outside it.
4. Casts: integer modes k passed as the real h of `power_scale`; the sign of k (e(k x) versus e(-k x), i.e. the
   conjugate: `peak` is of a norm, so the sign of h should not matter, but |h| >= 1 is needed for both).
5. The Fejér constants: whether 1/D and 8/(D rho) are what the node construction really gives, and whether the
   smoother's q (number of nodes) is free or tied to D.
6. Nothing within reach: 12 b / T < b needs b >= (32*13^4)^5, so the end statements are tested only through their
   inner lemmas at small sizes.
