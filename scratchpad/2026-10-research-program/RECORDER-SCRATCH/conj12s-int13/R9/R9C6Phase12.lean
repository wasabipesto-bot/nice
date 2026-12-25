import R9C6Phase11

/-!
# Round 9, leg L11, part 12: the alias sums of the modes of A1 (`R9C6Phase12`)

`l11_inner ij` is A1's inner sum over the aliases `s` of the mode `ij`. Bounds: any mode by `x_j Y_i`
(`fejQ ≤ 1`); the line modes `±k(L, n)`, `k ≥ 1`, by `x_{kN}(Σ_j G_k(j) + Y_{kL}√m/T)`; the origin's
aliases `s ≠ 0` by `w(Σ_j G_0(j) + Y_0 √m/T)`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

/-- A1's alias sum of the mode `ij` (exported definition) -/
noncomputable def l11_term (m x : ℕ) (R k₀ : ℤ) (w h : ℝ) (ij : ℤ × ℤ) (s : ℤ) : ℝ :=
  |coef w h ij.2| * Hs aTL (ij.2 * R / m + s) * Hs aTL (ij.1 - (ij.2 * R / m + s)) *
    fejQ (Tw m) ((ij.2 * R / m + s + ij.1 / m) * (x : ℝ) ^ 3)
      ((ij.2 * R / m + s + ij.1 / m) * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))

theorem l11_fejQ_nonneg (T : ℕ) (γ δ : ℝ) : 0 ≤ fejQ T γ δ := by unfold fejQ; positivity

theorem l11_fejQ_le_one {m : ℕ} (hm : 1000000000 ≤ m) (k₀ : ℤ) (γ : ℝ) :
    fejQ (Tw m) γ (γ * ((k₀ : ℝ) + 1 / (m : ℝ))) ≤ 1 := by
  rw [l1_fejQ_eq]; exact nm_Fq_le_one (l11_T_bounds hm).1 k₀ γ

/-- T1 at `g = 1` in the form used here -/
theorem l11_alias1 (β : ℝ) (i : ℤ) :
    HasSum (fun s : ℤ => Hs aTL (β + s) * Hs aTL (i - (β + s))) (Ycoef aTL i) := by
  have := alias_sum 1 le_rfl l11_aTL_pos (by unfold aTL; norm_num) β i
  convert this using 1
  funext s
  simp only [Nat.cast_one, div_one]
  rw [show (i : ℝ) - (β + s) = i - β - s by ring]

theorem l11_term_nonneg (m x : ℕ) (R k₀ : ℤ) (w h : ℝ) (ij : ℤ × ℤ) (s : ℤ) : 0 ≤ l11_term m x R k₀ w h ij s := by
  unfold l11_term
  have := nm_Hs_nonneg l11_aTL_pos.le
  exact mul_nonneg (mul_nonneg (mul_nonneg (abs_nonneg _) (this _)) (this _)) (l11_fejQ_nonneg _ _ _)

/-- any mode: the alias sum is summable and at most `x_j Y_i` -/
theorem l11_term_le_xY {m x : ℕ} (hm : 1000000000 ≤ m) (R k₀ : ℤ) (w h : ℝ) (ij : ℤ × ℤ) :
    Summable (l11_term m x R k₀ w h ij) ∧ ∑' s, l11_term m x R k₀ w h ij s ≤ |coef w h ij.2| * Ycoef aTL ij.1 := by
  have hA := (l11_alias1 ((ij.2 : ℝ) * R / m) ij.1).mul_left (|coef w h ij.2|)
  have hle : ∀ s, l11_term m x R k₀ w h ij s ≤
      |coef w h ij.2| * (Hs aTL ((ij.2 : ℝ) * R / m + s) * Hs aTL (ij.1 - ((ij.2 : ℝ) * R / m + s))) := by
    intro s
    unfold l11_term
    have hf := l11_fejQ_le_one hm k₀ (((ij.2 : ℝ) * R / m + s + ij.1 / m) * (x : ℝ) ^ 3)
    have h0 : 0 ≤ |coef w h ij.2| * Hs aTL ((ij.2 : ℝ) * R / m + s) * Hs aTL (ij.1 - ((ij.2 : ℝ) * R / m + s)) := by
      have := nm_Hs_nonneg l11_aTL_pos.le
      exact mul_nonneg (mul_nonneg (abs_nonneg _) (this _)) (this _)
    calc _ ≤ |coef w h ij.2| * Hs aTL ((ij.2 : ℝ) * R / m + s) * Hs aTL (ij.1 - ((ij.2 : ℝ) * R / m + s)) * 1 :=
          mul_le_mul_of_nonneg_left hf h0
      _ = _ := by ring
  have hS := Summable.of_nonneg_of_le (l11_term_nonneg m x R k₀ w h ij) hle hA.summable
  exact ⟨hS, (hS.tsum_le_tsum hle hA.summable).trans (le_of_eq hA.tsum_eq)⟩

theorem l11_sqrt_d_le {m : ℕ} (hm : 0 < m) (R : ℤ) (L : ℕ) (n : ℤ) (k : ℕ) :
    √((rN m R L n / Nat.gcd k (rN m R L n) : ℕ) : ℝ) ≤ √(m : ℝ) := by
  apply Real.sqrt_le_sqrt
  have h1 : rN m R L n / Nat.gcd k (rN m R L n) ≤ rN m R L n := Nat.div_le_self _ _
  have h2 : rN m R L n ≤ m := Nat.le_of_dvd hm (l11_rN_dvd_m m R L n)
  exact_mod_cast h1.trans h2

set_option maxHeartbeats 1000000 in
/-- the line mode `εk(L, n)`, `1 ≤ k ≤ 32`: its alias sum is at most `x_{kN}(Σ_j G_k(j) + Y_{kL}√m/T)` -/
theorem l11_line_mode {m x : ℕ} (hm : 1000000000 ≤ m) (hco : Nat.Coprime x m) (hS : ¬ Small4 m x)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hL2 : L ≤ 2)
    (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hN9 : n.natAbs ≤ 9) (hC5 : l11_C5Type)
    (k : ℕ) (hk1 : 1 ≤ k) (hk : k ≤ 32) (k₀ : ℤ) (w h : ℝ) (ε : ℤ) (hε : ε = 1 ∨ ε = -1) :
    ∑' s, l11_term m x R k₀ w h (ε * k * L, ε * k * n) s ≤
      |coef w h ((k : ℤ) * n)| *
        (∑' j, l11_G m L n.natAbs (rN m R L n)
            ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (rN m R L n : ℤ)).toNat k j +
          Ycoef aTL ((k : ℤ) * L) * (√(m : ℝ) / (Tw m))) := by
  have hm0 : 0 < m := by omega
  obtain ⟨c, hc0, hc⟩ := l11_line_alias hm hco hS hR hL1 hL2 hn hcop hN9 k k₀
  set r := rN m R L n
  set u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
  set G := l11_G m L n.natAbs r u₀ k with hG
  obtain ⟨hGs, _⟩ := l11_jsum hC5 hm L n.natAbs r u₀ k hk hL1 hL2 (l11_rN_pos hm0 R L n)
  have hcoef : |coef w h (ε * k * n)| = |coef w h ((k : ℤ) * n)| := by
    rcases hε with h1 | h1 <;> subst h1
    · simp
    · rw [show (-1 : ℤ) * k * n = -((k : ℤ) * n) by ring, coef_even]
  set HH : ℤ → ℝ := fun s => Hs aTL (((k : ℝ) * n) * R / m + s) * Hs aTL ((k * L : ℝ) - (((k : ℝ) * n) * R / m + s))
    with hHH
  have hHHs : HasSum HH (Ycoef aTL ((k : ℤ) * L)) := by
    have := l11_alias1 (((k : ℝ) * n) * R / m) ((k : ℤ) * L)
    convert this using 1
    funext s; simp only [hHH]; push_cast; ring_nf
  set sd : ℝ := √((r / Nat.gcd k r : ℕ) : ℝ) / (Tw m)
  have hTR : (0 : ℝ) < Tw m := by exact_mod_cast (l11_T_bounds hm).1
  have hsd : sd ≤ √(m : ℝ) / (Tw m) := div_le_div_of_nonneg_right (l11_sqrt_d_le hm0 R L n k) hTR.le
  -- the bound of one alias, after `s ↦ εs`
  have hb : ∀ s : ℤ, l11_term m x R k₀ w h (ε * k * L, ε * k * n) (ε * s) ≤
      |coef w h ((k : ℤ) * n)| * (G (s + c) + HH s * sd) := by
    intro s
    have := hc s ε hε (by omega)
    simp only [l11_term]
    rw [← hcoef]
    have h0 : 0 ≤ |coef w h (ε * k * n)| := abs_nonneg _
    have e : |coef w h (ε * k * n)| * Hs aTL (((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ)) *
        Hs aTL (((ε * k * L : ℤ) : ℝ) - (((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ))) *
        fejQ (Tw m) ((((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ) + ((ε * k * L : ℤ) : ℝ) / m) * (x : ℝ) ^ 3)
          ((((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ) + ((ε * k * L : ℤ) : ℝ) / m) * (x : ℝ) ^ 3 *
            ((k₀ : ℝ) + 1 / (m : ℝ))) =
        |coef w h (ε * k * n)| * (Hs aTL (((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ)) *
        Hs aTL (((ε * k * L : ℤ) : ℝ) - (((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ))) *
        fejQ (Tw m) ((((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ) + ((ε * k * L : ℤ) : ℝ) / m) * (x : ℝ) ^ 3)
          ((((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ) + ((ε * k * L : ℤ) : ℝ) / m) * (x : ℝ) ^ 3 *
            ((k₀ : ℝ) + 1 / (m : ℝ)))) := by ring
    rw [e]
    exact mul_le_mul_of_nonneg_left this h0
  -- reindex `s ↦ εs`
  have hre : ∑' s, l11_term m x R k₀ w h (ε * k * L, ε * k * n) s =
      ∑' s, l11_term m x R k₀ w h (ε * k * L, ε * k * n) (ε * s) := by
    set f := l11_term m x R k₀ w h (ε * k * L, ε * k * n) with hf
    clear_value f
    rcases hε with h1 | h1
    · simp only [h1, one_mul]
    · simp only [h1, neg_one_mul]
      exact ((Equiv.neg ℤ).tsum_eq f).symm
  have hGc : Summable (fun s => G (s + c)) := (Equiv.addRight c).summable_iff.mpr hGs
  have hBs : Summable (fun s => |coef w h ((k : ℤ) * n)| * (G (s + c) + HH s * sd)) :=
    (hGc.add (hHHs.summable.mul_right sd)).mul_left _
  have hTs : Summable (fun s => l11_term m x R k₀ w h (ε * k * L, ε * k * n) (ε * s)) :=
    Summable.of_nonneg_of_le (fun s => l11_term_nonneg _ _ _ _ _ _ _ _) hb hBs
  rw [hre]
  refine (hTs.tsum_le_tsum hb hBs).trans ?_
  have hshift : ∑' b, G (b + c) = ∑' j, G j := (Equiv.addRight c).tsum_eq G
  rw [tsum_mul_left, hGc.tsum_add (hHHs.summable.mul_right sd), tsum_mul_right, hHHs.tsum_eq, hshift]
  apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
  have hY : 0 ≤ Ycoef aTL ((k : ℤ) * L) := Ycoef_nonneg l11_aTL_pos (by unfold aTL; norm_num) _
  have := mul_le_mul_of_nonneg_left hsd hY
  linarith

end F12S.R9
