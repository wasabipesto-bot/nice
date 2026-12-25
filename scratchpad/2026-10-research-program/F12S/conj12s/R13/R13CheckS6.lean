import R13Fin

/-! Check file of leg S6 (round 13). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12. The `example` restates the frozen type of `R13Layer.lean`
verbatim and closes it with the generated theorem. -/

namespace F12S.R13

open F12S F12S.R12

example {i d x y : ℕ} (hi21 : 21 ≤ i) (hi57 : i ≤ 57) (hrow : Row39 d x y) (hxm : x < 9 * 2 ^ i)
    (hn : Nec i d (Zrow d y)) : x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true :=
  fin13 hi21 hi57 hrow hxm hn

#print axioms fin13

end F12S.R13
