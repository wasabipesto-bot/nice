import F12S.Remaining11
import R7M3H

/-! Check of `R7M3H` (builder G): axioms, and the result fills the package's field `c12_63i` of `Remaining11`
(so `Field63` is definitionally its type) from the package's own `c12_67`, `c12_68`. -/

example (R : F12S.Remaining11) (rs : List F12S.R6.C69.Row69)
    (h1 : ∀ e ∈ F12S.R6.rowsOf69 F12S.R6.C69.pp69 rs, e.1.OK e.2) (h2 : F12S.R6.C69.completeOK rs = true)
    (h3 : rs.map F12S.R6.LC.survData = F12S.R6.LC.survData69) : F12S.Remaining11 :=
  { R with c12_63i := F12S.R7.c12_63i_M3_of69 rs h1 h2 h3 R.c12_67 R.c12_68 }

#check @F12S.R7.c12_63i_M3_of
#print axioms F12S.R7.c12_63i_M3_of
#print axioms F12S.R7.c12_63i_M3_of69
