import DigitSumExact.TheoremC

/-!
# §11: thresholds, tables, the `d = 3` corollaries (BLUEPRINT §3.16 `Numbers`, §6.2 N34–N39)

Every statement of this module is stated by X0 from PROOF §0.4 "Numbers" and §11 (the blueprint gives
them in words only); each is listed in `LEANC/digitsum-exact/NOTES.md` under "Stated by X0, to be
audited", with the sentence it formalises. All are proved (X5), the thresholds for d = 5, 6 (O4)
included: `x0_between` reduces each threshold to two signs of `x − 3g·ln(x + 4)`, settled by rational
bounds `e^{n+r}` from `Real.exp_one_gt_d9`/`Real.exp_one_lt_d9` and the Taylor sum of `e^r`
(`Real.sum_le_exp_of_nonneg`, `Real.exp_bound'`); `log₂ 10` is pinned by `2^p` vs `10^q` comparisons.
The approximations "≈ 2^{218.40}" etc. (N35) are not theorems of the written proof and are not stated.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

private theorem nceil {x : ℝ} {n : ℕ} (hn : n ≠ 0) (h1 : (n : ℝ) - 1 < x) (h2 : x ≤ n) : ⌈x⌉₊ = n := by
  rw [Nat.ceil_eq_iff hn]
  refine ⟨?_, h2⟩
  rw [Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr hn)]
  simpa using h1

private theorem m0_one (d b : ℕ) (hd : 2 ≤ d) : (params d b 0 1 1).m₀ = 6 := by
  have hg := gE_ge_ten hd
  rw [params_m₀]
  have hq0 : 0 < 1 / (2 * (gE d : ℝ)) := by positivity
  have hq1 : 1 / (2 * (gE d : ℝ)) ≤ 1 / 20 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
  have : ⌈(1.8 : ℝ) * 1 + (2 * ((0 : ℕ) : ℝ) + ((1 : ℕ) : ℝ)) / (2 * (gE d : ℝ))⌉₊ = 2 := by
    have e : (1.8 : ℝ) * 1 + (2 * ((0 : ℕ) : ℝ) + ((1 : ℕ) : ℝ)) / (2 * (gE d : ℝ))
        = 1.8 + 1 / (2 * (gE d : ℝ)) := by push_cast; ring
    rw [e]
    apply nceil (by norm_num) <;> push_cast <;> linarith
  rw [this]

private theorem exp_lower (n k : ℕ) {r : ℝ} (hr : 0 ≤ r) :
    2.7182818283 ^ n * (∑ i ∈ range k, r ^ i / i.factorial) ≤ Real.exp (n + r) := by
  rw [Real.exp_add, ← Real.exp_one_pow]
  have h1 : (2.7182818283 : ℝ) ^ n ≤ Real.exp 1 ^ n :=
    pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le n
  have hs : 0 ≤ ∑ i ∈ range k, r ^ i / i.factorial :=
    Finset.sum_nonneg fun i _ => by positivity
  exact mul_le_mul h1 (Real.sum_le_exp_of_nonneg hr k) hs (by positivity)

private theorem exp_upper (n k : ℕ) (hk : 0 < k) {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    Real.exp (n + r) ≤ 2.7182818286 ^ n *
      ((∑ i ∈ range k, r ^ i / i.factorial) + r ^ k * (k + 1) / (k.factorial * k)) := by
  rw [Real.exp_add, ← Real.exp_one_pow]
  have h1 : Real.exp 1 ^ n ≤ (2.7182818286 : ℝ) ^ n :=
    pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le n
  exact mul_le_mul h1 (Real.exp_bound' hr0 hr1 hk) (Real.exp_pos r).le (by positivity)

private theorem x0_between {g x y : ℝ} (hg : 10 ≤ g) (hy : 3 * g - 4 < y) (hyx : y ≤ x)
    (hup : x + 4 ≤ Real.exp (x / (3 * g))) (hlo : Real.exp (y / (3 * g)) < y + 4) :
    y < x0 g ∧ x0 g ≤ x := by
  have h3g : 0 < 3 * g := by linarith
  constructor
  · by_contra hle
    rw [not_lt] at hle
    obtain ⟨-, h2⟩ := (x0_le_iff hg y).mp hle
    have h4 : Real.log (y + 4) ≤ y / (3 * g) := by
      rw [le_div_iff₀ h3g]; linarith
    rw [Real.log_le_iff_le_exp (by linarith)] at h4
    linarith
  · rw [x0_le_iff hg]
    refine ⟨by linarith, ?_⟩
    have h4 : Real.log (x + 4) ≤ x / (3 * g) := by
      rw [Real.log_le_iff_le_exp (by linarith)]; exact hup
    rw [le_div_iff₀ h3g] at h4
    linarith

private theorem B0_eq_of {d : ℕ} (hd : 2 ≤ d)
    (h : ((2 * expA d + expC d + 4 : ℕ) : ℝ) ≤ x0 (gE d)) : B0 d = Real.exp (x0 (gE d)) := by
  have h151 := x0_gt _ (gE_ge_ten hd)
  unfold B0
  apply max_eq_left
  apply max_le
  · have he : (2 : ℝ) ≤ Real.exp 1 := by linarith [Real.add_one_le_exp 1]
    calc (2 : ℝ) ^ (2 * expA d + expC d + 4) ≤ Real.exp 1 ^ (2 * expA d + expC d + 4) := by gcongr
      _ = Real.exp ((2 * expA d + expC d + 4 : ℕ) : ℝ) := Real.exp_one_pow _
      _ ≤ _ := Real.exp_le_exp.mpr h
  · exact Real.exp_le_exp.mpr (by linarith)

private theorem logb_two_ten_gt {p q : ℕ} (hq : 0 < q) (h : 2 ^ p < 10 ^ q) :
    (p : ℝ) / q < Real.logb 2 10 := by
  have h' : (2 : ℝ) ^ p < (10 : ℝ) ^ q := by exact_mod_cast h
  have hl := Real.log_lt_log (by positivity) h'
  rw [Real.log_pow, Real.log_pow] at hl
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  rw [Real.logb, div_lt_div_iff₀ hq' hl2]
  linarith

private theorem logb_two_ten_lt {p q : ℕ} (hq : 0 < q) (h : 10 ^ q < 2 ^ p) :
    Real.logb 2 10 < (p : ℝ) / q := by
  have h' : (10 : ℝ) ^ q < (2 : ℝ) ^ p := by exact_mod_cast h
  have hl := Real.log_lt_log (by positivity) h'
  rw [Real.log_pow, Real.log_pow] at hl
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  rw [Real.logb, div_lt_div_iff₀ hl2 hq']
  linarith

private theorem cρ_d3 (b : ℕ) : (params 3 b 0 1 1).cρ = 88.4 + 17 / 46 := by
  rw [params_cρ, params_Y, params_τ₁, m0_one 3 b (by norm_num), show gE 3 = 46 by decide]; norm_num

private theorem K1_d3 (b : ℕ) : (params 3 b 0 1 1).K₁ = 61 := by
  rw [params_K₁, m0_one 3 b (by norm_num), show expE 3 = 10 by decide]

/-- §0.2 / §11 columns `g_d` and `2a + c + 4` for `d = 2, …, 6` -/
theorem exponent_table :
    gE 2 = 10 ∧ gE 3 = 46 ∧ gE 4 = 218 ∧ gE 5 = 1030 ∧ gE 6 = 4786 ∧
    2 * expA 2 + expC 2 + 4 = 32 ∧ 2 * expA 3 + expC 3 + 4 = 140 ∧
    2 * expA 4 + expC 4 + 4 = 665 ∧ 2 * expA 5 + expC 5 + 4 = 3127 ∧
    2 * expA 6 + expC 6 + 4 = 14470 := by decide

/-- §11 thresholds, d = 2: `x₀(10) ∈ (151.37, 151.38]`, `B₀(2) = e^{x₀(10)} ≤ e^{151.38}` -/
theorem threshold_d2 : (151.37 : ℝ) < x0 (gE 2) ∧ x0 (gE 2) ≤ 151.38 ∧
    B0 2 = Real.exp (x0 (gE 2)) ∧ B0 2 ≤ Real.exp 151.38 := by
  have hg : ((gE 2 : ℕ) : ℝ) = 10 := by rw [show gE 2 = 10 by decide]; norm_num
  have hn : 2 * expA 2 + expC 2 + 4 = 32 := by decide
  obtain ⟨h1, h2⟩ := x0_between (g := gE 2) (y := 151.37) (x := 151.38) (gE_ge_ten le_rfl)
    (by rw [hg]; norm_num) (by norm_num)
    (by
      rw [hg, show (151.38 : ℝ) / (3 * 10) = ((5 : ℕ) : ℝ) + 23 / 500 by norm_num]
      refine le_trans ?_ (exp_lower 5 5 (by norm_num))
      norm_num [Finset.sum_range_succ, Nat.factorial])
    (by
      rw [hg, show (151.37 : ℝ) / (3 * 10) = ((5 : ℕ) : ℝ) + 137 / 3000 by norm_num]
      refine lt_of_le_of_lt (exp_upper 5 5 (by norm_num) (by norm_num) (by norm_num)) ?_
      norm_num [Finset.sum_range_succ, Nat.factorial])
  have hB := B0_eq_of (d := 2) le_rfl (by rw [hn]; push_cast; linarith)
  exact ⟨h1, h2, hB, hB ▸ Real.exp_le_exp.mpr h2⟩

/-- §11 thresholds, d = 3: `x₀(46) ∈ (946.22, 946.23]`, `B₀(3) = e^{x₀(46)} ≤ e^{946.23}` -/
theorem threshold_d3 : (946.22 : ℝ) < x0 (gE 3) ∧ x0 (gE 3) ≤ 946.23 ∧
    B0 3 = Real.exp (x0 (gE 3)) ∧ B0 3 ≤ Real.exp 946.23 := by
  have hg : ((gE 3 : ℕ) : ℝ) = 46 := by rw [show gE 3 = 46 by decide]; norm_num
  have hn : 2 * expA 3 + expC 3 + 4 = 140 := by decide
  obtain ⟨h1, h2⟩ := x0_between (g := gE 3) (y := 946.22) (x := 946.23) (gE_ge_ten (by norm_num))
    (by rw [hg]; norm_num) (by norm_num)
    (by
      rw [hg, show (946.23 : ℝ) / (3 * 46) = ((6 : ℕ) : ℝ) + 3941 / 4600 by norm_num]
      refine le_trans ?_ (exp_lower 6 9 (by norm_num))
      norm_num [Finset.sum_range_succ, Nat.factorial])
    (by
      rw [hg, show (946.22 : ℝ) / (3 * 46) = ((6 : ℕ) : ℝ) + 257 / 300 by norm_num]
      refine lt_of_le_of_lt (exp_upper 6 9 (by norm_num) (by norm_num) (by norm_num)) ?_
      norm_num [Finset.sum_range_succ, Nat.factorial])
  have hB := B0_eq_of (d := 3) (by norm_num) (by rw [hn]; push_cast; linarith)
  exact ⟨h1, h2, hB, hB ▸ Real.exp_le_exp.mpr h2⟩

/-- §11 thresholds, d = 4: `x₀(218) ∈ (5650.72, 5650.73]`, `B₀(4) = e^{x₀(218)} ≤ e^{5650.73}` -/
theorem threshold_d4 : (5650.72 : ℝ) < x0 (gE 4) ∧ x0 (gE 4) ≤ 5650.73 ∧
    B0 4 = Real.exp (x0 (gE 4)) ∧ B0 4 ≤ Real.exp 5650.73 := by
  have hg : ((gE 4 : ℕ) : ℝ) = 218 := by rw [show gE 4 = 218 by decide]; norm_num
  have hn : 2 * expA 4 + expC 4 + 4 = 665 := by decide
  obtain ⟨h1, h2⟩ := x0_between (g := gE 4) (y := 5650.72) (x := 5650.73) (gE_ge_ten (by norm_num))
    (by rw [hg]; norm_num) (by norm_num)
    (by
      rw [hg, show (5650.73 : ℝ) / (3 * 218) = ((8 : ℕ) : ℝ) + 41873 / 65400 by norm_num]
      refine le_trans ?_ (exp_lower 8 9 (by norm_num))
      norm_num [Finset.sum_range_succ, Nat.factorial])
    (by
      rw [hg, show (5650.72 : ℝ) / (3 * 218) = ((8 : ℕ) : ℝ) + 5234 / 8175 by norm_num]
      refine lt_of_le_of_lt (exp_upper 8 9 (by norm_num) (by norm_num) (by norm_num)) ?_
      norm_num [Finset.sum_range_succ, Nat.factorial])
  have hB := B0_eq_of (d := 4) (by norm_num) (by rw [hn]; push_cast; linarith)
  exact ⟨h1, h2, hB, hB ▸ Real.exp_le_exp.mpr h2⟩

/-- §11 thresholds, d = 5 (table of §11 only; O4) -/
theorem threshold_d5 : (32060.28 : ℝ) < x0 (gE 5) ∧ x0 (gE 5) ≤ 32060.29 ∧
    B0 5 = Real.exp (x0 (gE 5)) ∧ B0 5 ≤ Real.exp 32060.29 := by
  have hg : ((gE 5 : ℕ) : ℝ) = 1030 := by rw [show gE 5 = 1030 by decide]; norm_num
  have hn : 2 * expA 5 + expC 5 + 4 = 3127 := by decide
  obtain ⟨h1, h2⟩ := x0_between (g := gE 5) (y := 32060.28) (x := 32060.29) (gE_ge_ten (by norm_num))
    (by rw [hg]; norm_num) (by norm_num)
    (by
      rw [hg, show (32060.29 : ℝ) / (3 * 1030) = ((10 : ℕ) : ℝ) + 116029 / 309000 by norm_num]
      refine le_trans ?_ (exp_lower 10 9 (by norm_num))
      norm_num [Finset.sum_range_succ, Nat.factorial])
    (by
      rw [hg, show (32060.28 : ℝ) / (3 * 1030) = ((10 : ℕ) : ℝ) + 9669 / 25750 by norm_num]
      refine lt_of_le_of_lt (exp_upper 10 9 (by norm_num) (by norm_num) (by norm_num)) ?_
      norm_num [Finset.sum_range_succ, Nat.factorial])
  have hB := B0_eq_of (d := 5) (by norm_num) (by rw [hn]; push_cast; linarith)
  exact ⟨h1, h2, hB, hB ▸ Real.exp_le_exp.mpr h2⟩

/-- §11 thresholds, d = 6 (table of §11 only; O4) -/
theorem threshold_d6 : (173188.47 : ℝ) < x0 (gE 6) ∧ x0 (gE 6) ≤ 173188.48 ∧
    B0 6 = Real.exp (x0 (gE 6)) ∧ B0 6 ≤ Real.exp 173188.48 := by
  have hg : ((gE 6 : ℕ) : ℝ) = 4786 := by rw [show gE 6 = 4786 by decide]; norm_num
  have hn : 2 * expA 6 + expC 6 + 4 = 14470 := by decide
  obtain ⟨h1, h2⟩ := x0_between (g := gE 6) (y := 173188.47) (x := 173188.48) (gE_ge_ten (by norm_num))
    (by rw [hg]; norm_num) (by norm_num)
    (by
      rw [hg, show (173188.48 : ℝ) / (3 * 4786) = ((12 : ℕ) : ℝ) + 11156 / 179475 by norm_num]
      refine le_trans ?_ (exp_lower 12 7 (by norm_num))
      norm_num [Finset.sum_range_succ, Nat.factorial])
    (by
      rw [hg, show (173188.47 : ℝ) / (3 * 4786) = ((12 : ℕ) : ℝ) + 29749 / 478600 by norm_num]
      refine lt_of_le_of_lt (exp_upper 12 7 (by norm_num) (by norm_num) (by norm_num)) ?_
      norm_num [Finset.sum_range_succ, Nat.factorial])
  have hB := B0_eq_of (d := 6) (by norm_num) (by rw [hn]; push_cast; linarith)
  exact ⟨h1, h2, hB, hB ▸ Real.exp_le_exp.mpr h2⟩

/-- §11 parameter table, d = 2 (A = 1, a' = 0, κ₀ = 1, prime-power b) -/
theorem params_table_d2 {b : ℕ} (hb : IsPrimePow b) :
    (params 2 b 0 1 1).m₀ = 6 ∧ (params 2 b 0 1 1).K₁ = 13 ∧ (params 2 b 0 1 1).K₂ = 38 ∧
    (params 2 b 0 1 1).D = 60 ∧ (params 2 b 0 1 1).cρ = 90.1 ∧
    10 ^ 6 * (params 2 b 0 1 1).D ^ 2 = 3600000000 := by
  have hm := m0_one 2 b le_rfl
  have hE : expE 2 = 2 := by decide
  have hF : expF 2 = 6 := by decide
  have hg : gE 2 = 10 := by decide
  have hK1 : (params 2 b 0 1 1).K₁ = 13 := by rw [params_K₁, hm, hE]
  have hK2 : (params 2 b 0 1 1).K₂ = 38 := by rw [params_K₂, hm, hF]
  have hc : ⌈2.2 * (1 : ℝ) + ((params 2 b 0 1 1).m₀ : ℝ) / 3⌉₊ = 5 := by
    rw [hm]; apply nceil (by norm_num) <;> norm_num
  have hD : (params 2 b 0 1 1).D = 60 := by
    rw [params_D_primePow hb, hK1, hK2, hc]
  refine ⟨hm, hK1, hK2, hD, ?_, by rw [hD]; norm_num⟩
  rw [params_cρ, params_Y, params_τ₁, hm, hg]; norm_num

/-- §11 parameter table, d = 3 (A = 1, a' = 0, κ₀ = 1, prime-power b); `c_ρ = 88.4 + 17/46` -/
theorem params_table_d3 {b : ℕ} (hb : IsPrimePow b) :
    (params 3 b 0 1 1).m₀ = 6 ∧ (params 3 b 0 1 1).K₁ = 61 ∧ (params 3 b 0 1 1).K₂ = 158 ∧
    (params 3 b 0 1 1).D = 228 ∧ (params 3 b 0 1 1).cρ = 88.4 + 17 / 46 ∧
    10 ^ 6 * (params 3 b 0 1 1).D ^ 2 = 51984000000 := by
  have hm := m0_one 3 b (by norm_num)
  have hE : expE 3 = 10 := by decide
  have hF : expF 3 = 26 := by decide
  have hg : gE 3 = 46 := by decide
  have hK1 : (params 3 b 0 1 1).K₁ = 61 := by rw [params_K₁, hm, hE]
  have hK2 : (params 3 b 0 1 1).K₂ = 158 := by rw [params_K₂, hm, hF]
  have hc : ⌈2.2 * (1 : ℝ) + ((params 3 b 0 1 1).m₀ : ℝ) / 3⌉₊ = 5 := by
    rw [hm]; apply nceil (by norm_num) <;> norm_num
  have hD : (params 3 b 0 1 1).D = 228 := by
    rw [params_D_primePow hb, hK1, hK2, hc]
  refine ⟨hm, hK1, hK2, hD, ?_, by rw [hD]; norm_num⟩
  rw [params_cρ, params_Y, params_τ₁, hm, hg]; norm_num

/-- §11 parameter table, d = 4 (A = 1, a' = 0, κ₀ = 1, prime-power b); `c_ρ = 88.4 + 17/218`
(the table prints 88.4779…) -/
theorem params_table_d4 {b : ℕ} (hb : IsPrimePow b) :
    (params 4 b 0 1 1).m₀ = 6 ∧ (params 4 b 0 1 1).K₁ = 253 ∧ (params 4 b 0 1 1).K₂ = 806 ∧
    (params 4 b 0 1 1).D = 1068 ∧ (params 4 b 0 1 1).cρ = 88.4 + 17 / 218 ∧
    10 ^ 6 * (params 4 b 0 1 1).D ^ 2 = 1140624000000 := by
  have hm := m0_one 4 b (by norm_num)
  have hE : expE 4 = 42 := by decide
  have hF : expF 4 = 134 := by decide
  have hg : gE 4 = 218 := by decide
  have hK1 : (params 4 b 0 1 1).K₁ = 253 := by rw [params_K₁, hm, hE]
  have hK2 : (params 4 b 0 1 1).K₂ = 806 := by rw [params_K₂, hm, hF]
  have hc : ⌈2.2 * (1 : ℝ) + ((params 4 b 0 1 1).m₀ : ℝ) / 3⌉₊ = 5 := by
    rw [hm]; apply nceil (by norm_num) <;> norm_num
  have hD : (params 4 b 0 1 1).D = 1068 := by
    rw [params_D_primePow hb, hK1, hK2, hc]
  refine ⟨hm, hK1, hK2, hD, ?_, by rw [hD]; norm_num⟩
  rw [params_cρ, params_Y, params_τ₁, hm, hg]; norm_num

/-- §11, d = 3, a' = 0, κ₀ = 1, any b: `D(1) = 167 + ⌈61λ_b⌉` -/
theorem D_d3 (b : ℕ) : (params 3 b 0 1 1).D = 167 + ⌈61 * lam b⌉₊ := by
  have hm := m0_one 3 b (by norm_num)
  have hE : expE 3 = 10 := by decide
  have hF : expF 3 = 26 := by decide
  have hK1 : (params 3 b 0 1 1).K₁ = 61 := by rw [params_K₁, hm, hE]
  have hK2 : (params 3 b 0 1 1).K₂ = 158 := by rw [params_K₂, hm, hF]
  have hc : ⌈2.2 * (1 : ℝ) + ((params 3 b 0 1 1).m₀ : ℝ) / 3⌉₊ = 5 := by
    rw [hm]; apply nceil (by norm_num) <;> norm_num
  rw [params_D, hK1, hK2, hc, mul_comm]
  push_cast
  omega

/-- §11: `λ_b = log₂ 10` for `b = 10^j` -/
theorem lam_pow_ten {j : ℕ} (hj : 1 ≤ j) : lam (10 ^ j) = Real.logb 2 10 := by
  have hb : 1 < 10 ^ j := Nat.one_lt_pow (by omega) (by norm_num)
  have hpf : (10 ^ j).primeFactors = {2, 5} := by
    rw [Nat.primeFactors_pow _ (by omega), show (10 : ℕ) = 2 * 5 by norm_num,
      Nat.primeFactors_mul (by norm_num) (by norm_num), Nat.prime_two.primeFactors,
      Nat.prime_five.primeFactors]; rfl
  have hfac : ∀ p ∈ (10 ^ j).primeFactors, (10 ^ j).factorization p = j := by
    intro p hp
    rw [hpf] at hp
    have h10 : (10 : ℕ).factorization = Finsupp.single 2 1 + Finsupp.single 5 1 := by
      rw [show (10 : ℕ) = 2 * 5 by norm_num, Nat.factorization_mul (by norm_num) (by norm_num),
        Nat.prime_two.factorization, Nat.prime_five.factorization]
    rw [Nat.factorization_pow, h10]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hp
    rcases hp with rfl | rfl <;> simp
  have hlogb : Real.log ((10 ^ j : ℕ) : ℝ) = j * Real.log 10 := by
    push_cast; rw [Real.log_pow]
  rw [lam_eq hb]
  generalize hB : 10 ^ j = b at hb hpf hfac hlogb ⊢
  have hterm : ∀ p : ℕ, p ∈ b.primeFactors →
      Real.log (b : ℝ) / (b.factorization p * Real.log (p : ℝ)) = Real.log 10 / Real.log (p : ℝ) := by
    intro p hp
    rw [hfac p hp, hlogb]
    have : (j : ℝ) ≠ 0 := by exact_mod_cast (show j ≠ 0 by omega)
    field_simp
  apply le_antisymm
  · apply Finset.sup'_le
    intro p hp
    rw [hterm p hp, Real.logb]
    have hp' := hp
    rw [hpf] at hp'
    simp only [Finset.mem_insert, Finset.mem_singleton] at hp'
    have hl10 : 0 < Real.log 10 := Real.log_pos (by norm_num)
    have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
    rcases hp' with rfl | rfl
    · norm_num
    · apply div_le_div_of_nonneg_left hl10.le hl2
      exact Real.log_le_log (by norm_num) (by norm_num)
  · have h2 : 2 ∈ b.primeFactors := by rw [hpf]; simp
    have hle := Finset.le_sup' (fun p : ℕ => Real.log (b : ℝ) / (b.factorization p * Real.log (p : ℝ))) h2
    rw [Real.logb]
    have h22 := hterm 2 h2
    rw [h22] at hle
    norm_num at hle
    exact hle

/-- §0.4 / §11: `D(1) = 370` for every power of ten (d = 3, a' = 0, κ₀ = 1), and `10⁶D(1)² =
1.369·10¹¹` -/
theorem D_d3_pow_ten {j : ℕ} (hj : 1 ≤ j) :
    (params 3 (10 ^ j) 0 1 1).D = 370 ∧ 10 ^ 6 * (params 3 (10 ^ j) 0 1 1).D ^ 2 = 136900000000 := by
  have hD := D_d3 (10 ^ j)
  rw [lam_pow_ten hj] at hD
  have h1 := logb_two_ten_gt (p := 93) (q := 28) (by norm_num) (by norm_num)
  have h2 := logb_two_ten_lt (p := 196) (q := 59) (by norm_num) (by norm_num)
  have hc : ⌈61 * Real.logb 2 10⌉₊ = 203 := by
    push_cast at h1 h2
    apply nceil (by norm_num) <;> push_cast <;> linarith
  rw [hc] at hD
  exact ⟨hD, by rw [hD]; norm_num⟩

/-- §11: `λ_b = L` in the worst family `b ≡ 2 (mod 4)` -/
theorem lam_two_mod_four {b : ℕ} (hb : b % 4 = 2) : lam b = Real.logb 2 b := by
  have hb1 : 1 < b := by omega
  apply le_antisymm (lam_le_logb (by omega))
  have h2 : 2 ∈ b.primeFactors := Nat.mem_primeFactors.mpr ⟨Nat.prime_two, by omega, by omega⟩
  have hv : b.factorization 2 = 1 := by
    obtain ⟨m, rfl⟩ : ∃ m, b = 2 * m := ⟨b / 2, by omega⟩
    rw [Nat.factorization_mul (by norm_num) (by omega), Finsupp.add_apply,
      Nat.prime_two.factorization_self,
      Nat.factorization_eq_zero_of_not_dvd (by omega)]
  rw [lam_eq hb1]
  calc Real.logb 2 b = Real.log b / (b.factorization 2 * Real.log ((2 : ℕ) : ℝ)) := by
        rw [hv, Real.logb]; norm_num
    _ ≤ _ := Finset.le_sup' (fun p => Real.log b / (b.factorization p * Real.log p)) h2

/-- §0.4 / §11: `W_low(1) = 7,639,836` at `b = 2^{1366}` (d = 3, a' = 0, κ₀ = 1) -/
theorem Wlow_d3_two : (params 3 (2 ^ 1366) 0 1 1).Wlow = 7639836 := by
  have hpp : IsPrimePow (2 ^ 1366) := Nat.prime_two.isPrimePow.pow (by norm_num)
  have hD := (params_table_d3 hpp).2.2.2.1
  rw [params_Wlow, hD, K1_d3, cρ_d3]
  have hL : Real.logb 2 ((2 ^ 1366 : ℕ) : ℝ) = 1366 := by
    rw [Nat.cast_pow, Real.logb_pow, Nat.cast_ofNat (n := 2), Real.logb_self_eq_one (by norm_num)]; norm_num
  rw [hL]
  have hc : ⌈(88.4 + 17 / 46 : ℝ) * 1366⌉₊ = 121260 := by
    apply nceil (by norm_num) <;> norm_num
  rw [hc]

set_option exponentiation.threshold 3000 in
/-- §0.4 / §11: `W_low(1) = 7,636,277` at `b = 10^{411}` (d = 3, a' = 0, κ₀ = 1) -/
theorem Wlow_d3_ten : (params 3 (10 ^ 411) 0 1 1).Wlow = 7636277 := by
  have hD := (D_d3_pow_ten (j := 411) (by norm_num)).1
  rw [params_Wlow, hD, K1_d3, cρ_d3]
  have hL : Real.logb 2 ((10 ^ 411 : ℕ) : ℝ) = 411 * Real.logb 2 10 := by
    rw [Nat.cast_pow, Real.logb_pow]; norm_num
  rw [hL]
  have h1 := logb_two_ten_gt (p := 2621) (q := 789) (by norm_num) (by norm_num)
  have h2 := logb_two_ten_lt (p := 1166) (q := 351) (by norm_num) (by norm_num)
  have hc : ⌈(88.4 + 17 / 46 : ℝ) * (411 * Real.logb 2 10)⌉₊ = 121199 := by
    push_cast at h1 h2
    apply nceil (by norm_num) <;> push_cast <;> linarith
  rw [hc]

set_option exponentiation.threshold 3000 in
/-- §11: `2^{1366}` and `10^{411}` are the least powers of 2 and of 10 that are `≥ e^{946.23}` -/
theorem least_powers :
    (2 : ℝ) ^ 1365 < Real.exp 946.23 ∧ Real.exp 946.23 ≤ (2 : ℝ) ^ 1366 ∧
    (10 : ℝ) ^ 410 < Real.exp 946.23 ∧ Real.exp 946.23 ≤ (10 : ℝ) ^ 411 := by
  have hl1 := Real.log_two_gt_d9
  have hl2 := Real.log_two_lt_d9
  have hL1 := logb_two_ten_gt (p := 485) (q := 146) (by norm_num) (by norm_num)
  have hL2 := logb_two_ten_lt (p := 196) (q := 59) (by norm_num) (by norm_num)
  push_cast at hL1 hL2
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hlog10 : Real.log 10 = Real.logb 2 10 * Real.log 2 := by
    rw [Real.logb, div_mul_cancel₀ _ hlog2.ne']
  have hlo : (485 : ℝ) / 146 * 0.6931471803 < Real.log 10 := by
    rw [hlog10]; exact mul_lt_mul'' hL1 hl1 (by norm_num) (by norm_num)
  have hhi : Real.log 10 < (196 : ℝ) / 59 * 0.6931471808 := by
    rw [hlog10]; exact mul_lt_mul'' hL2 hl2 (by linarith) hlog2.le
  have e : ∀ (x : ℝ) (n : ℕ), 0 < x → x ^ n = Real.exp (n * Real.log x) := fun x n hx => by
    rw [← Real.log_pow, Real.exp_log (pow_pos hx n)]
  rw [e 2 1365 two_pos, e 2 1366 two_pos, e 10 410 (by norm_num), e 10 411 (by norm_num)]
  simp only [Real.exp_lt_exp, Real.exp_le_exp]
  push_cast
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- §0.4 Numbers: (β)'s condition `λ ≤ 10⁻³` is `w ≥ 10⁶D²(C + 1)²` -/
theorem beta_cond_iff {C D w : ℝ} (hC : 0 ≤ C) (hD : 0 ≤ D) (hw : 0 < w) :
    (C + 1) * D / Real.sqrt w ≤ 1 / 1000 ↔ 10 ^ 6 * D ^ 2 * (C + 1) ^ 2 ≤ w := by
  have hs : 0 < Real.sqrt w := Real.sqrt_pos.mpr hw
  have hx : 0 ≤ 1000 * ((C + 1) * D) := by positivity
  rw [div_le_iff₀ hs]
  constructor
  · intro h
    have h1 : 1000 * ((C + 1) * D) ≤ Real.sqrt w := by linarith
    have h2 := mul_self_le_mul_self hx h1
    rw [Real.mul_self_sqrt hw.le] at h2
    nlinarith
  · intro h
    have h1 : 1000 * ((C + 1) * D) ≤ Real.sqrt w := by
      calc 1000 * ((C + 1) * D) = Real.sqrt ((1000 * ((C + 1) * D)) ^ 2) := (Real.sqrt_sq hx).symm
        _ ≤ Real.sqrt w := Real.sqrt_le_sqrt (by nlinarith)
    linarith

/-- §11, d = 3, a' = 0, κ₀ = 1, prime power, every A ≥ 1: `D(A) ≤ 67.6A + 190.1` (N39) -/
theorem D_d3_le {b : ℕ} (hb : IsPrimePow b) {A : ℝ} (hA : 1 ≤ A) :
    ((params 3 b 0 1 A).D : ℝ) ≤ 67.6 * A + 190.1 := by
  have hE : expE 3 = 10 := by decide
  have hF : expF 3 = 26 := by decide
  have hg : gE 3 = 46 := by decide
  have hm : ((params 3 b 0 1 A).m₀ : ℝ) ≤ 1.8 * A + 1 / 92 + 5 := by
    rw [params_m₀, hg]
    have h := Nat.ceil_lt_add_one (show (0 : ℝ) ≤ 1.8 * A + (2 * ((0 : ℕ) : ℝ) + ((1 : ℕ) : ℝ)) /
      (2 * ((46 : ℕ) : ℝ)) by positivity)
    push_cast at h ⊢
    linarith
  have hc := Nat.ceil_lt_add_one
    (show (0 : ℝ) ≤ 2.2 * A + ((params 3 b 0 1 A).m₀ : ℝ) / 3 by positivity)
  rw [params_D_primePow hb, params_K₁, params_K₂, hE, hF]
  push_cast
  linarith

/-- §11, the two displayed forms of Theorem C's error for d = 3, a' = 0 (ℓ = 1), prime-power `b`:
`5700(C + 1)/√w + …` in case (β) (`w < b`) and `25(C + 1)(67.6·log_b w + 190.1)/√w + …` in case (α) -/
theorem theoremC_d3 (b : ℕ) (hb : B0 3 ≤ b) (hpp : IsPrimePow b)
    (P : ℤ[X]) (hdeg : P.natDegree = 3) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (ha' : P.leadingCoeff ≤ 1)
    (m : ℕ) (hm : (3 * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hcase : b ≤ w ∨ ((params 3 b 0 1 1).Wlow ≤ w ∧ w < b ∧
      (C + 1) * (params 3 b 0 1 1).D / Real.sqrt w ≤ 1 / 1000)) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ (if w < b then 5700 * (C + 1) / Real.sqrt w
                else 25 * (C + 1) * (67.6 * Real.logb b w + 190.1) / Real.sqrt w)
            + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  have hb2 : 2 ≤ b := by have := b_ge_of_B0 (d := 3) (by norm_num) hb; omega
  have hb1 : (1 : ℝ) < b := by exact_mod_cast hb2
  have ha'' : P.leadingCoeff ≤ (b : ℤ) ^ 0 := by simpa using ha'
  have ha2 : ((0 : ℕ) : ℝ) ≤ Real.logb 2 b := by
    rw [Nat.cast_zero]; exact Real.logb_nonneg (by norm_num) hb1.le
  have key := theoremC 3 (by norm_num) b hb P hdeg hlead hpos 0 ha'' ha2 m hm m₁ hm₁ w hw
    (max 1 (Real.logb b w)) rfl C hC0 hC s hs hcase
  dsimp only at key ⊢
  obtain ⟨h1, h2, h3⟩ := key
  refine ⟨h1, h2, fun hR => ?_⟩
  obtain ⟨ϑ, hϑ, hc⟩ := h3 hR
  refine ⟨ϑ, le_trans hϑ ?_, hc⟩
  have hsq : 0 ≤ Real.sqrt w := Real.sqrt_nonneg _
  have hC1 : 0 ≤ 25 * (C + 1) := by linarith
  gcongr ?_ + _ + _
  split_ifs with hwb
  · have hl : Real.logb b w ≤ 1 := by
      rcases Nat.eq_zero_or_pos w with h0 | h0
      · rw [h0, Nat.cast_zero, Real.logb_zero]; norm_num
      · rw [Real.logb_le_iff_le_rpow hb1 (by exact_mod_cast h0), Real.rpow_one]
        exact_mod_cast hwb.le
    rw [max_eq_left hl, (params_table_d3 hpp).2.2.2.1]
    apply le_of_eq
    push_cast
    ring
  · have hl : 1 ≤ Real.logb b w := by
      rw [Real.le_logb_iff_rpow_le hb1 (by exact_mod_cast (by omega : 0 < w)), Real.rpow_one]
      exact_mod_cast (not_lt.mp hwb)
    rw [max_eq_right hl]
    have hD := D_d3_le hpp hl
    apply div_le_div_of_nonneg_right _ hsq
    exact mul_le_mul_of_nonneg_left hD hC1

end DigitSum
