import R6LinesCover
import R7Lines9

/-!
# Round 7, leg 6: the coverage field `cover` of `Ledger63'` (`R7Cover`), builder B

`cover63B ls ls9 sd` checks, on a survivor table `sd` (`LC.survData` of encoded rows, round 6's `R6LinesCover`),
that every survivor with cap ≥ 1 is `(1, −N)`, `N ≥ 1`, and that each `1 ≤ ρ ≤ cap` is a retest of `ls` (round 6,
at 16·10⁶), or of `ls9` (round 7, at 10⁹), or the row `(4, 4, 4, 8)` (parity). `cover63_of_B` turns it into
`Cover63'` (builder E's `R7Defs`, guarded by `1 ≤ cap`, rule 5) for the decoded lists `rows ++ rows9`.
The model is round 6's `R6LinesCover` (builder B); `capE`, `survData`, `allR`, `cap_decode` are reused from it.
-/

namespace F12S.R7.LC9

open F12S F12S.R6 F12S.R7 F12S.R6.LC

/-- one pair `(survivor, ρ)` -/
def pair63 (ls ls9 : List L4.Line69) (g d Q t N r : ℕ) : Bool :=
  lineHit ls g d Q t N r || lineHit ls9 g d Q t N r || (g == 4 && d == 4 && Q == 4 && t == 8)

def surv63 (ls ls9 : List L4.Line69) (k : ℕ × ℕ × ℕ × ℕ) (Dc : (ℕ × ℤ) × ℕ) : Bool :=
  Dc.2 == 0 || (Dc.1.1 == 1 && decide (Dc.1.2 < 0) &&
    allR (fun r => pair63 ls ls9 k.1 k.2.1 k.2.2.1 k.2.2.2 Dc.1.2.natAbs r) Dc.2)

/-- the coverage checker on survivor tables -/
def cover63B (ls ls9 : List L4.Line69) (sd : List ((ℕ × ℕ × ℕ × ℕ) × List ((ℕ × ℤ) × ℕ))) : Bool :=
  sd.all fun x => x.2.all (surv63 ls ls9 x.1)

theorem cover63B_append (ls ls9 : List L4.Line69) (a b : List ((ℕ × ℕ × ℕ × ℕ) × List ((ℕ × ℤ) × ℕ))) :
    cover63B ls ls9 (a ++ b) = (cover63B ls ls9 a && cover63B ls ls9 b) := by
  simp [cover63B, List.all_append]

theorem lineHit_sound (ls : List L4.Line69) (g d Q t N r : ℕ) (h : lineHit ls g d Q t N r = true) :
    ∃ l ∈ ls.map L4.decode, l.g = g ∧ l.d = d ∧ l.Q = Q ∧ l.t = t ∧ l.N = N ∧ l.r = r := by
  simp only [lineHit, Bool.and_eq_true, beq_iff_eq, List.any_eq_true] at h
  obtain ⟨l, hl, ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩⟩ := h
  exact ⟨L4.decode l, List.mem_map.mpr ⟨l, hl, rfl⟩, h1, h2, h3, h4, h5, h6⟩

/-- **Soundness of the coverage checker.** -/
theorem cover63_of_B (pp pp9 : List (ℕ × ℕ × ℕ)) (rs rs9 : List C69.Row69) (ls ls9 : List L4.Line69)
    (h : cover63B ls ls9 (rs.map survData ++ rs9.map survData) = true) :
    Cover63' (rs.map (fun r => (C69.decode pp r, r.surv)) ++ rs9.map (fun r => (C69.decode pp9 r, r.surv)))
      (ls.map L4.decode) (ls9.map L4.decode) := by
  intro e he D hD hcap
  simp only [cover63B, List.all_eq_true, List.mem_append, List.mem_map] at h
  rw [List.mem_append] at he
  -- the row, its decoding and its survivor-table entry
  obtain ⟨r, hrow, hcapE⟩ : ∃ r : C69.Row69, (∀ y ∈ (survData r).2, surv63 ls ls9 (survData r).1 y = true) ∧
      e.1.cap D = capE D r.dirs ∧ e.1.g = r.g ∧ e.1.d = r.d ∧ e.1.Q = r.Q ∧ e.1.t = r.t ∧ e.2 = r.surv := by
    rcases he with he | he
    · obtain ⟨r, hr, rfl⟩ := List.mem_map.mp he
      exact ⟨r, h (survData r) (Or.inl ⟨r, hr, rfl⟩), cap_decode pp r D, rfl, rfl, rfl, rfl, rfl⟩
    · obtain ⟨r, hr, rfl⟩ := List.mem_map.mp he
      exact ⟨r, h (survData r) (Or.inr ⟨r, hr, rfl⟩), cap_decode pp9 r D, rfl, rfl, rfl, rfl, rfl⟩
  obtain ⟨hc, hg, hd, hQ, ht, hs⟩ := hcapE
  rw [hs] at hD
  have hrowD := hrow (D, capE D r.dirs) (List.mem_map.mpr ⟨D, hD, rfl⟩)
  rw [hc] at hcap ⊢
  simp only [survData, surv63, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hrowD
  rcases hrowD with h0 | ⟨⟨hL, hn⟩, hall⟩
  · omega
  refine ⟨D.2.natAbs, by omega, ?_, ?_⟩
  · obtain ⟨L, n⟩ := D
    simp only at hL hn ⊢
    rw [hL, Int.ofNat_natAbs_of_nonpos hn.le, neg_neg]
  · intro ρ hρ1 hρ2
    have hp := allR_sound _ _ hall ρ hρ1 hρ2
    simp only [pair63, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at hp
    rcases hp with (hp | hp) | ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩
    · obtain ⟨l, hl, h1, h2, h3, h4, h5, h6⟩ := lineHit_sound ls _ _ _ _ _ _ hp
      exact Or.inl ⟨l, hl, by rw [hg]; exact h1, by rw [hd]; exact h2, by rw [hQ]; exact h3,
        by rw [ht]; exact h4, h5, h6⟩
    · obtain ⟨l, hl, h1, h2, h3, h4, h5, h6⟩ := lineHit_sound ls9 _ _ _ _ _ _ hp
      exact Or.inr (Or.inl ⟨l, hl, by rw [hg]; exact h1, by rw [hd]; exact h2, by rw [hQ]; exact h3,
        by rw [ht]; exact h4, h5, h6⟩)
    · exact Or.inr (Or.inr ⟨by rw [hg]; exact h1, by rw [hd]; exact h2, by rw [hQ]; exact h3,
        by rw [ht]; exact h4⟩)

/-- the kernel run on round 6's survivor table (199 rows) with round 6's and round 7's retests -/
theorem cover63_rows69 : cover63B LC.lines69E C9.lines9E survData69 = true := by decide +kernel

theorem lines9_eq : C9.lines9 = C9.lines9E.map L4.decode := rfl

/-- **`cover` of `Ledger63'` for the generated lists**: given round 6's rows `rs` with the generated survivor table
(the same one line as in round 6) and round 7's rows `rs9` whose survivor table passes the checker (one
`decide +kernel` line once builder D's rows at 10⁹ exist; the design expects no survivors there) -/
theorem cover63_of_survData (pp pp9 : List (ℕ × ℕ × ℕ)) (rs rs9 : List C69.Row69)
    (hrs : rs.map survData = survData69) (h9 : cover63B LC.lines69E C9.lines9E (rs9.map survData) = true) :
    Cover63' (rs.map (fun r => (C69.decode pp r, r.surv)) ++ rs9.map (fun r => (C69.decode pp9 r, r.surv)))
      L4.lines69 C9.lines9 := by
  rw [LC.lines69_eq, lines9_eq]
  apply cover63_of_B
  rw [cover63B_append, hrs, cover63_rows69, h9]
  rfl

end F12S.R7.LC9
