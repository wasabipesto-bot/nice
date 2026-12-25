import R12K5End
import R15K5aSetup
import R15K3Mass
import R15K4Sep
import R15Defs

/-!
# Round 15, leg K5 (`R15K5End`): TD §6, conclusion

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12K5End` (round 12's `count2'` and `quad2` are used as they are; the positivity is
`(H₀/P)(S/P)·.003·√P > 1` at `P ≥ 2^55`; the step `s = w·y²` is odd).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- K5 `count_end41` (TD §6, conclusion): an end of length `E₀` in the row `d` has no relation with
`(q, |t|)` in `NonCube41 d` (from K5a, round 12's `count2'` with `Bq = H₀√P` from `quad2`, K3 with K4: the count
is positive, and a solution contradicts `Window.disjoint`). Round 12's `count_end` -/
theorem count_end41 {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube41 d) :
    False := by
  sorry

end F12S.R15
