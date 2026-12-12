import ScratchE.Moments

/-! # scratch-e: statements about the roots of `I b` (all `sorry`): the law of large numbers, θ, E3 -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

/-! ## Facts about `Niceness.I b` (E-D3) -/

/-- a root of `I b` has exactly `LL b = (b+3)/5` digits -/
theorem root_len {b n : ℕ} (hb : 2 ≤ b) (h : n ∈ Niceness.I b) :
    b ^ (Conj6.LL b - 1) ≤ n ∧ n < b ^ Conj6.LL b := sorry

/-- `I b` is order-convex -/
theorem I_convex {b n₁ n n₂ : ℕ} (hb : 2 ≤ b) (h₁ : n₁ ∈ Niceness.I b) (h₂ : n₂ ∈ Niceness.I b)
    (h1 : n₁ ≤ n) (h2 : n ≤ n₂) : n ∈ Niceness.I b := sorry

/-- `I b` contains a block of `b ^ (LL b - 1)` consecutive integers -/
theorem card_I_ge {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    b ^ (Conj6.LL b - 1) ≤ (Niceness.I b).card := sorry

open Classical in
/-- the roots whose block of length `b ^ m` is not contained in `I b` -/
theorem card_partial_le {b m : ℕ} (hb : 2 ≤ b) :
    ((Niceness.I b).filter (fun n =>
        ¬ ∀ n' ∈ Finset.Ico (n / b ^ m * b ^ m) ((n / b ^ m + 1) * b ^ m), n' ∈ Niceness.I b)).card
      ≤ 2 * b ^ m := sorry

/-- a block is the disjoint union of its fibres -/
theorem card_block_fibres (b s T H : ℕ) (hb : 1 ≤ b) (P : ℕ → Prop) [DecidablePred P] :
    ((Ico (H * b ^ (s + T)) ((H + 1) * b ^ (s + T))).filter P).card
      = ∑ a ∈ range (b ^ s),
          ((range (b ^ T)).filter (fun x => P (H * b ^ (s + T) + a + x * b ^ s))).card := sorry

/-- all digits: his `distinctLetters` as the number of values of `n² / b^i % b`, `n³ / b^i % b` -/
theorem distinctLetters_eq {b : ℕ} (hb : 2 ≤ b) (n : ℕ) :
    Niceness.distinctLetters b n =
      ((range (Niceness.len b (n ^ 2))).image (fun i => n ^ 2 / b ^ i % b) ∪
        (range (Niceness.len b (n ^ 3))).image (fun i => n ^ 3 / b ^ i % b)).card := sorry

/-- the number of distinct values against the number of values missing from the positions of `G` -/
theorem distinct_vs_missing {b n : ℕ} (hb : 2 ≤ b) (hn : n ∈ Niceness.I b) (G : Finset (ℕ × ℕ))
    (hG : ∀ p ∈ G, (p.1 = 2 ∧ p.2 < 2 * Conj6.LL b - 1) ∨ (p.1 = 3 ∧ p.2 < 3 * Conj6.LL b - 2)) :
    b - missing b G n ≤ Niceness.distinctLetters b n ∧
      Niceness.distinctLetters b n + G.card ≤ (b - missing b G n) + b := sorry

/-! ## The law of large numbers over `I b` -/

def lamL (b : ℕ) : ℕ := lamE b (KL b) 2 1
def kapL (b : ℕ) : ℕ := kapE (KL b) 2
/-- the middle positions of the law of large numbers: `s = lamL b`, `m = LL b - 2` -/
def midL (b : ℕ) : Finset (ℕ × ℕ) := midE (lamL b) (kapL b) (lamL b) (Conj6.LL b - 2)

theorem paramsL {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    3 * lamL b + kapL b + 2 ≤ Conj6.LL b ∧ (midL b).card ≤ b ∧
      b ≤ (midL b).card + 6 * lamL b + 2 * kapL b + 12 ∧
      12 * lamL b + 4 * kapL b + 25 ≤ 4000 * (Nat.log 2 b + 1) ^ 2 ∧
      (∀ p ∈ midL b, (p.1 = 2 ∧ p.2 < 2 * Conj6.LL b - 1) ∨ (p.1 = 3 ∧ p.2 < 3 * Conj6.LL b - 2)) ∧
      ∀ H a : ℕ, a % b ^ lamL b ∉ excE b (KL b) 2 1 →
        GoodFibre b (KL b) 2 1 (lamL b) (Conj6.LL b - 2 - lamL b)
          (H * b ^ (lamL b + (Conj6.LL b - 2 - lamL b)) + a) (midL b) := sorry

/-- **the law of large numbers** for the number of distinct digit values among all digits of `n²`, `n³` -/
theorem LLN {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {t : ℝ} (ht : 0 < t) :
    (((Niceness.I b).filter (fun n =>
        t * Real.sqrt b + 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2
          < |(Niceness.distinctLetters b n : ℝ) - (1 - Real.exp (-1)) * b|)).card : ℝ)
      ≤ 3 / t ^ 2 * (Niceness.I b).card := sorry

/-- the same, with the uncovered roots shown: the form the proof gives before the two cases on `t` -/
theorem LLN_cov {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {t : ℝ} (ht : 0 < t) :
    (((Niceness.I b).filter (fun n =>
        t * Real.sqrt b + 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2
          < |(Niceness.distinctLetters b n : ℝ) - (1 - Real.exp (-1)) * b|)).card : ℝ)
      ≤ (3 / 2 / t ^ 2 + 3 / b) * (Niceness.I b).card := sorry

/-- the law of large numbers read from below: almost every root has at least `(1 - 1/e - ε) b` distinct
digit values -/
theorem almost_all_lower {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {ε : ℝ} (hε : 0 < ε)
    (hεb : 8000 * ((Nat.log 2 b : ℝ) + 1) ^ 2 ≤ ε * b) :
    (((Niceness.I b).filter (fun n =>
        (Niceness.distinctLetters b n : ℝ) < (1 - Real.exp (-1) - ε) * b)).card : ℝ)
      ≤ 12 / (ε ^ 2 * b) * (Niceness.I b).card := sorry

/-! ## θ in conjecture 6 -/

/-- `Conj6.T6` with the constant as a parameter -/
def Theta (num den : ℕ) : Prop :=
  ∃ B : ℕ, ∀ b : ℕ, B ≤ b → b % 5 ≠ 1 →
    ∃ n ℓ₂ ℓ₃ : ℕ, ℓ₂ + ℓ₃ = b ∧
      b ^ ℓ₂ ≤ b * n ^ 2 ∧ n ^ 2 < b ^ ℓ₂ ∧ b ^ ℓ₃ ≤ b * n ^ 3 ∧ n ^ 3 < b ^ ℓ₃ ∧
      ∃ P₂ P₃ : Finset ℕ, (∀ i ∈ P₂, i < ℓ₂) ∧ (∀ i ∈ P₃, i < ℓ₃) ∧
        num * b ≤ den *
          (P₂.image (fun i => n ^ 2 / b ^ i % b) ∪ P₃.image (fun i => n ^ 3 / b ^ i % b)).card

theorem T6_iff : Conj6.T6 ↔ Theta 633 1000 := Iff.rfl

/-- the numerical inequality behind θ = 0.6405 -/
theorem numericsT {y G π η : ℝ} (hy : (19999 : ℝ) / 100000 ≤ y) (hy1 : y ≤ 1)
    (hG : (79999 : ℝ) / 100000 ≤ G) (hπ : π ≤ Real.exp (-G)) (hη : η ≤ 1 / 1000000) :
    (6405 : ℝ) / 10000 ≤ y + (1 - y) * (1 - π - η) := sorry

/-- **θ = 0.6405**: the strengthening of `Conj6.T6_holds` -/
theorem theta_holds : Theta 6405 10000 := sorry

theorem T6_of_theta (h : Theta 6405 10000) : Conj6.T6 := sorry

/-- in his terms -/
theorem theta_I {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ n ∈ Niceness.I b, 6405 * b ≤ 10000 * Niceness.distinctLetters b n := sorry

/-- his conjecture 6 with θ = 0.6405 in place of 0.633 -/
theorem conj6_theta : ∃ B : ℕ, ∀ b : ℕ, B ≤ b → Niceness.Admissible b →
    ∃ n ∈ Niceness.I b, (6405 / 10000 : ℝ) * b ≤ Niceness.distinctLetters b n := sorry

/-! ## E3: the middle given the edges -/

/-- **Theorem E3** for a union of blocks `H ∈ 𝓗` and an event `P` on (top block, low block) -/
theorem E3 {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) {s T : ℕ} (J : Finset (ℕ × ℕ)) (hJ : J.card ≤ j)
    (hpw : ∀ p ∈ J, p.1 = 2 ∨ p.1 = 3)
    (hlo : ∀ p ∈ J, s + 2 * lamE b j ρ σ ≤ p.2)
    (hhi2 : ∀ p ∈ J, p.1 = 2 → p.2 + kapE j ρ + 2 ≤ 2 * (s + T))
    (hhi3 : ∀ p ∈ J, p.1 = 3 → p.2 + kapE j ρ + 2 ≤ 3 * (s + T))
    (hpb : ∀ p ∈ J, p.2 + 1 ≤ b)
    (hs : lamE b j ρ σ ≤ s) (hT : s + lamE b j ρ σ + kapE j ρ ≤ T)
    (v : ℕ × ℕ → ℕ) (hv : ∀ p ∈ J, v p < b)
    (𝓗 : Finset ℕ) (P : ℕ → ℕ → Prop) [∀ H a, Decidable (P H a)] (S : Finset ℕ)
    (hS : S = (𝓗.biUnion (fun H => Ico (H * b ^ (s + T)) ((H + 1) * b ^ (s + T)))).filter
      (fun n => P (n / b ^ (s + T)) (n % b ^ s))) :
    |((S.filter (fun n => ∀ p ∈ J, n ^ p.1 / b ^ p.2 % b = v p)).card : ℝ)
        - (S.card : ℝ) / (b : ℝ) ^ J.card|
      ≤ 2 * (S.card : ℝ) / (b : ℝ) ^ (J.card + ρ)
        + ((S.filter (fun n => n % b ^ lamE b j ρ σ ∈ excE b j ρ σ)).card : ℝ) := sorry

end Edge
