import R12C4bGrid
import R12C1Cert
import R15C4Even
import R15Defs

/-!
# Round 15, leg C4b (`R15C4bGrid`): TD (3) split into the grid and the rest

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12C4bGrid` (round 12's `seg_cert` is stated for every `m`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- C4b `grid_cert41` (TD (3) split into the grid and the rest): for some centre `k₀`,
`1/2 ≤ Σ_{1 ≤ j < 2K} 2f(h_j/b)·|U(h_j)| + .0012·(2b/T) + 8/b³`, `h_j = j·m/K` (from round 12's `seg_cert` and
C4). Round 12's `grid_cert` with `.0012` -/
theorem grid_cert41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ k₀ : ℤ, (1 / 2 : ℝ) ≤ ∑ j ∈ Finset.Icc 1 (2 * Kg14 d - 1),
        2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖
      + 12 / 10000 * (2 * ((m : ℝ) + 1) / (T41 m : ℝ)) + 8 / ((m : ℝ) + 1) ^ 3 := by
  sorry

end F12S.R15
