import Conj6.Fourier
import Conj6.ExpSum
import Conj6.Params

/-!
# `Conj6.Phase`: the phase as a cubic in `x`; non-resonant vectors have small sums (BLUEPRINT-6 §4
D4.1–D4.4, §5.7)

Milestone S3. Imports `Conj6.Params` for `kap` (not in the blueprint's §3.3 graph; `Params` imports only
Mathlib). `es_res_J2`, `es_res_J3` are the one-line inequalities J2, J3 of BLUEPRINT-6-CHECK, stated as
lemmas next to `es_res` (whose statement is unchanged: its hypothesis `hT` gives J2, and `lvl_ge` (D4.2)
with `hlo` gives J3). The blueprint suggests splitting the proof of `es_res` into `res_of_g2`
(case `lvl ≥ 2s + λ`) and `res_of_g1`; their statements are left to the runner of S3.
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

section config
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `E_e = Σ_{i : power e} fq i / b ^ (t_i + 1)` -/
noncomputable def EE (b : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (e : ℕ) : ℝ :=
  ∑ i, if (pos i).1 = e then (fq i : ℝ) / (b : ℝ) ^ ((pos i).2 + 1) else 0

/-- the level of a frequency vector: one more than the highest position carrying a non-zero frequency -/
def lvl (pos : ι → ℕ × ℕ) (fq : ι → ℤ) : ℕ :=
  (univ.filter (fun i => fq i ≠ 0)).sup (fun i => (pos i).2 + 1)

/-- `b ^ lvl · E_e`, an integer -/
def numE (b : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (e : ℕ) : ℤ :=
  ∑ i, if (pos i).1 = e then fq i * (b : ℤ) ^ (lvl pos fq - ((pos i).2 + 1)) else 0

/-- resonance of a frequency vector with the low part `a` (only `a mod b ^ lam` matters) -/
def Res (b lam : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (a : ℕ) : Prop :=
  ∃ c ∈ ({1, 2} : Finset ℤ), ∃ Q ∈ Icc 1 (b ^ kap),
    ((b : ℤ) ^ lam) ∣ (Q : ℤ) * (c * numE b pos fq 2 + (a : ℤ) * (3 * numE b pos fq 3))

/-- D4.1 (PROOF Lemma 4.1) -/
theorem phase_poly (b s : ℕ) (pos : ι → ℕ × ℕ) (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3)
    (fq : ι → ℤ) (n₀ x : ℕ) :
    phase b pos fq (n₀ + x * b ^ s) =
      ((n₀ : ℝ) ^ 2 * EE b pos fq 2 + (n₀ : ℝ) ^ 3 * EE b pos fq 3)
      + (b : ℝ) ^ s * (2 * n₀ * EE b pos fq 2 + 3 * (n₀ : ℝ) ^ 2 * EE b pos fq 3) * x
      + (b : ℝ) ^ (2 * s) * (EE b pos fq 2 + 3 * n₀ * EE b pos fq 3) * (x : ℝ) ^ 2
      + (b : ℝ) ^ (3 * s) * EE b pos fq 3 * (x : ℝ) ^ 3 := sorry

/-- D4.2 -/
theorem numE_spec {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (e : ℕ) :
    (numE b pos fq e : ℝ) = (b : ℝ) ^ lvl pos fq * EE b pos fq e := sorry

/-- D4.2: the level of a non-zero vector is above every position's lower bound -/
theorem lvl_ge (pos : ι → ℕ × ℕ) {fq : ι → ℤ} (h0 : fq ≠ 0) {lo : ℕ} (hlo : ∀ i, lo ≤ (pos i).2) :
    lo + 1 ≤ lvl pos fq := sorry

theorem EE_denom {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (e U : ℕ)
    (hU : ∀ i, (pos i).1 = e → (pos i).2 + 1 ≤ U) : ∃ z : ℤ, (b : ℝ) ^ U * EE b pos fq e = z := sorry

/-- BLUEPRINT-6-CHECK J2 (used inside `es_res`, D4.4 (ii)): `2T − κ − 1 ≥ s`, and the exponents
`2T − κ − 1`, `3T − κ − 1` of `M₂`, `M₃` are honest, from `T ≥ s + λ + κ` -/
theorem es_res_J2 {s T lam : ℕ} (hT : s + lam + kap ≤ T) :
    s + kap + 1 ≤ 2 * T ∧ kap + 1 ≤ 3 * T := by
  unfold kap at hT ⊢; omega

/-- BLUEPRINT-6-CHECK J3 (used inside `es_res`, case `lvl < 2s + λ`): `μ − s ≥ λ + 1`, from D4.2 -/
theorem es_res_J3 (pos : ι → ℕ × ℕ) {fq : ι → ℤ} (h0 : fq ≠ 0) {s lam : ℕ}
    (hlo : ∀ i, s + lam ≤ (pos i).2) : lam + 1 ≤ lvl pos fq - s := by
  have := lvl_ge pos h0 hlo; omega

/-- D4.4: a non-resonant frequency vector has a small exponential sum -/
theorem es_res {b s T lam : ℕ} (hb : 2 ^ 80 ≤ b) (pos : ι → ℕ × ℕ)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3)
    (hlo : ∀ i, s + lam ≤ (pos i).2)
    (hhi2 : ∀ i, (pos i).1 = 2 → (pos i).2 + kap + 2 ≤ 2 * s + 2 * T)
    (hhi3 : ∀ i, (pos i).1 = 3 → (pos i).2 + kap + 2 ≤ 3 * s + 3 * T)
    (hT : s + lam + kap ≤ T) (hl : 1 ≤ lam)
    {n₀ : ℕ} (hn₀ : Nat.Coprime n₀ b) {fq : ι → ℤ} (hfq : fq ∈ Freq b pos) (h0 : fq ≠ 0)
    (hres : ¬ Res b lam pos fq n₀) :
    ‖∑ x ∈ range (b ^ T), ee (phase b pos fq (n₀ + x * b ^ s))‖
      < ((b : ℝ) ^ 14)⁻¹ * ((b ^ T : ℕ) : ℝ) := sorry

end config

end Conj6
