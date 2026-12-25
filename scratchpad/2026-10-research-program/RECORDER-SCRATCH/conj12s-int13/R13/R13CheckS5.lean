import R13S5Fin

/-! Check file of leg S5 (round 13). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12. The `example` restates the frozen type of `R13Layer.lean`
verbatim and closes it with the leg's theorem. -/

namespace F12S.R13

open F12S F12S.R12

example {i : ℕ} (hi21 : 21 ≤ i)
    (h1 : ∀ j, 1 ≤ j → j ≤ 17 → R13K.chkT i 1 (j / Nat.gcd j 9) 178 357 0 = true)
    (h2 : ∀ j, 1 ≤ j → j ≤ 143 → R13K.chkT i 2 (j / Nat.gcd j 9) 178 357 0 = true)
    (h3 : ∀ j, 1 ≤ j → j ≤ 17 → R13K.chkT i 3 (3 * j) 49 99 0 = true)
    (h6 : i ≤ 26 → ∀ u, u < 210166 →
      R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) = true)
    {d x y : ℕ} (hrow : Row39 d x y) (hxm : x < 9 * 2 ^ i) (hn : Nec i d (Zrow d y)) :
    x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true :=
  fin_of_runs hi21 h1 h2 h3 h6 hrow hxm hn

#print axioms fin_of_runs

end F12S.R13
