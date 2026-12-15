# PR 22 referee A: FIRST.md (written before reading the proof beyond its statement)

Statement (own words). Fix k >= 1. Put K = k+1, R = C(K+2,3), Z = (10^(10K))^(10000^R).
For EVERY base b >= Z+1 and EVERY n whose base-b word has length L = ceil(b/5) (leading digit nonzero):
if some <= k disjoint constant intervals of the word cover >= (1 - 1/Z) L positions
(i.e. L - C_k(n) <= L/Z), then D_b(n) <= (1 - 1/Z) b, where D_b = number of distinct labels among the
digits of n^2 and n^3.  No condition on the other <= L/Z positions.
Corollary: nice n with k runs => C_k = L => (if b >= Z+1) D <= b - b/Z < b, contradiction; so m = b-1 < Z,
and log10 log10 Z = 4R + log10(10K) <= (9/4)K^3 for K >= 2.

Note: since b >= Z+1, L/Z ~ b/(5Z) can be a positive number of positions (Z ~ b allowed), so u = L - C_k
ranges from 0 up to about b/(5Z); for b near Z, u <= 1 (essentially exact k runs); for b >> Z, u is large in
absolute terms but a 1/Z fraction.

What would refute it: an explicit base b >= Z+1 and root ... impossible to test directly (Z astronomically large).
Refutation can only come from a broken step: a lemma false at small exact instances, a constant miscomputed,
or a non-uniformity (a bound that silently needs b >> f(Z) rather than b >= Z+1, i.e. the absorption of an
error term into a quantity like 1/Z^c when b is only ~Z).

Small exact cases: (a) the phase model (2) for digits of n^2, n^3 within gaps between change-clusters, testable
for small b, L and words with k runs plus few perturbations; (b) the count of sum intervals C(K+p-1,p) <= R;
(c) the double-log arithmetic and the inequality 19K^2-24K-28 >= 0 for K >= 2 (equality at K = 2);
(d) the scale ledger for k = 1,2,3 recomputed exactly; (e) consistency at k = 2 runs with the Lean two-run
threshold 10^5,592,406 + 1 (two runs: K = 3, R = 10, log10 log10 Z = 40 + log10 30 ~ 41.5; must be no
contradiction: it is a much weaker bound, so consistent if it is larger).

Expected weak points: (i) the step b >= Z+1 only (no slack): every error term must be bounded by a power of
1/Z that is uniform in b from Z+1 up to infinity, including b >> Z where u = L/Z positions is huge and changes
multiply; (ii) the number of scales/tests vs the stated exponent 10000^R; (iii) Fourier/Fejer estimates
uniform in the order of m/gcd(X,m) and in m; (iv) the claim D <= (1-1/Z) b with the SAME 1/Z as epsilon:
the deficit obtained by contradiction is typically a much smaller power, so check the constant chain;
(v) signed complement in the projection identity.
