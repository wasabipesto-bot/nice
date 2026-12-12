import KNice5.Kernel

/-!
# KNice5.Jackson: the finite kernel of Theorem V (BLUEPRINT-V §5.9, departure V-D8)

Replaces PROOF §6 (a kernel with Fourier support in a cube, integrals over ℝ^I, Parseval on the
circle) by a trigonometric polynomial on `(ℤ/m)^I`: the square of a triangle-coefficient sum
(a Jackson-type kernel), with `x²` replaced by `τ(x)² = (m/π)² sin²(πx/m)`.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- the triangle `p_h = min(h + 1, 2H − 1 − h)` (zero from `h = 2H − 1` on) -/
def tri (H h : ℕ) : ℕ := min (h + 1) (2 * H - 1 - h)

/-- `P(x) = Σ_{h<2H} p_h e(hx/m)` -/
noncomputable def Ptri (m H : ℕ) (x : ℤ) : ℂ :=
  ∑ h ∈ range (2 * H), (tri H h : ℂ) * ee ((h : ℝ) * (x : ℝ) / m)

/-- `κ₁(x) = |P(x)|²` -/
noncomputable def kap1 (m H : ℕ) (x : ℤ) : ℝ := ‖Ptri m H x‖ ^ 2

/-- `τ(x)² = (m²/2π²)(1 − cos(2πx/m))` -/
noncomputable def tau2 (m : ℕ) (x : ℤ) : ℝ :=
  (m : ℝ) ^ 2 / (2 * Real.pi ^ 2) * (1 - Real.cos (2 * Real.pi * (x : ℝ) / m))

/-- `E = Σ p_h²` and `E₁ = Σ p_h p_{h+1}` -/
noncomputable def Etri (H : ℕ) : ℝ := ∑ h ∈ range (2 * H), ((tri H h : ℕ) : ℝ) ^ 2
noncomputable def E1tri (H : ℕ) : ℝ := ∑ h ∈ range (2 * H), ((tri H h : ℕ) : ℝ) * (tri H (h + 1) : ℕ)

/-- the `m`-divisibility indicator -/
noncomputable def dm (m : ℕ) (x : ℤ) : ℝ := if (m : ℤ) ∣ x then 1 else 0

section
variable {b : ℕ}

noncomputable def kapI (m H : ℕ) (I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ := ∏ c ∈ I, kap1 m H (u c)

noncomputable def QI (m : ℕ) (I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ :=
  ∑ c ∈ I, tau2 m (u c) + tau2 m (∑ c ∈ I, u c)

/-- `Ψ = (Δ² − Q)·κ` on the coordinates `I` -/
noncomputable def PsiI (m H : ℕ) (Δ2 : ℝ) (I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ :=
  (Δ2 - QI m I u) * kapI m H I u

/-- `Ψ_J = Π_{c∈J} 1[m | u_c] · Ψ` -/
noncomputable def PsiJ (m H : ℕ) (Δ2 : ℝ) (J I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ :=
  (∏ c ∈ J, dm m (u c)) * PsiI m H Δ2 I u

/-- one period of `(ℤ/m)^I`, the other coordinates `0` -/
def gridI (m : ℕ) (I : Finset (Fin b)) : Finset (Fin b → ℕ) :=
  Fintype.piFinset (fun c => if c ∈ I then range m else {0})

/-- a box of frequencies -/
def Box (ρ : Fin b → ℝ) (θ : Fin b → ℝ) : Prop := ∀ c, |θ c| ≤ ρ c

/-- the radii of Theorem V: `2H/m` on `I`, `1` on `J`, `0` elsewhere -/
noncomputable def rhoV (m H : ℕ) (J I : Finset (Fin b)) (c : Fin b) : ℝ :=
  if c ∈ I then 2 * (H : ℝ) / m else if c ∈ J then 1 else 0

end

theorem tri_le (H h : ℕ) : tri H h ≤ H := by unfold tri; omega

/-- `E − E₁ = H` (the differences of the triangle are `±1`, `2H − 1` of them) -/
theorem Etri_sub_E1 (H : ℕ) (hH : 1 ≤ H) : Etri H - E1tri H = H := by
  sorry

theorem Etri_ge {H : ℕ} (hH : 1 ≤ H) : (H : ℝ) ^ 3 / 3 ≤ Etri H := by
  sorry

theorem E1tri_nonneg (H : ℕ) : 0 ≤ E1tri H := by
  unfold E1tri; positivity

/-- finite Parseval for `P` -/
theorem sum_kap1 {m H : ℕ} (hm : 2 * H ≤ m) :
    ∑ x ∈ range m, kap1 m H x = m * Etri H := by
  sorry

/-- the shifted Parseval -/
theorem sum_ee_kap1 {m H : ℕ} (hm : 2 * H < m) :
    ∑ x ∈ range m, ee ((x : ℝ) / m) * (kap1 m H x : ℂ) = (m : ℂ) * (E1tri H : ℂ) := by
  sorry

theorem sum_tau2_kap1 {m H : ℕ} (hH : 1 ≤ H) (hm : 2 * H < m) :
    ∑ x ∈ range m, tau2 m x * kap1 m H x = (m : ℝ) ^ 3 * H / (2 * Real.pi ^ 2) := by
  sorry

theorem kap1_nonneg (m H : ℕ) (x : ℤ) : 0 ≤ kap1 m H x := by unfold kap1; positivity

theorem kap1_periodic (m H : ℕ) (x z : ℤ) : kap1 m H (x + m * z) = kap1 m H x := by
  sorry

theorem tau2_periodic (m : ℕ) (x z : ℤ) : tau2 m (x + m * z) = tau2 m x := by
  sorry

theorem tau2_nonneg (m : ℕ) (x : ℤ) : 0 ≤ tau2 m x := by
  sorry

/-- Jordan: `τ(x)² ≥ 4x²/π²` on a period -/
theorem tau2_ge_jordan {m : ℕ} {x : ℤ} (hm : 0 < m) (hx : 2 * |x| ≤ m) :
    4 * (x : ℝ) ^ 2 / Real.pi ^ 2 ≤ tau2 m x := by
  sorry

/-- near `0`: `τ(x)² ≥ x²(1 − π²x²/(3m²))` -/
theorem tau2_ge_fine {m : ℕ} {x : ℤ} (hm : 0 < m) (hx : Real.pi * |(x : ℝ)| ≤ m) :
    (x : ℝ) ^ 2 * (1 - Real.pi ^ 2 * (x : ℝ) ^ 2 / (3 * (m : ℝ) ^ 2)) ≤ tau2 m x := by
  sorry

theorem sum_kapI {b m H : ℕ} (hm : 2 * H ≤ m) (I : Finset (Fin b)) :
    ∑ v ∈ gridI m I, kapI m H I (fun c => (v c : ℤ)) = ((m : ℝ) * Etri H) ^ I.card := by
  sorry

/-- the second moment (PROOF Lemma 6.2 (c), as an inequality) -/
theorem sum_QI_kapI_le {b m H : ℕ} (hH : 1 ≤ H) (hm : 2 * H < m) (I : Finset (Fin b)) :
    ∑ v ∈ gridI m I, QI m I (fun c => (v c : ℤ)) * kapI m H I (fun c => (v c : ℤ))
      ≤ 3 * I.card * (m : ℝ) ^ 2 / (Real.pi ^ 2 * (H : ℝ) ^ 2) * ((m : ℝ) * Etri H) ^ I.card := by
  sorry

theorem Box.add {b : ℕ} {ρ ρ' θ θ' : Fin b → ℝ} (h : Box ρ θ) (h' : Box ρ' θ') :
    Box (ρ + ρ') (θ + θ') := fun c => by
  simp only [Pi.add_apply]
  exact (abs_add_le _ _).trans (add_le_add (h c) (h' c))

/-- the Fourier side of `Ψ_J` (PROOF Lemma 6.2 (b)) -/
theorem trig_PsiJ {b m H : ℕ} {Δ2 : ℝ} {J I : Finset (Fin b)} (hH : 1 ≤ H) (hm : 0 < m)
    (hΔ : 0 ≤ Δ2) (hJI : Disjoint J I) :
    TrigRep b (Box (rhoV m H J I))
      ((Δ2 + ((I.card : ℝ) + 1) * (m : ℝ) ^ 2 / Real.pi ^ 2) * (4 * (H : ℝ) ^ 4) ^ I.card)
      (fun u => (PsiJ m H Δ2 J I u : ℂ)) := by
  sorry

/-- `S(f)²` on the box (PROOF Lemma 3.4) -/
theorem Sq_box {b m H : ℕ} {J I : Finset (Fin b)} {θ : Fin b → ℝ} (hθ : Box (rhoV m H J I) θ) :
    Sq b (fth θ) ≤ 4 * J.card + 4 * Real.pi ^ 2 * I.card * (2 * (H : ℝ) / m) ^ 2 := by
  sorry

end KNice5
