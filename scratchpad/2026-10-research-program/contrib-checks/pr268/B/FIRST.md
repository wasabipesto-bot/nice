# Pull request 268, referee B: what I expect before reading the argument (written 06:07 UTC, 2026-12-30)

Read so far: C4.36 §§2, 4 to 7 (`offset-words/NOTES.md`), C4.44 §§2 to 3.3 (`low-sampler/NOTES.md`), the entries
C4.36, C4.44, C4.63, C4.65 of `EXPERIMENTS.md`, the Lean definitions of the family of C4.63 (`IndexedFamily`,
`BinTest`, `WordTest`, `UniformTest`, `SlotInputs`), `Test`, `center`, `value`, `dev`, `fresh`, `history`, `mass`,
`weight`, `nu`, `potential`, `temperature`, `coeff`, and the contribution's `NOTES.md` lines 1 to 43 (statement only).

## Objects (from the record and the recorded Lean)

- Path d: letters d(0), d(1), ... in [0, b), b = pR, square at 2l, cube at 2l + 1. Depth i means the first 2i letters.
  Bin c = letters ≡ c mod R, p letters each; zero is deleted at the start (m_0 = p − 1, m_c = p).
- Weight at depth i: 0 unless the 2i letters are nonzero and distinct and each bin has k_c ≤ ⌊p/2⌋ letters; then
  ∏_c p^(k_c)/(m_c)_(k_c). ν_i f = average over the p^(i−1) roots a₀ + pa of weight·f (not normalised).
- Test z: atoms with weights w ≥ 0, Σw ≤ 1, coordinates with deadlines. value_j = Σ w·[every coordinate fresh at
  2·min(j, due)], fresh = nonzero and not among the earlier letters. Centre: weighted (Σw)·∏λ_(min(j,due)), ordinary
  λ_j^arity, λ_j = 1 − 2j/b. dev_j = value_j − centre_j. Family (C4.63): bins at deadlines 0..s (weighted), both word
  ranges (ordinary centre, repeats at weight zero, denominator = all words of the class), b^40 extras.
  N_* = 2·(R(s+1) + R^n + R^(n+1) + b^40). V_i(t) = Σ over slots and signs exp(±t·dev_i). A_i = ν_iV_i(t_i),
  t_i = p^(1/4)(1 + K/b)^(s−i) (exp(log p/4) in Lean), 1 ≤ i; pull request 264 puts A_0 = 0 by convention.

## The starting potential at the early depths, as I expect it

1. **Depth zero.** No letter is used, fresh = nonzero. value_0 = Σw − (weight of atoms with a zero coordinate).
   centre_0 = Σw (weighted) or 1 (ordinary). So dev_0 = −deficit − zeroloss, deficit = centre_0 − Σw (0 weighted,
   1 − Σw ordinary), 0 ≤ zeroloss ≤ arity·M/p when each coordinate puts at most M/p on any letter (ChargeBound M).
   Bins: dev_0 = −1/p for the zero bin, 0 otherwise. Words: deficit = repeat fraction at the ORIGINAL denominator;
   expected ≤ C(n,2)/p ordinary (pairwise coincidence ≤ 1/p), ≤ 4·C(n,2)/p narrow; the claim's n²c/p is looser.
   Empty arity-zero ordinary test: value 0, centre 1, dev = −1 at every depth (deficit 1).
2. **Depth 0 → i.** Each depth step reads two letters; value drops by at most 2·arity·M/p, the centre by at most
   arity·2/b ≤ 2·arity/p. So |dev_i| ≤ deficit + arity·M/p + i·2·arity(M + 1)/p (needs 2i ≤ b for λ ≥ 0).
3. **Uniform.** arity ≤ n, deficit ≤ n²M/p (words with M ≥ 4; extras by `Compatible`), n + 1 ≤ d, 2n(M + 1) ≤ K:
   n²M + nM = nM(n + 1) ≤ d·n(M + 1) ≤ dK/2, and d·2n(M + 1) ≤ dK; total ≤ (3/2)dK/p ≤ 2dK/p for i ≤ d.
4. **Weight.** Before letter k (k < 2d) of a path at most k letters of the bin are used; live factor
   p/(m_c − k) ≤ p/(p − 1 − k) ≤ p/(p − 2d) ≤ 1 + 4d/p when 4d ≤ p (1/(1 − x) ≤ 1 + 2x, x ≤ 1/2; zero bin included
   since k ≤ 2d − 1). Product over ≤ 2d letters ≤ (1 + 4d/p)^(2d) ≤ exp(8d²/p) ≤ e if 8d² ≤ p. Cap never binds
   (2d ≤ p/2). Killed: 0. No 3^(2d).
5. **Scale.** X = log p, d ≤ 2e^(2X/5): 8d² ≤ 32e^(4X/5) ≤ e^X iff X ≥ 5 log 32 ≈ 17.33. t_i ≤ e^(X/4)e^(Ks/b) ≤
   e^(X/4 + X/100) for s ≤ b, K ≤ X/100. Then t_i·2dK/p ≤ 4K·e^(0.26X + 0.4X − X) ≤ 1 iff 4K ≤ e^(0.34X) (true).
   So each exp(±t·dev) ≤ e, path weight ≤ e, **A_i ≤ e²·N_*** for 1 ≤ i ≤ d, and e² ≤ p from X ≥ 2.
6. **Expected end statements.** With vacant extras (deficit 0), M = 4, K = coeff n 4, d = d₀ = ⌈e^(2X/5)⌉ (≤ 2e^(2X/5),
   ≥ n + 1 at these sizes), feed U = e²N_* ≤ pN_* into the remaining-mass statements of pull request 266 to get
   ν_s1 ≥ ν_(d₀)1 − 1/(4p). This needs K ≥ max(1, C) (here K = C = coeff n 4 ≥ 1), K ≤ X/100
   (100·coeff ≤ X), 10000HL ≤ X (implied: coeff n 4 ≥ 640n³), the scale condition ((n+1)·10n)² ≤ p (implied), 8s ≤ b,
   d₀ ≤ s, inverses. ν_l1 = average of the weight alone: independent of the tests, so the choice of extras is free.
   The conclusion allows ν_(d₀)1 = 0 (no lower bound on the starting mass; C4.36 §2 claims 1 + O(d²/p), not here).

## What would refute it; small exact cases

- A path, i ≤ d, a test of the family with |dev_i| above the bound of 2 (or 3); a word class whose repeat fraction
  exceeds n²/p (ordinary) or 4n²/p (narrow); a legal path whose weight exceeds (1 + 4d/p)^(2i) when 4d ≤ p.
- A_i > e²N_* at a case meeting 8d² ≤ p and t·2dK/p ≤ 1 (the log p ≥ 160 condition itself is out of reach: p ≥ e^160).
  So the end statements and `initial` with its real-size hypotheses can only be read; the lemmas can be evaluated at
  small (p, R, n, d) with all bins at several deadlines, both word ranges, a weighted extra, vacant slots, the empty
  ordinary extra.
- Mutants that must fail: deficit dropped for words; denominator after repeat deletion (deficit 0 then, the depth-0
  bound would claim |dev_0| ≤ nM/p while dev_0 = −(repeat fraction)); zero letter not charged; factor 1 + 2d/p;
  `Compatible` dropped (empty ordinary extra: dev = −1).

## Where I expect a formal statement to fall short

- The word deficit at the original denominator: narrow classes need `Windows` (C4.63) and the constant 4.
- Depth zero vs pull request 264's A_0 = 0: the actual depth-0 deviation must be used, not the convention.
- The schedule bound |t_i| ≤ e^(0.26X) needs s ≤ b; the end statements must supply all of 266's hypotheses
  (Data, scale, max(1, C) ≤ K, room conditions) from only p, R, a₀, inverses, d₀ ≤ s, 8s ≤ pR and 100·coeff n 4 ≤ X.
- d₀ ≥ n + 1 and d₀ ≤ 2e^(2X/5) at the real sizes; d₀ ≤ s with 8s ≤ pR (satisfiable).
- Satisfiability: 100·coeff n 4 ≤ log p means log p ≳ 10^777 (n = 800): the statement is vacuous at every
  reachable size; the content is formal.
- `obstruction`: an arbitrary `Ready` extra may have dev = −1 everywhere, so A_i ≥ ν_i1·e^(t_i): the recorded
  C4.63/C4.65 statements stand (they bound in terms of D_j), but any sentence reading "Ready extras keep the potential
  small" would need `Compatible`. The record's extras (C4.44: length ≤ 3, weighted centre) have deficit 0.
