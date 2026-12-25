import R13S1Lab

/-! Check file of leg S1 (round 13). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12. Each `example` restates a frozen type of `R13Layer.lean`
verbatim and closes it with the leg's theorem. -/

namespace F12S.R13

open Lumen.Address F12S

example {m : ℕ} (hm : 0 < m) (x k : ℕ) :
    ((R13K.labC m x k : ℕ) : ℤ) = digit m (phase m x (k : ℤ) / m) := labC_sound hm x k

example {m : ℕ} (hm : 0 < m) (x n : ℕ) :
    ((R13K.labCn m x n : ℕ) : ℤ) = digit m (phase m x (-(n : ℤ)) / m) := labCn_sound hm x n

example {m : ℕ} (hm : 0 < m) (x a : ℕ) :
    ((R13K.labS m x a : ℕ) : ℤ) = square m x 1 (a : ℤ) := labS_sound hm x a

example {m : ℕ} (hm : 0 < m) (x a : ℕ) (ha : 1 ≤ a) :
    ((R13K.labSn m x a : ℕ) : ℤ) = square m x (-1) (a : ℤ) := labSn_sound hm x a ha

#print axioms labC_sound
#print axioms labCn_sound
#print axioms labS_sound
#print axioms labSn_sound
#print axioms s0_chkCT
#print axioms s0_endsOK

end F12S.R13
