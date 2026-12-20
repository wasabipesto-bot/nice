import F12S.C55.Defs
import F12S.C55.C55n

open F12S.C55 F12S.C55.N

/-- `c12_55n_holds` has exactly the type of the field `In55.c12_55n`: it fills that field -/
example (N : In55) : In55 := { N with c12_55n := c12_55n_holds }

#check @c12_55n_holds
#print axioms c12_55n_holds
#print axioms split55
#print axioms size55
#print axioms classes_of55
#print axioms odd_X55
#print axioms Zr_eq_lab
