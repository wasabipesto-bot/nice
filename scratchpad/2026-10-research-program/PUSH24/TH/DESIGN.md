# TH: the headline forms of Theorem T at the lower thresholds (design, written before proving)

**Status 05:43 UTC: everything below is proved as designed** (commit `78ea8f6`, axioms clean). Names as
built: stage 2's forms are `low_C_large`, `digit_sum_local_limit_low`, `digit_sum_local_limit_gaussian_low`
(`digit_sum_local_limit` is digitsum-exact's name); the k = 4 corollary is `dy_k4` +
`digit_sum_local_limit_pow2`, `digit_sum_local_limit_gaussian_pow2`; generic wrappers
`low_local_limit_gen`, `low_local_limit_gaussian_gen`. `range_large` takes `8 ≤ b`; the parameter lemmas
take `2 ≤ b`.

Runner TH, 2026-12-12 (start 05:15 UTC). Package `digitsum-low` (eventeo `~/research/leanc/digitsum-low`,
clone `tl-th`), closing audit gap G1 (`PUSH24/T/digitsum-low/AUDIT.md`). New module
**`DigitSumLow/Headline.lean`** (imports `DigitSumLow.Dyadic.Main`, `DigitSumExact.Headline`,
`DigitSumExact.LLT.Main`); no existing statement or definition changes.

## 0. What the parameters give (the facts the design rests on)

For each stage, with `p(A) := lowParams e f k b a' 1 A` (stages 1, 2) or `lowParamsD … A` (stage 3):
every field is affine in `A` with non-negative intercept (`m`, `K₁`, `K₂`, `Y`, `D` = `⌈λK₁⌉ + …`), so
for `A ≥ 1`

- **(P1)** `p(A).D ≤ A · p(1).D` (the ceiling: `λK₁(A) ≤ A·λK₁(1) ≤ A·⌈λK₁(1)⌉`, an integer);
- **(P2)** `p(A).W ≤ A² · p(1).W` (`W = 2D + 17(K₁+2)·Y·(L+1)`, two affine factors).

Write `D₁ := p(1).D`, `W₁ := p(1).W`: numbers that depend on `(d, k, b, a′)` only (and on `λ_b`).

**Case "w ≥ b".** At `w ≥ b`: `A = max(1, ⌈log_b w⌉)`; `A = 1` iff `w = b`; for `A ≥ 2`, `b^(A−1) < w ≤ b^A`.
With `(C+1)² ≤ 2 + 0.2178·ln w ≤ 2 + 0.2178·A·ln b` (from `C ≤ 0.33√ln w`) the two range hypotheses of
Theorem T hold for **every** `w ≥ b` and every admissible `C` as soon as

  **(R)  4·10⁶ · D₁² · (2 + 0.44·ln b) ≤ b   and   4·W₁ ≤ b.**

(Proof: `A = 1`: `10⁶(C+1)²D₁² ≤ 10⁶(2 + 0.2178 ln b)D₁² ≤ b = w` and `W ≤ W₁ ≤ b`. `A = j + 2`:
`10⁶(C+1)²D² ≤ 10⁶(2 + 0.2178(j+2)L)(j+2)²D₁² ≤ ((j+2)/2)³·4·10⁶(2+0.44L)D₁² ≤ ((j+2)/2)³·b ≤ 8^j·b ≤ b^(j+1) < w`
and `W ≤ (j+2)²W₁ ≤ 4^(j+1)·W₁ ≤ 4^j·b ≤ b^(j+1) < w`.) (R) is a sufficient condition, not the
exact one; it is stated as a hypothesis on `b` (with `k`, `a′` as parameters), like (K_k).

Where (R) holds (`range_large.py`, output `range_large_out.txt`; b = 2^n so λ_b = 1, a′ = 0): **(R) is implied
by (K_k) and the separate 2-power hypothesis at the least admissible power of 2 in every row d = 2, 3, 4,
k = 2, 3, 4, 8, 16 of all three stages, except** stage 2, d = 2, k = 16 (hK from 2^44, (R) from 2^47) and
stage 3, d = 2, k = 4, 8, 16 (hK from 2^40, 2^33, 2^30; (R) from **2^47**, 2^49, 2^51). In particular the
designer's example (squares, b = 2^64, stage 2, k = 4: D₁ = 316) has (R); the stage-3 headline base for
squares (2^40 at k = 4, D₁ = 1119) does **not**: there the least admissible w is ≈ 2·10¹² > b ≈ 1.1·10¹²
(audit §6), so "every w ≥ b" is false as a consequence of Theorem T at 2^40 ≤ b < 2^47 and is not claimed.
For non-prime-power bases λ_b > 1 increases D₁ (λ_b ≤ log₂ b), so (R) asks more; it stays a hypothesis.

**The ε-form** needs no condition beyond the stage's thresholds: for fixed b, P, C, by (P1), (P2) and
`A ≤ 1 + 2 ln w`, `D = O(D₁ ln w)` and `W = O(W₁ (ln w)²)`, so both range hypotheses and the error bound
`≤ ε` hold for all large w, hence for all large m.

## 1. The statements (Lean, in `namespace DigitSum`)

Shared notation: `count m s := ((range m).filter fun n => ((Nat.digits b (P.eval n).toNat).sum : ℤ) = s).card`,
`gauss b w s := exp(−(s − cen b w)²/(2 sig2 b w)) / √(2π sig2 b w)`.

### 1.1 Parameter bounds (P1), (P2)

```lean
theorem lowParams_D_le  (e f k b a' A : ℕ) (hA : 1 ≤ A) : (lowParams e f k b a' 1 A).D ≤ A * (lowParams e f k b a' 1 1).D
theorem lowParams_W_le  (e f k b a' A : ℕ) (hA : 1 ≤ A) : (lowParams e f k b a' 1 A).W ≤ A ^ 2 * (lowParams e f k b a' 1 1).W
theorem lowParamsD_D_le (…) -- the same for lowParamsD
theorem lowParamsD_W_le (…)
```

### 1.2 Range lemmas (real analysis, no digit sums)

```lean
/-- (R) ⇒ both range hypotheses, for every w ≥ b -/
theorem range_large {b w A D W D₁ W₁ : ℕ} (hb : 2 ≤ b) (hbw : b ≤ w) (hA : A = max 1 (Nat.clog b w))
    (hD : D ≤ A * D₁) (hW : W ≤ A ^ 2 * W₁)
    (hR1 : 4 * 10 ^ 6 * (D₁ : ℝ) ^ 2 * (2 + 0.44 * Real.log b) ≤ b) (hR2 : 4 * W₁ ≤ b)
    {C : ℝ} (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w)) :
    W ≤ w ∧ (C + 1) * D / Real.sqrt w ≤ 1 / 1000

/-- for fixed b, D₁, W₁, C and every e > 0, all large w satisfy the range hypotheses and the error ≤ e -/
theorem range_tendsto (b : ℕ) (hb : 2 ≤ b) (D₁ W₁ : ℕ) (C : ℝ) (hC : 0 ≤ C) (e : ℝ) (he : 0 < e) :
    ∃ W₀ : ℕ, ∀ w : ℕ, W₀ ≤ w → ∀ A D W : ℕ, A = max 1 (Nat.clog b w) → D ≤ A * D₁ → W ≤ A ^ 2 * W₁ →
      64 ≤ w ∧ W ≤ w ∧ C ≤ 0.33 * Real.sqrt (Real.log w) ∧ (C + 1) * D / Real.sqrt w ≤ 1 / 1000 ∧
      25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ≤ e
```

Route of `range_tendsto`: v := w^(1/30), so w = v³⁰, √w = v¹⁵, w^(−1/3) = v⁻¹⁰, ln w ≤ 30v; A ≤ 1 + 2 ln w ≤ 61v
(`Nat.pow_pred_clog_lt_self`, ln b ≥ ln 2 > 1/2); then W ≤ 3721v²W₁ ≤ v³⁰ and the two λ-bounds once
v¹⁰ ≥ K/min(e,1), K := 61000(C+1)D₁ + 3721W₁ + 1; W₀ := max(64, ⌈(K/min(e,1))³⌉, ⌈exp(C²/0.1089)⌉).

### 1.3 The Gaussian form of U_w(s) at the low thresholds

`theoremC_gaussian` (digitsum-exact) takes `B₀(d) ≤ b` but uses it only for `4096 ≤ b`; re-proved with
that hypothesis (body verbatim):

```lean
theorem low_gaussian (b : ℕ) (hb : 4096 ≤ b) (w : ℕ) (hw : 64 ≤ w) (C : ℝ) (hC0 : 0 ≤ C)
    (hC : C ≤ 0.33 * Real.sqrt (Real.log w)) (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w) :
    ∃ r' : ℝ, |r'| ≤ 0.21 * (w : ℝ) ^ (-0.3465999 : ℝ) ∧
      U b w s = Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w))
        / (Real.sqrt (sig2 b w) * Real.sqrt (2 * Real.pi)) * (1 + r')
```

`4096 ≤ b` follows in every stage from (K_k) with g ≥ 6 (`b_ge4096`: 4⁶ ≤ G⁶ ≤ G^g ≤ b by `G_le`); g = gE ≥ 10,
gL ≥ gD ≥ 6.

### 1.4 Generic headline (any stage, through its Theorem T as a hypothesis `hT`)

`hT` is Theorem T of a stage with `m₁ = 0`, `D = Df A`, `W = Wf A` (a stage instantiates it by one line).

```lean
theorem low_headline_core (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : 4096 ≤ b) (P : ℤ[X]) (hdeg : P.natDegree = d)
    (hlead : 0 < P.leadingCoeff) (C : ℝ) (hC : 0 ≤ C) (Df Wf : ℕ → ℕ) (D₁ W₁ : ℕ)
    (hDf : ∀ A, 1 ≤ A → Df A ≤ A * D₁) (hWf : ∀ A, 1 ≤ A → Wf A ≤ A ^ 2 * W₁)
    (hT : ∀ m, (d * height P) ^ 2 ≤ m → ∀ w, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ A, A = max 1 (Nat.clog b w) → Wf A ≤ w → ∀ C : ℝ, 0 ≤ C → C ≤ 0.33 * Real.sqrt (Real.log w) →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w → (C + 1) * Df A / Real.sqrt w ≤ 1 / 1000 →
      [the conclusion of low_C with m₁ = 0 and D = Df A]) :
    ∀ e : ℝ, 0 < e → e ≤ 1 → ∃ m₀ : ℕ, ∀ m, m₀ ≤ m → ∀ w, w = (digits of P(m)).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        (∃ δ, |δ| ≤ 3 * e ∧ (count m s : ℝ) = m * RP b P s * U b w s * (1 + δ)) ∧
        ∃ r, |r| ≤ e ∧ U b w s = gauss b w s * (1 + r)
```

(The route of `DigitSumExact.headline_core`, with `range_tendsto` for `theoremC_tendsto`; m₀ =
max((d·height P)², b^W₀ + 2, ⌈b/e⌉ + 1); `poly_size` gives w ≥ W₀.)

### 1.5 The final statements, per stage (k a parameter; (K_k) and the separate condition as in the stage's theorem)

For **stage s ∈ {1, 2, 3}** = (`low_C_written`, `gE`, `expE/F`, `2^(2a+c+4) ≤ b`, `lowParams`),
(`low_C`, `gL`, `lowE/F`, `2^(2a′+c′+4) ≤ b`, `lowParams`), (`low_C_dy`, `gD`, `lowE/F`, `5·2^(2a′+c′+4) ≤ b`,
`lowParamsD`), suffixes `_written`, `` (none), `_dy`:

(i) **`low_C_large…`**: exactly the hypotheses of the stage's Theorem T with `hW` and `hlam` replaced by
`hbw : b ≤ w` and (R) for `D₁ = p(1).D`, `W₁ = p(1).W` (`a′` as in the theorem); the same conclusion
(error `25(C+1)D/√w + 0.45·w^(−1/3)`, `D = p(A).D`). Proof: `range_large` + the stage's theorem.

(ii) **`digit_sum_local_limit_low…`**: for `d ≥ 2`, `k ≥ 2`, b with (K_k) and the separate condition,
`P` of degree d with leading coefficient > 0 and `P(n) ≥ 0` (n ∈ ℕ), `C ≥ 0`:
`∀ ε > 0, ∃ m₀, ∀ m ≥ m₀, ∀ w = #digits of P(m), ∀ s ∈ ℤ, |s − cen b w| ≤ C·b·√w →
|count m s − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s)` — the statement of `digit_sum_local_limit` verbatim,
with `B0 d ≤ b` replaced by the stage's two conditions.

(iii) **`digit_sum_local_limit_gaussian_low…`**: the same with the Gaussian main term
`m·R_P(s)·gauss b w s` (verbatim `digit_sum_local_limit_gaussian` otherwise).

Thresholds of (ii), (iii): exactly those of Theorem T of the stage: (ln b + 4)^(k·g) ≤ b^(k−1) with
g = gE d (10, 46, 218), gL d (8, 34, 134), gD d (6, 24, 92), plus the separate 2-power condition (audit G2:
implied numerically for d ≤ 8, not in Lean, so kept). At k = 4 the least ln b is 54.19 / 40.49 / 27.64 (d = 2),
362.04 / 251.25 / 163.96 (d = 3), 2243.21 / 1278.67 / 824.24 (d = 4) (audit §5).

### 1.6 Corollary at k = 4, stage 3, explicit powers of two

```lean
theorem hK_mono (k g b₀ b : ℕ) (hk : 2 ≤ k) (hb₀ : 1 ≤ b₀) (hb : b₀ ≤ b)
    (hc : ((k * g : ℕ) : ℝ) ≤ ((k - 1 : ℕ) : ℝ) * (Real.log b₀ + 4))
    (h₀ : (Real.log b₀ + 4) ^ (k * g) ≤ (b₀ : ℝ) ^ (k - 1)) :
    (Real.log b + 4) ^ (k * g) ≤ (b : ℝ) ^ (k - 1)
theorem digit_sum_local_limit_dy_pow2 (d : ℕ) (hd : d = 2 ∧ 2 ^ 40 ≤ b ∨ d = 3 ∧ 2 ^ 237 ≤ b ∨ d = 4 ∧ 2 ^ 1190 ≤ b) …
theorem digit_sum_local_limit_gaussian_dy_pow2 …
```

(ii), (iii) of stage 3 at k = 4. Base points: (ln 2⁴⁰ + 4)²⁴ ≤ 32²⁴ = 2¹²⁰; (ln 2²³⁷ + 4)⁹⁶ ≤ 169⁹⁶ ≤ 2⁷¹¹;
(ln 2¹¹⁹⁰ + 4)³⁶⁸ ≤ 829³⁶⁸ ≤ 2³⁵⁷⁰ (ln 2 < 0.6931471808, `Real.log_two_lt_d9`; margins 0.30, 0.52, 2.1 bits);
monotone beyond since k·g/(k−1) − 4 = 4, 28, 118.7 ≤ ln b₀. Separate condition 5·2^(2a′+c′+4) = 5·2²³, 5·2⁹³,
5·2³⁷⁹ ≤ b₀. These are the least powers of two (audit §5: 2^40, 2^237, 2^1190; 2^39 etc. fail hK).

## 2. Reuse

- **By import, unchanged**: `low_C_written`, `low_C`, `low_C_dy` (digitsum-low); `height`, `height_spec`,
  `cen`, `sig2`, `RP`, `nu`, `U`, `U_nonneg`, `U_gaussian`, `epsU_le`, `poly_size`, `lam`, `one_le_lam`;
  `le_pow_toNat`, `abs_mul_one_add_sub`, `abs_prod_sub_one` (`DigitSumExact.Headline`); `G_le`, `b_ge`
  (digitsum-low `Params`); `gE_ge_ten`; `lowExpo_table`, `gD_ge`, `lowExpo_props`.
- **Re-proved with new parameters**: `theoremC_gaussian` → `low_gaussian` (hypothesis 4096 ≤ b instead of
  B₀(d) ≤ b, body verbatim); `theoremC_tendsto` → `range_tendsto` (D, W of the low parameters: D linear in A,
  W quadratic, instead of `params`' real A); `headline_core` → `low_headline_core` (generic in the stage);
  `theoremC_large`'s case (α) → `range_large` + (R) (the old parameters had (α) for free, the new do not).
- Not reused: `B0`, `x0`, `Threshold`, `Range` (they are about the old thresholds).

## 3. What cannot be had, and why

- "Every w ≥ b" **without a further hypothesis** is not a consequence of Theorem T at the lower thresholds:
  stage 3, d = 2, k = 4, b = 2^40: at w = b, D = 1119 and (C+1)D/√w ≥ 1119/2^20 > 10⁻³ for every C ≥ 0.
  The design states (i) under (R), which holds automatically except in the rows listed in §0.

## H1 (second leg, 06:21 UTC): stage 3 at the best k

Audit gap H1: `dy_k4` covers only k = 4. New module `DigitSumLow/HeadlineBest`, proved: `dy_kbest` and
`digit_sum_local_limit_pow2_best`, `digit_sum_local_limit_gaussian_pow2_best`: (ii) and (iii) of stage 3
for every natural b ≥ 2^28 (d = 2), 2^166 (d = 3), 2^848 (d = 4).

- **Why these exponents:** (K_k) at x = ln b reads k·g·ln(x+4) ≤ (k−1)x. As k → ∞ the threshold decreases
  to the root of x = g·ln(x+4): ln b = 18.75, 114.62, 587.15, i.e. 2^27.05, 2^165.37, 2^847.08. That infimum
  is not attained, and 2^27, 2^165, 2^847 fail for every k. The next powers, 2^28, 2^166, 2^848, are reached
  at a finite k (least k = 40, 328, 1091), so they are the least exponents achievable.
- **Why k = 40, 332, 1272:** the chosen k are the least ones whose base-point inequality reduces (dividing
  the exponents k·g and n(k−1) by their gcd) to numerals of a few hundred to 1300 bits:
  23.41²⁰ ≤ 2⁹¹, 119.07⁴⁸ ≤ 2³³¹, 592¹³⁸ ≤ 2¹²⁷¹. At the least k (328, 1091) the reduced exponents run into
  the tens of thousands. Monotonicity: `hK_mono` with k·g ≤ (k−1)(ln 2^n + 4). Verified in exact integer
  arithmetic in `h1_best.py` and `h1_red.py`, and in Lean.
- **Cost:** D grows linearly in k. D (a′ = 0, A = 1, b = 2^n) = 13399, 488655, 6339607, against 1119, 4383,
  17055 at k = 4. The ε-form does not show D, but m₀ (through w ≳ 10⁶D²(C+1)²) is much later. `dy_k4` and
  the k = 4 corollaries stay as they are.
