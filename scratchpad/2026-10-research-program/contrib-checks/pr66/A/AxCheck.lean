import Nine
-- referee A, PR 66: statement and axioms of the main theorems; semantics of `/` and `%` on ℤ used by `Z`
open Lumen.HeavyNine
#check @nine
#check @collision
#print Z
#print raw
#print classes
#print axioms nine
#print axioms collision
#print axioms hit
example : (-7 : ℤ) / 2 = -4 := by decide
example : (-7 : ℤ) % 2 = 1 := by decide
example : (-7 : ℤ) % (-2) = 1 := by decide
