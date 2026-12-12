import Conj5.Arith

/-!
# Cosets, the lift average, the orbit identity, the averaged law (BLUEPRINT-F5 §4.3, module `Cosets`;
PROOF Definition 2.3, Lemmas 2.4, 2.5, Definition 2.6)
-/

namespace Conj5

open Finset

/-- `𝔤 = gcd(3k′, d²/p)` -/
def gg (b k' : ℕ) : ℕ := Nat.gcd (3 * k') (dd b ^ 2 / (b - 1))

/-- the coset `𝒦_{k′}(δ) ⊆ ℤ/d²` (as representatives in `[0, d²)`) -/
def Kset (b k' δ : ℕ) : Finset ℕ :=
  (range (dd b ^ 2)).filter (fun ξ => ξ % (gg b k' * (b - 1)) = 3 * k' * δ % (gg b k' * (b - 1)))

/-- `ω_{k′}(δ)`: the law of the first digit `⌊bξ/d²⌋` on the coset -/
noncomputable def omg (b k' δ c : ℕ) : ℚ :=
  (((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card : ℚ) / (Kset b k' δ).card

/-- `u^{(k′)} = (p − 1)⁻¹ Σ_{δ=1}^{p−1} ω_{k′}(δ)` -/
noncomputable def uk (b k' c : ℕ) : ℚ := (∑ δ ∈ Icc 1 (b - 2), omg b k' δ c) / ((b : ℚ) - 2)

/-- Definition 2.6: the cube's ideal digit law `u = (2u⁽¹⁾ + u⁽²⁾)/3` -/
noncomputable def uu (b c : ℕ) : ℚ := (2 * uk b 1 c + uk b 2 c) / 3

/-- Lemma 2.4 (a), (b) -/
theorem Kset_card {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    (Kset b k' δ).card * (gg b k' * (b - 1)) = dd b ^ 2 := by
  sorry

theorem zero_mem_Kset {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    0 ∈ Kset b k' δ ↔ (b - 1) ∣ δ := by
  sorry

theorem Kset_disjoint {b k' δ δ' : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (h : δ % (b - 1) ≠ δ' % (b - 1)) :
    Disjoint (Kset b k' δ) (Kset b k' δ') := by
  sorry

/-- Lemma 2.4 (c): multiplication by `b` permutes the coset -/
theorem mul_b_mem_Kset {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hξ : ξ ∈ Kset b k' δ) :
    b * ξ % dd b ^ 2 ∈ Kset b k' δ := by
  sorry

/-- Lemma 2.4 (d), (e) (the lift average, F5-D5): averaging over the lift difference `Δ ∈ [0, 4p)` gives the
coset law, for every starting point `ξ` of the coset -/
theorem lift_average {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hδ : ¬ (b - 1) ∣ δ)
    (hξ : ξ ∈ Kset b k' δ) (neg : Bool) (c : ℕ) :
    (∑ Δ ∈ range (4 * (b - 1)),
        (perVec b (dd b ^ 2) (PP b) ((ξ + 3 * k' * (b - 1) * Δ) % dd b ^ 2) neg c : ℚ))
      = 4 * ((b : ℚ) - 1) * PP b * omg b k' δ c := by
  sorry

/-- Lemma 2.4 (f) (orbit identity), `p ≥ 5` prime -/
theorem orbit_identity {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hp : (b - 1).Prime) (hk : k' = 1 ∨ k' = 2)
    (hδ : ¬ (b - 1) ∣ δ) (hξ : ξ ∈ Kset b k' δ) (neg : Bool) (c : ℕ) :
    (perVec b (dd b ^ 2) (PP b) ξ neg c : ℚ) = PP b * omg b k' δ c := by
  sorry

theorem omg_nonneg (b k' δ c : ℕ) : 0 ≤ omg b k' δ c := by
  unfold omg; positivity

theorem sum_omg {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    ∑ c ∈ range b, omg b k' δ c = 1 := by
  sorry

/-- Lemma 2.5: `|u⁽ᵏ′⁾_c − 1/b| ≤ 6/(p(p−1))` -/
theorem uk_close {b k' c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hc : c < b) :
    |uk b k' c - 1 / b| ≤ 6 / (((b : ℚ) - 1) * ((b : ℚ) - 2)) := by
  sorry

/-- Lemma 2.5: symmetry `u_c = u_{p−c}` -/
theorem uk_symm {b k' c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hc : c < b) :
    uk b k' c = uk b k' (b - 1 - c) := by
  sorry

theorem uu_close {b c : ℕ} (hb : 7 ≤ b) (hc : c < b) :
    |uu b c - 1 / b| ≤ 6 / (((b : ℚ) - 1) * ((b : ℚ) - 2)) := by
  sorry

theorem uu_symm {b : ℕ} (hb : 7 ≤ b) : uu b 0 = uu b (b - 1) := by
  sorry

theorem sum_uu {b : ℕ} (hb : 7 ≤ b) : ∑ c ∈ range b, uu b c = 1 := by
  sorry

end Conj5
