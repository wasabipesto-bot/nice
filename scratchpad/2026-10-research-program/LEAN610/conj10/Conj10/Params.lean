import Conj10.Compare
import DigitSumCrude.Params

/-!
# `Conj10.Params`: the constants (BLUEPRINT-10 §6.10; PROOF §9; §5)

Milestone T6 (complete). Every numerical step is its own lemma (`two_pow_le_b`, `hQ10`, `hV10`,
`hp10`, `hs10`, `eta_term1`, `esmall_le`, `eadd_final10`); `2 ^ k` is never evaluated, and the
`Hyp10`/`Ebig10` numerals are generalised away before `linarith` (BLUEPRINT-10 Appendix A).
The linter notes "exponent … exceeds the threshold 256" are expected: nothing is evaluated.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- `G = 2(⌊log₂ b⌋ + 5)` -/
noncomputable def G10 (b : ℕ) : ℝ := 2 * ((Nat.log 2 b : ℝ) + 5)

/-- the levels `T(j) = (b³·2^j)²`; `T₀ = b⁶` -/
def T10 (b j : ℕ) : ℕ := (b ^ 3 * 2 ^ j) ^ 2

/-- `2^n ≤ b` for `n ≤ 80000` (never evaluates a power of two) -/
theorem two_pow_le_b {b k n : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (hn : n ≤ 80000) :
    2 ^ n ≤ b := by
  rw [hb]; exact Nat.pow_le_pow_right (by norm_num) (by omega)

/-- `b ≥ 2^26` -/
theorem b_ge {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) : 67108864 ≤ b := by
  have h := two_pow_le_b (n := 26) hk hb (by norm_num)
  have : (2 : ℕ) ^ 26 = 67108864 := by norm_num
  omega

theorem stabIndex_two_pow (k K : ℕ) : StabIndex (2 ^ k) K K := by
  intro δ hδ ⟨i, hi⟩
  rw [← pow_mul] at hi hδ ⊢
  obtain ⟨v, -, rfl⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 hi
  exact pow_dvd_pow 2 ((Nat.pow_le_pow_iff_right (by norm_num)).1 hδ)

theorem G10_eq {b k : ℕ} (hb : b = 2 ^ k) : G10 b = 2 * ((k : ℝ) + 5) := by
  have h : Nat.log 2 b = k := by rw [hb]; exact Nat.log_pow (by norm_num) k
  unfold G10; rw [h]

theorem G10_ge_two (b : ℕ) : (2 : ℝ) ≤ G10 b := by
  unfold G10; have : (0 : ℝ) ≤ Nat.log 2 b := Nat.cast_nonneg _; linarith

/-- `(2x)^n ≤ x^(2n)` for `x ≥ 2` -/
theorem two_mul_pow_le {x : ℝ} (hx : 2 ≤ x) (n : ℕ) : (2 * x) ^ n ≤ x ^ (2 * n) := by
  rw [mul_pow, two_mul, pow_add]
  exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) hx n) (by positivity)

theorem G10_pow_le {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) : G10 b ^ 1600 ≤ (b : ℝ) := by
  have hc : Nat.clog 2 1600 ≤ 11 := Nat.clog_le_of_le_pow (by norm_num)
  have hthr : 2 ^ (2 * 1600 * (2 * Nat.clog 2 1600 + 3)) ≤ b := by
    generalize Nat.clog 2 1600 = c at hc
    exact two_pow_le_b hk hb (by omega)
  have h := crude_threshold (g := 1600) (by norm_num) hthr
  have hlog : Nat.log 2 b = k := by rw [hb]; exact Nat.log_pow (by norm_num) k
  rw [hlog] at h
  rw [G10_eq hb]
  have hx : (2 : ℝ) ≤ (k : ℝ) + 5 := by
    have : (0 : ℝ) ≤ k := Nat.cast_nonneg _; linarith
  exact (two_mul_pow_le hx 1600).trans h

theorem T10_strictMono {b : ℕ} (hb : 1 ≤ b) : StrictMono (T10 b) := by
  refine strictMono_nat_of_lt_succ fun j => ?_
  unfold T10
  have h0 : 0 < b ^ 3 * 2 ^ j := Nat.mul_pos (pow_pos (by omega) 3) (pow_pos (by norm_num) j)
  have e : b ^ 3 * 2 ^ (j + 1) = 2 * (b ^ 3 * 2 ^ j) := by ring
  have : b ^ 3 * 2 ^ j < b ^ 3 * 2 ^ (j + 1) := by omega
  exact Nat.pow_lt_pow_left this (by norm_num)

theorem hsmall_term {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (j : ℕ) :
    8 * G10 b ^ (2 * (pT b 257 84 1 (T10 b (j + 1)) + sT b (707 + 2) 232 2 (T10 b (j + 1))))
        / (T10 b j : ℝ)
      ≤ 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * (1 / 2 : ℝ) ^ j := by
  have hb' := b_ge hk hb
  have hb2 : 2 ≤ b := by omega
  have hG1 : (1 : ℝ) ≤ G10 b := by have := G10_ge_two b; linarith
  have hab : 2 ^ (2 * 257 + (707 + 2) + 4) ≤ b := two_pow_le_b hk hb (by norm_num)
  have hkG : G10 b ^ (4 * (2 * 84 + 232)) ≤ (b : ℝ) := G10_pow_le hk hb
  have hT1 : 1 ≤ T10 b (j + 1) := by
    unfold T10
    exact Nat.succ_le_of_lt
      (pow_pos (Nat.mul_pos (pow_pos (by omega) 3) (pow_pos (by norm_num) _)) 2)
  have hGn := G_pow_le (a' := 1) (κ₀ := 2) (k := 4) hb2 hG1 hab hkG hT1
  clear hab hkG
  generalize pT b 257 84 1 (T10 b (j + 1)) = p at hGn ⊢
  generalize sT b (707 + 2) 232 2 (T10 b (j + 1)) = s at hGn ⊢
  generalize hn : p + s - (2 * 1 + 2 + 3) = n at hGn
  have hbR : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hTsq : (T10 b (j + 1) : ℝ) = ((b : ℝ) ^ 3 * 2 ^ (j + 1)) ^ 2 := by
    unfold T10; push_cast; ring
  have hGn' : (G10 b ^ n) ^ 2 ≤ (b : ℝ) ^ 3 * 2 ^ (j + 1) := by
    have h4 : ((G10 b ^ n) ^ 2) ^ 2 ≤ ((b : ℝ) ^ 3 * 2 ^ (j + 1)) ^ 2 := by
      rw [← hTsq]
      calc ((G10 b ^ n) ^ 2) ^ 2 = (G10 b ^ n) ^ 4 := by ring
        _ ≤ _ := hGn
    exact (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by norm_num)).1 h4
  have hps : G10 b ^ (2 * (p + s)) ≤ G10 b ^ 14 * (G10 b ^ n) ^ 2 := by
    rw [← pow_mul, ← pow_add]; exact pow_le_pow_right₀ hG1 (by omega)
  have hTj : (T10 b j : ℝ) = (b : ℝ) ^ 6 * 4 ^ j := by
    unfold T10; push_cast
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, ← pow_mul]; ring
  rw [hTj, div_le_iff₀ (by positivity)]
  have hG0 : (0 : ℝ) ≤ G10 b ^ 14 := by positivity
  calc 8 * G10 b ^ (2 * (p + s)) ≤ 8 * (G10 b ^ 14 * ((b : ℝ) ^ 3 * 2 ^ (j + 1))) := by
        gcongr
        exact hps.trans (mul_le_mul_of_nonneg_left hGn' hG0)
    _ = 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * (1 / 2 : ℝ) ^ j * ((b : ℝ) ^ 6 * 4 ^ j) := by
        have e : ∀ u v : ℝ, 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * u * ((b : ℝ) ^ 6 * v)
            = 16 * G10 b ^ 14 * (b : ℝ) ^ 3 * (u * v) := by
          intro u v; field_simp
        have h : (1 / 2 : ℝ) ^ j * 4 ^ j = 2 ^ j := by rw [← mul_pow]; norm_num
        rw [e, h]; ring

/-- `Q_{T₀} ≤ b^506` -/
theorem hQ10 {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) : QT b 257 84 1 (b ^ 6) ≤ b ^ 506 := by
  have h := two_pow_le_b (n := 257) hk hb (by norm_num)
  unfold QT
  calc 2 ^ 257 * b ^ 1 * (b ^ 6) ^ 84 ≤ b * b ^ 1 * (b ^ 6) ^ 84 := by gcongr
    _ = b ^ 506 := by ring

/-- `V_{T₀} ≤ b^1395` -/
theorem hV10 {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) :
    VT b (707 + 2) 232 2 (b ^ 6) ≤ b ^ 1395 := by
  have h := two_pow_le_b (n := 707 + 2 + 1) hk hb (by norm_num)
  unfold VT
  calc 2 ^ (707 + 2 + 1) * b ^ 2 * (b ^ 6) ^ 232 ≤ b * b ^ 2 * (b ^ 6) ^ 232 := by gcongr
    _ = b ^ 1395 := by ring

/-- `p_{T₀} ≤ 1500` -/
theorem hp10 {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) : pT b 257 84 1 (b ^ 6) ≤ 1500 := by
  have hb' := b_ge hk hb
  have hQ := hQ10 hk hb
  unfold pT
  rw [Nat.clog_le_iff_le_pow (by omega)]
  calc 2 * QT b 257 84 1 (b ^ 6) ^ 2 ≤ b * (b ^ 506) ^ 2 := by gcongr; omega
    _ = b ^ 1013 := by ring
    _ ≤ b ^ 1500 := Nat.pow_le_pow_right (by omega) (by norm_num)

/-- `s_{T₀} ≤ 1500` -/
theorem hs10 {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) :
    sT b (707 + 2) 232 2 (b ^ 6) ≤ 1500 := by
  have hb' := b_ge hk hb
  have hV := hV10 hk hb
  have hV0 : 0 < VT b (707 + 2) 232 2 (b ^ 6) := by
    unfold VT
    exact Nat.mul_pos (Nat.mul_pos (by positivity) (pow_pos (by omega) _))
      (pow_pos (pow_pos (by omega) _) _)
  unfold sT
  rw [Nat.clog_le_iff_le_pow (by omega)]
  calc 2 * VT b (707 + 2) 232 2 (b ^ 6) + 1 ≤ b * VT b (707 + 2) 232 2 (b ^ 6) := by
        have := Nat.mul_le_mul_right (VT b (707 + 2) 232 2 (b ^ 6)) (by omega : 3 ≤ b)
        omega
    _ ≤ b * b ^ 1395 := Nat.mul_le_mul_left _ hV
    _ = b ^ 1396 := by ring
    _ ≤ b ^ 1500 := Nat.pow_le_pow_right (by omega) (by norm_num)

theorem hyp10 {b k w₂ w₃ : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    Hyp10 b w₂ w₃ 1500 257 84 707 232 506 1395 (b ^ 6) (G10 b) (T10 b)
      (32 * G10 b ^ 14 / (b : ℝ) ^ 3) := by
  have hb' := b_ge hk hb
  have hb2 : 2 ≤ b := by omega
  refine ⟨by omega, ?_, by omega, by omega, ?_, Nat.one_le_pow _ _ (by omega), hQ10 hk hb,
    hV10 hk hb, by norm_num, ?_, hp10 hk hb, hs10 hk hb, T10_strictMono (by omega), ?_, ?_⟩
  · rw [hb]; exact dvd_pow_self 2 (by omega)
  · unfold G10; have := log_le_G hb2; linarith
  · rw [hb]; exact stabIndex_mono (stabIndex_two_pow k 506) (by norm_num)
  · unfold T10; ring
  · intro J
    calc _ ≤ ∑ j ∈ range J, 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * (1 / 2 : ℝ) ^ j :=
          Finset.sum_le_sum fun j _ => hsmall_term hk hb j
      _ = 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * ∑ j ∈ range J, (1 / 2 : ℝ) ^ j := by
          rw [Finset.mul_sum]
      _ ≤ 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * 2 := by
          gcongr; exact sum_geometric_two_le J
      _ = 32 * G10 b ^ 14 / (b : ℝ) ^ 3 := by ring

/-- the first term of `eta10`: `π·N·B^1395/B^1500 ≤ 1/B^8` for `0 ≤ N ≤ B`, `B ≥ 4` -/
theorem eta_term1 {B N : ℝ} (hB : 4 ≤ B) (hN0 : 0 ≤ N) (hN : N ≤ B) :
    Real.pi * N * B ^ 1395 / B ^ 1500 ≤ 1 / B ^ 8 := by
  have hB0 : 0 < B := by linarith
  have hB1 : 1 ≤ B := by linarith
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  have h1 : Real.pi * N ≤ B * B := by
    have := Real.pi_le_four
    nlinarith [Real.pi_pos]
  calc Real.pi * N * B ^ 1395 * B ^ 8 ≤ B * B * B ^ 1395 * B ^ 8 := by gcongr
    _ = B ^ 1405 := by ring
    _ ≤ B ^ 1500 := pow_le_pow_right₀ hB1 (by norm_num)

theorem eta10_le {b k w : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (hw : w ≤ b) (hw3 : b ≤ 3 * w) :
    eta10 b w 1500 506 1395 ≤ 3 / (b : ℝ) ^ 8 := by
  have hb' := b_ge hk hb
  -- the number of blocks
  have hnb : 17 * (8 * k) ≤ (w - 2 * 1500) / (506 + 2) := by
    have hk20 : 4 * (k - 20) ≤ 2 ^ (k - 20) := four_mul_le_two_pow (by omega)
    have hsplit : 2 ^ k = 2 ^ 20 * 2 ^ (k - 20) := by rw [← pow_add]; congr 1; omega
    have h20 : (2 : ℕ) ^ 20 = 1048576 := by norm_num
    rw [Nat.le_div_iff_mul_le (by norm_num)]
    rw [hb, hsplit, h20] at hw3
    generalize 2 ^ (k - 20) = X at hk20 hw3
    omega
  have hbR4 : (4 : ℝ) ≤ b := by exact_mod_cast (by omega : 4 ≤ b)
  have hNb : (((w - 2 * 1500 : ℕ)) : ℝ) ≤ b := by exact_mod_cast (by omega : w - 2 * 1500 ≤ b)
  have t1 := eta_term1 hbR4 (Nat.cast_nonneg _) hNb
  have hbR : (b : ℝ) = 2 ^ k := by rw [hb]; push_cast; ring
  have t2 : (24 / 25 : ℝ) ^ ((w - 2 * 1500) / (506 + 2)) ≤ 1 / (b : ℝ) ^ 8 := by
    calc (24 / 25 : ℝ) ^ ((w - 2 * 1500) / (506 + 2)) ≤ (24 / 25 : ℝ) ^ (17 * (8 * k)) :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) hnb
      _ = ((24 / 25 : ℝ) ^ 17) ^ (8 * k) := pow_mul _ _ _
      _ ≤ (1 / 2 : ℝ) ^ (8 * k) := pow_le_pow_left₀ (by norm_num) rho_pow _
      _ = 1 / (b : ℝ) ^ 8 := by
          rw [hbR, one_div_pow, ← pow_mul, mul_comm k 8]
  unfold eta10
  have e3 : (3 : ℝ) / (b : ℝ) ^ 8 = 1 / (b : ℝ) ^ 8 + 2 * (1 / (b : ℝ) ^ 8) := by ring
  rw [e3]
  exact add_le_add t1 (mul_le_mul_of_nonneg_left t2 (by norm_num))

/-- `E_small ≤ 1/(2b²)` ⟸ `64 G^14 ≤ b` -/
theorem esmall_le {B G : ℝ} (hB : 0 < B) (hG : 2 ≤ G) (hGB : G ^ 1600 ≤ B) :
    32 * G ^ 14 / B ^ 3 ≤ 1 / (2 * B ^ 2) := by
  have hG1 : 1 ≤ G := by linarith
  have h64 : 64 * G ^ 14 ≤ B := by
    calc 64 * G ^ 14 = 2 ^ 6 * G ^ 14 := by norm_num
      _ ≤ G ^ 6 * G ^ 14 := by gcongr
      _ = G ^ 20 := by ring
      _ ≤ G ^ 1600 := pow_le_pow_right₀ hG1 (by norm_num)
      _ ≤ B := hGB
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  calc 32 * G ^ 14 * (2 * B ^ 2) = 64 * G ^ 14 * B ^ 2 := by ring
    _ ≤ B * B ^ 2 := by gcongr
    _ = 1 * B ^ 3 := by ring

/-- the last step of `eadd10` in real numbers -/
theorem eadd_final10 {B : ℝ} (hB : 8 ≤ B) : 1 / (2 * B ^ 2) + 4 * B ^ 4 * (6 / B ^ 8) ≤ 1 / B ^ 2 := by
  have hB0 : 0 < B := by linarith
  have e : 1 / (2 * B ^ 2) + 4 * B ^ 4 * (6 / B ^ 8) = (B ^ 2 + 48) / (2 * B ^ 2 * B ^ 2) := by
    field_simp; ring
  rw [e, div_le_div_iff₀ (by positivity) (by positivity)]
  have h48 : 48 ≤ B ^ 2 := by nlinarith
  have := mul_le_mul_of_nonneg_right h48 (sq_nonneg B)
  linarith

theorem eadd10 {b k w₂ w₃ : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (hw : w₂ + w₃ = b)
    (hw2 : b ≤ 3 * w₂) (hw3 : b ≤ 3 * w₃) :
    32 * G10 b ^ 14 / (b : ℝ) ^ 3 + Ebig10 b w₂ w₃ 1500 257 84 707 232 506 1395 (b ^ 6) (G10 b)
      ≤ 1 / (b : ℝ) ^ 2 := by
  have hb' := b_ge hk hb
  have hG2 := G10_ge_two b
  have hG1 : (1 : ℝ) ≤ G10 b := by linarith
  have hGB := G10_pow_le hk hb
  have hp := hp10 hk hb
  have hs := hs10 hk hb
  have he2 := eta10_le hk hb (by omega : w₂ ≤ b) hw2
  have he3 := eta10_le hk hb (by omega : w₃ ≤ b) hw3
  have he0 : 0 ≤ eta10 b w₂ 1500 506 1395 + eta10 b w₃ 1500 506 1395 := by
    unfold eta10; positivity
  have hbR : (8 : ℝ) ≤ b := by exact_mod_cast (by omega : 8 ≤ b)
  unfold Ebig10
  generalize pT b 257 84 1 (b ^ 6) = p at hp ⊢
  generalize sT b (707 + 2) 232 2 (b ^ 6) = s at hs ⊢
  generalize eta10 b w₂ 1500 506 1395 = e₂ at he2 he0 ⊢
  generalize eta10 b w₃ 1500 506 1395 = e₃ at he3 he0 ⊢
  generalize G10 b = G at hG2 hG1 hGB ⊢
  generalize (b : ℝ) = B at hGB he2 he3 hbR ⊢
  clear hb hk hw hw2 hw3 hb'
  have hB0 : 0 < B := by linarith
  have hW : G ^ (2 * (p + s)) ≤ B ^ 4 := by
    calc G ^ (2 * (p + s)) ≤ G ^ (1600 * 4) := pow_le_pow_right₀ hG1 (by omega)
      _ = (G ^ 1600) ^ 4 := pow_mul _ _ _
      _ ≤ B ^ 4 := pow_le_pow_left₀ (by positivity) hGB 4
  have hEb : 4 * G ^ (2 * (p + s)) * (e₂ + e₃) ≤ 4 * B ^ 4 * (6 / B ^ 8) := by
    have h6 : e₂ + e₃ ≤ 6 / B ^ 8 := by
      have : (6 : ℝ) / B ^ 8 = 3 / B ^ 8 + 3 / B ^ 8 := by ring
      rw [this]; exact add_le_add he2 he3
    exact mul_le_mul (by gcongr) h6 he0 (by positivity)
  have hEs := esmall_le hB0 hG2 hGB
  have hfin := eadd_final10 hbR
  linarith

end Conj10
