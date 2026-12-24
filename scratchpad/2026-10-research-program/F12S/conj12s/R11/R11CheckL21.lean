import R11M3Mid

/-! Leg L21 check: M3 `mid_ineq` against its frozen statement (`sketch/round11/R11Eight.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n)
    (hS : PairShape P u v a c),
    (¬ (P : ℤ) ∣ Z7 a c → Ineq7 P (95 / 1000) (Z7 a c)) ∧
    (¬ (P : ℤ) ∣ Z1 a c → Ineq7 P (95 / 1000) (Z1 a c)) :=
  @mid_ineq

end F12S.R11

#print axioms F12S.R11.mid_ineq
