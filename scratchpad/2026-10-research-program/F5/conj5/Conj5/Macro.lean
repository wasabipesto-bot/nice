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
  have hp : ((b : ℤ) - 1) = ((b - 1 : ℕ) : ℤ) := by push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
  have hp0 : (0 : ℤ) < (b : ℤ) - 1 := by rw [hp]; exact_mod_cast (by omega : 0 < b - 1)
  refine ⟨fun i _ => ?_, fun i _ j => ?_, hHc⟩
  · simp only [macroOf]
    have h1 := Int.emod_nonneg ((cres b a 0 i : ℤ) - ∑ j ∈ range b, (dresPrev b a i j : ℤ)) hp0.ne'
    have h2 := Int.emod_lt_of_pos ((cres b a 0 i : ℤ) - ∑ j ∈ range b, (dresPrev b a i j : ℤ)) hp0
    have h3 : ((L i : ℕ) : ℤ) + 1 ≤ 4 * ((b : ℤ) - 1) := by
      rw [hp]; exact_mod_cast hL i
    have h4 : (0 : ℤ) ≤ L i := by positivity
    constructor
    · nlinarith
    · nlinarith
  · simp only [macroOf, dres]
    have h1 := Int.emod_nonneg (∑ r ∈ range (i + 1), ((cres b a (↑j + 1) r : ℤ) - cres b a (↑j) r)) hp0.ne'
    have h2 := Int.emod_lt_of_pos (∑ r ∈ range (i + 1), ((cres b a (↑j + 1) r : ℤ) - cres b a (↑j) r)) hp0
    rw [Int.toNat_of_nonneg h1]
    constructor <;> linarith

/-- Definition 3.2: the state `c_i` in state interval `l` (`D_{−1, j} = 0`) -/
def cst {b : ℕ} (M : Macro b) (i l : ℕ) : ℤ :=
  M.C i + ∑ j : Fin b, (if (j : ℕ) < l then M.Dm i j else if i = 0 then 0 else M.Dm (i - 1) j)

/-- `(2p/d)·υ ≡ 1 (mod p)` (own proof, so that `cst_macroOf` does not depend on `twoP_mul_ups`) -/
theorem twoP_ups_zmod {b : ℕ} (hb : 3 ≤ b) : ((twoP b * ups b : ℕ) : ZMod (b - 1)) = 1 := by
  unfold twoP ups dd
  split_ifs with h
  · have h2 : 2 * (b - 1) / (b - 1) = 2 := Nat.mul_div_cancel _ (by omega)
    rw [h2]
    have h3 : 2 * (b / 2) = (b - 1) + 1 := by omega
    rw [h3]; push_cast; simp
  · have h2 : 2 * (b - 1) / (2 * (b - 1)) = 1 := Nat.div_self (by omega)
    rw [h2]; simp

/-- the state of `macroOf` modulo `p` (Lemma 4.3, first congruence): `c_i ≡ υ a^{(l)}_i` -/
theorem cst_macroOf_zmod {b : ℕ} (hb : 20 ≤ b) (a : Strs) (L : ℕ → ℕ) (Hc i l : ℕ) (hl : l ≤ b) :
    ((cst (macroOf b a L Hc) i l : ℤ) : ZMod (b - 1)) = ((ups b * a l i : ℕ) : ZMod (b - 1)) := by
  have hp : ((b : ℤ) - 1) = ((b - 1 : ℕ) : ℤ) := by push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
  -- the residues
  have hcres : ∀ l' r, ((cres b a l' r : ℕ) : ZMod (b - 1)) = ((ups b * a l' r : ℕ) : ZMod (b - 1)) := by
    intro l' r; unfold cres; rw [ZMod.natCast_mod]
  set Δ : ℕ → ℕ → ZMod (b - 1) := fun i' j =>
    ∑ r ∈ range (i' + 1), (((cres b a (j + 1) r : ℕ) : ZMod (b - 1)) - ((cres b a j r : ℕ) : ZMod (b - 1)))
    with hΔ
  have hdres : ∀ i' j, ((dres b a i' j : ℕ) : ZMod (b - 1)) = Δ i' j := by
    intro i' j
    unfold dres
    rw [hp]
    have h0 : (0 : ℤ) ≤ (∑ r ∈ range (i' + 1), ((cres b a (j + 1) r : ℤ) - cres b a j r)) % ((b - 1 : ℕ) : ℤ) :=
      Int.emod_nonneg _ (by exact_mod_cast (by omega : (b - 1 : ℕ) ≠ 0))
    have : ((((∑ r ∈ range (i' + 1), ((cres b a (j + 1) r : ℤ) - cres b a j r)) % ((b - 1 : ℕ) : ℤ)).toNat : ℕ)
        : ZMod (b - 1)) = (((∑ r ∈ range (i' + 1), ((cres b a (j + 1) r : ℤ) - cres b a j r)) % ((b - 1 : ℕ) : ℤ)
          : ℤ) : ZMod (b - 1)) := by
      rw [← Int.cast_natCast, Int.toNat_of_nonneg h0]
    rw [this, ZMod.intCast_mod]
    simp [hΔ]
  have hdprev : ∀ i' j, ((dresPrev b a i' j : ℕ) : ZMod (b - 1)) = if i' = 0 then 0 else Δ (i' - 1) j := by
    intro i' j; unfold dresPrev; split_ifs <;> simp [hdres]
  have hstep : ∀ j, Δ i j - (if i = 0 then 0 else Δ (i - 1) j)
      = ((cres b a (j + 1) i : ℕ) : ZMod (b - 1)) - ((cres b a j i : ℕ) : ZMod (b - 1)) := by
    intro j
    split_ifs with hi
    · subst hi; simp [hΔ]
    · obtain ⟨i', rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
      simp only [hΔ, Nat.add_sub_cancel]
      rw [Finset.sum_range_succ (fun r => (((cres b a (j + 1) r : ℕ) : ZMod (b - 1))
        - ((cres b a j r : ℕ) : ZMod (b - 1)))) (i' + 1)]
      ring
  -- the state
  have hC : (((macroOf b a L Hc).C i : ℤ) : ZMod (b - 1))
      = ((cres b a 0 i : ℕ) : ZMod (b - 1)) - ∑ j ∈ range b, ((dresPrev b a i j : ℕ) : ZMod (b - 1)) := by
    simp only [macroOf]
    rw [hp]
    push_cast
    simp
  have hD : ∀ i' (j : Fin b), (((macroOf b a L Hc).Dm i' j : ℤ) : ZMod (b - 1)) = Δ i' j := by
    intro i' j
    simp only [macroOf]
    rw [hp]; push_cast
    rw [hdres]; simp
  unfold cst
  push_cast
  rw [hC]
  have hsum : ∑ x : Fin b, ((if (x : ℕ) < l then (((macroOf b a L Hc).Dm i x : ℤ) : ZMod (b - 1))
        else if i = 0 then 0 else (((macroOf b a L Hc).Dm (i - 1) x : ℤ) : ZMod (b - 1))))
      = ∑ j ∈ range b, ((dresPrev b a i j : ℕ) : ZMod (b - 1))
        + ∑ j ∈ range l, (((cres b a (j + 1) i : ℕ) : ZMod (b - 1)) - ((cres b a j i : ℕ) : ZMod (b - 1))) := by
    have e1 : ∀ x : Fin b, ((if (x : ℕ) < l then (((macroOf b a L Hc).Dm i x : ℤ) : ZMod (b - 1))
        else if i = 0 then 0 else (((macroOf b a L Hc).Dm (i - 1) x : ℤ) : ZMod (b - 1))))
        = ((dresPrev b a i x : ℕ) : ZMod (b - 1)) + (if (x : ℕ) < l then
            (((cres b a ((x : ℕ) + 1) i : ℕ) : ZMod (b - 1)) - ((cres b a x i : ℕ) : ZMod (b - 1))) else 0) := by
      intro x
      rw [hdprev, ← hstep]
      split_ifs <;> simp [hD]
    rw [Finset.sum_congr rfl (fun x _ => e1 x), Finset.sum_add_distrib]
    congr 1
    · exact Fin.sum_univ_eq_sum_range (fun j => ((dresPrev b a i j : ℕ) : ZMod (b - 1))) b
    · rw [Fin.sum_univ_eq_sum_range (fun x => if x < l then
            (((cres b a (x + 1) i : ℕ) : ZMod (b - 1)) - ((cres b a x i : ℕ) : ZMod (b - 1))) else 0) b]
      rw [← Finset.sum_filter]
      congr 1
      ext x; simp only [Finset.mem_filter, Finset.mem_range]; omega
  rw [hsum, Finset.sum_range_sub (fun j => ((cres b a j i : ℕ) : ZMod (b - 1))) l, hcres, hcres]
  push_cast; ring

/-- Lemma 4.3 -/
theorem cst_macroOf {b : ℕ} (hb : 20 ≤ b) (a : Strs) (ha : ∀ l i, a l i < b - 1) (L : ℕ → ℕ) (Hc i l : ℕ)
    (hl : l ≤ b) :
    ((twoP b : ℤ) * cst (macroOf b a L Hc) i l) % ((b : ℤ) - 1) = a l i ∧
      (1 ≤ i → ((cst (macroOf b a L Hc) (i - 1) l - cst (macroOf b a L Hc) i l) % ((b : ℤ) - 1))
        = ((ups b : ℤ) * ((a l (i - 1) : ℤ) - a l i)) % ((b : ℤ) - 1)) := by
  have hp : ((b : ℤ) - 1) = ((b - 1 : ℕ) : ℤ) := by push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
  rw [hp]
  constructor
  · have hz : (((twoP b : ℤ) * cst (macroOf b a L Hc) i l : ℤ) : ZMod (b - 1)) = ((a l i : ℤ) : ZMod (b - 1)) := by
      push_cast
      rw [cst_macroOf_zmod hb a L Hc i l hl]
      have := twoP_ups_zmod (b := b) (by omega)
      push_cast at this ⊢
      calc (twoP b : ZMod (b - 1)) * ((ups b : ZMod (b - 1)) * (a l i : ZMod (b - 1)))
          = ((twoP b : ZMod (b - 1)) * (ups b : ZMod (b - 1))) * (a l i : ZMod (b - 1)) := by ring
        _ = _ := by rw [this, one_mul]
    rw [ZMod.intCast_eq_intCast_iff'] at hz
    rw [hz]
    exact Int.emod_eq_of_lt (by positivity) (by exact_mod_cast ha l i)
  · intro _
    rw [← ZMod.intCast_eq_intCast_iff']
    push_cast
    rw [cst_macroOf_zmod hb a L Hc (i - 1) l hl, cst_macroOf_zmod hb a L Hc i l hl]
    push_cast; ring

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

/-! ### Weighted coefficient sums (the upper-mass functional of blueprint §7.1, risk 3)

`Wt φ f = Σ_s f_s φ(s)`: linear in `f`, and `Wt φ (monomial u c * g) = c · Wt φ(u + ·) g` (the shift rule).
With `φ` the indicator of the macro monomials above `μ` it is the upper mass of `f` above `μ`. -/

section Wt

theorem if_pos' {c : Prop} [Decidable c] (h : c) {α : Type*} {x y : α} : (if c then x else y) = x := by simp [h]
theorem if_neg' {c : Prop} [Decidable c] (h : ¬c) {α : Type*} {x y : α} : (if c then x else y) = y := by simp [h]

variable {σ : Type*}

/-- `Σ_s f_s φ(s)` -/
noncomputable def Wt (φ : (σ →₀ ℕ) → ℚ) (f : MvPolynomial σ ℚ) : ℚ := ∑ s ∈ f.support, f.coeff s * φ s

theorem Wt_eq_sum {φ : (σ →₀ ℕ) → ℚ} {f : MvPolynomial σ ℚ} {T : Finset (σ →₀ ℕ)} (h : f.support ⊆ T) :
    Wt φ f = ∑ s ∈ T, f.coeff s * φ s := by
  unfold Wt
  apply Finset.sum_subset h
  intro s _ hs
  rw [MvPolynomial.notMem_support_iff.mp hs, zero_mul]

theorem Wt_add [DecidableEq σ] (φ : (σ →₀ ℕ) → ℚ) (f g : MvPolynomial σ ℚ) :
    Wt φ (f + g) = Wt φ f + Wt φ g := by
  rw [Wt_eq_sum (T := f.support ∪ g.support) MvPolynomial.support_add,
    Wt_eq_sum (T := f.support ∪ g.support) Finset.subset_union_left,
    Wt_eq_sum (T := f.support ∪ g.support) Finset.subset_union_right, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun s _ => ?_)
  rw [MvPolynomial.coeff_add, add_mul]

theorem Wt_sub [DecidableEq σ] (φ : (σ →₀ ℕ) → ℚ) (f g : MvPolynomial σ ℚ) :
    Wt φ (f - g) = Wt φ f - Wt φ g := by
  rw [Wt_eq_sum (T := f.support ∪ g.support) (MvPolynomial.support_sub σ f g),
    Wt_eq_sum (T := f.support ∪ g.support) Finset.subset_union_left,
    Wt_eq_sum (T := f.support ∪ g.support) Finset.subset_union_right, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl (fun s _ => ?_)
  rw [MvPolynomial.coeff_sub, sub_mul]

theorem Wt_zero (φ : (σ →₀ ℕ) → ℚ) : Wt φ (0 : MvPolynomial σ ℚ) = 0 := by
  simp [Wt]

theorem Wt_sum [DecidableEq σ] {ι : Type*} (φ : (σ →₀ ℕ) → ℚ) (s : Finset ι) (f : ι → MvPolynomial σ ℚ) :
    Wt φ (∑ i ∈ s, f i) = ∑ i ∈ s, Wt φ (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [Wt_zero]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, Wt_add, ih]

/-- the shift rule -/
theorem Wt_monomial_mul (φ : (σ →₀ ℕ) → ℚ) (u : σ →₀ ℕ) (c : ℚ) (f : MvPolynomial σ ℚ) :
    Wt φ (monomial u c * f) = c * Wt (fun s => φ (u + s)) f := by
  classical
  have hsupp : (monomial u c * f).support ⊆ f.support.image (fun t => u + t) := by
    intro s hs
    rw [MvPolynomial.mem_support_iff, MvPolynomial.coeff_monomial_mul'] at hs
    split_ifs at hs with hle
    · refine Finset.mem_image.mpr ⟨s - u, ?_, add_tsub_cancel_of_le hle⟩
      rw [MvPolynomial.mem_support_iff]
      intro h0; apply hs; rw [h0, mul_zero]
    · exact absurd rfl hs
  rw [Wt_eq_sum hsupp, Finset.sum_image (fun x _ y _ h => add_left_cancel h), Wt, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun t _ => ?_)
  rw [MvPolynomial.coeff_monomial_mul]
  ring

theorem Wt_one (φ : (σ →₀ ℕ) → ℚ) : Wt φ (1 : MvPolynomial σ ℚ) = φ 0 := by
  classical
  have h1 : (1 : MvPolynomial σ ℚ).support ⊆ {0} := by
    intro s hs
    rw [MvPolynomial.mem_support_iff, MvPolynomial.coeff_one] at hs
    split_ifs at hs with h
    · simp [h]
    · exact absurd rfl hs
  rw [Wt_eq_sum h1, Finset.sum_singleton]; simp

theorem Wt_monomial (φ : (σ →₀ ℕ) → ℚ) (u : σ →₀ ℕ) (c : ℚ) :
    Wt φ (monomial u c) = c * φ u := by
  rw [← mul_one (monomial u c), Wt_monomial_mul, Wt_one, add_zero]

theorem Wt_C_mul (φ : (σ →₀ ℕ) → ℚ) (c : ℚ) (f : MvPolynomial σ ℚ) : Wt φ (C c * f) = c * Wt φ f := by
  rw [← MvPolynomial.monomial_zero', Wt_monomial_mul]
  simp

theorem Wt_neg [DecidableEq σ] (φ : (σ →₀ ℕ) → ℚ) (f : MvPolynomial σ ℚ) : Wt φ (-f) = -Wt φ f := by
  rw [← zero_sub, Wt_sub, Wt_zero, zero_sub]

theorem Wt_X_pow_mul (φ : (σ →₀ ℕ) → ℚ) (v : σ) (e : ℕ) (f : MvPolynomial σ ℚ) :
    Wt φ (X v ^ e * f) = Wt (fun s => φ (Finsupp.single v e + s)) f := by
  rw [MvPolynomial.X_pow_eq_monomial, Wt_monomial_mul, one_mul]

theorem Wt_congr {φ ψ : (σ →₀ ℕ) → ℚ} (h : ∀ s, φ s = ψ s) (f : MvPolynomial σ ℚ) : Wt φ f = Wt ψ f := by
  unfold Wt; exact Finset.sum_congr rfl (fun s _ => by rw [h])

/-- polynomials with integer coefficients -/
def IsIntP (f : MvPolynomial σ ℚ) : Prop := ∃ g : MvPolynomial σ ℤ, MvPolynomial.map (Int.castRingHom ℚ) g = f

theorem IsIntP.add {f g : MvPolynomial σ ℚ} (hf : IsIntP f) (hg : IsIntP g) : IsIntP (f + g) := by
  obtain ⟨f', rfl⟩ := hf; obtain ⟨g', rfl⟩ := hg; exact ⟨f' + g', map_add _ _ _⟩

theorem IsIntP.sub {f g : MvPolynomial σ ℚ} (hf : IsIntP f) (hg : IsIntP g) : IsIntP (f - g) := by
  obtain ⟨f', rfl⟩ := hf; obtain ⟨g', rfl⟩ := hg; exact ⟨f' - g', map_sub _ _ _⟩

theorem IsIntP.mul {f g : MvPolynomial σ ℚ} (hf : IsIntP f) (hg : IsIntP g) : IsIntP (f * g) := by
  obtain ⟨f', rfl⟩ := hf; obtain ⟨g', rfl⟩ := hg; exact ⟨f' * g', map_mul _ _ _⟩

theorem IsIntP.pow {f : MvPolynomial σ ℚ} (hf : IsIntP f) (n : ℕ) : IsIntP (f ^ n) := by
  obtain ⟨f', rfl⟩ := hf; exact ⟨f' ^ n, map_pow _ _ _⟩

theorem IsIntP.sum {ι : Type*} (s : Finset ι) {f : ι → MvPolynomial σ ℚ} (hf : ∀ i ∈ s, IsIntP (f i)) :
    IsIntP (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact (hf a (Finset.mem_insert_self a s)).add (ih (fun i hi => hf i (Finset.mem_insert_of_mem hi)))

theorem isIntP_C (z : ℤ) : IsIntP (C (z : ℚ) : MvPolynomial σ ℚ) := ⟨C z, by simp⟩

theorem isIntP_X (v : σ) : IsIntP (X v : MvPolynomial σ ℚ) := ⟨X v, by simp⟩

theorem IsIntP.coeff {f : MvPolynomial σ ℚ} (hf : IsIntP f) (s : σ →₀ ℕ) : ∃ z : ℤ, f.coeff s = z := by
  obtain ⟨g, rfl⟩ := hf; exact ⟨g.coeff s, by simp [MvPolynomial.coeff_map]⟩

/-- the weighted sum of an integer polynomial with integer weights is an integer -/
theorem Wt_int {φ : (σ →₀ ℕ) → ℚ} (hφ : ∀ s, ∃ z : ℤ, φ s = z) {f : MvPolynomial σ ℚ} (hf : IsIntP f) :
    ∃ z : ℤ, Wt φ f = z := by
  choose zf hzf using hf.coeff
  choose zφ hzφ using hφ
  exact ⟨∑ s ∈ f.support, zf s * zφ s, by unfold Wt; push_cast; simp [hzf, hzφ]⟩

end Wt

theorem Wt_ofNat_mul {σ : Type*} (φ : (σ →₀ ℕ) → ℚ) (n : ℕ) [n.AtLeastTwo] (f : MvPolynomial σ ℚ) :
    Wt φ ((OfNat.ofNat n : MvPolynomial σ ℚ) * f) = (OfNat.ofNat n : ℚ) * Wt φ f := by
  rw [← map_ofNat (C : ℚ →+* MvPolynomial σ ℚ) n, Wt_C_mul]

theorem Wt_two_mul {σ : Type*} (φ : (σ →₀ ℕ) → ℚ) (f : MvPolynomial σ ℚ) :
    Wt φ (2 * f) = 2 * Wt φ f := Wt_ofNat_mul φ 2 f

/-! ### The macro root as `R + P₀ + P₁` -/

section Root

variable {b ns : ℕ}

/-- `B^k` as an exponent -/
noncomputable abbrev eY (k : ℕ) : Var b ns →₀ ℕ := Finsupp.single .Y k

/-- `b^{x_j}` as an exponent -/
noncomputable abbrev eZ (j : Fin b) : Var b ns →₀ ℕ := Finsupp.single (.Z j) 1

/-- `S₀ = C + H_c B^{m+1}` -/
noncomputable def S0 (b m : ℕ) (M : Macro b) : MvPolynomial (Var b ns) ℚ :=
  Cpoly b m M + C (M.Hc : ℚ) * X .Y ^ (m + 1)

/-- the offset-free part of `S₀` -/
noncomputable def P0 (b m : ℕ) (M : Macro b) : MvPolynomial (Var b ns) ℚ :=
  ∑ i ∈ range m, C (M.C i : ℚ) * X .Y ^ i + C (M.Hc : ℚ) * X .Y ^ (m + 1)

/-- the one-offset part of `S₀` -/
noncomputable def P1 (b m : ℕ) (M : Macro b) : MvPolynomial (Var b ns) ℚ :=
  ∑ i ∈ range m, ∑ j : Fin b, C (M.Dm i j : ℚ) * X .Y ^ i * X (.Z j)

theorem S0_eq (b m : ℕ) (M : Macro b) : S0 (ns := ns) b m M = P0 b m M + P1 b m M := by
  unfold S0 P0 P1 Cpoly; rw [Finset.sum_add_distrib]; ring

theorem n0poly_eq (b m : ℕ) (M : Macro b) : n0poly (ns := ns) b m M = Rpoly b m + S0 b m M := by
  unfold n0poly S0; ring

theorem Wt_P0_mul (ψ : (Var b ns →₀ ℕ) → ℚ) (m : ℕ) (M : Macro b) (g : MvPolynomial (Var b ns) ℚ) :
    Wt ψ (P0 b m M * g) = ∑ i ∈ range m, (M.C i : ℚ) * Wt (fun s => ψ (eY i + s)) g
      + (M.Hc : ℚ) * Wt (fun s => ψ (eY (m + 1) + s)) g := by
  unfold P0
  rw [add_mul, Finset.sum_mul, Wt_add, Wt_sum]
  simp only [mul_assoc, Wt_C_mul, Wt_X_pow_mul]

theorem Wt_P1_mul (ψ : (Var b ns →₀ ℕ) → ℚ) (m : ℕ) (M : Macro b) (g : MvPolynomial (Var b ns) ℚ) :
    Wt ψ (P1 b m M * g) = ∑ i ∈ range m, ∑ j : Fin b, (M.Dm i j : ℚ) * Wt (fun s => ψ (eY i + eZ j + s)) g := by
  unfold P1
  rw [Finset.sum_mul, Wt_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [Finset.sum_mul, Wt_sum]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  rw [mul_assoc, mul_assoc, Wt_C_mul, Wt_X_pow_mul, ← pow_one (X (Var.Z j) : MvPolynomial (Var b ns) ℚ),
    Wt_X_pow_mul]
  simp only [add_assoc]

theorem Wt_S0_mul (ψ : (Var b ns →₀ ℕ) → ℚ) (m : ℕ) (M : Macro b) (g : MvPolynomial (Var b ns) ℚ) :
    Wt ψ (S0 b m M * g) = ∑ i ∈ range m, ((M.C i : ℚ) * Wt (fun s => ψ (eY i + s)) g
      + ∑ j : Fin b, (M.Dm i j : ℚ) * Wt (fun s => ψ (eY i + eZ j + s)) g)
      + (M.Hc : ℚ) * Wt (fun s => ψ (eY (m + 1) + s)) g := by
  rw [S0_eq, add_mul, Wt_add, Wt_P0_mul, Wt_P1_mul, Finset.sum_add_distrib]; ring

theorem Wt_XY_pow (φ : (Var b ns →₀ ℕ) → ℚ) (e : ℕ) : Wt φ ((X .Y : MvPolynomial (Var b ns) ℚ) ^ e) = φ (eY e) := by
  rw [MvPolynomial.X_pow_eq_monomial, Wt_monomial, one_mul]

/-- `R·g` -/
theorem Rpoly_mul (m : ℕ) (g : MvPolynomial (Var b ns) ℚ) :
    Rpoly b m * g = C ((dd b : ℚ)⁻¹) * (X .Y ^ (m + 1) * g + X .Y ^ 1 * g - X .Y ^ m * g - X .Y ^ 0 * g) := by
  unfold Rpoly; ring

theorem Wt_R_mul (ψ : (Var b ns →₀ ℕ) → ℚ) (m : ℕ) (g : MvPolynomial (Var b ns) ℚ) :
    Wt ψ (Rpoly b m * g) = (dd b : ℚ)⁻¹ * (Wt (fun s => ψ (eY (m + 1) + s)) g + Wt (fun s => ψ (eY 1 + s)) g
      - Wt (fun s => ψ (eY m + s)) g - Wt (fun s => ψ (eY 0 + s)) g) := by
  rw [Rpoly_mul, Wt_C_mul, Wt_sub, Wt_sub, Wt_add]
  simp only [Wt_X_pow_mul]

theorem eY_add_eY' (k k' : ℕ) : eY (b := b) (ns := ns) k + eY k' = eY (k + k') := by
  simp [eY, Finsupp.single_add]

theorem Wt_shift_shift (ψ : (Var b ns →₀ ℕ) → ℚ) (k k' : ℕ) (g : MvPolynomial (Var b ns) ℚ) :
    Wt (fun s => ψ (eY k + (eY k' + s))) g = Wt (fun s => ψ (eY (k + k') + s)) g :=
  Wt_congr (fun s => by rw [← add_assoc, eY_add_eY']) g

end Root

/-! ### The upper-mass weight of a macro monomial and the column states -/

section Mass

variable {b ns : ℕ}

theorem t0_pos (b j : ℕ) : 0 < t0 b j := by
  unfold t0 eps0 sig
  have h4 : (1 : ℚ) ≤ 4 ^ j := one_le_pow₀ (by norm_num)
  have hN : (0 : ℚ) < (N1 b : ℚ) + 1 / 4 := by positivity
  have hs : (0 : ℚ) < 3 / 20 / ((N1 b : ℚ) + 1 / 4) := by positivity
  have he : (0 : ℚ) ≤ 3 / 20 / ((N1 b : ℚ) + 1 / 4) / 4 ^ (b + 2) := by positivity
  have : (0 : ℚ) ≤ 3 / 20 / ((N1 b : ℚ) + 1 / 4) / 4 ^ (b + 2) * (4 ^ j - 1) :=
    mul_nonneg he (by linarith)
  have : (0 : ℚ) ≤ (j : ℚ) * (3 / 20 / ((N1 b : ℚ) + 1 / 4)) := by positivity
  linarith

theorem t0_strictMono' (b : ℕ) : StrictMono (fun j : ℕ => t0 b j) := by
  intro j j' h
  simp only [t0, eps0, sig]
  have hs : (0 : ℚ) < 3 / 20 / ((N1 b : ℚ) + 1 / 4) := by positivity
  have he : (0 : ℚ) < 3 / 20 / ((N1 b : ℚ) + 1 / 4) / 4 ^ (b + 2) := by positivity
  have h4 : (4 : ℚ) ^ j < 4 ^ j' := pow_lt_pow_right₀ (by norm_num) h
  have hj : (j : ℚ) < j' := by exact_mod_cast h
  nlinarith

theorem tsum_nonneg (s : Var b ns →₀ ℕ) : 0 ≤ tsum b s := by
  unfold tsum
  exact Finset.sum_nonneg (fun j _ => mul_nonneg (by positivity) (t0_pos b j).le)

@[simp] theorem eY_apply_Y (k : ℕ) : (eY (b := b) (ns := ns) k) .Y = k := by simp [eY]
@[simp] theorem eY_apply_Z (k : ℕ) (j : Fin b) : (eY (b := b) (ns := ns) k) (.Z j) = 0 := by simp [eY]
@[simp] theorem eZ_apply_Y (j : Fin b) : (eZ (ns := ns) j) .Y = 0 := by simp [eZ]
theorem eZ_apply_Z (j l : Fin b) : (eZ (ns := ns) j) (.Z l) = if j = l then 1 else 0 := by
  simp [eZ, Finsupp.single_apply]

theorem tsum_add (s s' : Var b ns →₀ ℕ) : tsum b (s + s') = tsum b s + tsum b s' := by
  unfold tsum; simp [add_mul, Finset.sum_add_distrib]

@[simp] theorem tsum_eY (k : ℕ) : tsum b (eY (b := b) (ns := ns) k) = 0 := by simp [tsum]

@[simp] theorem tsum_eZ (j : Fin b) : tsum b (eZ (ns := ns) j) = t0 b j := by
  unfold tsum
  rw [Finset.sum_eq_single j (fun l _ hl => by simp [eZ_apply_Z, Ne.symm hl]) (by simp)]
  simp [eZ_apply_Z]

theorem eY_add_eY (k k' : ℕ) : eY (b := b) (ns := ns) k + eY k' = eY (k + k') := eY_add_eY' k k'

theorem eY_mem_macroSet {m j k : ℕ} (hk : k ≤ j * (m + 1)) : eY (b := b) (ns := ns) k ∈ macroSet b ns m j := by
  unfold macroSet
  rcases Nat.lt_or_ge k (j * (m + 1)) with h | h
  · refine Finset.mem_union_left _ (Finset.mem_image.mpr ⟨(k, fun _ => none), ?_, ?_⟩)
    · simp [h]
    · simp [macroMono, eY]
  · refine Finset.mem_union_right _ ?_
    have : k = j * (m + 1) := by omega
    simp [this, eY]

theorem eYZ_mem_macroSet {m j k : ℕ} (hj : 1 ≤ j) (hk : k < j * (m + 1)) (l : Fin b) :
    eY (b := b) (ns := ns) k + eZ l ∈ macroSet b ns m j := by
  unfold macroSet
  refine Finset.mem_union_left _ (Finset.mem_image.mpr
    ⟨(k, fun i : Fin j => if (i : ℕ) = 0 then some l else none), by simp [hk], ?_⟩)
  simp only [macroMono, eY, eZ]
  congr 1
  rw [Finset.sum_eq_single (⟨0, hj⟩ : Fin j)]
  · simp
  · intro i _ hi
    have : (i : ℕ) ≠ 0 := fun h => hi (Fin.ext h)
    simp [this]
  · simp

/-- the indicator of the macro monomials of `n^j` above `μ` -/
noncomputable def phiM (m j : ℕ) (μ : Var b ns →₀ ℕ) (s : Var b ns →₀ ℕ) : ℚ :=
  if s ∈ macroSet b ns m j ∧ flt μ s then 1 else 0

theorem phiM_int (m j : ℕ) (μ : Var b ns →₀ ℕ) (s : Var b ns →₀ ℕ) : ∃ z : ℤ, phiM m j μ s = z := by
  unfold phiM; split_ifs
  · exact ⟨1, by simp⟩
  · exact ⟨0, by simp⟩

theorem phiM_eY {m j k : ℕ} (μ : Var b ns →₀ ℕ) (hk : k ≤ j * (m + 1)) :
    phiM m j μ (eY k) = if μ .Y < k then 1 else 0 := by
  unfold phiM flt
  have h0 := tsum_nonneg (b := b) μ
  simp only [eY_mem_macroSet hk, true_and, eY_apply_Y, tsum_eY]
  congr 1
  apply propext; constructor
  · rintro (h | ⟨_, h⟩); exacts [h, absurd h (not_lt.mpr h0)]
  · exact Or.inl

theorem phiM_eYZ {m j k : ℕ} (μ : Var b ns →₀ ℕ) (hj : 1 ≤ j) (hk : k < j * (m + 1)) (l : Fin b) :
    phiM m j μ (eY k + eZ l) = if μ .Y < k ∨ (μ .Y = k ∧ tsum b μ < t0 b l) then 1 else 0 := by
  unfold phiM flt
  simp only [eYZ_mem_macroSet hj hk l, true_and, Finsupp.add_apply, eY_apply_Y, eZ_apply_Y, add_zero,
    tsum_add, tsum_eY, tsum_eZ, zero_add]

/-- the shifted upper mass of `S₀`: `E(k) = 𝔐_μ(B^k S₀)` written out -/
noncomputable def Ecol (M : Macro b) (m a : ℕ) (τ : ℚ) (k : ℕ) : ℚ :=
  ∑ i ∈ range m, ((M.C i : ℚ) * (if a < k + i then 1 else 0)
      + ∑ j : Fin b, (M.Dm i j : ℚ) * (if a < k + i ∨ (a = k + i ∧ τ < t0 b j) then 1 else 0))
    + (M.Hc : ℚ) * (if a < k + (m + 1) then 1 else 0)

theorem Wt_phiM_S0 {m j k : ℕ} (μ : Var b ns →₀ ℕ) (M : Macro b) (hj : 1 ≤ j) (hk : k + (m + 1) ≤ j * (m + 1)) :
    Wt (fun s => phiM m j μ (eY k + s)) (S0 b m M) = Ecol M m (μ .Y) (tsum b μ) k := by
  rw [← mul_one (S0 b m M), Wt_S0_mul]
  simp only [Wt_one, add_zero]
  unfold Ecol
  congr 1
  · refine Finset.sum_congr rfl (fun i hi => ?_)
    have hi' : i < m := Finset.mem_range.mp hi
    rw [eY_add_eY, phiM_eY μ (by omega)]
    congr 1
    refine Finset.sum_congr rfl (fun l _ => ?_)
    rw [← add_assoc, eY_add_eY, phiM_eYZ μ hj (by omega)]
  · rw [eY_add_eY, phiM_eY μ (by omega)]

/-- `G(k) = E(k+1) − E(k)`, the state `c_{a−k}` -/
noncomputable def Gcol (M : Macro b) (m a : ℕ) (τ : ℚ) (k : ℕ) : ℚ := Ecol M m a τ (k + 1) - Ecol M m a τ k

theorem ind_step1 (a k i : ℕ) :
    (if a < k + 1 + i then (1 : ℚ) else 0) - (if a < k + i then 1 else 0) = if k + i = a then 1 else 0 := by
  split_ifs <;> norm_num <;> omega

theorem ind_step2 (a k i : ℕ) (T : Prop) [Decidable T] :
    (if a < k + 1 + i ∨ (a = k + 1 + i ∧ T) then (1 : ℚ) else 0) - (if a < k + i ∨ (a = k + i ∧ T) then 1 else 0)
      = (if k + i = a ∧ ¬ T then 1 else 0) + (if k + i + 1 = a ∧ T then 1 else 0) := by
  by_cases hT : T <;> simp only [hT, and_true, and_false, or_false, not_true, not_false_eq_true] <;>
    split_ifs <;> norm_num <;> omega

theorem Gcol_eq (M : Macro b) (m a : ℕ) (τ : ℚ) (k : ℕ) :
    Gcol M m a τ k = ∑ i ∈ range m, ((M.C i : ℚ) * (if k + i = a then 1 else 0)
      + ∑ j : Fin b, (M.Dm i j : ℚ) * ((if k + i = a ∧ ¬ τ < t0 b j then 1 else 0)
          + (if k + i + 1 = a ∧ τ < t0 b j then 1 else 0)))
      + (M.Hc : ℚ) * (if k + (m + 1) = a then 1 else 0) := by
  unfold Gcol Ecol
  rw [add_sub_add_comm, ← Finset.sum_sub_distrib, ← mul_sub, ind_step1]
  congr 1
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [add_sub_add_comm, ← Finset.sum_sub_distrib, ← mul_sub, ind_step1]
  congr 1
  refine Finset.sum_congr rfl (fun j _ => ?_)
  rw [← mul_sub, ind_step2]

theorem Gcol_zero_lt (M : Macro b) (m a : ℕ) (τ : ℚ) (k : ℕ) (h : a < k) : Gcol M m a τ k = 0 := by
  rw [Gcol_eq]
  have e1 : ∀ i, (if k + i = a then (1 : ℚ) else 0) = 0 := fun i => if_neg' (by omega)
  have e2 : ∀ i (T : Prop) [Decidable T], (if k + i = a ∧ T then (1 : ℚ) else 0) = 0 :=
    fun i T _ => if_neg' (by omega)
  have e3 : ∀ i (T : Prop) [Decidable T], (if k + i + 1 = a ∧ T then (1 : ℚ) else 0) = 0 :=
    fun i T _ => if_neg' (by omega)
  simp [e1, e2, e3, show ¬ (k + (m + 1) = a) by omega]

theorem Gcol_zero_ge (M : Macro b) (m a : ℕ) (τ : ℚ) (k : ℕ) (h : k + m + 2 ≤ a) : Gcol M m a τ k = 0 := by
  rw [Gcol_eq]
  have hs : ∀ i ∈ range m, ((M.C i : ℚ) * (if k + i = a then 1 else 0)
      + ∑ j : Fin b, (M.Dm i j : ℚ) * ((if k + i = a ∧ ¬ τ < t0 b j then 1 else 0)
          + (if k + i + 1 = a ∧ τ < t0 b j then 1 else 0))) = 0 := by
    intro i hi
    have hi' := Finset.mem_range.mp hi
    have e2 : ∀ (T : Prop) [Decidable T], (if k + i = a ∧ T then (1 : ℚ) else 0) = 0 :=
      fun T _ => if_neg' (by omega)
    have e3 : ∀ (T : Prop) [Decidable T], (if k + i + 1 = a ∧ T then (1 : ℚ) else 0) = 0 :=
      fun T _ => if_neg' (by omega)
    simp [e2, e3, show ¬ (k + i = a) by omega]
  rw [Finset.sum_eq_zero hs]
  simp [show ¬ (k + (m + 1) = a) by omega]

/-- in the middle columns `G(k)` is the state `cst M (a − k) l` -/
theorem Gcol_mid (M : Macro b) (m a : ℕ) (τ : ℚ) (k l : ℕ) (h1 : k + 1 ≤ a) (h2 : a + 1 ≤ k + m)
    (hl : ∀ j : Fin b, (j : ℕ) < l ↔ ¬ τ < t0 b j) : Gcol M m a τ k = cst M (a - k) l := by
  rw [Gcol_eq, Finset.sum_add_distrib, Finset.sum_comm]
  have hC : ∑ i ∈ range m, (M.C i : ℚ) * (if k + i = a then 1 else 0) = M.C (a - k) := by
    rw [Finset.sum_eq_single (a - k)]
    · rw [if_pos' (by omega), mul_one]
    · intro i _ hi; rw [if_neg' (by omega), mul_zero]
    · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h
  have hD : ∀ j : Fin b, ∑ i ∈ range m, (M.Dm i j : ℚ) * ((if k + i = a ∧ ¬ τ < t0 b j then 1 else 0)
      + (if k + i + 1 = a ∧ τ < t0 b j then 1 else 0))
      = if (j : ℕ) < l then (M.Dm (a - k) j : ℚ) else (M.Dm (a - k - 1) j : ℚ) := by
    intro j
    simp only [mul_add, Finset.sum_add_distrib]
    rw [Finset.sum_eq_single (a - k), Finset.sum_eq_single (a - k - 1)]
    · by_cases hT : τ < t0 b j
      · have : ¬ (j : ℕ) < l := fun h => (hl j).mp h hT
        simp [hT, this, show k + (a - k - 1) + 1 = a by omega]
      · have : (j : ℕ) < l := (hl j).mpr hT
        simp [hT, this, show k + (a - k) = a by omega]
    · intro i _ hi; rw [if_neg' (by omega), mul_zero]
    · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h
    · intro i _ hi; rw [if_neg' (by omega), mul_zero]
    · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h
  rw [hC, Finset.sum_congr rfl (fun j _ => hD j), if_neg' (by omega), mul_zero, add_zero]
  unfold cst
  push_cast
  congr 1
  refine Finset.sum_congr rfl (fun j _ => ?_)
  split_ifs <;> first | rfl | omega

/-- the state interval: `j < stateOf μ ↔ t⁰_j ≤ τ(μ)` -/
theorem lt_stateOf_iff (μ : Var b ns →₀ ℕ) (j : Fin b) : (j : ℕ) < stateOf μ ↔ ¬ tsum b μ < t0 b j := by
  unfold stateOf
  have hmono := t0_strictMono' b
  constructor
  · intro h hlt
    have hsub : (range b).filter (fun j' => t0 b j' ≤ tsum b μ) ⊆ range j := by
      intro j' hj'
      rw [Finset.mem_filter] at hj'
      rw [Finset.mem_range]
      by_contra hc
      have : t0 b j ≤ t0 b j' := hmono.monotone (by omega)
      linarith [hj'.2]
    have := Finset.card_le_card hsub
    simp at this; omega
  · intro h
    have hle : t0 b j ≤ tsum b μ := not_lt.mp h
    have hsub : range (j + 1) ⊆ (range b).filter (fun j' => t0 b j' ≤ tsum b μ) := by
      intro j' hj'
      rw [Finset.mem_range] at hj'
      rw [Finset.mem_filter, Finset.mem_range]
      refine ⟨by omega, le_trans (hmono.monotone (by omega)) hle⟩
    have := Finset.card_le_card hsub
    simp at this; omega

end Mass

/-! ### Upper fractions as weighted sums; the square -/

section Square

variable {b ns : ℕ}


theorem dd_ne_zero {b : ℕ} (hb : 3 ≤ b) : (dd b : ℚ) ≠ 0 := by
  have := dd_pos hb; positivity

theorem isIntP_S0 (m : ℕ) (M : Macro b) : IsIntP (S0 (ns := ns) b m M) := by
  unfold S0 Cpoly
  refine IsIntP.add (IsIntP.sum _ (fun i _ => ?_)) ?_
  · refine IsIntP.add ((isIntP_C _).mul ((isIntP_X _).pow _)) (IsIntP.sum _ (fun j _ => ?_))
    exact ((isIntP_C _).mul ((isIntP_X _).pow _)).mul (isIntP_X _)
  · have : (C (M.Hc : ℚ) : MvPolynomial (Var b ns) ℚ) = C ((M.Hc : ℤ) : ℚ) := by simp
    rw [this]; exact (isIntP_C _).mul ((isIntP_X _).pow _)

theorem isIntP_one : IsIntP (1 : MvPolynomial (Var b ns) ℚ) := ⟨1, by simp⟩

theorem isIntP_dn0 (hb : 3 ≤ b) (m : ℕ) (M : Macro b) : IsIntP (C (dd b : ℚ) * n0poly (ns := ns) b m M) := by
  rw [n0poly_eq, mul_add]
  refine IsIntP.add ?_ ?_
  · unfold Rpoly
    rw [← mul_assoc, ← map_mul, mul_inv_cancel₀ (dd_ne_zero hb), map_one, one_mul]
    exact ((((isIntP_X _).pow _).add (isIntP_X _)).sub ((isIntP_X _).pow _)).sub isIntP_one
  · have : (C (dd b : ℚ) : MvPolynomial (Var b ns) ℚ) = C (((dd b : ℕ) : ℤ) : ℚ) := by simp
    rw [this]; exact (isIntP_C _).mul (isIntP_S0 m M)

/-- the numerator of `upF` is `d^j` times the upper mass `Wt (phiM …)` of `n₀^j` -/
theorem upF_num (hb : 3 ≤ b) (m j : ℕ) (M : Macro b) (μ : Var b ns →₀ ℕ) :
    ((∑ μ' ∈ (macroSet b ns m j).filter (fun μ' => flt μ μ'),
        ⌊(dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ'⌋ : ℤ) : ℚ)
      = (dd b : ℚ) ^ j * Wt (phiM m j μ) (n0poly (ns := ns) b m M ^ j) := by
  classical
  set F := (macroSet b ns m j).filter (fun μ' => flt μ μ')
  have hfl : ∀ μ', ((⌊(dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ'⌋ : ℤ) : ℚ)
      = (dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ' := by
    intro μ'
    obtain ⟨z, hz⟩ := ((isIntP_dn0 (ns := ns) hb m M).pow j).coeff μ'
    have : (dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ' = z := by
      rw [← hz, mul_pow, ← map_pow, MvPolynomial.coeff_C_mul]
    rw [this, Int.floor_intCast]
  push_cast
  rw [Finset.sum_congr rfl (fun μ' _ => hfl μ'), ← Finset.mul_sum]
  congr 1
  rw [Wt_eq_sum (T := (n0poly (ns := ns) b m M ^ j).support ∪ F) Finset.subset_union_left]
  symm
  rw [← Finset.sum_subset (Finset.subset_union_right (s₁ := (n0poly (ns := ns) b m M ^ j).support) (s₂ := F))]
  · refine Finset.sum_congr rfl (fun s hs => ?_)
    have : phiM m j μ s = 1 := by
      unfold phiM; rw [Finset.mem_filter] at hs; rw [if_pos' hs]
    rw [this, mul_one]
  · intro s _ hs
    have : phiM m j μ s = 0 := by
      unfold phiM; rw [if_neg' (fun h => hs (Finset.mem_filter.mpr h))]
    rw [this, mul_zero]

/-- `(d²/p)·p = d²` and `(d²/p)·(2p/d) = 2d` -/
theorem dd_sq_facts {b : ℕ} (hb : 3 ≤ b) : dd b ^ 2 / (b - 1) * (b - 1) = dd b ^ 2 ∧
    dd b ^ 2 / (b - 1) * twoP b = 2 * dd b := by
  unfold twoP dd
  split_ifs
  · have h1 : (b - 1) ^ 2 / (b - 1) = b - 1 := by rw [pow_two, Nat.mul_div_cancel _ (by omega)]
    have h2 : 2 * (b - 1) / (b - 1) = 2 := Nat.mul_div_cancel _ (by omega)
    rw [h1, h2]; constructor <;> ring
  · have h1 : (2 * (b - 1)) ^ 2 / (b - 1) = 4 * (b - 1) := by
      rw [show (2 * (b - 1)) ^ 2 = 4 * (b - 1) * (b - 1) by ring, Nat.mul_div_cancel _ (by omega)]
    have h2 : 2 * (b - 1) / (2 * (b - 1)) = 1 := Nat.div_self (by omega)
    rw [h1, h2]; constructor <;> ring

/-- the upper mass of `n₀²` in a bulk square column (PROOF Lemma 3.3 (a), Lemma 3.5 (a)) -/
theorem sq_mass {m : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (M : Macro b) (μ : Var b ns →₀ ℕ) (hbulk : BulkSq m (μ .Y)) :
    Wt (phiM m 2 μ) (n0poly (ns := ns) b m M ^ 2)
      = 2 * (dd b : ℚ)⁻¹ * cst M (μ .Y % m) (stateOf μ) + Wt (phiM m 2 μ) (S0 (ns := ns) b m M ^ 2) := by
  have hsq : n0poly (ns := ns) b m M ^ 2 = Rpoly b m * (Rpoly b m * 1) + 2 * (Rpoly b m * S0 b m M)
      + S0 b m M ^ 2 := by rw [n0poly_eq]; ring
  rw [hsq, Wt_add, Wt_add, Wt_ofNat_mul]
  have hRR : Wt (phiM m 2 μ) (Rpoly (ns := ns) b m * (Rpoly b m * 1)) = 0 := by
    simp only [Wt_R_mul, Wt_one, add_zero, eY_add_eY]
    simp (disch := omega) only [phiM_eY]
    rcases hbulk with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
      simp (disch := omega) only [if_pos', if_neg'] <;> ring
  have hRS : Wt (phiM m 2 μ) (Rpoly (ns := ns) b m * S0 b m M) = (dd b : ℚ)⁻¹ * cst M (μ .Y % m) (stateOf μ) := by
    rw [Wt_R_mul]
    simp (disch := omega) only [Wt_phiM_S0 μ M (by norm_num : 1 ≤ 2)]
    have e : ∀ k, Ecol M m (μ .Y) (tsum b μ) (k + 1) = Ecol M m (μ .Y) (tsum b μ) k
        + Gcol M m (μ .Y) (tsum b μ) k := fun k => by unfold Gcol; ring
    rw [e m, show (1 : ℕ) = 0 + 1 from rfl, e 0]
    have hl := lt_stateOf_iff μ
    rcases hbulk with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [Gcol_zero_lt M m _ _ m (by omega), Gcol_mid M m _ _ 0 (stateOf μ) (by omega) (by omega) hl,
        Nat.mod_eq_of_lt (by omega), Nat.sub_zero]
      ring
    · rw [Gcol_zero_ge M m _ _ 0 (by omega), Gcol_mid M m _ _ m (stateOf μ) (by omega) (by omega) hl]
      have : μ .Y % m = μ .Y - m := by
        rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
      rw [this]; ring
  rw [hRR, hRS]; ring

end Square

/-! ### The cube -/

section Cube

variable {b ns : ℕ}

/-- `𝔐(B^k R S₀) = d⁻¹ (G(k+m) + G(k))` -/
theorem Wt_shift_RS0 (m j k : ℕ) (M : Macro b) (μ : Var b ns →₀ ℕ) (hj : 1 ≤ j)
    (hk : k + (m + 1) + (m + 1) ≤ j * (m + 1)) :
    Wt (fun s => phiM m j μ (eY k + s)) (Rpoly b m * S0 b m M)
      = (dd b : ℚ)⁻¹ * (Gcol M m (μ .Y) (tsum b μ) (k + m) + Gcol M m (μ .Y) (tsum b μ) k) := by
  rw [Wt_R_mul]
  simp only [Wt_shift_shift]
  rw [Wt_phiM_S0 μ M hj (by omega), Wt_phiM_S0 μ M hj (by omega), Wt_phiM_S0 μ M hj (by omega),
    Wt_phiM_S0 μ M hj (by omega)]
  unfold Gcol
  rw [show k + (m + 1) = k + m + 1 by ring, add_zero]
  ring

theorem kpr_cases (β : ℕ) : kpr β = 1 ∨ kpr β = 2 := by
  unfold kpr; split_ifs <;> simp

/-- Lemma 2.4 (a) in the form used here: `𝔤p ∣ d²` and `𝔤p ∣ 3d` -/
theorem gg_dvd_pd {b k' : ℕ} (hb : 3 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    gg b k' * (b - 1) ∣ dd b ^ 2 ∧ gg b k' * (b - 1) ∣ 3 * dd b := by
  obtain ⟨hD1, _⟩ := dd_sq_facts hb
  have hg1 : gg b k' ∣ 3 * k' := Nat.gcd_dvd_left _ _
  have hg2 : gg b k' ∣ dd b ^ 2 / (b - 1) := Nat.gcd_dvd_right _ _
  refine ⟨?_, ?_⟩
  · rw [← hD1]; exact Nat.mul_dvd_mul_right hg2 _
  · have hg6 : gg b k' ∣ 6 := hg1.trans (by rcases hk with rfl | rfl <;> norm_num)
    have hg0 : 0 < gg b k' := Nat.pos_of_dvd_of_pos hg6 (by norm_num)
    have hgle : gg b k' ≤ 6 := Nat.le_of_dvd (by norm_num) hg6
    unfold dd at hg2 ⊢
    split_ifs with h
    · rw [if_pos' h] at hg2
      have h1 : (b - 1) ^ 2 / (b - 1) = b - 1 := by rw [pow_two, Nat.mul_div_cancel _ (by omega)]
      rw [h1] at hg2
      -- `g` divides the odd `p` and `6`, so `g ∣ 3`
      have hg3 : gg b k' ∣ 3 := by
        interval_cases h' : gg b k' <;> first | norm_num | (exfalso; omega) | skip
        · obtain ⟨t, ht⟩ := hg2; omega
        · obtain ⟨t, ht⟩ := hg2; omega
        · omega
        · omega
      rw [mul_comm 3, mul_comm (gg b k')]; exact Nat.mul_dvd_mul_left _ hg3
    · rw [show 3 * (2 * (b - 1)) = 6 * (b - 1) by ring]
      exact Nat.mul_dvd_mul_right hg6 _

/-- the upper mass of `n₀³` in a bulk cube column (PROOF Lemma 3.3 (b), Lemma 3.5 (b)) -/
theorem cube_mass {m : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (M : Macro b) (μ : Var b ns →₀ ℕ) (hbulk : BulkCu m (μ .Y)) :
    Wt (phiM m 3 μ) (n0poly (ns := ns) b m M ^ 3)
      = 3 * ((dd b : ℚ)⁻¹ * (dd b : ℚ)⁻¹) * (kpr (μ .Y / m) : ℚ)
          * (cst M (μ .Y % m - 1) (stateOf μ) - cst M (μ .Y % m) (stateOf μ))
        + 3 * (dd b : ℚ)⁻¹ * (Wt (fun s => phiM m 3 μ (eY (m + 1) + s)) (S0 (ns := ns) b m M ^ 2)
            + Wt (fun s => phiM m 3 μ (eY 1 + s)) (S0 b m M ^ 2)
            - Wt (fun s => phiM m 3 μ (eY m + s)) (S0 b m M ^ 2)
            - Wt (fun s => phiM m 3 μ (eY 0 + s)) (S0 b m M ^ 2))
        + Wt (phiM m 3 μ) (S0 (ns := ns) b m M ^ 3) := by
  have hcu : n0poly (ns := ns) b m M ^ 3 = Rpoly b m * (Rpoly b m * (Rpoly b m * 1))
      + 3 * (Rpoly b m * (Rpoly b m * S0 b m M)) + 3 * (Rpoly b m * S0 b m M ^ 2) + S0 b m M ^ 3 := by
    rw [n0poly_eq]; ring
  obtain ⟨hr1, hr2, hq, _⟩ := hbulk
  have hdm := Nat.div_add_mod (μ .Y) m
  set a := μ .Y with ha
  set q := a / m
  set r := a % m
  have hl := lt_stateOf_iff μ
  rw [hcu, Wt_add, Wt_add, Wt_add, Wt_ofNat_mul, Wt_ofNat_mul]
  have hRRR : Wt (phiM m 3 μ) (Rpoly (ns := ns) b m * (Rpoly b m * (Rpoly b m * 1))) = 0 := by
    simp only [Wt_R_mul, Wt_one, add_zero, eY_add_eY]
    simp (disch := omega) only [phiM_eY]
    rw [← ha]
    interval_cases q <;> simp (disch := omega) only [if_pos', if_neg'] <;> ring
  have hRRS : Wt (phiM m 3 μ) (Rpoly (ns := ns) b m * (Rpoly b m * S0 b m M))
      = (dd b : ℚ)⁻¹ * (dd b : ℚ)⁻¹ * (kpr q : ℚ) * (cst M (r - 1) (stateOf μ) - cst M r (stateOf μ)) := by
    rw [Wt_R_mul]
    rw [Wt_shift_RS0 m 3 (m + 1) M μ (by norm_num) (by omega), Wt_shift_RS0 m 3 1 M μ (by norm_num) (by omega),
      Wt_shift_RS0 m 3 m M μ (by norm_num) (by omega), Wt_shift_RS0 m 3 0 M μ (by norm_num) (by omega)]
    rw [← ha, show m + 1 + m = 2 * m + 1 by ring, show 1 + m = m + 1 by ring, show m + m = 2 * m by ring,
      zero_add]
    interval_cases q
    · rw [Gcol_zero_lt M m _ _ (2 * m + 1) (by omega), Gcol_zero_lt M m _ _ (m + 1) (by omega),
        Gcol_zero_lt M m _ _ (2 * m) (by omega), Gcol_zero_lt M m _ _ m (by omega),
        Gcol_mid M m _ _ 1 (stateOf μ) (by omega) (by omega) hl,
        Gcol_mid M m _ _ 0 (stateOf μ) (by omega) (by omega) hl,
        show a - 1 = r - 1 by omega, show a - 0 = r by omega]
      simp [kpr]; ring
    · rw [Gcol_zero_lt M m _ _ (2 * m + 1) (by omega), Gcol_zero_ge M m _ _ 1 (by omega),
        Gcol_zero_lt M m _ _ (2 * m) (by omega), Gcol_zero_ge M m _ _ 0 (by omega),
        Gcol_mid M m _ _ (m + 1) (stateOf μ) (by omega) (by omega) hl,
        Gcol_mid M m _ _ m (stateOf μ) (by omega) (by omega) hl,
        show a - (m + 1) = r - 1 by omega, show a - m = r by omega]
      simp [kpr]; ring
    · rw [Gcol_mid M m _ _ (2 * m + 1) (stateOf μ) (by omega) (by omega) hl, Gcol_zero_ge M m _ _ 1 (by omega),
        Gcol_mid M m _ _ (2 * m) (stateOf μ) (by omega) (by omega) hl, Gcol_zero_ge M m _ _ 0 (by omega),
        Gcol_zero_ge M m _ _ (m + 1) (by omega), Gcol_zero_ge M m _ _ m (by omega),
        show a - (2 * m + 1) = r - 1 by omega, show a - 2 * m = r by omega]
      simp [kpr]; ring
  rw [hRRR, hRRS, Wt_R_mul]
  ring

end Cube

/-- **Lemma 3.5 (a)** (via Lemma 3.3 (a)): the square's upper fraction in a bulk column is `[(2p/d)c_i]_p / p` -/
theorem upF_sq {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (M : Macro b) {μ : Var b ns →₀ ℕ}
    (hμ : μ ∈ macroSet b ns m 2) (hbulk : BulkSq m (μ .Y)) :
    upF b m M 2 μ = (dd b ^ 2 / (b - 1)) *
      ((((twoP b : ℤ) * cst M (μ .Y % m) (stateOf μ)) % ((b : ℤ) - 1)).toNat) := by
  have hb3 : 3 ≤ b := by omega
  obtain ⟨hD1, hD2⟩ := dd_sq_facts hb3
  have hd := dd_pos hb3
  obtain ⟨z, hz⟩ := Wt_int (phiM_int m 2 μ) ((isIntP_S0 (ns := ns) m M).pow 2)
  set c := cst M (μ .Y % m) (stateOf μ)
  unfold upF
  set N := ∑ μ' ∈ (macroSet b ns m 2).filter (fun μ' => flt μ μ'),
    ⌊(dd b : ℚ) ^ 2 * (n0poly (ns := ns) b m M ^ 2).coeff μ'⌋ with hNdef
  have hNq := upF_num (ns := ns) hb3 m 2 M μ
  rw [← hNdef, sq_mass hb hm M μ hbulk, hz] at hNq
  have hN : N = 2 * (dd b : ℤ) * c + (dd b : ℤ) ^ 2 * z := by
    have hd0 := dd_ne_zero hb3
    have : (N : ℚ) = ((2 * (dd b : ℤ) * c + (dd b : ℤ) ^ 2 * z : ℤ) : ℚ) := by
      rw [hNq]; push_cast; field_simp; rfl
    exact_mod_cast this
  set D := dd b ^ 2 / (b - 1)
  have hp : ((b : ℤ) - 1) = ((b - 1 : ℕ) : ℤ) := by push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
  have hDpos : (0 : ℤ) < D := by
    have : 0 < D * (b - 1) := by rw [hD1]; positivity
    exact_mod_cast Nat.pos_of_mul_pos_right this
  have hkey : N % (dd b : ℤ) ^ 2 = (D : ℤ) * (((twoP b : ℤ) * c) % ((b : ℤ) - 1)) := by
    rw [hN, Int.add_mul_emod_self_left, hp, ← Int.mul_emod_mul_of_pos _ _ hDpos, ← mul_assoc]
    have e1 : (D : ℤ) * (twoP b : ℤ) = 2 * (dd b : ℤ) := by exact_mod_cast hD2
    have e2 : (D : ℤ) * ((b - 1 : ℕ) : ℤ) = (dd b : ℤ) ^ 2 := by exact_mod_cast hD1
    rw [e1, e2]
  have hx : 0 ≤ ((twoP b : ℤ) * c) % ((b : ℤ) - 1) := Int.emod_nonneg _ (by rw [hp]; omega)
  rw [hkey]
  zify
  rw [Int.toNat_of_nonneg (mul_nonneg (by positivity) hx), Int.toNat_of_nonneg hx]


/-- the four shifted upper masses of `S₀²` in the cube (the `3RS₀²` term) -/
noncomputable def W1c {b ns : ℕ} (m : ℕ) (M : Macro b) (μ : Var b ns →₀ ℕ) : ℚ :=
  Wt (fun s => phiM m 3 μ (eY (m + 1) + s)) (S0 (ns := ns) b m M ^ 2)
    + Wt (fun s => phiM m 3 μ (eY 1 + s)) (S0 b m M ^ 2)
    - Wt (fun s => phiM m 3 μ (eY m + s)) (S0 b m M ^ 2)
    - Wt (fun s => phiM m 3 μ (eY 0 + s)) (S0 b m M ^ 2)

/-- the cube's bulk numerator: `upF = d·[3k′δ + 3d z + d² w]_{d²}` with `z = W1c`, `w = 𝔐(S₀³)` -/
theorem upF_cu_core {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (M : Macro b) {μ : Var b ns →₀ ℕ}
    (hbulk : BulkCu m (μ .Y)) : ∃ z w : ℤ, (z : ℚ) = W1c m M μ ∧
      (w : ℚ) = Wt (phiM m 3 μ) (S0 (ns := ns) b m M ^ 3) ∧
      upF b m M 3 μ = dd b * ((3 * (kpr (μ .Y / m) : ℤ)
        * (cst M (μ .Y % m - 1) (stateOf μ) - cst M (μ .Y % m) (stateOf μ))
        + 3 * (dd b : ℤ) * z + (dd b : ℤ) ^ 2 * w) % (dd b : ℤ) ^ 2).toNat := by
  have hb3 : 3 ≤ b := by omega
  have hd := dd_pos hb3
  have hd0 := dd_ne_zero hb3
  have hφ : ∀ k, ∀ s, ∃ z : ℤ, (fun s => phiM m 3 μ (eY k + s)) s = z := fun k s => phiM_int m 3 μ _
  have hS2 := (isIntP_S0 (ns := ns) m M).pow 2
  obtain ⟨z1, hz1⟩ := Wt_int (hφ (m + 1)) hS2
  obtain ⟨z2, hz2⟩ := Wt_int (hφ 1) hS2
  obtain ⟨z3, hz3⟩ := Wt_int (hφ m) hS2
  obtain ⟨z4, hz4⟩ := Wt_int (hφ 0) hS2
  obtain ⟨w, hw⟩ := Wt_int (phiM_int m 3 μ) ((isIntP_S0 (ns := ns) m M).pow 3)
  set δ := cst M (μ .Y % m - 1) (stateOf μ) - cst M (μ .Y % m) (stateOf μ)
  set k' := kpr (μ .Y / m)
  set X : ℤ := 3 * (k' : ℤ) * δ + 3 * (dd b : ℤ) * (z1 + z2 - z3 - z4) + (dd b : ℤ) ^ 2 * w
  unfold upF
  set N := ∑ μ' ∈ (macroSet b ns m 3).filter (fun μ' => flt μ μ'),
    ⌊(dd b : ℚ) ^ 3 * (n0poly (ns := ns) b m M ^ 3).coeff μ'⌋ with hNdef
  have hNq := upF_num (ns := ns) hb3 m 3 M μ
  rw [← hNdef, cube_mass hb hm M μ hbulk, hz1, hz2, hz3, hz4, hw] at hNq
  have hN : N = (dd b : ℤ) * X := by
    have : (N : ℚ) = (((dd b : ℤ) * X : ℤ) : ℚ) := by
      rw [hNq]; simp only [X, δ, k']; push_cast; field_simp
    exact_mod_cast this
  have hdz : (0 : ℤ) < dd b := by exact_mod_cast hd
  have hmod : N % (dd b : ℤ) ^ 3 = (dd b : ℤ) * (X % (dd b : ℤ) ^ 2) := by
    rw [hN, show (dd b : ℤ) ^ 3 = dd b * dd b ^ 2 by ring, Int.mul_emod_mul_of_pos _ _ hdz]
  have hX0 : 0 ≤ X % (dd b : ℤ) ^ 2 := Int.emod_nonneg _ (by positivity)
  have hXlt : X % (dd b : ℤ) ^ 2 < (dd b : ℤ) ^ 2 := Int.emod_lt_of_pos _ (by positivity)
  have hup : ((N % (dd b : ℤ) ^ 3).toNat) = dd b * (X % (dd b : ℤ) ^ 2).toNat := by
    rw [hmod]; zify; rw [Int.toNat_of_nonneg (mul_nonneg hdz.le hX0), Int.toNat_of_nonneg hX0]
  refine ⟨z1 + z2 - z3 - z4, w, ?_, hw.symm, hup⟩
  unfold W1c; rw [hz1, hz2, hz3, hz4]; push_cast; ring

/-- **Lemma 3.5 (b)** (via Lemma 3.3 (b)): the cube's upper fraction in a bulk column is `ξ/d²`,
`ξ ∈ 𝒦_{k′_β}(δ_i)` -/
theorem upF_cu {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (M : Macro b) {μ : Var b ns →₀ ℕ}
    (hμ : μ ∈ macroSet b ns m 3) (hbulk : BulkCu m (μ .Y)) :
    dd b ∣ upF b m M 3 μ ∧
      upF b m M 3 μ / dd b ∈ Kset b (kpr (μ .Y / m))
        (((cst M (μ .Y % m - 1) (stateOf μ) - cst M (μ .Y % m) (stateOf μ)) % ((b : ℤ) - 1)).toNat) := by
  have hb3 : 3 ≤ b := by omega
  have hd := dd_pos hb3
  obtain ⟨z, w, -, -, hup⟩ := upF_cu_core hb hm M hbulk
  set δ := cst M (μ .Y % m - 1) (stateOf μ) - cst M (μ .Y % m) (stateOf μ)
  set k' := kpr (μ .Y / m)
  set X : ℤ := 3 * (k' : ℤ) * δ + 3 * (dd b : ℤ) * z + (dd b : ℤ) ^ 2 * w
  have hdz : (0 : ℤ) < dd b := by exact_mod_cast hd
  have hX0 : 0 ≤ X % (dd b : ℤ) ^ 2 := Int.emod_nonneg _ (by positivity)
  have hXlt : X % (dd b : ℤ) ^ 2 < (dd b : ℤ) ^ 2 := Int.emod_lt_of_pos _ (by positivity)
  rw [hup]
  refine ⟨dvd_mul_right _ _, ?_⟩
  rw [Nat.mul_div_cancel_left _ hd]
  unfold Kset
  rw [Finset.mem_filter, Finset.mem_range]
  obtain ⟨hg1, hg2⟩ := gg_dvd_pd (k' := k') hb3 (kpr_cases _)
  have hp : ((b : ℤ) - 1) = ((b - 1 : ℕ) : ℤ) := by push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
  have hp0 : (0 : ℤ) < ((b - 1 : ℕ) : ℤ) := by exact_mod_cast (by omega : 0 < b - 1)
  constructor
  · zify; rw [Int.toNat_of_nonneg hX0]; exact_mod_cast hXlt
  · zify
    rw [Int.toNat_of_nonneg hX0, Int.toNat_of_nonneg (Int.emod_nonneg _ (by rw [hp]; omega))]
    set G : ℤ := (gg b k' : ℤ) * ((b - 1 : ℕ) : ℤ)
    have hG1 : G ∣ (dd b : ℤ) ^ 2 := by simp only [G]; exact_mod_cast hg1
    have hG2 : G ∣ 3 * (dd b : ℤ) := by simp only [G]; exact_mod_cast hg2
    have hG3 : G ∣ 3 * (k' : ℤ) * ((b - 1 : ℕ) : ℤ) := by
      simp only [G]; exact mul_dvd_mul (by exact_mod_cast (Nat.gcd_dvd_left _ _ : gg b k' ∣ 3 * k')) dvd_rfl
    rw [Int.emod_emod_of_dvd _ hG1, hp]
    apply Int.ModEq.eq
    rw [Int.modEq_iff_dvd]
    have e : 3 * (k' : ℤ) * (δ % ((b - 1 : ℕ) : ℤ)) - X
        = -(3 * (k' : ℤ) * ((b - 1 : ℕ) : ℤ)) * (δ / ((b - 1 : ℕ) : ℤ))
          - z * (3 * (dd b : ℤ)) - w * (dd b : ℤ) ^ 2 := by
      simp only [X]; rw [Int.emod_def]; ring
    rw [e]
    exact ((dvd_mul_of_dvd_left (dvd_neg.mpr hG3) _).sub (dvd_mul_of_dvd_right hG2 _)).sub
      (dvd_mul_of_dvd_right hG1 _)

/-! ### Lifts (PROOF Lemma 3.8) -/

section Lift

variable {b ns : ℕ}

theorem cst_macroOf_lift (a : Strs) (L : ℕ → ℕ) (Hc i l : ℕ) :
    cst (macroOf b a L Hc) i l = cst (macroOf b a 0 Hc) i l + ((b : ℤ) - 1) * L i := by
  unfold cst macroOf; simp; ring

/-- `T = Σ L_i B^i` -/
noncomputable def Tlift (b m : ℕ) (L : ℕ → ℕ) : MvPolynomial (Var b ns) ℚ := ∑ i ∈ range m, C (L i : ℚ) * X .Y ^ i

theorem S0_lift (m : ℕ) (a : Strs) (L : ℕ → ℕ) (Hc : ℕ) :
    S0 (ns := ns) b m (macroOf b a L Hc) = S0 b m (macroOf b a 0 Hc) + C ((b : ℚ) - 1) * Tlift b m L := by
  unfold S0 Cpoly Tlift
  rw [Finset.mul_sum, add_right_comm _ (C ((macroOf b a 0 Hc).Hc : ℚ) * _), ← Finset.sum_add_distrib]
  congr 1
  refine Finset.sum_congr rfl (fun i _ => ?_)
  simp only [macroOf]
  push_cast
  simp only [map_add, map_mul, map_sub, map_natCast, map_one, map_ofNat, Pi.zero_apply, Nat.cast_zero,
    mul_zero, add_zero]
  ring

theorem dd_twoP {b : ℕ} (hb : 3 ≤ b) : dd b * twoP b = 2 * (b - 1) := by
  unfold twoP dd; split_ifs
  · rw [Nat.mul_div_cancel' (dvd_mul_left _ _)]
  · rw [Nat.div_self (by omega)]; ring

theorem dd_dvd_psq {b : ℕ} (hb : 3 ≤ b) : dd b ∣ (b - 1) ^ 2 := by
  unfold dd; split_ifs with h
  · exact dvd_pow_self _ (by norm_num)
  · obtain ⟨t, ht⟩ : 2 ∣ b - 1 := by omega
    exact ⟨t, by rw [ht]; ring⟩

theorem dd_sq_dvd_12 {b : ℕ} (hb : 3 ≤ b) : (dd b : ℤ) ^ 2 ∣ 12 * ((b : ℤ) - 1) ^ 2 := by
  have hp : ((b : ℤ) - 1) = ((b - 1 : ℕ) : ℤ) := by push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
  rw [hp]
  have : dd b ^ 2 ∣ 12 * (b - 1) ^ 2 := by
    unfold dd; split_ifs
    · exact dvd_mul_left _ _
    · exact ⟨3, by ring⟩
  exact_mod_cast this

/-- the square of the lifted `S₀` differs by `d·Q`, `Q` integral -/
theorem S0_lift_sq (hb : 3 ≤ b) (m : ℕ) (a : Strs) (L : ℕ → ℕ) (Hc : ℕ) :
    ∃ Q : MvPolynomial (Var b ns) ℚ, IsIntP Q ∧
      S0 (ns := ns) b m (macroOf b a L Hc) ^ 2 - S0 b m (macroOf b a 0 Hc) ^ 2 = C (dd b : ℚ) * Q := by
  set S := S0 (ns := ns) b m (macroOf b a 0 Hc)
  set T := Tlift (ns := ns) b m L
  set e := (b - 1) ^ 2 / dd b
  have h1 : (2 : MvPolynomial (Var b ns) ℚ) * C ((b : ℚ) - 1) = C (dd b : ℚ) * C (twoP b : ℚ) := by
    have := dd_twoP hb
    have hc : ((dd b * twoP b : ℕ) : ℚ) = ((2 * (b - 1) : ℕ) : ℚ) := by rw [this]
    push_cast [Nat.cast_sub (by omega : 1 ≤ b)] at hc
    rw [← map_ofNat (C : ℚ →+* MvPolynomial (Var b ns) ℚ) 2, ← map_mul, ← map_mul, hc]
  have h2 : C ((b : ℚ) - 1) * C ((b : ℚ) - 1) = (C (dd b : ℚ) * C (e : ℚ) : MvPolynomial (Var b ns) ℚ) := by
    have := Nat.mul_div_cancel' (dd_dvd_psq hb)
    have hc : ((dd b * e : ℕ) : ℚ) = (((b - 1) ^ 2 : ℕ) : ℚ) := by rw [this]
    push_cast [Nat.cast_sub (by omega : 1 ≤ b)] at hc
    rw [← map_mul, ← map_mul, hc, pow_two]
  have hT : IsIntP T := IsIntP.sum _ (fun i _ => by
    have : (C (L i : ℚ) : MvPolynomial (Var b ns) ℚ) = C ((L i : ℤ) : ℚ) := by simp
    rw [this]; exact (isIntP_C _).mul ((isIntP_X _).pow _))
  refine ⟨C (twoP b : ℚ) * (S * T) + C (e : ℚ) * T ^ 2, ?_, ?_⟩
  · have e1 : (C (twoP b : ℚ) : MvPolynomial (Var b ns) ℚ) = C ((twoP b : ℤ) : ℚ) := by simp
    have e2 : (C (e : ℚ) : MvPolynomial (Var b ns) ℚ) = C ((e : ℤ) : ℚ) := by simp
    rw [e1, e2]
    exact ((isIntP_C _).mul ((isIntP_S0 m _).mul hT)).add ((isIntP_C _).mul (hT.pow 2))
  · rw [S0_lift]
    linear_combination (S * T) * h1 + T ^ 2 * h2

end Lift

/-! ### Coefficients of `n₀²` in bulk columns (PROOF Lemma 3.6) -/

section Coeff

variable {b ns : ℕ}

/-- the point weight at `μ` -/
noncomputable def ind1 (μ s : Var b ns →₀ ℕ) : ℚ := if s = μ then 1 else 0

theorem ind1_nonneg (μ s : Var b ns →₀ ℕ) : 0 ≤ ind1 μ s := by unfold ind1; split_ifs <;> norm_num

theorem coeff_eq_Wt (f : MvPolynomial (Var b ns) ℚ) (μ : Var b ns →₀ ℕ) : f.coeff μ = Wt (ind1 μ) f := by
  classical
  rw [Wt_eq_sum (T := f.support ∪ {μ}) Finset.subset_union_left, Finset.sum_eq_single μ]
  · simp [ind1]
  · intro s _ hs; simp [ind1, hs]
  · intro h; exact absurd (Finset.mem_union_right _ (Finset.mem_singleton_self μ)) h

@[simp] theorem zdeg_eY (k : ℕ) : zdeg (eY (b := b) (ns := ns) k) = 0 := by simp [zdeg]

@[simp] theorem zdeg_eZ (j : Fin b) : zdeg (eZ (ns := ns) j) = 1 := by
  unfold zdeg; simp [eZ_apply_Z]

theorem ind1_zdeg {μ s : Var b ns →₀ ℕ} (h : zdeg s ≠ zdeg μ) : ind1 μ s = 0 := by
  unfold ind1; rw [if_neg']; intro hs; exact h (by rw [hs])

theorem eY_inj {K a : ℕ} : eY (b := b) (ns := ns) K = eY a ↔ K = a := by
  constructor
  · intro h; have := congrArg (fun s : Var b ns →₀ ℕ => s .Y) h; simpa using this
  · rintro rfl; rfl

theorem eYZ_inj {K a : ℕ} {j j0 : Fin b} : eY (b := b) (ns := ns) K + eZ j = eY a + eZ j0 ↔ K = a ∧ j = j0 := by
  constructor
  · intro h
    have h1 := congrArg (fun s : Var b ns →₀ ℕ => s .Y) h
    have h2 := congrArg (fun s : Var b ns →₀ ℕ => s (.Z j)) h
    simp at h1
    rcases eq_or_ne j j0 with hj | hj
    · exact ⟨h1, hj⟩
    · exfalso; simp [eZ_apply_Z, hj, Ne.symm hj] at h2
  · rintro ⟨rfl, rfl⟩; rfl

/-- the decomposition of `n₀²` used for its coefficients -/
theorem n0_sq_split (m : ℕ) (M : Macro b) : n0poly (ns := ns) b m M ^ 2
    = Rpoly b m * (Rpoly b m * 1) + 2 * (Rpoly b m * (P0 b m M * 1)) + 2 * (Rpoly b m * (P1 b m M * 1))
      + P0 b m M * (P0 b m M * 1) + 2 * (P0 b m M * (P1 b m M * 1)) + P1 b m M * (P1 b m M * 1) := by
  rw [n0poly_eq, S0_eq]; ring

theorem eY_add_eYZ (k i : ℕ) (j : Fin b) : eY (b := b) (ns := ns) k + (eY i + eZ j) = eY (k + i) + eZ j := by
  rw [← add_assoc, eY_add_eY]

theorem zA (m : ℕ) {μ : Var b ns →₀ ℕ} (h : zdeg μ ≠ 0) :
    Wt (ind1 μ) (Rpoly (ns := ns) b m * (Rpoly b m * 1)) = 0 := by
  simp only [Wt_R_mul, Wt_one, add_zero, eY_add_eY]
  simp (disch := (simp only [zdeg_eY]; omega)) only [ind1_zdeg]
  ring

theorem zB0 (m : ℕ) (M : Macro b) {μ : Var b ns →₀ ℕ} (h : zdeg μ ≠ 0) :
    Wt (ind1 μ) (Rpoly (ns := ns) b m * (P0 b m M * 1)) = 0 := by
  simp only [Wt_R_mul, Wt_P0_mul, Wt_one, add_zero, eY_add_eY]
  simp (disch := (simp only [zdeg_eY]; omega)) only [ind1_zdeg]
  simp

theorem zB1 (m : ℕ) (M : Macro b) {μ : Var b ns →₀ ℕ} (h : zdeg μ ≠ 1) :
    Wt (ind1 μ) (Rpoly (ns := ns) b m * (P1 b m M * 1)) = 0 := by
  simp only [Wt_R_mul, Wt_P1_mul, Wt_one, add_zero, eY_add_eYZ]
  simp (disch := (simp only [zdeg_add, zdeg_eY, zdeg_eZ]; omega)) only [ind1_zdeg]
  simp

theorem zC00 (m : ℕ) (M : Macro b) {μ : Var b ns →₀ ℕ} (h : zdeg μ ≠ 0) :
    Wt (ind1 μ) (P0 (ns := ns) b m M * (P0 b m M * 1)) = 0 := by
  simp only [Wt_P0_mul, Wt_one, add_zero, eY_add_eY]
  simp (disch := (simp only [zdeg_eY]; omega)) only [ind1_zdeg]
  simp

theorem zC01 (m : ℕ) (M : Macro b) {μ : Var b ns →₀ ℕ} (h : zdeg μ ≠ 1) :
    Wt (ind1 μ) (P0 (ns := ns) b m M * (P1 b m M * 1)) = 0 := by
  simp only [Wt_P0_mul, Wt_P1_mul, Wt_one, add_zero, eY_add_eYZ]
  simp (disch := (simp only [zdeg_add, zdeg_eY, zdeg_eZ]; omega)) only [ind1_zdeg]
  simp

theorem zC11 (m : ℕ) (M : Macro b) {μ : Var b ns →₀ ℕ} (h : zdeg μ ≠ 2) :
    Wt (ind1 μ) (P1 (ns := ns) b m M * (P1 b m M * 1)) = 0 := by
  simp only [Wt_P1_mul, Wt_one, add_zero]
  simp (disch := (simp only [zdeg_add, zdeg_eY, zdeg_eZ]; omega)) only [ind1_zdeg]
  simp

theorem ind1_eY (a K : ℕ) : ind1 (eY (b := b) (ns := ns) a) (eY K) = if K = a then 1 else 0 := by
  unfold ind1; simp only [eY_inj]

theorem ind1_eYZ (a K : ℕ) (j0 j : Fin b) :
    ind1 (eY (b := b) (ns := ns) a + eZ j0) (eY K + eZ j) = if K = a ∧ j = j0 then 1 else 0 := by
  unfold ind1; simp only [eYZ_inj]

theorem sum_shift (m k a : ℕ) (f : ℕ → ℚ) :
    ∑ i ∈ range m, f i * (if k + i = a then 1 else 0) = if k ≤ a ∧ a < k + m then f (a - k) else 0 := by
  split_ifs with h
  · rw [Finset.sum_eq_single (a - k)]
    · rw [if_pos' (by omega), mul_one]
    · intro i _ hi; rw [if_neg' (by omega), mul_zero]
    · intro hn; exact absurd (Finset.mem_range.mpr (by omega)) hn
  · refine Finset.sum_eq_zero (fun i hi => ?_)
    have := Finset.mem_range.mp hi
    rw [if_neg' (by omega), mul_zero]

theorem dd_ge {b : ℕ} (hb : 3 ≤ b) : (b : ℚ) - 1 ≤ dd b := by
  have : b - 1 ≤ dd b := by unfold dd; split_ifs <;> omega
  have h := (Nat.cast_le (α := ℚ)).mpr this
  push_cast [Nat.cast_sub (by omega : 1 ≤ b)] at h; exact h

theorem bA (m a : ℕ) (hm : 8 ≤ m) (hbulk : BulkSq m a) :
    0 ≤ Wt (ind1 (eY (b := b) (ns := ns) a)) (Rpoly b m * (Rpoly b m * 1)) := by
  have hd : (0 : ℚ) ≤ (dd b : ℚ)⁻¹ := by positivity
  simp only [Wt_R_mul, Wt_one, add_zero, eY_add_eY, ind1_eY]
  unfold BulkSq at hbulk
  rcases hbulk with h | h <;> by_cases h2 : a = 2 <;> by_cases h3 : a = m + 2 <;>
    simp (disch := omega) only [if_pos', if_neg'] <;> norm_num <;> positivity

/-- `E(k)` of the coefficient at `Y^a`: the part of `B^k P₀` there -/
theorem bB0 (m a : ℕ) (M : Macro b) (hm : 8 ≤ m) (hbulk : BulkSq m a) (Cmax : ℚ)
    (hC : ∀ i < m, 0 ≤ (M.C i : ℚ) ∧ (M.C i : ℚ) ≤ Cmax) :
    -(2 * (dd b : ℚ)⁻¹ * Cmax) ≤ Wt (ind1 (eY (b := b) (ns := ns) a)) (Rpoly b m * (P0 b m M * 1)) := by
  have hd : (0 : ℚ) ≤ (dd b : ℚ)⁻¹ := by positivity
  simp only [Wt_R_mul, Wt_P0_mul, Wt_one, add_zero, eY_add_eY, ind1_eY]
  have hE : ∀ k, 0 ≤ ∑ i ∈ range m, (M.C i : ℚ) * (if k + i = a then 1 else 0)
      + (M.Hc : ℚ) * (if k + (m + 1) = a then 1 else 0) := by
    intro k
    refine add_nonneg (Finset.sum_nonneg (fun i hi => mul_nonneg (hC i (Finset.mem_range.mp hi)).1
      (by split_ifs <;> norm_num))) (mul_nonneg (by positivity) (by split_ifs <;> norm_num))
  have hE' : ∀ k, k + (m + 1) ≠ a → ∑ i ∈ range m, (M.C i : ℚ) * (if k + i = a then 1 else 0)
      + (M.Hc : ℚ) * (if k + (m + 1) = a then 1 else 0) ≤ Cmax := by
    intro k hk
    rw [sum_shift, if_neg' hk, mul_zero, add_zero]
    have h0 : 0 ≤ Cmax := le_trans (hC 0 (by omega)).1 (hC 0 (by omega)).2
    split_ifs with h
    · exact (hC _ (by omega)).2
    · exact h0
  have h1 := hE (m + 1); have h2 := hE 1
  have h3 := hE' m (by unfold BulkSq at hbulk; omega)
  have h4 := hE' 0 (by unfold BulkSq at hbulk; omega)
  nlinarith

theorem bB1 (m a : ℕ) (M : Macro b) (j0 : Fin b) (Dmin : ℚ) (hDm : Dmin ≤ 0)
    (hD : ∀ i < m, ∀ j, Dmin ≤ (M.Dm i j : ℚ) ∧ (M.Dm i j : ℚ) ≤ 0) :
    Wt (ind1 (eY (b := b) (ns := ns) a + eZ j0)) (Rpoly b m * (P1 b m M * 1)) ≤ 2 * (dd b : ℚ)⁻¹ * (-Dmin) := by
  have hd : (0 : ℚ) ≤ (dd b : ℚ)⁻¹ := by positivity
  simp only [Wt_R_mul, Wt_P1_mul, Wt_one, add_zero, eY_add_eYZ, ind1_eYZ]
  have hF : ∀ k, ∑ i ∈ range m, ∑ j : Fin b, (M.Dm i j : ℚ) * (if k + i = a ∧ j = j0 then 1 else 0)
      = ∑ i ∈ range m, (M.Dm i j0 : ℚ) * (if k + i = a then 1 else 0) := by
    intro k
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [Finset.sum_eq_single j0 (fun j _ hj => by simp [hj]) (by simp)]
    simp
  simp only [hF, sum_shift m _ a (fun i => (M.Dm i j0 : ℚ))]
  have hle : ∀ k, (if k ≤ a ∧ a < k + m then (M.Dm (a - k) j0 : ℚ) else 0) ≤ 0 := by
    intro k; split_ifs with h
    · exact (hD _ (by omega) j0).2
    · rfl
  have hge : ∀ k, Dmin ≤ (if k ≤ a ∧ a < k + m then (M.Dm (a - k) j0 : ℚ) else 0) := by
    intro k; split_ifs with h
    · exact (hD _ (by omega) j0).1
    · exact hDm
  have h1 := hle (m + 1); have h2 := hle 1; have h3 := hge m; have h4 := hge 0
  nlinarith

theorem bC00 (m a : ℕ) (M : Macro b) (i1 i2 : ℕ) (h1 : i1 < m) (h2 : i2 < m) (ha : i1 + i2 = a)
    (hC : ∀ i < m, 0 ≤ (M.C i : ℚ)) :
    (M.C i1 : ℚ) * M.C i2 ≤ Wt (ind1 (eY (b := b) (ns := ns) a)) (P0 b m M * (P0 b m M * 1)) := by
  simp only [Wt_P0_mul, Wt_one, add_zero, eY_add_eY, ind1_eY]
  have hH : (0 : ℚ) ≤ M.Hc := by positivity
  have hI : ∀ (p : Prop) [Decidable p], (0 : ℚ) ≤ if p then 1 else 0 := fun p _ => by split_ifs <;> norm_num
  have inner : ∀ i, 0 ≤ ∑ i' ∈ range m, (M.C i' : ℚ) * (if i + i' = a then 1 else 0)
      + (M.Hc : ℚ) * (if i + (m + 1) = a then 1 else 0) := fun i =>
    add_nonneg (Finset.sum_nonneg (fun i' hi' => mul_nonneg (hC i' (Finset.mem_range.mp hi')) (hI _)))
      (mul_nonneg hH (hI _))
  have hin : (M.C i2 : ℚ) ≤ ∑ i' ∈ range m, (M.C i' : ℚ) * (if i1 + i' = a then 1 else 0)
      + (M.Hc : ℚ) * (if i1 + (m + 1) = a then 1 else 0) := by
    have := Finset.single_le_sum (f := fun i' => (M.C i' : ℚ) * (if i1 + i' = a then 1 else 0))
      (fun i' hi' => mul_nonneg (hC i' (Finset.mem_range.mp hi')) (hI _)) (Finset.mem_range.mpr h2)
    simp only [if_pos' ha, mul_one] at this
    linarith [mul_nonneg hH (hI (i1 + (m + 1) = a))]
  have hout := Finset.single_le_sum (f := fun i => (M.C i : ℚ) * (∑ i' ∈ range m, (M.C i' : ℚ)
      * (if i + i' = a then 1 else 0) + (M.Hc : ℚ) * (if i + (m + 1) = a then 1 else 0)))
    (fun i hi => mul_nonneg (hC i (Finset.mem_range.mp hi)) (inner i)) (Finset.mem_range.mpr h1)
  have hlast : 0 ≤ (M.Hc : ℚ) * (∑ i' ∈ range m, (M.C i' : ℚ) * (if m + 1 + i' = a then 1 else 0)
      + (M.Hc : ℚ) * (if m + 1 + (m + 1) = a then 1 else 0)) := mul_nonneg hH (inner (m + 1))
  have hmul : (M.C i1 : ℚ) * M.C i2 ≤ (M.C i1 : ℚ) * (∑ i' ∈ range m, (M.C i' : ℚ)
      * (if i1 + i' = a then 1 else 0) + (M.Hc : ℚ) * (if i1 + (m + 1) = a then 1 else 0)) :=
    mul_le_mul_of_nonneg_left hin (hC i1 h1)
  linarith

theorem sum_le_single_of_nonpos {ι : Type*} (s : Finset ι) (f : ι → ℚ) (h : ∀ i ∈ s, f i ≤ 0) {a : ι}
    (ha : a ∈ s) : ∑ i ∈ s, f i ≤ f a := by
  have := Finset.single_le_sum (f := fun i => -f i) (fun i hi => by linarith [h i hi]) ha
  simp only [Finset.sum_neg_distrib] at this; linarith

theorem bC01 (m a : ℕ) (M : Macro b) (j0 : Fin b) (i1 i2 : ℕ) (h1 : i1 < m) (h2 : i2 < m) (ha : i1 + i2 = a)
    (hC : ∀ i < m, 0 ≤ (M.C i : ℚ)) (hD : ∀ i < m, ∀ j, (M.Dm i j : ℚ) ≤ 0) :
    Wt (ind1 (eY (b := b) (ns := ns) a + eZ j0)) (P0 b m M * (P1 b m M * 1)) ≤ (M.C i1 : ℚ) * M.Dm i2 j0 := by
  simp only [Wt_P0_mul, Wt_P1_mul, Wt_one, add_zero, eY_add_eYZ, ind1_eYZ]
  have hH : (0 : ℚ) ≤ M.Hc := by positivity
  have hI : ∀ (p : Prop) [Decidable p], (0 : ℚ) ≤ if p then 1 else 0 := fun p _ => by split_ifs <;> norm_num
  have inner : ∀ k, ∑ i' ∈ range m, ∑ j : Fin b, (M.Dm i' j : ℚ) * (if k + i' = a ∧ j = j0 then 1 else 0) ≤ 0 :=
    fun k => Finset.sum_nonpos (fun i' hi' => Finset.sum_nonpos (fun j _ =>
      mul_nonpos_of_nonpos_of_nonneg (hD i' (Finset.mem_range.mp hi') j) (hI _)))
  have hin : ∑ i' ∈ range m, ∑ j : Fin b, (M.Dm i' j : ℚ) * (if i1 + i' = a ∧ j = j0 then 1 else 0)
      ≤ M.Dm i2 j0 := by
    refine le_trans (sum_le_single_of_nonpos _ _ (fun i' hi' => Finset.sum_nonpos (fun j _ =>
      mul_nonpos_of_nonpos_of_nonneg (hD i' (Finset.mem_range.mp hi') j) (hI _))) (Finset.mem_range.mpr h2)) ?_
    refine le_trans (sum_le_single_of_nonpos _ _ (fun j _ =>
      mul_nonpos_of_nonpos_of_nonneg (hD i2 h2 j) (hI _)) (Finset.mem_univ j0)) ?_
    rw [if_pos' ⟨ha, rfl⟩, mul_one]
  have hout := sum_le_single_of_nonpos (range m) (fun i => (M.C i : ℚ) * ∑ i' ∈ range m, ∑ j : Fin b,
      (M.Dm i' j : ℚ) * (if i + i' = a ∧ j = j0 then 1 else 0))
    (fun i hi => mul_nonpos_of_nonneg_of_nonpos (hC i (Finset.mem_range.mp hi)) (inner i))
    (Finset.mem_range.mpr h1)
  have hmul := mul_le_mul_of_nonneg_left hin (hC i1 h1)
  have hlast := mul_nonpos_of_nonneg_of_nonpos hH (inner (m + 1))
  linarith

theorem bC11 (m a : ℕ) (M : Macro b) (j0 l0 : Fin b) (i1 i2 : ℕ) (h1 : i1 < m) (h2 : i2 < m)
    (ha : i1 + i2 = a) (hD : ∀ i < m, ∀ j, (M.Dm i j : ℚ) ≤ 0) :
    (M.Dm i1 j0 : ℚ) * M.Dm i2 l0
      ≤ Wt (ind1 (eY (b := b) (ns := ns) a + eZ j0 + eZ l0)) (P1 b m M * (P1 b m M * 1)) := by
  simp only [Wt_P1_mul, Wt_one, add_zero]
  have hI : ∀ s, (0 : ℚ) ≤ ind1 (eY (b := b) (ns := ns) a + eZ j0 + eZ l0) s := ind1_nonneg _
  set μ := eY (b := b) (ns := ns) a + eZ j0 + eZ l0
  have inner : ∀ i (j : Fin b), ∑ i' ∈ range m, ∑ j' : Fin b, (M.Dm i' j' : ℚ) * ind1 μ (eY i + eZ j + (eY i' + eZ j'))
      ≤ 0 := fun i j => Finset.sum_nonpos (fun i' hi' => Finset.sum_nonpos (fun j' _ =>
      mul_nonpos_of_nonpos_of_nonneg (hD i' (Finset.mem_range.mp hi') j') (hI _)))
  have hw : eY (b := b) (ns := ns) i1 + eZ j0 + (eY i2 + eZ l0) = μ := by
    simp only [μ]; rw [← ha, ← eY_add_eY]; abel
  have hin : ∑ i' ∈ range m, ∑ j' : Fin b, (M.Dm i' j' : ℚ) * ind1 μ (eY i1 + eZ j0 + (eY i' + eZ j'))
      ≤ M.Dm i2 l0 := by
    refine le_trans (sum_le_single_of_nonpos _ _ (fun i' hi' => Finset.sum_nonpos (fun j _ =>
      mul_nonpos_of_nonpos_of_nonneg (hD i' (Finset.mem_range.mp hi') j) (hI _))) (Finset.mem_range.mpr h2)) ?_
    refine le_trans (sum_le_single_of_nonpos _ _ (fun j _ =>
      mul_nonpos_of_nonpos_of_nonneg (hD i2 h2 j) (hI _)) (Finset.mem_univ l0)) ?_
    rw [hw]; simp [ind1]
  have hterm := mul_le_mul_of_nonpos_left hin (hD i1 h1 j0)
  have hj := Finset.single_le_sum (f := fun j => (M.Dm i1 j : ℚ) * ∑ i' ∈ range m, ∑ j' : Fin b,
      (M.Dm i' j' : ℚ) * ind1 μ (eY i1 + eZ j + (eY i' + eZ j')))
    (fun j _ => mul_nonneg_of_nonpos_of_nonpos (hD i1 h1 j) (inner i1 j)) (Finset.mem_univ j0)
  have hi := Finset.single_le_sum (f := fun i => ∑ j : Fin b, (M.Dm i j : ℚ) * ∑ i' ∈ range m, ∑ j' : Fin b,
      (M.Dm i' j' : ℚ) * ind1 μ (eY i + eZ j + (eY i' + eZ j')))
    (fun i hi => Finset.sum_nonneg (fun j _ => mul_nonneg_of_nonpos_of_nonpos
      (hD i (Finset.mem_range.mp hi) j) (inner i j))) (Finset.mem_range.mpr h1)
  simp only [Finset.mul_sum] at hj hi ⊢
  simp only [Finset.mul_sum] at hterm
  linarith

theorem macroSet2_shape {m : ℕ} {μ : Var b ns →₀ ℕ} (h : μ ∈ macroSet b ns m 2) :
    μ = eY (2 * (m + 1)) ∨ ∃ a < 2 * (m + 1),
      (μ = eY a ∨ (∃ j, μ = eY a + eZ j) ∨ ∃ j l, μ = eY a + eZ j + eZ l) := by
  unfold macroSet at h
  rcases Finset.mem_union.mp h with h | h
  · obtain ⟨⟨a, f⟩, hmem, rfl⟩ := Finset.mem_image.mp h
    simp only [Finset.mem_product, Finset.mem_range, Finset.mem_univ, and_true] at hmem
    right; refine ⟨a, hmem, ?_⟩
    simp only [macroMono, Fin.sum_univ_two]
    rcases h0 : f 0 with _ | j <;> rcases h1 : f 1 with _ | l
    · left; simp [eY]
    · right; left; exact ⟨l, by simp [eY, eZ]⟩
    · right; left; exact ⟨j, by simp [eY, eZ]⟩
    · right; right; exact ⟨j, l, by simp [eY, eZ, add_assoc]⟩
  · left; simpa [eY] using h

/-- the sign data of the macro coefficients, in `ℚ` -/
theorem macroBounds_q {b m : ℕ} {M : Macro b} (hM : MacroBounds b m M) :
    (∀ i < m, 2 * ((b : ℚ) - 1) ≤ (M.C i : ℚ) ∧ (M.C i : ℚ) ≤ 3 * ((b : ℚ) - 1) + 4 * ((b : ℚ) - 1) ^ 2) ∧
      (∀ i < m, ∀ j, -2 * ((b : ℚ) - 1) ≤ (M.Dm i j : ℚ) ∧ (M.Dm i j : ℚ) ≤ -((b : ℚ) - 1) - 1) := by
  obtain ⟨hC, hD, _⟩ := hM
  refine ⟨fun i hi => ⟨by exact_mod_cast (hC i hi).1, by exact_mod_cast (hC i hi).2.le⟩,
    fun i hi j => ⟨by exact_mod_cast (hD i hi j).1, by exact_mod_cast (hD i hi j).2⟩⟩

end Coeff

/-! ### The sign rule (PROOF Lemma 3.6, via `sgnTop`) -/

section Sign

variable {b ns : ℕ}

theorem t0_top_lt {b : ℕ} (hb : 20 ≤ b) : t0 b (b - 1) < 2 * t0 b 0 := by
  have hN : ((b - 1 : ℕ) : ℚ) ≤ (N1 b : ℚ) := by
    have : b - 1 ≤ N1 b := by unfold N1; omega
    exact_mod_cast this
  unfold t0 eps0
  set σ := sig b
  have hσ : 0 < σ := by unfold σ sig; positivity
  have hσN : σ * ((N1 b : ℚ) + 1 / 4) = 3 / 20 := by
    unfold σ sig; field_simp
  have h4 : (4 : ℚ) ^ (b + 2) = 64 * 4 ^ (b - 1) := by
    rw [show b + 2 = (b - 1) + 3 by omega, pow_add]; ring
  have h4p : (0 : ℚ) < 4 ^ (b - 1) := by positivity
  have he : σ / 4 ^ (b + 2) * (4 ^ (b - 1) - 1) < σ / 64 := by
    rw [h4, div_mul_eq_mul_div, div_lt_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have : (((b - 1 : ℕ) : ℚ)) * σ + σ / 64 < 3 / 20 := by nlinarith
  push_cast at this ⊢
  norm_num
  linarith

theorem t0_le_top {b : ℕ} (j : Fin b) : t0 b j ≤ t0 b (b - 1) :=
  (t0_strictMono' b).monotone (by omega)

theorem t0_ge_zero' {b : ℕ} (j : ℕ) : t0 b 0 ≤ t0 b j := (t0_strictMono' b).monotone (Nat.zero_le j)

/-- among the macro monomials of `n²`, the single offsets are exactly those with `τ ∈ [t⁰_0, t⁰_q]` -/
theorem zdeg_one_iff {b m : ℕ} (hb : 20 ≤ b) {ν : Var b ns →₀ ℕ} (hν : ν ∈ macroSet b ns m 2) :
    zdeg ν = 1 ↔ (t0 b 0 ≤ tsum b ν ∧ tsum b ν ≤ t0 b (b - 1)) := by
  have h0 := t0_pos b 0
  have htop := t0_top_lt hb
  rcases macroSet2_shape hν with rfl | ⟨a, _, rfl | ⟨j, rfl⟩ | ⟨j, l, rfl⟩⟩
  · simp only [zdeg_eY, tsum_eY]; constructor
    · intro h; omega
    · intro h; linarith [h.1]
  · simp only [zdeg_eY, tsum_eY]; constructor
    · intro h; omega
    · intro h; linarith [h.1]
  · simp [zdeg_add, tsum_add, t0_ge_zero', t0_le_top]
  · simp only [zdeg_add, zdeg_eY, zdeg_eZ, tsum_add, tsum_eY, tsum_eZ]
    have := t0_ge_zero' (b := b) j; have := t0_ge_zero' (b := b) l
    constructor
    · intro h; omega
    · intro h; linarith [h.2]

theorem sub_eY_add {a k : ℕ} (z : Var b ns →₀ ℕ) (hz : z .Y = 0) (hk : k ≤ a) :
    eY a + z - Finsupp.single .Y k = eY (a - k) + z := by
  ext v
  cases v <;> simp [Finsupp.tsub_apply, hz]

theorem kappa_zero (m : ℕ) (M : Macro b) (ν : Var b ns →₀ ℕ) :
    kappa b m M 2 0 ν = (n0poly (ns := ns) b m M ^ 2).coeff ν := by
  simp [kappa]

theorem kappa_two (m : ℕ) (M : Macro b) (ν : Var b ns →₀ ℕ) (h : ν .Y < 2 * (m + 1)) :
    kappa b m M 2 2 ν = 0 := by
  simp [kappa]; intro h'; omega

theorem kappa_one_lt (m : ℕ) (M : Macro b) (ν : Var b ns →₀ ℕ) (h : ν .Y < m + 1) :
    kappa b m M 2 1 ν = 0 := by
  simp [kappa]; intro h'; omega

/-- the coefficients of `n₀` itself in the lower columns -/
theorem coeff_n0_split (m : ℕ) (M : Macro b) (ν : Var b ns →₀ ℕ) :
    (n0poly (ns := ns) b m M).coeff ν = Wt (ind1 ν) (Rpoly b m * 1) + Wt (ind1 ν) (P0 b m M * 1)
      + Wt (ind1 ν) (P1 b m M * 1) := by
  rw [coeff_eq_Wt, n0poly_eq, S0_eq, ← Wt_add, ← Wt_add]; congr 1; ring

theorem zR1 (m : ℕ) {μ : Var b ns →₀ ℕ} (h : zdeg μ ≠ 0) : Wt (ind1 μ) (Rpoly (ns := ns) b m * 1) = 0 := by
  simp only [Wt_R_mul, Wt_one, add_zero]
  simp (disch := (simp only [zdeg_eY]; omega)) only [ind1_zdeg]
  ring

theorem zP01 (m : ℕ) (M : Macro b) {μ : Var b ns →₀ ℕ} (h : zdeg μ ≠ 0) :
    Wt (ind1 μ) (P0 (ns := ns) b m M * 1) = 0 := by
  simp only [Wt_P0_mul, Wt_one, add_zero]
  simp (disch := (simp only [zdeg_eY]; omega)) only [ind1_zdeg]
  simp

theorem zP11 (m : ℕ) (M : Macro b) {μ : Var b ns →₀ ℕ} (h : zdeg μ ≠ 1) :
    Wt (ind1 μ) (P1 (ns := ns) b m M * 1) = 0 := by
  simp only [Wt_P1_mul, Wt_one, add_zero]
  simp (disch := (simp only [zdeg_add, zdeg_eY, zdeg_eZ]; omega)) only [ind1_zdeg]
  simp

theorem kappa_one_nonneg {m : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) {M : Macro b} (hM : MacroBounds b m M)
    {ν : Var b ns →₀ ℕ} (hν : ν ∈ macroSet b ns m 2) (hbulk : BulkSq m (ν .Y)) (hz : zdeg ν ≠ 1) :
    0 ≤ kappa b m M 2 1 ν := by
  obtain ⟨hCq, _⟩ := macroBounds_q hM
  have hC0 : ∀ i < m, 0 ≤ (M.C i : ℚ) := fun i hi => by
    have := (hCq i hi).1; have : (20 : ℚ) ≤ b := by exact_mod_cast hb
    linarith
  by_cases hband : ν .Y < m + 1
  · rw [kappa_one_lt m M ν hband]
  unfold kappa
  rw [if_pos' (by simpa using hband)]
  refine mul_nonneg (by positivity) ?_
  simp only [show 2 - 1 = 1 from rfl, pow_one, one_mul]
  rcases macroSet2_shape hν with rfl | ⟨a, _, rfl | ⟨j, rfl⟩ | ⟨j, l, rfl⟩⟩
  · simp [BulkSq] at hbulk; omega
  · simp only [eY_apply_Y] at hbulk hband
    rw [show (eY (b := b) (ns := ns) a - Finsupp.single Var.Y (m + 1)) = eY (a - (m + 1)) + 0 by
      rw [← sub_eY_add (0 : Var b ns →₀ ℕ) (by simp) (by omega)]; simp]
    rw [add_zero, coeff_n0_split]
    unfold BulkSq at hbulk
    rw [zP11 m M (by simp only [zdeg_eY]; omega)]
    have hR : 0 ≤ Wt (ind1 (eY (b := b) (ns := ns) (a - (m + 1)))) (Rpoly b m * 1) := by
      have hd : (0 : ℚ) ≤ (dd b : ℚ)⁻¹ := by positivity
      simp only [Wt_R_mul, Wt_one, add_zero, ind1_eY]
      by_cases h1 : 1 = a - (m + 1) <;> simp (disch := omega) only [if_pos', if_neg'] <;> norm_num <;>
        positivity
    have hP : 0 ≤ Wt (ind1 (eY (b := b) (ns := ns) (a - (m + 1)))) (P0 b m M * 1) := by
      simp only [Wt_P0_mul, Wt_one]
      exact add_nonneg (Finset.sum_nonneg (fun i hi => mul_nonneg (hC0 i (Finset.mem_range.mp hi))
        (ind1_nonneg _ _))) (mul_nonneg (by positivity) (ind1_nonneg _ _))
    linarith
  · exact absurd (by simp [zdeg_add]) hz
  · rw [show eY (b := b) (ns := ns) a + eZ j + eZ l - Finsupp.single Var.Y (m + 1)
        = eY (a - (m + 1)) + (eZ j + eZ l) by
      rw [add_assoc, sub_eY_add _ (by simp) (by simpa using hband)]]
    rw [coeff_n0_split, zR1 m (by simp [zdeg_add]), zP01 m M (by simp [zdeg_add]),
      zP11 m M (by simp [zdeg_add])]
    simp

theorem kappa_one_neg {m : ℕ} (hb : 20 ≤ b) {M : Macro b} (hM : MacroBounds b m M) (a : ℕ) (j : Fin b)
    (h1 : m + 1 ≤ a) (h2 : a < 2 * m + 1) : kappa b m M 2 1 (eY (ns := ns) a + eZ j) < 0 := by
  obtain ⟨_, hDq⟩ := macroBounds_q hM
  have hD := (hDq (a - (m + 1)) (by omega) j).2
  have : (20 : ℚ) ≤ b := by exact_mod_cast hb
  unfold kappa
  rw [if_pos' (by simpa using h1)]
  simp only [show 2 - 1 = 1 from rfl, pow_one, one_mul]
  rw [sub_eY_add _ (by simp) (by simpa using h1), coeff_n0_split, zR1 m (by simp [zdeg_add]),
    zP01 m M (by simp [zdeg_add])]
  simp only [Wt_P1_mul, Wt_one, add_zero, ind1_eYZ]
  have hs : ∑ i ∈ range m, ∑ j' : Fin b, (M.Dm i j' : ℚ) * (if i = a - (m + 1) ∧ j' = j then 1 else 0)
      = M.Dm (a - (m + 1)) j := by
    rw [Finset.sum_eq_single (a - (m + 1))]
    · rw [Finset.sum_eq_single j (fun j' _ hj' => by simp [hj']) (by simp)]; simp
    · intro i _ hi; exact Finset.sum_eq_zero (fun j' _ => by simp [hi])
    · intro hn; exact absurd (Finset.mem_range.mpr (by omega)) hn
  rw [hs]
  norm_num
  linarith

end Sign

/-- Lemma 3.6 (proof of `coeff_sq_sign`, placed before `sgnTop_sq`, which uses it) -/
theorem coeff_sq_sign_aux {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) {M : Macro b} (hM : MacroBounds b m M)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m 2) (hbulk : BulkSq m (μ .Y)) :
    (zdeg μ = 1 → (n0poly (ns := ns) b m M ^ 2).coeff μ < 0) ∧
      (zdeg μ ≠ 1 → 0 < (n0poly (ns := ns) b m M ^ 2).coeff μ) := by
  have hb3 : 3 ≤ b := by omega
  obtain ⟨hCq, hDq⟩ := macroBounds_q hM
  set p : ℚ := (b : ℚ) - 1 with hpdef
  have hp : (19 : ℚ) ≤ p := by
    have : (20 : ℚ) ≤ b := by exact_mod_cast hb
    linarith
  have hd := dd_ge hb3
  have hdpos : (0 : ℚ) < dd b := by linarith
  set u := (dd b : ℚ)⁻¹ with hu
  have hu0 : 0 ≤ u := by positivity
  have hup : u * p ≤ 1 := by
    rw [hu, inv_mul_le_iff₀ hdpos]; linarith
  have hC0 : ∀ i < m, 0 ≤ (M.C i : ℚ) := fun i hi => by linarith [(hCq i hi).1]
  have hD0 : ∀ i < m, ∀ j, (M.Dm i j : ℚ) ≤ 0 := fun i hi j => by linarith [(hDq i hi j).2]
  rw [coeff_eq_Wt, n0_sq_split]
  simp only [Wt_add, Wt_two_mul]
  rcases macroSet2_shape hμ with htop | ⟨a, ha, h0 | ⟨j0, h1⟩ | ⟨j0, l0, h2⟩⟩
  · exfalso; subst htop; simp [BulkSq] at hbulk; omega
  all_goals
    first
    | subst h0
    | subst h1
    | subst h2
  all_goals
    have hbulk' : BulkSq m a := by simpa using hbulk
    obtain ⟨i1, i2, hi1, hi2, h12⟩ : ∃ i1 i2, i1 < m ∧ i2 < m ∧ i1 + i2 = a := by
      unfold BulkSq at hbulk'
      rcases hbulk' with h | h
      · exact ⟨0, a, by omega, by omega, by omega⟩
      · exact ⟨m - 1, a - (m - 1), by omega, by omega, by omega⟩
  · -- offset `0`: positive
    refine ⟨fun h => by simp at h, fun _ => ?_⟩
    rw [zB1 m M (by simp), zC01 m M (by simp), zC11 m M (by simp)]
    have hA := bA (b := b) (ns := ns) m a hm hbulk'
    have hB := bB0 (ns := ns) m a M hm hbulk' (3 * p + 4 * p ^ 2) (fun i hi => ⟨hC0 i hi, (hCq i hi).2⟩)
    have hCC := bC00 (ns := ns) m a M i1 i2 hi1 hi2 h12 hC0
    have hc1 := (hCq i1 hi1).1
    have hc2 := (hCq i2 hi2).1
    have hprod : 4 * p ^ 2 ≤ (M.C i1 : ℚ) * M.C i2 := by nlinarith
    have hub : u * (3 * p + 4 * p ^ 2) ≤ 3 + 4 * p := by nlinarith
    rw [← hu] at hB
    nlinarith
  · -- one offset: negative
    refine ⟨fun _ => ?_, fun h => by simp [zdeg_add] at h⟩
    rw [zA m (by simp [zdeg_add]), zB0 m M (by simp [zdeg_add]), zC00 m M (by simp [zdeg_add]),
      zC11 m M (by simp [zdeg_add])]
    have hB := bB1 (ns := ns) m a M j0 (-2 * p) (by linarith) (fun i hi j => ⟨(hDq i hi j).1, hD0 i hi j⟩)
    have hCD := bC01 (ns := ns) m a M j0 i1 i2 hi1 hi2 h12 hC0 hD0
    have hc1 := (hCq i1 hi1).1
    have hd2 := (hDq i2 hi2 j0).2
    have hprod : (M.C i1 : ℚ) * M.Dm i2 j0 ≤ 2 * p * (-p - 1) := by nlinarith
    rw [← hu] at hB
    nlinarith
  · -- two offsets: positive
    refine ⟨fun h => by simp [zdeg_add] at h, fun _ => ?_⟩
    rw [zA m (by simp [zdeg_add]), zB0 m M (by simp [zdeg_add]), zB1 m M (by simp [zdeg_add]),
      zC00 m M (by simp [zdeg_add]), zC01 m M (by simp [zdeg_add])]
    have hDD := bC11 (ns := ns) m a M j0 l0 i1 i2 hi1 hi2 h12 hD0
    have hd1 := (hDq i1 hi1 j0).2
    have hd2 := (hDq i2 hi2 l0).2
    have hprod : (p + 1) ^ 2 ≤ (M.Dm i1 j0 : ℚ) * M.Dm i2 l0 := by nlinarith
    nlinarith

/-- **Lemma 3.6** (signs in bulk square columns): the formal sign is `−` exactly at the single offsets -/
theorem sgnTop_sq {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) {M : Macro b} (hM : MacroBounds b m M)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m 2) (hbulk : BulkSq m (μ .Y)) :
    sgnTop b m M 2 μ = decide (zdeg μ = 1) := by
  have hco := coeff_sq_sign_aux hb hm hM hμ hbulk
  have hirr : ∀ ν : Var b ns →₀ ℕ, ¬ flt ν ν := fun ν h => by
    unfold flt at h; rcases h with h | h
    · exact lt_irrefl _ h
    · exact lt_irrefl _ h.2
  have hb2 : μ .Y < 2 * (m + 1) := by unfold BulkSq at hbulk; omega
  unfold sgnTop
  rw [decide_eq_decide]
  constructor
  · rintro ⟨μ', hμ', s, hs, hnf, hneg, hlast⟩
    by_contra hz
    by_cases hf : flt μ' μ
    · have := hlast μ hμ 0 (by norm_num) (hirr μ) (Or.inl hf)
      rw [kappa_zero] at this; linarith [hco.2 hz]
    · unfold flt at hnf hf
      push_neg at hnf hf
      have hY : μ' .Y = μ .Y := le_antisymm hnf.1 hf.1
      have hτ : tsum b μ' = tsum b μ := le_antisymm (hnf.2 hY.symm) (hf.2 hY)
      have hz' : zdeg μ' ≠ 1 := by
        intro h; apply hz; rw [zdeg_one_iff hb hμ, ← hτ, ← zdeg_one_iff hb hμ']; exact h
      have hbulk' : BulkSq m (μ' .Y) := by rw [hY]; exact hbulk
      interval_cases s
      · rw [kappa_zero] at hneg; linarith [(coeff_sq_sign_aux hb hm hM hμ' hbulk').2 hz']
      · linarith [kappa_one_nonneg hb hm hM hμ' hbulk' hz']
      · rw [kappa_two m M μ' (by rw [hY]; exact hb2)] at hneg; exact lt_irrefl _ hneg
  · intro hz
    rcases macroSet2_shape hμ with rfl | ⟨a, _, rfl | ⟨j0, rfl⟩ | ⟨j0, l0, rfl⟩⟩
    · rw [zdeg_eY] at hz; omega
    · rw [zdeg_eY] at hz; omega
    swap
    · simp [zdeg_add] at hz
    have haY : (eY (b := b) (ns := ns) a + eZ j0 : Var b ns →₀ ℕ) Var.Y = a := by simp
    by_cases hband : a < m + 1
    · refine ⟨_, hμ, 0, by norm_num, hirr _, by rw [kappa_zero]; exact hco.1 hz, ?_⟩
      rintro μ'' _ s'' hs'' hnf (h | ⟨rfl, hlt⟩)
      · exact absurd h hnf
      · interval_cases s''
        · exact kappa_one_lt m M _ (by rw [haY]; exact hband)
        · exact kappa_two m M _ hb2
    · refine ⟨_, hμ, 1, by norm_num, hirr _, ?_, ?_⟩
      · rw [haY] at hb2 hbulk
        unfold BulkSq at hbulk
        exact kappa_one_neg hb hM a j0 (by omega) (by omega)
      · rintro μ'' _ s'' hs'' hnf (h | ⟨rfl, hlt⟩)
        · exact absurd h hnf
        · interval_cases s''
          exact kappa_two m M _ hb2

/-- Lemma 3.6, the coefficients themselves (used by the switch lemma and Lemma 6.5) -/
theorem coeff_sq_sign {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) {M : Macro b} (hM : MacroBounds b m M)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m 2) (hbulk : BulkSq m (μ .Y)) :
    (zdeg μ = 1 → (n0poly (ns := ns) b m M ^ 2).coeff μ < 0) ∧
      (zdeg μ ≠ 1 → 0 < (n0poly (ns := ns) b m M ^ 2).coeff μ) := by
  exact coeff_sq_sign_aux hb hm hM hμ hbulk

/-- **Lemma 3.8** with the hypothesis that makes the truncated difference honest
(`L_{i} ≤ L_{i−1} + 4p`, e.g. every `L i < 4p`), without the macro-set hypothesis; `upF_lift` is this
statement (erratum E1, `F5/ERRATA.md`) -/
theorem upF_lift_of_le {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (a : Strs) (L : ℕ → ℕ) (Hc : ℕ)
    {μ : Var b ns →₀ ℕ} (hbulk : BulkCu m (μ .Y))
    (hL : L (μ .Y % m) ≤ L (μ .Y % m - 1) + 4 * (b - 1)) :
    (upF b m (macroOf b a L Hc) 3 μ / dd b) % dd b ^ 2
      = (upF b m (macroOf b a 0 Hc) 3 μ / dd b
          + 3 * kpr (μ .Y / m) * (b - 1) * ((L (μ .Y % m - 1) + 4 * (b - 1) - L (μ .Y % m)) % (4 * (b - 1))))
        % dd b ^ 2 := by
  have hb3 : 3 ≤ b := by omega
  have hd := dd_pos hb3
  have hdz : (0 : ℤ) < dd b := by exact_mod_cast hd
  obtain ⟨zL, wL, hzL, -, hupL⟩ := upF_cu_core hb hm (macroOf b a L Hc) hbulk
  obtain ⟨z0, w0, hz0, -, hup0⟩ := upF_cu_core hb hm (macroOf b a 0 Hc) hbulk
  obtain ⟨Q, hQ, hQe⟩ := S0_lift_sq (ns := ns) hb3 m a L Hc
  have hWt : ∀ ψ : (Var b ns →₀ ℕ) → ℚ, Wt ψ (S0 b m (macroOf b a L Hc) ^ 2)
      = Wt ψ (S0 b m (macroOf b a 0 Hc) ^ 2) + (dd b : ℚ) * Wt ψ Q := by
    intro ψ; rw [← Wt_C_mul, ← Wt_add, ← hQe, add_sub_cancel]
  have hφ : ∀ k, ∀ s, ∃ z : ℤ, (fun s => phiM m 3 μ (eY k + s)) s = z := fun k s => phiM_int m 3 μ _
  obtain ⟨y1, hy1⟩ := Wt_int (hφ (m + 1)) hQ
  obtain ⟨y2, hy2⟩ := Wt_int (hφ 1) hQ
  obtain ⟨y3, hy3⟩ := Wt_int (hφ m) hQ
  obtain ⟨y4, hy4⟩ := Wt_int (hφ 0) hQ
  have hz : zL = z0 + (dd b : ℤ) * (y1 + y2 - y3 - y4) := by
    have : (zL : ℚ) = ((z0 + (dd b : ℤ) * (y1 + y2 - y3 - y4) : ℤ) : ℚ) := by
      have hW : W1c m (macroOf b a L Hc) μ = W1c m (macroOf b a 0 Hc) μ + (dd b : ℚ) * (y1 + y2 - y3 - y4) := by
        unfold W1c; rw [hWt, hWt, hWt, hWt, hy1, hy2, hy3, hy4]; ring
      rw [hzL, hW, ← hz0]; push_cast; ring
    exact_mod_cast this
  rw [hupL, hup0, Nat.mul_div_cancel_left _ hd, Nat.mul_div_cancel_left _ hd,
    cst_macroOf_lift a L Hc (μ .Y % m - 1) (stateOf μ), cst_macroOf_lift a L Hc (μ .Y % m) (stateOf μ), hz]
  set D : ℤ := (dd b : ℤ) ^ 2
  have hD : 0 < D := by positivity
  set X0 : ℤ := 3 * (kpr (μ .Y / m) : ℤ) * (cst (macroOf b a 0 Hc) (μ .Y % m - 1) (stateOf μ)
      - cst (macroOf b a 0 Hc) (μ .Y % m) (stateOf μ)) + 3 * (dd b : ℤ) * z0 + (dd b : ℤ) ^ 2 * w0
  have hX0 : 0 ≤ X0 % D := Int.emod_nonneg _ hD.ne'
  have h1 : 0 ≤ (3 * (kpr (μ .Y / m) : ℤ) * (cst (macroOf b a 0 Hc) (μ .Y % m - 1) (stateOf μ)
      + ((b : ℤ) - 1) * L (μ .Y % m - 1) - (cst (macroOf b a 0 Hc) (μ .Y % m) (stateOf μ)
      + ((b : ℤ) - 1) * L (μ .Y % m))) + 3 * (dd b : ℤ) * (z0 + (dd b : ℤ) * (y1 + y2 - y3 - y4))
      + (dd b : ℤ) ^ 2 * wL) % D := Int.emod_nonneg _ hD.ne'
  zify
  rw [Int.toNat_of_nonneg hX0, Int.toNat_of_nonneg h1]
  push_cast [Nat.cast_sub hL, Nat.cast_sub (by omega : 1 ≤ b)]
  rw [Int.emod_emod_of_dvd _ dvd_rfl]
  apply Int.ModEq.eq
  rw [Int.modEq_iff_dvd]
  set r : ℤ := (L (μ .Y % m - 1) : ℤ) + 4 * ((b : ℤ) - 1) - L (μ .Y % m)
  have e : X0 % D + 3 * (kpr (μ .Y / m) : ℤ) * ((b : ℤ) - 1) * (r % (4 * ((b : ℤ) - 1)))
      - (3 * (kpr (μ .Y / m) : ℤ) * (cst (macroOf b a 0 Hc) (μ .Y % m - 1) (stateOf μ)
      + ((b : ℤ) - 1) * L (μ .Y % m - 1) - (cst (macroOf b a 0 Hc) (μ .Y % m) (stateOf μ)
      + ((b : ℤ) - 1) * L (μ .Y % m))) + 3 * (dd b : ℤ) * (z0 + (dd b : ℤ) * (y1 + y2 - y3 - y4))
      + (dd b : ℤ) ^ 2 * wL)
      = D * (-(X0 / D) - 3 * (y1 + y2 - y3 - y4) + w0 - wL)
        + 12 * ((b : ℤ) - 1) ^ 2 * ((kpr (μ .Y / m) : ℤ) * (1 - r / (4 * ((b : ℤ) - 1)))) := by
    rw [Int.emod_def, Int.emod_def]; simp only [X0, D, r]; ring
  rw [e]
  exact (dvd_mul_right _ _).add ((dd_sq_dvd_12 hb3).mul_right _)

/-- **Lemma 3.8** (lifts): replacing `C_i` by `C_i + pL_i` leaves the square's bulk fractions and signs, and moves
the cube's bulk `ξ` by `3k′p(L_{i−1} − L_i)` modulo `d²`.
ERRATUM (FIX1, 2026-12-12; `F5/ERRATA.md` E1): the blueprint's statement had no hypothesis `hL`; with the truncated
natural difference it is false (`b = 20`, `m = 8`, `μ = Y³`, `L 3 = 77`, other `L i = 0`).  `hL` holds whenever
every `L i < 4p` (`Lifts.liftOf_lt`; PROOF Definition 4.2 has `L ∈ {0, …, 4p − 1}^m`). -/
theorem upF_lift {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (a : Strs) (L : ℕ → ℕ) (Hc : ℕ)
    {μ : Var b ns →₀ ℕ} (_hμ : μ ∈ macroSet b ns m 3) (hbulk : BulkCu m (μ .Y))
    (hL : L (μ .Y % m) ≤ L (μ .Y % m - 1) + 4 * (b - 1)) :
    (upF b m (macroOf b a L Hc) 3 μ / dd b) % dd b ^ 2
      = (upF b m (macroOf b a 0 Hc) 3 μ / dd b
          + 3 * kpr (μ .Y / m) * (b - 1) * ((L (μ .Y % m - 1) + 4 * (b - 1) - L (μ .Y % m)) % (4 * (b - 1))))
        % dd b ^ 2 :=
  upF_lift_of_le hb hm a L Hc hbulk hL

end Conj5
