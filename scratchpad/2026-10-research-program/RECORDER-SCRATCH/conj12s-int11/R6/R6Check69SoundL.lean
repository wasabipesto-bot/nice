import R6Check69SoundK

/-!
# Round 6, leg 10 (builder D): the assembly with `sumBd_eq` and `bill_le` discharged

Open hypotheses left: `hclasses` (builder C's `classes_sound`) and `htail` (builder B's tail lemma).
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

theorem n4Aux_len (pk th : ℕ) : ∀ (hs : List ℕ) (cs : List (List ℕ)), n4Aux pk th hs cs = true → hs.length = cs.length := by
  intro hs
  induction hs with
  | nil => intro cs h; cases cs <;> simp_all [n4Aux]
  | cons a hs ih =>
    intro cs h
    cases cs with
    | nil => simp [n4Aux] at h
    | cons c cs =>
      simp only [n4Aux, Bool.and_eq_true] at h
      simp [ih cs h.2]

theorem row_ok_of_pieces' (pp : List (ℕ × ℕ × ℕ)) (sq sq64 : List ℕ) (cls : List (List ℕ)) (tx ty : Tab69)
    (r : Row69) (hpp : PPFacts pp) (hcl : cls.length = pp.length)
    (hsq : sqOK sq = true) (hsq64 : sq64OK sq64 = true) (htx : tabOK sq tx = true) (hty : tabOK sq ty = true)
    (htm : tabsMatch tx ty r = true) (hd : dirsEq r.dirs (primAll 32) = true) (h12 : n12OK r = true)
    (h3 : n3OK sq64 tx ty r = true) (h4 : n4OK cls r = true) (h5 : n5OK sq pp tx ty r = true)
    (h6 : n6OK sq64 tx ty r = true) (h7 : n7OK r = true)
    (hclasses : (∀ D ∈ boxDirs I₀, Row.Cd (decode pp r) D ≤ (decode pp r).θ) → n4OK cls r = true →
      (decode pp r).classes)
    (htail : TabFacts2 sq tx → TabFacts2 sq ty → qle (tailU tx ty r) (r.tailUb, D) = true →
      ∀ {Z : ℕ} {R : ℤ}, (decode pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
        outEx (decode pp r).P ((decode pp r).Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ)) :
    (decode pp r).OK r.surv :=
  row_ok_of_pieces pp sq sq64 cls tx ty r hsq hsq64 htx hty htm hd h12 h3 h4 h5 h6 h7 hclasses htail
    (sumBd_eq pp r hd) (bill_le pp r hpp (by rw [n4Aux_len _ _ _ _ h4, hcl]))

end F12S.R6.C69
