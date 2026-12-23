import R9F_CasesOK
import R9F_RoundLedger

/-!
# Round 9, leg L6: `cover` for leg L9's rounds (`R9F_CoverL9`, builder K)

The last round of `l9_rounds` (builder M) lists TL's final caps and one cap-0 entry at (1, 10); every cap is at most
`l6_capT` (`l6_capsOK`, one kernel check), so `l6_cover` gives the field `cover` of `Ledger62` at
`rounds := l9_rounds`, `cases := l6_cases`.
-/

namespace F12S.R9

/-- the caps of the last round are at most TL's final caps -/
def l6_capsOK (rounds : List Round62) : Bool :=
  match rounds.getLast? with
  | some rd => rd.dirs.all (fun e => decide (e.cap ≤ l6_capT e.L e.N))
  | none => true

theorem l6_capsOK_sound {rounds : List Round62} (h : l6_capsOK rounds = true) :
    ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, e.cap ≤ l6_capT e.L e.N := by
  intro rd hrd e he
  have hrd' : rounds.getLast? = some rd := hrd
  unfold l6_capsOK at h
  rw [hrd'] at h
  exact of_decide_eq_true (List.all_eq_true.mp h e he)

theorem l6_capsOK_l9 : l6_capsOK l9_rounds = true := by decide +kernel

/-- `Ledger62.cover` at `rounds := l9_rounds`, `cases := l6_cases` -/
theorem l6_cover_l9 : ∀ rd ∈ l9_rounds.getLast?, ∀ e ∈ rd.dirs, ∀ r, 1 ≤ r → r ≤ e.cap → ∀ u, u < r →
    Nat.Coprime u r → (e.L, e.N, r, u) ∈ l6_cases :=
  l6_cover l9_rounds (l6_capsOK_sound l6_capsOK_l9)

end F12S.R9

#print axioms F12S.R9.l6_cases_ok
#print axioms F12S.R9.l6_cover
#print axioms F12S.R9.l6_cover_l9
