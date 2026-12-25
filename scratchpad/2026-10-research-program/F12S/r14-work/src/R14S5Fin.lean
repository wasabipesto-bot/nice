import R14S3Chk
import R14S4Loops

/-!
# Round 14, leg S5 (`R14S5Fin`): TD §4.3: the cover

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-! Helpers of leg S5 (prefix `s5_`, suffix `14`), after round 13's `R13S5Fin`. A digit of `Nec14` is reached by
one run: TD (5) for `d = 1, 8` with `c = j/gcd(j, 3)`, `τ = t + 83 < 167`; for `d = 3` with `c = 9j`,
`τ = t + 31 < 63`; TD (6): `t ≡ 2 (4)` and `3 | t` (since `3 | m`) give `t = 12u − 443994` with `u < 74000`.
Then S4 `chkT_sound14` and S3 `chkCT_sound14`. No truncated subtraction occurs, since `m ≥ 3·2^23 > 443994`. -/

/-- an integer congruence `m | A − t` with `t = τ − B` is the checker's residue `(m + τ − B) mod m` -/
theorem s5_cong14 {m A τ B : ℕ} {t : ℤ} (hτ : (τ : ℤ) - B = t) (hBm : B ≤ m + τ)
    (hd : (m : ℤ) ∣ (A : ℤ) - t) : A % m = (m + τ - B) % m := by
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

/-- `m = 3·2^i` is large -/
theorem s5_big14 {i : ℕ} (hi23 : 23 ≤ i) : 25165824 ≤ 3 * 2 ^ i := by
  have h : 2 ^ 23 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi23
  have h' : (2 : ℕ) ^ 23 = 8388608 := by norm_num
  omega

/-- the run of TD (5) for the rows `d = 1, 8` (`h = 1, 2`, `x = h·y`) -/
theorem s5_row14 {i h y j : ℕ} {t : ℤ} (hi23 : 23 ≤ i) (hh : h = 1 ∨ h = 2) (hj1 : 1 ≤ j) (hj : j ≤ 47)
    (hrun : R14K.chkT i h (j / Nat.gcd j 3) 83 167 0 = true) (hy : Odd y) (h3 : ¬ 3 ∣ y)
    (hym : h * y < 3 * 2 ^ i) (ht : |t| ≤ 83)
    (hdv : ((3 * 2 ^ i : ℕ) : ℤ) ∣ ((j / Nat.gcd j 3 : ℕ) : ℤ) * (y : ℤ) ^ 3 - t) :
    R14K.endsOK i (3 * 2 ^ i) (h * y) = true := by
  have hbig := s5_big14 hi23
  obtain ⟨hta, htb⟩ := abs_le.mp ht
  obtain ⟨τ, hτ⟩ := Int.eq_ofNat_of_zero_le (by omega : (0 : ℤ) ≤ t + 83)
  have hct := chkT_sound14 hrun (τ := τ) (Nat.zero_le _) (by omega)
  have hN1 : 1 ≤ j / Nat.gcd j 3 :=
    Nat.div_pos (Nat.gcd_le_left _ (by omega)) (Nat.gcd_pos_of_pos_left _ (by omega))
  have h16 : (2 : ℕ) ^ 16 = 65536 := by norm_num
  have hN2 : j / Nat.gcd j 3 < 2 ^ 16 := by
    have := Nat.div_le_self j (Nat.gcd j 3)
    omega
  have hc := s5_cong14 (m := 3 * 2 ^ i) (A := j / Nat.gcd j 3 * y ^ 3) (τ := τ) (B := 83) (t := t)
    (by omega) (by omega)
    (by
      rw [show ((j / Nat.gcd j 3 * y ^ 3 : ℕ) : ℤ) = ((j / Nat.gcd j 3 : ℕ) : ℤ) * (y : ℤ) ^ 3 by
        push_cast; ring]
      exact hdv)
  exact chkCT_sound14 (by omega) (by omega) hN1 hN2 hct hy hym hc (Or.inr h3)

/-- S5 `fin_of_runs14` (TD §4.3, the cover): the kernel runs of one exponent (TD (5) for every grid index of
the three rows, TD (6) for every `u` when `i ≤ 24`) decide every digit of the necessary list. The statement does
not depend on how the runs are cut into blocks -/
theorem fin_of_runs14 {i : ℕ} (hi23 : 23 ≤ i)
    (h1 : ∀ j, 1 ≤ j → j ≤ 5 → R14K.chkT i 1 (j / Nat.gcd j 3) 83 167 0 = true)
    (h2 : ∀ j, 1 ≤ j → j ≤ 47 → R14K.chkT i 2 (j / Nat.gcd j 3) 83 167 0 = true)
    (h3 : ∀ j, 1 ≤ j → j ≤ 5 → R14K.chkT i 3 (9 * j) 31 63 0 = true)
    (h6 : i ≤ 24 → ∀ u, u < 74000 →
      R14K.chkCT i 3 18 ((3 * 2 ^ i + 12 * u - 443994) % (3 * 2 ^ i)) = true)
    {d x y : ℕ} (hrow : Row41 d x y) (hxm : x < 3 * 2 ^ i) (hn : Nec14 i d (Zrow41 d y)) :
    R14K.endsOK i (3 * 2 ^ i) x = true := by
  have hbig := s5_big14 hi23
  have f13 : ¬ ((1 : ℕ) = 3) := by decide
  have f18 : ¬ ((1 : ℕ) = 8) := by decide
  have f83 : ¬ ((8 : ℕ) = 3) := by decide
  have f38 : ¬ ((3 : ℕ) = 8) := by decide
  obtain ⟨hy, ⟨rfl, rfl, hy3⟩ | ⟨rfl, rfl, hy3⟩ | ⟨rfl, rfl⟩⟩ := hrow
  · -- d = 1, x = y
    simp only [Nec14, Zrow41, Kg14, Ng14, Bodd14, f13, f18, ite_false, false_and, or_false] at hn
    obtain ⟨j, t, hj1, hj2, ht, hdv⟩ := hn
    have := s5_row14 (h := 1) hi23 (Or.inl rfl) hj1 (by omega) (h1 j hj1 (by omega)) hy hy3 (by omega) ht hdv
    rwa [one_mul] at this
  · -- d = 8, x = 2y
    simp only [Nec14, Zrow41, Kg14, Ng14, Bodd14, f83, ite_false, ite_true, false_and, or_false] at hn
    obtain ⟨j, t, hj1, hj2, ht, hdv⟩ := hn
    exact s5_row14 (h := 2) hi23 (Or.inr rfl) hj1 (by omega) (h2 j hj1 (by omega)) hy hy3 hxm ht hdv
  · -- d = 3, x = 3y
    simp only [Nec14, Zrow41, Kg14, Ng14, Bodd14, f38, ite_false, ite_true, true_and] at hn
    have h16 : (2 : ℕ) ^ 16 = 65536 := by norm_num
    rcases hn with ⟨j, t, hj1, hj2, ht, hdv⟩ | ⟨hi24, t, ht4, htb, hdv⟩
    · -- TD (5): `c = 9j`, `τ = t + 31`
      obtain ⟨hta, htb⟩ := abs_le.mp ht
      obtain ⟨τ, hτ⟩ := Int.eq_ofNat_of_zero_le (by omega : (0 : ℤ) ≤ t + 31)
      have hct := chkT_sound14 (h3 j hj1 (by omega)) (τ := τ) (Nat.zero_le _) (by omega)
      have hc := s5_cong14 (m := 3 * 2 ^ i) (A := 9 * j * y ^ 3) (τ := τ) (B := 31) (t := t)
        (by omega) (by omega)
        (by
          rw [show ((9 * j * y ^ 3 : ℕ) : ℤ) = (j : ℤ) * (9 * (y : ℤ) ^ 3) by push_cast; ring]
          exact hdv)
      exact chkCT_sound14 (by omega) (by omega) (by omega) (by omega) hct hy hxm hc (Or.inl rfl)
    · -- TD (6): `t = 12u − 443994`
      have h3t : (3 : ℤ) ∣ t := by
        have h3m : (3 : ℤ) ∣ ((3 * 2 ^ i : ℕ) : ℤ) := ⟨2 ^ i, by push_cast; ring⟩
        have hA := dvd_trans h3m hdv
        have h6 : (3 : ℤ) ∣ 2 * (9 * (y : ℤ) ^ 3) := ⟨6 * (y : ℤ) ^ 3, by ring⟩
        have hB := dvd_sub h6 hA
        rwa [show 2 * (9 * (y : ℤ) ^ 3) - (2 * (9 * (y : ℤ) ^ 3) - t) = t by ring] at hB
      obtain ⟨k3, hk3⟩ := h3t
      obtain ⟨hta, htb'⟩ := abs_lt.mp htb
      obtain ⟨u, hu⟩ := Int.eq_ofNat_of_zero_le (by omega : (0 : ℤ) ≤ (t + 443994) / 12)
      have hu12 : (12 * u : ℤ) = t + 443994 := by omega
      have hct := h6 hi24 u (by omega)
      have hc := s5_cong14 (m := 3 * 2 ^ i) (A := 18 * y ^ 3) (τ := 12 * u) (B := 443994) (t := t)
        (by push_cast; omega) (by omega)
        (by
          rw [show ((18 * y ^ 3 : ℕ) : ℤ) = 2 * (9 * (y : ℤ) ^ 3) by push_cast; ring]
          exact hdv)
      exact chkCT_sound14 (by omega) (by omega) (by omega) (by omega) hct hy hxm hc (Or.inl rfl)

end F12S.R14
