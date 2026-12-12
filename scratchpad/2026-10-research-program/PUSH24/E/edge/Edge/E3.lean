import Edge.EquiK
import Edge.Roots

/-! # Edge.E3: the middle given the edges (BLUEPRINT-E §1.7, §5.11)

`E3` with `sorry` (M3). -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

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
