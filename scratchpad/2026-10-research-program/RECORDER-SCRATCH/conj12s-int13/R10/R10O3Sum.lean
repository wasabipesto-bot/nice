import R10O3Coef

/-!
# Round 10, leg L14, part 2 (`R10O3Sum`): the sums of `|c|` (FB §§3.1–3.2)

Unscaled: `Σ_{|i|≤N} |c(i − t)| ≤ 4/π` for `0 ≤ t ≤ 1/2` (telescoping, `cos πt ≤ 1 − 4t²`).
Dilated (`λ = m/b`, `1 − 10⁻⁷ ≤ λ ≤ 1`): every finite sum of `|c(λ(i − t))|` is `≤ 1.29` (`c` is `2π`-Lipschitz
for `|i| ≤ 40`, the tail `≤ .1601/(n(n−1))`), so the hypothesis `hL` of X5b holds with `L = 1.29`.
-/

namespace F12S.R10

open Real Finset

lemma o3_cos_le {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1 / 2) : Real.cos (π * t) ≤ 1 - 4 * t ^ 2 := by
  have hpi1 := Real.pi_gt_d2
  have hpi2 := Real.pi_lt_d2
  rcases le_or_gt t (3 / 10) with ht | ht
  · have hx : |π * t| ≤ 1 := by
      rw [abs_of_nonneg (by positivity)]; nlinarith
    have hb := Real.cos_bound hx
    rw [abs_of_nonneg (by positivity : (0:ℝ) ≤ π * t)] at hb
    have hb' := (abs_le.mp hb).2
    have h4 : π ^ 4 * t ^ 2 ≤ 98.5 * (9 / 100) := by
      have : π ^ 4 ≤ 98.5 := by nlinarith [pow_le_pow_left₀ (by positivity) hpi2.le 4]
      have : t ^ 2 ≤ 9 / 100 := by nlinarith
      nlinarith [sq_nonneg t]
    have key : π ^ 4 * t ^ 2 * (5 / 96) ≤ π ^ 2 / 2 - 4 := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_left key (sq_nonneg t)]
  · have hs : Real.cos (π * t) = Real.sin (π / 2 - π * t) := (Real.sin_pi_div_two_sub _).symm
    have hle := Real.sin_le (by nlinarith : (0:ℝ) ≤ π / 2 - π * t)
    nlinarith

lemma o3_tele {t : ℝ} (ht : t < 1 / 2) (N : ℕ) :
    ∑ j ∈ Finset.range N, 1 / (4 * ((j : ℝ) + 1 - t) ^ 2 - 1) =
      (1 / 2) * (1 / (1 - 2 * t) - 1 / (2 * N + 1 - 2 * t)) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, ih]
    have h1 : 0 < 2 * (N : ℝ) + 1 - 2 * t := by have := (Nat.cast_nonneg N : (0:ℝ) ≤ N); linarith
    have h2 : 0 < 2 * (N : ℝ) + 3 - 2 * t := by linarith
    have h3 : 0 < 1 - 2 * t := by linarith
    have hd : 4 * ((N : ℝ) + 1 - t) ^ 2 - 1 = (2 * N + 1 - 2 * t) * (2 * N + 3 - 2 * t) := by ring
    have e : (2 * ((N + 1 : ℕ) : ℝ) + 1 - 2 * t) = 2 * (N : ℝ) + 3 - 2 * t := by push_cast; ring
    rw [hd, e]
    field_simp
    ring

lemma o3_sum_sym (f : ℤ → ℝ) (N : ℕ) :
    ∑ i ∈ Finset.Icc (-(N : ℤ)) N, f i = f 0 + ∑ j ∈ Finset.range N, (f ((j : ℤ) + 1) + f (-((j : ℤ) + 1))) := by
  induction N with
  | zero => simp
  | succ N ih =>
    have hs : Finset.Icc (-((N + 1 : ℕ) : ℤ)) ((N + 1 : ℕ) : ℤ) =
        insert ((N : ℤ) + 1) (insert (-((N : ℤ) + 1)) (Finset.Icc (-(N : ℤ)) N)) := by
      ext i; simp only [Finset.mem_Icc, Finset.mem_insert]; push_cast; omega
    rw [hs, Finset.sum_insert (by simp only [Finset.mem_insert, Finset.mem_Icc]; omega),
      Finset.sum_insert (by simp only [Finset.mem_Icc]; omega), ih, Finset.sum_range_succ]
    ring

lemma o3_abs_cos_int (i : ℤ) (t : ℝ) : |Real.cos (π * ((i : ℝ) - t))| = |Real.cos (π * t)| := by
  rw [show π * ((i : ℝ) - t) = (i : ℝ) * π - π * t by ring, Real.cos_sub, Real.sin_int_mul_pi,
    zero_mul, add_zero, abs_mul]
  have h1 : Real.cos ((i : ℝ) * π) ^ 2 = 1 := by
    have := Real.sin_sq_add_cos_sq ((i : ℝ) * π); rw [Real.sin_int_mul_pi] at this; linarith
  have h2 : |Real.cos ((i : ℝ) * π)| = 1 := by
    have h3 := abs_nonneg (Real.cos ((i : ℝ) * π))
    have h4 : |Real.cos ((i : ℝ) * π)| ^ 2 = 1 := by rw [sq_abs]; exact h1
    nlinarith
  rw [h2, one_mul]

lemma o3_S {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1 / 2) (N : ℕ) :
    ∑ i ∈ Finset.Icc (-(N : ℤ)) N, ‖cSin ((i : ℝ) - t)‖ ≤ 4 / π := by
  have hpi := Real.pi_pos
  have hpi4 : π < 4 := by linarith [Real.pi_lt_d2]
  rw [o3_sum_sym]
  rcases eq_or_lt_of_le h1 with ht | ht
  · rw [ht]
    have hz : ∀ k : ℤ, k ≠ 0 → k ≠ 1 → ‖cSin ((k : ℝ) - 1 / 2)‖ = 0 := by
      intro k hk0 hk1
      have hne : 1 - 4 * ((k : ℝ) - 1 / 2) ^ 2 ≠ 0 := by
        intro h
        have h' : ((2 * k - 1) ^ 2 : ℤ) = 1 := by
          have : (((2 * k - 1) ^ 2 : ℤ) : ℝ) = 1 := by push_cast; nlinarith
          exact_mod_cast this
        have : k ≤ 1 ∧ 0 ≤ k := by constructor <;> nlinarith
        omega
      rw [o3_c_norm hne]
      have hc : Real.cos (π * ((k : ℝ) - 1 / 2)) = 0 :=
        Real.cos_eq_zero_iff.mpr ⟨k - 1, by push_cast; ring⟩
      rw [hc, abs_zero]; simp
    have h0' : ‖cSin (((0 : ℤ) : ℝ) - 1 / 2)‖ = 1 / 2 := by
      rw [show ((0 : ℤ) : ℝ) - 1 / 2 = (-1) / 2 by norm_num]; exact o3_c_half (Or.inr rfl)
    have hj : ∀ j ∈ Finset.range N, ‖cSin ((((j : ℤ) + 1 : ℤ) : ℝ) - 1 / 2)‖ +
        ‖cSin (((-((j : ℤ) + 1) : ℤ) : ℝ) - 1 / 2)‖ ≤ if j = 0 then 1 / 2 else 0 := by
      intro j _
      rw [hz (-((j : ℤ) + 1)) (by omega) (by omega), add_zero]
      split_ifs with hj0
      · rw [hj0]; push_cast
        rw [show (1 : ℝ) - 1 / 2 = 1 / 2 by norm_num]
        exact (o3_c_half (σ := 1) (Or.inl rfl)).le
      · rw [hz ((j : ℤ) + 1) (by omega) (by omega)]
    have hs := Finset.sum_le_sum hj
    rw [Finset.sum_ite_eq' (Finset.range N) 0 (fun _ => (1 / 2 : ℝ))] at hs
    have hs' : (if (0 : ℕ) ∈ Finset.range N then (1 / 2 : ℝ) else 0) ≤ 1 / 2 := by
      split_ifs <;> norm_num
    rw [h0']
    have : (1 : ℝ) ≤ 4 / π := by rw [le_div_iff₀ hpi]; linarith
    linarith
  · have hcos0 : 0 ≤ Real.cos (π * t) :=
      Real.cos_nonneg_of_mem_Icc ⟨by nlinarith, by nlinarith⟩
    set K := 2 * Real.cos (π * t) / π with hK
    have hK0 : 0 ≤ K := by positivity
    have hf : ∀ i : ℤ, 1 - 4 * ((i : ℝ) - t) ^ 2 ≠ 0 →
        ‖cSin ((i : ℝ) - t)‖ = K / |1 - 4 * ((i : ℝ) - t) ^ 2| := by
      intro i hne
      rw [o3_c_norm hne, o3_abs_cos_int, abs_of_nonneg hcos0, hK]
      field_simp
    have h12 : 0 < 1 - 2 * t := by linarith
    have h22 : 0 < 1 + 2 * t := by linarith
    have hf0 : ‖cSin (((0 : ℤ) : ℝ) - t)‖ = K / (1 - 4 * t ^ 2) := by
      have hp : 0 < 1 - 4 * t ^ 2 := by nlinarith
      rw [hf 0 (by push_cast; nlinarith), Int.cast_zero, zero_sub, neg_sq, abs_of_pos hp]
    have hfj : ∀ j ∈ Finset.range N, ‖cSin ((((j : ℤ) + 1 : ℤ) : ℝ) - t)‖ +
        ‖cSin (((-((j : ℤ) + 1) : ℤ) : ℝ) - t)‖ =
        K * (1 / (4 * ((j : ℝ) + 1 - t) ^ 2 - 1)) + K * (1 / (4 * ((j : ℝ) + 1 - -t) ^ 2 - 1)) := by
      intro j _
      have hjr : (0 : ℝ) ≤ j := Nat.cast_nonneg j
      have ha : 0 < 4 * ((j : ℝ) + 1 - t) ^ 2 - 1 := by nlinarith
      have hb : 0 < 4 * ((j : ℝ) + 1 - -t) ^ 2 - 1 := by nlinarith
      rw [hf _ (by push_cast; nlinarith), hf _ (by push_cast; nlinarith)]
      push_cast
      rw [show 1 - 4 * ((j : ℝ) + 1 - t) ^ 2 = -(4 * ((j : ℝ) + 1 - t) ^ 2 - 1) by ring,
        show 1 - 4 * (-((j : ℝ) + 1) - t) ^ 2 = -(4 * ((j : ℝ) + 1 - -t) ^ 2 - 1) by ring,
        abs_neg, abs_neg, abs_of_pos ha, abs_of_pos hb]
      ring
    rw [hf0, Finset.sum_congr rfl hfj, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
      o3_tele (by linarith) N, o3_tele (by linarith) N]
    have hN : (0:ℝ) ≤ N := Nat.cast_nonneg N
    have e1 : 0 < 2 * (N : ℝ) + 1 - 2 * t := by linarith
    have e2 : 0 < 2 * (N : ℝ) + 1 - 2 * -t := by linarith
    have hle : K / (1 - 4 * t ^ 2) + K * (1 / 2 * (1 / (1 - 2 * t) - 1 / (2 * ↑N + 1 - 2 * t))) +
        K * (1 / 2 * (1 / (1 - 2 * -t) - 1 / (2 * ↑N + 1 - 2 * -t))) ≤
        K / (1 - 4 * t ^ 2) + K * (1 / 2 * (1 / (1 - 2 * t))) + K * (1 / 2 * (1 / (1 - 2 * -t))) := by
      have a1 : 0 ≤ 1 / (2 * (N : ℝ) + 1 - 2 * t) := by positivity
      have a2 : 0 ≤ 1 / (2 * (N : ℝ) + 1 - 2 * -t) := by positivity
      nlinarith [mul_nonneg hK0 a1, mul_nonneg hK0 a2]
    have hfin : K / (1 - 4 * t ^ 2) + K * (1 / 2 * (1 / (1 - 2 * t))) + K * (1 / 2 * (1 / (1 - 2 * -t)))
        ≤ 4 / π := by
      have hp : 0 < 1 - 4 * t ^ 2 := by nlinarith
      have hq : (1 : ℝ) - 2 * -t ≠ 0 := by linarith
      have e : K / (1 - 4 * t ^ 2) + K * (1 / 2 * (1 / (1 - 2 * t))) + K * (1 / 2 * (1 / (1 - 2 * -t)))
          = 4 * Real.cos (π * t) / (π * (1 - 4 * t ^ 2)) := by
        have hp' : (1:ℝ) - 4 * t ^ 2 ≠ 0 := hp.ne'
        have h12' : (1:ℝ) - 2 * t ≠ 0 := h12.ne'
        have h22' : (1:ℝ) + 2 * t ≠ 0 := h22.ne'
        rw [hK, show (1:ℝ) - 2 * -t = 1 + 2 * t by ring,
          show (1:ℝ) - 4 * t ^ 2 = (1 - 2 * t) * (1 + 2 * t) by ring]
        field_simp
        ring
      rw [e, div_le_div_iff₀ (by positivity) hpi]
      nlinarith [o3_cos_le h0 h1]
    linarith

lemma o3_tele2 {N : ℕ} (hN : 1 ≤ N) (M : ℕ) (hM : N ≤ M) :
    ∑ j ∈ Finset.Ico N M, 1 / (((j : ℝ) + 1) * j) = 1 / N - 1 / M := by
  induction M, hM using Nat.le_induction with
  | base => simp
  | succ M hNM ih =>
    rw [Finset.sum_Ico_succ_top hNM, ih]
    have : (1:ℝ) ≤ M := by exact_mod_cast hN.trans hNM
    push_cast
    field_simp
    ring

lemma o3_near {t₀ lam : ℝ} (hl0 : 1 - 1 / 10 ^ 7 ≤ lam) (hl1 : lam ≤ 1) (i : ℤ) (hi : |(i : ℝ) - t₀| ≤ 41) :
    ‖cSin (lam * ((i : ℝ) - t₀))‖ ≤ ‖cSin ((i : ℝ) - t₀)‖ + 2 * π * (41 / 10 ^ 7) := by
  have h := o3_c_lip (lam * ((i : ℝ) - t₀)) ((i : ℝ) - t₀)
  have h2 : |lam * ((i : ℝ) - t₀) - ((i : ℝ) - t₀)| ≤ 41 / 10 ^ 7 := by
    rw [show lam * ((i : ℝ) - t₀) - ((i : ℝ) - t₀) = -((1 - lam) * ((i : ℝ) - t₀)) by ring, abs_neg,
      abs_mul, abs_of_nonneg (by linarith : (0:ℝ) ≤ 1 - lam)]
    have : 1 - lam ≤ 1 / 10 ^ 7 := by linarith
    calc (1 - lam) * |(i : ℝ) - t₀| ≤ (1 / 10 ^ 7) * 41 := by
          apply mul_le_mul this hi (abs_nonneg _) (by norm_num)
      _ = 41 / 10 ^ 7 := by ring
  have h3 := norm_sub_norm_le (cSin (lam * ((i : ℝ) - t₀))) (cSin ((i : ℝ) - t₀))
  have : 2 * π * |lam * ((i : ℝ) - t₀) - ((i : ℝ) - t₀)| ≤ 2 * π * (41 / 10 ^ 7) := by gcongr
  linarith

lemma o3_far {t₀ lam : ℝ} (h0 : 0 ≤ t₀) (h1 : t₀ ≤ 1 / 2) (hl0 : 1 - 1 / 10 ^ 7 ≤ lam) (hl1 : lam ≤ 1)
    (n : ℕ) (hn : 40 ≤ n) (i : ℤ) (hi : i = (n : ℤ) + 1 ∨ i = -((n : ℤ) + 1)) :
    ‖cSin (lam * ((i : ℝ) - t₀))‖ ≤ 0.1601 / (((n : ℝ) + 1) * n) := by
  have hnr : (40 : ℝ) ≤ n := by exact_mod_cast hn
  have hpi := Real.pi_gt_d2
  set v := lam * ((i : ℝ) - t₀) with hv
  have hd : (n : ℝ) + 1 / 2 ≤ |(i : ℝ) - t₀| := by
    rcases hi with hi | hi <;> rw [hi] <;> push_cast
    · rw [abs_of_nonneg (by linarith)]; linarith
    · rw [abs_of_neg (by linarith)]; linarith
  have hl : (0:ℝ) < lam := by linarith
  have hv2 : lam ^ 2 * ((n : ℝ) + 1 / 2) ^ 2 ≤ v ^ 2 := by
    rw [hv, mul_pow, ← sq_abs ((i : ℝ) - t₀)]
    gcongr
  have hl2 : (0.9999998 : ℝ) ≤ lam ^ 2 := by nlinarith
  have hv3 : 3.99 * (((n : ℝ) + 1) * n) ≤ 4 * v ^ 2 - 1 := by nlinarith
  have hne : 1 - 4 * v ^ 2 ≠ 0 := by nlinarith
  rw [o3_c_norm hne, abs_of_neg (by nlinarith : 1 - 4 * v ^ 2 < 0), neg_sub]
  have hc := Real.abs_cos_le_one (π * v)
  have hpos : 0 < 4 * v ^ 2 - 1 := by nlinarith
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hnn : 0 ≤ ((n : ℝ) + 1) * n := by positivity
  have A : 2 * |Real.cos (π * v)| * (((n : ℝ) + 1) * n) ≤ 2 * (((n : ℝ) + 1) * n) := by nlinarith
  have B1 := mul_le_mul_of_nonneg_left hv3 (by positivity : (0:ℝ) ≤ 0.1601 * π)
  have B2 : 2 * (((n : ℝ) + 1) * n) ≤ 0.1601 * π * (3.99 * (((n : ℝ) + 1) * n)) := by nlinarith
  linarith

lemma o3_dilS {t₀ lam : ℝ} (h0 : 0 ≤ t₀) (h1 : t₀ ≤ 1 / 2) (hl0 : 1 - 1 / 10 ^ 7 ≤ lam) (hl1 : lam ≤ 1)
    (M : ℕ) (hM : 40 ≤ M) :
    ∑ i ∈ Finset.Icc (-(M : ℤ)) M, ‖cSin (lam * ((i : ℝ) - t₀))‖ ≤ 1.29 := by
  have hpi1 := Real.pi_gt_d2
  have hpi2 := Real.pi_lt_d2
  rw [o3_sum_sym, ← Finset.sum_range_add_sum_Ico _ hM]
  set δ : ℝ := 2 * π * (41 / 10 ^ 7) with hδ
  have hS := o3_S h0 h1 40
  rw [o3_sum_sym] at hS
  have hnear0 := o3_near (t₀ := t₀) hl0 hl1 0 (by push_cast; rw [zero_sub, abs_neg, abs_of_nonneg h0]; linarith)
  have hnear : ∀ j ∈ Finset.range 40,
      ‖cSin (lam * ((((j : ℤ) + 1 : ℤ) : ℝ) - t₀))‖ + ‖cSin (lam * ((((-((j : ℤ) + 1)) : ℤ) : ℝ) - t₀))‖ ≤
      (‖cSin ((((j : ℤ) + 1 : ℤ) : ℝ) - t₀)‖ + ‖cSin ((((-((j : ℤ) + 1)) : ℤ) : ℝ) - t₀)‖) + 2 * δ := by
    intro j hj
    have hj' : (j : ℝ) ≤ 39 := by
      have := Finset.mem_range.mp hj; exact_mod_cast (by omega : j ≤ 39)
    have hjr : (0 : ℝ) ≤ j := Nat.cast_nonneg j
    have a := o3_near (t₀ := t₀) hl0 hl1 ((j : ℤ) + 1) (by
      push_cast; rw [abs_le]; constructor <;> linarith)
    have b := o3_near (t₀ := t₀) hl0 hl1 (-((j : ℤ) + 1)) (by
      push_cast; rw [abs_le]; constructor <;> linarith)
    linarith
  have hfar : ∀ j ∈ Finset.Ico 40 M,
      ‖cSin (lam * ((((j : ℤ) + 1 : ℤ) : ℝ) - t₀))‖ + ‖cSin (lam * ((((-((j : ℤ) + 1)) : ℤ) : ℝ) - t₀))‖ ≤
      0.3202 * (1 / (((j : ℝ) + 1) * j)) := by
    intro j hj
    have hj40 : 40 ≤ j := (Finset.mem_Ico.mp hj).1
    have a := o3_far h0 h1 hl0 hl1 j hj40 ((j : ℤ) + 1) (Or.inl rfl)
    have b := o3_far h0 h1 hl0 hl1 j hj40 (-((j : ℤ) + 1)) (Or.inr rfl)
    have : 0.1601 / (((j : ℝ) + 1) * j) + 0.1601 / (((j : ℝ) + 1) * j) =
      0.3202 * (1 / (((j : ℝ) + 1) * j)) := by ring
    linarith
  have hn : ∑ j ∈ Finset.range 40,
      (‖cSin (lam * ((((j : ℤ) + 1 : ℤ) : ℝ) - t₀))‖ + ‖cSin (lam * ((((-((j : ℤ) + 1)) : ℤ) : ℝ) - t₀))‖) ≤
      ∑ j ∈ Finset.range 40,
      (‖cSin ((((j : ℤ) + 1 : ℤ) : ℝ) - t₀)‖ + ‖cSin ((((-((j : ℤ) + 1)) : ℤ) : ℝ) - t₀)‖) + 40 * (2 * δ) := by
    calc _ ≤ _ := Finset.sum_le_sum hnear
      _ = _ := by rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul]; push_cast; ring
  have hf := Finset.sum_le_sum hfar
  rw [← Finset.mul_sum, o3_tele2 (by norm_num) M hM] at hf
  have hM' : (0 : ℝ) ≤ 1 / (M : ℝ) := by positivity
  have h4 : 4 / π ≤ 1.2739 := by rw [div_le_iff₀ (by positivity)]; nlinarith
  have hδ' : δ ≤ 0.0000259 := by rw [hδ]; nlinarith
  push_cast at hn hf hnear0 hS ⊢
  linarith

/-- every finite sum of the dilated `|c|` is `≤ 1.29`, for every real `t` -/
lemma o3_dil_fin {lam : ℝ} (hl0 : 1 - 1 / 10 ^ 7 ≤ lam) (hl1 : lam ≤ 1) (t : ℝ) (s : Finset ℤ) :
    ∑ i ∈ s, ‖cSin (lam * ((i : ℝ) - t))‖ ≤ 1.29 := by
  -- the bound for `t₀ ∈ [0, 1/2]` and any finset
  have hgen : ∀ t₀ : ℝ, 0 ≤ t₀ → t₀ ≤ 1 / 2 → ∀ s' : Finset ℤ,
      ∑ i ∈ s', ‖cSin (lam * ((i : ℝ) - t₀))‖ ≤ 1.29 := by
    intro t₀ h0 h1 s'
    set M : ℕ := 40 + s'.sup Int.natAbs with hM
    have hsub : s' ⊆ Finset.Icc (-(M : ℤ)) M := by
      intro i hi
      have := Finset.le_sup (f := Int.natAbs) hi
      simp only [Finset.mem_Icc]; omega
    exact (Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => norm_nonneg _)).trans
      (o3_dilS h0 h1 hl0 hl1 M (by omega))
  set n : ℤ := ⌊t + 1 / 2⌋ with hn
  have hn1 : (n : ℝ) ≤ t + 1 / 2 := Int.floor_le _
  have hn2 : t + 1 / 2 < (n : ℝ) + 1 := Int.lt_floor_add_one _
  rcases le_or_gt (n : ℝ) t with hr | hr
  · -- t₀ = t − n ∈ [0, 1/2]
    have h := hgen (t - n) (by linarith) (by linarith) (s.image (fun i => i - n))
    rw [Finset.sum_image (fun a _ b _ h => by simpa using h)] at h
    refine le_of_eq_of_le (Finset.sum_congr rfl (fun i _ => ?_)) h
    push_cast; ring_nf
  · -- t₀ = n − t ∈ (0, 1/2]
    have h := hgen (n - t) (by linarith) (by linarith) (s.image (fun i => n - i))
    rw [Finset.sum_image (fun a _ b _ h => by simpa using h)] at h
    refine le_of_eq_of_le (Finset.sum_congr rfl (fun i _ => ?_)) h
    rw [← o3_c_norm_neg]
    push_cast; ring_nf

/-- the hypothesis `hL` of X5b with `L = 1.29` (for `m ≥ 10⁷`) -/
lemma o3_hL {m : ℕ} (hm : 10 ^ 7 ≤ m) (t : ℝ) :
    Summable (fun u : ℤ => ‖cSin ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖) ∧
      ∑' u : ℤ, ‖cSin ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖ ≤ 1.29 := by
  have hmr : (10 ^ 7 : ℝ) ≤ m := by exact_mod_cast hm
  have hl0 : 1 - 1 / 10 ^ 7 ≤ (m : ℝ) / ((m : ℝ) + 1) := by
    rw [le_div_iff₀ (by positivity)]
    nlinarith
  have hl1 : (m : ℝ) / ((m : ℝ) + 1) ≤ 1 := by
    rw [div_le_one (by positivity)]; linarith
  constructor
  · exact summable_of_sum_le (fun _ => norm_nonneg _) (fun s => o3_dil_fin hl0 hl1 t s)
  · exact tsum_le_of_sum_le (fun _ => norm_nonneg _) (fun s => o3_dil_fin hl0 hl1 t s)

end F12S.R10
