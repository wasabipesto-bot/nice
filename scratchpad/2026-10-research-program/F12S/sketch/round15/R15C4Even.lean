import R12C4Even
import R12C0Cube
import R14R1Int
import R14A0T
import R15Defs

/-!
# Round 15, leg C4 (`R15C4Even`): TD §5, "Even r"

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12C4Even` (constants `.0012`, `700 000`, `5 500 000`, `11 000 000`; the integer test is
round 14's `refl_int41`, the bound of `T` is round 14's `t41_ge`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- C4 `even_small41` (TD §5, "Even r"): off the grid `h = j·m/K` the cube average is below `.0012` (from
round 12's `cube_bounds`, the inversion to `2NZ = mH + t`, `|t| < 11 000 000`, `N < 2d·700 000`, and round 14's
`refl_int41`). Round 12's `even_small` with the constants of TD -/
theorem even_small41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hgrid : ¬ (m / Kg14 d) ∣ h) :
    ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ h‖ < 12 / 10000 := by
  sorry

end F12S.R15
