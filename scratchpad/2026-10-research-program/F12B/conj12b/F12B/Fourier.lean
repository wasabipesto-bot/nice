import F12B.Defs

/-!
# F12B.Fourier: finite Fourier analysis on `ℤ/b` with signed residues (BLUEPRINT-F12B §5.1)
-/

namespace F12B

open Finset WeylTop

theorem sres_card (M : ℕ) : (sres M).card = M := by
  rw [sres, Int.card_Ico]
  have : (M : ℤ) - ((M / 2 : ℕ) : ℤ) - -((M / 2 : ℕ) : ℤ) = M := by ring
  rw [this]
  simp

theorem sres_abs {M : ℕ} {j : ℤ} (hj : j ∈ sres M) : 2 * |j| ≤ M := by
  rw [sres, Finset.mem_Ico] at hj
  rcases abs_cases j with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> omega

theorem zero_mem_sres {M : ℕ} (hM : 0 < M) : (0 : ℤ) ∈ sres M := by
  rw [sres, Finset.mem_Ico]; omega

/-- two signed residues congruent modulo `M` are equal -/
theorem sres_inj {M : ℕ} {i j : ℤ} (hi : i ∈ sres M) (hj : j ∈ sres M) (h : (M : ℤ) ∣ i - j) :
    i = j := by
  rw [sres, Finset.mem_Ico] at hi hj
  have h0 : i - j = 0 := Int.eq_zero_of_abs_lt_dvd h (by rw [abs_lt]; constructor <;> omega)
  omega

/-- the sum of an `M`-periodic function over `M` consecutive integers does not depend on the start -/
theorem sum_shift_range {M : ℕ} (F : ℤ → ℂ) (hF : ∀ x, F (x + M) = F x) (c : ℤ) :
    ∑ k ∈ range M, F (c + k) = ∑ k ∈ range M, F (k : ℤ) := by
  have step : ∀ c : ℤ, ∑ k ∈ range M, F (c + 1 + k) = ∑ k ∈ range M, F (c + k) := by
    intro c
    have h1 := Finset.sum_range_succ' (fun k : ℕ => F (c + k)) M
    have h2 := Finset.sum_range_succ (fun k : ℕ => F (c + k)) M
    push_cast at h1 h2
    rw [add_zero] at h1
    rw [hF c] at h2
    have h3 : ∑ k ∈ range M, F (c + 1 + k) = ∑ k ∈ range M, F (c + (k + 1)) := by
      refine Finset.sum_congr rfl fun k _ => ?_
      congr 1; ring
    rw [h3]
    exact add_right_cancel (h1.symm.trans h2)
  have key : ∀ c : ℤ, ∑ k ∈ range M, F (c + k) = ∑ k ∈ range M, F (0 + k) := by
    intro c
    refine Int.induction_on c rfl ?_ ?_
    · intro i ih; rw [step, ih]
    · intro i ih
      rw [← ih, ← step (-(i : ℤ) - 1), sub_add_cancel]
  rw [key c]
  simp only [zero_add]

/-- a sum of an `M`-periodic function over the signed residues is the sum over `0, …, M-1` -/
theorem sum_sres_eq_range {M : ℕ} (hM : 0 < M) (F : ℤ → ℂ) (hF : ∀ x, F (x + M) = F x) :
    ∑ j ∈ sres M, F j = ∑ k ∈ range M, F (k : ℤ) := by
  have hb : ∑ j ∈ sres M, F j = ∑ k ∈ range M, F (-((M / 2 : ℕ) : ℤ) + k) := by
    refine Finset.sum_nbij' (fun j => (j + ((M / 2 : ℕ) : ℤ)).toNat)
      (fun k => -((M / 2 : ℕ) : ℤ) + k) ?_ ?_ ?_ ?_ ?_
    · intro a ha
      rw [sres, Finset.mem_Ico] at ha
      rw [Finset.mem_range]; omega
    · intro a ha
      rw [Finset.mem_range] at ha
      rw [sres, Finset.mem_Ico]; omega
    · intro a ha
      rw [sres, Finset.mem_Ico] at ha
      omega
    · intro a ha
      omega
    · intro a ha
      rw [sres, Finset.mem_Ico] at ha
      congr 1; omega
  rw [hb, sum_shift_range F hF]

/-- orthogonality over the signed residues -/
theorem orth_sres {M : ℕ} (hM : 0 < M) (n : ℤ) :
    ∑ j ∈ sres M, ee ((n : ℝ) * j / M) = if (M : ℤ) ∣ n then (M : ℂ) else 0 := by
  have hM' : (M : ℝ) ≠ 0 := by positivity
  rw [sum_sres_eq_range hM (fun j : ℤ => ee ((n : ℝ) * j / M))]
  · rw [← F12.sum_ee_full_period hM n]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp only [Int.cast_natCast]
  · intro x
    have : (n : ℝ) * ((x + M : ℤ) : ℝ) / M = (n : ℝ) * x / M + ((n : ℤ) : ℝ) := by
      push_cast
      rw [mul_add, add_div, mul_div_cancel_right₀ _ hM']
    show ee ((n : ℝ) * ((x + M : ℤ) : ℝ) / M) = ee ((n : ℝ) * (x : ℝ) / M)
    rw [this, ee_add, ee_intCast, mul_one]

theorem esum_add_period {b : ℕ} (hb : 0 < b) (N : ℕ) (lab : ℕ → ℕ) (h : ℤ) :
    esum b N lab (h + b) = esum b N lab h := by
  unfold esum
  refine Finset.sum_congr rfl fun i _ => ?_
  have hb' : (b : ℝ) ≠ 0 := by positivity
  have : ((h + b : ℤ) : ℝ) * (lab i : ℝ) / b = (h : ℝ) * lab i / b + ((lab i : ℤ) : ℝ) := by
    push_cast
    rw [add_mul, add_div, mul_div_cancel_left₀ _ hb']
  rw [this, ee_add, ee_intCast, mul_one]

theorem norm_esum_le (b N : ℕ) (lab : ℕ → ℕ) (h : ℤ) : ‖esum b N lab h‖ ≤ N := by
  unfold esum
  refine (norm_sum_le _ _).trans ?_
  simp [norm_ee]

theorem norm_fsum_le (b : ℕ) (S : Finset ℕ) (h : ℤ) : ‖fsum b S h‖ ≤ S.card := by
  unfold fsum
  refine (norm_sum_le _ _).trans ?_
  simp [norm_ee]

/-- the general coincidence count: two families of labels below `b` indexed by finite sets -/
theorem cross_gen {b : ℕ} (hb : 0 < b) (I₁ I₂ : Finset ℕ) (l₁ l₂ : ℕ → ℕ)
    (h₁ : ∀ i ∈ I₁, l₁ i < b) (h₂ : ∀ i ∈ I₂, l₂ i < b) :
    ∑ h ∈ sres b, (∑ i ∈ I₁, ee ((h : ℝ) * (l₁ i : ℝ) / b)) *
        (starRingEnd ℂ) (∑ i ∈ I₂, ee ((h : ℝ) * (l₂ i : ℝ) / b))
      = ∑ i ∈ I₁, ∑ i' ∈ I₂, if l₁ i = l₂ i' then (b : ℂ) else 0 := by
  simp_rw [map_sum, Finset.sum_mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i' hi' => ?_
  have e : ∀ h : ℤ, ee ((h : ℝ) * (l₁ i : ℝ) / b) * (starRingEnd ℂ) (ee ((h : ℝ) * (l₂ i' : ℝ) / b))
      = ee ((((l₁ i : ℤ) - l₂ i' : ℤ) : ℝ) * h / b) := by
    intro h; rw [ee_mul_conj]; congr 1; push_cast; ring
  simp_rw [e]
  rw [orth_sres hb]
  have hiff : ((b : ℤ) ∣ (l₁ i : ℤ) - l₂ i') ↔ l₁ i = l₂ i' := by
    constructor
    · intro hd
      have a1 := h₁ i hi
      have a2 := h₂ i' hi'
      have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; constructor <;> omega)
      omega
    · intro he; rw [he, sub_self]; exact dvd_zero _
  simp only [hiff]

/-- Parseval for two families of labels: the number of coincidences -/
theorem cross_count {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (lab₁ lab₂ : ℕ → ℕ)
    (h₁ : ∀ i < N₁, lab₁ i < b) (h₂ : ∀ i < N₂, lab₂ i < b) :
    ∑ h ∈ sres b, esum b N₁ lab₁ h * (starRingEnd ℂ) (esum b N₂ lab₂ h)
      = (b : ℂ) * (((range N₁ ×ˢ range N₂).filter (fun p => lab₁ p.1 = lab₂ p.2)).card : ℂ) := by
  unfold esum
  rw [cross_gen hb (range N₁) (range N₂) lab₁ lab₂ (fun i hi => h₁ i (mem_range.mp hi))
    (fun i hi => h₂ i (mem_range.mp hi))]
  rw [Finset.card_filter, Finset.sum_product]
  push_cast
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i' _ => ?_
  split_ifs <;> simp

/-- **Forcing** (PROOF §3, "Forcing a small remainder"): two families without a common label -/
theorem forcing {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (lab₁ lab₂ : ℕ → ℕ)
    (h₁ : ∀ i < N₁, lab₁ i < b) (h₂ : ∀ i < N₂, lab₂ i < b)
    (hdisj : ∀ i < N₁, ∀ i' < N₂, lab₁ i ≠ lab₂ i') :
    (N₁ : ℝ) * N₂ ≤ ∑ h ∈ (sres b).erase 0, ‖esum b N₁ lab₁ h‖ * ‖esum b N₂ lab₂ h‖ := by
  have hcc := cross_count hb N₁ N₂ lab₁ lab₂ h₁ h₂
  have hempty : ((range N₁ ×ˢ range N₂).filter (fun p => lab₁ p.1 = lab₂ p.2)) = ∅ := by
    rw [Finset.filter_eq_empty_iff]
    intro p hp
    rw [Finset.mem_product, mem_range, mem_range] at hp
    exact hdisj p.1 hp.1 p.2 hp.2
  rw [hempty, Finset.card_empty, Nat.cast_zero, mul_zero,
    ← Finset.add_sum_erase _ _ (zero_mem_sres hb)] at hcc
  have e0 : ∀ (N : ℕ) (lab : ℕ → ℕ), esum b N lab 0 = N := by
    intro N lab; simp [esum, F12.ee_zero]
  rw [e0, e0, map_natCast] at hcc
  have hS := eq_neg_of_add_eq_zero_right hcc
  calc (N₁ : ℝ) * N₂ = ‖-((N₁ : ℂ) * N₂)‖ := by rw [norm_neg, norm_mul]; simp
    _ = ‖∑ h ∈ (sres b).erase 0, esum b N₁ lab₁ h * (starRingEnd ℂ) (esum b N₂ lab₂ h)‖ := by
        rw [hS]
    _ ≤ _ := norm_sum_le _ _
    _ = _ := by
        refine Finset.sum_congr rfl fun h _ => ?_
        rw [norm_mul, Complex.norm_conj]

/-- `|z|² = z·conj z` in `ℂ` -/
theorem sq_norm_cast (z : ℂ) : ((‖z‖ : ℝ) : ℂ) ^ 2 = z * (starRingEnd ℂ) z := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]; push_cast; ring

/-- Parseval for a set of labels -/
theorem parseval_fsum {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (hS : S ⊆ range b) :
    ∑ h ∈ sres b, ‖fsum b S h‖ ^ 2 = (b : ℝ) * S.card := by
  have key := cross_gen hb S S (fun d => d) (fun d => d) (fun i hi => mem_range.mp (hS hi))
    (fun i hi => mem_range.mp (hS hi))
  beta_reduce at key
  apply Complex.ofReal_injective
  push_cast
  simp_rw [sq_norm_cast]
  unfold fsum
  rw [key, Finset.sum_congr rfl (fun i hi => by rw [Finset.sum_ite_eq, if_pos hi]),
    Finset.sum_const, nsmul_eq_mul, mul_comm]

/-- Fourier inversion for the indicator of a set of labels -/
theorem inversion_fsum {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (hS : S ⊆ range b) (d : Fin b) :
    ∑ h ∈ sres b, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b S h)) * chi b h d
      = if (d : ℕ) ∈ S then 1 else 0 := by
  have hb' : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  unfold fsum chi
  simp_rw [map_sum, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  have e : ∀ s ∈ S, ∑ h ∈ sres b, 1 / (b : ℂ) * (starRingEnd ℂ) (ee ((h : ℝ) * (s : ℝ) / b)) *
      ee ((h : ℝ) * ((d : ℕ) : ℝ) / b) = if s = (d : ℕ) then 1 else 0 := by
    intro s hs
    have e1 : ∀ h : ℤ, 1 / (b : ℂ) * (starRingEnd ℂ) (ee ((h : ℝ) * (s : ℝ) / b)) *
        ee ((h : ℝ) * ((d : ℕ) : ℝ) / b) = 1 / (b : ℂ) * ee (((((d : ℕ) : ℤ) - s : ℤ) : ℝ) * h / b) := by
      intro h
      rw [mul_assoc, mul_comm ((starRingEnd ℂ) _), ee_mul_conj]
      congr 2; push_cast; ring
    simp_rw [e1]
    rw [← Finset.mul_sum, orth_sres hb]
    have hs' := mem_range.mp (hS hs)
    have hd := d.isLt
    by_cases hsd : s = (d : ℕ)
    · rw [if_pos hsd, if_pos (by rw [hsd, sub_self]; exact dvd_zero _)]
      field_simp
    · rw [if_neg hsd, if_neg, mul_zero]
      intro hdv
      have := Int.eq_zero_of_abs_lt_dvd hdv (by rw [abs_lt]; constructor <;> omega)
      omega
  rw [Finset.sum_congr rfl e, Finset.sum_ite_eq']

theorem chi_mul (b : ℕ) (h h' : ℤ) : chi b h * chi b h' = chi b (h + h') := by
  funext d
  simp only [Pi.mul_apply, chi, ← ee_add]
  congr 1; push_cast; ring

theorem coef_apply (b : ℕ) (h : ℤ) (g : Fin b → ℂ) :
    coef b h g = (1 / (b : ℂ)) * ∑ d : Fin b, g d * (starRingEnd ℂ) (chi b h d) := by
  simp only [coef, LinearMap.sum_apply,
    LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul]
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun d _ => by ring

theorem coef_chi {b : ℕ} (hb : 0 < b) (h h' : ℤ) :
    coef b h (chi b h') = if (b : ℤ) ∣ h' - h then 1 else 0 := by
  rw [coef_apply]
  have e : ∀ d : Fin b, chi b h' d * (starRingEnd ℂ) (chi b h d)
      = ee (((h' - h : ℤ) : ℝ) * ((d : ℕ) : ℝ) / b) := by
    intro d; simp only [chi]; rw [ee_mul_conj]; congr 1; push_cast; ring
  simp_rw [e]
  rw [Fin.sum_univ_eq_sum_range (fun k : ℕ => ee (((h' - h : ℤ) : ℝ) * (k : ℝ) / b)) b,
    F12.sum_ee_full_period hb]
  have hb' : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  split_ifs <;> simp [hb']

/-- the trivial bound for one coefficient -/
theorem norm_coef_le {b : ℕ} (hb : 0 < b) (h : ℤ) (g : Fin b → ℂ) :
    ‖coef b h g‖ ≤ (1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ := by
  rw [coef_apply, norm_mul]
  have e1 : ‖(1 / (b : ℂ))‖ = 1 / (b : ℝ) := by simp
  rw [e1]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine (norm_sum_le _ _).trans (le_of_eq ?_)
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [norm_mul, Complex.norm_conj]
  simp [chi, norm_ee]

/-- Cauchy–Schwarz for one coefficient -/
theorem coef_norm_sq_le {b : ℕ} (hb : 0 < b) (h : ℤ) (g : Fin b → ℂ) :
    ‖coef b h g‖ ^ 2 ≤ (1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ ^ 2 := by
  have h1 := norm_coef_le hb h g
  have h2 := sq_sum_le_card_mul_sum_sq (s := (univ : Finset (Fin b))) (f := fun d => ‖g d‖)
  rw [card_univ, Fintype.card_fin] at h2
  beta_reduce at h2
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  calc ‖coef b h g‖ ^ 2 ≤ ((1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖) ^ 2 :=
        pow_le_pow_left₀ (norm_nonneg _) h1 2
    _ = (1 / (b : ℝ)) ^ 2 * (∑ d : Fin b, ‖g d‖) ^ 2 := by ring
    _ ≤ (1 / (b : ℝ)) ^ 2 * (b * ∑ d : Fin b, ‖g d‖ ^ 2) := by gcongr
    _ = (1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ ^ 2 := by field_simp

/-- Cauchy–Schwarz for the coefficient of a product -/
theorem coef_mul_norm_sq_le {b : ℕ} (hb : 0 < b) (h : ℤ) (g g' : Fin b → ℂ) :
    ‖coef b h (g * g')‖ ^ 2
      ≤ ((1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ ^ 2) * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖g' d‖ ^ 2) := by
  have h1 := norm_coef_le hb h (g * g')
  simp only [Pi.mul_apply, norm_mul] at h1
  have h2 := Finset.sum_mul_sq_le_sq_mul_sq (univ : Finset (Fin b)) (fun d => ‖g d‖) (fun d => ‖g' d‖)
  beta_reduce at h2
  calc ‖coef b h (g * g')‖ ^ 2 ≤ ((1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ * ‖g' d‖) ^ 2 :=
        pow_le_pow_left₀ (norm_nonneg _) h1 2
    _ = (1 / (b : ℝ)) ^ 2 * (∑ d : Fin b, ‖g d‖ * ‖g' d‖) ^ 2 := by ring
    _ ≤ (1 / (b : ℝ)) ^ 2 * ((∑ d : Fin b, ‖g d‖ ^ 2) * ∑ d : Fin b, ‖g' d‖ ^ 2) := by gcongr
    _ = _ := by ring

/-- Parseval for a trigonometric polynomial with frequencies in distinct classes -/
theorem l2_of_coeffs {b : ℕ} (hb : 0 < b) (S : Finset ℤ) (hS : S ⊆ sres b) (a : ℤ → ℂ) :
    (1 / (b : ℝ)) * ∑ d : Fin b, ‖(∑ h ∈ S, a h • chi b h) d‖ ^ 2 = ∑ h ∈ S, ‖a h‖ ^ 2 := by
  have hb' : (b : ℝ) ≠ 0 := by exact_mod_cast hb.ne'
  have key : ∑ d : Fin b, ‖(∑ h ∈ S, a h • chi b h) d‖ ^ 2 = b * ∑ h ∈ S, ‖a h‖ ^ 2 := by
    apply Complex.ofReal_injective
    push_cast
    simp_rw [sq_norm_cast]
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, map_sum, map_mul, Finset.sum_mul_sum]
    rw [Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun h hh => ?_
    rw [Finset.sum_comm]
    have e : ∀ h' ∈ S, ∑ d : Fin b, a h * chi b h d * ((starRingEnd ℂ) (a h') * (starRingEnd ℂ) (chi b h' d))
        = if h = h' then (b : ℂ) * (a h * (starRingEnd ℂ) (a h)) else 0 := by
      intro h' hh'
      have e1 : ∀ d : Fin b, a h * chi b h d * ((starRingEnd ℂ) (a h') * (starRingEnd ℂ) (chi b h' d))
          = (a h * (starRingEnd ℂ) (a h')) * ee (((h - h' : ℤ) : ℝ) * ((d : ℕ) : ℝ) / b) := by
        intro d
        simp only [chi]
        rw [show ∀ x y z w : ℂ, x * y * (z * w) = (x * z) * (y * w) from fun x y z w => by ring,
          ee_mul_conj]
        congr 2; push_cast; ring
      simp_rw [e1]
      rw [← Finset.mul_sum, Fin.sum_univ_eq_sum_range (fun k : ℕ => ee (((h - h' : ℤ) : ℝ) * (k : ℝ) / b)) b,
        F12.sum_ee_full_period hb]
      by_cases hhh : h = h'
      · subst hhh
        rw [if_pos rfl, sub_self, if_pos (dvd_zero _)]; ring
      · rw [if_neg hhh, if_neg (fun hd => hhh (sres_inj (hS hh) (hS hh') hd)), mul_zero]
    rw [Finset.sum_congr rfl e, Finset.sum_ite_eq, if_pos hh]
  rw [key]
  field_simp

end F12B
