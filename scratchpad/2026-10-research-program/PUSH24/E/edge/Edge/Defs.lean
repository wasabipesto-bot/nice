import Conj6

/-! # Edge.Defs: the definitions of BLUEPRINT-E §1.2 and §5.1

Parameters, positions, the resonance `ResK`, the exceptional set `excE`, the middle positions, the
missing-value count, `GoodFibre`, the parameters of the law of large numbers and of θ, `Theta`. -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

/-- `κ = 26 d + 1` with `d = 3 j + ρ` -/
def kapE (j ρ : ℕ) : ℕ := 26 * (3 * j + ρ) + 1

/-- the exponent of the modulus of the exceptional set -/
def lamE (b j ρ σ : ℕ) : ℕ := (161 * j + 53 * ρ + σ + 3) * (Nat.log 2 b + 1)

/-- all positions `(e, t)`, `e ∈ {2, 3}`, `t < b` -/
def posE (b : ℕ) : Finset (ℕ × ℕ) := ({2, 3} : Finset ℕ) ×ˢ range b

/-- the sets of at most `j` positions -/
def famE (b j : ℕ) : Finset (Finset (ℕ × ℕ)) := (posE b).powerset.filter (fun J => J.card ≤ j)

section config
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `Conj6.Res` with the bound `K` on the multiplier `Q` as a parameter -/
def ResK (b lam K : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (a : ℕ) : Prop :=
  ∃ c ∈ ({1, 2} : Finset ℤ), ∃ Q ∈ Icc 1 K,
    ((b : ℤ) ^ lam) ∣ (Q : ℤ) * (c * Conj6.numE b pos fq 2 + (a : ℤ) * (3 * Conj6.numE b pos fq 3))

open Classical in
/-- the total weight of the frequency vectors that resonate with `a` -/
noncomputable def resWK (b lam K : ℕ) (pos : ι → ℕ × ℕ) (a : ℕ) : ℝ :=
  ∑ fq ∈ (Conj6.Freq b pos).filter (fun fq => fq ≠ 0 ∧ ResK b lam K pos fq a), Conj6.Wt b pos fq

/-- `Conj6.Res` is the case `K = b ^ 365` -/
theorem Res_iff_ResK (b lam : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (a : ℕ) :
    Conj6.Res b lam pos fq a ↔ ResK b lam (b ^ Conj6.kap) pos fq a := Iff.rfl

end config

open Classical in
/-- **the exceptional set**: residues `a` modulo `b ^ lamE` that are divisible by `p ^ lamE` for a prime
`p ∣ b`, or whose total resonant weight over all sets of at most `j` positions exceeds `b ^ (-(j+ρ))` -/
noncomputable def excE (b j ρ σ : ℕ) : Finset ℕ :=
  (range (b ^ lamE b j ρ σ)).filter (fun a =>
    (∃ p ∈ b.primeFactors, p ^ lamE b j ρ σ ∣ a) ∨
      ((b : ℝ) ^ (j + ρ))⁻¹ < ∑ J ∈ famE b j,
        resWK b (lamE b j ρ σ) (b ^ kapE j ρ) (fun p : J => (p : ℕ × ℕ)) a)

/-- the middle positions for a low block of `s` digits and roots `H b^m + x b^s + a` -/
def midE (lamv kapv s m : ℕ) : Finset (ℕ × ℕ) :=
  ({2} : Finset ℕ) ×ˢ Icc (s + 2 * lamv) (2 * m - kapv - 2) ∪
    ({3} : Finset ℕ) ×ˢ Icc (s + 2 * lamv) (3 * m - kapv - 2)

/-- the digit at position `p = (e, t)` of the root `n`: digit `t` of `n ^ e` -/
def dg (b : ℕ) (p : ℕ × ℕ) (n : ℕ) : ℕ := n ^ p.1 / b ^ p.2 % b

/-- the number of values `v < b` that occur at no position of `G` -/
def missing (b : ℕ) (G : Finset (ℕ × ℕ)) (n : ℕ) : ℕ :=
  ((range b).filter (fun v => ∀ p ∈ G, dg b p n ≠ v)).card

/-- the hypotheses of E1 for a set `G` of positions and a fibre `x ↦ n₀ + x b^s`, `x < b^T` -/
def GoodFibre (b j ρ σ s T n₀ : ℕ) (G : Finset (ℕ × ℕ)) : Prop :=
  (∀ p ∈ G, (p.1 = 2 ∨ p.1 = 3) ∧ s + 2 * lamE b j ρ σ ≤ p.2 ∧
      (p.1 = 2 → p.2 + kapE j ρ + 2 ≤ 2 * (s + T)) ∧
      (p.1 = 3 → p.2 + kapE j ρ + 2 ≤ 3 * (s + T)) ∧ p.2 + 1 ≤ b) ∧
    s + lamE b j ρ σ + kapE j ρ ≤ T ∧ n₀ % b ^ lamE b j ρ σ ∉ excE b j ρ σ

/-- the order of the Bonferroni truncation, and the number of joint positions, for the law of large
numbers -/
def KL (b : ℕ) : ℕ := 2 * (Nat.log 2 b + 1) + 6

def lamL (b : ℕ) : ℕ := lamE b (KL b) 2 1
def kapL (b : ℕ) : ℕ := kapE (KL b) 2
/-- the middle positions of the law of large numbers: `s = lamL b`, `m = LL b - 2` -/
def midL (b : ℕ) : Finset (ℕ × ℕ) := midE (lamL b) (kapL b) (lamL b) (Conj6.LL b - 2)

/-- `Conj6.T6` with the constant as a parameter -/
def Theta (num den : ℕ) : Prop :=
  ∃ B : ℕ, ∀ b : ℕ, B ≤ b → b % 5 ≠ 1 →
    ∃ n ℓ₂ ℓ₃ : ℕ, ℓ₂ + ℓ₃ = b ∧
      b ^ ℓ₂ ≤ b * n ^ 2 ∧ n ^ 2 < b ^ ℓ₂ ∧ b ^ ℓ₃ ≤ b * n ^ 3 ∧ n ^ 3 < b ^ ℓ₃ ∧
      ∃ P₂ P₃ : Finset ℕ, (∀ i ∈ P₂, i < ℓ₂) ∧ (∀ i ∈ P₃, i < ℓ₃) ∧
        num * b ≤ den *
          (P₂.image (fun i => n ^ 2 / b ^ i % b) ∪ P₃.image (fun i => n ^ 3 / b ^ i % b)).card

theorem T6_iff : Conj6.T6 ↔ Theta 633 1000 := Iff.rfl

/-! ## θ: parameters (BLUEPRINT-E §5.1) -/

def lamT (b : ℕ) : ℕ := lamE b 10 1 2
def kapT : ℕ := kapE 10 1
def ssT (b : ℕ) : ℕ := (Conj6.LL b - 1 - lamT b - kapT) / 2
def TTT (b : ℕ) : ℕ := Conj6.LL b - 1 - ssT b
def midT (b : ℕ) : Finset (ℕ × ℕ) := midE (lamT b) kapT (ssT b) (Conj6.LL b - 1)
def P2T (b : ℕ) : Finset ℕ :=
  Ico (lamT b) (ssT b) ∪ Icc (ssT b + 2 * lamT b) (2 * (Conj6.LL b - 1) - kapT - 2)
def P3T (b : ℕ) : Finset ℕ :=
  Ico (lamT b) (ssT b) ∪ Icc (ssT b + 2 * lamT b) (3 * (Conj6.LL b - 1) - kapT - 2)

end Edge
