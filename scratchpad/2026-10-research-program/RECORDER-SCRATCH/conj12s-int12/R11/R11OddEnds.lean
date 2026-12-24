import R11O1Class
import R11O2CaseI
import R11O3CaseII

/-!
# Round 11, leg L15b (`R11OddEnds`): `odd_ends8` (EB §1, "Both run digits are even")

The statement and the proof are those of `F12S/sketch/round11/R11Eight.lean`, lines 38 to 46, verbatim, from O1
(`odd_class8`, `R11O1Class`), O2 (`odd_caseI8`, `R11O2CaseI`) and O3 (`odd_caseII8`, `R11O3CaseII`).
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-- `odd_ends8` (EB §1, "Both run digits are even"), proved from O1–O3 -/
theorem odd_ends8 {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) : OddEnds8 P := by
  intro x hx1 hxm hod
  by_contra hc
  have hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P) := by
    by_contra hn; exact hc (not_or.1 hn)
  rcases odd_class8 hP hP2 hx1 hxm hod hend with ⟨q, A, τ, hq, hq15, hA, hco, hτ, hτ1, hrel⟩ | ⟨A, τ, hτ, hτ1, hrel⟩
  · exact odd_caseI8 hP hP2 hx1 hxm hod hend hq hq15 hA hco hτ hτ1 hrel
  · exact odd_caseII8 hP hP2 hx1 hxm hod hend hτ hτ1 hrel

end F12S.R11
