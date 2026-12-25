import R10Defs

/-!
# Round 10, leg L14, part 7 (`R10O3Ends`): the digits `x = 1` and `x = m − 1` (F §3.3, FB §5)

Directly from the concrete ends: for `x = 1` the low digits of `y ≡ 1/m²` and `z ≡ −1/m³` both start with `1`, and
the high digits `2` of `(1/m)²` and `3` of `(1/m)³` are both `1`; for `x = m − 1` the low digits `0, 1` of
`y ≡ (m−1)²/m²` are both `4`, and the high digit `3` of `((m−1)/m)²` and digit `2` of `((m−1)/m)³` are both `0`.
So no end of either digit reaches `E ≥ 9`.
-/

namespace F12S.R10

open F12S

lemma o3_fd_div {a q d r : ℕ} (hd : 0 < d) (hr : r < d) (h : a = q * d + r) : a / d = q := by
  rw [h, Nat.add_comm, Nat.add_mul_div_right _ _ hd, Nat.div_eq_of_lt hr, zero_add]

lemma o3_high_one {m u : ℕ} (hm : 8 ≤ m) (hu : 9 ≤ u) : ¬ HighOK (m + 1) 1 u := by
  intro h
  unfold HighOK at h
  obtain ⟨-, -, hd⟩ := List.nodup_append.mp h
  have e1 : m + 1 - 1 = m := by omega
  rw [e1] at hd
  have l2 : lead0 (m + 1) (1 ^ 2) (m ^ 2) = 1 := by
    unfold lead0
    rw [if_neg (by nlinarith), if_pos (by nlinarith)]
  have hmm : 64 ≤ m * m := Nat.mul_le_mul hm hm
  have hm3 : m ^ 3 = m * m * m := by ring
  have l3 : lead0 (m + 1) (1 ^ 3) (m ^ 3) = 2 := by
    unfold lead0
    rw [if_neg (by rw [hm3]; nlinarith), if_neg (by rw [hm3]; nlinarith)]
  rw [l2] at hd; rw [l3] at hd
  have f2 : fracDig (m + 1) (1 ^ 2) (m ^ 2) 2 = 1 := by
    unfold fracDig
    rw [o3_fd_div (q := 1) (r := 2 * m + 1) (by positivity) (by nlinarith) (by ring)]
    exact Nat.mod_eq_of_lt (by omega)
  have f3 : fracDig (m + 1) (1 ^ 3) (m ^ 3) 3 = 1 := by
    unfold fracDig
    rw [o3_fd_div (q := 1) (r := 3 * m ^ 2 + 3 * m + 1) (by positivity) (by nlinarith) (by ring)]
    exact Nat.mod_eq_of_lt (by omega)
  have m2 : 2 ∈ List.Ico (1 + 1) (u - 2) := List.Ico.mem.mpr ⟨by omega, by omega⟩
  have m3 : 3 ∈ List.Ico (2 + 1) (u - 3) := List.Ico.mem.mpr ⟨by omega, by omega⟩
  exact hd _ (List.mem_map_of_mem m2) _ (List.mem_map_of_mem m3) (by rw [f2, f3])

lemma o3_high_top {m u : ℕ} (hm : 8 ≤ m) (hu : 9 ≤ u) : ¬ HighOK (m + 1) (m - 1) u := by
  intro h
  unfold HighOK at h
  obtain ⟨-, -, hd⟩ := List.nodup_append.mp h
  have e1 : m + 1 - 1 = m := by omega
  rw [e1] at hd
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 2 := ⟨m - 2, by omega⟩
  have e2 : n + 2 - 1 = n + 1 := by omega
  rw [e2] at hd
  have l2 : lead0 (n + 2 + 1) ((n + 1) ^ 2) ((n + 2) ^ 2) = 0 := by
    unfold lead0; rw [if_pos (by nlinarith)]
  have l3 : lead0 (n + 2 + 1) ((n + 1) ^ 3) ((n + 2) ^ 3) = 0 := by
    unfold lead0
    have a : (n + 2) ^ 3 ≤ 2 * (n + 1) ^ 3 := by
      have h6 : 6 ≤ n := by omega
      have : n * n ≥ 36 := Nat.mul_le_mul h6 h6
      nlinarith
    have b : 2 * (n + 1) ^ 3 ≤ (n + 2 + 1) * (n + 1) ^ 3 := Nat.mul_le_mul_right _ (by omega)
    rw [if_pos (by linarith)]
  rw [l2] at hd; rw [l3] at hd
  -- b³(m−1)² = (b(m² − 2))·m² + b and b²(m−1)³ = (b(m − 2))·m³ + (2m² + m − 1), m = n + 2
  have f2 : fracDig (n + 2 + 1) ((n + 1) ^ 2) ((n + 2) ^ 2) 3 = 0 := by
    unfold fracDig
    rw [o3_fd_div (q := (n + 3) * ((n + 2) ^ 2 - 2)) (r := n + 3) (by positivity) (by nlinarith)]
    · exact Nat.mul_mod_right _ _
    · have : (n + 2) ^ 2 - 2 = n ^ 2 + 4 * n + 2 := by
        have : 2 ≤ (n + 2) ^ 2 := by nlinarith
        zify [this]; ring
      rw [this]; ring
  have f3 : fracDig (n + 2 + 1) ((n + 1) ^ 3) ((n + 2) ^ 3) 2 = 0 := by
    unfold fracDig
    have hr : 2 * (n + 2) ^ 2 + (n + 2) - 1 < (n + 2) ^ 3 := by
      have e : 2 * (n + 2) ^ 2 + (n + 2) - 1 = 2 * n ^ 2 + 9 * n + 9 := by
        zify [show 1 ≤ 2 * (n + 2) ^ 2 + (n + 2) by nlinarith]; ring
      rw [e]
      have h6 : 6 ≤ n := by omega
      have : n * n ≥ 36 := Nat.mul_le_mul h6 h6
      nlinarith
    rw [o3_fd_div (q := (n + 3) * n) (r := 2 * (n + 2) ^ 2 + (n + 2) - 1) (by positivity) hr]
    · exact Nat.mul_mod_right _ _
    · have : 2 * (n + 2) ^ 2 + (n + 2) - 1 = 2 * n ^ 2 + 9 * n + 9 := by
        zify [show 1 ≤ 2 * (n + 2) ^ 2 + (n + 2) by nlinarith]; ring
      rw [this]; ring
  have m2 : 3 ∈ List.Ico (0 + 1) (u - 2) := List.Ico.mem.mpr ⟨by omega, by omega⟩
  have m3 : 2 ∈ List.Ico (0 + 1) (u - 3) := List.Ico.mem.mpr ⟨by omega, by omega⟩
  exact hd _ (List.mem_map_of_mem m2) _ (List.mem_map_of_mem m3) (by rw [f2, f3])

lemma o3_low_one {m v : ℕ} (hm : 8 ≤ m) (hv : 2 ≤ v) : ¬ LowOK (m + 1) 1 v := by
  rintro ⟨y, z, -, -, hy, hz, hnd⟩
  obtain ⟨-, -, hd⟩ := List.nodup_append.mp hnd
  have hb : ((m + 1 : ℕ) : ℤ) ∣ ((m + 1 : ℕ) : ℤ) ^ v := dvd_pow_self _ (by omega)
  have hy1 := hb.trans hy
  have hz1 := hb.trans hz
  push_cast at hy1 hz1
  have hy2 : ((m : ℤ) + 1) ∣ (y : ℤ) - 1 := by
    have : (y : ℤ) - 1 = (y : ℤ) * ((m : ℤ) + 1 - 1) ^ 2 - (1 : ℤ) ^ 2 - ((m : ℤ) + 1) * ((y : ℤ) * ((m : ℤ) - 1)) := by
      ring
    rw [this]; exact dvd_sub hy1 (dvd_mul_right _ _)
  have hz2 : ((m : ℤ) + 1) ∣ (z : ℤ) - 1 := by
    have : (z : ℤ) - 1 = -((z : ℤ) * ((m : ℤ) + 1 - 1) ^ 3 + (1 : ℤ) ^ 3) +
        ((m : ℤ) + 1) * ((z : ℤ) * ((m : ℤ) ^ 2 - m + 1)) := by ring
    rw [this]; exact dvd_add (dvd_neg.mpr hz1) (dvd_mul_right _ _)
  have hmod : ∀ w : ℕ, ((m : ℤ) + 1) ∣ (w : ℤ) - 1 → w % (m + 1) = 1 := by
    intro w hw
    have h := Int.modEq_of_dvd hw
    unfold Int.ModEq at h
    have h2 : (w : ℤ) % ((m : ℤ) + 1) = 1 := by
      rw [← h]; exact Int.emod_eq_of_lt (by norm_num) (by omega)
    exact_mod_cast h2
  have dy : Niceness.dig (m + 1) y 0 = 1 := by
    unfold Niceness.dig; rw [pow_zero, Nat.div_one]; exact hmod y hy2
  have dz : Niceness.dig (m + 1) z 0 = 1 := by
    unfold Niceness.dig; rw [pow_zero, Nat.div_one]; exact hmod z hz2
  have m0 : 0 ∈ List.range v := List.mem_range.mpr (by omega)
  exact hd _ (List.mem_map_of_mem m0) _ (List.mem_map_of_mem m0) (by rw [dy, dz])

lemma o3_low_top {m v : ℕ} (hm : 8 ≤ m) (hv : 2 ≤ v) : ¬ LowOK (m + 1) (m - 1) v := by
  rintro ⟨y, z, -, -, hy, -, hnd⟩
  obtain ⟨hs, -, -⟩ := List.nodup_append.mp hnd
  have hb : ((m + 1 : ℕ) : ℤ) ^ 2 ∣ ((m + 1 : ℕ) : ℤ) ^ v := pow_dvd_pow _ hv
  have hy1 := hb.trans hy
  have hm1 : ((m - 1 : ℕ) : ℤ) = (m : ℤ) - 1 := by push_cast [show 1 ≤ m by omega]; ring
  rw [hm1] at hy1
  push_cast at hy1
  -- (4 + 4b)m² − (m − 1)² = b²(4m − 1)
  have key : ((m : ℤ) + 1) ^ 2 ∣ ((y : ℤ) - (4 + 4 * ((m : ℤ) + 1))) * (m : ℤ) ^ 2 := by
    have : ((y : ℤ) - (4 + 4 * ((m : ℤ) + 1))) * (m : ℤ) ^ 2 =
        ((y : ℤ) * ((m : ℤ) + 1 - 1) ^ 2 - ((m : ℤ) - 1) ^ 2) - ((m : ℤ) + 1) ^ 2 * (4 * m - 1) := by ring
    rw [this]; exact dvd_sub hy1 (dvd_mul_right _ _)
  have hcop : IsCoprime (((m : ℤ) + 1) ^ 2) ((m : ℤ) ^ 2) :=
    IsCoprime.pow (⟨1, -1, by ring⟩ : IsCoprime ((m : ℤ) + 1) (m : ℤ))
  obtain ⟨k, hk⟩ := hcop.dvd_of_dvd_mul_right key
  have hk0 : 0 ≤ k := by
    by_contra hneg
    have hk1 : k ≤ -1 := by omega
    have : (y : ℤ) = 4 + 4 * ((m : ℤ) + 1) + ((m : ℤ) + 1) ^ 2 * k := by linarith
    have hy0 : (0 : ℤ) ≤ y := Nat.cast_nonneg _
    nlinarith
  obtain ⟨k', rfl⟩ : ∃ k' : ℕ, k = k' := ⟨k.toNat, by omega⟩
  have hyn : y = 4 + (m + 1) * (4 + (m + 1) * k') := by
    have : (y : ℤ) = 4 + ((m : ℤ) + 1) * (4 + ((m : ℤ) + 1) * k') := by linarith
    exact_mod_cast this
  have d0 : Niceness.dig (m + 1) y 0 = 4 := by
    unfold Niceness.dig; rw [pow_zero, Nat.div_one, hyn, Nat.add_mul_mod_self_left]
    exact Nat.mod_eq_of_lt (by omega)
  have d1 : Niceness.dig (m + 1) y 1 = 4 := by
    unfold Niceness.dig; rw [pow_one, hyn]
    rw [show 4 + (m + 1) * (4 + (m + 1) * k') = (4 + (m + 1) * k') * (m + 1) + 4 by ring,
      o3_fd_div (q := 4 + (m + 1) * k') (r := 4) (by omega) (by omega) rfl,
      Nat.add_mul_mod_self_left]
    exact Nat.mod_eq_of_lt (by omega)
  have := List.inj_on_of_nodup_map hs (List.mem_range.mpr (by omega : 0 < v))
    (List.mem_range.mpr (by omega : 1 < v)) (by rw [d0, d1])
  omega

/-- F §3.3 / FB §5: the digits `1` and `m − 1` have no end `≥ E` (`E ≥ 9`) -/
lemma o3_ends {m x E : ℕ} (hm : 8 ≤ m) (hE : 9 ≤ E) (hx : x = 1 ∨ x = m - 1)
    (hend : JGe (m + 1) x E ∨ KGe (m + 1) x E) : False := by
  rcases hend with ⟨v, hv, -, hlow⟩ | hk
  · rcases hx with rfl | rfl
    · exact o3_low_one hm (by omega) hlow
    · exact o3_low_top hm (by omega) hlow
  · rcases hk with h7 | ⟨u, hu, -, hhigh⟩
    · omega
    · rcases hx with rfl | rfl
      · exact o3_high_one hm (by omega) hhigh
      · exact o3_high_top hm (by omega) hhigh

end F12S.R10
