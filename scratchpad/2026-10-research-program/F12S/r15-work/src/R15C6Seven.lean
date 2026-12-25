import R12C6Five
import R12C0Cube
import R14A0T
import R15C4bGrid
import R15N1aW
import R15Defs

/-!
# Round 15, leg C6 (`R15C6Seven`): TD (7), with the rational table

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12C6Five` (constants `7.59`, `.06`, `r ≤ 3`, `q ≤ 47`, `|t| ≤ 200`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- C6 `seven41` (TD (7), with the rational table): a relation `qZ = mH + t`, `gcd(q, H) = 1`, `q ≤ 47`,
`0 < |t| ≤ 200` of a tested phase gives `.44 ≤ S7q d q |t|` (from C4b, round 12's `cube_bounds`, N1a). Round
12's `five` with the constants of TD -/
theorem seven41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) {q : ℕ} {H t : ℤ} (hq1 : 1 ≤ q) (hq : q ≤ 47) (ht0 : t ≠ 0)
    (ht : |t| ≤ 200) (hco : Int.gcd H q = 1) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    (44 / 100 : ℚ) ≤ S7q d q t.natAbs := by
  sorry

end F12S.R15
