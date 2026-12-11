import DigitSumCrude.Unimodal
import DigitSumCore.Phi

/-!
# The maximum of `U_N` and its Lipschitz bound (BLUEPRINT §3.15, D6.6, D6.3)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-! ### D6.6: the maximum -/

/-- `distInt x = x` on `[0, 1/2]` -/
theorem distInt_of_le_half {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 2) : distInt x = x := by
  apply le_antisymm
  · have := distInt_le x 0
    simpa [abs_of_nonneg h0] using this
  · unfold distInt
    rcases le_or_gt (round x) 0 with h | h
    · have : ((round x : ℤ) : ℝ) ≤ 0 := by exact_mod_cast h
      rw [abs_of_nonneg (by linarith)]; linarith
    · have h' : (1 : ℤ) ≤ round x := by omega
      have : (1 : ℝ) ≤ ((round x : ℤ) : ℝ) := by exact_mod_cast h'
      rw [abs_of_nonpos (by linarith)]; linarith

/-- the Fourier bound: `n · U_N(x₀) ≤ Σ_{k<n} ‖φ(k/n)‖^N` -/
theorem U_le_fourier {b N n : ℕ} (hb : 0 < b) (hn : 0 < n) (x₀ : ℤ) :
    (n : ℝ) * U b N x₀ ≤ ∑ k ∈ range n, ‖phi b ((k : ℝ) / n)‖ ^ N := by
  have key : ∑ k ∈ range n, phi b (-((k : ℝ) / n)) ^ N * ee (-((k : ℝ) / n * x₀))
      = ∑ x ∈ Icc (0 : ℤ) (N * ((b : ℤ) - 1)),
          (U b N x : ℂ) * (if (n : ℤ) ∣ (x - x₀) then (n : ℂ) else 0) := by
    simp_rw [U_char hb N, sum_mul]
    rw [sum_comm]
    refine sum_congr rfl fun x _ => ?_
    rw [← sum_ee_div n hn (x - x₀), mul_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [mul_assoc, ← ee_add]
    congr 2
    have hn' : (n : ℝ) ≠ 0 := by positivity
    push_cast
    field_simp
    ring
  have hreal : ∑ x ∈ Icc (0 : ℤ) (N * ((b : ℤ) - 1)),
      (U b N x : ℂ) * (if (n : ℤ) ∣ (x - x₀) then (n : ℂ) else 0)
      = ((∑ x ∈ Icc (0 : ℤ) (N * ((b : ℤ) - 1)),
          U b N x * (if (n : ℤ) ∣ (x - x₀) then (n : ℝ) else 0) : ℝ) : ℂ) := by
    push_cast
    refine sum_congr rfl fun x _ => ?_
    split_ifs <;> simp
  have hnn : ∀ x, 0 ≤ U b N x * (if (n : ℤ) ∣ (x - x₀) then (n : ℝ) else 0) := by
    intro x; apply mul_nonneg (U_nonneg b N x); split_ifs <;> positivity
  have hlow : (n : ℝ) * U b N x₀ ≤ ∑ x ∈ Icc (0 : ℤ) (N * ((b : ℤ) - 1)),
      U b N x * (if (n : ℤ) ∣ (x - x₀) then (n : ℝ) else 0) := by
    by_cases hx : x₀ ∈ Icc (0 : ℤ) (N * ((b : ℤ) - 1))
    · have := single_le_sum (fun x _ => hnn x) hx
      simpa [mul_comm] using this
    · have : U b N x₀ = 0 := by
        by_contra h; exact hx (mem_Icc.2 (U_support h))
      rw [this, mul_zero]
      exact sum_nonneg fun x _ => hnn x
  have hup : ‖∑ k ∈ range n, phi b (-((k : ℝ) / n)) ^ N * ee (-((k : ℝ) / n * x₀))‖
      ≤ ∑ k ∈ range n, ‖phi b ((k : ℝ) / n)‖ ^ N := by
    refine le_trans (norm_sum_le _ _) (le_of_eq (sum_congr rfl fun k _ => ?_))
    rw [norm_mul, norm_ee, mul_one, norm_pow, phi_neg, Complex.norm_conj]
  rw [key, hreal, Complex.norm_real, Real.norm_of_nonneg (sum_nonneg fun x _ => hnn x)] at hup
  linarith

/-- the near frequencies -/
theorem phi_pow_le_near {b N R : ℕ} (hb : 10 ≤ b) (hR : 1 ≤ R) (hRN : R ^ 2 ≤ N) {j : ℕ}
    (hj1 : 1 ≤ j) (hjR : j ≤ R) :
    ‖phi b ((j : ℝ) / ((b : ℝ) * R))‖ ^ N ≤ 25 / (9 * (j : ℝ) ^ 2) := by
  have hb' : (10 : ℝ) ≤ b := by exact_mod_cast hb
  have hR' : (1 : ℝ) ≤ R := by exact_mod_cast hR
  have hj' : (1 : ℝ) ≤ j := by exact_mod_cast hj1
  have hjR' : (j : ℝ) ≤ R := by exact_mod_cast hjR
  have hRN' : (R : ℝ) ^ 2 ≤ N := by exact_mod_cast hRN
  have hbR : (0 : ℝ) < (b : ℝ) * R := by positivity
  have ht0 : 0 ≤ (j : ℝ) / ((b : ℝ) * R) := by positivity
  have htb : (j : ℝ) / ((b : ℝ) * R) ≤ 1 / b := by
    rw [div_le_div_iff₀ hbR (by positivity)]; nlinarith
  have ht2 : (j : ℝ) / ((b : ℝ) * R) ≤ 1 / 2 :=
    le_trans htb (by rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith)
  have hd : distInt ((j : ℝ) / ((b : ℝ) * R)) = (j : ℝ) / ((b : ℝ) * R) :=
    distInt_of_le_half ht0 ht2
  have hnear := norm_phi_le_near (by omega : 2 ≤ b) (hd ▸ htb)
  rw [hd] at hnear
  set c : ℝ := ((b : ℝ) - 1) ^ 3 / (2 * (b : ℝ) ^ 3) with hc
  have hy : ((b : ℝ) - 1) ^ 3 * ((j : ℝ) / ((b : ℝ) * R)) ^ 2 / (2 * b)
      = c * (j : ℝ) ^ 2 / (R : ℝ) ^ 2 := by
    rw [hc]; field_simp
  rw [hy] at hnear
  have hc0 : 9 / 25 ≤ c := by
    rw [hc, le_div_iff₀ (by positivity)]
    obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 ≤ k ∧ (b : ℝ) = 10 + k := ⟨b - 10, by linarith, by ring⟩
    rw [hk]
    nlinarith [mul_nonneg hk0 hk0, mul_nonneg (mul_nonneg hk0 hk0) hk0]
  have hc1 : c ≤ 1 / 2 := by
    rw [hc, div_le_iff₀ (by positivity)]
    have : ((b : ℝ) - 1) ^ 3 ≤ (b : ℝ) ^ 3 := pow_le_pow_left₀ (by linarith) (by linarith) 3
    linarith
  set y : ℝ := c * (j : ℝ) ^ 2 / (R : ℝ) ^ 2 with hydef
  have hy0 : 0 ≤ y := by rw [hydef]; positivity
  have hjr2 : (j : ℝ) ^ 2 / (R : ℝ) ^ 2 ≤ 1 := by
    rw [div_le_one (by positivity)]; nlinarith
  have hy1 : y ≤ 1 := by
    have : y = c * ((j : ℝ) ^ 2 / (R : ℝ) ^ 2) := by rw [hydef]; ring
    rw [this]; nlinarith [div_nonneg (sq_nonneg (j : ℝ)) (sq_nonneg (R : ℝ))]
  have hNy : 9 / 25 * (j : ℝ) ^ 2 ≤ N * y := by
    have e : (R : ℝ) ^ 2 * y = c * (j : ℝ) ^ 2 := by rw [hydef]; field_simp
    have : (R : ℝ) ^ 2 * y ≤ N * y := mul_le_mul_of_nonneg_right hRN' hy0
    nlinarith [sq_nonneg (j : ℝ)]
  calc ‖phi b ((j : ℝ) / ((b : ℝ) * R))‖ ^ N ≤ (1 - y) ^ N :=
        pow_le_pow_left₀ (norm_nonneg _) hnear N
    _ ≤ Real.exp (-y) ^ N :=
        pow_le_pow_left₀ (by linarith) (by linarith [Real.add_one_le_exp (-y)]) N
    _ = Real.exp (-(N * y)) := by rw [← Real.exp_nat_mul]; ring_nf
    _ ≤ 1 / (1 + N * y) := by
        rw [Real.exp_neg, inv_eq_one_div]
        apply one_div_le_one_div_of_le (by positivity)
        linarith [Real.add_one_le_exp (N * y)]
    _ ≤ 25 / (9 * (j : ℝ) ^ 2) := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith

/-- the far frequencies -/
theorem phi_pow_le_far {b N R : ℕ} (hb : 10 ≤ b) (hR : 1 ≤ R) {j : ℕ} (hjR : R ≤ j)
    (hjn : 2 * j ≤ b * R) : ‖phi b ((j : ℝ) / ((b : ℝ) * R))‖ ^ N ≤ (1 / 2) ^ N := by
  have hb' : (10 : ℝ) ≤ b := by exact_mod_cast hb
  have hR' : (1 : ℝ) ≤ R := by exact_mod_cast hR
  have hjR' : (R : ℝ) ≤ j := by exact_mod_cast hjR
  have hjn' : 2 * (j : ℝ) ≤ b * R := by exact_mod_cast hjn
  have hbR : (0 : ℝ) < (b : ℝ) * R := by positivity
  have ht0 : 0 ≤ (j : ℝ) / ((b : ℝ) * R) := by positivity
  have ht2 : (j : ℝ) / ((b : ℝ) * R) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ hbR (by norm_num)]; linarith
  have htb : 1 / (b : ℝ) ≤ (j : ℝ) / ((b : ℝ) * R) := by
    rw [div_le_div_iff₀ (by positivity) hbR]; nlinarith
  have hd := distInt_of_le_half ht0 ht2
  have hpos : 0 < distInt ((j : ℝ) / ((b : ℝ) * R)) := by
    rw [hd]; exact lt_of_lt_of_le (by positivity) htb
  have h := norm_phi_le_inv (by omega : 0 < b) hpos
  rw [hd] at h
  have h2 : 1 / (2 * (b : ℝ) * ((j : ℝ) / ((b : ℝ) * R))) ≤ 1 / 2 := by
    apply one_div_le_one_div_of_le (by norm_num)
    have : (1 : ℝ) ≤ b * ((j : ℝ) / ((b : ℝ) * R)) := by
      rw [div_le_iff₀ (by positivity)] at htb; nlinarith
    linarith
  exact pow_le_pow_left₀ (norm_nonneg _) (h.trans h2) N

/-- the majorant `ψ` of D6.6 -/
noncomputable def psiM (R N j : ℕ) : ℝ :=
  (if j ≤ R then 25 / (9 * (j : ℝ) ^ 2) else 0) + (1 / 2) ^ N

theorem psiM_nonneg (R N j : ℕ) : 0 ≤ psiM R N j := by
  unfold psiM; split_ifs <;> positivity

/-- one frequency `j ≤ n/2` -/
theorem phi_pow_le_psi {b N R : ℕ} (hb : 10 ≤ b) (hR : 1 ≤ R) (hRN : R ^ 2 ≤ N) {j : ℕ}
    (hj1 : 1 ≤ j) (hjn : 2 * j ≤ b * R) :
    ‖phi b ((j : ℝ) / ((b : ℝ) * R))‖ ^ N ≤ psiM R N j := by
  unfold psiM
  by_cases hjR : j ≤ R
  · simp only [hjR, ↓reduceIte]
    have := phi_pow_le_near hb hR hRN hj1 hjR
    have : (0 : ℝ) ≤ (1 / 2) ^ N := by positivity
    linarith
  · simp only [hjR, ↓reduceIte, zero_add]
    exact phi_pow_le_far hb hR (by omega) hjn

/-- every nonzero frequency -/
theorem phi_pow_le_psi2 {b N R : ℕ} (hb : 10 ≤ b) (hR : 1 ≤ R) (hRN : R ^ 2 ≤ N) {k : ℕ}
    (hk1 : 1 ≤ k) (hkn : k < b * R) :
    ‖phi b ((k : ℝ) / (((b * R : ℕ) : ℝ)))‖ ^ N ≤ psiM R N k + psiM R N (b * R - k) := by
  have h1 := psiM_nonneg R N k
  have h2 := psiM_nonneg R N (b * R - k)
  push_cast
  by_cases hk : 2 * k ≤ b * R
  · have := phi_pow_le_psi hb hR hRN hk1 hk
    linarith
  · have hj := phi_pow_le_psi hb hR hRN (j := b * R - k) (by omega) (by omega)
    have e : ‖phi b ((k : ℝ) / ((b : ℝ) * R))‖ = ‖phi b (((b * R - k : ℕ) : ℝ) / ((b : ℝ) * R))‖ := by
      have hbR : (0 : ℝ) < (b : ℝ) * R := by
        have : (1 : ℝ) ≤ R := by exact_mod_cast hR
        have : (10 : ℝ) ≤ b := by exact_mod_cast hb
        positivity
      have : (k : ℝ) / ((b : ℝ) * R) = -(((b * R - k : ℕ) : ℝ) / ((b : ℝ) * R)) + ((1 : ℤ) : ℝ) := by
        rw [Nat.cast_sub hkn.le]; push_cast; field_simp; ring
      rw [this, phi_add_int, phi_neg, Complex.norm_conj]
    rw [e]; linarith

/-- `Σ_{j=1}^{m+1} 1/j² ≤ 2 − 1/(m+1)` -/
theorem sum_inv_sq (m : ℕ) :
    ∑ j ∈ range (m + 1), 1 / ((j : ℝ) + 1) ^ 2 ≤ 2 - 1 / ((m : ℝ) + 1) := by
  induction m with
  | zero => norm_num
  | succ m ih =>
    rw [sum_range_succ]
    have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    have : 1 / (((m + 1 : ℕ) : ℝ) + 1) ^ 2 ≤ 1 / ((m : ℝ) + 1) - 1 / (((m + 1 : ℕ) : ℝ) + 1) := by
      push_cast
      rw [div_sub_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    push_cast at this ⊢
    linarith

/-- D6.6 -/
theorem U_le {b N R : ℕ} (hb : 10 ≤ b) (hR : 1 ≤ R) (hRN : R ^ 2 ≤ N) (hN : 4 * b * N ≤ 2 ^ N)
    (x : ℤ) : U b N x ≤ 13 / ((b : ℝ) * R) := by
  have hb0 : 0 < b := by omega
  have hn : 0 < b * R := Nat.mul_pos hb0 hR
  have hF := U_le_fourier (N := N) hb0 hn x
  -- split off `k = 0`
  rw [range_eq_Ico, sum_eq_sum_Ico_succ_bot hn] at hF
  simp only [CharP.cast_eq_zero, zero_div, phi_zero hb0, norm_one, one_pow] at hF
  -- the other frequencies
  have hsum : ∑ k ∈ Ico 1 (b * R), ‖phi b ((k : ℝ) / ((b * R : ℕ) : ℝ))‖ ^ N
      ≤ 2 * ∑ k ∈ Ico 1 (b * R), psiM R N k := by
    calc _ ≤ ∑ k ∈ Ico 1 (b * R), (psiM R N k + psiM R N (b * R - k)) :=
          sum_le_sum fun k hk => by
            rw [mem_Ico] at hk; exact phi_pow_le_psi2 hb hR hRN hk.1 hk.2
      _ = 2 * ∑ k ∈ Ico 1 (b * R), psiM R N k := by
          rw [sum_add_distrib, sum_Ico_reflect _ 1 (by omega : b * R ≤ b * R + 1)]
          simp only [Nat.add_sub_cancel, Nat.add_sub_cancel_left]
          ring
  -- the majorant's sum
  have hpsi : ∑ k ∈ Ico 1 (b * R), psiM R N k ≤ 50 / 9 + (b * R : ℕ) * (1 / 2 : ℝ) ^ N := by
    unfold psiM
    rw [sum_add_distrib]
    have h1 : ∑ k ∈ Ico 1 (b * R), (if k ≤ R then 25 / (9 * (k : ℝ) ^ 2) else 0) ≤ 50 / 9 := by
      rw [← sum_filter]
      calc _ ≤ ∑ k ∈ Ico 1 (R + 1), 25 / (9 * (k : ℝ) ^ 2) := by
            apply sum_le_sum_of_subset_of_nonneg
            · intro k hk; simp only [mem_filter, mem_Ico] at hk ⊢; omega
            · intro k _ _; positivity
        _ = 25 / 9 * ∑ j ∈ range R, 1 / ((j : ℝ) + 1) ^ 2 := by
            rw [sum_Ico_eq_sum_range, mul_sum, Nat.add_sub_cancel]
            refine sum_congr rfl fun j _ => ?_
            push_cast; field_simp; ring
        _ ≤ 25 / 9 * 2 := by
            obtain ⟨m, rfl⟩ : ∃ m, R = m + 1 := ⟨R - 1, by omega⟩
            have := sum_inv_sq m
            have : (0 : ℝ) ≤ 1 / ((m : ℝ) + 1) := by positivity
            linarith
        _ = 50 / 9 := by norm_num
    have h2 : ∑ k ∈ Ico 1 (b * R), (1 / 2 : ℝ) ^ N ≤ (b * R : ℕ) * (1 / 2 : ℝ) ^ N := by
      rw [sum_const, Nat.card_Ico, nsmul_eq_mul]
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      exact_mod_cast Nat.sub_le _ _
    linarith
  -- `n · 2^(−N) ≤ 1/4`
  have hRle : R ≤ N := le_trans (Nat.le_self_pow (by norm_num) R) hRN
  have h4 : ((b * R : ℕ) : ℝ) * (1 / 2 : ℝ) ^ N ≤ 1 / 4 := by
    have : 4 * (b * R) ≤ 2 ^ N := le_trans (by nlinarith) hN
    have : (4 : ℝ) * ((b * R : ℕ) : ℝ) ≤ (2 : ℝ) ^ N := by exact_mod_cast this
    rw [one_div_pow, ← div_eq_mul_one_div, div_le_iff₀ (by positivity)]
    linarith
  have hbR : (0 : ℝ) < (b : ℝ) * R := by
    have : (1 : ℝ) ≤ R := by exact_mod_cast hR
    have : (10 : ℝ) ≤ b := by exact_mod_cast hb
    positivity
  rw [le_div_iff₀ hbR]
  push_cast at hF hsum hpsi h4
  nlinarith

/-! ### D6.3: the Lipschitz bound -/

theorem U_eq_zero_of {b N : ℕ} {x : ℤ} (h : x < 0 ∨ N * ((b : ℤ) - 1) < x) : U b N x = 0 := by
  by_contra h'
  have := U_support h'
  omega

/-- D6.3 -/
theorem U_lip {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (m₁ m₂ : ℝ) (h₁ : ∀ x, U b N₁ x ≤ m₁)
    (h₂ : ∀ x, U b N₂ x ≤ m₂) (x : ℤ) :
    |U b (N₁ + N₂) (x + 1) - U b (N₁ + N₂) x| ≤ 2 * m₁ * m₂ := by
  rw [U_conv hb, U_conv hb, ← sum_sub_distrib]
  have hm1 : 0 ≤ m₁ := le_trans (U_nonneg b N₁ 0) (h₁ 0)
  have e : ∀ v ∈ Icc (0 : ℤ) (N₁ * ((b : ℤ) - 1)),
      U b N₁ v * U b N₂ (x + 1 - v) - U b N₁ v * U b N₂ (x - v)
        = U b N₁ v * (U b N₂ (x - v + 1) - U b N₂ (x - v)) := by
    intro v _; rw [show x - v + 1 = x + 1 - v by ring]; ring
  rw [sum_congr rfl e]
  -- the reindexing `y = x − v`
  have hre : ∑ v ∈ Icc (0 : ℤ) (N₁ * ((b : ℤ) - 1)), |U b N₂ (x - v + 1) - U b N₂ (x - v)|
      ≤ ∑ y ∈ Icc (-1 : ℤ) (N₂ * ((b : ℤ) - 1)), |U b N₂ (y + 1) - U b N₂ y| := by
    rw [← sum_filter_of_ne (p := fun v => x - v ∈ Icc (-1 : ℤ) (N₂ * ((b : ℤ) - 1))) (by
      intro v _ hne
      by_contra hv
      apply hne
      simp only [mem_Icc, not_and_or, not_le] at hv
      rcases hv with hv | hv
      · rw [U_eq_zero_of (Or.inl (by omega)), U_eq_zero_of (Or.inl (by omega))]; simp
      · rw [U_eq_zero_of (Or.inr (by omega)), U_eq_zero_of (Or.inr (by omega))]; simp)]
    rw [← sum_image (s := (Icc (0 : ℤ) (N₁ * ((b : ℤ) - 1))).filter
        (fun v => x - v ∈ Icc (-1 : ℤ) (N₂ * ((b : ℤ) - 1))))
      (g := fun v => x - v) (f := fun y => |U b N₂ (y + 1) - U b N₂ y|) (by
        intro v _ w _ h; simp only at h; omega)]
    apply sum_le_sum_of_subset_of_nonneg
    · intro y hy
      simp only [mem_image, mem_filter] at hy
      obtain ⟨v, ⟨_, hv⟩, rfl⟩ := hy
      exact hv
    · intro y _ _; exact abs_nonneg _
  calc |∑ v ∈ Icc (0 : ℤ) (N₁ * ((b : ℤ) - 1)), U b N₁ v * (U b N₂ (x - v + 1) - U b N₂ (x - v))|
      ≤ ∑ v ∈ Icc (0 : ℤ) (N₁ * ((b : ℤ) - 1)),
          |U b N₁ v * (U b N₂ (x - v + 1) - U b N₂ (x - v))| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ v ∈ Icc (0 : ℤ) (N₁ * ((b : ℤ) - 1)), m₁ * |U b N₂ (x - v + 1) - U b N₂ (x - v)| :=
        sum_le_sum fun v _ => by
          rw [abs_mul, abs_of_nonneg (U_nonneg _ _ _)]
          exact mul_le_mul_of_nonneg_right (h₁ v) (abs_nonneg _)
    _ = m₁ * ∑ v ∈ Icc (0 : ℤ) (N₁ * ((b : ℤ) - 1)), |U b N₂ (x - v + 1) - U b N₂ (x - v)| :=
        (mul_sum _ _ _).symm
    _ ≤ m₁ * (2 * m₂) := mul_le_mul_of_nonneg_left (hre.trans (U_tv hb N₂ m₂ h₂)) hm1
    _ = 2 * m₁ * m₂ := by ring

end DigitSum
