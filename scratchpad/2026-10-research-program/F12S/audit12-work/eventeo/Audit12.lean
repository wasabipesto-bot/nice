import F12S.Remaining11
import R7M3
import R7IntM3

/-! Round-7 auditor's own check file (phase 2). Written by the auditor, not by a builder. -/

-- 1. the assignment into the package structure, from the package's own fields
example (R : F12S.Remaining11) : F12S.Remaining11 :=
  { R with c12_63i := F12S.R7.c12_63i_M3 R.c12_67 R.c12_68 }

-- 2. the reverse read: the package's fields have the types Field63/67/68
example (R : F12S.Remaining11) : F12S.R7.Field63 := R.c12_63i
example (R : F12S.Remaining11) : F12S.R7.Field67 := R.c12_67
example (R : F12S.Remaining11) : F12S.R7.Field68 := R.c12_68

-- 3. the final theorem's type written out by hand (from the package's Remaining11, l. 57-65 and 81-82),
--    proved by `c12_63i_M3` as a bare term: exactly two hypotheses, `c12_67` and `c12_68`
theorem audit12_by_hand :
    (∀ m x, 16000000 ≤ m → F12S.Adm m → 1 ≤ x → x < m → 1 < F12S.gN m x → F12S.Long (m + 1) x →
      ∃ (Q : ℕ) (A τ : ℤ), F12S.Rel m x (F12S.gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ 1 ≤ Q ∧ Q ≤ 64 ∧
        (F12S.gN m x : ℤ) ∣ τ ∧ (F12S.gN m x : ℤ) ≤ |τ| ∧ |τ| ≤ 300 * (F12S.gN m x : ℤ)) →
    (∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → F12S.Adm m → 1 ≤ x → x < m → 1 < F12S.gN m x →
      F12S.Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (F12S.gN m x : ℤ) * ((m : ℤ) * A + u) →
      Int.gcd (Q : ℤ) A = 1 → 1 ≤ Q → Q ≤ 64 → 1 ≤ |u| → |u| ≤ 300 →
      F12S.InTable (F12S.gN m x) (F12S.dN m x) Q u.natAbs) →
    (∀ m x, 10 ^ 9 ≤ m → F12S.Adm m → 1 ≤ x → x < m → 1 < F12S.gN m x → F12S.Long (m + 1) x →
      ∃ (Q : ℕ) (A τ : ℤ), F12S.Rel m x (F12S.gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧
        (F12S.gN m x, Q, τ.natAbs) ∈ F12S.ElevenT) :=
  F12S.R7.c12_63i_M3

-- 4. the integration twin (R7IntM3): conj12 from Remaining13 alone, no further argument
--    (an equation between proofs of a Prop would hold by rfl vacuously, so the field assignment is read in the
--    source, not tested here)
example : F12S.Remaining13 → Niceness.conj12 := F12S.conj12_of_remaining13
example : F12S.Remaining13 → F12S.Remaining12 := F12S.remaining12_of_remaining13
example : F12S.Remaining12 → F12S.Remaining13 := F12S.remaining13_of_remaining12

#check F12S.R7.c12_63i_M3
#check F12S.conj12_of_remaining13
#print axioms audit12_by_hand
#print axioms F12S.R7.c12_63i_M3
#print axioms F12S.R7.c12_63i_M3_of
#print axioms F12S.R7.c12_63i_M3_of69
#print axioms F12S.R7.c12_63i_of_parts
#print axioms F12S.R7.ledger63_of_parts
#print axioms F12S.R7.c12_63i_of_ledger'
#print axioms F12S.R7.field69big_of_ledger'
#print axioms F12S.R7.c12_63i_of
#print axioms F12S.R7.row_soundM
#print axioms F12S.R7.fixed_lineM
#print axioms F12S.R7.line_excludesM
#print axioms F12S.R7.C9.row_okM_of_check
#print axioms F12S.R7.C9.line_okM_of_check
#print axioms F12S.R7.LC9.cover63_of_B
#print axioms F12S.R7.LC9.cover63_rows69
#print axioms F12S.R7.rows9_ok
#print axioms F12S.R7.resid9_rs9
#print axioms F12S.R7.h9_rs9
#print axioms F12S.R7.C9.lines9_ok
#print axioms F12S.R7.pp9_eq
#print axioms F12S.R7.cls9_eq
#print axioms F12S.R6.rows69_ok
#print axioms F12S.conj12_of_remaining13
#print axioms F12S.remaining13_of_remaining12
