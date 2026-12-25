import R13S2Ends

/-! Check file of leg S2 (round 13). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12. The `example` restates the frozen type of `R13Layer.lean`
verbatim and closes it with the leg's theorem. -/

namespace F12S.R13

open Lumen.Address F12S F12S.R12

example {i m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E39 m)
    (h : R13K.endsOK i m x = true) : ¬ KGe (m + 1) x (E39 m) ∧ ¬ JGe (m + 1) x (E39 m) :=
  ends_sound hm hx1 hxm hE h

#print axioms ends_sound

end F12S.R13
