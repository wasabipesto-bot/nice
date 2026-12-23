import R8Layer

/-!
# Round 8 design sketch, part 3: C12.66 (NB) from a seven-row ledger (`R8NB`)

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND8.md` Part 2, group N). C12.66 is not a field of the
package; it is the first input of `c12_67` and `c12_68`, and its Lean form is the first stage of any later round on
those fields.

Hand-over chain of `c12_66_of_ledger` (design §2.4): a long non-unit digit outside branch (i) has `(g, d)` among
the seven (round 6 A9 `gd_rows`); `LedgerNB.complete` hands the row with that `(g, d)` and NB's `(w, h)`;
`nb_row_sound` (M1 + S1 + S2 + G1–G4 + the row's `OK`) hands `R` and a box direction `D` with
`1 ≤ rN (m/d) R D ≤ cap D`. Empty instance: `rows = []` makes `complete` false; a row with every cap `0`
makes `nb_row_sound`'s conclusion false, i.e. the row then certifies that branch (i) holds.
-/

namespace F12S.R8

open Real Finset F12S F12S.R6

/-- N1 `nb_row_sound`: one NB row. Outside branch (i), a long non-unit digit with this `(g, d)` has an exceptional
primitive box direction `D` with `r(D) ≤ cap D` (NB §§1–5, `cap.py`) -/
theorem nb_row_sound (r : RowNB) (hOK : r.side ∧ r.chords ∧ r.classes ∧ r.budget ∧ r.lines)
    {m x : ℕ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hL : Long (m + 1) x)
    (hg : gN m x = r.g) (hd : dN m x = r.d) (hg1 : 1 < r.g)
    (hw : (r.w : ℝ) = r.g * (76 / 1000)) (hh : (r.h : ℝ) = r.g * (23999 / 1000000))
    (hB : ¬ Branch1 m x) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      ∃ D ∈ boxDirs INB, rN (m / r.d) R D.1 D.2 ≤ r.cap D := by
  sorry

/-- N2 `c12_66_of_ledger`: C12.66 (as corrected in the record: branch (i), or a box direction of the row with
`r ≤ cap`) from the ledger -/
theorem c12_66_of_ledger {rows : List RowNB} (hL6 : LedgerNB rows) :
    ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
      Branch1 m x ∨
      ∃ r ∈ rows, r.g = gN m x ∧ r.d = dN m x ∧ ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
        ∃ D ∈ boxDirs INB, rN (m / r.d) R D.1 D.2 ≤ r.cap D := by
  sorry

end F12S.R8
