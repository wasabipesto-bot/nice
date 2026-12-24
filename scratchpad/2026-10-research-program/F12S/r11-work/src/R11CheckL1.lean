import R11Z2Val

/-! Leg L1 check: Z2 `xii2_lemma5_val` against its frozen statement (`sketch/round11/R11Layer.lean`), and its axioms. -/

namespace F12S.R11

open Niceness

example : ∀ {m n u v a c : ℕ} (hm : 16000000 < m) (h4 : 4 ∣ m) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hae : Even a) (hce : Even c), 2 * n.factorization 2 + 1 = m.factorization 2 :=
  @xii2_lemma5_val

end F12S.R11

#print axioms F12S.R11.xii2_lemma5_val
