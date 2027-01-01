# PR 340 (wide-count), referee A: first notes (written 18:04 UTC 2027-01-01, before reading the contributed proofs)

Sources so far: the assignment's account of the statements, claim 339, the PR body, the recorded Lean definitions
(`normalizer`, `factor`, `choices`, `prob`, `CleanStep.step`, `Redraw.cost`, `C`, `K`, `ratio`, `startBase`,
`rate`, `next_mass`, `normalize`, `ordinary`), `wide`/`good`/`lowerCount` of 338 (as given), C4.41 NOTES §5.

## The statements in my own words (to be checked against the Lean text)

- room b n d :  b + 4d <= 2n + 2 (naturals). Equivalent to n - 2d + 1 >= b/2, i.e. the smallest factor
  (n - 2d + 1)/b of the falling factorial (n)_{2d} is at least 1/2. At b = 10d it means n >= 7d - 1.
- sufficient: 7b <= 10n and d <= b/10 (floor) give room: b + 4d <= 1.4b <= 2n. Slack 2.
- reserve: for k <= 2d, b^k <= 2^k (n)_k (each n - j >= b/2 for j < k <= 2d).
- mass: p_d = (n)_{2d}/b^{2d} >= 4^{-d} under room (and b >= 1?). Must be C4.83's `normalizer` unchanged.
- normalize_step: p_i = factor(i-1) p_{i-1}; this is `next_mass` (unconditional) or `ratio_identity`.
- increments b n T d γ M f :  for all i with T < i <= d,
  |f i - factor b n (i-1) * f (i-1)| <= M * 4^i * Redraw.cost b i γ,  cost = C b^{-γ i/2}.
  C4.96's `step` has exactly this form with M = 1, f = prob (window [1/2,3/4)), no alphabet hypothesis,
  but with the record's hypotheses (c, γ gap, ⌈100/γ⌉ <= i <= d <= b/10, N >= b^((1-c+6γ)d)).
- transfer: room b n d, startBase γ <= b, ⌈100/γ⌉ <= T <= d, increments  ==>
  |f d/p_d - f T/p_T| <= 2 M C / b^25.  Proof expected: divide by p_i >= 4^{-i}: each normalised increment
  <= M 16^i C b^{-γi/2} = M C ratio^i, ratio = 16/b^{γ/2} <= 1/2; sum i = T+1..d <= 2 M C ratio^{T+1};
  ratio^{T+1} <= b^{-25} by `rate`. Needs M >= 0 somewhere (if M < 0 the hypothesis is false unless d = T).
- original: C4.97's ordinary transfer on [1/2,3/4) for every Z ⊆ range b with room b #Z d (in place of
  4#Z >= 3b), bound 2C/b^25. Expected route: `step` (no alphabet condition) + transfer with M = 1. Must not use
  3b <= 4#Z anywhere.
- share b Z N ξ i = #good(i)/#wide (Lean: x/0 = 0). rounding |#wide - 99N/200| < 1 (difference of two ceilings
  of x + a and x with a = 99N/200 >= 0 lies in {⌊a⌋, ⌈a⌉}); samples: N >= 5 => #wide >= N/4
  (99N/200 - 1 >= N/4 iff 49N >= 200 iff N >= 200/49 ≈ 4.08).
- threshold M δ = ⌈(4MC/δ)^{1/25}⌉; b >= it => b^25 >= 4MC/δ => 2MC/b^25 <= δ/2.
- rowsNeeded δ N s = ⌊δN/(8·4^s)⌋.
- wide_lower: b = 10s, s > 0, N >= 5 (real, free), startBase γ <= b, threshold M δ <= b, ⌈100/γ⌉ <= T <= s;
  for every Z ⊆ range b with 7s <= #Z and every ξ in [0,1): δ <= share(T)/p_T and increments (f = share,
  n = #Z, d = s) ==> lowerCount b s (rowsNeeded δ N s) N.
  Expected derivation: share(s)/p_s >= δ - δ/2; p_s >= 4^{-s} (room: 10s + 4s <= 14s + 2); #good =
  share(s)·#wide >= (δ/2)4^{-s}(N/4) = δN/(8·4^s) >= ⌊..⌋.

## What would refute / where a proof of this shape is weakest

1. A hypothesis that cannot hold or holds trivially: increments with a free M is trivially true for
   M >= b^{γ i/2}/(4^i C) (shares lie in [0,1], factor <= 1), but then threshold <= b fails by far when
   s = b/10; so content sits in M <= δ b^25/(4C). Check that M and δ are fixed before ∀ Z, ξ (uniformity).
2. The start δ <= share(T)/p_T for ALL Z with 7s digits and ALL ξ: needs a continuous uniform start (claim 343)
   plus discretisation at cost O(b^T/N); at N = density ~ b^{(3/4)s}/b and fixed T this is tiny: satisfiable
   in principle, not proved anywhere.
3. Division by zero: share with #wide = 0; N >= 5 must make #wide > 0 wherever it is used. p_T > 0 needed.
4. factor with natural subtraction: (n - 2i)(n - 2i - 1)/b^2, index i-1 in the step vs i in normaliser.
5. First increment T+1 and last s = b/10 (kill rule: not dropped). d = s = b/10 exactly at b = 10s.
6. `original`: any hidden use of 3b <= 4#Z (e.g. through `normalize`/`normalizer_lower`/`ratio_identity` of
   C4.97, which all carry it) would break the claim.
7. Is increments' factor the same as C4.96's (factor b (#Z) (i-1)), the same cost, weight 4^i?
8. Range: startBase γ > 2^8000 so nothing below; N real, is the floor L >= 1 for some admissible point?
9. Slip to check: PR body says "C as in C4.94"; the constant in Lean is `UniformTransfer.C` (C4.97), which has
   the same value as C4.94/C4.96's C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837).

Small exact cases to test: room at b = 10d with n = 7d - 1, 7d - 2; reserve for all small (b, n, d);
factor recursion of (n)_{2i}/b^{2i}; #wide vs 99N/200 on rationals N, ξ including endpoints; N = 4, 4.08, 5;
floor and threshold mutants.
