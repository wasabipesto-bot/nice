import R9M3H
import R9D3Shift
import R9B4Line
import R9F_RoundLedger

/-!
# Round 9, the field `c12_62` against C6 and the L6 case fields only (`R9M3H2`, builder B)

D3 `two_shift` (L10, `R9D3Shift`), B4 `short_line` (L8, `R9B4Line`) and L9's rounds (`R9F_RoundLedger`) are
closed; C6 `phase_main` (L11) and L6's `cases_ok`, `cover` remain explicit in their frozen types. Also D4
`small4_not_long` with its frozen type (J's one-liner, `NOTES-J.md`).
-/

namespace F12S.R9

/-- D4 `small4_not_long` (frozen type of `R9Layer`) -/
theorem small4_not_long {progs : List Prog62} (hok : ∀ t ∈ progs, t.OK)
    (hall : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q)
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m) (hS : Small4 m x) :
    ¬ Long (m + 1) x :=
  l12_small4_not_long (@fun progs hok hall => @two_shift progs hok hall) hok hall hm hx1 hxm hco hS

/-- `c12_62` from C6 and the case fields (frozen types) -/
theorem c12_62_M3_of_C6 (hC6 : l12_PhaseMain) {cases : List (ℕ × ℕ × ℕ × ℕ)}
    (hcok : ∀ c ∈ cases, LayerI.C62.Case62 c.1 c.2.1 c.2.2.1 c.2.2.2 ∧ 1 ≤ c.1 ∧ 1 ≤ c.2.1 ∧ 1 ≤ c.2.2.1)
    (hcover : ∀ rd ∈ l9_rounds.getLast?, ∀ e ∈ rd.dirs, ∀ r, 1 ≤ r → r ≤ e.cap → ∀ u, u < r →
      Nat.Coprime u r → (e.L, e.N, r, u) ∈ cases) : Field62 :=
  c12_62_M3_of (@fun progs hok hall => @two_shift progs hok hall)
    (@fun rounds hok hne hf hl => @short_line rounds hok hne hf hl) hC6
    l9_rounds_ok l9_rounds_first l9_rounds_link l9_rounds_nonempty hcok hcover l9_rounds_final_dirs

end F12S.R9
