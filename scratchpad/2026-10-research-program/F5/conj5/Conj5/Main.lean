import Conj5.Switch
import Conj5.Lifts
import Conj5.Solve
import KNice5.Feasible
import NicenessConjectures.Statements

/-!
# Assembly (BLUEPRINT-F5 §4.15, module `Main`; PROOF §9, Theorems C, A)

The order of the choices of PROOF §9, as definitions of `b` alone.  Every size is behind an `irreducible_def`
(F5-D10) so that no elaboration ever unfolds `4^b`-sized numerals.  F5-D8: the length class of the leading
coefficient comes from `knice`'s `class_big` (b ≥ 4096), with the class `w ∈ [30, 30 + 5(m+1)P)`.
-/

namespace Conj5

open Finset

/-- `η = ρ/(24bι)` -/
noncomputable def etaQ (b : ℕ) : ℚ := rho b / (24 * b * iota b)

/-- `M₀`: a crude choice with `m = 2(p−1)M₀ ≥ max(24ιp²/ρ, 3b·C(b+3,3)/η² + 1, 8)` (all three thresholds) -/
noncomputable irreducible_def M0 (b : ℕ) : ℕ :=
  ⌈24 * iota b * ((b : ℚ) - 1) ^ 2 / rho b + 3 * b * ((b + 3).choose 3 : ℚ) / etaQ b ^ 2 + 8⌉₊ + 1

/-- `m` -/
noncomputable def mm (b : ℕ) : ℕ := 2 * (b - 2) * M0 b

/-- the design strings -/
noncomputable def strs (b : ℕ) : Strs := designStrs b (M0 b)

/-- `H_c^{(r)}` (computed with `L = 0`) -/
noncomputable def HcOf (b r : ℕ) : ℕ :=
  (((r : ℤ) - ∑ i ∈ range (mm b), ((macroOf b (strs b) (fun _ => 0) 0).C i
      + ∑ j : Fin b, (macroOf b (strs b) (fun _ => 0) 0).Dm i j)) % ((b : ℤ) - 1)).toNat

/-- the lifts for residue `r` (Lemma 7.4; a choice) -/
noncomputable def liftsOf (b r : ℕ) : ℕ → ℕ :=
  Classical.epsilon (fun L : ℕ → ℕ => (∀ i, L i < 4 * (b - 1)) ∧
    LiftOk 0 b (mm b) (macroOf b (strs b) L (HcOf b r)) (etaQ b))

/-- the chosen lifts satisfy `(Lift_η)` (spec of the choice `liftsOf`, leg STRINGS), under the size conditions
on `m = mm b` and `η = etaQ b` that `M0` is built to meet -/
theorem liftsOf_spec {b : ℕ} (hb : 20 ≤ b) (r : ℕ) (h8 : 8 ≤ mm b) (hη : 0 < etaQ b)
    (hmη : 3 * b * ((b + 3).choose 3 : ℚ) < etaQ b ^ 2 * mm b) :
    (∀ i, liftsOf b r i < 4 * (b - 1)) ∧
      LiftOk 0 b (mm b) (macroOf b (strs b) (liftsOf b r) (HcOf b r)) (etaQ b) :=
  Classical.epsilon_spec (lifts_exist (ns := 0) (M₀ := M0 b) hb rfl h8 (HcOf b r) (etaQ b) hη hmη)

/-- the macro data `𝔪_r` -/
noncomputable def Mr (b r : ℕ) : Macro b := macroOf b (strs b) (liftsOf b r) (HcOf b r)

/-- `B_*` over all residues (a sum, F5-D9) -/
noncomputable def Bst (b : ℕ) : ℚ := ∑ r ∈ range (b - 1), Bstar b (PP b) (betaF (m := mm b) (Mr b r))

/-- `J = (p+1)(p+2) B_*` -/
noncomputable def JJ (b : ℕ) : ℕ := b * (b + 1) * ⌈Bst b⌉₊ + 1

/-- the number of switches `n_s = 2pJ` -/
noncomputable def nsw (b : ℕ) : ℕ := 2 * (b - 1) * JJ b

/-- the type of switch `ν`: `2J` switches of each type `c ∈ [1, p]` -/
noncomputable def ctypeOf (b : ℕ) (ν : Fin (nsw b)) : ℕ := (ν : ℕ) / (2 * JJ b) + 1

/-- the reference setting: in each type, `J` separated (`true`) and `J` aligned -/
noncomputable def etaRef (b : ℕ) (ν : Fin (nsw b)) : Bool := decide ((ν : ℕ) % (2 * JJ b) < JJ b)

/-- `j_max`: every leading coefficient used is `< b^{jmax}` -/
noncomputable def jmaxOf (b : ℕ) : ℕ := 30 + 5 * (mm b + 1) * PP b

/-- the high part with leading coefficient `A` -/
noncomputable def highOf (b A : ℕ) : High (nsw b) := ⟨ctypeOf b, A⟩

/-- `T_r`, `Θ_r` -/
noncomputable def Tr (b r : ℕ) : ℕ := TT (mm b) (Mr b r) (jmaxOf b) (nsw b)
noncomputable def Thr (b r : ℕ) : ℕ := Theta (mm b) (Mr b r) (jmaxOf b) (nsw b)

/-- the offset vector `E` of Lemma 7.2 for `(r, A)` in the reference setting (a choice) -/
noncomputable def Eof (b r A : ℕ) : ℕ → ℚ :=
  Classical.epsilon (fun E : ℕ → ℚ => ∀ V x, Chamber b (PP b) (Thr b r) V x → (∀ j < b, 0 < x j) →
    ∀ c, (KNice5.cnt b (nR (mm b) (Mr b r) (jmaxOf b) (highOf b A) (etaRef b) V x) c : ℚ)
      = V * Fcnt (nsw b) b (mm b) (Mr b r) (fun j => (x j : ℚ) / V) c + E c)

/-- the bound `V₀(r, A)` of Lemma 7.6 -/
noncomputable def V0of (b r A : ℕ) : ℚ :=
  8 * iota b * (2 * ∑ c ∈ range b, |Eof b r A c| + PP b * ∑ c ∈ range b, |betaF (m := mm b) (Mr b r) (b - 1) c|)
      / (mm b * rho b)
    + 4 * PP b / rho b + 2 * Thr b r / eps0 b

/-- `V₀` over all residues and all leading coefficients `A < b^{jmax}` (a sum, crude) -/
noncomputable irreducible_def V0 (b : ℕ) : ℕ :=
  ⌈∑ r ∈ range (b - 1), ∑ A ∈ range (b ^ jmaxOf b), |V0of b r A|⌉₊

/-- **`K(b)`** -/
noncomputable irreducible_def KK (b : ℕ) : ℕ :=
  5 * (mm b + 1) * (V0 b + PP b) + 5 * ∑ r ∈ range (b - 1), Tr b r + 5 * jmaxOf b + 5

/-- **Theorem C** (for `b ≥ 4096`, where IC holds by `ic_of_large`; F5-D4) -/
theorem theoremC {b : ℕ} (hb : 4096 ≤ b) (k : ℕ) (hk : KK b ≤ k) (hfeas : Niceness.KFeasible b k) :
    ∃ n, Niceness.KNice b k n := by
  sorry

/-- **Theorem A** -/
theorem theoremA : ∀ b : ℕ, 4096 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n :=
  fun b hb => ⟨KK b, fun k hk hfeas => theoremC hb k hk hfeas⟩

/-- **conjecture 5** -/
theorem conj5_holds : Niceness.conj5 := ⟨4096, theoremA⟩

end Conj5
