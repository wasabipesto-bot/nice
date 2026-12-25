import R9C6Phase16

/-!
# Round 9, leg L11, part 17: the series of A1 over the modes `ij ≠ 0` (`R9C6Phase17`)

`l11_S1_bound`: A1's mode sum ≤ `Σ_k main k + Σ l11_b + (√m/T)·(w + u − w Y₀)`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

set_option maxHeartbeats 1000000 in
/-- the series of the line modes over `k ∈ ℤ` -/
theorem l11_main_series {m : ℕ} (R : ℤ) {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hn : n ≠ 0) {w h : ℝ} (hh : 0 < h) :
    Summable (l11_main m R L n w h) ∧
      ∑' k, l11_main m R L n w h k ≤ 2 * ∑ j ∈ range 32, l11_main m R L n w h ((j : ℤ) + 1) +
        2 * (LayerI.C62.YR / (π * n.natAbs * L ^ 2) / 2048) := by
  have hYR : 0 ≤ LayerI.C62.YR := LayerI.C62.YR_pos.le
  have hN : (1 : ℝ) ≤ n.natAbs := by exact_mod_cast Int.natAbs_pos.mpr hn
  have hLR : (1 : ℝ) ≤ L := by exact_mod_cast hL1
  apply l11_kseries (by positivity)
  · unfold l11_main; simp
  · intro k; unfold l11_main; simp [Int.natAbs_neg]
  · intro k; unfold l11_main
    split_ifs
    · exact le_rfl
    · exact mul_nonneg (abs_nonneg _) (tsum_nonneg (l11_G_nonneg _ _ _ _ _ _))
    · exact mul_nonneg (abs_nonneg _) (Ycoef_nonneg l11_aTL_pos (by unfold aTL; norm_num) _)
  · intro k hk
    unfold l11_main
    have hk0 : ((k : ℕ) : ℤ) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
    rw [if_neg hk0, if_neg (by simp; omega)]
    simp only [Int.natAbs_natCast]
    have hkn : ((k : ℤ) * n) ≠ 0 := mul_ne_zero hk0 hn
    have hkL : ((k : ℤ) * L) ≠ 0 := mul_ne_zero hk0 (by exact_mod_cast (by omega : L ≠ 0))
    have h1 := l11_coef_le (w := w) hh hkn
    have h2 := l11_Y_le hkL
    have hkR : (33 : ℝ) ≤ k := by exact_mod_cast hk
    have e1 : |(((k : ℤ) * n : ℤ) : ℝ)| = (k : ℝ) * n.natAbs := by
      push_cast; rw [abs_mul, Nat.abs_cast, Nat.cast_natAbs, Int.cast_abs]
    rw [e1] at h1
    have e2 : ((((k : ℤ) * L : ℤ) : ℝ)) ^ 2 = (k : ℝ) ^ 2 * (L : ℝ) ^ 2 := by push_cast; ring
    rw [e2] at h2
    have hY0 := Ycoef_nonneg l11_aTL_pos (by unfold aTL; norm_num : aTL ≤ 1 / 2) ((k : ℤ) * L)
    calc |coef w h ((k : ℤ) * n)| * Ycoef aTL ((k : ℤ) * L)
        ≤ (1 / (π * ((k : ℝ) * n.natAbs))) * (LayerI.C62.YR / ((k : ℝ) ^ 2 * (L : ℝ) ^ 2)) :=
          mul_le_mul h1 h2 hY0 (by positivity)
      _ = LayerI.C62.YR / (π * n.natAbs * L ^ 2) / (k : ℝ) ^ 3 := by
          field_simp

set_option maxHeartbeats 1000000 in
theorem l11_S1_bound {m x : ℕ} (hm : 1000000000 ≤ m) (hco : Nat.Coprime x m) (hS : ¬ Small4 m x)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hL2 : L ≤ 2)
    (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hN9 : n.natAbs ≤ 9) (hC5 : l11_C5Type)
    (k₀ : ℤ) {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) :
    (∑' ij : ℤ × ℤ, if ij = 0 then 0 else ∑' s, l11_term m x R k₀ w h ij s) ≤
      (∑' k : ℤ, l11_main m R L n w h k) +
      (∑' ij, l11_b w (fun j => |coef w h j|) (Ycoef aTL) √((rN m R L n * max L n.natAbs : ℕ) : ℝ) ij) +
      (√(m : ℝ) / (Tw m)) * ((w + ∑' j : ℤ, if j = 0 then 0 else |coef w h j|) - w * Ycoef aTL 0) := by
  have hm0 : 0 < m := by omega
  have hw0 : 0 ≤ w := by linarith
  have hTR : (0 : ℝ) < Tw m := by exact_mod_cast (l11_T_bounds hm).1
  set sq : ℝ := √(m : ℝ) / (Tw m) with hsq
  have hsq0 : 0 ≤ sq := by positivity
  set D : ℝ := √((rN m R L n * max L n.natAbs : ℕ) : ℝ) with hD
  have hY0 := Ycoef_nonneg l11_aTL_pos (by unfold aTL; norm_num : aTL ≤ 1 / 2)
  set P : ℤ × ℤ → ℝ := fun ij => Ycoef aTL ij.1 * |coef w h ij.2| with hP
  have hPs := l11_xY_hasSum hh hw0
  have hP0 : ∀ ij, 0 ≤ P ij := fun ij => mul_nonneg (hY0 _) (abs_nonneg _)
  set F : ℤ × ℤ → ℝ := fun ij => if ij = 0 then 0 else ∑' s, l11_term m x R k₀ w h ij s with hF
  have hF0 : ∀ ij, 0 ≤ F ij := fun ij => by
    simp only [hF]; split_ifs
    · exact le_rfl
    · exact tsum_nonneg (l11_term_nonneg m x R k₀ w h ij)
  have hFP : ∀ ij, F ij ≤ P ij := fun ij => by
    simp only [hF, hP]; split_ifs
    · exact hP0 ij
    · have := (l11_term_le_xY hm (x := x) R k₀ w h ij).2; linarith
  have hFs : Summable F := Summable.of_nonneg_of_le hF0 hFP hPs.summable
  -- the on/off split
  set on : ℤ × ℤ → Prop := fun ij => (L : ℤ) * ij.2 - n * ij.1 = 0 with hon
  set Q : ℤ × ℤ → ℝ := fun ij => if ij = 0 then 0 else P ij * sq with hQ
  have hQ0 : ∀ ij, 0 ≤ Q ij := fun ij => by
    simp only [hQ]; split_ifs; exact le_rfl; exact mul_nonneg (hP0 ij) hsq0
  have hQs : HasSum Q ((1 * (w + ∑' j : ℤ, if j = 0 then 0 else |coef w h j|) - w * Ycoef aTL 0) * sq) := by
    have h1 := (hPs.mul_right sq)
    have h2 : Q = fun ij => P ij * sq - (if ij = 0 then w * Ycoef aTL 0 * sq else 0) := by
      funext ij; simp only [hQ, hP]
      split_ifs with hij
      · subst hij; simp [coef, abs_of_nonneg hw0]; ring
      · ring
    rw [h2, sub_mul]
    exact h1.sub (hasSum_ite_eq 0 _)
  set Fon : ℤ × ℤ → ℝ := fun ij => if on ij then F ij else 0 with hFon
  set Foff : ℤ × ℤ → ℝ := fun ij => if on ij then 0 else F ij with hFoff
  set Qon : ℤ × ℤ → ℝ := fun ij => if on ij then Q ij else 0 with hQon
  set Qoff : ℤ × ℤ → ℝ := fun ij => if on ij then 0 else Q ij with hQoff
  have hFsplit : ∀ ij, F ij = Fon ij + Foff ij := fun ij => by
    simp only [hFon, hFoff]; split_ifs <;> ring
  have hQsplit : ∀ ij, Q ij = Qon ij + Qoff ij := fun ij => by
    simp only [hQon, hQoff]; split_ifs <;> ring
  have hFonS : Summable Fon := Summable.of_nonneg_of_le
    (fun ij => by simp only [hFon]; split_ifs; exact hF0 ij; exact le_rfl)
    (fun ij => by simp only [hFon]; split_ifs; exact le_rfl; exact hF0 ij) hFs
  have hFoffS : Summable Foff := Summable.of_nonneg_of_le
    (fun ij => by simp only [hFoff]; split_ifs; exact le_rfl; exact hF0 ij)
    (fun ij => by simp only [hFoff]; split_ifs; exact hF0 ij; exact le_rfl) hFs
  have hQonS : Summable Qon := Summable.of_nonneg_of_le
    (fun ij => by simp only [hQon]; split_ifs; exact hQ0 ij; exact le_rfl)
    (fun ij => by simp only [hQon]; split_ifs; exact le_rfl; exact hQ0 ij) hQs.summable
  have hQoffS : Summable Qoff := Summable.of_nonneg_of_le
    (fun ij => by simp only [hQoff]; split_ifs; exact le_rfl; exact hQ0 ij)
    (fun ij => by simp only [hQoff]; split_ifs; exact hQ0 ij; exact le_rfl) hQs.summable
  -- off the line
  have hbS := l11_b_hasSum (w := w) (x := fun j => |coef w h j|) (Y := Ycoef aTL) D hw0 (xw_evenW hh)
    (yw_evenW l11_aTL_pos (by unfold aTL; norm_num))
  have hb0 := l11_b_nonneg (w := w) (x := fun j => |coef w h j|) (Y := Ycoef aTL) (D := D) hw0
    (Real.sqrt_nonneg _) (xw_evenW hh) (yw_evenW l11_aTL_pos (by unfold aTL; norm_num))
  have hoff : ∀ ij, Foff ij ≤ l11_b w (fun j => |coef w h j|) (Ycoef aTL) D ij + Qoff ij := by
    intro ij
    simp only [hFoff, hQoff]
    split_ifs with hon'
    · linarith [hb0 ij]
    · have hij : ij ≠ 0 := by intro h0; apply hon'; simp only [hon, h0]; simp
      simp only [hF, hQ, if_neg hij, hP]
      have := l11_off_mode hm hco hR (n := n) hL1 k₀ hh hhw hij hon'
      linarith
  have hoffT : ∑' ij, Foff ij ≤ ∑' ij, l11_b w (fun j => |coef w h j|) (Ycoef aTL) D ij + ∑' ij, Qoff ij := by
    rw [← hbS.summable.tsum_add hQoffS]
    exact hFoffS.tsum_le_tsum hoff (hbS.summable.add hQoffS)
  -- on the line: reindex by k
  set f : ℤ → ℤ × ℤ := fun k => (k * L, k * n) with hf
  have hfinj : Function.Injective f := by
    intro a b hab
    have : a * (L : ℤ) = b * L := congrArg Prod.fst hab
    exact mul_right_cancel₀ (by exact_mod_cast (by omega : L ≠ 0)) this
  have hsuppF : Function.support Fon ⊆ Set.range f := by
    intro ij hij
    simp only [Function.mem_support, hFon] at hij
    by_cases hon' : on ij
    · obtain ⟨k, hk⟩ := l11_on_line hL1 hcop hon'
      exact ⟨k, by rw [hf]; simp only; rw [← hk]⟩
    · rw [if_neg hon'] at hij; exact absurd rfl hij
  have hsuppQ : Function.support Qon ⊆ Set.range f := by
    intro ij hij
    simp only [Function.mem_support, hQon] at hij
    by_cases hon' : on ij
    · obtain ⟨k, hk⟩ := l11_on_line hL1 hcop hon'
      exact ⟨k, by rw [hf]; simp only; rw [← hk]⟩
    · rw [if_neg hon'] at hij; exact absurd rfl hij
  have hFon_f : ∀ k, Fon (f k) ≤ l11_main m R L n w h k + Qon (f k) := by
    intro k
    have honk : on (f k) := by simp only [hon, hf]; ring
    simp only [hFon, hQon, if_pos honk]
    by_cases hk : k = 0
    · subst hk
      simp only [hf, hF, hQ, zero_mul, Prod.mk_zero_zero, if_pos rfl]
      unfold l11_main; simp
    · have hfk : f k ≠ 0 := by
        intro h0; apply hk
        have : k * (L : ℤ) = 0 := congrArg Prod.fst h0
        rcases mul_eq_zero.mp this with h1 | h1
        · exact h1
        · exfalso; have : (L : ℤ) ≠ 0 := by exact_mod_cast (by omega : L ≠ 0)
          exact this h1
      have hfk' : ((k * L : ℤ), k * n) ≠ 0 := hfk
      simp only [hF, hQ, hP, hf]
      rw [if_neg hfk', if_neg hfk']
      have := l11_on_mode hm hco hS hR hL1 hL2 hn hcop hN9 hC5 k₀ w h hk
      have e : Ycoef aTL (k * L) * |coef w h (k * n)| * sq =
          |coef w h (k * n)| * Ycoef aTL (k * L) * (√(m : ℝ) / (Tw m)) := by rw [hsq]; ring
      linarith
  have hmainS := (l11_main_series (m := m) R hL1 hn (w := w) hh).1
  have honT : ∑' ij, Fon ij ≤ ∑' k, l11_main m R L n w h k + ∑' ij, Qon ij := by
    rw [← hfinj.tsum_eq hsuppF, ← hfinj.tsum_eq hsuppQ]
    have hQf : Summable (fun k => Qon (f k)) := hQonS.comp_injective hfinj
    have hFf : Summable (fun k => Fon (f k)) := hFonS.comp_injective hfinj
    rw [← hmainS.tsum_add hQf]
    exact hFf.tsum_le_tsum hFon_f (hmainS.add hQf)
  -- totals
  have hFT : ∑' ij, F ij = ∑' ij, Fon ij + ∑' ij, Foff ij := by
    rw [← hFonS.tsum_add hFoffS]; exact tsum_congr hFsplit
  have hQT : ∑' ij, Q ij = ∑' ij, Qon ij + ∑' ij, Qoff ij := by
    rw [← hQonS.tsum_add hQoffS]; exact tsum_congr hQsplit
  have hQv := hQs.tsum_eq
  rw [hbS.tsum_eq] at hoffT
  show ∑' ij, F ij ≤ _
  rw [hbS.tsum_eq]
  have : (1 * (w + ∑' j : ℤ, if j = 0 then 0 else |coef w h j|) - w * Ycoef aTL 0) * sq =
      sq * ((w + ∑' j : ℤ, if j = 0 then 0 else |coef w h j|) - w * Ycoef aTL 0) := by ring
  rw [this] at hQv
  linarith

end F12S.R9
