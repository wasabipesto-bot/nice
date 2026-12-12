import Conj6.Phase
import Conj6.LinCong

/-!
# `Conj6.Resonance`: resonances are congruences on the prefix; the prefix chosen by averaging
(BLUEPRINT-6 §4 D4.5–D4.8, §5.8; replaces PROOF §5)

Milestone S5. The injectivity hypothesis `hinj` is essential (BLUEPRINT-6-CHECK, D4.5: counterexample
`b = 6`, `pos = ((2,1),(2,1))`, `fq = (−17, −13)`); for `ι = ↥J` it is `Subtype.val_injective`.
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

section config
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- D4.5: the top non-zero frequency of a vector of non-zero weight is not divisible by `b` -/
theorem numE_not_dvd {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (hinj : Function.Injective pos)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) {fq : ι → ℤ} (hfq : fq ∈ Freq b pos) (h0 : fq ≠ 0)
    (hW : Wt b pos fq ≠ 0) : ¬ (b : ℤ) ∣ numE b pos fq 2 ∨ ¬ (b : ℤ) ∣ numE b pos fq 3 := sorry

/-- D4.3: resonance depends only on the prefix `a mod b ^ lam` -/
theorem Res_congr {b lam : ℕ} (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {a a' : ℕ}
    (h : a % b ^ lam = a' % b ^ lam) : Res b lam pos fq a ↔ Res b lam pos fq a' := sorry

open Classical in
/-- D4.7: few prefixes resonate with a given frequency vector of non-zero weight -/
theorem card_res_le {b : ℕ} (hb : 2 ≤ b) (lam : ℕ) (pos : ι → ℕ × ℕ) (hinj : Function.Injective pos)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) {fq : ι → ℤ} (hfq : fq ∈ Freq b pos) (h0 : fq ≠ 0)
    (hW : Wt b pos fq ≠ 0) :
    (((range (b ^ lam)).filter (fun a => Res b lam pos fq a)).card : ℝ)
      ≤ 6 * (b : ℝ) ^ (2 * kap) * ((b : ℝ) / 2) ^ lam := sorry

open Classical in
/-- the total weight of the frequency vectors that resonate with `a` -/
noncomputable def resW (b lam : ℕ) (pos : ι → ℕ × ℕ) (a : ℕ) : ℝ :=
  ∑ fq ∈ (Freq b pos).filter (fun fq => fq ≠ 0 ∧ Res b lam pos fq a), Wt b pos fq

open Classical in
theorem sum_resW_le {b : ℕ} (hb : 2 ≤ b) (lam : ℕ) (pos : ι → ℕ × ℕ) (hinj : Function.Injective pos)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) (hp : ∀ i, (pos i).2 + 1 ≤ b) :
    ∑ a ∈ range (b ^ lam), resW b lam pos a
      ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι * (6 * (b : ℝ) ^ (2 * kap) * ((b : ℝ) / 2) ^ lam) := sorry

end config

/-- D4.8: a prefix `a' ≡ -1 (mod b)` that is good for every configuration of a family -/
theorem exists_prefix {b lam : ℕ} (hb : 2 ^ 100 ≤ b) (hlam : 800 * (Nat.log 2 b + 1) ≤ lam)
    (𝒥 : Finset (Finset (ℕ × ℕ))) (h𝒥 : (𝒥.card : ℝ) ≤ (b : ℝ) ^ 5)
    (hJ : ∀ J ∈ 𝒥, J.card ≤ 4 ∧ ∀ p ∈ J, (p.1 = 2 ∨ p.1 = 3) ∧ p.2 + 1 ≤ b) :
    ∃ a' : ℕ, a' < b ^ lam ∧ a' % b = b - 1 ∧
      ∀ J ∈ 𝒥, resW b lam (fun p : J => (p : ℕ × ℕ)) a' ≤ ((b : ℝ) ^ 14)⁻¹ := sorry

end Conj6
