import R13S3Chk
import R14S0Eq
import R14Defs

/-!
# Round 14, leg S3 (`R14S3Chk`): TD §4.3: generating the candidates

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- S3 `chkCT_sound14` (TD §4.3, "Generating the candidates"): if `R14K.chkCT i h c T` holds, every odd `y` with
`h·y < m`, `c·y³ ≡ T (mod m)` (and `3 ∤ y` unless `h = 3`) gives a digit that passes `R14K.endsOK`. From round
13's `cube_root_unique` and `s3_twoPart`. `c < 2^16 ≤ 2^(i−1)` makes the 2-part `f` of `c` a proper divisor of
`2^i`; the lifts are `j ≤ ⌊3f/h⌋` -/
theorem chkCT_sound14 {i h c T : ℕ} (hi : 17 ≤ i) (hh : 1 ≤ h) (hc1 : 1 ≤ c) (hc : c < 2 ^ 16)
    (hchk : R14K.chkCT i h c T = true) {y : ℕ} (hy : Odd y) (hym : h * y < 3 * 2 ^ i)
    (hcong : c * y ^ 3 % (3 * 2 ^ i) = T) (h3 : h = 3 ∨ ¬ 3 ∣ y) :
    R14K.endsOK i (3 * 2 ^ i) (h * y) = true := by
  sorry

end F12S.R14
