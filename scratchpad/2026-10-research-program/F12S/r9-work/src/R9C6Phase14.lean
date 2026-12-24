import R9C6Phase12

/-!
# Round 9, leg L11, part 14: the line modes for `k ∈ ℤ`, and the origin's aliases (`R9C6Phase14`)
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

/-- the main part of the line mode `k(L, n)` (exported definition) -/
noncomputable def l11_main (m : ℕ) (R : ℤ) (L : ℕ) (n : ℤ) (w h : ℝ) (k : ℤ) : ℝ :=
  if k = 0 then 0 else if k.natAbs ≤ 32 then
    |coef w h ((k.natAbs : ℤ) * n)| *
      ∑' j, l11_G m L n.natAbs (rN m R L n)
        ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (rN m R L n : ℤ)).toNat k.natAbs j
  else |coef w h ((k.natAbs : ℤ) * n)| * Ycoef aTL ((k.natAbs : ℤ) * L)

theorem l11_sign (k : ℤ) (hk : k ≠ 0) : ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ k = ε * (k.natAbs : ℤ) := by
  rcases Int.natAbs_eq k with h | h
  · exact ⟨1, Or.inl rfl, by rw [one_mul]; exact h⟩
  · exact ⟨-1, Or.inr rfl, by rw [neg_one_mul]; exact h⟩

theorem l11_xY_sign (w h : ℝ) (L : ℕ) (n : ℤ) {ε : ℤ} (hε : ε = 1 ∨ ε = -1) (k : ℕ) :
    |coef w h (ε * k * n)| * Ycoef aTL (ε * k * L) = |coef w h ((k : ℤ) * n)| * Ycoef aTL ((k : ℤ) * L) := by
  rcases hε with h1 | h1 <;> subst h1
  · simp
  · rw [show (-1 : ℤ) * k * n = -((k : ℤ) * n) by ring, show (-1 : ℤ) * k * L = -((k : ℤ) * L) by ring,
      coef_even, Ycoef_neg]

set_option maxHeartbeats 1000000 in
/-- the line mode `k(L, n)`, `k ≠ 0` -/
theorem l11_on_mode {m x : ℕ} (hm : 1000000000 ≤ m) (hco : Nat.Coprime x m) (hS : ¬ Small4 m x)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hL2 : L ≤ 2)
    (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hN9 : n.natAbs ≤ 9) (hC5 : l11_C5Type)
    (k₀ : ℤ) (w h : ℝ) {k : ℤ} (hk : k ≠ 0) :
    ∑' s, l11_term m x R k₀ w h (k * L, k * n) s ≤
      l11_main m R L n w h k + |coef w h (k * n)| * Ycoef aTL (k * L) * (√(m : ℝ) / (Tw m)) := by
  obtain ⟨ε, hε, hkε⟩ := l11_sign k hk
  have hk1 : 1 ≤ k.natAbs := Nat.one_le_iff_ne_zero.mpr (Int.natAbs_ne_zero.mpr hk)
  have hij : ((k * L : ℤ), (k * n : ℤ)) = (ε * (k.natAbs : ℤ) * L, ε * (k.natAbs : ℤ) * n) := by
    rw [hkε]; simp only [Int.natAbs_mul, Int.natAbs_natCast]
    rcases hε with h1 | h1 <;> subst h1 <;> simp
  have hxy := l11_xY_sign w h L n hε k.natAbs
  have hxy' : |coef w h (k * n)| * Ycoef aTL (k * L) =
      |coef w h ((k.natAbs : ℤ) * n)| * Ycoef aTL ((k.natAbs : ℤ) * L) := by
    have e1 : k * n = ε * (k.natAbs : ℤ) * n := congrArg Prod.snd hij
    have e2 : k * (L : ℤ) = ε * (k.natAbs : ℤ) * L := congrArg Prod.fst hij
    rw [e1, e2]; exact hxy
  have hTR : (0 : ℝ) < Tw m := by exact_mod_cast (l11_T_bounds hm).1
  have hb0 : 0 ≤ |coef w h (k * n)| * Ycoef aTL (k * L) * (√(m : ℝ) / (Tw m)) :=
    mul_nonneg (mul_nonneg (abs_nonneg _) (Ycoef_nonneg l11_aTL_pos (by unfold aTL; norm_num) _)) (by positivity)
  unfold l11_main
  rw [if_neg hk]
  split_ifs with h32
  · have := l11_line_mode hm hco hS hR hL1 hL2 hn hcop hN9 hC5 k.natAbs hk1 h32 k₀ w h ε hε
    rw [← hij, mul_add, ← mul_assoc] at this
    rw [hxy']
    exact this
  · obtain ⟨_, hle⟩ := l11_term_le_xY hm (x := x) R k₀ w h ((k * L : ℤ), (k * n : ℤ))
    simp only at hle
    rw [hxy'] at hle
    linarith

set_option maxHeartbeats 1000000 in
/-- the origin's aliases `s ≠ 0` (A1's first sum) -/
theorem l11_origin {m x : ℕ} (hm : 1000000000 ≤ m) (hco : Nat.Coprime x m) (hS : ¬ Small4 m x)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hL2 : L ≤ 2)
    (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hN9 : n.natAbs ≤ 9) (hC5 : l11_C5Type)
    (k₀ : ℤ) {w : ℝ} (hw : 0 ≤ w) :
    (∑' s : ℤ, if s = 0 then 0 else
        w * Hs aTL s * Hs aTL (-s) * fejQ (Tw m) (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))) ≤
      w * (∑' j, l11_G m L n.natAbs (rN m R L n)
          ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (rN m R L n : ℤ)).toNat 0 j +
        Ycoef aTL 0 * (√(m : ℝ) / (Tw m))) := by
  have hm0 : 0 < m := by omega
  obtain ⟨c, hc0, hc⟩ := l11_line_alias hm hco hS hR hL1 hL2 hn hcop hN9 0 k₀
  have hc' : c = 0 := hc0 rfl
  subst hc'
  set G := l11_G m L n.natAbs (rN m R L n)
    ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (rN m R L n : ℤ)).toNat 0 with hG
  obtain ⟨hGs, _⟩ := l11_jsum hC5 hm L n.natAbs (rN m R L n)
    ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (rN m R L n : ℤ)).toNat 0 (by norm_num) hL1 hL2
    (l11_rN_pos hm0 R L n)
  have hTR : (0 : ℝ) < Tw m := by exact_mod_cast (l11_T_bounds hm).1
  have hsd : √((rN m R L n / Nat.gcd 0 (rN m R L n) : ℕ) : ℝ) / (Tw m) ≤ √(m : ℝ) / (Tw m) :=
    div_le_div_of_nonneg_right (l11_sqrt_d_le hm0 R L n 0) hTR.le
  set sd := √((rN m R L n / Nat.gcd 0 (rN m R L n) : ℕ) : ℝ) / (Tw m)
  have hA := l11_alias1 0 0
  set HH : ℤ → ℝ := fun s => Hs aTL (0 + s) * Hs aTL ((0 : ℤ) - (0 + s)) with hHH
  have hb : ∀ s : ℤ, (if s = 0 then 0 else
      w * Hs aTL s * Hs aTL (-s) * fejQ (Tw m) (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))) ≤
      w * (G s + HH s * sd) := by
    intro s
    by_cases hs : s = 0
    · rw [if_pos hs]
      apply mul_nonneg hw
      have := l11_G_nonneg m L n.natAbs (rN m R L n)
        ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (rN m R L n : ℤ)).toNat 0 s
      have h2 : 0 ≤ HH s * sd := mul_nonneg (mul_nonneg (nm_Hs_nonneg l11_aTL_pos.le _)
        (nm_Hs_nonneg l11_aTL_pos.le _)) (by positivity)
      linarith
    · rw [if_neg hs]
      have h1 := hc s 1 (Or.inl rfl) (fun _ => hs)
      simp only [one_mul, mul_zero, zero_mul, Int.cast_zero, zero_div, zero_add, zero_sub, add_zero,
        Nat.cast_zero, CharP.cast_eq_zero] at h1
      simp only [hHH, Int.cast_zero, zero_add, zero_sub]
      have h0 : 0 ≤ w := hw
      have := mul_le_mul_of_nonneg_left h1 h0
      have e : w * Hs aTL s * Hs aTL (-s) * fejQ (Tw m) (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ))) =
        w * (Hs aTL s * Hs aTL (-s) * fejQ (Tw m) (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))) := by ring
      rw [e]
      convert this using 3
  have hHs : HasSum HH (Ycoef aTL 0) := hA
  have hBs : Summable (fun s => w * (G s + HH s * sd)) := (hGs.add (hHs.summable.mul_right sd)).mul_left _
  have hnn : ∀ s : ℤ, 0 ≤ (if s = 0 then 0 else
      w * Hs aTL s * Hs aTL (-s) * fejQ (Tw m) (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))) := by
    intro s; split_ifs
    · exact le_rfl
    · have := nm_Hs_nonneg l11_aTL_pos.le
      exact mul_nonneg (mul_nonneg (mul_nonneg hw (this _)) (this _)) (l11_fejQ_nonneg _ _ _)
  have hLs := Summable.of_nonneg_of_le hnn hb hBs
  refine (hLs.tsum_le_tsum hb hBs).trans ?_
  rw [tsum_mul_left, hGs.tsum_add (hHs.summable.mul_right sd), tsum_mul_right, hHs.tsum_eq]
  apply mul_le_mul_of_nonneg_left _ hw
  have hY : 0 ≤ Ycoef aTL 0 := Ycoef_nonneg l11_aTL_pos (by unfold aTL; norm_num) _
  have := mul_le_mul_of_nonneg_left hsd hY
  linarith

end F12S.R9
