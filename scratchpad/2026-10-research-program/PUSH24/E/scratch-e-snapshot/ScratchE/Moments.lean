import ScratchE.Defs

/-! # scratch-e: statements of the moment group (all `sorry`) -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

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

/-- Bonferroni for a product `∏ (1 - a p)`, `0 ≤ a p ≤ 1`: the signed sum over the sets of fewer than `K`
elements errs by at most the sum over the sets of exactly `K` elements -/
theorem prod_one_sub_bonf {P : Type*} [DecidableEq P] (G : Finset P) (a : P → ℝ)
    (h0 : ∀ p ∈ G, 0 ≤ a p) (h1 : ∀ p ∈ G, a p ≤ 1) (K : ℕ) :
    |∏ p ∈ G, (1 - a p)
        - ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p|
      ≤ ∑ J ∈ G.powersetCard K, ∏ p ∈ J, a p := sorry

/-- E1 summed over the `#U ^ #J` patterns with values in `U` -/
theorem count_in_set {b j ρ σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b j ρ σ s T n₀ G) {J : Finset (ℕ × ℕ)} (hJG : J ⊆ G) (hJ : J.card ≤ j)
    {U : Finset ℕ} (hU : U ⊆ range b) :
    |(((range (b ^ T)).filter (fun x => ∀ p ∈ J, dg b p (n₀ + x * b ^ s) ∈ U)).card : ℝ)
        - (b : ℝ) ^ T * ((U.card : ℝ) / b) ^ J.card|
      ≤ (b : ℝ) ^ T * ((U.card : ℝ) / b) ^ J.card * (2 / (b : ℝ) ^ ρ) := sorry

/-- **the moment lemma** (E-D2): the number of `x` whose middle digits avoid the set `U` of values -/
theorem count_avoid {b j ρ σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) (hρ : 1 ≤ ρ) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b j ρ σ s T n₀ G) {U : Finset ℕ} (hU : U ⊆ range b) {K : ℕ} (hK : K ≤ j) :
    |(((range (b ^ T)).filter (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U)).card : ℝ)
        - (b : ℝ) ^ T * (1 - (U.card : ℝ) / b) ^ G.card|
      ≤ (b : ℝ) ^ T * (2 / (b : ℝ) ^ ρ * (1 + (U.card : ℝ) / b) ^ G.card
          + 3 * (G.card.choose K : ℝ) * ((U.card : ℝ) / b) ^ K) := sorry

/-- binomial moments of the number of missing values, every order `q` (E2 for `A = {0}`) -/
theorem binom_moment {b j ρ σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) (hρ : 1 ≤ ρ) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b j ρ σ s T n₀ G) {K : ℕ} (hK : K ≤ j) (q : ℕ) :
    |∑ x ∈ range (b ^ T), ((missing b G (n₀ + x * b ^ s)).choose q : ℝ)
        - (b : ℝ) ^ T * (b.choose q : ℝ) * (1 - (q : ℝ) / b) ^ G.card|
      ≤ (b : ℝ) ^ T * (b.choose q : ℝ) * (2 / (b : ℝ) ^ ρ * (1 + (q : ℝ) / b) ^ G.card
          + 3 * (G.card.choose K : ℝ) * ((q : ℝ) / b) ^ K) := sorry

/-- the order of the Bonferroni truncation, and the number of joint positions, for the law of large
numbers -/
def KL (b : ℕ) : ℕ := 2 * (Nat.log 2 b + 1) + 6

/-- the tail: `3 · C(g, K) (q/b)^K ≤ 1/(2 b²)` for `q ≤ 2`, `g ≤ b`, `K = KL b` -/
theorem tail_small {b g q : ℕ} (hb : 2 ^ 100 ≤ b) (hg : g ≤ b) (hq : q ≤ 2) :
    3 * (g.choose (KL b) : ℝ) * ((q : ℝ) / b) ^ KL b ≤ 1 / (2 * (b : ℝ) ^ 2) := sorry

theorem one_add_pow_le {b g q : ℕ} (hb : 2 ≤ b) (hg : g ≤ b) (hq : q ≤ 2) :
    (1 + (q : ℝ) / b) ^ g ≤ 9 := sorry

/-- with `j = KL b`, `ρ = 2`: an avoid-count for one or two values is within `19 X / b²` of the model -/
theorem avoid_small {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) {U : Finset ℕ} (hU : U ⊆ range b)
    (hq : U.card ≤ 2) :
    |(((range (b ^ T)).filter (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U)).card : ℝ)
        - (b : ℝ) ^ T * (1 - (U.card : ℝ) / b) ^ G.card|
      ≤ (b : ℝ) ^ T * (19 / (b : ℝ) ^ 2) := sorry

/-- first moment of the number of missing values on a fibre -/
theorem moment1 {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) :
    |∑ x ∈ range (b ^ T), (missing b G (n₀ + x * b ^ s) : ℝ)
        - (b : ℝ) ^ T * (b * (1 - 1 / (b : ℝ)) ^ G.card)|
      ≤ (b : ℝ) ^ T * (19 / b) := sorry

/-- second moment (the sum of squares) of the number of missing values on a fibre -/
theorem moment2 {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) :
    ∑ x ∈ range (b ^ T), (missing b G (n₀ + x * b ^ s) : ℝ) ^ 2
      ≤ (b : ℝ) ^ T * (b * (1 - 1 / (b : ℝ)) ^ G.card + 19 / b
          + (b : ℝ) ^ 2 * (1 - 2 / (b : ℝ)) ^ G.card + 19) := sorry

/-- **the variance bound on a fibre** -/
theorem fibre_var {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) :
    ∑ x ∈ range (b ^ T),
        ((missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card) ^ 2
      ≤ 3 / 2 * b * (b : ℝ) ^ T := sorry

/-- **the law of large numbers on a fibre** (Chebyshev) -/
theorem fibre_lln {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) {t : ℝ} (ht : 0 < t) :
    (((range (b ^ T)).filter (fun x => t * Real.sqrt b
        < |(missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card|)).card : ℝ)
      ≤ 3 / 2 / t ^ 2 * (b : ℝ) ^ T := sorry

/-- the model mean against `b / e` -/
theorem mu_near {b g : ℕ} (hb : 2 ≤ b) (hg : g ≤ b) :
    -1 ≤ (b : ℝ) * (1 - 1 / (b : ℝ)) ^ g - b * Real.exp (-1) ∧
      (b : ℝ) * (1 - 1 / (b : ℝ)) ^ g - b * Real.exp (-1) ≤ (b : ℝ) - g := sorry

end Edge
