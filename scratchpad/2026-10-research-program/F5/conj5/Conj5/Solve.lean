import Conj5.Design

/-!
# Solving the count equations inside the chamber, and rounding
(BLUEPRINT-F5 §4.14, module `Solve`; PROOF Lemmas 7.5, 7.6, via F5-D6)

Abstract: `F` is any affine map `t ↦ α + Σ_j t_j β_j` that is `c₂`-close to the ideal map on the box.  The `p × p`
system is solved by a lower bound `‖𝔅τ‖₁ ≥ (3m/(2ι))|τ|_∞` and `LinearMap.injective_iff_surjective` (no Neumann
series); everything over `ℚ`.
-/

namespace Conj5

open Finset

/-- `B_*` (F5-D9: a sum over digits instead of a maximum, `j < p`) -/
noncomputable def Bstar (b P : ℕ) (β : ℕ → ℕ → ℚ) : ℚ :=
  (P / 2 : ℚ) * ∑ c ∈ range b, ∑ j ∈ range (b - 1), |β j c|

/-- an affine map `ℚ^ℕ → ℚ^ℕ` with linear part `β` -/
def IsAffine (b : ℕ) (F : (ℕ → ℚ) → ℕ → ℚ) (α : ℕ → ℚ) (β : ℕ → ℕ → ℚ) : Prop :=
  ∀ t c, F t c = α c + ∑ j ∈ range b, t j * β j c

/-- the slope of an affine map that is bounded on a box is bounded (PROOF Lemma 7.5, first lines) -/
theorem slope_of_box {b : ℕ} {F G : (ℕ → ℚ) → ℕ → ℚ} {α β α' β'} (hb : 20 ≤ b) (hF : IsAffine b F α β)
    (hG : IsAffine b G α' β') {c₂ : ℚ}
    (hclose : ∀ t, InBox b (rho b) (fun j => t j) → ∑ c ∈ range b, |F t c - G t c| ≤ c₂)
    (τ : ℕ → ℚ) (r : ℚ) (hτ : ∀ j < b, |τ j| ≤ r) :
    ∑ c ∈ range b, |∑ j ∈ range b, τ j * (β j c - β' j c)| ≤ (2 * c₂ / rho b) * r := by
  sorry

/-- **Lemma 7.5 (a)** (F5-D6): the lower bound for the `p × p` system (digits and offsets `< p`) -/
theorem sys_lower {b m : ℕ} (hb : 20 ≤ b) (hic : IC b) {F : (ℕ → ℚ) → ℕ → ℚ} {α : ℕ → ℚ} {β : ℕ → ℕ → ℚ}
    (hF : IsAffine b F α β) {c₂ : ℚ}
    (hclose : ∀ t, InBox b (rho b) (fun j => t j) → ∑ c ∈ range b, |F t c - Fid b m t c| ≤ c₂)
    (hc₂ : 4 * iota b * c₂ ≤ m * rho b) (τ : ℕ → ℚ) (j : ℕ) (hj : j < b - 1) :
    |τ j| * (3 * m) ≤ 2 * iota b * ∑ c ∈ range (b - 1), |∑ i ∈ range (b - 1), τ i * β i c| := by
  sorry

/-- **Lemmas 7.5 (b) and 7.6**: a point of the chamber with every count within `B_*` of `k` -/
theorem solve_round {b m P Θ : ℕ} (hb : 20 ≤ b) (hic : IC b) {F : (ℕ → ℚ) → ℕ → ℚ} {α : ℕ → ℚ}
    {β : ℕ → ℕ → ℚ} (hF : IsAffine b F α β) {c₂ : ℚ}
    (hclose : ∀ t, InBox b (rho b) (fun j => t j) → ∑ c ∈ range b, |F t c - Fid b m t c| ≤ c₂)
    (hc₂ : 4 * iota b * c₂ ≤ m * rho b) (hm5 : 40 * iota b ≤ m * rho b) (hsum : ∀ t, ∑ c ∈ range b, F t c = 5 * (m + 1))
    (hP : 1 ≤ P) (E : ℕ → ℚ) {V : ℕ} (hPV : P ∣ V)
    (hV1 : 8 * iota b * (2 * ∑ c ∈ range b, |E c| + P * ∑ c ∈ range b, |β (b - 1) c|) ≤ m * rho b * V)
    (hV2 : 4 * (P : ℚ) ≤ rho b * V) (hV3 : 2 * (Θ : ℚ) ≤ eps0 b * V)
    {k : ℕ} (hk : (k : ℚ) * b = 5 * (m + 1) * V + ∑ c ∈ range b, E c) :
    ∃ x : ℕ → ℕ, Chamber b P Θ V x ∧ (∀ j < b, 0 < x j) ∧
      ∀ c < b, |(V : ℚ) * F (fun j => (x j : ℚ) / V) c + E c - k| ≤ Bstar b P β := by
  sorry

end Conj5
