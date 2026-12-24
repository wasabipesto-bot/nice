import F12S.Remaining11
import R9M3

-- WAITS FOR build/R9M3.olean
/-- the package's field `c12_62` has exactly the type `Field62` -/
example (R : F12S.Remaining11) : F12S.R9.Field62 := R.c12_62
/-- the field's text is `c12_62_M3` -/
example (R : F12S.Remaining11) : F12S.Remaining11 := { R with c12_62 := F12S.R9.c12_62_M3 }

#print axioms F12S.R9.c12_62_M3
