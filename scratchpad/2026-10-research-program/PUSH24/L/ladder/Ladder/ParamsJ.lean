import Ladder.CompareL
import Ladder.Transfer3
import Ladder.Blocks

/-!
# Ladder.ParamsJ: the L¹ condition, the levels and the parameters (J5)

Skeleton S0 (BLUEPRINT-L §2.2, §6). Statements as in the blueprint; `sorry` where not yet proved.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

def tauJ (m r : ℕ) : ℕ := (m + 4) * (r + 1)

def K1J (m r : ℕ) : ℕ := 84 * tauJ m r + 2

def K2J (m r : ℕ) : ℕ := 232 * tauJ m r + 3

def DJ (b m r : ℕ) : ℕ := K1J m r * (Nat.log 2 b + 1)

/-- the levels `T(j) = (b^(m+4)·2^j)^(r+1)` -/
def TJ (b m r j : ℕ) : ℕ := (b ^ (m + 4) * 2 ^ j) ^ (r + 1)

/-- the core's `G_pow_le` before the roots are taken (its proof, first half) -/
theorem bpow_ps_le {b a e c f a' κ₀ T' : ℕ} (hb : 2 ≤ b) (hab : 2 ^ (2 * a + c + 4) ≤ b)
    (hT' : 1 ≤ T') :
    b ^ (pT b a e a' T' + sT b c f κ₀ T' - (2 * a' + κ₀ + 3)) ≤ T' ^ (2 * e + f) := by
  set p := pT b a e a' T' with hpdef
  set s := sT b c f κ₀ T' with hsdef
  set n := p + s - (2 * a' + κ₀ + 3) with hn
  rcases Nat.eq_zero_or_pos n with h0 | hpos
  · rw [h0, pow_zero]; exact Nat.one_le_pow _ _ hT'
  have hb1 : 1 < b := by omega
  have hQ : 1 ≤ QT b a e a' T' :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos (by omega) _)) (pow_pos hT' _)
  have hV : 1 ≤ VT b c f κ₀ T' :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos (by omega) _)) (pow_pos hT' _)
  have hp' : b ^ (p - 1) < 2 * QT b a e a' T' ^ 2 := by
    have h2 : 1 < 2 * QT b a e a' T' ^ 2 := by
      have := Nat.one_le_pow 2 _ hQ; omega
    have := Nat.pow_pred_clog_lt_self b h2
    rw [Nat.pred_eq_sub_one] at this; exact this
  have hs' : b ^ (s - 1) < 2 * VT b c f κ₀ T' + 1 := by
    have := Nat.pow_pred_clog_lt_self b (by omega : 1 < 2 * VT b c f κ₀ T' + 1)
    rw [Nat.pred_eq_sub_one] at this; exact this
  have hmul : b ^ (p - 1) * b ^ (s - 1)
      < (2 * QT b a e a' T' ^ 2) * (2 * VT b c f κ₀ T' + 1) := Nat.mul_lt_mul'' hp' hs'
  have h8 : (2 * QT b a e a' T' ^ 2) * (2 * VT b c f κ₀ T' + 1)
      ≤ 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f) := by
    have := Nat.mul_le_mul_left (2 * QT b a e a' T' ^ 2)
      (show 2 * VT b c f κ₀ T' + 1 ≤ 4 * VT b c f κ₀ T' by omega)
    refine this.trans (le_of_eq ?_)
    unfold QT VT; ring
  have h9 : 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f)
      ≤ b ^ (2 * a' + κ₀ + 1) * T' ^ (2 * e + f) := by
    calc 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f)
        ≤ b * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f) := by gcongr
      _ = _ := by ring
  have hexp : b ^ (n + (2 * a' + κ₀ + 1)) ≤ b ^ (p - 1) * b ^ (s - 1) := by
    rw [← pow_add]; exact Nat.pow_le_pow_right (by omega) (by omega)
  have hbn : b ^ n < T' ^ (2 * e + f) := by
    have h := lt_of_le_of_lt hexp (lt_of_lt_of_le hmul (h8.trans h9))
    have h' : b ^ (2 * a' + κ₀ + 1) * b ^ n < b ^ (2 * a' + κ₀ + 1) * T' ^ (2 * e + f) := by
      rw [← pow_add, Nat.add_comm (2 * a' + κ₀ + 1) n]; exact h
    exact Nat.lt_of_mul_lt_mul_left h'
  exact hbn.le

/-- the L¹ condition in natural numbers, for the two arcs together -/
theorem G_pow_arcs {b Gn r X : ℕ} (hb : 2 ≤ b) (h2 : 2 ^ 1227 ≤ b)
    (hG : Gn ^ (446 * (r + 1)) ≤ b ^ r) (hX : 1 ≤ X) :
    Gn ^ ((pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)) - 7)
        + (pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)) - 7)) ≤ X ^ r := by
  have hT : 1 ≤ X ^ (r + 1) := Nat.one_le_pow _ _ hX
  have h139 : 2 ^ (2 * 31 + 73 + 4) ≤ b :=
    (Nat.pow_le_pow_right (by norm_num) (by norm_num)).trans h2
  have e2 : b ^ (pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)) - 7)
      ≤ (X ^ (r + 1)) ^ 400 :=
    bpow_ps_le (a := 257) (e := 84) (c := 707 + 2) (f := 232) (a' := 1) (κ₀ := 2) hb h2 hT
  have e3 : b ^ (pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)) - 7)
      ≤ (X ^ (r + 1)) ^ 46 :=
    bpow_ps_le (a := 31) (e := 10) (c := 73) (f := 26) (a' := 1) (κ₀ := 2) hb h139 hT
  generalize pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)) - 7 = n₂ at e2 ⊢
  generalize pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)) - 7 = n₃ at e3 ⊢
  have hmul : b ^ (n₂ + n₃) ≤ (X ^ (r + 1)) ^ 446 := by
    calc b ^ (n₂ + n₃) = b ^ n₂ * b ^ n₃ := pow_add _ _ _
      _ ≤ (X ^ (r + 1)) ^ 400 * (X ^ (r + 1)) ^ 46 := Nat.mul_le_mul e2 e3
      _ = (X ^ (r + 1)) ^ 446 := by rw [← pow_add]
  have key : (Gn ^ (n₂ + n₃)) ^ (446 * (r + 1)) ≤ (X ^ r) ^ (446 * (r + 1)) := by
    calc (Gn ^ (n₂ + n₃)) ^ (446 * (r + 1)) = (Gn ^ (446 * (r + 1))) ^ (n₂ + n₃) := by
          rw [← pow_mul, ← pow_mul, mul_comm]
      _ ≤ (b ^ r) ^ (n₂ + n₃) := Nat.pow_le_pow_left hG _
      _ = (b ^ (n₂ + n₃)) ^ r := by rw [← pow_mul, ← pow_mul, mul_comm]
      _ ≤ ((X ^ (r + 1)) ^ 446) ^ r := Nat.pow_le_pow_left hmul _
      _ = (X ^ r) ^ (446 * (r + 1)) := by
          rw [← pow_mul, ← pow_mul, ← pow_mul]; congr 1; ring
  exact (Nat.pow_le_pow_iff_left (by positivity)).1 key

theorem GJ_facts {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    2 ^ 13 ≤ GJ b m ∧ 4900 ≤ Nat.log 2 b ∧ GJ b m ^ 446 ≤ b := by
  have hG0 : 2 ^ 3 ≤ GJ b m := by
    unfold GJ
    calc 2 ^ 3 ≤ 2 * 5 := by norm_num
      _ ≤ m * (Nat.log 2 b + 5) := Nat.mul_le_mul hm (by omega)
  have hGpos : 0 < GJ b m := lt_of_lt_of_le (by norm_num) hG0
  have hb0 : b ≠ 0 := by
    rintro rfl
    rw [zero_pow (by omega)] at hG
    have : 0 < GJ 0 m ^ (446 * (r + 1)) := pow_pos hGpos _
    omega
  have hb1 : 1 ≤ b := by omega
  have ha : GJ b m ^ 446 ≤ b := by
    have h1 : (GJ b m ^ 446) ^ (r + 1) ≤ b ^ (r + 1) := by
      rw [← pow_mul]
      exact hG.trans (Nat.pow_le_pow_right hb1 (by omega))
    exact (Nat.pow_le_pow_iff_left (by omega)).1 h1
  have hlt := Nat.lt_pow_succ_log_self (by norm_num : 1 < 2) b
  have step : ∀ x : ℕ, 2 ^ x ≤ GJ b m → 446 * x ≤ Nat.log 2 b := by
    intro x hx
    have h1 : 2 ^ (x * 446) ≤ b := by
      rw [pow_mul]; exact (Nat.pow_le_pow_left hx 446).trans ha
    have h2 : 2 ^ (x * 446) < 2 ^ (Nat.log 2 b).succ := lt_of_le_of_lt h1 hlt
    have h3 := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).1 h2
    omega
  have hL1 := step 3 hG0
  have hG1 : 2 ^ 11 ≤ GJ b m := by
    unfold GJ
    calc 2 ^ 11 ≤ 2 * 1343 := by norm_num
      _ ≤ m * (Nat.log 2 b + 5) := Nat.mul_le_mul hm (by omega)
  have hL2 := step 11 hG1
  refine ⟨?_, by omega, ha⟩
  unfold GJ
  calc 2 ^ 13 ≤ 2 * 4911 := by norm_num
    _ ≤ m * (Nat.log 2 b + 5) := Nat.mul_le_mul hm (by omega)

/-- every parameter is below a small power of `G` -/
theorem paramJ_le {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    K1J m r ≤ GJ b m ^ 2 ∧ DJ b m r ≤ GJ b m ^ 3 ∧ GJ b m ^ 9 ≤ b ∧
      3 * ((K1J m r + 2) * (7 * m ^ 2 * ((m + 4) * r + m + 5) * (Nat.log 2 b + 1) + 1)
        + 2 * DJ b m r) ≤ b := sorry

/-- the polynomial side conditions, all from the L¹ condition -/
theorem sideJ {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    64 ≤ b ∧ 8 * m ≤ b ∧ m ^ 2 ≤ b ∧ 4 * m * (4 * DJ b m r) ^ 2 ≤ b := sorry

theorem TJ_strictMono {b : ℕ} (hb : 1 ≤ b) (m r : ℕ) : StrictMono (TJ b m r) := sorry

theorem hsmall_termJ {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (j : ℕ) :
    8 * ((GJ b m : ℕ) : ℝ) ^ (psA b (QT b 257 84 1 (TJ b m r (j + 1)))
            (VT b (707 + 2) 232 2 (TJ b m r (j + 1)))
          + psA b (QT b 31 10 1 (TJ b m r (j + 1))) (VT b 73 26 2 (TJ b m r (j + 1))))
        / (TJ b m r j : ℝ)
      ≤ 2 ^ (r + 3) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) * (1 / 2 : ℝ) ^ j := sorry

theorem hypJ {b m r w₂ w₃ : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (hw2 : b ≤ 3 * w₂) (hw3 : b ≤ 3 * w₃) :
    HypL b w₂ w₃ (DJ b m r) (K1J m r) (K2J m r) (b ^ tauJ m r)
      (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2)
      ((GJ b m : ℕ) : ℝ) (TJ b m r)
      (2 ^ (r + 4) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4)) := sorry

theorem etaL_leJ {b m r w : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (hw : w ≤ b) (hw3 : b ≤ 3 * w) :
    etaL b w (DJ b m r) (K1J m r) (K2J m r) (rhoJ m)
      ≤ 3 / (b : ℝ) ^ ((m + 4) * r + m + 5) := sorry

theorem eaddJ {b m r w₂ w₃ : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (hw : w₂ + w₃ = b) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    2 ^ (r + 4) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4)
        + EbigL b w₂ w₃ (DJ b m r) (K1J m r) (K2J m r) (b ^ tauJ m r)
            (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2)
            ((GJ b m : ℕ) : ℝ) (rhoJ m)
      ≤ 1 / (b : ℝ) ^ (m + 2) := sorry

end Ladder
