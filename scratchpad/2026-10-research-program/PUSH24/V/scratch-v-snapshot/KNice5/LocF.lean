import Ladder.Loc
import DigitSumCore.Envelope

/-!
# KNice5.LocF: `Loc` for a digit function close to `1` in ℓ² (BLUEPRINT-V §5.4, V-D4)

Replaces PROOF Lemma 3.1 (b) (an integral over [0,1] of `ε` and `ε′`) by a finite Taylor
expansion of `ε` around the centre of each cell and Parseval over the `b` centres.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- `S(f)² = Σ_{c<b} |f(c) − 1|²` -/
noncomputable def Sq (b : ℕ) (f : ℕ → ℂ) : ℝ := ∑ c ∈ range b, ‖f c - 1‖ ^ 2

/-- the centred moments `E_j(x) = (1/b) Σ_c (f(c) − 1)(c − c₀)^j e(−(c − c₀)x)`, `c₀ = (b−1)/2` -/
noncomputable def Emom (b : ℕ) (f : ℕ → ℂ) (j : ℕ) (x : ℝ) : ℂ :=
  (b : ℂ)⁻¹ * ∑ c ∈ range b, (f c - 1) * ((((c : ℝ) - ((b : ℝ) - 1) / 2) ^ j : ℝ) : ℂ)
    * ee (-((c : ℝ) - ((b : ℝ) - 1) / 2) * x)

/-- the bound of `|lf − phi|` on the cell `a`: Taylor at the centre `(a + 1/2)/b` to order `b` -/
noncomputable def Bcell (b : ℕ) (f : ℕ → ℂ) (a : ℕ) : ℝ :=
  ∑ j ∈ range b, (Real.pi / b) ^ j / (j.factorial : ℝ) * ‖Emom b f j (((a : ℝ) + 1 / 2) / b)‖
    + 4 * (Real.pi / 2) ^ b / (b.factorial : ℝ)

/-- the envelope of `f` -/
noncomputable def gF (b : ℕ) (f : ℕ → ℂ) (a : ℕ) : ℝ := min 1 (env b 0 a + Bcell b f a)

theorem lf_sub_phi (b : ℕ) (f : ℕ → ℂ) (t : ℝ) :
    lf b f t - phi b t = (b : ℂ)⁻¹ * ∑ c ∈ range b, (f c - 1) * ee (-(c : ℝ) * t) := by
  unfold lf phi
  rw [← mul_sub, ← Finset.sum_sub_distrib]
  congr 1
  refine Finset.sum_congr rfl fun c _ => ?_
  ring

/-- V-D4 (i): `|lf − phi| ≤ S/√b` everywhere (PROOF Lemma 3.1 (a)) -/
theorem norm_eps_le {b : ℕ} (hb : 0 < b) (f : ℕ → ℂ) (t : ℝ) :
    ‖lf b f t - phi b t‖ ≤ Real.sqrt (Sq b f) / Real.sqrt b := by
  sorry

/-- V-D4 (ii): Taylor to order `b` around the centre of the cell (★★★) -/
theorem norm_eps_le_cell {b a : ℕ} {t : ℝ} {z : ℤ} (hb : 2 ≤ b) {f : ℕ → ℂ}
    (hf : ∀ c, ‖f c‖ ≤ 1) (ha : a < b) (h1 : (a : ℝ) / b ≤ t - z)
    (h2 : t - z < ((a : ℝ) + 1) / b) :
    ‖lf b f t - phi b t‖ ≤ Bcell b f a := by
  sorry

/-- V-D4 (iii): Parseval over the `b` cell centres -/
theorem parseval_centres {b : ℕ} (hb : 0 < b) (v : ℕ → ℂ) :
    ∑ a ∈ range b, ‖(b : ℂ)⁻¹ * ∑ c ∈ range b, v c * ee (-(c : ℝ) * (((a : ℝ) + 1 / 2) / b))‖ ^ 2
      = (b : ℝ)⁻¹ * ∑ c ∈ range b, ‖v c‖ ^ 2 := by
  sorry

/-- V-D4 (iv): `Σ_a |E_j(centre a)| ≤ (b/2)^j·S` -/
theorem sum_norm_Emom_le {b : ℕ} (hb : 0 < b) (f : ℕ → ℂ) (j : ℕ) :
    ∑ a ∈ range b, ‖Emom b f j (((a : ℝ) + 1 / 2) / b)‖ ≤ ((b : ℝ) / 2) ^ j * Real.sqrt (Sq b f) := by
  sorry

/-- `e^{π/2} < 5` -/
theorem exp_pi_half_lt : Real.exp (Real.pi / 2) < 5 := by
  sorry

/-- V-D4 (v): `Σ_a B(a) ≤ 5 S + 1` -/
theorem sum_Bcell_le {b : ℕ} (hb : 8 ≤ b) (f : ℕ → ℂ) :
    ∑ a ∈ range b, Bcell b f a ≤ 5 * Real.sqrt (Sq b f) + 1 := by
  sorry

/-- PROOF Lemma 3.2: `|φ| ≤ 6/7` away from the integers -/
theorem norm_phi_le_67 {b : ℕ} {t : ℝ} (hb : 8 ≤ b)
    (ht : 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t) : ‖phi b t‖ ≤ 6 / 7 := by
  sorry

/-- **PROOF Lemma 3.3 in the form used** (V-D4): `Loc` with `g = gF`, `ρ = 9/10` -/
theorem loc_F {b : ℕ} (hb : 8 ≤ b) {f : ℕ → ℂ} (hf : ∀ c, ‖f c‖ ≤ 1) {G : ℝ}
    (hG : Real.log b + 5 + 5 * Real.sqrt (Sq b f) ≤ G)
    (hS : Real.sqrt (Sq b f) ≤ 3 / 70 * Real.sqrt b) :
    Loc b f (gF b f) G (9 / 10) := by
  sorry

end KNice5
