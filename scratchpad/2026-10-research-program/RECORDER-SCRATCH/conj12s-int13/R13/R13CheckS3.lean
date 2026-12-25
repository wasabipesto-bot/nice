import R13S3Chk

/-! Check file of leg S3 (round 13). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12. The `example` restates the frozen type of `R13Layer.lean`
verbatim and closes it with the leg's theorem. -/

namespace F12S.R13

example {i h c T : ℕ} (hi : 17 ≤ i) (hh : 1 ≤ h) (hc1 : 1 ≤ c) (hc : c < 2 ^ 16)
    (hchk : R13K.chkCT i h c T = true) {y : ℕ} (hy : Odd y) (hym : h * y < 9 * 2 ^ i)
    (hcong : c * y ^ 3 % (9 * 2 ^ i) = T) (h3 : h = 3 ∨ ¬ 3 ∣ y) :
    h * y + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) (h * y) = true :=
  chkCT_sound hi hh hc1 hc hchk hy hym hcong h3

#print axioms chkCT_sound

end F12S.R13
