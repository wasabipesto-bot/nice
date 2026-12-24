import R11F1Shape

/-! Leg L25 check: `pair_shape` against its frozen statement (copied from `sketch/round11/`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c)
    (ha0 : a ≠ 0) (ha : a < 8 * P + 1) (hc : c < 8 * P + 1)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n) :
    PairShape P u v a c :=
  pair_shape hP hP2 hu hv hac ha0 ha hc hd hN

end F12S.R11

#print axioms F12S.R11.pair_shape
