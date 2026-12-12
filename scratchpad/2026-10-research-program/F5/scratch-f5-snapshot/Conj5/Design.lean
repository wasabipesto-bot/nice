import Conj5.Formal

/-!
# The design (BLUEPRINT-F5 §4.6, module `Design`; PROOF §5)

Nominal offsets `t⁰` (Definition 5.1, 0-indexed: `t⁰ j = 3/20 + jσ + ε₀(4^j − 1)`, `j : Fin b`), the box,
the chamber, the marginals and IC (Definition 5.2), the ideal map (Definition 5.3), the Jacobian bound
(Lemma 5.4), and Proposition IC for `b ≥ 4096` (F5-D4).  Everything is in `ℚ`.
-/

namespace Conj5

open Finset

/-- `N₁ = ⌊5p/4⌋` -/
def N1 (b : ℕ) : ℕ := 5 * (b - 1) / 4

/-- `σ = (3/20)/(N₁ + 1/4)` -/
noncomputable def sig (b : ℕ) : ℚ := (3 / 20) / ((N1 b : ℚ) + 1 / 4)

/-- `ε₀ = σ · 4^{−(q+2)}` -/
noncomputable def eps0 (b : ℕ) : ℚ := sig b / 4 ^ (b + 2)

/-- `ρ = ε₀ / 12` -/
noncomputable def rho (b : ℕ) : ℚ := eps0 b / 12

/-- the nominal offsets (0-indexed) -/
noncomputable def t0 (b : ℕ) (j : ℕ) : ℚ := 3 / 20 + j * sig b + eps0 b * (4 ^ j - 1)

/-- `z = t⁰_q` -/
noncomputable def zz (b : ℕ) : ℚ := t0 b (b - 1)

/-- `w_l = (t⁰_{l+1} − t⁰_l)/(z − t_1)`, `1 ≤ l ≤ p` (0-indexed: `l` ↦ `t0 l − t0 (l−1)`) -/
noncomputable def wt (b l : ℕ) : ℚ := (t0 b l - t0 b (l - 1)) / (zz b - 3 / 20)

/-- the formal key of a macro monomial: column, then the nominal offset sum -/
noncomputable def tsum {ns : ℕ} (b : ℕ) (s : Var b ns →₀ ℕ) : ℚ := ∑ j : Fin b, (s (.Z j) : ℚ) * t0 b j

/-- the box `𝒦_r` -/
def InBox (b : ℕ) (r : ℚ) (t : Fin b → ℚ) : Prop := ∀ j, |t j - t0 b j| ≤ r

/-- Definition 6.4: `(V, x)` is `Θ`-separated (for sums of at most three offsets) -/
def Sep (b P Θ V : ℕ) (x : ℕ → ℕ) : Prop :=
  P ∣ V ∧ (∀ j, P ∣ x j) ∧ (∀ j < b, 0 < x j) ∧ StrictMonoOn x (Set.Iio b) ∧ x (b - 1) < 2 * x 0 ∧
    3 * x (b - 1) + Θ ≤ V ∧
    ∀ s s' : Fin 3 → Option (Fin b), (∑ i, (s i).elim 0 (fun j => x j)) ≠ (∑ i, (s' i).elim 0 (fun j => x j)) →
      (∑ i, (s i).elim 0 (fun j => x j)) + Θ ≤ (∑ i, (s' i).elim 0 (fun j => x j)) ∨ (∑ i, (s' i).elim 0 (fun j => x j)) + Θ ≤ (∑ i, (s i).elim 0 (fun j => x j))

/-- Definition 7.1: the chamber `𝒬_Θ` -/
def Chamber (b P Θ V : ℕ) (x : ℕ → ℕ) : Prop :=
  0 < V ∧ P ∣ V ∧ (∀ j, P ∣ x j) ∧ InBox b (rho b) (fun j => (x j : ℚ) / V) ∧ 2 * (Θ : ℚ) ≤ eps0 b * V

/-- Lemma 5.1 (b): distinct sums of at most three nominal offsets are `ε₀` apart -/
theorem t0_sums_sep {b : ℕ} (hb : 20 ≤ b) (s s' : Fin 3 → Option (Fin b))
    (h : Multiset.map (fun i => s i) Finset.univ.val ≠ Multiset.map (fun i => s' i) Finset.univ.val) :
    eps0 b ≤ |(∑ i, (s i).elim 0 (fun j => t0 b j)) - (∑ i, (s' i).elim 0 (fun j => t0 b j))| := by
  sorry

/-- Lemma 5.1 (a), (b) (the shape of `t⁰`) -/
theorem t0_shape {b : ℕ} (hb : 20 ≤ b) :
    t0 b (b - 1) < 2 * t0 b 0 ∧ eps0 b ≤ 1 - 3 * zz b ∧ StrictMono (fun j : ℕ => t0 b j) ∧
      0 < eps0 b ∧ (∀ l ∈ Icc 1 (b - 1), wt b l ≤ 67 / (64 * ((b : ℚ) - 1))) := by
  sorry

/-- Lemma 5.1 (c) + Definition 7.1: the chamber is `Θ`-separated -/
theorem chamber_sep {b P Θ V : ℕ} {x : ℕ → ℕ} (hb : 20 ≤ b) (h : Chamber b P Θ V x) (hx : ∀ j < b, 0 < x j) :
    Sep b P Θ V x := by
  sorry

/-- in the chamber the order of the positions of macro monomials is the formal order
(column, then `tsum`) -/
theorem chamber_order {b P Θ V ns : ℕ} {x : ℕ → ℕ} (hb : 20 ≤ b) (h : Chamber b P Θ V x) (hΘ : 1 ≤ Θ)
    (E : HighExp ns) (s s' : Var b ns →₀ ℕ) (hs : zdeg s ≤ 3) (hs' : zdeg s' ≤ 3)
    (hm : macroPart s = s) (hm' : macroPart s' = s') :
    mpos V x E s < mpos V x E s' ↔ (s .Y < s' .Y ∨ (s .Y = s' .Y ∧ tsum b s < tsum b s')) := by
  sorry

/-! ### Marginals, IC, the ideal map -/

/-- `Q = 5/b − 3u_0` -/
noncomputable def QQ (b : ℕ) : ℚ := 5 / b - 3 * uu b 0

/-- `Ā`: `Ā_0 = Q`, `Ā_c = (5/b − 3u_c)/2` (`1 ≤ c ≤ p − 1`) -/
noncomputable def Abar (b c : ℕ) : ℚ := if c = 0 then QQ b else (5 / b - 3 * uu b c) / 2

/-- `A_*` -/
noncomputable def Astar (b c : ℕ) : ℚ :=
  if c = 0 then QQ b / (2 * (1 - 3 / 20)) else (1 - QQ b / (2 * (1 - 3 / 20))) / ((b : ℚ) - 2)

/-- `A′ = (Ā − (1 + t_1 − z)A_*)/(z − t_1)` -/
noncomputable def Aprime (b c : ℕ) : ℚ := (Abar b c - (1 + 3 / 20 - zz b) * Astar b c) / (zz b - 3 / 20)

/-- `ε = 1/20` -/
def epsD : ℚ := 1 / 20

/-- `A_l = A′ + ε(e_{l−1} − w)` (`1 ≤ l ≤ p`; `w` indexed by residues `0, …, p − 1`) -/
noncomputable def Al (b l c : ℕ) : ℚ := Aprime b c + epsD * ((if c = l - 1 then 1 else 0) - wt b (c + 1))

/-- the state marginals: `A^{(0)} = A^{(q)} = A_*`, `A^{(l)} = A_l` -/
noncomputable def Amarg (b l c : ℕ) : ℚ := if l = 0 ∨ b ≤ l then Astar b c else Al b l c

/-- **IC(b)** -/
def IC (b : ℕ) : Prop :=
  ∀ c < b - 1, 1 / (2 * ((b : ℚ) - 2)) ≤ Astar b c ∧ ∀ l ∈ Icc 1 (b - 1), 1 / (2 * ((b : ℚ) - 2)) ≤ Al b l c

/-- the square's ideal law `S(t)` (Definition 5.3; `t : Fin b → ℚ`, `t ⟨0⟩ = t_1`, `t ⟨b−1⟩ = t_q`) -/
noncomputable def Sid (b : ℕ) (t : ℕ → ℚ) (c : ℕ) : ℚ :=
  if c = 0 then (1 - t 0) * Astar b 0
  else if c < b - 1 then
    (1 + t 0 - t (b - 1)) * Astar b c + ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l c
  else ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l 0 + (2 * t 0 - t (b - 1)) * Astar b 0

/-- the ideal map `F^id(t) = m(2S(t) + 3u)` -/
noncomputable def Fid (b m : ℕ) (t : ℕ → ℚ) (c : ℕ) : ℚ := m * (2 * Sid b t c + 3 * uu b c)

/-- `ι = (1 + 3/(A_*)_0)/ε` -/
noncomputable def iota (b : ℕ) : ℚ := (1 + 3 / Astar b 0) / epsD

/-- Lemma 5.4 (a), (b) -/
theorem Sid_sum {b : ℕ} (hb : 20 ≤ b) (t : ℕ → ℚ) : ∑ c ∈ range b, Sid b t c = 1 := by
  sorry

theorem Fid_t0 {b m : ℕ} (hb : 20 ≤ b) (c : ℕ) (hc : c < b) :
    Fid b m (fun j => t0 b j) c = 5 * m / b := by
  sorry

/-- Lemma 5.4 (c): the Jacobian of `S` in `t_1, …, t_p` (digits `0 … p−1`) has `|J⁻¹ r|_∞ ≤ ι ‖r‖₁`,
stated as a lower bound (F5-D6); `τ (b − 1) = 0` (t_q fixed) -/
theorem jac_lower {b : ℕ} (hb : 20 ≤ b) (hic : IC b) (t τ : ℕ → ℚ) (hτ : τ (b - 1) = 0) (j : ℕ) (hj : j < b - 1) :
    |τ j| ≤ iota b * ∑ c ∈ range (b - 1), |Sid b (fun i => t i + τ i) c - Sid b t c| := by
  sorry

/-- every column of the ideal map moves by at most `3` in `ℓ¹` per unit of `t_j` (Lemma 5.4 (c), last line) -/
theorem Sid_lip {b : ℕ} (hb : 20 ≤ b) (hic : IC b) (t τ : ℕ → ℚ) :
    ∑ c ∈ range b, |Sid b (fun i => t i + τ i) c - Sid b t c| ≤ 3 * ∑ j ∈ range b, |τ j| := by
  sorry

theorem iota_pos {b : ℕ} (hb : 20 ≤ b) (hic : IC b) : 0 < iota b ∧ iota b ≤ 120 * ((b : ℚ) - 1) := by
  sorry

/-- **Proposition IC** for `b ≥ 4096` (F5-D4) -/
theorem ic_of_large {b : ℕ} (hb : 4096 ≤ b) : IC b := by
  sorry

end Conj5
