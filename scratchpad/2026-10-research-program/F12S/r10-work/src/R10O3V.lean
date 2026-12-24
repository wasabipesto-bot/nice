import R10O3Fej

/-!
# Round 10, leg L14, part 6 (`R10O3V`): the sine-weight averages `V(0)` and `V(m)` (FB §5, through X4b)

From X4b's expansion `e(hA₀/b)V(h) = Σᵢ c(i − h/b)·Iᵢ(h)`, `Iᵢ(h) = Σ_κ w_T(κ)e((i − h)(ℓ + (a₀+κ)s)/m)`:
for `m ∣ h`, `|Iᵢ(h)| = |Σ_κ w_T(κ)e(κ·is/m)| ≤ min(1, 1/(T² sin²(π·is/m)))`, so
`V(0) ≥ 2/π − 1.29·D − (2/π)/69` and `|V(m)| ≤ |c(−m/b)| + 1.29·D + (2/π)/69`.
-/

namespace F12S.R10

open Real Finset

lemma o3_tele3 {N : ℕ} (hN : 1 ≤ N) (M : ℕ) (hM : N ≤ M) :
    ∑ j ∈ Finset.Ico N M, 1 / (4 * (j : ℝ) ^ 2 - 1) =
      (1 / 2) * (1 / (2 * (N : ℝ) - 1) - 1 / (2 * (M : ℝ) - 1)) := by
  induction M, hM using Nat.le_induction with
  | base => simp
  | succ M hNM ih =>
    rw [Finset.sum_Ico_succ_top hNM, ih]
    have : (1:ℝ) ≤ M := by exact_mod_cast hN.trans hNM
    have h1 : (0:ℝ) < 2 * M - 1 := by linarith
    have h2 : (0:ℝ) < 2 * M + 1 := by linarith
    have hd : 4 * (M : ℝ) ^ 2 - 1 = (2 * M - 1) * (2 * M + 1) := by ring
    have e : (2 * ((M + 1 : ℕ) : ℝ) - 1) = 2 * M + 1 := by push_cast; ring
    rw [hd, e]
    field_simp
    ring

lemma o3_c_tail {t : ℝ} (ht : |t| ≤ 1) (i : ℤ) (hi : 36 ≤ |i|) :
    ‖cSin ((i : ℝ) - t)‖ ≤ 2 / (π * (4 * (|(i : ℝ)| - 1) ^ 2 - 1)) := by
  have hi' : (36 : ℝ) ≤ |(i : ℝ)| := by rw [← Int.cast_abs]; exact_mod_cast hi
  have hu : |(i : ℝ)| - 1 ≤ |(i : ℝ) - t| := by
    have := abs_sub_abs_le_abs_sub (i : ℝ) t; linarith
  have hu2 : (|(i : ℝ)| - 1) ^ 2 ≤ ((i : ℝ) - t) ^ 2 := by
    rw [← sq_abs ((i : ℝ) - t)]; exact pow_le_pow_left₀ (by linarith) hu 2
  have h35 : (35 : ℝ) ^ 2 ≤ (|(i : ℝ)| - 1) ^ 2 := pow_le_pow_left₀ (by norm_num) (by linarith) 2
  have hB : 0 < 4 * (|(i : ℝ)| - 1) ^ 2 - 1 := by nlinarith
  have hA : 0 < 4 * ((i : ℝ) - t) ^ 2 - 1 := by nlinarith
  have hne : 1 - 4 * ((i : ℝ) - t) ^ 2 ≠ 0 := by linarith
  rw [o3_c_norm hne, abs_of_neg (by linarith : 1 - 4 * ((i : ℝ) - t) ^ 2 < 0), neg_sub]
  have hc := Real.abs_cos_le_one (π * ((i : ℝ) - t))
  have hpi := Real.pi_pos
  rw [div_le_div_iff₀ (mul_pos hpi hA) (mul_pos hpi hB)]
  have k1 : 2 * |Real.cos (π * ((i : ℝ) - t))| * (π * (4 * (|(i : ℝ)| - 1) ^ 2 - 1)) ≤
      2 * (π * (4 * (|(i : ℝ)| - 1) ^ 2 - 1)) := by
    have := mul_pos hpi hB; nlinarith
  have k2 : 2 * (π * (4 * (|(i : ℝ)| - 1) ^ 2 - 1)) ≤ 2 * (π * (4 * ((i : ℝ) - t) ^ 2 - 1)) := by
    nlinarith [mul_le_mul_of_nonneg_left hu2 (by positivity : (0:ℝ) ≤ 8 * π)]
  linarith

/-- the bound of a non-negative sequence by its three regimes (`i = 0`, `1 ≤ |i| ≤ 35`, `|i| ≥ 36`) -/
lemma o3_three {t : ℝ} (ht : |t| ≤ 1) (H : ℤ → ℝ) (hH0 : ∀ i, 0 ≤ H i) {D B0 : ℝ} (hD : 0 ≤ D)
    (h0 : H 0 ≤ B0) (hmid : ∀ i : ℤ, 1 ≤ |i| → |i| ≤ 35 → H i ≤ D * ‖cSin ((i : ℝ) - t)‖)
    (htail : ∀ i : ℤ, 36 ≤ |i| → H i ≤ 2 / (π * (4 * (|(i : ℝ)| - 1) ^ 2 - 1))) :
    Summable H ∧ ∑' i, H i ≤ B0 + D * 1.29 + 2 / π / 69 := by
  have hpi := Real.pi_pos
  have hfin : ∀ u : Finset ℤ, ∑ i ∈ u, H i ≤ B0 + D * 1.29 + 2 / π / 69 := by
    intro u
    set M : ℕ := 36 + u.sup Int.natAbs with hM
    have hsub : u ⊆ Finset.Icc (-(M : ℤ)) M := by
      intro i hi
      have := Finset.le_sup (f := Int.natAbs) hi
      simp only [Finset.mem_Icc]; omega
    refine (Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => hH0 i)).trans ?_
    rw [o3_sum_sym, ← Finset.sum_range_add_sum_Ico _ (by omega : 35 ≤ M)]
    -- the middle range
    have hmid' : ∑ j ∈ Finset.range 35, (H ((j : ℤ) + 1) + H (-((j : ℤ) + 1))) ≤ D * 1.29 := by
      have h1 : ∑ j ∈ Finset.range 35, (H ((j : ℤ) + 1) + H (-((j : ℤ) + 1))) ≤
          D * ∑ j ∈ Finset.range 35, (‖cSin ((((j : ℤ) + 1 : ℤ) : ℝ) - t)‖ +
            ‖cSin ((((-((j : ℤ) + 1)) : ℤ) : ℝ) - t)‖) := by
        rw [Finset.mul_sum]
        refine Finset.sum_le_sum (fun j hj => ?_)
        have hj' := Finset.mem_range.mp hj
        rw [mul_add]
        apply add_le_add
        · exact hmid _ (by rw [abs_of_nonneg (by omega)]; omega) (by rw [abs_of_nonneg (by omega)]; omega)
        · exact hmid _ (by rw [abs_neg, abs_of_nonneg (by omega)]; omega)
            (by rw [abs_neg, abs_of_nonneg (by omega)]; omega)
      have h2 := o3_dil_fin (lam := 1) (by norm_num) le_rfl t (Finset.Icc (-35 : ℤ) 35)
      simp only [one_mul] at h2
      have h3 := o3_sum_sym (fun i : ℤ => ‖cSin ((i : ℝ) - t)‖) 35
      push_cast at h3 h2
      have h4 : 0 ≤ ‖cSin ((((0 : ℤ)) : ℝ) - t)‖ := norm_nonneg _
      push_cast at h4
      have h5 : ∑ j ∈ Finset.range 35, (‖cSin ((((j : ℤ) + 1 : ℤ) : ℝ) - t)‖ +
            ‖cSin ((((-((j : ℤ) + 1)) : ℤ) : ℝ) - t)‖) ≤ 1.29 := by
        push_cast; linarith
      calc _ ≤ _ := h1
        _ ≤ D * 1.29 := mul_le_mul_of_nonneg_left h5 hD
    -- the tail
    have htail' : ∑ j ∈ Finset.Ico 35 M, (H ((j : ℤ) + 1) + H (-((j : ℤ) + 1))) ≤ 2 / π / 69 := by
      have h1 : ∀ j ∈ Finset.Ico 35 M, H ((j : ℤ) + 1) + H (-((j : ℤ) + 1)) ≤
          (4 / π) * (1 / (4 * (j : ℝ) ^ 2 - 1)) := by
        intro j hj
        have hj' := (Finset.mem_Ico.mp hj).1
        have hjr : (35 : ℝ) ≤ j := by exact_mod_cast hj'
        have a := htail ((j : ℤ) + 1) (by rw [abs_of_nonneg (by omega)]; omega)
        have b := htail (-((j : ℤ) + 1)) (by rw [abs_neg, abs_of_nonneg (by omega)]; omega)
        have e1 : |((((j : ℤ) + 1 : ℤ)) : ℝ)| - 1 = j := by
          push_cast; rw [abs_of_nonneg (by positivity)]; ring
        have e2 : |((((-((j : ℤ) + 1)) : ℤ)) : ℝ)| - 1 = j := by
          push_cast; rw [abs_neg, abs_of_nonneg (by positivity)]; ring
        rw [e1] at a; rw [e2] at b
        have : 2 / (π * (4 * (j : ℝ) ^ 2 - 1)) + 2 / (π * (4 * (j : ℝ) ^ 2 - 1)) =
            (4 / π) * (1 / (4 * (j : ℝ) ^ 2 - 1)) := by
          have : (0:ℝ) < 4 * (j : ℝ) ^ 2 - 1 := by nlinarith
          field_simp; ring
        linarith
      refine (Finset.sum_le_sum h1).trans ?_
      rw [← Finset.mul_sum, o3_tele3 (by norm_num) M (by omega)]
      have hM' : (0:ℝ) ≤ 1 / (2 * (M : ℝ) - 1) := by
        have : (36:ℝ) ≤ M := by exact_mod_cast (by omega : 36 ≤ M)
        apply div_nonneg zero_le_one; linarith
      have : (4 / π) * (1 / 2 * (1 / (2 * ((35 : ℕ) : ℝ) - 1) - 1 / (2 * (M : ℝ) - 1))) ≤
          (4 / π) * (1 / 2 * (1 / (2 * ((35 : ℕ) : ℝ) - 1))) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity); linarith
      refine this.trans (le_of_eq ?_)
      push_cast; field_simp; ring
    linarith [h0]
  exact ⟨summable_of_sum_le hH0 hfin, tsum_le_of_sum_le hH0 hfin⟩

/-- the inner sums of X4b at a frequency `h` with `m ∣ h` -/
lemma o3_inner {m : ℕ} (hm : 0 < m) (T : ℕ) (ℓ a₀ s i h : ℤ) (hmh : (m : ℤ) ∣ h) :
    ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (((i - h : ℤ) : ℝ) * ((ℓ + (a₀ + κ) * s : ℤ) : ℝ) / m) =
      eX ((i : ℝ) * ((ℓ + a₀ * s : ℤ) : ℝ) / m) *
        ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX ((κ : ℝ) * ((i * s : ℤ) / (m : ℝ))) := by
  obtain ⟨k, hk⟩ := hmh
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun κ _ => ?_)
  have e : ((i - h : ℤ) : ℝ) * ((ℓ + (a₀ + κ) * s : ℤ) : ℝ) / m =
      ((i : ℝ) * ((ℓ + a₀ * s : ℤ) : ℝ) / m + (κ : ℝ) * ((i * s : ℤ) / (m : ℝ))) +
        ((-(k * (ℓ + (a₀ + κ) * s)) : ℤ) : ℝ) := by
    rw [hk]; push_cast; field_simp; ring
  rw [e, ← x1_eX_mul, o3_eX_int, mul_one, ← x1_eX_mul]
  ring

lemma o3_fej_le_one {T : ℕ} (hT : 1 ≤ T) (z : ℝ) :
    ‖∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX ((κ : ℝ) * z)‖ ≤ 1 := by
  refine (norm_sum_le _ _).trans ?_
  rw [← x1_wsum hT]
  refine Finset.sum_le_sum (fun κ _ => ?_)
  rw [norm_mul, x1_norm_eX, mul_one, Complex.norm_real, Real.norm_eq_abs]
  apply le_of_eq; apply abs_of_nonneg
  unfold wT; positivity

lemma o3_fej_zero {T : ℕ} (hT : 1 ≤ T) :
    ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX ((κ : ℝ) * 0) = 1 := by
  simp only [mul_zero, x1_eX_zero, mul_one]
  rw [← Complex.ofReal_sum, x1_wsum hT, Complex.ofReal_one]

/-- the norm of a sum given by a `HasSum` with a dominated norm sequence -/
lemma o3_norm_hasSum {f : ℤ → ℂ} {V : ℂ} (hf : HasSum f V) (H : ℤ → ℝ) (hH : ∀ i, ‖f i‖ ≤ H i)
    (hs : Summable H) : ‖V‖ ≤ ∑' i, H i := by
  rw [← hf.tsum_eq]
  have hn : Summable (fun i => ‖f i‖) := Summable.of_nonneg_of_le (fun i => norm_nonneg _) hH hs
  exact (norm_tsum_le_tsum_norm hn).trans (Summable.tsum_le_tsum hH hn hs)

/-- the same with the term `i = 0` taken out -/
lemma o3_norm_hasSum_sub {f : ℤ → ℂ} {V : ℂ} (hf : HasSum f V) (H : ℤ → ℝ) (hH : ∀ i, i ≠ 0 → ‖f i‖ ≤ H i)
    (hH0 : 0 ≤ H 0) (hs : Summable H) : ‖V - f 0‖ ≤ ∑' i, H i := by
  have hg : HasSum (fun i => f i - if i = 0 then f 0 else 0) (V - f 0) := by
    have := hf.sub (hasSum_ite_eq (0 : ℤ) (f 0))
    simpa using this
  refine o3_norm_hasSum hg H (fun i => ?_) hs
  by_cases hi : i = 0
  · subst hi; simp [hH0]
  · rw [if_neg hi, sub_zero]; exact hH i hi

end F12S.R10
