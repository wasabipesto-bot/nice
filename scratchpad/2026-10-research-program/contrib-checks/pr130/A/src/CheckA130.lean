import Exclusion
import F12S.Remaining6

-- Referee A, PR 130: axioms and field filling against the full F12S package.
#print axioms Lumen.FiniteSquare.small_square
#print axioms Lumen.FiniteSquare.c12_65a

example (R : F12S.Remaining6) : F12S.Remaining6 := { R with c12_65a := Lumen.FiniteSquare.c12_65a }

theorem checkA130_fill (R : F12S.Remaining6) : F12S.Remaining6 :=
  { R with c12_65a := Lumen.FiniteSquare.c12_65a }

-- the two types are definitionally equal (not only accepted through unification in the structure instance)
theorem checkA130_types (R : F12S.Remaining6) : True := by
  have _h : (type_of% R.c12_65a) = (type_of% @Lumen.FiniteSquare.c12_65a) := rfl
  trivial

-- and syntactically: the field type stated verbatim, the contributed constant ascribed to it
theorem checkA130_verbatim : ∀ m x (d : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → 1 ≤ |d| → |d| ≤ 5 →
    (m : ℤ) ∣ (x : ℤ) ^ 2 - d → 21 ≤ F12S.t0 m x → ¬ F12S.Long (m + 1) x := Lumen.FiniteSquare.c12_65a

#check @F12S.Remaining6.c12_65a
#check @Lumen.FiniteSquare.c12_65a
#check @Lumen.FiniteSquare.small_square
#print axioms checkA130_fill
#print axioms checkA130_verbatim
#print axioms F12S.conj12_of_remaining6
