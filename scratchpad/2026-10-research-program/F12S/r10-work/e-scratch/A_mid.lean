
/-! ## 4. The unscaled mass -/

/-- the five terms of FB §3.1's formula: `i = 0, 1, −1` exactly, `i ≥ 2` and `i ≤ −2` by telescoping -/
noncomputable def o2_E (t : ℝ) : ℝ :=
  1 / (t * (1 - t ^ 2)) + 1 / ((1 - t) * t * (2 - t)) + 1 / ((1 + t) * t * (2 + t)) +
    1 / (2 * (1 - t) * (2 - t)) + 1 / (2 * (1 + t) * (2 + t))

lemma o2_not_int (t : ℝ) (h0 : 0 < t) (h1 : t < 1) (k : ℤ) : t ≠ k := by
  intro h
  have a : (0 : ℝ) < k := h ▸ h0
  have b : (k : ℝ) < 1 := h ▸ h1
  have a' : 0 < k := by exact_mod_cast a
  have b' : k < 1 := by exact_mod_cast b
  omega

lemma o2_term (t : ℝ) (ht0 : 0 < t) (ht1 : t ≤ 1 / 2) (i : ℤ) :
    ‖cSin2 ((i : ℝ) - t)‖ = Real.sin (π * t) / (2 * π) * (1 / (|(i : ℝ) - t| * |1 - ((i : ℝ) - t) ^ 2|)) := by
  have hn := o2_not_int t ht0 (by linarith)
  rw [o2_c_norm _ (by intro e; exact hn i (by linarith)) (by intro e; exact hn (i - 1) (by push_cast; linarith))
    (by intro e; exact hn (i + 1) (by push_cast; linarith)), o2_sin_shift,
    abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith [Real.pi_pos]))]
  ring

lemma o2_unscaled_pos (t : ℝ) (ht0 : 0 < t) (ht1 : t ≤ 1 / 2) (s : Finset ℤ) :
    ∑ i ∈ s, ‖cSin2 ((i : ℝ) - t)‖ ≤ Real.sin (π * t) / (2 * π) * o2_E t := by
  have hσ0 : 0 ≤ Real.sin (π * t) / (2 * π) :=
    div_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith [Real.pi_pos])) (by positivity)
  set G : ℤ → ℝ := fun i => 1 / (|(i : ℝ) - t| * |1 - ((i : ℝ) - t) ^ 2|) with hG
  have hG0 : ∀ i, 0 ≤ G i := fun i => by simp only [hG]; positivity
  rw [sum_congr rfl (fun i _ => o2_term t ht0 ht1 i), ← mul_sum]
  apply mul_le_mul_of_nonneg_left _ hσ0
  have e1 : ∑ i ∈ s.filter (fun i => 2 ≤ i), G i + ∑ i ∈ s.filter (fun i => ¬ 2 ≤ i), G i = ∑ i ∈ s, G i :=
    sum_filter_add_sum_filter_not _ _ _
  have e2 : ∑ i ∈ (s.filter (fun i => ¬ 2 ≤ i)).filter (fun i => i ≤ -2), G i +
      ∑ i ∈ (s.filter (fun i => ¬ 2 ≤ i)).filter (fun i => ¬ i ≤ -2), G i =
      ∑ i ∈ s.filter (fun i => ¬ 2 ≤ i), G i := sum_filter_add_sum_filter_not _ _ _
  have hR : ∑ i ∈ s.filter (fun i => 2 ≤ i), G i ≤ 1 / (2 * (1 - t) * (2 - t)) := by
    obtain ⟨M, hM⟩ := o2_cover G hG0 _ 2 (fun u hu => (mem_filter.mp hu).2)
    refine hM.trans ?_
    calc ∑ n ∈ range M, G (2 + n)
        = ∑ n ∈ range M, 1 / (((2 - t) + n - 1) * ((2 - t) + n) * ((2 - t) + n + 1)) := by
          refine sum_congr rfl (fun n _ => ?_)
          have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
          simp only [hG]
          push_cast
          rw [abs_of_pos (by linarith), abs_of_neg (by nlinarith)]
          congr 1; ring
      _ ≤ 1 / (2 * ((2 - t) - 1) * (2 - t)) := o2_tele (2 - t) (by linarith) M
      _ = 1 / (2 * (1 - t) * (2 - t)) := by ring_nf
  have hL : ∑ i ∈ (s.filter (fun i => ¬ 2 ≤ i)).filter (fun i => i ≤ -2), G i ≤
      1 / (2 * (1 + t) * (2 + t)) := by
    set s₂ := (s.filter (fun i => ¬ 2 ≤ i)).filter (fun i => i ≤ -2)
    have ee : ∑ i ∈ s₂, G i = ∑ j ∈ s₂.image (fun i => -i), G (-j) := by
      rw [Finset.sum_image (fun a _ b _ h => neg_injective h)]
      simp only [neg_neg]
    rw [ee]
    obtain ⟨M, hM⟩ := o2_cover (fun j => G (-j)) (fun j => hG0 _) _ 2 (fun j hj => by
      rw [Finset.mem_image] at hj
      obtain ⟨i, hi, rfl⟩ := hj
      have := (mem_filter.mp hi).2
      omega)
    refine hM.trans ?_
    calc ∑ n ∈ range M, G (-(2 + n))
        = ∑ n ∈ range M, 1 / (((2 + t) + n - 1) * ((2 + t) + n) * ((2 + t) + n + 1)) := by
          refine sum_congr rfl (fun n _ => ?_)
          have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
          simp only [hG]
          push_cast
          rw [abs_of_neg (by linarith), abs_of_neg (by nlinarith)]
          congr 1; ring
      _ ≤ 1 / (2 * ((2 + t) - 1) * (2 + t)) := o2_tele (2 + t) (by linarith) M
      _ = 1 / (2 * (1 + t) * (2 + t)) := by ring_nf
  have hMid : ∑ i ∈ (s.filter (fun i => ¬ 2 ≤ i)).filter (fun i => ¬ i ≤ -2), G i ≤
      1 / (t * (1 - t ^ 2)) + 1 / ((1 - t) * t * (2 - t)) + 1 / ((1 + t) * t * (2 + t)) := by
    calc _ ≤ ∑ i ∈ ({-1, 0, 1} : Finset ℤ), G i := by
          apply Finset.sum_le_sum_of_subset_of_nonneg
          · intro i hi
            simp only [mem_filter] at hi
            simp only [Finset.mem_insert, Finset.mem_singleton]
            omega
          · intros; exact hG0 _
      _ = G (-1) + G 0 + G 1 := by
          rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]; ring
      _ = _ := by
          simp only [hG]
          push_cast
          rw [zero_sub, abs_neg, abs_of_pos ht0, neg_sq, abs_of_pos (by nlinarith : (0 : ℝ) < 1 - t ^ 2),
            abs_of_neg (by linarith : (-1 : ℝ) - t < 0), abs_of_neg (by nlinarith : 1 - ((-1 : ℝ) - t) ^ 2 < 0),
            abs_of_pos (by linarith : (0 : ℝ) < 1 - t), abs_of_pos (by nlinarith : (0 : ℝ) < 1 - (1 - t) ^ 2)]
          have a1 : (1 : ℝ) - t ≠ 0 := by linarith
          have a2 : (2 : ℝ) - t ≠ 0 := by linarith
          have a3 : (1 : ℝ) + t ≠ 0 := by linarith
          have a4 : (2 : ℝ) + t ≠ 0 := by linarith
          have a5 : t ≠ 0 := ht0.ne'
          have a6 : (1 : ℝ) - t ^ 2 ≠ 0 := by nlinarith
          have a7 : -((-1 : ℝ) - t) ≠ 0 := by linarith
          have a8 : -(1 - ((-1 : ℝ) - t) ^ 2) ≠ 0 := by nlinarith
          have a9 : (1 : ℝ) - (1 - t) ^ 2 ≠ 0 := by nlinarith
          field_simp
          ring
  unfold o2_E
  linarith

lemma o2_E_pos (t : ℝ) (ht0 : 0 < t) (ht1 : t ≤ 1 / 2) : 0 < o2_E t := by
  unfold o2_E
  have a1 : (0 : ℝ) < 1 - t := by linarith
  have a2 : (0 : ℝ) < 2 - t := by linarith
  have a6 : (0 : ℝ) < 1 - t ^ 2 := by nlinarith
  positivity

noncomputable def o2_sUB (b : ℝ) : ℝ :=
  1 - 2 * ((3141592 / 1000000) * (1 - 2 * b) / 4 - ((3141592 / 1000000) * (1 - 2 * b) / 4) ^ 3 / 6) ^ 2

noncomputable def o2_Eub (a b : ℝ) : ℝ :=
  1 / (a * (1 - b ^ 2)) + 1 / ((1 - b) * a * (2 - b)) + 1 / ((1 + a) * a * (2 + a)) +
    1 / (2 * (1 - b) * (2 - b)) + 1 / (2 * (1 + a) * (2 + a))

lemma o2_sin_ub (b : ℝ) (hb0 : 0 ≤ b) (hb : b ≤ 1 / 2) : Real.sin (π * b) ≤ o2_sUB b := by
  set θ : ℝ := π * (1 - 2 * b) / 4 with hθ
  set y : ℝ := (3141592 / 1000000) * (1 - 2 * b) / 4 with hy
  have hs : Real.sin (π * b) = 1 - 2 * Real.sin θ ^ 2 := by
    rw [show π * b = π / 2 - 2 * θ by rw [hθ]; ring, Real.sin_pi_div_two_sub, Real.cos_two_mul]
    have := Real.sin_sq_add_cos_sq θ
    linarith
  have hp1 := Real.pi_gt_d6
  have hp2 := Real.pi_le_four
  have h12 : 0 ≤ 1 - 2 * b := by linarith
  have hyθ : y ≤ θ := by rw [hy, hθ]; nlinarith
  have hy0 : 0 ≤ y := by rw [hy]; positivity
  have hθ1 : θ ≤ 1 := by rw [hθ]; nlinarith
  have hz0 : 0 ≤ y - y ^ 3 / 6 := by nlinarith
  have hz : y - y ^ 3 / 6 ≤ θ - θ ^ 3 / 6 := by
    have := mul_nonneg (sub_nonneg.mpr hyθ) (show 0 ≤ 1 - (θ ^ 2 + θ * y + y ^ 2) / 6 by nlinarith)
    nlinarith
  have hsin := Real.sin_ge_sub_cube (show 0 ≤ θ by linarith)
  have hsq : (y - y ^ 3 / 6) ^ 2 ≤ Real.sin θ ^ 2 := pow_le_pow_left₀ hz0 (hz.trans hsin) 2
  rw [hs]
  unfold o2_sUB
  rw [← hy]
  linarith

lemma o2_piece (a b t : ℝ) (ha : 0 < a) (hat : a ≤ t) (htb : t ≤ b) (hb : b ≤ 1 / 2)
    (hnum : o2_sUB b * o2_Eub a b ≤ 113 / 100 * (2 * (3141592 / 1000000))) :
    Real.sin (π * t) / (2 * π) * o2_E t ≤ 113 / 100 := by
  have ht0 : 0 < t := by linarith
  have hp := Real.pi_gt_d6
  have hs0 : 0 ≤ Real.sin (π * t) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith [Real.pi_pos])
  have hsb : Real.sin (π * t) ≤ Real.sin (π * b) :=
    Real.sin_le_sin_of_le_of_le_pi_div_two (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
      (by nlinarith [Real.pi_pos])
  have hsU := o2_sin_ub b (by linarith) hb
  have hE : o2_E t ≤ o2_Eub a b := by
    unfold o2_E o2_Eub
    have b1 : (0 : ℝ) < 1 - b := by linarith
    have b2 : (0 : ℝ) < 2 - b := by linarith
    have b3 : (0 : ℝ) < 1 - b ^ 2 := by nlinarith
    have t3 : 1 - b ^ 2 ≤ 1 - t ^ 2 := by nlinarith
    have k1 : 1 / (t * (1 - t ^ 2)) ≤ 1 / (a * (1 - b ^ 2)) :=
      one_div_le_one_div_of_le (by positivity) (mul_le_mul hat t3 b3.le ht0.le)
    have k2 : 1 / ((1 - t) * t * (2 - t)) ≤ 1 / ((1 - b) * a * (2 - b)) :=
      one_div_le_one_div_of_le (by positivity)
        (mul_le_mul (mul_le_mul (by linarith) hat ha.le (by linarith)) (by linarith) b2.le (by nlinarith))
    have k3 : 1 / ((1 + t) * t * (2 + t)) ≤ 1 / ((1 + a) * a * (2 + a)) :=
      one_div_le_one_div_of_le (by positivity)
        (mul_le_mul (mul_le_mul (by linarith) hat ha.le (by linarith)) (by linarith) (by linarith)
          (by positivity))
    have k4 : 1 / (2 * (1 - t) * (2 - t)) ≤ 1 / (2 * (1 - b) * (2 - b)) :=
      one_div_le_one_div_of_le (by positivity)
        (mul_le_mul (by linarith) (by linarith) b2.le (by linarith))
    have k5 : 1 / (2 * (1 + t) * (2 + t)) ≤ 1 / (2 * (1 + a) * (2 + a)) :=
      one_div_le_one_div_of_le (by positivity)
        (mul_le_mul (by linarith) (by linarith) (by linarith) (by positivity))
    linarith
  have hE0 := o2_E_pos t ht0 (by linarith)
  have hU0 : 0 ≤ o2_sUB b := (Real.sin_nonneg_of_nonneg_of_le_pi (by nlinarith [Real.pi_pos])
    (by nlinarith [Real.pi_pos])).trans hsU
  have hprod : Real.sin (π * t) * o2_E t ≤ o2_sUB b * o2_Eub a b :=
    mul_le_mul (hsb.trans hsU) hE hE0.le hU0
  rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
  nlinarith

lemma o2_E_small (t : ℝ) (ht0 : 0 < t) (ht1 : t ≤ 3 / 20) :
    Real.sin (π * t) / (2 * π) * o2_E t ≤ 113 / 100 := by
  have hE0 := o2_E_pos t ht0 (by linarith)
  have hs : Real.sin (π * t) ≤ π * t := Real.sin_le (by positivity)
  have h1 : Real.sin (π * t) / (2 * π) * o2_E t ≤ t / 2 * o2_E t := by
    apply mul_le_mul_of_nonneg_right _ hE0.le
    rw [div_le_iff₀ (by positivity)]
    nlinarith [Real.pi_pos]
  refine h1.trans ?_
  have a1 : (0 : ℝ) < 1 - t := by linarith
  have a2 : (0 : ℝ) < 2 - t := by linarith
  have a6 : (0 : ℝ) < 1 - t ^ 2 := by nlinarith
  have hexp : t / 2 * o2_E t = (1 / (1 - t ^ 2) + 1 / ((1 - t) * (2 - t)) + 1 / ((1 + t) * (2 + t)) +
      t / (2 * (1 - t) * (2 - t)) + t / (2 * (1 + t) * (2 + t))) / 2 := by
    unfold o2_E
    field_simp
    ring
  rw [hexp]
  have k1 : 1 / (1 - t ^ 2) ≤ 400 / 391 := by
    rw [div_le_div_iff₀ a6 (by norm_num)]; nlinarith
  have k2 : 1 / ((1 - t) * (2 - t)) ≤ 400 / 629 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have k3 : 1 / ((1 + t) * (2 + t)) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have k4 : t / (2 * (1 - t) * (2 - t)) ≤ 3 / 20 / (2 * 629 / 400) := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have k5 : t / (2 * (1 + t) * (2 + t)) ≤ 3 / 20 / 4 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  linarith

lemma o2_E_num (t : ℝ) (ht0 : 0 < t) (ht1 : t ≤ 1 / 2) :
    Real.sin (π * t) / (2 * π) * o2_E t ≤ 113 / 100 := by
  rcases le_or_gt t (3 / 20) with hsm | ht
  · exact o2_E_small t ht0 hsm
  rcases le_or_gt t (16 / 100 : ℝ) with h0 | h0
  · exact o2_piece (15 / 100 : ℝ) (16 / 100 : ℝ) t (by norm_num) (by linarith) h0 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (17 / 100 : ℝ) with h1 | h1
  · exact o2_piece (16 / 100 : ℝ) (17 / 100 : ℝ) t (by norm_num) (by linarith) h1 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (18 / 100 : ℝ) with h2 | h2
  · exact o2_piece (17 / 100 : ℝ) (18 / 100 : ℝ) t (by norm_num) (by linarith) h2 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (19 / 100 : ℝ) with h3 | h3
  · exact o2_piece (18 / 100 : ℝ) (19 / 100 : ℝ) t (by norm_num) (by linarith) h3 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (20 / 100 : ℝ) with h4 | h4
  · exact o2_piece (19 / 100 : ℝ) (20 / 100 : ℝ) t (by norm_num) (by linarith) h4 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (21 / 100 : ℝ) with h5 | h5
  · exact o2_piece (20 / 100 : ℝ) (21 / 100 : ℝ) t (by norm_num) (by linarith) h5 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (22 / 100 : ℝ) with h6 | h6
  · exact o2_piece (21 / 100 : ℝ) (22 / 100 : ℝ) t (by norm_num) (by linarith) h6 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (23 / 100 : ℝ) with h7 | h7
  · exact o2_piece (22 / 100 : ℝ) (23 / 100 : ℝ) t (by norm_num) (by linarith) h7 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (24 / 100 : ℝ) with h8 | h8
  · exact o2_piece (23 / 100 : ℝ) (24 / 100 : ℝ) t (by norm_num) (by linarith) h8 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (25 / 100 : ℝ) with h9 | h9
  · exact o2_piece (24 / 100 : ℝ) (25 / 100 : ℝ) t (by norm_num) (by linarith) h9 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (26 / 100 : ℝ) with h10 | h10
  · exact o2_piece (25 / 100 : ℝ) (26 / 100 : ℝ) t (by norm_num) (by linarith) h10 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (27 / 100 : ℝ) with h11 | h11
  · exact o2_piece (26 / 100 : ℝ) (27 / 100 : ℝ) t (by norm_num) (by linarith) h11 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (28 / 100 : ℝ) with h12 | h12
  · exact o2_piece (27 / 100 : ℝ) (28 / 100 : ℝ) t (by norm_num) (by linarith) h12 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (29 / 100 : ℝ) with h13 | h13
  · exact o2_piece (28 / 100 : ℝ) (29 / 100 : ℝ) t (by norm_num) (by linarith) h13 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (30 / 100 : ℝ) with h14 | h14
  · exact o2_piece (29 / 100 : ℝ) (30 / 100 : ℝ) t (by norm_num) (by linarith) h14 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (31 / 100 : ℝ) with h15 | h15
  · exact o2_piece (30 / 100 : ℝ) (31 / 100 : ℝ) t (by norm_num) (by linarith) h15 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (32 / 100 : ℝ) with h16 | h16
  · exact o2_piece (31 / 100 : ℝ) (32 / 100 : ℝ) t (by norm_num) (by linarith) h16 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (33 / 100 : ℝ) with h17 | h17
  · exact o2_piece (32 / 100 : ℝ) (33 / 100 : ℝ) t (by norm_num) (by linarith) h17 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (34 / 100 : ℝ) with h18 | h18
  · exact o2_piece (33 / 100 : ℝ) (34 / 100 : ℝ) t (by norm_num) (by linarith) h18 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (35 / 100 : ℝ) with h19 | h19
  · exact o2_piece (34 / 100 : ℝ) (35 / 100 : ℝ) t (by norm_num) (by linarith) h19 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (36 / 100 : ℝ) with h20 | h20
  · exact o2_piece (35 / 100 : ℝ) (36 / 100 : ℝ) t (by norm_num) (by linarith) h20 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (37 / 100 : ℝ) with h21 | h21
  · exact o2_piece (36 / 100 : ℝ) (37 / 100 : ℝ) t (by norm_num) (by linarith) h21 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (38 / 100 : ℝ) with h22 | h22
  · exact o2_piece (37 / 100 : ℝ) (38 / 100 : ℝ) t (by norm_num) (by linarith) h22 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (39 / 100 : ℝ) with h23 | h23
  · exact o2_piece (38 / 100 : ℝ) (39 / 100 : ℝ) t (by norm_num) (by linarith) h23 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (40 / 100 : ℝ) with h24 | h24
  · exact o2_piece (39 / 100 : ℝ) (40 / 100 : ℝ) t (by norm_num) (by linarith) h24 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (41 / 100 : ℝ) with h25 | h25
  · exact o2_piece (40 / 100 : ℝ) (41 / 100 : ℝ) t (by norm_num) (by linarith) h25 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (42 / 100 : ℝ) with h26 | h26
  · exact o2_piece (41 / 100 : ℝ) (42 / 100 : ℝ) t (by norm_num) (by linarith) h26 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (43 / 100 : ℝ) with h27 | h27
  · exact o2_piece (42 / 100 : ℝ) (43 / 100 : ℝ) t (by norm_num) (by linarith) h27 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (44 / 100 : ℝ) with h28 | h28
  · exact o2_piece (43 / 100 : ℝ) (44 / 100 : ℝ) t (by norm_num) (by linarith) h28 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (45 / 100 : ℝ) with h29 | h29
  · exact o2_piece (44 / 100 : ℝ) (45 / 100 : ℝ) t (by norm_num) (by linarith) h29 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (46 / 100 : ℝ) with h30 | h30
  · exact o2_piece (45 / 100 : ℝ) (46 / 100 : ℝ) t (by norm_num) (by linarith) h30 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (47 / 100 : ℝ) with h31 | h31
  · exact o2_piece (46 / 100 : ℝ) (47 / 100 : ℝ) t (by norm_num) (by linarith) h31 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (48 / 100 : ℝ) with h32 | h32
  · exact o2_piece (47 / 100 : ℝ) (48 / 100 : ℝ) t (by norm_num) (by linarith) h32 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (49 / 100 : ℝ) with h33 | h33
  · exact o2_piece (48 / 100 : ℝ) (49 / 100 : ℝ) t (by norm_num) (by linarith) h33 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  exact o2_piece (49 / 100 : ℝ) (50 / 100 : ℝ) t (by norm_num) (by linarith) (by linarith) (by norm_num) (by norm_num [o2_sUB, o2_Eub])
