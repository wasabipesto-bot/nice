
## 2026-12-11 23:20 UTC — blueprint 10 (noted while designing `BLUEPRINT-10.md`; none pursued)

**Strengthenings the redesign makes visible**

1. *The whole law, not one value.* `inversion10` holds for every s ≤ b: #{n ∈ A_b : S(n) = s} = q(s) ± M·b⁻², with
   q(s) = Σ_{n∈A_b} P(Bin(b − 6000, ½) = s − S_edge(n)). So the Lean proof gives `conj10` with `b / 2` replaced by any
   target within O(√b) of b/2 (same c up to a constant), and a matching upper bound C/√b (C(2m, x) ≤ C(2m, m) ≤ 4ᵐ),
   i.e. a two-sided local limit statement for S on A_b. Only `qmod_lower` and `final_arith` would change.
2. *All even bases.* T₁₀ uses b = 2ᵏ only in `stabIndex_two_pow`, `G10_eq` and the threshold. For every even
   b ≢ 1 (mod 5), b ≥ B, the same proof works with the core's `stabIndex_log` (Λ = K₁(⌊log₂ b⌋ + 1)) and an edge
   size D growing like log b; about 150 more lines in `Params`. (For odd b the two halves are unequal and the model
   has biased bits; not looked at.)
3. *Other digit statistics.* D4 (the local factor of [digit < b/2] is the uniform factor of base b/2 times a factor
   of modulus ≤ 1) has an analogue for [digit < b/q] with q | b, and for any fixed bit of the digit when b = 2ᵏ; the
   same package would then give exact-balance statements for those statistics.
4. *Threshold.* B = 2^80000 comes from G¹⁶⁰⁰ ≤ b, 1600 = 4·(2e + f) with (e, f) = (84, 232). Ratio-2 levels with cube
   roots (as written) would give 3·(2e + f) = 1200; smaller (e, f) need a sharper inverse theorem. Not worth Lean
   lines for `conj10`.

**Lemmas of general use that Mathlib (v4.36.0) does not have**

5. C(2m, m) ≥ 4ᵐ/(2√m), i.e. `16 ^ m ≤ (2m).choose m ^ 2 * (4 * m)` (`central_sq`; proved in the scratch package).
   Mathlib has only `4 ^ n ≤ (2n + 1) * centralBinom n`, `4 ^ n ≤ 2n * centralBinom n`, `4 ^ n < n * centralBinom n`,
   which lose a factor √n. (The brief's hope that such a bound would do for a crude c is not met: `conj10` asks for
   c/√b.) Also C(2m, m + y)·m ≥ C(2m, m)·(m − y²).
6. Abel's inequality for finite sums, |Σ y_u x_u| ≤ max|partial sums of x|·(1 + total variation of y) (Mathlib has
   the identity `Finset.sum_range_by_parts` only).
7. A Q-periodic function ℕ → ℂ of modulus ≤ 1 is a combination of the Q characters e(lm/Q) with coefficients of
   modulus ≤ 1 (`periodic_fourier`), in the `Finset.range` form.
8. `Nat.digits`: `countP p (digits b N) = ∑ i < length, [p (N / b^i % b)]` (`countP_digits`), the companion of the
   digit-sum lemma.
9. The abstract shell summation `shells_abs` (any index type); the core's `shells` could be re-proved from it.

**The inverse theorem**

10. `invTwo` (both top coefficients of a cubic Weyl sum, from `WeylTop.invTop 3` and `invTop 2` by a finite Fourier
    expansion of the periodic factor and Abel summation) generalises: the same step, iterated from degree d down to
    1, gives **one Q for all coefficients γ_d, …, γ_1** of a polynomial of any degree (the shift l/Q_d of the linear
    coefficient is killed by the common multiple). That is the full quantitative Weyl inverse theorem in the
    monomial basis with explicit exponents, as a corollary of Theorem A of perhaps 300 lines of Lean; it belongs
    in `WeylTop`.

**Remarks on the written proof (`DAN12/C10/PROOF.md`)**

11. The second conclusion of Proposition 4.4 (the linear coefficient, ‖qγ₁‖) is never used: Steps 1 and 4 of
    Proposition 4.5 use only the top coefficient of the quadratic sum. Half of the proof of 4.4 can be deleted.
12. Lemma 1.2 and the pigeonhole over residue classes in Lemma 6.1 can be replaced by the expansion of the
    congruence into characters modulo b − 1 (BLUEPRINT-10 D2); Lemma 1.1 has a description without real roots
    (I_b = {n : b^u ≤ n⁶ < b^v}, D1); Lemmas 3.1–3.3 follow from the uniform local factor of base b/2 (D4).
13. No gap was found in the written argument while re-deriving the steps the design uses; the steps taken over from
    the audited Lean packages (`invTop`, the core's arc and smoothness lemmas) were not re-read in the written form.

## 2026-12-11 23:50 UTC — blueprint 6 (noted while designing `BLUEPRINT-6.md`; none pursued)

**Strengthenings the redesign makes visible**

1. *A much smaller threshold for conjecture 6: B = 2^100 instead of ≈ 2^16000.* The written B comes from the
   explicit divisor bound (C_ε with π(2^16000) in the exponent) and from λ ≈ 0.55·b/ln b. With the inverse
   theorem `WeylTop.invTop` (losses polynomial in δ = b^−14) in place of Weyl differencing, and a free prefix of
   λ = 800(⌊log₂ b⌋ + 1) digits in place of the count against the greedy tree, every condition is of the form
   poly(log b) ≤ b; the binding ones are b ≥ 2^80 (for 2^80·δ^−26 ≤ b^365) and nothing else of note
   (BLUEPRINT-6 §2.1, D2, D4). With a larger κ the threshold could go lower still; a threshold in the hundreds
   would need sharper exponents in the inverse theorem.
2. *A better θ.* The discarded positions drop from ≈ 0.0015·b + O(b/log b) to O(log b), so the method's constant
   is 2σ + (1 − 2σ)P₄(1 − 2σ) at σ = 0.1, i.e. **0.638613 − O(log b / b)** instead of 0.6378 (order-4 Bonferroni);
   order 6 would give ≈ 0.6405, and the uniform-digit model 0.2 + 0.8(1 − e^−0.8) = 0.6405 is the limit of all
   orders at s = b/10. `numerics` proves 0.637 with interval arithmetic; T6 is stated with 0.633.
3. *The condition b mod 4 ≠ 3 of `Admissible` is not used* (already in the written proof), and the proof never uses
   that n ranges over all of I_b: one leading digit c₀ ∈ {1, ⌊√b⌋ ∓ 1, b − 1} suffices.
4. *Joint equidistribution of any bounded number j of digits of n² and n³* (not only j ≤ 4) at positions
   ≥ s + λ and ≤ top − κ(j), for n = n₀ + x·b^s with x < b^T, for all but a proportion b^−14 of the low parts mod
   b^λ: the same proof with δ = b^−(2j+6) (`joint_count` is stated for #J ≤ 4 only because Bonferroni of order 4
   needs no more). No windows are needed for close positions.
5. *The written proof can be rewritten along BLUEPRINT-6 §4* (shorter; no divisor bound, no Fejér kernel, no window
   ladder, no list 𝓛; B = 2^100): a decision about `DAN12/C6/PROOF.md` and about what is sent to the conjectures'
   author, not about the Lean package.

**Lemmas of general use absent from Mathlib (v4.36.0)**

6. `card_lin_cong_le`: #{a < M : M ∣ u + a·v} ≤ gcd(v, M) and ≤ gcd(u, M) (the count of solutions of a linear
   congruence, in the `Finset.range` form). `gcd_pow_le_of_not_dvd`: b ∤ N ⇒ gcd(N, b^k) ≤ (b/2)^k. No lemma
   "d ∣ b, d ≠ b ⇒ d ≤ b / 2" was found.
7. Finite Fourier inversion on ℤ/n with a *centred* system of residues (`sum_ee_cen`, `digit_expand`), and the
   three facts about the coefficients of a base-b digit indicator on ℤ/b^(t+1): modulus ≤ 1/(2|h|), ℓ¹ norm
   ≤ 2 + (t+1)·ln b, and **vanishing at every non-zero multiple of b**. These belong next to the core's
   `digitProd_inversion` (`DigitSumCore/Fourier.lean`) and may serve `conj10` (its test function is another
   function of one digit).
8. `es_chain` (BLUEPRINT-6 D2): for a cubic phase with *rational* coefficients, |S| ≥ δX forces one Q ≤ 2^68·δ^−22
   clearing all three denominators (given size conditions on the denominators). It is the rational special
   case of the "one Q for all coefficients" theorem of item 10 above (blueprint 10's `invTwo`), with a
   three-line step from each coefficient to the next because a rational is an integer or far from ℤ. If the
   general theorem enters `WeylTop`, `es_chain` could be derived from it; the direct proof is shorter than the
   derivation and `conj6` should not wait for it.
9. `sum_choose_count` (Σ_x C(c(x), j) = Σ over j-subsets of the number of x where all of the subset agree) and
   order-4 Bonferroni in the `Finset` form (`bonferroni_count`).
10. Tooling: literal `(2:ℝ) ^ 80` in statements makes a linter, `positivity` and the unifier hit the recursion
    limit; `set_option maxRecDepth 20000 in` cures it (BLUEPRINT-6 Appendix A).

**Places where the written proof (`DAN12/C6/PROOF.md`) needed an argument it does not give, or is heavier than needed**

11. None found missing: every step the design keeps (Lemmas 2.1, 2.2, 4.1, 5.2, §7.3) was re-derived and
    checked numerically. Two remarks. (a) Lemma 2.4's count and the hypothesis (B6) are needed only because the
    low part is chosen inside the greedy tree; with a free prefix the tree needs one element. (b) Lemma 4.2 and
    the ladder D₀ < … < D₄ exist only to bound gcd(N_e, b^∞) for the truncated frequencies of the Fejér
    smoothing; with exact coefficients, "b ∤ numerator" is automatic and suffices. NOTES item 1 of the written
    proof ("No free prefix … Not needed") is right for the written route and is the reason for its large λ.
12. Proposition 6.2's three cases on den(α₃), den(α₂) are the contrapositive of a chain; stated as a chain
    (`es_chain`), the bound den(α₂) ≤ X^(2−4δ) of Case 2 (the place the written NOTES call the second weakest
    step) becomes the remark that γ₂ = b^(2s)E₂ + 3n₀γ₃/b^s has denominator dividing b^max(μ₂−2s, s) once Q₃
    clears γ₃.

- T2 (conj10), 2026-12-11: D1 needed nothing beyond monotonicity; a general Mathlib-style lemma `b ^ max x y ≤ z ↔ b ^ x ≤ z ∧ b ^ y ≤ z` (and the `min`/`<` dual) for `1 ≤ b` seems absent (proved as `Conj10.bpow_max_le_iff`, `lt_bpow_min_iff`). No simplification of the written proof found beyond what D1 already does.

- T3 (2026-12-11): D4 made `Local` almost free: every bound on the low-half local factor came from the core's `phi` lemmas in base b/2, with no new estimate; the 20 statements took one build each. A core lemma `ee_count` (e(θ·#{i ∈ s : P(digit_i N)}) = ∏_{i∈s} f(digit_i N)) for any digit predicate would serve every "count digits in a set" character (conj 6 too).

- T6 (2026-12-12): in `conj10`, the only step that binds at k₀ = 80000 is `G10_pow_le` (the crude threshold lemma at
  g = 1600: 2·1600·(2·11 + 3) = 80000). Everything else in `Params` has slack: `eadd10` closes with p₀, s₀ ≤ 1500, and
  G^6000 ≤ (G^1600)^4 is enough. Per [bc §6], (2k+10)^1600 ≤ 2ᵏ already holds at k = 60000. A sharper threshold
  lemma, for G^1600 directly instead of (k+5)^3200, would give B = 2^60000 with no other change. Not pursued.

- (runner S2, conj6, 2026-12-12) `sum_wt_le` proves Σ wt ≤ 1/b + 1 + (t+1)·ln b, and only rounds it to b² at the
  end; the ℓ¹ bound b² per position (so b^8 for four positions) could be 2 + (t+1)·ln b ≤ 2 + b·ln b at no cost
  if a later step wants a sharper constant. `dcoef_eq` (dcoef factored through the shift by c·b^t) is the
  reusable form; `ee_fsum` (e of a Finset sum over any type) is a general lemma the core keeps private.

- Runner S4 (conj6), 2026-12-12: the greedy step holds for every b ≥ 2 with arbitrary carries c₂, c₃ (Lean
  `Conj6.greedy_core`: no `a < b^k`, no bound on the set U's elements); `16 ≤ b` in `greedy_step`/`exists_completion`
  and `a < b^k` in `digit_step` are never used (the check's S2 confirmed in Lean). General lemma absent from Mathlib:
  `Conj6.card_lin_cong_le` (#{a < M : M ∣ u + a v} ≤ gcd(v, M), and ≤ gcd(u, M)).

- runner S3 (conj6), 2026-12-12: `es_res` (D4.4) uses neither `hl : 1 ≤ lam` nor `hfq : fq ∈ Freq b pos`; both could be dropped from its statement (and from the calls in `Equi`) at no cost. The size margin is ample: only 2^80 < b² is used for M₃, M₂ and 2^80 ≤ b for M₁, Q.

- runner S5 (conj6), 2026-12-12: `card_res_le` never needs `hfq` beyond `numE_not_dvd`, and `sum_resW_le`/`exists_prefix` use the resonance count for all a < b^λ, so the restriction a′ ≡ −1 (mod b) costs exactly the factor b the design budgets; the inequality actually used is 6·b^758 ≤ 2^λ (the check's S1), with b^800 < 2^λ leaving 42 powers of b spare, so λ = 760(ℓ+1) would do. `joint_count` uses `es_res` only through ¬Res ⇒ small sum, and `hJ4` only for (b²)^#J ≤ b⁸.

- runner S6 (conj6), 2026-12-12: `powersetCard_filter_card` (C(#(G.filter q), j) = #{J ∈ powersetCard j G : q on J}) is absent from Mathlib (no `powersetCard_filter`), a small general lemma worth upstreaming; `params_ok` needs only b ≥ ≈10⁴·(3λ+κ+9), so `big_b`'s 8·10⁸ factor has five orders of room.

## 2026-12-12 03:18 UTC — blueprint L (noted while designing `PUSH24/L/BLUEPRINT-L.md`; none pursued)

**Strengthenings the redesign makes visible**

1. *A lower threshold for conjecture 10 itself.* Two changes that have nothing to do with blocks lower the L¹
   condition from G^1600 ≤ b (`conj10`) and G^2328 ≤ b (written) to G^447 ≤ b: (a) any κ < 1 will do in the sum over
   levels (levels T_j = (b^c 2^j)^{r+1} and G^{E₁(r+1)} ≤ b^r give κ = r/(r+1); the written κ ≤ 1/3 was a choice);
   (b) only h₂ needs the two-coefficient theorem: the arc of h₃ comes from the top coefficient alone
   (`WeylTop.invTop 3`, exponents (10, 26)), so the level mass has exponent 400 + 46 instead of 800. Both are
   proved in Lean in the scratch package (`transfer_top3`, `G_pow_arcs`). Consequence: Theorem J at m = 2 is
   conjecture 10 for every even b ≥ 2^18774 with b mod 5 ≠ 1 and c = 1/4 (least power of two: 2^6065), against
   B = 2^80000, c = 1/8. The same two remarks apply to the written proofs C10, C10J, C10S (their k₀ = 36369
   would drop to about 6·10³ with these constants) and to `conj6`'s use of the inverse theorem, if any level sum
   there has the same shape.
2. *A further factor 2 in the range of j for Theorem J* (BLUEPRINT-L §8, O2): the envelope of the block function
   ignores the factor ψ_v(t) = (1/m)Σ_c v(c)e(−cBt); with Parseval and a large-sieve inequality over the m block
   phases, Σ_a g_v(a) ≍ √m·log b instead of m·log b, i.e. j ≲ 2k/447. Needs an analytic inequality in Lean.
3. *The abstract comparison (`Loc`, `Arcs`, `HypL`, `chi_compareL`)* serves any function f of one digit with
   |f| ≤ 1 for which an envelope and a bound ρ away from the integers are known: the low-half indicator (`conj10`
   is an instance), block functions (L2), e(θ·digit) on a window (L3). Functions of the digit modulo m are *not*
   instances: their local factor is large near every j/m, so the model needs more major arcs (as the digit sum
   of n³ alone, C10S §10).
4. *b = 2ᵏ:* with `Conj10.stabIndex_two_pow` the edge of Theorem J is D = 4K₁ instead of K₁(L+1) and the relative
   error is O(m³/b) instead of O(m³(log b)²/b).
5. *The local limit theorem for the vector of block counts* (C10J (ii)): `inversionJ`'s proof gives
   |#{N = s} − q(s)| ≤ M·b^{−(m+2)} for every target s; only the comparison of q(s) with the multinomial off the
   centre is missing.

**Lemmas of general use that Mathlib (v4.36.0) does not have** (all proved in `scratch-l`)

6. `central_mult_sq`: (m!)²(B!)^{2m}m^{2mB} ≤ ((mB)!)²B^{m−1}m^{2m}, i.e. the central multinomial probability
   P(B) = (mB)!/(B!^m m^{mB}) satisfies P(B)²B^{m−1} ≥ P(1)² (P(B)²B^{m−1} is nondecreasing: pair the factors r and
   m − r). For m = 2 it is blueprint 10's `central_sq`. No Stirling.
7. `mult_ratio`, `mult_shift`: the ratio of a multinomial point probability E steps from the centre to the
   central one, as a quotient of falling factorials, with the bounds 1 − mE²/b and (1 − E²/b)⁻¹.
8. `one_sub_pow_le`: (1 − y)ⁿ(1 + ny) ≤ 1 for 0 ≤ y ≤ 1 (the upper companion of Bernoulli's inequality).
9. `code_lt`, `code_inj`: uniqueness of base-n digits in the form Σ_{c<m} x_c n^c with `Finset.range`
   (Mathlib has it for `Nat.ofDigits` on lists). With it, a finite Fourier inversion on (ℤ/n)^m reduces to one
   on ℤ/n^m (`coeff_extract` at modulus n^m and the frequencies k·n^c/n^m).
10. `bpow_ps_le`: the first half of the core's `G_pow_le` (b^{p+s−…} ≤ T^{2e+f}) as a lemma of its own; the core
    could export it.

**Remarks on the written proof (`DAN12/C10J/PROOF.md`)**

11. Lemma 3.2′ (ρ_j by monotonicity of y·cot y and Taylor bounds) follows from two elementary bounds on the
    Dirichlet kernel that the core already has (`norm_phi_le_near`, `norm_phi_le_inv`), with 1/(7m²) for 1/(6m²).
12. Lemmas 8.1′–8.3′ (logarithms, Robbins) are not needed for the centre: items 6 and 7.
13. §9: "(B2_j) is the only binding condition" is true for the parameters chosen there; with κ close to 1 and the
    top-coefficient arc for h₃ the binding condition becomes G^{446+ε} ≤ b (item 1). No gap was found in the
    written argument.

## Blueprint E (2026-12-12, designer of `PUSH24/E/BLUEPRINT-E.md`; not pursued)

**Strengthenings the redesign makes visible**

1. **PROOF's E_gcd, Lemma C(ii) and Lemma R are not needed.** If the middle starts at s + 2λ and the low part is
   divisible by p^λ for no prime p | b, then b^(2λ−1) | Z·n₀ implies b^λ | Z (blueprint E-D1; proved in Lean,
   sharp at 2λ − 2), so the factor n₀ of Res⁺ cancels and the resonance is the two-shape one of `conj6`. λ drops
   to a quarter (no 2^(3λ/4) lost to divisors of b^∞): λ = (161j + 53ρ + σ + 3)(ℓ+1), and the range of j grows
   from b/(10,240·log₂ b) to b/(2,443·log₂ b) at b = 2^100 (check script §10). The exceptional set becomes
   {a : p^λ | a for a prime p | b} ∪ {a : resonant weight > b^−(j+ρ)}: its first part is fully explicit.
2. **E1 holds on every arithmetic progression n₀ + x·b^s, x < b^T** (any n₀ with n₀ mod b^λ outside the
   exceptional set, any s, T with T ≥ s + λ + κ, positions t < b): the proof never uses I_b, the leading digit
   or the shape of n₀. So "middle digits of n², n³ are jointly uniform" is available for any family of roots
   that is a union of such progressions (other length classes, the sieve A_b with a suitable modulus, E3).
3. **θ = 0.6405 is the method's limit, not 0.640:** 0.2 + 0.8(1 − e^−0.8) = 0.640537. Allowing T < s + λ + κ
   (a longer controlled low block) is possible if the positions avoid the window of levels
   s + T − κ ≤ μ < 2s + λ where neither case of Lemma P applies, but it does not help: per unit of s it gains 2
   controlled values and loses 6 middle positions; the derivative of the bound in s is −1.26 at s = L/2.
4. **The law of large numbers over all of I_b with the clean constant 3/t²** (no exceptional proportion beside
   it): the fibre variance is ≤ b + 58, so the uncovered roots (≤ 3/b) are absorbed for t² ≤ b/2, and for
   t² > b/2 the statement is empty. The edge term 4000(ℓ+1)² could be 2000(ℓ+1)² (use the signs of
   D − D_mid ≥ 0 and μ − b/e ≤ b − g instead of the triangle inequality).
5. **Every binomial moment of the number of missing values** follows from one lemma for a set U of values
   (`count_avoid`: |#{x : no middle digit in U} − X(1 − q/b)^g| ≤ X(2b^−ρ(1 + q/b)^g + 3C(g, K)(q/b)^K), K ≤ j),
   with j ≥ K instead of PROOF's j ≥ 2K − 1. With a closed form of the error for q ≤ q₀ (needs
   q^K/K! ≤ b^−ρ, i.e. K ≥ e²q + ρ ln b) this is PROOF's Corollary 6.2 for A = {0}, and with the classical
   occupancy CLT for the model (Weiss 1958, Rényi 1962: not formalised) the CLT for the number of distinct
   digit values. The counts N_r (values occurring exactly r times) are **not** reached this way.
6. **Thresholds:** the parameter set of the law of large numbers is consistent from b = 2^22 (check script §6);
   what keeps 2^100 is `Conj6.lead_ok` and the 2^80 of `Conj6.es_chain`'s use in Lemma P.

**Lemmas of general use absent from Mathlib (proved in `scratch-e`)**

7. `prod_one_sub_bonf`: for 0 ≤ a_p ≤ 1, |Π_{p∈G}(1 − a_p) − Σ_{J⊆G, #J<K} (−1)^#J Π_{p∈J} a_p| ≤
   Σ_{#J=K} Π_{p∈J} a_p, with the sign statement (−1)^K(Π − T_K) ≥ 0 (Bonferroni for products; 60 lines by
   `Finset.sum_powerset_insert`). It gives the Bonferroni inequalities of every order for events (a_p ∈ {0, 1})
   and the truncation of (1 − r)^g at once; `Conj6.bonferroni4` is its case K = 5 on indicators.
8. `gcd_dvd_of_primepow_free` / `dvd_of_mul_primepow_free` (item 1); `card_div_le`
   (#{a < b^λ : ∃ p | b prime, p^λ | a} ≤ b·⌊b/2⌋^λ).
9. Mathlib has no `Nat.le_digits_len_le`-type monotonicity of the digit length under these names; the route is
   `Nat.length_digits` + `Nat.log_mono_right`.

**Places where the written proof (`PUSH24/E/PROOF.md`) needed something it does not give**

10. Nothing beyond CHECK's G1, G2. Two remarks: (a) Lemma P (i), (ii) are stated after "n₀ any integer" but
    cite D4.1/D4.2 from a setting with coprimality (G1): the Lean statements `phase_poly`, `numE_spec`,
    `EE_denom`, `res_of_g2`, `g1_int` have no such hypothesis, so G1 costs nothing in Lean. (b) Corollary 6.1's
    edge term 2(b − g) + 1 is not optimal for the same reason as item 4.

- (SW2, 2026-12-12, F5) The blueprint's F5-D2 phrase "the site just below a moved site is in the same group (one more
  lower copy)" is imprecise: the nearest site below can be another member of the same group (e.g. an upper copy at a
  smaller ν). The proof only needs "every site between k and its lower copy is in k's group" (`SwAux.between_lower`).
  Also: `coeff_add_pow_grade` (binomial theorem restricted to one grade of an additive weight) is a small general
  `MvPolynomial` lemma absent from Mathlib.
- (LF, 2026-12-14, F12B) `qLab_linear` does not need `1 ≤ q` (q = 0 is the constant block), and `nice_extreme` does
  not need `2 ≤ b`. The square and cube digit computations of blueprint §4.4 are one lemma (`lf_lab_div`:
  (m+1)(r+MN)/(mM) = N + [mM ≤ (m+1)r + MN], r < M, N < m, with M = m or m²); the cube progression is the exact
  identity qY(k₀+qi) = qY(k₀) + m²·i·D + m³·w·q·C(i,2) when q·X = m·w, so no summation over the class is needed.
- (LG, 2026-12-15, F12B) In the long case the cube end of the longer run lies in QS by `long_gcd` alone
  (gcd(x³, m)·D ≤ 4T⁷⁴·T⁴⁶²⁴ < T⁴⁶⁹⁹ ≤ m, the blueprint's "T⁴⁶⁹⁹"), so `long_end_gcd` (≤ 121) is not needed there;
  and both cube ends lie in QS, which gives the mean bound 20|Sf| ≥ b without a case split on u against v. The
  ledger is slightly tighter than §6.5 (r₃ ≤ 4T¹⁵⁵³, B ≤ 12T²⁰⁸³, |D| ≤ 144T⁴⁶²⁰, entries ≤ 144T⁴⁵⁴⁴).
  `gcd(x³, m) ≤ gcd(x², m)²` is stated in `Short` (`gcd_cube_le`) but needed in `Long`, which does not import
  `Short`: `Long` proves a private copy `lg_gcd_cube` (from `Nat.gcd_mul_right_dvd_mul_gcd`); moving it to `Decomp`
  would remove the duplicate.
