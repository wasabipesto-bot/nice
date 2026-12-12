import KNice5.Jackson
import KNice5.Feasible

/-!
# KNice5.TheoremV: j prescribed digits exact, the others within a bounded defect
(BLUEPRINT-V §1.2, §5.10; PROOF §7)
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- `s = ⌊√(b−1)⌋ + 1 ≥ √(b − 1)` -/
def sV (b : ℕ) : ℕ := Nat.sqrt (b - 1) + 1

/-- `H = R₀·kb` and `m = 72·s·kb`: the frequency radius is `2H/m = R₀/(36 s)` -/
def HV (R₀ b k : ℕ) : ℕ := R₀ * (k * b)
def mmV (b k : ℕ) : ℕ := 72 * sV b * (k * b)

/-- `Δ_K² = (9/8)·3q m²/(π² H²) = 27 q (72 s)²/(8 π² R₀²)` -/
noncomputable def Δ2V (b R₀ q : ℕ) : ℝ :=
  27 * (q : ℝ) * ((72 * sV b : ℕ) : ℝ) ^ 2 / (8 * Real.pi ^ 2 * (R₀ : ℝ) ^ 2)

/-- the defect radius of Theorem V, `Δ = 46(b − 1)/R₀` -/
noncomputable def DeltaT (b R₀ : ℕ) : ℝ := 46 * ((b : ℝ) - 1) / R₀

/-- the constant of the hypothesis: `G = ⌊log₂ b⌋ + 5 + R₀ + 15⌈√j⌉` -/
noncomputable def GV (b R₀ j : ℕ) : ℕ := Nat.log 2 b + 5 + R₀ + 15 * ⌈Real.sqrt j⌉₊

/-! ### Auxiliary facts of leg V (runner VV) -/

theorem GV_ge (b R₀ j : ℕ) : Nat.log 2 b + 5 ≤ GV b R₀ j := by unfold GV; omega

theorem R0_le_GV (b R₀ j : ℕ) : R₀ ≤ GV b R₀ j := by unfold GV; omega

theorem sV_pos (b : ℕ) : 1 ≤ sV b := by unfold sV; omega

/-- `b ≤ s²` -/
theorem le_sV_sq {b : ℕ} (hb : 1 ≤ b) : b ≤ sV b ^ 2 := by
  have h := Nat.lt_succ_sqrt' (b - 1)
  have e : (Nat.sqrt (b - 1)).succ = Nat.sqrt (b - 1) + 1 := rfl
  rw [e] at h
  unfold sV
  omega

/-- what the hypothesis of Theorem V gives directly -/
theorem bigV {b R₀ j : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) :
    32768 ≤ b ∧ R₀ ^ 2 ≤ b ∧ R₀ ≤ sV b ∧ GV b R₀ j ^ 2 ≤ b := by
  obtain ⟨h1, h2, -, hb0, -⟩ := sizeV hG (GV_ge b R₀ j)
  have hb : 32768 ≤ b := by
    calc 32768 = 2 ^ 15 := by norm_num
      _ ≤ 2 ^ Nat.log 2 b := Nat.pow_le_pow_right (by norm_num) (by omega)
      _ ≤ b := Nat.pow_log_le_self 2 hb0
  have hG2 : GV b R₀ j ^ 2 ≤ b :=
    (Nat.pow_le_pow_right (by omega) (by norm_num : 2 ≤ 447)).trans hG
  have hR2 : R₀ ^ 2 ≤ b := (Nat.pow_le_pow_left (R0_le_GV b R₀ j) 2).trans hG2
  refine ⟨hb, hR2, ?_, hG2⟩
  have h3 : R₀ ^ 2 ≤ sV b ^ 2 := hR2.trans (le_sV_sq (by omega))
  exact (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by norm_num)).1 h3

theorem cast_b_sub_one {b : ℕ} (hb : 1 ≤ b) : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by
  rw [Nat.cast_sub hb]; simp

/-- the two arithmetic facts of the kernel: `Δ_K² ≤ Δ²(1 − ε)` with room for the `τ`-step, and
`R₀ ≤ 6 s` -/
theorem Δ2V_le {b R₀ j : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) {q : ℕ} (hq : q ≤ b - 1) :
    Δ2V b R₀ q * (1 + 1 / (b : ℝ)) ≤ DeltaT b R₀ ^ 2 ∧ R₀ ≤ 6 * sV b := by
  obtain ⟨hb, -, hRs, -⟩ := bigV hR hG
  refine ⟨?_, by omega⟩
  have hn2 : Nat.sqrt (b - 1) * Nat.sqrt (b - 1) ≤ b - 1 := Nat.sqrt_le (b - 1)
  have hn100 : 100 ≤ Nat.sqrt (b - 1) := Nat.le_sqrt.2 (by omega)
  have hsn : sV b = Nat.sqrt (b - 1) + 1 := rfl
  have hbR : (32768 : ℝ) ≤ b := by exact_mod_cast hb
  have hBn : (Nat.sqrt (b - 1) : ℝ) * Nat.sqrt (b - 1) ≤ (b : ℝ) - 1 := by
    rw [← cast_b_sub_one (by omega)]; exact_mod_cast hn2
  have hn100R : (100 : ℝ) ≤ Nat.sqrt (b - 1) := by exact_mod_cast hn100
  have hqR : (q : ℝ) ≤ (b : ℝ) - 1 := by
    rw [← cast_b_sub_one (by omega)]; exact_mod_cast hq
  have hR1 : (1 : ℝ) ≤ R₀ := by exact_mod_cast hR
  have hpi : (3.14 : ℝ) < Real.pi := Real.pi_gt_d2
  have hpi2 : (9.8596 : ℝ) ≤ Real.pi ^ 2 := by nlinarith
  have hs2 : ((sV b : ℝ)) ^ 2 ≤ 1.03 * ((b : ℝ) - 1) := by
    rw [hsn]; push_cast
    nlinarith [mul_le_mul_of_nonneg_left hn100R (by positivity : (0:ℝ) ≤ Nat.sqrt (b - 1))]
  have hbinv : 1 + 1 / (b : ℝ) ≤ 1.01 := by
    have : 1 / (b : ℝ) ≤ 0.01 := by rw [div_le_iff₀ (by linarith)]; linarith
    linarith
  have hB : 0 ≤ (b : ℝ) - 1 := by linarith
  have key : 27 * (q : ℝ) * ((72 * sV b : ℕ) : ℝ) ^ 2 * (1 + 1 / (b : ℝ))
      ≤ 8 * Real.pi ^ 2 * (46 * ((b : ℝ) - 1)) ^ 2 := by
    calc 27 * (q : ℝ) * ((72 * sV b : ℕ) : ℝ) ^ 2 * (1 + 1 / (b : ℝ))
        = 27 * (q : ℝ) * (5184 * (sV b : ℝ) ^ 2) * (1 + 1 / (b : ℝ)) := by push_cast; ring
      _ ≤ 27 * ((b : ℝ) - 1) * (5184 * (1.03 * ((b : ℝ) - 1))) * 1.01 := by gcongr
      _ ≤ 8 * Real.pi ^ 2 * (46 * ((b : ℝ) - 1)) ^ 2 := by
        nlinarith [mul_le_mul_of_nonneg_right hpi2 (mul_nonneg hB hB)]
  have hR0 : (0 : ℝ) < R₀ := by linarith
  unfold Δ2V DeltaT
  rw [div_pow, div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by positivity)]
  calc _ = (27 * (q : ℝ) * ((72 * sV b : ℕ) : ℝ) ^ 2 * (1 + 1 / (b : ℝ))) * (R₀ : ℝ) ^ 2 := by ring
    _ ≤ (8 * Real.pi ^ 2 * (46 * ((b : ℝ) - 1)) ^ 2) * (R₀ : ℝ) ^ 2 := by gcongr
    _ = _ := by ring

/-- the integer facts of the parameters (VV) -/
theorem parV {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k) :
    32768 ≤ b ∧ b ^ 2 ≤ k ∧ 0 < k * b ∧ b ≤ 4 * DV b k ∧ 4 * DV b k + 46 * b ≤ k ∧
      20 * (4 * DV b k + 46 * b) ^ 2 ≤ k ∧ 2 * (k * b) ≤ mmV b k ∧ 1 ≤ HV R₀ b k ∧
      2 * HV R₀ b k < mmV b k ∧ 12 * HV R₀ b k ≤ mmV b k := by
  obtain ⟨hb, -, hRs, -⟩ := bigV hR hG
  obtain ⟨h4D, h20⟩ := DV_facts hG (GV_ge b R₀ j) hk
  have hb2 : b ^ 2 ≤ k := (Nat.pow_le_pow_right (by omega) (by norm_num : 2 ≤ 4)).trans hk
  have hbb : b ≤ b ^ 2 := Nat.le_self_pow (by norm_num) b
  have hkb : 0 < k * b := Nat.mul_pos (by omega) (by omega)
  have hx : 4 * DV b k + 46 * b ≤ (4 * DV b k + 46 * b) ^ 2 := Nat.le_self_pow (by norm_num) _
  have hH : 1 ≤ HV R₀ b k := Nat.mul_pos (by omega) hkb
  have h12 : 12 * HV R₀ b k ≤ mmV b k := by
    unfold HV mmV
    calc 12 * (R₀ * (k * b)) = (12 * R₀) * (k * b) := by ring
      _ ≤ (72 * sV b) * (k * b) := Nat.mul_le_mul_right _ (by omega)
  have h2 : 2 * (k * b) ≤ mmV b k := by
    unfold mmV; exact Nat.mul_le_mul_right _ (by have := sV_pos b; omega)
  refine ⟨hb, hb2, hkb, h4D, by omega, h20, h2, hH, by omega, h12⟩

theorem NV_add {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k) :
    NV b k + 4 * DV b k = k * b := by
  obtain ⟨hb, -, -, -, hDk, -⟩ := parV hR hG hk
  have : k ≤ k * b := Nat.le_mul_of_pos_right k (by omega)
  unfold NV; omega

theorem Δ2V_eq {b R₀ k q : ℕ} (hR : 1 ≤ R₀) (hkb : 0 < k * b) :
    Δ2V b R₀ q = 9 / 8 * (3 * (q : ℝ) * ((mmV b k : ℕ) : ℝ) ^ 2
      / (Real.pi ^ 2 * ((HV R₀ b k : ℕ) : ℝ) ^ 2)) := by
  unfold Δ2V mmV HV
  have h1 : (0:ℝ) < R₀ := by exact_mod_cast hR
  have h2 : (0:ℝ) < ((k * b : ℕ) : ℝ) := by exact_mod_cast hkb
  have h3 : 0 < Real.pi := Real.pi_pos
  have hk0 : (k : ℝ) ≠ 0 := by
    have : k ≠ 0 := by rintro rfl; simp at hkb
    exact_mod_cast this
  have hb0 : (b : ℝ) ≠ 0 := by
    have : b ≠ 0 := by rintro rfl; simp at hkb
    exact_mod_cast this
  push_cast at h2 ⊢
  field_simp
  ring

theorem Δ2V_nonneg (b R₀ q : ℕ) : 0 ≤ Δ2V b R₀ q := by unfold Δ2V; positivity

/-- `Δ_K²` is tiny against `m²` -/
theorem Δ2V_small {b R₀ j k q : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hq : q ≤ b - 1) :
    Real.pi ^ 4 * Δ2V b R₀ q * ((b : ℝ) + 1) ≤ 12 * ((mmV b k : ℕ) : ℝ) ^ 2 ∧
    Real.pi ^ 2 * (q : ℝ) ^ 2 * Δ2V b R₀ q ≤ ((mmV b k : ℕ) : ℝ) ^ 2 := by
  obtain ⟨hb, hb2, hkb, -⟩ := parV hR hG hk
  set T : ℝ := ((72 * sV b : ℕ) : ℝ) ^ 2 with hT
  set X : ℝ := ((k * b : ℕ) : ℝ) with hX
  have hT0 : 0 < T := by have := sV_pos b; positivity
  have hbR : (32768 : ℝ) ≤ b := by exact_mod_cast hb
  have hXb : (b : ℝ) ^ 2 ≤ X := by
    rw [hX]; have : b ^ 2 ≤ k * b := hb2.trans (Nat.le_mul_of_pos_right k (by omega))
    exact_mod_cast this
  have hqR : (q : ℝ) ≤ b := by
    have : q ≤ b := by omega
    exact_mod_cast this
  have hq0 : (0 : ℝ) ≤ q := by positivity
  have hR1 : (1 : ℝ) ≤ (R₀ : ℝ) ^ 2 := by
    have : (1 : ℝ) ≤ R₀ := by exact_mod_cast hR
    nlinarith
  have hpi := Real.pi_lt_d2
  have hpi0 := Real.pi_pos
  have hpi2 : Real.pi ^ 2 ≤ 10 := by nlinarith
  have hΔ : Δ2V b R₀ q = 27 * q * T / (8 * Real.pi ^ 2 * (R₀ : ℝ) ^ 2) := rfl
  have hm : ((mmV b k : ℕ) : ℝ) ^ 2 = T * X ^ 2 := by
    rw [hT, hX]; unfold mmV; push_cast; ring
  have hR0 : (0 : ℝ) < (R₀ : ℝ) ^ 2 := by linarith
  rw [hΔ, hm]
  constructor
  · rw [show Real.pi ^ 4 * (27 * q * T / (8 * Real.pi ^ 2 * (R₀ : ℝ) ^ 2)) * ((b : ℝ) + 1)
        = T * (27 * Real.pi ^ 2 * q * ((b : ℝ) + 1) / (8 * (R₀ : ℝ) ^ 2)) by field_simp,
      show 12 * (T * X ^ 2) = T * (12 * X ^ 2) by ring]
    apply mul_le_mul_of_nonneg_left _ hT0.le
    rw [div_le_iff₀ (by positivity)]
    have h1 : 27 * Real.pi ^ 2 * q * ((b : ℝ) + 1) ≤ 27 * 10 * b * (2 * b) := by
      gcongr; linarith
    have hX4 : ((b : ℝ) ^ 2) ^ 2 ≤ X ^ 2 := pow_le_pow_left₀ (by positivity) hXb 2
    have hb540 : (540 : ℝ) ≤ (b : ℝ) ^ 2 := by nlinarith
    have h2 : 27 * 10 * (b : ℝ) * (2 * b) ≤ X ^ 2 := by
      nlinarith [mul_le_mul_of_nonneg_left hb540 (sq_nonneg (b : ℝ))]
    nlinarith [mul_nonneg (sq_nonneg X) (sub_nonneg.2 hR1)]
  · rw [show Real.pi ^ 2 * (q : ℝ) ^ 2 * (27 * q * T / (8 * Real.pi ^ 2 * (R₀ : ℝ) ^ 2))
        = T * (27 * (q : ℝ) ^ 3 / (8 * (R₀ : ℝ) ^ 2)) by field_simp]
    apply mul_le_mul_of_nonneg_left _ hT0.le
    rw [div_le_iff₀ (by positivity)]
    have h1 : 27 * (q : ℝ) ^ 3 ≤ 27 * (b : ℝ) ^ 3 := by gcongr
    have hX4 : ((b : ℝ) ^ 2) ^ 2 ≤ X ^ 2 := pow_le_pow_left₀ (by positivity) hXb 2
    have h2 : 27 * (b : ℝ) ^ 3 ≤ X ^ 2 := by
      nlinarith [mul_le_mul_of_nonneg_left (by linarith : (27 : ℝ) ≤ b)
        (by positivity : (0 : ℝ) ≤ (b : ℝ) ^ 3)]
    nlinarith [mul_nonneg (sq_nonneg X) (sub_nonneg.2 hR1)]

theorem DeltaT_sq_le {b R₀ : ℕ} (hR : 1 ≤ R₀) (hb : 1 ≤ b) : DeltaT b R₀ ^ 2 ≤ (46 * (b : ℝ)) ^ 2 := by
  unfold DeltaT
  have h1 : (1 : ℝ) ≤ R₀ := by exact_mod_cast hR
  have hb' : (1 : ℝ) ≤ b := by exact_mod_cast hb
  have h0 : 0 ≤ 46 * ((b : ℝ) - 1) / R₀ := by apply div_nonneg <;> linarith
  have : 46 * ((b : ℝ) - 1) / R₀ ≤ 46 * b := by
    rw [div_le_iff₀ (by linarith)]; nlinarith
  exact pow_le_pow_left₀ h0 this 2

section VVgrid
variable {b : ℕ}

theorem tau2_neg (m : ℕ) (x : ℤ) : tau2 m (-x) = tau2 m x := by
  unfold tau2; push_cast
  rw [show 2 * Real.pi * -(x : ℝ) / m = -(2 * Real.pi * (x : ℝ) / m) by ring, Real.cos_neg]

theorem kapI_nonneg (m H : ℕ) (I : Finset (Fin b)) (u : Fin b → ℤ) : 0 ≤ kapI m H I u :=
  Finset.prod_nonneg fun c _ => kap1_nonneg m H (u c)

theorem QI_nonneg (m : ℕ) (I : Finset (Fin b)) (u : Fin b → ℤ) : 0 ≤ QI m I u :=
  add_nonneg (Finset.sum_nonneg fun c _ => tau2_nonneg m (u c)) (tau2_nonneg m _)

theorem QI_lt_of_PsiI_pos {m H : ℕ} {Δ2 : ℝ} {I : Finset (Fin b)} {u : Fin b → ℤ}
    (h : 0 < PsiI m H Δ2 I u) : QI m I u < Δ2 := by
  unfold PsiI at h
  by_contra h'
  push Not at h'
  nlinarith [mul_nonneg (sub_nonneg.2 h') (kapI_nonneg m H I u)]

theorem QI_congr {m : ℕ} {I : Finset (Fin b)} {u w : Fin b → ℤ} (h : ∀ c ∈ I, u c = w c) :
    QI m I u = QI m I w := by
  unfold QI; rw [Finset.sum_congr rfl fun c hc => by rw [h c hc], Finset.sum_congr rfl h]

/-- `PsiI` only sees the coordinates of `I`, modulo `m` -/
theorem PsiI_congr {m H : ℕ} {Δ2 : ℝ} {I : Finset (Fin b)} {u w : Fin b → ℤ}
    (h : ∀ c ∈ I, (m : ℤ) ∣ u c - w c) : PsiI m H Δ2 I u = PsiI m H Δ2 I w := by
  have hk : ∀ c ∈ I, kap1 m H (u c) = kap1 m H (w c) := by
    intro c hc; obtain ⟨z, hz⟩ := h c hc
    have : u c = w c + m * z := by linarith
    rw [this, kap1_periodic]
  have ht : ∀ c ∈ I, tau2 m (u c) = tau2 m (w c) := by
    intro c hc; obtain ⟨z, hz⟩ := h c hc
    have : u c = w c + m * z := by linarith
    rw [this, tau2_periodic]
  have hs : tau2 m (∑ c ∈ I, u c) = tau2 m (∑ c ∈ I, w c) := by
    obtain ⟨z, hz⟩ : (m : ℤ) ∣ ∑ c ∈ I, u c - ∑ c ∈ I, w c := by
      rw [← Finset.sum_sub_distrib]; exact Finset.dvd_sum h
    have : ∑ c ∈ I, u c = ∑ c ∈ I, w c + m * z := by linarith
    rw [this, tau2_periodic]
  unfold PsiI QI kapI
  rw [Finset.sum_congr rfl ht, hs, Finset.prod_congr rfl hk]

theorem sum_univ_sdiff_J {β : Type*} [AddCommMonoid β] {J : Finset (Fin b)} {c₀ : Fin b}
    (hc₀ : c₀ ∉ J) (f : Fin b → β) :
    ∑ c ∈ univ \ J, f c = f c₀ + ∑ c ∈ univ \ insert c₀ J, f c := by
  have : univ \ J = insert c₀ (univ \ insert c₀ J) := by
    ext c
    simp only [mem_sdiff, mem_univ, true_and, mem_insert]
    by_cases h : c = c₀
    · subst h; simp [hc₀]
    · simp [h]
  rw [this, Finset.sum_insert (by simp)]

theorem card_I_le {J : Finset (Fin b)} {c₀ : Fin b} : (univ \ insert c₀ J).card ≤ b - 1 := by
  have h1 : univ \ insert c₀ J ⊆ univ.erase c₀ := by
    intro c; simp only [mem_sdiff, mem_univ, true_and, mem_insert, mem_erase, not_or]
    exact fun h => ⟨h.1, trivial⟩
  calc (univ \ insert c₀ J).card ≤ (univ.erase c₀).card := Finset.card_le_card h1
    _ = b - 1 := by rw [Finset.card_erase_of_mem (mem_univ _), Finset.card_univ, Fintype.card_fin]

end VVgrid

/-- the `τ`-step common to `psiJ_pos_imp` and `model_lower` (V-D8 (vii)) -/
theorem defect_core {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {u : Fin b → ℤ}
    (hJ0 : ∀ c ∈ J, u c = 0) (hsum : ∑ c, u c = 0) (hhalf : ∀ c, 2 * |u c| ≤ (mmV b k : ℤ))
    (hQ : QI (mmV b k) (univ \ insert c₀ J) u < Δ2V b R₀ (univ \ insert c₀ J).card) :
    ∑ c ∈ univ \ J, ((u c : ℝ)) ^ 2 < DeltaT b R₀ ^ 2 := by
  set I := univ \ insert c₀ J with hI
  set m := mmV b k with hm
  set Δ2 := Δ2V b R₀ I.card with hΔ2
  obtain ⟨hb, -, hkb, -, -, -, h2m, -⟩ := parV hR hG hk
  have hqb : I.card ≤ b - 1 := card_I_le
  obtain ⟨hsmall, -⟩ := Δ2V_small (k := k) hR hG hk hqb
  have hm0 : 0 < m := by omega
  have hbR : (32768 : ℝ) ≤ b := by exact_mod_cast hb
  have hmR : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hm0
  have hpi0 := Real.pi_pos
  -- `Σ_I u = −u c₀`
  have hSI : ∑ c ∈ I, u c = - u c₀ := by
    have h1 := Finset.sum_sdiff (f := u) (subset_univ J)
    rw [sum_univ_sdiff_J hc₀, Finset.sum_eq_zero hJ0, hsum] at h1
    linarith
  have hτsum : ∑ c ∈ univ \ J, tau2 m (u c) = QI m I u := by
    rw [sum_univ_sdiff_J hc₀]; unfold QI; rw [hSI, tau2_neg]; ring
  have hτlt : ∀ c ∈ univ \ J, tau2 m (u c) < Δ2 := by
    intro c hc
    exact lt_of_le_of_lt (Finset.single_le_sum (fun c _ => tau2_nonneg m (u c)) hc)
      (hτsum ▸ hQ)
  have hpt : ∀ c ∈ univ \ J, ((u c : ℝ)) ^ 2 * (1 - 1 / ((b : ℝ) + 1)) ≤ tau2 m (u c) := by
    intro c hc
    have hj := tau2_ge_jordan hm0 (hhalf c)
    have hlt := hτlt c hc
    set x : ℝ := (u c : ℝ)
    have hx2 : Real.pi ^ 2 * x ^ 2 ≤ Real.pi ^ 4 * Δ2 / 4 := by
      have : 4 * x ^ 2 < Δ2 * Real.pi ^ 2 := by
        rw [div_le_iff₀ (by positivity)] at hj
        nlinarith [mul_lt_mul_of_pos_right hlt (by positivity : (0 : ℝ) < Real.pi ^ 2)]
      nlinarith
    have hx3 : Real.pi ^ 2 * x ^ 2 ≤ 3 * (m : ℝ) ^ 2 / ((b : ℝ) + 1) := by
      rw [le_div_iff₀ (by positivity)]; nlinarith
    have hx4 : Real.pi ^ 2 * x ^ 2 ≤ (m : ℝ) ^ 2 := by
      refine hx3.trans ?_
      rw [div_le_iff₀ (by positivity)]; nlinarith
    have hpx : Real.pi * |x| ≤ m := by
      have h := abs_le_of_sq_le_sq (a := Real.pi * |x|) (b := (m : ℝ))
        (by rw [mul_pow, sq_abs]; exact hx4) hmR.le
      rwa [abs_of_nonneg (by positivity)] at h
    have hf := tau2_ge_fine hm0 hpx
    have hε : Real.pi ^ 2 * x ^ 2 / (3 * (m : ℝ) ^ 2) ≤ 1 / ((b : ℝ) + 1) := by
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      rw [le_div_iff₀ (by positivity)] at hx3; nlinarith
    calc x ^ 2 * (1 - 1 / ((b : ℝ) + 1))
        ≤ x ^ 2 * (1 - Real.pi ^ 2 * x ^ 2 / (3 * (m : ℝ) ^ 2)) := by gcongr
      _ ≤ _ := hf
  have hsumle : (∑ c ∈ univ \ J, ((u c : ℝ)) ^ 2) * (1 - 1 / ((b : ℝ) + 1)) < Δ2 := by
    rw [Finset.sum_mul]
    exact lt_of_le_of_lt (Finset.sum_le_sum hpt) (hτsum ▸ hQ)
  have hD := (Δ2V_le hR hG hqb).1
  have hb1 : (0 : ℝ) < b := by linarith
  have e1 : 1 - 1 / ((b : ℝ) + 1) = (b : ℝ) / ((b : ℝ) + 1) := by field_simp; ring
  have e2 : 1 + 1 / (b : ℝ) = ((b : ℝ) + 1) / b := by field_simp
  rw [e1] at hsumle; rw [e2] at hD
  have hS0 : 0 ≤ ∑ c ∈ univ \ J, ((u c : ℝ)) ^ 2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
  calc ∑ c ∈ univ \ J, ((u c : ℝ)) ^ 2
      = (∑ c ∈ univ \ J, ((u c : ℝ)) ^ 2) * ((b : ℝ) / ((b : ℝ) + 1)) * (((b : ℝ) + 1) / b) := by
        field_simp
    _ < Δ2 * (((b : ℝ) + 1) / b) := by gcongr
    _ ≤ _ := hD

/-- every frequency of `Ψ_J` passes the comparison (PROOF Lemma 3.4 + the `G` budget) -/
theorem box_ok {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b)
    {J I : Finset (Fin b)} (hJ : J.card = j) (hI : I.card ≤ b - 1) {θ : Fin b → ℝ}
    (hθ : Box (rhoV (mmV b k) (HV R₀ b k) J I) θ) :
    Real.log b + 5 + 5 * Real.sqrt (Sq b (fth θ)) ≤ GV b R₀ j := by
  obtain ⟨hb, -, hRs, -⟩ := bigV hR hG
  obtain ⟨hL, -⟩ := sizeV hG (GV_ge b R₀ j)
  have hSq := Sq_box hθ
  rw [hJ] at hSq
  have hpi0 := Real.pi_pos
  have hpi := Real.pi_lt_d2
  have hR1 : (1 : ℝ) ≤ R₀ := by exact_mod_cast hR
  have hρ : (I.card : ℝ) * (2 * ((HV R₀ b k : ℕ) : ℝ) / ((mmV b k : ℕ) : ℝ)) ^ 2
      ≤ (R₀ : ℝ) ^ 2 / 1296 := by
    by_cases hkb : k * b = 0
    · have : HV R₀ b k = 0 := by unfold HV; rw [hkb]; simp
      rw [this]; simp; positivity
    · have hs : (1 : ℝ) ≤ sV b := by exact_mod_cast sV_pos b
      have hkb' : (0 : ℝ) < ((k * b : ℕ) : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hkb
      have e : 2 * ((HV R₀ b k : ℕ) : ℝ) / ((mmV b k : ℕ) : ℝ) = (R₀ : ℝ) / (36 * sV b) := by
        unfold HV mmV
        rw [Nat.cast_mul (R₀), Nat.cast_mul (72 * sV b), Nat.cast_mul 72]
        field_simp; ring
      rw [e]
      have hq : (I.card : ℝ) ≤ (sV b : ℝ) ^ 2 := by
        have : I.card ≤ sV b ^ 2 := le_trans hI (by have := le_sV_sq (b := b) (by omega); omega)
        exact_mod_cast this
      rw [div_pow, mul_pow]
      rw [mul_div_assoc', div_le_div_iff₀ (by positivity) (by norm_num)]
      nlinarith [sq_nonneg (R₀ : ℝ), mul_le_mul_of_nonneg_left hq (sq_nonneg (R₀ : ℝ))]
  have hSq2 : Sq b (fth θ) ≤ 4 * j + Real.pi ^ 2 * (R₀ : ℝ) ^ 2 / 324 := by
    have : 4 * Real.pi ^ 2 * (I.card : ℝ) * (2 * ((HV R₀ b k : ℕ) : ℝ) / ((mmV b k : ℕ) : ℝ)) ^ 2
        ≤ Real.pi ^ 2 * (R₀ : ℝ) ^ 2 / 324 := by
      have := mul_le_mul_of_nonneg_left hρ (by positivity : (0 : ℝ) ≤ 4 * Real.pi ^ 2)
      calc _ = 4 * Real.pi ^ 2 * ((I.card : ℝ) *
            (2 * ((HV R₀ b k : ℕ) : ℝ) / ((mmV b k : ℕ) : ℝ)) ^ 2) := by ring
        _ ≤ 4 * Real.pi ^ 2 * ((R₀ : ℝ) ^ 2 / 1296) := this
        _ = _ := by ring
    linarith
  have hsq : Real.sqrt (Sq b (fth θ)) ≤ 2 * Real.sqrt j + Real.pi * R₀ / 18 := by
    rw [Real.sqrt_le_left (by positivity)]
    have := Real.sq_sqrt (Nat.cast_nonneg (α := ℝ) j)
    nlinarith [Real.sqrt_nonneg (j : ℝ), mul_nonneg (Real.sqrt_nonneg (j : ℝ))
      (by positivity : (0 : ℝ) ≤ Real.pi * R₀)]
  have hb0 : (0 : ℝ) < b := by
    have h : (0 : ℕ) < b := by omega
    exact_mod_cast h
  have hlog : Real.log b ≤ ((Nat.log 2 b : ℝ) + 1) * 0.6931471808 := by
    have h1 : (b : ℝ) < 2 ^ (Nat.log 2 b + 1) := by
      exact_mod_cast Nat.lt_pow_succ_log_self (by norm_num) b
    have h2 := Real.log_lt_log hb0 h1
    rw [Real.log_pow] at h2
    have h3 := Real.log_two_lt_d9
    push_cast at h2
    nlinarith [(by positivity : (0 : ℝ) ≤ (Nat.log 2 b : ℝ) + 1)]
  have hceil : Real.sqrt j ≤ (⌈Real.sqrt j⌉₊ : ℝ) := Nat.le_ceil _
  have hLR : (5364 : ℝ) ≤ Nat.log 2 b := by exact_mod_cast hL
  have hpiR : Real.pi * R₀ ≤ 3.15 * R₀ := by nlinarith
  unfold GV; push_cast
  nlinarith [Real.sqrt_nonneg (j : ℝ)]

/-- PROOF §7 Step 1 with V-D8: a positive value of `Ψ_J` at a balanced vector in the box -/
theorem psiJ_pos_imp {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {u : Fin b → ℤ}
    (hbox : ∀ c, |u c| ≤ k * b) (hsum : ∑ c, u c = 0)
    (hpos : 0 < PsiJ (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card) J
      (univ \ insert c₀ J) u) :
    (∀ c ∈ J, u c = 0) ∧ ∑ c ∈ univ \ J, ((u c : ℝ)) ^ 2 < DeltaT b R₀ ^ 2 := by
  obtain ⟨hb, -, hkb, -, -, -, h2m, -⟩ := parV hR hG hk
  have hm : (2 : ℤ) * (k * b) ≤ (mmV b k : ℤ) := by exact_mod_cast h2m
  have hkb' : (0 : ℤ) < k * b := by exact_mod_cast hkb
  have hJ0 : ∀ c ∈ J, u c = 0 := by
    intro c hc
    have hne : (∏ c ∈ J, dm (mmV b k) (u c)) ≠ 0 := by
      intro h0; unfold PsiJ at hpos; rw [h0, zero_mul] at hpos; exact lt_irrefl _ hpos
    have hdm : dm (mmV b k) (u c) ≠ 0 := Finset.prod_ne_zero_iff.1 hne c hc
    have hdvd : (mmV b k : ℤ) ∣ u c := by
      unfold dm at hdm; by_contra h; rw [if_neg h] at hdm; exact hdm rfl
    apply Int.eq_zero_of_abs_lt_dvd hdvd
    have := hbox c
    linarith
  refine ⟨hJ0, ?_⟩
  have hprod : (∏ c ∈ J, dm (mmV b k) (u c)) = 1 :=
    Finset.prod_eq_one fun c hc => by unfold dm; rw [hJ0 c hc]; simp
  unfold PsiJ at hpos
  rw [hprod, one_mul] at hpos
  exact defect_core hR hG hk hc₀ hJ0 hsum (fun c => by have := hbox c; linarith)
    (QI_lt_of_PsiI_pos hpos)

section VVmodel
variable {b : ℕ}

/-- the vector `y + e − k` of `model_lower` (VV) -/
def uV (k : ℕ) (e : Fin b → ℕ) (y : Fin b → ℕ) : Fin b → ℤ := fun c => (y c : ℤ) + e c - k

/-- the residues modulo `m` on `I`, `0` elsewhere (VV) -/
def resI (m : ℕ) (I : Finset (Fin b)) (u : Fin b → ℤ) : Fin b → ℕ :=
  fun c => if c ∈ I then (u c % (m : ℤ)).toNat else 0

/-- `x` with its positive part weighted by `19/20` (VV) -/
noncomputable def gcl (x : ℝ) : ℝ := if 0 < x then 19 / 20 * x else x

theorem sum_sq_sub_le (u e : Fin b → ℝ) {A E : ℝ} (hu : ∀ c, |u c| ≤ A)
    (hu2 : ∑ c, u c ^ 2 ≤ A ^ 2) (he : ∀ c, 0 ≤ e c) (hE : ∑ c, e c = E) :
    ∑ c, (u c - e c) ^ 2 ≤ (A + E) ^ 2 := by
  have hec : ∀ c, e c ≤ E := fun c => hE ▸ Finset.single_le_sum (fun c _ => he c) (mem_univ c)
  have hpt : ∀ c, (u c - e c) ^ 2 ≤ u c ^ 2 + (2 * A + E) * e c := by
    intro c
    have h := abs_le.1 (hu c)
    nlinarith [mul_nonneg (he c) (sub_nonneg.2 (hec c)),
      mul_nonneg (he c) (by linarith [h.1] : 0 ≤ u c + A)]
  calc ∑ c, (u c - e c) ^ 2 ≤ ∑ c, (u c ^ 2 + (2 * A + E) * e c) :=
        Finset.sum_le_sum fun c _ => hpt c
    _ = ∑ c, u c ^ 2 + (2 * A + E) * E := by rw [Finset.sum_add_distrib, ← Finset.mul_sum, hE]
    _ ≤ A ^ 2 + (2 * A + E) * E := by linarith
    _ = (A + E) ^ 2 := by ring

end VVmodel

/-- the range and the balance of `y + e − k` -/
theorem uV_facts {b k D N : ℕ} {e y : Fin b → ℕ} (he : ∑ c, e c = 4 * D)
    (hN : N + 4 * D = k * b) (hy : y ∈ (univ : Finset (Fin b)).piAntidiag N) :
    (∀ c, -(k : ℤ) ≤ uV k e y c ∧ uV k e y c ≤ k * b - k) ∧ ∑ c, uV k e y c = 0 := by
  rw [mem_piAntidiag] at hy
  have hyc : ∀ c, y c ≤ N := fun c => hy.1 ▸ Finset.single_le_sum (fun c _ => Nat.zero_le _) (mem_univ c)
  have hec : ∀ c, e c ≤ 4 * D := fun c => he ▸ Finset.single_le_sum (fun c _ => Nat.zero_le _) (mem_univ c)
  refine ⟨fun c => ?_, ?_⟩
  · have h1 := hyc c; have h2 := hec c
    have h3 : ((y c + e c : ℕ) : ℤ) ≤ ((k * b : ℕ) : ℤ) := by exact_mod_cast (by omega : y c + e c ≤ k * b)
    unfold uV; push_cast at h3 ⊢; constructor <;> linarith [(y c : ℤ).le_refl, Int.natCast_nonneg (y c), Int.natCast_nonneg (e c)]
  · unfold uV
    rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin]
    have h1 : ∑ c, (y c : ℤ) = N := by exact_mod_cast hy.1
    have h2 : ∑ c, (e c : ℤ) = 4 * D := by exact_mod_cast he
    have h3 : ((N + 4 * D : ℕ) : ℤ) = ((k * b : ℕ) : ℤ) := by rw [hN]
    rw [h1, h2]; push_cast at h3 ⊢; simp only [nsmul_eq_mul]; linarith

/-- the weight at a positive point (V-D8 (viii) (3)) -/
theorem model_weight {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {e : Fin b → ℕ} (he : ∑ c, e c = 4 * DV b k)
    {y : Fin b → ℕ} (hy : y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k))
    (hJ : ∀ c ∈ J, uV k e y c = 0)
    (hpos : 0 < PsiI (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card)
      (univ \ insert c₀ J) (uV k e y)) :
    P0 b k (NV b k) * (19 / 20) ≤ Mult b (NV b k) y := by
  obtain ⟨hb, hb2, hkb, hbD, hDk, h20, h2m, -⟩ := parV hR hG hk
  have hN : NV b k + 4 * DV b k = k * b := NV_add hR hG hk
  obtain ⟨hbd, hsum⟩ := uV_facts he hN hy
  have hm : (2 : ℤ) * (k * b) ≤ (mmV b k : ℤ) := by exact_mod_cast h2m
  have hhalf : ∀ c, 2 * |uV k e y c| ≤ (mmV b k : ℤ) := by
    intro c
    have h := hbd c
    have hkk : (k : ℤ) ≤ k * b := by exact_mod_cast (Nat.le_mul_of_pos_right k (by omega))
    have h' : |uV k e y c| ≤ k * b := abs_le.mpr ⟨by linarith, by linarith⟩
    linarith
  have hcore := defect_core hR hG hk hc₀ hJ hsum hhalf (QI_lt_of_PsiI_pos hpos)
  have hfull : ∑ c, ((uV k e y c : ℤ) : ℝ) ^ 2 < (46 * (b : ℝ)) ^ 2 := by
    have h1 := Finset.sum_sdiff (f := fun c => ((uV k e y c : ℤ) : ℝ) ^ 2) (subset_univ J)
    rw [Finset.sum_eq_zero (s := J) (fun c hc => by simp [hJ c hc])] at h1
    rw [← h1, add_zero]
    exact hcore.trans_le (DeltaT_sq_le hR (by omega))
  have habs : ∀ c, |((uV k e y c : ℤ) : ℝ)| ≤ 46 * b := fun c =>
    (abs_lt_of_sq_lt_sq (lt_of_le_of_lt (Finset.single_le_sum (fun c _ => sq_nonneg _)
      (mem_univ c)) hfull) (by positivity)).le
  have hS := sum_sq_sub_le (fun c => ((uV k e y c : ℤ) : ℝ)) (fun c => (e c : ℝ)) habs hfull.le
    (fun c => by positivity) (by exact_mod_cast he : ∑ c, (e c : ℝ) = ((4 * DV b k : ℕ) : ℝ))
  have hyk : ∑ c, ((y c : ℝ) - k) ^ 2 = ∑ c, (((uV k e y c : ℤ) : ℝ) - (e c : ℝ)) ^ 2 := by
    apply Finset.sum_congr rfl; intro c _; unfold uV; push_cast; ring
  have hkR : (46 * (b : ℝ) + ((4 * DV b k : ℕ) : ℝ)) ^ 2 * 20 ≤ k := by
    have : ((20 * (4 * DV b k + 46 * b) ^ 2 : ℕ) : ℝ) ≤ k := by exact_mod_cast h20
    push_cast at this ⊢; linarith
  have hbk : b ≤ k := (Nat.le_self_pow (by norm_num) b).trans hb2
  have hk1 : 1 ≤ k := by omega
  have hkR0 : (0 : ℝ) < k := by exact_mod_cast hk1
  have hSk : ∑ c, ((y c : ℝ) - k) ^ 2 ≤ k / 20 := by
    rw [hyk, le_div_iff₀ (by norm_num)]; nlinarith
  have hmg := mult_ge hk1 (by unfold NV; omega) hy (by linarith [hSk])
  have hP0 := P0_pos (b := b) (N := NV b k) hk1 (by omega)
  have : (∑ c, ((y c : ℝ) - k) ^ 2) / k ≤ 1 / 20 := by rw [div_le_iff₀ hkR0]; linarith
  nlinarith [mul_nonneg hP0.le (sub_nonneg.2 this)]

/-- the pointwise lower bound of `model_lower` (V-D8 (viii) (3)) -/
theorem model_pt {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {e : Fin b → ℕ} (he : ∑ c, e c = 4 * DV b k)
    {y : Fin b → ℕ} (hy : y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k)) :
    P0 b k (NV b k) * (if (∀ c ∈ J, uV k e y c = 0) then
        gcl (PsiI (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card) (univ \ insert c₀ J)
          (fun c => ((resI (mmV b k) (univ \ insert c₀ J) (uV k e y) c : ℕ) : ℤ))) else 0)
      ≤ Mult b (NV b k) y * PsiJ (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card) J
          (univ \ insert c₀ J) (fun c => (y c : ℤ) + e c - k) := by
  obtain ⟨hb, hb2, hkb, hbD, hDk, h20, h2m, -⟩ := parV hR hG hk
  have hN : NV b k + 4 * DV b k = k * b := NV_add hR hG hk
  obtain ⟨hbd, hsum⟩ := uV_facts he hN hy
  have hmz : (0 : ℤ) < mmV b k := by exact_mod_cast (by omega : 0 < mmV b k)
  have hm : (k : ℤ) * b < mmV b k := by exact_mod_cast (by omega : k * b < mmV b k)
  have hbk : b ≤ k := (Nat.le_self_pow (by norm_num) b).trans hb2
  have hk1 : 1 ≤ k := by omega
  have hkk : (k : ℤ) ≤ k * b := by exact_mod_cast (Nat.le_mul_of_pos_right k (by omega))
  have hML := mult_le_P0 hk1 (by unfold NV; omega) hy
  change _ ≤ Mult b (NV b k) y * PsiJ _ _ _ J _ (uV k e y)
  split_ifs with hJ
  · have hprod : ∏ c ∈ J, dm (mmV b k) (uV k e y c) = 1 :=
      Finset.prod_eq_one fun c hc => by unfold dm; rw [hJ c hc]; simp
    have hres : PsiI (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card)
        (univ \ insert c₀ J) (uV k e y)
        = PsiI (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card) (univ \ insert c₀ J)
          (fun c => ((resI (mmV b k) (univ \ insert c₀ J) (uV k e y) c : ℕ) : ℤ)) := by
      apply PsiI_congr; intro c hc
      simp only [resI, if_pos hc]
      rw [Int.toNat_of_nonneg (Int.emod_nonneg _ hmz.ne')]
      rw [Int.emod_def]; exact ⟨uV k e y c / (mmV b k : ℤ), by ring⟩
    unfold PsiJ; rw [hprod, one_mul, ← hres]
    unfold gcl
    split_ifs with hp
    · have hw := model_weight hR hG hk hc₀ he hy hJ hp
      nlinarith [mul_le_mul_of_nonneg_right hw hp.le]
    · push Not at hp
      exact mul_le_mul_of_nonpos_right hML hp
  · push Not at hJ
    obtain ⟨c, hc, hne⟩ := hJ
    have hdm : dm (mmV b k) (uV k e y c) = 0 := by
      unfold dm; rw [if_neg]; intro hd
      apply hne; apply Int.eq_zero_of_abs_lt_dvd hd
      have := hbd c; rw [abs_lt]; constructor <;> linarith
    have : PsiJ (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card) J
        (univ \ insert c₀ J) (uV k e y) = 0 := by
      unfold PsiJ; rw [Finset.prod_eq_zero hc hdm, zero_mul]
    rw [this]; simp

/-- (1) of V-D8 (viii): the residue map is injective on the compositions with `u_J = 0` -/
theorem model_inj {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {e : Fin b → ℕ} (he : ∑ c, e c = 4 * DV b k) :
    Set.InjOn (fun y => resI (mmV b k) (univ \ insert c₀ J) (uV k e y))
      ((((univ : Finset (Fin b)).piAntidiag (NV b k)).filter
        (fun y => ∀ c ∈ J, uV k e y c = 0) : Finset (Fin b → ℕ)) : Set (Fin b → ℕ)) := by
  obtain ⟨hb, hb2, hkb, hbD, hDk, h20, h2m, -⟩ := parV hR hG hk
  have hN : NV b k + 4 * DV b k = k * b := NV_add hR hG hk
  have hmz : (0 : ℤ) < mmV b k := by exact_mod_cast (by omega : 0 < mmV b k)
  have hm : (k : ℤ) * b < mmV b k := by exact_mod_cast (by omega : k * b < mmV b k)
  intro y hy y' hy' hres
  rw [Finset.mem_coe, Finset.mem_filter] at hy hy'
  obtain ⟨hb1, hs1⟩ := uV_facts he hN hy.1
  obtain ⟨hb2', hs2⟩ := uV_facts he hN hy'.1
  have hI : ∀ c, c ≠ c₀ → uV k e y c = uV k e y' c := by
    intro c hc0
    by_cases hcJ : c ∈ J
    · rw [hy.2 c hcJ, hy'.2 c hcJ]
    have hcI : c ∈ univ \ insert c₀ J := by simp [hc0, hcJ]
    have h1 := congrFun hres c
    simp only [resI, if_pos hcI] at h1
    have e1 : uV k e y c % mmV b k = uV k e y' c % mmV b k := by
      have := Int.toNat_of_nonneg (Int.emod_nonneg (uV k e y c) hmz.ne')
      have := Int.toNat_of_nonneg (Int.emod_nonneg (uV k e y' c) hmz.ne')
      omega
    have hd : (mmV b k : ℤ) ∣ uV k e y c - uV k e y' c := Int.ModEq.dvd e1.symm
    have := Int.eq_zero_of_abs_lt_dvd hd (by
      have := hb1 c; have := hb2' c; rw [abs_lt]; constructor <;> linarith)
    linarith
  have h0 : uV k e y c₀ = uV k e y' c₀ := by
    have e1 := Finset.add_sum_erase univ (uV k e y) (mem_univ c₀)
    have e2 := Finset.add_sum_erase univ (uV k e y') (mem_univ c₀)
    have e3 : ∑ c ∈ univ.erase c₀, uV k e y c = ∑ c ∈ univ.erase c₀, uV k e y' c :=
      Finset.sum_congr rfl fun c hc => hI c (Finset.ne_of_mem_erase hc)
    linarith
  funext c
  have h : uV k e y c = uV k e y' c := by
    by_cases hc : c = c₀
    · rw [hc]; exact h0
    · exact hI c hc
  unfold uV at h
  have : (y c : ℤ) = y' c := by linarith
  exact_mod_cast this

/-- (2) of V-D8 (viii): every grid point where `Ψ > 0` is the residue vector of a composition -/
theorem model_surj {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {e : Fin b → ℕ} (he : ∑ c, e c = 4 * DV b k)
    {v : Fin b → ℕ} (hv : v ∈ gridI (mmV b k) (univ \ insert c₀ J))
    (hpos : 0 < PsiI (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card)
      (univ \ insert c₀ J) (fun c => (v c : ℤ))) :
    ∃ y ∈ ((univ : Finset (Fin b)).piAntidiag (NV b k)).filter (fun y => ∀ c ∈ J, uV k e y c = 0),
      resI (mmV b k) (univ \ insert c₀ J) (uV k e y) = v := by
  obtain ⟨hb, hb2, hkb, hbD, hDk, h20, h2m, -⟩ := parV hR hG hk
  set I := univ \ insert c₀ J with hI
  set m := mmV b k with hmdef
  set Δ2 := Δ2V b R₀ I.card with hΔ2
  have hm0 : 0 < m := by omega
  have hmz : (0 : ℤ) < m := by exact_mod_cast hm0
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm0
  have hqb : I.card ≤ b - 1 := card_I_le
  obtain ⟨-, hsmall2⟩ := Δ2V_small (k := k) hR hG hk hqb
  have hpi0 := Real.pi_pos
  unfold gridI at hv
  rw [Fintype.mem_piFinset] at hv
  have hvI : ∀ c, c ∉ I → v c = 0 := fun c hc => by
    have := hv c; rw [if_neg hc] at this; simpa using this
  have hvlt : ∀ c ∈ I, v c < m := fun c hc => by
    have := hv c; rw [if_pos hc] at this; simpa using this
  set w : Fin b → ℤ := fun c => if c ∈ I then (if 2 * (v c : ℤ) ≤ m then (v c : ℤ) else v c - m)
    else 0 with hw
  have hwJ : ∀ c, c ∉ I → w c = 0 := fun c hc => by simp [hw, hc]
  have hwv : ∀ c ∈ I, (m : ℤ) ∣ w c - v c := by
    intro c hc; simp only [hw, if_pos hc]; split_ifs
    · simp
    · exact ⟨-1, by ring⟩
  have hwhalf : ∀ c ∈ I, 2 * |w c| ≤ m := by
    intro c hc
    have hl : (v c : ℤ) < m := by exact_mod_cast hvlt c hc
    simp only [hw, if_pos hc]; split_ifs with h
    · rw [abs_of_nonneg (by positivity)]; exact h
    · rw [abs_of_neg (by omega)]; omega
  have hQ : QI m I w < Δ2 := QI_lt_of_PsiI_pos ((PsiI_congr hwv).symm ▸ hpos)
  have hwsq : ∀ c ∈ I, ((w c : ℝ)) ^ 2 ≤ Real.pi ^ 2 * Δ2 / 4 := by
    intro c hc
    have hj := tau2_ge_jordan hm0 (hwhalf c hc)
    have hτ : tau2 m (w c) ≤ QI m I w := by
      unfold QI
      have := Finset.single_le_sum (fun c _ => tau2_nonneg m (w c)) hc
      linarith [tau2_nonneg m (∑ c ∈ I, w c)]
    rw [div_le_iff₀ (by positivity)] at hj
    rw [le_div_iff₀ (by norm_num)]; nlinarith
  set S := ∑ c ∈ I, w c with hS
  have hSR : ((S : ℤ) : ℝ) ^ 2 ≤ (m : ℝ) ^ 2 / 4 := by
    have hcs := sq_sum_le_card_mul_sum_sq (s := I) (f := fun c => ((w c : ℤ) : ℝ))
    have h2 : ∑ c ∈ I, ((w c : ℝ)) ^ 2 ≤ I.card * (Real.pi ^ 2 * Δ2 / 4) := by
      calc _ ≤ ∑ c ∈ I, Real.pi ^ 2 * Δ2 / 4 := Finset.sum_le_sum hwsq
        _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]
    rw [hS]; push_cast
    calc (∑ c ∈ I, (w c : ℝ)) ^ 2 ≤ I.card * ∑ c ∈ I, ((w c : ℝ)) ^ 2 := hcs
      _ ≤ I.card * (I.card * (Real.pi ^ 2 * Δ2 / 4)) := by gcongr
      _ = (Real.pi ^ 2 * (I.card : ℝ) ^ 2 * Δ2) / 4 := by ring
      _ ≤ (m : ℝ) ^ 2 / 4 := by gcongr
  have hShalf : 2 * |S| ≤ m := by
    have h := abs_le_of_sq_le_sq (a := 2 * ((S : ℤ) : ℝ)) (b := (m : ℝ)) (by nlinarith) hmR.le
    have h3 : ((|2 * S| : ℤ) : ℝ) ≤ ((m : ℕ) : ℝ) := by rw [Int.cast_abs]; push_cast; exact h
    have h4 : |2 * S| ≤ (m : ℤ) := by exact_mod_cast h3
    rwa [abs_mul, abs_two] at h4
  set u : Fin b → ℤ := fun c => w c + if c = c₀ then -S else 0 with hu
  have hc₀I : c₀ ∉ I := by simp [hI]
  have huI : ∀ c ∈ I, u c = w c := fun c hc => by
    have : c ≠ c₀ := fun h => hc₀I (h ▸ hc)
    simp [hu, this]
  have huJ : ∀ c ∈ J, u c = 0 := fun c hc => by
    have hcI : c ∉ I := by simp [hI, hc]
    have hne : c ≠ c₀ := fun h => hc₀ (h ▸ hc)
    simp [hu, hwJ c hcI, hne]
  have hu0 : u c₀ = -S := by simp [hu, hwJ c₀ hc₀I]
  have husum : ∑ c, u c = 0 := by
    simp only [hu, Finset.sum_add_distrib, Finset.sum_ite_eq', mem_univ, if_true]
    have : ∑ c, w c = S := by
      rw [hS]; symm; apply Finset.sum_subset (subset_univ I); intro c _ hc; exact hwJ c hc
    rw [this]; ring
  have huhalf : ∀ c, 2 * |u c| ≤ (m : ℤ) := by
    intro c
    by_cases hc : c ∈ I
    · rw [huI c hc]; exact hwhalf c hc
    by_cases h0 : c = c₀
    · rw [h0, hu0, abs_neg]; exact hShalf
    · have : u c = 0 := by simp [hu, hwJ c hc, h0]
      rw [this]; simp
  have hQu : QI m I u < Δ2 := by rw [QI_congr huI]; exact hQ
  have hcore := defect_core hR hG hk hc₀ huJ husum huhalf hQu
  have hfull : ∑ c, ((u c : ℝ)) ^ 2 < (46 * (b : ℝ)) ^ 2 := by
    have h1 := Finset.sum_sdiff (f := fun c => ((u c : ℤ) : ℝ) ^ 2) (subset_univ J)
    rw [Finset.sum_eq_zero (s := J) (fun c hc => by simp [huJ c hc])] at h1
    rw [← h1, add_zero]
    exact hcore.trans_le (DeltaT_sq_le hR (by omega))
  have habs : ∀ c, |u c| ≤ 46 * b := by
    intro c
    have h := (abs_lt_of_sq_lt_sq (lt_of_le_of_lt (Finset.single_le_sum (fun c _ => sq_nonneg _)
      (mem_univ c)) hfull) (by positivity)).le
    have h' : ((|u c| : ℤ) : ℝ) ≤ ((46 * b : ℤ) : ℝ) := by rw [Int.cast_abs]; push_cast; exact h
    exact_mod_cast h'
  have hec : ∀ c, e c ≤ 4 * DV b k := fun c =>
    he ▸ Finset.single_le_sum (fun c _ => Nat.zero_le _) (mem_univ c)
  have hynn : ∀ c, 0 ≤ u c - e c + k := by
    intro c
    have h1 := (abs_le.1 (habs c)).1
    have h2 : (e c : ℤ) ≤ 4 * DV b k := by exact_mod_cast hec c
    have h3 : (4 * DV b k : ℤ) + 46 * b ≤ k := by exact_mod_cast hDk
    linarith
  set y : Fin b → ℕ := fun c => (u c - e c + k).toNat with hy
  have hyc : ∀ c, ((y c : ℕ) : ℤ) = u c - e c + k := fun c => Int.toNat_of_nonneg (hynn c)
  have hyu : uV k e y = u := by funext c; simp only [uV]; rw [hyc c]; ring
  refine ⟨y, ?_, ?_⟩
  · rw [Finset.mem_filter, mem_piAntidiag]
    refine ⟨⟨?_, fun i _ => mem_univ i⟩, fun c hc => by rw [hyu]; exact huJ c hc⟩
    have : ((∑ c, y c : ℕ) : ℤ) = ((NV b k : ℕ) : ℤ) := by
      push_cast
      rw [Finset.sum_congr rfl fun c _ => hyc c, Finset.sum_add_distrib, Finset.sum_sub_distrib,
        husum, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      have h2 : ∑ c, (e c : ℤ) = 4 * DV b k := by exact_mod_cast he
      rw [h2]; unfold NV; push_cast [Nat.cast_sub (by have := NV_add hR hG hk; omega : 4 * DV b k ≤ k * b)]; ring
    exact_mod_cast this
  · rw [hyu]; funext c; simp only [resI]
    split_ifs with hc
    · rw [huI c hc]
      have : w c % m = (v c : ℤ) := by
        obtain ⟨z, hz⟩ := hwv c hc
        rw [show w c = v c + m * z by linarith, Int.add_mul_emod_self_left]
        exact Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hvlt c hc)
      rw [this]; simp
    · exact (hvI c hc).symm

/-- PROOF §7 Step 4: the model term of one root, from below -/
theorem model_lower {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hGV : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {e : Fin b → ℕ}
    (he : ∑ c, e c = 4 * DV b k) :
    P0 b k (NV b k) * (1 / 16 * (3 * ((univ \ insert c₀ J).card : ℝ) * ((mmV b k : ℕ) : ℝ) ^ 2
        / (Real.pi ^ 2 * ((HV R₀ b k : ℕ) : ℝ) ^ 2))
        * (((mmV b k : ℕ) : ℝ) * Etri (HV R₀ b k)) ^ (univ \ insert c₀ J).card)
      ≤ ∑ y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k), Mult b (NV b k) y
          * PsiJ (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card) J (univ \ insert c₀ J)
              (fun c => (y c : ℤ) + e c - k) := by
  obtain ⟨hb, hb2, hkb, hbD, hDk, h20, h2m, hH1, hHm, h12⟩ := parV hR hGV hk
  have hbk : b ≤ k := (Nat.le_self_pow (by norm_num) b).trans hb2
  have hk1 : 1 ≤ k := by omega
  have hP0 := P0_pos (b := b) (N := NV b k) hk1 (by omega)
  have h1 := fun y (hy : y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k)) =>
    model_pt hR hGV hk hc₀ he hy
  have hsub : (((univ : Finset (Fin b)).piAntidiag (NV b k)).filter
        (fun y => ∀ c ∈ J, uV k e y c = 0)).image
        (fun y => resI (mmV b k) (univ \ insert c₀ J) (uV k e y))
      ⊆ gridI (mmV b k) (univ \ insert c₀ J) := by
    intro v hv
    obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 hv
    unfold gridI; rw [Fintype.mem_piFinset]; intro c
    simp only [resI]
    split_ifs with hc
    · rw [mem_range]
      have hmz : (0 : ℤ) < mmV b k := by exact_mod_cast (by omega : 0 < mmV b k)
      have h1 := Int.emod_nonneg (uV k e y c) hmz.ne'
      have h2 := Int.emod_lt_of_pos (uV k e y c) hmz
      omega
    · simp
  set I := univ \ insert c₀ J with hI
  set m := mmV b k with hmdef
  set H := HV R₀ b k with hHdef
  set Δ2 := Δ2V b R₀ I.card with hΔ2
  set N' := NV b k with hN'
  set Y0 := ((univ : Finset (Fin b)).piAntidiag N').filter (fun y => ∀ c ∈ J, uV k e y c = 0)
    with hY0
  set g : (Fin b → ℕ) → ℝ := fun v => gcl (PsiI m H Δ2 I (fun c => (v c : ℤ))) with hg
  set R' : ℝ := 3 * (I.card : ℝ) * (m : ℝ) ^ 2 / (Real.pi ^ 2 * (H : ℝ) ^ 2) with hR'
  set Z : ℝ := ((m : ℝ) * Etri H) ^ I.card with hZ
  have h2 : ∑ y ∈ (univ : Finset (Fin b)).piAntidiag N',
      P0 b k N' * (if (∀ c ∈ J, uV k e y c = 0) then g (resI m I (uV k e y)) else 0)
        = P0 b k N' * ∑ v ∈ Y0.image (fun y => resI m I (uV k e y)), g v := by
    rw [← Finset.mul_sum, ← Finset.sum_filter, Finset.sum_image (model_inj hR hGV hk hc₀ he)]
  have h3 : ∑ v ∈ gridI m I, g v ≤ ∑ v ∈ Y0.image (fun y => resI m I (uV k e y)), g v := by
    rw [← Finset.sum_sdiff hsub]
    have : ∑ v ∈ gridI m I \ Y0.image (fun y => resI m I (uV k e y)), g v ≤ 0 := by
      apply Finset.sum_nonpos
      intro v hv
      rw [mem_sdiff] at hv
      by_contra hpos; push Not at hpos
      have hP : 0 < PsiI m H Δ2 I (fun c => (v c : ℤ)) := by
        simp only [hg, gcl] at hpos; split_ifs at hpos with h
        · exact h
        · exact hpos
      obtain ⟨y, hy, hφ⟩ := model_surj hR hGV hk hc₀ he hv.1 hP
      exact hv.2 (Finset.mem_image.2 ⟨y, hy, hφ⟩)
    linarith
  have h4 : 1 / 16 * R' * Z ≤ ∑ v ∈ gridI m I, g v := by
    have hpt : ∀ v ∈ gridI m I, 19 / 20 * Δ2 * kapI m H I (fun c => (v c : ℤ))
        - QI m I (fun c => (v c : ℤ)) * kapI m H I (fun c => (v c : ℤ)) ≤ g v := by
      intro v _
      have hκ := kapI_nonneg m H I (fun c => (v c : ℤ))
      have hQ := QI_nonneg m I (fun c => (v c : ℤ))
      have hΔ : 0 ≤ Δ2 := Δ2V_nonneg b R₀ I.card
      simp only [hg, PsiI]
      unfold gcl
      by_cases h : 0 < (Δ2 - QI m I (fun c => (v c : ℤ))) * kapI m H I (fun c => (v c : ℤ))
      · rw [if_pos h]; nlinarith [mul_nonneg hQ hκ]
      · rw [if_neg h]; nlinarith [mul_nonneg hΔ hκ]
    have hsum := Finset.sum_le_sum hpt
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum, sum_kapI hHm.le I] at hsum
    have hQκ := sum_QI_kapI_le hH1 hHm I
    have hΔe : Δ2 = 9 / 8 * R' := Δ2V_eq hR hkb
    have hR'0 : 0 ≤ R' := by positivity
    have hZ0 : 0 ≤ Z := by
      apply pow_nonneg; apply mul_nonneg (Nat.cast_nonneg _); unfold Etri; positivity
    rw [hΔe] at hsum
    nlinarith [mul_nonneg hR'0 hZ0]
  calc P0 b k N' * (1 / 16 * R' * Z) ≤ P0 b k N' * ∑ v ∈ gridI m I, g v := by gcongr
    _ ≤ P0 b k N' * ∑ v ∈ Y0.image (fun y => resI m I (uV k e y)), g v := by gcongr
    _ = _ := h2.symm
    _ ≤ _ := Finset.sum_le_sum h1

/-- `|A_t| ≥ M/(2b)` for an interval of `M ≥ 2b` roots and any residue -/
theorem card_cong_ge {b N₁ M r : ℕ} (hb : 2 ≤ b) (hM : 2 * b ≤ M) (hr : ∃ t < M, CongR b N₁ r t) :
    (M : ℝ) / (2 * b) ≤ ((range M).filter (CongR b N₁ r)).card := by
  obtain ⟨t₀, ht₀, hc⟩ := hr
  have hd : 0 < b - 1 := by omega
  set L := M / (b - 1) with hL
  have hmem : ∀ i < L, t₀ % (b - 1) + i * (b - 1) ∈ (range M).filter (CongR b N₁ r) := by
    intro i hi
    rw [mem_filter, mem_range]
    constructor
    · have h1 : (i + 1) * (b - 1) ≤ M := (Nat.le_div_iff_mul_le hd).1 hi
      have h2 := Nat.mod_lt t₀ hd
      nlinarith
    · unfold CongR at hc ⊢
      have hmod : N₁ + (t₀ % (b - 1) + i * (b - 1)) ≡ N₁ + t₀ [MOD b - 1] := by
        apply Nat.ModEq.add_left
        unfold Nat.ModEq
        rw [Nat.add_mul_mod_self_right, Nat.mod_mod]
      have hX : (N₁ + t₀) ^ 2 + (N₁ + t₀) ^ 3
          ≡ (N₁ + (t₀ % (b - 1) + i * (b - 1))) ^ 2 + (N₁ + (t₀ % (b - 1) + i * (b - 1))) ^ 3
            [MOD b - 1] := (hmod.symm.pow 2).add (hmod.symm.pow 3)
      have := (Nat.modEq_iff_dvd.1 hX)
      have h := dvd_add this hc
      rwa [sub_add_sub_cancel] at h
  have hinj : Set.InjOn (fun i => t₀ % (b - 1) + i * (b - 1)) (range L : Set ℕ) := by
    intro i _ i' _ h
    simp only at h
    exact Nat.eq_of_mul_eq_mul_right hd (by omega)
  have hcard : L ≤ ((range M).filter (CongR b N₁ r)).card := by
    have := Finset.card_le_card (s := (range L).image (fun i => t₀ % (b - 1) + i * (b - 1)))
      (t := (range M).filter (CongR b N₁ r)) (by
        intro x hx
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hx
        exact hmem i (mem_range.1 hi))
    rwa [Finset.card_image_of_injOn hinj, card_range] at this
  have hlt : M < (b - 1) * (L + 1) := Nat.lt_mul_div_succ M hd
  have hL1 : 1 ≤ L := (Nat.le_div_iff_mul_le hd).2 (by omega)
  have key : M ≤ 2 * b * L := by
    have e1 : (b - 1) * (L + 1) = (b - 1) * L + (b - 1) := by ring
    have e2 : (b - 1) * 1 ≤ (b - 1) * L := Nat.mul_le_mul_left _ hL1
    have e3 : (b - 1) * L ≤ b * L := Nat.mul_le_mul_right _ (by omega)
    have e4 : 2 * b * L = b * L + b * L := by ring
    omega
  have hbR : (0 : ℝ) < 2 * b := by positivity
  rw [div_le_iff₀ hbR]
  have : (M : ℝ) ≤ 2 * b * L := by exact_mod_cast key
  have h2 : (L : ℝ) ≤ ((range M).filter (CongR b N₁ r)).card := by exact_mod_cast hcard
  nlinarith

/-- PROOF §7 Step 5: the main term beats the error -/
theorem final_ineqV {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {q : ℕ} (hq : q ≤ b - 1) (hq1 : 1 ≤ q) {M : ℝ} (hM : 0 < M) :
    (Δ2V b R₀ q + ((q : ℝ) + 1) * ((mmV b k : ℕ) : ℝ) ^ 2 / Real.pi ^ 2)
        * (4 * ((HV R₀ b k : ℕ) : ℝ) ^ 4) ^ q * (M * (1 / (b : ℝ) ^ (YV b k - 2)))
      < M / (2 * b) * (P0 b k (NV b k) * (1 / 16 * (3 * (q : ℝ) * ((mmV b k : ℕ) : ℝ) ^ 2
          / (Real.pi ^ 2 * ((HV R₀ b k : ℕ) : ℝ) ^ 2))
          * (((mmV b k : ℕ) : ℝ) * Etri (HV R₀ b k)) ^ q)) := by
  obtain ⟨hb, hb2, hkb, hbD, hDk, h20, h2m, hH1, hHm, h12⟩ := parV hR hG hk
  obtain ⟨-, hR2, -, -⟩ := bigV hR hG
  have hbk : b ≤ k := (Nat.le_self_pow (by norm_num) b).trans hb2
  have hk1 : 1 ≤ k := by omega
  have hYp := (YV_pow (b := b) (k := k) (by omega) hk).1
  have hY8 : 8 ≤ YV b k := by unfold YV; omega
  have hP0 := P0_ge (b := b) (k := k) (N := NV b k) hk1 (by omega)
    (by have := NV_add hR hG hk; omega)
  have hEt := Etri_ge (H := HV R₀ b k) hH1
  have hΔe := Δ2V_eq (q := q) hR hkb
  have hR0b : R₀ ≤ b := le_trans (Nat.le_self_pow (by norm_num) R₀) hR2
  have hHnat : HV R₀ b k ≤ b * (k * b) := by unfold HV; exact Nat.mul_le_mul_right _ hR0b
  have hH4nat : 4 ≤ HV R₀ b k := by
    unfold HV
    have : b ≤ k * b := Nat.le_mul_of_pos_left b (by omega)
    have : k * b ≤ R₀ * (k * b) := Nat.le_mul_of_pos_left _ (by omega)
    omega
  set m : ℝ := ((mmV b k : ℕ) : ℝ) with hm
  set H : ℝ := ((HV R₀ b k : ℕ) : ℝ) with hH
  set E := Etri (HV R₀ b k) with hEdef
  set P := P0 b k (NV b k) with hP
  set X : ℝ := ((k * b : ℕ) : ℝ) with hX
  set B : ℝ := (b : ℝ) with hB
  set Q : ℝ := (q : ℝ) with hQ
  set Y := YV b k with hYdef
  have hB0 : (32768 : ℝ) ≤ B := by rw [hB]; exact_mod_cast hb
  have hX0 : (0 : ℝ) < X := by rw [hX]; exact_mod_cast hkb
  have hH4 : (4 : ℝ) ≤ H := by rw [hH]; exact_mod_cast hH4nat
  have hHX : H ≤ B * X := by rw [hH, hB, hX]; exact_mod_cast hHnat
  have h12R : 12 * H ≤ m := by rw [hH, hm]; exact_mod_cast h12
  have hm0 : 0 < m := by linarith
  have hQ1 : (1 : ℝ) ≤ Q := by rw [hQ]; exact_mod_cast hq1
  have hpi0 := Real.pi_pos
  have hE0 : 0 < E := lt_of_lt_of_le (by positivity) hEt
  have hYR : B ^ 8 * X ^ (b + 1) ≤ B ^ Y := by rw [hB, hX]; exact_mod_cast hYp
  have hYsplit : B ^ Y = B ^ (Y - 2) * B ^ 2 := by rw [← pow_add]; congr 1; omega
  have hY2 : B ^ 6 * X ^ (b + 1) ≤ B ^ (Y - 2) := by
    rw [hYsplit] at hYR
    have : (B ^ 6 * X ^ (b + 1)) * B ^ 2 ≤ B ^ (Y - 2) * B ^ 2 := by
      calc (B ^ 6 * X ^ (b + 1)) * B ^ 2 = B ^ 8 * X ^ (b + 1) := by ring
        _ ≤ _ := hYR
    exact le_of_mul_le_mul_right this (by positivity)
  have hXpow : X ^ (b - 1) * X ^ 2 = X ^ (b + 1) := by rw [← pow_add]; congr 1; omega
  -- the core inequality
  have hcore : 64 * (Q + 1) * B * X ^ (b - 1) * H ^ 2 < 3 * Q * B ^ (Y - 2) := by
    have h1 : H ^ 2 ≤ B ^ 2 * X ^ 2 := by
      have := pow_le_pow_left₀ (by positivity) hHX 2; rw [mul_pow] at this; exact this
    have hXb : 0 < X ^ (b - 1) := by positivity
    calc 64 * (Q + 1) * B * X ^ (b - 1) * H ^ 2
        ≤ 64 * (2 * Q) * B * X ^ (b - 1) * (B ^ 2 * X ^ 2) := by gcongr; linarith
      _ = 128 * Q * B ^ 3 * X ^ (b + 1) := by rw [← hXpow]; ring
      _ < 3 * Q * (B ^ 6 * X ^ (b + 1)) := by
        have hX1 : 0 < X ^ (b + 1) := by positivity
        have hB3p : (0 : ℝ) < B ^ 3 := by positivity
        have hB3a : (128 : ℝ) < 3 * B ^ 3 := by
          have : B ≤ B ^ 3 := le_self_pow₀ (by linarith) (by norm_num)
          linarith
        have hB3 : 128 * B ^ 3 < 3 * B ^ 6 := by
          have := mul_lt_mul_of_pos_right hB3a hB3p
          calc 128 * B ^ 3 < 3 * B ^ 3 * B ^ 3 := this
            _ = 3 * B ^ 6 := by ring
        linarith [mul_lt_mul_of_pos_right hB3 (mul_pos (by linarith : (0:ℝ) < Q) hX1)]
      _ ≤ 3 * Q * B ^ (Y - 2) := by gcongr
  -- the pieces
  have hC : Δ2V b R₀ q + (Q + 1) * m ^ 2 / Real.pi ^ 2 ≤ 2 * (Q + 1) * m ^ 2 / Real.pi ^ 2 := by
    rw [hΔe]
    have : 9 / 8 * (3 * Q * m ^ 2 / (Real.pi ^ 2 * H ^ 2)) ≤ (Q + 1) * m ^ 2 / Real.pi ^ 2 := by
      rw [show 9 / 8 * (3 * Q * m ^ 2 / (Real.pi ^ 2 * H ^ 2))
          = (27 * Q / (8 * H ^ 2)) * (m ^ 2 / Real.pi ^ 2) by ring,
        show (Q + 1) * m ^ 2 / Real.pi ^ 2 = (Q + 1) * (m ^ 2 / Real.pi ^ 2) by ring]
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      rw [div_le_iff₀ (by positivity)]
      have h16 : (16 : ℝ) ≤ H ^ 2 := by
        calc (16 : ℝ) = 4 ^ 2 := by norm_num
          _ ≤ H ^ 2 := pow_le_pow_left₀ (by norm_num) hH4 2
      linarith [mul_le_mul_of_nonneg_left h16 (by linarith : (0 : ℝ) ≤ Q + 1)]
    have e : 2 * (Q + 1) * m ^ 2 / Real.pi ^ 2
        = (Q + 1) * m ^ 2 / Real.pi ^ 2 + (Q + 1) * m ^ 2 / Real.pi ^ 2 := by ring
    rw [e]; linarith
  have hW : (4 * H ^ 4) ^ q ≤ (m * E) ^ q :=
    pow_le_pow_left₀ (by positivity) (by nlinarith [pow_pos (by linarith : (0:ℝ) < H) 3]) q
  set W := (m * E) ^ q with hWdef
  have hW0 : 0 < W := by positivity
  have hBY : 0 < B ^ (Y - 2) := by positivity
  have hXb : 0 < X ^ (b - 1) := by positivity
  calc (Δ2V b R₀ q + (Q + 1) * m ^ 2 / Real.pi ^ 2) * (4 * H ^ 4) ^ q * (M * (1 / B ^ (Y - 2)))
      ≤ (2 * (Q + 1) * m ^ 2 / Real.pi ^ 2) * W * (M * (1 / B ^ (Y - 2))) := by gcongr
    _ = (m ^ 2 / Real.pi ^ 2 * W * M) * (2 * (Q + 1) / B ^ (Y - 2)) := by ring
    _ < (m ^ 2 / Real.pi ^ 2 * W * M) * (3 * Q / (32 * B * X ^ (b - 1) * H ^ 2)) := by
        apply mul_lt_mul_of_pos_left _ (by positivity)
        rw [div_lt_div_iff₀ hBY (by positivity)]
        linarith [hcore]
    _ = M / (2 * B) * (1 / X ^ (b - 1) * (1 / 16 * (3 * Q * m ^ 2 / (Real.pi ^ 2 * H ^ 2)) * W)) := by
        field_simp; ring
    _ ≤ M / (2 * B) * (P * (1 / 16 * (3 * Q * m ^ 2 / (Real.pi ^ 2 * H ^ 2)) * W)) := by
        gcongr

/-- **Theorem V in convenient terms**: in the class of total length `kb`, in the residue `r` of
`KFeasible`, some root has the digits of `J` exactly `k` times and a defect `< Δ²` on the others -/
theorem theoremV_class {b R₀ j k N₁ M w₂ w₃ r : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b)
    (hk : b ^ 4 ≤ k) (B : BigClass b (k * b) N₁ M w₂ w₃) (hr : ∃ t < M, CongR b N₁ r t)
    {J : Finset (Fin b)} (hJ : J.card = j) :
    ∃ t < M, CongR b N₁ r t ∧ (∀ c ∈ J, cnt b (N₁ + t) c = k) ∧
      ∑ c ∈ univ \ J, ((cnt b (N₁ + t) c : ℝ) - k) ^ 2 < DeltaT b R₀ ^ 2 := by
  obtain ⟨hb, hb2, hkb, hbD, hDk, h20, h2m, hH1, hHm, h12⟩ := parV hR hG hk
  obtain ⟨-, -, -, hG2⟩ := bigV hR hG
  have hG1 := GV_ge b R₀ j
  -- `j < b`
  have hjb : 225 * j ≤ b := by
    have hc : Real.sqrt j ≤ ⌈Real.sqrt j⌉₊ := Nat.le_ceil _
    have h1 : (j : ℝ) ≤ (⌈Real.sqrt j⌉₊ : ℝ) ^ 2 := by
      have := Real.sq_sqrt (Nat.cast_nonneg (α := ℝ) j)
      nlinarith [Real.sqrt_nonneg (j : ℝ)]
    have h2 : j ≤ ⌈Real.sqrt j⌉₊ ^ 2 := by exact_mod_cast h1
    have h3 : 15 * ⌈Real.sqrt j⌉₊ ≤ GV b R₀ j := by unfold GV; omega
    have h4 : (15 * ⌈Real.sqrt j⌉₊) ^ 2 ≤ GV b R₀ j ^ 2 := Nat.pow_le_pow_left h3 2
    have h5 : 225 * j ≤ (15 * ⌈Real.sqrt j⌉₊) ^ 2 := by
      rw [mul_pow]; norm_num; exact h2
    omega
  have hJlt : J.card < (univ : Finset (Fin b)).card := by
    rw [card_univ, Fintype.card_fin]; omega
  obtain ⟨c₀, -, hc₀⟩ := Finset.exists_mem_notMem_of_card_lt_card hJlt
  have hq1 : 1 ≤ (univ \ insert c₀ J).card := by
    have h1 : (insert c₀ J).card = j + 1 := by rw [card_insert_of_notMem hc₀, hJ]
    have h2 := Finset.card_sdiff_add_card_eq_card (subset_univ (insert c₀ J))
    rw [card_univ, Fintype.card_fin, h1] at h2
    omega
  set I := univ \ insert c₀ J with hI
  have hqb : I.card ≤ b - 1 := card_I_le
  have hdisj : Disjoint J I := by
    rw [Finset.disjoint_left]; intro c hcJ hcI
    rw [hI, mem_sdiff, mem_insert] at hcI; exact hcI.2 (Or.inr hcJ)
  have hcard := card_cong_ge (r := r) (N₁ := N₁) (by omega) B.h2b hr
  have hMpos : (0 : ℝ) < M := by have := B.h2b; exact_mod_cast (by omega : 0 < M)
  have hfin := final_ineqV hR hG hk hqb hq1 hMpos
  set Δ2 := Δ2V b R₀ I.card with hΔ2
  have hTR := trig_PsiJ (m := mmV b k) (H := HV R₀ b k) (Δ2 := Δ2) hH1 (by omega)
    (Δ2V_nonneg b R₀ I.card) hdisj
  have hKC := kernel_compare (r := r) hG hG1 hk B (fun θ hθ => box_ok hR hG hJ hqb hθ) hTR
  set A := (range M).filter (CongR b N₁ r) with hA
  -- the edge
  have hw2 := w2_room hG hG1 hk B.hw2
  have h2D2 : 2 * DV b k ≤ w₂ := by omega
  have h2D3 : 2 * DV b k ≤ w₃ := le_trans h2D2 B.hw23
  -- the model side, from below
  set L := P0 b k (NV b k) * (1 / 16 * (3 * (I.card : ℝ) * ((mmV b k : ℕ) : ℝ) ^ 2
        / (Real.pi ^ 2 * ((HV R₀ b k : ℕ) : ℝ) ^ 2))
        * (((mmV b k : ℕ) : ℝ) * Etri (HV R₀ b k)) ^ I.card) with hL
  set Mod : ℝ := ∑ t ∈ A, ∑ y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k),
      Mult b (NV b k) y * PsiJ (mmV b k) (HV R₀ b k) Δ2 J I
        (fun c => (y c : ℤ) + ecnt b w₂ w₃ (DV b k) (N₁ + t) c - k) with hMod
  have hModC : ∑ t ∈ A, ∑ y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k),
      (Mult b (NV b k) y : ℂ) * ((PsiJ (mmV b k) (HV R₀ b k) Δ2 J I
        (fun c => (y c : ℤ) + ecnt b w₂ w₃ (DV b k) (N₁ + t) c - k) : ℝ) : ℂ) = (Mod : ℂ) := by
    rw [hMod]; push_cast; rfl
  have hModL : (A.card : ℝ) * L ≤ Mod := by
    rw [hMod, ← nsmul_eq_mul, ← Finset.sum_const]
    apply Finset.sum_le_sum; intro t _
    exact model_lower hR hG hk hc₀ (sum_ecnt (by omega) h2D2 h2D3 (N₁ + t))
  have hL0 : 0 ≤ L := by
    rw [hL]
    have := P0_pos (b := b) (N := NV b k) (by omega : 1 ≤ k) (by omega)
    have : 0 ≤ Etri (HV R₀ b k) := by unfold Etri; positivity
    positivity
  -- the count side
  set Cnt : ℝ := ∑ t ∈ A, PsiJ (mmV b k) (HV R₀ b k) Δ2 J I
      (fun c => (cnt b (N₁ + t) c : ℤ) - k) with hCnt
  have hCntC : ∑ t ∈ A, ((PsiJ (mmV b k) (HV R₀ b k) Δ2 J I
      (fun c => (cnt b (N₁ + t) c : ℤ) - k) : ℝ) : ℂ) = (Cnt : ℂ) := by
    rw [hCnt]; push_cast; rfl
  rw [hCntC, hModC, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at hKC
  have hpos : 0 < Cnt := by
    have h1 := (abs_le.1 hKC).1
    have h2 : (M : ℝ) / (2 * b) * L ≤ A.card * L := mul_le_mul_of_nonneg_right hcard hL0
    linarith
  have hpos' : ∑ t ∈ A, (0 : ℝ) < ∑ t ∈ A, PsiJ (mmV b k) (HV R₀ b k) Δ2 J I
      (fun c => (cnt b (N₁ + t) c : ℤ) - k) := by rw [Finset.sum_const_zero]; exact hpos
  obtain ⟨t, htA, ht⟩ := Finset.exists_lt_of_sum_lt hpos'
  rw [hA, mem_filter, mem_range] at htA
  -- `psiJ_pos_imp` at `u = N(n) − k`
  have hlen : Niceness.len b ((N₁ + t) ^ 2) + Niceness.len b ((N₁ + t) ^ 3) = k * b := by
    rw [B.l2 t htA.1, B.l3 t htA.1, B.hw]
  have hsc := sum_cnt (b := b) (n := N₁ + t) (by omega)
  rw [hlen] at hsc
  have hcle : ∀ c : Fin b, cnt b (N₁ + t) c ≤ k * b := fun c =>
    calc cnt b (N₁ + t) c ≤ ∑ c : Fin b, cnt b (N₁ + t) c :=
          Finset.single_le_sum (f := fun c : Fin b => cnt b (N₁ + t) c) (fun c _ => Nat.zero_le _)
            (mem_univ c)
      _ = k * b := hsc
  have hkk : (k : ℤ) ≤ k * b := by exact_mod_cast (Nat.le_mul_of_pos_right k (by omega))
  have hbox : ∀ c : Fin b, |((cnt b (N₁ + t) c : ℤ) - k)| ≤ k * b := by
    intro c
    have h1 : ((cnt b (N₁ + t) c : ℕ) : ℤ) ≤ k * b := by exact_mod_cast hcle c
    rw [abs_le]; constructor <;> linarith [Int.natCast_nonneg (cnt b (N₁ + t) c)]
  have hsum : ∑ c : Fin b, (((cnt b (N₁ + t) c : ℤ) - k)) = 0 := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
    have : ∑ c : Fin b, ((cnt b (N₁ + t) c : ℕ) : ℤ) = ((k * b : ℕ) : ℤ) := by exact_mod_cast hsc
    rw [this]; push_cast; ring
  obtain ⟨hJ0, hdef⟩ := psiJ_pos_imp hR hG hk hc₀ hbox hsum ht
  refine ⟨t, htA.1, htA.2, fun c hc => ?_, ?_⟩
  · have := hJ0 c hc
    have : ((cnt b (N₁ + t) c : ℕ) : ℤ) = k := by linarith
    exact_mod_cast this
  · convert hdef using 2 with c _
    push_cast; ring

/-- **Theorem V** through his definitions -/
theorem theoremV {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b)
    (J : Finset ℕ) (hJ : J ⊆ range b) (hJc : J.card = j) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) :
    ∃ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b ∧
      n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1] ∧
      (∀ c ∈ J, (Niceness.word b 2 3 n).count c = k) ∧
      ∑ c ∈ range b \ J, (((Niceness.word b 2 3 n).count c : ℝ) - k) ^ 2
        < (46 * ((b : ℝ) - 1) / R₀) ^ 2 := by
  obtain ⟨hb, hb2, hkb, -⟩ := parV hR hG hk
  have hbk : b ≤ k := (Nat.le_self_pow (by norm_num) b).trans hb2
  have hfe := (feasible_iff (b := b) (k := k) (by omega)).1 hF
  have h15 : 15 ≤ k * b := by
    have : b ≤ k * b := Nat.le_mul_of_pos_left b (by omega)
    omega
  obtain ⟨N₁, M, w₂, w₃, B⟩ := class_big (b := b) (w := k * b) (by omega) hfe.1 h15
  set r := k * (b * (b - 1) / 2) with hr
  obtain ⟨n₀, hn₀l, hn₀r⟩ := hF
  have hmem := (B.mem n₀).1 hn₀l
  have hrt : ∃ t < M, CongR b N₁ r t := by
    refine ⟨n₀ - N₁, by omega, ?_⟩
    unfold CongR
    rw [show N₁ + (n₀ - N₁) = n₀ by omega]
    exact (Nat.modEq_iff_dvd.1 hn₀r.symm)
  have hJb : ∀ m ∈ J, m < b := fun m hm => mem_range.1 (hJ hm)
  set J' := J.attachFin hJb with hJ'
  have hJ'c : J'.card = j := by rw [hJ', card_attachFin, hJc]
  obtain ⟨t, htM, htC, hJex, hdef⟩ := theoremV_class hR hG hk B hrt hJ'c
  refine ⟨N₁ + t, ?_, ?_, ?_, ?_⟩
  · exact (B.mem (N₁ + t)).2 ⟨by omega, by omega⟩
  · unfold CongR at htC
    exact (Nat.modEq_iff_dvd.2 htC).symm
  · intro c hc
    have := hJex ⟨c, hJb c hc⟩ (by rw [hJ', mem_attachFin]; exact hc)
    exact this
  · have e : ∑ c ∈ range b \ J, (((Niceness.word b 2 3 (N₁ + t)).count c : ℝ) - k) ^ 2
        = ∑ c ∈ univ \ J', ((cnt b (N₁ + t) c : ℝ) - k) ^ 2 := by
      rw [Finset.sum_sdiff_eq_sub (subset_univ J'), Finset.sum_sdiff_eq_sub hJ]
      congr 1
      · rw [← Fin.sum_univ_eq_sum_range (fun c => (((Niceness.word b 2 3 (N₁ + t)).count c : ℝ)
          - k) ^ 2) b]; rfl
      · rw [hJ']
        refine (Finset.sum_bij (fun (c : ℕ) hc => (⟨c, hJb c hc⟩ : Fin b)) ?_ ?_ ?_ ?_)
        · intro c hc; rw [mem_attachFin]; exact hc
        · intro c _ c' _ h; exact congrArg Fin.val h
        · intro c hc; exact ⟨c, (mem_attachFin _).1 hc, rfl⟩
        · intro c _; rfl
    rw [e]
    exact hdef

/-- the case `J` = every digit would be `KNice` (vacuous: `G ^ 447 ≤ b` forces `j < b`) -/
theorem theoremV_all {b R₀ k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ b ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) : ∃ n, Niceness.KNice b k n := by
  obtain ⟨n, -, -, hJ, -⟩ := theoremV hR hG (range b) subset_rfl (card_range b) hk hF
  exact ⟨n, fun d hd => hJ d (mem_range.2 hd)⟩

end KNice5
