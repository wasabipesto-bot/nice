import R12C5Odd
import R12C0Cube
import R14A0T
import R15C4bGrid
import R15Defs

/-!
# Round 15, leg C5 (`R15C5Odd`): TD §5, "Odd r", first half

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12C5Odd` (constants `.009`, `47`, `200`; at most 47 grid indices, `r ≤ 3`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- C5 `odd_rel41` (TD §5, "Odd r", first half): one grid index has `|U| ≥ .009`, hence `qZ = mH + t` with
`gcd(q, H) = 1`, `1 ≤ q ≤ 47`, `|t| ≤ 200` (from C4b and round 12's `cube_bounds`). Round 12's `odd_rel` with the
constants of TD -/
theorem odd_rel41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ (q : ℕ) (H t : ℤ), 1 ≤ q ∧ q ≤ 47 ∧ |t| ≤ 200 ∧ Int.gcd H q = 1 ∧ (q : ℤ) * Z = (m : ℤ) * H + t := by
  sorry

end F12S.R15
