
lemma o2_unscaled (t : ℝ) (s : Finset ℤ) : ∑ i ∈ s, ‖cSin2 ((i : ℝ) - t)‖ ≤ 113 / 100 := by
  set k : ℤ := round t with hk
  set t₁ : ℝ := t - k with ht₁
  have habs : |t₁| ≤ 1 / 2 := abs_sub_round t
  have e : ∑ i ∈ s, ‖cSin2 ((i : ℝ) - t)‖ = ∑ j ∈ s.image (fun i => i - k), ‖cSin2 ((j : ℝ) - t₁)‖ := by
    rw [Finset.sum_image (fun a _ b _ h => by simpa using h)]
    refine sum_congr rfl (fun i _ => ?_)
    rw [ht₁]; push_cast; ring_nf
  rw [e]
  set s' := s.image (fun i => i - k)
  rcases lt_trichotomy t₁ 0 with hneg | hzero | hpos
  · have e2 : ∑ j ∈ s', ‖cSin2 ((j : ℝ) - t₁)‖ = ∑ j ∈ s'.image (fun j => -j), ‖cSin2 ((j : ℝ) - (-t₁))‖ := by
      rw [Finset.sum_image (fun a _ b _ h => neg_injective h)]
      refine sum_congr rfl (fun j _ => ?_)
      rw [← o2_c_neg]; congr 1; push_cast; ring
    rw [e2]
    have h1 : -t₁ ≤ 1 / 2 := by have := neg_abs_le t₁; linarith [abs_neg t₁]
    exact (o2_unscaled_pos (-t₁) (by linarith) (by rw [abs_of_neg hneg] at habs; linarith) _).trans
      (o2_E_num (-t₁) (by linarith) (by rw [abs_of_neg hneg] at habs; linarith))
  · rw [hzero]
    simp only [sub_zero]
    have hz : ∀ j ∈ s', ‖cSin2 (j : ℝ)‖ ≠ 0 → j ∈ ({-1, 0, 1} : Finset ℤ) := by
      intro j _ hj
      by_contra hn
      apply hj
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hn
      rw [o2_c_int, if_neg hn.2.1, if_neg (by omega), norm_zero]
    calc ∑ j ∈ s', ‖cSin2 (j : ℝ)‖ = ∑ j ∈ s'.filter (fun j => j ∈ ({-1, 0, 1} : Finset ℤ)), ‖cSin2 (j : ℝ)‖ :=
          (Finset.sum_filter_of_ne hz).symm
      _ ≤ ∑ j ∈ ({-1, 0, 1} : Finset ℤ), ‖cSin2 (j : ℝ)‖ :=
          Finset.sum_le_sum_of_subset_of_nonneg (fun j hj => (mem_filter.mp hj).2) (fun _ _ _ => norm_nonneg _)
      _ = 1 / 4 + 1 / 2 + 1 / 4 := by
          rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]
          push_cast
          rw [o2_cm1, o2_c0, o2_c1]
          norm_num
      _ ≤ 113 / 100 := by norm_num
  · exact (o2_unscaled_pos t₁ hpos (by rw [abs_of_pos hpos] at habs; exact habs) _).trans
      (o2_E_num t₁ hpos (by rw [abs_of_pos hpos] at habs; exact habs))

lemma o2_unscaled_tsum (t : ℝ) : Summable (fun i : ℤ => ‖cSin2 ((i : ℝ) - t)‖) ∧
    ∑' i : ℤ, ‖cSin2 ((i : ℝ) - t)‖ ≤ 113 / 100 :=
  ⟨summable_of_sum_le (fun _ => norm_nonneg _) (o2_unscaled t),
    tsum_le_of_sum_le' (by norm_num) (o2_unscaled t)⟩

/-! ## 5. The dilated mass (FB §3.2), `L = 1.14` -/

lemma o2_scaled (m : ℕ) (hm : 16000000 ≤ m) (t : ℝ) (s : Finset ℤ) :
    ∑ u ∈ s, ‖cSin2 ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖ ≤ 114 / 100 := by
  set lam : ℝ := (m : ℝ) / ((m : ℝ) + 1) with hlam
  have hm' : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hb : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hl0 : 999 / 1000 ≤ lam := by rw [hlam, le_div_iff₀ hb]; linarith
  have hl1 : lam ≤ 1 := by rw [hlam, div_le_iff₀ hb]; linarith
  have h1l : 1 - lam = 1 / ((m : ℝ) + 1) := by rw [hlam]; field_simp; ring
  set f : ℤ → ℝ := fun u => ‖cSin2 (lam * ((u : ℝ) - t))‖ with hf
  have e1 : ∑ u ∈ s.filter (fun u => ⌈t⌉ + 20 ≤ u), f u + ∑ u ∈ s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u), f u =
      ∑ u ∈ s, f u := sum_filter_add_sum_filter_not _ _ _
  have e2 : ∑ u ∈ (s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u)).filter (fun u => u ≤ ⌊t⌋ - 20), f u +
      ∑ u ∈ (s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u)).filter (fun u => ¬ u ≤ ⌊t⌋ - 20), f u =
      ∑ u ∈ s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u), f u := sum_filter_add_sum_filter_not _ _ _
  have hR := o2_tail lam t hl0 hl1 (⌈t⌉ + 20) 20 (by norm_num) (by push_cast; linarith [Int.le_ceil t])
    (s.filter (fun u => ⌈t⌉ + 20 ≤ u)) (fun u hu => (mem_filter.mp hu).2)
  have hL := o2_tail_neg lam t hl0 hl1 (⌊t⌋ - 20) 20 (by norm_num) (by push_cast; linarith [Int.floor_le t])
    ((s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u)).filter (fun u => u ≤ ⌊t⌋ - 20)) (fun u hu => (mem_filter.mp hu).2)
  set sM := (s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u)).filter (fun u => ¬ u ≤ ⌊t⌋ - 20) with hsM
  have hcard : (sM.card : ℝ) ≤ 40 := by
    have hsub : sM ⊆ Finset.Icc (⌊t⌋ - 19) (⌈t⌉ + 19) := by
      intro u hu
      simp only [hsM, mem_filter] at hu
      rw [Finset.mem_Icc]; omega
    have h1 := Finset.card_le_card hsub
    rw [Int.card_Icc] at h1
    have h2 := Int.ceil_le_floor_add_one t
    have h3 : sM.card ≤ 40 := by omega
    exact_mod_cast h3
  have hterm : ∀ u ∈ sM, f u ≤ ‖cSin2 ((u : ℝ) - t)‖ + 2 * π * (20 / ((m : ℝ) + 1)) := by
    intro u hu
    simp only [hsM, mem_filter] at hu
    have hu1 : (u : ℝ) ≤ t + 20 := by
      have : u ≤ ⌈t⌉ + 19 := by omega
      have h' : (u : ℝ) ≤ ((⌈t⌉ + 19 : ℤ) : ℝ) := by exact_mod_cast this
      push_cast at h'
      linarith [Int.ceil_lt_add_one t]
    have hu2 : t - 20 ≤ (u : ℝ) := by
      have : ⌊t⌋ - 19 ≤ u := by omega
      have h' : ((⌊t⌋ - 19 : ℤ) : ℝ) ≤ (u : ℝ) := by exact_mod_cast this
      push_cast at h'
      linarith [Int.sub_one_lt_floor t]
    have hw : |(u : ℝ) - t| ≤ 20 := abs_le.mpr ⟨by linarith, by linarith⟩
    have hd := o2_c_lip (lam * ((u : ℝ) - t)) ((u : ℝ) - t)
    have hn := norm_sub_norm_le (cSin2 (lam * ((u : ℝ) - t))) (cSin2 ((u : ℝ) - t))
    have hx : |lam * ((u : ℝ) - t) - ((u : ℝ) - t)| ≤ 20 / ((m : ℝ) + 1) := by
      rw [show lam * ((u : ℝ) - t) - ((u : ℝ) - t) = -((1 - lam) * ((u : ℝ) - t)) by ring, abs_neg, abs_mul,
        abs_of_nonneg (by linarith), h1l, one_div_mul_eq_div]
      exact div_le_div_of_nonneg_right hw hb.le
    have : 2 * π * |lam * ((u : ℝ) - t) - ((u : ℝ) - t)| ≤ 2 * π * (20 / ((m : ℝ) + 1)) := by gcongr
    simp only [hf]
    linarith
  have hM : ∑ u ∈ sM, f u ≤ 113 / 100 + 40 * (2 * π * (20 / ((m : ℝ) + 1))) := by
    calc ∑ u ∈ sM, f u ≤ ∑ u ∈ sM, (‖cSin2 ((u : ℝ) - t)‖ + 2 * π * (20 / ((m : ℝ) + 1))) := sum_le_sum hterm
      _ = ∑ u ∈ sM, ‖cSin2 ((u : ℝ) - t)‖ + sM.card * (2 * π * (20 / ((m : ℝ) + 1))) := by
          rw [sum_add_distrib, sum_const, nsmul_eq_mul]
      _ ≤ 113 / 100 + 40 * (2 * π * (20 / ((m : ℝ) + 1))) := by
          gcongr
          exact o2_unscaled t sM
  have hsmall : 40 * (2 * π * (20 / ((m : ℝ) + 1))) ≤ 1 / 2000 := by
    have hp := Real.pi_le_four
    rw [show 40 * (2 * π * (20 / ((m : ℝ) + 1))) = 1600 * π / ((m : ℝ) + 1) by ring, div_le_div_iff₀ hb (by norm_num)]
    nlinarith
  have : ∑ u ∈ s, f u ≤ 114 / 100 := by
    norm_num at hR hL
    linarith
  exact this

lemma o2_hL (m : ℕ) (hm : 16000000 ≤ m) : ∀ t : ℝ,
    Summable (fun u : ℤ => ‖cSin2 ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖) ∧
      ∑' u : ℤ, ‖cSin2 ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖ ≤ 114 / 100 :=
  fun t => ⟨summable_of_sum_le (fun _ => norm_nonneg _) (o2_scaled m hm t),
    tsum_le_of_sum_le' (by norm_num) (o2_scaled m hm t)⟩

end F12S.R10
