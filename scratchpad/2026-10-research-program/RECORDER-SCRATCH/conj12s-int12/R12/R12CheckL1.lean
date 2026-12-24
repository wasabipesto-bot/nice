import R12G1Seg

/-! Check file of leg L1 (`R12G1Seg`): the frozen statements of G0, G1, G2 restated, and the axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example (m x : ℕ) (k : ℤ) :
    phase m x k = Fq m ((x : ℤ) ^ 3) 0 1 ((((x : ℤ) ^ 3 : ℤ) : ℝ) / (m : ℝ) ^ 2) k :=
  phase_Fq m x k

example {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E) (h : KGe (m + 1) x E) :
    Seg m x E 1 1 (phase m x) 2 ((E : ℤ) - 5) :=
  seg_high hm hx1 hxm hE h

example {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (h : JGe (m + 1) x E) :
    Seg m x E (-1) 3 (phase m x) (-(E : ℤ)) (-1) :=
  seg_low hm hx1 hxm h

#print axioms phase_Fq
#print axioms seg_high
#print axioms seg_low

end F12S.R12
