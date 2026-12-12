import Conj6

/-! # scratch-e: definitions and the statements of the E1 group (all `sorry`) -/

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

theorem ResK_congr {b lam K : ℕ} (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {a a' : ℕ}
    (h : a % b ^ lam = a' % b ^ lam) : ResK b lam K pos fq a ↔ ResK b lam K pos fq a' := sorry

theorem resWK_congr {b lam K : ℕ} (pos : ι → ℕ × ℕ) {a a' : ℕ} (h : a % b ^ lam = a' % b ^ lam) :
    resWK b lam K pos a = resWK b lam K pos a' := sorry

theorem resWK_nonneg (b lam K : ℕ) (pos : ι → ℕ × ℕ) (a : ℕ) : 0 ≤ resWK b lam K pos a := sorry

open Classical in
theorem card_resK_le {b : ℕ} (hb : 2 ≤ b) (lam K : ℕ) (pos : ι → ℕ × ℕ)
    (hinj : Function.Injective pos) (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) {fq : ι → ℤ}
    (hfq : fq ∈ Conj6.Freq b pos) (h0 : fq ≠ 0) (hW : Conj6.Wt b pos fq ≠ 0) :
    (((range (b ^ lam)).filter (fun a => ResK b lam K pos fq a)).card : ℝ)
      ≤ 6 * (K : ℝ) ^ 2 * ((b : ℝ) / 2) ^ lam := sorry

theorem sum_resWK_le {b : ℕ} (hb : 2 ≤ b) (lam K : ℕ) (pos : ι → ℕ × ℕ)
    (hinj : Function.Injective pos) (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3)
    (hp : ∀ i, (pos i).2 + 1 ≤ b) :
    ∑ a ∈ range (b ^ lam), resWK b lam K pos a
      ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι * (6 * (K : ℝ) ^ 2 * ((b : ℝ) / 2) ^ lam) := sorry

/-- E-D1: a low part divisible by no `p ^ lam` (`p ∣ b` prime) has `gcd(n₀, b^N) ∣ b^(lam-1)` -/
theorem gcd_dvd_of_primepow_free {b lam n₀ : ℕ} (hb : 2 ≤ b) (hl : 1 ≤ lam)
    (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀) (N : ℕ) :
    Nat.gcd n₀ (b ^ N) ∣ b ^ (lam - 1) := sorry

/-- E-D1: the factor `n₀` cancels -/
theorem dvd_of_mul_primepow_free {b lam n₀ N : ℕ} (hb : 2 ≤ b) (hl : 1 ≤ lam)
    (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀) (hN : 2 * lam ≤ N + 1) {Z : ℤ}
    (h : (b : ℤ) ^ N ∣ Z * (n₀ : ℤ)) : (b : ℤ) ^ lam ∣ Z := sorry

/-- `2^80·δ⁻²⁶·b^m < b^(m+κ+1)` for `δ = b⁻ᵈ`, `κ = 26d+1`, in ℕ -/
theorem big_ltK {b : ℕ} (hb : 2 ^ 80 ≤ b) (d m : ℕ) :
    2 ^ 80 * (b ^ d) ^ 26 * b ^ m < b ^ (m + (26 * d + 1) + 1) := sorry

theorem big_leK {b : ℕ} (hb : 2 ^ 80 ≤ b) (d : ℕ) : 2 ^ 68 * (b ^ d) ^ 22 ≤ b ^ (26 * d + 1) := sorry

/-- Lemma P as designed (E-D1): case `μ < 2s + λ`, the factor `n₀` kept -/
theorem res_of_g1K {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {s lam n₀ Q : ℕ} (hl : 1 ≤ lam)
    (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀) (hμ : s + 2 * lam + 1 ≤ Conj6.lvl pos fq)
    (hz : ∃ z : ℤ, (Q : ℝ) * ((b : ℝ) ^ s * (2 * n₀ * Conj6.EE b pos fq 2
      + 3 * (n₀ : ℝ) ^ 2 * Conj6.EE b pos fq 3)) = z) :
    ((b : ℤ) ^ lam) ∣ (Q : ℤ) * (2 * Conj6.numE b pos fq 2 + (n₀ : ℤ) * (3 * Conj6.numE b pos fq 3)) :=
  sorry

set_option maxRecDepth 20000 in
/-- Lemma P as designed: a non-resonant frequency vector has a small exponential sum; no coprimality -/
theorem es_resK {b s T lam d : ℕ} (hb : 2 ^ 80 ≤ b) (pos : ι → ℕ × ℕ)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3)
    (hlo : ∀ i, s + 2 * lam ≤ (pos i).2)
    (hhi2 : ∀ i, (pos i).1 = 2 → (pos i).2 + (26 * d + 1) + 2 ≤ 2 * s + 2 * T)
    (hhi3 : ∀ i, (pos i).1 = 3 → (pos i).2 + (26 * d + 1) + 2 ≤ 3 * s + 3 * T)
    (hT : s + lam + (26 * d + 1) ≤ T) (hl : 1 ≤ lam)
    {n₀ : ℕ} (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀) {fq : ι → ℤ} (h0 : fq ≠ 0)
    (hres : ¬ ResK b lam (b ^ (26 * d + 1)) pos fq n₀) :
    ‖∑ x ∈ range (b ^ T), ee (Conj6.phase b pos fq (n₀ + x * b ^ s))‖
      < ((b : ℝ) ^ d)⁻¹ * ((b ^ T : ℕ) : ℝ) := sorry

end config

/-- joint equidistribution on a fibre: at most `j` positions, a value per position, no coprimality -/
theorem joint_countK {b s T lam j ρ : ℕ} (hb : 2 ^ 100 ≤ b) (J : Finset (ℕ × ℕ)) (hJ : J.card ≤ j)
    (hpw : ∀ p ∈ J, p.1 = 2 ∨ p.1 = 3)
    (hlo : ∀ p ∈ J, s + 2 * lam ≤ p.2)
    (hhi2 : ∀ p ∈ J, p.1 = 2 → p.2 + kapE j ρ + 2 ≤ 2 * s + 2 * T)
    (hhi3 : ∀ p ∈ J, p.1 = 3 → p.2 + kapE j ρ + 2 ≤ 3 * s + 3 * T)
    (hpb : ∀ p ∈ J, p.2 + 1 ≤ b)
    (hT : s + lam + kapE j ρ ≤ T) (hl : 1 ≤ lam)
    {n₀ : ℕ} (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀)
    (hW : resWK b lam (b ^ kapE j ρ) (fun p : J => (p : ℕ × ℕ)) n₀ ≤ ((b : ℝ) ^ (j + ρ))⁻¹)
    (v : J → ℕ) (hv : ∀ p, v p < b) :
    |(((range (b ^ T)).filter
          (fun x => ∀ p : J, DigitSum.digit b p.1.2 ((n₀ + x * b ^ s) ^ p.1.1) = v p)).card : ℝ)
        - ((b ^ T : ℕ) : ℝ) * ((b : ℝ)⁻¹) ^ J.card|
      ≤ ((b ^ T : ℕ) : ℝ) * (2 * ((b : ℝ) ^ (J.card + ρ))⁻¹) := sorry

open Classical in
/-- **the exceptional set**: residues `a` modulo `b ^ lamE` that are divisible by `p ^ lamE` for a prime
`p ∣ b`, or whose total resonant weight over all sets of at most `j` positions exceeds `b ^ (-(j+ρ))` -/
noncomputable def excE (b j ρ σ : ℕ) : Finset ℕ :=
  (range (b ^ lamE b j ρ σ)).filter (fun a =>
    (∃ p ∈ b.primeFactors, p ^ lamE b j ρ σ ∣ a) ∨
      ((b : ℝ) ^ (j + ρ))⁻¹ < ∑ J ∈ famE b j,
        resWK b (lamE b j ρ σ) (b ^ kapE j ρ) (fun p : J => (p : ℕ × ℕ)) a)

theorem card_famE_le {b : ℕ} (hb : 4 ≤ b) (j : ℕ) : (famE b j).card ≤ b ^ (2 * j) := sorry

theorem card_div_le {b : ℕ} (hb : 2 ≤ b) (lam : ℕ) :
    ((range (b ^ lam)).filter (fun a => ∃ p ∈ b.primeFactors, p ^ lam ∣ a)).card ≤ b * (b / 2) ^ lam :=
  sorry

/-- **Proposition X as designed**: the exceptional set has proportion at most `b ^ (-σ)` -/
theorem card_excE_le {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) :
    (excE b j ρ σ).card * b ^ σ ≤ b ^ lamE b j ρ σ := sorry

/-- **Theorem E1** (fibre form): every pattern on at most `j` middle positions, for every low part outside
the exceptional set -/
theorem E1 {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) {s T n₀ : ℕ} (J : Finset (ℕ × ℕ)) (hJ : J.card ≤ j)
    (hpw : ∀ p ∈ J, p.1 = 2 ∨ p.1 = 3)
    (hlo : ∀ p ∈ J, s + 2 * lamE b j ρ σ ≤ p.2)
    (hhi2 : ∀ p ∈ J, p.1 = 2 → p.2 + kapE j ρ + 2 ≤ 2 * (s + T))
    (hhi3 : ∀ p ∈ J, p.1 = 3 → p.2 + kapE j ρ + 2 ≤ 3 * (s + T))
    (hpb : ∀ p ∈ J, p.2 + 1 ≤ b)
    (hT : s + lamE b j ρ σ + kapE j ρ ≤ T)
    (hn₀ : n₀ % b ^ lamE b j ρ σ ∉ excE b j ρ σ)
    (v : ℕ × ℕ → ℕ) (hv : ∀ p ∈ J, v p < b) :
    |(((range (b ^ T)).filter
          (fun x => ∀ p ∈ J, (n₀ + x * b ^ s) ^ p.1 / b ^ p.2 % b = v p)).card : ℝ)
        - (b : ℝ) ^ T / (b : ℝ) ^ J.card|
      ≤ 2 * (b : ℝ) ^ T / (b : ℝ) ^ (J.card + ρ) := sorry

/-- the middle positions for a low block of `s` digits and roots `H b^m + x b^s + a` -/
def midE (lamv kapv s m : ℕ) : Finset (ℕ × ℕ) :=
  ({2} : Finset ℕ) ×ˢ Icc (s + 2 * lamv) (2 * m - kapv - 2) ∪
    ({3} : Finset ℕ) ×ˢ Icc (s + 2 * lamv) (3 * m - kapv - 2)

/-- **Theorem E1** in the form of PROOF §0 (blocks `H`, low parts `a`, middle positions) -/
theorem E1_block {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) {s m H a : ℕ}
    (hs : lamE b j ρ σ ≤ s) (hm : 2 * s + lamE b j ρ σ + kapE j ρ ≤ m) (h3m : 3 * m ≤ b)
    (ha : a % b ^ lamE b j ρ σ ∉ excE b j ρ σ)
    (J : Finset (ℕ × ℕ)) (hJm : J ⊆ midE (lamE b j ρ σ) (kapE j ρ) s m) (hJ : J.card ≤ j)
    (v : ℕ × ℕ → ℕ) (hv : ∀ p ∈ J, v p < b) :
    |(((range (b ^ (m - s))).filter
          (fun x => ∀ p ∈ J, (H * b ^ m + x * b ^ s + a) ^ p.1 / b ^ p.2 % b = v p)).card : ℝ)
        - (b : ℝ) ^ (m - s) / (b : ℝ) ^ J.card|
      ≤ 2 * (b : ℝ) ^ (m - s) / (b : ℝ) ^ (J.card + ρ) := sorry

end Edge
