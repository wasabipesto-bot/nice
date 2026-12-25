import WeylTop.Basic

/-!
# Lemma 1.3 (van der Corput's inequality) and Lemma 1.4 (differencing); the linear case
-/

open Finset

namespace WeylTop

/-- `‖Σ x_m‖² = Σ ‖x_m‖² + 2 Re Σ_{m < m'} x_{m'} conj(x_m)` -/
theorem norm_sq_sum_eq (x : ℕ → ℂ) (M : ℕ) :
    ‖∑ m ∈ range M, x m‖ ^ 2 = ∑ m ∈ range M, ‖x m‖ ^ 2 +
      2 * (∑ m' ∈ range M, ∑ m ∈ range m', x m' * (starRingEnd ℂ) (x m)).re := by
  induction M with
  | zero => simp
  | succ M ih =>
    have hconj : ∑ m ∈ range M, x M * (starRingEnd ℂ) (x m) =
        x M * (starRingEnd ℂ) (∑ m ∈ range M, x m) := by
      rw [map_sum, Finset.mul_sum]
    have hre : ((∑ m ∈ range M, x m) * (starRingEnd ℂ) (x M)).re =
        (x M * (starRingEnd ℂ) (∑ m ∈ range M, x m)).re := by
      rw [Complex.mul_re, Complex.mul_re]
      simp only [Complex.conj_re, Complex.conj_im]
      ring
    rw [Finset.sum_range_succ, Finset.sum_range_succ,
      Finset.sum_range_succ (fun m' => ∑ m ∈ range m', x m' * (starRingEnd ℂ) (x m)), hconj,
      Complex.sq_norm, Complex.normSq_add, ← Complex.sq_norm, ih, ← Complex.sq_norm,
      Complex.add_re, hre]
    ring

/-- Reindexing the pairs `m < m'` by `h = m' − m`. -/
theorem sum_pairs_reindex (g : ℕ → ℕ → ℂ) (M : ℕ) :
    ∑ m' ∈ range M, ∑ m ∈ range m', g m m' = ∑ h ∈ Ico 1 M, ∑ m ∈ range (M - h), g m (m + h) := by
  rw [Finset.sum_sigma', Finset.sum_sigma']
  refine Finset.sum_bij' (fun p _ => ⟨p.1 - p.2, p.2⟩) (fun p _ => ⟨p.2 + p.1, p.2⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨m', m⟩ hp
    simp only [Finset.mem_sigma, Finset.mem_range, Finset.mem_Ico] at hp ⊢
    omega
  · rintro ⟨h, m⟩ hp
    simp only [Finset.mem_sigma, Finset.mem_range, Finset.mem_Ico] at hp ⊢
    omega
  · rintro ⟨m', m⟩ hp
    simp only [Finset.mem_sigma, Finset.mem_range] at hp
    simp only [Sigma.mk.injEq, heq_eq_eq]
    exact ⟨by omega, trivial⟩
  · rintro ⟨h, m⟩ hp
    simp only [Finset.mem_sigma, Finset.mem_range, Finset.mem_Ico] at hp
    simp only [Sigma.mk.injEq, heq_eq_eq]
    exact ⟨by omega, trivial⟩
  · rintro ⟨m', m⟩ hp
    simp only [Finset.mem_sigma, Finset.mem_range] at hp
    dsimp only
    congr 1
    omega

/-- Lemma 1.3 (van der Corput): `|S|² ≤ M + 2 Σ_{h=1}^{M−1} |S_h|`. -/
theorem van_der_corput (P : ℕ → ℝ) (M : ℕ) :
    ‖∑ m ∈ range M, ee (P m)‖ ^ 2 ≤
      M + 2 * ∑ h ∈ Ico 1 M, ‖∑ m ∈ range (M - h), ee (P (m + h) - P m)‖ := by
  have h := norm_sq_sum_eq (fun m => ee (P m)) M
  have hsum : ∑ m ∈ range M, ‖ee (P m)‖ ^ 2 = M := by simp [norm_ee]
  have hT : ∑ m' ∈ range M, ∑ m ∈ range m', ee (P m') * (starRingEnd ℂ) (ee (P m)) =
      ∑ h ∈ Ico 1 M, ∑ m ∈ range (M - h), ee (P (m + h) - P m) := by
    rw [sum_pairs_reindex (fun m m' => ee (P m') * (starRingEnd ℂ) (ee (P m))) M]
    simp only [ee_mul_conj]
  rw [h, hsum, hT]
  gcongr
  calc _ ≤ ‖∑ h ∈ Ico 1 M, ∑ m ∈ range (M - h), ee (P (m + h) - P m)‖ := Complex.re_le_norm _
    _ ≤ _ := norm_sum_le _ _

/-- Lemma 1.4 (differencing), for a polynomial of degree `≤ d + 1`: `P(x + t) − P(x)` is a polynomial
of degree `≤ d` with coefficient `(d + 1)γ_{d+1}t` at `x^d`. -/
theorem differencing (d : ℕ) (γ : ℕ → ℝ) (t : ℝ) :
    ∃ γ' : ℕ → ℝ, γ' d = (d + 1) * γ (d + 1) * t ∧ ∀ x : ℝ,
      (∑ i ∈ range (d + 2), γ i * (x + t) ^ i) - ∑ i ∈ range (d + 2), γ i * x ^ i =
        ∑ i ∈ range (d + 1), γ' i * x ^ i := by
  refine ⟨fun k => ∑ i ∈ Ico (k + 1) (d + 2), γ i * (i.choose k) * t ^ (i - k), ?_, ?_⟩
  · show ∑ i ∈ Ico (d + 1) (d + 1 + 1), γ i * (i.choose d) * t ^ (i - d) = _
    rw [Nat.Ico_succ_singleton, Finset.sum_singleton, Nat.choose_succ_self_right,
      Nat.add_sub_cancel_left, pow_one]
    push_cast
    ring
  · intro x
    rw [← Finset.sum_sub_distrib]
    have hi : ∀ i, γ i * (x + t) ^ i - γ i * x ^ i =
        ∑ k ∈ range i, γ i * (i.choose k) * t ^ (i - k) * x ^ k := by
      intro i
      rw [add_pow, Finset.sum_range_succ, Nat.choose_self, Nat.sub_self, pow_zero, Nat.cast_one,
        mul_one, mul_one, mul_add, add_sub_cancel_right, Finset.mul_sum]
      exact Finset.sum_congr rfl (fun k _ => by ring)
    simp_rw [hi]
    rw [Finset.sum_comm' (t' := range (d + 1)) (s' := fun k => Ico (k + 1) (d + 2))]
    · exact Finset.sum_congr rfl (fun k _ => by rw [Finset.sum_mul])
    · intro i k
      simp only [Finset.mem_range, Finset.mem_Ico]
      omega

/-- The linear sum (§1.1, `d = 1`): `|Σ_{m<M} e(γ₀ + γ₁m)| · ‖γ₁‖ ≤ 1/2`. -/
theorem linear_sum_bound (γ₀ γ₁ : ℝ) (M : ℕ) :
    ‖∑ m ∈ range M, ee (γ₀ + γ₁ * m)‖ * distInt γ₁ ≤ 1 / 2 := by
  by_cases h0 : distInt γ₁ = 0
  · rw [h0, mul_zero]; norm_num
  have h4 := four_distInt_le_norm_ee_sub_one γ₁
  have hz : ee γ₁ ≠ 1 := by
    intro hz
    rw [hz, sub_self, norm_zero] at h4
    exact h0 (le_antisymm (by linarith) (distInt_nonneg _))
  have hsum : ∑ m ∈ range M, ee (γ₀ + γ₁ * m) = ee γ₀ * ∑ m ∈ range M, (ee γ₁) ^ m := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun m _ => ?_)
    rw [ee_add]
    congr 1
    unfold ee
    rw [← Complex.exp_nat_mul]
    congr 1
    push_cast
    ring
  rw [hsum, norm_mul, norm_ee, one_mul, geom_sum_eq hz, norm_div]
  have hpos : 0 < ‖ee γ₁ - 1‖ := norm_pos_iff.2 (sub_ne_zero.2 hz)
  have hnum : ‖ee γ₁ ^ M - 1‖ ≤ 2 := by
    calc _ ≤ ‖ee γ₁ ^ M‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ = 2 := by rw [norm_pow, norm_ee]; norm_num
  rw [div_mul_eq_mul_div, div_le_iff₀ hpos]
  nlinarith [mul_le_mul_of_nonneg_right hnum (distInt_nonneg γ₁), distInt_nonneg γ₁]

end WeylTop
