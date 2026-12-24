import R11M1Quad

/-!
# Round 11, leg L7: M2 `cross_windows` (EB's first paragraph; XII8 Theorem 2's hypothesis) (`R11M2Cross`)

Every label of the four windows is a digit of `n²` (the squares) or of `n³` (the cubes), at a position inside the
power, and a nice `n` has no digit of `n²` equal to a digit of `n³` (`Next.C0.word_inj`, closed in `l7_close`):
- the high squares of `a` (addresses `1 … u − 4`): `Next.C0.sq_key` with `square_high` (`l7_sqhi`);
- the low squares of `c` (addresses `3 … v − 2`): `square_low` with `y = n² mod b^v` (`l7_sqlo`);
- the low cubes of `c` (`−v ≤ k ≤ −1`): `dig_low_eq_lab` with `z = n³ mod b^v` (`l7_culo`);
- the high cubes of `a` (`2 ≤ k ≤ u − 5`): `Next.C0.cu_key` with `fracDig_eq_lab` (`l7_cuhi`);
- the segment of `X₁`: round 8's `mid_cube_digit` (`Fmid = Fcut … v`), its sum by `l6_sums1` (`l7_mid1`);
- the segment of `X₇`: leg L5's `mid7_digit` (`l7_mid7`).
Helpers carry the prefix `l7_`.
-/

set_option linter.unusedVariables false

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness F12S.Next.C0

/-- the lengths of `n²`, `n³` -/
theorem l7_len {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hu : 1 ≤ u) :
    2 * (u + v) - 1 ≤ len (m + 1) (n ^ 2) ∧ 3 * (u + v) - 2 ≤ len (m + 1) (n ^ 3) := by
  have hlen : len (m + 1) n = u + v := by
    unfold len; rw [hd, List.length_append, List.length_replicate, List.length_replicate]; omega
  have h1 : (m + 1) ^ (u + v - 1) ≤ n := by
    rw [← Nat.lt_digits_length_iff (by omega)]
    change u + v - 1 < len (m + 1) n
    omega
  exact ⟨PropV.len_sq_ge (by omega) (by omega) h1, PropV.len_cu_ge (by omega) (by omega) h1⟩

/-- a digit of `n²` differs from a digit of `n³` -/
theorem l7_close {m n : ℕ} (hm : 1 ≤ m) (hN : Nice (m + 1) n) {s t : ℤ} {i j : ℕ}
    (hs : s = ((dig (m + 1) (n ^ 2) i : ℕ) : ℤ)) (ht : t = ((dig (m + 1) (n ^ 3) j : ℕ) : ℤ))
    (hi : i < len (m + 1) (n ^ 2)) (hj : j < len (m + 1) (n ^ 3)) : t ≠ s := by
  obtain ⟨_, _, i23⟩ := word_inj (by omega : 2 ≤ m + 1) hN
  intro h
  rw [hs, ht] at h
  exact i23 i j hi hj (by exact_mod_cast h.symm)

/-- the low residues `y = n² mod b^v`, `z = n³ mod b^v` (the proof of `Next.C0.low_end`) -/
theorem l7_lowdiv {b n u v a c : ℕ} (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    (b : ℤ) ^ v ∣ ((n ^ 2 % b ^ v : ℕ) : ℤ) * ((b : ℤ) - 1) ^ 2 - (c : ℤ) ^ 2 ∧
    (b : ℤ) ^ v ∣ ((n ^ 3 % b ^ v : ℕ) : ℤ) * ((b : ℤ) - 1) ^ 3 + (c : ℤ) ^ 3 := by
  have hD := two_run_eq hd
  have hK : ((b : ℤ) - 1) * n + c = (b : ℤ) ^ v * ((a : ℤ) * (b : ℤ) ^ u - ((a : ℤ) - c)) := by
    rw [hD, pow_add]; ring
  have hY := c0_dvd_mod_sub (n ^ 2) (b ^ v)
  have hZ := c0_dvd_mod_sub (n ^ 3) (b ^ v)
  push_cast at hY hZ
  constructor
  · have hE : ((n ^ 2 % b ^ v : ℕ) : ℤ) * ((b : ℤ) - 1) ^ 2 - (c : ℤ) ^ 2
        = (((n ^ 2 % b ^ v : ℕ) : ℤ) - (n : ℤ) ^ 2) * ((b : ℤ) - 1) ^ 2
          + (((b : ℤ) - 1) * n - c) * (((b : ℤ) - 1) * n + c) := by ring
    rw [hE, hK]
    exact dvd_add (dvd_mul_of_dvd_left hY _) (dvd_mul_of_dvd_right (dvd_mul_right _ _) _)
  · have hE : ((n ^ 3 % b ^ v : ℕ) : ℤ) * ((b : ℤ) - 1) ^ 3 + (c : ℤ) ^ 3
        = (((n ^ 3 % b ^ v : ℕ) : ℤ) - (n : ℤ) ^ 3) * ((b : ℤ) - 1) ^ 3
          + (((b : ℤ) - 1) * n + c) * ((((b : ℤ) - 1) * n) ^ 2 - ((b : ℤ) - 1) * n * c + (c : ℤ) ^ 2) := by
      ring
    rw [hE, hK]
    exact dvd_add (dvd_mul_of_dvd_left hZ _) (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)

/-- the high squares of `a` are digits of `n²` -/
theorem l7_sqhi {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (ha1 : 1 ≤ a) (ham : a < m) (hcm : c < m) (hu : 8 ≤ u) (j : ℤ) (hj1 : 1 ≤ j) (hj2 : j ≤ (u : ℤ) - 4) :
    square m a 1 j = ((dig (m + 1) (n ^ 2) (2 * (u + v) - (j.toNat + 1)) : ℕ) : ℤ) ∧
      2 * (u + v) - (j.toNat + 1) < len (m + 1) (n ^ 2) := by
  have hm0 : 0 < m := by omega
  obtain ⟨jn, rfl⟩ : ∃ jn : ℕ, j = jn := ⟨j.toNat, by omega⟩
  rw [Int.toNat_natCast]
  have hD := two_run_eq hd
  have hsqk := sq_key (b := m + 1) (n := n) (L := u + v) (v := v) (a := a) (c := c) (j := jn + 1) (by omega)
    (by omega) (by omega) (by omega) (by omega) hD (by omega)
  refine ⟨?_, ?_⟩
  · rw [← square_high hm0 a jn]
    congr 1
    unfold dig fracDig
    rw [hsqk]
  · have hq : (m + 1 - 1) ^ 2 ≤ (m + 1) ^ (jn + 1) * a ^ 2 := by
      calc (m + 1 - 1) ^ 2 ≤ (m + 1) ^ 2 := Nat.pow_le_pow_left (by omega) 2
        _ ≤ (m + 1) ^ (jn + 1) := Nat.pow_le_pow_right (by omega) (by omega)
        _ ≤ (m + 1) ^ (jn + 1) * a ^ 2 := Nat.le_mul_of_pos_right _ (by positivity)
    unfold len
    rw [Nat.lt_digits_length_iff (by omega), ← Nat.one_le_div_iff (Nat.pow_pos (by omega)), hsqk]
    exact (Nat.one_le_div_iff (Nat.pow_pos (by omega))).mpr hq

/-- the low squares of `c` are digits of `n²` -/
theorem l7_sqlo {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (hc1 : 1 ≤ c) (hcm : c < m) (hu : 1 ≤ u) (hv : 8 ≤ v) (j : ℤ) (hj1 : 3 ≤ j) (hj2 : j ≤ (v : ℤ) - 2) :
    square m c (-1) j = ((dig (m + 1) (n ^ 2) (j - 1).toNat : ℕ) : ℤ) ∧
      (j - 1).toNat < len (m + 1) (n ^ 2) := by
  obtain ⟨hy, -⟩ := l7_lowdiv (b := m + 1) hd
  have hbv : 0 < (m + 1) ^ v := by positivity
  obtain ⟨kn, rfl⟩ : ∃ kn : ℕ, j = ((kn + 1 : ℕ) : ℤ) := ⟨(j - 1).toNat, by omega⟩
  have hk : (((kn + 1 : ℕ) : ℤ) - 1).toNat = kn := by omega
  rw [hk]
  have hsl := square_low (m := m) (x := c) (v := v) (y := n ^ 2 % (m + 1) ^ v) (k := kn) (by omega) hc1 hcm
    (Nat.mod_lt _ hbv) hy (by omega) (by omega)
  refine ⟨?_, ?_⟩
  · rw [← hsl, dig_mod (by omega)]
  · have := (l7_len hm hd hu).1
    omega

/-- the low cubes of `c` are digits of `n³` -/
theorem l7_culo {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (hc1 : 1 ≤ c) (hcm : c < m) (hu : 1 ≤ u) (hv : 8 ≤ v) (k : ℤ) (hk1 : -(v : ℤ) ≤ k) (hk2 : k ≤ -1) :
    digit m (phase m c k / m) = ((dig (m + 1) (n ^ 3) (-k - 1).toNat : ℕ) : ℤ) ∧
      (-k - 1).toNat < len (m + 1) (n ^ 3) := by
  obtain ⟨-, hz⟩ := l7_lowdiv (b := m + 1) hd
  have hbv : 0 < (m + 1) ^ v := by positivity
  obtain ⟨i, rfl⟩ : ∃ i : ℕ, k = -(i : ℤ) - 1 := ⟨(-k - 1).toNat, by omega⟩
  have hi : (-(-(i : ℤ) - 1) - 1).toNat = i := by omega
  rw [hi]
  refine ⟨?_, ?_⟩
  · rw [cube_eq (by omega) c, ← F12S.C70.dig_low_eq_lab m c v (n ^ 3 % (m + 1) ^ v) i (by omega) hc1 hcm (Nat.mod_lt _ hbv)
      hz (by omega), dig_mod (by omega)]
  · have := (l7_len hm hd hu).2
    omega

/-- the high cubes of `a` are digits of `n³` -/
theorem l7_cuhi {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (ha1 : 1 ≤ a) (ham : a < m) (hcm : c < m) (hu : 8 ≤ u) (k : ℤ) (hk1 : 2 ≤ k) (hk2 : k ≤ (u : ℤ) - 5) :
    digit m (phase m a k / m) = ((dig (m + 1) (n ^ 3) (3 * (u + v) - (k.toNat + 1)) : ℕ) : ℤ) ∧
      3 * (u + v) - (k.toNat + 1) < len (m + 1) (n ^ 3) := by
  have hm0 : 0 < m := by omega
  obtain ⟨kn, rfl⟩ : ∃ kn : ℕ, k = kn := ⟨k.toNat, by omega⟩
  rw [Int.toNat_natCast]
  have hD := two_run_eq hd
  have hk := cu_key (b := m + 1) (n := n) (L := u + v) (v := v) (a := a) (c := c) (j := kn + 1) (by omega)
    (by omega) (by omega) (by omega) (by omega) hD (by omega)
  refine ⟨?_, ?_⟩
  · rw [cube_eq hm0 a, show ((kn : ℕ) : ℤ) = ((kn + 1 : ℕ) : ℤ) - 1 by push_cast; ring,
      ← F12S.C70.fracDig_eq_lab m a (kn + 1) (by omega) ha1 ham (by omega)]
    congr 1
    unfold dig fracDig
    rw [hk]
  · have hq : (m + 1 - 1) ^ 3 ≤ (m + 1) ^ (kn + 1) * a ^ 3 := by
      calc (m + 1 - 1) ^ 3 ≤ (m + 1) ^ 3 := Nat.pow_le_pow_left (by omega) 3
        _ ≤ (m + 1) ^ (kn + 1) := Nat.pow_le_pow_right (by omega) (by omega)
        _ ≤ (m + 1) ^ (kn + 1) * a ^ 3 := Nat.le_mul_of_pos_right _ (by positivity)
    unfold len
    rw [Nat.lt_digits_length_iff (by omega), ← Nat.one_le_div_iff (Nat.pow_pos (by omega)), hk]
    exact (Nat.one_le_div_iff (Nat.pow_pos (by omega))).mpr hq

/-- the cube digits of the segment of `X₁` -/
theorem l7_mid1 {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m) (hu : 8 ≤ u) (hv : 8 ≤ v)
    (hX : ¬ (m : ℤ) ∣ X1 a c) (k : ℤ) (hk1 : (v : ℤ) + 4 ≤ k) (hk2 : k ≤ (v : ℤ) + min u v - 1) :
    digit m (Fcut m a c u v v k / m) = ((dig (m + 1) (n ^ 3) k.toNat : ℕ) : ℤ) ∧
      k.toNat < len (m + 1) (n ^ 3) := by
  obtain ⟨kn, rfl⟩ : ∃ kn : ℕ, k = kn := ⟨k.toNat, by omega⟩
  rw [Int.toNat_natCast]
  have hsum : ¬ (m : ℤ) ∣ ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f := by
    rw [(l6_sums1 a c u v (by omega) (by omega)).1]; exact hX
  have hmu : min u v ≤ u := min_le_left _ _
  have hmv : min u v ≤ v := min_le_right _ _
  refine ⟨?_, ?_⟩
  · have h := mid_cube_digit (by omega) hd ha1 ham hc1 hcm (kn := kn) (by omega) (by omega) hsum
    exact h
  · have := (l7_len hm hd (by omega)).2
    omega

/-- the cube digits of the segment of `X₇` -/
theorem l7_mid7 {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m) (hu : 8 ≤ u) (hv : 8 ≤ v)
    (hX : ¬ (m : ℤ) ∣ X7 a c) (k : ℤ) (hk1 : (cut7 u v : ℤ) + 4 ≤ k) (hk2 : k ≤ (cut7 u v : ℤ) + min u v - 1) :
    digit m (Fcut m a c u v (cut7 u v) k / m) = ((dig (m + 1) (n ^ 3) k.toNat : ℕ) : ℤ) ∧
      k.toNat < len (m + 1) (n ^ 3) := by
  obtain ⟨kn, rfl⟩ : ∃ kn : ℕ, k = kn := ⟨k.toNat, by omega⟩
  rw [Int.toNat_natCast]
  have h7 : cut7 u v = u + v + v + max u v := rfl
  refine ⟨mid7_digit (by omega) hd ha1 ham hc1 hcm (by omega) (by omega) hX, ?_⟩
  have := (l7_len hm hd (by omega)).2
  omega

/-- M2 `cross_windows` (EB's first paragraph, "a square in either forced window cannot equal a cube in either
window"; XII8 Theorem 2's hypothesis for both segments and both square windows): in a nice two-run word the high
square window of `a` (length `u`) and the low square window of `c` (length `v`) miss the cube labels of the OTHER
end, and the cube digits of the segments of `X₁` and `X₇` -/
theorem cross_windows {m n u v a c : ℕ} (hm : 16000000 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m) (hu : 8 ≤ u) (hv : 8 ≤ v) :
    CrossWin m a u 1 1 (phase m c) (-(v : ℤ)) (-1) ∧
    CrossWin m c v (-1) 3 (phase m a) 2 ((u : ℤ) - 5) ∧
    (¬ (m : ℤ) ∣ X1 a c →
      CrossWin m a u 1 1 (Fcut m a c u v v) ((v : ℤ) + 4) ((v : ℤ) + min u v - 1) ∧
      CrossWin m c v (-1) 3 (Fcut m a c u v v) ((v : ℤ) + 4) ((v : ℤ) + min u v - 1)) ∧
    (¬ (m : ℤ) ∣ X7 a c →
      CrossWin m a u 1 1 (Fcut m a c u v (cut7 u v)) ((cut7 u v : ℤ) + 4) ((cut7 u v : ℤ) + min u v - 1) ∧
      CrossWin m c v (-1) 3 (Fcut m a c u v (cut7 u v)) ((cut7 u v : ℤ) + 4)
        ((cut7 u v : ℤ) + min u v - 1)) := by
  have hm8 : 8 ≤ m := by omega
  have hm1 : 1 ≤ m := by omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro j k hj1 hj2 hk1 hk2
    obtain ⟨hs, hsp⟩ := l7_sqhi hm8 hd ha1 ham hcm hu j hj1 (by omega)
    obtain ⟨ht, htp⟩ := l7_culo hm8 hd hc1 hcm (by omega) hv k hk1 hk2
    exact l7_close hm1 hN hs ht hsp htp
  · intro j k hj1 hj2 hk1 hk2
    obtain ⟨hs, hsp⟩ := l7_sqlo hm8 hd hc1 hcm (by omega) hv j hj1 (by omega)
    obtain ⟨ht, htp⟩ := l7_cuhi hm8 hd ha1 ham hcm hu k hk1 hk2
    exact l7_close hm1 hN hs ht hsp htp
  · intro hX
    refine ⟨?_, ?_⟩
    · intro j k hj1 hj2 hk1 hk2
      obtain ⟨hs, hsp⟩ := l7_sqhi hm8 hd ha1 ham hcm hu j hj1 (by omega)
      obtain ⟨ht, htp⟩ := l7_mid1 hm8 hd ha1 ham hc1 hcm hu hv hX k hk1 hk2
      exact l7_close hm1 hN hs ht hsp htp
    · intro j k hj1 hj2 hk1 hk2
      obtain ⟨hs, hsp⟩ := l7_sqlo hm8 hd hc1 hcm (by omega) hv j hj1 (by omega)
      obtain ⟨ht, htp⟩ := l7_mid1 hm8 hd ha1 ham hc1 hcm hu hv hX k hk1 hk2
      exact l7_close hm1 hN hs ht hsp htp
  · intro hX
    refine ⟨?_, ?_⟩
    · intro j k hj1 hj2 hk1 hk2
      obtain ⟨hs, hsp⟩ := l7_sqhi hm8 hd ha1 ham hcm hu j hj1 (by omega)
      obtain ⟨ht, htp⟩ := l7_mid7 hm8 hd ha1 ham hc1 hcm hu hv hX k hk1 hk2
      exact l7_close hm1 hN hs ht hsp htp
    · intro j k hj1 hj2 hk1 hk2
      obtain ⟨hs, hsp⟩ := l7_sqlo hm8 hd hc1 hcm (by omega) hv j hj1 (by omega)
      obtain ⟨ht, htp⟩ := l7_mid7 hm8 hd ha1 ham hc1 hcm hu hv hX k hk1 hk2
      exact l7_close hm1 hN hs ht hsp htp

end F12S.R11
