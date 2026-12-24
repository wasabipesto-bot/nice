import R6Ledger
import R6Check69SoundA

/-!
# Round 6, leg 12 (builder D): `Complete` for the 199 rows

Every quadruple of the input table outside the eleven classes, the three residual triples and the divisibility
exclusion has a row. A Boolean check over the finite range of the table, run by the kernel, and its soundness.
-/

namespace F12S.R6.C69

open F12S F12S.R6

/-- `InTable` as a Boolean -/
def InTableB (g d Q t : ℕ) : Bool :=
  (g == 4 && (d == 4 || d == 8) && Q == 6 && t == 12) ||
  match rowTbl g d with
  | some (s, bs) => decide (1 ≤ Q) && decide (Q ≤ bs.length) && decide (0 < t) && decide (s ∣ t) &&
      decide (t ≤ bs.getD (Q - 1) 0)
  | none => false

theorem inTable_iff (g d Q t : ℕ) : InTable g d Q t ↔ InTableB g d Q t = true := by
  unfold InTable InTableB
  cases h : rowTbl g d with
  | none => simp [and_assoc]
  | some p => obtain ⟨s, bs⟩ := p; simp [and_assoc]

theorem inTable_range (g d Q t : ℕ) (h : InTable g d Q t) :
    g ∈ [3, 4, 7, 8, 9] ∧ d ∈ [3, 4, 7, 8, 9, 27] ∧ Q < 12 ∧ t < 43 := by
  rcases h with ⟨rfl, hd, rfl, rfl⟩ | ⟨s, bs, h, hQ1, hQ, ht0, hst, ht⟩
  · rcases hd with rfl | rfl <;> simp
  · unfold rowTbl at h
    split at h <;> simp only [Option.some.injEq, Prod.mk.injEq, reduceCtorEq] at h <;> obtain ⟨rfl, rfl⟩ := h <;>
      simp only [List.length_cons, List.length_nil] at hQ <;>
      (refine ⟨by simp, by simp, by omega, ?_⟩; interval_cases Q <;> simp at ht <;> omega)

/-- the Boolean completeness check over the table's range -/
def completeOK (rs : List Row69) : Bool :=
  [3, 4, 7, 8, 9].all fun g => [3, 4, 7, 8, 9, 27].all fun d => (List.range 12).all fun Q =>
    (List.range 43).all fun t =>
      !(InTableB g d Q t) || decide ((g, Q, t) ∈ ElevenU ++ ResidU) ||
        !(decide (Nat.gcd g (Q * (rowTbl g d).elim 1 Prod.fst) ∣ t)) ||
        rs.any (fun r => r.g == g && r.d == d && r.Q == Q && r.t == t)

theorem complete_of_ok (pp : List (ℕ × ℕ × ℕ)) (rs : List Row69) (h : completeOK rs = true) :
    Complete (rowsOf69 pp rs) := by
  intro g d Q t hT hex hgcd
  obtain ⟨hg, hd, hQ, ht⟩ := inTable_range g d Q t hT
  unfold completeOK at h
  simp only [List.all_eq_true] at h
  have h1 := h g hg d hd Q (List.mem_range.2 hQ) t (List.mem_range.2 ht)
  rw [(inTable_iff g d Q t).1 hT] at h1
  simp only [Bool.not_true, Bool.false_or, Bool.or_eq_true, decide_eq_true_eq, Bool.not_eq_true',
    decide_eq_false_iff_not, List.any_eq_true, Bool.and_eq_true, beq_iff_eq] at h1
  rcases h1 with (h1 | h1) | ⟨r, hr, ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩⟩
  · exact absurd h1 hex
  · exact absurd hgcd h1
  · refine ⟨(decode pp r, r.surv), List.mem_map.2 ⟨r, hr, rfl⟩, h1, h2, h3, h4⟩

end F12S.R6.C69
