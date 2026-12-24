import R10O2CaseIc

/-!
# Round 10, leg L13, part d: the median subcase `|s|ₘ < 100` of case I (`R10O2CaseId`)

Text: F §3.2 ("If `|s|ₘ < 70` we use the median choice itself"), FB §4 (`|s|ₘ < 100`). With X2b's threshold set
`J ⊆ [0, T)` of `bⱼ = [js]ₘ` and `s₀ ≡ s`, `|s₀| < 100` odd: `jᵢs₀` crosses at most 8 multiples of `m`
(`k = ⌊js₀/m⌋ ∈ [−4, 3]`, since `99T < 4m`); on each run `bⱼ = js₀ − km` is affine, so the selection is an interval
and its sum is a geometric sum with ratio `e(hs₀/b)`; at `h = jP`, `j ∉ 4ℤ`, `‖hs₀/b‖ ≥ .245`. Hence
`|Q(jP)| ≤ 8/(.49·n₂) ≤ 1/100`.
-/

namespace F12S.R10

open Real Finset F12S WeylTop

lemma o2_convex_sum (J : Finset ℕ) (hconv : ∀ a ∈ J, ∀ c ∈ J, ∀ b : ℕ, a ≤ b → b ≤ c → b ∈ J) (z : ℝ)
    (hz : 0 < |Real.sin (π * z)|) : ‖∑ j ∈ J, ee (z * j)‖ ≤ 1 / |Real.sin (π * z)| := by
  rcases J.eq_empty_or_nonempty with hJ | hJ
  · rw [hJ, sum_empty, norm_zero]; positivity
  · have hJeq : J = Finset.Ico (J.min' hJ) (J.max' hJ + 1) := by
      ext b
      rw [Finset.mem_Ico]
      constructor
      · intro hb; exact ⟨J.min'_le b hb, Nat.lt_succ_of_le (J.le_max' b hb)⟩
      · rintro ⟨h1, h2⟩
        exact hconv _ (J.min'_mem hJ) _ (J.max'_mem hJ) b h1 (by omega)
    rw [hJeq, Finset.sum_Ico_eq_sum_range]
    have e : ∑ k ∈ range (J.max' hJ + 1 - J.min' hJ), ee (z * ((J.min' hJ + k : ℕ) : ℝ)) =
        ee (z * (J.min' hJ : ℕ)) * ∑ k ∈ range (J.max' hJ + 1 - J.min' hJ), ee ((k : ℝ) * z) := by
      rw [mul_sum]; refine sum_congr rfl (fun k _ => ?_); rw [← ee_add]; congr 1; push_cast; ring
    have hne : Real.sin (Real.pi * z) ≠ 0 := by
      intro h; rw [h, abs_zero] at hz; exact lt_irrefl _ hz
    rw [e, norm_mul, norm_ee, one_mul, F12.norm_sum_ee_range _ _ hne]
    exact div_le_div_of_nonneg_right (Real.abs_sin_le_one _) (abs_nonneg _)

lemma o2_sin_far (z δ : ℝ) (hδ0 : 0 ≤ δ) (hδ : δ ≤ |z - round z|) : 2 * δ ≤ |Real.sin (π * z)| := by
  set w := z - round z with hw
  have hw1 : |w| ≤ 1 / 2 := abs_sub_round z
  have hpi := Real.pi_pos
  have hsw : |Real.sin (π * z)| = Real.sin (π * |w|) := by
    rw [← o2_sin_shift (round z) z, show π * ((round z : ℝ) - z) = -(π * w) by rw [hw]; ring,
      Real.sin_neg, abs_neg]
    rcases le_or_gt 0 w with h | h
    · rw [abs_of_nonneg h, abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
        (by nlinarith [abs_of_nonneg h]))]
    · rw [abs_of_neg h, abs_of_neg (Real.sin_neg_of_neg_of_neg_pi_lt (by nlinarith) (by nlinarith [abs_of_neg h])),
        ← Real.sin_neg, neg_mul_eq_mul_neg]
  rw [hsw]
  have := Real.mul_le_sin (x := π * |w|) (by positivity) (by nlinarith)
  have e : 2 / π * (π * |w|) = 2 * |w| := by field_simp
  linarith

lemma o2_Q_small {P : ℕ} (hP4 : 4000000 ≤ P) {T : ℕ} (hT1 : 100000 ≤ T) (hT : 20 * T ≤ 3 * P) (s : ℤ)
    (hs0 : 0 ≤ s) (hsm : s < 4 * (P : ℤ)) (hsodd : s % 2 = 1) (hnear : s < 100 ∨ 4 * (P : ℤ) - 100 < s)
    (θb : ℤ) (top : Bool) (jn : ℤ) (hjn : jn = 1 ∨ jn = 2 ∨ jn = 3 ∨ jn = 5 ∨ jn = 6 ∨ jn = 7) :
    ‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) * ∑ j ∈ (Finset.range T).filter (fun (j : ℕ) => if top then
        ((j : ℤ) * s) % ((4 * P : ℕ) : ℤ) < θb else θb ≤ ((j : ℤ) * s) % ((4 * P : ℕ) : ℤ)),
        eX (((jn * (P : ℤ) : ℤ) : ℝ) * ((((j : ℤ) * s) % ((4 * P : ℕ) : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1))‖
      ≤ 1 / 100 := by
  set m : ℤ := ((4 * P : ℕ) : ℤ) with hmdef
  have hm : m = 4 * P := by rw [hmdef]; push_cast; ring
  have hm0 : 0 < m := by rw [hm]; omega
  set J := (Finset.range T).filter (fun (j : ℕ) => if top then
        ((j : ℤ) * s) % m < θb else θb ≤ ((j : ℤ) * s) % m) with hJ
  -- the centred step
  set s₀ : ℤ := if s < 100 then s else s - m with hs₀
  have hs₀b : -100 < s₀ ∧ s₀ < 100 := by rw [hs₀]; split_ifs <;> omega
  have hs₀o : s₀ % 2 = 1 := by rw [hs₀]; split_ifs <;> omega
  have hs₀m : ∀ j : ℕ, ((j : ℤ) * s) % m = ((j : ℤ) * s₀) % m := by
    intro j
    rw [hs₀]; split_ifs
    · rfl
    · rw [show (j : ℤ) * (s - m) = (j : ℤ) * s + m * (-(j : ℤ)) by ring, Int.add_mul_emod_self_left]
  set kf : ℕ → ℤ := fun j => ((j : ℤ) * s₀) / m with hkf
  have hTR : (99 : ℤ) * T < 4 * m := by rw [hm]; omega
  have hmaps : ∀ j ∈ J, kf j ∈ Finset.Icc (-4 : ℤ) 3 := by
    intro j hj
    rw [hJ, mem_filter, mem_range] at hj
    have hjT : (j : ℤ) < T := by exact_mod_cast hj.1
    have hj0 : (0 : ℤ) ≤ j := Nat.cast_nonneg j
    have h1 : -(4 * m) ≤ (j : ℤ) * s₀ := by nlinarith
    have h2 : (j : ℤ) * s₀ < 4 * m := by nlinarith
    rw [Finset.mem_Icc]
    constructor
    · rw [hkf]; exact Int.le_ediv_of_mul_le hm0 (by linarith)
    · rw [hkf]; exact Int.lt_add_one_iff.mp (Int.ediv_lt_of_lt_mul hm0 (by linarith))
  -- the frequency `z = jP s₀/b`
  set H : ℝ := ((jn * (P : ℤ) : ℤ) : ℝ) with hH
  set z : ℝ := H * s₀ / ((m : ℝ) + 1) with hz
  have hmR : (m : ℝ) = 4 * P := by rw [hm]; push_cast; ring
  have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hzfar : 49 / 100 ≤ |Real.sin (π * z)| := by
    have hd : 245 / 1000 ≤ |z - round z| := by
      set N := round z
      have hne : jn * s₀ - 4 * N ≠ 0 := by
        intro h
        rcases hjn with h' | h' | h' | h' | h' | h' <;> subst h' <;> omega
      have h1 : (1 : ℝ) ≤ |((jn * s₀ - 4 * N : ℤ) : ℝ)| := by exact_mod_cast Int.one_le_abs hne
      have e : z - N = ((jn * s₀ - 4 * N : ℤ) : ℝ) / 4 - (jn : ℝ) * s₀ / (4 * ((m : ℝ) + 1)) := by
        rw [hz, hH, hmR]; push_cast; field_simp; ring
      have hjR : |(jn : ℝ)| ≤ 7 := by
        rcases hjn with h' | h' | h' | h' | h' | h' <;> subst h' <;> norm_num
      have hsR : |(s₀ : ℝ)| ≤ 100 := by
        rw [abs_le]; constructor <;> exact_mod_cast (by omega : _)
      have hnum : |(jn : ℝ) * s₀| ≤ 700 := by
        rw [abs_mul]; nlinarith [mul_le_mul hjR hsR (abs_nonneg _) (by norm_num)]
      have hden : (0 : ℝ) < 4 * ((m : ℝ) + 1) := by rw [hmR]; positivity
      have hcorr : |(jn : ℝ) * s₀ / (4 * ((m : ℝ) + 1))| ≤ 5 / 1000 := by
        rw [abs_div, abs_of_pos hden, div_le_iff₀ hden, hmR]
        nlinarith
      rw [e]
      have h2 : 1 / 4 ≤ |((jn * s₀ - 4 * N : ℤ) : ℝ) / 4| := by
        rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 4)]; linarith
      have h3 := abs_sub_abs_le_abs_sub (((jn * s₀ - 4 * N : ℤ) : ℝ) / 4) ((jn : ℝ) * s₀ / (4 * ((m : ℝ) + 1)))
      linarith
    have := o2_sin_far z (245 / 1000) (by norm_num) hd
    linarith
  have hzpos : 0 < |Real.sin (π * z)| := by linarith
  -- one run
  have hrun : ∀ k : ℤ, ‖∑ j ∈ J.filter (fun j => kf j = k),
      eX (H * ((((j : ℤ) * s) % m : ℤ) : ℝ) / ((m : ℝ) + 1))‖ ≤ 1 / |Real.sin (π * z)| := by
    intro k
    have hterm : ∀ j ∈ J.filter (fun j => kf j = k), eX (H * ((((j : ℤ) * s) % m : ℤ) : ℝ) / ((m : ℝ) + 1)) =
        ee (-(H * m * k) / ((m : ℝ) + 1)) * ee (z * j) := by
      intro j hj
      rw [mem_filter] at hj
      have hb : ((j : ℤ) * s) % m = (j : ℤ) * s₀ - m * k := by
        rw [hs₀m, Int.emod_def, ← hj.2]
      rw [hb, x4_eX, ← ee_add]
      congr 1
      rw [hz]; push_cast; ring
    rw [sum_congr rfl hterm, ← mul_sum, norm_mul, norm_ee, one_mul]
    apply o2_convex_sum _ _ z hzpos
    intro a ha c hc b hab hbc
    rw [mem_filter, hJ, mem_filter, mem_range] at ha hc ⊢
    have hbT : b < T := by omega
    have hya : (a : ℤ) * s₀ / m = k := ha.2
    have hyc : (c : ℤ) * s₀ / m = k := hc.2
    have hab' : (a : ℤ) ≤ b := by exact_mod_cast hab
    have hbc' : (b : ℤ) ≤ c := by exact_mod_cast hbc
    -- `b s₀` lies between `a s₀` and `c s₀`
    have hbet : ((a : ℤ) * s₀ ≤ (b : ℤ) * s₀ ∧ (b : ℤ) * s₀ ≤ (c : ℤ) * s₀) ∨
        ((c : ℤ) * s₀ ≤ (b : ℤ) * s₀ ∧ (b : ℤ) * s₀ ≤ (a : ℤ) * s₀) := by
      rcases le_or_gt 0 s₀ with h | h
      · left; constructor <;> nlinarith
      · right; constructor <;> nlinarith
    have hyb : (b : ℤ) * s₀ / m = k := by
      rcases hbet with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · have := Int.ediv_le_ediv hm0 h1
        have := Int.ediv_le_ediv hm0 h2
        omega
      · have := Int.ediv_le_ediv hm0 h1
        have := Int.ediv_le_ediv hm0 h2
        omega
    have hval : ∀ j : ℕ, (j : ℤ) * s₀ / m = k → ((j : ℤ) * s) % m = (j : ℤ) * s₀ - m * k := by
      intro j hj; rw [hs₀m, Int.emod_def, hj]
    refine ⟨⟨hbT, ?_⟩, hyb⟩
    have ha1 := ha.1.2
    have hc1 := hc.1.2
    rw [hval a hya] at ha1
    rw [hval c hyc] at hc1
    rw [hval b hyb]
    cases top
    · simp only [Bool.false_eq_true, ↓reduceIte] at ha1 hc1 ⊢
      rcases hbet with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith
    · simp only [↓reduceIte] at ha1 hc1 ⊢
      rcases hbet with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith
  -- all runs
  have hall : ‖∑ j ∈ J, eX (H * ((((j : ℤ) * s) % m : ℤ) : ℝ) / ((m : ℝ) + 1))‖ ≤ 8 * (1 / |Real.sin (π * z)|) := by
    rw [← Finset.sum_fiberwise_of_maps_to hmaps]
    refine (norm_sum_le _ _).trans ?_
    calc ∑ k ∈ Finset.Icc (-4 : ℤ) 3, ‖∑ j ∈ J.filter (fun j => kf j = k),
          eX (H * ((((j : ℤ) * s) % m : ℤ) : ℝ) / ((m : ℝ) + 1))‖
        ≤ ∑ k ∈ Finset.Icc (-4 : ℤ) 3, 1 / |Real.sin (π * z)| := sum_le_sum (fun k _ => hrun k)
      _ = 8 * (1 / |Real.sin (π * z)|) := by rw [sum_const]; simp
  have hn2 : (50000 : ℝ) ≤ (((T + 1) / 2 : ℕ) : ℝ) := by exact_mod_cast (by omega : 50000 ≤ (T + 1) / 2)
  rw [norm_mul, norm_div, norm_one, Complex.norm_natCast]
  have h16 : 8 * (1 / |Real.sin (π * z)|) ≤ 17 := by
    rw [mul_one_div, div_le_iff₀ hzpos]; linarith
  calc 1 / (((T + 1) / 2 : ℕ) : ℝ) * ‖∑ j ∈ J, eX (H * ((((j : ℤ) * s) % m : ℤ) : ℝ) / ((m : ℝ) + 1))‖
      ≤ 1 / 50000 * 17 := by
        apply mul_le_mul (one_div_le_one_div_of_le (by norm_num) hn2) (hall.trans h16) (norm_nonneg _)
          (by norm_num)
    _ ≤ 1 / 100 := by norm_num

end F12S.R10
