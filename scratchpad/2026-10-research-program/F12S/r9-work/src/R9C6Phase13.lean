import R9C6Phase12
import R9C6Phase4

/-!
# Round 9, leg L11, part 13: per-mode bounds with the `√m/T` allowance split off (`R9C6Phase13`)

Off the line: `Σ_s term ≤ l11_b(ij) + x_j Y_i √m/T` (Lemma C through `l1_mode`, `rho_le`, `l11_off_le`).
On the line, mode `k(L, n)`, `k ∈ ℤ ∖ 0`: `Σ_s term ≤ l11_main k + x Y √m/T`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

set_option maxHeartbeats 1000000 in
theorem l11_off_mode {m x : ℕ} (hm : 1000000000 ≤ m) (hco : Nat.Coprime x m) {R : ℤ}
    (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (k₀ : ℤ) {w h : ℝ} (hh : 0 < h)
    (hhw : h ≤ w) {ij : ℤ × ℤ} (hij : ij ≠ 0) (hoff : (L : ℤ) * ij.2 - n * ij.1 ≠ 0) :
    ∑' s, l11_term m x R k₀ w h ij s ≤
      l11_b w (fun j => |coef w h j|) (Ycoef aTL) √((rN m R L n * max L n.natAbs : ℕ) : ℝ) ij +
        |coef w h ij.2| * Ycoef aTL ij.1 * (√(m : ℝ) / (Tw m)) := by
  have hm0 : 0 < m := by omega
  obtain ⟨hT1, _⟩ := l11_T_bounds hm
  have hXz : Nat.gcd m ((x : ℤ) ^ 3).natAbs = 1 := by
    rw [Int.natAbs_pow, Int.natAbs_natCast]; exact (Nat.Coprime.pow_left 3 hco).symm
  have hij' : (ij.1, ij.2) ≠ 0 := by simpa using hij
  set ρ := Lumen.Fejer.rho (Tw m) (rN m R ij.1 ij.2) with hρ
  have hA := (l11_alias1 ((ij.2 : ℝ) * R / m) ij.1).mul_left (|coef w h ij.2| * ρ)
  have hle : ∀ s, l11_term m x R k₀ w h ij s ≤
      |coef w h ij.2| * ρ * (Hs aTL ((ij.2 : ℝ) * R / m + s) * Hs aTL (ij.1 - ((ij.2 : ℝ) * R / m + s))) := by
    intro s
    have := l1_mode hm0 hT1 hXz l11_aTL_pos.le w h R k₀ hij' s
    simp only [l11_term]
    rw [l1_fejQ_eq]
    have e : (((ij.2 : ℝ) * R / m + s + ij.1 / m) * (x : ℝ) ^ 3) = (((ij.2 : ℝ) * R / m + s + ij.1 / m) * (((x : ℤ) ^ 3 : ℤ) : ℝ)) := by
      push_cast; ring
    rw [e]
    linarith
  have hS := Summable.of_nonneg_of_le (l11_term_nonneg m x R k₀ w h ij) hle hA.summable
  have h1 : ∑' s, l11_term m x R k₀ w h ij s ≤ |coef w h ij.2| * ρ * Ycoef aTL ij.1 :=
    (hS.tsum_le_tsum hle hA.summable).trans (le_of_eq hA.tsum_eq)
  have hr1 : (0 : ℝ) < rN m R ij.1 ij.2 := by exact_mod_cast l11_rN_pos hm0 R ij.1 ij.2
  have hρle := Lumen.Fejer.rho_le (Tw m) (rN m R ij.1 ij.2) (by omega) (l11_rN_pos hm0 R ij.1 ij.2)
  have hsq : √(rN m R ij.1 ij.2 : ℝ) / (Tw m) ≤ √(m : ℝ) / (Tw m) := by
    apply div_le_div_of_nonneg_right _ (by positivity)
    apply Real.sqrt_le_sqrt
    have : rN m R ij.1 ij.2 ≤ m := (Nat.div_le_self _ _)
    exact_mod_cast this
  have hoffb := l11_off_le hm hR hL1 hh hhw l11_aTL_pos (by unfold aTL; norm_num) hij' hoff
  have hxY : 0 ≤ |coef w h ij.2| * Ycoef aTL ij.1 :=
    mul_nonneg (abs_nonneg _) (Ycoef_nonneg l11_aTL_pos (by unfold aTL; norm_num) _)
  have h2 : |coef w h ij.2| * ρ * Ycoef aTL ij.1 ≤
      |coef w h ij.2| * Ycoef aTL ij.1 * (1 / √(rN m R ij.1 ij.2 : ℝ)) +
        |coef w h ij.2| * Ycoef aTL ij.1 * (√(m : ℝ) / (Tw m)) := by
    have hρ2 : ρ ≤ 1 / √(rN m R ij.1 ij.2 : ℝ) + √(m : ℝ) / (Tw m) := by linarith [hρle, hsq]
    have := mul_le_mul_of_nonneg_left hρ2 hxY
    linarith
  have hb : l11_b w (fun j => |coef w h j|) (Ycoef aTL) √((rN m R L n * max L n.natAbs : ℕ) : ℝ) (ij.1, ij.2) =
      l11_b w (fun j => |coef w h j|) (Ycoef aTL) √((rN m R L n * max L n.natAbs : ℕ) : ℝ) ij := rfl
  rw [hb] at hoffb
  linarith

end F12S.R9
