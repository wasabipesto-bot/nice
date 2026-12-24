import R13Defs
import R13S3Chk
import R13S4Loops

/-!
# Round 13, leg S5: `fin_of_runs` (`R13S5Fin`)

Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Design: `F12S/DESIGN-ROUND13.md`, leg S5 (NB §4, the cover).

For each row the divisibility of `Nec` is the run's congruence: `d = 1`: `j ≤ 17`, `c = j/gcd(j, 9)`,
`τ = t + 178 < 357`; `d = 8`: the same with `j ≤ 143`; `d = 9`: `c = 3j`, `τ = t + 49 < 99`; NB (6): `t ≡ 2 (4)`
and `3 | t` (since `3 | m`) give `t = 12u − 1260990` with `u < 210166`. Then S4 `chkT_sound` and S3
`chkCT_sound`. No truncated subtraction occurs, since `m ≥ 9·2^21`. Helpers carry the prefix `s5_`.
-/

namespace F12S.R13

open F12S F12S.R12

/-- an integer congruence `m | A − t` with `t = τ − B` is the checker's residue `(m + τ − B) mod m` -/
theorem s5_cong {m A τ B : ℕ} {t : ℤ} (hτ : (τ : ℤ) - B = t) (hBm : B ≤ m + τ) (hd : (m : ℤ) ∣ (A : ℤ) - t) :
    A % m = (m + τ - B) % m := by
  have h2 : (A : ℤ) % m = ((m : ℤ) + τ - B) % m := by
    apply Int.ModEq.eq
    apply Int.modEq_iff_dvd.mpr
    have e : (m : ℤ) + τ - B - A = (m : ℤ) - (A - t) := by rw [← hτ]; ring
    rw [e]
    exact dvd_sub (dvd_refl _) hd
  have hc : (((m + τ - B) % m : ℕ) : ℤ) = ((m : ℤ) + τ - B) % m := by
    rw [Int.natCast_mod, Nat.cast_sub hBm, Nat.cast_add]
  have h3 : ((A % m : ℕ) : ℤ) = (((m + τ - B) % m : ℕ) : ℤ) := by
    rw [hc, Int.natCast_mod]
    exact h2
  exact_mod_cast h3

/-- `m = 9·2^i` is large -/
theorem s5_big {i : ℕ} (hi21 : 21 ≤ i) : 18874368 ≤ 9 * 2 ^ i := by
  have h : 2 ^ 21 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi21
  have h' : (2 : ℕ) ^ 21 = 2097152 := by norm_num
  omega

/-- the run of NB (3) for the rows `d = 1, 8` (`h = 1, 2`, `x = h·y`) -/
theorem s5_row18 {i h y j : ℕ} {t : ℤ} (hi21 : 21 ≤ i) (hh : h = 1 ∨ h = 2) (hj1 : 1 ≤ j) (hj : j ≤ 143)
    (hrun : R13K.chkT i h (j / Nat.gcd j 9) 178 357 0 = true) (hy : Odd y) (h3 : ¬ 3 ∣ y)
    (hym : h * y < 9 * 2 ^ i) (ht : |t| ≤ 178)
    (hdv : ((9 * 2 ^ i : ℕ) : ℤ) ∣ ((j / Nat.gcd j 9 : ℕ) : ℤ) * (y : ℤ) ^ 3 - t) :
    h * y + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) (h * y) = true := by
  have hbig := s5_big hi21
  obtain ⟨hta, htb⟩ := abs_le.mp ht
  obtain ⟨τ, hτ⟩ := Int.eq_ofNat_of_zero_le (by omega : (0 : ℤ) ≤ t + 178)
  have hct := chkT_sound hrun (τ := τ) (Nat.zero_le _) (by omega)
  have hN1 : 1 ≤ j / Nat.gcd j 9 :=
    Nat.div_pos (Nat.gcd_le_left _ (by omega)) (Nat.gcd_pos_of_pos_left _ (by omega))
  have h16 : (2 : ℕ) ^ 16 = 65536 := by norm_num
  have hN2 : j / Nat.gcd j 9 < 2 ^ 16 := by
    have := Nat.div_le_self j (Nat.gcd j 9)
    omega
  have hc := s5_cong (m := 9 * 2 ^ i) (A := j / Nat.gcd j 9 * y ^ 3) (τ := τ) (B := 178) (t := t)
    (by omega) (by omega)
    (by
      rw [show ((j / Nat.gcd j 9 * y ^ 3 : ℕ) : ℤ) = ((j / Nat.gcd j 9 : ℕ) : ℤ) * (y : ℤ) ^ 3 by push_cast; ring]
      exact hdv)
  exact chkCT_sound (by omega) (by omega) hN1 hN2 hct hy hym hc (Or.inr h3)

/-- S5 `fin_of_runs` (NB §4, the cover): the kernel runs of one exponent (NB (3) for every grid index of the
three rows, NB (6) for every `u` when `i ≤ 26`) decide every digit of the necessary list. The statement does not
depend on how the runs are cut into blocks -/
theorem fin_of_runs {i : ℕ} (hi21 : 21 ≤ i)
    (h1 : ∀ j, 1 ≤ j → j ≤ 17 → R13K.chkT i 1 (j / Nat.gcd j 9) 178 357 0 = true)
    (h2 : ∀ j, 1 ≤ j → j ≤ 143 → R13K.chkT i 2 (j / Nat.gcd j 9) 178 357 0 = true)
    (h3 : ∀ j, 1 ≤ j → j ≤ 17 → R13K.chkT i 3 (3 * j) 49 99 0 = true)
    (h6 : i ≤ 26 → ∀ u, u < 210166 →
      R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) = true)
    {d x y : ℕ} (hrow : Row39 d x y) (hxm : x < 9 * 2 ^ i) (hn : Nec i d (Zrow d y)) :
    x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true := by
  have hbig := s5_big hi21
  have f19 : ¬ ((1 : ℕ) = 9) := by decide
  have f18 : ¬ ((1 : ℕ) = 8) := by decide
  have f89 : ¬ ((8 : ℕ) = 9) := by decide
  have f98 : ¬ ((9 : ℕ) = 8) := by decide
  obtain ⟨hy, ⟨rfl, rfl, hy3⟩ | ⟨rfl, rfl, hy3⟩ | ⟨rfl, rfl⟩⟩ := hrow
  · -- d = 1, x = y
    simp only [Nec, Zrow, Kgrid, Ngrid, egrid, Kd, Bodd, f19, f18, if_false, false_and, and_false,
      or_false] at hn
    obtain ⟨j, t, hj1, hj2, ht, hdv⟩ := hn
    have := s5_row18 (h := 1) hi21 (Or.inl rfl) hj1 (by omega) (h1 j hj1 (by omega)) hy hy3 (by omega) ht hdv
    rwa [one_mul] at this
  · -- d = 8, x = 2y
    simp only [Nec, Zrow, Kgrid, Ngrid, egrid, Kd, Bodd, f89, if_false, if_true, false_and, and_false,
      or_false] at hn
    obtain ⟨j, t, hj1, hj2, ht, hdv⟩ := hn
    exact s5_row18 (h := 2) hi21 (Or.inr rfl) hj1 (by omega) (h2 j hj1 (by omega)) hy hy3 hxm ht hdv
  · -- d = 9, x = 3y
    simp only [Nec, Zrow, Kgrid, Ngrid, egrid, Kd, Bodd, f98, if_false, if_true, true_and,
      Nat.gcd_one_right, Nat.div_one] at hn
    have h16 : (2 : ℕ) ^ 16 = 65536 := by norm_num
    rcases hn with ⟨j, t, hj1, hj2, ht, hdv⟩ | ⟨hi26, t, ht4, htb, hdv⟩
    · -- NB (3): `c = 3j`, `τ = t + 49`
      obtain ⟨hta, htb⟩ := abs_le.mp ht
      obtain ⟨τ, hτ⟩ := Int.eq_ofNat_of_zero_le (by omega : (0 : ℤ) ≤ t + 49)
      have hct := chkT_sound (h3 j hj1 (by omega)) (τ := τ) (Nat.zero_le _) (by omega)
      have hc := s5_cong (m := 9 * 2 ^ i) (A := 3 * j * y ^ 3) (τ := τ) (B := 49) (t := t)
        (by omega) (by omega)
        (by
          rw [show ((3 * j * y ^ 3 : ℕ) : ℤ) = (j : ℤ) * (3 * (y : ℤ) ^ 3) by push_cast; ring]
          exact hdv)
      exact chkCT_sound (by omega) (by omega) (by omega) (by omega) hct hy hxm hc (Or.inl rfl)
    · -- NB (6): `t = 12u − 1260990`
      have h3t : (3 : ℤ) ∣ t := by
        have h3m : (3 : ℤ) ∣ ((9 * 2 ^ i : ℕ) : ℤ) := ⟨3 * 2 ^ i, by push_cast; ring⟩
        have hA := dvd_trans h3m hdv
        have h6 : (3 : ℤ) ∣ 2 * (3 * (y : ℤ) ^ 3) := ⟨2 * (y : ℤ) ^ 3, by ring⟩
        have hB := dvd_sub h6 hA
        rwa [show 2 * (3 * (y : ℤ) ^ 3) - (2 * (3 * (y : ℤ) ^ 3) - t) = t by ring] at hB
      obtain ⟨k3, hk3⟩ := h3t
      obtain ⟨hta, htb'⟩ := abs_lt.mp htb
      obtain ⟨u, hu⟩ := Int.eq_ofNat_of_zero_le (by omega : (0 : ℤ) ≤ (t + 1260990) / 12)
      have hu12 : (12 * u : ℤ) = t + 1260990 := by omega
      have hct := h6 hi26 u (by omega)
      have hc := s5_cong (m := 9 * 2 ^ i) (A := 6 * y ^ 3) (τ := 12 * u) (B := 1260990) (t := t)
        (by push_cast; omega) (by omega)
        (by
          rw [show ((6 * y ^ 3 : ℕ) : ℤ) = 2 * (3 * (y : ℤ) ^ 3) by push_cast; ring]
          exact hdv)
      exact chkCT_sound (by omega) (by omega) (by omega) (by omega) hct hy hxm hc (Or.inl rfl)

end F12S.R13
