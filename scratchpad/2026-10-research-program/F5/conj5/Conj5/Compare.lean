import Conj5.Expansion

/-!
# The count map against the ideal map (BLUEPRINT-F5 §4.12, module `Compare`; PROOF §7 "Columns" (i), (ii),
Lemma 7.3)
-/

namespace Conj5

open Finset

variable {b m : ℕ}

/-- the cube's residue `δ_i` in state `l` -/
noncomputable def delta (M : Macro b) (i l : ℕ) : ℕ := (((cst M (i - 1) l - cst M i l) % ((b : ℤ) - 1))).toNat

/-- the column `a` part of `F^{(j)}` (formula (7.1) restricted to one column) -/
noncomputable def Gam (ns : ℕ) (M : Macro b) (j a : ℕ) (t : ℕ → ℚ) (c : ℕ) : ℚ :=
  ∑ μ ∈ ((macroSet b ns m j).erase (topM b m j)).filter (fun μ => μ .Y = a),
    gapQ b m j t μ * (piSl b m M j μ c : ℚ) / PP b

theorem Fcnt_cols (ns : ℕ) (M : Macro b) (t : ℕ → ℚ) (c : ℕ) :
    Fcnt ns b m M t c = ∑ j ∈ ({2, 3} : Finset ℕ), ∑ a ∈ range (j * (m + 1)), Gam (m := m) ns M j a t c := by
  sorry

/-- every column is a probability vector on the box -/
theorem Gam_prob {ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j))
    {j a : ℕ} (hj : j = 2 ∨ j = 3) (ha : a < j * (m + 1)) :
    (∀ c, 0 ≤ Gam (m := m) ns M j a t c) ∧ ∑ c ∈ range b, Gam (m := m) ns M j a t c = 1 := by
  sorry

/-- the square's ideal column law `ψ_l(a)` (formula (i)) -/
noncomputable def psiCol (b : ℕ) (t : ℕ → ℚ) (l r c : ℕ) : ℚ :=
  if r ≠ 0 then (if c = r then 1 else 0)
  else if l = 0 then (if c = 0 then 1 else 0)
  else if l < b then (if c = b - 1 then 1 else 0)
  else ((2 * t 0 - t (b - 1)) * (if c = b - 1 then 1 else 0) + (1 - 2 * t 0) * (if c = 0 then 1 else 0))
    / (1 - t (b - 1))

/-- **column formula (i)** (bulk square column `a`, `i = a mod m`): `Γ(t) = Σ_l (t_{l+1} − t_l) ψ_l(a^{(l)}_i)` -/
theorem Gam_sq {ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) (hM : MacroBounds b m M) (a : Strs)
    (ha : ∀ l i, a l i < b - 1) (hMa : ∀ i l, ((twoP b : ℤ) * cst M i l) % ((b : ℤ) - 1) = a l i)
    {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j)) {col : ℕ} (hbulk : BulkSq m col) (c : ℕ) :
    Gam (m := m) ns M 2 col t c
      = ∑ l ∈ range (b + 1), ((if l = b then 1 else t l) - (if l = 0 then 0 else t (l - 1)))
          * psiCol b t l (a l (col % m)) c := by
  sorry

/-- **column formula (ii)** (bulk cube column): each formal gap `μ` of the column carries
`π(ξ/d²)/P` with `ξ ∈ 𝒦_{k′_β}(δ_i^{(l)})` -/
theorem Gam_cu {ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m)
    {t : ℕ → ℚ} {col : ℕ} (hbulk : BulkCu m col) (c : ℕ) :
    Gam (m := m) ns M 3 col t c
      = ∑ μ ∈ ((macroSet b ns m 3).erase (topM b m 3)).filter (fun μ => μ .Y = col),
          gapQ b m 3 t μ * (perVec b (dd b ^ 2) (PP b) (upF b m M 3 μ / dd b) (sgnTop b m M 3 μ) c : ℚ) / PP b := by
  sorry

/-- the lift condition `(Lift_η)` of Lemma 7.3: for every band `β`, formal gap (macro monomial `μ₀` of column
`0`) and digit `c`, the bulk cube period counts are within `η m` of the coset laws -/
def LiftOk (ns : ℕ) (b m : ℕ) (M : Macro b) (η : ℚ) : Prop :=
  ∀ β ≤ 2, ∀ μ₀ ∈ macroSet b ns m 3, μ₀ .Y = 0 → ∀ c < b,
    |∑ i ∈ (Icc 3 (m - 1)).filter (fun i => ¬ (b - 1) ∣ delta M i (stateOf μ₀)),
        ((piSl b m M 3 (μ₀ + Finsupp.single .Y (β * m + i)) c : ℚ) / PP b
          - omg b (kpr β) (delta M i (stateOf μ₀)) c)| ≤ η * m

/-- **Lemma 7.3**: on the box, `‖F − F^id‖₁ ≤ 3p² + 3bηm` -/
theorem F_close {ns M₀ : ℕ} (hb : 20 ≤ b) (hic : IC b) (hM₀ : 1 ≤ M₀) (hm : m = 2 * (b - 2) * M₀) (hm8 : 8 ≤ m)
    (L : ℕ → ℕ) (hL : ∀ i, L i < 4 * (b - 1)) (Hc : ℕ) (hHc : Hc < b - 1) (η : ℚ) (hη : 0 ≤ η)
    (hlift : LiftOk ns b m (macroOf b (designStrs b M₀) L Hc) η)
    {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j)) :
    ∑ c ∈ range b, |Fcnt ns b m (macroOf b (designStrs b M₀) L Hc) t c - Fid b m t c|
      ≤ 3 * ((b : ℚ) - 1) ^ 2 + 3 * b * η * m := by
  sorry

end Conj5
