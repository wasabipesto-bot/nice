import KNice5.Kernel
import KNice5.Feasible

/-!
# KNice5.Arcs: the grid, the `b − 1` major arcs, the major arc at `0` (BLUEPRINT-V §5.11, PROOF §8,
departure V-D9: the torus `[−1/2, 1/2)^(b−1)` is replaced by the grid `(ℤ/m)^(b−1)`, `(b−1) | m`)

Vectors are indexed by `Fin b`; the last coordinate (`c = b − 1`) of every frequency is `0`.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- his `A` for `k`: the roots of total length `kb` in the residue of `KFeasible` -/
noncomputable def Ak (b k : ℕ) : Finset ℕ :=
  (range (b ^ (k * b))).filter (fun n => Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b ∧
    n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1])

/-- the grid `(ℤ/m)^(b−1)` (last coordinate `0`) -/
def gridR (b m : ℕ) : Finset (Fin b → ℕ) :=
  Fintype.piFinset (fun c => if (c : ℕ) < b - 1 then range m else {0})

/-- `χ(a/m) = Σ_{n∈A} e(Σ_c (a_c/m) N_c(n))` -/
noncomputable def chiA (b k m : ℕ) (a : Fin b → ℕ) : ℂ :=
  ∑ n ∈ Ak b k, ee (∑ c : Fin b, (a c : ℝ) / m * (cnt b n c : ℝ))

/-- `F(a) = χ(a/m)·e(−k Σ_c a_c/m)` -/
noncomputable def FR (b k m : ℕ) (a : Fin b → ℕ) : ℂ :=
  ee (-((k : ℝ) * ∑ c : Fin b, (a c : ℝ) / m)) * chiA b k m a

/-- the major arc at `0`: `Σ_c ‖a_c/m‖² ≤ 1/16` -/
def Major0 (b m : ℕ) (a : Fin b → ℕ) : Prop :=
  ∑ c : Fin b, distInt ((a c : ℝ) / m) ^ 2 ≤ 1 / 16

/-- minor: at ℓ²-distance `> 1/4` from every `P_J = (Jc/(b−1))_c` (modulo `ℤ^(b−1)`) -/
def Minor (b m : ℕ) (a : Fin b → ℕ) : Prop :=
  ∀ J < b - 1, (1 / 16 : ℝ) < ∑ c : Fin b, distInt ((a c : ℝ) / m - (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1)) ^ 2

/-- the shift by `P_J` on the grid -/
def shiftR (b m J : ℕ) (a : Fin b → ℕ) : Fin b → ℕ :=
  fun c => if (c : ℕ) < b - 1 then (a c + J * (c : ℕ) * (m / (b - 1))) % m else 0

instance (b k : ℕ) : DecidablePred (fun n => Niceness.KNice b k n) := fun _ =>
  inferInstanceAs (Decidable (∀ d < b, _))

noncomputable instance (b m : ℕ) : DecidablePred (Major0 b m) := Classical.decPred _

noncomputable instance (b m : ℕ) : DecidablePred (Minor b m) := Classical.decPred _

/-- PROOF §8 Step 1: inversion on the grid (exact, `kb < m`) -/
theorem inversionR {b k m : ℕ} (hb : 2 ≤ b) (hm : k * b < m) :
    ((((Ak b k).filter (fun n => Niceness.KNice b k n)).card : ℕ) : ℂ)
      = 1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ gridR b m, FR b k m a := by
  sorry

/-- PROOF §8 Step 2: the symmetry (the `b − 1` major arcs are coherent copies) -/
theorem FR_shift {b k m J : ℕ} (hb : 2 ≤ b) (hdiv : (b - 1) ∣ m) {a : Fin b → ℕ}
    (ha : a ∈ gridR b m) : FR b k m (shiftR b m J a) = FR b k m a := by
  sorry

theorem shiftR_mem {b m J : ℕ} (hm : 0 < m) {a : Fin b → ℕ} (ha : a ∈ gridR b m) :
    shiftR b m J a ∈ gridR b m := by
  sorry

theorem shiftR_injOn {b m J : ℕ} (hdiv : (b - 1) ∣ m) :
    Set.InjOn (shiftR b m J) (gridR b m : Set (Fin b → ℕ)) := by
  sorry

/-- PROOF §8 Step 3, the arithmetic: `Σ_{c<d} ‖ic/d‖² ≥ d/64` for `d ∤ i` -/
theorem sum_dist_ge {d i : ℕ} (hd : 2 ≤ d) (hi : ¬ d ∣ i) :
    (d : ℝ) / 64 ≤ ∑ c ∈ range d, distInt ((i * c : ℕ) / (d : ℝ)) ^ 2 := by
  sorry

/-- the ℓ² triangle inequality for `distInt` -/
theorem l2_dist_triangle {b : ℕ} (x y : Fin b → ℝ) :
    Real.sqrt (∑ c, distInt (x c + y c) ^ 2)
      ≤ Real.sqrt (∑ c, distInt (x c) ^ 2) + Real.sqrt (∑ c, distInt (y c) ^ 2) := by
  sorry

/-- PROOF §8 Step 3: the grid is `b − 1` disjoint copies of the major arc at `0` and the minor set -/
theorem grid_decomp {b k m : ℕ} (hb : 18 ≤ b) (hdiv : (b - 1) ∣ m) (hm : 0 < m) :
    ∑ a ∈ gridR b m, FR b k m a
      = ((b : ℂ) - 1) * ∑ a ∈ (gridR b m).filter (Major0 b m), FR b k m a
        + ∑ a ∈ (gridR b m).filter (Minor b m), FR b k m a := by
  sorry

/-- `|μ_θ|² ≤ 1 − 16 Σ_c ‖θ_c‖²/b²` when the last phase is `0` -/
theorem norm_lmean_sq_le {b : ℕ} (hb : 1 ≤ b) (θ : Fin b → ℝ)
    (hlast : ∀ c : Fin b, (c : ℕ) = b - 1 → θ c = 0) :
    ‖lmean b (fth θ)‖ ^ 2 ≤ 1 - 16 * (∑ c, distInt (θ c) ^ 2) / (b : ℝ) ^ 2 := by
  sorry

/-- PROOF §8 Step 4: the major arc at `0` keeps a quarter of the model -/
theorem major0_lower {b k m : ℕ} (hG : (Nat.log 2 b + 17) ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) (hdiv : (b - 1) ∣ m) (hm : 2 * (k * b) < m) :
    ((Ak b k).card : ℝ) / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1))
      ≤ (1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Major0 b m), FR b k m a).re := by
  sorry

end KNice5
