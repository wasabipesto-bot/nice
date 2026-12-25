import R8SDefs
import F12S.Next.C0

/-!
# Round 8, leg S1: W1 `cross_runs` (heavy-seven §1) (`R8SCross`)

Every label of the two windows is an actual digit of `n²` or `n³`, so the niceness of `n` separates them across
the ends:
* the high square of `a`, address `j`: digit `2L − (j + 1)` of `n²` (`Labels.square_high`, `C0.sq_key`);
* the low cube of `c`, position `k ∈ [−E', −1]`: digit `−k − 1` of `n³ mod b^v`, hence of `n³`
  (`C70.dig_low_eq_lab`, `C0.dig_mod`);
* the low square of `c`, address `j ∈ [3, E' − 2]`: digit `j − 1` of `n² mod b^v`, hence of `n²`
  (`Labels.square_low`);
* the high cube of `a`, position `k ∈ [2, E − 5]`: digit `3L − (k + 1)` of `n³` (`C70.fracDig_eq_lab`,
  `C0.cu_key`).
Then `C0.word_inj` (no digit of `n²` equals a digit of `n³`). `u + v = ⌈b/5⌉` is not needed.
-/

set_option linter.unusedVariables false

namespace F12S.R8.S

open Real Finset F12S Lumen.Address Niceness F12S.Next.C0

/-- W1 `cross_runs`: the high square of `a` misses the low cube labels of `c`, and the low square of `c` misses
the high cube labels of `a` (both are actual digits of `n²`, `n³`, and `n` is nice) -/
theorem cross_runs {m n u v a c : ℕ} (hm : 16000000 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m)
    {E E' : ℕ} (hE : 8 ≤ E) (hE' : 8 ≤ E') (hEu : E ≤ u) (hEv : E' ≤ v) :
    CrossWin m a E 1 1 (phase m c) (-(E' : ℤ)) (-1) ∧ CrossWin m c E' (-1) 3 (phase m a) 2 ((E : ℤ) - 5) := by
  have hm0 : 0 < m := by omega
  have hD := two_run_eq hd
  -- lengths
  have hlen : len (m + 1) n = u + v := by
    unfold len; rw [hd, List.length_append, List.length_replicate, List.length_replicate]; omega
  have h1 : (m + 1) ^ (u + v - 1) ≤ n := by
    rw [← Nat.lt_digits_length_iff (by omega)]
    change u + v - 1 < len (m + 1) n
    omega
  have a2 := PropV.len_sq_ge (by omega) (by omega : 1 ≤ u + v) h1
  have a3 := PropV.len_cu_ge (by omega) (by omega : 1 ≤ u + v) h1
  obtain ⟨_, _, i23⟩ := word_inj (by omega : 2 ≤ (m + 1)) hN
  -- the low residues `y = n² mod (m + 1)^v`, `z = n³ mod (m + 1)^v`
  have hbv : 0 < (m + 1) ^ v := by positivity
  have hK : (((m + 1 : ℕ) : ℤ) - 1) * n + c = ((m + 1 : ℕ) : ℤ) ^ v * ((a : ℤ) * ((m + 1 : ℕ) : ℤ) ^ u - ((a : ℤ) - c)) := by
    rw [hD, pow_add]; ring
  have hY := c0_dvd_mod_sub (n ^ 2) ((m + 1) ^ v)
  have hZ := c0_dvd_mod_sub (n ^ 3) ((m + 1) ^ v)
  push_cast at hY hZ
  have hy : ((m + 1 : ℕ) : ℤ) ^ v ∣ ((n ^ 2 % (m + 1) ^ v : ℕ) : ℤ) * (((m + 1 : ℕ) : ℤ) - 1) ^ 2 - (c : ℤ) ^ 2 := by
    have hE2 : ((n ^ 2 % (m + 1) ^ v : ℕ) : ℤ) * (((m + 1 : ℕ) : ℤ) - 1) ^ 2 - (c : ℤ) ^ 2
        = (((n ^ 2 % (m + 1) ^ v : ℕ) : ℤ) - (n : ℤ) ^ 2) * (((m + 1 : ℕ) : ℤ) - 1) ^ 2
          + ((((m + 1 : ℕ) : ℤ) - 1) * n - c) * ((((m + 1 : ℕ) : ℤ) - 1) * n + c) := by ring
    rw [hE2, hK]
    exact dvd_add (dvd_mul_of_dvd_left hY _) (dvd_mul_of_dvd_right (dvd_mul_right _ _) _)
  have hz : ((m + 1 : ℕ) : ℤ) ^ v ∣ ((n ^ 3 % (m + 1) ^ v : ℕ) : ℤ) * (((m + 1 : ℕ) : ℤ) - 1) ^ 3 + (c : ℤ) ^ 3 := by
    have hE3 : ((n ^ 3 % (m + 1) ^ v : ℕ) : ℤ) * (((m + 1 : ℕ) : ℤ) - 1) ^ 3 + (c : ℤ) ^ 3
        = (((n ^ 3 % (m + 1) ^ v : ℕ) : ℤ) - (n : ℤ) ^ 3) * (((m + 1 : ℕ) : ℤ) - 1) ^ 3
          + ((((m + 1 : ℕ) : ℤ) - 1) * n + c) * (((((m + 1 : ℕ) : ℤ) - 1) * n) ^ 2 - (((m + 1 : ℕ) : ℤ) - 1) * n * c + (c : ℤ) ^ 2) := by
      ring
    rw [hE3, hK]
    exact dvd_add (dvd_mul_of_dvd_left hZ _) (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
  have hylt : n ^ 2 % (m + 1) ^ v < (m + 1) ^ v := Nat.mod_lt _ hbv
  have hzlt : n ^ 3 % (m + 1) ^ v < (m + 1) ^ v := Nat.mod_lt _ hbv
  refine ⟨?_, ?_⟩
  · -- the high square of `a` against the low cube of `c`
    intro j k hj1 hj2 hk1 hk2
    obtain ⟨jn, rfl⟩ : ∃ jn : ℕ, j = jn := ⟨j.toNat, by omega⟩
    obtain ⟨kk, hkk⟩ : ∃ kk : ℕ, k = -(kk : ℤ) - 1 := ⟨(-k - 1).toNat, by omega⟩
    subst hkk
    have hkv : kk < v := by omega
    have hsqk := sq_key (b := m + 1) (n := n) (L := u + v) (v := v) (a := a) (c := c) (j := jn + 1)
      (by omega) (by omega) (by omega) (by omega) (by omega) hD (by omega)
    have hsq : square m a 1 (jn : ℤ) = ((dig (m + 1) (n ^ 2) (2 * (u + v) - (jn + 1)) : ℕ) : ℤ) := by
      rw [← square_high hm0 a jn]
      congr 1
      unfold dig fracDig
      rw [hsqk]
    have hpos2 : 2 * (u + v) - (jn + 1) < len (m + 1) (n ^ 2) := by
      have hq : (m + 1 - 1) ^ 2 ≤ (m + 1) ^ (jn + 1) * a ^ 2 := by
        calc (m + 1 - 1) ^ 2 ≤ (m + 1) ^ 2 := Nat.pow_le_pow_left (by omega) 2
          _ ≤ (m + 1) ^ (jn + 1) := Nat.pow_le_pow_right (by omega) (by omega)
          _ ≤ (m + 1) ^ (jn + 1) * a ^ 2 := Nat.le_mul_of_pos_right _ (by positivity)
      unfold len
      rw [Nat.lt_digits_length_iff (by omega), ← Nat.one_le_div_iff (Nat.pow_pos (by omega)), hsqk]
      exact (Nat.one_le_div_iff (Nat.pow_pos (by omega))).mpr hq
    have hcu : digit m (phase m c (-(kk : ℤ) - 1) / m) = ((dig (m + 1) (n ^ 3) kk : ℕ) : ℤ) := by
      rw [cube_eq hm0, ← F12S.C70.dig_low_eq_lab m c v _ kk (by omega) hc1 hcm hzlt hz hkv, dig_mod hkv]
    rw [hcu, hsq]
    intro he
    exact i23 (2 * (u + v) - (jn + 1)) kk hpos2 (by omega) (by exact_mod_cast he.symm)
  · -- the low square of `c` against the high cube of `a`
    intro j k hj1 hj2 hk1 hk2
    obtain ⟨jj, hjj⟩ : ∃ jj : ℕ, j = (jj : ℤ) + 1 := ⟨(j - 1).toNat, by omega⟩
    subst hjj
    obtain ⟨kn, rfl⟩ : ∃ kn : ℕ, k = kn := ⟨k.toNat, by omega⟩
    have hjv : jj < v := by omega
    have hsq : square m c (-1) ((jj : ℤ) + 1) = ((dig (m + 1) (n ^ 2) jj : ℕ) : ℤ) := by
      rw [← dig_mod hjv, square_low (by omega) hc1 hcm hylt hy (by omega) hjv]
      push_cast; ring_nf
    have hcuk := cu_key (b := m + 1) (n := n) (L := u + v) (v := v) (a := a) (c := c) (j := kn + 1)
      (by omega) (by omega) (by omega) (by omega) (by omega) hD (by omega)
    have hcu : digit m (phase m a (kn : ℤ) / m) = ((dig (m + 1) (n ^ 3) (3 * (u + v) - (kn + 1)) : ℕ) : ℤ) := by
      rw [cube_eq hm0]
      have hl := F12S.C70.fracDig_eq_lab m a (kn + 1) (by omega) ha1 ham (by omega)
      push_cast at hl
      rw [show (kn : ℤ) = (kn : ℤ) + 1 - 1 by ring, ← hl]
      congr 1
      unfold dig fracDig
      rw [hcuk, Nat.add_sub_cancel]
    have hpos3 : 3 * (u + v) - (kn + 1) < len (m + 1) (n ^ 3) := by
      have hq : (m + 1 - 1) ^ 3 ≤ (m + 1) ^ (kn + 1) * a ^ 3 := by
        calc (m + 1 - 1) ^ 3 ≤ (m + 1) ^ 3 := Nat.pow_le_pow_left (by omega) 3
          _ ≤ (m + 1) ^ (kn + 1) := Nat.pow_le_pow_right (by omega) (by omega)
          _ ≤ (m + 1) ^ (kn + 1) * a ^ 3 := Nat.le_mul_of_pos_right _ (by positivity)
      unfold len
      rw [Nat.lt_digits_length_iff (by omega), ← Nat.one_le_div_iff (Nat.pow_pos (by omega)), hcuk]
      exact (Nat.one_le_div_iff (Nat.pow_pos (by omega))).mpr hq
    rw [hcu, hsq]
    intro he
    exact i23 jj (3 * (u + v) - (kn + 1)) (by omega) hpos3 (by exact_mod_cast he.symm)

end F12S.R8.S
