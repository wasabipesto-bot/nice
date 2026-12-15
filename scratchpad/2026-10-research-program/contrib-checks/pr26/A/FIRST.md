# PR 26, referee A: first notes

**Order breach (own):** I read PROOF.md in full (one pass) before writing this file, instead of the statement only.
What follows is nonetheless the statement-level analysis I would have written; I note it as a rule breach in CHECK-A.md.

## Statement in my words
For every integer b with b >= 2^100 and b mod 5 != 1: let n be uniform on I_b (roots n whose square and cube in base b
have total length b), D(n) = number of distinct digit values among all digits of n^2 and n^3. Let m(b) = b(1-(1-1/b)^b)
and sigma_b^2 = b(b-1)(1-2/b)^b + b(1-1/b)^b - b^2(1-1/b)^(2b) (occupancy mean/variance for b balls in b boxes).
Then for every real x, |P(D(n) <= m(b) + x sigma_b) - Phi(x)| <= 100 (ln b)^(3/4) b^(-1/4).

Same count, centring and variance as PUSH24/CLT Corollary A (mu_b, sigma_b there); only the rate changes (1/6 -> 1/4).

## What would refute it
- A single admissible b with Kolmogorov distance above the bound (not testable: b >= 2^100).
- A failed hypothesis of a cited lemma (CLT Lemmas 8-9 at the new parameters, Edge.E1 position/size conditions).
- An arithmetic failure in the constant ledger at b = 2^100 + 1 (smallest admissible) where margins are tightest.
- A hidden independence assumption combining the two good sets R_q, R_{a0}.

## Small exact tests possible
- The moment-transfer inequality |E_R (X-d)^p - E_*(X-d)^p| <= (2b+d)^p eps, eps = max over mixed-avoidance events:
  exact on small b, small W, with dependent laws (words with prescribed digit sum mod b; with a fixed digit sum).
- The model facts: E_* X = d; conditional mean N(C)[1-(1-1/b)^h]; sub-Gaussian tail P(|X-d|>y) <= 2exp(-y^2/h);
  E|X-d|^(2r) <= 2 r! h^r: exact on small (b, g, h).
- The inclusion-exclusion/Bonferroni bound (5) given a per-pattern relative error: on toy laws.

## Expected weakest points
- (5): Bonferroni remainder under the root law, needs E1 at |S| = j exactly; exponent j >= e^2 p and j >= a0 t.
- Whether h <= eta suffices in the martingale range bound (g (h/b)^2 <= h requires h <= b).
- The constants 44u, 48u, u and the shift of thresholds; eta ~ sqrt(bt) (larger than sigma!) so the increment
  fluctuation 2 sqrt(r eta) must be sub-sqrt(b): that is the whole gain.
- Parameter inequalities that are claimed monotone (t^(9/4) e^(-t/4)).
