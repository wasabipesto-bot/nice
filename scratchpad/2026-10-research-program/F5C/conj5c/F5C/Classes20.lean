import KNice5.Classes

/-!
# The class of the leading coefficient for `b ≥ 20` (line F5C)

Adapted from `conj5b`'s `F5B/Classes.lean` (itself `knice`'s `class_core_gen`/`class_big` with other constants).
`KNice5.BigClass` needs `N₂ ≥ 2N₁`, false for small `b` in the second and third classes (the ratio there is
`b^{1/6}`, below 2 for `b < 64`).  `theoremC` uses only the `ClassData`, `10 ≤ w₂` and `b⁴ ≤ M`; here the ratios
are `≥ 3/2` (`(1.6)⁶ < 20`, `sesqui`), the gaps come from `KNice5.gaps6` (`b ≥ 6`, `b² ≤ b^K`) instead of
`KNice5.gaps` (`b ≥ 64`), and `class20` returns exactly those facts.  knice is not edited.
-/

set_option linter.unusedVariables false

namespace F5C

open Finset KNice5

/-- `(1.6)⁶ < 20`, in the form used for the ratios `≥ 3/2` -/
theorem six_sesq {u y S b : ℕ} (hb : 20 ≤ b) (huy : 10 * u ≤ 16 * y) (hy : y ^ 6 < S) :
    u ^ 6 < S * b := by
  have h1 : (10 * u) ^ 6 ≤ (16 * y) ^ 6 := Nat.pow_le_pow_left huy 6
  have e1 : (10 * u) ^ 6 = 1000000 * u ^ 6 := by ring
  have e2 : (16 * y) ^ 6 = 16777216 * y ^ 6 := by ring
  rw [e1, e2] at h1
  have h3 : 16777216 * S ≤ 1000000 * (S * b) := by nlinarith
  generalize u ^ 6 = U at *
  generalize y ^ 6 = Y at *
  generalize S * b = T at *
  omega

/-- the ratios of consecutive thresholds are at least `3/2`, for `b ≥ 20` and `b² ≤ B`
(replaces `F5B.doubles`; `t0` and `t3` are its steps with `20` for `216`) -/
theorem sesqui {b B X1 X2 X3 : ℕ} (hb : 20 ≤ b) (hB : b * b ≤ B)
    (h1 : ∀ n, n < X1 ↔ n ^ 3 < B ^ 3 * b) (h2 : ∀ n, n < X2 ↔ n ^ 2 < B ^ 2 * b)
    (h3 : ∀ n, n < X3 ↔ n ^ 3 < B ^ 3 * b ^ 2) :
    3 * B ≤ 2 * X1 ∧ 3 * X1 ≤ 2 * X2 ∧ 3 * X2 ≤ 2 * X3 ∧ 3 * X3 ≤ 2 * (b * B) := by
  obtain ⟨g0, g1, g2, g3⟩ := gaps6 (by omega) hB h1 h2 h3
  have hbB : b ≤ B := le_trans (Nat.le_mul_of_pos_right b (by omega)) hB
  have hB3 : 0 < B ^ 3 := pow_pos (by omega) 3
  have t0 : 2 * B ≤ X1 := by
    have : (2 * B - 1) ^ 3 < B ^ 3 * b := by
      calc (2 * B - 1) ^ 3 < (2 * B) ^ 3 := Nat.pow_lt_pow_left (by omega) (by norm_num)
        _ = 8 * B ^ 3 := by ring
        _ ≤ B ^ 3 * b := by nlinarith
    have := (h1 _).2 this
    omega
  have t1 : 3 * X1 ≤ 2 * X2 := by
    have hy : (X1 - 1) ^ 3 < B ^ 3 * b := (h1 _).1 (by omega)
    have hy6 : (X1 - 1) ^ 6 < (B ^ 3 * b) ^ 2 := by
      have := Nat.pow_lt_pow_left hy (n := 2) (by norm_num)
      rwa [← pow_mul] at this
    have := six_sesq (u := (3 * X1 - 1) / 2) hb (by omega) hy6
    have h' : (((3 * X1 - 1) / 2) ^ 2) ^ 3 < (B ^ 2 * b) ^ 3 := by
      calc (((3 * X1 - 1) / 2) ^ 2) ^ 3 = ((3 * X1 - 1) / 2) ^ 6 := by ring
        _ < (B ^ 3 * b) ^ 2 * b := this
        _ = (B ^ 2 * b) ^ 3 := by ring
    have := (h2 _).2 ((Nat.pow_lt_pow_iff_left (by norm_num)).1 h')
    omega
  have t2 : 3 * X2 ≤ 2 * X3 := by
    have hz : (X2 - 1) ^ 2 < B ^ 2 * b := (h2 _).1 (by omega)
    have hz6 : (X2 - 1) ^ 6 < (B ^ 2 * b) ^ 3 := by
      have := Nat.pow_lt_pow_left hz (n := 3) (by norm_num)
      rwa [← pow_mul] at this
    have := six_sesq (u := (3 * X2 - 1) / 2) hb (by omega) hz6
    have h' : (((3 * X2 - 1) / 2) ^ 3) ^ 2 < (B ^ 3 * b ^ 2) ^ 2 := by
      calc (((3 * X2 - 1) / 2) ^ 3) ^ 2 = ((3 * X2 - 1) / 2) ^ 6 := by ring
        _ < (B ^ 2 * b) ^ 3 * b := this
        _ = (B ^ 3 * b ^ 2) ^ 2 := by ring
    have := (h3 _).2 ((Nat.pow_lt_pow_iff_left (by norm_num)).1 h')
    omega
  have t3 : 2 * X3 ≤ b * B := by
    set n := b * B / 2 with hn
    have hn3 : b * B ≤ 2 * n + 1 := by omega
    have hbB' : (b - 1) * B ≤ 2 * n := by
      have : (b - 1) * B + B = b * B := by
        rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel (by omega)]
      omega
    have k1 : 8 * b ^ 2 ≤ (b - 1) ^ 3 := by
      obtain ⟨c, rfl⟩ : ∃ c, b = c + 1 := ⟨b - 1, by omega⟩
      simp only [Nat.add_sub_cancel]
      have hc : 19 ≤ c := by omega
      nlinarith
    have k2 : 8 * (B ^ 3 * b ^ 2) ≤ 8 * n ^ 3 := by
      calc 8 * (B ^ 3 * b ^ 2) = (8 * b ^ 2) * B ^ 3 := by ring
        _ ≤ (b - 1) ^ 3 * B ^ 3 := Nat.mul_le_mul_right _ k1
        _ = ((b - 1) * B) ^ 3 := by ring
        _ ≤ (2 * n) ^ 3 := Nat.pow_le_pow_left hbB' 3
        _ = 8 * n ^ 3 := by ring
    have : ¬ (n < X3) := fun h => absurd ((h3 _).1 h) (not_lt.2 (by omega))
    omega
  exact ⟨by omega, t1, t2, by omega⟩

/-- the class `i ≤ 3` of the window `L = K + 1`, for `b ≥ 20` and `K ≥ 2`, with `3N₁ ≤ 2N₂`
(`F5B.class_core216` with `sesqui` for `doubles` and `KNice5.gaps6` for `KNice5.gaps`) -/
theorem class_core20 {b K i : ℕ} (hb : 20 ≤ b) (hK : 2 ≤ K) (hi : i ≤ 3) :
    ∃ N₁ N₂ w₂ w₃, ClassData b (5 * K + 2 + i) N₁ (N₂ - N₁) w₂ w₃ ∧
      b ^ K ≤ N₁ ∧ 3 * N₁ ≤ 2 * N₂ ∧ b ^ w₂ ≤ b ^ 2 * (b ^ K) ^ 2 ∧
      b ^ w₃ ≤ b ^ 2 * N₁ ^ 3 ∧ 2 * K + 1 ≤ w₂ ∧ w₂ ≤ w₃ := by
  have hb2 : 2 ≤ b := by omega
  set B := b ^ K with hBdef
  have hbB : b ≤ B := Nat.le_self_pow (by omega) b
  set X1 := croot b (3 * K + 1) 3
  set X2 := croot b (2 * K + 1) 2
  set X3 := croot b (3 * K + 2) 3
  have h1 : ∀ n, n < X1 ↔ n ^ 3 < B ^ 3 * b := fun n => by
    rw [lt_croot_iff (by omega) (by norm_num), hBdef]; ring_nf
  have h2 : ∀ n, n < X2 ↔ n ^ 2 < B ^ 2 * b := fun n => by
    rw [lt_croot_iff (by omega) (by norm_num), hBdef]; ring_nf
  have h3 : ∀ n, n < X3 ↔ n ^ 3 < B ^ 3 * b ^ 2 := fun n => by
    rw [lt_croot_iff (by omega) (by norm_num), hBdef]; ring_nf
  have hbB2 : b * b ≤ B := by
    calc b * b = b ^ 2 := by ring
      _ ≤ b ^ K := Nat.pow_le_pow_right (by omega) hK
  obtain ⟨g0, g1, g2, g3⟩ := gaps6 (by omega) hbB2 h1 h2 h3
  have tr := sesqui hb hbB2 h1 h2 h3
  have F := len_facts (K := K) hb2 h1 h2 h3
  simp only [← hBdef] at F
  have hout : ∀ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = 5 * K + 2 + i →
      B ≤ n ∧ n < b * B := by
    intro n hn
    rcases Nat.eq_zero_or_pos n with rfl | hn0
    · have : Niceness.len b (0 ^ 2) + Niceness.len b (0 ^ 3) = 0 := by simp [Niceness.len]
      omega
    obtain ⟨K', a0, a1, a2, a3, a4, a5⟩ := len_window hb2 hn0.ne'
    obtain rfl : K' = K := by omega
    exact ⟨a0, a1⟩
  have hX1c : B ^ 3 * b ≤ X1 ^ 3 := not_lt.1 (fun h => lt_irrefl X1 ((h1 X1).2 h))
  have hX3c : B ^ 3 * b ^ 2 ≤ X3 ^ 3 := not_lt.1 (fun h => lt_irrefl X3 ((h3 X3).2 h))
  have hB3 : 0 < B ^ 3 := pow_pos (by omega) 3
  interval_cases i
  · refine ⟨B, X1, 2 * K + 1, 3 * K + 1, mk_class hb2 (by ring) g0 (by omega) ?_ ?_, le_rfl,
      tr.1, ?_, ?_, by omega, by omega⟩
    · intro n a b'; have := F n; refine ⟨by omega, by omega⟩
    · intro n hn; have := hout n hn; have := F n; omega
    · rw [show b ^ (2 * K + 1) = b * B ^ 2 by rw [hBdef]; ring]
      exact Nat.mul_le_mul_right _ (by nlinarith)
    · rw [show b ^ (3 * K + 1) = b * B ^ 3 by rw [hBdef]; ring]
      exact Nat.mul_le_mul_right _ (by nlinarith)
  · refine ⟨X1, X2, 2 * K + 1, 3 * K + 2, mk_class hb2 (by ring) g1 (by omega) ?_ ?_, by omega,
      tr.2.1, ?_, ?_, by omega, by omega⟩
    · intro n a b'; have := F n; refine ⟨by omega, by omega⟩
    · intro n hn; have := hout n hn; have := F n; omega
    · rw [show b ^ (2 * K + 1) = b * B ^ 2 by rw [hBdef]; ring]
      exact Nat.mul_le_mul_right _ (by nlinarith)
    · rw [show b ^ (3 * K + 2) = b ^ 2 * B ^ 3 by rw [hBdef]; ring]
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) 3)
  · refine ⟨X2, X3, 2 * K + 2, 3 * K + 2, mk_class hb2 (by ring) g2 (by omega) ?_ ?_, by omega,
      tr.2.2.1, ?_, ?_, by omega, by omega⟩
    · intro n a b'; have := F n; refine ⟨by omega, by omega⟩
    · intro n hn; have := hout n hn; have := F n; omega
    · exact le_of_eq (by rw [hBdef]; ring)
    · rw [show b ^ (3 * K + 2) = b ^ 2 * B ^ 3 by rw [hBdef]; ring]
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) 3)
  · refine ⟨X3, b * B, 2 * K + 2, 3 * K + 3, mk_class hb2 (by ring) g3 (by omega) ?_ ?_, by omega,
      tr.2.2.2, ?_, ?_, by omega, by omega⟩
    · intro n a b'; have := F n; refine ⟨by omega, by omega⟩
    · intro n hn; have := hout n hn; have := F n; omega
    · exact le_of_eq (by rw [hBdef]; ring)
    · rw [show b ^ (3 * K + 3) = b ^ 2 * (B ^ 3 * b) by rw [hBdef]; ring]
      exact Nat.mul_le_mul_left _ (le_trans (Nat.mul_le_mul_left _ (by nlinarith)) hX3c)

/-- the class of the leading coefficient for `b ≥ 20`, `w ≥ 30`: the facts of `KNice5.BigClass` that
`theoremC` uses (`ClassData`, `10 ≤ w₂`, `b⁴ ≤ M`) -/
theorem class20 {b w : ℕ} (hb : 20 ≤ b) (h5 : w % 5 ≠ 1) (h30 : 30 ≤ w) :
    ∃ N₁ M w₂ w₃, ClassData b w N₁ M w₂ w₃ ∧ 10 ≤ w₂ ∧ b ^ 4 ≤ M := by
  obtain ⟨K, i, hK, hi, rfl⟩ : ∃ K i, 5 ≤ K ∧ i ≤ 3 ∧ w = 5 * K + 2 + i :=
    ⟨(w + 3) / 5 - 1, (w + 3) % 5, by omega, by omega, by omega⟩
  obtain ⟨N₁, N₂, w₂, w₃, C, hBN, h3, -, -, hw2, -⟩ := class_core20 (b := b) (K := K) hb (by omega) hi
  have hp5 : b ^ 5 ≤ b ^ K := Nat.pow_le_pow_right (by omega) hK
  have h45 : b ^ 4 * 2 ≤ b ^ 5 := by rw [pow_succ]; exact Nat.mul_le_mul_left _ (by omega)
  exact ⟨N₁, N₂ - N₁, w₂, w₃, C, by omega, by omega⟩

end F5C
