import F12S.Next.Fields
import F12S.Next.C56

open F12S.Next F12S.Next.C56

/-- `c12_56_holds` has exactly the type of the field `In59.c12_56`: it fills that field -/
example (I : In59) : In59 := { I with c12_56 := c12_56_holds }

#check @c12_56_holds
#print axioms c12_56_holds
#print axioms split56
#print axioms classes_of56
#print axioms odd_X
