import R6Check69SoundA
import R6Lines69

/-!
# Round 6, leg 14 (lines): the ledger's fifth field `lines_cover` (`R6LinesCover`), builder B

`LinesCoverProp rows lines` is the field `lines_cover` of builder A's `Ledger69'` (`R6Final.lean`, with the guard
`1 ≤ e.1.cap D` decided by the director), stated here word for word. The Boolean checker `coverOK` works on builder
D's encoded rows (`C69.Row69`) and our encoded retests (`L4.Line69`); `cover_sound` turns `coverOK = true` into
`LinesCoverProp` for the decoded lists. It factors through `survData` (per row: `(g, d, Q, t)` and each survivor with
its cap), so the kernel run can be made on the generated survivor table `survData69` (from builder D's generator
output, `gen/linescover.py --lean`) and, once D's Lean rows exist, linked to them by one `rfl`-line.

The checker tests the partition of the count `gen/linescover.py`: a survivor with cap 0 imposes nothing; otherwise
it is `(1, −N)`, `N ≥ 1`, and each `1 ≤ r ≤ cap` is a retest of `lines`, or a g = 4 diagonal with `r ≤ 2`, or the
row `(4, 4, 4, 8)` (parity, A8).
-/

namespace F12S.R6.LC

open F12S F12S.R6

/-- the field `lines_cover` of `Ledger69'` (builder A's text, `R6Final.lean`) -/
def LinesCoverProp (rows : List (Row × List (ℕ × ℤ))) (lines : List Line4) : Prop :=
  ∀ e ∈ rows, ∀ D ∈ e.2, 1 ≤ e.1.cap D → ∃ N : ℕ, 1 ≤ N ∧ D = (1, -(N : ℤ)) ∧ ∀ r : ℕ, 1 ≤ r → r ≤ e.1.cap D →
    (∃ l ∈ lines, l.g = e.1.g ∧ l.d = e.1.d ∧ l.Q = e.1.Q ∧ l.t = e.1.t ∧ l.N = N ∧ l.r = r) ∨
    (e.1.g = 4 ∧ (e.1.Q = 3 ∨ e.1.Q = 4) ∧ e.1.t = 2 * e.1.Q ∧ N = 1 ∧ r ≤ 2) ∨
    (e.1.g = 4 ∧ e.1.d = 4 ∧ e.1.Q = 4 ∧ e.1.t = 8)

/-! ## The checker (no Mathlib needed in its definitions) -/

/-- the cap of a signed direction in an encoded row (first match, as `Row.cap` of the decoded row) -/
def capE (D : ℕ × ℤ) : List C69.Dir69 → ℕ
  | [] => 0
  | e :: l => if (e.L, (e.N : ℤ)) = D then e.cap else if (e.L, -(e.N : ℤ)) = D then e.cap else capE D l

/-- per row: `(g, d, Q, t)` and the survivors with their caps -/
def survData (r : C69.Row69) : (ℕ × ℕ × ℕ × ℕ) × List ((ℕ × ℤ) × ℕ) :=
  ((r.g, r.d, r.Q, r.t), r.surv.map fun D => (D, capE D r.dirs))

def lineHit (ls : List L4.Line69) (g d Q t N r : ℕ) : Bool :=
  ls.any fun l => l.g == g && l.d == d && l.Q == Q && l.t == t && l.N == N && l.r == r

def pairOK (ls : List L4.Line69) (g d Q t N r : ℕ) : Bool :=
  lineHit ls g d Q t N r || (g == 4 && (Q == 3 || Q == 4) && t == 2 * Q && N == 1 && decide (r ≤ 2)) ||
    (g == 4 && d == 4 && Q == 4 && t == 8)

/-- `f r` for `r = 1 … n` -/
def allR (f : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | n + 1 => f (n + 1) && allR f n

def survOK (ls : List L4.Line69) (k : ℕ × ℕ × ℕ × ℕ) (Dc : (ℕ × ℤ) × ℕ) : Bool :=
  Dc.2 == 0 || (Dc.1.1 == 1 && decide (Dc.1.2 < 0) &&
    allR (fun r => pairOK ls k.1 k.2.1 k.2.2.1 k.2.2.2 Dc.1.2.natAbs r) Dc.2)

/-- the checker on survivor tables -/
def coverOKs (ls : List L4.Line69) (sd : List ((ℕ × ℕ × ℕ × ℕ) × List ((ℕ × ℤ) × ℕ))) : Bool :=
  sd.all fun x => x.2.all (survOK ls x.1)

/-- the checker on encoded rows -/
def coverOK (ls : List L4.Line69) (rs : List C69.Row69) : Bool := coverOKs ls (rs.map survData)

/-! ## Soundness -/

theorem allR_sound (f : ℕ → Bool) : ∀ n, allR f n = true → ∀ r, 1 ≤ r → r ≤ n → f r = true := by
  intro n
  induction n with
  | zero => intro _ r h1 h2; omega
  | succ n ih =>
    intro h r h1 h2
    simp only [allR, Bool.and_eq_true] at h
    rcases Nat.lt_or_ge r (n + 1) with hr | hr
    · exact ih h.2 r h1 (by omega)
    · rw [show r = n + 1 by omega]; exact h.1

theorem cap_decDirs (pk : ℕ) (D : ℕ × ℤ) : ∀ (l : List C69.Dir69) (i : ℕ),
    (((C69.decDirs pk i l).find? (fun e => decide (e.1 = D))).map (fun e => e.2.2.2.2)).getD 0 = capE D l := by
  intro l
  induction l with
  | nil => intro i; simp [C69.decDirs, capE]
  | cons e l ih =>
    intro i
    simp only [C69.decDirs, capE, List.find?_cons]
    by_cases h1 : (e.L, (e.N : ℤ)) = D
    · simp [h1]
    · by_cases h2 : (e.L, -(e.N : ℤ)) = D
      · simp [h1, h2]
      · simp only [h1, h2, decide_false, ite_false]
        exact ih (i + 1)

/-- the cap of the decoded row is the encoded cap -/
theorem cap_decode (pp : List (ℕ × ℕ × ℕ)) (r : C69.Row69) (D : ℕ × ℤ) :
    (C69.decode pp r).cap D = capE D r.dirs := by
  unfold Row.cap C69.decode
  exact cap_decDirs r.Cpk D r.dirs 0

theorem pairOK_sound (ls : List L4.Line69) (g d Q t N r : ℕ) (h : pairOK ls g d Q t N r = true) :
    (∃ l ∈ ls.map L4.decode, l.g = g ∧ l.d = d ∧ l.Q = Q ∧ l.t = t ∧ l.N = N ∧ l.r = r) ∨
    (g = 4 ∧ (Q = 3 ∨ Q = 4) ∧ t = 2 * Q ∧ N = 1 ∧ r ≤ 2) ∨ (g = 4 ∧ d = 4 ∧ Q = 4 ∧ t = 8) := by
  simp only [pairOK, lineHit, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, List.any_eq_true,
    decide_eq_true_eq] at h
  rcases h with (⟨l, hl, ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩⟩ | ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩) | ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩
  · exact Or.inl ⟨L4.decode l, List.mem_map.mpr ⟨l, hl, rfl⟩, h1, h2, h3, h4, h5, h6⟩
  · exact Or.inr (Or.inl ⟨h1, h2, h3, h4, h5⟩)
  · exact Or.inr (Or.inr ⟨h1, h2, h3, h4⟩)

/-- **Soundness of the cover checker.** -/
theorem cover_sound (pp : List (ℕ × ℕ × ℕ)) (rs : List C69.Row69) (ls : List L4.Line69)
    (h : coverOK ls rs = true) :
    LinesCoverProp (rs.map fun r => (C69.decode pp r, r.surv)) (ls.map L4.decode) := by
  intro e he D hD hcap
  obtain ⟨r, hr, rfl⟩ := List.mem_map.mp he
  simp only [coverOK, coverOKs, List.all_eq_true, List.mem_map] at h
  have hrow := h (survData r) ⟨r, hr, rfl⟩ (D, capE D r.dirs) (List.mem_map.mpr ⟨D, hD, rfl⟩)
  rw [cap_decode] at hcap ⊢
  simp only [survOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hrow
  rcases hrow with h0 | ⟨⟨hL, hn⟩, hall⟩
  · omega
  refine ⟨D.2.natAbs, by omega, ?_, ?_⟩
  · obtain ⟨L, n⟩ := D
    simp only at hL hn ⊢
    rw [hL, Int.ofNat_natAbs_of_nonpos hn.le, neg_neg]
  · intro k hk1 hk2
    exact pairOK_sound ls _ _ _ _ _ _ (allR_sound _ _ hall k hk1 hk2)

/-- for the retests of `R6Lines69`: `lines69 = lines69E.map L4.decode` -/
def lines69E : List L4.Line69 :=
  [L4.ln0, L4.ln1, L4.ln2, L4.ln3, L4.ln4, L4.ln5, L4.ln6, L4.ln7, L4.ln8, L4.ln9, L4.ln10, L4.ln11, L4.ln12,
    L4.ln13, L4.ln14, L4.ln15, L4.ln16, L4.ln17, L4.ln18, L4.ln19, L4.ln20, L4.ln21]

theorem lines69_eq : L4.lines69 = lines69E.map L4.decode := rfl

/-! ## The generated survivor table and the kernel run -/

/-- the survivor table of the 199 generated rows (`gen/linescover.py`, from builder D's `gen-d/out/rows.json`) -/
def survData69 : List ((ℕ × ℕ × ℕ × ℕ) × List ((ℕ × ℤ) × ℕ)) :=
  [((3, 3, 1, 9), [((1, -3), 3)]),
    ((3, 3, 1, 12), []),
    ((3, 3, 1, 15), []),
    ((3, 3, 1, 18), []),
    ((3, 3, 1, 21), []),
    ((3, 3, 1, 24), []),
    ((3, 3, 2, 3), []),
    ((3, 3, 2, 6), []),
    ((3, 3, 2, 9), []),
    ((3, 3, 2, 12), []),
    ((3, 3, 2, 15), []),
    ((3, 3, 3, 3), []),
    ((3, 3, 3, 6), []),
    ((3, 3, 3, 9), []),
    ((4, 4, 1, 8), []),
    ((4, 4, 1, 10), []),
    ((4, 4, 1, 12), []),
    ((4, 4, 1, 14), []),
    ((4, 4, 1, 16), [((1, -4), 0)]),
    ((4, 4, 1, 18), []),
    ((4, 4, 1, 20), []),
    ((4, 4, 1, 22), []),
    ((4, 4, 1, 24), []),
    ((4, 4, 1, 26), []),
    ((4, 4, 1, 28), []),
    ((4, 4, 2, 8), []),
    ((4, 4, 2, 12), []),
    ((4, 4, 2, 16), []),
    ((4, 4, 2, 20), []),
    ((4, 4, 3, 2), []),
    ((4, 4, 3, 4), []),
    ((4, 4, 3, 6), [((1, -1), 9)]),
    ((4, 4, 3, 8), []),
    ((4, 4, 3, 10), []),
    ((4, 4, 3, 12), []),
    ((4, 4, 3, 14), []),
    ((4, 4, 3, 16), []),
    ((4, 4, 4, 4), []),
    ((4, 4, 4, 8), [((1, -1), 6)]),
    ((4, 4, 6, 12), [((1, -1), 2)]),
    ((4, 8, 1, 8), []),
    ((4, 8, 1, 10), []),
    ((4, 8, 1, 12), []),
    ((4, 8, 1, 14), []),
    ((4, 8, 1, 16), [((1, -4), 0)]),
    ((4, 8, 1, 18), []),
    ((4, 8, 1, 20), []),
    ((4, 8, 1, 22), []),
    ((4, 8, 1, 24), []),
    ((4, 8, 1, 26), []),
    ((4, 8, 1, 28), []),
    ((4, 8, 1, 30), []),
    ((4, 8, 2, 8), []),
    ((4, 8, 2, 12), []),
    ((4, 8, 2, 16), []),
    ((4, 8, 2, 20), []),
    ((4, 8, 2, 24), []),
    ((4, 8, 3, 2), []),
    ((4, 8, 3, 4), []),
    ((4, 8, 3, 6), [((1, -1), 9)]),
    ((4, 8, 3, 8), []),
    ((4, 8, 3, 10), []),
    ((4, 8, 3, 12), []),
    ((4, 8, 3, 14), []),
    ((4, 8, 3, 16), []),
    ((4, 8, 3, 18), []),
    ((4, 8, 4, 4), []),
    ((4, 8, 4, 8), [((1, -1), 4)]),
    ((4, 8, 6, 12), [((1, -1), 1)]),
    ((7, 7, 1, 14), []),
    ((7, 7, 1, 21), []),
    ((7, 7, 1, 28), []),
    ((7, 7, 2, 7), []),
    ((7, 7, 2, 14), []),
    ((7, 7, 2, 21), []),
    ((7, 7, 3, 7), []),
    ((7, 7, 3, 14), []),
    ((7, 7, 3, 21), []),
    ((7, 7, 4, 7), []),
    ((7, 7, 4, 14), []),
    ((7, 7, 5, 7), []),
    ((7, 7, 5, 14), []),
    ((7, 7, 6, 7), []),
    ((7, 7, 7, 7), []),
    ((7, 7, 8, 7), []),
    ((8, 8, 1, 16), []),
    ((8, 8, 1, 24), []),
    ((8, 8, 2, 8), []),
    ((8, 8, 2, 16), [((1, -2), 0)]),
    ((8, 8, 2, 24), []),
    ((8, 8, 3, 8), []),
    ((8, 8, 3, 16), []),
    ((8, 8, 4, 8), []),
    ((8, 8, 4, 16), []),
    ((8, 8, 5, 8), []),
    ((8, 8, 5, 16), []),
    ((8, 8, 6, 8), []),
    ((8, 8, 7, 8), []),
    ((8, 8, 8, 8), [((2, -1), 0)]),
    ((9, 9, 1, 9), []),
    ((9, 9, 1, 12), []),
    ((9, 9, 1, 15), []),
    ((9, 9, 1, 18), []),
    ((9, 9, 1, 21), []),
    ((9, 9, 1, 24), [((1, -4), 0)]),
    ((9, 9, 1, 27), []),
    ((9, 9, 2, 9), []),
    ((9, 9, 2, 12), []),
    ((9, 9, 2, 15), []),
    ((9, 9, 2, 18), []),
    ((9, 9, 2, 21), []),
    ((9, 9, 2, 24), []),
    ((9, 9, 3, 9), [((1, -1), 0)]),
    ((9, 9, 3, 18), []),
    ((9, 9, 4, 6), []),
    ((9, 9, 4, 9), []),
    ((9, 9, 4, 12), [((1, -1), 0)]),
    ((9, 9, 4, 15), []),
    ((9, 9, 4, 18), []),
    ((9, 9, 5, 3), []),
    ((9, 9, 5, 6), []),
    ((9, 9, 5, 9), []),
    ((9, 9, 5, 12), []),
    ((9, 9, 5, 15), [((1, -1), 0)]),
    ((9, 9, 5, 18), []),
    ((9, 9, 6, 9), []),
    ((9, 9, 7, 3), []),
    ((9, 9, 7, 6), []),
    ((9, 9, 7, 9), []),
    ((9, 9, 7, 12), []),
    ((9, 9, 8, 3), [((4, -1), 0)]),
    ((9, 9, 8, 6), []),
    ((9, 9, 8, 9), []),
    ((9, 9, 9, 9), []),
    ((9, 9, 10, 3), []),
    ((9, 9, 10, 6), []),
    ((9, 27, 1, 9), []),
    ((9, 27, 1, 12), []),
    ((9, 27, 1, 15), []),
    ((9, 27, 1, 18), []),
    ((9, 27, 1, 21), []),
    ((9, 27, 1, 24), [((1, -4), 0)]),
    ((9, 27, 1, 27), []),
    ((9, 27, 1, 30), []),
    ((9, 27, 1, 33), []),
    ((9, 27, 1, 36), []),
    ((9, 27, 1, 39), []),
    ((9, 27, 1, 42), []),
    ((9, 27, 2, 9), []),
    ((9, 27, 2, 12), []),
    ((9, 27, 2, 15), []),
    ((9, 27, 2, 18), []),
    ((9, 27, 2, 21), []),
    ((9, 27, 2, 24), []),
    ((9, 27, 2, 27), []),
    ((9, 27, 2, 30), []),
    ((9, 27, 2, 33), []),
    ((9, 27, 2, 36), []),
    ((9, 27, 3, 9), [((1, -1), 0)]),
    ((9, 27, 3, 18), []),
    ((9, 27, 3, 27), []),
    ((9, 27, 4, 6), []),
    ((9, 27, 4, 9), []),
    ((9, 27, 4, 12), [((1, -1), 0)]),
    ((9, 27, 4, 15), []),
    ((9, 27, 4, 18), []),
    ((9, 27, 4, 21), []),
    ((9, 27, 4, 24), []),
    ((9, 27, 4, 27), []),
    ((9, 27, 4, 30), []),
    ((9, 27, 5, 3), []),
    ((9, 27, 5, 6), []),
    ((9, 27, 5, 9), []),
    ((9, 27, 5, 12), []),
    ((9, 27, 5, 15), [((1, -1), 0)]),
    ((9, 27, 5, 18), []),
    ((9, 27, 5, 21), []),
    ((9, 27, 5, 24), []),
    ((9, 27, 5, 27), []),
    ((9, 27, 6, 9), []),
    ((9, 27, 6, 18), [((1, -1), 0)]),
    ((9, 27, 7, 3), []),
    ((9, 27, 7, 6), []),
    ((9, 27, 7, 9), []),
    ((9, 27, 7, 12), []),
    ((9, 27, 7, 15), []),
    ((9, 27, 7, 18), []),
    ((9, 27, 7, 21), [((1, -1), 0)]),
    ((9, 27, 8, 3), [((4, -1), 0)]),
    ((9, 27, 8, 6), []),
    ((9, 27, 8, 9), []),
    ((9, 27, 8, 12), []),
    ((9, 27, 8, 15), []),
    ((9, 27, 9, 9), []),
    ((9, 27, 10, 3), []),
    ((9, 27, 10, 6), []),
    ((9, 27, 10, 9), []),
    ((9, 27, 11, 3), []),
    ((9, 27, 11, 6), [])]

theorem survData69_ok : coverOKs lines69E survData69 = true := by decide +kernel

/-- **`lines_cover` for the generated rows**: for any encoded rows whose survivor table is the generated one (one
`rfl`/`decide` line once builder D's Lean rows exist), the field holds for the decoded rows and our `lines69` -/
theorem lines_cover_of_survData (pp : List (ℕ × ℕ × ℕ)) (rs : List C69.Row69) (hrs : rs.map survData = survData69) :
    LinesCoverProp (rs.map fun r => (C69.decode pp r, r.surv)) L4.lines69 := by
  rw [lines69_eq]
  apply cover_sound
  unfold coverOK
  rw [hrs]
  exact survData69_ok

end F12S.R6.LC
