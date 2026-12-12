import Conj6.Fourier
import Conj6.ExpSum
import Conj6.Params

/-!
# `Conj6.Phase`: the phase as a cubic in `x`; non-resonant vectors have small sums (BLUEPRINT-6 §4
D4.1–D4.4, §5.7)

Milestone S3. Imports `Conj6.Params` for `kap` (not in the blueprint's §3.3 graph; `Params` imports only
Mathlib). `es_res_J2`, `es_res_J3` are the one-line inequalities J2, J3 of BLUEPRINT-6-CHECK, stated as
lemmas next to `es_res` (whose statement is unchanged: its hypothesis `hT` gives J2, and `lvl_ge` (D4.2)
with `hlo` gives J3). The proof of `es_res` is split into `res_of_g2` (case `lvl ≥ 2s + λ`, `c = 1`),
`res_of_g1` (case `lvl < 2s + λ`, `c = 2`), `g1_int` (the `M₁` integrality) and the size bounds `big_lt`,
`big_le` (in ℕ, cast up); `le_lvl` is the helper of `numE_spec` and `lvl_ge` (runner S3).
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
      + (b : ℝ) ^ (3 * s) * EE b pos fq 3 * (x : ℝ) ^ 3 := by
  have hR : ((n₀ : ℝ) ^ 2 * EE b pos fq 2 + (n₀ : ℝ) ^ 3 * EE b pos fq 3)
      + (b : ℝ) ^ s * (2 * n₀ * EE b pos fq 2 + 3 * (n₀ : ℝ) ^ 2 * EE b pos fq 3) * x
      + (b : ℝ) ^ (2 * s) * (EE b pos fq 2 + 3 * n₀ * EE b pos fq 3) * (x : ℝ) ^ 2
      + (b : ℝ) ^ (3 * s) * EE b pos fq 3 * (x : ℝ) ^ 3
      = (((n₀ + x * b ^ s : ℕ) : ℝ)) ^ 2 * EE b pos fq 2
        + (((n₀ + x * b ^ s : ℕ) : ℝ)) ^ 3 * EE b pos fq 3 := by
    push_cast; ring
  rw [hR]
  unfold phase EE
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rcases hpw i with h | h <;> simp [h] <;> ring

/-- the level bounds every position carrying a non-zero frequency -/
theorem le_lvl (pos : ι → ℕ × ℕ) {fq : ι → ℤ} {i : ι} (hi : fq i ≠ 0) :
    (pos i).2 + 1 ≤ lvl pos fq := by
  unfold lvl
  exact Finset.le_sup (f := fun i => (pos i).2 + 1) (Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩)

/-- D4.2 -/
theorem numE_spec {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (e : ℕ) :
    (numE b pos fq e : ℝ) = (b : ℝ) ^ lvl pos fq * EE b pos fq e := by
  have hb0 : (b : ℝ) ≠ 0 := by positivity
  unfold numE EE
  push_cast
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  by_cases he : (pos i).1 = e
  · simp only [he, ite_true]
    by_cases hi : fq i = 0
    · simp [hi]
    · have hle := le_lvl pos hi
      have hp : (b : ℝ) ^ lvl pos fq
          = (b : ℝ) ^ (lvl pos fq - ((pos i).2 + 1)) * (b : ℝ) ^ ((pos i).2 + 1) := by
        rw [← pow_add, Nat.sub_add_cancel hle]
      rw [hp]; field_simp
  · simp [he]

/-- D4.2: the level of a non-zero vector is above every position's lower bound -/
theorem lvl_ge (pos : ι → ℕ × ℕ) {fq : ι → ℤ} (h0 : fq ≠ 0) {lo : ℕ} (hlo : ∀ i, lo ≤ (pos i).2) :
    lo + 1 ≤ lvl pos fq := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h0
  have := le_lvl pos hi
  have := hlo i
  omega

theorem EE_denom {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (e U : ℕ)
    (hU : ∀ i, (pos i).1 = e → (pos i).2 + 1 ≤ U) : ∃ z : ℤ, (b : ℝ) ^ U * EE b pos fq e = z := by
  have hb0 : (b : ℝ) ≠ 0 := by positivity
  refine ⟨∑ i, if (pos i).1 = e then fq i * (b : ℤ) ^ (U - ((pos i).2 + 1)) else 0, ?_⟩
  unfold EE
  push_cast
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  by_cases he : (pos i).1 = e
  · simp only [he, ite_true]
    have hp : (b : ℝ) ^ U
        = (b : ℝ) ^ (U - ((pos i).2 + 1)) * (b : ℝ) ^ ((pos i).2 + 1) := by
      rw [← pow_add, Nat.sub_add_cancel (hU i he)]
    rw [hp]; field_simp
  · simp [he]

/-- BLUEPRINT-6-CHECK J2 (used inside `es_res`, D4.4 (ii)): `2T − κ − 1 ≥ s`, and the exponents
`2T − κ − 1`, `3T − κ − 1` of `M₂`, `M₃` are honest, from `T ≥ s + λ + κ` -/
theorem es_res_J2 {s T lam : ℕ} (hT : s + lam + kap ≤ T) :
    s + kap + 1 ≤ 2 * T ∧ kap + 1 ≤ 3 * T := by
  unfold kap at hT ⊢; omega

/-- BLUEPRINT-6-CHECK J3 (used inside `es_res`, case `lvl < 2s + λ`): `μ − s ≥ λ + 1`, from D4.2 -/
theorem es_res_J3 (pos : ι → ℕ × ℕ) {fq : ι → ℤ} (h0 : fq ≠ 0) {s lam : ℕ}
    (hlo : ∀ i, s + lam ≤ (pos i).2) : lam + 1 ≤ lvl pos fq - s := by
  have := lvl_ge pos h0 hlo; omega

/-- D4.4, case `μ ≥ 2s + λ`: `Q·γ₂ ∈ ℤ` gives the resonance with `c = 1` -/
theorem res_of_g2 {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {s lam n₀ Q : ℕ}
    (hμ : 2 * s + lam ≤ lvl pos fq)
    (hz : ∃ z : ℤ, (Q : ℝ) * ((b : ℝ) ^ (2 * s) * (EE b pos fq 2 + 3 * n₀ * EE b pos fq 3)) = z) :
    ((b : ℤ) ^ lam) ∣ (Q : ℤ) * (1 * numE b pos fq 2 + (n₀ : ℤ) * (3 * numE b pos fq 3)) := by
  obtain ⟨z, hz⟩ := hz
  obtain ⟨r, hr⟩ : ∃ r, lvl pos fq = 2 * s + lam + r := ⟨_, (Nat.add_sub_of_le hμ).symm⟩
  have hA := numE_spec hb pos fq 2
  have hB := numE_spec hb pos fq 3
  have hR : (Q : ℤ) * (1 * numE b pos fq 2 + (n₀ : ℤ) * (3 * numE b pos fq 3)) * (b : ℤ) ^ (2 * s)
      = z * (b : ℤ) ^ r * (b : ℤ) ^ lam * (b : ℤ) ^ (2 * s) := by
    have : (((Q : ℤ) * (1 * numE b pos fq 2 + (n₀ : ℤ) * (3 * numE b pos fq 3))
        * (b : ℤ) ^ (2 * s) : ℤ) : ℝ)
        = ((z * (b : ℤ) ^ r * (b : ℤ) ^ lam * (b : ℤ) ^ (2 * s) : ℤ) : ℝ) := by
      push_cast
      rw [hA, hB, ← hz, hr]
      ring
    exact_mod_cast this
  have hb0 : (b : ℤ) ^ (2 * s) ≠ 0 := pow_ne_zero _ (by exact_mod_cast (by omega : b ≠ 0))
  have hR' := mul_right_cancel₀ hb0 hR
  exact ⟨z * (b : ℤ) ^ r, by rw [hR']; ring⟩

/-- D4.4, case `μ < 2s + λ`: `Q·γ₁ ∈ ℤ` gives the resonance with `c = 2` (`n₀` coprime to `b`) -/
theorem res_of_g1 {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {s lam n₀ Q : ℕ}
    (hn₀ : Nat.Coprime n₀ b) (hμ : s + lam + 1 ≤ lvl pos fq)
    (hz : ∃ z : ℤ, (Q : ℝ) * ((b : ℝ) ^ s * (2 * n₀ * EE b pos fq 2
      + 3 * (n₀ : ℝ) ^ 2 * EE b pos fq 3)) = z) :
    ((b : ℤ) ^ lam) ∣ (Q : ℤ) * (2 * numE b pos fq 2 + (n₀ : ℤ) * (3 * numE b pos fq 3)) := by
  obtain ⟨z, hz⟩ := hz
  obtain ⟨m, hm⟩ : ∃ m, lvl pos fq = s + m := ⟨_, (Nat.add_sub_of_le (by omega)).symm⟩
  have hA := numE_spec hb pos fq 2
  have hB := numE_spec hb pos fq 3
  have hR : (Q : ℤ) * (2 * numE b pos fq 2 + (n₀ : ℤ) * (3 * numE b pos fq 3)) * (n₀ : ℤ)
      * (b : ℤ) ^ s = z * (b : ℤ) ^ m * (b : ℤ) ^ s := by
    have : (((Q : ℤ) * (2 * numE b pos fq 2 + (n₀ : ℤ) * (3 * numE b pos fq 3)) * (n₀ : ℤ)
        * (b : ℤ) ^ s : ℤ) : ℝ) = ((z * (b : ℤ) ^ m * (b : ℤ) ^ s : ℤ) : ℝ) := by
      push_cast
      rw [hA, hB, ← hz, hm]
      ring
    exact_mod_cast this
  have hb0 : (b : ℤ) ^ s ≠ 0 := pow_ne_zero _ (by exact_mod_cast (by omega : b ≠ 0))
  have hR' := mul_right_cancel₀ hb0 hR
  have hdvd : (b : ℤ) ^ m ∣ (Q : ℤ) * (2 * numE b pos fq 2 + (n₀ : ℤ) * (3 * numE b pos fq 3))
      * (n₀ : ℤ) := ⟨z, by rw [hR']; ring⟩
  have hcop : IsCoprime ((b : ℤ) ^ m) (n₀ : ℤ) :=
    (Nat.isCoprime_iff_coprime.2 hn₀.symm).pow_left
  exact (pow_dvd_pow _ (by omega : lam ≤ m)).trans (hcop.dvd_of_dvd_mul_right hdvd)

/-- D4.4: `γ₁ · b ^ (μ − s) = n₀ (2𝐀 + 3 n₀ 𝐁)`, an integer (the `M₁` of the chain) -/
theorem g1_int {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {s n₀ : ℕ}
    (hμ : s ≤ lvl pos fq) :
    ∃ z : ℤ, (b : ℝ) ^ s * (2 * n₀ * EE b pos fq 2 + 3 * (n₀ : ℝ) ^ 2 * EE b pos fq 3)
      * ((b ^ (lvl pos fq - s) : ℕ) : ℝ) = z := by
  refine ⟨(n₀ : ℤ) * (2 * numE b pos fq 2 + 3 * n₀ * numE b pos fq 3), ?_⟩
  obtain ⟨m, hm⟩ : ∃ m, lvl pos fq = s + m := ⟨_, (Nat.add_sub_of_le hμ).symm⟩
  push_cast
  rw [numE_spec hb pos fq 2, numE_spec hb pos fq 3, hm, Nat.add_sub_cancel_left]
  ring

/-- D4.4 (i), (ii) and the `M₁` clause: `2^80·δ⁻²⁶·b^m < b^(m+366)` for `δ = b⁻¹⁴`, in ℕ -/
theorem big_lt {b : ℕ} (hb : 2 ^ 80 ≤ b) (m : ℕ) :
    2 ^ 80 * (b ^ 14) ^ 26 * b ^ m < b ^ (m + 366) := by
  have h2 : 2 ≤ b := le_trans (by norm_num) hb
  have hsq : 2 ^ 80 < b ^ 2 := lt_of_le_of_lt hb (by nlinarith)
  have hP : 0 < (b ^ 14) ^ 26 * b ^ m := by
    have : 0 < b := by omega
    positivity
  calc 2 ^ 80 * (b ^ 14) ^ 26 * b ^ m = 2 ^ 80 * ((b ^ 14) ^ 26 * b ^ m) := by ring
    _ < b ^ 2 * ((b ^ 14) ^ 26 * b ^ m) := Nat.mul_lt_mul_of_pos_right hsq hP
    _ = b ^ (m + 366) := by ring

/-- D4.4: `Q ≤ 2^68·δ⁻²² ≤ b^κ` for `δ = b⁻¹⁴`, in ℕ -/
theorem big_le {b : ℕ} (hb : 2 ^ 80 ≤ b) : 2 ^ 68 * (b ^ 14) ^ 22 ≤ b ^ kap := by
  have h2 : 2 ≤ b := le_trans (by norm_num) hb
  calc 2 ^ 68 * (b ^ 14) ^ 22 ≤ b * (b ^ 14) ^ 22 :=
        Nat.mul_le_mul_right _ (le_trans (by norm_num) hb)
    _ = b ^ (14 * 22 + 1) := by rw [← pow_mul, ← pow_succ']
    _ ≤ b ^ kap := Nat.pow_le_pow_right (by omega) (by unfold kap; norm_num)

set_option maxRecDepth 20000 in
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
      < ((b : ℝ) ^ 14)⁻¹ * ((b ^ T : ℕ) : ℝ) := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hk : kap = 365 := rfl
  obtain ⟨γ, hγ0, hγ1, hγ2, hγ3⟩ : ∃ γ : ℕ → ℝ,
      γ 0 = (n₀ : ℝ) ^ 2 * EE b pos fq 2 + (n₀ : ℝ) ^ 3 * EE b pos fq 3 ∧
      γ 1 = (b : ℝ) ^ s * (2 * n₀ * EE b pos fq 2 + 3 * (n₀ : ℝ) ^ 2 * EE b pos fq 3) ∧
      γ 2 = (b : ℝ) ^ (2 * s) * (EE b pos fq 2 + 3 * n₀ * EE b pos fq 3) ∧
      γ 3 = (b : ℝ) ^ (3 * s) * EE b pos fq 3 :=
    ⟨fun k => if k = 0 then (n₀ : ℝ) ^ 2 * EE b pos fq 2 + (n₀ : ℝ) ^ 3 * EE b pos fq 3
      else if k = 1 then (b : ℝ) ^ s * (2 * n₀ * EE b pos fq 2 + 3 * (n₀ : ℝ) ^ 2 * EE b pos fq 3)
      else if k = 2 then (b : ℝ) ^ (2 * s) * (EE b pos fq 2 + 3 * n₀ * EE b pos fq 3)
      else (b : ℝ) ^ (3 * s) * EE b pos fq 3, by simp, by simp, by simp, by simp⟩
  by_contra hcon
  rw [not_lt] at hcon
  have hS : ((b : ℝ) ^ 14)⁻¹ * ((b ^ T : ℕ) : ℝ) ≤ ‖∑ x ∈ range (b ^ T),
      ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖ := by
    refine hcon.trans (le_of_eq ?_)
    congr 1
    refine Finset.sum_congr rfl (fun x _ => ?_)
    rw [phase_poly b s pos hpw fq n₀ x, hγ0, hγ1, hγ2, hγ3]
  have hδ : (0 : ℝ) < ((b : ℝ) ^ 14)⁻¹ := by positivity
  have hδ1 : ((b : ℝ) ^ 14)⁻¹ ≤ 1 :=
    inv_le_one_of_one_le₀ (one_le_pow₀ (by exact_mod_cast (by omega : 1 ≤ b)))
  -- (i): `γ₃ M₃ ∈ ℤ`, `M₃ = b ^ (3T − κ − 1)`
  have h3 : ∃ z : ℤ, γ 3 * ((b ^ (3 * T - kap - 1) : ℕ) : ℝ) = z := by
    obtain ⟨z, hz⟩ := EE_denom hb2 pos fq 3 (3 * s + (3 * T - kap - 1))
      (fun i hi => by have := hhi3 i hi; omega)
    refine ⟨z, ?_⟩
    rw [← hz, hγ3]; push_cast; ring
  -- (ii): `Q₃ γ₃ ∈ ℤ → Q₃² γ₂ M₂ ∈ ℤ`, `M₂ = b ^ (2T − κ − 1)`, `2T − κ − 1 ≥ s` (J2)
  have h2 : ∀ Q₃ : ℕ, (∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z) →
      ∃ z : ℤ, (Q₃ : ℝ) ^ 2 * γ 2 * ((b ^ (2 * T - kap - 1) : ℕ) : ℝ) = z := by
    rintro Q₃ ⟨z, hz⟩
    obtain ⟨m, hm⟩ : ∃ m, 2 * T - kap - 1 = s + m := ⟨2 * T - kap - 1 - s, by omega⟩
    obtain ⟨w, hw⟩ := EE_denom hb2 pos fq 2 (3 * s + m)
      (fun i hi => by have := hhi2 i hi; omega)
    refine ⟨(Q₃ : ℤ) ^ 2 * w + 3 * n₀ * Q₃ * z * (b : ℤ) ^ m, ?_⟩
    push_cast
    rw [← hw, ← hz, hγ2, hγ3, hm]
    ring
  have hX3 : 2 ^ 80 * (((b : ℝ) ^ 14)⁻¹)⁻¹ ^ 26 * ((b ^ (3 * T - kap - 1) : ℕ) : ℝ)
      < ((b ^ T : ℕ) : ℝ) ^ 3 := by
    rw [inv_inv]
    have h := big_lt hb (3 * T - kap - 1)
    rw [show 3 * T - kap - 1 + 366 = T * 3 by omega, pow_mul] at h
    exact_mod_cast h
  have hX2 : 2 ^ 80 * (((b : ℝ) ^ 14)⁻¹)⁻¹ ^ 26 * ((b ^ (2 * T - kap - 1) : ℕ) : ℝ)
      < ((b ^ T : ℕ) : ℝ) ^ 2 := by
    rw [inv_inv]
    have h := big_lt hb (2 * T - kap - 1)
    rw [show 2 * T - kap - 1 + 366 = T * 2 by omega, pow_mul] at h
    exact_mod_cast h
  obtain ⟨Q, hQ1, hQle, -, hQ2, hQ1c⟩ := es_chain γ (b ^ T) (((b : ℝ) ^ 14)⁻¹) hδ hδ1 hS
    (b ^ (3 * T - kap - 1)) (b ^ (2 * T - kap - 1)) (pow_pos (by omega) _) (pow_pos (by omega) _)
    h3 hX3 h2 hX2
  have hQk : Q ≤ b ^ kap := by
    have h := big_le hb
    have : (Q : ℝ) ≤ ((b ^ kap : ℕ) : ℝ) := by
      refine hQle.trans ?_
      rw [inv_inv]; exact_mod_cast h
    exact_mod_cast this
  apply hres
  by_cases hμ : 2 * s + lam ≤ lvl pos fq
  · -- case `μ ≥ 2s + λ`: `c = 1`
    refine ⟨1, by simp, Q, Finset.mem_Icc.2 ⟨hQ1, hQk⟩, res_of_g2 hb2 pos fq hμ ?_⟩
    rw [← hγ2]; exact hQ2
  · -- case `μ < 2s + λ`: `c = 2`, `M₁ = b ^ (μ − s)`, `μ − s ≥ λ + 1` (J3)
    have hμ1 := lvl_ge pos h0 hlo
    refine ⟨2, by simp, Q, Finset.mem_Icc.2 ⟨hQ1, hQk⟩, res_of_g1 hb2 pos fq hn₀ hμ1 ?_⟩
    rw [← hγ1]
    refine hQ1c (b ^ (lvl pos fq - s)) (pow_pos (by omega) _) ?_ ?_
    · rw [hγ1]; exact g1_int hb2 pos fq (by omega)
    · rw [inv_inv]
      have h := big_lt hb (lvl pos fq - s)
      have hle : b ^ (lvl pos fq - s + 366) ≤ b ^ T := Nat.pow_le_pow_right (by omega) (by omega)
      exact_mod_cast h.trans_le hle

end config

end Conj6
