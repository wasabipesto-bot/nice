import R12C7Pairs
import R14R1Int
import R15C5Odd
import R15R2Half
import R15N1bTab
import R15C6Seven
import R15Defs

/-!
# Round 15, leg C7 (`R15C7Pairs`): TD §5, summary: the necessary table

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12C7Pairs` (the arithmetic of `Adm41`: `gcd(q, 3·2^i) = gcd(q, 96)`, the 2-part `gcd(q, 32)`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- C7 `pairs41` (TD §5, summary): a tested phase has a relation `qZ = mH + t`, `gcd(q, H) = 1`, with
`(q, |t|)` in the list of its row. For `d = 8` the phase must be the end phase (R2). From C5, the arithmetic of
`Adm41`, round 14's `refl_int41` (`q ≡ 2 (mod 4)`), R2 (`d = 8`, odd `q`), C6 and N1b. Round 12's `pairs` -/
theorem pairs41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi)
    (h8 : d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2) :
    ∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab41 d := by
  sorry

end F12S.R15
