# F12C referee: first expectations (written 2026-12-15 03:52 UTC, before reading the proofs of §5–§6)

Honesty note: my first read of the blueprint ran to line 260, so I had already seen the §4 proof text (tightening)
when writing this; §5's proofs and all of §6 were unread. Statements read: the eight `.lean` files of the skeleton.

## Where I expect trouble, and what could make each statement false

1. **`freq_lf`, the claim d₁ < 16A².** It applies `F12B.bin_weyl` at A′ = 4A to the bin j₀ found by `freq_bin`,
   whose index is only bounded by |j₀| ≤ A₁³ (A₁ = 48ΛA ≫ 4A). If `bin_weyl` needs |j| ≤ A′³, or a size condition
   in A′ tied to the bin width, or the non-vanishing for |d| < A′² *including* the d's of other bins, the step fails
   as written. Also: the conclusion m < 64A³ needs b = m + 1 and a strict inequality; check the arithmetic.
2. **`freq_lf`, the numerator.** It needs ‖c‖·2|θ| ≤ 1 with θ = ν/b; this is a property of `binc` at |θ| ≤ M/2
   only. |θ| ≤ A₁³ + 1/2 and M = m³: fine if 2A₁³ + 1 ≤ m³, follows from hbig.
3. **`freq_lf`, the residue and drift.** `F12B.drift_bound` gives |S|·|e₀| ≤ r·m under hypotheses I have not seen
   (it may need |e₀| small relative to m/N, or r·ν = p·m with r the *exact* denominator, or e₀ defined from the
   lift with a specific sign convention). If it needs 2|e₀| ≤ m only, fine.
4. **`freq_lf`, `fq_align` at (G, A) := (32GA³, 1).** Its hypotheses are stated with G·A powers; whether the
   instance needs gcd(X, m) ≤ 32GA³ (fine), |p| ≤ 2·G′·A′⁵ = 64GA³ (fine), and a size condition 5·K·G′·A′³ < m,
   i.e. 160KGA³ < m, which matches the hypothesis. Risk: a hidden hypothesis tying p to r (e.g. |p| ≤ A·r).
5. **`BinP` arithmetic / `binary_obstruction_p`.** Additivity of lifts: for three fine lifts and one coarse lift
   the quantity Σ|p_i|·∏_{j≠i} r_j must be < m; with fine heights r ≤ 16G(32Θ)², |p| ≤ 16G(32Θ)³ the four-term
   product is exactly 4·16⁴·32⁹·G⁴Θ⁹ = 2⁶³G⁴Θ⁹, so `hadd` (≤) is *tight* in the exponent of 2; strictness must come
   from the coarse lift being strictly smaller or from r < 16GA² (strict) — the statements give only ≤. I expect
   either a ≤/< slip here or that the paper uses the coarse lift's slack.
6. **`hΘ` and the short-case instance**: 2⁷²·242²·7744⁴Λ⁶·(1024Λ²+3)¹⁰ ≤ Λ³⁶ at Λ = 2²⁴ is within a factor ~0.7
   (the designer's "tight row"). Monotone in Λ (Λ²⁶ against Λ³⁶), so if it holds at 2²⁴ it holds above.
7. **`lifts_exist_p`, the lower bound** 1 ≤ 2²⁴GW²|z h₀| requires z h₀ to be the *coarse* lift (16·1024² = 2²⁴);
   if z is defined from fine lifts on S, one needs uniqueness of lifts (fine = coarse), which itself costs an
   additivity-type inequality.
8. **`smooth_idem_p`**: standard (P − P² = −T(1 − 2f + T), |T| ≤ W + 1, Parseval on the tail). Risk only in
   normalisation of `fsum`/`chi` (b vs 1/b) — the statement's constants (W+2)²W look right.
9. **`scalar_obstruction`**: proved; check only that its use matches the parameters.
10. **Short/Long instances**: the relation height in `sh_rel_c` (7744⁴Λ⁶, with 2|τ| ≤) vs the K of `BinP`
    (|τ| ≤ K): consistent if K := 7744⁴Λ⁶. `lg_force_c` with A = 40960Λ³⁸ and `hforce` from the 64Λ² linear
    estimate: need b·64Λ²·b ≤ A·card·card with cards ≥ b/20 and ≥ w − 6 > m/(16Λ³⁶) − 6. 20·16·64 = 20480, so
    40960 leaves a factor 2 for the −6 and for b vs m: plausible but should be checked.
11. **`lg_ledger_c`, `lg_mix_c`**: pure inequalities with t ≥ 2²⁴: 35·t¹¹³⁴ from |V²(27U − 8V)| ≤ 35 t¹¹³⁴ (exact);
    `lg_ledger_c` needs (3qr)²V ≤ 9·t^(756+2502+378) = 9t³⁶³⁶: exact. The others to recompute.
12. **`lg_inQS_c`**: ¬ m | D·x with D ≤ 9Λ³⁶³⁶, gcd(x, m) ≤ 1024Λ⁷²: needs D·gcd < m: trivial at the scale.
13. **`Large` / `large_of_pow`**: proved in Lean; the only question is whether the capacity 670,000 covers every
    exponent used (largest claimed 440,287) and whether some use needs Λ^k ≤ m with a numeral factor, via
    `absorb`, pushing beyond 670,000.
14. **`core_c` split**: exhaustive by `lt_or_ge`; it is proved.
