import DigitSumCore.Compare

/-!
# Dyadic arcs: transfer and the mass of a level (BLUEPRINT-T §1.6; stage S3, milestone D1)

`transfer_dy` is Lemma 5.1′ (keeps the `Q` of Theorem A: class `i = ⌊log₂ Q⌋`); `level_mass_dy`
bounds the envelope mass of `{h : |Z(h)| ≥ 1/T}` by `massD` (one `arc_mass_full` per class);
`massD_le` is the exponent count of §1.6 for `T = X^k`.

`range_split`, `disj_split`, `gJ`, `prod_gJ` are private in `DigitSumCore/Compare` and copied here
verbatim (statements and proofs) for the proof of `level_mass_dy`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- the denominators of the dyadic class `i` -/
def QD (b a' i : ℕ) : ℕ := 2 ^ (i + 1) * b ^ a'
/-- the radius of the dyadic class `i` at level `T` -/
def VD (b c f κ₀ T i : ℕ) : ℕ := VT b c f κ₀ T / 2 ^ i + 1
/-- the envelope mass of all classes at level `T` -/
noncomputable def massD (b a e c f a' κ₀ T : ℕ) : ℝ :=
  ∑ i ∈ range (Nat.log 2 (2 ^ a * T ^ e) + 1),
    2 * (b : ℝ) * (Real.log b + 4) ^
      (Nat.clog b (2 * QD b a' i ^ 2) + Nat.clog b (2 * VD b c f κ₀ T i + 1))

/-! ## Copies of private helpers of `DigitSumCore/Compare` -/

private theorem range_split {w D : ℕ} (hw : 2 * D ≤ w) :
    range w = (range D ∪ Ico (w - D) w) ∪ Ico D (w - D) := by
  ext i; simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico]; omega

private theorem disj_split {w D : ℕ} : Disjoint (range D ∪ Ico (w - D) w) (Ico D (w - D)) := by
  rw [Finset.disjoint_left]; intro i hi hi'
  simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi hi'; omega

/-- the envelope weights of `F̂_{θ,J}`, indexed by the digit index of `h` -/
private noncomputable def gJ (b w D : ℕ) (θ : ℝ) (J : ℕ) (j a : ℕ) : ℝ :=
  if w - 1 - j ∈ Ico D (w - D) then env b (xJ b J : ℝ) a else env b θ a

private theorem prod_gJ {b w D : ℕ} (hw : 2 * D ≤ w) (θ : ℝ) (J h : ℕ) :
    (∏ i ∈ range D ∪ Ico (w - D) w, env b θ (digit b (w - 1 - i) h)) *
          ∏ i ∈ Ico D (w - D), env b (xJ b J : ℝ) (digit b (w - 1 - i) h)
      = ∏ j ∈ range w, gJ b w D θ J j (digit b j h) := by
  rw [← Finset.prod_range_reflect (fun j => gJ b w D θ J j (digit b j h)) w,
    range_split hw, Finset.prod_union disj_split]
  congr 1
  · refine Finset.prod_congr rfl fun i hi => ?_
    have hi' : w - 1 - (w - 1 - i) = i ∧ i ∉ Ico D (w - D) := by
      simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi ⊢; omega
    simp only [gJ, hi'.1, hi'.2, ↓reduceIte]
  · refine Finset.prod_congr rfl fun i hi => ?_
    have hi' : w - 1 - (w - 1 - i) = i := by simp only [Finset.mem_Ico] at hi; omega
    simp only [gJ, hi', hi, ↓reduceIte]

/-! ## Lemma 5.1′ and the mass of a level -/

/-- Lemma 5.1′ (BLUEPRINT-T §1.6). -/
theorem transfer_dy {b w d a e c f a' κ₀ M T h : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (hA : InvTop d a e c f) (hd : 1 ≤ d) (hb : 2 ≤ b) (PD : PolyData b w d a' κ₀ P m₁ M)
    (hT : 1 ≤ T) (hh : h < b ^ w) (hZ : 1 / (T : ℝ) ≤ ‖Zc b w P m₁ M h‖) :
    ∃ i, i ≤ Nat.log 2 (2 ^ a * T ^ e) ∧ InArc b w (QD b a' i) (VD b c f κ₀ T i) h := sorry

/-- The mass of a level (BLUEPRINT-T §1.6). -/
theorem level_mass_dy {b w D d a e c f a' κ₀ M : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (hA : InvTop d a e c f) (hd : 1 ≤ d) (hb : 10 ≤ b) (hw : 2 * D ≤ w)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) (T' : ℕ) (hT' : 1 ≤ T') :
    ∑ h ∈ (range (b ^ w)).filter (fun h => 1 / (T' : ℝ) ≤ ‖Zc b w P m₁ M h‖),
        ‖Delta b w D θ h‖ ≤ massD b a e c f a' κ₀ T' := sorry

/-- The exponent of a class (BLUEPRINT-T §1.6 "The exponent", §3.3 `massD_le`): for `T = X^k`,
each class contributes at most `2b·G^c₀·X^(k−1)`. -/
theorem massD_le {b a e c f a' κ₀ k X : ℕ} (hb : 2 ≤ b) (hk : 2 ≤ k) (hX : 1 ≤ X)
    (hK : (Real.log b + 4) ^ (k * (e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hac : a ≤ c + 1) (hef : e ≤ f) (hb5 : 5 * 2 ^ (a + c + 4) ≤ b) :
    massD b a e c f a' κ₀ (X ^ k)
      ≤ ((Nat.log 2 (2 ^ a * (X ^ k) ^ e) + 1 : ℕ) : ℝ)
        * (2 * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3) * (X : ℝ) ^ (k - 1)) := sorry

end DigitSum
