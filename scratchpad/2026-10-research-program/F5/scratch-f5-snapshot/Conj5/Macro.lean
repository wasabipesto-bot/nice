import Conj5.Design

/-!
# The macro root: coefficients, states, bulk fractions, signs, lifts, slopes
(BLUEPRINT-F5 §4.7, module `Macro`; PROOF Definitions 3.2, 3.4, 4.2, Lemmas 3.3, 3.5, 3.6, 3.8, 4.3, formula (7.1))

Offsets are 0-indexed (`j < b`, offset `j` is PROOF's `x_{j+1}`); states `l ∈ [0, b]` (`l` offsets below).
-/

namespace Conj5

open Finset MvPolynomial

/-- state strings: `a l i ∈ [0, p)` is the square residue of state `l` in column `i` -/
abbrev Strs := ℕ → ℕ → ℕ

/-- `c^{(l)}_i = [υ a^{(l)}_i]_p` -/
def cres (b : ℕ) (a : Strs) (l i : ℕ) : ℕ := ups b * a l i % (b - 1)

/-- `d_{ij} = [Σ_{r ≤ i} (c^{(j+1)}_r − c^{(j)}_r)]_p` (offset `j`, 0-indexed) -/
def dres (b : ℕ) (a : Strs) (i j : ℕ) : ℕ :=
  ((∑ r ∈ range (i + 1), ((cres b a (j + 1) r : ℤ) - cres b a j r)) % ((b : ℤ) - 1)).toNat

/-- `d_{i−1, j}` with `d_{−1, j} = 0` -/
def dresPrev (b : ℕ) (a : Strs) (i j : ℕ) : ℕ := if i = 0 then 0 else dres b a (i - 1) j

/-- Definition 4.2: `D_{ij} = −2p + d_{ij}`, `C_i = 2p + [c^{(0)}_i − Σ_j d_{i−1,j}]_p + p L_i` -/
def macroOf (b : ℕ) (a : Strs) (L : ℕ → ℕ) (Hc : ℕ) : Macro b where
  C := fun i => 2 * ((b : ℤ) - 1)
      + (((cres b a 0 i : ℤ) - ∑ j ∈ range b, (dresPrev b a i j : ℤ)) % ((b : ℤ) - 1))
      + ((b : ℤ) - 1) * L i
  Dm := fun i j => -2 * ((b : ℤ) - 1) + dres b a i j
  Hc := Hc

/-- the bounds of Lemma 3.6's hypotheses (they hold for `macroOf`, `L i < 4p`) -/
def MacroBounds (b m : ℕ) (M : Macro b) : Prop :=
  (∀ i < m, 2 * ((b : ℤ) - 1) ≤ M.C i ∧ M.C i < 3 * ((b : ℤ) - 1) + 4 * ((b : ℤ) - 1) ^ 2) ∧
    (∀ i < m, ∀ j, -2 * ((b : ℤ) - 1) ≤ M.Dm i j ∧ M.Dm i j ≤ -((b : ℤ) - 1) - 1) ∧ M.Hc < b - 1

theorem macroOf_bounds {b m : ℕ} (hb : 20 ≤ b) (a : Strs) (L : ℕ → ℕ) (hL : ∀ i, L i < 4 * (b - 1))
    (Hc : ℕ) (hHc : Hc < b - 1) : MacroBounds b m (macroOf b a L Hc) := by
  sorry

/-- Definition 3.2: the state `c_i` in state interval `l` (`D_{−1, j} = 0`) -/
def cst {b : ℕ} (M : Macro b) (i l : ℕ) : ℤ :=
  M.C i + ∑ j : Fin b, (if (j : ℕ) < l then M.Dm i j else if i = 0 then 0 else M.Dm (i - 1) j)

/-- Lemma 4.3 -/
theorem cst_macroOf {b : ℕ} (hb : 20 ≤ b) (a : Strs) (ha : ∀ l i, a l i < b - 1) (L : ℕ → ℕ) (Hc i l : ℕ)
    (hl : l ≤ b) :
    ((twoP b : ℤ) * cst (macroOf b a L Hc) i l) % ((b : ℤ) - 1) = a l i ∧
      (1 ≤ i → ((cst (macroOf b a L Hc) (i - 1) l - cst (macroOf b a L Hc) i l) % ((b : ℤ) - 1))
        = ((ups b : ℤ) * ((a l (i - 1) : ℤ) - a l i)) % ((b : ℤ) - 1)) := by
  sorry

/-! ### The formal order, upper fractions, signs, slopes (formula (7.1)) -/

/-- formal order on macro monomials: column, then nominal offset sum -/
def flt {b ns : ℕ} (s s' : Var b ns →₀ ℕ) : Prop := s .Y < s' .Y ∨ (s .Y = s' .Y ∧ tsum b s < tsum b s')

noncomputable instance {b ns : ℕ} (s s' : Var b ns →₀ ℕ) : Decidable (flt s s') := Classical.dec _

/-- the state interval of the gap above a macro monomial: the number of offsets at or below it -/
noncomputable def stateOf {b ns : ℕ} (s : Var b ns →₀ ℕ) : ℕ :=
  ((range b).filter (fun j => t0 b j ≤ tsum b s)).card

/-- the upper fraction (numerator mod `d^j`) of `n₀^j` above the macro monomial `μ` -/
noncomputable def upF {ns : ℕ} (b m : ℕ) (M : Macro b) (j : ℕ) (μ : Var b ns →₀ ℕ) : ℕ :=
  ((∑ μ' ∈ (macroSet b ns m j).filter (fun μ' => flt μ μ'),
      ⌊(dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ'⌋) % ((dd b : ℤ) ^ j)).toNat

/-- `κ^{(s)}_μ = C(j, s) · coeff_{μ − s(m+1)Y}(n₀^{j−s})` -/
noncomputable def kappa {ns : ℕ} (b m : ℕ) (M : Macro b) (j s : ℕ) (μ : Var b ns →₀ ℕ) : ℚ :=
  (j.choose s : ℚ) * (if s * (m + 1) ≤ μ .Y then
    (n0poly (ns := ns) b m M ^ (j - s)).coeff (μ - Finsupp.single .Y (s * (m + 1))) else 0)

/-- the formal sign at the top of the cluster of `μ` (F5-D1): the sign of the last non-zero `κ^{(s)}_{μ'}` in
the lexicographic order of `(μ', s)` with `μ' ≤ μ` -/
noncomputable def sgnTop {ns : ℕ} (b m : ℕ) (M : Macro b) (j : ℕ) (μ : Var b ns →₀ ℕ) : Bool :=
  decide (∃ μ' ∈ macroSet b ns m j, ∃ s ≤ j, ¬ flt μ μ' ∧ kappa b m M j s μ' < 0 ∧
    ∀ μ'' ∈ macroSet b ns m j, ∀ s'' ≤ j, ¬ flt μ μ'' →
      (flt μ' μ'' ∨ (μ'' = μ' ∧ s < s'')) → kappa b m M j s'' μ'' = 0)

/-- the slope vector of the gap above `μ` (a period count, mass `P`) -/
noncomputable def piSl {ns : ℕ} (b m : ℕ) (M : Macro b) (j : ℕ) (μ : Var b ns →₀ ℕ) (c : ℕ) : ℕ :=
  perVec b (dd b ^ j) (PP b) (upF b m M j μ) (sgnTop b m M j μ) c

/-- the formal successor of `μ` among the macro monomials of `n^j` -/
noncomputable def succM {ns : ℕ} (b m j : ℕ) (μ : Var b ns →₀ ℕ) : Var b ns →₀ ℕ :=
  if h : ((macroSet b ns m j).filter (fun μ' => flt μ μ')).Nonempty then
    Classical.choose (((macroSet b ns m j).filter (fun μ' => flt μ μ')).exists_min_image
      (fun μ' => (toLex (μ' .Y, tsum b μ'))) h)
  else μ

/-- the top macro monomial `Y^{j(m+1)}` -/
noncomputable def topM {ns : ℕ} (b m j : ℕ) : Var b ns →₀ ℕ := Finsupp.single .Y (j * (m + 1))

/-- the offset sum at a real point `t` -/
noncomputable def tsumAt {ns : ℕ} (b : ℕ) (t : ℕ → ℚ) (s : Var b ns →₀ ℕ) : ℚ :=
  ∑ j : Fin b, (s (.Z j) : ℚ) * t j

/-- the length (in units of `V`) of the gap above `μ` at the normalised offsets `t` -/
noncomputable def gapQ {ns : ℕ} (b m j : ℕ) (t : ℕ → ℚ) (μ : Var b ns →₀ ℕ) : ℚ :=
  ((succM b m j μ) .Y : ℚ) - μ .Y + tsumAt b t (succM b m j μ) - tsumAt b t μ

/-- **the limiting count map** `F(t)` of formula (7.1): both powers, all gaps between macro sites -/
noncomputable def Fcnt (ns b m : ℕ) (M : Macro b) (t : ℕ → ℚ) (c : ℕ) : ℚ :=
  ∑ j ∈ ({2, 3} : Finset ℕ), ∑ μ ∈ (macroSet b ns m j).erase (topM b m j),
    gapQ b m j t μ * (piSl b m M j μ c : ℚ) / PP b

/-! ### Bulk columns -/

/-- Definition 3.4: bulk square columns `βm + i` -/
def BulkSq (m a : ℕ) : Prop := (2 ≤ a ∧ a ≤ m - 1) ∨ (m + 2 ≤ a ∧ a ≤ 2 * m - 2)

/-- Definition 3.4: bulk cube columns `βm + i`, `β ∈ {0,1,2}`, `3 ≤ i ≤ m − 1` -/
def BulkCu (m a : ℕ) : Prop := 3 ≤ a % m ∧ a % m ≤ m - 1 ∧ a / m ≤ 2 ∧ 1 ≤ m

/-- `k′_β ∈ (1, 2, 1)` -/
def kpr (β : ℕ) : ℕ := if β = 1 then 2 else 1

/-- **Lemma 3.5 (a)** (via Lemma 3.3 (a)): the square's upper fraction in a bulk column is `[(2p/d)c_i]_p / p` -/
theorem upF_sq {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (M : Macro b) {μ : Var b ns →₀ ℕ}
    (hμ : μ ∈ macroSet b ns m 2) (hbulk : BulkSq m (μ .Y)) :
    upF b m M 2 μ = (dd b ^ 2 / (b - 1)) *
      ((((twoP b : ℤ) * cst M (μ .Y % m) (stateOf μ)) % ((b : ℤ) - 1)).toNat) := by
  sorry

/-- **Lemma 3.5 (b)** (via Lemma 3.3 (b)): the cube's upper fraction in a bulk column is `ξ/d²`,
`ξ ∈ 𝒦_{k′_β}(δ_i)` -/
theorem upF_cu {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (M : Macro b) {μ : Var b ns →₀ ℕ}
    (hμ : μ ∈ macroSet b ns m 3) (hbulk : BulkCu m (μ .Y)) :
    dd b ∣ upF b m M 3 μ ∧
      upF b m M 3 μ / dd b ∈ Kset b (kpr (μ .Y / m))
        (((cst M (μ .Y % m - 1) (stateOf μ) - cst M (μ .Y % m) (stateOf μ)) % ((b : ℤ) - 1)).toNat) := by
  sorry

/-- **Lemma 3.6** (signs in bulk square columns): the formal sign is `−` exactly at the single offsets -/
theorem sgnTop_sq {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) {M : Macro b} (hM : MacroBounds b m M)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m 2) (hbulk : BulkSq m (μ .Y)) :
    sgnTop b m M 2 μ = decide (zdeg μ = 1) := by
  sorry

/-- Lemma 3.6, the coefficients themselves (used by the switch lemma and Lemma 6.5) -/
theorem coeff_sq_sign {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) {M : Macro b} (hM : MacroBounds b m M)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m 2) (hbulk : BulkSq m (μ .Y)) :
    (zdeg μ = 1 → (n0poly (ns := ns) b m M ^ 2).coeff μ < 0) ∧
      (zdeg μ ≠ 1 → 0 < (n0poly (ns := ns) b m M ^ 2).coeff μ) := by
  sorry

/-- **Lemma 3.8** (lifts): replacing `C_i` by `C_i + pL_i` leaves the square's bulk fractions and signs, and moves
the cube's bulk `ξ` by `3k′p(L_{i−1} − L_i)` modulo `d²` -/
theorem upF_lift {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (a : Strs) (L : ℕ → ℕ) (Hc : ℕ)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m 3) (hbulk : BulkCu m (μ .Y)) :
    (upF b m (macroOf b a L Hc) 3 μ / dd b) % dd b ^ 2
      = (upF b m (macroOf b a 0 Hc) 3 μ / dd b
          + 3 * kpr (μ .Y / m) * (b - 1) * ((L (μ .Y % m - 1) + 4 * (b - 1) - L (μ .Y % m)) % (4 * (b - 1))))
        % dd b ^ 2 := by
  sorry

end Conj5
