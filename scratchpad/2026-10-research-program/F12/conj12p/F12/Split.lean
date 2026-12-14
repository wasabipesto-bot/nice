import F12.Defs

/-!
# The median split and the half-sample lemma (BLUEPRINT-F12 §3.4–3.5; XII5 Lemma 4, XII7 Lemmas H, S)
-/

namespace F12

open Finset WeylTop

/-- **Median split** (XII5 Lemma 4, without distinctness and with `|I|, |J| ≥ T/2` only). -/
theorem median_split (T : ℕ) (a b : ℕ → ℕ) :
    ∃ I J : Finset ℕ, I ⊆ range T ∧ J ⊆ range T ∧ T ≤ 2 * I.card ∧ T ≤ 2 * J.card ∧
      ((∀ i ∈ I, ∀ j ∈ J, b j ≤ a i) ∨ (∀ i ∈ I, ∀ j ∈ J, a i < b j)) := by
  classical
  have hex : ∃ θ, T ≤ 2 * ((range T).filter (fun j => b j ≤ θ)).card := by
    refine ⟨(range T).sup b, ?_⟩
    rw [Finset.filter_true_of_mem (fun j hj => Finset.le_sup (f := b) hj), card_range]
    omega
  set θ := Nat.find hex with hθ
  have hJm : T ≤ 2 * ((range T).filter (fun j => b j ≤ θ)).card := Nat.find_spec hex
  have hJp : T ≤ 2 * ((range T).filter (fun j => θ ≤ b j)).card := by
    have hc := Finset.card_filter_add_card_filter_not (s := range T) (fun j => θ ≤ b j)
    rw [card_range] at hc
    rcases Nat.eq_zero_or_pos θ with h0 | hpos
    · rw [Finset.filter_true_of_mem (fun j _ => by rw [h0]; exact Nat.zero_le _), card_range]
      omega
    · have hmin := Nat.find_min hex (show θ - 1 < θ by omega)
      have he : (range T).filter (fun j => ¬ θ ≤ b j) = (range T).filter (fun j => b j ≤ θ - 1) :=
        Finset.filter_congr (fun j _ => by omega)
      rw [he] at hc
      omega
  have hc := Finset.card_filter_add_card_filter_not (s := range T) (fun i => θ ≤ a i)
  rw [card_range] at hc
  by_cases hI : T ≤ 2 * ((range T).filter (fun i => θ ≤ a i)).card
  · refine ⟨(range T).filter (fun i => θ ≤ a i), (range T).filter (fun j => b j ≤ θ),
      filter_subset _ _, filter_subset _ _, hI, hJm, Or.inl ?_⟩
    intro i hi j hj
    rw [Finset.mem_filter] at hi hj
    omega
  · refine ⟨(range T).filter (fun i => ¬ θ ≤ a i), (range T).filter (fun j => θ ≤ b j),
      filter_subset _ _, filter_subset _ _, by omega, hJp, Or.inr ?_⟩
    intro i hi j hj
    rw [Finset.mem_filter] at hi hj
    omega

/-- the pointwise majorant behind the half-sample lemma, `β = 7/10` -/
theorem majorant_unit {w : ℂ} (hw : ‖w‖ = 1) :
    w.re ≤ 99 / 280 + 1 / 2 * w.re + 5 / 28 * (w ^ 2).re ∧
      0 ≤ 99 / 280 + 1 / 2 * w.re + 5 / 28 * (w ^ 2).re := by
  have h1 : w.re ^ 2 + w.im ^ 2 = 1 := by
    have h := Complex.sq_norm w
    rw [hw, Complex.normSq_apply] at h
    nlinarith
  have h2 : (w ^ 2).re = w.re ^ 2 - w.im ^ 2 := by
    rw [pow_two, Complex.mul_re]; ring
  rw [h2]
  constructor <;> nlinarith [sq_nonneg (w.re - 7 / 10), sq_nonneg (w.re + 7 / 10)]

/-- **Half-sample lemma** (XII7 Lemma H with `β = 7/10` in place of `1/√2`): a sub-sum of unit
vectors is controlled by the first two moments of the whole sample. -/
theorem half_sample (T : ℕ) (w : ℕ → ℂ) (hw : ∀ i, ‖w i‖ = 1) {I : Finset ℕ} (hI : I ⊆ range T) :
    ‖∑ i ∈ I, w i‖ ≤ 99 / 280 * T + 1 / 2 * ‖∑ i ∈ range T, w i‖
      + 5 / 28 * ‖∑ i ∈ range T, w i ^ 2‖ := by
  obtain ⟨u, hu, huZ⟩ := Complex.exists_norm_mul_eq_self (∑ i ∈ I, w i)
  set v := (starRingEnd ℂ) u with hvdef
  have hv : ‖v‖ = 1 := by rw [hvdef, Complex.norm_conj, hu]
  have hvu : v * u = 1 := by
    rw [hvdef, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, hu]; simp
  have hZ : v * ∑ i ∈ I, w i = (‖∑ i ∈ I, w i‖ : ℂ) := by
    calc v * ∑ i ∈ I, w i = v * (u * (‖∑ i ∈ I, w i‖ : ℂ)) := by rw [huZ]
      _ = (‖∑ i ∈ I, w i‖ : ℂ) := by rw [← mul_assoc, hvu, one_mul]
  have hre : ‖∑ i ∈ I, w i‖ = ∑ i ∈ I, (v * w i).re := by
    have := congrArg Complex.re hZ
    rw [Complex.ofReal_re, Finset.mul_sum, Complex.re_sum] at this
    exact this.symm
  set M : ℂ → ℝ := fun z => 99 / 280 + 1 / 2 * z.re + 5 / 28 * (z ^ 2).re with hM
  have hMi : ∀ i, (v * w i).re ≤ M (v * w i) ∧ 0 ≤ M (v * w i) := by
    intro i
    exact majorant_unit (by rw [norm_mul, hv, hw i, one_mul])
  have hsum : ∑ i ∈ range T, M (v * w i)
      = 99 / 280 * T + 1 / 2 * (v * ∑ i ∈ range T, w i).re
        + 5 / 28 * (v ^ 2 * ∑ i ∈ range T, w i ^ 2).re := by
    have hpt : ∀ i, M (v * w i)
        = 99 / 280 + 1 / 2 * (v * w i).re + 5 / 28 * (v ^ 2 * w i ^ 2).re := fun i => by
      simp only [hM]; rw [mul_pow]
    rw [Finset.sum_congr rfl (fun i _ => hpt i), Finset.sum_add_distrib, Finset.sum_add_distrib,
      Finset.sum_const, card_range, nsmul_eq_mul, ← Finset.mul_sum, ← Finset.mul_sum,
      ← Complex.re_sum, ← Complex.re_sum, ← Finset.mul_sum, ← Finset.mul_sum]
    ring
  have b1 : (v * ∑ i ∈ range T, w i).re ≤ ‖∑ i ∈ range T, w i‖ :=
    (Complex.re_le_norm _).trans (by rw [norm_mul, hv, one_mul])
  have b2 : (v ^ 2 * ∑ i ∈ range T, w i ^ 2).re ≤ ‖∑ i ∈ range T, w i ^ 2‖ :=
    (Complex.re_le_norm _).trans (by rw [norm_mul, norm_pow, hv, one_pow, one_mul])
  calc ‖∑ i ∈ I, w i‖ = ∑ i ∈ I, (v * w i).re := hre
    _ ≤ ∑ i ∈ I, M (v * w i) := Finset.sum_le_sum (fun i _ => (hMi i).1)
    _ ≤ ∑ i ∈ range T, M (v * w i) :=
        Finset.sum_le_sum_of_subset_of_nonneg hI (fun i _ _ => (hMi i).2)
    _ ≤ _ := by rw [hsum]; linarith

/-- if no integer within `R` of `z` is divisible by `m`, then `‖z/m‖ ≥ (R+1)/m` -/
theorem distInt_ge {m : ℕ} (hm : 0 < m) {z : ℤ} {R : ℕ}
    (hR : ∀ r : ℤ, |r| ≤ R → ¬ (m : ℤ) ∣ z - r) :
    ((R : ℝ) + 1) / m ≤ distInt ((z : ℝ) / m) := by
  unfold distInt
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  set q := round ((z : ℝ) / m)
  have hr : ¬ |z - m * q| ≤ R := fun h => hR _ h ⟨q, by ring⟩
  have hr' : (R : ℝ) + 1 ≤ |((z - m * q : ℤ) : ℝ)| := by
    have : (R : ℤ) + 1 ≤ |z - m * q| := Int.add_one_le_of_lt (not_le.mp hr)
    exact_mod_cast this
  have : (z : ℝ) / m - q = ((z - m * q : ℤ) : ℝ) / m := by push_cast; field_simp
  rw [this, abs_div, abs_of_pos hm']
  gcongr

/-- **XII7 Lemma S**: the progression `(l + i s) mod m`, read on the circle `ℝ/bℤ`, `b = m + 1`:
its `h`-th moment is a geometric sum up to `2πhT/b`. -/
theorem ap_sum {m T : ℕ} (hm : 2 ≤ m) (l s h : ℕ) :
    ‖∑ i ∈ range T, ee ((h : ℝ) * (((l + i * s) % m : ℕ) : ℝ) / ((m : ℝ) + 1))‖
      ≤ ‖∑ i ∈ range T, ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i)‖
        + 2 * Real.pi * h * T / ((m : ℝ) + 1) := by
  have hm0 : (0 : ℝ) < m := by
    have : (2 : ℝ) ≤ m := by exact_mod_cast hm
    linarith
  set t : ℕ → ℝ := fun i => (h : ℝ) * (((l + i * s) % m : ℕ) : ℝ) / ((m : ℝ) * ((m : ℝ) + 1))
    with ht
  have hpt : ∀ i : ℕ, ee ((h : ℝ) * (((l + i * s) % m : ℕ) : ℝ) / ((m : ℝ) + 1))
      = ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i)
        + ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i) * (ee (-t i) - 1) := by
    intro i
    rw [show ∀ a e : ℂ, a + a * (e - 1) = a * e from fun a e => by ring]
    simp only [ht]
    rw [← ee_add]
    have hdm := Nat.div_add_mod (l + i * s) m
    generalize (l + i * s) % m = r at hdm ⊢
    generalize (l + i * s) / m = Q at hdm
    have hc : (m : ℝ) * Q + r = l + i * s := by exact_mod_cast hdm
    have hl : (l : ℝ) = m * Q + r - i * s := by linarith
    rw [hl, show (h : ℝ) * r / ((m : ℝ) + 1)
        = ((-((h * Q : ℕ) : ℤ) : ℤ) : ℝ) + ((h : ℝ) * (m * Q + r - i * s) / m
          + (h : ℝ) * s / m * i + -((h : ℝ) * r / ((m : ℝ) * ((m : ℝ) + 1)))) by
      push_cast; field_simp; ring]
    rw [ee_add, ee_intCast, one_mul]
  have hb : ∀ i ∈ range T, ‖ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i) * (ee (-t i) - 1)‖
      ≤ 2 * Real.pi * h / ((m : ℝ) + 1) := by
    intro i _
    have hr : (((l + i * s) % m : ℕ) : ℝ) ≤ m := by
      exact_mod_cast (Nat.mod_lt _ (by omega)).le
    have ht0 : 0 ≤ t i := by simp only [ht]; positivity
    have ht1 : t i ≤ h / ((m : ℝ) + 1) := by
      simp only [ht]
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      have := mul_le_mul_of_nonneg_left hr (show (0 : ℝ) ≤ h * ((m : ℝ) + 1) by positivity)
      linarith
    rw [norm_mul, norm_ee, one_mul, ee_eq]
    refine (Real.norm_exp_I_mul_ofReal_sub_one_le).trans ?_
    have hpi := Real.pi_pos
    rw [Real.norm_eq_abs, abs_of_nonpos (by nlinarith : 2 * Real.pi * -t i ≤ 0)]
    calc -(2 * Real.pi * -t i) = 2 * Real.pi * t i := by ring
      _ ≤ 2 * Real.pi * (h / ((m : ℝ) + 1)) := by gcongr
      _ = 2 * Real.pi * h / ((m : ℝ) + 1) := by ring
  have hsum : ∑ i ∈ range T, ee ((h : ℝ) * (((l + i * s) % m : ℕ) : ℝ) / ((m : ℝ) + 1))
      = ∑ i ∈ range T, ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i)
        + ∑ i ∈ range T, ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i) * (ee (-t i) - 1) := by
    rw [← sum_add_distrib]; exact sum_congr rfl fun i _ => hpt i
  have h2 : ‖∑ i ∈ range T, ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i) * (ee (-t i) - 1)‖
      ≤ 2 * Real.pi * h * T / ((m : ℝ) + 1) := by
    refine (norm_sum_le _ _).trans ?_
    refine (sum_le_sum hb).trans (le_of_eq ?_)
    rw [sum_const, card_range, nsmul_eq_mul]; ring
  rw [hsum]
  exact (norm_add_le _ _).trans (by linarith [h2])

theorem ap_sum_small {m T : ℕ} (hm : 2 ≤ m) (l s h R : ℕ)
    (hR : ∀ r : ℤ, |r| ≤ R → ¬ (m : ℤ) ∣ (h : ℤ) * s - r) :
    ‖∑ i ∈ range T, ee ((h : ℝ) * (((l + i * s) % m : ℕ) : ℝ) / ((m : ℝ) + 1))‖
      ≤ (m : ℝ) / (2 * ((R : ℝ) + 1)) + 2 * Real.pi * h * T / ((m : ℝ) + 1) := by
  have hm0 : (0 : ℝ) < m := by
    have : (2 : ℝ) ≤ m := by exact_mod_cast hm
    linarith
  have hd := distInt_ge (by omega : 0 < m) hR
  have hd' : ((R : ℝ) + 1) / m ≤ distInt ((h : ℝ) * s / m) := by
    have : ((((h : ℤ) * s : ℤ)) : ℝ) / m = (h : ℝ) * s / m := by push_cast; ring
    rwa [this] at hd
  have hL := linear_sum_bound ((h : ℝ) * l / m) ((h : ℝ) * s / m) T
  have hA : ‖∑ i ∈ range T, ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i)‖
      ≤ (m : ℝ) / (2 * ((R : ℝ) + 1)) := by
    have h1 : ‖∑ i ∈ range T, ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i)‖ * (((R : ℝ) + 1) / m)
        ≤ 1 / 2 := le_trans (mul_le_mul_of_nonneg_left hd' (norm_nonneg _)) hL
    rw [le_div_iff₀ (by positivity)]
    calc ‖∑ i ∈ range T, ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i)‖ * (2 * ((R : ℝ) + 1))
        = 2 * m * (‖∑ i ∈ range T, ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i)‖
            * (((R : ℝ) + 1) / m)) := by field_simp
      _ ≤ 2 * m * (1 / 2) := by gcongr
      _ = m := by ring
  linarith [ap_sum (T := T) hm l s h]

end F12
