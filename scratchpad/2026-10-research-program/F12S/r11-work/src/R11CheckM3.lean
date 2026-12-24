import R11F2Final

/-! Leg L26 check (milestone M3 name): `pair_final` against its frozen statement (copied from `sketch/round11/`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n)
    (hS : PairShape P u v a c) : False :=
  pair_final hP hP2 hd hN hS

example : Field34 := c12_34_R11

end F12S.R11

#print axioms F12S.R11.pair_final
#print axioms F12S.R11.c12_34_R11
