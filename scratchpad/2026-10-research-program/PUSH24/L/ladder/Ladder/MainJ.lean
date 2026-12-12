import Ladder.ParamsJ
import Ladder.CountJ
import Ladder.Multi
import Conj10.Main

/-!
# Ladder.MainJ: the end and Theorem J (J8)

Skeleton S0 (BLUEPRINT-L §2.2, §6). Statements as in the blueprint; `sorry` where not yet proved.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

theorem side_aux {m x b : ℕ} (hm : 2 ≤ m) (hx : 1 ≤ x) (h : 4 * m * x ^ 2 ≤ b) :
    m * x ≤ b ∧ m * x ^ 2 ≤ b ∧ 2 ≤ m * x ^ 2 ∧ 2 * m * x ^ 2 ≤ b := by
  have h1 : x ≤ x ^ 2 := by nlinarith
  have h2 : m * x ≤ m * x ^ 2 := Nat.mul_le_mul_left m h1
  have h3 : 1 ≤ x ^ 2 := Nat.one_le_pow 2 x hx
  have h4 : m * 1 ≤ m * x ^ 2 := Nat.mul_le_mul_left m h3
  have h5 : 4 * m * x ^ 2 = 4 * (m * x ^ 2) := by ring
  have h6 : 2 * m * x ^ 2 = 2 * (m * x ^ 2) := by ring
  rw [h5] at h
  rw [h6]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

theorem final_arithJ {A C q M b P κ : ℝ} {m : ℕ} (hb : 2 ≤ b) (hA0 : 0 ≤ A) (hP0 : 0 ≤ P)
    (hκ : 2 / b ≤ κ) (hκ1 : κ ≤ 1)
    (hinv : |C - q| ≤ M * (1 / b ^ (m + 2))) (hA : M ≤ 2 * b * A)
    (hq1 : A * P * (1 - κ) ≤ q) (hq2 : q * (1 - κ / 2) ≤ A * P) (hP : 1 / b ^ m ≤ P) :
    |C - A * P| ≤ 2 * κ * (A * P) := by
  have hb0 : (0 : ℝ) < b := by linarith
  have hκ0 : 0 ≤ κ := le_trans (by positivity) hκ
  have hAP : 0 ≤ A * P := mul_nonneg hA0 hP0
  have hpow : M * (1 / b ^ (m + 2)) ≤ κ * (A * P) := by
    have h1 : M * (1 / b ^ (m + 2)) ≤ 2 * b * A * (1 / b ^ (m + 2)) :=
      mul_le_mul_of_nonneg_right hA (by positivity)
    have h2 : 2 * b * A * (1 / b ^ (m + 2)) = (2 / b) * (A * (1 / b ^ m)) := by
      rw [pow_add]; field_simp
    have h3 : (2 / b) * (A * (1 / b ^ m)) ≤ κ * (A * P) :=
      mul_le_mul hκ (mul_le_mul_of_nonneg_left hP hA0) (by positivity) hκ0
    linarith
  have hC := abs_le.1 hinv
  have hq3 : q ≤ A * P * (1 + κ) := by
    have h4 : 0 < 1 - κ / 2 := by linarith
    have h5 : A * P ≤ A * P * (1 + κ) * (1 - κ / 2) := by
      have e : A * P * (1 + κ) * (1 - κ / 2) - A * P = A * P * (κ * (1 - κ) / 2) := by ring
      have h6 : 0 ≤ A * P * (κ * (1 - κ) / 2) :=
        mul_nonneg hAP (by have : 0 ≤ κ * (1 - κ) := mul_nonneg hκ0 (by linarith); linarith)
      linarith
    exact le_of_mul_le_mul_right (hq2.trans h5) h4
  have e1 : A * P * (1 - κ) = A * P - κ * (A * P) := by ring
  have e2 : A * P * (1 + κ) = A * P + κ * (A * P) := by ring
  rw [e1] at hq1
  rw [e2] at hq3
  rw [abs_le]
  constructor <;> linarith

theorem qmodJ_bounds {b m w₂ w₃ D N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b) (hb : 0 < b)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (hD : 2 * m * (4 * D) ^ 2 ≤ b) :
    ((range M).filter (Cong b N₁)).card * Mcen b m * (1 - ((m * (4 * D) ^ 2 : ℕ) : ℝ) / b)
        ≤ qmodJ b m w₂ w₃ D N₁ M ∧
      qmodJ b m w₂ w₃ D N₁ M * (1 - ((m * (4 * D) ^ 2 : ℕ) : ℝ) / b / 2)
        ≤ ((range M).filter (Cong b N₁)).card * Mcen b m := by
  have hmE : m * (4 * D) ≤ b := by
    have h1 : 4 * D ≤ (4 * D) ^ 2 := Nat.le_self_pow (by norm_num) _
    have h2 : m * (4 * D) ≤ m * (4 * D) ^ 2 := Nat.mul_le_mul_left m h1
    have h3 : 2 * m * (4 * D) ^ 2 = 2 * (m * (4 * D) ^ 2) := by ring
    omega
  have hs := fun t => mult_shift (by omega : 1 ≤ m) hmb hb (Nedge b m w₂ w₃ D N₁ t)
    (sum_Nedge hmb hb h2 h3) hmE
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb
  have hmR : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hk : ((4 * D) ^ 2 : ℕ) / (b : ℝ) ≤ ((m * (4 * D) ^ 2 : ℕ) : ℝ) / b / 2 := by
    rw [div_div, div_le_div_iff₀ hbR (by positivity)]
    push_cast
    have : (0 : ℝ) ≤ (4 * (D : ℝ)) ^ 2 * b := by positivity
    nlinarith
  constructor
  · unfold qmodJ
    calc (((range M).filter (Cong b N₁)).card : ℝ) * Mcen b m
          * (1 - ((m * (4 * D) ^ 2 : ℕ) : ℝ) / b)
        = ∑ t ∈ (range M).filter (Cong b N₁),
            Mcen b m * (1 - ((m * (4 * D) ^ 2 : ℕ) : ℝ) / b) := by
          rw [Finset.sum_const, nsmul_eq_mul]; ring
      _ ≤ _ := Finset.sum_le_sum fun t _ => (hs t).1
  · unfold qmodJ
    rw [Finset.sum_mul]
    calc _ ≤ ∑ t ∈ (range M).filter (Cong b N₁), Mcen b m := by
          refine Finset.sum_le_sum fun t _ => ?_
          refine le_trans ?_ (hs t).2
          refine mul_le_mul_of_nonneg_left (by linarith) ?_
          positivity
      _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]

/-- the last step of the headline in real numbers -/
theorem lower_arith {A C P κ c s : ℝ} (hA0 : 0 ≤ A) (hP0 : 0 ≤ P) (hκ : κ ≤ 1 / 4)
    (h : |C - A * P| ≤ 2 * κ * (A * P)) (hP : c / s ≤ P) :
    A * (c / 2) / s ≤ C := by
  have h1 := (abs_le.1 h).1
  have hAP : 0 ≤ A * P := mul_nonneg hA0 hP0
  have h2 : A * P / 2 ≤ C := by nlinarith
  have h3 : A * (c / 2) / s = A * (c / s) / 2 := by ring
  rw [h3]
  have h4 : A * (c / s) ≤ A * P := mul_le_mul_of_nonneg_left hP hA0
  linarith

/-- every count of digits of a `Nat.digits` list as a sum over positions (the general form of
`Conj10.countP_digits`) -/
theorem countP_digits_gen {b : ℕ} (hb : 2 ≤ b) (p : ℕ → Bool) (N : ℕ) :
    (Nat.digits b N).countP p
      = ∑ i ∈ range (Niceness.len b N), if p (digit b i N) then 1 else 0 := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp [Niceness.len]
    · have hd := Nat.digits_def' (by omega : 1 < b) hN
      have ih' := ih (N / b) (Nat.div_lt_self hN (by omega))
      unfold Niceness.len at ih' ⊢
      rw [hd, List.countP_cons, List.length_cons, ih', Finset.sum_range_succ']
      simp only [digit_succ]
      have h0 : digit b 0 N = N % b := by simp [digit]
      rw [h0]

/-- **Theorem J in convenient terms** (two-sided), for the parameter `r` -/
theorem mainJ_r {b m r w₂ w₃ N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (S : Setup b w₂ w₃ N₁ M) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ)
        - ((range M).filter (Cong b N₁)).card * Mcen b m|
      ≤ 2 * (((m * (4 * DJ b m r) ^ 2 : ℕ) : ℝ) / b)
          * (((range M).filter (Cong b N₁)).card * Mcen b m) := by
  obtain ⟨hb64, hB8, hm2, hside⟩ := sideJ hm hr1 hr hG
  have hb2 : 2 ≤ b := by omega
  have hb0 : 0 < b := by omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have H := hypJ hm hr1 hr hG S.hw2 S.hw3
  have hE := eaddJ hm hr1 hr hG S.hw S.hw2 S.hw3
  have hcmp : ∀ v : ℕ → ℂ, (∀ c, ‖v c‖ ≤ 1) →
      ‖chiL b w₂ w₃ N₁ M (bfun b m v) - chiML b w₂ w₃ (DJ b m r) N₁ M (bfun b m v)‖
        ≤ M * (1 / (b : ℝ) ^ (m + 2)) := fun v hv =>
    (chi_compareL (arcsJ hb2 S) (loc_blk hm hmb hB8 v hv) H S).trans
      (mul_le_mul_of_nonneg_left hE (Nat.cast_nonneg _))
  have hD1 : 1 ≤ 4 * DJ b m r := by
    have := H.hD; omega
  obtain ⟨hD4, hκle, hκ2, hside2⟩ := side_aux hm hD1 hside
  have hinv := inversionJ (by omega) hmb S.hw H.hw2 H.hw3 hD4 _ hcmp
  have hq := qmodJ_bounds (N₁ := N₁) (M := M) hm hmb hb0 H.hw2 H.hw3 hside2
  have hA := card_cong_lower hb64 S
  have hP := Mcen_ge_pow (by omega : 1 ≤ m) hmb hm2
  have hbpos : (0 : ℝ) < b := by exact_mod_cast hb0
  have hκ : (2 : ℝ) / b ≤ ((m * (4 * DJ b m r) ^ 2 : ℕ) : ℝ) / b := by
    have h2 : (2 : ℝ) ≤ ((m * (4 * DJ b m r) ^ 2 : ℕ) : ℝ) := by exact_mod_cast hκ2
    exact div_le_div_of_nonneg_right h2 hbpos.le
  have hκ1 : ((m * (4 * DJ b m r) ^ 2 : ℕ) : ℝ) / b ≤ 1 := by
    rw [div_le_one hbpos]
    exact_mod_cast hκle
  exact final_arithJ (m := m) hbR (Nat.cast_nonneg _) (Mcen_pos (by omega)).le hκ hκ1 hinv hA
    hq.1 hq.2 hP

/-- **Theorem J**: exact balance among `m` blocks, for `(m(⌊log₂ b⌋ + 5))^447 ≤ b` -/
theorem mainJ {b m w₂ w₃ N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b)
    (hG : GJ b m ^ 447 ≤ b) (S : Setup b w₂ w₃ N₁ M) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ)
        - ((range M).filter (Cong b N₁)).card * Mcen b m|
      ≤ 2 * (((m * (4 * DJ b m 446) ^ 2 : ℕ) : ℝ) / b)
          * (((range M).filter (Cong b N₁)).card * Mcen b m) := by
  refine mainJ_r hm hmb (by norm_num) le_rfl ?_ S
  calc GJ b m ^ (446 * (446 + 1)) = (GJ b m ^ 447) ^ 446 := by rw [← pow_mul]
    _ ≤ b ^ 446 := Nat.pow_le_pow_left hG 446

/-- the headline: at least `c_m·|A_b|·b^(−(m−1)/2)` balanced roots, `c_m = m!/(2m^m)` -/
theorem mainJ_lower {b m w₂ w₃ N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b)
    (hG : GJ b m ^ 447 ≤ b) (S : Setup b w₂ w₃ N₁ M) :
    (((range M).filter (Cong b N₁)).card : ℝ) * ((m.factorial : ℝ) / (m : ℝ) ^ m / 2)
        / Real.sqrt ((b : ℝ) ^ (m - 1))
      ≤ (((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ) := by
  have hG' : GJ b m ^ (446 * (446 + 1)) ≤ b ^ 446 := by
    calc GJ b m ^ (446 * (446 + 1)) = (GJ b m ^ 447) ^ 446 := by rw [← pow_mul]
      _ ≤ b ^ 446 := Nat.pow_le_pow_left hG 446
  obtain ⟨hb64, hB8, hm2, hside⟩ := sideJ hm (by norm_num : 1 ≤ 446) le_rfl hG'
  have hb0 : 0 < b := by omega
  have hbpos : (0 : ℝ) < b := by exact_mod_cast hb0
  have hmain := mainJ hm hmb hG S
  have hP := Mcen_lower (by omega : 1 ≤ m) hmb hb0
  have hκ : ((m * (4 * DJ b m 446) ^ 2 : ℕ) : ℝ) / b ≤ 1 / 4 := by
    rw [div_le_div_iff₀ hbpos (by norm_num)]
    have h4 : 4 * (m * (4 * DJ b m 446) ^ 2) ≤ b := by
      have e : 4 * m * (4 * DJ b m 446) ^ 2 = 4 * (m * (4 * DJ b m 446) ^ 2) := by ring
      rw [← e]; exact hside
    have h4R : ((4 * (m * (4 * DJ b m 446) ^ 2) : ℕ) : ℝ) ≤ b := by exact_mod_cast h4
    push_cast at h4R ⊢
    linarith
  exact lower_arith (Nat.cast_nonneg _) (Mcen_pos (by omega)).le hκ hmain hP

/-- L2 through his definitions `A b`, `word` (even `b`, `b mod 5 ≠ 1`) -/
theorem theoremJ_A {b m : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b) (he : 2 ∣ b) (h5 : b % 5 ≠ 1)
    (hG : GJ b m ^ 447 ≤ b) :
    ((Niceness.A b).card : ℝ) * ((m.factorial : ℝ) / (m : ℝ) ^ m / 2)
        / Real.sqrt ((b : ℝ) ^ (m - 1))
      ≤ (((Niceness.A b).filter (fun n => ∀ c < m,
          (Niceness.word b 2 3 n).countP (fun d => decide (d / (b / m) = c)) = b / m)).card : ℝ) := by
  have hG' : GJ b m ^ (446 * (446 + 1)) ≤ b ^ 446 := by
    calc GJ b m ^ (446 * (446 + 1)) = (GJ b m ^ 447) ^ 446 := by rw [← pow_mul]
      _ ≤ b ^ 446 := Nat.pow_le_pow_left hG 446
  have hb64 : 64 ≤ b := (sideJ hm (by norm_num : 1 ≤ 446) le_rfl hG').1
  clear hG'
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
  have hcardG : ((Niceness.A b).filter (fun n => ∀ c < m,
        (Niceness.word b 2 3 n).countP (fun d => decide (d / (b / m) = c)) = b / m)).card
      = ((range M).filter (fun t => Cong b N₁ t ∧
          Bal b m ((2 * b + 3) / 5) (b - (2 * b + 3) / 5) N₁ t)).card := by
    rw [hA, Finset.filter_filter, card_filter_shift]
    congr 1
    refine Finset.filter_congr fun t ht => ?_
    obtain ⟨h2, h3⟩ := hlen t (Finset.mem_range.1 ht)
    have key : ∀ c, (Niceness.word b 2 3 (N₁ + t)).countP (fun d => decide (d / (b / m) = c))
        = Ncnt b m ((2 * b + 3) / 5) (b - (2 * b + 3) / 5) N₁ t c := by
      intro c
      unfold Niceness.word Ncnt blkc blk
      rw [List.countP_append, countP_digits_gen hb2, countP_digits_gen hb2, h2, h3]
      simp only [decide_eq_true_eq]
    simp only [key]
    exact Iff.rfl
  rw [hcardA, hcardG]
  exact mainJ_lower hm hmb hG S

end Ladder
