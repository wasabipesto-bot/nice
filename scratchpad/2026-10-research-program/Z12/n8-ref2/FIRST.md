# N8-REFEREE-2, step 1: own derivation plan (written after §0, §1 and the statement of Theorem N8 only)

Written 2027-01-01, before reading §2 onward of the report.

## The quantities

- ν: an inventory on Fin b, D ν = Π ν_i! ≤ 4, so every ν_i ≤ 2 and at most two equal 2; size ν = b.
- lowWord b d n: the 2d low digits of (n², n³), paired. weight ν w = Π_i (ν_i)_(h_i): the number of injections of
  the letters of w into the tokens of ν. mass s b m = (s)_m / b^m is the model value (uniform independent digits).
- ρ_d(μ) = normalized μ d = b^(−d) Σ_{n<b^d} weight μ(lowWord n) / mass(size μ, b, 2d).
- mixed ν g d = independent ν g d / mass(size ν, b, 2g+2d) = Σ_n w_n ρ_d(μ_n) (expose_high), with
  w_n = weight ν(heads_n)/mass(size ν, b, 2g) ≥ 0, μ_n = ν − heads_n, Σ w_n = high ν g. So the target
  |Φ(g) − Φ(1152)| is a nonnegative combination of per-μ drifts ρ_g(μ) − ρ_1152(μ).
- HighLaw g T t (Lean text): for every μ ≤ inventory with b ≤ size μ + 2T, |high μ g − a| ≤ a/20, a = |A_b|.
  So it controls high only for inventories that lost at most 2T = 2304 tokens. Through expose_low this bounds
  Φ(j) ≤ (21/20)·a·ρ_j(ν) only for j ≤ 1152: beyond depth 1152 the high law gives nothing, so Φ(j) for j > 1152
  must be controlled by the transfer itself (a bootstrap), not by a hypothesis.
- Start estimate: |ρ_T(ν) − 1| ≤ 1/100 for the full inventory ν (inventory_start, at T = 1152 in the Lean proof).
  N8 uses it at every T in [974, 1152]. To check: the Lean lemma's depth condition (in the compiled version a
  condition like 1000·(2T+10)² ≤ 2^(s/3)) holds at each such T, and the lemma at b = 2ℓ (q = ℓ component) has no
  hypothesis that fails for b even (the original needs b = p^k, p ≠ 3 in some versions).

## One step of depth

Write n = x + b^d y, y uniform in Z/b. Digit d of n² is c₂(x) + 2xy mod b, of n³ it is c₃(x) + 3x²y mod b,
with carries c₂ = ⌊x²/b^d⌋ mod b, c₃ = ⌊x³/b^d⌋ mod b. The step ratio ρ_{d+1}/ρ_d is an average over x of
Σ_y r_x(u(y))·r'_x(v(y)) / (model), where r, r' count remaining tokens of each label after the low word of x.

- **Where 2 hurts.** At b = 2ℓ, 2xy is always even: the new digit of n² has the parity of the carry c₂(x) for
  every y. So for a single x the new square digit is confined to one parity class; the step is not close to the
  model per x, only after averaging over x of the parity of ⌊x²/b^d⌋. Also 3x²y: if x even, the cube digit's
  parity is also fixed. So the 2-part must be handled by the distribution of the carry parities, i.e. of top bits
  of x²/b^d, x³/b^d, jointly with the low-word weight. This is an equidistribution of top digits conditioned on
  the low word: I expect the projection to classes mod 2^m·ℓ^k and Proposition TV to do exactly this.
- **Where ℓ helps.** Mod ℓ the new pair lies on the line v − c₃ = (3x/2)(u − c₂) (x a unit mod ℓ, ℓ ≠ 3);
  as x varies the slope varies over the units, so after averaging over x the pair is equidistributed mod ℓ, and the
  deviation is suppressed by a factor like 1/ℓ or a survival factor per retained digit.
- **Expected per-step bound.** |ρ_{i+1}(μ) − ρ_i(μ)| ≤ c(i)·ρ_{i−n(i)}(μ) where n(i) retained top digits are
  used for the equidistribution and the error is measured against a lower depth, because the a-priori size of
  ρ at depth i is not known. c(i) must decay in i: g can be as large as b/8, so a constant 2^(−43) per step
  sums to ~b·2^(−43), useless. With n(i) ≈ i/6.4 and a saving geometric in n, c(i) ~ θ^(i/6.4) decays
  geometrically, and Σ_{i≥1153} c(i) ≈ c(1153)/(1 − θ^(1/6.4)); with c(1153) ≈ 2^(−43) ≈ 1.1·10^(−13) this
  can be ≤ 10^(−10) if the ratio θ^(1/6.4) is not too close to 1 (needs 1/(1 − θ^(1/6.4)) ≲ 900).
- **The cap.** n(i) is capped at about ½·log₂ b, so c(i) stops decaying at i ≈ 3.2·log₂ b, at a level like
  b^(−κ). The remaining ≤ b/8 steps then cost b/8·b^(−κ)·(bound on ρ): one needs κ > 1 with room. This is the
  first place I will check with the arithmetic.

## Where I expect the argument to be delicate

1. The bootstrap: the right side involves Φ at depth i − n(i) ≥ 974 (hence the start at 974..1152); above
   1152 one needs Φ(j) ≤ Φ(1152) + accumulated error, by induction in j. Check the induction is not circular
   and that the bound at depth i − n(i) is available when step i is bounded.
2. The weighting: w_n ≥ 0 lets per-μ bounds be summed; but the per-step bound at μ_n refers to ρ_{i−n}(μ_n), and
   Σ_n w_n ρ_j(μ_n) = Φ(j) only with the same μ_n for all j (true: μ_n does not depend on j). Check the
   normalisations (size μ_n = b − 2g, masses) match.
3. The size: 8g ≤ b keeps size μ_n − 2i ≥ b/2 for i ≤ g, so the model falling factorials are of order 1 and
   the relative change per step is controlled; a guard with 8g > b would break this at large i.
4. D ≤ 4 (multiplicity ≤ 2): the token count functions r have values in {0,1,2}; with higher multiplicity
   the constants in the permutation bound grow.
5. ℓ = 2 or b a power of 2: no large prime, no survival saving; the parity forcing then applies to every
   prime factor and the step ratio cannot converge. The proof must use ℓ odd, ℓ ≠ 3 (for 3x² a unit) somewhere.
6. The sum of the per-step constants over the whole range 1153..g, including the tail after the cap.

## What I will compute (at small b = 2ℓ, small depth)

- Exact ρ_d(ν) for small ν at b = 10, 14, 22, 26 and d = 1..4: the low ratios and the step ratios.
- The parity forcing: the digit d ≥ 1 of n² has the parity of the carry, for every y (exact check).
- The equidistribution mod ℓ of the new pair after averaging over x.
- Mutants: b = 2^k, b = 6 (ℓ = 3), multiplicity 3 tokens, unweighted form.
