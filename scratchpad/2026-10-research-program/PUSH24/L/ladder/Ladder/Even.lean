import Conj10

/-!
# Ladder.Even: L1: `conj10` for every even base (E1)

Milestone M1 (complete): every statement of BLUEPRINT-L §6.1 proved, as `Conj10.Params`/`Conj10.Main`
with `hB : 2 ^ 80000 ≤ b` and `D = DE b`. Two auxiliary lemmas `DE_lin`, `DE_quad` (the size facts in
terms of `L = Nat.log 2 b`). `2 ^ 80000` is never evaluated; `hB` is cleared before arithmetic.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

/-- the edge size for a general base: the core's stabilisation index for `K₁ = 506` -/
def DE (b : ℕ) : ℕ := 506 * (Nat.log 2 b + 1)

theorem two_pow_le_bE {b n : ℕ} (hB : 2 ^ 80000 ≤ b) (hn : n ≤ 80000) : 2 ^ n ≤ b :=
  (Nat.pow_le_pow_right (by norm_num) hn).trans hB

theorem b_geE {b : ℕ} (hB : 2 ^ 80000 ≤ b) : 67108864 ≤ b := by
  have h := two_pow_le_bE (n := 26) hB (by norm_num)
  have : (2 : ℕ) ^ 26 = 67108864 := by norm_num
  omega

theorem log_geE {b : ℕ} (hB : 2 ^ 80000 ≤ b) : 80000 ≤ Nat.log 2 b :=
  Nat.le_log_of_pow_le (by norm_num) hB

theorem b_lt_two_pow (b : ℕ) : b < 2 ^ (Nat.log 2 b + 1) :=
  Nat.lt_pow_succ_log_self (by norm_num) b

theorem G10_pow_leE {b : ℕ} (hB : 2 ^ 80000 ≤ b) : G10 b ^ 1600 ≤ (b : ℝ) := by
  have hc : Nat.clog 2 1600 ≤ 11 := Nat.clog_le_of_le_pow (by norm_num)
  have hthr : 2 ^ (2 * 1600 * (2 * Nat.clog 2 1600 + 3)) ≤ b := by
    generalize Nat.clog 2 1600 = c at hc
    exact two_pow_le_bE hB (by omega)
  have h := crude_threshold (g := 1600) (by norm_num) hthr
  clear hthr hB
  unfold G10
  have hx : (2 : ℝ) ≤ (Nat.log 2 b : ℝ) + 5 := by
    have : (0 : ℝ) ≤ Nat.log 2 b := Nat.cast_nonneg _
    linarith
  exact (two_mul_pow_le hx 1600).trans h

theorem hsmall_termE {b : ℕ} (hB : 2 ^ 80000 ≤ b) (j : ℕ) :
    8 * G10 b ^ (2 * (pT b 257 84 1 (T10 b (j + 1)) + sT b (707 + 2) 232 2 (T10 b (j + 1))))
        / (T10 b j : ℝ)
      ≤ 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * (1 / 2 : ℝ) ^ j := by
  have hb' := b_geE hB
  have hab : 2 ^ (2 * 257 + (707 + 2) + 4) ≤ b := two_pow_le_bE hB (by norm_num)
  have hkG : G10 b ^ (4 * (2 * 84 + 232)) ≤ (b : ℝ) := G10_pow_leE hB
  clear hB
  have hb2 : 2 ≤ b := by omega
  have hG1 : (1 : ℝ) ≤ G10 b := by have := G10_ge_two b; linarith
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

theorem hQ10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : QT b 257 84 1 (b ^ 6) ≤ b ^ 506 := by
  have h := two_pow_le_bE (n := 257) hB (by norm_num)
  clear hB
  unfold QT
  calc 2 ^ 257 * b ^ 1 * (b ^ 6) ^ 84 ≤ b * b ^ 1 * (b ^ 6) ^ 84 := by gcongr
    _ = b ^ 506 := by ring

theorem hV10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : VT b (707 + 2) 232 2 (b ^ 6) ≤ b ^ 1395 := by
  have h := two_pow_le_bE (n := 707 + 2 + 1) hB (by norm_num)
  clear hB
  unfold VT
  calc 2 ^ (707 + 2 + 1) * b ^ 2 * (b ^ 6) ^ 232 ≤ b * b ^ 2 * (b ^ 6) ^ 232 := by gcongr
    _ = b ^ 1395 := by ring

theorem hp10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : pT b 257 84 1 (b ^ 6) ≤ 1500 := by
  have hb' := b_geE hB
  have hQ := hQ10E hB
  clear hB
  unfold pT
  rw [Nat.clog_le_iff_le_pow (by omega)]
  calc 2 * QT b 257 84 1 (b ^ 6) ^ 2 ≤ b * (b ^ 506) ^ 2 := by gcongr; omega
    _ = b ^ 1013 := by ring
    _ ≤ b ^ 1500 := Nat.pow_le_pow_right (by omega) (by norm_num)

theorem hs10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : sT b (707 + 2) 232 2 (b ^ 6) ≤ 1500 := by
  have hb' := b_geE hB
  have hV := hV10E hB
  clear hB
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

set_option maxRecDepth 20000 in
/-- (ii), (iii) of `DE_facts` for `L ≥ 80000`, `2^L ≤ b` (linear, after `2^L = 2^20·2^(L-20)`) -/
theorem DE_lin {b L : ℕ} (hL : 80000 ≤ L) (hpow : 2 ^ L ≤ b) :
    6 * (506 * (L + 1)) ≤ b ∧
      3 * (508 * (136 * (L + 1) + 1) + 2 * (506 * (L + 1))) ≤ b := by
  have hk20 : 4 * (L - 20) ≤ 2 ^ (L - 20) := four_mul_le_two_pow (by omega)
  have hsplit : 2 ^ L = 2 ^ 20 * 2 ^ (L - 20) := by rw [← pow_add]; congr 1; omega
  have h20 : (2 : ℕ) ^ 20 = 1048576 := by norm_num
  rw [hsplit, h20] at hpow
  generalize 2 ^ (L - 20) = X at hk20 hpow
  constructor <;> omega

set_option maxRecDepth 20000 in
/-- (iv) of `DE_facts` for `L ≥ 80000`, `2^L ≤ b` -/
theorem DE_quad {b L : ℕ} (hL : 80000 ≤ L) (hpow : 2 ^ L ≤ b) :
    2 * (2 * (2 * (506 * (L + 1))) ^ 2 + 2 * (506 * (L + 1))) ≤ b := by
  obtain ⟨k, hk⟩ : ∃ k, k = (L - 40) / 2 := ⟨_, rfl⟩
  have hk4 : 4 * k ≤ 2 ^ k := four_mul_le_two_pow (by omega)
  have hsplit : 2 ^ L = 2 ^ 40 * 2 ^ (L - 40 - 2 * k) * (2 ^ k) ^ 2 := by
    rw [← pow_mul, ← pow_add, ← pow_add]; congr 1; omega
  have h40 : (2 : ℕ) ^ 40 = 1099511627776 := by norm_num
  have hrest : 1 ≤ 2 ^ (L - 40 - 2 * k) := Nat.one_le_two_pow
  rw [hsplit, h40] at hpow
  have hY : L + 1 ≤ 3 * k := by omega
  have hY2 : (L + 1) ^ 2 ≤ 9 * k ^ 2 := by
    calc (L + 1) ^ 2 ≤ (3 * k) ^ 2 := Nat.pow_le_pow_left hY 2
      _ = 9 * k ^ 2 := by ring
  have hk2 : 16 * k ^ 2 ≤ (2 ^ k) ^ 2 := by
    calc 16 * k ^ 2 = (4 * k) ^ 2 := by ring
      _ ≤ (2 ^ k) ^ 2 := Nat.pow_le_pow_left hk4 2
  have hY1 : L + 1 ≤ (L + 1) ^ 2 := by nlinarith
  have hP : 1099511627776 * (2 ^ k) ^ 2 ≤ b := by
    calc 1099511627776 * (2 ^ k) ^ 2 = 1099511627776 * 1 * (2 ^ k) ^ 2 := by ring
      _ ≤ 1099511627776 * 2 ^ (L - 40 - 2 * k) * (2 ^ k) ^ 2 := by gcongr
      _ ≤ b := hpow
  have e : 2 * (2 * (2 * (506 * (L + 1))) ^ 2 + 2 * (506 * (L + 1)))
      = 4096576 * (L + 1) ^ 2 + 2024 * (L + 1) := by ring
  rw [e]
  clear hpow hsplit hrest e
  generalize (2 ^ k) ^ 2 = Q at hk2 hP
  generalize (L + 1) ^ 2 = Z at hY2 hY1 ⊢
  generalize k ^ 2 = K at hY2 hk2
  omega

set_option maxRecDepth 20000 in
/-- the three size facts about `DE b` -/
theorem DE_facts {b : ℕ} (hB : 2 ^ 80000 ≤ b) :
    1500 ≤ DE b ∧ 6 * DE b ≤ b ∧
      3 * (508 * (136 * (Nat.log 2 b + 1) + 1) + 2 * DE b) ≤ b ∧
      2 * (2 * (2 * DE b) ^ 2 + 2 * DE b) ≤ b := by
  have hL := log_geE hB
  have hb0 : b ≠ 0 := by have := b_geE hB; omega
  have hpow : 2 ^ Nat.log 2 b ≤ b := Nat.pow_log_le_self 2 hb0
  clear hB
  unfold DE
  generalize Nat.log 2 b = L at hL hpow ⊢
  obtain ⟨h2, h3⟩ := DE_lin hL hpow
  exact ⟨by omega, h2, h3, DE_quad hL hpow⟩

theorem hyp10E {b w₂ w₃ : ℕ} (hB : 2 ^ 80000 ≤ b) (he : 2 ∣ b) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    Hyp10 b w₂ w₃ (DE b) 257 84 707 232 506 1395 (b ^ 6) (G10 b) (T10 b)
      (32 * G10 b ^ 14 / (b : ℝ) ^ 3) := by
  have hb' := b_geE hB
  obtain ⟨hD1, hD6, -, -⟩ := DE_facts hB
  have hQ := hQ10E hB
  have hV := hV10E hB
  have hp := hp10E hB
  have hs := hs10E hB
  have hsm := fun j => hsmall_termE hB j
  clear hB
  have hb2 : 2 ≤ b := by omega
  refine ⟨by omega, he, by omega, by omega, ?_, Nat.one_le_pow _ _ (by omega), hQ,
    hV, by omega, ?_, hp.trans hD1, hs.trans hD1, T10_strictMono (by omega), ?_, ?_⟩
  · unfold G10; have := log_le_G hb2; linarith
  · exact stabIndex_log hb2 506
  · unfold T10; ring
  · intro J
    calc _ ≤ ∑ j ∈ range J, 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * (1 / 2 : ℝ) ^ j :=
          Finset.sum_le_sum fun j _ => hsm j
      _ = 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * ∑ j ∈ range J, (1 / 2 : ℝ) ^ j := by
          rw [Finset.mul_sum]
      _ ≤ 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * 2 := by
          gcongr; exact sum_geometric_two_le J
      _ = 32 * G10 b ^ 14 / (b : ℝ) ^ 3 := by ring

theorem eta_term1E {B N : ℝ} {D : ℕ} (hB : 4 ≤ B) (hN0 : 0 ≤ N) (hN : N ≤ B) (hD : 1500 ≤ D) :
    Real.pi * N * B ^ 1395 / B ^ D ≤ 1 / B ^ 8 := by
  have hB1 : 1 ≤ B := by linarith
  refine le_trans ?_ (eta_term1 hB hN0 hN)
  exact div_le_div_of_nonneg_left (by positivity) (by positivity) (pow_le_pow_right₀ hB1 hD)

theorem eta10_leE {b w : ℕ} (hB : 2 ^ 80000 ≤ b) (hw : w ≤ b) (hw3 : b ≤ 3 * w) :
    eta10 b w (DE b) 506 1395 ≤ 3 / (b : ℝ) ^ 8 := by
  have hb' := b_geE hB
  obtain ⟨hD1, -, hD3, -⟩ := DE_facts hB
  clear hB
  have hlt := b_lt_two_pow b
  -- the number of blocks
  have hnb : 17 * (8 * (Nat.log 2 b + 1)) ≤ (w - 2 * DE b) / (506 + 2) := by
    rw [Nat.le_div_iff_mul_le (by norm_num)]
    omega
  have hbR4 : (4 : ℝ) ≤ b := by exact_mod_cast (by omega : 4 ≤ b)
  have hNb : (((w - 2 * DE b : ℕ)) : ℝ) ≤ b := by exact_mod_cast (by omega : w - 2 * DE b ≤ b)
  have t1 := eta_term1E hbR4 (Nat.cast_nonneg _) hNb hD1
  have hltR : (b : ℝ) ^ 8 ≤ ((2 : ℝ) ^ (Nat.log 2 b + 1)) ^ 8 := by
    have : (b : ℝ) ≤ (2 : ℝ) ^ (Nat.log 2 b + 1) := by exact_mod_cast hlt.le
    exact pow_le_pow_left₀ (Nat.cast_nonneg _) this 8
  have hb8 : (0 : ℝ) < (b : ℝ) ^ 8 := by positivity
  have t2 : (24 / 25 : ℝ) ^ ((w - 2 * DE b) / (506 + 2)) ≤ 1 / (b : ℝ) ^ 8 := by
    calc (24 / 25 : ℝ) ^ ((w - 2 * DE b) / (506 + 2))
          ≤ (24 / 25 : ℝ) ^ (17 * (8 * (Nat.log 2 b + 1))) :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) hnb
      _ = ((24 / 25 : ℝ) ^ 17) ^ (8 * (Nat.log 2 b + 1)) := pow_mul _ _ _
      _ ≤ (1 / 2 : ℝ) ^ (8 * (Nat.log 2 b + 1)) := pow_le_pow_left₀ (by norm_num) rho_pow _
      _ = 1 / ((2 : ℝ) ^ (Nat.log 2 b + 1)) ^ 8 := by
          rw [one_div_pow, ← pow_mul, mul_comm 8]
      _ ≤ 1 / (b : ℝ) ^ 8 := one_div_le_one_div_of_le hb8 hltR
  unfold eta10
  have e3 : (3 : ℝ) / (b : ℝ) ^ 8 = 1 / (b : ℝ) ^ 8 + 2 * (1 / (b : ℝ) ^ 8) := by ring
  rw [e3]
  exact add_le_add t1 (mul_le_mul_of_nonneg_left t2 (by norm_num))

theorem eadd10E {b w₂ w₃ : ℕ} (hB : 2 ^ 80000 ≤ b) (hw : w₂ + w₃ = b) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    32 * G10 b ^ 14 / (b : ℝ) ^ 3
        + Ebig10 b w₂ w₃ (DE b) 257 84 707 232 506 1395 (b ^ 6) (G10 b)
      ≤ 1 / (b : ℝ) ^ 2 := by
  have hb' := b_geE hB
  have hG2 := G10_ge_two b
  have hG1 : (1 : ℝ) ≤ G10 b := by linarith
  have hGB := G10_pow_leE hB
  have hp := hp10E hB
  have hs := hs10E hB
  have he2 := eta10_leE hB (by omega : w₂ ≤ b) hw2
  have he3 := eta10_leE hB (by omega : w₃ ≤ b) hw3
  clear hB
  have he0 : 0 ≤ eta10 b w₂ (DE b) 506 1395 + eta10 b w₃ (DE b) 506 1395 := by
    unfold eta10; positivity
  have hbR : (8 : ℝ) ≤ b := by exact_mod_cast (by omega : 8 ≤ b)
  unfold Ebig10
  generalize pT b 257 84 1 (b ^ 6) = p at hp ⊢
  generalize sT b (707 + 2) 232 2 (b ^ 6) = s at hs ⊢
  generalize eta10 b w₂ (DE b) 506 1395 = e₂ at he2 he0 ⊢
  generalize eta10 b w₃ (DE b) 506 1395 = e₃ at he3 he0 ⊢
  generalize G10 b = G at hG2 hG1 hGB ⊢
  generalize (b : ℝ) = B at hGB he2 he3 hbR ⊢
  clear hw hw2 hw3 hb'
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

theorem qmod_lowerE {b w₂ w₃ N₁ M : ℕ} (hB : 2 ^ 80000 ≤ b) (he : 2 ∣ b) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (4 * Real.sqrt b)
      ≤ qmod10 b w₂ w₃ (DE b) N₁ M (b / 2) := by
  obtain ⟨hD1, hD6, -, hD4⟩ := DE_facts hB
  clear hB
  have hS1 : 1 ≤ (2 * DE b) ^ 2 := Nat.one_le_pow _ _ (by omega)
  have hSedge := fun t => Sedge_le b w₂ w₃ (DE b) N₁ t
  generalize DE b = D at hD1 hD6 hD4 hS1 hSedge ⊢
  obtain ⟨m, hm⟩ : ∃ m, m = b / 2 - 2 * D := ⟨_, rfl⟩
  have hN : b - 4 * D = 2 * m := by omega
  obtain ⟨S, hSdef⟩ : ∃ S, S = (2 * D) ^ 2 := ⟨_, rfl⟩
  rw [← hSdef] at hD4 hS1
  have hSD : D ≤ S := by rw [hSdef]; nlinarith
  have h8 : 8 * D ≤ b := by omega
  have hd' : 2 * S ≤ m := by omega
  have hm1 : 1 ≤ m := by omega
  have hd : 2 * (2 * D) ^ 2 ≤ m := hSdef ▸ hd'
  have hmb : (m : ℝ) ≤ b := by exact_mod_cast (by omega : m ≤ b)
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm1
  have hsqm : Real.sqrt m ≤ Real.sqrt b := Real.sqrt_le_sqrt hmb
  have hsqm0 : 0 < Real.sqrt m := Real.sqrt_pos.2 hm0
  have key : ∀ t ∈ (range M).filter (Cong b N₁), 1 / (4 * Real.sqrt b) ≤
      (if Sedge b w₂ w₃ D N₁ t ≤ b / 2 then
        ((b - 4 * D).choose (b / 2 - Sedge b w₂ w₃ D N₁ t) : ℝ) / 2 ^ (b - 4 * D)
        else 0) := by
    intro t _
    have hs := hSedge t
    have hif : Sedge b w₂ w₃ D N₁ t ≤ b / 2 := by omega
    simp only [hif, ↓reduceIte]
    rw [hN]
    have hc := choose_near_central (m := m) (x := b / 2 - Sedge b w₂ w₃ D N₁ t) (d := 2 * D)
      hm1 hd (by omega) (by omega)
    have h4 : (2 : ℝ) ^ (2 * m) = 4 ^ m := by rw [pow_mul]; norm_num
    rw [h4, le_div_iff₀ (by positivity)]
    calc 1 / (4 * Real.sqrt b) * 4 ^ m ≤ 1 / (4 * Real.sqrt m) * 4 ^ m := by gcongr
      _ = (4 : ℝ) ^ m / (4 * Real.sqrt m) := by ring
      _ ≤ _ := hc
  unfold qmod10
  calc (((range M).filter (Cong b N₁)).card : ℝ) / (4 * Real.sqrt b)
      = ∑ t ∈ (range M).filter (Cong b N₁), 1 / (4 * Real.sqrt b) := by
        rw [Finset.sum_const, nsmul_eq_mul]; ring
    _ ≤ _ := Finset.sum_le_sum key

/-- **L1 in convenient terms** -/
theorem main10_even {b w₂ w₃ N₁ M : ℕ} (hB : 2 ^ 80000 ≤ b) (he : 2 ∣ b)
    (S : Setup b w₂ w₃ N₁ M) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt b)
      ≤ (((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = b / 2)).card : ℝ) := by
  have hb' := b_geE hB
  have hbR : (256 : ℝ) ≤ b := by
    have : (256 : ℕ) ≤ b := by omega
    exact_mod_cast this
  have H := hyp10E hB he S.hw2 S.hw3
  have hE := eadd10E hB S.hw S.hw2 S.hw3
  have h4D : 4 * DE b ≤ b := by have := H.hw2; have := H.hw3; have := S.hw; omega
  have hcmp : ∀ θ : ℝ, ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ (DE b) N₁ M θ‖
      ≤ M * (1 / (b : ℝ) ^ 2) :=
    fun θ => (chi_compare invTwo H S θ).trans (mul_le_mul_of_nonneg_left hE (Nat.cast_nonneg _))
  have hinv := inversion10 S.hw h4D _ hcmp (b / 2) (Nat.div_le_self _ _)
  have hq := qmod_lowerE (w₂ := w₂) (w₃ := w₃) (N₁ := N₁) (M := M) hB he
  have hA := card_cong_lower (by omega : 64 ≤ b) S
  exact final_arith hbR (Nat.cast_nonneg _) hinv hq hA

/-- **L1 through his definitions**: `conj10` with `powTwoFamily` replaced by the even bases with
`b mod 5 ≠ 1` -/
theorem conj10_even : ∃ c : ℝ, 0 < c ∧ ∃ B : ℕ, ∀ b : ℕ, 2 ∣ b → b % 5 ≠ 1 → B ≤ b →
    c * (Niceness.A b).card / Real.sqrt b
      ≤ ((Niceness.A b).filter (fun n => Niceness.lowHalfCount b n = b / 2)).card := by
  refine ⟨1 / 8, by norm_num, 2 ^ 80000, ?_⟩
  intro b he h5 hB
  have hb' := b_geE hB
  have hb64 : 64 ≤ b := by omega
  have hb2 : 2 ≤ b := by omega
  obtain ⟨N₁, M, S, hI, hlen⟩ := I_structure hb64 h5
  have hIeq : Niceness.I b = Ico N₁ (N₁ + M) := by
    ext n; rw [hI, Finset.mem_Ico]
  have hA : Niceness.A b = (Ico N₁ (N₁ + M)).filter (fun n => (b - 1) ∣ n ^ 2 + n ^ 3) := by
    show (Niceness.I b).filter (Niceness.DigitSumOK b 2 3) = _
    rw [hIeq]
    exact Finset.filter_congr fun n _ => digitSumOK_iff hb2 he
  have hcardA : (Niceness.A b).card = ((range M).filter (Cong b N₁)).card := by
    rw [hA, card_filter_shift]; rfl
  have hcardG : ((Niceness.A b).filter (fun n => Niceness.lowHalfCount b n = b / 2)).card
      = ((range M).filter (fun t => Cong b N₁ t ∧
          Scnt b ((2 * b + 3) / 5) (b - (2 * b + 3) / 5) N₁ t = b / 2)).card := by
    rw [hA, Finset.filter_filter, card_filter_shift]
    congr 1
    refine Finset.filter_congr fun t ht => ?_
    obtain ⟨h2, h3⟩ := hlen t (Finset.mem_range.1 ht)
    rw [lowHalfCount_eq hb2 h2 h3]
    rfl
  rw [hcardA, hcardG]
  have hmain := main10_even hB he S
  have hsq : 0 < Real.sqrt (b : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast (by omega : 0 < b))
  calc 1 / 8 * (((range M).filter (Cong b N₁)).card : ℝ) / Real.sqrt (b : ℝ)
      = (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt (b : ℝ)) := by
        field_simp
    _ ≤ _ := hmain

end Ladder
