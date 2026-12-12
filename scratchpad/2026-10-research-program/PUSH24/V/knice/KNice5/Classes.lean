import Mathlib
import NicenessConjectures.Basic

/-!
# KNice5.Classes: the roots of total length `w` (BLUEPRINT-V §5.1, departure V-D1)

Independent of `ladder`: Theorem F uses this module only.
-/

set_option linter.unusedVariables false

open Finset

namespace KNice5

/-- the least `n` with `b ^ p ≤ n ^ e` (`sInf ∅ = 0` never occurs for `b, e ≥ 1`) -/
noncomputable def croot (b p e : ℕ) : ℕ := sInf {n | b ^ p ≤ n ^ e}

theorem croot_spec {b p e : ℕ} (hb : 1 ≤ b) (he : 1 ≤ e) : b ^ p ≤ croot b p e ^ e := by
  have hne : ({n | b ^ p ≤ n ^ e} : Set ℕ).Nonempty :=
    ⟨b ^ p, by
      show b ^ p ≤ (b ^ p) ^ e
      calc b ^ p = (b ^ p) ^ 1 := (pow_one _).symm
        _ ≤ (b ^ p) ^ e := Nat.pow_le_pow_right (Nat.one_le_pow _ _ hb) he⟩
  exact Nat.sInf_mem hne

theorem lt_croot {b p e n : ℕ} (hn : n < croot b p e) : n ^ e < b ^ p := by
  have := Nat.notMem_of_lt_sInf hn
  simp only [Set.mem_setOf_eq, not_le] at this
  exact this

theorem croot_le {b p e n : ℕ} (hn : b ^ p ≤ n ^ e) : croot b p e ≤ n := Nat.sInf_le hn

/-- the length in base `b` through powers (his `len` is `(Nat.digits b x).length`) -/
theorem len_eq_iff {b x w : ℕ} (hb : 2 ≤ b) (hw : 1 ≤ w) :
    Niceness.len b x = w ↔ b ^ (w - 1) ≤ x ∧ x < b ^ w := by
  unfold Niceness.len
  constructor
  · intro h
    refine ⟨(Nat.lt_digits_length_iff (by omega) x).1 (by omega),
      (Nat.digits_length_le_iff (by omega) x).1 (by omega)⟩
  · rintro ⟨h1, h2⟩
    have a := (Nat.lt_digits_length_iff (b := b) (k := w - 1) (by omega) x).2 h1
    have c := (Nat.digits_length_le_iff (b := b) (k := w) (by omega) x).2 h2
    omega


/-! ### Leg F (runner VS): auxiliary facts -/

theorem lt_croot_iff {b p e n : ℕ} (hb : 1 ≤ b) (he : 1 ≤ e) :
    n < croot b p e ↔ n ^ e < b ^ p := by
  refine ⟨lt_croot, fun h => ?_⟩
  by_contra h'
  exact absurd h (not_lt.2 ((croot_spec hb he).trans (Nat.pow_le_pow_left (not_lt.1 h') e)))

theorem lt_len_of_le {b x m : ℕ} (hb : 2 ≤ b) (h : b ^ m ≤ x) : m < Niceness.len b x :=
  (Nat.lt_digits_length_iff (by omega) x).2 h

theorem len_le_of_lt {b x m : ℕ} (hb : 2 ≤ b) (h : x < b ^ m) : Niceness.len b x ≤ m :=
  (Nat.digits_length_le_iff (by omega) x).2 h

/-- every root `n ≥ 1` lies in a window `[b^K, b^(K+1))`, where both lengths are pinned -/
theorem len_window {b n : ℕ} (hb : 2 ≤ b) (hn : n ≠ 0) :
    ∃ K, b ^ K ≤ n ∧ n < b * b ^ K ∧
      2 * K + 1 ≤ Niceness.len b (n ^ 2) ∧ Niceness.len b (n ^ 2) ≤ 2 * K + 2 ∧
      3 * K + 1 ≤ Niceness.len b (n ^ 3) ∧ Niceness.len b (n ^ 3) ≤ 3 * K + 3 := by
  set K := Nat.log b n
  have h1 : b ^ K ≤ n := Nat.pow_log_le_self b hn
  have h2 : n < b * b ^ K := by
    have := Nat.lt_pow_succ_log_self (by omega : 1 < b) n
    rwa [Nat.pow_succ, mul_comm] at this
  have a1 := lt_len_of_le hb (x := n ^ 2) (m := 2 * K)
    (by calc b ^ (2 * K) = (b ^ K) ^ 2 := by ring
          _ ≤ n ^ 2 := Nat.pow_le_pow_left h1 2)
  have a2 := len_le_of_lt hb (x := n ^ 2) (m := 2 * K + 2)
    (by calc n ^ 2 < (b * b ^ K) ^ 2 := Nat.pow_lt_pow_left h2 (by norm_num)
          _ = b ^ (2 * K + 2) := by ring)
  have a3 := lt_len_of_le hb (x := n ^ 3) (m := 3 * K)
    (by calc b ^ (3 * K) = (b ^ K) ^ 3 := by ring
          _ ≤ n ^ 3 := Nat.pow_le_pow_left h1 3)
  have a4 := len_le_of_lt hb (x := n ^ 3) (m := 3 * K + 3)
    (by calc n ^ 3 < (b * b ^ K) ^ 3 := Nat.pow_lt_pow_left h2 (by norm_num)
          _ = b ^ (3 * K + 3) := by ring)
  exact ⟨K, h1, h2, by omega, a2, by omega, a4⟩

/-- Theorem F (b): the total length is never `≡ 1 (mod 5)` -/
theorem len_sum_mod5 {b n : ℕ} (hb : 2 ≤ b) :
    (Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3)) % 5 ≠ 1 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [Niceness.len]
  · obtain ⟨K, -, -, a1, a2, a3, a4⟩ := len_window hb hn.ne'
    omega

/-- the data of the class of roots of total length `w`: an interval `[N₁, N₁ + M)` on which
both lengths are constant -/
structure ClassData (b w N₁ M w₂ w₃ : ℕ) : Prop where
  hw : w₂ + w₃ = w
  mem : ∀ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = w ↔ N₁ ≤ n ∧ n < N₁ + M
  l2 : ∀ t < M, Niceness.len b ((N₁ + t) ^ 2) = w₂
  l3 : ∀ t < M, Niceness.len b ((N₁ + t) ^ 3) = w₃
  r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂
  r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃
  hbM : b ≤ M
  hN1 : 1 ≤ N₁

/-! ### Leg F (runner VS): the four classes of a window -/

/-- a `ClassData` from the lengths on an interval and the converse -/
theorem mk_class {b w N₁ N₂ w₂ w₃ : ℕ} (hb : 2 ≤ b) (hw : w₂ + w₃ = w) (hgap : N₁ + b ≤ N₂)
    (h1 : 1 ≤ N₁)
    (hin : ∀ n, N₁ ≤ n → n < N₂ → Niceness.len b (n ^ 2) = w₂ ∧ Niceness.len b (n ^ 3) = w₃)
    (hout : ∀ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = w → N₁ ≤ n ∧ n < N₂) :
    ClassData b w N₁ (N₂ - N₁) w₂ w₃ where
  hw := hw
  mem n := ⟨fun h => by have := hout n h; omega,
    fun h => by have := hin n h.1 (by omega); omega⟩
  l2 t ht := (hin (N₁ + t) (by omega) (by omega)).1
  l3 t ht := (hin (N₁ + t) (by omega) (by omega)).2
  r2 t ht := by
    rw [← (hin (N₁ + t) (by omega) (by omega)).1]
    exact Nat.lt_base_pow_length_digits (by omega)
  r3 t ht := by
    rw [← (hin (N₁ + t) (by omega) (by omega)).2]
    exact Nat.lt_base_pow_length_digits (by omega)
  hbM := by omega
  hN1 := h1

/-- `(4/3)⁶ < 6`, in the form used for the gaps -/
theorem six_gap {u y S b : ℕ} (hb : 6 ≤ b) (huy : 3 * u ≤ 4 * y) (hy : y ^ 6 < S) :
    u ^ 6 < S * b := by
  have h1 : (3 * u) ^ 6 ≤ (4 * y) ^ 6 := Nat.pow_le_pow_left huy 6
  have e1 : (3 * u) ^ 6 = 729 * u ^ 6 := by ring
  have e2 : (4 * y) ^ 6 = 4096 * y ^ 6 := by ring
  rw [e1, e2] at h1
  have h3 : 4096 * S ≤ 729 * (S * b) := by nlinarith
  generalize u ^ 6 = U at *
  generalize y ^ 6 = Y at *
  generalize S * b = T at *
  omega

/-- `(3.3)⁶ < 4096`, in the form used for the ratios `≥ 3` -/
theorem six_triple {u y S b : ℕ} (hb : 4096 ≤ b) (huy : 10 * u ≤ 33 * y) (hy : y ^ 6 < S) :
    u ^ 6 < S * b := by
  have h1 : (10 * u) ^ 6 ≤ (33 * y) ^ 6 := Nat.pow_le_pow_left huy 6
  have e1 : (10 * u) ^ 6 = 1000000 * u ^ 6 := by ring
  have e2 : (33 * y) ^ 6 = 1291467969 * y ^ 6 := by ring
  rw [e1, e2] at h1
  have h3 : 1291467969 * S ≤ 1000000 * (S * b) := by nlinarith
  generalize u ^ 6 = U at *
  generalize y ^ 6 = Y at *
  generalize S * b = T at *
  omega

/-- V-D1 (d): the gaps between the thresholds are at least `b`, for `b ≥ 64` -/
theorem gaps {b B X1 X2 X3 : ℕ} (hb : 64 ≤ b) (hB : b ≤ B)
    (h1 : ∀ n, n < X1 ↔ n ^ 3 < B ^ 3 * b) (h2 : ∀ n, n < X2 ↔ n ^ 2 < B ^ 2 * b)
    (h3 : ∀ n, n < X3 ↔ n ^ 3 < B ^ 3 * b ^ 2) :
    B + b ≤ X1 ∧ X1 + b ≤ X2 ∧ X2 + b ≤ X3 ∧ X3 + b ≤ b * B ∧ 4 * b ≤ X1 := by
  have hB3 : 0 < B ^ 3 := pow_pos (by omega) 3
  have hX1lo : B ^ 3 * b ≤ X1 ^ 3 := not_lt.1 (fun h => lt_irrefl X1 ((h1 X1).2 h))
  have g0 : B + b ≤ X1 := by
    have : (B + b - 1) ^ 3 < B ^ 3 * b := by
      calc (B + b - 1) ^ 3 ≤ (2 * B) ^ 3 := Nat.pow_le_pow_left (by omega) 3
        _ = 8 * B ^ 3 := by ring
        _ < B ^ 3 * b := by nlinarith
    have := (h1 _).2 this
    omega
  have g4 : 4 * b ≤ X1 := by
    by_contra h
    have c1 : X1 ^ 3 < (4 * b) ^ 3 := Nat.pow_lt_pow_left (by omega) (by norm_num)
    have c2 : b ^ 3 * b ≤ B ^ 3 * b := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hB 3)
    have c3 : (4 * b) ^ 3 ≤ b ^ 3 * b := by
      have : (4 * b) ^ 3 = 64 * b ^ 3 := by ring
      rw [this, mul_comm (b ^ 3)]
      exact Nat.mul_le_mul_right _ (by omega)
    omega
  have g1 : X1 + b ≤ X2 := by
    have hy : (X1 - 1) ^ 3 < B ^ 3 * b := (h1 _).1 (by omega)
    have hy6 : (X1 - 1) ^ 6 < (B ^ 3 * b) ^ 2 := by
      have := Nat.pow_lt_pow_left hy (n := 2) (by norm_num)
      rwa [← pow_mul] at this
    have := six_gap (u := X1 - 1 + b) (b := b) (by omega) (by omega) hy6
    have h' : ((X1 - 1 + b) ^ 2) ^ 3 < (B ^ 2 * b) ^ 3 := by
      calc ((X1 - 1 + b) ^ 2) ^ 3 = (X1 - 1 + b) ^ 6 := by ring
        _ < (B ^ 3 * b) ^ 2 * b := this
        _ = (B ^ 2 * b) ^ 3 := by ring
    have := (h2 _).2 ((Nat.pow_lt_pow_iff_left (by norm_num)).1 h')
    omega
  have g2 : X2 + b ≤ X3 := by
    have hz : (X2 - 1) ^ 2 < B ^ 2 * b := (h2 _).1 (by omega)
    have hz6 : (X2 - 1) ^ 6 < (B ^ 2 * b) ^ 3 := by
      have := Nat.pow_lt_pow_left hz (n := 3) (by norm_num)
      rwa [← pow_mul] at this
    have := six_gap (u := X2 - 1 + b) (b := b) (by omega) (by omega) hz6
    have h' : ((X2 - 1 + b) ^ 3) ^ 2 < (B ^ 3 * b ^ 2) ^ 2 := by
      calc ((X2 - 1 + b) ^ 3) ^ 2 = (X2 - 1 + b) ^ 6 := by ring
        _ < (B ^ 2 * b) ^ 3 * b := this
        _ = (B ^ 3 * b ^ 2) ^ 2 := by ring
    have := (h3 _).2 ((Nat.pow_lt_pow_iff_left (by norm_num)).1 h')
    omega
  have g3 : X3 + b ≤ b * B := by
    obtain ⟨C, rfl⟩ : ∃ C, B = C + 1 := ⟨B - 1, by omega⟩
    have hC : C + 1 ≤ 2 * C := by omega
    have k1 : (C + 1) ^ 3 * b ^ 2 ≤ (b * C) ^ 3 := by
      calc (C + 1) ^ 3 * b ^ 2 ≤ (2 * C) ^ 3 * b ^ 2 :=
            Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hC 3)
        _ = 8 * (C ^ 3 * b ^ 2) := by ring
        _ ≤ b * (C ^ 3 * b ^ 2) := Nat.mul_le_mul_right _ (by omega)
        _ = (b * C) ^ 3 := by ring
    have : ¬ (b * C < X3) := fun h => absurd ((h3 _).1 h) (not_lt.2 k1)
    have e : b * (C + 1) = b * C + b := by ring
    omega
  exact ⟨g0, g1, g2, g3, g4⟩

/-- V-D1 (e): the ratios of consecutive thresholds are at least 3, for `b ≥ 4096` -/
theorem triples {b B X1 X2 X3 : ℕ} (hb : 4096 ≤ b) (hB : b ≤ B)
    (h1 : ∀ n, n < X1 ↔ n ^ 3 < B ^ 3 * b) (h2 : ∀ n, n < X2 ↔ n ^ 2 < B ^ 2 * b)
    (h3 : ∀ n, n < X3 ↔ n ^ 3 < B ^ 3 * b ^ 2) :
    3 * B ≤ X1 ∧ 3 * X1 ≤ X2 ∧ 3 * X2 ≤ X3 ∧ 3 * X3 ≤ b * B := by
  obtain ⟨g0, g1, g2, g3, g4⟩ := gaps (by omega) hB h1 h2 h3
  have hB3 : 0 < B ^ 3 := pow_pos (by omega) 3
  have t0 : 3 * B ≤ X1 := by
    have : (3 * B - 1) ^ 3 < B ^ 3 * b := by
      calc (3 * B - 1) ^ 3 < (3 * B) ^ 3 := Nat.pow_lt_pow_left (by omega) (by norm_num)
        _ = 27 * B ^ 3 := by ring
        _ ≤ B ^ 3 * b := by nlinarith
    have := (h1 _).2 this
    omega
  have t1 : 3 * X1 ≤ X2 := by
    have hy : (X1 - 1) ^ 3 < B ^ 3 * b := (h1 _).1 (by omega)
    have hy6 : (X1 - 1) ^ 6 < (B ^ 3 * b) ^ 2 := by
      have := Nat.pow_lt_pow_left hy (n := 2) (by norm_num)
      rwa [← pow_mul] at this
    have := six_triple (u := 3 * X1) hb (by omega) hy6
    have h' : ((3 * X1) ^ 2) ^ 3 < (B ^ 2 * b) ^ 3 := by
      calc ((3 * X1) ^ 2) ^ 3 = (3 * X1) ^ 6 := by ring
        _ < (B ^ 3 * b) ^ 2 * b := this
        _ = (B ^ 2 * b) ^ 3 := by ring
    have := (h2 _).2 ((Nat.pow_lt_pow_iff_left (by norm_num)).1 h')
    omega
  have t2 : 3 * X2 ≤ X3 := by
    have hz : (X2 - 1) ^ 2 < B ^ 2 * b := (h2 _).1 (by omega)
    have hz6 : (X2 - 1) ^ 6 < (B ^ 2 * b) ^ 3 := by
      have := Nat.pow_lt_pow_left hz (n := 3) (by norm_num)
      rwa [← pow_mul] at this
    have := six_triple (u := 3 * X2) hb (by omega) hz6
    have h' : ((3 * X2) ^ 3) ^ 2 < (B ^ 3 * b ^ 2) ^ 2 := by
      calc ((3 * X2) ^ 3) ^ 2 = (3 * X2) ^ 6 := by ring
        _ < (B ^ 2 * b) ^ 3 * b := this
        _ = (B ^ 3 * b ^ 2) ^ 2 := by ring
    have := (h3 _).2 ((Nat.pow_lt_pow_iff_left (by norm_num)).1 h')
    omega
  have t3 : 3 * X3 ≤ b * B := by
    set n := b * B / 3 with hn
    have hn3 : b * B ≤ 3 * n + 2 := by omega
    have hbB : (b - 1) * B ≤ 3 * n := by
      have : (b - 1) * B + B = b * B := by
        rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel (by omega)]
      omega
    have k1 : 27 * b ^ 2 ≤ (b - 1) ^ 3 := by
      obtain ⟨c, rfl⟩ : ∃ c, b = c + 1 := ⟨b - 1, by omega⟩
      simp only [Nat.add_sub_cancel]
      have hc : 4095 ≤ c := by omega
      nlinarith
    have k2 : 27 * (B ^ 3 * b ^ 2) ≤ 27 * n ^ 3 := by
      calc 27 * (B ^ 3 * b ^ 2) = (27 * b ^ 2) * B ^ 3 := by ring
        _ ≤ (b - 1) ^ 3 * B ^ 3 := Nat.mul_le_mul_right _ k1
        _ = ((b - 1) * B) ^ 3 := by ring
        _ ≤ (3 * n) ^ 3 := Nat.pow_le_pow_left hbB 3
        _ = 27 * n ^ 3 := by ring
    have : ¬ (n < X3) := fun h => absurd ((h3 _).1 h) (not_lt.2 (by omega))
    omega
  exact ⟨t0, t1, t2, t3⟩

/-- the lengths in the window `[B, bB)`, `B = b^K`, against the thresholds -/
theorem len_facts {b K X1 X2 X3 : ℕ} (hb : 2 ≤ b)
    (h1 : ∀ n, n < X1 ↔ n ^ 3 < (b ^ K) ^ 3 * b) (h2 : ∀ n, n < X2 ↔ n ^ 2 < (b ^ K) ^ 2 * b)
    (h3 : ∀ n, n < X3 ↔ n ^ 3 < (b ^ K) ^ 3 * b ^ 2) (n : ℕ) :
    (b ^ K ≤ n → 2 * K + 1 ≤ Niceness.len b (n ^ 2)) ∧
    (n < X2 → Niceness.len b (n ^ 2) ≤ 2 * K + 1) ∧
    (X2 ≤ n → 2 * K + 2 ≤ Niceness.len b (n ^ 2)) ∧
    (n < b * b ^ K → Niceness.len b (n ^ 2) ≤ 2 * K + 2) ∧
    (b ^ K ≤ n → 3 * K + 1 ≤ Niceness.len b (n ^ 3)) ∧
    (n < X1 → Niceness.len b (n ^ 3) ≤ 3 * K + 1) ∧
    (X1 ≤ n → 3 * K + 2 ≤ Niceness.len b (n ^ 3)) ∧
    (n < X3 → Niceness.len b (n ^ 3) ≤ 3 * K + 2) ∧
    (X3 ≤ n → 3 * K + 3 ≤ Niceness.len b (n ^ 3)) ∧
    (n < b * b ^ K → Niceness.len b (n ^ 3) ≤ 3 * K + 3) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_,
    fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · exact lt_len_of_le hb (m := 2 * K) (by
      calc b ^ (2 * K) = (b ^ K) ^ 2 := by ring
        _ ≤ n ^ 2 := Nat.pow_le_pow_left h 2)
  · exact len_le_of_lt hb (by rw [show b ^ (2 * K + 1) = (b ^ K) ^ 2 * b by ring]; exact (h2 n).1 h)
  · exact lt_len_of_le hb (m := 2 * K + 1) (by
      rw [show b ^ (2 * K + 1) = (b ^ K) ^ 2 * b by ring]
      exact not_lt.1 (fun h' => absurd ((h2 n).2 h') (not_lt.2 h)))
  · exact len_le_of_lt hb (by
      calc n ^ 2 < (b * b ^ K) ^ 2 := Nat.pow_lt_pow_left h (by norm_num)
        _ = b ^ (2 * K + 2) := by ring)
  · exact lt_len_of_le hb (m := 3 * K) (by
      calc b ^ (3 * K) = (b ^ K) ^ 3 := by ring
        _ ≤ n ^ 3 := Nat.pow_le_pow_left h 3)
  · exact len_le_of_lt hb (by rw [show b ^ (3 * K + 1) = (b ^ K) ^ 3 * b by ring]; exact (h1 n).1 h)
  · exact lt_len_of_le hb (m := 3 * K + 1) (by
      rw [show b ^ (3 * K + 1) = (b ^ K) ^ 3 * b by ring]
      exact not_lt.1 (fun h' => absurd ((h1 n).2 h') (not_lt.2 h)))
  · exact len_le_of_lt hb (by
      rw [show b ^ (3 * K + 2) = (b ^ K) ^ 3 * b ^ 2 by ring]; exact (h3 n).1 h)
  · exact lt_len_of_le hb (m := 3 * K + 2) (by
      rw [show b ^ (3 * K + 2) = (b ^ K) ^ 3 * b ^ 2 by ring]
      exact not_lt.1 (fun h' => absurd ((h3 n).2 h') (not_lt.2 h)))
  · exact len_le_of_lt hb (by
      calc n ^ 3 < (b * b ^ K) ^ 3 := Nat.pow_lt_pow_left h (by norm_num)
        _ = b ^ (3 * K + 3) := by ring)

/-- the class `i ≤ 3` of the window `L = K + 1`, with the facts that `class_big` needs -/
theorem class_core_gen {b K i : ℕ} (hb2 : 2 ≤ b) (hK : 1 ≤ K) (hi : i ≤ 3)
    (hg : ∀ {X1 X2 X3 : ℕ}, (∀ n, n < X1 ↔ n ^ 3 < (b ^ K) ^ 3 * b) →
      (∀ n, n < X2 ↔ n ^ 2 < (b ^ K) ^ 2 * b) → (∀ n, n < X3 ↔ n ^ 3 < (b ^ K) ^ 3 * b ^ 2) →
      b ^ K + b ≤ X1 ∧ X1 + b ≤ X2 ∧ X2 + b ≤ X3 ∧ X3 + b ≤ b * b ^ K) :
    ∃ N₁ N₂ w₂ w₃, ClassData b (5 * K + 2 + i) N₁ (N₂ - N₁) w₂ w₃ ∧
      b ^ K ≤ N₁ ∧ (4096 ≤ b → 3 * N₁ ≤ N₂) ∧ b ^ w₂ ≤ b ^ 2 * (b ^ K) ^ 2 ∧
      b ^ w₃ ≤ b ^ 2 * N₁ ^ 3 ∧ 2 * K + 1 ≤ w₂ ∧ w₂ ≤ w₃ := by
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
  obtain ⟨g0, g1, g2, g3⟩ := hg h1 h2 h3
  have tr := fun hb' : 4096 ≤ b => triples hb' hbB h1 h2 h3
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
      fun h => (tr h).1, ?_, ?_, by omega, by omega⟩
    · intro n a b'; have := F n; refine ⟨by omega, by omega⟩
    · intro n hn; have := hout n hn; have := F n; omega
    · rw [show b ^ (2 * K + 1) = b * B ^ 2 by rw [hBdef]; ring]
      exact Nat.mul_le_mul_right _ (by nlinarith)
    · rw [show b ^ (3 * K + 1) = b * B ^ 3 by rw [hBdef]; ring]
      exact Nat.mul_le_mul_right _ (by nlinarith)
  · refine ⟨X1, X2, 2 * K + 1, 3 * K + 2, mk_class hb2 (by ring) g1 (by omega) ?_ ?_, by omega,
      fun h => (tr h).2.1, ?_, ?_, by omega, by omega⟩
    · intro n a b'; have := F n; refine ⟨by omega, by omega⟩
    · intro n hn; have := hout n hn; have := F n; omega
    · rw [show b ^ (2 * K + 1) = b * B ^ 2 by rw [hBdef]; ring]
      exact Nat.mul_le_mul_right _ (by nlinarith)
    · rw [show b ^ (3 * K + 2) = b ^ 2 * B ^ 3 by rw [hBdef]; ring]
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) 3)
  · refine ⟨X2, X3, 2 * K + 2, 3 * K + 2, mk_class hb2 (by ring) g2 (by omega) ?_ ?_, by omega,
      fun h => (tr h).2.2.1, ?_, ?_, by omega, by omega⟩
    · intro n a b'; have := F n; refine ⟨by omega, by omega⟩
    · intro n hn; have := hout n hn; have := F n; omega
    · exact le_of_eq (by rw [hBdef]; ring)
    · rw [show b ^ (3 * K + 2) = b ^ 2 * B ^ 3 by rw [hBdef]; ring]
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) 3)
  · refine ⟨X3, b * B, 2 * K + 2, 3 * K + 3, mk_class hb2 (by ring) g3 (by omega) ?_ ?_, by omega,
      fun h => (tr h).2.2.2, ?_, ?_, by omega, by omega⟩
    · intro n a b'; have := F n; refine ⟨by omega, by omega⟩
    · intro n hn; have := hout n hn; have := F n; omega
    · exact le_of_eq (by rw [hBdef]; ring)
    · rw [show b ^ (3 * K + 3) = b ^ 2 * (B ^ 3 * b) by rw [hBdef]; ring]
      exact Nat.mul_le_mul_left _ (le_trans (Nat.mul_le_mul_left _ (by nlinarith)) hX3c)

/-- the class `i ≤ 3` of the window `L = K + 1` for `b ≥ 64` -/
theorem class_core {b K i : ℕ} (hb : 64 ≤ b) (hK : 1 ≤ K) (hi : i ≤ 3) :
    ∃ N₁ N₂ w₂ w₃, ClassData b (5 * K + 2 + i) N₁ (N₂ - N₁) w₂ w₃ ∧
      b ^ K ≤ N₁ ∧ (4096 ≤ b → 3 * N₁ ≤ N₂) ∧ b ^ w₂ ≤ b ^ 2 * (b ^ K) ^ 2 ∧
      b ^ w₃ ≤ b ^ 2 * N₁ ^ 3 ∧ 2 * K + 1 ≤ w₂ ∧ w₂ ≤ w₃ :=
  class_core_gen (by omega) hK hi (fun h1 h2 h3 =>
    let g := gaps hb (Nat.le_self_pow (by omega) b) h1 h2 h3
    ⟨g.1, g.2.1, g.2.2.1, g.2.2.2.1⟩)

/-- `(b+1)⁶ ≤ b⁷` for `b ≥ 4`, in the form used for the gaps of small bases -/
theorem six_gen {u y S b : ℕ} (hb : 4 ≤ b) (huy : b * u ≤ (b + 1) * y) (hy : y ^ 6 < S) :
    u ^ 6 < S * b := by
  have h1 : (b * u) ^ 6 ≤ ((b + 1) * y) ^ 6 := Nat.pow_le_pow_left huy 6
  have hb6 : 0 < b ^ 6 := pow_pos (by omega) 6
  have k1 : (b + 1) ^ 6 ≤ b * b ^ 6 := by
    have a : (4 * (b + 1)) ^ 6 ≤ (5 * b) ^ 6 := Nat.pow_le_pow_left (by omega) 6
    have e1 : (4 * (b + 1)) ^ 6 = 4096 * (b + 1) ^ 6 := by ring
    have e2 : (5 * b) ^ 6 = 15625 * b ^ 6 := by ring
    rw [e1, e2] at a
    have : 15625 * b ^ 6 ≤ 4096 * (b * b ^ 6) := by nlinarith
    omega
  have k2 : (b + 1) ^ 6 * y ^ 6 < (b + 1) ^ 6 * S :=
    Nat.mul_lt_mul_of_pos_left hy (pow_pos (by omega) 6)
  have k3 : (b + 1) ^ 6 * S ≤ b ^ 6 * (S * b) := by
    calc (b + 1) ^ 6 * S ≤ (b * b ^ 6) * S := Nat.mul_le_mul_right _ k1
      _ = b ^ 6 * (S * b) := by ring
  have k4 : b ^ 6 * u ^ 6 < b ^ 6 * (S * b) := by
    calc b ^ 6 * u ^ 6 = (b * u) ^ 6 := by ring
      _ ≤ ((b + 1) * y) ^ 6 := h1
      _ = (b + 1) ^ 6 * y ^ 6 := by ring
      _ < (b + 1) ^ 6 * S := k2
      _ ≤ b ^ 6 * (S * b) := k3
  exact Nat.lt_of_mul_lt_mul_left k4

/-- the gaps are at least `b` also for `6 ≤ b` once `B ≥ b²` (leg F, extension to `b ≥ 6`) -/
theorem gaps6 {b B X1 X2 X3 : ℕ} (hb : 6 ≤ b) (hB : b * b ≤ B)
    (h1 : ∀ n, n < X1 ↔ n ^ 3 < B ^ 3 * b) (h2 : ∀ n, n < X2 ↔ n ^ 2 < B ^ 2 * b)
    (h3 : ∀ n, n < X3 ↔ n ^ 3 < B ^ 3 * b ^ 2) :
    B + b ≤ X1 ∧ X1 + b ≤ X2 ∧ X2 + b ≤ X3 ∧ X3 + b ≤ b * B := by
  have hbb : 6 * b ≤ b * b := Nat.mul_le_mul_right _ hb
  have hB3 : 0 < B ^ 3 := pow_pos (by omega) 3
  have g0 : B + b ≤ X1 := by
    have : (B + b - 1) ^ 3 < B ^ 3 * b := by
      have a : (6 * (B + b - 1)) ^ 3 ≤ (7 * B) ^ 3 := Nat.pow_le_pow_left (by omega) 3
      have e1 : (6 * (B + b - 1)) ^ 3 = 216 * (B + b - 1) ^ 3 := by ring
      have e2 : (7 * B) ^ 3 = 343 * B ^ 3 := by ring
      rw [e1, e2] at a
      have : 343 * B ^ 3 < 216 * (B ^ 3 * b) := by nlinarith
      generalize (B + b - 1) ^ 3 = P at *
      generalize B ^ 3 * b = Q at *
      omega
    have := (h1 _).2 this
    omega
  have g1 : X1 + b ≤ X2 := by
    have hy : (X1 - 1) ^ 3 < B ^ 3 * b := (h1 _).1 (by omega)
    have hy6 : (X1 - 1) ^ 6 < (B ^ 3 * b) ^ 2 := by
      have := Nat.pow_lt_pow_left hy (n := 2) (by norm_num)
      rwa [← pow_mul] at this
    have huy : b * (X1 - 1 + b) ≤ (b + 1) * (X1 - 1) := by
      have : b * b ≤ X1 - 1 := by omega
      nlinarith
    have := six_gen (by omega) huy hy6
    have h' : ((X1 - 1 + b) ^ 2) ^ 3 < (B ^ 2 * b) ^ 3 := by
      calc ((X1 - 1 + b) ^ 2) ^ 3 = (X1 - 1 + b) ^ 6 := by ring
        _ < (B ^ 3 * b) ^ 2 * b := this
        _ = (B ^ 2 * b) ^ 3 := by ring
    have := (h2 _).2 ((Nat.pow_lt_pow_iff_left (by norm_num)).1 h')
    omega
  have g2 : X2 + b ≤ X3 := by
    have hz : (X2 - 1) ^ 2 < B ^ 2 * b := (h2 _).1 (by omega)
    have hz6 : (X2 - 1) ^ 6 < (B ^ 2 * b) ^ 3 := by
      have := Nat.pow_lt_pow_left hz (n := 3) (by norm_num)
      rwa [← pow_mul] at this
    have huy : b * (X2 - 1 + b) ≤ (b + 1) * (X2 - 1) := by
      have : b * b ≤ X2 - 1 := by omega
      nlinarith
    have := six_gen (by omega) huy hz6
    have h' : ((X2 - 1 + b) ^ 3) ^ 2 < (B ^ 3 * b ^ 2) ^ 2 := by
      calc ((X2 - 1 + b) ^ 3) ^ 2 = (X2 - 1 + b) ^ 6 := by ring
        _ < (B ^ 2 * b) ^ 3 * b := this
        _ = (B ^ 3 * b ^ 2) ^ 2 := by ring
    have := (h3 _).2 ((Nat.pow_lt_pow_iff_left (by norm_num)).1 h')
    omega
  have g3 : X3 + b ≤ b * B := by
    obtain ⟨C, rfl⟩ : ∃ C, B = C + 1 := ⟨B - 1, by omega⟩
    have hC : 6 * (C + 1) ≤ 7 * C := by omega
    have k1 : (C + 1) ^ 3 * b ^ 2 ≤ (b * C) ^ 3 := by
      have a : (6 * (C + 1)) ^ 3 ≤ (7 * C) ^ 3 := Nat.pow_le_pow_left hC 3
      have e1 : (6 * (C + 1)) ^ 3 = 216 * (C + 1) ^ 3 := by ring
      have e2 : (7 * C) ^ 3 = 343 * C ^ 3 := by ring
      rw [e1, e2] at a
      have a2 : 216 * ((C + 1) ^ 3 * b ^ 2) ≤ 216 * ((b * C) ^ 3) := by
        calc 216 * ((C + 1) ^ 3 * b ^ 2) = (216 * (C + 1) ^ 3) * b ^ 2 := by ring
          _ ≤ (343 * C ^ 3) * b ^ 2 := Nat.mul_le_mul_right _ a
          _ ≤ (216 * b * C ^ 3) * b ^ 2 := Nat.mul_le_mul_right _
              (Nat.mul_le_mul_right _ (by omega))
          _ = 216 * ((b * C) ^ 3) := by ring
      omega
    have : ¬ (b * C < X3) := fun h => absurd ((h3 _).1 h) (not_lt.2 k1)
    have e : b * (C + 1) = b * C + b := by ring
    omega
  exact ⟨g0, g1, g2, g3⟩

/-- Lemma 1.1 (a) and the size `M ≥ b` (V-D1), for every `b ≥ 64` -/
theorem class_exists {b w : ℕ} (hb : 64 ≤ b) (h5 : w % 5 ≠ 1) (h7 : 7 ≤ w) :
    ∃ N₁ M w₂ w₃, ClassData b w N₁ M w₂ w₃ := by
  obtain ⟨K, i, hK, hi, rfl⟩ : ∃ K i, 1 ≤ K ∧ i ≤ 3 ∧ w = 5 * K + 2 + i :=
    ⟨(w + 3) / 5 - 1, (w + 3) % 5, by omega, by omega, by omega⟩
  obtain ⟨N₁, N₂, w₂, w₃, C, -⟩ := class_core hb hK hi
  exact ⟨_, _, _, _, C⟩

/-- **Extension (leg F)**: the classes of total length `w ≥ 12` have at least `b` roots
for every `b ≥ 6` -/
theorem class_exists6 {b w : ℕ} (hb : 6 ≤ b) (h5 : w % 5 ≠ 1) (h12 : 12 ≤ w) :
    ∃ N₁ M w₂ w₃, ClassData b w N₁ M w₂ w₃ := by
  obtain ⟨K, i, hK, hi, rfl⟩ : ∃ K i, 2 ≤ K ∧ i ≤ 3 ∧ w = 5 * K + 2 + i :=
    ⟨(w + 3) / 5 - 1, (w + 3) % 5, by omega, by omega, by omega⟩
  have hbK : b * b ≤ b ^ K := by
    calc b * b = b ^ 2 := by ring
      _ ≤ b ^ K := Nat.pow_le_pow_right (by omega) hK
  obtain ⟨N₁, N₂, w₂, w₃, C, -⟩ := class_core_gen (b := b) (K := K) (by omega) (by omega) hi
    (fun h1 h2 h3 => gaps6 hb hbK h1 h2 h3)
  exact ⟨_, _, _, _, C⟩

/-- the class with the size facts of PROOF Lemma 1.1 (b) -/
structure BigClass (b w N₁ M w₂ w₃ : ℕ) : Prop extends ClassData b w N₁ M w₂ w₃ where
  hN : N₁ ≤ M + 1
  s2 : b ^ w₂ ≤ b ^ 2 * M ^ 2
  s3 : b ^ w₃ ≤ b ^ 2 * M ^ 3
  h2b : 2 * b ≤ M
  hw2 : w ≤ 3 * w₂
  hw23 : w₂ ≤ w₃

/-- Lemma 1.1 (b) (V-D1), for `b ≥ 4096` and `w ≥ 15` -/
theorem class_big {b w : ℕ} (hb : 4096 ≤ b) (h5 : w % 5 ≠ 1) (h15 : 15 ≤ w) :
    ∃ N₁ M w₂ w₃, BigClass b w N₁ M w₂ w₃ := by
  obtain ⟨K, i, hK, hi, rfl⟩ : ∃ K i, 2 ≤ K ∧ i ≤ 3 ∧ w = 5 * K + 2 + i :=
    ⟨(w + 3) / 5 - 1, (w + 3) % 5, by omega, by omega, by omega⟩
  obtain ⟨N₁, N₂, w₂, w₃, C, hBN, h3, s2, s3, hw2, hw23⟩ := class_core (b := b) (K := K) (by omega) (by omega) hi
  have h3 := h3 hb
  have hbB : b ≤ b ^ K := Nat.le_self_pow (by omega) b
  have hM : 2 * N₁ ≤ N₂ - N₁ := by omega
  refine ⟨_, _, _, _, ⟨C, (by omega), ?_, ?_, (by omega), (by omega), hw23⟩⟩
  · exact s2.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) 2))
  · exact s3.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) 3))

/-- the class is unique: two `ClassData` for the same `w` have the same interval -/
theorem classData_unique {b w N₁ M w₂ w₃ N₁' M' w₂' w₃' : ℕ} (hb : 1 ≤ b)
    (C : ClassData b w N₁ M w₂ w₃) (C' : ClassData b w N₁' M' w₂' w₃') : N₁ = N₁' ∧ M = M' := by
  have hM := C.hbM
  have hM' := C'.hbM
  have a := (C'.mem N₁).1 ((C.mem N₁).2 ⟨le_rfl, by omega⟩)
  have a' := (C.mem N₁').1 ((C'.mem N₁').2 ⟨le_rfl, by omega⟩)
  have c := (C'.mem (N₁ + M - 1)).1 ((C.mem (N₁ + M - 1)).2 ⟨by omega, by omega⟩)
  have c' := (C.mem (N₁' + M' - 1)).1 ((C'.mem (N₁' + M' - 1)).2 ⟨by omega, by omega⟩)
  omega

end KNice5
